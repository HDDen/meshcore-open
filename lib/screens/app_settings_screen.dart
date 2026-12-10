import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mco_service/mco_service.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../config/build_features.dart';
import '../helpers/image_codec_installation.dart';
import '../helpers/link_handler.dart';
import '../l10n/l10n.dart';
import '../widgets/ipfs_image_links_dialog.dart';
import '../widgets/link_image_settings_tiles.dart';
import '../models/app_settings.dart';
import '../models/image_codec_support.dart';
import '../models/translation_support.dart';
import '../services/app_settings_service.dart';
import '../services/image_codec_backend.dart' show kImageCodecFeatureAvailable;
import '../services/background_service.dart';
import '../services/image_codec_service.dart';
import '../services/map_tile_cache_service.dart';
import '../services/network_map/network_map_availability.dart';
import '../services/notification_service.dart';
import '../services/translation_service.dart';
import '../theme/mesh_theme.dart';
import '../utils/battery_utils.dart';
import '../utils/platform_info.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/channel_resend_repeater_settings.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/mesh_nav_tile.dart';
import '../widgets/network_map_settings_section.dart';
import '../widgets/sync_progress_overlay.dart';
import '../helpers/settings_navigation_target.dart';
import '../widgets/targeted_settings_list.dart';
import '../helpers/snack_bar_builder.dart';
import '../helpers/cyr2lat.dart';
import '../helpers/cyr2lat_settings_session.dart';
import 'map_cache_screen.dart';
import 'themes_screen.dart';

class AppSettingsScreen extends StatelessWidget {
  /// Scrolls the image-message settings into view once, on first build.
  ///
  /// This is how the received-image placeholder's "no model installed" tap
  /// lands somewhere useful: the image block sits below appearance,
  /// notifications, messaging, battery, map and translation, so pushing the
  /// plain settings screen would drop the user at the top with no hint that
  /// the thing they tapped for is several screens down.
  final bool focusImageMessages;

  const AppSettingsScreen({super.key, this.focusImageMessages = false, this.initialTarget});

  final SettingsNavigationTarget? initialTarget;

  @override
  Widget build(BuildContext context) {
    return Cyr2LatSettingsSession(child: Scaffold(
      appBar: AppBar(
        title: AdaptiveAppBarTitle(context.l10n.appSettings_title),
        centerTitle: true,
        bottom: const SyncProgressAppBarBottom(),
      ),
      body: MeshSettingsTileTheme(child: SafeArea(
        top: false,
        child:
            Consumer4<
              AppSettingsService,
              MeshCoreConnector,
              TranslationService,
              SettingsSectionsService
            >(
              builder:
                  (
                    context,
                    settingsService,
                    connector,
                    translationService,
                    settingsSectionsService,
                    child,
                  ) {
                    return TargetedSettingsList(
                      initialTarget: initialTarget,
                      padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
                      children: [
                        // APPEARANCE
                        SectionHeader(context.l10n.appSettings_appearance),
                        MeshCard(
                          padding: EdgeInsets.zero,
                          child: _buildAppearanceContent(
                            context,
                            settingsService,
                          ),
                        ),

                        // NOTIFICATIONS
                        SectionHeader(context.l10n.appSettings_notifications),
                        MeshCard(
                          padding: EdgeInsets.zero,
                          child: _buildNotificationsContent(
                            context,
                            settingsService,
                          ),
                        ),

                        // MESSAGING
                        SectionHeader(context.l10n.appSettings_messaging),
                        MeshCard(
                          padding: EdgeInsets.zero,
                          child: _buildMessagingContent(
                            context,
                            settingsService,
                          ),
                        ),

                        // BATTERY
                        SectionHeader(context.l10n.appSettings_battery),
                        MeshCard(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                          child: _buildBatteryContent(
                            context,
                            settingsService,
                            connector,
                            settingsSectionsService,
                          ),
                        ),

                        // MAP
                        SectionHeader(context.l10n.appSettings_mapDisplay),
                        MeshCard(
                          padding: EdgeInsets.zero,
                          child: _buildMapContent(context, settingsService),
                        ),

                        // NETWORK MAP (upstream's opt-in uploads, off here)
                        if (networkMapAvailable) ...[
                          SectionHeader(
                            context.l10n.networkMap_settingsSection,
                          ),
                          const MeshCard(
                            padding: EdgeInsets.zero,
                            child: NetworkMapSettingsSection(),
                          ),
                        ],

                        // TRANSLATION (non-web only)
                        if (!kIsWeb && BuildFeatures.llmTranslationEnabled) ...[
                          SectionHeader(context.l10n.translation_title),
                          MeshCard(
                            padding: EdgeInsets.zero,
                            child: _buildTranslationContent(
                              context,
                              settingsService,
                              translationService,
                            ),
                          ),
                        ],

                        // CYR2LAT
                        SectionHeader(
                          context.l10n.channels_cyr2latSettingsHeading,
                        ),
                        MeshCard(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                          child: _buildCyr2LatContent(context, settingsService),
                        ),

                        // DEBUG
                        SectionHeader(context.l10n.appSettings_debugCard),
                        MeshCard(
                          padding: EdgeInsets.zero,
                          child: _buildDebugContent(context, settingsService),
                        ),
                      ],
                    );
                  },
            ),
      )),
    ));
  }

  Widget _buildAppearanceContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.brightness_6_outlined,
                    size: 20,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    context.l10n.appSettings_theme,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(
                    value: 'system',
                    label: MeshSegmentLabel(context.l10n.appSettings_themeSystem),
                  ),
                  ButtonSegment(
                    value: 'light',
                    label: MeshSegmentLabel(context.l10n.appSettings_themeLight),
                  ),
                  ButtonSegment(
                    value: 'dark',
                    label: MeshSegmentLabel(context.l10n.appSettings_themeDark),
                  ),
                ],
                selected: settingsService.activeCustomTheme == null
                    ? {settingsService.settings.themeMode}
                    : const <String>{},
                emptySelectionAllowed: true,
                onSelectionChanged: (selection) {
                  if (selection.isNotEmpty) {
                    unawaited(settingsService.setThemeMode(selection.first));
                  }
                },
              ),
            ],
          ),
        ),
        const Divider(height: 1, indent: 16),
        ListTile(
          leading: const Icon(Icons.palette_outlined),
          title: Text(context.l10n.themes_title),
          subtitle: Text(
            settingsService.activeCustomTheme?.name ??
                context.l10n.themes_default,
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context).push<void>(
            MaterialPageRoute(builder: (_) => const ThemesScreen()),
          ),
        ),
        const Divider(height: 1, indent: 16),
        InkWell(
          onTap: () => _showLanguageSheet(context, settingsService),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  Icons.language_outlined,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.appSettings_language,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _languageLabel(
                          context,
                          settingsService.settings.languageOverride,
                        ),
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: scheme.onSurfaceVariant,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.location_searching, size: 20),
          title: Text(context.l10n.appSettings_enableMessageTracing),
          subtitle: Text(context.l10n.appSettings_enableMessageTracingSubtitle),
          value: settingsService.settings.enableMessageTracing,
          onChanged: settingsService.setEnableMessageTracing,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.timer_outlined, size: 20),
          title: Text(context.l10n.appSettings_enableTimeSeconds),
          value: settingsService.settings.enableTimeSeconds,
          onChanged: settingsService.setEnableTimeSeconds,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.keyboard_hide_outlined, size: 20),
          title: Text(context.l10n.appSettings_showKeyboardHidingButton),
          value: settingsService.settings.showKeyboardHidingButton,
          onChanged: settingsService.setShowKeyboardHidingButton,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.brush_outlined, size: 20),
          title: Text(context.l10n.chat_canvasActive),
          value: settingsService.settings.canvasActive,
          onChanged: settingsService.setCanvasActive,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.lock_outline, size: 20),
          title: Text(context.l10n.chat_canvasShowLockBtn),
          value: settingsService.settings.canvasShowLockButton,
          onChanged: settingsService.setCanvasShowLockButton,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.route_outlined, size: 20),
          title: Text(context.l10n.chat_showHops),
          value: settingsService.settings.showHops,
          onChanged: settingsService.setShowHops,
        ),
      ],
    );
  }

  Widget _buildNotificationsContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final notifEnabled = settingsService.settings.notificationsEnabled;
    return Column(
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.extension_outlined),
          title: Text(context.l10n.appSettings_gameNotices),
          subtitle: Text(context.l10n.appSettings_gameNoticesSubtitle),
          value: settingsService.settings.showChannelGameNotices,
          onChanged: settingsService.setShowChannelGameNotices,
        ),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.notifications_outlined, size: 20),
          title: Text(context.l10n.appSettings_enableNotifications),
          subtitle: Text(context.l10n.appSettings_enableNotificationsSubtitle),
          value: settingsService.settings.notificationsEnabled,
          onChanged: (value) async {
            if (value) {
              final granted = await NotificationService().requestPermissions();
              if (!granted) {
                if (context.mounted) {
                  showDismissibleSnackBar(
                    context,
                    content: Text(
                      context.l10n.appSettings_notificationPermissionDenied,
                    ),
                    duration: const Duration(seconds: 2),
                  );
                }
                return;
              }
            }
            await settingsService.setNotificationsEnabled(value);
            if (context.mounted) {
              showDismissibleSnackBar(
                context,
                content: Text(
                  value
                      ? context.l10n.appSettings_notificationsEnabled
                      : context.l10n.appSettings_notificationsDisabled,
                ),
                duration: const Duration(seconds: 2),
              );
            }
          },
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: Icon(
            Icons.message_outlined,
            size: 20,
            color: notifEnabled ? null : Theme.of(context).disabledColor,
          ),
          title: Text(
            context.l10n.appSettings_messageNotifications,
            style: TextStyle(
              color: notifEnabled ? null : Theme.of(context).disabledColor,
            ),
          ),
          subtitle: Text(
            context.l10n.appSettings_messageNotificationsSubtitle,
            style: TextStyle(
              color: notifEnabled ? null : Theme.of(context).disabledColor,
            ),
          ),
          value: settingsService.settings.notifyOnNewMessage,
          onChanged: notifEnabled
              ? (value) => settingsService.setNotifyOnNewMessage(value)
              : null,
        ),
        if (PlatformInfo.isAndroid) ...[
          const Divider(height: 1, indent: 16),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ),
            leading: const Icon(Icons.battery_saver_outlined, size: 20),
            title: Text(context.l10n.appSettings_batteryOptimization),
            subtitle: Text(
              context.l10n.appSettings_batteryOptimizationSubtitle,
            ),
            trailing: const Icon(Icons.open_in_new, size: 18),
            onTap: BackgroundService.openBatteryOptimizationSettings,
          ),
        ],
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: Icon(
            Icons.forum_outlined,
            size: 20,
            color: notifEnabled ? null : Theme.of(context).disabledColor,
          ),
          title: Text(
            context.l10n.appSettings_channelMessageNotifications,
            style: TextStyle(
              color: notifEnabled ? null : Theme.of(context).disabledColor,
            ),
          ),
          subtitle: Text(
            context.l10n.appSettings_channelMessageNotificationsSubtitle,
            style: TextStyle(
              color: notifEnabled ? null : Theme.of(context).disabledColor,
            ),
          ),
          value: settingsService.settings.notifyOnNewChannelMessage,
          onChanged: notifEnabled
              ? (value) => settingsService.setNotifyOnNewChannelMessage(value)
              : null,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: Icon(
            Icons.cell_tower,
            size: 20,
            color: notifEnabled ? null : Theme.of(context).disabledColor,
          ),
          title: Text(
            context.l10n.appSettings_advertisementNotifications,
            style: TextStyle(
              color: notifEnabled ? null : Theme.of(context).disabledColor,
            ),
          ),
          subtitle: Text(
            context.l10n.appSettings_advertisementNotificationsSubtitle,
            style: TextStyle(
              color: notifEnabled ? null : Theme.of(context).disabledColor,
            ),
          ),
          value: settingsService.settings.notifyOnNewAdvert,
          onChanged: notifEnabled
              ? (value) => settingsService.setNotifyOnNewAdvert(value)
              : null,
        ),
      ],
    );
  }

  Widget _buildMessagingContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final autoRouteEnabled = settingsService.settings.autoRouteRotationEnabled;
    return Column(
      children: [
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.refresh_outlined, size: 20),
          title: Text(context.l10n.appSettings_clearPathOnMaxRetry),
          subtitle: Text(context.l10n.appSettings_clearPathOnMaxRetrySubtitle),
          value: settingsService.settings.clearPathOnMaxRetry,
          onChanged: (value) {
            settingsService.setClearPathOnMaxRetry(value);
            showDismissibleSnackBar(
              context,
              content: Text(
                value
                    ? context.l10n.appSettings_pathsWillBeCleared
                    : context.l10n.appSettings_pathsWillNotBeCleared,
              ),
              duration: const Duration(seconds: 2),
            );
          },
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.vertical_align_top, size: 20),
          title: Text(context.l10n.appSettings_jumpToOldestUnread),
          subtitle: Text(context.l10n.appSettings_jumpToOldestUnreadSubtitle),
          value: settingsService.settings.jumpToOldestUnread,
          onChanged: settingsService.setJumpToOldestUnread,
        ),
        const Divider(height: 1, indent: 16),
        // Every direct message makes this many attempts, whatever the route
        // switch below says, so the count stays in view with it off.
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          leading: const Icon(Icons.replay, size: 20),
          title: Text(context.l10n.appSettings_maxMessageRetries),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.appSettings_maxMessageRetriesSubtitle),
              Slider(
                value: settingsService.settings.maxMessageRetries.toDouble(),
                min: 2,
                max: 10,
                divisions: 8,
                label: settingsService.settings.maxMessageRetries.toString(),
                onChanged: (value) =>
                    settingsService.setMaxMessageRetries(value.toInt()),
              ),
            ],
          ),
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.alt_route, size: 20),
          title: Text(context.l10n.appSettings_autoRouteRotation),
          subtitle: Text(context.l10n.appSettings_autoRouteRotationSubtitle),
          value: autoRouteEnabled,
          onChanged: (value) {
            settingsService.setAutoRouteRotationEnabled(value);
            showDismissibleSnackBar(
              context,
              content: Text(
                value
                    ? context.l10n.appSettings_autoRouteRotationEnabled
                    : context.l10n.appSettings_autoRouteRotationDisabled,
              ),
              duration: const Duration(seconds: 2),
            );
          },
        ),
        // AnimatedSize sub-options for auto-route rotation
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.topCenter,
          child: autoRouteEnabled
              ? Material(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Divider(height: 1),
                        SwitchListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          title: Text(
                            context.l10n.appSettings_experimentalRouteRanking,
                          ),
                          subtitle: Text(
                            context.l10n.appSettings_experimentalRouteRankingHelp,
                          ),
                          value: settingsService.settings.experimentalRouteRanking,
                          onChanged: settingsService.setExperimentalRouteRanking,
                        ),
                        const Divider(height: 1),
                        ListTile(
                          title: Text(context.l10n.appSettings_maxRouteWeight),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.l10n.appSettings_maxRouteWeightSubtitle,
                              ),
                              Slider(
                                value: settingsService.settings.maxRouteWeight,
                                min: 1,
                                max: 10,
                                divisions: 9,
                                label: settingsService.settings.maxRouteWeight
                                    .round()
                                    .toString(),
                                onChanged: (value) =>
                                    settingsService.setMaxRouteWeight(value),
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          title: Text(
                            context.l10n.appSettings_initialRouteWeight,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context
                                    .l10n
                                    .appSettings_initialRouteWeightSubtitle,
                              ),
                              Slider(
                                value:
                                    settingsService.settings.initialRouteWeight,
                                min: 0.5,
                                max: 5.0,
                                divisions: 9,
                                label: settingsService.settings.initialRouteWeight
                                    .toStringAsFixed(1),
                                onChanged: (value) =>
                                    settingsService.setInitialRouteWeight(value),
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          title: Text(
                            context.l10n.appSettings_routeWeightSuccessIncrement,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context
                                    .l10n
                                    .appSettings_routeWeightSuccessIncrementSubtitle,
                              ),
                              Slider(
                                value: settingsService
                                    .settings
                                    .routeWeightSuccessIncrement,
                                min: 0.1,
                                max: 2.0,
                                divisions: 19,
                                label: settingsService
                                    .settings
                                    .routeWeightSuccessIncrement
                                    .toStringAsFixed(1),
                                onChanged: (value) => settingsService
                                    .setRouteWeightSuccessIncrement(value),
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          title: Text(
                            context.l10n.appSettings_routeWeightFailureDecrement,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context
                                    .l10n
                                    .appSettings_routeWeightFailureDecrementSubtitle,
                              ),
                              Slider(
                                value: settingsService
                                    .settings
                                    .routeWeightFailureDecrement,
                                min: 0.1,
                                max: 2.0,
                                divisions: 19,
                                label: settingsService
                                    .settings
                                    .routeWeightFailureDecrement
                                    .toStringAsFixed(1),
                                onChanged: (value) => settingsService
                                    .setRouteWeightFailureDecrement(value),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
        const Divider(height: 1, indent: 16),
        // The attempt limit also applies when automatic rotation is off.
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          leading: const Icon(Icons.restart_alt, size: 20),
          title: Text(context.l10n.appSettings_resetRoutingToDefault),
          subtitle: Text(
            context.l10n.appSettings_resetRoutingToDefaultSubtitle,
          ),
          onTap: () async {
            await settingsService.resetRoutingSettingsToDefault();
            if (!context.mounted) return;
            showDismissibleSnackBar(
              context,
              content: Text(context.l10n.appSettings_routingResetToDefault),
              duration: const Duration(seconds: 2),
            );
          },
        ),
        const Divider(height: 1, indent: 16),
        _buildChannelResendTimeoutTile(context, settingsService),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.short_text, size: 20),
          title: Text(context.l10n.appSettings_regionOnHopsLine),
          subtitle: Text(context.l10n.appSettings_regionOnHopsLineSubtitle),
          value: settingsService.settings.regionOnHopsLine,
          onChanged: settingsService.setRegionOnHopsLine,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          key: SettingsNavigationTarget.channelMinHops.key,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.cell_tower, size: 20),
          title: Text(context.l10n.appSettings_channelMinHops),
          subtitle: Text(context.l10n.appSettings_channelMinHopsSubtitle),
          value: settingsService.settings.channelMinHopsEnabled,
          onChanged: settingsService.setChannelMinHopsEnabled,
        ),
        if (settingsService.settings.channelMinHopsEnabled) ...[
          ListTile(
            title: Text(
              context.l10n.appSettings_channelMinHopsCount(
                settingsService.settings.channelMinHops,
              ),
            ),
            subtitle: Slider(
              value: settingsService.settings.channelMinHops.toDouble(),
              min: 1,
              max: 8,
              divisions: 7,
              label: settingsService.settings.channelMinHops.toString(),
              onChanged: (value) =>
                  settingsService.setChannelMinHops(value.toInt()),
            ),
          ),
          ListTile(
            title: Text(
              context.l10n.appSettings_channelMinHopsRetries(
                settingsService.settings.channelMinHopsRetries,
              ),
            ),
            subtitle: Slider(
              value: settingsService.settings.channelMinHopsRetries.toDouble(),
              min: 1,
              max: 5,
              divisions: 4,
              label: settingsService.settings.channelMinHopsRetries.toString(),
              onChanged: (value) =>
                  settingsService.setChannelMinHopsRetries(value.toInt()),
            ),
          ),
        ],
        ListTile(
          title: Text(context.l10n.appSettings_automaticDirectFloodRetries),
          trailing: Text(
            settingsService.settings.automaticDirectFloodRetries.toString(),
          ),
          subtitle: Slider(
            value:
                settingsService.settings.automaticDirectFloodRetries.toDouble(),
            min: 0,
            max: AppSettings.maxAutomaticDirectFloodRetries.toDouble(),
            divisions: AppSettings.maxAutomaticDirectFloodRetries,
            label:
                settingsService.settings.automaticDirectFloodRetries.toString(),
            onChanged: (value) =>
                settingsService.setAutomaticDirectFloodRetries(value.toInt()),
          ),
        ),
        if (settingsService.settings.channelMinHopsEnabled) ...[
          ListTile(
            title: Text(
              context.l10n.appSettings_channelMinHopsDelay(
                settingsService.settings.channelMinHopsDelaySeconds,
              ),
            ),
            subtitle: Slider(
              value: settingsService.settings.channelMinHopsDelaySeconds
                  .clamp(10, 120)
                  .toDouble(),
              min: 10,
              max: 120,
              divisions: 22,
              label: settingsService.settings.channelMinHopsDelaySeconds
                  .toString(),
              onChanged: (value) =>
                  settingsService.setChannelMinHopsDelaySeconds(value.round()),
            ),
          ),
          ChannelResendRepeaterSettings(
            settings: settingsService.settings,
            onEnabledChanged: settingsService.setChannelMinHopsCountRepeaters,
            onCountChanged: settingsService.setChannelMinHopsRepeaterCount,
          ),
        ],
        const Divider(height: 1, indent: 16),
        _buildSendingDelayTile(context, settingsService),
        const Divider(height: 1, indent: 16),
        _buildChannelMaxbytesOutgoingTile(context, settingsService),
        const Divider(height: 1, indent: 16),
        _buildQuickAnswersTile(context, settingsService),
        const Divider(height: 1, indent: 16),
        _buildCopyMsgPathTile(context, settingsService),
        const Divider(height: 1, indent: 16),
        _buildChannelsSendAsBinaryTile(context, settingsService),
        const Divider(height: 1, indent: 16),
        _buildMcmpTextLimitCard(context, settingsService),
        const Divider(height: 1, indent: 16),
        _buildDoNotFilterChannelsCard(context, settingsService),
        const Divider(height: 1, indent: 16),
        const LinkImageSettingsTiles(),
        const Divider(height: 1, indent: 16),
        ListTile(
          leading: const Icon(Icons.cloud_upload_outlined),
          title: Text(context.l10n.appSettings_ipfsImageLinks),
          subtitle: Text(context.l10n.appSettings_ipfsImageLinksSubtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => showDialog<void>(
            context: context,
            builder: (_) => IpfsImageLinksDialog(settingsService: settingsService),
          ),
        ),
        if (kImageCodecFeatureAvailable) ...[
          const Divider(height: 1, indent: 16),
          _ScrollIntoViewOnce(
            enabled: focusImageMessages,
            child: SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 4,
              ),
              secondary: const Icon(Icons.image_outlined, size: 20),
              title: Text(context.l10n.imageMessages_enableTitle),
              subtitle: Text(context.l10n.imageMessages_enableSubtitle),
              value: settingsService.settings.imageMessagesEnabled,
              onChanged: (value) async {
                final codec = _imageCodecService(context);
                await settingsService.setImageMessagesEnabled(value);
                await codec?.setEnabled(value);
              },
            ),
          ),
          if (settingsService.settings.imageMessagesEnabled) ...[
            const Divider(height: 1, indent: 16),
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 4,
              ),
              secondary: const Icon(Icons.auto_awesome_outlined, size: 20),
              title: Text(context.l10n.imageMessages_autoProcessTitle),
              subtitle: Text(context.l10n.imageMessages_autoProcessSubtitle),
              value: settingsService.settings.imageProcessAutomatically,
              onChanged: (value) =>
                  settingsService.setImageProcessAutomatically(value),
            ),
            _buildImageCodecModels(context),
          ],
        ],
      ],
    );
  }

  /// The image codec, or null when it is not registered (screen tests).
  ImageCodecService? _imageCodecService(BuildContext context) {
    try {
      return Provider.of<ImageCodecService>(context, listen: false);
    } on ProviderNotFoundException {
      return null;
    }
  }

  /// Model registry for image messages: the download entry point, the
  /// downloaded weights, and — when the build simply cannot run the codec —
  /// [ImageCodecService.unavailableReason] instead of a dead download button.
  Widget _buildImageCodecModels(BuildContext context) {
    final ImageCodecService codec;
    try {
      codec = context.watch<ImageCodecService>();
    } on ProviderNotFoundException {
      return const SizedBox.shrink();
    }
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final reason = codec.unavailableReason;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.imageMessages_modelSectionTitle,
            style: textTheme.titleSmall,
          ),
          const SizedBox(height: 6),
          if (reason != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(MeshRadii.md),
              ),
              child: Text(
                reason,
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          for (final spec in imageCodecPresetModels)
            _buildImageCodecPreset(context, codec, spec),
          for (final model in codec.availableModels)
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              leading: const Icon(Icons.check_circle_outline, size: 20),
              title: Text(model.name.isEmpty ? model.id : model.name),
              subtitle: Text(_formatModelBytes(model.fileSizeBytes)),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, size: 20),
                tooltip: context.l10n.imageMessages_removeModel,
                onPressed: codec.isBusy || codec.isDownloading
                    ? null
                    : () => codec.removeModel(model),
              ),
            ),
          if (codec.lastError != null) ...[
            const SizedBox(height: 6),
            Text(
              codec.lastError!,
              style: textTheme.bodySmall?.copyWith(color: scheme.error),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildImageCodecPreset(
    BuildContext context,
    ImageCodecService codec,
    ImageCodecModelSpec spec,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final alreadyHave = codec.availableModels.any(
      (model) => isImageCodecPresetComplete(spec, model),
    );
    // downloadPresetModel throws StateError on a placeholder URL, deliberately,
    // so the button must not be offerable until the weights are published.
    final blocked = spec.urlsArePlaceholders;
    final busy = codec.isDownloading;

    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: const Icon(Icons.download_outlined, size: 20),
            title: Text(spec.label),
            subtitle: Text(
              blocked
                  ? context.l10n.imageMessages_modelNotPublished
                  : _formatModelBytes(spec.totalSizeBytes),
            ),
            trailing: alreadyHave
                ? Text(
                    context.l10n.imageMessages_modelReady,
                    style: textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  )
                : busy
                ? TextButton(
                    onPressed: codec.cancelDownload,
                    child: Text(context.l10n.imageMessages_cancelDownload),
                  )
                : TextButton(
                    onPressed: blocked
                        ? null
                        : () => _downloadImageCodecModel(context, codec, spec),
                    child: Text(context.l10n.imageMessages_downloadModel),
                  ),
          ),
          if (busy)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: LinearProgressIndicator(value: codec.downloadProgress),
            ),
        ],
      ),
    );
  }

  Future<void> _downloadImageCodecModel(
    BuildContext context,
    ImageCodecService codec,
    ImageCodecModelSpec spec,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    try {
      await codec.downloadPresetModel(spec);
    } on Exception catch (error) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.imageMessages_downloadFailedWithError('$error')),
        ),
      );
    }
  }

  String _formatModelBytes(int bytes) {
    if (bytes >= 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(0)} MB';
    }
    if (bytes >= 1024) return '${(bytes / 1024).toStringAsFixed(0)} kB';
    return '$bytes B';
  }

  Widget _buildBatteryContent(
    BuildContext context,
    AppSettingsService settingsService,
    MeshCoreConnector connector,
    SettingsSectionsService settingsSectionsService,
  ) {
    final deviceId = connector.batteryDeviceKey;
    final isConnected = connector.isConnected && deviceId != null;
    final connectedDeviceId = isConnected ? deviceId : null;
    final selection = connectedDeviceId != null
        ? settingsService.batteryChemistryForDevice(connectedDeviceId)
        : 'nmc';
    final rawExtraProfiles = settingsSectionsService
        .batteryChemistryProfilesForDevice(connectedDeviceId, context: context);
    final extraProfiles = <McoBatteryChemistryProfile>[];
    final extraProfileIds = <String, int>{};
    for (final profile in rawExtraProfiles) {
      final existingIndex = extraProfileIds[profile.id];
      if (existingIndex == null) {
        extraProfileIds[profile.id] = extraProfiles.length;
        extraProfiles.add(profile);
      } else {
        extraProfiles[existingIndex] = profile;
      }
    }
    final knownChemistries = <String>{
      'nmc',
      'lifepo4',
      'lipo',
      'lipo_hv',
      batteryChemistryCustom,
      for (final profile in extraProfiles) profile.id,
    };
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 4),
          child: Row(
            children: [
              Icon(
                Icons.battery_full,
                size: 20,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.appSettings_batteryChemistry,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isConnected
                          ? context.l10n.appSettings_batteryChemistryPerDevice(
                              connector.deviceDisplayName,
                            )
                          : context
                                .l10n
                                .appSettings_batteryChemistryConnectFirst,
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: selection,
          isExpanded: true,
          decoration: const InputDecoration(
            border: UnderlineInputBorder(),
            isDense: true,
          ),
          onChanged: isConnected
              ? (value) {
                  if (value != null) {
                    settingsService.setBatteryChemistryForDevice(
                      connectedDeviceId!,
                      value,
                    );
                  }
                }
              : null,
          items: [
            DropdownMenuItem(
              value: 'nmc',
              child: Text(context.l10n.appSettings_batteryNmc),
            ),
            DropdownMenuItem(
              value: 'lifepo4',
              child: Text(context.l10n.appSettings_batteryLifepo4),
            ),
            DropdownMenuItem(
              value: 'lipo',
              child: Text(context.l10n.appSettings_batteryLipo),
            ),
            DropdownMenuItem(
              value: 'lipo_hv',
              child: Text(context.l10n.appSettings_batteryLipoHv),
            ),
            for (final profile in extraProfiles)
              DropdownMenuItem(value: profile.id, child: Text(profile.label)),
            DropdownMenuItem(
              value: batteryChemistryCustom,
              child: Text(context.l10n.settings_appSettingsCustomChemistry),
            ),
            if (!knownChemistries.contains(selection))
              DropdownMenuItem(value: selection, child: Text(selection)),
          ],
        ),
        if (isConnected && selection == batteryChemistryCustom) ...[
          const SizedBox(height: 12),
          _CustomBatteryRangeFields(
            deviceId: connectedDeviceId!,
            range: settingsService.batteryCustomRangeForDevice(
              connectedDeviceId,
            ),
            onRangeChanged: settingsService.setBatteryCustomRangeForDevice,
          ),
        ],
      ],
    );
  }

  Widget _buildMapContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final children = <Widget>[
      SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        secondary: const Icon(Icons.router_outlined, size: 20),
        title: Text(context.l10n.appSettings_showRepeaters),
        subtitle: Text(context.l10n.appSettings_showRepeatersSubtitle),
        value: settingsService.settings.mapShowRepeaters,
        onChanged: (value) => settingsService.setMapShowRepeaters(value),
      ),
      const Divider(height: 1, indent: 16),
      SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        secondary: const Icon(Icons.chat_outlined, size: 20),
        title: Text(context.l10n.appSettings_showChatNodes),
        subtitle: Text(context.l10n.appSettings_showChatNodesSubtitle),
        value: settingsService.settings.mapShowChatNodes,
        onChanged: (value) => settingsService.setMapShowChatNodes(value),
      ),
      const Divider(height: 1, indent: 16),
      SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        secondary: const Icon(Icons.people_outline, size: 20),
        title: Text(context.l10n.appSettings_showOtherNodes),
        subtitle: Text(context.l10n.appSettings_showOtherNodesSubtitle),
        value: settingsService.settings.mapShowOtherNodes,
        onChanged: (value) => settingsService.setMapShowOtherNodes(value),
      ),
      if (networkMapAvailable) ...[
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          secondary: const Icon(Icons.timeline_outlined, size: 20),
          title: Text(context.l10n.appSettings_showOnlineLinks),
          subtitle: Text(context.l10n.appSettings_showOnlineLinksSubtitle),
          value: settingsService.settings.mapShowOnlineLinks,
          onChanged: settingsService.setMapShowOnlineLinks,
        ),
      ],
      const Divider(height: 1, indent: 16),
      SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        secondary: const Icon(Icons.more_time_outlined, size: 20),
        title: Text(context.l10n.channelPath_repeaterHopsHighTimeout),
        value: settingsService.settings.pathTraceHighTimeoutEnabled,
        onChanged: (value) {
          settingsService.setPathTraceHighTimeoutEnabled(value);
        },
      ),
      const Divider(height: 1, indent: 16),
      InkWell(
        onTap: () => _showTimeFilterSheet(context, settingsService),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(
                Icons.timer_outlined,
                size: 20,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.appSettings_timeFilter,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      settingsService.settings.mapTimeFilterHours == 0
                          ? context.l10n.appSettings_timeFilterShowAll
                          : context.l10n.appSettings_timeFilterShowLast(
                              settingsService.settings.mapTimeFilterHours
                                  .toInt(),
                            ),
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: scheme.onSurfaceVariant,
                size: 16,
              ),
            ],
          ),
        ),
      ),
      const Divider(height: 1, indent: 16),
      InkWell(
        onTap: () => _showUnitsSheet(context, settingsService),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.straighten, size: 20, color: scheme.onSurfaceVariant),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.appSettings_unitsTitle,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      settingsService.settings.unitSystem == UnitSystem.imperial
                          ? context.l10n.appSettings_unitsImperial
                          : context.l10n.appSettings_unitsMetric,
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: scheme.onSurfaceVariant,
                size: 16,
              ),
            ],
          ),
        ),
      ),
      const Divider(height: 1, indent: 16),
      InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MapCacheScreen()),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(
                Icons.download_outlined,
                size: 20,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.appSettings_offlineMapCache,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      settingsService.settings.mapCacheBounds == null
                          ? context.l10n.appSettings_noAreaSelected
                          : context.l10n.appSettings_areaSelectedZoom(
                              settingsService.settings.mapCacheMinZoom,
                              settingsService.settings.mapCacheMaxZoom,
                            ),
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: scheme.onSurfaceVariant,
                size: 16,
              ),
            ],
          ),
        ),
      ),
      const Divider(height: 1, indent: 16),
      InkWell(
        onTap: () => _showMapRasterSourceDialog(context, settingsService),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(
                Icons.layers_outlined,
                size: 20,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.appSettings_rasterTileSource,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _mapRasterSourceSummary(settingsService.settings),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: scheme.onSurfaceVariant,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    ];

    if (_isStadiaSource(settingsService.settings)) {
      children.addAll([
        const Divider(height: 1, indent: 16),
        InkWell(
          onTap: () => _showMapRasterEndpointDialog(context, settingsService),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  Icons.public_outlined,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.appSettings_stadiaEndpoint,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _mapRasterEndpointSummary(settingsService.settings),
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: scheme.onSurfaceVariant,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, indent: 16),
        InkWell(
          onTap: () => _showMapApiKeyDialog(context, settingsService),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  Icons.key_outlined,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.appSettings_stadiaApiKey,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _mapApiKeySummary(context, settingsService.settings),
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: scheme.onSurfaceVariant,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ]);
    }

    if (_isYandexSource(settingsService.settings)) {
      children.addAll([
        const Divider(height: 1, indent: 16),
        InkWell(
          onTap: () => _showYandexApiKeyDialog(context, settingsService),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  Icons.key_outlined,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.appSettings_yandexApiKey,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _yandexApiKeySummary(context, settingsService.settings),
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: scheme.onSurfaceVariant,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, indent: 16),
        InkWell(
          onTap: () => _showYandexSigningSecretDialog(context, settingsService),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.appSettings_yandexSigningSecret,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _yandexSigningSecretSummary(
                          context,
                          settingsService.settings,
                        ),
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: scheme.onSurfaceVariant,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, indent: 16),
        InkWell(
          onTap: () => _showYandexTileScaleDialog(context, settingsService),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  Icons.hd_outlined,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.appSettings_yandexTileScale,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        context.l10n.appSettings_yandexTileScaleSubtitle(
                          _formatTileScale(
                            settingsService.settings.mapYandexTileScale,
                          ),
                        ),
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: scheme.onSurfaceVariant,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ]);
    }

    return Column(children: children);
  }

  String _mapRasterSourceSummary(AppSettings settings) {
    final source = MapRasterSourceCatalog.fromSettings(settings);
    return '${source.label} - ${source.description}';
  }

  bool _isStadiaSource(AppSettings settings) {
    return MapRasterSourceCatalog.fromSettings(settings).isStadia;
  }

  /// Source description, with the key console spelled out as a tappable link
  /// where the source has one. Plain `Text` rather than a linkify widget: on
  /// desktop that one is selectable, and selectable text inside a
  /// `RadioListTile` swallows the tap that picks the option.
  Widget _mapRasterSourceSubtitle(
    BuildContext context,
    MapRasterSourceDefinition option,
  ) {
    final consoleUrl = option.consoleUrl;
    if (consoleUrl == null) return Text(option.description);
    final baseStyle =
        Theme.of(context).textTheme.bodySmall ?? const TextStyle();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(option.description),
        const SizedBox(height: 2),
        InkWell(
          onTap: () =>
              unawaited(LinkHandler.handleLinkTap(context, consoleUrl)),
          child: Text(
            consoleUrl,
            style: LinkHandler.defaultLinkStyle(context, baseStyle),
          ),
        ),
      ],
    );
  }

  String _formatTileScale(double scale) =>
      '${AppSettings.formatMapYandexTileScale(scale)}x';

  bool _isYandexSource(AppSettings settings) {
    return MapRasterSourceCatalog.fromSettings(settings).isYandex;
  }

  String _yandexSigningSecretSummary(
    BuildContext context,
    AppSettings settings,
  ) {
    final secret = settings.effectiveMapYandexSigningSecret;
    if (secret.isEmpty) {
      return context.l10n.appSettings_yandexSigningSecretMissing;
    }
    return context.l10n.appSettings_stadiaApiKeyConfigured(
      _maskApiKey(secret),
    );
  }

  String _yandexApiKeySummary(BuildContext context, AppSettings settings) {
    final apiKey = settings.effectiveMapYandexApiKey;
    if (apiKey.isEmpty) return context.l10n.appSettings_yandexApiKeyMissing;
    return context.l10n.appSettings_stadiaApiKeyConfigured(
      _maskApiKey(apiKey),
    );
  }

  String _mapRasterEndpointSummary(AppSettings settings) {
    final endpoint = MapRasterEndpointCatalog.fromSettings(settings);
    return '${endpoint.label} - ${endpoint.description}';
  }

  String _mapApiKeySummary(BuildContext context, AppSettings settings) {
    return context.l10n.appSettings_stadiaApiKeyConfigured(
      _maskApiKey(settings.effectiveMapTileApiKey),
    );
  }

  String _maskApiKey(String value) {
    if (value.length <= 8) return '********';
    return '${value.substring(0, 4)}...${value.substring(value.length - 4)}';
  }

  void _showMapRasterSourceDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    String selectedId = settingsService.settings.mapRasterSourceId;
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: Text(context.l10n.appSettings_rasterTileSource),
          content: SizedBox(
            width: 360,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(dialogContext).size.height * 0.6,
              ),
              child: SingleChildScrollView(
                child: RadioGroup<String>(
                  groupValue: selectedId,
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      selectedId = value;
                    });
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final preset in MapRasterSourcePreset.values)
                        Builder(
                          builder: (context) {
                            final option = MapRasterSourceCatalog.fromPreset(
                              preset,
                            );
                            return RadioListTile<String>(
                              value: preset.id,
                              title: Text(option.label),
                              subtitle: _mapRasterSourceSubtitle(
                                context,
                                option,
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.common_cancel),
            ),
            TextButton(
              onPressed: () async {
                await settingsService.setMapRasterSourceId(selectedId);
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
              },
              child: Text(context.l10n.common_save),
            ),
          ],
        ),
      ),
    );
  }

  void _showMapRasterEndpointDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    String selectedId = settingsService.settings.mapTileEndpointId;
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: Text(context.l10n.appSettings_stadiaEndpoint),
          content: SizedBox(
            width: 360,
            child: RadioGroup<String>(
              groupValue: selectedId,
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  selectedId = value;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final option in MapRasterEndpointCatalog.presets)
                    RadioListTile<String>(
                      value: option.id,
                      title: Text(option.label),
                      subtitle: Text(option.description),
                    ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.common_cancel),
            ),
            TextButton(
              onPressed: () async {
                await settingsService.setMapTileEndpointId(selectedId);
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
              },
              child: Text(context.l10n.common_save),
            ),
          ],
        ),
      ),
    );
  }

  void _showMapApiKeyDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final currentApiKey = settingsService.settings.mapTileApiKey?.trim() ?? '';
    final maskedApiKey = _maskApiKey(
      currentApiKey.isEmpty ? AppSettings.stadiaDemo : currentApiKey,
    );
    final controller = TextEditingController(text: maskedApiKey);
    var obscured = true;
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          // Keep the field reachable above the keyboard on short screens.
          scrollable: true,
          title: Text(context.l10n.appSettings_stadiaApiKey),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.appSettings_stadiaApiKeyDialogDescription),
                const SizedBox(height: 12),
                TextField(
                  controller: controller,
                  autofocus: true,
                  autocorrect: false,
                  enableSuggestions: false,
                  obscureText: obscured,
                  autofillHints: const [AutofillHints.password],
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    hintText: '4e1bf343-3d91-4d9c-a8e1-1234567890ab',
                    suffixIcon: IconButton(
                      tooltip: obscured
                          ? context.l10n.appSettings_showApiKey
                          : context.l10n.appSettings_hideApiKey,
                      icon: Icon(
                        obscured
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () =>
                          setDialogState(() => obscured = !obscured),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.common_cancel),
            ),
            TextButton(
              onPressed: () async {
                final apiKey = controller.text.trim();
                await settingsService.setMapTileApiKey(
                  apiKey == maskedApiKey ? currentApiKey : apiKey,
                );
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
              },
              child: Text(context.l10n.common_save),
            ),
          ],
        ),
      ),
    );
  }

  /// Unlike the Stadia key there is no demo value to hide behind a mask, and
  /// the user has to be able to check what they pasted, so the field shows the
  /// key as entered.
  void _showYandexApiKeyDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final controller = TextEditingController(
      text: settingsService.settings.effectiveMapYandexApiKey,
    );
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.appSettings_yandexApiKey),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.appSettings_yandexApiKeyDialogDescription),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                autofocus: true,
                autocorrect: false,
                enableSuggestions: false,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: '12345678-90ab-cdef-1234-567890abcdef',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              await settingsService.setMapYandexApiKey(controller.text.trim());
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
            },
            child: Text(context.l10n.common_save),
          ),
        ],
      ),
    );
  }

  void _showYandexSigningSecretDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final controller = TextEditingController(
      text: settingsService.settings.effectiveMapYandexSigningSecret,
    );
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.appSettings_yandexSigningSecret),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.appSettings_yandexSigningSecretDialogDescription,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                autofocus: true,
                autocorrect: false,
                enableSuggestions: false,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'bXktc2lnbmluZy1zZWNyZXQ=',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              await settingsService.setMapYandexSigningSecret(
                controller.text.trim(),
              );
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
            },
            child: Text(context.l10n.common_save),
          ),
        ],
      ),
    );
  }

  void _showYandexTileScaleDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    double selected = settingsService.settings.mapYandexTileScale;
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: Text(context.l10n.appSettings_yandexTileScale),
          content: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.appSettings_yandexTileScaleDescription),
                const SizedBox(height: 8),
                RadioGroup<double>(
                  groupValue: selected,
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => selected = value);
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final option
                          in AppSettings.mapYandexTileScaleOptions)
                        RadioListTile<double>(
                          value: option,
                          title: Text(_formatTileScale(option)),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.common_cancel),
            ),
            TextButton(
              onPressed: () async {
                await settingsService.setMapYandexTileScale(selected);
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
              },
              child: Text(context.l10n.common_save),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTranslationContent(
    BuildContext context,
    AppSettingsService settingsService,
    TranslationService translationService,
  ) {
    final settings = settingsService.settings;
    final translationEnabled = settings.translationEnabled;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: const Icon(Icons.translate, size: 20),
          title: Text(context.l10n.translation_enableTitle),
          subtitle: Text(context.l10n.translation_enableSubtitle),
          value: settings.translationEnabled,
          onChanged: settingsService.setTranslationEnabled,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: Icon(
            Icons.auto_awesome_outlined,
            size: 20,
            color: translationEnabled ? null : Theme.of(context).disabledColor,
          ),
          title: Text(
            context.l10n.translation_autoIncomingTitle,
            style: TextStyle(
              color: translationEnabled
                  ? null
                  : Theme.of(context).disabledColor,
            ),
          ),
          subtitle: Text(
            context.l10n.translation_autoIncomingSubtitle,
            style: TextStyle(
              color: translationEnabled
                  ? null
                  : Theme.of(context).disabledColor,
            ),
          ),
          value: settings.autoTranslateIncomingMessages,
          onChanged: translationEnabled
              ? settingsService.setAutoTranslateIncomingMessages
              : null,
        ),
        const Divider(height: 1, indent: 16),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          secondary: Icon(
            Icons.outgoing_mail,
            size: 20,
            color: translationEnabled ? null : Theme.of(context).disabledColor,
          ),
          title: Text(
            context.l10n.translation_composerTitle,
            style: TextStyle(
              color: translationEnabled
                  ? null
                  : Theme.of(context).disabledColor,
            ),
          ),
          subtitle: Text(
            context.l10n.translation_composerSubtitle,
            style: TextStyle(
              color: translationEnabled
                  ? null
                  : Theme.of(context).disabledColor,
            ),
          ),
          value: settings.composerTranslationEnabled,
          onChanged: translationEnabled
              ? settingsService.setComposerTranslationEnabled
              : null,
        ),
        const Divider(height: 1, indent: 16),
        InkWell(
          onTap: () => _showTranslationLanguageDialog(context, settingsService),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.language, size: 20, color: scheme.onSurfaceVariant),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.translation_targetLanguage,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _translationLanguageLabel(
                          context,
                          settings.translationTargetLanguageCode,
                        ),
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: scheme.onSurfaceVariant,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, indent: 16),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: DropdownButtonFormField<String>(
            initialValue: settings.translationSelectedModelId,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: context.l10n.translation_downloadedModelLabel,
              border: const OutlineInputBorder(),
            ),
            items: [
              for (final model in settings.translationDownloadedModels)
                DropdownMenuItem(
                  value: model.id,
                  child: Text(
                    translationModelFriendlyName(model),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: settings.translationDownloadedModels.isEmpty
                ? null
                : (value) {
                    settingsService.setTranslationSelectedModelId(value);
                  },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: DropdownButtonFormField<String>(
            initialValue: null,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: context.l10n.translation_presetModelLabel,
              border: const OutlineInputBorder(),
            ),
            items: [
              for (final preset in translationPresetModels)
                DropdownMenuItem(
                  value: preset.sourceUrl,
                  child: Text(
                    translationModelFriendlyName(preset),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: translationService.isBusy
                ? null
                : (value) async {
                    if (value == null) return;
                    final preset = translationPresetModels.firstWhere(
                      (entry) => entry.sourceUrl == value,
                    );
                    await _downloadTranslationModel(
                      context,
                      translationService,
                      settingsService,
                      sourceUrl: preset.sourceUrl,
                      fileName: preset.name,
                      id: preset.id,
                    );
                  },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TranslationUrlField(
                initialValue: settings.translationModelSourceUrl ?? '',
                onChanged: settingsService.setTranslationModelSourceUrl,
                onDownload: translationService.isBusy
                    ? null
                    : (url) => _downloadTranslationModel(
                        context,
                        translationService,
                        settingsService,
                        sourceUrl: url,
                      ),
                downloadLabel: translationService.isDownloading
                    ? context.l10n.translation_downloading
                    : translationService.isBusy
                    ? context.l10n.translation_working
                    : context.l10n.translation_downloadModel,
                isDownloading: translationService.isDownloading,
                onCancel: translationService.cancelDownload,
                labelText: context.l10n.translation_manualUrlLabel,
                stopLabel: context.l10n.translation_stop,
              ),
              if (translationService.isDownloading) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value:
                        translationService.downloadFileName ==
                            'Merging chunks...'
                        ? null
                        : translationService.downloadProgress,
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _downloadProgressLabel(context, translationService),
                    style: MeshTheme.mono(
                      fontSize: 12,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
              if (settings.translationDownloadedModels.isNotEmpty) ...[
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    context.l10n.translation_downloadedModels,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                const SizedBox(height: 8),
                for (final model in settings.translationDownloadedModels)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Icon(
                          model.id == settings.translationSelectedModelId
                              ? Icons.check_circle
                              : Icons.memory_outlined,
                          size: 20,
                          color: model.id == settings.translationSelectedModelId
                              ? scheme.primary
                              : scheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(MeshRadii.xs),
                            onTap: () => settingsService
                                .setTranslationSelectedModelId(model.id),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translationModelFriendlyName(model),
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  _downloadedModelLabel(model),
                                  style: MeshTheme.mono(
                                    fontSize: 11,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: context.l10n.translation_deleteModel,
                          onPressed: translationService.isBusy
                              ? null
                              : () => _deleteTranslationModel(
                                  context,
                                  translationService,
                                  model,
                                ),
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ),
                  ),
              ],
              if (translationService.lastError != null) ...[
                const SizedBox(height: 8),
                Text(
                  translationService.lastError!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCyr2LatContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final selectedProfile = settingsService.getSelectedCyr2LatProfile();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: settingsService.settings.selectedCyr2latProfileId,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: context.l10n.channels_cyr2latSettingsSubheading,
            border: const OutlineInputBorder(),
          ),
          items: settingsService.settings.cyr2latProfiles.map((profile) {
            return DropdownMenuItem(
              value: profile.id,
              child: Text(
                profile.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              settingsService.setSelectedCyr2LatProfile(value);
            }
          },
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () =>
                    _showAddCyr2LatProfileDialog(context, settingsService),
                icon: const Icon(Icons.add),
                label: Text(context.l10n.common_add),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _showEditCyr2LatProfileDialog(
                  context,
                  settingsService,
                  selectedProfile,
                ),
                icon: const Icon(Icons.edit),
                label: Text(context.l10n.common_edit),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: settingsService.settings.cyr2latProfiles.length > 1
                    ? () => _showDeleteCyr2LatProfileDialog(
                        context,
                        settingsService,
                        selectedProfile,
                      )
                    : null,
                icon: const Icon(Icons.delete),
                label: Text(context.l10n.common_delete),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDebugContent(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      secondary: const Icon(Icons.bug_report_outlined, size: 20),
      title: Text(context.l10n.appSettings_appDebugLogging),
      subtitle: Text(context.l10n.appSettings_appDebugLoggingSubtitle),
      value: settingsService.settings.appDebugLogEnabled,
      onChanged: (value) async {
        await settingsService.setAppDebugLogEnabled(value);
        if (!context.mounted) return;
        showDismissibleSnackBar(
          context,
          content: Text(
            value
                ? context.l10n.appSettings_appDebugLoggingEnabled
                : context.l10n.appSettings_appDebugLoggingDisabled,
          ),
          duration: const Duration(seconds: 2),
        );
      },
    );
  }

  String _languageLabel(BuildContext context, String? languageCode) {
    switch (languageCode) {
      case 'en':
        return context.l10n.appSettings_languageEn;
      case 'fr':
        return context.l10n.appSettings_languageFr;
      case 'es':
        return context.l10n.appSettings_languageEs;
      case 'de':
        return context.l10n.appSettings_languageDe;
      case 'pl':
        return context.l10n.appSettings_languagePl;
      case 'sl':
        return context.l10n.appSettings_languageSl;
      case 'pt':
        return context.l10n.appSettings_languagePt;
      case 'pt_PT':
        return context.l10n.appSettings_languagePtPt;
      case 'it':
        return context.l10n.appSettings_languageIt;
      case 'zh':
        return context.l10n.appSettings_languageZh;
      case 'sv':
        return context.l10n.appSettings_languageSv;
      case 'nl':
        return context.l10n.appSettings_languageNl;
      case 'sk':
        return context.l10n.appSettings_languageSk;
      case 'bg':
        return context.l10n.appSettings_languageBg;
      case 'ru':
        return context.l10n.appSettings_languageRu;
      case 'uk':
        return context.l10n.appSettings_languageUk;
      case 'hu':
        return context.l10n.appSettings_languageHu;
      case 'ja':
        return context.l10n.appSettings_languageJa;
      case 'ko':
        return context.l10n.appSettings_languageKo;
      default:
        return context.l10n.appSettings_languageSystem;
    }
  }

  void _showLanguageSheet(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    showMeshSheet(
      context,
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BottomSheetHeader(title: context.l10n.appSettings_language),
          // Keep the header visible; let the list use the remaining height.
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 400),
              child: ListView(
                children: [
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageSystem,
                    value: null,
                    selected: settingsService.settings.languageOverride == null,
                    onTap: () {
                      settingsService.setLanguageOverride(null);
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageEn,
                    value: 'en',
                    selected: settingsService.settings.languageOverride == 'en',
                    onTap: () {
                      settingsService.setLanguageOverride('en');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageFr,
                    value: 'fr',
                    selected: settingsService.settings.languageOverride == 'fr',
                    onTap: () {
                      settingsService.setLanguageOverride('fr');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageEs,
                    value: 'es',
                    selected: settingsService.settings.languageOverride == 'es',
                    onTap: () {
                      settingsService.setLanguageOverride('es');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageDe,
                    value: 'de',
                    selected: settingsService.settings.languageOverride == 'de',
                    onTap: () {
                      settingsService.setLanguageOverride('de');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languagePl,
                    value: 'pl',
                    selected: settingsService.settings.languageOverride == 'pl',
                    onTap: () {
                      settingsService.setLanguageOverride('pl');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageSl,
                    value: 'sl',
                    selected: settingsService.settings.languageOverride == 'sl',
                    onTap: () {
                      settingsService.setLanguageOverride('sl');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languagePt,
                    value: 'pt',
                    selected: settingsService.settings.languageOverride == 'pt',
                    onTap: () {
                      settingsService.setLanguageOverride('pt');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languagePtPt,
                    value: 'pt_PT',
                    selected: settingsService.settings.languageOverride == 'pt_PT',
                    onTap: () {
                      settingsService.setLanguageOverride('pt_PT');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageIt,
                    value: 'it',
                    selected: settingsService.settings.languageOverride == 'it',
                    onTap: () {
                      settingsService.setLanguageOverride('it');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageZh,
                    value: 'zh',
                    selected: settingsService.settings.languageOverride == 'zh',
                    onTap: () {
                      settingsService.setLanguageOverride('zh');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageSv,
                    value: 'sv',
                    selected: settingsService.settings.languageOverride == 'sv',
                    onTap: () {
                      settingsService.setLanguageOverride('sv');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageNl,
                    value: 'nl',
                    selected: settingsService.settings.languageOverride == 'nl',
                    onTap: () {
                      settingsService.setLanguageOverride('nl');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageSk,
                    value: 'sk',
                    selected: settingsService.settings.languageOverride == 'sk',
                    onTap: () {
                      settingsService.setLanguageOverride('sk');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageBg,
                    value: 'bg',
                    selected: settingsService.settings.languageOverride == 'bg',
                    onTap: () {
                      settingsService.setLanguageOverride('bg');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageRu,
                    value: 'ru',
                    selected: settingsService.settings.languageOverride == 'ru',
                    onTap: () {
                      settingsService.setLanguageOverride('ru');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageUk,
                    value: 'uk',
                    selected: settingsService.settings.languageOverride == 'uk',
                    onTap: () {
                      settingsService.setLanguageOverride('uk');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageHu,
                    value: 'hu',
                    selected: settingsService.settings.languageOverride == 'hu',
                    onTap: () {
                      settingsService.setLanguageOverride('hu');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageJa,
                    value: 'ja',
                    selected: settingsService.settings.languageOverride == 'ja',
                    onTap: () {
                      settingsService.setLanguageOverride('ja');
                      Navigator.pop(ctx);
                    },
                  ),
                  _sheetOption<String?>(
                    ctx,
                    label: context.l10n.appSettings_languageKo,
                    value: 'ko',
                    selected: settingsService.settings.languageOverride == 'ko',
                    onTap: () {
                      settingsService.setLanguageOverride('ko');
                      Navigator.pop(ctx);
                    },
                  ),
                  SizedBox(height: MediaQuery.paddingOf(ctx).bottom + 8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showTimeFilterSheet(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    showMeshSheet(
      context,
      // Scroll complete labels when the sheet is taller than the viewport.
      builder: (ctx) => SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(title: context.l10n.appSettings_mapTimeFilter),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(context.l10n.appSettings_showNodesDiscoveredWithin),
            ),
            _sheetOption<double>(
              ctx,
              label: context.l10n.appSettings_allTime,
              value: 0,
              selected: settingsService.settings.mapTimeFilterHours == 0,
              onTap: () {
                settingsService.setMapTimeFilterHours(0);
                Navigator.pop(ctx);
              },
            ),
            _sheetOption<double>(
              ctx,
              label: context.l10n.appSettings_lastHour,
              value: 1,
              selected: settingsService.settings.mapTimeFilterHours == 1,
              onTap: () {
                settingsService.setMapTimeFilterHours(1);
                Navigator.pop(ctx);
              },
            ),
            _sheetOption<double>(
              ctx,
              label: context.l10n.appSettings_last6Hours,
              value: 6,
              selected: settingsService.settings.mapTimeFilterHours == 6,
              onTap: () {
                settingsService.setMapTimeFilterHours(6);
                Navigator.pop(ctx);
              },
            ),
            _sheetOption<double>(
              ctx,
              label: context.l10n.appSettings_last24Hours,
              value: 24,
              selected: settingsService.settings.mapTimeFilterHours == 24,
              onTap: () {
                settingsService.setMapTimeFilterHours(24);
                Navigator.pop(ctx);
              },
            ),
            _sheetOption<double>(
              ctx,
              label: context.l10n.appSettings_lastWeek,
              value: 168,
              selected: settingsService.settings.mapTimeFilterHours == 168,
              onTap: () {
                settingsService.setMapTimeFilterHours(168);
                Navigator.pop(ctx);
              },
            ),
            SizedBox(height: MediaQuery.paddingOf(ctx).bottom + 8),
          ],
        ),
      ),
    );
  }

  void _showUnitsSheet(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    showMeshSheet(
      context,
      // Scroll complete labels when the sheet is taller than the viewport.
      builder: (ctx) => SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(title: context.l10n.appSettings_unitsTitle),
            _sheetOption<UnitSystem>(
              ctx,
              label: context.l10n.appSettings_unitsMetric,
              value: UnitSystem.metric,
              selected: settingsService.settings.unitSystem == UnitSystem.metric,
              onTap: () {
                settingsService.setUnitSystem(UnitSystem.metric);
                Navigator.pop(ctx);
              },
            ),
            _sheetOption<UnitSystem>(
              ctx,
              label: context.l10n.appSettings_unitsImperial,
              value: UnitSystem.imperial,
              selected:
                  settingsService.settings.unitSystem == UnitSystem.imperial,
              onTap: () {
                settingsService.setUnitSystem(UnitSystem.imperial);
                Navigator.pop(ctx);
              },
            ),
            SizedBox(height: MediaQuery.paddingOf(ctx).bottom + 8),
          ],
        ),
      ),
    );
  }

  Widget _sheetOption<T>(
    BuildContext context, {
    required String label,
    required T value,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
        color: selected ? scheme.primary : scheme.onSurfaceVariant,
      ),
      title: Text(label),
      onTap: onTap,
    );
  }

  void _showTranslationLanguageDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    showDialog(
      context: context,
      builder: (context) => _TranslationLanguageDialogContent(
        currentLanguageCode:
            settingsService.settings.translationTargetLanguageCode,
        onLanguageSelected: (value) {
          settingsService.setTranslationTargetLanguageCode(value);
          Navigator.pop(context);
        },
      ),
    );
  }

  Future<void> _downloadTranslationModel(
    BuildContext context,
    TranslationService translationService,
    AppSettingsService settingsService, {
    required String sourceUrl,
    String? fileName,
    String? id,
  }) async {
    if (sourceUrl.isEmpty) {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.translation_enterUrlFirst),
      );
      return;
    }
    try {
      await translationService.downloadModel(
        sourceUrl: sourceUrl,
        fileName: fileName,
        id: id,
      );
      if (!context.mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.translation_modelDownloaded),
      );
      await settingsService.setTranslationEnabled(true);
    } on TranslationDownloadCancelled {
      if (!context.mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.translation_downloadStopped),
      );
    } catch (error) {
      if (!context.mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(
          context.l10n.translation_downloadFailed(error.toString()),
        ),
      );
    }
  }

  String _translationLanguageLabel(BuildContext context, String? languageCode) {
    if (languageCode == null || languageCode.isEmpty) {
      return context.l10n.translation_useAppLanguage;
    }
    for (final option in supportedTranslationLanguages) {
      if (option.code == languageCode) {
        return option.label;
      }
    }
    return languageCode.toUpperCase();
  }

  String _downloadProgressLabel(
    BuildContext context,
    TranslationService translationService,
  ) {
    final fileName = translationService.downloadFileName ?? 'Model';
    if (fileName == 'Merging chunks...') {
      return context.l10n.translation_mergingChunks;
    }
    final currentMb = translationService.downloadedBytes / (1024 * 1024);
    final totalBytes = translationService.downloadTotalBytes;
    if (totalBytes == null || totalBytes <= 0) {
      return '$fileName: ${currentMb.toStringAsFixed(1)} MB';
    }
    final totalMb = totalBytes / (1024 * 1024);
    final percent = ((translationService.downloadProgress ?? 0) * 100)
        .toStringAsFixed(0);
    return '$fileName: ${currentMb.toStringAsFixed(1)} / ${totalMb.toStringAsFixed(1)} MB ($percent%)';
  }

  Future<void> _deleteTranslationModel(
    BuildContext context,
    TranslationService translationService,
    TranslationModelRecord model,
  ) async {
    try {
      await translationService.removeModel(model);
      if (!context.mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(
          context.l10n.appSettings_translationModelDeleted(
            translationModelFriendlyName(model),
          ),
        ),
      );
    } catch (error) {
      if (!context.mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(
          context.l10n.appSettings_translationModelDeleteFailed('$error'),
        ),
      );
    }
  }

  String _downloadedModelLabel(TranslationModelRecord model) {
    final sizeMb = model.fileSizeBytes / (1024 * 1024);
    final source = model.sourceUrl.isEmpty ? model.name : model.sourceUrl;
    return '${sizeMb.toStringAsFixed(1)} MB • $source';
  }

  Widget _buildMcmpTextLimitCard(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: const Icon(Icons.compress, size: 20),
      title: Text(context.l10n.settings_mcmpTextLimit),
      subtitle: Text('${settingsService.settings.mcmpTextLimit}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showMcmpTextLimitDialog(context, settingsService),
    );
  }

  Widget _buildDoNotFilterChannelsCard(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.settings_doNotFilterMessagesOnChannels,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            context.l10n.settings_doNotFilterMessagesOnChannelsSubtitle,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          TextFormField(
            initialValue:
                settingsService.settings.doNotFilterMessagesOnChannels,
            minLines: 3,
            maxLines: 6,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'One channel name per line',
            ),
            onChanged: (value) {
              settingsService.setDoNotFilterMessagesOnChannels(value);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSendingDelayTile(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return ListTile(
      leading: const Icon(Icons.schedule),
      title: Text(context.l10n.settings_sendingDelayForCancellation),
      subtitle: Text(
        '${settingsService.settings.sendingDelayForCancellationSeconds}',
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showSendingDelayDialog(context, settingsService),
    );
  }

  Widget _buildChannelResendTimeoutTile(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return ListTile(
      leading: const Icon(Icons.send_time_extension_outlined),
      title: Text(context.l10n.settings_channelResendTimeoutTitle),
      subtitle: Text('${settingsService.settings.channelResendTimeoutSeconds}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showChannelResendTimeoutDialog(context, settingsService),
    );
  }

  Widget _buildChannelMaxbytesOutgoingTile(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return ListTile(
      leading: const Icon(Icons.data_usage),
      title: Text(context.l10n.settings_channelMaxbytesOutgoingTitle),
      subtitle: Text('${settingsService.settings.channelMaxbytesOutgoing}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showChannelMaxbytesOutgoingDialog(context, settingsService),
    );
  }

  Widget _buildQuickAnswersTile(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return ListTile(
      leading: const Icon(Icons.quickreply_outlined),
      title: Text(context.l10n.settings_quickAnswersTitle),
      subtitle: Text(context.l10n.settings_quickAnswersSubtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showQuickAnswersDialog(context, settingsService),
    );
  }

  Widget _buildCopyMsgPathTile(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return ListTile(
      leading: const Icon(Icons.account_tree_outlined),
      title: Text(context.l10n.settings_copyMsgPathTitle),
      subtitle: Text(context.l10n.settings_copyMsgPathDscr),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showCopyMsgPathTemplateDialog(context, settingsService),
    );
  }

  Widget _buildChannelsSendAsBinaryTile(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    return SwitchListTile(
      secondary: const Icon(Icons.data_object_outlined),
      title: Text(context.l10n.settings_channelsSendAsBinary),
      value: settingsService.settings.channelsSendAsBinary,
      onChanged: settingsService.setChannelsSendAsBinary,
    );
  }

  void _showMcmpTextLimitDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final controller = TextEditingController(
      text: settingsService.settings.mcmpTextLimit.toString(),
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.settings_mcmpTextLimit),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(dialogContext.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              final value = int.tryParse(controller.text.trim());
              if (value == null) return;
              await settingsService.setMcmpTextLimit(value);
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
            },
            child: Text(dialogContext.l10n.common_save),
          ),
        ],
      ),
    );
  }

  void _showSendingDelayDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final controller = TextEditingController(
      text: settingsService.settings.sendingDelayForCancellationSeconds
          .toString(),
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.settings_sendingDelayForCancellation),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(dialogContext.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              final value = int.tryParse(controller.text.trim());
              if (value == null) return;
              await settingsService.setSendingDelayForCancellationSeconds(
                value,
              );
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
            },
            child: Text(dialogContext.l10n.common_save),
          ),
        ],
      ),
    );
  }

  void _showChannelResendTimeoutDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final controller = TextEditingController(
      text: settingsService.settings.channelResendTimeoutSeconds.toString(),
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.settings_channelResendTimeoutTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(dialogContext.l10n.settings_channelResendTimeoutSubtitle),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              autofocus: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(2),
              ],
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(dialogContext.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              final value = AppSettings.normalizeChannelResendTimeoutSeconds(
                controller.text.trim(),
              );
              await settingsService.setChannelResendTimeoutSeconds(value);
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
            },
            child: Text(dialogContext.l10n.common_save),
          ),
        ],
      ),
    );
  }

  void _showChannelMaxbytesOutgoingDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final controller = TextEditingController(
      text: settingsService.settings.channelMaxbytesOutgoing.toString(),
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.settings_channelMaxbytesOutgoingTitle),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 320),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dialogContext.l10n.settings_channelMaxbytesOutgoingSubtitle,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: controller,
                  autofocus: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4),
                  ],
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(dialogContext.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              final value = AppSettings.normalizeChannelMaxbytesOutgoing(
                controller.text.trim(),
              );
              await settingsService.setChannelMaxbytesOutgoing(value);
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
            },
            child: Text(dialogContext.l10n.common_save),
          ),
        ],
      ),
    );
  }

  void _showQuickAnswersDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final controller = TextEditingController();
    var answers = List<QuickAnswer>.from(settingsService.settings.quickAnswers);
    String? addErrorText;
    var addSendAtSelect = false;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: Text(dialogContext.l10n.settings_quickAnswersTitle),
          content: SizedBox(
            width: double.maxFinite,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(dialogContext).height * 0.7,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: controller,
                      autofocus: true,
                      minLines: 2,
                      maxLines: 2,
                      onChanged: (_) {
                        if (addErrorText == null) return;
                        setState(() => addErrorText = null);
                      },
                      decoration: InputDecoration(
                        labelText:
                            dialogContext.l10n.settings_quickAnswersAddText,
                        errorText: addErrorText,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      value: addSendAtSelect,
                      title: Text(
                        dialogContext.l10n.settings_quickAnswersSendAtSelect,
                      ),
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (value) {
                        setState(() => addSendAtSelect = value ?? false);
                      },
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            controller.clear();
                            if (addErrorText != null) {
                              setState(() => addErrorText = null);
                            }
                          },
                          child: Text(dialogContext.l10n.common_clear),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: () async {
                            final text = controller.text;
                            if (text.trim().isEmpty) return;
                            if (answers.any((answer) => answer.text == text)) {
                              setState(() {
                                addErrorText = dialogContext
                                    .l10n
                                    .settings_quickAnswersExists;
                              });
                              return;
                            }
                            final updated = [
                              ...answers,
                              QuickAnswer(
                                id: _newQuickAnswerId(answers),
                                text: text,
                                sendAtSelect: addSendAtSelect,
                              ),
                            ];
                            await settingsService.setQuickAnswers(updated);
                            if (!dialogContext.mounted) return;
                            setState(() {
                              answers = updated;
                              addErrorText = null;
                              addSendAtSelect = false;
                              controller.clear();
                            });
                          },
                          child: Text(dialogContext.l10n.common_add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ReorderableListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      buildDefaultDragHandles: false,
                      itemCount: answers.length,
                      onReorderItem: (oldIndex, newIndex) async {
                        final updated = List<QuickAnswer>.from(answers);
                        final item = updated.removeAt(oldIndex);
                        updated.insert(newIndex, item);
                        setState(() => answers = updated);
                        await settingsService.setQuickAnswers(updated);
                      },
                      itemBuilder: (context, index) {
                        final answer = answers[index];
                        return _buildQuickAnswerListItem(
                          dialogContext,
                          answer.text,
                          sendAtSelect: answer.sendAtSelect,
                          key: ValueKey(answer.id),
                          dragIndex: index,
                          onEdit: () async {
                            final edited = await _showQuickAnswerEditDialog(
                              dialogContext,
                              answer,
                              existingAnswers: [
                                for (final existingAnswer in answers)
                                  if (existingAnswer.id != answer.id)
                                    existingAnswer.text,
                              ],
                            );
                            if (edited == null || edited.text.trim().isEmpty) {
                              return;
                            }
                            final updated = List<QuickAnswer>.from(answers)
                              ..[index] = edited;
                            await settingsService.setQuickAnswers(updated);
                            if (!dialogContext.mounted) return;
                            setState(() => answers = updated);
                          },
                          onDelete: () async {
                            final updated = List<QuickAnswer>.from(answers)
                              ..removeAt(index);
                            await settingsService.setQuickAnswers(updated);
                            if (!dialogContext.mounted) return;
                            setState(() => answers = updated);
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(dialogContext.l10n.common_close),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAnswerListItem(
    BuildContext context,
    String answer, {
    required bool sendAtSelect,
    required Key key,
    required int dragIndex,
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      key: key,
      margin: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    answer,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                const SizedBox(width: 8),
                if (sendAtSelect) ...[
                  Icon(
                    Icons.flash_on_outlined,
                    size: 14,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                ],
                ReorderableDelayedDragStartListener(
                  index: dragIndex,
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: Icon(
                      Icons.drag_handle,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: onEdit,
                  child: Text(context.l10n.common_edit),
                ),
                TextButton(
                  onPressed: onDelete,
                  child: Text(context.l10n.common_delete),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showCopyMsgPathTemplateDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final controller = TextEditingController(
      text: settingsService.settings.copyMsgPathTemplate,
    );
    final finalController = TextEditingController(
      text: settingsService.settings.copyMsgPathFinalTemplate,
    );
    final dialogFocusNode = FocusNode();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.settings_copyMsgPathEditTemplateTitle),
        content: Focus(
          focusNode: dialogFocusNode,
          onFocusChange: (hasFocus) {
            if (!hasFocus) {
              SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
            }
          },
          child: SizedBox(
            width: double.maxFinite,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(dialogContext).height * 0.62,
              ),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dialogContext.l10n.settings_copyMsgPathEditTemplateDscr,
                      style: Theme.of(dialogContext).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: controller,
                      autofocus: true,
                      keyboardType: TextInputType.multiline,
                      minLines: 2,
                      maxLines: 2,
                      scrollPhysics: const ClampingScrollPhysics(),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      dialogContext.l10n.settings_copyMsgPathEditFinalTitle,
                      style: Theme.of(dialogContext).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dialogContext.l10n.settings_copyMsgPathEditFinalDscr,
                      style: Theme.of(dialogContext).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: finalController,
                      keyboardType: TextInputType.multiline,
                      minLines: 3,
                      maxLines: 3,
                      scrollPhysics: const ClampingScrollPhysics(),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Flexible(
                          fit: FlexFit.loose,
                          child: TextButton(
                            onPressed: () {
                              controller.text =
                                  AppSettings.defaultCopyMsgPathTemplate;
                              finalController.text =
                                  AppSettings.defaultCopyMsgPathFinalTemplate;
                              controller.selection = TextSelection.collapsed(
                                offset: controller.text.length,
                              );
                              finalController.selection =
                                  TextSelection.collapsed(
                                    offset: finalController.text.length,
                                  );
                            },
                            child: Text(
                              dialogContext.l10n.common_default,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              softWrap: false,
                            ),
                          ),
                        ),
                        Flexible(
                          fit: FlexFit.loose,
                          child: TextButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            child: Text(
                              dialogContext.l10n.common_cancel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              softWrap: false,
                            ),
                          ),
                        ),
                        Flexible(
                          fit: FlexFit.loose,
                          child: TextButton(
                            onPressed: () async {
                              await settingsService.setCopyMsgPathTemplates(
                                hopTemplate: controller.text,
                                finalTemplate: finalController.text,
                              );
                              if (!dialogContext.mounted) return;
                              Navigator.pop(dialogContext);
                            },
                            child: Text(
                              dialogContext.l10n.common_save,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              softWrap: false,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ).whenComplete(dialogFocusNode.dispose);
  }

  Future<QuickAnswer?> _showQuickAnswerEditDialog(
    BuildContext context,
    QuickAnswer answer, {
    required List<String> existingAnswers,
  }) {
    final controller = TextEditingController(text: answer.text);
    String? errorText;
    var sendAtSelect = answer.sendAtSelect;

    return showDialog<QuickAnswer>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: Text(dialogContext.l10n.settings_quickAnswersEditText),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                autofocus: true,
                minLines: 2,
                maxLines: 2,
                onChanged: (_) {
                  if (errorText == null) return;
                  setState(() => errorText = null);
                },
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  errorText: errorText,
                ),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: sendAtSelect,
                title: Text(
                  dialogContext.l10n.settings_quickAnswersSendAtSelect,
                ),
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (value) {
                  setState(() => sendAtSelect = value ?? false);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(dialogContext.l10n.common_cancel),
            ),
            TextButton(
              onPressed: () {
                final text = controller.text;
                if (existingAnswers.contains(text)) {
                  setState(() {
                    errorText = dialogContext.l10n.settings_quickAnswersExists;
                  });
                  return;
                }
                Navigator.pop(
                  dialogContext,
                  answer.copyWith(text: text, sendAtSelect: sendAtSelect),
                );
              },
              child: Text(dialogContext.l10n.common_save),
            ),
          ],
        ),
      ),
    );
  }

  String _newQuickAnswerId(List<QuickAnswer> existingAnswers) {
    final existingIds = {for (final answer in existingAnswers) answer.id};
    var seed = DateTime.now().microsecondsSinceEpoch;
    var id = 'qa_$seed';
    while (existingIds.contains(id)) {
      seed++;
      id = 'qa_$seed';
    }
    return id;
  }

  void _showAddCyr2LatProfileDialog(
    BuildContext context,
    AppSettingsService settingsService,
  ) {
    final nameController = TextEditingController();
    final jsonController = TextEditingController(
      text: const JsonEncoder.withIndent('  ').convert(Cyr2Lat.defaultCharMap),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.settings_cyr2latProfileAdd),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: context.l10n.settings_cyr2latProfileName,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: jsonController,
                maxLines: 15,
                decoration: InputDecoration(
                  labelText: context.l10n.channels_cyr2latSettingsDialogHint,
                  border: const OutlineInputBorder(),
                  hintText: context.l10n.channels_cyr2latSettingsDscr,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              if (nameController.text.isEmpty) {
                showDismissibleSnackBar(
                  context,
                  content: Text(context.l10n.settings_cyr2latProfileNameEmpty),
                );
                return;
              }
              try {
                final json =
                    jsonDecode(jsonController.text) as Map<String, dynamic>;
                final map = json.map(
                  (key, value) => MapEntry(key, value.toString()),
                );
                final profile = Cyr2LatProfile(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: nameController.text,
                  charMap: map,
                );
                await settingsService.addCyr2LatProfile(profile);
                if (!context.mounted) return;
                Navigator.pop(context);
                showDismissibleSnackBar(
                  context,
                  content: Text(context.l10n.settings_cyr2latProfileAdded),
                );
              } catch (e) {
                showDismissibleSnackBar(
                  context,
                  content: Text(
                    context.l10n.channels_cyr2latSettingsDialogWrongJSON(
                      e.toString(),
                    ),
                  ),
                );
              }
            },
            child: Text(context.l10n.common_save),
          ),
        ],
      ),
    );
  }

  void _showEditCyr2LatProfileDialog(
    BuildContext context,
    AppSettingsService settingsService,
    Cyr2LatProfile profile,
  ) {
    final nameController = TextEditingController(text: profile.name);
    final jsonController = TextEditingController(
      text: const JsonEncoder.withIndent('  ').convert(profile.charMap),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.settings_cyr2latProfileEdit),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: context.l10n.settings_cyr2latProfileName,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: jsonController,
                maxLines: 15,
                decoration: InputDecoration(
                  labelText: context.l10n.channels_cyr2latSettingsDialogHint,
                  border: const OutlineInputBorder(),
                  hintText: context.l10n.channels_cyr2latSettingsDscr,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              if (nameController.text.isEmpty) {
                showDismissibleSnackBar(
                  context,
                  content: Text(context.l10n.settings_cyr2latProfileNameEmpty),
                );
                return;
              }
              try {
                final json =
                    jsonDecode(jsonController.text) as Map<String, dynamic>;
                final map = json.map(
                  (key, value) => MapEntry(key, value.toString()),
                );
                final updatedProfile = profile.copyWith(
                  name: nameController.text,
                  charMap: map,
                );
                await settingsService.updateCyr2LatProfile(updatedProfile);
                if (!context.mounted) return;
                Navigator.pop(context);
                showDismissibleSnackBar(
                  context,
                  content: Text(context.l10n.settings_cyr2latProfileUpdated),
                );
              } catch (e) {
                showDismissibleSnackBar(
                  context,
                  content: Text(
                    context.l10n.channels_cyr2latSettingsDialogWrongJSON(
                      e.toString(),
                    ),
                  ),
                );
              }
            },
            child: Text(context.l10n.common_save),
          ),
        ],
      ),
    );
  }

  void _showDeleteCyr2LatProfileDialog(
    BuildContext context,
    AppSettingsService settingsService,
    Cyr2LatProfile profile,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.settings_cyr2latProfileDelete),
        content: Text(
          context.l10n.settings_cyr2latProfileDeleteDscr(profile.name),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.common_cancel),
          ),
          TextButton(
            onPressed: () async {
              await settingsService.removeCyr2LatProfile(profile.id);
              if (!context.mounted) return;
              Navigator.pop(context);
              showDismissibleSnackBar(
                context,
                content: Text(context.l10n.settings_cyr2latProfileDeleted),
              );
            },
            child: Text(context.l10n.common_delete),
          ),
        ],
      ),
    );
  }
}

/// Owns the [TextEditingController] for the manual model URL field so it
/// survives rebuilds of the parent [Consumer3].
class _TranslationUrlField extends StatefulWidget {
  const _TranslationUrlField({
    required this.initialValue,
    required this.onChanged,
    required this.onDownload,
    required this.downloadLabel,
    required this.isDownloading,
    required this.onCancel,
    required this.labelText,
    required this.stopLabel,
  });

  final String initialValue;
  final ValueChanged<String> onChanged;
  final void Function(String url)? onDownload;
  final String downloadLabel;
  final bool isDownloading;
  final VoidCallback onCancel;
  final String labelText;
  final String stopLabel;

  @override
  State<_TranslationUrlField> createState() => _TranslationUrlFieldState();
}

class _TranslationUrlFieldState extends State<_TranslationUrlField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: widget.labelText,
            border: const OutlineInputBorder(),
          ),
          onChanged: widget.onChanged,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: widget.onDownload == null
                    ? null
                    : () => widget.onDownload!(_controller.text.trim()),
                icon: const Icon(Icons.download),
                label: Text(widget.downloadLabel),
              ),
            ),
            if (widget.isDownloading) ...[
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: widget.onCancel,
                icon: const Icon(Icons.stop_circle_outlined),
                label: Text(widget.stopLabel),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

// ReorderableListView needs stable keys, while persisted quick answers stay
// as plain strings.

/// Dialog content for choosing the translation target language.
/// Owns the search [TextEditingController] so it is properly disposed.
class _TranslationLanguageDialogContent extends StatefulWidget {
  const _TranslationLanguageDialogContent({
    required this.currentLanguageCode,
    required this.onLanguageSelected,
  });

  final String? currentLanguageCode;
  final ValueChanged<String?> onLanguageSelected;

  @override
  State<_TranslationLanguageDialogContent> createState() =>
      _TranslationLanguageDialogContentState();
}

class _TranslationLanguageDialogContentState
    extends State<_TranslationLanguageDialogContent> {
  late final TextEditingController _searchController;
  List<TranslationLanguageOption> _filtered = supportedTranslationLanguages;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.translation_targetLanguage),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                final normalized = value.trim().toLowerCase();
                setState(() {
                  _filtered = supportedTranslationLanguages.where((option) {
                    return option.label.toLowerCase().contains(normalized) ||
                        option.code.toLowerCase().contains(normalized);
                  }).toList();
                });
              },
            ),
            const SizedBox(height: 12),
            Flexible(
              child: RadioGroup<String?>(
                groupValue: widget.currentLanguageCode,
                onChanged: (value) {
                  widget.onLanguageSelected(value);
                },
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    RadioListTile<String?>(
                      value: null,
                      title: Text(context.l10n.translation_useAppLanguage),
                    ),
                    for (final option in _filtered)
                      RadioListTile<String?>(
                        value: option.code,
                        title: Text(option.label),
                        subtitle: Text(option.code.toUpperCase()),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.common_close),
        ),
      ],
    );
  }
}

class _CustomBatteryRangeFields extends StatefulWidget {
  const _CustomBatteryRangeFields({
    required this.deviceId,
    required this.range,
    required this.onRangeChanged,
  });

  final String deviceId;
  final ({double minVolts, double maxVolts})? range;
  final Future<void> Function(String deviceId, double minVolts, double maxVolts)
  onRangeChanged;

  @override
  State<_CustomBatteryRangeFields> createState() =>
      _CustomBatteryRangeFieldsState();
}

class _CustomBatteryRangeFieldsState extends State<_CustomBatteryRangeFields> {
  late final TextEditingController _minController;
  late final TextEditingController _maxController;

  @override
  void initState() {
    super.initState();
    _minController = TextEditingController(
      text: _formatVolts(widget.range?.minVolts),
    );
    _maxController = TextEditingController(
      text: _formatVolts(widget.range?.maxVolts),
    );
  }

  @override
  void didUpdateWidget(covariant _CustomBatteryRangeFields oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.deviceId != widget.deviceId) {
      _setControllerText(_minController, _formatVolts(widget.range?.minVolts));
      _setControllerText(_maxController, _formatVolts(widget.range?.maxVolts));
    }
  }

  @override
  void dispose() {
    _minController.dispose();
    _maxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minVolts = _parseVolts(_minController.text);
    final maxVolts = _parseVolts(_maxController.text);
    final hasBoth = minVolts != null && maxVolts != null;
    final invalidRange = hasBoth && minVolts >= maxVolts;
    final inputFormatters = [
      _CommaDecimalTextInputFormatter(),
      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
    ];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextField(
            controller: _minController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: inputFormatters,
            decoration: InputDecoration(
              labelText: 'Min',
              suffixText: 'V',
              isDense: true,
              errorText: invalidRange ? '' : null,
            ),
            onChanged: (_) => _onChanged(),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: invalidRange ? 16 : 13),
          child: const Text(' – '),
        ),
        Expanded(
          child: TextField(
            controller: _maxController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: inputFormatters,
            decoration: InputDecoration(
              labelText: 'Max',
              suffixText: 'V',
              isDense: true,
              errorText: invalidRange ? '' : null,
            ),
            onChanged: (_) => _onChanged(),
          ),
        ),
      ],
    );
  }

  void _onChanged() {
    setState(() {});
    final minVolts = _parseVolts(_minController.text);
    final maxVolts = _parseVolts(_maxController.text);
    if (minVolts == null || maxVolts == null || minVolts >= maxVolts) {
      return;
    }
    widget.onRangeChanged(widget.deviceId, minVolts, maxVolts);
  }

  double? _parseVolts(String value) {
    return double.tryParse(value.replaceAll(',', '.'));
  }

  String _formatVolts(double? value) {
    if (value == null) return '';
    return value.toStringAsFixed(3).replaceFirst(RegExp(r'\.?0+$'), '');
  }

  void _setControllerText(TextEditingController controller, String text) {
    if (controller.text == text) return;
    controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class _CommaDecimalTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll(',', '.');
    if (text == newValue.text) return newValue;
    final offset = newValue.selection.end < 0
        ? text.length
        : newValue.selection.end.clamp(0, text.length).toInt();
    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: offset),
    );
  }
}

/// Scrolls [child] into view exactly once, after the first frame.
///
/// A `StatefulWidget` rather than a post-frame callback in `build` because the
/// settings screen rebuilds on every `AppSettingsService` notification: a
/// callback in `build` would yank the list back to the image block every time
/// the user touched an unrelated switch.
///
/// Silently does nothing when there is no enclosing [Scrollable] (screen tests
/// that render a section in isolation) or when the element is gone by the time
/// the frame lands.
class _ScrollIntoViewOnce extends StatefulWidget {
  final bool enabled;
  final Widget child;

  const _ScrollIntoViewOnce({required this.enabled, required this.child});

  @override
  State<_ScrollIntoViewOnce> createState() => _ScrollIntoViewOnceState();
}

class _ScrollIntoViewOnceState extends State<_ScrollIntoViewOnce> {
  @override
  void initState() {
    super.initState();
    if (!widget.enabled) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final scrollable = Scrollable.maybeOf(context);
      if (scrollable == null) return;
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        alignment: 0.1,
      );
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
