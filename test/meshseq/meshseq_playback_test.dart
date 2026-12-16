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
  test('pause retains audio and position, and resume uses the same output', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final player = MeshseqPlayback.instance, key = Object();
    final song = MeshseqCodec.decodeText(sample);
    final firstWrite = Completer<void>(), continued = Completer<void>();
    final clock = Stopwatch();
    var written = 0, writes = 0, opens = 0, closes = 0;
    var awaitingResume = false;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'open': opens++; clock.reset(); clock.start();
        case 'write':
          written += ((call.arguments as Map)['pcm'] as Uint8List).length ~/ 2;
          writes++;
          if (!firstWrite.isCompleted) { firstWrite.complete(); }
          if (awaitingResume && !continued.isCompleted) { continued.complete(); }
        case 'pause': clock.stop();
        case 'resume': clock.start();
        case 'close': closes++; clock.stop();
      }
      return call.method == 'position'
        ? (clock.elapsedMicroseconds * MeshseqPlayback.rate ~/ 1000000).clamp(0, written).toInt() : null;
    });
    Future<void>? playing;
    try {
      playing = player.play(key, song);
      await Future.any<void>([
        firstWrite.future,
        playing.then((_) { throw StateError('Playback ended before its first PCM write'); }),
      ]).timeout(const Duration(seconds: 10));
      await player.play(key, song);
      expect(player.isPaused, isTrue);
      final pausedPosition = player.position, pausedWrites = writes, pausedCloses = closes;
      // Exceed the five-second stalled-output threshold: paused time must not
      // count as a device failure when playback resumes.
      await Future<void>.delayed(const Duration(milliseconds: 5200));
      expect(player.position, pausedPosition); expect(writes, pausedWrites);
      expect(closes, pausedCloses); expect(player.activeKey, key);
      awaitingResume = true;
      await player.play(key, song);
      await continued.future.timeout(const Duration(seconds: 10));
      expect(player.isPaused, isFalse); expect(opens, 1);
      expect(player.failed, isFalse);
      expect(player.position, greaterThanOrEqualTo(pausedPosition));
      expect(closes, pausedCloses);
      await player.stop(); await playing.timeout(const Duration(seconds: 10));
    } finally {
      try {
        await player.stop();
        if (playing != null) { await playing.timeout(const Duration(seconds: 10)); }
      } finally {
        binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
        debugDefaultTargetPlatformOverride = null;
      }
    }
  });
  test('seeking and changing repeat while paused do not start PCM writes', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final player = MeshseqPlayback.instance, key = Object();
    final song = MeshseqCodec.decodeText(sample);
    final tasks = <Future<void>>[];
    final firstWrite = Completer<void>();
    var pausedOutput = Completer<void>();
    var writes = 0;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'write') { writes++; if (!firstWrite.isCompleted) { firstWrite.complete(); } }
      if (call.method == 'pause' && !pausedOutput.isCompleted) { pausedOutput.complete(); }
      return call.method == 'position' ? 0 : null;
    });
    try {
      tasks.add(player.play(key, song));
      await firstWrite.future.timeout(const Duration(seconds: 10));
      await player.pause();
      final before = writes;
      pausedOutput = Completer<void>();
      tasks.add(player.seek(key, song, .75));
      await pausedOutput.future.timeout(const Duration(seconds: 10));
      expect(player.isPaused, isTrue);
      expect(player.position, closeTo(song.playSeconds * .75, 1 / MeshseqPlayback.rate));
      final oldLoop = player.loopFor(key, song);
      pausedOutput = Completer<void>();
      tasks.add(player.toggleLoop(key, song));
      await pausedOutput.future.timeout(const Duration(seconds: 10));
      expect(player.isPaused, isTrue); expect(player.loopFor(key, song), !oldLoop);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(writes, before);
    } finally {
      try {
        await player.stop(); await Future.wait(tasks).timeout(const Duration(seconds: 10));
      } finally {
        binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
        debugDefaultTargetPlatformOverride = null;
      }
    }
  });
  test('seek and loop changes replace queued audio and preserve the selected position', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final player = MeshseqPlayback.instance, key = Object();
    final song = MeshseqCodec.decodeText(sample);
    final originalLoop = song.loops;
    final tasks = <Future<void>>[];
    var ready = Completer<void>();
    var opens = 0;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'open') { opens++; }
      if (call.method == 'write' && !ready.isCompleted) { ready.complete(); }
      return call.method == 'position' ? 0 : null;
    });
    Future<void> waitForWrite(Future<void> task) => Future.any<void>([
      ready.future,
      task.then((_) { throw StateError('Playback ended before PCM was written'); }),
    ]).timeout(const Duration(seconds: 10));
    try {
      final initial = player.play(key, song); tasks.add(initial);
      await waitForWrite(initial);
      ready = Completer<void>();
      final seeking = player.seek(key, song, .5); tasks.add(seeking);
      final expected = (song.playSeconds * MeshseqPlayback.rate * .5).round() / MeshseqPlayback.rate;
      expect(player.position, closeTo(expected, 1 / MeshseqPlayback.rate));
      await waitForWrite(seeking);
      await initial.timeout(const Duration(seconds: 10));
      expect(player.activeKey, key); expect(opens, 2);
      ready = Completer<void>();
      final toggling = player.toggleLoop(key, song); tasks.add(toggling);
      await waitForWrite(toggling);
      await seeking.timeout(const Duration(seconds: 10));
      expect(player.loopFor(key, song), !originalLoop);
      expect(player.position, closeTo(expected, 1 / MeshseqPlayback.rate));
      expect(song.loops, originalLoop);
      expect(opens, 3);
      await player.stop();
      await toggling.timeout(const Duration(seconds: 10));
      expect(player.activeKey, isNull);
    } finally {
      try {
        await player.stop();
        await Future.wait(tasks).timeout(const Duration(seconds: 10));
        if (player.loopFor(key, song) != originalLoop) { await player.toggleLoop(key, song); }
      } finally {
        binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
        debugDefaultTargetPlatformOverride = null;
      }
    }
  });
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
