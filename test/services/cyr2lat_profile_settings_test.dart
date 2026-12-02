import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meshcore_open/helpers/cyr2lat.dart';
import 'package:meshcore_open/helpers/cyr2lat_settings_session.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';

class _NoDirectory extends PathProviderPlatform {
  @override
  Future<String?> getApplicationSupportPath() async =>
      throw MissingPluginException('Synthetic profile preferences');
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
  tearDown(() {
    PrefsManager.reset();
    Cyr2Lat.setCharMap(Cyr2Lat.defaultCharMap);
  });

  for (final standard in AppSettings.standardCyr2LatProfiles) {
    test('built-in ${standard.id} edits survive copying and JSON reload', () {
      final edited = standard.copyWith(name: 'Edited profile', charMap: {'ж': 'test-zh'});
      final settings = AppSettings(cyr2latProfiles: [edited]);
      final copied = settings.copyWith(showMcoImageBytes: false);
      final loaded = AppSettings.fromJson(copied.toJson());
      final actual = loaded.cyr2latProfiles.singleWhere((p) => p.id == standard.id);
      expect(actual.name, edited.name);
      expect(actual.charMap, edited.charMap);
      expect(loaded.cyr2latProfiles.map((p) => p.id),
        AppSettings.standardCyr2LatProfiles.map((p) => p.id));
      expect(AppSettings.standardCyr2LatProfiles.singleWhere((p) => p.id == standard.id).charMap,
        standard.charMap, reason: 'Factory rules must remain independent of overrides');
    });
  }

  testWidgets('delete stays hidden during a visit and restores factory rules on reentry', (tester) async {
    final service = AppSettingsService();
    final custom = Cyr2LatProfile(id: 'test-custom', name: 'Custom', charMap: {'я': 'test-ya'});
    Widget page({required bool settings}) => ChangeNotifierProvider<AppSettingsService>.value(
      value: service,
      child: MaterialApp(home: settings
          ? const Cyr2LatSettingsSession(child: SizedBox()) : const SizedBox()),
    );
    try {
      await service.addCyr2LatProfile(custom);
      final original = service.getCyr2LatProfileById('default')!;
      await service.updateCyr2LatProfile(original.copyWith(name: 'Edited', charMap: {'ж': 'test-zh'}));
      await service.setSelectedCyr2LatProfile('default');
      final loaded = AppSettingsService();
      try {
        await loaded.loadSettings();
        expect(loaded.getCyr2LatProfileById('default')!.charMap, {'ж': 'test-zh'});
        expect(loaded.getCyr2LatProfileById('default')!.name, 'Edited');
      } finally {
        loaded.dispose();
      }
      await tester.pumpWidget(page(settings: true));
      await tester.pumpAndSettle();
      expect(service.getCyr2LatProfileById('default')!.name, 'Edited');
      await service.removeCyr2LatProfile('default');
      await service.removeCyr2LatProfile(custom.id);
      await service.setShowMcoImageBytes(!service.settings.showMcoImageBytes);
      await tester.pumpAndSettle();
      expect(service.getCyr2LatProfileById('default'), isNull);
      expect(service.getCyr2LatProfileById(custom.id), isNull);
      expect(service.getSelectedCyr2LatProfile().id, isNot('default'));
      expect(service.settings.cyr2latProfiles.map((p) => p.id),
        contains(service.settings.selectedCyr2latProfileId));
      final restarted = AppSettings.fromJson(service.settings.toJson());
      expect(restarted.cyr2latProfiles.singleWhere((p) => p.id == 'default').charMap,
        original.charMap);
      expect(restarted.cyr2latProfiles.any((p) => p.id == custom.id), isFalse);

      await tester.pumpWidget(page(settings: false));
      await tester.pumpWidget(page(settings: true));
      await tester.pumpAndSettle();
      expect(service.getCyr2LatProfileById('default')!.name, original.name);
      expect(service.getCyr2LatProfileById('default')!.charMap, original.charMap);
      expect(service.getCyr2LatProfileById(custom.id), isNull);
      expect(service.settings.cyr2latProfiles.map((p) => p.id),
        AppSettings.standardCyr2LatProfiles.map((p) => p.id));

      await service.removeCyr2LatProfile('default');
      await service.removeCyr2LatProfile('cyrillic_extended');
      await service.removeCyr2LatProfile('cyrillic_transliteration');
      expect(service.settings.cyr2latProfiles, hasLength(1),
        reason: 'The last profile cannot be deleted');
      expect(tester.takeException(), isNull);
    } finally {
      await tester.pumpWidget(const SizedBox.shrink());
      service.dispose();
    }
  });
}
