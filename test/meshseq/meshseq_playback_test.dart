import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_playback.dart';

const sample = 'sq1:#fKAyc7W0pXd1Em&+"uJPY"';
void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('mco_advanced/meshseq_audio');
  test('stop kills the render worker and prevents further chunk writes', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final player = MeshseqPlayback.instance;
    var writes = 0, closed = 0;
    final firstWrite = Completer<void>();
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'write') { writes++; if (!firstWrite.isCompleted) { firstWrite.complete(); } }
      if (call.method == 'close') { closed++; }
      return call.method == 'position' ? 0 : null;
    });
    try {
        final playing = player.play(Object(), MeshseqCodec.decodeText(sample));
        await Future.any<void>([
          firstWrite.future,
          playing.then((_) { throw StateError('Playback ended before its first PCM write; failed=${player.failed}'); }),
        ]).timeout(const Duration(seconds: 10));
        await player.stop();
        await playing.timeout(const Duration(seconds: 10));
        final count = writes;
        await Future<void>.delayed(const Duration(milliseconds: 80));
        expect(writes, count); expect(closed, greaterThan(0));
        expect(player.activeKey, isNull);
    } finally {
      await player.stop();
      binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    }
  });
  test('an output error releases playback and allows retry', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final player = MeshseqPlayback.instance;
    final key = Object();
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'open') { throw PlatformException(code: 'synthetic'); }
      return null;
    });
    try {
        await player.play(key, MeshseqCodec.decodeText(sample)).timeout(const Duration(seconds: 10));
        expect(player.failed, isTrue); expect(player.failedKey, key); expect(player.activeKey, isNull);
        await player.stop(); expect(player.failed, isFalse);
    } finally {
      await player.stop();
      binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
