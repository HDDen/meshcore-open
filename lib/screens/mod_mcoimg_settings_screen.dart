import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../services/app_settings_service.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/sync_progress_overlay.dart';

class ModMcoimgSettingsScreen extends StatelessWidget {
  const ModMcoimgSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: AdaptiveAppBarTitle(context.l10n.settings_modSettingsMCOimgSettings),
      centerTitle: true,
      bottom: const SyncProgressAppBarBottom(),
    ),
    body: SafeArea(top: false, child: Consumer<AppSettingsService>(
      builder: (context, settingsService, _) {
        final settings = settingsService.settings;
        return ListView(
          key: const ValueKey('mod-mcoimg-settings-list'),
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
          children: [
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
          ],
        );
      },
    )),
  );
}
