import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';

import '../utils/platform_info.dart';

/// Android location requests use the system provider, including the preliminary
/// enabled check. Broken/unavailable Google Location Services must not be reached
/// by that check before a forceLocationManager position request can run.
class PhoneLocationService {
  PhoneLocationService({bool? isAndroid})
      : _isAndroid = isAndroid ?? PlatformInfo.isAndroid;

  static final instance = PhoneLocationService();
  static const _channel = MethodChannel('mco_advanced/phone_location');
  final bool _isAndroid;

  Future<bool> isLocationServiceEnabled() async {
    if (_isAndroid) {
      return await _channel.invokeMethod<bool>('isLocationServiceEnabled') ?? false;
    }
    return Geolocator.isLocationServiceEnabled();
  }

  LocationSettings settings({Duration? timeLimit}) {
    if (_isAndroid) {
      return AndroidSettings(
        forceLocationManager: true,
        accuracy: LocationAccuracy.high,
        distanceFilter: 0,
        timeLimit: timeLimit,
      );
    }
    return LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 0,
      timeLimit: timeLimit,
    );
  }
}
