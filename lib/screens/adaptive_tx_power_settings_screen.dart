import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../services/app_settings_service.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/sync_progress_overlay.dart';
import '../connector/meshcore_connector.dart';
import '../models/adaptive_tx_power_settings.dart';
import '../widgets/bounded_settings_number_field.dart';

class AdaptiveTxPowerSettingsScreen extends StatelessWidget {
  const AdaptiveTxPowerSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: AdaptiveAppBarTitle(context.l10n.adaptiveTxPower),
      centerTitle: true,
      bottom: const SyncProgressAppBarBottom(),
    ),
    body: SafeArea(top: false, child: Consumer<AppSettingsService>(
      builder: (context, settingsService, _) {
        return ListView(
          key: const ValueKey('adaptive-tx-power-list'),
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
          children: [
            _AdaptiveTxPowerSettingsCard(settingsService: settingsService),
          ],
        );
      },
    )),
  );
}

class _AdaptiveTxPowerSettingsCard extends StatelessWidget {
  const _AdaptiveTxPowerSettingsCard({required this.settingsService});

  final AppSettingsService settingsService;

  @override
  Widget build(BuildContext context) {
    final settings = settingsService.settings;
    final adaptive = settings.adaptiveTxPower;
    final available = settings.channelMinHopsEnabled;
    final enabled = available && adaptive.enabled;
    final (radioPower, supportsLnaOption) = context.select<
        MeshCoreConnector?, (int?, bool)>(
      (connector) => (
        connector?.configuredTxPower,
        connector?.supportsCompanionCli == true,
      ),
    );
    final target = adaptive.targetDbm ??
        (radioPower == null ? null : AdaptiveTxPowerSettings.normalizeTarget(radioPower));
    final l10n = context.l10n;

    void update(AdaptiveTxPowerSettings next) {
      settingsService.updateSettings(settingsService.settings.copyWith(
        adaptiveTxPower: next,
      ));
    }

    Widget retrySlider(
      String title,
      int value,
      int max,
      ValueChanged<int> onChanged,
    ) => ListTile(
      title: Text('$title ($value)'),
      subtitle: Slider(
        value: value.clamp(0, max).toDouble(),
        min: 0,
        max: max.toDouble(),
        divisions: max > 0 ? max : null,
        label: value.toString(),
        onChanged: max > 0 ? (value) => onChanged(value.toInt()) : null,
      ),
    );

    return MeshCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.bolt_outlined),
            title: Text(l10n.adaptiveTxPower),
            subtitle: available ? null : Text(l10n.adaptiveTxPowerRequiresMinHops),
            value: enabled,
            onChanged: available
                ? (value) => update(adaptive.copyWith(enabled: value))
                : null,
          ),
          if (enabled) ...[
            ListTile(
              title: Text(l10n.adaptiveTxPowerTarget),
              trailing: SizedBox(
                width: 80,
                child: BoundedSettingsNumberField(
                  value: target,
                  normalize: AdaptiveTxPowerSettings.normalizeTarget,
                  suffixText: 'dBm',
                  onChanged: (value) => update(adaptive.copyWith(targetDbm: value)),
                ),
              ),
            ),
            retrySlider(
              l10n.adaptiveTxPowerChannelRetries,
              adaptive.channelRetries,
              settings.channelMinHopsRetries.clamp(0, 10).toInt(),
              (value) => update(adaptive.copyWith(channelRetries: value)),
            ),
            SwitchListTile(
              title: Text(l10n.adaptiveTxPowerDirect),
              value: adaptive.directEnabled,
              onChanged: (value) => update(adaptive.copyWith(directEnabled: value)),
            ),
            if (adaptive.directEnabled)
              retrySlider(
                l10n.adaptiveTxPowerFloodRetries,
                adaptive.forcedFloodRetries,
                settings.floodBoostRetryLimit,
                (value) => update(adaptive.copyWith(forcedFloodRetries: value)),
              ),
            if (supportsLnaOption)
              SwitchListTile(
                title: Text(l10n.adaptiveTxPowerTryLna),
                value: adaptive.tryLna,
                onChanged: (value) => update(adaptive.copyWith(tryLna: value)),
              ),
          ],
        ],
      ),
    );
  }
}

