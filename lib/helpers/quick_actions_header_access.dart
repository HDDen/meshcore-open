import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:mco_service/mco_service.dart';
import 'package:provider/provider.dart';

import '../models/quick_actions_header_settings.dart';
import '../services/app_settings_service.dart';

/// Resolve an optional header reading and persist the default after access loss.
/// Defer notification until the current widget build has finished.
QuickActionsHeaderDisplay quickActionsHeaderDisplay(
  BuildContext context, AppSettingsService service, int? reading,
) {
  final display = service.settings.quickActionsHeader.display;
  if (display != QuickActionsHeaderDisplay.extraHops || reading != null) {
    return display;
  }
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!context.mounted || context.read<SettingsSectionsService?>()?.mcoY5 != null) { return; }
    final settings = service.settings;
    if (settings.quickActionsHeader.display != QuickActionsHeaderDisplay.extraHops) { return; }
    unawaited(service.updateSettings(settings.copyWith(
      quickActionsHeader: settings.quickActionsHeader.copyWith(
        display: const QuickActionsHeaderSettings.defaults().display),
    )));
  });
  return const QuickActionsHeaderSettings.defaults().display;
}
