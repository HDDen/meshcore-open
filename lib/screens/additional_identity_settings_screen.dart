import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../services/app_settings_service.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/sync_progress_overlay.dart';
import 'additional_identity_screen.dart';

class AdditionalIdentitySettingsScreen extends StatelessWidget {
  const AdditionalIdentitySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: AdaptiveAppBarTitle(context.l10n.extraKeys_settingsTitle),
      centerTitle: true,
      bottom: const SyncProgressAppBarBottom(),
    ),
    body: SafeArea(top: false, child: Consumer<AppSettingsService>(
      builder: (context, settingsService, _) {
        final settings = settingsService.settings;
        return ListView(
          key: const ValueKey('additional-identity-settings-list'),
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
          children: [
            MeshCard(
              padding: EdgeInsets.zero,
              child: SwitchListTile(
                title: Text(context.l10n.extraKeys_importNodePromptEnabled),
                value: settings.nodeIdentityImportPromptEnabled,
                onChanged: settingsService.setNodeIdentityImportPromptEnabled,
              ),
            ),
            MeshCard(
              padding: EdgeInsets.zero,
              child: ListTile(
                leading: const Icon(Icons.key_outlined),
                title: Text(context.l10n.extraKeys_manage),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => AdditionalIdentityScreen.open(context),
              ),
            ),
          ],
        );
      },
    )),
  );
}
