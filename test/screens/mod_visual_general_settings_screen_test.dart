import 'dart:convert';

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
import 'package:meshcore_open/screens/mod_settings_screen.dart';
import 'package:meshcore_open/screens/mod_visual_general_settings_screen.dart';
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
typedef _Toggle = ({String label, bool Function(AppSettings) read});
List<_Toggle> _toggles(AppLocalizations l10n) => [
  (label: l10n.settings_modSettingsHideChInd, read: (s) => s.hideChannelIndexIndicator),
  (label: l10n.settings_modSettingsShowChannelPreviewSender, read: (s) => s.showChannelPreviewSender),
  (label: l10n.settings_modSettingsHideChannelMute, read: (s) => s.hideChannelMuteButton),
  (label: l10n.settings_modSettingsHideRadioStats, read: (s) => s.hideRadioStatsButton),
  (label: l10n.settings_modSettingsSNRindicatorAllRepActivity, read: (s) => s.snrIndicatorAllRepActivity),
  (label: l10n.settings_modSettingsVisualHideMapZoomControls, read: (s) => s.hideMapZoomControls),
  (label: l10n.settings_modSettingsMessagingShowCompressionRatio, read: (s) => s.showCompressionRatio),
  (label: l10n.settings_modSettingsMessagingCompressionRatioWithSendername, read: (s) => s.compressionRatioWithSenderName),
  (label: l10n.settings_modSettingsVisualShowMsgRegion, read: (s) => s.showMessageRegion),
  (label: l10n.settings_modSettingsVisualChannelsUnreadSorting, read: (s) => s.channelsUnreadSorting),
  (label: l10n.settings_modSettingsDPIchangeToIcons, read: (s) => s.uiScaleApplyToIcons),
  (label: l10n.settings_modSettingsMonochromeSenderNames, read: (s) => s.monochromeSenderNames),
];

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
    testWidgets('visual General opens separately and preserves all settings and callbacks ($language)', (tester) async {
      final settings = AppSettingsService();
      final radio = MeshCoreConnector();
      final sections = _Sections();
      try {
        await settings.updateSettings(settings.settings.copyWith(
          hideChannelIndexIndicator: true, showMessageRegion: false,
          uiScale: 1.1, senderNameScalePercent: 150));
        final before = settings.settings;
        await tester.pumpWidget(MultiProvider(providers: [
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<MeshCoreConnector>.value(value: radio),
          ChangeNotifierProvider<SettingsSectionsService>.value(value: sections),
        ], child: MaterialApp(locale: Locale(language),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ModSettingsScreen())));
        final entry = find.byKey(const ValueKey('mod-visual-general'));
        await tester.ensureVisible(entry);
        final l10n = AppLocalizations.of(tester.element(entry));
        expect(tester.widget<Text>(find.descendant(of: entry,
          matching: find.text(l10n.settings_modSettingsGeneral))).data, l10n.settings_modSettingsGeneral);
        expect(find.text(l10n.settings_modSettingsHideChInd), findsNothing);
        await tester.tap(entry);
        await tester.pumpAndSettle();
        expect(find.byType(ModVisualGeneralSettingsScreen), findsOneWidget);
        expect(settings.settings.toJson(), before.toJson(), reason: 'Opening the route must not rewrite settings');
        final list = find.byKey(const ValueKey('mod-visual-general-list'));
        final delegate = tester.widget<ListView>(list).childrenDelegate as SliverChildListDelegate;
        expect(delegate.children.whereType<MeshCard>(), hasLength(13));
        final scrollable = find.descendant(of: list, matching: find.byType(Scrollable)).first;
        Future<void> reveal(Finder target) async {
          await tester.scrollUntilVisible(target, 220, scrollable: scrollable, maxScrolls: 30);
          await tester.ensureVisible(target);
          await tester.pumpAndSettle();
        }
        for (final option in _toggles(l10n)) {
          final tile = find.widgetWithText(SwitchListTile, option.label);
          await reveal(tile);
          expect(tester.widget<SwitchListTile>(tile).value, option.read(before));
          await tester.tap(tile);
          await tester.pumpAndSettle();
          expect(option.read(settings.settings), !option.read(before), reason: option.label);
        }
        final dpi = find.byKey(const ValueKey('mod-visual-dpi'));
        // The last switch is below DPI: rewind before looking for that slider.
        tester.state<ScrollableState>(scrollable).position.jumpTo(0);
        await reveal(dpi);
        expect(tester.widget<Slider>(dpi).value, 1.1);
        tester.widget<Slider>(dpi).onChanged!(1.25);
        await tester.pumpAndSettle();
        expect(settings.settings.uiScale, 1.25);
        expect(tester.widget<Slider>(dpi).value, 1.25);
        final name = find.byKey(const ValueKey('mod-visual-sender-name-scale'));
        await reveal(name);
        final selected = AppSettings.senderNameScaleOptions.indexOf(175);
        expect(selected, greaterThanOrEqualTo(0));
        tester.widget<Slider>(name).onChanged!(selected.toDouble());
        await tester.pumpAndSettle();
        expect(settings.settings.senderNameScalePercent, 175);
        expect(tester.widget<Slider>(name).value, selected.toDouble());
        final stored = PrefsManager.instance.getString('app_settings');
        expect(stored, isNotNull);
        final restored = AppSettings.fromJson(jsonDecode(stored!) as Map<String, dynamic>);
        for (final option in _toggles(l10n)) {
          expect(option.read(restored), option.read(settings.settings), reason: option.label);
        }
        expect(restored.uiScale, 1.25);
        expect(restored.senderNameScalePercent, 175);
        final context = tester.element(find.byType(ModVisualGeneralSettingsScreen));
        await tester.tap(find.byTooltip(MaterialLocalizations.of(context).backButtonTooltip));
        await tester.pumpAndSettle();
        expect(find.byType(ModVisualGeneralSettingsScreen), findsNothing);
        expect(entry, findsOneWidget);
        expect(settings.settings.senderNameScalePercent, 175);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        sections.dispose();
        settings.dispose();
        radio.dispose();
        await tester.pump(Duration.zero);
      }
    });
  }
}
