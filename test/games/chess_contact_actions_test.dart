import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/widgets/chat_additional_actions_menu.dart';

void main() {
  for (final contact in [true, false]) {
    testWidgets('chess follows quick answers only when a contact action is supplied ($contact)', (tester) async {
      var opened = 0;
      void noop() {}
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ChatAdditionalActionsMenu(
          canvasActive: false,
          onSendSelfContact: noop, onSendMyLocation: noop, onSendContact: noop,
          onPickLocationFromMap: noop, onOpenQuickAnswers: noop,
          onSendGif: noop, onOpenCanvas: noop, onOpenMcoImageGallery: noop,
          onOpenChess: contact ? () { opened++; } : null,
        )),
      ));
      final context = tester.element(find.byType(ChatAdditionalActionsMenu));
      final l10n = AppLocalizations.of(context);
      final chess = find.text(l10n.chess_menuGames);
      if (contact) {
        expect(chess, findsOneWidget);
        expect(tester.getTopLeft(chess).dy,
          greaterThan(tester.getTopLeft(find.text(l10n.settings_quickAnswersTitle)).dy));
        await tester.ensureVisible(chess);
        await tester.tap(chess);
        expect(opened, 1);
      } else {
        expect(chess, findsNothing);
      }
      expect(tester.takeException(), isNull);
    });
  }
}
