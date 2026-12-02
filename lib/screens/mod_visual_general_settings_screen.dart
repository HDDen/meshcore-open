import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/app_settings.dart';
import '../services/app_settings_service.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/sync_progress_overlay.dart';

class ModVisualGeneralSettingsScreen extends StatelessWidget {
  const ModVisualGeneralSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: AdaptiveAppBarTitle(context.l10n.settings_modSettingsGeneral),
      centerTitle: true,
      bottom: const SyncProgressAppBarBottom(),
    ),
    body: SafeArea(top: false, child: Consumer<AppSettingsService>(
      builder: (context, settingsService, _) {
        final settings = settingsService.settings;
        return ListView(
          key: const ValueKey('mod-visual-general-list'),
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
          children: [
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
                    key: const ValueKey('mod-visual-dpi'),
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
                    key: const ValueKey('mod-visual-sender-name-scale'),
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
          ],
        );
      },
    )),
  );
}
