import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_message.dart';
import 'package:meshcore_open/meshseq/meshseq_playback.dart';
import 'package:meshcore_open/widgets/conditional_intrinsic_width.dart';

const sample = 'sq1:#fKAyc7W0pXd1Em&+"uJPY"';
void main() {
  for (final availableWidth in [220.0, 500.0]) {
    testWidgets('pending and delivered meshseq keep their full width within $availableWidth', (tester) async {
      Widget bubble(bool pending) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: Align(alignment: Alignment.topRight,
          child: ConstrainedBox(constraints: BoxConstraints(maxWidth: availableWidth),
            child: ConditionalIntrinsicWidth(enabled: pending,
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MeshseqMessage(text: sample, style: const TextStyle(fontSize: 14),
                    proseBuilder: (plain) => Text(plain)),
                  if (pending) const Text('Остановить отправку'),
                ]))))));
      final expectedWidth = availableWidth < 360 ? availableWidth : 360.0;
      await tester.pumpWidget(bubble(true));
      final pendingWidth = tester.getSize(find.byType(MeshseqMessage)).width;
      final timeline = find.byKey(const ValueKey('meshseq-timeline'));
      final pendingTimelineWidth = tester.getSize(timeline).width;
      expect(pendingWidth, expectedWidth);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(bubble(false));
      expect(tester.getSize(find.byType(MeshseqMessage)).width, pendingWidth);
      expect(tester.getSize(timeline).width, pendingTimelineWidth);
      expect(tester.takeException(), isNull);
    });
  }
  testWidgets('loop can be changed before playing without opening audio', (tester) async {
    final semantics = tester.ensureSemantics();
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final player = MeshseqPlayback.instance, song = MeshseqCodec.decodeText(sample);
    final initial = player.loopFor(sample, song);
    var audioCalls = 0;
    const channel = MethodChannel('mco_advanced/meshseq_audio');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (_) {
      audioCalls++; return SynchronousFuture<Object?>(null);
    });
    try {
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: MeshseqMessage(text: sample, style: const TextStyle(fontSize: 14),
          proseBuilder: (plain) => Text(plain)))));
      final button = find.widgetWithIcon(IconButton, Icons.repeat_rounded);
      final timeline = tester.widget<Semantics>(find.byKey(const ValueKey('meshseq-seek-semantics')));
      expect(timeline.properties.value, isNotEmpty);
      expect(timeline.properties.increasedValue, isNotEmpty);
      expect(timeline.properties.decreasedValue, timeline.properties.value);
      expect(timeline.properties.onIncrease, isNotNull);
      expect(timeline.properties.onDecrease, isNotNull);
      expect(tester.takeException(), isNull);
      expect(tester.widget<IconButton>(button).isSelected, initial);
      await tester.tap(button); await tester.pump();
      expect(tester.widget<IconButton>(button).isSelected, !initial);
      expect(player.activeKey, isNull); expect(audioCalls, 0);
      await tester.tap(button); await tester.pump();
      expect(tester.widget<IconButton>(button).isSelected, initial);
      expect(audioCalls, 0);
      await tester.pumpWidget(const SizedBox.shrink());
    } finally {
      try {
        if (player.loopFor(sample, song) != initial) { await player.toggleLoop(sample, song); }
      } finally {
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
        debugDefaultTargetPlatformOverride = null;
        semantics.dispose();
      }
    }
  });
  testWidgets('remounting restores Pause and pausing preserves the current position', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final player = MeshseqPlayback.instance;
    const channel = MethodChannel('mco_advanced/meshseq_audio');
    final audioCalls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) {
      audioCalls.add(call.method);
      return SynchronousFuture<Object?>(call.method == 'position' ? 0 : null);
    });
    Widget card() => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: MeshseqMessage(text: sample, style: const TextStyle(fontSize: 14),
        proseBuilder: (plain) => Text(plain))));
    // Widget lifecycle is tested with existing playback state; the real worker
    // and audio writes are covered by meshseq_playback_test.dart.
    player.activeKey = sample;
    player.position = .25;
    try {
      await tester.pumpWidget(card());
      expect(find.byIcon(Icons.pause_rounded), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      expect(player.activeKey, sample);
      expect(audioCalls, isEmpty);
      await tester.pumpWidget(card());
      expect(find.byIcon(Icons.pause_rounded), findsOneWidget);
      await tester.tap(find.byIcon(Icons.pause_rounded));
      await tester.pump();
      expect(player.activeKey, sample);
      expect(player.isPaused, isTrue);
      expect(player.position, .25);
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
      expect(audioCalls, ['pause', 'position']);
      await tester.tap(find.byIcon(Icons.play_arrow_rounded));
      await tester.pump();
      expect(player.isPaused, isFalse);
      expect(player.position, .25);
      expect(find.byIcon(Icons.pause_rounded), findsOneWidget);
      expect(audioCalls, ['pause', 'position', 'resume']);
      await tester.pumpWidget(const SizedBox.shrink());
    } finally {
      await player.stop();
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    }
  });
  testWidgets('renders prose and player without starting any audio output', (tester) async {
    var audioCalls = 0;
    const channel = MethodChannel('mco_advanced/meshseq_audio');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (_) async { audioCalls++; return null; });
    try {
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: Center(child: SizedBox(width: 180,
          child: MediaQuery(data: const MediaQueryData(textScaler: TextScaler.linear(2)),
            child: MeshseqMessage(text: 'Before $sample After', style: const TextStyle(fontSize: 14),
              packetSize: const MeshseqPacketSize(57), proseBuilder: (plain) => Text(plain))))))));
      await tester.pump();
      expect(find.text('Before'), findsOneWidget);
      expect(find.text('After'), findsOneWidget);
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
      expect(find.textContaining('≈57'), findsOneWidget);
      expect(audioCalls, 0);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      expect(audioCalls, 0);
    } finally { tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null); }
  });
}
