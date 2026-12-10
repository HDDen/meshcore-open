import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/widgets/chat_additional_actions_menu.dart';

void main() {
  testWidgets('chess opens after the composer button is replaced while its menu is open', (tester) async {
    var showButton = true;
    var opened = 0;
    late StateSetter rebuild;
    void noop() {}
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: StatefulBuilder(builder: (context, setState) {
        rebuild = setState;
        return Scaffold(body: showButton ? ChatAdditionalActionsButton(
          canvasActive: false,
          onSendSelfContact: noop, onSendMyLocation: noop, onSendContact: noop,
          onPickLocationFromMap: noop, onOpenQuickAnswers: noop,
          onSendGif: noop, onOpenCanvas: noop, onOpenMcoImageGallery: noop,
          onOpenChess: () { opened++; },
        ) : const SizedBox.shrink());
      }),
    ));
    await tester.tap(find.byType(ChatAdditionalActionsButton));
    await tester.pumpAndSettle();
    rebuild(() { showButton = false; });
    await tester.pump();
    final menu = tester.element(find.byType(ChatAdditionalActionsMenu));
    final chess = find.text(AppLocalizations.of(menu).chess_menuGames);
    await tester.ensureVisible(chess);
    await tester.tap(chess);
    await tester.pumpAndSettle();
    expect(opened, 1);
    expect(find.byType(ChatAdditionalActionsMenu), findsNothing);
    expect(tester.takeException(), isNull);
  });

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
