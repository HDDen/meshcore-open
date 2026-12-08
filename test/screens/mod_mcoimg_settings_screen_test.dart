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
import 'package:meshcore_open/screens/mod_mcoimg_settings_screen.dart';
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
    testWidgets('MCOimg settings open separately and persist controls ($language)', (tester) async {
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
        expect(find.text(l10n.settings_modSettingsVisualShowMCOimgResolution), findsNothing);
        final entry = find.byKey(const ValueKey('mod-mcoimg-settings'));
        await tester.scrollUntilVisible(entry, 200,
          scrollable: find.descendant(of: find.byType(ListView),
            matching: find.byType(Scrollable)).first);
        expect(tester.widget<ListTile>(entry).title,
          isA<Text>().having((text) => text.data, 'title', l10n.settings_modSettingsMCOimgSettings));
        await tester.tap(entry);
        await tester.pumpAndSettle();
        expect(find.byType(ModMcoimgSettingsScreen), findsOneWidget);
        expect(settings.settings.toJson(), before);
        final list = tester.widget<ListView>(find.byKey(const ValueKey('mod-mcoimg-settings-list')));
        final cards = (list.childrenDelegate as SliverChildListDelegate).children.cast<MeshCard>();
        expect(cards, hasLength(9));
        final toggles = cards.map((card) => card.child).whereType<SwitchListTile>().toList();
        expect(toggles, hasLength(6));
        final reads = <bool Function(AppSettings)>[
          (s) => s.showMcoImageResolution,
          (s) => s.showMcoImageFormat,
          (s) => s.showMcoImageAlgorithm,
          (s) => s.showMcoImageBytes,
          (s) => s.showMcoImagePackReplacements,
          (s) => s.mcoImageScaleNearestNeighbor,
        ];
        for (var i = 0; i < toggles.length; i++) {
          expect(toggles[i].value, reads[i](settings.settings));
          toggles[i].onChanged!(!toggles[i].value);
          await tester.pumpAndSettle();
          expect(reads[i](settings.settings), !toggles[i].value);
        }
        final sliders = cards.map((card) => card.child).whereType<Column>()
            .expand((column) => column.children.whereType<Slider>()).toList();
        expect(sliders, hasLength(3));
        sliders[0].onChanged!(2.3);
        await tester.pumpAndSettle();
        sliders[1].onChanged!(70);
        await tester.pumpAndSettle();
        sliders[2].onChanged!(4);
        await tester.pumpAndSettle();
        final stored = AppSettingsService();
        try {
          await stored.loadSettings();
          for (final read in reads) {
            expect(read(stored.settings), read(settings.settings));
          }
          expect(stored.settings.mcoImageReplacementsScale, 2.3);
          expect(stored.settings.mcoImageReplacementsLottieScalePercent, 70);
          expect(stored.settings.mcoImageReplacementsSharpness, 4);
        } finally {
          stored.dispose();
        }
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
