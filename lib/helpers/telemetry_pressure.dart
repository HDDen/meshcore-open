import '../l10n/app_localizations.dart';
import '../models/telemetry_pressure_unit.dart';

/// Cayenne LPP pressure stays in hPa; only the displayed value is converted.
String formatTelemetryPressure(
  AppLocalizations l10n,
  Object? value,
  String hpaText,
  TelemetryPressureUnit unit,
) {
  if (unit == TelemetryPressureUnit.hPa || value is! num || !value.isFinite) {
    return l10n.telemetry_pressureValue(hpaText);
  }
  // Conventional millimetre of mercury: 1 mmHg = 133.322387415 Pa.
  final mmHg = (value * 100 / 133.322387415).toStringAsFixed(2);
  return unit == TelemetryPressureUnit.mmHg
      ? l10n.telemetry_pressureMmHgValue(mmHg)
      : l10n.telemetry_pressureCombinedValue(mmHg, hpaText);
}
