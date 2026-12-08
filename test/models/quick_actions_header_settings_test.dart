import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/models/quick_actions_header_settings.dart';

void main() {
  test('explicitly saved icon and refresh interval remain unchanged', () {
    final header = QuickActionsHeaderSettings.fromJson({
      'display': 'icon', 'intervals_ms': {'noise': 2000},
    });
    expect(header.display, QuickActionsHeaderDisplay.icon);
    expect(header.intervalMsFor(QuickActionsHeaderDisplay.noise), 2000);
    expect(const QuickActionsHeaderSettings.defaults().display,
        QuickActionsHeaderDisplay.noise);
    expect(QuickActionsHeaderSettings().intervalMsFor(QuickActionsHeaderDisplay.noise),
        10000);
  });
  test('new and legacy settings default to noise with a ten-second interval', () {
    final header = AppSettings.fromJson({}).quickActionsHeader;
    expect(header.display, QuickActionsHeaderDisplay.noise);
    expect(header.intervalMsFor(QuickActionsHeaderDisplay.noise), 10000);
  });

  test('all seven steps survive storage and mode changes independently of popup buttons', () {
    expect(QuickActionsHeaderSettings.allowedIntervalsMs, [500, 1000, 2000, 3000, 5000, 7000, 10000]);
    final base = AppSettings();
    for (final milliseconds in QuickActionsHeaderSettings.allowedIntervalsMs) {
      final header = QuickActionsHeaderSettings(display: QuickActionsHeaderDisplay.noise)
          .withInterval(QuickActionsHeaderDisplay.noise, milliseconds);
      final restored = AppSettings.fromJson(jsonDecode(jsonEncode(
        base.copyWith(quickActionsHeader: header).toJson(),
      )) as Map<String, dynamic>);
      expect(restored.quickActionsHeader.display, QuickActionsHeaderDisplay.noise);
      expect(restored.quickActionsHeader.intervalMsFor(QuickActionsHeaderDisplay.noise), milliseconds);
      expect(restored.quickActions.toJson(), base.quickActions.toJson());
      final icon = header.copyWith(display: QuickActionsHeaderDisplay.icon);
      final noise = icon.copyWith(display: QuickActionsHeaderDisplay.noise);
      expect(noise.intervalMsFor(QuickActionsHeaderDisplay.noise), milliseconds);
    }
  });

  test('optional reading survives storage without changing polling intervals', () {
    final header = QuickActionsHeaderSettings.fromJson({
      'display': 'extraHops', 'intervals_ms': {'noise': 2000},
    });
    expect(header.display, QuickActionsHeaderDisplay.extraHops);
    expect(header.display.hasPolling, isFalse);
    expect(header.toJson()['display'], 'extraHops');
    expect(header.copyWith(display: const QuickActionsHeaderSettings.defaults().display)
        .intervalMsFor(QuickActionsHeaderDisplay.noise), 2000);
  });

  test('unknown/unavailable displays and malformed periods are safe defaults', () {
    for (final display in [null, 'unknown', 1]) {
      expect(QuickActionsHeaderSettings.fromJson({'display': display}).display,
          QuickActionsHeaderDisplay.noise);
    }
    for (final interval in <Object?>[null, '500', 500.0, 0, -1, 501, 10001]) {
      final header = QuickActionsHeaderSettings.fromJson({
        'display': 'noise', 'intervals_ms': {'noise': interval},
      });
      expect(header.display, QuickActionsHeaderDisplay.noise);
      expect(header.intervalMsFor(QuickActionsHeaderDisplay.noise), 10000);
    }
    final input = {QuickActionsHeaderDisplay.noise: 500};
    final header = QuickActionsHeaderSettings(intervalsMs: input);
    input[QuickActionsHeaderDisplay.noise] = 10000;
    expect(header.intervalMsFor(QuickActionsHeaderDisplay.noise), 500);
    expect(header.withInterval(QuickActionsHeaderDisplay.noise, 123)
        .intervalMsFor(QuickActionsHeaderDisplay.noise), 500);
  });
}
