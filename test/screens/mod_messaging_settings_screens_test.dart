import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mco_service/mco_service.dart' show SettingsSectionsService;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/helpers/settings_navigation_target.dart';
import 'package:meshcore_open/screens/mod_settings_screen.dart';
import 'package:meshcore_open/screens/mod_messaging_general_settings_screen.dart';
import 'package:meshcore_open/screens/adaptive_tx_power_settings_screen.dart';
import 'package:meshcore_open/screens/additional_identity_settings_screen.dart';
import 'package:meshcore_open/widgets/targeted_settings_list.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';

class _NoDirectory extends PathProviderPlatform {
  @override
  Future<String?> getApplicationSupportPath() async =>
      throw MissingPluginException('Synthetic visual preferences');
}
class _Sections extends ChangeNotifier implements SettingsSectionsService {
  @override
  List<Widget> modSettingsSections(BuildContext context, {List<String> a = const []}) => const [];
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late PathProviderPlatform originalPaths;
  setUpAll(() {
    originalPaths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _NoDirectory();
  });
  tearDownAll(() => PathProviderPlatform.instance = originalPaths);
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  for (final language in ['en', 'ru']) {
    testWidgets('messaging routes preserve preferences and dependent controls ($language)', (tester) async {
      final settings = AppSettingsService();
      final radio = MeshCoreConnector();
      final sections = _Sections();
      try {
        final before = settings.settings.toJson();
        await tester.pumpWidget(MultiProvider(providers: [
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
          ChangeNotifierProvider<SettingsSectionsService>.value(value: sections),
        ], child: MaterialApp(locale: Locale(language),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ModSettingsScreen())));
        final l10n = AppLocalizations.of(tester.element(find.byType(ModSettingsScreen)));
        final parent = tester.widget<TargetedSettingsList>(find.byType(TargetedSettingsList));
        final messaging = parent.children.indexWhere((w) =>
            w is SectionHeader && w.label == l10n.settings_modSettingsMessaging);
        final labels = parent.children.skip(messaging + 1).take(3).map((w) =>
            (((w as MeshCard).child as ListTile).title as Text).data).toList();
        expect(labels, [l10n.settings_modSettingsGeneral, l10n.adaptiveTxPower,
          l10n.extraKeys_settingsTitle]);
        expect(find.text(l10n.settings_modSettingsIncomingQuoteAsMentions), findsNothing);
        await tester.tap(find.byKey(const ValueKey('mod-messaging-general')));
        await tester.pumpAndSettle();
        expect(find.byType(ModMessagingGeneralSettingsScreen), findsOneWidget);
        expect(settings.settings.toJson(), before);
        final list = find.byKey(const ValueKey('mod-messaging-general-list'));
        final scroll = find.descendant(of: list, matching: find.byType(Scrollable)).first;
        Future<void> reveal(Finder target, {double delta = 240}) async {
          await tester.scrollUntilVisible(target, delta, scrollable: scroll, maxScrolls: 40);
          await tester.ensureVisible(target);
          await tester.pumpAndSettle();
        }
        final quotes = find.widgetWithText(SwitchListTile, l10n.settings_modSettingsExactQuote);
        await reveal(quotes);
        if (!settings.settings.exactQuote) {
          await tester.tap(quotes);
          await tester.pumpAndSettle();
        }
        final limit = find.byType(TextField);
        await reveal(limit);
        await tester.enterText(limit, '42');
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pumpAndSettle();
        expect(settings.settings.exactQuoteLimit, 42);
        await reveal(quotes, delta: -240);
        await tester.tap(quotes);
        await tester.pumpAndSettle();
        expect(find.byType(TextField), findsNothing);
        expect(settings.settings.exactQuoteLimit, 42);
        final dedup = find.byType(DropdownButtonFormField<bool>);
        await settings.setSharedMessageHistoryMode(SharedMessageHistoryMode.disabled);
        await tester.pumpAndSettle();
        await reveal(dedup);
        expect(tester.widget<DropdownButtonFormField<bool>>(dedup).onChanged, isNull);
        await settings.setSharedMessageHistoryMode(SharedMessageHistoryMode.channels);
        await tester.pumpAndSettle();
        tester.widget<DropdownButtonFormField<bool>>(dedup).onChanged!(true);
        await tester.pumpAndSettle();
        expect(settings.settings.channelHistoryDeduplicationEnabled, isTrue);
        await settings.setSharedMessageHistoryMode(SharedMessageHistoryMode.disabled);
        await tester.pumpAndSettle();
        expect(settings.settings.channelHistoryDeduplicationEnabled, isFalse);
        final routing = find.byKey(const ValueKey('channel-routing-enabled'));
        await reveal(routing);
        expect(tester.widget<SwitchListTile>(routing).value, isTrue);
        await tester.tap(routing);
        await tester.pumpAndSettle();
        expect(settings.settings.channelRoutingEnabled, isFalse);
        expect(tester.widget<SwitchListTile>(routing).value, isFalse);
        await tester.tap(routing);
        await tester.pumpAndSettle();
        expect(settings.settings.channelRoutingEnabled, isTrue);

        Navigator.of(tester.element(find.byType(ModMessagingGeneralSettingsScreen))).pop();
        await tester.pumpAndSettle();
        final parentScroll = find.descendant(
          of: find.byType(TargetedSettingsList),
          matching: find.byType(Scrollable),
        ).first;
        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('mod-additional-identities')), 200,
          scrollable: parentScroll,
        );
        await tester.tap(find.byKey(const ValueKey('mod-additional-identities')));
        await tester.pumpAndSettle();
        expect(find.byType(AdditionalIdentitySettingsScreen), findsOneWidget);
        final prompt = find.widgetWithText(SwitchListTile, l10n.extraKeys_importNodePromptEnabled);
        final oldPrompt = settings.settings.nodeIdentityImportPromptEnabled;
        await tester.tap(prompt);
        await tester.pumpAndSettle();
        expect(settings.settings.nodeIdentityImportPromptEnabled, !oldPrompt);
        expect(tester.widget<ListTile>(find.widgetWithText(ListTile, l10n.extraKeys_manage)).onTap, isNotNull);
        final stored = AppSettingsService();
        try {
          await stored.loadSettings();
          expect(stored.settings.nodeIdentityImportPromptEnabled, !oldPrompt);
          expect(stored.settings.exactQuoteLimit, 42);
        } finally {
          stored.dispose();
        }
        Navigator.of(tester.element(find.byType(AdditionalIdentitySettingsScreen))).pop();
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.byKey(SettingsNavigationTarget.adaptiveTxPower.key), -200,
          scrollable: parentScroll,
        );
        await tester.tap(find.byKey(SettingsNavigationTarget.adaptiveTxPower.key));
        await tester.pumpAndSettle();
        expect(find.byType(AdaptiveTxPowerSettingsScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        radio.dispose();
        sections.dispose();
        settings.dispose();
      }
    });
  }
}
