import 'dart:math' as math;
import 'dart:typed_data';

import 'meshseq_codec.dart';

/// Deliberately lightweight timbres. The score and swung timing stay exact;
/// the Web Audio instrument recipes are not required for interoperability.
class MeshseqSynth {
  MeshseqSynth(this.song, {this.sampleRate = 32000, this.loop = false}) {
    if (sampleRate < 8000 || sampleRate > 48000) { throw ArgumentError.value(sampleRate); }
    passFrames = (song.playSeconds * sampleRate).round();
    _prepare();
  }
  final MeshseqSong song;
  final int sampleRate;
  final bool loop;
  late final int passFrames;
  final _events = <_Event>[];
  final _active = <_Voice>[];
  var _at = 0, _event = 0;
  bool _stopped = false;
  int get activeVoices => _active.length;
  bool get done => _stopped || (!loop && _at >= passFrames + sampleRate ~/ 4);
  static final _sine = Float64List.fromList(List.generate(2048, (i) => math.sin(i * 2 * math.pi / 2048)));
  static double gain(int? level) => math.pow(10, -(15 - (level ?? 15).clamp(0, 15)) * 0.1).toDouble();

  void _prepare() {
    final grouped = <int>{};
    final shares = List<double>.filled(song.parts.length, 1);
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
        for (var i = 0; i + 1 < edges.length; i++) {
          for (final (pitch, delta) in changes[edges[i]]!) { held[pitch] = (held[pitch] ?? 0) + delta; }
          final pitches = held.keys.where((p) => held[p]! > 0).toList()..sort();
          if (pitches.isEmpty) { continue; }
          final start = song.swung(edges[i]) * song.stepSeconds;
          final end = song.swung(edges[i + 1]) * song.stepSeconds;
          final fast = (first['fast'] as int) / 1000;
          _tone(start, end - start, pitches.first, first, pitches: pitches, fast: fast);
        }
      } else {
        for (final k in ks) { shares[k] = 1 / math.sqrt(ks.length); }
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
        _tone(start, end - start, n['p'] as int, v, share: shares[k], from: from);
        previous = n;
      }
    }
    for (final h in song.drumEvents()) {
      final frame = (song.swung(h[0]) * song.stepSeconds * sampleRate).round();
      _events.add(_Event(frame, (sampleRate * (h[1] == 7 ? .22 : h[1] == 3 ? .16 : .09)).round(),
        0, h[1], .23 * gain(song.drums['level'] as int?) * (h[2] == 1 ? .316227766 : 1)));
    }
    _events.sort((a,b) => a.frame.compareTo(b.frame));
  }
  void _tone(double start, double seconds, int pitch, MeshseqMap v, {
    double share = 1, int? from, List<int>? pitches, double fast = 0,
  }) {
    if (_events.length >= 655350) { throw const FormatException('meshseq audio events'); }
    _events.add(_Event((start * sampleRate).round(), math.max(1, (seconds * sampleRate).round()),
      pitch, -1, .16 * share * gain(v['level'] as int?), instrument: v['voice'] as int,
      from: from, pitches: pitches, fast: fast));
  }
  void stop() { _stopped = true; _active.clear(); _events.clear(); }
  Uint8List render(int frames) {
    if (frames < 1 || frames > 8192) { throw RangeError.range(frames, 1, 8192); }
    if (done) { return Uint8List(0); }
    final count = loop ? frames : math.min(frames, passFrames + sampleRate ~/ 4 - _at);
    final pcm = Uint8List(count * 2), view = ByteData.sublistView(pcm);
    for (var i = 0; i < count; i++, _at++) {
      if (loop && _at >= passFrames) { _at = 0; _event = 0; _active.clear(); }
      while (_event < _events.length && _events[_event].frame <= _at) {
        final event = _events[_event++];
        final drum = event.drum >= 0;
        var count = 0, oldest = -1;
        for (var k = 0; k < _active.length; k++) {
          if ((_active[k].event.drum >= 0) == drum) { count++; if (oldest < 0) { oldest = k; } }
        }
        if (count >= (drum ? 16 : 32)) { _active.removeAt(oldest); }
        _active.add(_Voice(event, sampleRate));
      }
      var value = 0.0;
      for (var j = _active.length - 1; j >= 0; j--) {
        final v = _active[j];
        value += v.next();
        if (v.finished) { _active.removeAt(j); }
      }
      // Cheap bounded soft saturation, no offline loudness scan or soundfont.
      value = value / (1 + value.abs());
      view.setInt16(i * 2, (value * 32767).round().clamp(-32767, 32767).toInt(), Endian.little);
    }
    return pcm;
  }
}

class _Event {
  const _Event(this.frame, this.length, this.pitch, this.drum, this.gain, {
    this.instrument = 0, this.from, this.pitches, this.fast = 0,
  });
  final int frame, length, pitch, drum, instrument;
  final double gain, fast;
  final int? from;
  final List<int>? pitches;
}

class _Voice {
  _Voice(this.event, this.rate) {
    frequency = event.drum < 0 ? _hz(event.from ?? event.pitch) : 0;
    target = event.drum < 0 ? _hz(event.pitch) : 0;
    _arp = event.pitches?.map(_hz).toList();
    noise = (event.frame ^ (event.drum + 2) * 7919) & 0x7fffffff;
  }
  final _Event event;
  final int rate;
  var at = 0, noise = 1;
  var phase = 0.0;
  late double frequency, target;
  List<double>? _arp;
  int get release => math.max(1, rate ~/ 80);
  bool get finished => at >= event.length + (event.drum < 0 ? release : 0);
  static double _hz(int pitch) => 440 * math.pow(2, (pitch - 69) / 12).toDouble();
  double next() {
    double sample;
    if (event.drum >= 0) {
      noise ^= (noise << 13) & 0x7fffffff; noise ^= noise >> 17; noise ^= (noise << 5) & 0x7fffffff;
      final n = (noise & 65535) / 32768 - 1, t = at / event.length;
      final k = event.drum;
      final hz = k == 0 ? 45 + 110 * (1 - t) : k == 5 ? 588.0 : k == 6 ? 880.0 : 180.0;
      phase = (phase + hz / rate) % 1;
      final tone = MeshseqSynth._sine[(phase * 2048).floor() & 2047];
      sample = (k == 0 || k == 5 || k == 6 ? tone : k == 1 ? .3 * tone + .7 * n : n) * (1 - t) * (1 - t);
    } else {
      if (_arp != null && _arp!.isNotEmpty) {
        frequency = _arp![(at / math.max(1, event.fast * rate)).floor() % _arp!.length];
      } else if (event.from != null && at < rate ~/ 14) {
        frequency += (target - frequency) * .004;
      } else { frequency = target; }
      phase = (phase + frequency / rate) % 1;
      final sine = MeshseqSynth._sine[(phase * 2048).floor() & 2047];
      final family = event.instrument ~/ 8;
      sample = switch (family) {
        2 || 10 => sine * .8 + (phase < .5 ? .2 : -.2),
        4 || 6 || 7 => 1 - 4 * (phase - .5).abs(),
        8 || 9 => (2 * phase - 1) * .4 + sine * .6,
        _ => sine,
      };
      final attack = math.min(1.0, at / math.max(1, rate ~/ 250));
      final tail = at < event.length ? 1.0 : math.max(0.0, 1 - (at - event.length) / release);
      final decay = family <= 3 || family == 12 ? .25 + .75 * math.max(0, 1 - at / math.max(1, rate ~/ 3)) : 1.0;
      sample *= attack * tail * decay;
    }
    at++;
    return sample * event.gain;
  }
}
