import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_send_route.dart';
import 'package:meshcore_open/storage/channel_route_store.dart';
import 'package:meshcore_open/storage/channel_route_history_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/channel_route_control.dart';
import 'package:meshcore_open/widgets/channel_routing_sheet.dart';
import 'package:meshcore_open/widgets/path_editor_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    PrefsManager.reset();
    SharedPreferences.setMockInitialValues({});
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);
  final channel = Channel(index: 3, name: 'Test',
      psk: Uint8List.fromList(List.generate(16, (i) => i + 1)));

  Future<void> pump(WidgetTester tester, String locale,
      {int width = 2, VoidCallback? parentTap}) async {
    tester.view.physicalSize = const Size(1000, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(locale: Locale(locale),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Builder(builder: (context) => GestureDetector(
        onTap: parentTap,
        child: ChannelRouteControl(channel: channel, onEdit: () {
          ChannelRoutingSheet.show(context, channel: channel,
              contacts: const [], defaultHashWidth: width);
        }))))));
    await tester.tap(find.byKey(const ValueKey('channel-route-open')));
    await tester.pumpAndSettle();
  }

  Future<void> save(WidgetTester tester) async {
    final button = find.byKey(const ValueKey('channel-route-save'));
    final scroll = find.descendant(of: find.byType(ChannelRoutingSheet),
        matching: find.byType(Scrollable)).first;
    if (button.evaluate().isNotEmpty) {
      await tester.ensureVisible(button);
    } else {
      await tester.scrollUntilVisible(button, 150, scrollable: scroll);
    }
    await tester.pumpAndSettle();
    expect(button.hitTestable(), findsOneWidget);
    await tester.tap(button);
    // SharedPreferences can finish on the real event queue after the last
    // scheduled frame. Wait for the save contract (the sheet closes), not
    // just for animations to settle, before reading persisted settings.
    for (var attempt = 0; attempt < 100; attempt++) {
      await tester.runAsync(() => Future<void>.delayed(
          const Duration(milliseconds: 10)));
      await tester.pump();
      if (find.byType(ChannelRoutingSheet).evaluate().isEmpty) break;
    }
    await tester.pumpAndSettle();
    expect(find.byType(ChannelRoutingSheet), findsNothing,
        reason: 'Save must finish persistence and close the routing sheet');
  }

  for (final locale in ['en', 'ru']) {
    testWidgets('route control wins header tap and zero-hop persists ($locale)', (tester) async {
      var parent = 0;
      await pump(tester, locale, parentTap: () { parent++; });
      expect(parent, 0);
      expect(find.byType(ChannelRoutingSheet), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('channel-route-direct')));
      await save(tester);
      expect(find.byType(ChannelRoutingSheet), findsNothing);
      final stored = ChannelRouteStore().load(channel)!;
      expect(stored.hopCount, 0);
      expect(stored.hashWidth, 2);
      final text = tester.widget<Text>(find.byKey(const ValueKey('channel-route-open')));
      expect(text.style!.decorationStyle, TextDecorationStyle.dotted);
      expect(text.data, AppLocalizations.of(tester.element(
          find.byType(ChannelRouteControl))).chat_hopsCount(0));
    });
  }

  testWidgets('save and cancel stay visible while route history scrolls', (tester) async {
    final history = ChannelRouteHistoryStore();
    for (var i = 1; i <= 12; i++) {
      await history.remember(channel.storageId!,
          ChannelSendRoute.direct(hashWidth: 2, bytes: [i, i + 1]));
    }
    await pump(tester, 'en');
    tester.view.physicalSize = const Size(400, 600);
    await tester.pumpAndSettle();
    final saveButton = find.byKey(const ValueKey('channel-route-save'));
    final cancelButton = find.widgetWithText(TextButton, 'Cancel');
    expect(saveButton.hitTestable(), findsOneWidget);
    expect(cancelButton.hitTestable(), findsOneWidget);
    final before = tester.getRect(saveButton);
    final list = find.descendant(of: find.byType(ChannelRoutingSheet),
        matching: find.byType(ListView));
    await tester.drag(list, const Offset(0, -350));
    await tester.pumpAndSettle();
    expect(tester.getRect(saveButton), before);
    expect(saveButton.hitTestable(), findsOneWidget);
    expect(cancelButton.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(cancelButton);
    await tester.pumpAndSettle();
    expect(find.byType(ChannelRoutingSheet), findsNothing);
  });

  testWidgets('history selects a confirmed route and survives Flood and deletion', (tester) async {
    final route = ChannelSendRoute.direct(hashWidth: 3, bytes: [1, 2, 3, 4, 5, 6]);
    final history = ChannelRouteHistoryStore();
    await history.remember(channel.storageId!, route, confirmed: true);
    await pump(tester, 'en', width: 1);
    final entry = find.byKey(ValueKey('channel-route-history:${route.encode()}'));
    final scroll = find.descendant(of: find.byType(ChannelRoutingSheet),
        matching: find.byType(Scrollable)).first;
    await tester.scrollUntilVisible(entry, 150, scrollable: scroll);
    await tester.pumpAndSettle();
    await tester.tap(entry);
    await tester.pumpAndSettle();
    await save(tester);
    expect(ChannelRouteStore().load(channel)!.encode(), route.encode());

    await pump(tester, 'en');
    await tester.tap(find.byKey(const ValueKey('channel-route-flood')));
    await save(tester);
    expect(ChannelRouteStore().load(channel), isNull);
    expect(history.load(channel.storageId!).single.confirmedAt, isNotNull);

    await pump(tester, 'en');
    await tester.scrollUntilVisible(entry, 150, scrollable: scroll);
    await tester.pumpAndSettle();
    final remove = find.descendant(of: entry, matching: find.byType(IconButton));
    await tester.tap(remove);
    await tester.pumpAndSettle();
    expect(history.load(channel.storageId!), isEmpty);
    expect(entry, findsNothing);
  });

  testWidgets('manual editor preserves stored width despite another radio width', (tester) async {
    await ChannelRouteStore().save(channel,
        ChannelSendRoute.direct(hashWidth: 2, bytes: [0xAA, 0xBB]));
    await pump(tester, 'en', width: 3);
    await tester.tap(find.byKey(const ValueKey('channel-route-manual')));
    await tester.pumpAndSettle();
    expect(tester.widget<PathEditorSheet>(find.byType(PathEditorSheet))
        .pathHashByteWidth, 2);
    final l10n = AppLocalizations.of(tester.element(find.byType(PathEditorSheet)));
    await tester.tap(find.text(l10n.pathEditor_advancedHex));
    await tester.pumpAndSettle();
    final hex = find.byWidgetPredicate((w) => w is TextField &&
        w.decoration?.labelText == l10n.pathEditor_hexLabel);
    await tester.enterText(hex, '0102,0304');
    await tester.pumpAndSettle();
    final usePath = find.widgetWithText(FilledButton, l10n.pathEditor_usePath);
    expect(tester.widget<FilledButton>(usePath).onPressed, isNotNull);
    await tester.pump();
    await tester.tap(usePath);
    await tester.pumpAndSettle();
    expect(find.byType(PathEditorSheet), findsNothing);
    final currentPath = tester.widget<SelectableText>(find.byKey(
        const ValueKey('channel-route-current-path'))).data!;
    expect(currentPath, contains('0102'));
    expect(currentPath, contains('0304'));
    await save(tester);
    final route = ChannelRouteStore().load(channel)!;
    expect(route.hashWidth, 2);
    expect(route.bytes, [1, 2, 3, 4]);
  });

  testWidgets('cancel keeps valid settings; corrupt route automatically resets to Flood', (tester) async {
    final store = ChannelRouteStore();
    final route = ChannelSendRoute.direct(hashWidth: 3, bytes: [1, 2, 3]);
    await store.save(channel, route);
    await pump(tester, 'en');
    await tester.tap(find.byKey(const ValueKey('channel-route-flood')));
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(store.load(channel)!.encode(), route.encode());
    await tester.pumpWidget(const SizedBox.shrink());
    await PrefsManager.instance.setString(
        '${ChannelRouteStore.keyPrefix}${channel.storageId}', '{bad');
    await pump(tester, 'en');
    final button = tester.widget<FilledButton>(find.byKey(
        const ValueKey('channel-route-save')));
    expect(button.onPressed, isNotNull);
    expect(store.load(channel), isNull);
    expect(PrefsManager.instance.containsKey(
        '${ChannelRouteStore.keyPrefix}${channel.storageId}'), isFalse);
    expect(tester.widget<ListTile>(find.byKey(
        const ValueKey('channel-route-flood'))).selected, isTrue);
    // Recovery must persist without an explicit Save or mode selection.
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(store.load(channel), isNull);
    expect(find.text('Flood'), findsOneWidget);
  });
}
