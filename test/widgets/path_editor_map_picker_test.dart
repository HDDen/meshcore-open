import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/widgets/path_editor_sheet.dart';

void main() {
  for (final locale in ['en', 'ru']) {
    for (final width in [1, 2, 3]) {
      testWidgets('map selection fills and expands HEX ($locale, width=$width)', (tester) async {
        final initial = List.filled(width, 0x11);
        final selected = Uint8List.fromList([
          ...List.filled(width, 0xAA), ...List.filled(width, 0xBB),
        ]);
        Uint8List? received;
        await tester.pumpWidget(MaterialApp(locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: Builder(builder: (context) => TextButton(
            onPressed: () async {
              received = await PathEditorSheet.show(context,
                availableContacts: const [], initialPath: initial,
                pathHashByteWidth: width,
                mapPicker: (context, path, hashWidth) {
                  expect(path, initial);
                  expect(hashWidth, width);
                  return Navigator.of(context).push<Uint8List>(MaterialPageRoute(
                    builder: (context) => Scaffold(body: TextButton(
                      onPressed: () => Navigator.pop(context, selected),
                      child: const Text('Close map')))));
                });
            }, child: const Text('Open editor'))))));
        await tester.tap(find.text('Open editor'));
        await tester.pumpAndSettle();
        final l10n = AppLocalizations.of(tester.element(find.byType(PathEditorSheet)));
        expect(find.byWidgetPredicate((w) => w is TextField &&
            w.decoration?.labelText == l10n.pathEditor_hexLabel), findsNothing);
        await tester.tap(find.byKey(const ValueKey('path-editor-pick-map')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Close map'));
        await tester.pumpAndSettle();
        final hex = find.byWidgetPredicate((w) => w is TextField &&
            w.decoration?.labelText == l10n.pathEditor_hexLabel);
        expect(hex, findsOneWidget);
        expect(tester.widget<TextField>(hex).controller!.text,
            '${List.filled(width, 'AA').join()},${List.filled(width, 'BB').join()}');
        await tester.tap(find.widgetWithText(FilledButton, l10n.pathEditor_usePath));
        await tester.pumpAndSettle();
        expect(received, selected);
      });
    }
  }

  testWidgets('cancelling map preserves an empty editor and collapsed HEX', (tester) async {
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: PathEditorSheet(availableContacts: const [],
        pathHashByteWidth: 2, mapPicker: (_, path, width) async {
          expect(path, isEmpty);
          expect(width, 2);
          return null;
        }))));
    await tester.tap(find.byKey(const ValueKey('path-editor-pick-map')));
    await tester.pumpAndSettle();
    final l10n = AppLocalizations.of(tester.element(find.byType(PathEditorSheet)));
    expect(find.byWidgetPredicate((w) => w is TextField &&
        w.decoration?.labelText == l10n.pathEditor_hexLabel), findsNothing);
    expect(find.text(l10n.pathEditor_noHops), findsOneWidget);
  });
}
