import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/portable_app_settings.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/services/backup_import_planner.dart';
import 'package:meshcore_open/services/backup_snapshot.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('opaque extension data survives a backup without entering shared settings', () async {
    const extra = <String, Object?>{'x': {'v': 1, 'items': ['one', 'two']}};
    final settings = AppSettings(enableTimeSeconds: true);
    final source = PortableAppSettings.capture(PortableAppSettings.extension, settings, a: extra);
    final contents = await BackupSnapshot(createdAt: DateTime.utc(2026, 12, 10),
      portableSettings: {PortableAppSettings.extension: source}).encode(password: '');
    final inspected = await const BackupImportPlanner().inspectSections(contents, password: '');
    expect(inspected.invalid, isEmpty);
    final restored = inspected.sections[BackupRestoreSection.portableSettings]!
        .portableSettings[PortableAppSettings.extension]!;
    expect(restored.values['mcoa'], extra);
    expect(restored.mergeInto(AppSettings()).enableTimeSeconds, isTrue);
    expect(restored.mergeInto(AppSettings()).toJson().containsKey('mcoa'), isFalse);
    expect(PortableAppSettings.capture(PortableAppSettings.shared, settings, a: extra)
        .values.containsKey('mcoa'), isFalse);
  });

  test('legacy extension values remain readable; malformed extension is rejected', () {
    expect(PortableAppSettings.read(PortableAppSettings.extension,
      {'enable_time_seconds': true}).values, {'enable_time_seconds': true});
    for (final value in [true, 'bad', <Object?>[], <Object, Object?>{1: 'bad'}]) {
      expect(() => PortableAppSettings.read(PortableAppSettings.extension,
        {'mcoa': value}), throwsFormatException);
    }
  });
}
