import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';
import '../models/adaptive_tx_power_settings.dart';
import '../models/app_settings.dart';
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
import 'additional_identity_screen.dart';
import 'message_history_database_screen.dart';
import 'quick_actions_settings_screen.dart';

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
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.tag_outlined, size: 20),
                    title: Text(context.l10n.settings_modSettingsHideChInd),
                    value: settings.hideChannelIndexIndicator,
                    onChanged: settingsService.setHideChannelIndexIndicator,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.person_outline, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsShowChannelPreviewSender,
                    ),
                    value: settings.showChannelPreviewSender,
                    onChanged: settingsService.setShowChannelPreviewSender,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(
                      Icons.notifications_off_outlined,
                      size: 20,
                    ),
                    title: Text(
                      context.l10n.settings_modSettingsHideChannelMute,
                    ),
                    value: settings.hideChannelMuteButton,
                    onChanged: settingsService.setHideChannelMuteButton,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.insights_outlined, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsHideRadioStats,
                    ),
                    value: settings.hideRadioStatsButton,
                    onChanged: settingsService.setHideRadioStatsButton,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.cell_tower, size: 20),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsSNRindicatorAllRepActivity,
                    ),
                    value: settings.snrIndicatorAllRepActivity,
                    onChanged: settingsService.setSnrIndicatorAllRepActivity,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.zoom_out_map, size: 20),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsVisualHideMapZoomControls,
                    ),
                    value: settings.hideMapZoomControls,
                    onChanged: settingsService.setHideMapZoomControls,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.compress, size: 20),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsMessagingShowCompressionRatio,
                    ),
                    value: settings.showCompressionRatio,
                    onChanged: settingsService.setShowCompressionRatio,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.person_outline, size: 20),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsMessagingCompressionRatioWithSendername,
                    ),
                    value: settings.compressionRatioWithSenderName,
                    onChanged:
                        settingsService.setCompressionRatioWithSenderName,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.public, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsVisualShowMsgRegion,
                    ),
                    value: settings.showMessageRegion,
                    onChanged: settingsService.setShowMessageRegion,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.mark_email_unread, size: 20),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsVisualChannelsUnreadSorting,
                    ),
                    value: settings.channelsUnreadSorting,
                    onChanged: settingsService.setChannelsUnreadSorting,
                  ),
                ),
                MeshCard(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.format_size, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              context.l10n.settings_modSettingsDPIchange,
                            ),
                          ),
                          Text(
                            '${(settings.uiScale * 100).round()}%',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ],
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        secondary: const Icon(Icons.image_outlined, size: 20),
                        title: Text(
                          context.l10n.settings_modSettingsDPIchangeToIcons,
                        ),
                        value: settings.uiScaleApplyToIcons,
                        onChanged: settingsService.setUiScaleApplyToIcons,
                      ),
                      Slider(
                        value: settings.uiScale.clamp(0.5, 2.0).toDouble(),
                        min: 0.5,
                        max: 2.0,
                        divisions: 30,
                        label: '${(settings.uiScale * 100).round()}%',
                        onChanged: (value) {
                          settingsService.setUiScale((value * 20).round() / 20);
                        },
                      ),
                    ],
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.format_color_text, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsMonochromeSenderNames,
                    ),
                    value: settings.monochromeSenderNames,
                    onChanged: settingsService.setMonochromeSenderNames,
                  ),
                ),
                MeshCard(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.format_size, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              context.l10n.settings_modSettingsSenderNameScale,
                            ),
                          ),
                          Text(
                            '${settings.senderNameScalePercent}%',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ],
                      ),
                      // The sizes are not evenly spaced (25, 50, then 100 to
                      // 400 by 25), so the slider runs over their indexes.
                      Slider(
                        value: AppSettings.senderNameScaleOptions
                            .indexOf(AppSettings.snapSenderNameScalePercent(settings.senderNameScalePercent))
                            .clamp(0, AppSettings.senderNameScaleOptions.length - 1)
                            .toDouble(),
                        min: 0,
                        max: (AppSettings.senderNameScaleOptions.length - 1)
                            .toDouble(),
                        divisions: AppSettings.senderNameScaleOptions.length - 1,
                        label: '${settings.senderNameScalePercent}%',
                        onChanged: (value) {
                          settingsService.setSenderNameScalePercent(
                            AppSettings.senderNameScaleOptions[value.round()],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SectionHeader(context.l10n.settings_modSettingsMessaging),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.alternate_email, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsIncomingQuoteAsMentions,
                    ),
                    value: settings.incomingQuoteAsMentions,
                    onChanged: settingsService.setIncomingQuoteAsMentions,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.text_fields, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsSimplifiedMentions,
                    ),
                    value: settings.simplifiedMentions,
                    onChanged: settingsService.setSimplifiedMentions,
                  ),
                ),
                MeshCard(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DropdownButtonFormField<SharedMessageHistoryMode>(
                        initialValue: settings.sharedMessageHistoryMode,
                        decoration: InputDecoration(
                          labelText:
                              context.l10n.settings_modSettingsSharedMsgHistory,
                          prefixIcon: const Icon(Icons.history, size: 20),
                        ),
                        items: [
                          DropdownMenuItem(
                            value: SharedMessageHistoryMode.disabled,
                            child: Text(
                              context
                                  .l10n
                                  .settings_modSettingsSharedMsgHistoryDisabled,
                            ),
                          ),
                          DropdownMenuItem(
                            value: SharedMessageHistoryMode.channels,
                            child: Text(
                              context
                                  .l10n
                                  .settings_modSettingsSharedMsgHistoryChannels,
                            ),
                          ),
                          DropdownMenuItem(
                            value: SharedMessageHistoryMode.contacts,
                            child: Text(
                              context
                                  .l10n
                                  .settings_modSettingsSharedMsgHistoryContacts,
                            ),
                          ),
                          DropdownMenuItem(
                            value: SharedMessageHistoryMode.all,
                            child: Text(
                              context
                                  .l10n
                                  .settings_modSettingsSharedMsgHistoryAll,
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          if (value == null) return;
                          settingsService.setSharedMessageHistoryMode(value);
                        },
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          context.l10n.settings_modSettingsSharedMsgHistoryDscr,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
                MeshCard(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.cell_tower, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              context.l10n.settings_modSettingsNoRetraHeading,
                            ),
                          ),
                          Text(
                            settings.noRetransmissionWarningSeconds <= 0
                                ? 'Off'
                                : '${settings.noRetransmissionWarningSeconds}s',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Padding(
                        padding: const EdgeInsets.only(left: 32),
                        child: Text(
                          context.l10n.settings_modSettingsNoRetraDscr,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      Slider(
                        value: settings.noRetransmissionWarningSeconds <= 0
                            ? 4.0
                            : settings.noRetransmissionWarningSeconds
                                  .toDouble(),
                        min: 4,
                        max: AppSettings.maxNoRetransmissionWarningSeconds
                            .toDouble(),
                        divisions:
                            AppSettings.maxNoRetransmissionWarningSeconds - 4,
                        label: settings.noRetransmissionWarningSeconds <= 0
                            ? 'Off'
                            : '${settings.noRetransmissionWarningSeconds}s',
                        onChanged: (value) {
                          final rounded = value.round();
                          settingsService.setNoRetransmissionWarningSeconds(
                            rounded <
                                    AppSettings
                                        .minNoRetransmissionWarningSeconds
                                ? 0
                                : rounded,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.format_quote, size: 20),
                    title: Text(context.l10n.settings_modSettingsExactQuote),
                    value: settings.exactQuote,
                    onChanged: settingsService.setExactQuote,
                  ),
                ),
                if (settings.exactQuote)
                  MeshCard(
                    padding: EdgeInsets.zero,
                    child: SwitchListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      secondary: const Icon(Icons.reply, size: 20),
                      title: Text(
                        context.l10n.settings_modSettingsExactQuoteLatest,
                      ),
                      subtitle: Text(
                        context.l10n.settings_modSettingsExactQuoteLatestDscr,
                      ),
                      value: settings.exactQuoteLatest,
                      onChanged: settingsService.setExactQuoteLatest,
                    ),
                  ),
                if (settings.exactQuote)
                  MeshCard(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.straighten, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                context
                                    .l10n
                                    .settings_modSettingsExactQuoteLimit,
                              ),
                            ),
                            SizedBox(
                              width: 64,
                              child: _BoundedNumberField(
                                value: settings.exactQuoteLimit,
                                normalize: AppSettings.normalizeExactQuoteLimit,
                                onChanged: settingsService.setExactQuoteLimit,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Padding(
                          padding: const EdgeInsets.only(left: 32),
                          child: Text(
                            context
                                .l10n
                                .settings_modSettingsExactQuoteLimitDscr,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.signal_cellular_alt, size: 20),
                    title: Text(context.l10n.settings_modSettingsLastHopSignal),
                    value: settings.showLastHopSignal,
                    onChanged: settingsService.setShowLastHopSignal,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(
                      Icons.settings_backup_restore,
                      size: 20,
                    ),
                    title: Text(
                      context.l10n.settings_modSettingsRecoverLongEchoes,
                    ),
                    subtitle: Text(
                      context.l10n.settings_modSettingsRecoverLongEchoesDscr,
                    ),
                    value: settings.recoverLongPacketEchoes,
                    onChanged: settingsService.setRecoverLongPacketEchoes,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.key_outlined, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsDirectEchoRecovery,
                    ),
                    subtitle: Text(
                      context.l10n.settings_modSettingsDirectEchoRecoveryDscr,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    value: settings.directEchoRecovery,
                    onChanged: settingsService.setDirectEchoRecovery,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.filter_alt_outlined, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsSuppressPhantomChannels,
                    ),
                    subtitle: Text(
                      context.l10n.settings_modSettingsSuppressPhantomChannelsDscr,
                    ),
                    value: settings.suppressPhantomChannels,
                    onChanged: settingsService.setSuppressPhantomChannels,
                  ),
                ),
                MeshCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DropdownButtonFormField<bool>(
                        key: ValueKey(('channelHistoryDeduplication', settings.channelHistoryDeduplicationEnabled)),
                        initialValue: settings.channelHistoryDeduplicationEnabled,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: context.l10n.settings_modSettingsHistoryDeduplication,
                        ),
                        items: [
                          DropdownMenuItem(value: false,
                            child: Text(context.l10n.settings_modSettingsSharedMsgHistoryDisabled)),
                          DropdownMenuItem(value: true,
                            child: Text(context.l10n.settings_modSettingsHistoryDeduplicationChannels)),
                        ],
                        onChanged: settings.sharedMessageHistoryMode.includesChannels
                            ? (value) {
                                if (value != null) {
                                  settingsService.updateSettings(settingsService.settings.copyWith(
                                    channelHistoryDeduplicationEnabled: value,
                                  ));
                                }
                              }
                            : null,
                      ),
                      const SizedBox(height: 8),
                      Text(context.l10n.settings_modSettingsHistoryDeduplicationDescription,
                        style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                KeyedSubtree(
                  key: SettingsNavigationTarget.adaptiveTxPower.key,
                  child: _AdaptiveTxPowerSettingsCard(settingsService: settingsService),
                ),
                if (!PlatformInfo.isWeb)
                  MeshCard(
                    padding: EdgeInsets.zero,
                    child: SwitchListTile(
                      title: Text(context.l10n.extraKeys_importNodePromptEnabled),
                      value: settings.nodeIdentityImportPromptEnabled,
                      onChanged: settingsService.setNodeIdentityImportPromptEnabled,
                    ),
                  ),
                if (!PlatformInfo.isWeb)
                  MeshCard(
                    padding: EdgeInsets.zero,
                    child: ListTile(
                      leading: const Icon(Icons.key_outlined),
                      title: Text(context.l10n.extraKeys_manage),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => AdditionalIdentityScreen.open(context),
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
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.aspect_ratio, size: 20),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsVisualShowMCOimgResolution,
                    ),
                    value: settings.showMcoImageResolution,
                    onChanged: settingsService.setShowMcoImageResolution,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.numbers, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsVisualShowMCOimgFormat,
                    ),
                    value: settings.showMcoImageFormat,
                    onChanged: settingsService.setShowMcoImageFormat,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(
                      Icons.account_tree_outlined,
                      size: 20,
                    ),
                    title: Text(
                      context.l10n.settings_modSettingsVisualShowMCOimgAlgo,
                    ),
                    value: settings.showMcoImageAlgorithm,
                    onChanged: settingsService.setShowMcoImageAlgorithm,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.data_usage_outlined, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsVisualShowMCOimgBytes,
                    ),
                    value: settings.showMcoImageBytes,
                    onChanged: settingsService.setShowMcoImageBytes,
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.image_outlined, size: 20),
                    title: Text(
                      context.l10n.settings_modSettingsMCOimg_showReplacements,
                    ),
                    value: settings.showMcoImagePackReplacements,
                    onChanged: settingsService.setShowMcoImagePackReplacements,
                  ),
                ),
                MeshCard(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.zoom_in, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              context
                                  .l10n
                                  .settings_modSettingsMCOimg_replacementsScale,
                            ),
                          ),
                          Text(
                            '${settings.mcoImageReplacementsScale.toStringAsFixed(1)}x',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ],
                      ),
                      Slider(
                        value: settings.mcoImageReplacementsScale
                            .clamp(1.0, 5.0)
                            .toDouble(),
                        min: 1.0,
                        max: 5.0,
                        divisions: 40,
                        label:
                            '${settings.mcoImageReplacementsScale.toStringAsFixed(1)}x',
                        onChanged: (value) {
                          settingsService.setMcoImageReplacementsScale(
                            (value * 10).round() / 10,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                MeshCard(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.animation, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              context
                                  .l10n
                                  .settings_modSettingsMCOimg_replacementsLottieScale,
                            ),
                          ),
                          Text(
                            '${settings.mcoImageReplacementsLottieScalePercent}%',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ],
                      ),
                      Slider(
                        value: settings.mcoImageReplacementsLottieScalePercent
                            .clamp(10, 100)
                            .toDouble(),
                        min: 10,
                        max: 100,
                        divisions: 9,
                        label:
                            '${settings.mcoImageReplacementsLottieScalePercent}%',
                        onChanged: (value) {
                          settingsService
                              .setMcoImageReplacementsLottieScalePercent(
                                value.round(),
                              );
                        },
                      ),
                    ],
                  ),
                ),
                MeshCard(
                  padding: EdgeInsets.zero,
                  child: SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    secondary: const Icon(Icons.grid_on, size: 20),
                    title: Text(
                      context
                          .l10n
                          .settings_modSettingsMCOimg_scaleNearestNeighbor,
                    ),
                    value: settings.mcoImageScaleNearestNeighbor,
                    onChanged: settingsService.setMcoImageScaleNearestNeighbor,
                  ),
                ),
                MeshCard(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.deblur, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              context
                                  .l10n
                                  .settings_modSettingsMCOimg_replacementsSharp,
                            ),
                          ),
                          Text(
                            '${settings.mcoImageReplacementsSharpness}',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Padding(
                        padding: const EdgeInsets.only(left: 32),
                        child: Text(
                          context
                              .l10n
                              .settings_modSettingsMCOimg_replacementsSharpDscr,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      Slider(
                        value: settings.mcoImageReplacementsSharpness
                            .clamp(0, 10)
                            .toDouble(),
                        min: 0,
                        max: 10,
                        divisions: 10,
                        label: '${settings.mcoImageReplacementsSharpness}',
                        onChanged: (value) {
                          settingsService.setMcoImageReplacementsSharpness(
                            value.round(),
                          );
                        },
                      ),
                    ],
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
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Numeric box for the exact-quote budget. Keeps its own controller so typing
/// is not fought by rebuilds, and commits on submit or on losing focus,
/// clamping into [AppSettings.minExactQuoteLimit] … [AppSettings.maxExactQuoteLimit].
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
                child: _BoundedNumberField(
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

class _BoundedNumberField extends StatefulWidget {
  const _BoundedNumberField({
    required this.value,
    required this.normalize,
    required this.onChanged,
    this.suffixText,
  });

  final int? value;
  final int Function(int) normalize;
  final ValueChanged<int> onChanged;
  final String? suffixText;

  @override
  State<_BoundedNumberField> createState() => _BoundedNumberFieldState();
}

class _BoundedNumberFieldState extends State<_BoundedNumberField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.value?.toString() ?? '',
  );
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!_focusNode.hasFocus) _commit();
  }

  @override
  void didUpdateWidget(_BoundedNumberField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value && !_focusNode.hasFocus) {
      _controller.text = widget.value?.toString() ?? '';
    }
  }

  @override
  void dispose() {
    // Detach first: disposing a focused node reports the focus loss, and the
    // handler would reach for a controller that is already gone.
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  /// An empty or unparsable box falls back to the stored value rather than to
  /// the default, so clearing it and tapping away cannot silently reset the
  /// setting.
  void _commit() {
    final parsed = int.tryParse(_controller.text.trim());
    final resolved = parsed == null
        ? widget.value
        : widget.normalize(parsed);
    final text = resolved?.toString() ?? '';
    if (_controller.text != text) _controller.text = text;
    if (resolved != null && resolved != widget.value) widget.onChanged(resolved);
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      focusNode: _focusNode,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(3),
      ],
      decoration: InputDecoration(
        isDense: true,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        suffixText: widget.suffixText,
      ),
      onSubmitted: (_) => _focusNode.unfocus(),
      onTapOutside: (_) => _focusNode.unfocus(),
    );
  }
}
