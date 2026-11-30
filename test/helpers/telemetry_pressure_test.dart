import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/telemetry_pressure.dart';
import 'package:meshcore_open/l10n/app_localizations_en.dart';
import 'package:meshcore_open/l10n/app_localizations_ru.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/models/app_settings_backup.dart';
import 'package:meshcore_open/models/telemetry_pressure_unit.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  test('old and unknown settings default to hPa', () {
    expect(AppSettings().telemetryPressureUnit, TelemetryPressureUnit.hPa);
    expect(AppSettings.fromJson({}).telemetryPressureUnit, TelemetryPressureUnit.hPa);
    expect(AppSettings.fromJson({'telemetry_pressure_unit': 'invalid'}).telemetryPressureUnit,
        TelemetryPressureUnit.hPa);
  });

  for (final unit in TelemetryPressureUnit.values) {
    test('pressure preference survives JSON, persistence and display backup: $unit', () async {
      final settings = AppSettings(telemetryPressureUnit: unit);
      expect(AppSettings.fromJson(settings.toJson()).telemetryPressureUnit, unit);
      expect(settings.copyWith(showHops: false).telemetryPressureUnit, unit);
      final service = AppSettingsService();
      final restored = AppSettingsService();
      addTearDown(service.dispose);
      addTearDown(restored.dispose);
      await service.updateSettings(settings);
      await restored.loadSettings();
      expect(restored.settings.telemetryPressureUnit, unit);
      final backup = AppSettingsBackup.fromJson(AppSettingsBackup.capture(settings).toJson());
      expect(backup.preview(AppSettings()).applyTo(AppSettings())!.telemetryPressureUnit, unit);
    });
  }

  test('conversion preserves hPa formatting and formats both languages', () {
    final en = AppLocalizationsEn();
    final ru = AppLocalizationsRu();
    expect(formatTelemetryPressure(en, 1013.25, '1013.25', TelemetryPressureUnit.hPa),
        '1013.25 hPa');
    expect(formatTelemetryPressure(ru, 1013.25, '1013.25', TelemetryPressureUnit.mmHg),
        '760.00 мм рт ст');
    expect(formatTelemetryPressure(en, 1013.25, '1013.25', TelemetryPressureUnit.combined),
        '760.00 mmHg (1013.25 hPa)');
    expect(formatTelemetryPressure(ru, 1000, '1000', TelemetryPressureUnit.combined),
        '750.06 мм рт ст (1000 гПа)');
    expect(formatTelemetryPressure(en, 0, '0', TelemetryPressureUnit.mmHg), '0.00 mmHg');
    expect(formatTelemetryPressure(en, null, 'N/A', TelemetryPressureUnit.combined), 'N/A hPa');
  });
}
