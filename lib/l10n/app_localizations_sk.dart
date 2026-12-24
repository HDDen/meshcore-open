// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Kontakty';

  @override
  String get nav_channels => 'Kanály';

  @override
  String get nav_map => 'Mapa';

  @override
  String get common_cancel => 'Zrušiť';

  @override
  String get backupChannels_title => 'Restore channels';

  @override
  String get backupChannels_intro =>
      'Choose a MeshCore backup to preview channel additions and renames on the connected node.';

  @override
  String get backupChannels_choose => 'Choose a backup file';

  @override
  String get backupChannels_preview => 'Refresh preview';

  @override
  String get backupChannels_apply => 'Restore';

  @override
  String get backupChannels_password => 'Backup password';

  @override
  String get backupChannels_badPassword =>
      'The password is incorrect or the backup is damaged.';

  @override
  String get backupChannels_fileTooLarge =>
      'Choose a backup of 32 MiB or less.';

  @override
  String get backupChannels_invalidFile =>
      'This backup is invalid or uses an unsupported format.';

  @override
  String get backupChannels_readFailed => 'Could not open the backup file.';

  @override
  String get backupChannels_noChannels =>
      'This backup contains no channels to restore.';

  @override
  String get backupChannels_waitForNode =>
      'Connect to the node, wait for channel sync, then refresh the preview.';

  @override
  String backupChannels_target(String node) {
    return 'Node: $node';
  }

  @override
  String backupChannels_add(int slot) {
    return 'Add to slot $slot';
  }

  @override
  String backupChannels_rename(String name, int slot) {
    return 'Rename “$name” in slot $slot';
  }

  @override
  String backupChannels_existing(int slot) {
    return 'Already in slot $slot';
  }

  @override
  String backupChannels_duplicate(int slot) {
    return 'Same key as another backup entry for slot $slot';
  }

  @override
  String get backupChannels_nameConflict =>
      'This name belongs to a different channel key.';

  @override
  String get backupChannels_slotUnknown =>
      'Could not verify the slot contents.';

  @override
  String backupChannels_confirm(String node, int count) {
    return 'Apply channel changes on “$node”? Changes to write: $count.';
  }

  @override
  String backupChannels_applied(int count) {
    return 'Channel changes verified: $count.';
  }

  @override
  String backupChannels_changed(int count) {
    return 'The node or channel list changed. Commands confirmed: $count. Refresh the preview.';
  }

  @override
  String backupChannels_unconfirmed(int count) {
    return 'Restore stopped after a command failed or went unanswered. Commands confirmed: $count. Refresh the preview to check the current channels.';
  }

  @override
  String backupChannels_syncFailed(int count) {
    return 'Could not verify the channel list. Commands confirmed: $count. Sync the channels and refresh the preview.';
  }

  @override
  String get backupChannels_applyFailed =>
      'Could not finish restoring channels. Refresh the preview to check the current channels.';

  @override
  String get backupChannels_exportTitle => 'Channel backup';

  @override
  String get backupChannels_exportIntro =>
      'Save the connected node’s channel names, slots and keys to a JSON backup.';

  @override
  String get backupChannels_createBackup => 'Create backup';

  @override
  String get backupChannels_exportPasswordHint =>
      'The backup includes channel keys. Set a password to encrypt the file. Leave the field empty for a readable JSON backup.';

  @override
  String get backupChannels_repeatPassword => 'Repeat password';

  @override
  String get backupChannels_exportNotReady =>
      'Connect to the node and wait for the channel list to finish syncing.';

  @override
  String get backupChannels_exportEmpty =>
      'There are no channels to back up on this node.';

  @override
  String get backupChannels_exportSaved => 'Channel backup saved.';

  @override
  String get backupChannels_exportShared =>
      'The channel backup was offered in the system share sheet.';

  @override
  String get backupChannels_exportFailed =>
      'Could not save the channel backup.';

  @override
  String get backupExport_title => 'Back up contacts and channels';

  @override
  String get backupExport_intro =>
      'Choose which lists from the connected node to save in a JSON backup.';

  @override
  String get backupExport_createTitle => 'Create backup';

  @override
  String get backupExport_pickSections =>
      'Choose what to include in the JSON backup.';

  @override
  String get backupExport_contactsHint =>
      'Reads a complete contact list from the node before saving.';

  @override
  String get backupExport_passwordHint =>
      'Set a password to encrypt the file. Leave the field empty for a readable JSON backup.';

  @override
  String get backupExport_notReady =>
      'Could not verify the selected lists. Connect to the node, wait for sync, and try again.';

  @override
  String get backupExport_empty => 'The selected lists are empty on this node.';

  @override
  String get backupExport_saved => 'Backup saved.';

  @override
  String get backupExport_shared =>
      'The backup was offered in the system share sheet.';

  @override
  String get backupRestore_title => 'Zálohovanie a obnovenie';

  @override
  String get backupRestore_subtitle =>
      'Uložte alebo obnovte dáta aplikácie a nastavenia rádia';

  @override
  String get backupRestore_import => 'Importovať';

  @override
  String get backupRestore_selectImportFile => 'Importovať súbor';

  @override
  String get backupRestore_password => 'Heslo (voliteľné)';

  @override
  String get backupRestore_items => 'Položky zálohy a obnovenia';

  @override
  String get backupRestore_locationSettings => 'Nastavenia polohy';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Súkromný kľúč (citlivé)';

  @override
  String get backupRestore_ipfsKey => 'Kľúč API IPFS (citlivé)';

  @override
  String get backupRestore_stadiaMapKey => 'Kľúč API Stadia Maps (citlivé)';

  @override
  String get backupRestore_extraKeys => 'Additional private keys';

  @override
  String get backupRestore_passwordRequired =>
      'Set a backup password to include the selected keys.';

  @override
  String get backupRestore_sectionHint =>
      'To restore settings, open each listed section and start its restoration.';

  @override
  String get backupRestore_review => 'Review and restore';

  @override
  String get backupRestore_historySeparate =>
      'Export message history to a separate file.';

  @override
  String get backupRestore_invalidSections =>
      'Some sections could not be read.';

  @override
  String get backupRestore_localApplied => 'Settings restored.';

  @override
  String get backupRestore_keysIntro =>
      'Add keys from this file to the current profile. Existing keys with the same public key are kept.';

  @override
  String get backupIdentity_confirmTitle => 'Replace node identity?';

  @override
  String backupIdentity_confirmBody(String node) {
    return 'Replace the main private key of node “$node” with the key from this backup? The change is saved on the node. The app will reconnect and load data for the new identity.';
  }

  @override
  String get backupIdentity_currentKey => 'Current public key';

  @override
  String get backupIdentity_backupKey => 'Public key from the backup';

  @override
  String get backupIdentity_completed =>
      'Node identity verified. The new key is active.';

  @override
  String get backupIdentity_notReady =>
      'Wait for synchronization and message sending to finish, then reopen the confirmation.';

  @override
  String get backupIdentity_unsupported =>
      'This firmware has private-key import disabled.';

  @override
  String get backupIdentity_rejected =>
      'The node rejected the identity replacement.';

  @override
  String get backupIdentity_unconfirmed =>
      'The result of the key write could not be confirmed. Reconnect and check the node public key before trying again.';

  @override
  String get backupIdentity_reconnect =>
      'The node confirmed the key write. Reconnect to verify the new identity.';

  @override
  String get backupRestore_nodeKeyExportOnly =>
      'You can export the node key here.';

  @override
  String get backupExport_failed => 'Could not save the backup.';

  @override
  String get backupContacts_title => 'Restore contacts';

  @override
  String get backupContacts_intro =>
      'Choose a MeshCore backup to preview contacts that can be added to the connected node.';

  @override
  String get backupContacts_noContacts =>
      'This backup contains no contacts to restore.';

  @override
  String get backupContacts_waitForNode =>
      'Connect to the node, wait for contact sync, then refresh the preview.';

  @override
  String backupContacts_summary(int add, int existing, int noRoom) {
    return 'To add: $add. Already on the node: $existing. No space: $noRoom.';
  }

  @override
  String backupContacts_skipped(int count) {
    return 'Skipped the node’s own key or unsupported contact types: $count.';
  }

  @override
  String get backupContacts_floodFallback =>
      'Contacts with routes from another node or an unsupported hash width will start in Flood mode.';

  @override
  String backupContacts_confirm(String node, int count) {
    return 'Add contacts to “$node”? Contacts to write: $count.';
  }

  @override
  String backupContacts_applied(int count) {
    return 'Contacts added and verified: $count.';
  }

  @override
  String backupContacts_changed(int count) {
    return 'The node or contact list changed. Writes confirmed: $count. Refresh the preview.';
  }

  @override
  String backupContacts_overwriteUnsafe(int count) {
    return 'The node must confirm that overwriting old contacts is off. Writes confirmed: $count.';
  }

  @override
  String backupContacts_unconfirmed(int count) {
    return 'Restore stopped after a command failed or went unanswered. Writes confirmed: $count. Refresh the preview.';
  }

  @override
  String backupContacts_syncFailed(int count) {
    return 'Could not verify the contact list. Writes confirmed: $count. Sync the contacts and refresh the preview.';
  }

  @override
  String get backupContacts_applyFailed =>
      'Could not finish restoring contacts. Refresh the preview to check the current contact list.';

  @override
  String get backupDiscoveredContacts_label => 'Discovered nodes';

  @override
  String get backupDiscoveredContacts_title => 'Restore discovered nodes';

  @override
  String get backupDiscoveredContacts_intro =>
      'Choose a MeshCore Open backup with discovered nodes. They will be added to the discovery list in the current app profile.';

  @override
  String backupDiscoveredContacts_confirm(int count) {
    return 'Add discovered nodes to the current profile? Nodes to add: $count.';
  }

  @override
  String backupDiscoveredContacts_summary(
    int count,
    int skipped,
    int invalid,
    int noRoom,
  ) {
    return 'To add: $count. Already known: $skipped. Unreadable entries: $invalid. No space: $noRoom.';
  }

  @override
  String get backupDiscoveredContacts_changed =>
      'The contact or discovery list changed. Refresh the preview.';

  @override
  String get backupDiscoveredContacts_failed =>
      'Could not restore discovered nodes.';

  @override
  String get backupContactGroups_label => 'Contact groups';

  @override
  String get backupContactGroups_title => 'Restore contact groups';

  @override
  String get backupContactGroups_intro =>
      'Choose a MeshCore Open backup with contact groups. New groups will be added to the connected node’s group list.';

  @override
  String get backupContactGroups_empty =>
      'This backup contains no contact groups.';

  @override
  String get backupContactGroups_waitForNode =>
      'Connect to the target node and refresh the preview.';

  @override
  String backupContactGroups_summary(int count, int skipped) {
    return 'To add: $count. Groups with matching names skipped: $skipped.';
  }

  @override
  String backupContactGroups_confirm(String node, int count) {
    return 'Add groups to the profile for “$node”? Groups to add: $count.';
  }

  @override
  String backupContactGroups_applied(int count) {
    return 'Groups added: $count.';
  }

  @override
  String get backupContactGroups_changed =>
      'The node or its group list changed. Refresh the preview.';

  @override
  String get backupContactGroups_failed => 'Could not restore contact groups.';

  @override
  String get backupContactSettings_label => 'Individual contact settings';

  @override
  String get backupContactSettings_title =>
      'Restore individual contact settings';

  @override
  String get backupContactSettings_intro =>
      'Choose a MeshCore Open backup. Settings are matched to contacts by public key. The preview counts missing settings that can be added.';

  @override
  String get backupContactSettings_empty =>
      'This backup contains no supported contact settings.';

  @override
  String backupContactSettings_summary(int count, int skipped) {
    return 'Settings to add: $count. Skipped: $skipped.';
  }

  @override
  String backupContactSettings_confirm(String node, int count) {
    return 'Add missing settings to the profile for “$node”? Settings to add: $count.';
  }

  @override
  String backupContactSettings_applied(int count) {
    return 'Contact settings added: $count.';
  }

  @override
  String get backupContactSettings_changed =>
      'The node or its contact settings changed. Refresh the preview.';

  @override
  String get backupContactSettings_failed =>
      'Could not restore contact settings.';

  @override
  String get backupChannelSettings_label => 'Channel settings and order';

  @override
  String get backupChannelSettings_title =>
      'Restore channel settings and order';

  @override
  String get backupChannelSettings_intro =>
      'Choose a MeshCore Open backup. Settings and order are matched by channel key. Existing settings and a saved order take priority.';

  @override
  String get backupChannelSettings_empty =>
      'This backup contains no supported channel settings or order.';

  @override
  String backupChannelSettings_summary(int count, int skipped) {
    return 'Changes to add: $count. Skipped: $skipped.';
  }

  @override
  String get backupChannelSettings_includesOrder => 'Includes channel order.';

  @override
  String backupChannelSettings_confirm(String node, int count) {
    return 'Apply the preview to the profile for “$node”? Changes to add: $count.';
  }

  @override
  String backupChannelSettings_applied(int count) {
    return 'Channel changes applied: $count.';
  }

  @override
  String backupChannelSettings_partial(int count) {
    return 'Channel changes applied: $count. Restore stopped early. Refresh the preview.';
  }

  @override
  String get backupChannelSettings_changed =>
      'The node, its channels, or their settings changed. Refresh the preview.';

  @override
  String get backupChannelSettings_failed =>
      'Could not restore channel settings.';

  @override
  String get backupCommunities_label => 'Communities';

  @override
  String get backupCommunities_title => 'Restore communities';

  @override
  String get backupCommunities_intro =>
      'Choose a MeshCore Open backup with communities to add to the connected node’s profile. Restore their radio channels separately.';

  @override
  String get backupCommunities_empty => 'This backup contains no communities.';

  @override
  String get backupCommunities_passwordHint =>
      'This backup contains shared community keys. Set a password to encrypt the file or leave it empty for unencrypted JSON.';

  @override
  String backupCommunities_summary(int count, int skipped) {
    return 'To add: $count. Communities with matching keys skipped: $skipped.';
  }

  @override
  String backupCommunities_confirm(String node, int count) {
    return 'Add these communities to the profile for “$node”? Communities to add: $count.';
  }

  @override
  String backupCommunities_applied(int count) {
    return 'Communities added: $count.';
  }

  @override
  String get backupCommunities_changed =>
      'The node or its community list changed. Refresh the preview.';

  @override
  String get backupCommunities_failed => 'Could not restore communities.';

  @override
  String get backupAppSettings_title => 'Restore app settings';

  @override
  String get backupAppSettings_menu => 'App settings backup';

  @override
  String get backupAppSettings_scope =>
      'Language, theme, scale, and display preferences.';

  @override
  String get backupAppSettings_noSupported =>
      'This backup contains no supported app settings.';

  @override
  String get backupAppSettings_noChanges =>
      'These settings already match the backup.';

  @override
  String backupAppSettings_confirm(int count) {
    return 'Restore the displayed settings in the current app profile? Settings to change: $count.';
  }

  @override
  String backupAppSettings_applied(int count) {
    return 'Settings restored: $count.';
  }

  @override
  String get backupAppSettings_changed =>
      'The settings changed. Refresh the preview.';

  @override
  String get backupAppSettings_failed => 'Could not restore app settings.';

  @override
  String backupAppSettings_missingModel(String name) {
    return 'Missing model: $name';
  }

  @override
  String backupAppSettings_downloadModelConfirm(String name) {
    return 'Download $name and select it for this profile? This requires an internet connection.';
  }

  @override
  String get backupAppSettings_modelDownloadFailed =>
      'Could not download the model.';

  @override
  String get backupMessageFilter_menu => 'Spam filter backup';

  @override
  String get backupMessageFilter_exportTitle => 'Back up the spam filter';

  @override
  String get backupMessageFilter_title => 'Restore the spam filter';

  @override
  String get backupMessageFilter_scope =>
      'Rules, duplicate and repeated-character checks, display mode, and excluded channels.';

  @override
  String get backupMessageFilter_empty =>
      'This file contains no supported spam filter settings or rules.';

  @override
  String get backupMessageFilter_noChanges =>
      'The backup contains no new rules or settings changes.';

  @override
  String backupMessageFilter_summary(int rules, int settings) {
    return 'Rules to add: $rules. Settings to change: $settings.';
  }

  @override
  String get backupMessageFilter_confirm =>
      'Apply the preview to the current app profile? The filter and learning switches keep their current values.';

  @override
  String get backupMessageFilter_applied =>
      'Spam filter settings and rules restored.';

  @override
  String get backupMessageFilter_changed =>
      'The spam filter has changed. Refresh the preview.';

  @override
  String get backupMessageFilter_failed =>
      'Could not finish restoring the spam filter. Refresh the preview.';

  @override
  String get backupFilterTraining_exportTitle =>
      'Back up spam training examples';

  @override
  String get backupFilterTraining_title => 'Restore spam training examples';

  @override
  String get backupFilterTraining_scope =>
      'Manual spam and not-spam examples and ordinary messages from the current app profile.';

  @override
  String get backupFilterTraining_empty =>
      'There are no supported training examples to transfer.';

  @override
  String get backupFilterTraining_passwordHint =>
      'This backup contains message excerpts and sender names. Set a password to encrypt the file or leave it empty for unencrypted JSON.';

  @override
  String backupFilterTraining_summary(int spam, int notSpam, int ordinary) {
    return 'In the file: spam $spam, not spam $notSpam, ordinary messages $ordinary.';
  }

  @override
  String get backupFilterTraining_confirm =>
      'Add examples to the training data in the current profile? Local manual labels take priority. Only examples that fit within the limits are added.';

  @override
  String backupFilterTraining_applied(int count) {
    return 'Training examples added: $count.';
  }

  @override
  String get backupFilterTraining_failed =>
      'Could not restore training examples.';

  @override
  String get backupNodeProfile_exportTitle => 'Back up the node profile';

  @override
  String get backupNodeProfile_exportIntro =>
      'Choose which settings from the connected node to include. Selecting location includes the node’s coordinates in the file.';

  @override
  String get backupNodeProfile_title => 'Restore the node profile';

  @override
  String get backupNodeProfile_intro =>
      'Choose a backup and select the changes to apply to the connected node.';

  @override
  String get backupNodeProfile_empty =>
      'This file contains no supported node profile settings.';

  @override
  String get backupNodeProfile_noChanges =>
      'The supported settings already match the connected node.';

  @override
  String backupNodeProfile_radioUnavailable(String settings) {
    return 'Unavailable on the connected node: $settings';
  }

  @override
  String get backupNodeProfile_floodScopeKeyChange => 'Region key will change';

  @override
  String backupNodeProfile_confirm(String node, int count) {
    return 'Write the selected settings to “$node”? Changes to write: $count.';
  }

  @override
  String backupNodeProfile_applied(int count) {
    return 'Node profile changes confirmed: $count.';
  }

  @override
  String backupNodeProfile_changed(int count) {
    return 'The node or its settings changed. Changes confirmed: $count. Refresh the preview.';
  }

  @override
  String backupNodeProfile_unconfirmed(int count) {
    return 'The node did not confirm a write. Changes confirmed: $count. Refresh the preview.';
  }

  @override
  String get backupNodeProfile_failed => 'Could not restore the node profile.';

  @override
  String get backupAppSettings_enabled => 'On';

  @override
  String get backupAppSettings_disabled => 'Off';

  @override
  String get backupMessageHistory_title => 'Restore message history';

  @override
  String get backupMessageHistory_intro =>
      'Choose a MeshCore Open backup with this node’s message history. Messages are saved to the current app profile.';

  @override
  String get backupMessageHistory_empty =>
      'This file contains no supported message history.';

  @override
  String get backupMessageHistory_waitForNode =>
      'Connect to the node used to create the backup, wait for sync, and refresh the preview.';

  @override
  String backupMessageHistory_summary(int count, int skipped) {
    return 'To check: $count. Messages skipped because their channel has no unique match: $skipped.';
  }

  @override
  String backupMessageHistory_confirm(String node, int count) {
    return 'Import message history for “$node”? Messages to check: $count. Existing messages with matching IDs will be kept.';
  }

  @override
  String backupMessageHistory_applied(int count) {
    return 'Messages added: $count.';
  }

  @override
  String get backupMessageHistory_failed =>
      'Could not import message history. Refresh the preview.';

  @override
  String get backupMessageHistory_exportTitle => 'Back up message history';

  @override
  String get backupMessageHistory_exportIntro =>
      'Choose which message history to save for this node in a separate JSON file. Channel history is included when it can be uniquely matched to a channel key.';

  @override
  String get backupMessageHistory_direct => 'Direct messages';

  @override
  String get backupMessageHistory_channels => 'Channel messages';

  @override
  String get backupMessageHistory_exportNotReady =>
      'Connect to the node and wait for the selected data to finish syncing.';

  @override
  String get backupMessageHistory_exportEmpty =>
      'There is no history to back up in the selected sections.';

  @override
  String get backupMessageHistory_exportTooLarge =>
      'The backup exceeds the 32 MiB restore limit. Try backing up direct and channel history separately.';

  @override
  String get common_ok => 'OK';

  @override
  String get common_connect => 'Pripojiť';

  @override
  String get common_unknownDevice => 'Neznáme zariadenie';

  @override
  String get common_save => 'Uložiť';

  @override
  String get common_delete => 'Odstrániť';

  @override
  String get common_deleteAll => 'Zmazať všetko';

  @override
  String get common_close => 'Zavrieť';

  @override
  String get common_done => 'Hotovo';

  @override
  String get common_edit => 'Upraviť';

  @override
  String get common_add => 'Pridať';

  @override
  String get common_settings => 'Nastavenia';

  @override
  String get common_disconnect => 'Odpojiť';

  @override
  String get common_connected => 'Pripojené';

  @override
  String get common_disconnected => 'Odpojené';

  @override
  String get common_create => 'Vytvoriť';

  @override
  String get common_continue => 'Pokračovať';

  @override
  String get common_share => 'Zdieľať';

  @override
  String get common_copy => 'Kopírovať';

  @override
  String get common_retry => 'Skúsiť znova';

  @override
  String get common_hide => 'Skryť';

  @override
  String get common_remove => 'Odstrániť';

  @override
  String get common_enable => 'Povoliť';

  @override
  String get common_disable => 'Zakázať';

  @override
  String get common_undo => 'Späť';

  @override
  String get messageStatus_sent => 'Odoslané';

  @override
  String get messageStatus_delivered => 'Doručené';

  @override
  String get messageStatus_pending => 'Odosiela sa';

  @override
  String get messageStatus_failed => 'Neúspešné odoslanie';

  @override
  String get messageStatus_repeated => 'Počuté opakovanie';

  @override
  String get messageStatus_failedChannel =>
      'Toto rádio nedokázalo odoslať túto správu.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Zatiaľ nebolo počuť cez dostatok opakovačov. Odoslané $resends z $maxResends krát.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Odoslané, ale počuť späť iba cez $hops z $required opakovačov. Mohlo sa to dostať aj ďalej, než dokáže toto rádio počuť.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Odoslané. Kanály nepotvrdzujú doručenie, takže to znamená iba to, že toto rádio správu odoslalo.';

  @override
  String get messageStatus_sentDirect =>
      'Odoslané. Čaká sa na potvrdenie od kontaktu.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count krát',
      few: '$count krát',
      one: '1-krát',
    );
    return 'Počuté opakovane $_temp0. Blízke opakovače ich poslali ďalej.';
  }

  @override
  String get common_reboot => 'Reštartovať';

  @override
  String get common_loading => 'Načítavanie...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_voltageValue(String volts) {
    return '$volts V';
  }

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Automatické obnovenie';

  @override
  String get common_interval => 'Časový interval';

  @override
  String get common_default => 'Predvolené';

  @override
  String get common_clear => 'Zmazať';

  @override
  String get common_send => 'Odoslať';

  @override
  String get common_apply => 'Použiť';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Pripojenie cez TCP';

  @override
  String get tcpHostLabel => 'IP adresa';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Zadajte cieľovú adresu a pripojte sa.';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Pripojenie k $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Je potrebné zadať IP adresu.';

  @override
  String get tcpErrorPortInvalid => 'Číslo portu musí byť medzi 1 a 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Prenos cez TCP nie je na tejto platforme podporovaný.';

  @override
  String get tcpErrorTimedOut => 'Časový limit pripojenia TCP vypršal.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Neúspešné vytvorenie TCP spojenia: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Posledné pripojenia';

  @override
  String get tcpBookmarksSetName => 'Nastaviť názov záložky';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Keď je označené ako obľúbené, neodstráni sa z histórie pripojení';

  @override
  String get usbScreenTitle => 'Pripojenie cez USB';

  @override
  String get usbScreenSubtitle =>
      'Vyberte zistené sériové zariadenie a pripojte sa priamo k vášmu uzlu MeshCore.';

  @override
  String get usbScreenStatus => 'Vyberte USB zariadenie';

  @override
  String get usbScreenNote =>
      'USB sériová komunikácia je aktívna na podporovaných zariadeniach s Androidom a na desktopových platformách.';

  @override
  String get usbScreenEmptyState =>
      'Nenašli sa žiadne USB zariadenia. Pripojte jedno a obnovte.';

  @override
  String get usbErrorPermissionDenied =>
      'Žiadosť o prístup cez USB bola zamietnutá.';

  @override
  String get usbErrorDeviceMissing =>
      'Vybrané USB zariadenie už nie je dostupné.';

  @override
  String get usbErrorInvalidPort => 'Vyberte platné USB zariadenie.';

  @override
  String get usbErrorBusy =>
      'Ďalšia požiadavka na pripojenie cez USB je aktuálne v procese.';

  @override
  String get usbErrorNotConnected => 'Nie je pripojené žiadne USB zariadenie.';

  @override
  String get usbErrorOpenFailed =>
      'Nepodarilo sa otvoriť vybrané USB zariadenie.';

  @override
  String get usbErrorConnectFailed =>
      'Nepodarilo sa pripojiť k vybranému USB zariadeniu.';

  @override
  String get usbErrorUnsupported =>
      'Podpora USB sériového rozhrania nie je na tejto platforme dostupná.';

  @override
  String get usbErrorAlreadyActive => 'Pripojenie cez USB je už aktivované.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Nebolo vybrané žiadne USB zariadenie.';

  @override
  String get usbErrorPortClosed => 'Pripojenie cez USB nie je aktivované.';

  @override
  String get usbErrorConnectTimedOut =>
      'Časový limit pripojenia vypršal. Uistite sa, že zariadenie má nainštalovaný firmware USB Companion.';

  @override
  String get usbFallbackDeviceName => 'Zariadenie Web Serial';

  @override
  String get usbStatus_notConnected => 'Vyberte USB zariadenie';

  @override
  String get usbStatus_connecting => 'Pripojenie k USB zariadeniu...';

  @override
  String get usbStatus_searching => 'Hľadanie USB zariadení...';

  @override
  String usbConnectionFailed(String error) {
    return 'Neúspešné pripojenie cez USB: $error';
  }

  @override
  String get scanner_scanning => 'Hľadanie zariadení...';

  @override
  String get scanner_connecting => 'Pripájam sa...';

  @override
  String get scanner_disconnecting => 'Odpája sa...';

  @override
  String get scanner_notConnected => 'Nepripojené';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Pripojené k $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Hľadám zariadenia MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Stlačte Skenovať a vyhľadajte zariadenia MeshCore.';

  @override
  String scanner_connectionFailed(String error) {
    return 'Pripojenie zlyhalo: $error';
  }

  @override
  String get scanner_stop => 'Zastavte';

  @override
  String get scanner_scan => 'Skenovať';

  @override
  String get scanner_bluetoothOff => 'Bluetooth je vypnutý';

  @override
  String get scanner_bluetoothOffMessage =>
      'Prosím, zapnite Bluetooth, aby ste mohli vyhľadávať zariadenia.';

  @override
  String get scanner_chromeRequired => 'Vyžaduje sa prehliadač Chrome';

  @override
  String get scanner_chromeRequiredMessage =>
      'Táto webová aplikácia vyžaduje Google Chrome alebo prehliadač založený na Chromium pre podporu Bluetooth.';

  @override
  String get scanner_enableBluetooth => 'Povoľte Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Funkcia Bluetooth nie je dostupná v prehliadači. Pripojte sa cez USB.';

  @override
  String get device_quickSwitch => 'Rýchle prepínanie';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Nastavenia';

  @override
  String get settings_deviceInfo => 'Informácie o zariadení';

  @override
  String get settings_appSettings => 'Nastavenia aplikácie';

  @override
  String get settings_appSettingsSubtitle =>
      'Upozornenia, správy a nastavenia mapy';

  @override
  String get settings_nodeSettings => 'Nastavenia uzla';

  @override
  String get settings_nodeName => 'Názov uzla';

  @override
  String get settings_nodeNameNotSet => 'Nenastavené';

  @override
  String get settings_nodeNameHint => 'Zadajte názov uzla';

  @override
  String get settings_nodeNameUpdated => 'Meno aktualizované';

  @override
  String get settings_radioSettings => 'Nastavenia rádia';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frekvencia, výkon, rozprestierací faktor';

  @override
  String get settings_radioSettingsUpdated => 'Nastavenia rádia aktualizované';

  @override
  String get settings_regionSettings => 'Regióny';

  @override
  String get settings_regionSettingsSubtitle => 'Správa uložených regiónov';

  @override
  String get settings_regionEmptyExplanation =>
      'Regióny obmedzujú flood správy na opakovače v danej oblasti. Načítajte ich z blízkych opakovačov alebo pridajte región podľa názvu.';

  @override
  String get settings_regionFetchFromRepeaters => 'Načítať z opakovačov';

  @override
  String get settings_regionDefault => 'Predvolený región';

  @override
  String get settings_regionDefaultSubtitle =>
      'Používa sa kanálmi bez vlastného regiónu';

  @override
  String get settings_regionDefaultNone => 'Žiadny';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Predvolené rádia ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Bez regiónu (bez obmedzenia)';

  @override
  String get settings_regionRadioDefault => 'Predvolený región rádia';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Uložené v rádiu. Používajú ho flood správy odoslané bez regiónu, z tejto aplikácie aj z každej inej aplikácie pripojenej k rádiu.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Predvolený región rádia bol aktualizovaný';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Predvolený región rádia sa nepodarilo aktualizovať';

  @override
  String get settings_regionManagement_screenTitle => 'Správa regiónov';

  @override
  String get settings_regionNameHint => 'Zadajte názov regiónu';

  @override
  String get settings_regionAddRegion => 'Pridať región';

  @override
  String get settings_regionFetchRegions => 'Vyžiadať regióny od repeaterov';

  @override
  String get settings_regionFetchRegionsFail => 'Nenašli sa žiadne regióny';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Tento región už bol pridaný';

  @override
  String settings_regionFetchWaitingDiscovery(int count, int seconds) {
    return 'Discovery request accepted by the radio. Repeaters found: $count. Waiting for replies ($seconds s window).';
  }

  @override
  String settings_regionFetchWaitingRegions(int current, int total) {
    return 'Waiting for regions from repeater $current of $total…';
  }

  @override
  String get settings_regionFetchResponseReceived =>
      'Region reply received. Processing the results…';

  @override
  String get settings_regionFetchRequestTimeout =>
      'The current request timed out while waiting for a reply.';

  @override
  String get settings_regionFetchRequestFailed => 'The current request failed.';

  @override
  String get settings_regionFetchCompleted => 'Repeater queries completed.';

  @override
  String settings_regionFetchCompletedTimeouts(int count) {
    return 'Queries completed. Timed-out requests: $count. Available results are shown below.';
  }

  @override
  String settings_regionFetchCompletedErrors(int count) {
    return 'Queries completed with errors. Failed requests: $count.';
  }

  @override
  String settings_regionFetchDiscoveryEmpty(int seconds) {
    return 'The $seconds s discovery window ended. No repeaters are available for region queries.';
  }

  @override
  String get settings_regionFetchInterrupted =>
      'The connection was lost. Results received so far are shown below.';

  @override
  String settings_regionFetchSummary(
    int responses,
    int total,
    int regions,
    int timeouts,
  ) {
    return 'Region replies: $responses/$total. Unique regions: $regions. Request timeouts: $timeouts.';
  }

  @override
  String get settings_regionName => 'Názov regiónu';

  @override
  String get settings_regionDeleted => 'Región bol odstránený';

  @override
  String get settings_deleteRegion => 'Odstrániť región';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Odstrániť \"$region\" zo zoznamu regiónov?';
  }

  @override
  String get settings_location => 'Lokalita';

  @override
  String get settings_locationSubtitle => 'GPS súradnice';

  @override
  String get settings_locationUpdated =>
      'Poloha a nastavenia GPS boli aktualizované';

  @override
  String get settings_locationBothRequired =>
      'Zadajte zemepisnú šírku aj dĺžku.';

  @override
  String get settings_locationInvalid => 'Neplatná šírka alebo dĺžka.';

  @override
  String get settings_locationGPSEnable => 'Aktivovať GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Povolí automatické aktualizovanie polohy pomocou GPS.';

  @override
  String get settings_locationIntervalSec => 'Interval pre GPS (Sekundy)';

  @override
  String get settings_locationIntervalInvalid =>
      'Interval musí byť aspoň 60 sekúnd a menej ako 86400 sekúnd.';

  @override
  String get settings_latitude => 'Zemepisná šírka';

  @override
  String get settings_longitude => 'Zemepisná dĺžka';

  @override
  String get settings_contactSettings => 'Nastavenia kontaktov';

  @override
  String get settings_contactSettingsSubtitle =>
      'Nastavenia pre pridávanie kontaktov.';

  @override
  String get settings_privacyMode => 'Režim ochrany súkromia';

  @override
  String get settings_privacyModeSubtitle => 'Skryť meno/polohu v advertoch';

  @override
  String get settings_privacyModeToggle =>
      'Prepínač súkromného režimu skryje vaše meno a polohu v advertoch.';

  @override
  String get settings_privacyModeEnabled =>
      'Režim ochrany súkromia je zapnutý.';

  @override
  String get settings_privacyModeDisabled =>
      'Režim ochrany súkromia je vypnutý';

  @override
  String get settings_privacy => 'Nastavenia súkromia';

  @override
  String get settings_privacySubtitle => 'Určte, aké informácie sa zdieľajú.';

  @override
  String get settings_privacySettingsDescription =>
      'Vyberte, ktoré informácie vaše zariadenie zdieľa s ostatnými.';

  @override
  String get settings_denyAll => 'Zamietnuť všetko';

  @override
  String get settings_allowByContact => 'Iba kontakty, ktorým to povolím';

  @override
  String get settings_allowAll => 'Povoliť všetko';

  @override
  String get settings_telemetryBaseMode => 'Základný režim telemetrie';

  @override
  String get settings_telemetryLocationMode => 'Režim telemetrie polohy';

  @override
  String get settings_telemetryEnvironmentMode => 'Režim telemetrie prostredia';

  @override
  String get settings_telemetryPerContactHint =>
      'Ak chcete povoliť kontaktu, otvorte jeho chat a v ponuke vyberte Nastavenia kontaktov.';

  @override
  String get settings_advertLocation => 'Poloha v adverte';

  @override
  String get settings_advertLocationSubtitle => 'Zahrnúť polohu do advertu';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatický zero-hop advert pri aktualizácii GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Keď sa GPS poloha zmení, odoslať zero-hop advert (vyžaduje polohu v adverte).';

  @override
  String get settings_multiAck => 'Viaceré ACK';

  @override
  String get settings_multiAckSubtitle =>
      'Odosielajte ďalšie ACK pre lepšie doručenie; spotrebuje viac času vysielania';

  @override
  String get settings_telemetryModeUpdated =>
      'Režim telemetrie bol aktualizovaný';

  @override
  String get settings_actions => 'Možné akcie';

  @override
  String get settings_export => 'Exportovať';

  @override
  String get settings_exportSubtitle =>
      'Exportovať kontakty a opakovače ako GPX';

  @override
  String get settings_deleteAllPaths => 'Odstrániť všetky cesty';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Vymazať všetky lokálne údaje o trasách z kontaktov. Trasy v uzle nebudú ovplyvnené.';

  @override
  String get settings_sendAdvertisement => 'Odoslať advert';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Oznámiť svoju prítomnosť teraz';

  @override
  String get settings_advertisementSent => 'Advert odoslaný';

  @override
  String get settings_syncTime => 'Synchronizovať čas';

  @override
  String get settings_syncTimeSubtitle =>
      'Nastaviť hodiny zariadenia na čas telefónu';

  @override
  String get settings_timeSynchronized => 'Čas synchronizovaný';

  @override
  String get settings_refreshContacts => 'Načítať Kontakty';

  @override
  String get settings_refreshContactsSubtitle =>
      'Načítať zoznam kontaktov zo zariadenia';

  @override
  String get settings_rebootDevice => 'Reštartovať zariadenie';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Reštartujte zariadenie MeshCore.';

  @override
  String get settings_rebootDeviceConfirm =>
      'Ste si istý, že chcete zariadenie reštartovať? Budete odpojení.';

  @override
  String get settings_debug => 'Ladenie';

  @override
  String get settings_companionDebugLog =>
      'Logovanie pre ladenie (sprievodný log)';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Príkazy, odpovede a surové dáta pre protokoly BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Záznam ladenia aplikácie';

  @override
  String get settings_appDebugLogSubtitle => 'Správy z ladenia aplikácie';

  @override
  String get settings_about => 'O aplikácii';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod), verzia $version';
  }

  @override
  String get settings_aboutLegalese => 'MeshCore Open Source Projekt 2026';

  @override
  String get settings_aboutDescription =>
      'Flutter klient s otvoreným zdrojovým kódom pre sieťové zariadenia MeshCore LoRa mesh.';

  @override
  String get settings_aboutModDescription =>
      'Modifikácia «Advanced» vychádza z pôvodného meshcore_open a prináša zmeny navrhnuté v repozitári pôvodnej aplikácie alebo špecifické pre oblasť použitia, a preto neodoslané ako pull request.';

  @override
  String get settings_aboutModLink =>
      'Vydania na Githube: \nhttps://github.com/HDDen/meshcore-open/releases \nSkupina modifikácie na Telegrame: \nhttps://t.me/mcoadvanced \nStránka modifikácie: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Údaje o nadmorskej výške LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Meno';

  @override
  String get settings_infoId => 'Identifikátor';

  @override
  String get settings_infoDeviceName => 'Názov dosky';

  @override
  String get settings_infoStatus => 'Stav';

  @override
  String get settings_infoBattery => 'Batéria';

  @override
  String get settings_infoPublicKey => 'Verejný kľúč';

  @override
  String get settings_infoContactsCount => 'Počet kontaktov';

  @override
  String get settings_infoChannelCount => 'Počet kanálov';

  @override
  String get settings_infoFirmware => 'Verzia firmvéru';

  @override
  String get settings_presets => 'Prednastavenia';

  @override
  String get settings_presetCustom => 'Vlastné';

  @override
  String get settings_radioMatchWarning =>
      'Všetky uzly, s ktorými komunikujete, musia používať rovnakú frekvenciu, šírku pásma a SF. Rýchlosť kódovania (CR) sa môže líšiť.';

  @override
  String get settings_frequency => 'Frekvencia (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 – 2500.0';

  @override
  String get settings_frequencyInvalid => 'Neplatná frekvencia (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Šírka pásma';

  @override
  String get settings_spreadingFactor => 'Rozprestierací faktor';

  @override
  String get settings_codingRate => 'Rýchlosť kódovania';

  @override
  String get settings_txPower => 'TX Výkon (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min až $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Neplatná hodnota výkonu TX (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Opakovanie off-grid';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frekvencia nastavená na $freq MHz pre opakovanie mimo siete';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Povoliť tomuto zariadeniu opakovať mesh pakety pre ostatných';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Opakovanie off-grid vyžaduje frekvenciu 433, 869.495 alebo 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Chyba: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle =>
      'Oneskorenie manuálneho opätovného odoslania';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Ovplyvňuje aj interný mechanizmus na odstránenie duplicitného zobrazenia odchádzajúcich správ';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Obmedziť odchádzajúci payload kanálov, bajty';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'Limit zohľadňuje text správy aj meno odosielateľa. Bolo pozorované, že keď správa prekročí určitý počet bajtov, potvrdenia opakovania paketov sa prestanú prenášať. Je to obzvlášť viditeľné pri BLE pripojeniach. Približná hranica, pri ktorej potvrdenia ešte fungujú, je 139 bajtov. Pre TCP/USB je tento limit približne 150 bajtov.';

  @override
  String get settings_quickAnswersTitle => 'Rýchle odpovede';

  @override
  String get settings_quickAnswersSubtitle =>
      'Zoznam fráz dostupných na výber ako rýchle odpovede. Priraďujú sa ku kontaktom/kanálom v ich nastaveniach.';

  @override
  String get settings_quickAnswersAddText => 'Zadajte text';

  @override
  String get settings_quickAnswersEditText => 'Upraviť odpoveď';

  @override
  String get settings_quickAnswersSelect => 'Povoliť tieto odpovede';

  @override
  String get settings_quickAnswersExists => 'Už existuje';

  @override
  String get settings_quickAnswersNotAdded =>
      'Pre tento chat ste ešte nepridali žiadne rýchle odpovede!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Odoslať pri výbere';

  @override
  String get appSettings_title => 'Nastavenia aplikácie';

  @override
  String get appSettings_appearance => 'Vzhľad';

  @override
  String get appSettings_theme => 'Téma';

  @override
  String get appSettings_themeSystem => 'Podľa systému';

  @override
  String get appSettings_themeLight => 'Svetlé';

  @override
  String get appSettings_themeDark => 'Tmavý';

  @override
  String get appSettings_language => 'Jazyk';

  @override
  String get appSettings_languageSystem => 'Podľa systému';

  @override
  String get appSettings_languageEn => 'Angličtina';

  @override
  String get appSettings_languageFr => 'Francúzština';

  @override
  String get appSettings_languageEs => 'Španielčina';

  @override
  String get appSettings_languageDe => 'Nemčina';

  @override
  String get appSettings_languagePl => 'Poľština';

  @override
  String get appSettings_languageSl => 'Slovinčina';

  @override
  String get appSettings_languagePt => 'Portugalčina (Brazília)';

  @override
  String get appSettings_languageIt => 'Taliančina';

  @override
  String get appSettings_languageZh => 'Čínština';

  @override
  String get appSettings_languageSv => 'Švédčina';

  @override
  String get appSettings_languageNl => 'Holandčina';

  @override
  String get appSettings_languageSk => 'Slovenčina';

  @override
  String get appSettings_languageBg => 'Bulharčina';

  @override
  String get appSettings_languageRu => 'Ruština';

  @override
  String get appSettings_languageUk => 'Ukrajinčina';

  @override
  String get repeater_pathHashModeOption0 => '1 bajt';

  @override
  String get repeater_pathHashModeOption1 => '2 bajty';

  @override
  String get repeater_pathHashModeOption2 => '3 bajty';

  @override
  String get repeater_pathHashModeOption3 => '4 bajty';

  @override
  String get appSettings_enableMessageTracing => 'Povoliť sledovanie správ';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Zobraziť podrobné metadáta o smerovaní a časovaní správ';

  @override
  String get appSettings_enableTimeSeconds =>
      'Zobrazovať sekundy v informáciách o správe';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Zobraziť tlačidlo na skrytie klávesnice';

  @override
  String get settings_pathHashModeHelper =>
      'Veľkosť ID uzla zaznamenávaného v ceste odosielaných flood paketov: 1 bajt (256 ID, až 64 skokov), 2 bajty (65 tis., až 32 skokov), 3 bajty (16 mil., až 21 skokov). Väčšie ID znižujú kolízie, ale opakovače s firmvérom starším ako v1.14 odhadzujú pakety s 2- alebo 3-bajtovými ID.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Vyžaduje firmvér $version alebo novší';
  }

  @override
  String get appSettings_channelMinHops =>
      'Odosielajte kanálové správy, kým nedôjdú dostatočne ďaleko';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Ak sa vaša správa nevráti cez dostatočný počet opakovačov, pošlite ju znova. Spotrebuje viac času vysielania.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Potrebné skoky: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-krát',
      few: '$count-krát',
      one: '1-krát',
    );
    return 'Odoslať znova najviac $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Počítať aj rôzne blízke opakovače';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Potrebné blízke opakovače: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rôznych blízkych opakovačov',
      many: '$count rôznych blízkych opakovačov',
      few: '$count rôzne blízke opakovače',
      one: '1 blízky opakovač',
    );
    return 'Správu považovať za odoslanú, keď ju zopakuje $_temp0, aj keď nepočujete, ako putuje ďalej.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Región vedľa počtu skokov';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Zobraziť región správy kanála v rovnakom riadku ako počet skokov namiesto pod ním.';

  @override
  String get appSettings_notifications => 'Upozornenia';

  @override
  String get appSettings_enableNotifications => 'Povoliť upozornenia';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Dostávať upozornenia na správy a adverty';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Povolenie na upozornenia bolo zamietnuté';

  @override
  String get appSettings_notificationsEnabled => 'Upozornenia povolené';

  @override
  String get appSettings_notificationsDisabled => 'Upozornenia sú vypnuté';

  @override
  String get appSettings_messageNotifications => 'Upozornenia na správy';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Zobraziť upozornenie pri prijímaní nových správ';

  @override
  String get appSettings_batteryOptimization => 'Aktivita na pozadí';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'V nastaveniach batérie nastavte MeshCore Open na „Nie optimalizovať“, aby správy naďalej prichádzali na pozadí';

  @override
  String get appSettings_channelMessageNotifications => 'Notifikácie z kanálov';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Zobraziť upozornenie pri prijímaní správ z kanálu';

  @override
  String get appSettings_advertisementNotifications => 'Upozornenia na adverty';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Zobraziť upozornenie, keď sa objavia nové uzly.';

  @override
  String get appSettings_messaging => 'Správy';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Vymazať cestu po max. počte pokusov';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Resetovať cestu kontaktu po 5 neúspešných pokusoch o odoslanie';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Cesty budú vymazané po 5 neúspešných pokusoch.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Cesty sa automaticky nevymazávajú.';

  @override
  String get appSettings_autoRouteRotation => 'Automatické striedanie trás';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Cyklicky prepínať medzi najlepšími trasami a režimom flood';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Automatické striedanie trás je zapnuté';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Automatické striedanie trás je vypnuté';

  @override
  String get appSettings_maxRouteWeight => 'Maximálna váha trasy';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Maximálna váha, ktorú môže trasa nazbierať úspešnými doručeniami.';

  @override
  String get appSettings_initialRouteWeight => 'Počiatočná váha trasy';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Počiatočná váha pre nové, objavené cesty';

  @override
  String get appSettings_routeWeightSuccessIncrement => 'Zvýšenie váhy úspechu';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Váha pridaná k trase po úspešnom doručení';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Zníženie váhy pri neúspechu';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Váha odobratá z trasy po neúspešnom doručení';

  @override
  String get appSettings_maxMessageRetries =>
      'Maximálny počet pokusov o doručenie správ';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Počet opakovaných pokusov pred označením správy ako neúspešnej';

  @override
  String get appSettings_battery => 'Batéria';

  @override
  String get appSettings_batteryChemistry => 'Chemické zloženie batérie';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Nastavenie pre $deviceName';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Pripojte sa k zariadeniu na výber';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6–3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_mapDisplay => 'Zobrazenie mapy';

  @override
  String get appSettings_showRepeaters => 'Zobraziť opakovače';

  @override
  String get appSettings_showRepeatersSubtitle => 'Zobraziť opakovače na mape';

  @override
  String get appSettings_showChatNodes => 'Zobraziť chatové uzly';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Zobraziť chatové uzly na mape';

  @override
  String get appSettings_showOtherNodes => 'Zobraziť ďalšie uzly';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Zobraziť ostatné typy uzlov na mape';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Časový filter';

  @override
  String get appSettings_timeFilterShowAll => 'Zobraziť všetky uzly';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Zobraziť uzly z posledných $hours hodín';
  }

  @override
  String get appSettings_mapTimeFilter => 'Časový filter mapy';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Zobraziť uzly objavené za:';

  @override
  String get appSettings_allTime => 'Celé obdobie';

  @override
  String get appSettings_lastHour => 'Posledná hodina';

  @override
  String get appSettings_last6Hours => 'Posledné 6 hodín';

  @override
  String get appSettings_last24Hours => 'Posledných 24 hodín';

  @override
  String get appSettings_lastWeek => 'Posledný týždeň';

  @override
  String get appSettings_rasterTileSource => 'Zdroj rastrových dlaždíc';

  @override
  String get appSettings_stadiaEndpoint => 'Koncový bod Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Kľúč API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Vyžaduje sa na používanie Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Nakonfigurované: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Zadajte svoj kľúč API pre Stadia Maps. Aplikácia ho používa na požiadavky na rastrové dlaždice.';

  @override
  String get appSettings_offlineMapCache => 'Offline vyrovnávacia pamäť máp';

  @override
  String get appSettings_unitsTitle => 'Jednotky';

  @override
  String get appSettings_unitsMetric => 'Metrické (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperiálne (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Neoznačila sa žiadna oblasť';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Vybraná oblasť (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Ladenie';

  @override
  String get appSettings_appDebugLogging => 'Záznamy ladenia aplikácie';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Zaznamenávať ladiace správy aplikácie na riešenie problémov';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Záznam ladenia aplikácie je zapnutý';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Záznam ladenia aplikácie je vypnutý.';

  @override
  String get contacts_title => 'Kontakty';

  @override
  String get contacts_noContacts => 'Zatiaľ žiadne kontakty.';

  @override
  String get contacts_contactsWillAppear =>
      'Kontakty sa zobrazia, keď zariadenia odošlú adverty.';

  @override
  String get contacts_unread => 'Neprečítané';

  @override
  String get contacts_searchContactsNoNumber => 'Hľadať kontakty...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Hľadať $number$str kontaktov...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Hľadať $number$str obľúbených...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Hľadať $number$str používateľov...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Hľadať $number$str opakovačov...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Hľadať $number$str serverov miestností...';
  }

  @override
  String get contacts_noUnreadContacts => 'Žiadne neprečítané kontakty';

  @override
  String get contacts_noContactsFound =>
      'Nenašli sa žiadne kontakty ani skupiny.';

  @override
  String get contacts_storageFull =>
      'Úložisko kontaktov v uzle je plné. Nové uzly nemožno pridať, kým neodstránite kontakty.';

  @override
  String get contacts_deleteContact => 'Odstrániť kontakt';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Odstrániť $contactName z kontaktov?';
  }

  @override
  String get contacts_removeFromContacts => 'Odstrániť z kontaktov';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName sa presunie medzi objavené kontakty. História chatu bude vymazaná.';
  }

  @override
  String get contacts_keepChatHistory => 'Zachovať históriu chatu';

  @override
  String get contacts_remove => 'Odstrániť';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Objavené v blízkosti ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Uzly, ktoré vaše rádio počuje, ale ktoré ste ešte nepridali, nájdete v zozname objavených kontaktov';

  @override
  String get contacts_manageRepeater => 'Spravovať opakovač';

  @override
  String get contacts_requestRegions => 'Vyžiadať regióny';

  @override
  String get contacts_manageRoom => 'Spravovať server miestnosti';

  @override
  String get contacts_roomLogin => 'Prihlásenie do miestnosti';

  @override
  String get contacts_openChat => 'Otvoriť chat';

  @override
  String get contacts_editGroup => 'Upraviť skupinu';

  @override
  String get contacts_deleteGroup => 'Vymazať skupinu';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Odstrániť \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Nová skupina';

  @override
  String get contacts_newGroupDescription =>
      'Spája kanály/kontakty do priečinka';

  @override
  String get contacts_moreOptions => 'Ďalšie možnosti';

  @override
  String get contacts_searchOpen => 'Vyhľadajte kontakty';

  @override
  String get contacts_searchClose => 'Zavrieť vyhľadávanie';

  @override
  String get contacts_groupName => 'Názov skupiny';

  @override
  String get contacts_groupNameRequired => 'Skupina musí mať názov.';

  @override
  String get contacts_groupNameReserved => 'Tento názov skupiny je rezervovaný';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Skupina \"$name\" už existuje';
  }

  @override
  String get contacts_filterContacts => 'Filtrovať kontakty...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Vášmu filtru nezodpovedajú žiadne kontakty.';

  @override
  String get contacts_noMembers => 'Žiadni členovia';

  @override
  String get contacts_lastSeenNow => 'nedávno';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return 'pred $minutes min.';
  }

  @override
  String get contacts_lastSeenHourAgo => 'pred hodinou';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return 'pred $hours hodinami';
  }

  @override
  String get contacts_lastSeenDayAgo => 'pred dňom';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return 'pred $days dňami';
  }

  @override
  String get contact_info => 'Kontaktné informácie';

  @override
  String get contact_settings => 'Nastavenia kontaktov';

  @override
  String get contact_telemetry => 'Telemetria';

  @override
  String get contact_lastSeen => 'Naposledy videný';

  @override
  String get contact_clearChat => 'Vymazať chat';

  @override
  String get contact_clearChatConfirm => 'Odstrániť správy z chatu?';

  @override
  String get contact_teleBase => 'Báza telemetrie';

  @override
  String get contact_teleBaseSubtitle =>
      'Povoliť zdieľanie úrovne batérie a základnej telemetrie';

  @override
  String get contact_teleLoc => 'Lokácia telemetrie';

  @override
  String get contact_teleLocSubtitle => 'Povoliť zdieľanie údajov o lokalite';

  @override
  String get contact_teleEnv => 'Prostredie telemetrie';

  @override
  String get contact_teleEnvSubtitle =>
      'Povoliť zdieľanie údajov senzorov prostredia';

  @override
  String get channels_title => 'Kanály';

  @override
  String get channels_noChannelsConfigured => 'Nie sú nastavené žiadne kanály';

  @override
  String get channels_addPublicChannel => 'Pridať verejný kanál';

  @override
  String get channels_searchChannels => 'Vyhľadávajte kanály...';

  @override
  String get channels_noChannelsFound => 'Nenašli sa žiadne kanály.';

  @override
  String channels_channelIndex(int index) {
    return 'Kanál $index';
  }

  @override
  String get channels_public => 'Verejný';

  @override
  String channels_via(String path) {
    return 'cez $path';
  }

  @override
  String get channels_private => 'Súkromný';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Pripojiť existujúci';

  @override
  String get channels_addSectionCreate => 'Vytvoriť nový';

  @override
  String get channels_dragToReorder => 'Zmeniť poradie potiahnutím';

  @override
  String get channels_editChannel => 'Upraviť kanál';

  @override
  String get channels_muteChannel => 'Stlmiť, okrem zmienok';

  @override
  String get channels_unmuteChannel => 'Zrušiť stlmenie kanála';

  @override
  String get channels_deleteChannel => 'Odstrániť kanál';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Odstrániť \"$name\"? To sa nedá zrušiť.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Kanál \"$name\" sa nepodarilo odstrániť';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanál \"$name\" bol odstránený';
  }

  @override
  String get channels_addChannel => 'Pridať kanál';

  @override
  String get channels_channelIndexLabel => 'Index kanála';

  @override
  String get channels_channelName => 'Názov kanálu';

  @override
  String get channels_usePublicChannel => 'Použite verejný kanál';

  @override
  String get channels_standardPublicPsk => 'Štandardný verejný PSK';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Generovať náhodný PSK';

  @override
  String get channels_enterChannelName => 'Prosím, zadajte názov kanála.';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK musí mať 32 hexadecimálnych znakov.';

  @override
  String channels_channelAdded(String name) {
    return 'Kanál \"$name\" pridaný';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Upraviť kanál $index';
  }

  @override
  String get channels_smazCompression => 'Kompresia SMAZ';

  @override
  String get channels_cyr2latCompression => 'Kompresia Cyr2Lat';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Pri odosielaní nahradí niektoré znaky cyriliky latinskými znakmi.';

  @override
  String get channels_mcotxtCompression => 'Kompresia MCOtxt';

  @override
  String get channels_cyr2latSettingsHeading => 'Nastavenia Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Zoznam nahradení';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Upravte konfiguráciu JSON pre nahradenie znakov';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON mapa nahradení';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Nesprávny JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanál \"$name\" bol aktualizovaný';
  }

  @override
  String get channels_changeWidgetColor => 'Farba widgetu';

  @override
  String get channels_changeWidgetTextColor => 'Farba textu widgetu';

  @override
  String get channels_changeGroupEmpty => 'Zatiaľ je tu prázdno';

  @override
  String get channels_allowOrderingInGroup =>
      'Povoliť usporiadanie kanálov v skupine';

  @override
  String get settings_cyr2latProfileAdd => 'Pridať profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Názov profilu';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Názov profilu nesmie byť prázdny';

  @override
  String get settings_cyr2latProfileAdded => 'Profil bol úspešne pridaný';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Profil bol úspešne aktualizovaný';

  @override
  String get settings_cyr2latProfileEdit => 'Upraviť profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Odstrániť profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Profil bol úspešne odstránený';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Naozaj chcete odstrániť profil \"$name\"?';
  }

  @override
  String get settings_mcmpTextLimit => 'Limit vkladania textu MCMP';

  @override
  String get settings_sendingDelayForCancellation =>
      'Oneskorenie odoslania na zrušenie';

  @override
  String get settings_useSendingDelay => 'Použiť oneskorenie odoslania';

  @override
  String get chat_cancelSend => 'zrušiť odoslanie';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Považovať správy v týchto kanáloch za určite doručené';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Správy do uvedených kanálov sa odosielajú bez čakania na potvrdenie uzla a bez opakovaní.';

  @override
  String get channels_publicChannelAdded => 'Verejný kanál bol pridaný';

  @override
  String get channels_sortBy => 'Triediť podľa';

  @override
  String get channels_sortManual => 'Ručne';

  @override
  String get channels_sortAZ => 'Od A po Z';

  @override
  String get channels_sortLatestMessages => 'Posledné správy';

  @override
  String get channels_sortUnread => 'Neprečítané';

  @override
  String get channels_createPrivateChannel => 'Vytvorte súkromný kanál';

  @override
  String get channels_createPrivateChannelDesc =>
      'Zabezpečené pomocou tajného kľúča.';

  @override
  String get channels_joinPrivateChannel => 'Pripojiť sa k súkromnému kanálu';

  @override
  String get channels_joinPrivateChannelDesc => 'Ručne zadajte tajný kľúč.';

  @override
  String get channels_joinPublicChannel => 'Pripojte sa k verejnému kanálu';

  @override
  String get channels_joinPublicChannelDesc =>
      'K tomuto kanálu sa môže pripojiť ktokoľvek.';

  @override
  String get channels_joinHashtagChannel => 'Pripojte sa k Hashtag Kanálu';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Do hashtag kanálov sa môže pripojiť ktokoľvek.';

  @override
  String get channels_scanQrCode => 'Skenujte QR kód';

  @override
  String get channels_scanQrCodeComingSoon => 'Čoskoro';

  @override
  String get channels_enterHashtag => 'Zadajte hashtag';

  @override
  String get channels_hashtagHint => 'napr. #tím';

  @override
  String get channels_hashtagMcoaHint =>
      'Veľké písmená a „_“ sú podporované len v MCOa';

  @override
  String channels_regionSetTo(String region) {
    return 'Región: $region';
  }

  @override
  String get channels_regionNotSet => 'Región: žiadny';

  @override
  String get channels_regionSelect_Title => 'Priradiť región';

  @override
  String get channels_clearRegion => 'Vymazať región';

  @override
  String get channels_regionDefaultSuffix => '(predvolený)';

  @override
  String get channels_regionRadioDefaultSuffix => '(predvolený pre rádio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Toto rádio odosiela flood správy bez regiónu vo svojom predvolenom regióne: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Flood správy na tomto kanáli budú preposielané iba opakovačmi z vybraného regiónu.';

  @override
  String get channels_regionEmpty => 'Zatiaľ žiadne regióny.';

  @override
  String get channels_manageRegions => 'Spravovať regióny';

  @override
  String get chat_noMessages => 'Zatiaľ žiadne správy.';

  @override
  String get chat_sendMessage => 'Odoslať správu';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Poslať správu $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Pošlite správu a začnite konverzáciu';

  @override
  String get chat_originalMessageNotFound => 'Pôvodná správa sa nenašla.';

  @override
  String chat_replyingTo(String name) {
    return 'Odpovedám $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Odpovedať $name';
  }

  @override
  String get chat_location => 'Lokalita';

  @override
  String get chat_typeMessage => 'Napíšte správu...';

  @override
  String get chat_futureTimestampWarning =>
      'Čas tejto správy je v budúcnosti, takže hodiny odosielateľa môžu byť nesprávne. Zobrazuje sa v poradí, v akom prišla.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Správa je príliš dlhá (max $maxBytes bajtov).';
  }

  @override
  String get chat_messageCopied => 'Správa skopírovaná';

  @override
  String get chat_messageDeleted => 'Správa odstránená';

  @override
  String get chat_selectMessages => 'Select messages';

  @override
  String get chat_clearSelection => 'Clear selection';

  @override
  String get chat_deleteSelectedFailed =>
      'Some selected messages could not be deleted.';

  @override
  String get chat_selectAll => 'Select all loaded messages';

  @override
  String chat_selectedCount(int count) {
    return '$count selected';
  }

  @override
  String chat_confirmDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count selected messages?',
      one: 'Delete the selected message?',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Opätovné odosielanie správy';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Pred opätovným odoslaním počkajte $seconds s';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Pokus $current/$max';
  }

  @override
  String get chat_sendGif => 'Odoslať GIF';

  @override
  String get chat_shareMyLocation => 'Zdieľať moju polohu';

  @override
  String get chat_noRadioLocation => 'Vaše rádio nemá nastavenú polohu';

  @override
  String get chat_removeGif => 'Odstrániť GIF';

  @override
  String get chat_cancelReply => 'Zrušiť odpoveď';

  @override
  String get chat_receivedGif => 'Prijatý GIF';

  @override
  String get chat_reply => 'Odpovedať';

  @override
  String get chat_addReaction => 'Pridať Reakciu';

  @override
  String get chat_me => 'Ja';

  @override
  String get emojiCategorySmileys => 'Smajlíky';

  @override
  String get emojiCategoryGestures => 'Gestá';

  @override
  String get emojiCategoryHearts => 'Srdcia';

  @override
  String get emojiCategoryObjects => 'Objekty';

  @override
  String get gifPicker_title => 'Vyberte GIF';

  @override
  String get gifPicker_searchHint => 'Vyhľadávajte GIFy...';

  @override
  String get gifPicker_poweredBy => 'Využíva službu GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Neboli nájdené žiadne GIFy.';

  @override
  String get gifPicker_failedLoad => 'Nepodarilo sa načítať GIFy';

  @override
  String get gifPicker_failedSearch => 'Nepodarilo sa vyhľadať GIFy';

  @override
  String get gifPicker_noInternet => 'Žiadna internetová konektivita';

  @override
  String get debugLog_appTitle => 'Záznam ladenia aplikácie';

  @override
  String get debugLog_bleTitle => 'Záznam ladenia BLE';

  @override
  String get debugLog_copyLog => 'Kopírovať záznam';

  @override
  String get debugLog_clearLog => 'Vymazať záznam';

  @override
  String get debugLog_copied => 'Záznam ladenia skopírovaný';

  @override
  String get debugLog_bleCopied => 'Kopírovaný záznam z BLE.';

  @override
  String get debugLog_noEntries =>
      'Zatiaľ neboli zaznamenané žiadne debug logy.';

  @override
  String get debugLog_enableInSettings =>
      'Povoľte záznam ladenia aplikácie v nastaveniach';

  @override
  String get debugLog_frames => 'Rámce';

  @override
  String get debugLog_rawLogRx => 'Surový log – RX';

  @override
  String get debugLog_noBleActivity => 'Zatiaľ žiadna aktivita BLE.';

  @override
  String debugFrame_length(int count) {
    return 'Dĺžka rámca: $count bajtov';
  }

  @override
  String debugFrame_command(String value) {
    return 'Príkaz: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Rámec textovej správy:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Cieľový PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Časové označenie: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Príznaky: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Typ textu: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Jednoduché';

  @override
  String debugFrame_text(String text) {
    return '- Text: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hexadecimálny výpis:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'skokov',
      few: 'skoky',
      one: 'skok',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Odstrániť cestu';

  @override
  String get chat_noPathHistoryYet =>
      'Zatiaľ žiadna história trás.\nPošlite správu a objavte trasy.';

  @override
  String get chat_pathCleared =>
      'Cesta vymazaná. Nasledujúca správa znova vyhľadá trasu.';

  @override
  String get chat_fullPath => 'Celá cesta';

  @override
  String get routing_title => 'Smerovanie';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => 'Ručne';

  @override
  String get routing_modeAutoHint =>
      'Automaticky vyberá najlepšiu známu trasu, a ak žiadna nie je známa, použije flood.';

  @override
  String get routing_modeFloodHint =>
      'Prenos prostredníctvom všetkých opakovačov. Najspoľahlivejší spôsob, ale vyžaduje viac času vysielania.';

  @override
  String get routing_modeManualHint =>
      'Vždy posiela presne po trase, ktorú ste nastavili.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Aktuálna trasa';

  @override
  String get routing_directNoHops => 'Priamo – bez opakovačov';

  @override
  String get routing_noPathYet =>
      'Zatiaľ neexistuje žiadna cesta. Nasledujúca správa bude odoslaná cez flood, kým sa nenájde trasa.';

  @override
  String get routing_floodBroadcast =>
      'Prenos prostredníctvom každého opakovača';

  @override
  String get routing_editPath => 'Upraviť trasu';

  @override
  String get routing_forgetPath => 'Zabudnite na trasu';

  @override
  String get routing_knownPaths => 'Známe cesty';

  @override
  String get routing_knownPathsHint => 'Kliknutím na cestu na ňu prepnete.';

  @override
  String get routing_inUse => 'V prevádzke';

  @override
  String get routing_qualityStrong => 'Silný prvý skok';

  @override
  String get routing_qualityGood => 'Dobrý prvý skok';

  @override
  String get routing_qualityFair => 'Priemerný prvý skok';

  @override
  String get routing_qualityWorked => 'Dosiahnutý úspech';

  @override
  String get routing_qualityFlood => 'Počuté cez flood';

  @override
  String get routing_qualityUntested => 'Neotestované';

  @override
  String routing_lastWorked(String when) {
    return 'fungovalo $when';
  }

  @override
  String get routing_neverWorked => 'nikdy nebolo potvrdené';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return 'doručené: $successes, neúspešné: $failures';
  }

  @override
  String get routing_floodDelivery => 'Doručenie cez flood';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Vytvorenie cesty';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count zo 64 skokov';
  }

  @override
  String get pathEditor_noHops =>
      'Zatiaľ žiadne skoky. Ťuknite na opakovače nižšie a pridajte ich v poradí, alebo uložte bez skokov na priame odoslanie.';

  @override
  String get pathEditor_addHops => 'Pridávajte skoky v poradí';

  @override
  String get pathEditor_searchRepeaters => 'Hľadať opakovače';

  @override
  String get pathEditor_advancedHex => 'Pokročilé: surová hex cesta';

  @override
  String get pathEditor_hexLabel => 'Hex prefixy';

  @override
  String get pathEditor_hexHelper =>
      'Dva hex znaky na každý skok, oddelené čiarkami';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Neplatné: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximálne 64 skokov';

  @override
  String get pathEditor_usePath => 'Použite túto cestu';

  @override
  String get pathEditor_removeHop => 'Odstrániť skok';

  @override
  String get pathEditor_unknownHop =>
      'Neznáme zariadenie na opakované vysielanie';

  @override
  String get chat_pathSavedLocally =>
      'Uložené lokálne. Pripojte sa kvôli synchronizácii.';

  @override
  String get chat_pathDeviceConfirmed => 'Zariadenie potvrdené.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'Zariadenie zatiaľ nebolo potvrdené.';

  @override
  String get chat_type => 'Typ';

  @override
  String get chat_path => 'Cesta';

  @override
  String get chat_viewPathOnMap => 'Zobraziť cestu na mape';

  @override
  String get chat_publicKey => 'Verejný kľúč';

  @override
  String get chat_compressOutgoingMessages => 'Komprimovať odchádzajúce správy';

  @override
  String get chat_floodForced => 'Flood (vynútene)';

  @override
  String get chat_directForced => 'Priamo (vynútene)';

  @override
  String chat_hopsForced(int count) {
    return 'Skoky: $count (vynútene)';
  }

  @override
  String get chat_floodAuto => 'Flood (automaticky)';

  @override
  String get chat_direct => 'Priamo';

  @override
  String get chat_poiShared => 'Bod záujmu zdieľaný';

  @override
  String chat_unread(int count) {
    return 'Neprečítané: $count';
  }

  @override
  String get chat_markAsUnread => 'Označiť ako neprečítané';

  @override
  String get chat_newMessages => 'Nové správy';

  @override
  String get chat_today => 'Dnes';

  @override
  String get chat_yesterday => 'Včera';

  @override
  String get chat_openLink => 'Otvoriť odkaz?';

  @override
  String get chat_openLinkConfirmation =>
      'Chcete otvoriť tento odkaz v prehliadači?';

  @override
  String get chat_open => 'Otvoriť';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Nepodarilo sa otvoriť odkaz: $url';
  }

  @override
  String get chat_invalidLink => 'Neplatný formát odkazu';

  @override
  String get map_title => 'Mapa uzlov';

  @override
  String get map_searchHint => 'Vyhľadajte podľa názvu alebo ID uzla';

  @override
  String get map_activity => 'Aktivita';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Nedávne';

  @override
  String get map_stale => 'Neaktuálne';

  @override
  String get map_visible => 'Viditeľný';

  @override
  String get map_hidden => 'Skrytý';

  @override
  String get map_centerOnNode => 'Nacentrovať na uzol';

  @override
  String get map_centerOnMe => 'Vycentrovať na moju polohu';

  @override
  String get map_details => 'Podrobnosti';

  @override
  String get map_noGps => 'Bez GPS';

  @override
  String get map_noResults => 'Nenašli sa žiadne zodpovedajúce uzly.';

  @override
  String get map_lineOfSight => 'Priama viditeľnosť';

  @override
  String get map_losScreenTitle => 'Priama viditeľnosť';

  @override
  String get map_noNodesWithLocation => 'Žiadne uzly s údajmi o polohe';

  @override
  String get map_noNodesLocationHint =>
      'Žiadne uzly s poslednou polohou. Rozšírite časový filter alebo nastavte vlastnú polohu v Nastaveniach.';

  @override
  String get map_nodesNeedGps =>
      'Uzly musia zdieľať svoje GPS súradnice,\naby sa zobrazili na mape.';

  @override
  String map_nodesCount(int count) {
    return 'Uzly: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Značky: $count';
  }

  @override
  String get map_chat => 'Chat';

  @override
  String get map_repeater => 'Opakovač';

  @override
  String get map_room => 'Miestnosť';

  @override
  String get map_sensor => 'Senzor';

  @override
  String get map_pinDm => 'Značka (DM)';

  @override
  String get map_pinPrivate => 'Značka (súkromná)';

  @override
  String get map_pinPublic => 'Značka (verejná)';

  @override
  String get map_lastSeen => 'Naposledy videný';

  @override
  String get map_disconnectConfirm =>
      'Ste si istý/á, že sa chcete odpojiť od tohto zariadenia?';

  @override
  String get map_from => 'Od';

  @override
  String get map_source => 'Zdroj';

  @override
  String get map_flags => 'Príznaky';

  @override
  String get map_type => 'Typ';

  @override
  String get map_path => 'Cesta';

  @override
  String get map_location => 'Poloha';

  @override
  String get map_estLocation => 'Odh. poloha';

  @override
  String get map_publicKey => 'Verejný kľúč';

  @override
  String get map_publicKeyPrefixHint => 'napr. ab12';

  @override
  String get map_shareMarkerHere => 'Zdieľať značku tu';

  @override
  String get map_setAsMyLocation => 'Nastavte ako moju polohu';

  @override
  String get map_pinLabel => 'Popis značky';

  @override
  String get map_label => 'Popis';

  @override
  String get map_labelUpdateHint =>
      'Ak použijete rovnaký štítok ako predtým, značka sa aktualizuje u príjemcov MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Bod záujmu';

  @override
  String get map_sendToContact => 'Poslať kontaktu';

  @override
  String get map_sendToChannel => 'Poslať do kanálu';

  @override
  String get map_noChannelsAvailable => 'Nie sú dostupné žiadne kanály.';

  @override
  String get map_publicLocationShare => 'Verejné zdieľanie polohy';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Chystáte sa zdieľať polohu v $channelLabel. Tento kanál je verejný a môže ho vidieť každý s PSK.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Pripojte sa k zariadeniu na zdieľanie značiek';

  @override
  String get map_filterNodes => 'Filtrovať uzly';

  @override
  String get map_nodeTypes => 'Typy uzlov';

  @override
  String get map_chatNodes => 'Chatové uzly';

  @override
  String get map_repeaters => 'Opakovače';

  @override
  String get map_otherNodes => 'Ostatné uzly';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Prekrývanie kľúčov opakovačov';

  @override
  String get map_keyPrefix => 'Prefix kľúča';

  @override
  String get map_filterByKeyPrefix => 'Filtrovať podľa prefixu kľúča';

  @override
  String get map_publicKeyPrefix => 'Prefix verejného kľúča';

  @override
  String get map_markers => 'Značky';

  @override
  String get map_showSharedMarkers => 'Zobraziť zdieľané značky';

  @override
  String get map_showGuessedLocations => 'Zobraziť odhadnuté polohy uzlov';

  @override
  String get map_clusterNodes => 'Zoskupiť blízke uzly';

  @override
  String get map_groupChip => 'Skupiny';

  @override
  String get map_clusterNodesSubtitle =>
      'Pri oddialenom priblížení zobrazte blízke uzly ako jeden očíslovaný kruh';

  @override
  String get map_showDiscoveryContacts => 'Zobraziť objavené kontakty';

  @override
  String get map_guessedLocation => 'Odhadnutá lokalita';

  @override
  String get map_lastSeenTime => 'Naposledy videný';

  @override
  String get map_sharedPin => 'Zdieľaná značka';

  @override
  String get map_sharedAt => 'Zdieľané';

  @override
  String get map_joinRoom => 'Pripojiť sa k miestnosti';

  @override
  String get map_manageRepeater => 'Spravovať opakovač';

  @override
  String get map_manageServer => 'Spravovať server';

  @override
  String get map_tapToAdd =>
      'Ťuknite na uzly alebo sem zadajte hash, aby ste ich pridali do trasy.';

  @override
  String get map_runTrace => 'Spustiť trasovanie cesty';

  @override
  String get map_runTraceWithReturnPath => 'Návrat späť po tej istej ceste.';

  @override
  String get map_removeLast => 'Odstrániť posledný';

  @override
  String get map_pathTraceCancelled => 'Trasovanie cesty bolo zrušené.';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'Trasa musí končiť cieľovým opakovačom.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Spustiť';

  @override
  String get map_wardriveStop => 'Zastaviť';

  @override
  String get map_wardriveZeroHopDiscovery => 'Zero-hop zisťovanie';

  @override
  String get map_wardriveDiscoverySent =>
      'Požiadavka wardrive zisťovania bola odoslaná.';

  @override
  String get map_wardriveUploadCancelled => 'Nahrávanie wardrive bolo zrušené.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive zisťovanie zlyhalo: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Požiadavky: $requests  Odpovede: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Posledná požiadavka: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'GPS telefónu: zatiaľ neaktualizované';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'GPS telefónu: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'GPS telefónu: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Zatiaľ žiadne odpovede zisťovania.';

  @override
  String get map_wardriveDataTooltip => 'Wardrive údaje';

  @override
  String get map_wardriveUploadData => 'Nahrať údaje';

  @override
  String get map_wardriveManageUploadSites => 'Spravovať nahrávacie stránky';

  @override
  String get map_wardriveAutoUpload => 'Automatické nahrávanie';

  @override
  String get map_wardriveReUpload => 'Nahrať znova';

  @override
  String get map_wardriveScreenWakelock => 'Nevypínať obrazovku';

  @override
  String get map_wardriveExport => 'Export';

  @override
  String get map_wardriveImport => 'Import';

  @override
  String get map_wardriveAutoDiscovery => 'Automatické zisťovanie';

  @override
  String get map_wardriveSecondsSuffix => 's';

  @override
  String get map_wardriveSamplesNoNew => 'Žiadne nové vzorky na nahranie';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Uložené vzorky: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Automatické zisťovanie: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Uloženie vzorky: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Bunky pokrytia: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Podrobnosť pokrytia';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Vyberte veľkosť blokov pokrytia (veľkosť = strana bloku):';

  @override
  String get map_wardriveCoverageRegional => 'Regionálne';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 km (presnosť 4)';

  @override
  String get map_wardriveCoverageCity => 'Úroveň mesta';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 km (presnosť 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Štvrť';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle => '~1,2 km (presnosť 6)';

  @override
  String get map_wardriveCoverageStreet => 'Úroveň ulice';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 m (presnosť 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Úroveň budovy';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 m (presnosť 8)';

  @override
  String get map_wardriveAutoUploadEnabled => 'Automatické nahrávanie zapnuté.';

  @override
  String get map_wardriveAutoUploadDisabled =>
      'Automatické nahrávanie vypnuté.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Žiadne wardrive vzorky na nahranie.';

  @override
  String get map_wardriveUploadingSamples => 'Nahrávanie vzoriek...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Nahrávanie na $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Dávka $current z $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Odosielanie $sent z $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Cieľ: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Čakanie na pripojenie';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Pripojenie nadviazané, nahrávanie';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Údaje nahrané, server spracúva';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Server spracoval údaje, odpoveď $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'Nahrávanie prekročilo čas; pre túto stránku označené ako odoslané';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Chyba servera $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Chyba nahrávania: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Nahrávanie wardrive zlyhalo: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Nahrávanie dokončené';

  @override
  String get map_wardriveUploadResults => 'Výsledky nahrávania';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return 'Nahrané vzorky: $count';
  }

  @override
  String get map_wardriveSelectUploadSites => 'Vyberte stránky na nahranie:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Nie sú nakonfigurované žiadne nahrávacie stránky';

  @override
  String get map_wardriveAddSite => 'Pridať stránku';

  @override
  String get map_wardriveUploadSitesUpdated =>
      'Nahrávacie stránky aktualizované.';

  @override
  String get map_wardriveAddUploadSite => 'Pridať nahrávaciu stránku';

  @override
  String get map_wardriveEditUploadSite => 'Upraviť nahrávaciu stránku';

  @override
  String get map_wardriveNameLabel => 'Názov';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Veľkosť dávky nahrávania';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Použite hodnotu od $min do $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess => 'Považovať timeout za úspech';

  @override
  String get map_wardriveNameRequired => 'Názov je povinný';

  @override
  String get map_wardriveNameExists => 'Názov už existuje';

  @override
  String get map_wardriveValidUrlRequired => 'Vyžaduje sa platná URL';

  @override
  String get map_wardriveDeleteSite => 'Odstrániť stránku';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return 'Odstrániť „$name“?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Žiadne wardrive vzorky na export.';

  @override
  String get map_wardriveExportShareText => 'wardrive vzorky meshcore-open';

  @override
  String get map_wardriveSamplesExported =>
      'Wardrive vzorky exportované ako JSON súbor.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Export wardrive zlyhal: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Importovať wardrive vzorky';

  @override
  String get map_wardriveImportHint => 'Sem vložte exportovaný wardrive JSON';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Neboli importované žiadne nové wardrive vzorky.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Importované wardrive vzorky: $count.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Import wardrive zlyhal: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear =>
      'Žiadne wardrive vzorky na vymazanie.';

  @override
  String get map_wardriveClearSamplesTitle => 'Vymazať wardrive vzorky?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Týmto sa z tohto zariadenia odstránia uložené vzorky ($count).';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive vzorky vymazané.';

  @override
  String get map_wardriveRepNoLocation => 'Opakovač neposkytol svoju polohu';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Pred ďalším pokusom o zisťovanie počkajte $seconds s';
  }

  @override
  String get map_wardriveFollowMe => 'Sledovať moju polohu';

  @override
  String get map_wardriveDeleteBlock => 'Odstrániť blok';

  @override
  String get map_wardriveInBackground => 'Spustiť na pozadí';

  @override
  String get map_wardriveContinuousGPS => 'Nepretržitá poloha GPS';

  @override
  String get map_wardriveShowRepeaterCoverage => 'Zobraziť bloky pokrytia';

  @override
  String get map_wardriveHideRepeaterCoverage => 'Skryť bloky pokrytia';

  @override
  String get mapCache_title => 'Offline vyrovnávacia pamäť máp';

  @override
  String get mapCache_selectAreaFirst =>
      'Najprv vyberte oblasť na uloženie do vyrovnávacej pamäte.';

  @override
  String get mapCache_noTilesToDownload =>
      'Žiadne dlaždice na stiahnutie pre túto oblasť';

  @override
  String get mapCache_downloadTilesTitle => 'Stiahnuť dlaždice';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Stiahnuť $count dlaždíc na offline použitie?';
  }

  @override
  String get mapCache_downloadAction => 'Stiahnuť';

  @override
  String mapCache_cachedTiles(int count) {
    return 'V cache uložených dlaždíc: $count';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'V cache uložených dlaždíc: $downloaded (neúspešných: $failed)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Vymazať offline uloženie';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Odstrániť všetky uložené mapové dlaždice?';

  @override
  String get mapCache_offlineCacheCleared =>
      'Offline vyrovnávacia pamäť bola vymazaná';

  @override
  String get mapCache_noAreaSelected => 'Neoznačila sa žiadna oblasť';

  @override
  String get mapCache_cacheArea => 'Oblasť ukladania do cache';

  @override
  String get mapCache_useCurrentView => 'Použiť aktuálne zobrazenie';

  @override
  String get mapCache_zoomRange => 'Rozsah zväčšenia';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Odhadnuté dlaždice: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Stiahnuté $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Stiahnuť dlaždice';

  @override
  String get mapCache_clearCacheButton => 'Vyprázdniť cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Neúspešné stiahnutia: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Dlaždice v cache';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Prehľad dlaždíc v cache';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Hromadné offline sťahovanie je pre $source vypnuté.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Hromadné offline sťahovanie pre $source je v tejto konfigurácii aplikácie vypnuté.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Zdroj: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Dlaždice v cache pre zdroj: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'V cache vo vybranej oblasti/priblížení: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Približná veľkosť cache: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'S $north, J $south, V $east, Z $west';
  }

  @override
  String get time_justNow => 'Práve teraz';

  @override
  String time_minutesAgo(int minutes) {
    return 'pred $minutes min';
  }

  @override
  String time_hoursAgo(int hours) {
    return 'pred $hours h';
  }

  @override
  String time_daysAgo(int days) {
    return 'pred $days d';
  }

  @override
  String get time_hour => 'hodina';

  @override
  String get time_hours => 'hod.';

  @override
  String get time_day => 'deň';

  @override
  String get time_days => 'dni';

  @override
  String get time_week => 'týždeň';

  @override
  String get time_weeks => 'týždne';

  @override
  String get time_month => 'mesiac';

  @override
  String get time_months => 'mesiace';

  @override
  String get time_minutes => 'min.';

  @override
  String get time_allTime => 'Celé obdobie';

  @override
  String get dialog_disconnect => 'Odpojiť';

  @override
  String get dialog_disconnectConfirm =>
      'Ste si istý/á, že sa chcete odpojiť od tohto zariadenia?';

  @override
  String get login_repeaterLogin => 'Prihlásenie do opakovača';

  @override
  String get login_roomLogin => 'Prihlásenie do miestnosti';

  @override
  String get login_password => 'Heslo';

  @override
  String get login_enterPassword => 'Zadajte heslo';

  @override
  String get login_showPassword => 'Zobraziť heslo';

  @override
  String get login_hidePassword => 'Skryť heslo';

  @override
  String get login_savePassword => 'Uložiť heslo';

  @override
  String get login_savePasswordSubtitle =>
      'Heslo bude bezpečne uložené na tomto zariadení.';

  @override
  String get login_repeaterDescription =>
      'Heslo správcu sprístupňuje nastavenia a CLI. Heslo hosťa (alebo prázdne pole) umožňuje iba zobrazenie stavu.';

  @override
  String get login_roomDescription =>
      'Zadajte heslo miestnosti pre prístup hosťa alebo správcu.';

  @override
  String get login_advanced => 'Pokročilé';

  @override
  String get login_routing => 'Smerovanie';

  @override
  String get login_routingMode => 'Režim smerovania';

  @override
  String get login_autoUseSavedPath => 'Auto (použiť uloženú cestu)';

  @override
  String get login_forceFloodMode => 'Vynútiť režim flood';

  @override
  String get login_managePaths => 'Spravovať Cesty';

  @override
  String get login_login => 'Prihlásiť sa';

  @override
  String login_attempt(int current, int max) {
    return 'Pokus $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Prihlásenie zlyhalo: $error';
  }

  @override
  String get login_failedMessage =>
      'Prihlásenie zlyhalo. Heslo je nesprávne alebo je opakovač nedostupný.';

  @override
  String get common_reload => 'Načítať';

  @override
  String get common_clearSearch => 'Zmazať vyhľadávanie';

  @override
  String get path_currentPathLabel => 'Aktuálna cesta';

  @override
  String get path_noRepeatersFound =>
      'Nenašli sa žiadne opakovače ani servery miestností.';

  @override
  String get repeater_management => 'Správa opakovača';

  @override
  String get room_management => 'Správa servera miestnosti';

  @override
  String get repeater_guest => 'Informácie o opakovači';

  @override
  String get room_guest => 'Informácie o serveri';

  @override
  String get repeater_managementTools => 'Nástroje na správu';

  @override
  String get repeater_guestTools => 'Nástroje pre hostí';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'HOSŤ';

  @override
  String get repeater_status => 'Stav';

  @override
  String get repeater_statusSubtitle =>
      'Zobraziť stav, štatistiky a susedov repeatera';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Zobraziť telemetriu senzorov a systémových štatistík';

  @override
  String get repeater_cli => 'CLI (Command Line Interface)';

  @override
  String get repeater_cliSubtitle => 'Pošlite príkazy opakovaču';

  @override
  String get repeater_neighbors => 'Susedia';

  @override
  String get repeater_neighborsSubtitle => 'Zobraziť zero-hop susedov.';

  @override
  String get repeater_settings => 'Nastavenia';

  @override
  String get repeater_settingsSubtitle => 'Konfigurujte parametre opakovača';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Synchronizácia hodín po prihlásení';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Po úspešnom prihlásení automaticky odoslať príkaz \"clock sync\"';

  @override
  String get repeater_statusTitle => 'Stav opakovača';

  @override
  String get repeater_routingMode => 'Režim smerovania';

  @override
  String get repeater_refresh => 'Obnoviť';

  @override
  String get repeater_statusRequestTimeout =>
      'Časový limit požiadavky na stav vypršal.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Chyba pri načítaní stavu: $error';
  }

  @override
  String get repeater_systemInformation => 'Informácie o systéme';

  @override
  String get repeater_battery => 'Batéria';

  @override
  String get repeater_clockAtLogin => 'Čas (pri prihlásení)';

  @override
  String get repeater_uptime => 'Doba prevádzky';

  @override
  String get repeater_queueLength => 'Dĺžka frontu';

  @override
  String get repeater_debugFlags => 'Ladiace príznaky';

  @override
  String get repeater_radioStatistics => 'Štatistiky rádia';

  @override
  String get repeater_lastRssi => 'Posledná RSSI';

  @override
  String get repeater_lastSnr => 'Posledný SNR';

  @override
  String get repeater_noiseFloor => 'Hladina šumu';

  @override
  String get repeater_txAirtime => 'Čas vysielania TX';

  @override
  String get repeater_rxAirtime => 'Čas príjmu RX';

  @override
  String get repeater_chanUtil => 'Využitie kanálu';

  @override
  String get repeater_packetStatistics => 'Štatistiky paketov';

  @override
  String get repeater_sent => 'Odoslané';

  @override
  String get repeater_received => 'Prijaté';

  @override
  String get repeater_duplicates => 'Duplikáty';

  @override
  String get repeater_packetErrors => 'Chyby paketov';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days d $hours h $minutes min $seconds s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Celkom: $total, Flood: $flood, Priame: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Celkom: $total, Flood: $flood, Priame: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Priame: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Celkom: $total';
  }

  @override
  String get repeater_settingsTitle => 'Nastavenia Opakovača';

  @override
  String get repeater_basicSettings => 'Základné nastavenia';

  @override
  String get repeater_repeaterName => 'Názov opakovača';

  @override
  String get repeater_repeaterNameHelper => 'Zobrazovaný názov tohto opakovača';

  @override
  String get repeater_adminPassword => 'Heslo administrátora';

  @override
  String get repeater_adminPasswordHelper => 'Heslo s plným prístupom';

  @override
  String get repeater_guestPassword => 'Heslo hosťa';

  @override
  String get repeater_guestPasswordHelper => 'Heslo s prístupom iba na čítanie';

  @override
  String get repeater_radioSettings => 'Nastavenia rádia';

  @override
  String get repeater_frequencyMhz => 'Frekvencia (MHz)';

  @override
  String get repeater_frequencyHelper => '300–2500 MHz';

  @override
  String get repeater_txPower => 'TX výkon';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Šírka pásma';

  @override
  String get repeater_spreadingFactor => 'Rozprestierací faktor';

  @override
  String get repeater_codingRate => 'Rýchlosť kódovania';

  @override
  String get repeater_locationSettings => 'Nastavenia polohy';

  @override
  String get repeater_latitude => 'Zemepisná šírka';

  @override
  String get repeater_latitudeHelper => 'Desatinné stupne (napr. 37.7749)';

  @override
  String get repeater_longitude => 'Zemepisná dĺžka';

  @override
  String get repeater_longitudeHelper => 'Desatinné stupne (napr. -122.4194)';

  @override
  String get repeater_features => 'Funkcie';

  @override
  String get repeater_packetForwarding => 'Preposielanie paketov';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Povoliť opakovaču preposielať pakety';

  @override
  String get repeater_guestAccess => 'Prístup pre hostí';

  @override
  String get repeater_guestAccessSubtitle =>
      'Umožniť prístup hosťa iba na čítanie.';

  @override
  String get repeater_privacyMode => 'Režim ochrany súkromia';

  @override
  String get repeater_privacyModeSubtitle => 'Skryť meno/polohu v advertoch';

  @override
  String get repeater_advertisementSettings => 'Nastavenia advertov';

  @override
  String get repeater_localAdvertInterval => 'Interval lokálnych advertov';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minút';
  }

  @override
  String get repeater_floodAdvertInterval => 'Interval flood advertov';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours hodín';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Interval šifrovaných advertov';

  @override
  String get repeater_dangerZone => 'Nebezpečná zóna';

  @override
  String get repeater_rebootRepeater => 'Reštartovať opakovač';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Reštartovať zariadenie opakovača';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Ste si istý, že chcete tento opakovač reštartovať?';

  @override
  String get repeater_regenerateIdentityKey => 'Pregenerovať kľúč identity';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Generovať nový pár verejných/privátnych kľúčov';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Toto vytvorí novú identitu pre opakovač. Pokračovať?';

  @override
  String get repeater_eraseFileSystem => 'Vymazať súborový systém';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formátovať súborový systém opakovača';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'VAROVANIE: Toto zmaže všetky dáta na opakovači. To sa nedá zrušiť!';

  @override
  String get repeater_eraseSerialOnly =>
      'Odstránenie je dostupné len cez sériové rozhranie.';

  @override
  String repeater_commandSent(String command) {
    return 'Príkaz odoslaný: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Chyba pri odoslaní príkazu: $error';
  }

  @override
  String get repeater_confirm => 'Potvrdiť';

  @override
  String get repeater_settingsSaved => 'Nastavenia boli uložené úspešne.';

  @override
  String get repeater_rxGain => 'Zvýšený zisk RX';

  @override
  String get repeater_rxGainHelper =>
      'Vyššia citlivosť, vyšší príkon (platí len pre modely SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Obnoviť zvýšený zisk RX';

  @override
  String get repeater_multiAcks => 'Viaceré ACK';

  @override
  String get repeater_multiAcksSubtitle =>
      'Potvrdzovať správy cez viacero trás pre lepšie doručenie';

  @override
  String get repeater_refreshMultiAcks => 'Obnoviť viaceré ACK';

  @override
  String get repeater_networkHealth => 'Zdravie siete';

  @override
  String get repeater_loopDetect => 'Detekcia slučiek';

  @override
  String get repeater_loopDetectHelper =>
      'Zahadzovať flood pakety, ktoré vyzerajú ako smerovacie slučky';

  @override
  String get repeater_loopDetectOff => 'Vypnuté';

  @override
  String get repeater_loopDetectMinimal => 'Minimálny';

  @override
  String get repeater_loopDetectModerate => 'Mierny';

  @override
  String get repeater_loopDetectStrict => 'Prísny';

  @override
  String get repeater_dutyCycle => 'Cyklus činnosti';

  @override
  String get repeater_dutyCycleHelper => 'Maximálne percento vysielacieho času';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informácie o operátorovi';

  @override
  String get repeater_ownerInfoHelper => 'Verejné metadáta tohto opakovača';

  @override
  String get repeater_refreshOwnerInfo => 'Obnoviť informácie o operátorovi';

  @override
  String get repeater_floodMax => 'Maximálny počet skokov pre flood';

  @override
  String get repeater_floodMaxHelper =>
      'Maximálny počet skokov, ktoré môže prejsť flood paket (0-64)';

  @override
  String get repeater_advancedSettings => 'Pokročilé';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Ladiace prvky pre skúsených operátorov';

  @override
  String get repeater_pathHashMode => 'Režim hashovania cesty';

  @override
  String get repeater_pathHashModeHelper =>
      'Veľkosť ID tohto opakovača v trasách oznámení, ktoré odosiela: 1 bajt (256 ID, až 64 skokov), 2 bajty (65 tisíc ID, až 32 skokov), 3 bajty (16 miliónov ID, až 21 skokov). Neovplyvňuje preposielanie: opakovače s v1.14 alebo novšou preposielajú všetky veľkosti, ale starší firmvér zahadzuje pakety s 2- alebo 3-bajtovými ID.';

  @override
  String get repeater_keySettings => 'Zmena kľúčov uzla';

  @override
  String get repeater_keySettingsSubtitle =>
      'Zmeniť pár verejného a súkromného kľúča';

  @override
  String get repeater_prvKey => 'Súkromný kľúč';

  @override
  String get repeater_prvKeyHelper =>
      'Nový súkromný kľúč — hexadecimálny reťazec so 128 znakmi.';

  @override
  String get repeater_generatePrvKey => 'Vygenerovať náhodný pár kľúčov';

  @override
  String get repeater_stopGeneratingPrvKey => 'Prerušiť hľadanie páru kľúčov';

  @override
  String get repeater_pubKey => 'Verejný kľúč';

  @override
  String get repeater_pubKeyHelper =>
      'Toto je verejný kľúč zodpovedajúci vygenerovanému súkromnému kľúču. Nedá sa nastaviť priamo.';

  @override
  String get repeater_pubKeyPrefix => 'Požadovaná predpona';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Hľadanie verejného kľúča, ktorý začína týmito hexadecimálnymi znakmi. Očakávaný počet pokusov: $tries.';
  }

  @override
  String get repeater_txDelay => 'Oneskorenie TX pre flood';

  @override
  String get repeater_txDelayHelper =>
      'Interval opätovného vysielania pre flood prevádzku ako násobok vysielacieho času paketu (0-2, predvolene 0,5). Vyššia hodnota znamená menej kolízií, ale pomalšie doručovanie.';

  @override
  String get repeater_directTxDelay => 'Priame oneskorenie TX';

  @override
  String get repeater_directTxDelayHelper =>
      'Interval opätovného vysielania pre priamu (nie flood) prevádzku ako násobok vysielacieho času paketu (0-2, predvolene 0,3).';

  @override
  String get repeater_intThresh => 'Prah rušenia';

  @override
  String get repeater_intThreshHelper =>
      'Hranica je nastavená tak, aby odfiltrovala šum nad touto úrovňou. Hodnota 0 znamená, že sa nebude nič odfiltrovať – nastavte ju len v prípade, že zaznamenáte chyby pri prijímaní signálu v šumnej frekvencii.';

  @override
  String get repeater_agcResetInterval => 'Interval reštartu AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Ako často resetovať automatické riadenie zosilnenia rádia, aby sa zotavilo zo zaseknutého stavu. V sekundách, zaokrúhlené nadol na násobok 4. Hodnota 0 vypne pravidelné resety.';

  @override
  String get repeater_actionsTitle => 'Akcie';

  @override
  String get repeater_sendAdvert => 'Odoslať flood advert';

  @override
  String get repeater_sendAdvertSubtitle => 'Rozoslať flood advert cez sieť';

  @override
  String get repeater_sendAdvertZeroHop => 'Odoslať zero-hop advert';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Rozoslať advert na jeden skok (bez preposielania)';

  @override
  String get repeater_clockSync => 'Synchronizujte hodiny teraz';

  @override
  String get repeater_clockSyncSubtitle =>
      'Odoslať čas vášho telefónu do opakovača';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action prebehlo úspešne';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action zlyhalo: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Nastavenia uložené – reštartujte opakovač, aby sa nastavenia aplikovali.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Niektoré nastavenia neúspešné: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Chyba pri ukladaní nastavení: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Obnoviť základné nastavenia';

  @override
  String get repeater_refreshRadioSettings => 'Obnoviť nastavenia rádia';

  @override
  String get repeater_refreshTxPower => 'Obnoviť výkon TX';

  @override
  String get repeater_refreshPacketForwarding =>
      'Obnoviť preposielanie paketov';

  @override
  String get repeater_refreshGuestAccess => 'Obnoviť prístup hosťa';

  @override
  String get repeater_refreshPrivacyMode => 'Obnoviť režim ochrany súkromia';

  @override
  String get repeater_refreshAll => 'Obnoviť všetko';

  @override
  String get repeater_settingsNotLoaded =>
      'Nastavenia zatiaľ neboli načítané z tohto opakovača.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Niektoré nastavenia sa nepodarilo načítať. Na opakovanie použite tlačidlá obnovenia.';

  @override
  String repeater_refreshed(String label) {
    return '$label sa znova načítalo';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Chyba pri obnovení $label';
  }

  @override
  String get repeater_cliTitle => 'CLI opakovača';

  @override
  String get repeater_debugNextCommand => 'Ladiť nasledujúci príkaz';

  @override
  String get repeater_commandHelp => 'Pomoc';

  @override
  String get repeater_clearHistory => 'Vymazať históriu';

  @override
  String get repeater_noCommandsSent =>
      'Zatiaľ neboli odoslané žiadne príkazy.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Zadajte príkaz nižšie alebo použite rýchle príkazy';

  @override
  String get repeater_enterCommandHint => 'Zadajte príkaz...';

  @override
  String get repeater_previousCommand => 'Predchádzajúci príkaz';

  @override
  String get repeater_nextCommand => 'Nasledujúci príkaz';

  @override
  String get repeater_enterCommandFirst => 'Zadajte najprv príkaz';

  @override
  String get repeater_cliCommandFrameTitle => 'Rámec príkazu CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Chyba: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Zistiť meno';

  @override
  String get repeater_cliQuickGetRadio => 'Zistiť rádio';

  @override
  String get repeater_cliQuickGetTx => 'Zistiť TX';

  @override
  String get repeater_cliQuickNeighbors => 'Susedia';

  @override
  String get repeater_cliQuickVersion => 'Verzia';

  @override
  String get repeater_cliQuickAdvertise => 'Odoslať advert';

  @override
  String get repeater_cliQuickClock => 'Hodiny';

  @override
  String get repeater_cliQuickClockSync => 'Synchronizácia hodín';

  @override
  String get repeater_cliQuickDiscovery => 'Objaviť susedov';

  @override
  String get repeater_cliHelpAdvert => 'Odošle paket advertu.';

  @override
  String get repeater_cliHelpReboot =>
      'Reštartuje zariadenie. (pozor, môže dôjsť k \'Timeoutu\', čo je normálne)';

  @override
  String get repeater_cliHelpClock =>
      'Zobrazuje aktuálny čas podľa hodiniek zariadenia.';

  @override
  String get repeater_cliHelpPassword =>
      'Nastaví nový administrátorský prístupový údaj pre zariadenie.';

  @override
  String get repeater_cliHelpVersion =>
      'Zobrazuje verziu zariadenia a dátum zostavenia firmvéru.';

  @override
  String get repeater_cliHelpClearStats =>
      'Resetuje rôzne štatistické počítadlá na nulu.';

  @override
  String get repeater_cliHelpSetAf =>
      'Nastavuje faktor vysielacieho času (air-time-factor).';

  @override
  String get repeater_cliHelpSetTx =>
      'Nastaví vysielací výkon LoRa v dBm. (na použitie je potrebný reštart)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Zapína alebo vypína rolu opakovača pre tento uzol.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Server miestnosti) Ak je \'on\', bude povolené prihlásenie s prázdnym heslom, ale nebude možné posielať príspevky do miestnosti. (iba čítanie)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Nastavuje maximálny počet skokov prichádzajúceho flood paketu (ak je >= max, paket sa nepreposiela)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Nastavuje prah rušenia (v dB). Predvolená hodnota je 14. Nastavením na 0 sa vypne detekcia rušenia kanála.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Nastavuje interval resetovania automatického riadenia zosilnenia (AGC). Nastavením na 0 sa funkcia vypne.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Povolí alebo zakáže funkciu \"dvojité ACK\".';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Nastavuje interval časovača v minútach na odoslanie lokálneho (zero-hop) advertu. Nastavením na 0 sa funkcia vypne.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Nastavuje interval časovača v hodinách na odoslanie flood advertu. Nastavením na 0 sa funkcia vypne.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Nastavuje/aktualizuje heslo hosťa. (pri opakovačoch môžu hostia po prihlásení posielať požiadavku \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Nastaví meno v adverte.';

  @override
  String get repeater_cliHelpSetLat =>
      'Nastaví geografickú šírku pre mapu v adverte. (desatinné stupne)';

  @override
  String get repeater_cliHelpSetLon =>
      'Nastavuje geografickú dĺžku pre mapu v adverte. (desatinné stupne)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Nastavuje úplne nové parametre rádia a uloží ich do preferencií. Na použitie je potrebný príkaz \"reboot\".';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Nastavuje (experimentálny) základ (pre účinok musí byť > 1) na mierne oneskorenie prijatých paketov podľa sily/skóre signálu. Nastavením na 0 sa funkcia vypne.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Nastavuje faktor, ktorým sa násobí vysielací čas paketu v režime flood, spolu s náhodným systémom slotov, na oneskorenie jeho preposlania. (na zníženie pravdepodobnosti kolízií)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Podobne ako txdelay, ale pre aplikáciu náhodného oneskorenia pri preposlaní paketov v režime priameho prenosu.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Zapnúť/vypnúť most.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Nastaviť odklad pred retransmisiou paketov.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Zvoľte, či bude most opätovne vysielať prijaté alebo odoslané pakety.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Nastaviť prenosovú rýchlosť (baudrate) sériovej linky pre mosty RS232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Nastaviť tajný kľúč mosta pre mosty ESP-NOW.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Nastavuje vlastný faktor na úpravu nahláseného napätia batérie (podporované len na vybraných doskách).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Nastaví dočasné rádiové parametre pre zadaný počet minút, po skončení sa vráti k pôvodným rádiovým parametrom. (NEukladá sa do preferencií).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Upraví ACL. Odstráni zodpovedajúci záznam (podľa prefixu pubkey), ak je \"permissions\" rovné nule. Pridá nový záznam, ak má pubkey-hex plnú dĺžku a v ACL sa zatiaľ nenachádza. Aktualizuje záznam so zodpovedajúcim prefixom pubkey. Bity oprávnení sa líšia podľa roly firmvéru, ale dolné 2 bity sú: 0 (Hosť), 1 (Iba čítanie), 2 (Čítanie a zápis), 3 (Správca)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Zistí typ mosta: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Spustí zaznamenávanie paketov do súborového systému.';

  @override
  String get repeater_cliHelpLogStop =>
      'Zastaví zaznamenávanie paketov do súborového systému.';

  @override
  String get repeater_cliHelpLogErase =>
      'Vymaže záznamy paketov zo súborového systému.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Zobrazuje zoznam iných opakovačov počutých cez zero-hop adverty. Každý riadok je id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Odstráni prvú zhodujúcu položku (podľa prefixu pubkey (hex)) zo zoznamu susedov.';

  @override
  String get repeater_cliHelpRegion =>
      '(len cez sériový port) Zobrazuje všetky definované regióny a aktuálne povolenia pre flood.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'POZNÁMKA: toto je špeciálne viacpríkazové volanie. Každý nasledujúci príkaz je názov regiónu (odsadený medzerami na vyznačenie nadradenej hierarchie, minimálne jednou medzerou). Ukončí sa odoslaním prázdneho riadka/príkazu.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Hľadá región s danou predponou názvu (alebo \"*\" pre globálny rozsah). Odpovedá \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Pridá alebo aktualizuje definíciu regiónu s daným menom.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Odstráni definíciu oblasti s daným názvom. (musí presne zodpovedať a nesmie mať podoblasti)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Nastavuje povolenie \'F\'lood pre zadanú oblasť. (\'*\' pre globálny/starší rozsah)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Odstráni povolenie \'F\'lood pre zadanú oblasť. (UPOZORNENIE: v tejto fáze sa NEODPORÚČA používať to na globálnom/staršom rozsahu!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Odpovedá s aktuálnou \'domovskou\' oblasťou. (Zatiaľ sa nikde nepoužíva, vyhradené do budúcnosti)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Nastaví \'domovskú\' oblasť.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Uloží zoznam/mapu regiónov do úložiska.';

  @override
  String get repeater_cliHelpGps =>
      'Zobrazuje stav GPS. Ak je GPS vypnutý, odpovedá len \"off\", ak je zapnutý, odpovedá s \"on\", stavom, fixom a počtom satelitov.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Prepínač stavu GPS napájania.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synchronizuje čas uzla s GPS hodinami.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Nastaví polohu uzla na GPS súradnice a uloží preferencie.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Zobrazuje konfiguráciu polohy v advertoch uzla:\n- none: nezahŕňať polohu do advertov\n- share: zdieľať GPS polohu (zo SensorManager)\n- prefs: uvádzať v advertoch polohu uloženú v nastaveniach';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Nastavuje konfiguráciu polohy v advertoch.';

  @override
  String get repeater_commandsListTitle => 'Zoznam príkazov';

  @override
  String get repeater_commandsListNote =>
      'Poznámka: pre rôzne príkazy \"set ...\" existuje aj príkaz \"get ...\".';

  @override
  String get repeater_general => 'Všeobecné';

  @override
  String get repeater_settingsCategory => 'Nastavenia';

  @override
  String get repeater_bridge => 'Most';

  @override
  String get repeater_logging => 'Záznamy';

  @override
  String get repeater_neighborsRepeaterOnly => 'Susedia (iba opakovač)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Správa regiónov (iba opakovač)';

  @override
  String get repeater_regionNote =>
      'Na správu definícií regiónov a oprávnení boli zavedené príkazy pre regióny.';

  @override
  String get repeater_gpsManagement => 'Správa GPS';

  @override
  String get repeater_gpsNote =>
      'Na správu nastavení súvisiacich s polohou bol zavedený príkaz gps.';

  @override
  String get repeater_getCategory => 'Zistiť hodnoty';

  @override
  String get repeater_powerMgmt => 'Správa energie';

  @override
  String get repeater_sensors => 'Senzory';

  @override
  String get repeater_cliHelpPowerOff =>
      'Vypína zariadenie. (neočakáva sa žiadna odpoveď)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Resetuje hodiny na známu epochu a reštartuje zariadenie.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Odošle zero-hop advert (len priamym susedom).';

  @override
  String get repeater_cliHelpStartOta =>
      'Spustí aktualizáciu firmvéru prostredníctvom diaľkového prenosu na podporovaných doskách.';

  @override
  String get repeater_cliHelpTime =>
      'Nastaví hodiny zariadenia na zadaný počet sekúnd od epochy Unix. Hodiny sa nedajú posunúť dozadu.';

  @override
  String get repeater_cliHelpBoard =>
      'Zobrazuje informácie o výrobcovi dosky / identifikátor hardvéru.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Odosiela požiadavku na nájdenie susedných uzlov. (Len pre opakovače)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Ukazuje, či je režim úspory energie zapnutý alebo vypnutý.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Zapína alebo vypína režim úspory energie (ak je podporovaný).';

  @override
  String get repeater_cliHelpErase =>
      '(Len cez sériový port) Formátuje súborový systém zariadenia. Vymaže všetky nastavenia a kontakty.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Nastavuje maximálny povolený pracovný cyklus vysielania v percentách (1-100). Interne upravuje faktor vysielacieho času.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Nahradí súkromný kľúč identity zariadenia. Na použitie je potrebný reštart. Vygeneruje nový verejný kľúč.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(iba pre SX126x) Zapína zvýšený zisk prijímania pre zlepšenie citlivosti pri vyššom príkone.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Nastaví reťazec s kontaktnými údajmi vlastníka, ktorý sa zahŕňa do advertov. Používajte \'|\' pre nové riadky.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Nastavuje režim hashovania cesty: koľko bajtov z hashu každého skoku sa zapíše do cesty flood paketov, ktoré tento uzol odosiela. 0 = 1 bajt, 1 = 2 bajty, 2 = 3 bajty.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Nastavuje citlivosť detekcie smerovacích slučiek: off, minimal, moderate alebo strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Len cez sériový port) Rýchlo nastaví iba frekvenciu. Je potrebný reštart. Pre úplné parametre rádia radšej použite \"set radio\".';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Používa sa len pre ESPNow most) Nastavuje WiFi kanál (1-14), ktorý používa most.';

  @override
  String get repeater_cliHelpGetName => 'Zobrazuje zadané meno uzla.';

  @override
  String get repeater_cliHelpGetRole =>
      'Ukazuje funkciu firmvéru (opakovač, server pre miestnosť atď.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Zobrazuje verejný kľúč zariadenia.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Len cez sériový port) Zobrazuje súkromný kľúč zariadenia. Zaobchádzajte s ním ako s tajomstvom.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Ukazuje, či je funkcia preposielania paketov (rola opakovača) zapnutá alebo vypnutá.';

  @override
  String get repeater_cliHelpGetTx =>
      'Zobrazuje aktuálnu výkonovú hodnotu TX v dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Zobrazuje nakonfigurovanú frekvenciu v MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Zobrazuje všetky parametre rádiového signálu: frekvencia, šírka pásma, faktor rozširovania, rýchlosť kódovania.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(iba pre SX126x) Zobrazuje stav zosilnenia prijímača RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Zobrazuje aktuálny koeficient času vysielania.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Zobrazuje aktuálny povolený pracovný cyklus v percentách.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Zobrazuje prah rušenia kanála v dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Zobrazuje interval reštartovania AGC v sekundách.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Ukazuje, či je režim dvojitého ACK zapnutý (1) alebo vypnutý (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Ukazuje, či je povolená len čítacia funkcia pre hostí.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Zobrazuje interval lokálnych advertov v minútach.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Zobrazuje interval flood advertov v hodinách.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Zobrazuje nastavené heslo pre hosťa.';

  @override
  String get repeater_cliHelpGetLat => 'Zobrazuje nastavenú šírku.';

  @override
  String get repeater_cliHelpGetLon => 'Zobrazuje nastavenú dĺžku.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Zobrazuje základnú hodnotu rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Zobrazuje faktor txdelay pre režim flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Zobrazuje faktor txdelay pre priamy režim.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Zobrazuje maximálny počet skokov pre flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Zobrazuje reťazec s kontaktnými údajmi vlastníka.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Zobrazuje režim hashovania cesty (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Ukazuje citlivosť na detekciu slučiek.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Len cez sériový port) Zobrazuje prístupové pravidlá na opakovači.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Ukazuje, či je most povolený.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Zobrazuje oneskorenie mosta v ms.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Ukazuje, či most zaznamenáva pakety RX alebo TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(iba pre rozhranie RS232) Zobrazuje rýchlosť prenosu dát na rozhraní RS232.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Používa sa len pre ESPNow) Zobrazuje WiFi kanál mosta.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Používa sa len pre ESPNow most) Zobrazuje spoločný tajný kľúč mosta.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(iba pre NRF52) Zobrazuje verziu bootloaderu.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Zobrazuje násobič ADC (škálovanie napätia batérie).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Hlási, či doska podporuje správu napájania.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Ukazuje aktuálny zdroj napájania: externý alebo batéria.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Zobrazuje najaktuálnejšie dôvody pre reštart a vypnutie.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Zobrazuje napätie batérie pri spustení systému v milivoltoch (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Načíta vlastné nastavenie senzora podľa kľúča.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Vytvára vlastné nastavenie pre senzor.';

  @override
  String get repeater_cliHelpSensorList =>
      'Zobrazí všetky vlastné nastavenia senzorov po stránkach od voliteľného počiatočného indexu.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Zobrazuje aktuálny predvolený rozsah regiónu.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Nastavuje predvolený rozsah regiónu. Na vymazanie použite \"<null>\".';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Zoznam regiónov, ktoré povoľujú flood prevádzku.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Zoznam regiónov, ktoré zakazujú flood prevádzku.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Len cez sériový port) Zobrazuje štatistiky na úrovni paketov.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Len cez sériový port) Zobrazuje štatistiky rádia.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Len cez sériový port) Zobrazuje štatistiky jadra firmvéru.';

  @override
  String get telemetry_receivedData => 'Prijaté telemetrické dáta';

  @override
  String get telemetry_requestTimeout =>
      'Časový limit požiadavky na telemetriu vypršal.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Chyba pri načítaní telemetrie: $error';
  }

  @override
  String get telemetry_noData => 'Nie sú dostupné žiadne údaje z telemetrie.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanál $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batéria';

  @override
  String get telemetry_voltageLabel => 'Napätie';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU teplota';

  @override
  String get telemetry_temperatureLabel => 'Teplota';

  @override
  String get telemetry_currentLabel => 'Prúd';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / ${volts}V';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '${volts}V';
  }

  @override
  String telemetry_currentValue(String amps) {
    return '${amps}A';
  }

  @override
  String telemetry_temperatureValue(String celsius, String fahrenheit) {
    return '$celsius°C / $fahrenheit°F';
  }

  @override
  String get telemetry_digitalInputLabel => 'Digitálny vstup';

  @override
  String get telemetry_digitalOutputLabel => 'Digitálny výstup';

  @override
  String get telemetry_analogInputLabel => 'Analógový vstup';

  @override
  String get telemetry_analogOutputLabel => 'Analógový výstup';

  @override
  String get telemetry_genericLabel => 'Všeobecný senzor';

  @override
  String get telemetry_luminosityLabel => 'Osvetlenie';

  @override
  String get telemetry_presenceLabel => 'Prítomnosť';

  @override
  String get telemetry_humidityLabel => 'Vlhkosť';

  @override
  String get telemetry_accelerometerLabel => 'Akcelerometer';

  @override
  String get telemetry_pressureLabel => 'Tlak';

  @override
  String get telemetry_altitudeLabel => 'Nadmorská výška';

  @override
  String get telemetry_frequencyLabel => 'Frekvencia';

  @override
  String get telemetry_percentageLabel => 'Percento';

  @override
  String get telemetry_concentrationLabel => 'Koncentrácia';

  @override
  String get telemetry_powerLabel => 'Výkon';

  @override
  String get telemetry_calculatedPowerLabel => 'Vypočítaný výkon (U × I)';

  @override
  String get telemetry_distanceLabel => 'Vzdialenosť';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Smer';

  @override
  String get telemetry_timeLabel => 'Čas';

  @override
  String get telemetry_gyrometerLabel => 'Gyroskop';

  @override
  String get telemetry_colourLabel => 'Farba';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Prepínač';

  @override
  String get telemetry_polylineLabel => 'Lomená čiara';

  @override
  String telemetry_altitudeValue(String meters) {
    return '$meters m';
  }

  @override
  String telemetry_frequencyValue(String hertz) {
    return '$hertz Hz';
  }

  @override
  String get settings_modSettingsPressureUnits => 'Pressure units';

  @override
  String get telemetry_pressureUnitHpa => 'hPa';

  @override
  String get telemetry_pressureUnitMmHg => 'mmHg';

  @override
  String get telemetry_pressureUnitCombined => 'Combined';

  @override
  String telemetry_pressureMmHgValue(String mmHg) {
    return '$mmHg mmHg';
  }

  @override
  String telemetry_pressureCombinedValue(String mmHg, String hpa) {
    return '$mmHg mmHg ($hpa hPa)';
  }

  @override
  String telemetry_pressureValue(String hpa) {
    return '$hpa hPa';
  }

  @override
  String telemetry_luminosityValue(String lux) {
    return '$lux lx';
  }

  @override
  String telemetry_powerValue(String watts) {
    return '$watts W';
  }

  @override
  String telemetry_distanceValue(String meters) {
    return '$meters m';
  }

  @override
  String telemetry_energyValue(String kilowattHours) {
    return '$kilowattHours kWh';
  }

  @override
  String telemetry_directionValue(String degrees) {
    return '$degrees°';
  }

  @override
  String telemetry_concentrationValue(String ppm) {
    return '$ppm ppm';
  }

  @override
  String telemetry_percentageValue(String percent) {
    return '$percent%';
  }

  @override
  String telemetry_analogValue(String value) {
    return '$value';
  }

  @override
  String get telemetry_autoFetchQuantity => 'Počet požiadaviek';

  @override
  String get telemetry_error => 'Nepodarilo sa získať údaje';

  @override
  String get neighbors_receivedData => 'Prijaté údaje o susedoch';

  @override
  String get neighbors_requestTimedOut =>
      'Časový limit požiadavky na susedov vypršal.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Chyba pri načítaní susedov: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Susedia opakovača';

  @override
  String get neighbors_noData =>
      'Nie je dostupná žiadna informácia o susedoch.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Neznámy $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Počuté: pred $time';
  }

  @override
  String get channelPath_title => 'Cesta paketu';

  @override
  String get channelPath_viewMap => 'Zobraziť mapu';

  @override
  String get channelPath_otherObservedPaths => 'Ostatné pozorované cesty';

  @override
  String get channelPath_repeaterHops => 'Skoky cez opakovače';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Zvýšený časový limit sledovania trasy (10 s × skoky)';

  @override
  String get channelPath_noHopDetails =>
      'Podrobnosti o skokoch nie sú pre tento paket poskytnuté.';

  @override
  String get channelPath_messageDetails => 'Podrobnosti o správe';

  @override
  String get channelPath_senderLabel => 'Odosielateľ';

  @override
  String get channelPath_timeLabel => 'Čas prijatia/vytvorenia';

  @override
  String get channelPath_repeatsLabel => 'Opakovania';

  @override
  String channelPath_pathLabel(int index) {
    return 'Cesta $index';
  }

  @override
  String get channelPath_observedLabel => 'Pozorované';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Pozorovaná cesta $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Žiadne údaje o polohe';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Neznáme';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Priamo';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 z $total skokov';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed z $total skokov';
  }

  @override
  String get channelPath_mapTitle => 'Mapa Trasy';

  @override
  String get channelPath_noRepeaterLocations =>
      'Pre túto cestu nie sú dostupné žiadne polohy opakovačov.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Cesta $index (Hlavná)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Cesta';

  @override
  String get channelPath_observedPathHeader => 'Pozorovaná cesta';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Pre tento paket nie sú dostupné údaje o skokoch.';

  @override
  String get channelPath_unknownRepeater => 'Neznámy opakovač';

  @override
  String get channelPath_outgoingSentByRadioAt => 'Čakanie na prenos rádiom, s';

  @override
  String get community_title => 'Komunita';

  @override
  String get community_create => 'Vytvoriť komunitu';

  @override
  String get community_createDesc =>
      'Vytvorte novú komunitu a zdieľajte cez QR kód.';

  @override
  String get community_join => 'Pripojiť sa';

  @override
  String get community_joinTitle => 'Pripojiť sa k spoločenstvu';

  @override
  String community_joinConfirmation(String name) {
    return 'Chcete sa pripojiť ku komunite \"$name\"?';
  }

  @override
  String get community_scanQr => 'Naskenovať QR kód komunity';

  @override
  String get community_scanInstructions =>
      'Namierte kameru na QR kód komunity.';

  @override
  String get community_showQr => 'Zobraziť QR kód';

  @override
  String get community_publicChannel => 'Verejný kanál komunity';

  @override
  String get community_hashtagChannel => 'Komunitný Hashtag';

  @override
  String get community_name => 'Názov komunity';

  @override
  String get community_enterName => 'Zadajte názov komunity';

  @override
  String community_created(String name) {
    return 'Komunita \"$name\" vytvorená';
  }

  @override
  String community_joined(String name) {
    return 'Pripojili ste sa ku komunite \"$name\"';
  }

  @override
  String get community_qrTitle => 'Zdieľať komunitu';

  @override
  String community_qrInstructions(String name) {
    return 'Naskenujte tento QR kód a pripojte sa ku komunite \"$name\".';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Hashtagové kanály komunity sú prístupné len členom komunity';

  @override
  String get community_invalidQrCode => 'Neplatný QR kód komunity.';

  @override
  String get community_alreadyMember => 'Už ste členom.';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Vy ste už členom \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Pridať verejný kanál komunity';

  @override
  String get community_addPublicChannelHint =>
      'Automaticky pridá verejný kanál pre túto komunitu.';

  @override
  String get community_noCommunities =>
      'Zatiaľ ste sa nepripojili k žiadnej komunite';

  @override
  String get community_scanOrCreate =>
      'Naskenujte QR kód alebo vytvorte komunitu a začnite.';

  @override
  String get community_manageCommunities => 'Spravovať komunity';

  @override
  String get community_delete => 'Opustiť komunitu';

  @override
  String community_deleteConfirm(String name) {
    return 'Opustiť \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Tým sa tiež vymaže $count kanál/kanálov a ich správy.';
  }

  @override
  String community_deleted(String name) {
    return 'Opustili ste komunitu \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Znovu vygenerovať tajný kľúč';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Znovu vygenerovať tajný kľúč pre \"$name\"? Všetci členovia budú musieť naskenovať nový QR kód, aby mohli pokračovať v komunikácii.';
  }

  @override
  String get community_regenerate => 'Znovu vygenerovať';

  @override
  String community_secretRegenerated(String name) {
    return 'Tajný kľúč pre \"$name\" bol znovu vygenerovaný';
  }

  @override
  String get community_updateSecret => 'Aktualizovať tajný kľúč';

  @override
  String community_secretUpdated(String name) {
    return 'Tajný kľúč pre \"$name\" bol aktualizovaný';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Naskenujte nový QR kód na aktualizáciu tajného kľúča pre \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Pridať komunitný hashtag';

  @override
  String get community_addHashtagChannelDesc =>
      'Pridajte hashtagový kanál pre túto komunitu.';

  @override
  String get community_selectCommunity => 'Vyberte komunitu';

  @override
  String get community_regularHashtag => 'Zvyčajný hashtag';

  @override
  String get community_regularHashtagDesc =>
      'Verejný hashtag (pripojiť sa môže ktokoľvek)';

  @override
  String get community_communityHashtag => 'Komunitný Hashtag';

  @override
  String get community_communityHashtagDesc => 'Súkromný pre členov komunity';

  @override
  String community_forCommunity(String name) {
    return 'Pre $name';
  }

  @override
  String get listFilter_tooltip => 'Filtrovať a triediť';

  @override
  String get listFilter_sortBy => 'Triediť podľa';

  @override
  String get listFilter_latestMessages => 'Posledné správy';

  @override
  String get listFilter_heardRecently => 'Nedávno počuté';

  @override
  String get listFilter_az => 'Od A po Z';

  @override
  String get listFilter_filters => 'Filtre';

  @override
  String get listFilter_all => 'Všetko';

  @override
  String get listFilter_favorites => 'Obľúbené';

  @override
  String get listFilter_addToFavorites => 'Pridať do obľúbených';

  @override
  String get listFilter_removeFromFavorites => 'Odstrániť z obľúbených';

  @override
  String get listFilter_removeFromWardrive => 'Ignorovať vo Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Zohľadňovať vo Wardrive';

  @override
  String get listFilter_users => 'Používatelia';

  @override
  String get listFilter_repeaters => 'Opakovače';

  @override
  String get listFilter_roomServers => 'Servery miestností';

  @override
  String get listFilter_unreadOnly => 'Len neprečítané';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Nová skupina';

  @override
  String get pathTrace_you => 'Vy';

  @override
  String get pathTrace_failed => 'Sledovanie cesty zlyhalo.';

  @override
  String get pathTrace_notAvailable => 'Trasovanie cesty nie je k dispozícii.';

  @override
  String get pathTrace_refreshTooltip => 'Obnoviť trasovanie cesty.';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Skok potvrdený, echo nebolo počuť priamo';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Jednému alebo viacerým skokom chýba poloha!';

  @override
  String get pathTrace_clearTooltip => 'Zmazať cestu';

  @override
  String get losSelectStartEnd => 'Vyberte počiatočný a koncový uzol pre LOS.';

  @override
  String losRunFailed(String error) {
    return 'Kontrola priamej viditeľnosti zlyhala: $error';
  }

  @override
  String get losClearAllPoints => 'Vymazať všetky body';

  @override
  String get losRunToViewElevationProfile =>
      'Ak chcete zobraziť výškový profil, spustite LOS';

  @override
  String get losMenuTitle => 'Menu LOS';

  @override
  String get losMenuSubtitle =>
      'Klepnutím na uzly alebo dlhým stlačením mapy získate vlastné body';

  @override
  String get losShowDisplayNodes => 'Zobraziť uzly zobrazenia';

  @override
  String get losCustomPoints => 'Vlastné body';

  @override
  String losCustomPointLabel(int index) {
    return 'Vlastný $index';
  }

  @override
  String get losPointA => 'Bod A';

  @override
  String get losPointB => 'Bod B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Anténa A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Anténa B: $value $unit';
  }

  @override
  String get losRun => 'Spustite LOS';

  @override
  String get losNoElevationData => 'Žiadne údaje o nadmorskej výške';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, voľná LOS, min. vôľa $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, zablokované o $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: kontrolujem...';

  @override
  String get losStatusNoData => 'LOS: žiadne údaje';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total voľné, $blocked blokované, $unknown neznáme';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Údaje o nadmorskej výške nie sú k dispozícii pre jednu alebo viacero vzoriek.';

  @override
  String get losErrorInvalidInput =>
      'Neplatné body/údaje o nadmorskej výške pre výpočet LOS.';

  @override
  String get losRenameCustomPoint => 'Premenovať vlastný bod';

  @override
  String get losPointName => 'Názov bodu';

  @override
  String get losShowPanelTooltip => 'Zobraziť panel LOS';

  @override
  String get losHidePanelTooltip => 'Skryť panel LOS';

  @override
  String get losElevationAttribution =>
      'Údaje o nadmorskej výške: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Rádiový horizont';

  @override
  String get losLegendLosBeam => 'Priama viditeľnosť';

  @override
  String get losLegendTerrain => 'Terén';

  @override
  String get losBlockedSpotsTitle => 'Zablokované miesta';

  @override
  String get losBlockedSpotsHint =>
      'Kliknite na zablokované miesto, aby ste ho zvýraznili na mape.';

  @override
  String losBlockedSpotChip(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit • $obstruction $heightUnit';
  }

  @override
  String get losSelectedObstructionTitle => 'Vybraná prekážka';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Blokované prekážkou $obstruction $heightUnit, $distanceFromA od A a $distanceFromB od B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frekvencia';

  @override
  String get losFrequencyInfoTooltip => 'Zobraziť podrobnosti výpočtu';

  @override
  String get losFrequencyDialogTitle => 'Výpočet rádiového horizontu';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Počnúc od k=$baselineK pri $baselineFreq MHz výpočet upraví k-faktor na $kFactor pre aktuálne pásmo $frequencyMHz MHz, ktorý definuje zakrivený strop rádiového horizontu.';
  }

  @override
  String get contacts_pathTrace => 'Trasovanie cesty';

  @override
  String get contacts_ping => 'Pingovať';

  @override
  String get contacts_repeaterPathTrace => 'Sledovanie cesty k opakovaču';

  @override
  String get contacts_repeaterPing => 'Pingovať opakovač';

  @override
  String get contacts_roomPathTrace => 'Sledovanie cesty k serveru miestnosti';

  @override
  String get contacts_roomPing => 'Pingovať server miestnosti';

  @override
  String get contacts_chatTraceRoute => 'Trasovať cestu';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Sledovať trasu k $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Schránka je prázdna.';

  @override
  String get contacts_invalidAdvertFormat => 'Neplatné kontaktné údaje';

  @override
  String get contacts_contactImported => 'Kontakt bol importovaný.';

  @override
  String get contacts_contactImportFailed =>
      'Kontakt sa nepodarilo importovať.';

  @override
  String get discoveredContacts_export => 'Exportovať objavené kontakty';

  @override
  String get discoveredContacts_import => 'Importovať objavené kontakty';

  @override
  String discoveredContacts_exported(String path) {
    return 'Objavené kontakty boli exportované do $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Export objavených kontaktov zlyhal: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Bolo importovaných $count objavených kontaktov.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'V importovanom súbore sa nenašli žiadne kontakty.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Importované: $imported, preskočené (už známe): $skipped, nečitateľné záznamy: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Súbor nie je exportom objavených kontaktov.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Importovaný súbor je príliš veľký (maximum $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Import objavených kontaktov zlyhal: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero-hop advert';

  @override
  String get contacts_floodAdvert => 'Flood advert';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Kopírovať vlastný odkaz «meshcore://»';

  @override
  String get contacts_addContactFromClipboard =>
      'Pridať kontakt z odkazu «meshcore://» zo schránky';

  @override
  String get contacts_scanQrCode => 'Skenovať QR kód';

  @override
  String get contacts_scanQrInstructions =>
      'Namerte kameru na QR kód kontaktu MeshCore';

  @override
  String get contacts_qrFromGallery => 'Skenovať QR kód z galérie';

  @override
  String get contacts_noQrCodeFound =>
      'Vo vybranom obrázku sa nenašiel žiadny QR kód.';

  @override
  String get contacts_qrGalleryFailed => 'Galériu sa nepodarilo otvoriť.';

  @override
  String get contacts_ShareContact => 'Kopírovať kontakt do schránky';

  @override
  String get contacts_ShareContactZeroHop => 'Zdieľať kontakt cez advert';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Kontakt bol odoslaný cez advert.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Zlyhalo odoslanie kontaktu.';

  @override
  String get contacts_contactAdvertCopied =>
      'Advert bol skopírovaný do schránky.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopírovanie advertu do schránky zlyhalo.';

  @override
  String get notification_activityTitle => 'Aktivita MeshCore';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'správ',
      few: 'správy',
      one: 'správa',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'správ kanálu',
      few: 'správy kanálu',
      one: 'správa kanálu',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nových uzlov',
      few: 'nové uzly',
      one: 'nový uzol',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nový $contactType objavený';
  }

  @override
  String get notification_receivedNewMessage => 'Prijatá nová správa';

  @override
  String get notification_sharedLocation => 'Zdieľaná poloha';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Zdieľaná poloha: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reakcia $emoji';
  }

  @override
  String get notification_sentGif => 'Odoslaný GIF';

  @override
  String get notification_sentImage => 'Odoslaný obrázok';

  @override
  String get notification_actionReply => 'Odpovedať';

  @override
  String get notification_actionMarkRead => 'Označiť ako prečítané';

  @override
  String get notification_actionMuteChannel => 'Stlmiť kanál';

  @override
  String get notification_replyHint => 'Správa';

  @override
  String get notification_you => 'Vy';

  @override
  String get notification_replyFailedTitle => 'Odpoveď nebola odoslaná';

  @override
  String get notification_replyNotConnected =>
      'Nie je pripojené k rádiu. Znova sa pripojte v MeshCore Open a odošlite odpoveď ešte raz.';

  @override
  String get notification_replyTooLong =>
      'Vaša odpoveď je príliš dlhá na odoslanie z upozornenia. Pošlite ju namiesto toho z MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Táto konverzácia už nie je na pripojenom rádiu.';

  @override
  String get notification_replySendFailed =>
      'Vaša odpoveď možno nebola odoslaná. Skontrolujte to v MeshCore Open a skúste to znova.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open nebeží. Otvorte ho a odošlite odpoveď ešte raz.';

  @override
  String get settings_gpxExportRepeaters =>
      'Exportovať opakovače / servery miestností do GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exportuje opakovače / servery miestností s polohou do súboru GPX.';

  @override
  String get settings_gpxExportContacts => 'Export sprievodcov do GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Exportuje sprievodcov s umiestnením do súboru GPX.';

  @override
  String get settings_gpxExportAll => 'Exportovať všetky kontakty do GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Exportuje všetky kontakty s lokalitou do súboru GPX.';

  @override
  String get settings_gpxExportSuccess => 'Úspešne exportovaný súbor GPX.';

  @override
  String get settings_gpxExportNoContacts => 'Žiadne kontakty na export.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Nie je podporované na vašom zariadení/operačnom systéme';

  @override
  String get settings_gpxExportError => 'Vyskytla sa chyba počas exportu.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Umiestnenia opakovačov a serverov miestností';

  @override
  String get settings_gpxExportChat => 'Lokácie sprievodcov';

  @override
  String get settings_gpxExportAllContacts => 'Všetky kontaktné lokality';

  @override
  String get settings_gpxExportShareText =>
      'Mapové údaje exportované z meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open export mapových údajov GPX';

  @override
  String get snrIndicator_nearByRepeaters => 'Blízke opakovače';

  @override
  String get snrIndicator_lastSeen => 'Naposledy videný';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Opakovače, ktoré vaše rádio počulo priamo, najskôr tie naposledy počuté.';

  @override
  String get snrIndicator_unknownRepeater => 'Neznámy opakovač';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Tento opakovač ešte nie je v kontaktoch. Jeho názov, poloha a možnosti sa zobrazia, keď rádio prijme jeho oznámenie.';

  @override
  String get contactsSettings_title => 'Nastavenia kontaktov';

  @override
  String get contactsSettings_autoAddTitle => 'Automatické zisťovanie';

  @override
  String get contactsSettings_otherTitle =>
      'Ďalšie nastavenia súvisiace s kontaktami';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Automaticky pridávať užívateľov';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Povoliť spoločníkovi automaticky pridávať objavených užívateľov.';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Automaticky pridávať opakovače';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Povoliť spoločníkovi automaticky pridávať objavené opakovače.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Automaticky pridávať servery miestností';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Povoliť spoločníkovi automaticky pridávať objavené servery miestností.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Automaticky pridávať senzory';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Povoliť spoločníkovi automaticky pridávať objavené senzory.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Prepísať najstaršie';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Keď je zoznam kontaktov plný, bude nahradený najstarší kontakt, ktorý nie je medzi obľúbenými.';

  @override
  String get discoveredContacts_Title => 'Pridať objavené kontakty';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Odstraňovať objavené kontakty';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Keď je táto možnosť zapnutá, aplikácia odstráni najstaršie objavené kontakty, keď zoznam objavených dosiahne limit $limit záznamov.';
  }

  @override
  String get discoveredContacts_noMatching => 'Žiadne zhodné kontakty';

  @override
  String get discoveredContacts_searchHint => 'Vyhľadať objavené kontakty';

  @override
  String get discoveredContacts_contactAdded => 'Kontakt bol pridaný';

  @override
  String get discoveredContacts_addContact => 'Pridať kontakt';

  @override
  String get discoveredContacts_copyContact => 'Kopírovať kontakt do schránky';

  @override
  String get discoveredContacts_deleteContact => 'Zmazať kontakt';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Zmazať všetky objavené kontakty';

  @override
  String get discoveredContacts_discoverDevices => 'Objaviť zariadenia';

  @override
  String get discoveredContacts_requestName => 'Vyžiadať meno';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Nepodarilo sa vyžiadať meno opakovača';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Nepodarilo sa objaviť zariadenia: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Ste si istí, že chcete zmazať všetky objavené kontakty?';

  @override
  String get discoveredContacts_scan => 'Vyhľadať blízke uzly';

  @override
  String get discoveredContacts_scanTitle => 'Blízke uzly';

  @override
  String get discoveredContacts_scanExplanation =>
      'Požiada uzly v priamom dosahu rádia, aby sa identifikovali. Odpovedajú opakovače a senzory. Room servery a companiony zvyčajne nie.';

  @override
  String get discoveredContacts_scanning => 'Vyhľadávam…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nájdených $count uzlov',
      many: 'Nájdených $count uzlov',
      few: 'Nájdené $count uzly',
      one: 'Nájdený 1 uzol',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Žiadny uzol neodpovedal. Opakovače obmedzujú frekvenciu odpovedí, skúste to znova o minútu.';

  @override
  String get discoveredContacts_scanAgain => 'Vyhľadať znova';

  @override
  String get discoveredContacts_scanFailed =>
      'Požiadavku na vyhľadávanie sa nepodarilo odoslať.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signál $snr dB · oni nás počuli na $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Už v kontaktoch';

  @override
  String get discoveredContacts_scanNameLater =>
      'Meno sa zobrazí po jeho ďalšom inzeráte';

  @override
  String get chat_sendCooldown => 'Prosím, počkajte chvíľu, než zašlete znova.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Prejsť na najstaršiu neprečítanú';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Pri otvorení chatu s neprečítanými správami sa posunúť na prvú neprečítanú namiesto najnovšej.';

  @override
  String get appSettings_languageHu => 'Maďarčina';

  @override
  String get appSettings_languageJa => 'Japončina';

  @override
  String get appSettings_languageKo => 'Kórejčina';

  @override
  String get radioStats_tooltip => 'Štatistiky rádia a siete mesh';

  @override
  String get radioStats_screenTitle => 'Štatistiky rádia';

  @override
  String get radioStats_sectionSignal => 'Signál';

  @override
  String get radioStats_sectionAirtime => 'Čas vysielania';

  @override
  String get radioStats_notConnected =>
      'Pripojte sa k zariadeniu, aby ste mohli sledovať štatistiky rádiového vysielania.';

  @override
  String get radioStats_firmwareTooOld =>
      'Štatistiky rádia vyžadujú firmvér companion verzie v8 alebo novší.';

  @override
  String get radioStats_waiting => 'Čakám na údaje…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Úroveň šumu: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Posledný údaj RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Posledná hodnota SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Čas vysielania na TX (celkový): $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Čas RX (celkový): $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Úroveň šumu (dBm) pre posledné vzorky.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Úroveň šumu: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Získavanie údajov o rádiu…';

  @override
  String get radioStats_settingsTile => 'Štatistiky rádia';

  @override
  String get radioStats_settingsSubtitle =>
      'Úroveň šumu, RSSI, SNR a vysielací čas';

  @override
  String get translation_title => 'Preklad';

  @override
  String get translation_enableTitle => 'Aktivovať preklad';

  @override
  String get translation_enableSubtitle =>
      'Prekladajte prichádzajúce správy a umožnite ich preklad pred odoslaním.';

  @override
  String get translation_composerTitle => 'Preložiť pred odoslaním';

  @override
  String get translation_composerSubtitle =>
      'Určuje predvolený stav ikony prekladu v editore správ.';

  @override
  String get translation_autoIncomingTitle => 'Automaticky prekladať správy';

  @override
  String get translation_autoIncomingSubtitle =>
      'Automaticky prekladá správy pre upozornenia aj pre čet alebo kanál.';

  @override
  String get translation_translateMessage => 'Preložiť správu';

  @override
  String get translation_targetLanguage => 'Cieľový jazyk';

  @override
  String get translation_useAppLanguage => 'Použite jazyk aplikácie';

  @override
  String get translation_downloadedModelLabel => 'Stiahnutý model';

  @override
  String get translation_presetModelLabel =>
      'Prednastavený model od Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL modelu (ručne)';

  @override
  String get translation_downloadModel => 'Stiahnuť model';

  @override
  String get translation_downloading => 'Sťahovanie...';

  @override
  String get translation_working => 'Prebieha spracovanie...';

  @override
  String get translation_stop => 'Zastavte';

  @override
  String get translation_mergingChunks =>
      'Zlučovanie stiahnutých častí do výsledného súboru...';

  @override
  String get translation_downloadedModels => 'Stiahnuté modely';

  @override
  String get translation_deleteModel => 'Odstrániť model';

  @override
  String get translation_modelDownloaded => 'Model pre preklad bol stiahnutý.';

  @override
  String get translation_downloadStopped => 'Stiahnutie bolo prerušené.';

  @override
  String translation_downloadFailed(String error) {
    return 'Neúspešné stiahnutie: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Najprv zadajte URL pre konkrétny model.';

  @override
  String get scanner_linuxPairingShowPin => 'Zobraziť PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Skryť PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'PIN pre párovanie cez Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Zadajte PIN pre $deviceName (ak neexistuje, nechajte prázdne).';
  }

  @override
  String get translation_messageTranslation => 'Preklad textu';

  @override
  String get translation_translateBeforeSending => 'Preložiť pred odoslaním';

  @override
  String get translation_composerEnabledHint =>
      'Správy budú preložené, než budú odoslané.';

  @override
  String get translation_composerDisabledHint =>
      'Posielajte správy v pôvodnom jazyku, v ktorom boli napísané.';

  @override
  String translation_translateTo(String language) {
    return 'Preložiť do jazyka: $language';
  }

  @override
  String get translation_translationOptions => 'Možnosti prekladania';

  @override
  String get translation_systemLanguage => 'Jazyk systému';

  @override
  String get background_serviceTitle => 'MeshCore beží';

  @override
  String get background_serviceText => 'Udržiava sa pripojenie k uzlu';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name odstránené';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Nepodarilo sa odstrániť: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Nepodarilo sa aktualizovať kanál: $error';
  }

  @override
  String get channels_mcmpCompression => 'Kompresia MCMP';

  @override
  String get channels_mcmpCompressionDescription =>
      'Používa sa model mesh-compressor';

  @override
  String get channels_copyPath => 'Kopírovať trasu správy';

  @override
  String get channels_copyPathExtended => 'Kopírovať trasu správy (rozšírene)';

  @override
  String get channels_copiedPath => 'Trasa správy bola skopírovaná';

  @override
  String get channels_copyPathFailed => 'Trasu správy sa nepodarilo skopírovať';

  @override
  String get settings_copyMsgPathTitle => 'Nastavenie kopírovania trasy správy';

  @override
  String get settings_copyMsgPathDscr =>
      'Upraviť šablónu na zostavenie informácií o trase správy z kanála';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Úprava šablóny';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Použite zástupné šablóny:\n%hopInd% - poradie skoku\n%hopKey% - kľúč skoku\n%hopName% - názov skoku\n%collisionMarker% - značka kolízie repeaterov\n%div% - oddeľovač (pri poslednom skoku sa vynechá)\n%hops% - počet skokov\n\\n - zalomenie riadka';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Výsledná správa';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Dostupné šablóny:\n%senderName% - meno odosielateľa\n%path% - zostavená trasa\n%hops% - počet skokov\n\\n - zalomenie riadka';

  @override
  String get settings_channelsSendAsBinary =>
      'Odosielať rozšírené formáty binárne (kanály)';

  @override
  String get settings_dmSendAsBinary =>
      'Odosielať rozšírené formáty binárne (priame správy)';

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Opakovač';

  @override
  String get contact_typeRoom => 'Miestnosť';

  @override
  String get contact_typeSensor => 'Senzor';

  @override
  String get contact_typeUnknown => 'Neznámy';

  @override
  String get map_zoomIn => 'Zväčšiť';

  @override
  String get map_zoomOut => 'Zmenšiť';

  @override
  String get map_centerMap => 'Vycentrovať mapu';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth vyžaduje prehliadač Chromium.';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'Potvrdené GPS';

  @override
  String get pathTrace_legendInferred => 'Odvodená poloha';

  @override
  String get pathMap_viewSingle => 'Jednotlivý';

  @override
  String get pathMap_viewCombined => 'Spojené';

  @override
  String get pathMap_play => 'Prehrať';

  @override
  String get pathMap_pause => 'Pozastaviť';

  @override
  String get pathMap_replay => 'Prehrať znova';

  @override
  String get pathMap_stepBack => 'Predchádzajúci skok';

  @override
  String get pathMap_stepForward => 'Nasledujúci skok';

  @override
  String get pathMap_animationOn => 'Zobraziť animáciu paketu';

  @override
  String get pathMap_animationOff => 'Skryť animáciu paketu';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Skok $current z $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Pozorované cesty: $count';
  }

  @override
  String get pathMap_primary => 'Primárna';

  @override
  String pathMap_alternate(int index) {
    return 'Alternatívna $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skokov',
      few: '$count skoky',
      one: '1 skok',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Spoločný segment';

  @override
  String get pathMap_legendEstimated => 'Odhadovaný segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Používané $count cestami';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skokov nemá polohu — zobrazená trasa je neúplná',
      few: '$count skoky nemajú polohu — zobrazená trasa je neúplná',
      one: '1 skok nemá polohu — zobrazená trasa je neúplná',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Zobraziť všetky';

  @override
  String get pathMap_hidePath => 'Skryť cestu';

  @override
  String get pathMap_showPath => 'Zobraziť trasu';

  @override
  String get pathMap_collapsePanel => 'Zbaliť panel';

  @override
  String get pathMap_expandPanel => 'Rozbaliť panel';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Bez polohy';

  @override
  String get pathMap_followPacket => 'Uzamknúť pohľad na paket';

  @override
  String get pathMap_unfollowPacket => 'Odomknúť pohľad od paketu';

  @override
  String get chat_canvas => 'Plátno MCOimg';

  @override
  String get chat_canvasV4Title => 'Vektorové plátno MCOimg v4';

  @override
  String get chat_canvasV4SetupTitle => 'Nové vektorové plátno';

  @override
  String get chat_canvasV4Grid => 'Súradnicová mriežka';

  @override
  String get chat_canvasV4GridDescription =>
      'Menšia mriežka zmenšuje payload, väčšia zvyšuje presnosť umiestnenia figúr.';

  @override
  String get chat_canvasV4Background => 'Pozadie';

  @override
  String get chat_canvasV4Transparent => 'Priehľadné';

  @override
  String get chat_canvasV4Fill => 'Výplň';

  @override
  String get chat_canvasV4Stroke => 'Obrys';

  @override
  String get chat_canvasV4StrokeWidth => 'Hrúbka obrysu';

  @override
  String get chat_canvasV4Closed => 'Uzavrieť figúru';

  @override
  String get chat_canvasV4HideFigure => 'Skryť figúru';

  @override
  String get chat_canvasV4ShowFigure => 'Zobraziť figúru';

  @override
  String get chat_canvasV4MoveUp => 'Posunúť nahor';

  @override
  String get chat_canvasV4MoveDown => 'Posunúť nadol';

  @override
  String get chat_canvasV4Objects => 'Figúry';

  @override
  String get chat_canvasV4NoObjects => 'Na plátne zatiaľ nie sú žiadne figúry';

  @override
  String get chat_canvasV4Calculate => 'Vypočítať výsledný obrázok';

  @override
  String get chat_canvasV4Redo => 'Znova';

  @override
  String get chat_canvasV4CanvasSettings => 'Nastavenia plátna';

  @override
  String get chat_canvasV4InvalidSize => 'Od 1 do 256';

  @override
  String get chat_canvasV4LoadReference => 'Načítať referenčný obrázok';

  @override
  String get chat_canvasV4HideReference => 'Skryť referenčný obrázok';

  @override
  String get chat_canvasV4ShowReference => 'Zobraziť referenčný obrázok';

  @override
  String get chat_canvasV4RemoveReference => 'Odstrániť referenčný obrázok';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'Referenčný obrázok nie je súčasťou payloadu';

  @override
  String get chat_canvasV4PaletteFull => 'Dokument už používa 64 farieb';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes bajtov';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'Payload prekračuje dostupnú veľkosť o $bytes bajtov';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Použiť štýl';

  @override
  String get chat_canvasV4WaveHint => 'Určte začiatok, koniec a hĺbku vlny';

  @override
  String get chat_canvasV4ToolSelect => 'Vybrať a presunúť';

  @override
  String get chat_canvasV4ToolDot => 'Bod';

  @override
  String get chat_canvasV4ToolPencil => 'Ceruzka';

  @override
  String get chat_canvasV4ToolLine => 'Čiara';

  @override
  String get chat_canvasV4ToolPolyline => 'Lomená čiara';

  @override
  String get chat_canvasV4PolylineHint =>
      'Umiestňujte vrcholy obrysu. Ťuknite na prvý vrchol alebo vyberte spôsob ukončenia.';

  @override
  String get chat_canvasV4FinishOpen => 'Ukončiť otvorenú';

  @override
  String get chat_canvasV4FinishClosed => 'Uzavrieť';

  @override
  String get chat_canvasV4ToolRect => 'Obdĺžnik';

  @override
  String get chat_canvasV4ToolEllipse => 'Elipsa';

  @override
  String get chat_canvasV4ToolCircle => 'Kruh';

  @override
  String get chat_canvasV4ToolWave => 'Vlna';

  @override
  String get chat_canvasCrop => 'Orezať/rozšíriť';

  @override
  String get chat_canvasResize => 'Zmeniť mierku';

  @override
  String get chat_canvasUnlockSize => 'Odomknúť veľkosť plátna';

  @override
  String get chat_canvasFormatVer => 'Verzia kodeku';

  @override
  String get chat_canvasPalette => 'Paleta';

  @override
  String get chat_canvasPaletteShow => 'Zobraziť paletu';

  @override
  String get chat_canvasPaletteMode => 'Profil palety';

  @override
  String get chat_canvasPaletteDynamic => 'Dynamická';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Základná sada pre dynamickú paletu';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Skutočne použité farby';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Pozor! Používajte dynamickú paletu s rozumom! Je určená predovšetkým pre obrázky s prechodmi, aby sa vytvorila menšia paleta a použili farby, ktoré nepatria do rovnakej základnej palety. Pre informáciu: menšia základná paleta znižuje náklady na zakódovanie informácií o použitých odtieňoch a menší celkový počet farieb znižuje náklady na každý pixel plátna.';

  @override
  String get chat_canvasPaletteAlpha => 'Farba priehľadnosti';

  @override
  String get chat_canvasChangeSize => 'Zmeniť veľkosť plátna';

  @override
  String get chat_canvasTrim => 'Orezať prázdne miesto';

  @override
  String get chat_canvasWidth => 'Šírka';

  @override
  String get chat_canvasHeight => 'Výška';

  @override
  String get chat_canvasGridShow => 'Zobraziť mriežku';

  @override
  String get chat_canvasRulerShow => 'Zobraziť pravítko';

  @override
  String get chat_canvasGridColor => 'Farba mriežky';

  @override
  String get chat_canvasSave => 'Uložiť do súboru';

  @override
  String get chat_canvasLoad => 'Načítať zo súboru';

  @override
  String get chat_formatBold => 'Tučné';

  @override
  String get chat_formatItalic => 'Kurzíva';

  @override
  String get chat_formatUnderline => 'Podčiarknuté';

  @override
  String get chat_formatStrikethrough => 'Preškrtnuté';

  @override
  String get chat_formatMono => 'Neproporcionálne';

  @override
  String get chat_formatColor => 'Farba textu';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Odoslanie zlyhalo — payload bol prekročený o $count bajtov. Znížte počet detailov alebo veľkosť plátna.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Aktuálny payload: $payload';
  }

  @override
  String get chat_canvasActive => 'Zobraziť plátno';

  @override
  String get chat_canvasShowLockBtn => 'Zobraziť tlačidlo uzamknutia plátna';

  @override
  String get chat_canvasSendToEdit => 'Odoslať na plátno';

  @override
  String get chat_canvasSendToGallery => 'Uložiť do galérie';

  @override
  String get chat_canvasGalleryShowPNG => 'Zobraziť originál (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Zobraziť ako Bin';

  @override
  String get chat_canvasGalleryRemove => 'Odstrániť';

  @override
  String get chat_canvasGalleryRemoveConfirm => 'Odstrániť obrázok z galérie?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'Verzia MCOimg: $received, aktuálny kodek podporuje do $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Uložiť do binárneho súboru';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Odoslanie zlyhalo — payload bol prekročený o $count bajtov. Upravte obrázok a skúste to znova.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Úroveň kompresie';

  @override
  String get chat_canvasCompressionLevelNormal => 'Bežná';

  @override
  String get chat_canvasCompressionLevelHigh => 'Vysoká';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Extrémna';

  @override
  String get chat_showHops => 'Zobraziť skoky';

  @override
  String get settings_modSettings => 'Nastavenia modifikácie';

  @override
  String get settings_modSettingsSubtitle =>
      'V tejto sekcii sú zhromaždené možnosti, ktoré v pôvodnom meshcore_open chýbajú';

  @override
  String get settings_modSettingsGeneral => 'Všeobecné';

  @override
  String get settings_modSettingsVisual => 'Vzhľad';

  @override
  String get settings_modSettingsMessaging => 'Správy';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Verzia';

  @override
  String get settings_mcmp_useSign => 'Overenie podpisu';

  @override
  String get settings_mcmp_signed => 'S overením podpisu';

  @override
  String get settings_mcmp_noSign => 'Bez overenia podpisu';

  @override
  String get settings_mcmp_senderNameCollision =>
      'Meno odosielateľa nie je jedinečné!';

  @override
  String get chat_mcmpSignatureValid => 'Podpis je platný';

  @override
  String get chat_mcmpSignatureInvalid => 'Neplatný podpis!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'Podpis sa nedá overiť — odosielateľ nie je medzi kontaktmi';

  @override
  String get chat_mcmpSignatureTransport => 'Potvrdené šifrovaním transportu';

  @override
  String get chat_mcmpManualRecheckSign => 'Znova overiť podpis';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Overenie podpisu';

  @override
  String get chat_mcmpSigningFailed => 'Správu sa nepodarilo podpísať';

  @override
  String get chat_mcmpAnswerTo => 'Odpoveď MCMPv3 na';

  @override
  String get chat_mcmpSignedTimestamp => 'Timestamp MCMP';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'Timestamp MCMP sa líši od timestampu paketu o $time sekúnd';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'Podpísaný timestamp MCMP sa výrazne líši od času prijatia, o $time sekúnd';
  }

  @override
  String get chat_timestampPacket => 'Timestamp paketu';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: zobrazovať odznak verzie formátu';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: zobrazovať odznak kódovacieho algoritmu';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: zobrazovať veľkosť obrázka (bajty)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: zobrazovať rozlíšenie';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Zobrazovať originály obrázkov namiesto verzií pre LoRa';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Škálovať originály v chatoch';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Obmedzenie veľkosti lottie-náhrad';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Škálovať ako Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Zvýšiť ostrosť originálov v chatoch';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Pozor! Vypína animáciu GIF!';

  @override
  String get settings_modSettingsHideChInd => 'Skryť index kanála';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Zobraziť meno odosielateľa v náhľade kanála';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Skryť rádiové štatistiky v hlavičke';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'Indikátor SNR: reagovať na všetky odpovede opakovačov, nielen na adverty';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Zobrazovať citácie v prichádzajúcich správach ako zmienky';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Zjednodušený štýl zmienok v správach';

  @override
  String get settings_modSettingsSharedMsgHistory => 'Zdieľaná história správ';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Zlúčenie histórie správ prijatej z rôznych zariadení; výsledná história sa ukladá iba v aplikácii';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Vypnuté';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Iba kanály';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Iba kontakty';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Všetky chaty';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Zobrazovať mieru kompresie';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Zohľadňovať aj názov uzla';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Skryť panel priblíženia na mape';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Zobrazovať región správy';

  @override
  String channels_messageRegion(String region) {
    return 'Región: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'neznámy';

  @override
  String get channels_messageRegionNotMatchesWithKnown => 'žiadna zhoda';

  @override
  String get channels_messageRegionEmpty => 'nenastavený';

  @override
  String get settings_defaultRegionScope => 'Predvolený región uzla';

  @override
  String get settings_defaultRegionScopeChanged =>
      'Predvolený región bol zmenený';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'Región sa nepodarilo zmeniť';

  @override
  String get settings_defaultRegionScopeEmpty => 'Nenastavený';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Počkajte na dokončenie synchronizácie';

  @override
  String get common_reset => 'Obnoviť';

  @override
  String get connection_autoconnect => 'Automatické pripojenie';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'Už $time s neboli počuté žiadne retransmisie.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Označovať správy ako neodoslané, ak sa v priebehu toľkých sekúnd nepočujú retransmisie:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Pozor! Kvôli mechanizmu vo firmvéri uzla nemôžu správy pre kanály väčšie ako ~133 bajtov fyzicky dostávať potvrdenia a vždy budú označené ako neúspešné! Používajte túto možnosť spolu s obmedzením payloadu v nastaveniach aplikácie!';

  @override
  String get settings_selfTelemetryShow => 'Zobraziť senzory';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Zoradenie kanálov podľa neprečítaných správ';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'Udržiavať TCP spojenie na pozadí';

  @override
  String get settings_modSettingsDPIchange => 'Úprava DPI';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Použiť na ikony';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Jednofarebné mená odosielateľov';

  @override
  String get chat_MCOimgOpenGallery => 'Otvoriť galériu MCOimg';

  @override
  String get chat_additionalActions => 'Ponuka akcií';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Všeobecné';

  @override
  String get mcogallery_addPack => 'Pridať balík';

  @override
  String get mcogallery_removePack => 'Odstrániť balík';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Potvrďte odstránenie balíka «$name»';
  }

  @override
  String get mcogallery_addGroup => 'Pridať skupinu';

  @override
  String get mcogallery_removeGroup => 'Odstrániť skupinu';

  @override
  String get mcogallery_showLora => 'Zobraziť variant pre LoRa';

  @override
  String get mcogallery_showPacked => 'Zobraziť vylepšený variant';

  @override
  String get chat_sendSelfContact => 'Odoslať vlastný kontakt';

  @override
  String get chat_sendContact => 'Zdieľať kontakt';

  @override
  String get chat_addContact => 'Pridať kontakt';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact => 'Kontakt už existuje, nahradiť ho?';

  @override
  String get contacts_addContactByPubkey => 'Pridať kontakt podľa kľúča';

  @override
  String get contacts_addContactByPubkey_contactType => 'Typ kontaktu';

  @override
  String get chat_contactIsYou => 'Toto je váš vlastný kontakt';

  @override
  String chat_contactType(String contacttype) {
    return 'Typ kontaktu: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Uzol';

  @override
  String get chat_contactTypeRepeater => 'Opakovač';

  @override
  String get chat_contactTypeRoom => 'Server miestnosti';

  @override
  String get chat_contactTypeSensor => 'Senzor';

  @override
  String get chat_myLocation => 'Odoslať moju polohu';

  @override
  String get chat_locationFromMap => 'Odoslať súradnice z mapy';

  @override
  String get settings_modSettingsRoomServer => 'Room servery a kontakty';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Zobrazovať servery s históriou na rovnakej obrazovke ako kanály';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Zobrazovať kontakty s históriou na rovnakej obrazovke ako kanály';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Zachovať doterajšie správanie presúvania: zmena poradia kanálov zmení ich poradie na uzle a kontakty ani servery sa nedajú zoradiť';

  @override
  String get settings_modSettingsMapAndLocation => 'Mapa a poloha';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Pri otvorení mapy vždy vyžiadať polohu';

  @override
  String get settings_modSettingsExactQuote =>
      'Používať presné citovanie pre bežné správy';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Limit bajtov na zloženie citácie';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'Predvolený limit je 30. Okrem limitu sa k citácii pridáva ešte 5 bajtov, ktoré ju formátujú pre klientov bez podpory tejto funkcie';

  @override
  String get settings_appSettingsCustomChemistry => 'Vlastná';

  @override
  String get map_clearDiscoveredContactsCache =>
      'Vymazať lokálnu vyrovnávaciu pamäť uzlov';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Naozaj chcete vymazať vyrovnávaciu pamäť objavených kontaktov? Kontaktov na samotnom uzle sa to nedotkne.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Aktivita repeaterov';

  @override
  String get app_connectionLostReconnect =>
      'Spojenie s uzlom bolo stratené, prebieha opätovné pripojenie...';

  @override
  String get app_connectionLostReconnected => 'Spojenie s uzlom bolo obnovené';

  @override
  String get app_connectionLostBreaked => 'Spojenie s uzlom bolo prerušené';

  @override
  String get contacts_batchOperations => 'Hromadné operácie';

  @override
  String get contacts_batchOperations_notSelected =>
      'Nevybrali ste žiadne kontakty na spracovanie!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Odstrániť vybrané kontakty z pamäte uzla?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'Vybrané kontakty boli odstránené';

  @override
  String get contacts_batchOperations_removeFail =>
      'Kontakty sa nepodarilo odstrániť — skontrolujte ich zoznam znova';

  @override
  String get contacts_batchOperations_commonSuccess =>
      'Operácia prebehla úspešne';

  @override
  String get contacts_batchOperations_commonFail =>
      'Operáciu sa nepodarilo dokončiť';

  @override
  String get contacts_batchOperations_selectFiltered => 'Vybrať filtrované';

  @override
  String get chat_searchMessages => 'Vyhľadávanie správ';

  @override
  String get chat_searchMessages_placeholder =>
      'Od 3 znakov, bez rozlišovania veľkosti písmen';

  @override
  String get chat_searchMessages_results => 'Výsledky vyhľadávania';

  @override
  String chat_searchMessages_results_found(int count) {
    return 'Nájdené správy: $count';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Kanál $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Miestnosť $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Konverzácia s $name';
  }

  @override
  String get app_offline => 'Offline';

  @override
  String get app_offline_unableToMessage =>
      'V režime offline nemôžete odosielať správy ani vykonávať iné akcie';

  @override
  String get app_offline_sharedMode => 'Zlúčená história';

  @override
  String get settings_infoHardware => 'Hardvér';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3.0-4.35V)';

  @override
  String get chat_sendImage => 'Odoslať obrázok';

  @override
  String get chat_imagePickFailed => 'Tento obrázok sa nepodarilo otvoriť';

  @override
  String get imageMessages_enableTitle => 'Povoliť obrázkové správy';

  @override
  String get imageMessages_enableSubtitle =>
      'Posielanie obrázkov cez sieť mesh. Vyžaduje jednorazové stiahnutie modelu pre obrázky.';

  @override
  String get imageMessages_modelSectionTitle => 'Model obrázkov';

  @override
  String get imageMessages_downloadModel => 'Stiahnuť';

  @override
  String get imageMessages_cancelDownload => 'Zrušiť';

  @override
  String get imageMessages_removeModel => 'Odstrániť model';

  @override
  String get imageMessages_modelReady => 'Pripravený';

  @override
  String get imageMessages_modelNotPublished =>
      'Zatiaľ nezverejnený — táto zostava ho nemôže stiahnuť.';

  @override
  String get imageMessages_downloadFailed =>
      'Model obrázkov sa nepodarilo stiahnuť.';

  @override
  String get imageMessages_autoProcessTitle => 'Automaticky spracúvať obrázky';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Rekonštruovať každý obrázok hneď po prijatí. Zakaždým sa asi na sekundu použije približne 2 GB pamäte; ak to necháte vypnuté, obrázok zrekonštruujete ťuknutím.';

  @override
  String get imageSend_title => 'Odoslať obrázok';

  @override
  String get imageSend_cropNote =>
      'Zmenené na 512 × 512 · pomer strán sa nezachová';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Komprimované približne na $bytes bajtov. Model príjemcu obraz zrekonštruuje, takže detaily sa budú líšiť.';
  }

  @override
  String get imageSend_viewOriginal => 'Originál';

  @override
  String get imageSend_viewReconstruction => 'Čo vidia príjemcovia';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Toto zariadenie nedokáže zobraziť náhľad rekonštrukcie.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repeated $count times',
      one: 'repeated once',
      zero: 'no repeater heard',
    );
    return 'Packet $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repeated $count times',
      one: 'repeated once',
      zero: 'no repeater heard',
    );
    return 'Recovery packet: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Preparing preview…';

  @override
  String get imageSend_tryAnother => 'Try another version';

  @override
  String get imageSend_versionsHint =>
      'Each version is reconstructed a little differently. Pick the one that looks most like your photo.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Version $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packets',
      one: '1 packet',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Model obrazu ešte nie je stiahnutý. Stiahnite ho v Nastaveniach, aby ste mohli posielať obrázky.';

  @override
  String get imageSend_originalSize => 'Originál';

  @override
  String get imageSend_onAirSize => 'V éteri';

  @override
  String get imageSend_quality => 'Kvalita';

  @override
  String get imageSend_qualityStandard => 'Štandard';

  @override
  String get imageSend_qualityHigh => 'Vysoká';

  @override
  String get imageSend_packetsLabel => 'Pakety';

  @override
  String get imageSend_airtimeLabel => 'Čas vysielania';

  @override
  String get imageSend_sizeLabel => 'Užitočné dáta';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paketov',
      few: 'pakety',
      one: 'paket',
    );
    return '$count $_temp0';
  }

  @override
  String imageSend_range(String min, String max) {
    return '$min–$max';
  }

  @override
  String get imageSend_unknownValue => '—';

  @override
  String get imageSend_radioUnknownTitle => 'Nastavenia rádia sú neznáme';

  @override
  String get imageSend_radioUnknownBody =>
      'Pripojte sa k zariadeniu, aby sa dal vypočítať čas vysielania.';

  @override
  String get imageSend_longSendTitle => 'Dlhé vysielanie';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Toto obsadí kanál približne na $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood smerovanie: každý opakovač v dosahu preposiela každý paket, takže kanál zostane obsadený dlhšie, než je tu uvedené.';

  @override
  String get imageSend_parityTitle => 'Pridať obnovovací paket';

  @override
  String get imageSend_paritySubtitle =>
      'Jeden paket navyše. Skupinové správy sa nepotvrdzujú, takže vďaka nemu dokáže príjemca obnoviť obrázok, ak sa stratí jeden paket.';

  @override
  String get imageSend_send => 'Odoslať';

  @override
  String get imageSend_cancel => 'Zrušiť';

  @override
  String get imageSend_encodeFailed => 'Tento obrázok sa nepodarilo zakódovať.';

  @override
  String get imageSend_codecDownloading => 'Model obrázkov sa ešte sťahuje.';

  @override
  String get imageSend_codecUnavailable =>
      'Odosielanie obrázkov nie je na tomto zariadení dostupné.';

  @override
  String get imageSend_codecDisabled =>
      'Obrázkové správy sú v nastaveniach vypnuté.';

  @override
  String get imageSend_deviceUnsupported =>
      'Toto rádio nedokáže odosielať obrázkové pakety. Pripojte zariadenie s companion firmvérom v1.15.0 alebo novším.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Obrázky cestujú ako skupinové dáta, takže sa dajú poslať len do kanála — nie v priamej správe.';

  @override
  String get imageSend_tooLarge =>
      'Tento obrázok sa zakódoval do väčšieho počtu paketov, než formát mesh dovoľuje.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paketov',
      few: 'pakety',
      one: 'paket',
    );
    return 'Obrázok odoslaný ako $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Obrázok sa nepodarilo odoslať: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Odosielanie obrázka — paket $sent z $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Uzol $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received z $total paketov';
  }

  @override
  String get receivedImage_queued => 'Čakanie na dekódovanie';

  @override
  String get receivedImage_tapToDecode => 'Ťuknutím dekódujete';

  @override
  String get receivedImage_decoding => 'Rekonštrukcia… asi 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Obrázok je neúplný — prišlo $received z $total paketov';
  }

  @override
  String get receivedImage_corrupt => 'Obrázok sa nepodarilo zrekonštruovať';

  @override
  String get receivedImage_decoderMissing =>
      'Obrázok prijatý — dekódovanie obrázkov je vypnuté';

  @override
  String get receivedImage_evicted => 'Obrázok už nie je uložený';

  @override
  String get receivedImage_retry => 'Skúsiť znova';

  @override
  String get receivedImage_decodeAgain => 'Dekódovať znova';

  @override
  String get receivedImage_openSettings => 'Nastaviť';

  @override
  String get receivedImage_tapToProcess => 'Ťuknutím spracujete';

  @override
  String get receivedImage_save => 'Uložiť obrázok';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Zrekonštruované umelou inteligenciou z $bytes bajtov; jemné detaily sú generované, nie prenášané.';
  }

  @override
  String get receivedImage_packetInfo => 'Informácie o pakete';

  @override
  String get receivedImage_parityRecovered =>
      'Jeden paket bol zrekonštruovaný z paketu na obnovu.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Zrekonštruované za $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Nepodarilo sa uložiť obrázok';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'paketov',
      few: 'pakety',
      one: 'paket',
    );
    return '$bytes bajtov · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds s';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String get map_copyCoordsFromMap => 'Kopírovať súradnice';

  @override
  String get map_coordsCopied => 'Súradnice skopírované';

  @override
  String get appSettings_yandexApiKey => 'Kľúč Yandex Tiles API';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Nenastavené – zobrazuje sa OpenStreetMap';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Zadajte vlastný kľúč z vývojárskeho účtu Yandex. Bezplatná úroveň Tiles API umožňuje až 30 požiadaviek za sekundu. Mapové údaje © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Podpisové tajomstvo Yandex';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Nenastavené – požiadavky odchádzajú bez podpisu';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Voliteľné. Vložte podpisové tajomstvo priradené k vášmu kľúču v konzole Yandex. Pri voliteľnom režime podpisu fungujú aj nepodpísané požiadavky.';

  @override
  String get appSettings_yandexTileScale => 'Rozlíšenie dlaždíc Yandex';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Aktuálne: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Vyššie hodnoty žiadajú tú istú dlaždicu vo väčšej veľkosti — ostrejšie na hustých displejoch, ale viac dát a miesta v cache.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Dlaždice mapy od Yandex Maps. Podmienky používania: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Zobraziť značky z...';

  @override
  String get map_markerStyleTitle => 'Štýl značky';

  @override
  String get map_markerStyleColor => 'Farba výplne';

  @override
  String get map_markerStyleIcon => 'Ikona';

  @override
  String get map_removeMarkerForEveryone => 'Odstrániť pre všetkých';

  @override
  String get chat_poiRemoved => 'POI odstránený';

  @override
  String get chat_blockSender => 'Blokovať odosielateľa';

  @override
  String get chat_unblockSender => 'Odblokovať odosielateľa';

  @override
  String get chat_senderBlocked => 'odosielateľ zablokovaný';

  @override
  String get chat_blockedSenders => 'Blokovaní odosielatelia';

  @override
  String get chat_blockedSendersEmpty => 'Žiadni blokovaní odosielatelia';

  @override
  String get chat_blockedSendersAllChannels => 'Všetky kanály';

  @override
  String get chat_blockSenderName => 'Meno odosielateľa';

  @override
  String get chat_hideBlockedSenderMessages => 'Skryť riadky správ';

  @override
  String get chat_showBlockedSenderMessages => 'Zobraziť riadky správ';

  @override
  String get imageSend_previewShowAsReceived => 'Zobraziť ako u príjemcov';

  @override
  String get imageSend_previewShowOriginal => 'Zobraziť originál';

  @override
  String get imageSend_previewAsReceived => 'Takto obrázok uvidia príjemcovia';

  @override
  String get imageSend_previewDecodeFailed => 'Nepodarilo sa dekódovať náhľad';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Zobraziť SNR/RSSI posledného skoku v kanáloch';

  @override
  String get repeater_cliClearNeighbors => 'Vymazať zoznam susedov';

  @override
  String get settings_backgroundPermissions =>
      'Znova požiadať o povolenia na beh na pozadí';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Skontrolovať výnimku z optimalizácie batérie a znova o ňu požiadať';

  @override
  String get settings_backgroundPermissionsGranted => 'Povolenie je už udelené';

  @override
  String get chat_selectSendAction => 'Vybrať akciu odoslania';

  @override
  String get chat_sendImageLora => 'Odoslať obrázok cez MeshCore';

  @override
  String get reaction_report => 'Emoji reakcie';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'História správ bola prenesená len čiastočne';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Pri prenose sa nepodarilo obnoviť $histories konverzácií a $messages jednotlivých správ. Zvyšok histórie zostal zachovaný.';
  }

  @override
  String get messageHistoryMigrationManage => 'Spravovať úložisko';

  @override
  String get settings_modSettingsMessageStorage => 'Úložisko správ';

  @override
  String get messageHistoryDatabaseTitle => 'Správa databázy';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Štatistiky, obnova a údržba histórie správ';

  @override
  String get messageHistoryDatabaseOverview => 'Stav databázy';

  @override
  String get messageHistoryDatabasePath => 'Cesta k databáze';

  @override
  String get messageHistoryDatabaseFileSize => 'Veľkosť súboru';

  @override
  String get messageHistoryDatabaseDirectCount => 'Súkromné správy';

  @override
  String get messageHistoryDatabaseChannelCount => 'Správy z kanálov';

  @override
  String get messageHistoryDatabaseReclaimable => 'Možno uvoľniť';

  @override
  String get messageHistoryDatabaseQuarantine => 'Karanténa migrácie';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Odmietnuté záznamy: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty =>
      'Žiadne odmietnuté záznamy';

  @override
  String get messageHistoryDatabaseRetry => 'Zopakovať obnovu';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Znova skontrolovať karanténu aktuálnym parserom a vrátiť opravené správy do histórie.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Obnovené: $restored, zostáva: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Exportovať diagnostiku';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Vytvoriť správu bez textu správ a bez kľúčov kontaktov.';

  @override
  String get messageHistoryDatabaseRecovery => 'Exportovať údaje na obnovu';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Vytvoriť súbor len s odmietnutými záznamami. Môže obsahovať súkromnú komunikáciu.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Export dôverných údajov';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'Súbor na obnovu obsahuje pôvodný text odmietnutých správ a identifikátory konverzácií. Pred odovzdaním komukoľvek ho skontrolujte.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Odstrániť karanténu po exporte?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'Súbor na obnovu je uložený. Odstrániť exportované odmietnuté údaje z databázy?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Odstrániť karanténu';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Odstrániť odmietnuté údaje bez možnosti obnovy.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Odstrániť odmietnuté údaje?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'Po odstránení sa správy z karantény už nebudú dať obnoviť ani exportovať.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Údržba';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Uvoľniť nevyužité miesto';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Postupne vrátiť operačnému systému nevyužité stránky SQLite.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Táto databáza najprv vyžaduje úplný VACUUM.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (úplne prestavať databázu)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Úplne prestavať súbor databázy. Operácia môže trvať a vyžadovať ďalšie voľné miesto.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Úplne prestavať databázu?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Nezatvárajte aplikáciu, kým sa operácia nedokončí. SQLite môže potrebovať ďalšie miesto vo veľkosti súčasnej databázy.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Kopírovať cestu';

  @override
  String get messageHistoryDatabasePathCopied => 'Cesta skopírovaná';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Súbor uložený: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'Súbor odovzdaný systémovej ponuke zdieľania';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Odstránené záznamy: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Operácia dokončená';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Operácia zlyhala: $error';
  }

  @override
  String get settings_supportDevelopment => 'Podporiť vývoj';

  @override
  String get donate_intro =>
      'Ďakujeme, že ste sa zastavili!\nAk sa vám táto modifikácia páči, môžete podporiť jej vývoj darom.';

  @override
  String get donate_tipLinkLabel => 'Odkaz na prepitné:';

  @override
  String get donate_upstreamAuthor =>
      'Autor pôvodného meshcore_open — zjs81 — prijíma dary tu:';

  @override
  String get chat_canvasV4ToolText => 'Text';

  @override
  String get chat_canvasV4TextAlignLeft => 'Vľavo';

  @override
  String get chat_canvasV4TextAlignCenter => 'Na stred';

  @override
  String get chat_canvasV4TextAlignRight => 'Vpravo';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Šírka oblasti: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Veľkosť písma: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Poslať bežnú správu, ak je menšia';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Obnovovať opakovania dlhých paketov';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Rozpoznať kópiu našej kanálovej správy z RX záznamu, skrátenú limitom BLE rámca';

  @override
  String get chat_canvasV4TextSize => 'Veľkosť textu';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Prijatý paket neznámeho podtypu ($namespace, podtyp $subtype verzia $version); možno treba aktualizovať aplikáciu';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Prijatý paket vo formáte, ktorý táto aplikácia nevie prečítať ($namespace); možno treba aktualizovať aplikáciu';
  }

  @override
  String get chat_showWithoutMarkdown => 'Zobraziť bez Markdownu';

  @override
  String get chat_showWithMarkdown => 'Zobraziť s Markdownom';

  @override
  String get channels_scanQrInstructions => 'Namierte kameru na QR kód kanála';

  @override
  String get channels_invalidQrCode => 'Toto nie je QR kód kanála';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Kanál \"$name\" je už pridaný';
  }

  @override
  String get channels_shareQrHint => 'Naskenujte QR kód a pridajte kanál.';

  @override
  String get channels_shareSecretKey => 'Tajný kľúč';

  @override
  String get channels_shareRegionScope => 'Región kanála';

  @override
  String get channels_shareKeyCopied => 'Tajný kľúč skopírovaný';

  @override
  String get channels_shareLinkCopied => 'Odkaz skopírovaný';

  @override
  String get channels_shareQrTapToCopy =>
      'Ťuknutím na QR kód ho skopírujete ako obrázok.';

  @override
  String get channels_shareQrTapToShare =>
      'Ťuknutím na QR kód ho uložíte alebo zdieľate ako obrázok.';

  @override
  String get channels_shareQrImageCopied => 'QR kód skopírovaný ako obrázok';

  @override
  String get channels_shareQrImageFailed =>
      'Obrázok s QR kódom sa nepodarilo pripraviť';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Kanál $name už existuje. Aktualizovať jeho vlastnosti?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Prijímať priame správy bez čakania na prechod celou trasou';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Pozor! Súkromný kľúč uzla sa exportuje do pamäte aplikácie, aby paket dešifrovala sama aplikácia, a nie uzol.';

  @override
  String get settings_modSettingsSuppressPhantomChannels =>
      'Suppress phantom channels';

  @override
  String get adaptiveTxPower => 'Adaptive TX Power';

  @override
  String get adaptiveTxPowerRequiresMinHops =>
      'Enable channel retries by minimum hop count to use this setting.';

  @override
  String get adaptiveTxPowerTarget => 'Increase TX power to';

  @override
  String get adaptiveTxPowerChannelRetries =>
      'Boost the last N channel retries';

  @override
  String get adaptiveTxPowerDirect => 'Use for direct messages';

  @override
  String get adaptiveTxPowerTryLna => 'Try switching LNA';

  @override
  String get messageSentWithTxPowerBoost => 'Sent with boosted TX power';

  @override
  String get messageSentWithTxPowerBoostAndLna =>
      'Sent with boosted TX power and LNA enabled by the app';

  @override
  String get adaptiveTxPowerFloodRetries => 'Boost the last N Flood attempts';

  @override
  String adaptiveTxPowerRecovery(int count, int initial) {
    return 'Radio power is $count dBm. Restore it to $initial dBm?';
  }

  @override
  String get settings_modSettingsSuppressPhantomChannelsDscr =>
      'Ignore messages from unnamed channel slots with an all-zero key.';

  @override
  String get settings_modSettingsDirectEchoRecoveryPrompt =>
      'Zapnúť zrýchlené prijímanie priamych správ?\nNa to sa súkromný kľúč uzla bude načítavať do operačnej pamäte aplikácie.';

  @override
  String get channelPath_incompletePaths => 'Neúplné cesty';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Neúplná cesta $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Kopírovať opačnú trasu';

  @override
  String get channelPath_invertedPathCopied => 'Opačná trasa skopírovaná';

  @override
  String get discoveredContacts_alreadyAdded => 'Uzol je už v kontaktoch';

  @override
  String get chat_floodRegionNode => 'Región uzla';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Región uzla: $region';
  }

  @override
  String get chat_floodRegionNone => 'Bez regiónu';

  @override
  String get chat_stopSending => 'zastaviť odosielanie';

  @override
  String get urlImage_enable => 'Povoliť obrázky z URL';

  @override
  String get urlImage_possible =>
      'Možný obrázok z URL; povoľte ho v Nastaveniach.';

  @override
  String get settings_radioSettingsNotApplied =>
      'Rádio tieto nastavenia neuplatnilo';

  @override
  String get settings_publicKeyCopied => 'Verejný kľúč skopírovaný';

  @override
  String get channels_noFreeSlots => 'Všetky miesta pre kanály sú obsadené';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Neplatná frekvencia (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 až 30 dBm';

  @override
  String get repeater_recvErrors => 'Chyby príjmu';

  @override
  String get room_postsStored => 'Príspevky';

  @override
  String get room_postsPushed => 'Odoslané príspevky';

  @override
  String get repeater_cliRegionLoadActive =>
      'Režim načítania regiónov: pošlite po jednom názve regiónu na riadok, odsadenom medzerami pod jeho nadradeným regiónom (pridaním F za názov povolíte flood). Riadky nedostanú odpoveď. Prázdnym riadkom ukončite a potom príkazom \"region save\" výsledok uložte.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Riadok regiónu, alebo prázdny na ukončenie';

  @override
  String get repeater_cliRegionLoadEnd => '(koniec načítania regiónov)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definuje reťazec regiónov v jednom príkaze: každý názov sa pridá pod predchádzajúci; \"name,parent\" pridá názov a potom pokračuje pod zadaným nadradeným regiónom. Odpovie zoznamom regiónov.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Nastavuje maximálny počet skokov pri preposielaní flood paketov bez priradeného regiónu (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Nastavuje maximálny počet skokov pri preposielaní flood advertov (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Zobrazuje maximálny počet skokov pre flood pakety bez priradeného regiónu.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Zobrazuje maximálny počet skokov pre flood adverty.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Prepína RX zosilnenie (LNA) LoRa front-end modulu. Dosky bez neho odpovedia \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Prepína TX zosilnenie (PA) LoRa front-end modulu. Dosky bez neho odpovedia \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Zobrazuje, či je zapnuté RX zosilnenie LoRa front-end modulu.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Zobrazuje, či je zapnuté TX zosilnenie LoRa front-end modulu.';

  @override
  String get repeater_bridgeNote =>
      'Dostupné len vo firmvéri zostavenom s mostom (RS232 alebo ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Nad 158 bajtov: odoslané najviac $count-krát';
  }

  @override
  String get contacts_notInNodeMemory => 'Nepridaný do pamäte uzla';

  @override
  String get contacts_addToNodeTitle => 'Pridať do pamäte uzla?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return 'Kontakt $contactName pozná iba aplikácia. Na prihlásenie, požiadavky, zdieľanie a správy musí byť v pamäti uzla.';
  }

  @override
  String get contacts_addToNodeFailed => 'Nepodarilo sa pridať do pamäte uzla';

  @override
  String get contacts_addToNodeFull => 'Pamäť uzla je plná';

  @override
  String get channels_shareCopyLink => 'Kopírovať odkaz';

  @override
  String get dataFolder_inUseTitle => 'Priečinok s údajmi sa už používa';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Tento priečinok s údajmi používa iná spustená kópia aplikácie:\n$path\n\nZatvorte tú kópiu a spustite aplikáciu znova.';
  }

  @override
  String get dataFolder_unavailableTitle => 'Priečinok s údajmi nemožno použiť';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'Aplikácia ukladá údaje do tohto priečinka, ale nedokáže ho vytvoriť ani doň zapisovať:\n$path\n\nPresuňte aplikáciu do priečinka, kam máte právo zápisu.';
  }

  @override
  String get dataFolder_missingPath =>
      'Parameter --data-dir neuvádza žiadny priečinok. Píše sa takto: --data-dir=<cesta>.';

  @override
  String get dataFolder_otherFolderHint =>
      'Pri spustení kópie aplikácie jej možno určiť vlastný priečinok s údajmi: --data-dir=<cesta>. Relatívna cesta sa počíta od priečinka aplikácie.';

  @override
  String dataFolder_details(String error) {
    return 'Podrobnosti: $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Našli sa údaje predchádzajúcej inštalácie';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Predtým aplikácia ukladala údaje do systémových priečinkov. Možno ich skopírovať do tohto priečinka s údajmi:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Odkiaľ kopírovať:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Veľkosť: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Veľkosť: prebieha výpočet…';

  @override
  String get dataTransfer_offerCopiedBefore => 'Tieto údaje sa už kopírovali:';

  @override
  String get dataTransfer_offerNote =>
      'Pôvodné priečinky zostanú, ako sú. Pred kopírovaním zatvorte ostatné spustené kópie aplikácie.';

  @override
  String get dataTransfer_copy => 'Kopírovať';

  @override
  String get dataTransfer_startEmpty => 'Začať s prázdnymi údajmi';

  @override
  String get dataTransfer_progressTitle => 'Kopírovanie údajov';

  @override
  String dataTransfer_progress(String copied, String total) {
    return 'Skopírované $copied z $total';
  }

  @override
  String get dataTransfer_progressNote =>
      'Zatvorením okna sa kopírovanie preruší; pri ďalšom spustení sa ponúkne znova.';

  @override
  String get dataTransfer_failedTitle => 'Údaje sa nepodarilo skopírovať';

  @override
  String get dataTransfer_failedBody =>
      'Pôvodné priečinky sa nezmenili. Pri ďalšom spustení sa kopírovanie ponúkne znova; predtým zatvorte ostatné kópie aplikácie.';

  @override
  String get dataCleanup_title => 'Odstrániť staré údaje?';

  @override
  String get dataCleanup_body =>
      'Pri jednom z predchádzajúcich spustení sa údaje skopírovali do tohto priečinka s údajmi. Originály zostali v systémových priečinkoch a možno ich odstrániť, ak je tu všetko na mieste:';

  @override
  String get dataCleanup_note =>
      'Ostatným novým kópiám aplikácie sa tieto údaje už nebudú ponúkať. Zo zdieľaných priečinkov dočasných súborov a dokumentov sa odstránia len súbory skopírované sem.';

  @override
  String get dataCleanup_keep => 'Ponechať';

  @override
  String get dataCleanup_progress => 'Odstraňovanie starých údajov…';

  @override
  String dataCleanup_partial(int count) {
    return 'Niektoré staré priečinky sa nepodarilo vyprázdniť ($count): ich súbory môže držať iná spustená kópia aplikácie. Pri ďalšom spustení sa otázka zopakuje.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Používať aj pre poslednú správu autora';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Vypnuté: odpoveď na poslednú správu autora obsahuje len zmienku. Zapnuté: správne sa spracuje prípad, keď sa posledná správa u vás a u ostatných nezhoduje a ide o rôzne správy.';

  @override
  String get channelPath_deliveryConfirmedPath => 'Doručenie potvrdené cestou';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Pre túto správu zatiaľ neprišlo potvrdenie o doručení alebo sa nepodarilo zistiť trasu.';

  @override
  String get channelPath_deliveredDirectly => 'Doručené priamo, bez opakovačov';

  @override
  String get channelPath_incompletePathsNote =>
      'Pakety priamych správ nesú len zostávajúce skoky, nie celú trasu: každý ďalší opakovač sa odoberie zo zostávajúcej cesty.';

  @override
  String get discoveredContacts_previouslyHeard => 'predtým počuté uzly';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'Režim na pozadí potrebuje: $requirement. Ťuknite na možnosť znova a prejdite na ďalšie povolenie.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'Režim na pozadí je vypnutý, ešte chýba: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications => 'povolenie upozornení';

  @override
  String get map_wardriveRequirementLocationServices =>
      'zapnutá poloha telefónu';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'prístup k polohe „Povoliť vždy“';

  @override
  String get map_wardriveRequirementBattery =>
      'vypnutá optimalizácia batérie pre aplikáciu';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'povolená aktivita na pozadí (bez obmedzenia v nastaveniach batérie)';

  @override
  String get settings_modSettingsSenderNameScale =>
      'Veľkosť mien odosielateľov';

  @override
  String get reviewMode_dialogTitle => 'Vstúpiť do režimu kontroly?';

  @override
  String get reviewMode_dialogBody =>
      'Režim kontroly sa pripojí k simulovanému rádiu s ukážkovými kontaktmi, kanálmi a správami. Skutočné rádio nie je potrebné.';

  @override
  String get reviewMode_confirm => 'Vstúpiť';

  @override
  String get reviewMode_cancel => 'Zrušiť';

  @override
  String get reviewMode_banner => 'Režim kontroly — simulované údaje';

  @override
  String get reviewMode_sendTest => 'Poslať testovaciu správu';

  @override
  String get reviewMode_testSent => 'Čoskoro príde testovacia správa.';

  @override
  String get reviewMode_exit => 'Ukončiť';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Režim kontroly sa nepodarilo spustiť: $error';
  }

  @override
  String get channels_waitForSync =>
      'Kanály sa ešte načítavajú z rádia. Skúste to znova po dokončení synchronizácie.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Názov je príliš dlhý (max. $maxBytes bajtov).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: zadajte hodnotu';
  }

  @override
  String get losMapDetailTooltip => 'Detail mapy';

  @override
  String get losUnitsTooltip => 'Jednotky';

  @override
  String get losDistance => 'Vzdialenosť';

  @override
  String get losClearance => 'Voľný priestor';

  @override
  String get losBlockedBy => 'Blokované';

  @override
  String get losObstruction => 'Prekážka';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance od A';
  }

  @override
  String get losWorstBadge => 'NAJHORŠIA';

  @override
  String losBlockedAmount(Object amount) {
    return 'Blokované $amount';
  }

  @override
  String get losFromA => 'Od A';

  @override
  String get losFromB => 'Od B';

  @override
  String get losElevation => 'Výška';

  @override
  String get losCenterOnMap => 'Vycentrovať na mape';

  @override
  String get losStatusClear => 'Voľné';

  @override
  String get losStatusMarginal => 'Hraničné';

  @override
  String get losStatusBlocked => 'Blokované';

  @override
  String get losStatusCheckingShort => 'Kontrola';

  @override
  String get losStatusNoResult => 'Žiadny výsledok';

  @override
  String get losSelectedPill => 'Vybrané';

  @override
  String get gif_tapToLoad => 'Klepnutím načítate GIF';

  @override
  String get gif_loadFailedRetry =>
      'GIF sa nepodarilo načítať\nKlepnutím skúste znova';

  @override
  String get qr_cameraPermissionDenied =>
      'Povolenie kamery bolo zamietnuté.\nPovoľte prístup ku kamere v nastaveniach.';

  @override
  String get qr_cameraUnsupported =>
      'Kamera nie je na tomto zariadení podporovaná.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Kameru sa nepodarilo spustiť.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'Model obrázkov sa nepodarilo stiahnuť: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Skryť: značka zostane skrytá, kým neopustíte mapu.';

  @override
  String get map_markerRemoveHint =>
      'Odstrániť: značka zostane skrytá, kým ju neobnovíte v ponuke filtra.';

  @override
  String get map_markerRemoved => 'Značka bola odstránená';

  @override
  String get map_restoreRemovedMarkers => 'Obnoviť odstránené značky';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return 'Odstránené: $count';
  }

  @override
  String map_markersRestored(Object count) {
    return 'Obnovené značky: $count';
  }

  @override
  String get map_setLocationConfirmTitle => 'Nastaviť ako vašu polohu?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Váš uzol bude oznamovať túto polohu:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Nastaviť polohu';

  @override
  String get map_locationSetSuccess => 'Poloha uzla bola aktualizovaná';

  @override
  String get map_locationSetFailed =>
      'Zariadenie nepotvrdilo novú polohu. Skúste to znova.';

  @override
  String map_poiClusterTitle(Object count) {
    return 'Značiek tu: $count';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return 'Zdieľané značky: $count. Klepnutím ich zobrazíte.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Vy a značky: $count';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Zdieľaná značka: $label';
  }

  @override
  String map_nodeMarkerSemantics(Object name, Object status, Object type) {
    return '$name, $type, $status';
  }

  @override
  String mapCache_zoomLevel(Object zoom) {
    return 'Priblíženie $zoom';
  }

  @override
  String mapCache_sizeBytes(Object size) {
    return '$size B';
  }

  @override
  String mapCache_sizeKilobytes(Object size) {
    return '$size KB';
  }

  @override
  String mapCache_sizeMegabytes(Object size) {
    return '$size MB';
  }

  @override
  String mapCache_sizeGigabytes(Object size) {
    return '$size GB';
  }

  @override
  String mapCache_downloadCancelled(Object count) {
    return 'Sťahovanie bolo zrušené. Uložených dlaždíc: $count.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Oblasť je príliš veľká';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Táto oblasť vyžaduje $count dlaždíc, čo je viac ako limit $max. Vyberte menšiu oblasť alebo znížte maximálne priblíženie.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Týmto sa z tohto zariadenia vymažú všetky správy v tejto konverzácii. Túto akciu nie je možné vrátiť späť.';

  @override
  String get channels_clearChatConfirm =>
      'Týmto sa z tohto zariadenia vymažú všetky správy v tomto kanáli vrátane prijatých obrázkov. Túto akciu nie je možné vrátiť späť.';

  @override
  String get channels_timeNow => 'teraz';

  @override
  String channels_timeMinutes(Object minutes) {
    return '${minutes}m';
  }

  @override
  String channels_timeHours(Object hours) {
    return '${hours}h';
  }

  @override
  String channels_timeDays(Object days) {
    return '${days}d';
  }

  @override
  String channels_indexChip(Object index) {
    return 'KAN $index';
  }

  @override
  String get reaction_unknownSender => 'Neznámy';

  @override
  String get pathMap_noSelfGpsFix => 'Lokálny uzol nemá GPS fix';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Sledovanie cesty sa nepodarilo odoslať: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Údaje o nadmorskej výške vyžadujú pripojenie k internetu';

  @override
  String get losResultStale => 'Zastarané: výška antény sa zmenila';

  @override
  String losSnrValue(Object snr) {
    return '$snr dB';
  }

  @override
  String losFrequencyValue(Object frequency) {
    return '$frequency MHz';
  }

  @override
  String losKFactorValue(Object kFactor) {
    return 'k=$kFactor';
  }

  @override
  String get losEndpointA => 'A';

  @override
  String get losEndpointB => 'B';

  @override
  String get units_km => 'km';

  @override
  String get units_mi => 'mi';

  @override
  String get units_m => 'm';

  @override
  String get units_ft => 'ft';

  @override
  String get telemetry_loading => 'Načítavajú sa telemetrické údaje…';

  @override
  String telemetry_axisValue(Object x, Object y, Object z) {
    return 'X: $x, Y: $y, Z: $z';
  }

  @override
  String telemetry_colourValue(Object blue, Object green, Object red) {
    return 'R: $red, G: $green, B: $blue';
  }

  @override
  String telemetry_altitudeValueFeet(Object feet) {
    return '$feet ft';
  }

  @override
  String telemetry_distanceValueFeet(Object feet) {
    return '$feet ft';
  }

  @override
  String get settings_notConnectedError =>
      'Nie ste pripojení k rádiu. Pripojte sa a skúste to znova.';

  @override
  String get settings_requiresConnection => 'Na použitie pripojte rádio';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Neplatný výkon TX ($min až $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved =>
      'Nastavenia kontaktu boli uložené';

  @override
  String get settings_batteryToggleHint =>
      'Klepnutím prepnete medzi percentami a napätím';

  @override
  String get settings_publicKeyCopyHint => 'Kopírovať verejný kľúč';

  @override
  String get settings_locationClearHelper =>
      'Ak chcete odstrániť svoju polohu, nechajte obe polia prázdne.';

  @override
  String get settings_locationCleared => 'Poloha bola odstránená';

  @override
  String get settings_regionFetchDiscovering => 'Hľadajú sa blízke opakovače…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Dopytuje sa opakovač $current z $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Zatiaľ nie sú známe žiadne opakovače. Pridajte opakovač medzi kontakty alebo počkajte na jeho oznam a skúste to znova.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Blízke opakovače neodpovedali. Priblížte sa k opakovaču a skúste to znova.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Smerovanie';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Reset Routing Algorithm to Default';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Restore the default route weight settings and message attempt limit';

  @override
  String get appSettings_routingResetToDefault =>
      'Routing algorithm settings reset to default';

  @override
  String get appSettings_imageMessagesSection => 'Obrazové správy';

  @override
  String get appSettings_showApiKey => 'Zobraziť API kľúč';

  @override
  String get appSettings_hideApiKey => 'Skryť API kľúč';

  @override
  String get translation_defaultModelName => 'Model';

  @override
  String translation_downloadProgressBytes(Object current, Object fileName) {
    return '$fileName: $current MB';
  }

  @override
  String translation_downloadProgressTotal(
    Object current,
    Object fileName,
    Object percent,
    Object total,
  ) {
    return '$fileName: $current / $total MB ($percent%)';
  }

  @override
  String translation_downloadedModelDetails(Object size, Object source) {
    return '$size MB • $source';
  }

  @override
  String get repeater_radioDisconnected => 'Rádio je odpojené';

  @override
  String get repeater_radioDisconnectedHint =>
      'Znova sa pripojte k rádiu, aby ste mohli odosielať príkazy, obnovovať alebo ukladať zmeny.';

  @override
  String get repeater_cliSend => 'Odoslať príkaz';

  @override
  String get repeater_cliCopyTranscript => 'Kopírovať prepis';

  @override
  String get repeater_cliShareTranscript => 'Zdieľať prepis';

  @override
  String get repeater_cliTranscriptCopied => 'Prepis bol skopírovaný';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Vymazať históriu príkazov? Túto akciu nie je možné vrátiť späť.';

  @override
  String get repeater_cliSearchCommands => 'Hľadať príkazy';

  @override
  String get repeater_cliNoMatchingCommands => 'Žiadne zodpovedajúce príkazy';

  @override
  String get debugLog_clearConfirm =>
      'Vymazať všetky záznamy denníka? Túto akciu nie je možné vrátiť späť.';

  @override
  String get repeater_unsavedChangesTitle => 'Neuložené zmeny';

  @override
  String get repeater_unsavedChangesMessage =>
      'Máte zmeny, ktoré neboli uložené do opakovača.';

  @override
  String get repeater_discardChanges => 'Zahodiť';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: príkaz bol odoslaný. Opakovač na tento príkaz neodpovedá.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: hodnota $value nie je platná';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'Výkon TX $value je mimo rozsah ($min až $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'Súkromný kľúč musí mať presne $length hexadecimálnych znakov';
  }

  @override
  String get contacts_advertFailed => 'Oznam sa nepodarilo odoslať';

  @override
  String get contacts_manageGroups => 'Spravovať skupiny';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Predpona kľúča $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Pripojené k';

  @override
  String get usbChooseSerialPort => 'Vyberte sériový port';

  @override
  String neighbors_durationSeconds(Object seconds) {
    return '${seconds}s';
  }

  @override
  String neighbors_durationMinutes(Object minutes, Object seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get channels_dataScopeQuestion =>
      'Odstrániť údaje kanála len pre tento uzol alebo v spojenej histórii všetkých uzlov aplikácie?';

  @override
  String get channels_dataScopeThisNode => 'Tento uzol';

  @override
  String get channels_dataScopeAllNodes => 'Všetky uzly';

  @override
  String get chat_historyLinkBanner =>
      'Našla sa história správ kontaktu s rovnakým menom, ale iným kľúčom.';

  @override
  String get chat_historyLinkAttach => 'Pripojiť';

  @override
  String get chat_historyLinkTitle => 'Pripojiť históriu?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'Našla sa história kontaktu s menom „$name“, ale iným kľúčom ($key). Pripojte ju k tomuto rozhovoru, len ak ste si istí, že ide o tú istú osobu, a nie o menovca. Oba kľúče sa potom v aplikácii stanú jedným kontaktom.';
  }

  @override
  String get chat_historyLinked => 'História bola pripojená.';

  @override
  String get scanner_getNodeTitle => 'Potrebujete nový uzol?';

  @override
  String get scanner_getNodeBody =>
      'Veľkosti peňaženky, beží na MeshCore, dvojpásmové GPS, vodotesný, batéria vydrží 5 dní.';

  @override
  String get scanner_getNodeAction => 'Kúpte si ho tu';

  @override
  String get scanner_getNodeDisclosure =>
      'Partnerský odkaz: každý nákup podporuje MeshCore Open.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Sieťová mapa';

  @override
  String get networkMap_uploadTitle => 'Zdieľať, čo počuje moje rádio';

  @override
  String get networkMap_uploadExplanation =>
      'Keď je to zapnuté a rádio je pripojené, aplikácia odosiela na sieťovú mapu MeshCore Open stručný súhrn paketov, ktoré vaše rádio počuje, aby každý videl, aké opakovače existujú a ako sú prepojené. Odosiela typ, trasu, počet skokov, silu signálu a veľkosť každého paketu, ako aj názvy opakovačov a ich približnú polohu z ich vlastných inzerátov. Nikdy neodosiela text správ, kto s kým komunikuje, názvy kanálov, vaše kontakty ani vašu presnú polohu: polohy sa zaokrúhľujú na približne 2 km a aplikácia dostáva nové náhodné ID každý deň.';

  @override
  String get networkMap_whatWeCollect => 'Čo zbierame';

  @override
  String get networkMap_promptTitle => 'Pomôcť budovať sieťovú mapu?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open môže zdieľať, čo vaše rádio počuje, s verejnou sieťovou mapou na map.meshcoreopen.org, aby každý videl, aké opakovače existujú a ako sú prepojené.\n\nNikdy neodosiela text správ, kto s kým komunikuje, názvy kanálov, vaše kontakty ani vašu presnú polohu. Polohy sa zaokrúhľujú na približne 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Môžete to kedykoľvek zmeniť v Nastavenia → Nastavenia aplikácie → Sieťová mapa.';

  @override
  String get networkMap_promptAccept => 'Zdieľať';

  @override
  String get networkMap_promptDecline => 'Nie, ďakujem';

  @override
  String get networkMap_statusOff => 'Vypnuté. Nič sa neodosiela.';

  @override
  String get networkMap_statusWaiting =>
      'Zapnuté. Čaká sa na pripojenie rádia.';

  @override
  String get networkMap_statusNothingSent => 'Zapnuté. Zatiaľ nič neodoslané.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Naposledy odoslané $time. Dnes paketov: $count.';
  }

  @override
  String get networkMap_sourceLocal => 'Lokálna';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Obe';

  @override
  String get networkMap_sourceLocalHint => 'Uzly zachytené vašou rádiostanicou';

  @override
  String get networkMap_sourceOnlineHint => 'Opakovače z online mapy siete';

  @override
  String get networkMap_sourceBothHint =>
      'Uzly vašej rádiostanice a online mapa siete';

  @override
  String get networkMap_zoomInHint =>
      'Priblížte, aby ste videli online sieťovú mapu';

  @override
  String get networkMap_loadFailed =>
      'Online sieťovú mapu sa nepodarilo načítať';

  @override
  String get networkMap_inYourContacts => 'Vo vašich kontaktoch';

  @override
  String get networkMap_status => 'Stav';

  @override
  String get networkMap_statusActive => 'Aktívny za poslednú hodinu';

  @override
  String get networkMap_statusRecent => 'Počuť za posledný deň';

  @override
  String get networkMap_statusStale => 'Dlho nepočuť';

  @override
  String get networkMap_confirmed => 'Potvrdený';

  @override
  String get networkMap_singleSource => 'Jeden zdroj, zatiaľ nepotvrdený';

  @override
  String get networkMap_reports => 'Hlásenia';

  @override
  String get networkMap_locationEstimated =>
      'Približná poloha, odhadnutá podľa toho, kto ho počul';

  @override
  String get networkMap_locationAdvertised =>
      'Približná poloha, z vlastného inzerátu';

  @override
  String get networkMap_heardByRadio => 'Počuté vaším rádiom';

  @override
  String get networkMap_inYourArea => 'Vo vašej oblasti';

  @override
  String get networkMap_farAway => 'Ďaleko. Správa ho nedosiahne.';

  @override
  String get networkMap_addToContacts => 'Pridať do kontaktov';

  @override
  String get networkMap_manage => 'Spravovať';

  @override
  String get networkMap_addedToContacts => 'Pridané do kontaktov';

  @override
  String get networkMap_addFailed => 'Nepodarilo sa pridať do kontaktov';

  @override
  String get networkMap_unnamed => 'Nepomenovaný opakovač';

  @override
  String get channelPath_sendAttemptsLabel => 'Pokusy o odoslanie';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Skryť prepínač stlmenia kanála';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Pauza pred opätovným odoslaním: $seconds s';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pokusov',
      many: '$count pokusu',
      few: '$count pokusy',
      one: '$count pokus',
    );
    return 'Nerozšírilo sa sieťou za $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Odosielateľ';

  @override
  String get channels_senderNameDefault => 'predvolené';

  @override
  String get channels_senderNameTitle => 'Meno odosielateľa';

  @override
  String get channels_senderNameBody => 'Pre tento kanál môžete zmeniť meno.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max bajtov';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Kanál s podpisom MCMP odosiela pod menom uzla.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Vyžaduje firmvér s kódom verzie 13 alebo novším.';

  @override
  String get channels_senderNamePrivateRegion =>
      'Kľúč regiónu je uložený na opakovači, meno preto nemožno zmeniť.';

  @override
  String get channels_senderNameResetBySign =>
      'Meno odosielateľa nastavené pre tento kanál sa obnoví na predvolené.';

  @override
  String get powerSaving_title => 'Úspora energie';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Analyzovať priebeh len pri odosielaní';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Neanalyzuje rádiové rámce pre priebeh priameho doručenia, kým sa nesledujú žiadne odoslania. Príjem správ a potvrdenia o doručení zostávajú zachované.';

  @override
  String get powerSaving_cacheChannelKeyHashes =>
      'Ukladať parametre kanálov do vyrovnávacej pamäte';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Pri spracovaní prichádzajúcich paketov opakovane používa vypočítaný hash nezmeneného kľúča kanála. Overovanie a dešifrovanie správ zostávajú zachované.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Pozastavovať skryté animácie stavu';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Zastavuje bodky odosielania a pulzujúce indikátory mimo viditeľnej oblasti, pod inou obrazovkou a pri neaktívnej aplikácii. Na obrazovke animácia zostáva.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Statické indikátory stavu';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Nahrádza animáciu bodiek odosielania a jemné pulzovanie indikátorov stavu statickými indikátormi, aj na obrazovke. Stavy, počítadlá opakovaní a spracovanie odosielania zostávajú zachované.';

  @override
  String get powerSaving_reduceBlePluginLogs =>
      'Menej diagnostických záznamov Bluetooth';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Obmedzuje diagnostický výstup Bluetooth v systémoch Android, iOS a macOS. Varovania, chyby a záznam rámcov aplikácie zostávajú zachované. Vo Windows, Linuxe a v prehliadači nemá účinok.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Odkladať popisy rámcov v zázname';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Textový popis vytvára, až keď je potrebný na zobrazenie alebo kopírovanie. Údaje rámca a čas záznamu sa ukladajú hneď; obsah záznamu a ochrana súkromných údajov sa nemenia.';

  @override
  String get powerSaving_uiNotificationInterval => 'Interval obnovy rozhrania';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Spája bežné aktualizácie počas prúdu udalostí. Dlhší interval robí zobrazenie menej pohotovým. Spracovanie paketov a potvrdení sa neoneskoruje; zmeny stavu pripojenia si zachovávajú pôvodné okno 50 ms.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'Profil';

  @override
  String get powerSaving_disabled => 'Vypnuté';

  @override
  String get powerSaving_balanced => 'Vyvážený';

  @override
  String get powerSaving_economical => 'Úsporný';

  @override
  String get powerSaving_maximum => 'Maximálna úspora';

  @override
  String get powerSaving_custom => 'Vlastné nastavenia';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Interval rádiovej štatistiky na skrytej obrazovke';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Platí, keď je obrazovka rádiovej štatistiky prekrytá inou obrazovkou alebo aplikácia nie je aktívna. Viditeľná obrazovka sa naďalej obnovuje každú sekundu. Iné funkcie si môžu vyžiadať častejšie aktualizácie.';

  @override
  String get powerSaving_customDescription =>
      'Minimálne hodnoty zachovávajú pôvodné správanie. Vlastné nastavenia sa ukladajú oddelene od hotových profilov.';

  @override
  String get powerSaving_presetDescription =>
      'Hodnoty hotového profilu sú pevné. Ak chcete meniť parametre jednotlivo, vyberte „Vlastné nastavenia“.';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Pozastavovať dopytovanie pre skrytý rádiový indikátor';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Vypína dopytovanie pre indikátor, keď je skrytý, prekrytý inou obrazovkou alebo aplikácia nie je aktívna. Odosielanie správ a iní odberatelia dopytovania si zachovajú potrebné aktualizácie.';

  @override
  String get powerSaving_batteryInterval => 'Interval dopytovania batérie uzla';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Platí pri otvorenej aplikácii aj na pozadí. Prah ticha pre kontrolu spojenia: $minutes min; dlhší interval spomaľuje zistenie mlčiaceho spojenia. Ručná obnova zostáva dostupná.';
  }

  @override
  String get powerSaving_gpsInterval => 'Interval aktualizácie GPS uzla';

  @override
  String get powerSaving_gpsDescription =>
      'Platí pri otvorenej aplikácii aj na pozadí, len ak je na uzle zapnuté GPS. Dlhší interval znižuje aktuálnosť zobrazenej polohy uzla. GPS telefónu a wardrive sa nastavujú samostatne.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Pozastavovať čistenie obrázkov v nečinnosti';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'Čistenie prebieha, len kým existujú nedokončené obrázky alebo dočasne uložené údaje na ochranu pred duplikátmi. Čas čakania na chýbajúce pakety sa nemení.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Pozastavovať skryté GIF';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Zastavuje zobrazovanie snímok GIF mimo viditeľnej oblasti, pod inou obrazovkou a pri neaktívnej aplikácii. Po návrate sa prehrávanie obnoví, ak GIF nebol pozastavený ručne.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Pauza medzi opätovnými pripojeniami na pozadí';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Len BLE a TCP, po prvých šiestich pauzách 1/2/4/8/16/30 sekúnd. Platí pri neaktívnej aplikácii; návrat do aplikácie obnoví bežný rozvrh. Dlhšia pauza môže oddialiť obnovenie spojenia. Čas pripájania sa pripočítava k pauze.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'Povoliť spánok CPU vždy, keď je to možné';

  @override
  String get powerSaving_cpuSleepBle => 'Pri pripojení BLE';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Povoliť zariadeniu spať medzi operáciami. Jednotlivé voľby platia na pozadí; spánok musia povoliť všetky aktívne scenáre. Voľba „Vždy“ platí bez ohľadu na scenár.';

  @override
  String get powerSaving_cpuSleepProxy => 'Pri spustenom companion-proxy';

  @override
  String get powerSaving_cpuSleepTcp => 'Pri pripojení TCP';

  @override
  String get powerSaving_cpuSleepTitle => 'Spánok CPU (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'Pri spustenom wardrive';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Vždy, bez výnimiek';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Úplne uvoľňuje naše zadržania CPU, aj počas operácií. Spánok zariadenia ich môže oddialiť alebo prerušiť. Zadržania Androidu a iných komponentov sa nemenia.';

  @override
  String get powerSaving_blePriorityTitle => 'Režim pripojenia BLE k uzlu';

  @override
  String get powerSaving_blePriorityDescription =>
      'Uplatní sa po opätovnom pripojení k uzlu. Pôvodný režim nežiada žiadnu zmenu; High uprednostňuje rýchlosť, Low power úsporu energie. Skutočné parametre volí Android a uzol; úsporný režim môže spomaliť výmenu údajov.';

  @override
  String get powerSaving_bleOriginal => 'Pôvodný';

  @override
  String get powerSaving_bleBalanced => 'Vyvážený (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Vysoká rýchlosť (High)';

  @override
  String get powerSaving_bleLowPower => 'Úspora energie (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock => 'Neudržiavať Wi-Fi pre TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Povoliť bežnú úsporu energie Wi-Fi pri pripojení TCP k uzlu, aj cez Tailscale. Uplatní sa hneď, na obrazovke aj na pozadí; služba na pozadí a nastavenie spánku CPU zostávajú zachované. Na niektorých zariadeniach sú možné oneskorenia alebo výpadky spojenia.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Obmedziť prepisovanie štatistiky doručenia';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Aktualizovať len zmenenú časť uloženej štatistiky doručenia. Obsah a poradie sa nemenia, zápis sa dodatočne neodkladá.';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS: udržanie na pozadí';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Experimentálne parametre vstavaného udržania TCP na pozadí. Dostupné cez „Vlastné nastavenia“; pôvodné hodnoty zachovávajú súčasné správanie. Ochrana snímok a GPU zostáva zapnutá.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Pozastavovať plánovanie snímok UI na pozadí';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Odľahčené spracovanie natívnych hookov';

  @override
  String get powerSaving_iosImmortalizerMode => 'Režim udržania na pozadí';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Štandardný (hooky a tiché audio)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Bez audia (experiment)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Bez tichého audia môže iOS pozastaviť aplikáciu aj doručovanie správ. Nastavenia audia sa zachovajú, ale v tomto režime sa neuplatňujú.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'Vzorkovacia frekvencia súboru ticha';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Pôvodná: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'Podľa skutočného zvukového výstupu';

  @override
  String get powerSaving_iosImmortalizerBuffer =>
      'Preferovaná zvuková vyrovnávacia pamäť I/O';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Požiadavka na iOS, nie zaručené hardvérové trvanie. „Systémová“ ponechá pôvodnú preferenciu. Prijatú hodnotu nájdete v diagnostike.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'Systémová (pôvodná preferencia)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Dĺžka slučky ticha';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Pôvodne 1 sekunda. Dlhšia slučka PCM zaberá viac pamäte; úspora batérie zatiaľ nebola preukázaná.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'CLI uzla: $nodeName';
  }

  @override
  String get companionCli_description => 'Servisná konzola pripojeného uzla';

  @override
  String get companionCli_noNode => 'Nie je vybraný žiadny uzol';

  @override
  String get companionCli_localOnly =>
      'Príkazy sa vykonávajú len na aktuálne pripojenom uzle';

  @override
  String get companionCli_sharedHistory => 'Spoločná história s uvedením uzla';

  @override
  String get companionCli_empty =>
      'História konzoly je prázdna. Skúste príkaz ver.';

  @override
  String get companionCli_command => 'Príkaz';

  @override
  String get companionCli_send => 'Vykonať príkaz';

  @override
  String get companionCli_emptyReply => 'Prišla prázdna odpoveď';

  @override
  String get companionCli_unavailable =>
      'Na odosielanie je potrebný pripojený companion s verziou protokolu 14 alebo novšou (MeshCore 1.18+). História zostáva dostupná na prezeranie.';

  @override
  String get companionCli_busy => 'Počkajte na odpoveď na aktuálny príkaz.';

  @override
  String get companionCli_invalidCommand =>
      'Zadajte jeden príkaz bez zalomenia riadka a nulových bajtov, aspoň dva bajty UTF-8.';

  @override
  String get companionCli_tooLong =>
      'Príkaz prekračuje povolenú dĺžku: najviac 172 bajtov UTF-8; parametre set radio najviac 131 bajtov.';

  @override
  String get companionCli_tagExhausted =>
      'Identifikátory požiadaviek CLI sa vyčerpali. Reštartujte aplikáciu a začnite novú bezpečnú reláciu.';

  @override
  String get companionCli_timeout =>
      'Odpoveď neprišla včas. Príkaz sa mohol vykonať; automaticky sa nezopakuje. Spojenie sa obnovuje.';

  @override
  String get companionCli_protocolError =>
      'Uzol alebo proxy požiadavku odmietli.';

  @override
  String get companionCli_disconnected =>
      'Spojenie alebo uzol sa zmenili. Vykonávanie príkazu sa automaticky neobnoví.';

  @override
  String get companionCli_historyError =>
      'Históriu konzoly sa nepodarilo prečítať ani uložiť.';

  @override
  String get companionCli_sendFailed =>
      'Odoslanie príkazu sa nepodarilo potvrdiť. Automaticky sa nezopakuje.';

  @override
  String get cliHistory_temporary =>
      'V prehliadači sa história CLI uchováva len do opätovného načítania stránky. Do nastavení sa neukladá.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Vymazať históriu tejto konzoly pre aktuálny uzol? História ostatných uzlov zostane zachovaná. Vykonávaný príkaz sa nezruší.';

  @override
  String get companionCli_helpNote =>
      'Príkazy sa vykonávajú na pripojenom companion uzle. Ťuknite na príkaz, aby sa vložil, nahraďte parametre <...> a ťuknite na odoslanie. Dostupnosť závisí od firmvéru a dosky.';

  @override
  String get companionCli_helpGetTimezone =>
      'Zobrazuje nastavený posun voči UTC v hodinách.';

  @override
  String get companionCli_helpSetTimezone =>
      'Nastavuje posun voči UTC od −12 do +14 hodín, aj zlomkový.';

  @override
  String get companionCli_helpSetPin =>
      'Nastavuje PIN pre BLE. Po set pin zadajte vlastný číselný PIN.';

  @override
  String get companionCli_helpGetCad =>
      'Zobrazuje, či je zapnutá detekcia aktivity kanála (CAD).';

  @override
  String get companionCli_helpSetCad =>
      'Zapína alebo vypína detekciu aktivity kanála (CAD).';

  @override
  String get companionCli_helpGetRxGain =>
      'Zobrazuje stav zvýšeného zosilnenia príjmu rádiového čipu.';

  @override
  String get companionCli_helpSetRxGain =>
      'Zapína alebo vypína zvýšené zosilnenie príjmu. Vyžaduje podporu ovládača rádiového čipu.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Zobrazuje režim dĺžky hashu cesty flood paketov: 0 — 1 bajt, 1 — 2 bajty, 2 — 3 bajty na skok.';

  @override
  String get companionCli_helpSetTx =>
      'Nastavuje vysielací výkon LoRa v dBm a hneď ho uplatní cez ovládač rádiového čipu.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Tieto príkazy sú dostupné len vo firmvéri zostavenom s rozhraním Wi-Fi. Zmeny nastavení vyžadujú reštart.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Zobrazuje nastavený názov siete Wi-Fi (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Zobrazuje uložené heslo Wi-Fi ako čistý text.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Zobrazuje, či je Wi-Fi povolené v nastaveniach: 0 alebo 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Zobrazuje, či je uzol práve pripojený k Wi-Fi.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Zobrazuje IP adresu uzla vo Wi-Fi alebo že pripojenie chýba.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Nastavuje názov siete Wi-Fi. Na uplatnenie je potrebný reštart.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Nastavuje heslo Wi-Fi. Na uplatnenie je potrebný reštart.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Povoľuje (1) alebo zakazuje (0) Wi-Fi. Na uplatnenie je potrebný reštart.';

  @override
  String get companionCli_helpClearWifi =>
      'Odstraňuje uložený názov siete a heslo Wi-Fi. Na uplatnenie je potrebný reštart.';

  @override
  String get companionCli_helpHardwareTitle => 'Príkazy konkrétnych dosiek';

  @override
  String get companionCli_helpHardwareNote =>
      'Príkazy zosilnenia FEM závisia od dosky a vstupného modulu. Príkazy ventilátora sú dostupné na T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Zobrazuje režim ventilátora, teplotu, stav a čas chladenia na T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Nastavuje režim ventilátora T-Beam 1W: zapnutý, vypnutý alebo automatický.';

  @override
  String get companionCli_helpSetFanLow =>
      'Nastavuje dolný teplotný prah ventilátora v °C: 0–100, pod fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Nastavuje horný teplotný prah ventilátora v °C: nad fan.lo, najviac 120.';

  @override
  String get updates_automaticCheck => 'Kontrolovať aktualizácie na GitHube';

  @override
  String get updates_check => 'Skontrolovať aktualizácie';

  @override
  String get updates_checking => 'Kontrolujú sa aktualizácie…';

  @override
  String get updates_available => 'Je dostupná aktualizácia! Otvoriť vydania…';

  @override
  String get updates_found =>
      'Je dostupná nová verzia! Ťuknutím otvoríte stránku vydaní.';

  @override
  String get updates_notFound => 'Nenašli sa žiadne aktualizácie';

  @override
  String get updates_failed => 'Nepodarilo sa skontrolovať aktualizácie';

  @override
  String get updates_commitUnknown => 'neuvedené';

  @override
  String get updates_errorMissingCommit =>
      'Táto zostava neobsahuje úplný SHA commitu aplikácie.';

  @override
  String get updates_errorUnknownCommit =>
      'Commit nainštalovanej zostavy nie je dostupný v repozitári GitHub.';

  @override
  String get updates_errorDiverged =>
      'Histórie nainštalovanej zostavy a vydania sa rozišli; nedá sa určiť, ktoré je novšie.';

  @override
  String get updates_errorNetwork =>
      'GitHub je nedostupný. Skontrolujte internetové pripojenie.';

  @override
  String get updates_errorTimeout => 'GitHub neodpovedal v stanovenom čase.';

  @override
  String get updates_errorRateLimit =>
      'GitHub dočasne obmedzil požiadavky. Skúste to neskôr.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub vrátil chybu HTTP $code.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub vrátil neplatné údaje vydania alebo commitu.';

  @override
  String get updates_errorStorage =>
      'Nepodarilo sa uložiť stav kontroly aktualizácií.';

  @override
  String get updates_errorBrowser =>
      'Nepodarilo sa otvoriť stránku vydaní v prehliadači.';

  @override
  String get notification_lowBatteryTitle => 'Nízka úroveň batérie';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Batéria zariadenia $deviceName: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Nastavenia rádia boli použité, ale uzol nepotvrdil novú veľkosť hashu trasy';

  @override
  String get channels_notificationSettings => 'Nastavenia notifikácií';

  @override
  String get channels_notifyAll => 'Všetky správy';

  @override
  String get channels_notifyMentionsOnly => 'Iba zmienky';

  @override
  String get channels_notifyNone => 'Stíšené';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Upozornenia: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Túto predponu zdieľa viacero kontaktov. Názov je iba odhad; akcie kontaktu pre tento záznam nie sú dostupné.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Ťuknutím na ďalšie uzly pridajte skoky, vyberte, ako sa sledovanie vráti, a potom ťuknite na Spustiť sledovanie cesty.';

  @override
  String get manualTrace_title => 'Trace by hop hashes';

  @override
  String get manualTrace_hashes => 'Hop hashes';

  @override
  String get manualTrace_invalidHashes =>
      'Enter valid hexadecimal hashes of the same width (1, 2 or 3 bytes each).';

  @override
  String get manualTrace_requestTooLong =>
      'This trace exceeds the radio request limit. Remove hops or choose As entered.';

  @override
  String get manualTrace_unresolvedHop =>
      'Each 3-byte hash must match a unique known relay.';

  @override
  String get map_pathTraceModeRoundTrip => 'Tam a späť';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Sledovanie prejde cez tieto skoky a vráti sa rovnakou cestou.';

  @override
  String get map_pathTraceModeAsEntered => 'Podľa zadania';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Sledovanie presne prejde cez tieto skoky. Skoky späť k sebe pridajte sami.';

  @override
  String get map_pathTraceViewLast => 'Zobraziť posledný výsledok';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'Rádio odstránenie nepotvrdilo. Kontakt nebol odstránený.';

  @override
  String get contacts_removeAutoAddNote =>
      'Vaše rádio tento typ kontaktu pridáva automaticky, preto sa vráti pri jeho ďalšom inzeráte. Ak ho chcete ponechať odstránený, vypnite automatické pridávanie v nastaveniach kontaktov.';

  @override
  String get appSettings_ipfsImageLinks => 'IPFS provider configuration';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Upload for url Images (or Files) via IPFS provider and default gateway to receive';

  @override
  String get appSettings_publicIpfsGateway => 'Public gateway';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Deactivated';

  @override
  String get appSettings_ipfsGatewayIpfsIo => 'ipfs.io';

  @override
  String get appSettings_ipfsGatewayPinata => 'Pinata';

  @override
  String get appSettings_ipfsGatewayFilebase => 'Filebase';

  @override
  String get appSettings_ipfsGatewayCustom => 'Custom (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Upload provider';

  @override
  String get appSettings_uploadIpfsGateway => 'Upload gateway';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Gateway to share Image or File as url-link. Leave empty to use ipfs: format, which may not be opened by other clients.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Upload endpoint';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'The API endpoint used to upload files';

  @override
  String get appSettings_uploadIpfsApiKey => 'Upload API key';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'Public gateway downloads ipfs: format images. Upload gateway is used to generate share links for uploaded url images or files.';

  @override
  String get chat_sendImageIpfs => 'Send image or file via IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'IPFS upload failed: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Configure an IPFS upload provider in App Settings first.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'The selected file is empty.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'The IPFS upload endpoint must be a full http:// or https:// address. Check it in App Settings.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata needs an API key or JWT. Add it in App Settings.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase needs an API token. Add it in App Settings.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'The Kubo upload endpoint must end with /api/v0/add. Check it in App Settings.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Not enough room for the image link. Shorten your message, then try again.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Image link added, but the message is now too long. Shorten it before sending.';

  @override
  String get urlImage_disabledInAppSettings => 'Turned off in app settings';

  @override
  String get appSettings_loadLinkImages => 'Load images from links';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Show pictures from links in messages. Loading an image shares your IP address with the site that hosts it.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Show link images in all chats by default';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Load link images in every chat unless you turned them off there. This shares your IP address with image hosts in every chat.';

  @override
  String get channels_scanQrCodeDesc =>
      'Pripojte sa ku kanálu alebo komunite pomocou QR kódu.';

  @override
  String get channels_joinChannelTitle => 'Pripojiť sa ku kanálu';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Pridať „$name“ do vášho rádia?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '„$name“ je už vo vašom rádiu';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Aktualizovať polohu';

  @override
  String get map_locationUpdated => 'Poloha aktualizovaná';

  @override
  String map_locationNotShared(String name) {
    return '$name odpovedal bez polohy';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Žiadna odpoveď od $name';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Maximálny počet skokov flood pre advert';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maximálny počet skokov, ktoré môže prejsť rozosielaný advert (0-64, predvolene 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Maximálny počet skokov flood bez regiónu';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maximálny počet skokov pre flood bez regiónu (0-64, predvolene 64). Nízka hodnota, napríklad 3, udrží premávku bez regiónu lokálnu.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Rovnaké ako flood max';

  @override
  String get repeater_rxDelay => 'Oneskorenie príjmu';

  @override
  String get repeater_rxDelayHelper =>
      'Pozdrží flood pakety zachytené so slabým signálom pred preposlaním, aby cesty so silným signálom išli prvé a odosielalo sa menej duplikátov (0-20, 0 to vypne).';

  @override
  String get repeater_cad => 'Detekcia aktivity kanála';

  @override
  String get repeater_cadHelper =>
      'Pred vysielaním počúva, či na kanáli nie je aktivita, a počká, kým je kanál obsadený. Funguje spolu s hranicou rušenia.';

  @override
  String get repeater_adcMultiplier => 'Kalibrácia napätia batérie';

  @override
  String get repeater_adcMultiplierHelper =>
      'Násobiteľ pre meranie napätia batérie (0-10). 0 použije predvolenú hodnotu dosky.';

  @override
  String get repeater_boardSupportNote =>
      'Nie každá doska to podporuje. Nepodporované dosky zmenu odmietnu.';

  @override
  String get repeater_extraSf => 'Ďalšie spreading faktory';

  @override
  String get repeater_extraSfHelper =>
      'Až 3 ďalšie spreading faktory, na ktorých sa súčasne počúva, oddelené čiarkami (napríklad 9,10). Ak chcete vypnúť, nechajte prázdne.';

  @override
  String get repeater_lr2021Only =>
      'Len pre opakovače s rádiom LR2021. Ostatné opakovače toto nastavenie nemajú a odmietnu ho.';

  @override
  String get chatBackground_choosePicture => 'Vybrať obrázok';

  @override
  String get chatBackground_fade => 'Vyblednutie';

  @override
  String get chatBackground_none => 'Žiadne';

  @override
  String get chatBackground_picture => 'Obrázok';

  @override
  String get chatBackground_pictureFailed =>
      'Tento obrázok sa nepodarilo použiť';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Vaša téma „$name“ nastavuje pozadie v každom chate. Vypnite to v téme, ak chcete použiť toto.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Len pre tento chat';

  @override
  String get chatBackground_title => 'Pozadie chatu';

  @override
  String get themes_accent => 'Zvýraznenie';

  @override
  String get themes_accentHelp =>
      'Tlačidlá, zvýraznenia a vaše bubliny v chate';

  @override
  String get themes_background => 'Pozadie';

  @override
  String get themes_backgroundHelp => 'Tmavé pozadie vytvorí tmavú tému';

  @override
  String get themes_builtIn => 'Vstavané';

  @override
  String get themes_chatBackground => 'Pozadie chatu';

  @override
  String get themes_chatBackgroundEverywhere => 'Použiť v každom chate';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Nahradí aj pozadia nastavené v jednotlivých chatoch';

  @override
  String get themes_chatBackgroundHelp =>
      'Zobrazuje sa v chatoch, ktoré nemajú vlastné pozadie';

  @override
  String get themes_codeCopied => 'Kód témy skopírovaný';

  @override
  String get themes_copyCode => 'Kopírovať kód témy';

  @override
  String themes_copyName(String name) {
    return '$name – kópia';
  }

  @override
  String get themes_create => 'Vytvoriť tému';

  @override
  String get themes_customize => 'Upraviť kópiu';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Štandardné farby, riadi sa nastavením Svetlý / Tmavý';

  @override
  String themes_deleteConfirm(String name) {
    return 'Odstrániť tému „$name“?';
  }

  @override
  String get themes_editTitle => 'Upraviť tému';

  @override
  String get themes_exportAll => 'Exportovať moje témy';

  @override
  String get themes_exportFailed => 'Témy sa nepodarilo exportovať';

  @override
  String get themes_exportFile => 'Exportovať do súboru';

  @override
  String get themes_hexColor => 'Hexadecimálna farba';

  @override
  String get themes_iconChanged => 'Zmenené';

  @override
  String get themes_iconPictureFailed => 'Tento obrázok sa nepodarilo použiť';

  @override
  String get themes_iconRepeater => 'Opakovače';

  @override
  String get themes_iconReset => 'Použiť predvolenú ikonu';

  @override
  String get themes_iconRoom => 'Miestnosti';

  @override
  String get themes_iconSend => 'Tlačidlo odoslať';

  @override
  String get themes_iconSensor => 'Senzory';

  @override
  String get themes_iconUsePicture => 'Použiť obrázok';

  @override
  String get themes_icons => 'Ikony';

  @override
  String get themes_iconsHelp =>
      'Ťuknite na ikonu a zamente ju za inú ikonu alebo vlastný obrázok';

  @override
  String get themes_import => 'Importovať tému';

  @override
  String get themes_importFile => 'Importovať zo súboru';

  @override
  String get themes_importFileNone => 'V tomto súbore sa nenašli žiadne témy';

  @override
  String themes_importFileResult(int count) {
    return 'Importované témy: $count';
  }

  @override
  String get themes_importHint => 'Vložte kód témy';

  @override
  String get themes_importInvalid => 'Toto nie je platný kód témy';

  @override
  String themes_imported(String name) {
    return 'Pridaná téma „$name“';
  }

  @override
  String get themes_lowContrast =>
      'Farba zvýraznenia je na tomto pozadí zle viditeľná';

  @override
  String get themes_mapMarkers => 'Značky na mape';

  @override
  String get themes_mapMarkersHelp =>
      'Zamente značky uzlov a vašej polohy na mape';

  @override
  String get themes_myThemes => 'Moje témy';

  @override
  String get themes_myThemesEmpty =>
      'Vytvorte si vlastnú tému výberom pozadia a farby zvýraznenia.';

  @override
  String get themes_name => 'Názov';

  @override
  String get themes_nameRequired => 'Pomenujte svoju tému';

  @override
  String get themes_newTitle => 'Nová téma';

  @override
  String get themes_pasteCode => 'Vložiť kód témy';

  @override
  String get themes_preview => 'Náhľad';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'Je dnes večer niekto v sieti?';

  @override
  String get themes_previewOutgoing => 'Počujem hlasno a zreteľne!';

  @override
  String get themes_previewSwitch => 'Upozornenia';

  @override
  String get themes_saveAndUse => 'Uložiť a použiť';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Témy';

  @override
  String get appSettings_holidayAnimations => 'Sviatočné animácie správ';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Netopiere, moriak, Santa alebo ohňostroj, keď niekto pošle sviatočné želanie';

  @override
  String get themes_holidays => 'Sviatky';

  @override
  String get themes_holidayAutoSwitch => 'Prepínať automaticky';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Používa tému každého sviatku od 17 dní pred ním až do samotného dňa';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Téma $holiday je zapnutá automaticky. Vaša vlastná téma sa vráti po sviatku.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Zapnuté automaticky';

  @override
  String get holidayGreeting_halloween =>
      'Veselý Halloween|Šťastný Halloween|Veselého Halloweenu|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Šťastný Deň vďakyvzdania|Šťastný Deň vďaky|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Veselé Vianoce|Šťastné a veselé Vianoce|Príjemné Vianoce|Požehnané Vianoce|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Šťastný Nový rok|Úspešný nový rok|Happy New Year';

  @override
  String get messageFilter_title => 'Message filter';

  @override
  String get messageFilter_enabled => 'Filter messages';

  @override
  String get messageFilter_enabledSubtitle =>
      'Applies to incoming channel messages';

  @override
  String get messageFilter_displayTitle => 'Filtered messages';

  @override
  String get messageFilter_displayHide => 'Hide filtered rows completely';

  @override
  String get messageFilter_displayHideHelp =>
      'Review loaded filtered messages from the channel menu.';

  @override
  String get messageFilter_rulesSection => 'Your rules';

  @override
  String get messageFilter_rulesScope => 'Rule changes apply to new messages.';

  @override
  String get messageFilter_addRule => 'Add rule';

  @override
  String get messageFilter_editRule => 'Edit rule';

  @override
  String get messageFilter_rulePattern => 'Word, phrase, name or MCMP key';

  @override
  String get messageFilter_ruleWhere => 'Look in';

  @override
  String get messageFilter_ruleFieldText => 'Message text';

  @override
  String get messageFilter_ruleFieldSender => 'Sender name';

  @override
  String get messageFilter_ruleFieldBoth => 'Text and sender';

  @override
  String get messageFilter_ruleMatch => 'Match';

  @override
  String get messageFilter_ruleMatchContains => 'Contains';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Whole word';

  @override
  String get messageFilter_ruleMatchExact => 'Exact';

  @override
  String get messageFilter_filteredMessagesEmpty =>
      'No filtered messages in the loaded history.';

  @override
  String get messageFilter_ghostSingle => 'Hidden message · Tap to view';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hidden messages · Tap to view',
      one: '$count hidden message · Tap to view',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_reasonManual => 'Marked as spam';

  @override
  String get messageFilter_notSpam => 'Not spam';

  @override
  String get messageFilter_markSpam => 'Mark as spam';

  @override
  String get messageFilter_filterSender => 'Filter this sender';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Hide messages from anyone named “$name” in channels where the filter is on?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Filter messages like this…';

  @override
  String get messageFilter_currentChannelToggle =>
      'Filter messages in this channel';

  @override
  String get messageFilter_ruleSaved => 'Rule saved';

  @override
  String get messageFilter_channelToggle => 'Filter messages in these channels';

  @override
  String get messageFilter_ghostIconTooltip => 'Hidden by your message filter';

  @override
  String get messageFilter_saveError =>
      'Could not save the message filter change.';

  @override
  String get messageFilter_loadOlder => 'Load older messages';

  @override
  String get messageFilter_automaticSection => 'Automatic checks';

  @override
  String get messageFilter_duplicates => 'Repeated publications';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'The same text posted again or by several senders.';

  @override
  String get messageFilter_repeatSends => 'Sends to count as a repeat';

  @override
  String messageFilter_repeatSendsSubtitle(int count) {
    return 'Flag send $count and later sends of the same text by one sender, with gaps of up to 10 minutes.';
  }

  @override
  String get messageFilter_repeatedCharacters => 'Repeated characters';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Runs of 20 or more identical characters. Spaces and digits are ignored.';

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Filtered: repeated characters';

  @override
  String get messageFilter_reasonDuplicate => 'Filtered: repeated publication';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Filtered: the same text from several senders';

  @override
  String get messageFilter_learning => 'Learn from spam feedback';

  @override
  String get messageFilter_learningHelp =>
      'Uses a local model. Only manual feedback is saved.';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Manual examples: $spam spam, $notSpam not spam';
  }

  @override
  String get messageFilter_resetLearning => 'Reset learning';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Clear the examples and reset the learned model? Your rules and message history are kept.';

  @override
  String get messageFilter_reasonLearned =>
      'Filtered: similar to messages marked as spam';

  @override
  String get messageFilter_learningSqlHelp =>
      'Uses a local model and one SQLite training pool for all nodes.';

  @override
  String get messageFilter_enableLearningPrompt =>
      'To use the spam filter fully, enable learning. Enable it now?';

  @override
  String get quickActions_title => 'Quick actions';

  @override
  String get quickActions_settings => 'Configure widgets';

  @override
  String get quickActions_configure => 'Configure';

  @override
  String get quickActions_buttonDisplay => 'Header button';

  @override
  String get quickActions_showInMainHeader => 'Show in main header';

  @override
  String get quickActions_showInChannelHeader => 'Show in channels';

  @override
  String get quickActions_showInContactHeader => 'Show in contacts';

  @override
  String get quickActions_icon => 'Icon';

  @override
  String get quickActions_updateInterval => 'Refresh interval';

  @override
  String quickActions_intervalSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get quickActions_noise => 'Noise level';

  @override
  String get quickActions_extraHops => 'Extra hops';

  @override
  String get quickActions_retries => 'Resend messages';

  @override
  String get quickActions_discover => 'Discovery';

  @override
  String get quickActions_companionProxy => 'Companion proxy';

  @override
  String get quickActions_tcpProxy => 'TCP proxy';

  @override
  String get quickActions_bleProxy => 'BLE proxy';

  @override
  String get quickActions_radioNoise => 'Noise floor';

  @override
  String get quickActions_radioTxPower => 'Radio TX power';

  @override
  String get quickActions_radioStats => 'Radio statistics';

  @override
  String get quickActions_sensors => 'View sensors';

  @override
  String get quickActions_readChannels => 'Read channels';

  @override
  String get quickActions_readDirect => 'Read direct chats';

  @override
  String get quickActions_readAll => 'Read everything';

  @override
  String get quickActions_channelIndices => 'Channel indices';

  @override
  String get quickActions_keys => 'Manage keys';

  @override
  String get quickActions_cliCommand => 'CompanionCLI command';

  @override
  String get quickActions_sendChannel => 'Send to channel';

  @override
  String get quickActions_name => 'Button name';

  @override
  String get quickActions_text => 'Text';

  @override
  String get quickActions_required => 'Enter a value.';

  @override
  String get quickActions_channelMissing =>
      'The channel name must match exactly one channel on the connected radio.';

  @override
  String get quickActions_failed => 'Could not complete the action.';

  @override
  String get quickActions_empty => 'Enable actions in widget settings.';

  @override
  String get extraKeys_settingsTitle => 'Additional identities';

  @override
  String get extraKeys_manage => 'Manage additional private keys';

  @override
  String get extraKeys_setPassword => 'Set a password';

  @override
  String get extraKeys_invalidPassword => 'Enter matching passwords.';

  @override
  String get extraKeys_unlockError =>
      'Could not unlock the keys. Check the password.';

  @override
  String get extraKeys_actionError => 'Could not complete the key action.';

  @override
  String get extraKeys_importNodeNever => 'Never for this node';

  @override
  String get extraKeys_importNodePromptEnabled =>
      'Ask to save the node’s private key on connection for later offline use';

  @override
  String get extraKeys_clearImportNodeBlocks =>
      'Clear the list of nodes with blocked key requests';

  @override
  String get extraKeys_importNodeBlocksCleared =>
      'List cleared. Key requests will resume on future connections.';

  @override
  String get extraKeys_importNodePrompt =>
      'Save the node’s private key and name in the key list so you can receive messages addressed to it while it’s disconnected and send direct messages on its behalf?';

  @override
  String get extraKeys_nodeExportUnavailable =>
      'This firmware does not allow exporting the node’s private key.';

  @override
  String get extraKeys_advertise => 'Send Flood advert';

  @override
  String get extraKeys_deleteConfirm => 'Delete this private key from the app?';

  @override
  String get extraKeys_publicKey => 'Public key';

  @override
  String get extraKeys_name => 'Key name';

  @override
  String get extraKeys_privateKey => 'Private key';

  @override
  String get extraKeys_generate => 'Generate private key';

  @override
  String get extraKeys_encrypted =>
      'The key will be stored encrypted in the app.';

  @override
  String get extraKeys_invalidKey =>
      'Enter a valid name and a 64-byte MeshCore private key.';

  @override
  String get extraKeys_rememberUnlock => 'Remember unlock on this device';

  @override
  String get extraKeys_loadOlder => 'Load older messages';

  @override
  String get extraKeys_locked => 'Key unavailable';

  @override
  String get extraKeys_roomLoginFailed =>
      'Could not confirm posting access for this key. Check the room password and connection.';

  @override
  String get themes_mcoaHeading => 'MCOa settings:';

  @override
  String get themes_mcoaInterface => 'Interface';

  @override
  String get themes_mcoaIncoming => 'Incoming';

  @override
  String get themes_mcoaOutgoing => 'Outgoing';

  @override
  String get themes_mcoaOptions => 'MCOa settings';

  @override
  String get themes_mcoaStatusBar => 'Status bar color';

  @override
  String get themes_mcoaHeader => 'Header color';

  @override
  String get themes_mcoaHeaderText => 'Header text color';

  @override
  String get themes_mcoaQuoteBackground => 'Quote background';

  @override
  String get themes_mcoaQuoteText => 'Quote text';

  @override
  String get themes_mcoaMentionBorder => 'Mention border';

  @override
  String get themes_mcoaMentionBackground => 'Mention background';

  @override
  String get themes_mcoaMentionText => 'Mention text color';

  @override
  String get themes_mcoaAccent2 => 'Accent color 2 (button text, etc.)';

  @override
  String get themes_mcoaDpi => 'DPI scale, %';

  @override
  String get themes_mcoaSenderSize => 'Sender name size, %';

  @override
  String get themes_mcoaIncomingBorder => 'Incoming message border';

  @override
  String get themes_mcoaIncomingBackground => 'Incoming message background';

  @override
  String get themes_mcoaIncomingText => 'Incoming message text';

  @override
  String get themes_mcoaIncomingBadges => 'Incoming message badges';

  @override
  String get themes_mcoaOutgoingBorder => 'Outgoing message border';

  @override
  String get themes_mcoaOutgoingBackground => 'Outgoing message background';

  @override
  String get themes_mcoaOutgoingText => 'Outgoing message text';

  @override
  String get themes_mcoaOutgoingBadges => 'Outgoing message badges';

  @override
  String get themes_mcoaOpacity => 'Opacity';

  @override
  String get themes_mcoaComposerBackground => 'Composer background';

  @override
  String get themes_mcoaComposerActionIcon => 'Chat actions icon color';

  @override
  String get themes_mcoaComposerInputBorder => 'Input border';

  @override
  String get themes_mcoaComposerInputBackground => 'Input background';

  @override
  String get themes_mcoaComposerInputHint => 'Input placeholder';

  @override
  String get themes_mcoaComposerInputText => 'Input text';

  @override
  String get themes_mcoaComposerSendBackground => 'Send button background';

  @override
  String get themes_mcoaComposerSendIcon => 'Send icon color';

  @override
  String get themes_mcoaComposerCounter => 'Byte counter color';

  @override
  String get themes_mcoaComposerCounterWarning =>
      'Byte counter color (almost full)';

  @override
  String get themes_mcoaComposerCounterError => 'Byte counter color (exceeded)';

  @override
  String get themes_mcoaHopBorder => 'Hop counter: border';

  @override
  String get themes_mcoaHopBackground => 'Hop counter: background';

  @override
  String get themes_mcoaHopText => 'Hop counter: text';

  @override
  String get themes_mcoaIncomingSenderName => 'Sender name';

  @override
  String get themes_mcoaLink => 'Link color';

  @override
  String get themes_mcoaMetadataBackground => 'Metadata background';

  @override
  String get themes_mcoaMetadataTopPadding => 'Metadata inner padding';

  @override
  String get themes_mcoaSearchBorder => 'Search: border';

  @override
  String get themes_mcoaSearchContactsBackground =>
      'Search: background (contacts)';

  @override
  String get themes_mcoaSearchBackground => 'Search: background';

  @override
  String get themes_mcoaSearchText => 'Search: text';

  @override
  String get themes_mcoaSearchHintIcons => 'Search: placeholder and icons';

  @override
  String get themes_mcoaChats => 'Chats';

  @override
  String get themes_mcoaChatBorder => 'Card border';

  @override
  String get themes_mcoaChatBackground => 'Card background';

  @override
  String get themes_mcoaChatTitle => 'Chat title';

  @override
  String get themes_mcoaChatPreview => 'Message preview';

  @override
  String get themes_mcoaChatIcons => 'Icon color';

  @override
  String get themes_mcoaIndexBorder => 'Index border';

  @override
  String get themes_mcoaIndexBackground => 'Index background';

  @override
  String get themes_mcoaIndexText => 'Index text';

  @override
  String get themes_mcoaIndexDot => 'Index dot';

  @override
  String get themes_mcoaUnreadBackground => 'Unread counter background';

  @override
  String get themes_mcoaUnreadText => 'Unread counter text';

  @override
  String get themes_mcoaContactKey => 'Public key color';

  @override
  String get themes_mcoaPrefixBorder => 'Prefix border';

  @override
  String get themes_mcoaPrefixBackground => 'Prefix background';

  @override
  String get themes_mcoaPrefixText => 'Prefix text';

  @override
  String get themes_mcoaChannelIndices => 'Channel indices';

  @override
  String get themes_mcoaSeparateMetadata => 'Separate metadata';

  @override
  String get themes_mcoaMetadataSpacing => 'Message-to-metadata spacing';

  @override
  String get themes_mcoaSignal => 'Signal color';

  @override
  String get themes_mcoaSenderNameBrightness => 'Sender name brightness';

  @override
  String get extraKeys_ackWithoutPath =>
      'Confirm delivery without sending a route';

  @override
  String get extraKeys_ackWithoutPathHelper =>
      'Do not send PATH with an embedded ACK, to avoid affecting the route saved by the sender; for a flood message, reply with a flood ACK, which the sender may still use to assign a route.';

  @override
  String get backup_officialFormat =>
      'Export in the official MeshCore app format';

  @override
  String get backup_officialFormatHint =>
      'Creates unencrypted JSON. The password does not apply. Only data supported by the official format is included; MCOa settings and additional keys are excluded.';

  @override
  String dataTransfer_portableOfferBody(String target) {
    return 'A previous portable installation has user data beside the application. Copy it into the new user data folder?\n$target';
  }

  @override
  String get messageFilter_senderByKey => 'By verified MCMP key';

  @override
  String get messageFilter_senderByName => 'By sender name';

  @override
  String get messageFilter_senderKeyHelp =>
      'A verified matching key is filtered even after a name change. A different verified key is allowed. Without a verified signature, the sender name is used.';

  @override
  String messageFilter_filterSenderKeyConfirm(String name) {
    return 'Filter messages from “$name” in channels where the filter is on, using their verified MCMP key when available and their name otherwise?';
  }

  @override
  String get messageFilter_ruleFieldMcmpKey => 'MCMP key';

  @override
  String get messageFilter_invalidMcmpKey =>
      'Enter a 64-character hexadecimal public key';

  @override
  String get messageFilter_unblockSender => 'Unblock sender';

  @override
  String get channelRegionFilter_noFilter => 'No filter';

  @override
  String get channelRegionFilter_menu => 'Region filter';

  @override
  String get channelRegionFilter_title => 'Show messages from regions';

  @override
  String get channelRegionFilter_noneAllowed => 'None';

  @override
  String get channelRegionFilter_saveError =>
      'Could not save the region filter';

  @override
  String get channelRegionFilter_unknown => 'Unknown regions';

  @override
  String get themes_mcoaAttention => 'Accent color (Attention)';

  @override
  String get themes_mcoaWarning => 'Accent color (Warning)';

  @override
  String get appSettings_languagePtPt => 'Portugalčina (Portugalsko)';

  @override
  String get receivedImage_syntheticBadge => 'Rekonštruované AI';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Pripájanie…';

  @override
  String get connectSheet_title => 'Pripojiť rádio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Znova sa pripojiť k $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Vybrať rádio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB alebo TCP';

  @override
  String get connectSheet_stopReconnecting => 'Zastaviť pripájanie';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Nedá sa spojiť s $name. Uistite sa, že je zapnuté a nablízku.';
  }

  @override
  String get chat_composerOffline => 'Na odosielanie správ sa pripojte k rádiu';

  @override
  String get backupRestore_bookmarks => 'Bookmarks';

  @override
  String get chat_bookmark => 'Bookmark';

  @override
  String get chat_removeBookmark => 'Remove bookmark';

  @override
  String get chat_showBookmarks => 'Show bookmarks';

  @override
  String get bookmarks_title => 'Bookmarks';

  @override
  String get bookmarks_empty => 'No bookmarked messages';

  @override
  String get bookmarks_channel => 'Channel';

  @override
  String get bookmarks_contact => 'Contact';

  @override
  String get bookmarks_remove => 'Remove bookmark';

  @override
  String get settings_exportBookmarks => 'Export bookmarks to Markdown';

  @override
  String get settings_exportBookmarksSubtitle =>
      'Share or save bookmarked messages as a Markdown file.';

  @override
  String get settings_exportBookmarksSuccess => 'Bookmarks exported.';

  @override
  String get settings_exportBookmarksNoBookmarks => 'No bookmarks to export.';

  @override
  String get bookmarks_saveFailed => 'Could not update bookmarks.';

  @override
  String get settings_modSettingsChannelRouting => 'Manage channel routes';

  @override
  String get settings_modSettingsHistoryDeduplication =>
      'Message history deduplication';

  @override
  String get settings_modSettingsHistoryDeduplicationChannels =>
      'Enabled for channels';

  @override
  String get settings_modSettingsHistoryDeduplicationDescription =>
      'Warning! Messages synchronized from other nodes will be merged into another node’s history if it has already supplied those messages.';

  @override
  String get channels_setRoute => 'Set route';

  @override
  String get channels_routeHint =>
      'The route applies to all data sent to this channel, including images and retries. The last repeater transmits to companions within its radio range; the packet does not continue as a flood. Routed GRP_TXT requires raw-packet support (firmware version code 13 or newer).';

  @override
  String get channels_routeSharedHint =>
      'Saved for this channel across all connected radios, independently of its name and slot.';

  @override
  String get channels_routeInvalid => 'Route unavailable';

  @override
  String get channels_routeInvalidHint =>
      'Channel settings could not be accessed. Try again later.';

  @override
  String get channels_routeSaveFailed => 'Could not save the channel route.';

  @override
  String channels_routeHopLimit(int count) {
    return 'Maximum $count hops for this ID width.';
  }

  @override
  String get channels_routeHistoryConfirmed => 'Last hop heard';

  @override
  String channels_routeWidth(int width) {
    return 'Bytes per hop ID: $width';
  }

  @override
  String get chess_menuGames => 'Šachové hry';

  @override
  String chess_menuGamesCount(int count) {
    return 'Šachové hry ($count)';
  }

  @override
  String get chess_sheetTitle => 'Šach';

  @override
  String get chess_sectionNewGame => 'Nová hra';

  @override
  String get chess_sectionYourGames => 'Vaše hry';

  @override
  String get chess_sectionInvites => 'Otvorené výzvy';

  @override
  String get chess_sectionLive => 'Prebiehajúce hry';

  @override
  String get chess_sectionFinished => 'Dohraté';

  @override
  String get chess_newChallenge => 'Vyzvať niekoho';

  @override
  String get chess_newChallengeSubtitle =>
      'Vyberte niekoho, koho ste nedávno počuli na tomto kanáli';

  @override
  String get chess_newOpenInvite => 'Zverejniť otvorenú výzvu';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Prijať ju môže ktokoľvek na tomto kanáli';

  @override
  String get chess_emptyTitle => 'Zatiaľ žiadne hry';

  @override
  String get chess_emptySubtitle =>
      'Vyzvite niekoho alebo zverejnite otvorenú výzvu. Ktokoľvek na kanáli sa môže pozerať.';

  @override
  String chess_vs(String white, String black) {
    return '$white vs $black';
  }

  @override
  String get chess_unknownPlayer => 'Neznámy';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter vyzýva hráča $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Vaša otvorená výzva';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Vyzvali ste hráča $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Hra s hráčom $name';
  }

  @override
  String get chess_rowStarting => 'Čaká sa na začiatok hry';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Ťah $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name hľadá súpera';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name vás vyzýva';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Čas na ťah: $deadline';
  }

  @override
  String get chess_accept => 'Prijať';

  @override
  String get chess_decline => 'Odmietnuť';

  @override
  String get chess_remove => 'Odstrániť';

  @override
  String get chess_cancelInvite => 'Zrušiť výzvu';

  @override
  String get chess_cancelInviteTitle => 'Zrušiť túto výzvu?';

  @override
  String get chess_sendFailed =>
      'Odoslanie zlyhalo. Skontrolujte spojenie s rádiom.';

  @override
  String chess_challengeSent(String name) {
    return 'Výzva odoslaná hráčovi $name';
  }

  @override
  String get chess_inviteSent => 'Otvorená výzva zverejnená';

  @override
  String get chess_pickOpponent => 'Koho vyzvať';

  @override
  String get chess_noRecentSenders => 'Na tomto kanáli nedávno nikto nepísal.';

  @override
  String get chess_deadlineLabel => 'Čas na ťah';

  @override
  String get chess_deadlineNone => 'Bez limitu';

  @override
  String get chess_deadline15m => '15 minút';

  @override
  String get chess_deadline1h => '1 hodina';

  @override
  String get chess_deadline6h => '6 hodín';

  @override
  String get chess_deadline1d => '1 deň';

  @override
  String get chess_deadline3d => '3 dni';

  @override
  String get chess_colourLabel => 'Vaša farba';

  @override
  String get chess_colourRandom => 'Náhodná';

  @override
  String get chess_colourWhite => 'Biela';

  @override
  String get chess_colourBlack => 'Čierna';

  @override
  String get chess_sendChallenge => 'Odoslať výzvu';

  @override
  String get chess_postInvite => 'Zverejniť výzvu';

  @override
  String get chess_gameGone => 'Táto hra už nie je k dispozícii.';

  @override
  String chess_playerYou(String name) {
    return '$name (vy)';
  }

  @override
  String get chess_toMoveChip => 'Na ťahu';

  @override
  String get chess_statusYourMove => 'Váš ťah';

  @override
  String chess_statusWaiting(String name) {
    return 'Čaká sa na hráča $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Na ťahu: $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Na tento ťah zostáva $time';
  }

  @override
  String get chess_statusOverdue => 'Čas na tento ťah vypršal';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name ponúka remízu';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Šachovnica sa zobrazí s ďalším ťahom.';

  @override
  String get chess_statusUnverified =>
      'Hráči zatiaľ nie sú potvrdení. Vyžiadajte si aktualizáciu a overte ich.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Hráči nepotvrdení: tento telefón výzvu nepočul.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Váš ťah možno neodišiel. Ťuknutím na „Vyžiadať aktualizáciu“ ho odošlete znova.';

  @override
  String get chess_actionResign => 'Vzdať sa';

  @override
  String get chess_actionOfferDraw => 'Ponúknuť remízu';

  @override
  String get chess_actionAcceptDraw => 'Prijať remízu';

  @override
  String get chess_actionClaimTimeout => 'Uplatniť výhru na čas';

  @override
  String get chess_actionNudge => 'Vyžiadať aktualizáciu';

  @override
  String get chess_actionNudgeTooltip =>
      'Požiadať hráčov o opätovné odoslanie posledného ťahu';

  @override
  String get chess_resignConfirmTitle => 'Vzdať sa tejto hry?';

  @override
  String get chess_resignConfirmBody => 'Súper vyhráva.';

  @override
  String get chess_movesTitle => 'Ťahy';

  @override
  String get chess_noMovesYet => 'Zatiaľ žiadne ťahy';

  @override
  String get chess_movesMissed => '(zmeškané)';

  @override
  String get chess_promoteTitle => 'Premeniť na';

  @override
  String get chess_pieceQueen => 'Dáma';

  @override
  String get chess_pieceRook => 'Veža';

  @override
  String get chess_pieceBishop => 'Strelec';

  @override
  String get chess_pieceKnight => 'Jazdec';

  @override
  String get chess_pieceKing => 'Kráľ';

  @override
  String get chess_piecePawn => 'Pešiak';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, biela';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, čierna';
  }

  @override
  String get chess_resultDraw => 'Remíza';

  @override
  String chess_resultWon(String name) {
    return 'Víťazí $name';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Mat';

  @override
  String get chess_endResignation => 'Vzdanie sa';

  @override
  String get chess_endTimeout => 'Na čas';

  @override
  String get chess_endDrawAgreed => 'Remíza dohodou';

  @override
  String get chess_endStalemate => 'Pat';

  @override
  String get chess_endInsufficient => 'Nedostatok materiálu na mat';

  @override
  String get chess_endFiftyMoves => 'Pravidlo 50 ťahov';

  @override
  String get chess_endRepetition => 'Opakovanie pozície';

  @override
  String get chess_endCancelled => 'Výzva zrušená';

  @override
  String get chess_endDeclined => 'Výzva odmietnutá';

  @override
  String get chess_endExpired => 'Výzva vypršala';

  @override
  String get chess_endTaken => 'Prijal ju niekto iný';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days d $hours h';
  }

  @override
  String get chess_notificationSender => 'Šach';

  @override
  String chess_notifyChallenge(String name) {
    return '$name vás vyzýva na hru';
  }

  @override
  String chess_notifyAccepted(String name) {
    return 'Hráč $name prijal vašu hru';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return 'Hráč $name prijal vašu hru. Hráte bielymi, ste na ťahu.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return 'Hráč $name odmietol vašu výzvu';
  }

  @override
  String get chess_notifyTaken => 'Túto hru prijal skôr niekto iný';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Vaša hra sa začala. Hráte bielymi, ste na ťahu.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return 'Hráč $name potiahol $move. Ste na ťahu.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Vaša hra s hráčom $name skončila';
  }

  @override
  String chess_notifyResigned(String name) {
    return 'Hráč $name sa vzdal. Vyhrávate.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name ponúka remízu';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return 'Hráč $name prijal remízu';
  }

  @override
  String chess_notifyTimeout(String name) {
    return 'Hráč $name uplatnil výhru na čas';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name začal šachovú partiu s $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name zahral $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name sa vzdal';
  }

  @override
  String get chess_noticeWatch => 'Sledovať';

  @override
  String get appSettings_gameNotices => 'Herné oznámenia v kanáloch';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Zobrazuje šachové partie v chate kanála. Pri jednom kanáli ich môžete skryť v jeho ponuke. Skrytie partiu nezastaví.';

  @override
  String get channels_gameNotices => 'Herné oznámenia';

  @override
  String get channels_gameNoticesShown => 'Zobrazené v tomto kanáli';

  @override
  String get channels_gameNoticesHidden => 'Skryté v tomto kanáli';

  @override
  String get channels_gameNoticesDefault => 'Podľa nastavenia aplikácie';

  @override
  String get chess_moveConfirmTitle => 'Zahrať tento ťah?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Naozaj chcete zahrať $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Zahrať ťah';

  @override
  String get chatCompression_menuTitle => 'Compression';

  @override
  String get chatCompression_off => 'Off';

  @override
  String chess_noticeInviteReceived(String name) {
    return '$name offers a game of chess';
  }

  @override
  String get chess_noticeInviteSent => 'You sent a request to play chess';

  @override
  String get meshseq_play => 'Play melody';

  @override
  String get meshseq_pause => 'Pause melody';

  @override
  String get meshseq_resume => 'Resume melody';

  @override
  String get meshseq_seek => 'Tap to seek in the melody';

  @override
  String get meshseq_loopOn => 'Repeat enabled';

  @override
  String get meshseq_loopOff => 'Repeat disabled';

  @override
  String get meshseq_draftPreview => 'Listen before sending';

  @override
  String get meshseq_unavailable =>
      'Melody playback is not available on this platform yet';

  @override
  String get meshseq_audioFailed => 'Could not play the melody';

  @override
  String get meshseq_activity =>
      'Melody activity (estimated note and drum levels)';

  @override
  String get meshseq_unknownPacketSize => 'Packet size unknown';

  @override
  String meshseq_packetBytes(int bytes) {
    return '$bytes B';
  }

  @override
  String meshseq_estimatedPacketBytes(int bytes) {
    return '≈$bytes B';
  }
}
