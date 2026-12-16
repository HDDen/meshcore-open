import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/meshseq/meshseq_message.dart';
import 'package:meshcore_open/meshseq/meshseq_playback.dart';

const sample = 'sq1:#fKAyc7W0pXd1Em&+"uJPY"';
void main() {
  testWidgets('remounting the playing melody restores Stop without closing audio', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final player = MeshseqPlayback.instance;
    const channel = MethodChannel('mco_advanced/meshseq_audio');
    var audioCalls = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (_) {
      audioCalls++;
      return SynchronousFuture<Object?>(null);
    });
    Widget card() => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: MeshseqMessage(text: sample, style: const TextStyle(fontSize: 14),
        proseBuilder: (plain) => Text(plain))));
    // Widget lifecycle is tested with existing playback state; the real worker
    // and audio writes are covered by meshseq_playback_test.dart.
    player.activeKey = sample;
    try {
      await tester.pumpWidget(card());
      expect(find.byIcon(Icons.stop_rounded), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      expect(player.activeKey, sample);
      expect(audioCalls, 0);
      await tester.pumpWidget(card());
      expect(find.byIcon(Icons.stop_rounded), findsOneWidget);
      await tester.tap(find.byIcon(Icons.stop_rounded));
      await tester.pump();
      expect(player.activeKey, isNull);
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
      expect(audioCalls, 1);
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
