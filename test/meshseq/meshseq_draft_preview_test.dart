import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/meshseq/meshseq_draft_preview.dart';
import 'package:meshcore_open/meshseq/meshseq_playback.dart';

const sample = 'sq1:#fKAyc7W0pXd1Em&+"uJPY"';
void main() {
  testWidgets('draft preview follows text without sending, rewriting or autoplay', (tester) async {
    final controller = TextEditingController();
    var calls = 0;
    const channel = MethodChannel('mco_advanced/meshseq_audio');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (_) {
      calls++; return SynchronousFuture<Object?>(null);
    });
    try {
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: MeshseqDraftPreview(controller: controller))));
      expect(find.byIcon(Icons.play_arrow_rounded), findsNothing);
      controller.text = 'Text before $sample after';
      await tester.pump();
      expect(find.text('Listen before sending'), findsOneWidget);
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
      expect(find.byIcon(Icons.repeat_rounded), findsOneWidget);
      expect(find.textContaining('Packet size unknown'), findsNothing);
      expect(controller.text, 'Text before $sample after');
      expect(MeshseqPlayback.instance.activeKey, isNull);
      controller.selection = const TextSelection.collapsed(offset: 2);
      await tester.pump();
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
      controller.clear();
      await tester.pump();
      expect(find.byIcon(Icons.play_arrow_rounded), findsNothing);
      expect(calls, 0);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    } finally {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
      controller.dispose();
    }
  });
}
