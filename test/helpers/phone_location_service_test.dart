import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:meshcore_open/helpers/phone_location_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('mco_advanced/phone_location');
  const fusedChannel = MethodChannel('flutter.baseflow.com/geolocator');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late int fusedChecks;

  setUp(() {
    fusedChecks = 0;
    messenger.setMockMethodCallHandler(fusedChannel, (_) async {
      fusedChecks++;
      throw PlatformException(code: 'SERVICE_INVALID');
    });
  });
  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
    messenger.setMockMethodCallHandler(fusedChannel, null);
  });

  for (final enabled in [true, false, null]) {
    test('Android location enabled check uses only the system bridge: $enabled', () async {
      final methods = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        methods.add(call.method);
        return enabled;
      });
      final location = PhoneLocationService(isAndroid: true);
      expect(await location.isLocationServiceEnabled(), enabled ?? false);
      expect(methods, ['isLocationServiceEnabled']);
      expect(fusedChecks, 0);
    });
  }

  test('a system-provider failure does not retry through broken Google services', () async {
    messenger.setMockMethodCallHandler(channel, (_) async {
      throw PlatformException(code: 'location_service_unavailable');
    });
    await expectLater(PhoneLocationService(isAndroid: true).isLocationServiceEnabled(),
        throwsA(isA<PlatformException>()));
    expect(fusedChecks, 0);
  });

  test('a missing native bridge does not fall back to the unsafe enabled check', () async {
    messenger.setMockMethodCallHandler(channel, (_) async => throw MissingPluginException());
    await expectLater(PhoneLocationService(isAndroid: true).isLocationServiceEnabled(),
        throwsA(isA<MissingPluginException>()));
    expect(fusedChecks, 0);
  });

  test('Android one-shot and stream settings force the system LocationManager', () {
    final location = PhoneLocationService(isAndroid: true);
    for (final limit in [null, const Duration(seconds: 15)]) {
      final settings = location.settings(timeLimit: limit);
      expect(settings, isA<AndroidSettings>());
      expect((settings as AndroidSettings).forceLocationManager, isTrue);
      expect(settings.accuracy, LocationAccuracy.high);
      expect(settings.distanceFilter, 0);
      expect(settings.timeLimit, limit);
    }
  });

  test('other platforms retain generic location settings and the timeout', () {
    final location = PhoneLocationService(isAndroid: false);
    final settings = location.settings(timeLimit: const Duration(seconds: 15));
    expect(settings, isNot(isA<AndroidSettings>()));
    expect(settings.accuracy, LocationAccuracy.high);
    expect(settings.distanceFilter, 0);
    expect(settings.timeLimit, const Duration(seconds: 15));
  });
}
