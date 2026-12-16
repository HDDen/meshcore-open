import 'dart:async';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'meshseq_output_native.dart' if (dart.library.js_interop) 'meshseq_output_web.dart' as output;
import 'package:flutter/widgets.dart';

import 'meshseq_codec.dart';
import 'meshseq_synth.dart';

void _renderWorker(List<Object> input) {
  final reply = input[0] as SendPort;
  final requests = ReceivePort();
  try {
    final synth = MeshseqSynth(MeshseqCodec.decode(input[1] as Uint8List), loop: input[2] as bool);
    reply.send(requests.sendPort);
    requests.listen((message) {
      try {
        final bytes = synth.render(message as int);
        reply.send(TransferableTypedData.fromList([bytes]));
      } catch (_) { reply.send(null); }
    });
  } catch (_) { reply.send(null); requests.close(); }
}

/// One shared, foreground-only player. No worker, timer or audio engine exists
/// until a user taps Play. Native rendering uses an isolate; all platforms keep
/// synthesis bounded by device playback.
class MeshseqPlayback extends ChangeNotifier with WidgetsBindingObserver {
  MeshseqPlayback._();
  static final instance = MeshseqPlayback._();
  static const rate = 32000, chunkFrames = 3200;
  int _epoch = 0;
  Isolate? _worker;
  ReceivePort? _port;
  bool _observing = false;
  Object? activeKey;
  double position = 0;
  bool failed = false;
  Object? failedKey;
  static bool get supported => output.supported;

  Future<void> play(Object key, MeshseqSong song) async {
    if (!supported) { return; }
    if (activeKey == key) { await stop(); return; }
    await stop();
    final id = ++_epoch;
    activeKey = key; position = 0; failed = false; failedKey = null;
    if (!_observing) { WidgetsBinding.instance.addObserver(this); _observing = true; }
    notifyListeners();
    final port = kIsWeb ? null : ReceivePort(); _port = port;
    final messages = port == null ? null : StreamIterator<Object?>(port);
    var started = false;
    try {
      SendPort? request;
      MeshseqSynth? browserSynth;
      if (kIsWeb) {
        browserSynth = MeshseqSynth(song, loop: song.loops);
      } else {
        final nativePort = port!, replies = messages!;
        final worker = await Isolate.spawn(_renderWorker, <Object>[nativePort.sendPort, song.payload, song.loops],
          onError: nativePort.sendPort, onExit: nativePort.sendPort);
        if (id != _epoch) { worker.kill(priority: Isolate.immediate); return; }
        _worker = worker;
        if (!await replies.moveNext() || replies.current is! SendPort) { throw StateError('meshseq renderer'); }
        request = replies.current as SendPort;
      }
      if (id != _epoch) { return; }
      await output.open(id, rate);
      started = true;
      if (id != _epoch) { return; }
      var scheduled = 0;
      var lastPlayed = 0;
      final progressClock = Stopwatch()..start();
      var ended = false;
      while (id == _epoch) {
        final played = await output.position(id);
        if (id != _epoch) { break; }
        position = song.loops ? (played / rate) % song.playSeconds : (played / rate).clamp(0, song.playSeconds).toDouble();
        notifyListeners();
        if (played != lastPlayed) { lastPlayed = played; progressClock.reset(); }
        final buffered = scheduled - played;
        if (buffered > 0 && progressClock.elapsed > const Duration(seconds: 5)) { throw StateError('meshseq audio stalled'); }
        if (ended && buffered <= 0) { break; }
        if (buffered >= rate * .3 || ended) {
          await Future<void>.delayed(const Duration(milliseconds: 80));
          continue;
        }
        Uint8List pcm;
        if (browserSynth != null) {
          pcm = browserSynth.render(chunkFrames);
        } else {
          final replies = messages!;
          request!.send(chunkFrames);
          if (!await replies.moveNext() || replies.current is! TransferableTypedData) { throw StateError('meshseq render chunk'); }
          if (id != _epoch) { break; }
          pcm = (replies.current as TransferableTypedData).materialize().asUint8List();
        }
        if (pcm.isEmpty) { ended = true; continue; }
        await output.write(id, pcm);
        scheduled += pcm.length ~/ 2;
      }
    } catch (_) {
      if (id == _epoch) { failed = true; failedKey = key; }
    } finally {
      await messages?.cancel();
      port?.close();
      if (started) { await _close(id); }
      if (id == _epoch) {
        _release(); activeKey = null; position = 0; notifyListeners();
      }
    }
  }
  Future<void> _close(int id) => output.close(id);
  void _release() {
    _worker?.kill(priority: Isolate.immediate); _worker = null;
    _port?.close(); _port = null;
    if (_observing) { WidgetsBinding.instance.removeObserver(this); _observing = false; }
  }
  Future<void> stop() async {
    final id = _epoch++;
    _release(); activeKey = null; position = 0; failed = false; failedKey = null;
    notifyListeners();
    if (supported) { await _close(id); }
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) { unawaited(stop()); }
  }
}
