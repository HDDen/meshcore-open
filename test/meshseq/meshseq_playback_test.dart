import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_playback.dart';

const sample = 'sq1:#fKAyc7W0pXd1Em&+"uJPY"';
void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('mco_advanced/meshseq_audio');
  test('focus and lifecycle changes keep playing until explicit stop', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final player = MeshseqPlayback.instance, key = Object();
    final firstWrite = Completer<void>();
    final clock = Stopwatch();
    var written = 0, writes = 0, closed = 0;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'open') { clock.start(); }
      if (call.method == 'write') {
        written += ((call.arguments as Map)['pcm'] as Uint8List).length ~/ 2;
        writes++;
        if (!firstWrite.isCompleted) { firstWrite.complete(); }
      }
      if (call.method == 'close') { closed++; }
      return call.method == 'position'
        ? (clock.elapsedMicroseconds * MeshseqPlayback.rate ~/ 1000000).clamp(0, written).toInt() : null;
    });
    try {
      final playing = player.play(key, MeshseqCodec.decodeText(sample));
      await Future.any<void>([
        firstWrite.future,
        playing.then((_) { throw StateError('Playback ended before its first PCM write'); }),
      ]).timeout(const Duration(seconds: 10));
      final before = writes, closedBefore = closed;
      for (final state in [AppLifecycleState.inactive, AppLifecycleState.hidden,
        AppLifecycleState.paused, AppLifecycleState.detached, AppLifecycleState.resumed]) {
        binding.handleAppLifecycleStateChanged(state);
        expect(player.activeKey, key, reason: '$state must not stop audio');
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(writes, greaterThan(before));
      expect(closed, closedBefore);
      expect(player.activeKey, key);
      expect(player.failed, isFalse);
      await player.stop();
      await playing.timeout(const Duration(seconds: 10));
      expect(player.activeKey, isNull);
      expect(closed, greaterThan(closedBefore));
    } finally {
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await player.stop();
      binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    }
  });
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
