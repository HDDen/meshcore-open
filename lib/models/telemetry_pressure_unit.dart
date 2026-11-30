enum TelemetryPressureUnit {
  hPa,
  mmHg,
  combined;

  static TelemetryPressureUnit? tryParse(Object? value) {
    for (final unit in values) {
      if (unit.name == value) {
        return unit;
      }
    }
    return null;
  }

  static TelemetryPressureUnit fromJson(Object? value) => tryParse(value) ?? hPa;
}
