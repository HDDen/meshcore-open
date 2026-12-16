import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/meshseq/meshseq_message.dart';

const sample = 'sq1:#fKAyc7W0pXd1Em&+"uJPY"';
void main() {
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
