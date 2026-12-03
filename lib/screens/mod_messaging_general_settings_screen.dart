import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../services/app_settings_service.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/sync_progress_overlay.dart';
import '../models/app_settings.dart';
import '../widgets/bounded_settings_number_field.dart';

class ModMessagingGeneralSettingsScreen extends StatelessWidget {
  const ModMessagingGeneralSettingsScreen({super.key});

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
          key: const ValueKey('mod-messaging-general-list'),
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
          children: [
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
                          child: BoundedSettingsNumberField(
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
            MeshCard(
              padding: EdgeInsets.zero,
              child: SwitchListTile(
                key: const ValueKey('channel-routing-enabled'),
                secondary: const Icon(Icons.route, size: 20),
                title: Text(context.l10n.settings_modSettingsChannelRouting),
                value: settings.channelRoutingEnabled,
                onChanged: settingsService.setChannelRoutingEnabled,
              ),
            ),
          ],
        );
      },
    )),
  );
}
