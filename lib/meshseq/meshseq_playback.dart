import 'dart:async';
import 'dart:collection';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'meshseq_output_native.dart' if (dart.library.js_interop) 'meshseq_output_web.dart' as output;

import 'meshseq_codec.dart';
import 'meshseq_audio_chunk.dart';
import 'meshseq_render_start.dart';
import 'meshseq_synth.dart';
import 'meshseq_diagnostics.dart';

void _renderWorker(List<Object> input) async {
  final reply = input[0] as SendPort;
  final requests = ReceivePort();
  try {
    final synth = MeshseqSynth(MeshseqCodec.decode(input[1] as Uint8List), loop: input[2] as bool);
    await prepareMeshseqStart(synth, input[3] as int);
    reply.send(requests.sendPort);
    requests.listen((message) async {
      try {
        final (frames, loop) = message as (int, bool);
        synth.loop = loop;
        final chunk = (await renderMeshseqAudioChunk(synth, frames))!;
        reply.send((TransferableTypedData.fromList([chunk.pcm]), chunk.passStarts));
      } catch (error, stack) {
        reply.send(MeshseqRenderFailure('render', error.runtimeType.toString(), stack.toString()));
      }
    });
  } catch (error, stack) {
    reply.send(MeshseqRenderFailure('prepare', error.runtimeType.toString(), stack.toString()));
    requests.close();
  }
}

/// One shared player independent of window focus and message widget lifetime.
/// No worker, timer or audio engine exists
/// until a user taps Play. Native rendering uses an isolate; all platforms keep
/// synthesis bounded by device playback.
class MeshseqPlayback extends ChangeNotifier {
  MeshseqPlayback._();
  static final instance = MeshseqPlayback._();
  static const rate = 32000, chunkFrames = rate;
  static const lookaheadFrames = rate * 3 ~/ 2;
  static const positionInterval = Duration(milliseconds: 250);
  int _epoch = 0;
  Isolate? _worker;
  ReceivePort? _port;
  Object? activeKey;
  double position = 0;
  bool failed = false;
  Object? failedKey;
  bool _activeLoop = false;
  int _loopRevision = 0;
  final _passStarts = Queue<int>();
  int _audiblePassStart = 0;
  bool isPaused = false;
  MeshseqSong? _activeSong;
  double _startSeconds = 0;
  Completer<void>? _pauseSignal;
  Future<void>? _pauseTransition;
  final _loopOverrides = <Object, bool>{};
  static bool get supported => output.supported;

  bool loopFor(Object key, MeshseqSong song) =>
      activeKey == key ? _activeLoop : _loopOverrides[key] ?? song.loops;

  Future<void> toggleLoop(Object key, MeshseqSong song) async {
    final enabled = !loopFor(key, song);
    _loopOverrides.remove(key);
    _loopOverrides[key] = enabled;
    if (_loopOverrides.length > 96) { _loopOverrides.remove(_loopOverrides.keys.first); }
    if (activeKey == key) {
      _activeLoop = enabled;
      _loopRevision++;
    }
    notifyListeners();
  }

  Future<void> seek(Object key, MeshseqSong song, double fraction) =>
      _start(key, song, loopFor(key, song),
        (fraction.isFinite ? fraction.clamp(0.0, 1.0).toDouble() : 0.0) * song.playSeconds,
        paused: activeKey == key && isPaused);

  Future<void> play(Object key, MeshseqSong song) async {
    if (!supported) { return; }
    if (activeKey == key) {
      if (isPaused) { await resume(); } else { await pause(); }
      return;
    }
    await _start(key, song, loopFor(key, song), 0);
  }

  Future<void> pause() {
    final key = activeKey, song = _activeSong;
    if (key == null || isPaused) { return Future<void>.value(); }
    isPaused = true;
    _pauseSignal = Completer<void>();
    notifyListeners();
    return _pauseTransition = _pauseOutput(_epoch, key, song);
  }

  Future<void> _pauseOutput(int id, Object key, MeshseqSong? song) async {
    try {
      await output.pause(id);
      final frames = await output.position(id);
      if (id == _epoch && isPaused && song != null) {
        _updatePosition(song, frames);
        notifyListeners();
      }
    } catch (error, stack) {
      if (id == _epoch) reportMeshseqFailure('pause', error, stack);
      await _controlFailure(id, key);
    }
  }

  Future<void> resume() async {
    final key = activeKey, id = _epoch;
    if (key == null || !isPaused) { return; }
    await _pauseTransition;
    if (id != _epoch || !isPaused) { return; }
    try {
      await output.resume(id);
      if (id != _epoch) { return; }
      isPaused = false;
      _pauseSignal?.complete(); _pauseSignal = null;
      notifyListeners();
    } catch (error, stack) {
      if (id == _epoch) reportMeshseqFailure('resume', error, stack);
      await _controlFailure(id, key);
    }
  }

  Future<void> _controlFailure(int id, Object key) async {
    if (id != _epoch) { return; }
    final closing = stop(), generation = _epoch;
    await closing;
    if (generation == _epoch) { failed = true; failedKey = key; notifyListeners(); }
  }

  void _updatePosition(MeshseqSong song, int playedFrames) {
    final frame = (_startSeconds * rate).round() + playedFrames;
    while (_passStarts.isNotEmpty && _passStarts.first <= frame) {
      _audiblePassStart = _passStarts.removeFirst();
    }
    position = ((frame - _audiblePassStart) / rate).clamp(0, song.playSeconds).toDouble();
  }

  Future<void> _start(Object key, MeshseqSong song, bool loop, double offset, {bool paused = false}) async {
    if (!supported) { return; }
    final oldId = _epoch;
    final id = ++_epoch;
    _release();
    final startFrame = (offset * rate).round().clamp(0, (song.playSeconds * rate).round()).toInt();
    final startSeconds = startFrame / rate;
    activeKey = key; position = startSeconds; _activeLoop = loop; failed = false; failedKey = null;
    _activeSong = song; _startSeconds = startSeconds; isPaused = paused;
    _pauseSignal = paused ? Completer<void>() : null;
    notifyListeners();
    await _close(oldId);
    if (id != _epoch) { return; }
    final port = kIsWeb ? null : ReceivePort(); _port = port;
    final messages = port == null ? null : StreamIterator<Object?>(port);
    var started = false;
    var stage = 'prepare';
    try {
      SendPort? request;
      MeshseqSynth? browserSynth;
      if (kIsWeb) {
        browserSynth = MeshseqSynth(song, loop: loop);
        // Resume within the browser's user gesture, before yielding for seek
        // reconstruction. No PCM is queued until reconstruction finishes.
        stage = 'open';
        await output.open(id, rate);
        started = true;
        if (id != _epoch) { return; }
        stage = 'seek';
        if (!await prepareMeshseqStart(browserSynth, startFrame, isCancelled: () => id != _epoch)) { return; }
      } else {
        final nativePort = port!, replies = messages!;
        final worker = await Isolate.spawn(_renderWorker, <Object>[nativePort.sendPort, song.payload, loop, startFrame],
          onError: nativePort.sendPort, onExit: nativePort.sendPort);
        if (id != _epoch) { worker.kill(priority: Isolate.immediate); return; }
        _worker = worker;
        if (!await replies.moveNext()) { throw StateError('meshseq renderer exited'); }
        if (replies.current is MeshseqRenderFailure) { throw replies.current!; }
        if (replies.current is! SendPort) { throw StateError('meshseq renderer'); }
        request = replies.current as SendPort;
      }
      if (id != _epoch) { return; }
      if (!started) {
        stage = 'open';
        await output.open(id, rate);
        started = true;
      }
      if (id != _epoch) { return; }
      if (isPaused) { stage = 'pause'; await output.pause(id); }
      var scheduled = 0;
      var lastPlayed = 0;
      final progressClock = Stopwatch()..start();
      var ended = false;
      var appliedLoopRevision = _loopRevision;
      while (id == _epoch) {
        if (isPaused) {
          await _pauseSignal?.future;
          progressClock.reset();
          continue;
        }
        stage = 'position';
        final played = await output.position(id);
        if (id != _epoch) { break; }
        if (appliedLoopRevision != _loopRevision) {
          ended = false;
          appliedLoopRevision = _loopRevision;
        }
        _updatePosition(song, played);
        notifyListeners();
        if (played != lastPlayed) { lastPlayed = played; progressClock.reset(); }
        final buffered = scheduled - played;
        if (buffered > 0 && progressClock.elapsed > const Duration(seconds: 5)) {
          stage = 'stalled';
          throw StateError('meshseq audio stalled');
        }
        if (ended && buffered <= 0) { break; }
        if (buffered >= lookaheadFrames || ended) {
          await Future<void>.delayed(positionInterval);
          continue;
        }
        Uint8List pcm;
        stage = 'render';
        if (browserSynth != null) {
          browserSynth.loop = _activeLoop;
          final chunk = await renderMeshseqAudioChunk(browserSynth, chunkFrames,
            yieldBetweenBatches: true, isCancelled: () => id != _epoch);
          if (chunk == null) { return; }
          pcm = chunk.pcm;
          _passStarts.addAll(chunk.passStarts);
        } else {
          final replies = messages!;
          request!.send((chunkFrames, _activeLoop));
          if (!await replies.moveNext()) { throw StateError('meshseq renderer exited'); }
          if (replies.current is MeshseqRenderFailure) { throw replies.current!; }
          if (replies.current is! (TransferableTypedData, List<int>)) { throw StateError('meshseq render chunk'); }
          if (id != _epoch) { break; }
          final (data, passStarts) = replies.current as (TransferableTypedData, List<int>);
          pcm = data.materialize().asUint8List();
          _passStarts.addAll(passStarts);
        }
        if (pcm.isEmpty) { ended = true; continue; }
        if (isPaused) { await _pauseSignal?.future; progressClock.reset(); }
        if (id != _epoch) { break; }
        stage = 'write';
        await output.write(id, pcm);
        scheduled += pcm.length ~/ 2;
      }
    } catch (error, stack) {
      if (id == _epoch) {
        final state = stage == 'stalled' ? await output.diagnostics(id) : null;
        if (id == _epoch) {
          reportMeshseqFailure(stage, error, stack, outputState: state);
          failed = true; failedKey = key;
        }
      }
    } finally {
      await messages?.cancel();
      port?.close();
      if (started) { await _close(id); }
      if (id == _epoch) {
        _release(); activeKey = null; _activeSong = null; isPaused = false; position = 0; notifyListeners();
      }
    }
  }
  Future<void> _close(int id) => output.close(id);
  void _release() {
    _passStarts.clear(); _audiblePassStart = 0;
    _pauseSignal?.complete(); _pauseSignal = null; _pauseTransition = null;
    _worker?.kill(priority: Isolate.immediate); _worker = null;
    _port?.close(); _port = null;
  }
  Future<void> stop() async {
    final id = _epoch++;
    _release(); activeKey = null; _activeSong = null; isPaused = false; position = 0; failed = false; failedKey = null;
    notifyListeners();
    if (supported) { await _close(id); }
  }
}
