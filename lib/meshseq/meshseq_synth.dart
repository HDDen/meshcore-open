import 'dart:math' as math;
import 'dart:typed_data';

import 'meshseq_codec.dart';
import 'meshseq_instrument_voice.dart';
import 'meshseq_percussion.dart';

/// Streaming PCM realization of the reference score and instrument recipes.
class MeshseqSynth {
  MeshseqSynth(this.song, {this.sampleRate = 32000, this.loop = false}) {
    if (sampleRate < 8000 || sampleRate > 48000) { throw ArgumentError.value(sampleRate); }
    passFrames = (song.playSeconds * sampleRate).round();
    _prepare();
  }
  final MeshseqSong song;
  final int sampleRate;
  bool loop;
  late final int passFrames;
  late final int renderFrames;
  final _events = <_Event>[];
  final _active = <_Voice>[];
  var _at = 0, _event = 0;
  var _renderedFrames = 0;
  final _passStarts = <int>[];
  List<int> get passStarts => _passStarts.isEmpty ? const [] : List<int>.unmodifiable(_passStarts);
  bool _stopped = false;
  int get activeVoices => _active.length;
  bool get done => _stopped || (!loop && _at >= renderFrames);
  static const _phases = [0.0,.5,.25,.75,.125,.625,.375,.875,.0625,.5625];
  static double gain(int? level) => math.pow(10, -(15 - (level ?? 15).clamp(0, 15)) * 0.1).toDouble();

  void _prepare() {
    final grouped = <int>{};
    final mixGrouped = <int>{};
    final shares = List<double>.filled(song.parts.length, 1);
    var partCount = 0;
    for (final raw in song.data['groups'] as List? ?? const []) {
      final ks = (raw as List).cast<int>();
      final on = ks.where((k) => (song.parts[k]['notes'] as List).isNotEmpty).toList();
      if (on.isEmpty) { continue; }
      partCount++; mixGrouped.addAll(on);
      if (song.parts[ks.first]['fast'] == null) {
        for (final k in on) { shares[k] = 1 / math.sqrt(on.length); }
      }
    }
    for (var k = 0; k < song.parts.length; k++) {
      if (!mixGrouped.contains(k) && (song.parts[k]['notes'] as List).isNotEmpty) { partCount++; }
    }
    final bus = partCount > 2 ? math.sqrt(2 / partCount) : 1.0;
    for (final raw in song.data['groups'] as List? ?? const []) {
      final ks = (raw as List).cast<int>();
      final first = song.parts[ks.first];
      if (first['fast'] != null) {
        grouped.addAll(ks);
        final all = <MeshseqMap>[for (final k in ks) ...(song.parts[k]['notes'] as List).cast<MeshseqMap>()];
        final edges = <int>{for (final n in all) ...[n['s'] as int, (n['s'] + n['l']) as int]}.toList()..sort();
        // Sweep boundaries, keeping pitches with their overlap counts. Never
        // scan the complete song on every PCM frame.
        final changes = <int,List<(int,int)>>{};
        for (final n in all) {
          changes.putIfAbsent(n['s'] as int, () => []).add((n['p'] as int, 1));
          changes.putIfAbsent((n['s'] + n['l']) as int, () => []).add((n['p'] as int, -1));
        }
        final held = <int,int>{};
        final segments = <({int start, int end, List<int> pitches})>[];
        for (var i = 0; i + 1 < edges.length; i++) {
          var struck = false;
          for (final (pitch, delta) in changes[edges[i]]!) {
            held[pitch] = (held[pitch] ?? 0) + delta;
            if (delta > 0) { struck = true; }
          }
          final pitches = held.keys.where((p) => held[p]! > 0).toList()..sort();
          if (pitches.isEmpty) { continue; }
          final previous = segments.isEmpty ? null : segments.last;
          if (!struck && previous != null && previous.end == edges[i] &&
              previous.pitches.length == pitches.length &&
              List.generate(pitches.length, (j) => previous.pitches[j] == pitches[j]).every((v) => v)) {
            segments[segments.length - 1] = (start: previous.start, end: edges[i + 1], pitches: pitches);
          } else {
            segments.add((start: edges[i], end: edges[i + 1], pitches: pitches));
          }
        }
        for (final segment in segments) {
          final start = song.swung(segment.start) * song.stepSeconds;
          final end = song.swung(segment.end) * song.stepSeconds;
          final fast = (first['fast'] as int) / 1000;
          _tone(start, end - start, segment.pitches.first, first, share: bus, phase: _phases[ks.first], pitches: segment.pitches, fast: fast);
        }
      }
    }
    for (var k = 0; k < song.parts.length; k++) {
      if (grouped.contains(k)) { continue; }
      final v = song.parts[k], notes = (v['notes'] as List).cast<MeshseqMap>();
      MeshseqMap? previous;
      for (final n in notes) {
        final start = song.swung(n['s'] as int) * song.stepSeconds;
        final end = song.swung((n['s'] + n['l']) as int) * song.stepSeconds;
        final from = v['glide'] == true && previous != null && previous['s'] + previous['l'] >= n['s'] ? previous['p'] as int : null;
        _tone(start, end - start, n['p'] as int, v, share: bus * shares[k], phase: _phases[k], from: from);
        previous = n;
      }
    }
    for (final h in song.drumEvents()) {
      final frame = (song.swung(h[0]) * song.stepSeconds * sampleRate).round();
      _events.add(_Event(frame, (sampleRate * (h[1] == 7 ? .22 : h[1] == 3 ? .16 : .09)).round(),
        0, h[1], .5 * gain(song.drums['level'] as int?) * (h[2] == 1 ? .316227766 : 1)));
    }
    _events.sort((a,b) => a.frame.compareTo(b.frame));
    var end = passFrames;
    for (final event in _events) {
      final frames = event.drum >= 0 ? (sampleRate * 1.3).ceil() :
        MeshseqInstrumentVoice.frameLength(event.instrument, event.length / sampleRate, sampleRate);
      end = math.max<int>(end, event.frame + frames);
    }
    renderFrames = end;
  }
  void _tone(double start, double seconds, int pitch, MeshseqMap v, {
    double share = 1, double phase = 0, int? from, List<int>? pitches, double fast = 0,
  }) {
    if (_events.length >= 655350) { throw const FormatException('meshseq audio events'); }
    _events.add(_Event((start * sampleRate).round(), math.max(1, (seconds * sampleRate).round()),
      pitch, -1, share * gain(v['level'] as int?), instrument: v['voice'] as int,
      phase: phase, from: from, pitches: pitches, fast: fast));
  }
  void stop() { _stopped = true; _active.clear(); _events.clear(); }
  Uint8List render(int frames) {
    final count = _frameCount(frames);
    final pcm = Uint8List(count * 2);
    _advance(count, ByteData.sublistView(pcm));
    return pcm;
  }

  /// Advances the same voices and effects as [render], without producing PCM.
  /// Returns the number of frames advanced, which may be shorter at the end.
  int advance(int frames) {
    final count = _frameCount(frames);
    _advance(count, null);
    return count;
  }

  int _frameCount(int frames) {
    if (frames < 1 || frames > 8192) { throw RangeError.range(frames, 1, 8192); }
    _passStarts.clear();
    if (done) { return 0; }
    return loop ? frames : math.min(frames, renderFrames - _at);
  }

  void _advance(int count, ByteData? view) {
    for (var i = 0; i < count; i++, _at++, _renderedFrames++) {
      // The next pass starts on time while the previous pass's release/echo
      // keeps sounding, just as scheduling SQ1.play again into the same output.
      if (loop && _at >= passFrames) {
        _at = 0; _event = 0;
        _passStarts.add(_renderedFrames);
      }
      while (_event < _events.length && _events[_event].frame <= _at) {
        final event = _events[_event++];
        final drum = event.drum >= 0;
        var count = 0, weakest = -1;
        var activity = double.infinity;
        for (var k = 0; k < _active.length; k++) {
          final voice = _active[k];
          if ((voice.event.drum >= 0) == drum) {
            count++;
            final estimate = voice.activity;
            if (weakest < 0 || estimate < activity) {
              weakest = k; activity = estimate;
            }
          }
        }
        if (count >= (drum ? 16 : 48)) { _active.removeAt(weakest); }
        _active.add(_Voice(event, sampleRate));
      }
      var value = 0.0;
      for (var j = _active.length - 1; j >= 0; j--) {
        final v = _active[j];
        value += v.next();
        if (v.finished) { _active.removeAt(j); }
      }
      // Output conversion has no feedback into voices, filters or echo.
      if (view != null) {
        value = meshseqMasterSample(value);
        view.setInt16(i * 2, (value * 32767).round().clamp(-32767, 32767).toInt(), Endian.little);
      }
    }
  }
}

class _Event {
  const _Event(this.frame, this.length, this.pitch, this.drum, this.gain, {
    this.instrument = 0, this.phase = 0, this.from, this.pitches, this.fast = 0,
  });
  final int frame, length, pitch, drum, instrument;
  final double gain, fast, phase;
  final int? from;
  final List<int>? pitches;
}

class _Voice {
  _Voice(this.event, this.rate) {
    if (event.drum >= 0) {
      _percussion = MeshseqPercussion(event.drum, rate, (event.frame ^ (event.drum + 2) * 7919) & 0x7fffffff);
    } else {
      _instrument = MeshseqInstrumentVoice(program: event.instrument, pitch: event.pitch,
        rate: rate, seconds: event.length / rate, phase: event.phase,
        from: event.from, pitches: event.pitches, fast: event.fast);
    }
  }
  final _Event event;
  final int rate;
  MeshseqInstrumentVoice? _instrument;
  MeshseqPercussion? _percussion;
  bool get finished => _percussion?.finished ?? _instrument!.finished;
  double get activity => (_percussion?.activity ?? _instrument!.activity) * event.gain;
  double next() => (_percussion?.next() ?? _instrument!.next()) * event.gain;
}
