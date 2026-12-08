import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/telemetry_pressure_unit.dart';
import '../services/app_settings_service.dart';
import 'package:mco_service/mco_service.dart';
import '../utils/platform_info.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/power_saving_settings_tile.dart';
import '../widgets/low_battery_settings_card.dart';
import '../widgets/sync_progress_overlay.dart';
import '../helpers/settings_navigation_target.dart';
import '../widgets/targeted_settings_list.dart';
import 'message_history_database_screen.dart';
import 'quick_actions_settings_screen.dart';
import 'mod_visual_general_settings_screen.dart';
import 'mod_mcoimg_settings_screen.dart';
import 'mod_messaging_general_settings_screen.dart';
import 'adaptive_tx_power_settings_screen.dart';
import 'additional_identity_settings_screen.dart';

class ModSettingsScreen extends StatelessWidget {
  const ModSettingsScreen({super.key, this.initialTarget});

  final SettingsNavigationTarget? initialTarget;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AdaptiveAppBarTitle(context.l10n.settings_modSettings),
        centerTitle: true,
        bottom: const SyncProgressAppBarBottom(),
      ),
      body: SafeArea(
        top: false,
        child: Consumer<AppSettingsService>(
          builder: (context, settingsService, child) {
            final settings = settingsService.settings;
            return TargetedSettingsList(
              initialTarget: initialTarget,
              padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
              children: [
                SectionHeader(context.l10n.settings_modSettingsGeneral),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    secondary: const Icon(Icons.update),
                    title: Text(context.l10n.updates_automaticCheck),
                    value: settings.checkGitHubUpdates,
                    onChanged: settingsService.setCheckGitHubUpdates,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    leading: const Icon(Icons.widgets_outlined),
                    title: Text(context.l10n.quickActions_settings),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => QuickActionsSettingsScreen.open(context),
                  ),
                ),
                SectionHeader(context.l10n.settings_modSettingsVisual),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    key: const ValueKey('mod-visual-general'),
                    leading: const Icon(Icons.tune_outlined),
                    title: Text(context.l10n.settings_modSettingsGeneral),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push<void>(MaterialPageRoute(
                      builder: (_) => const ModVisualGeneralSettingsScreen(),
                    )),
                  ),
                ),
                SectionHeader(context.l10n.settings_modSettingsMessaging),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    key: const ValueKey('mod-messaging-general'),
                    leading: const Icon(Icons.chat_outlined),
                    title: Text(context.l10n.settings_modSettingsGeneral),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(builder: (_) => const ModMessagingGeneralSettingsScreen()),
                    ),
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    key: SettingsNavigationTarget.adaptiveTxPower.key,
                    leading: const Icon(Icons.bolt_outlined),
                    title: Text(context.l10n.adaptiveTxPower),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(builder: (_) => const AdaptiveTxPowerSettingsScreen()),
                    ),
                  ),
                ),
                if (!PlatformInfo.isWeb)
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    key: const ValueKey('mod-additional-identities'),
                    leading: const Icon(Icons.key_outlined),
                    title: Text(context.l10n.extraKeys_settingsTitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(builder: (_) => const AdditionalIdentitySettingsScreen()),
                    ),
                  ),
                ),
                if (PlatformInfo.isAndroid || PlatformInfo.isIOS)
                  MeshCard(
                    padding: EdgeInsets.zero,
                    child: SwitchListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      secondary: const Icon(
                        Icons.cloud_sync_outlined,
                        size: 20,
                      ),
                      title: Text(
                        context.l10n.settings_modSettingsMessagingBackgroundTCP,
                      ),
                      value: settings.backgroundTcpEnabled,
                      onChanged: settingsService.setBackgroundTcpEnabled,
                    ),
                  ),
                SectionHeader(context.l10n.settings_modSettingsMCOimg),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    key: const ValueKey('mod-mcoimg-settings'),
                    leading: const Icon(Icons.image_outlined),
                    title: Text(context.l10n.settings_modSettingsMCOimgSettings),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(builder: (_) => const ModMcoimgSettingsScreen()),
                    ),
                  ),
                ),
                SectionHeader(context.l10n.settings_modSettingsRoomServer),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    value: settings.roomServerShowNotemptyOnChatscreen,
                    onChanged:
                        settingsService.setRoomServerShowNotemptyOnChatscreen,
                    secondary: const Icon(Icons.meeting_room_outlined),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsRoomServerShowNotemptyOnChatscreen,
                    ),
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    value: settings.roomServerShowNotemptyContactsOnChatscreen,
                    onChanged: settingsService
                        .setRoomServerShowNotemptyContactsOnChatscreen,
                    secondary: const Icon(Icons.person_outline),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen,
                    ),
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    value: settings.roomServerDisableRoomAndContactsSorting,
                    onChanged: settingsService
                        .setRoomServerDisableRoomAndContactsSorting,
                    secondary: const Icon(Icons.low_priority_outlined),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsRoomServerDisableRoomAndContactsSorting,
                    ),
                  ),
                ),
                SectionHeader(
                  context.l10n.settings_modSettingsMapAndLocation,
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    value: settings.alwaysRequestMapLocation,
                    onChanged: settingsService.setAlwaysRequestMapLocation,
                    secondary: const Icon(Icons.my_location_outlined),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsAlwaysRequestMapLocation,
                    ),
                  ),
                ),
                SectionHeader(
                  context.l10n.settings_modSettingsMessageStorage,
                ),
                MeshCard(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const MessageHistoryDatabaseScreen(),
                    ),
                  ),
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    leading: const Icon(Icons.storage_outlined),
                    title: Text(
                      context.l10n.messageHistoryDatabaseTitle,
                    ),
                    subtitle: Text(
                      context.l10n.messageHistoryDatabaseSubtitle,
                    ),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                ),
                SectionHeader(context.l10n.settings_modSettingsBattery),
                const MeshCard(
                  padding: EdgeInsets.zero,
                  child: PowerSavingSettingsTile(),
                ),
                const LowBatterySettingsCard(),
                SectionHeader(context.l10n.repeater_telemetry),
                MeshCard(
                  padding: const EdgeInsets.all(16),
                  child: DropdownButtonFormField<TelemetryPressureUnit>(
                    initialValue: settings.telemetryPressureUnit,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: context.l10n.settings_modSettingsPressureUnits,
                      prefixIcon: const Icon(Icons.speed_outlined),
                    ),
                    items: [
                      DropdownMenuItem(
                        value: TelemetryPressureUnit.hPa,
                        child: Text(context.l10n.telemetry_pressureUnitHpa),
                      ),
                      DropdownMenuItem(
                        value: TelemetryPressureUnit.mmHg,
                        child: Text(context.l10n.telemetry_pressureUnitMmHg),
                      ),
                      DropdownMenuItem(
                        value: TelemetryPressureUnit.combined,
                        child: Text(context.l10n.telemetry_pressureUnitCombined),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        settingsService.updateSettings(
                          settingsService.settings.copyWith(telemetryPressureUnit: value),
                        );
                      }
                    },
                  ),
                ),
                ...context.watch<SettingsSectionsService>().modSettingsSections(
                  context,
                  a: [context.l10n.common_send, context.l10n.scanner_stop],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
