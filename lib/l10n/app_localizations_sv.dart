// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Kontakter';

  @override
  String get nav_channels => 'Kanaler';

  @override
  String get nav_map => 'Karta';

  @override
  String get common_cancel => 'Avbryt';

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
  String get backupRestore_title => 'Säkerhetskopia och återställning';

  @override
  String get backupRestore_subtitle =>
      'Spara eller återställ appdata och radioinställningar';

  @override
  String get backupRestore_import => 'Importera';

  @override
  String get backupRestore_selectImportFile => 'Importera fil';

  @override
  String get backupRestore_password => 'Lösenord (valfritt)';

  @override
  String get backupRestore_items =>
      'Objekt för säkerhetskopiering och återställning';

  @override
  String get backupRestore_locationSettings => 'Platsinställningar';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Privat nyckel (känslig)';

  @override
  String get backupRestore_ipfsKey => 'IPFS API-nyckel (känslig)';

  @override
  String get backupRestore_stadiaMapKey =>
      'API-nyckel för Stadia Maps (känslig)';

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
  String get common_ok => 'Okej';

  @override
  String get common_connect => 'Anslut';

  @override
  String get common_unknownDevice => 'Okänd enhet';

  @override
  String get common_save => 'Spara';

  @override
  String get common_delete => 'Radera';

  @override
  String get common_deleteAll => 'Ta bort alla';

  @override
  String get common_close => 'Stäng';

  @override
  String get common_done => 'Klar';

  @override
  String get common_edit => 'Redigera';

  @override
  String get common_add => 'Lägg till';

  @override
  String get common_settings => 'Inställningar';

  @override
  String get common_disconnect => 'Koppla från';

  @override
  String get common_connected => 'Ansluten';

  @override
  String get common_disconnected => 'Frånkopplad';

  @override
  String get common_create => 'Skapa';

  @override
  String get common_continue => 'Fortsätt';

  @override
  String get common_share => 'Dela';

  @override
  String get common_copy => 'Kopiera';

  @override
  String get common_retry => 'Försök igen';

  @override
  String get common_hide => 'Dölj';

  @override
  String get common_remove => 'Ta bort';

  @override
  String get common_enable => 'Aktivera';

  @override
  String get common_disable => 'Inaktivera';

  @override
  String get common_undo => 'Ångra';

  @override
  String get messageStatus_sent => 'Skickat';

  @override
  String get messageStatus_delivered => 'Levererat';

  @override
  String get messageStatus_pending => 'Skickas';

  @override
  String get messageStatus_failed => 'Misslyckades med att skicka';

  @override
  String get messageStatus_repeated => 'Upprepning hörd';

  @override
  String get messageStatus_failedChannel =>
      'Din radio kunde inte skicka det här meddelandet.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Har inte hörts via tillräckligt många repeatrar ännu. Skickat om $resends av $maxResends gånger.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Skickat, men endast hört tillbaka via $hops av $required repeatrar. Det kan ha kommit längre än din radio kan höra.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Skickat. Kanaler bekräftar inte leverans, så det betyder bara att din radio har skickat det.';

  @override
  String get messageStatus_sentDirect =>
      'Skickat. Väntar på bekräftelse från kontakten.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gånger',
      one: 'en gång',
    );
    return 'Hördes $_temp0. Repeatrar i närheten har vidarebefordrat det.';
  }

  @override
  String get common_reboot => 'Starta om';

  @override
  String get common_loading => 'Laddar...';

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
  String get common_autoRefresh => 'Automatisk uppdatering';

  @override
  String get common_interval => 'Intervall';

  @override
  String get common_default => 'Standard';

  @override
  String get common_clear => 'Rensa';

  @override
  String get common_send => 'Skicka';

  @override
  String get common_apply => 'Verkställ';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Anslut via TCP';

  @override
  String get tcpHostLabel => 'IP-adress';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Ange slutpunkt och anslut';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Ansluter till $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'IP-adress krävs.';

  @override
  String get tcpErrorPortInvalid => 'Porten måste vara mellan 1 och 65535.';

  @override
  String get tcpErrorUnsupported =>
      'TCP-transport fungerar inte på denna plattform.';

  @override
  String get tcpErrorTimedOut => 'TCP-anslutningens tidsgräns överskreds.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Fel vid TCP-anslutning: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Senaste anslutningar';

  @override
  String get tcpBookmarksSetName => 'Ange namn för bokmärke';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'När den är markerad som favorit tas den inte bort från anslutningshistoriken';

  @override
  String get usbScreenTitle => 'Anslut via USB';

  @override
  String get usbScreenSubtitle =>
      'Välj en detekterad seriell enhet och anslut direkt till din MeshCore-nod.';

  @override
  String get usbScreenStatus => 'Välj en USB-enhet';

  @override
  String get usbScreenNote =>
      'USB-seriell kommunikation är aktiv på stödda Android-enheter och på skrivbordsplattformar.';

  @override
  String get usbScreenEmptyState =>
      'Inga USB-enheter hittades. Anslut en och uppdatera.';

  @override
  String get usbErrorPermissionDenied => 'Tillgången via USB nekas.';

  @override
  String get usbErrorDeviceMissing =>
      'Den valda USB-enheten är inte längre tillgänglig.';

  @override
  String get usbErrorInvalidPort => 'Välj en giltig USB-enhet.';

  @override
  String get usbErrorBusy =>
      'En annan förfrågan om USB-anslutning är redan pågående.';

  @override
  String get usbErrorNotConnected => 'Ingen USB-enhet är ansluten.';

  @override
  String get usbErrorOpenFailed =>
      'Misslyckades med att öppna den valda USB-enheten.';

  @override
  String get usbErrorConnectFailed =>
      'Kunde inte ansluta till den valda USB-enheten.';

  @override
  String get usbErrorUnsupported =>
      'USB-seriell kommunikation stöds inte på denna plattform.';

  @override
  String get usbErrorAlreadyActive => 'En USB-anslutning är redan aktiv.';

  @override
  String get usbErrorNoDeviceSelected => 'Ingen USB-enhet valdes.';

  @override
  String get usbErrorPortClosed => 'USB-anslutningen är inte aktiv.';

  @override
  String get usbErrorConnectTimedOut =>
      'Anslutningens tidsgräns överskreds. Se till att enheten har USB Companion-firmware.';

  @override
  String get usbFallbackDeviceName => 'Web Serial-enhet';

  @override
  String get usbStatus_notConnected => 'Välj en USB-enhet';

  @override
  String get usbStatus_connecting => 'Ansluter till USB-enhet...';

  @override
  String get usbStatus_searching => 'Söker efter USB-enheter...';

  @override
  String usbConnectionFailed(String error) {
    return 'Fel vid USB-anslutning: $error';
  }

  @override
  String get scanner_scanning => 'Söker efter enheter...';

  @override
  String get scanner_connecting => 'Ansluter...';

  @override
  String get scanner_disconnecting => 'Anslutning bryts...';

  @override
  String get scanner_notConnected => 'Inte ansluten';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Ansluten till $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Söker efter MeshCore-enheter...';

  @override
  String get scanner_tapToScan =>
      'Tryck på Skanna för att hitta MeshCore-enheter';

  @override
  String scanner_connectionFailed(String error) {
    return 'Anslutning misslyckades: $error';
  }

  @override
  String get scanner_stop => 'Stoppa';

  @override
  String get scanner_scan => 'Skanna';

  @override
  String get scanner_bluetoothOff => 'Bluetooth är avstängt';

  @override
  String get scanner_bluetoothOffMessage =>
      'Vänligen aktivera Bluetooth för att söka efter enheter.';

  @override
  String get scanner_chromeRequired => 'Chrome-webbläsare krävs';

  @override
  String get scanner_chromeRequiredMessage =>
      'Denna webbapplikation kräver Google Chrome eller en Chromium-baserad webbläsare för Bluetooth-stöd.';

  @override
  String get scanner_enableBluetooth => 'Aktivera Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth är inte tillgängligt i webbläsaren. Anslut istället via USB.';

  @override
  String get device_quickSwitch => 'Snabbväxling';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Inställningar';

  @override
  String get settings_deviceInfo => 'Enhetens information';

  @override
  String get settings_appSettings => 'Appinställningar';

  @override
  String get settings_appSettingsSubtitle =>
      'Meddelanden, notiser och kartinställningar';

  @override
  String get settings_nodeSettings => 'Nodinställningar';

  @override
  String get settings_nodeName => 'Nodnamn';

  @override
  String get settings_nodeNameNotSet => 'Inte angivet';

  @override
  String get settings_nodeNameHint => 'Ange nodnamn';

  @override
  String get settings_nodeNameUpdated => 'Namn uppdaterat';

  @override
  String get settings_radioSettings => 'Radioinställningar';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frekvens, effekt, spridningsfaktor';

  @override
  String get settings_radioSettingsUpdated =>
      'Radioinställningarna har uppdaterats';

  @override
  String get settings_regionSettings => 'Regioner';

  @override
  String get settings_regionSettingsSubtitle => 'Hantera sparade regioner';

  @override
  String get settings_regionEmptyExplanation =>
      'Regioner begränsar flood-meddelanden till repeatrar inom ett område. Hämta dem från repeatrar i närheten eller lägg till en med namn.';

  @override
  String get settings_regionFetchFromRepeaters => 'Hämta från repeatrar';

  @override
  String get settings_regionDefault => 'Standardregion';

  @override
  String get settings_regionDefaultSubtitle =>
      'Används av kanaler som saknar egen region';

  @override
  String get settings_regionDefaultNone => 'Ingen';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Radions standard ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Ingen region (utan begränsning)';

  @override
  String get settings_regionRadioDefault => 'Radions standardregion';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Sparas på radion. Floods som skickas utan region använder den, från den här appen och från alla andra appar som är anslutna till radion.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Radions standardregion uppdaterad';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Det gick inte att uppdatera radions standardregion';

  @override
  String get settings_regionManagement_screenTitle => 'Regionhantering';

  @override
  String get settings_regionNameHint => 'Ange regionens namn';

  @override
  String get settings_regionAddRegion => 'Lägg till region';

  @override
  String get settings_regionFetchRegions => 'Hämta regioner från repeatrar';

  @override
  String get settings_regionFetchRegionsFail => 'Inga regioner hittades';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Den här regionen är redan tillagd';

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
  String get settings_regionName => 'Regionens namn';

  @override
  String get settings_regionDeleted => 'Regionen har tagits bort';

  @override
  String get settings_deleteRegion => 'Ta bort region';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Ta bort \"$region\" från listan med regioner?';
  }

  @override
  String get settings_location => 'Plats';

  @override
  String get settings_locationSubtitle => 'GPS-koordinater';

  @override
  String get settings_locationUpdated =>
      'Plats och GPS-inställningar uppdaterade';

  @override
  String get settings_locationBothRequired => 'Ange både latitud och longitud.';

  @override
  String get settings_locationInvalid => 'Ogiltig latitud eller longitud.';

  @override
  String get settings_locationGPSEnable => 'Aktivera GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Aktivera automatiska uppdateringar av platsen med hjälp av GPS.';

  @override
  String get settings_locationIntervalSec => 'Intervall för GPS (sekunder)';

  @override
  String get settings_locationIntervalInvalid =>
      'Intervallet måste vara minst 60 sekunder och mindre än 86400 sekunder.';

  @override
  String get settings_latitude => 'Latitud';

  @override
  String get settings_longitude => 'Längdgrad';

  @override
  String get settings_contactSettings => 'Kontaktinställningar';

  @override
  String get settings_contactSettingsSubtitle =>
      'Inställningar för hur kontakter läggs till.';

  @override
  String get settings_privacyMode => 'Privatläge';

  @override
  String get settings_privacyModeSubtitle => 'Dölj namn/plats i adverts';

  @override
  String get settings_privacyModeToggle =>
      'Aktivera privatläge för att dölja ditt namn och din plats i adverts.';

  @override
  String get settings_privacyModeEnabled => 'Privatläget är aktiverat';

  @override
  String get settings_privacyModeDisabled => 'Privatläget är avstängt';

  @override
  String get settings_privacy => 'Inställningar för sekretess';

  @override
  String get settings_privacySubtitle =>
      'Kontrollera vilken information som delas.';

  @override
  String get settings_privacySettingsDescription =>
      'Välj vilken information din enhet delar med andra.';

  @override
  String get settings_denyAll => 'Neka alla';

  @override
  String get settings_allowByContact => 'Endast kontakter som jag tillåter';

  @override
  String get settings_allowAll => 'Tillåt alla';

  @override
  String get settings_telemetryBaseMode => 'Telemetribasläge';

  @override
  String get settings_telemetryLocationMode => 'Telemetritillstånd för plats';

  @override
  String get settings_telemetryEnvironmentMode => 'Telemetriläge för miljö';

  @override
  String get settings_telemetryPerContactHint =>
      'För att tillåta en kontakt öppnar du chatten och väljer Kontaktinställningar i menyn.';

  @override
  String get settings_advertLocation => 'Plats i adverten';

  @override
  String get settings_advertLocationSubtitle => 'Inkludera plats i adverten.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatisk zero-hop-advert vid GPS-uppdatering';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'När GPS-positionen ändras, skicka en zero-hop-advert (kräver plats i adverten).';

  @override
  String get settings_multiAck => 'Flera bekräftelser';

  @override
  String get settings_multiAckSubtitle =>
      'Skicka extra ACK för bättre leverans; använder mer sändningstid';

  @override
  String get settings_telemetryModeUpdated => 'Telemetri-läge uppdaterat';

  @override
  String get settings_actions => 'Åtgärder';

  @override
  String get settings_export => 'Exportera';

  @override
  String get settings_exportSubtitle =>
      'Exportera kontakter och repeatrar som GPX';

  @override
  String get settings_deleteAllPaths => 'Ta bort alla rutter';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Rensa alla lokala ruttdata från kontakter. Rutter på noden påverkas inte.';

  @override
  String get settings_sendAdvertisement => 'Skicka advert';

  @override
  String get settings_sendAdvertisementSubtitle => 'Meddela din närvaro nu';

  @override
  String get settings_advertisementSent => 'Advert skickad';

  @override
  String get settings_syncTime => 'Synkronisera tid';

  @override
  String get settings_syncTimeSubtitle => 'Ställ enheten till telefonens tid';

  @override
  String get settings_timeSynchronized => 'Tiden har synkroniserats';

  @override
  String get settings_refreshContacts => 'Uppdatera kontakter';

  @override
  String get settings_refreshContactsSubtitle =>
      'Ladda om kontaktlistan från enheten';

  @override
  String get settings_rebootDevice => 'Starta om enheten';

  @override
  String get settings_rebootDeviceSubtitle => 'Starta om MeshCore-enheten';

  @override
  String get settings_rebootDeviceConfirm =>
      'Är du säker på att du vill starta om enheten? Du kommer att kopplas från.';

  @override
  String get settings_debug => 'Felsökning';

  @override
  String get settings_companionDebugLog => 'Companion-felsökningslogg';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB-kommandon, svar och rådata';

  @override
  String get settings_appDebugLog => 'Appens felsökningslogg';

  @override
  String get settings_appDebugLogSubtitle =>
      'Applikationens felsökningsmeddelanden';

  @override
  String get settings_about => 'Om';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) version $version';
  }

  @override
  String get settings_aboutLegalese => '2026 MeshCore Open Source-projekt';

  @override
  String get settings_aboutDescription =>
      'En Flutter-klient med öppen källkod för MeshCore LoRa-meshnätverksenheter.';

  @override
  String get settings_aboutModDescription =>
      'Modifieringen «Advanced» bygger på det ursprungliga meshcore_open och innehåller ändringar som har föreslagits i den ursprungliga applikationens repository eller som är specifika för användningsområdet och därför inte har skickats in som pull request.';

  @override
  String get settings_aboutModLink =>
      'Utgåvor på Github: \nhttps://github.com/HDDen/meshcore-open/releases \nModifieringens grupp på Telegram: \nhttps://t.me/mcoadvanced \nModifieringens webbplats: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS-höjddata: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Namn';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'Kortets namn';

  @override
  String get settings_infoStatus => 'Status';

  @override
  String get settings_infoBattery => 'Batteri';

  @override
  String get settings_infoPublicKey => 'Publik nyckel';

  @override
  String get settings_infoContactsCount => 'Antal kontakter';

  @override
  String get settings_infoChannelCount => 'Kanalantal';

  @override
  String get settings_infoFirmware => 'Firmwareversion';

  @override
  String get settings_presets => 'Fördefinierade inställningar';

  @override
  String get settings_presetCustom => 'Anpassad';

  @override
  String get settings_radioMatchWarning =>
      'Alla noder du kommunicerar med måste använda samma frekvens, bandbredd och SF. Kodningshastigheten (CR) får skilja sig.';

  @override
  String get settings_frequency => 'Frekvens (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid => 'Ogiltig frekvens (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bandbredd';

  @override
  String get settings_spreadingFactor => 'Spridningsfaktor';

  @override
  String get settings_codingRate => 'Kodningsgrad';

  @override
  String get settings_txPower => 'TX-effekt (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min till $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Ogiltig TX-effekt (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Off-grid-repetering';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frekvensen är satt till $freq MHz för upprepning utan elnät';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Låt enheten repetera nätpaket för andra användare.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Off-grid-repetering kräver frekvensen 433, 869.495 eller 918 MHz';

  @override
  String settings_error(String message) {
    return 'Fel: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle =>
      'Fördröjning för manuell omsändning';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Påverkar också den interna mekanismen som tar bort dubbla visningar av utgående meddelanden';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Begränsa utgående payload för kanaler, byte';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'Gränsen tar hänsyn till meddelandetexten plus avsändarens namn. Det har observerats att när ett meddelande överstiger ett visst antal byte slutar bekräftelser för paketupprepning att överföras. Detta märks särskilt med BLE-anslutningar. Den ungefärliga tröskeln där bekräftelser fortfarande fungerar är 139 byte. För TCP/USB är gränsen cirka 150 byte.';

  @override
  String get settings_quickAnswersTitle => 'Snabbsvar';

  @override
  String get settings_quickAnswersSubtitle =>
      'En lista med fraser som kan väljas som snabbsvar. De tilldelas kontakter/kanaler i deras inställningar.';

  @override
  String get settings_quickAnswersAddText => 'Ange din text';

  @override
  String get settings_quickAnswersEditText => 'Redigera svar';

  @override
  String get settings_quickAnswersSelect => 'Aktivera dessa svar';

  @override
  String get settings_quickAnswersExists => 'Finns redan';

  @override
  String get settings_quickAnswersNotAdded =>
      'Du har inte lagt till några snabbsvar för den här chatten ännu!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Skicka vid val';

  @override
  String get appSettings_title => 'Appinställningar';

  @override
  String get appSettings_appearance => 'Utseende';

  @override
  String get appSettings_theme => 'Tema';

  @override
  String get appSettings_themeSystem => 'Systemstandard';

  @override
  String get appSettings_themeLight => 'Ljus';

  @override
  String get appSettings_themeDark => 'Mörk';

  @override
  String get appSettings_language => 'Språk';

  @override
  String get appSettings_languageSystem => 'Systemstandard';

  @override
  String get appSettings_languageEn => 'Engelska';

  @override
  String get appSettings_languageFr => 'Franska';

  @override
  String get appSettings_languageEs => 'Spanska';

  @override
  String get appSettings_languageDe => 'Tyska';

  @override
  String get appSettings_languagePl => 'Polska';

  @override
  String get appSettings_languageSl => 'Sloveniska';

  @override
  String get appSettings_languagePt => 'Portugisiska (Brasilien)';

  @override
  String get appSettings_languageIt => 'Italienska';

  @override
  String get appSettings_languageZh => 'Kinesiska';

  @override
  String get appSettings_languageSv => 'Svenska';

  @override
  String get appSettings_languageNl => 'Nederländska';

  @override
  String get appSettings_languageSk => 'Slovakiska';

  @override
  String get appSettings_languageBg => 'Bulgariska';

  @override
  String get appSettings_languageRu => 'Ryska';

  @override
  String get appSettings_languageUk => 'Ukrainska';

  @override
  String get repeater_pathHashModeOption0 => '1 byte';

  @override
  String get repeater_pathHashModeOption1 => '2 byte';

  @override
  String get repeater_pathHashModeOption2 => '3 byte';

  @override
  String get repeater_pathHashModeOption3 => '4 byte';

  @override
  String get appSettings_enableMessageTracing => 'Aktivera meddelandespårning';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Visa detaljerade metadata om dirigering och tider för meddelanden';

  @override
  String get appSettings_enableTimeSeconds =>
      'Visa sekunder i meddelandeinformationen';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Visa knapp för att dölja tangentbordet';

  @override
  String get settings_pathHashModeHelper =>
      'Storleken på varje nod-ID som registreras i rutten för de flood-paket som den här radion skickar: 1 byte (256 ID:n, upp till 64 hopp), 2 byte (65K ID:n, upp till 32 hopp), 3 byte (16M ID:n, upp till 21 hopp). Större ID:n minskar kollisioner, men repeatrar med firmware äldre än v1.14 tappar paket med 2- eller 3-byte-ID:n.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Kräver firmware $version eller senare';
  }

  @override
  String get appSettings_channelMinHops =>
      'Skicka om kanalmeddelanden tills de kommer tillräckligt långt';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Om ditt meddelande inte hörs tillbaka via tillräckligt många repeatrar skickar du om det. Använder mer sändningstid.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Nödvändiga hopp: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gånger',
      one: '1 gång',
    );
    return 'Skicka om upp till $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Räkna även olika repeatrar i närheten';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Nödvändiga repeatrar i närheten: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count olika repeatrar i närheten',
      one: '1 repeater i närheten',
    );
    return 'Betrakta meddelandet som skickat när $_temp0 upprepar det, även om du inte hör det färdas vidare.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Region bredvid hoppantal';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Visa ett kanalmeddelandes region på samma rad som dess hoppantal i stället för under det.';

  @override
  String get appSettings_notifications => 'Notiser';

  @override
  String get appSettings_enableNotifications => 'Aktivera notifikationer';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Ta emot notiser för meddelanden och adverts';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Tillåtelse för notifikationer nekad';

  @override
  String get appSettings_notificationsEnabled => 'Notifikationer aktiverade';

  @override
  String get appSettings_notificationsDisabled => 'Notifikationer är avstängda';

  @override
  String get appSettings_messageNotifications => 'Notiser för meddelanden';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Visa notis när nya meddelanden tas emot';

  @override
  String get appSettings_batteryOptimization => 'Bakgrundsaktivitet';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Sätt MeshCore Open till “Inte optimera” i batteriinställningarna så att meddelanden fortsätter att komma i bakgrunden';

  @override
  String get appSettings_channelMessageNotifications =>
      'Notiser för kanalmeddelanden';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Visa notis när meddelanden i kanal mottas';

  @override
  String get appSettings_advertisementNotifications => 'Notiser för adverts';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Visa notis när nya noder upptäcks';

  @override
  String get appSettings_messaging => 'Meddelanden';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Rensa vägen vid max antal försök';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Återställ kontaktväg efter 5 misslyckade försök att skicka';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Sökvägar kommer att tömmas efter 5 misslyckade försök.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Sökvägar kommer inte att rensas automatiskt.';

  @override
  String get appSettings_autoRouteRotation => 'Automatisk ruttrotation';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Växla mellan de bästa vägarna och läget flood';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Automatisk ruttrotation är aktiverad';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Automatisk ruttrotation är avstängd';

  @override
  String get appSettings_maxRouteWeight => 'Maximal tillåten vikt för rutten';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Maximal vikt som en leveransväg kan ackumulera från framgångsrika leveranser.';

  @override
  String get appSettings_initialRouteWeight => 'Initial vikt för rutt';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Initial vikt för nyligen upptäckta vägar';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Ökning av vikt för framgång';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Vikt läggs till en väg efter en lyckad leverans.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Minskning av vikten för misslyckande';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Vikt som tagits bort från en väg efter ett misslyckat leveransförsök';

  @override
  String get appSettings_maxMessageRetries => 'Maximalt antal försök';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Antal försök att skicka om ett meddelande innan det markeras som misslyckat.';

  @override
  String get appSettings_battery => 'Batteri';

  @override
  String get appSettings_batteryChemistry => 'Batterikemi';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Ställ in per enhet ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Anslut till en enhet för att välja';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6–3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_mapDisplay => 'Kartvisning';

  @override
  String get appSettings_showRepeaters => 'Visa repeatrar';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Visa repeaternoder på kartan';

  @override
  String get appSettings_showChatNodes => 'Visa chattnoder';

  @override
  String get appSettings_showChatNodesSubtitle => 'Visa chattnoder på kartan';

  @override
  String get appSettings_showOtherNodes => 'Visa andra noder';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Visa andra nodtyper på kartan';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Tidsfilter';

  @override
  String get appSettings_timeFilterShowAll => 'Visa alla noder';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Visa noder från de senaste $hours timmarna';
  }

  @override
  String get appSettings_mapTimeFilter => 'Tidsfilter för kartan';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Visa noder som upptäckts inom:';

  @override
  String get appSettings_allTime => 'All tid';

  @override
  String get appSettings_lastHour => 'Senaste timmen';

  @override
  String get appSettings_last6Hours => 'De senaste 6 timmarna';

  @override
  String get appSettings_last24Hours => 'De senaste 24 timmarna';

  @override
  String get appSettings_lastWeek => 'Senaste veckan';

  @override
  String get appSettings_rasterTileSource => 'Källa för rasterplattor';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia-slutpunkt';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API-nyckel';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Krävs för att använda Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Konfigurerad: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Ange din Stadia Maps API-nyckel. Appen använder den för förfrågningar om rasterplattor.';

  @override
  String get appSettings_offlineMapCache => 'Offline-kartcache';

  @override
  String get appSettings_unitsTitle => 'Enheter';

  @override
  String get appSettings_unitsMetric => 'Metriskt (m/km)';

  @override
  String get appSettings_unitsImperial => 'Imperialt (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Ingen area markerad';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Område markerat (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Felsökning';

  @override
  String get appSettings_appDebugLogging => 'App-felsökning och loggning';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Logga appens felsökningsmeddelanden för felsökning';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Appens felsökningsloggning aktiverad';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Appens felsökningsloggning avstängd';

  @override
  String get contacts_title => 'Kontakter';

  @override
  String get contacts_noContacts => 'Inga kontakter ännu';

  @override
  String get contacts_contactsWillAppear =>
      'Kontakter kommer att visas när enheter skickar adverts';

  @override
  String get contacts_unread => 'Oläst';

  @override
  String get contacts_searchContactsNoNumber => 'Sök kontakter...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Sök $number$str kontakter...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Sök $number$str favoriter...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Sök $number$str användare...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Sök $number$str repeatrar...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Sök $number$str rumsservrar...';
  }

  @override
  String get contacts_noUnreadContacts => 'Inga olästa kontakter';

  @override
  String get contacts_noContactsFound =>
      'Inga kontakter eller grupper hittades.';

  @override
  String get contacts_storageFull =>
      'Kontaktlagringen på noden är full. Nya noder kan inte läggas till förrän kontakter har tagits bort.';

  @override
  String get contacts_deleteContact => 'Ta bort kontakt';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Ta bort $contactName från kontakter?';
  }

  @override
  String get contacts_removeFromContacts => 'Ta bort från kontakter';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName flyttas till Upptäckta kontakter. Chatthistoriken tas bort.';
  }

  @override
  String get contacts_keepChatHistory => 'Behåll chatthistorik';

  @override
  String get contacts_remove => 'Ta bort';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Upptäckt i närheten ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Noder som din radio hör men ännu inte har lagt till visas under Upptäckta kontakter';

  @override
  String get contacts_manageRepeater => 'Hantera repeater';

  @override
  String get contacts_requestRegions => 'Begär regioner';

  @override
  String get contacts_manageRoom => 'Hantera rumsserver';

  @override
  String get contacts_roomLogin => 'Inloggning på rumsserver';

  @override
  String get contacts_openChat => 'Öppna chatt';

  @override
  String get contacts_editGroup => 'Redigera grupp';

  @override
  String get contacts_deleteGroup => 'Ta bort grupp';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Ta bort $groupName?';
  }

  @override
  String get contacts_newGroup => 'Ny grupp';

  @override
  String get contacts_newGroupDescription =>
      'Samlar kanaler/kontakter i en mapp';

  @override
  String get contacts_moreOptions => 'Fler alternativ';

  @override
  String get contacts_searchOpen => 'Sök efter kontakter';

  @override
  String get contacts_searchClose => 'Stäng sökning';

  @override
  String get contacts_groupName => 'Gruppnamn';

  @override
  String get contacts_groupNameRequired => 'Gruppnamnet är obligatoriskt';

  @override
  String get contacts_groupNameReserved => 'Detta gruppnamn är reserverat';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Gruppen \"$name\" finns redan.';
  }

  @override
  String get contacts_filterContacts => 'Filtrera kontakter...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Inga kontakter matchar ditt filter';

  @override
  String get contacts_noMembers => 'Inga medlemmar';

  @override
  String get contacts_lastSeenNow => 'nyligen';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return 'för $minutes min sedan';
  }

  @override
  String get contacts_lastSeenHourAgo => 'för 1 timme sedan';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return 'för $hours timmar sedan';
  }

  @override
  String get contacts_lastSeenDayAgo => 'för 1 dag sedan';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return 'för $days dagar sedan';
  }

  @override
  String get contact_info => 'Kontaktinformation';

  @override
  String get contact_settings => 'Kontaktinställningar';

  @override
  String get contact_telemetry => 'Telemetri';

  @override
  String get contact_lastSeen => 'Senast sedd';

  @override
  String get contact_clearChat => 'Rensa chatt';

  @override
  String get contact_clearChatConfirm => 'Ta bort meddelandena från chatten?';

  @override
  String get contact_teleBase => 'Telemetribas';

  @override
  String get contact_teleBaseSubtitle =>
      'Tillåt delning av batterinivå och grundläggande telemetri';

  @override
  String get contact_teleLoc => 'Platstelemetri';

  @override
  String get contact_teleLocSubtitle => 'Tillåt delning av platsdata';

  @override
  String get contact_teleEnv => 'Miljötelemetri';

  @override
  String get contact_teleEnvSubtitle => 'Tillåt delning av miljösensordata';

  @override
  String get channels_title => 'Kanaler';

  @override
  String get channels_noChannelsConfigured => 'Inga kanaler konfigurerade';

  @override
  String get channels_addPublicChannel => 'Lägg till publik kanal';

  @override
  String get channels_searchChannels => 'Sök kanaler...';

  @override
  String get channels_noChannelsFound => 'Inga kanaler hittades';

  @override
  String channels_channelIndex(int index) {
    return 'Kanal $index';
  }

  @override
  String get channels_public => 'Offentlig';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Privat';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Gå med i befintlig';

  @override
  String get channels_addSectionCreate => 'Skapa ny';

  @override
  String get channels_dragToReorder => 'Dra för att ordna om';

  @override
  String get channels_editChannel => 'Redigera kanal';

  @override
  String get channels_muteChannel => 'Tysta, utom omnämnanden';

  @override
  String get channels_unmuteChannel => 'Slå på ljud för kanal';

  @override
  String get channels_deleteChannel => 'Ta bort kanal';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Radera \"$name\"? Detta kan inte ångras.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Det gick inte att ta bort kanalen \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanalen \"$name\" raderad';
  }

  @override
  String get channels_addChannel => 'Lägg till kanal';

  @override
  String get channels_channelIndexLabel => 'Kanalindex';

  @override
  String get channels_channelName => 'Kanalnamn';

  @override
  String get channels_usePublicChannel => 'Använd publik kanal';

  @override
  String get channels_standardPublicPsk => 'Publik standard-PSK';

  @override
  String get channels_pskHex => 'PSK (hex)';

  @override
  String get channels_generateRandomPsk => 'Generera slumpmässig PSK';

  @override
  String get channels_enterChannelName => 'Ange ett kanalnamn';

  @override
  String get channels_pskMustBe32Hex => 'PSK måste vara 32 hexadecimala tecken';

  @override
  String channels_channelAdded(String name) {
    return 'Kanalen \"$name\" har lagts till';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Redigera kanal $index';
  }

  @override
  String get channels_smazCompression => 'SMAZ-komprimering';

  @override
  String get channels_cyr2latCompression => 'Cyr2Lat-komprimering';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Ersätter vissa kyrilliska tecken med latinska tecken när du skickar.';

  @override
  String get channels_mcotxtCompression => 'MCOtxt-komprimering';

  @override
  String get channels_cyr2latSettingsHeading => 'Inställningar för Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Ersättningslista';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Redigera JSON-konfigurationen för teckenersättning';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON-ersättningskarta';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Felaktig JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanalen \"$name\" har uppdaterats';
  }

  @override
  String get channels_changeWidgetColor => 'Widgetens färg';

  @override
  String get channels_changeWidgetTextColor => 'Widgetens textfärg';

  @override
  String get channels_changeGroupEmpty => 'Det är tomt här än så länge';

  @override
  String get channels_allowOrderingInGroup =>
      'Tillåt sortering av kanaler i gruppen';

  @override
  String get settings_cyr2latProfileAdd => 'Lägg till Cyr2Lat-profil';

  @override
  String get settings_cyr2latProfileName => 'Profilnamn';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Profilnamnet får inte vara tomt';

  @override
  String get settings_cyr2latProfileAdded => 'Profilen har lagts till';

  @override
  String get settings_cyr2latProfileUpdated => 'Profilen har uppdaterats';

  @override
  String get settings_cyr2latProfileEdit => 'Redigera Cyr2Lat-profil';

  @override
  String get settings_cyr2latProfileDelete => 'Ta bort Cyr2Lat-profil';

  @override
  String get settings_cyr2latProfileDeleted => 'Profilen har tagits bort';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Är du säker på att du vill ta bort profilen \"$name\"?';
  }

  @override
  String get settings_mcmpTextLimit => 'Gräns för inklistrad MCMP-text';

  @override
  String get settings_sendingDelayForCancellation =>
      'Sändningsfördröjning för avbrytning';

  @override
  String get settings_useSendingDelay => 'Använd sändningsfördröjning';

  @override
  String get chat_cancelSend => 'avbryt sändning';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Betrakta meddelanden i dessa kanaler som säkert levererade';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Meddelanden till de listade kanalerna skickas utan att vänta på nodens bekräftelse och utan omsändningar.';

  @override
  String get channels_publicChannelAdded => 'Publik kanal tillagd';

  @override
  String get channels_sortBy => 'Sortera efter';

  @override
  String get channels_sortManual => 'Manuell';

  @override
  String get channels_sortAZ => 'A-Z';

  @override
  String get channels_sortLatestMessages => 'Senaste meddelanden';

  @override
  String get channels_sortUnread => 'Oläst';

  @override
  String get channels_createPrivateChannel => 'Skapa en privat kanal';

  @override
  String get channels_createPrivateChannelDesc =>
      'Skyddad med en hemlig nyckel.';

  @override
  String get channels_joinPrivateChannel => 'Gå med i en privat kanal';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Ange en hemlig nyckel manuellt.';

  @override
  String get channels_joinPublicChannel => 'Gå med i den offentliga kanalen';

  @override
  String get channels_joinPublicChannelDesc =>
      'Vem som helst kan gå med i denna kanal.';

  @override
  String get channels_joinHashtagChannel => 'Gå med i en hashtagkanal';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Vem som helst kan gå med i hashtagkanaler.';

  @override
  String get channels_scanQrCode => 'Skanna en QR-kod';

  @override
  String get channels_scanQrCodeComingSoon => 'Kommer snart';

  @override
  String get channels_enterHashtag => 'Ange hashtag';

  @override
  String get channels_hashtagHint => 't.ex. #team';

  @override
  String get channels_hashtagMcoaHint => 'Versaler och ”_” stöds endast i MCOa';

  @override
  String channels_regionSetTo(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_regionNotSet => 'Region: ingen';

  @override
  String get channels_regionSelect_Title => 'Tilldela region';

  @override
  String get channels_clearRegion => 'Rensa regionen';

  @override
  String get channels_regionDefaultSuffix => '(standard)';

  @override
  String get channels_regionRadioDefaultSuffix => '(radions standard)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Den här radion skickar floods utan region i sin standardregion: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Flood-meddelanden i den här kanalen vidarebefordras bara av repeatrar i den valda regionen.';

  @override
  String get channels_regionEmpty => 'Inga regioner ännu.';

  @override
  String get channels_manageRegions => 'Hantera regioner';

  @override
  String get chat_noMessages => 'Inga meddelanden ännu';

  @override
  String get chat_sendMessage => 'Skicka meddelande';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Skicka ett meddelande till $contactName';
  }

  @override
  String get chat_sendMessageToStart =>
      'Skicka ett meddelande för att komma igång';

  @override
  String get chat_originalMessageNotFound =>
      'Originalt meddelande hittades inte';

  @override
  String chat_replyingTo(String name) {
    return 'Svarar $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Svara $name';
  }

  @override
  String get chat_location => 'Plats';

  @override
  String get chat_typeMessage => 'Skriv ett meddelande...';

  @override
  String get chat_futureTimestampWarning =>
      'Det här meddelandets tid ligger i framtiden, så avsändarens klocka kan vara fel. Det visas i den ordning det kom in.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Meddelandet är för långt (max $maxBytes byte).';
  }

  @override
  String get chat_messageCopied => 'Meddelandet kopierades';

  @override
  String get chat_messageDeleted => 'Meddelandet raderat';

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
  String get chat_retryingMessage => 'Försöker igen';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Vänta $seconds sekunder innan du skickar igen';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Försök $current/$max';
  }

  @override
  String get chat_sendGif => 'Skicka GIF';

  @override
  String get chat_shareMyLocation => 'Dela min plats';

  @override
  String get chat_noRadioLocation => 'Din radio har ingen plats inställd';

  @override
  String get chat_removeGif => 'Ta bort GIF';

  @override
  String get chat_cancelReply => 'Avbryt svar';

  @override
  String get chat_receivedGif => 'GIF mottagen';

  @override
  String get chat_reply => 'Svara';

  @override
  String get chat_addReaction => 'Lägg till reaktion';

  @override
  String get chat_me => 'Jag';

  @override
  String get emojiCategorySmileys => 'Smileys';

  @override
  String get emojiCategoryGestures => 'Gestikuleringar';

  @override
  String get emojiCategoryHearts => 'Hjärtan';

  @override
  String get emojiCategoryObjects => 'Objekt';

  @override
  String get gifPicker_title => 'Välj en GIF';

  @override
  String get gifPicker_searchHint => 'Sök GIF:ar...';

  @override
  String get gifPicker_poweredBy => 'Drivet av GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Inga GIF-filer hittades';

  @override
  String get gifPicker_failedLoad => 'Kunde inte ladda GIF-filer';

  @override
  String get gifPicker_failedSearch => 'Sökningen misslyckades.';

  @override
  String get gifPicker_noInternet => 'Ingen internetanslutning';

  @override
  String get debugLog_appTitle => 'Appens felsökningslogg';

  @override
  String get debugLog_bleTitle => 'BLE-felsökningslogg';

  @override
  String get debugLog_copyLog => 'Kopiera logg';

  @override
  String get debugLog_clearLog => 'Rensa logg';

  @override
  String get debugLog_copied => 'Felsökningslogg kopierad';

  @override
  String get debugLog_bleCopied => 'BLE-logg kopierad';

  @override
  String get debugLog_noEntries => 'Inga felsökningsloggar ännu';

  @override
  String get debugLog_enableInSettings =>
      'Aktivera appens felsökningsloggning i inställningarna';

  @override
  String get debugLog_frames => 'Ramar';

  @override
  String get debugLog_rawLogRx => 'Rå Log-RX';

  @override
  String get debugLog_noBleActivity => 'Ingen BLE-aktivitet ännu';

  @override
  String debugFrame_length(int count) {
    return 'Ramstorlek: $count byte';
  }

  @override
  String debugFrame_command(String value) {
    return 'Kommando: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Textmeddelanderam:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '– Destination PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Tidsstämpel: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flaggor: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Texttyp: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Kommandorad';

  @override
  String get debugFrame_textTypePlain => 'Enkel';

  @override
  String debugFrame_text(String text) {
    return '- Text: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hexdump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hopp',
      one: 'hopp',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Ta bort sökväg';

  @override
  String get chat_noPathHistoryYet =>
      'Ingen sökvägshistorik ännu.\nSkicka ett meddelande för att upptäcka sökvägar.';

  @override
  String get chat_pathCleared =>
      'Rutten har rensats. Nästa meddelande kommer att upptäcka rutten igen.';

  @override
  String get chat_fullPath => 'Fullständig sökväg';

  @override
  String get routing_title => 'Ruttplanering';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => 'Manuell';

  @override
  String get routing_modeAutoHint =>
      'Väljer automatiskt den bästa kända vägen och använder flood om ingen väg är känd.';

  @override
  String get routing_modeFloodHint =>
      'Sänder via alla repeatrar. Det mest pålitliga alternativet, men kräver mer sändtid.';

  @override
  String get routing_modeManualHint =>
      'Skickar alltid längs exakt den väg du har angett.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Nuvarande rutt';

  @override
  String get routing_directNoHops => 'Direkt – utan mellanliggande repeatrar';

  @override
  String get routing_noPathYet =>
      'Ingen väg hittad ännu. Nästa meddelande skickas via flood tills en rutt har upptäckts.';

  @override
  String get routing_floodBroadcast => 'Sänds via alla repeatrar';

  @override
  String get routing_editPath => 'Redigera sökväg';

  @override
  String get routing_forgetPath => 'Glöm vägen';

  @override
  String get routing_knownPaths => 'Kända vägar';

  @override
  String get routing_knownPathsHint => 'Välj en väg för att byta till den.';

  @override
  String get routing_inUse => 'I användning';

  @override
  String get routing_qualityStrong => 'Starkt första hopp';

  @override
  String get routing_qualityGood => 'Bra första hopp';

  @override
  String get routing_qualityFair => 'Hyfsat första hopp';

  @override
  String get routing_qualityWorked => 'Har levererat';

  @override
  String get routing_qualityFlood => 'Hörd via flood';

  @override
  String get routing_qualityUntested => 'Ej testat';

  @override
  String routing_lastWorked(String when) {
    return 'fungerade $when';
  }

  @override
  String get routing_neverWorked => 'aldrig bekräftat';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes levererade, $failures misslyckade';
  }

  @override
  String get routing_floodDelivery => 'Leverans via flood';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Skapa väg';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count av 64 hopp';
  }

  @override
  String get pathEditor_noHops =>
      'Inga hopp ännu. Tryck på repeatrar nedan för att lägga till dem i ordning, eller spara utan hopp för att skicka direkt.';

  @override
  String get pathEditor_addHops => 'Lägg till hopp i ordning';

  @override
  String get pathEditor_searchRepeaters => 'Sök repeatrar';

  @override
  String get pathEditor_advancedHex => 'Avancerat: rå hex-sökväg';

  @override
  String get pathEditor_hexLabel => 'Hex-prefix';

  @override
  String get pathEditor_hexHelper =>
      'Två hex-tecken per steg, separerade med kommatecken.';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Ogiltigt: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Högst 64 hopp';

  @override
  String get pathEditor_usePath => 'Använd denna väg';

  @override
  String get pathEditor_removeHop => 'Ta bort hopp';

  @override
  String get pathEditor_unknownHop => 'Okänd repeater';

  @override
  String get chat_pathSavedLocally =>
      'Sparat lokalt. Anslut för att synkronisera.';

  @override
  String get chat_pathDeviceConfirmed => 'Bekräftad av enheten.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Inte bekräftad av enheten ännu.';

  @override
  String get chat_type => 'Typ';

  @override
  String get chat_path => 'Sökväg';

  @override
  String get chat_viewPathOnMap => 'Visa rutt på kartan';

  @override
  String get chat_publicKey => 'Publik nyckel';

  @override
  String get chat_compressOutgoingMessages => 'Komprimera utgående meddelanden';

  @override
  String get chat_floodForced => 'Flood (tvingad)';

  @override
  String get chat_directForced => 'Direkt (tvingad)';

  @override
  String chat_hopsForced(int count) {
    return '$count hopp (tvingat)';
  }

  @override
  String get chat_floodAuto => 'Flood (auto)';

  @override
  String get chat_direct => 'Direkt';

  @override
  String get chat_poiShared => 'Delad POI';

  @override
  String chat_unread(int count) {
    return 'Olästa: $count';
  }

  @override
  String get chat_markAsUnread => 'Markera som oläst';

  @override
  String get chat_newMessages => 'Nya meddelanden';

  @override
  String get chat_today => 'Idag';

  @override
  String get chat_yesterday => 'Igår';

  @override
  String get chat_openLink => 'Öppna länk?';

  @override
  String get chat_openLinkConfirmation =>
      'Vill du öppna den här länken i din webbläsare?';

  @override
  String get chat_open => 'Öppna';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Kunde inte öppna länken: $url';
  }

  @override
  String get chat_invalidLink => 'Ogiltigt länkformat';

  @override
  String get map_title => 'Nodkarta';

  @override
  String get map_searchHint => 'Sök efter nodens namn eller ID';

  @override
  String get map_activity => 'Aktivitet';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Nyligen';

  @override
  String get map_stale => 'Inaktuell';

  @override
  String get map_visible => 'Synlig';

  @override
  String get map_hidden => 'Dold';

  @override
  String get map_centerOnNode => 'Centrera på nod';

  @override
  String get map_centerOnMe => 'Centrera på min plats';

  @override
  String get map_details => 'Detaljer';

  @override
  String get map_noGps => 'Ingen GPS';

  @override
  String get map_noResults => 'Inga matchande noder';

  @override
  String get map_lineOfSight => 'Synlinje';

  @override
  String get map_losScreenTitle => 'Synlinje';

  @override
  String get map_noNodesWithLocation => 'Inga noder med platsinformation';

  @override
  String get map_noNodesLocationHint =>
      'Inga noder med en aktuell plats. Widga tidsfiltret eller ange din egen plats i Inställningar.';

  @override
  String get map_nodesNeedGps =>
      'Noder måste dela sina GPS-koordinater\nför att visas på kartan';

  @override
  String map_nodesCount(int count) {
    return 'Noder: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Nålar: $count';
  }

  @override
  String get map_chat => 'Chatt';

  @override
  String get map_repeater => 'Repeater';

  @override
  String get map_room => 'Rum';

  @override
  String get map_sensor => 'Sensor';

  @override
  String get map_pinDm => 'Nål (DM)';

  @override
  String get map_pinPrivate => 'Nål (privat)';

  @override
  String get map_pinPublic => 'Nål (offentlig)';

  @override
  String get map_lastSeen => 'Senast sedd';

  @override
  String get map_disconnectConfirm =>
      'Är du säker på att du vill koppla från enheten?';

  @override
  String get map_from => 'Från';

  @override
  String get map_source => 'Källa';

  @override
  String get map_flags => 'Flaggor';

  @override
  String get map_type => 'Typ';

  @override
  String get map_path => 'Rutt';

  @override
  String get map_location => 'Plats';

  @override
  String get map_estLocation => 'Ungef. plats';

  @override
  String get map_publicKey => 'Publik nyckel';

  @override
  String get map_publicKeyPrefixHint => 't.ex. ab12';

  @override
  String get map_shareMarkerHere => 'Dela markör här';

  @override
  String get map_setAsMyLocation => 'Ange som min plats';

  @override
  String get map_pinLabel => 'Nålens etikett';

  @override
  String get map_label => 'Etikett';

  @override
  String get map_labelUpdateHint =>
      'Om du använder samma etikett som tidigare uppdateras markören för mottagare med MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Plats av intresse';

  @override
  String get map_sendToContact => 'Skicka till kontakt';

  @override
  String get map_sendToChannel => 'Skicka till kanal';

  @override
  String get map_noChannelsAvailable => 'Inga kanaler tillgängliga';

  @override
  String get map_publicLocationShare => 'Offentlig platsdelning';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Du håller på att dela en plats i $channelLabel. Denna kanal är offentlig och alla med PSK kan se den.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Anslut till en enhet för att dela markörer';

  @override
  String get map_filterNodes => 'Filtrera noder';

  @override
  String get map_nodeTypes => 'Nodtyper';

  @override
  String get map_chatNodes => 'Chattnoder';

  @override
  String get map_repeaters => 'Repeatrar';

  @override
  String get map_otherNodes => 'Andra noder';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Repeater-nyckelöverlappningar';

  @override
  String get map_keyPrefix => 'Nyckelprefix';

  @override
  String get map_filterByKeyPrefix => 'Filtrera efter nyckelprefix';

  @override
  String get map_publicKeyPrefix => 'Prefix för publik nyckel';

  @override
  String get map_markers => 'Markörer';

  @override
  String get map_showSharedMarkers => 'Visa delade markörer';

  @override
  String get map_showGuessedLocations => 'Visa gissade nodplatser';

  @override
  String get map_clusterNodes => 'Gruppera noder i närheten';

  @override
  String get map_groupChip => 'Grupp';

  @override
  String get map_clusterNodesSubtitle =>
      'Visa noder i närheten som en numrerad cirkel när du zoomar ut';

  @override
  String get map_showDiscoveryContacts => 'Visa Discovery-kontakter';

  @override
  String get map_guessedLocation => 'Gissad plats';

  @override
  String get map_lastSeenTime => 'Tid senast sedd';

  @override
  String get map_sharedPin => 'Delad nål';

  @override
  String get map_sharedAt => 'Delad';

  @override
  String get map_joinRoom => 'Gå med i rum';

  @override
  String get map_manageRepeater => 'Hantera repeater';

  @override
  String get map_manageServer => 'Hantera server';

  @override
  String get map_tapToAdd =>
      'Tryck på noder eller ange en hash här för att lägga till dem i rutten.';

  @override
  String get map_runTrace => 'Kör sökvägsspårning';

  @override
  String get map_runTraceWithReturnPath => 'Gå tillbaka på samma väg';

  @override
  String get map_removeLast => 'Ta bort sista';

  @override
  String get map_pathTraceCancelled => 'Sökvägsspårning avbruten.';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'Rutten måste sluta vid målrepeatern.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Starta';

  @override
  String get map_wardriveStop => 'Stoppa';

  @override
  String get map_wardriveZeroHopDiscovery => 'Upptäckt utan hopp';

  @override
  String get map_wardriveDiscoverySent =>
      'Wardrive discovery-begäran har skickats.';

  @override
  String get map_wardriveUploadCancelled =>
      'Wardrive-uppladdningen har avbrutits.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive discovery misslyckades: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Begäranden: $requests  Svar: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Senaste begäran: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'Telefonens GPS: inte uppdaterad än';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'Telefonens GPS: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'Telefonens GPS: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Inga discovery-svar ännu.';

  @override
  String get map_wardriveDataTooltip => 'Wardrive-data';

  @override
  String get map_wardriveUploadData => 'Ladda upp data';

  @override
  String get map_wardriveManageUploadSites => 'Hantera uppladdningsplatser';

  @override
  String get map_wardriveAutoUpload => 'Automatisk uppladdning';

  @override
  String get map_wardriveReUpload => 'Ladda upp igen';

  @override
  String get map_wardriveScreenWakelock => 'Håll skärmen tänd';

  @override
  String get map_wardriveExport => 'Exportera';

  @override
  String get map_wardriveImport => 'Importera';

  @override
  String get map_wardriveAutoDiscovery => 'Automatisk discovery';

  @override
  String get map_wardriveSecondsSuffix => 's';

  @override
  String get map_wardriveSamplesNoNew => 'Inga nya sampel att ladda upp';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Sparade sampel: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Automatisk discovery: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Sparande av sampel: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Täckningsceller: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Täckningens detaljnivå';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Välj storlek på täckningsblocken (storlek = blockets sida):';

  @override
  String get map_wardriveCoverageRegional => 'Regional';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 km (precision 4)';

  @override
  String get map_wardriveCoverageCity => 'Stadsnivå';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 km (precision 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Stadsdel';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle =>
      '~1,2 km (precision 6)';

  @override
  String get map_wardriveCoverageStreet => 'Gatunivå';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 m (precision 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Byggnadsnivå';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 m (precision 8)';

  @override
  String get map_wardriveAutoUploadEnabled =>
      'Automatisk uppladdning aktiverad.';

  @override
  String get map_wardriveAutoUploadDisabled =>
      'Automatisk uppladdning inaktiverad.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Inga wardrive-sampel att ladda upp.';

  @override
  String get map_wardriveUploadingSamples => 'Laddar upp sampel...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Laddar upp till $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Batch $current av $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Skickar $sent av $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Mål: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Väntar på anslutning';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Anslutningen är upprättad, laddar upp';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Data har laddats upp, servern bearbetar dem';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Servern har bearbetat data, svar $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'Uppladdningen överskred timeouten; markerad som skickad för den här platsen';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Serverfel $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Uppladdningsfel: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Wardrive-uppladdningen misslyckades: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Uppladdningen är klar';

  @override
  String get map_wardriveUploadResults => 'Uppladdningsresultat';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return 'Uppladdade sampel: $count';
  }

  @override
  String get map_wardriveSelectUploadSites =>
      'Välj vilka platser som data ska laddas upp till:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Inga uppladdningsplatser har konfigurerats';

  @override
  String get map_wardriveAddSite => 'Lägg till webbplats';

  @override
  String get map_wardriveUploadSitesUpdated =>
      'Uppladdningsplatserna har uppdaterats.';

  @override
  String get map_wardriveAddUploadSite => 'Lägg till uppladdningsplats';

  @override
  String get map_wardriveEditUploadSite => 'Redigera uppladdningsplats';

  @override
  String get map_wardriveNameLabel => 'Namn';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Storlek på uppladdningsbatchen';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Använd ett värde från $min till $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess => 'Betrakta timeout som lyckad';

  @override
  String get map_wardriveNameRequired => 'Namnet är obligatoriskt';

  @override
  String get map_wardriveNameExists => 'Namnet finns redan';

  @override
  String get map_wardriveValidUrlRequired => 'En giltig URL krävs';

  @override
  String get map_wardriveDeleteSite => 'Ta bort webbplats';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return 'Ta bort «$name»?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Inga wardrive-sampel att exportera.';

  @override
  String get map_wardriveExportShareText =>
      'wardrive-sampel från meshcore-open';

  @override
  String get map_wardriveSamplesExported =>
      'Wardrive-sampel har exporterats till en JSON-fil.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Wardrive-exporten misslyckades: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Importera wardrive-sampel';

  @override
  String get map_wardriveImportHint =>
      'Klistra in den exporterade wardrive-JSON:en här';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Inga nya wardrive-sampel har importerats.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Importerade wardrive-sampel: $count.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Wardrive-importen misslyckades: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear => 'Inga wardrive-sampel att rensa.';

  @override
  String get map_wardriveClearSamplesTitle => 'Rensa wardrive-sampel?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Detta tar bort $count sparade sampel från den här enheten.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive-sampel har rensats.';

  @override
  String get map_wardriveRepNoLocation =>
      'Repeatern har inte angett sin position';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Vänta $seconds sekunder innan du försöker igen';
  }

  @override
  String get map_wardriveFollowMe => 'Följ min position';

  @override
  String get map_wardriveDeleteBlock => 'Ta bort block';

  @override
  String get map_wardriveInBackground => 'Kör i bakgrunden';

  @override
  String get map_wardriveContinuousGPS => 'Kontinuerlig GPS-position';

  @override
  String get map_wardriveShowRepeaterCoverage => 'Visa täckningsblocken';

  @override
  String get map_wardriveHideRepeaterCoverage => 'Dölj täckningsblocken';

  @override
  String get mapCache_title => 'Offline-kartcache';

  @override
  String get mapCache_selectAreaFirst => 'Välj ett område att cachera först';

  @override
  String get mapCache_noTilesToDownload =>
      'Inga rutor att ladda ner för detta område';

  @override
  String get mapCache_downloadTilesTitle => 'Ladda ner rutor';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Ladda ner $count rutor för offlineanvändning?';
  }

  @override
  String get mapCache_downloadAction => 'Ladda ner';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count rutor cachade';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded rutor cachade ($failed misslyckades)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Rensa offline-cache';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Ta bort alla cachade kartrutor?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline-cache rensad';

  @override
  String get mapCache_noAreaSelected => 'Ingen area markerad';

  @override
  String get mapCache_cacheArea => 'Cacheområde';

  @override
  String get mapCache_useCurrentView => 'Använd aktuell vy';

  @override
  String get mapCache_zoomRange => 'Zoomintervall';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Uppskattat antal rutor: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Nedladdat $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Ladda ner rutor';

  @override
  String get mapCache_clearCacheButton => 'Rensa cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Misslyckade nedladdningar: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Cachade rutor';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Sammanfattning av cachade rutor';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Offline-massnedladdningar är avstängda för $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Offline-massnedladdningar för $source är avstängda i den här appkonfigurationen.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Källa: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Cachade rutor för källan: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Cachade i valt område/zoom: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Ungefärlig cachestorlek: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, S $south, Ö $east, V $west';
  }

  @override
  String get time_justNow => 'Precis nu';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes min sedan';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours tim sedan';
  }

  @override
  String time_daysAgo(int days) {
    return '$days d sedan';
  }

  @override
  String get time_hour => 'timme';

  @override
  String get time_hours => 'timmar';

  @override
  String get time_day => 'dag';

  @override
  String get time_days => 'dagar';

  @override
  String get time_week => 'vecka';

  @override
  String get time_weeks => 'veckor';

  @override
  String get time_month => 'månad';

  @override
  String get time_months => 'månader';

  @override
  String get time_minutes => 'minuter';

  @override
  String get time_allTime => 'Alla tider';

  @override
  String get dialog_disconnect => 'Koppla från';

  @override
  String get dialog_disconnectConfirm =>
      'Är du säker på att du vill koppla från enheten?';

  @override
  String get login_repeaterLogin => 'Inloggning på repeater';

  @override
  String get login_roomLogin => 'Inloggning på rumsserver';

  @override
  String get login_password => 'Lösenord';

  @override
  String get login_enterPassword => 'Ange lösenord';

  @override
  String get login_showPassword => 'Visa lösenord';

  @override
  String get login_hidePassword => 'Dölj lösenord';

  @override
  String get login_savePassword => 'Spara lösenord';

  @override
  String get login_savePasswordSubtitle =>
      'Lösenord kommer att lagras säkert på enheten.';

  @override
  String get login_repeaterDescription =>
      'Administratörslösenordet ger tillgång till inställningar och CLI. Ett gästlösenord (eller ett tomt fält) visar endast status.';

  @override
  String get login_roomDescription =>
      'Ange rummets lösenord för gäst- eller administratörsåtkomst.';

  @override
  String get login_advanced => 'Avancerat';

  @override
  String get login_routing => 'Routning';

  @override
  String get login_routingMode => 'Ruttläge';

  @override
  String get login_autoUseSavedPath => 'Automatisk (använd sparad sökväg)';

  @override
  String get login_forceFloodMode => 'Tvinga läget flood';

  @override
  String get login_managePaths => 'Hantera sökvägar';

  @override
  String get login_login => 'Logga in';

  @override
  String login_attempt(int current, int max) {
    return 'Försök $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Inloggning misslyckades: $error';
  }

  @override
  String get login_failedMessage =>
      'Inloggning misslyckades. Antingen är lösenordet fel eller så går det inte att nå repeatern.';

  @override
  String get common_reload => 'Ladda om';

  @override
  String get common_clearSearch => 'Rensa sökning';

  @override
  String get path_currentPathLabel => 'Nuvarande sökväg';

  @override
  String get path_noRepeatersFound =>
      'Inga repeatrar eller rumsservrar hittades.';

  @override
  String get repeater_management => 'Repeaterhantering';

  @override
  String get room_management => 'Rumsserverhantering';

  @override
  String get repeater_guest => 'Information om repeatern';

  @override
  String get room_guest => 'Information om servern';

  @override
  String get repeater_managementTools => 'Administrationsverktyg';

  @override
  String get repeater_guestTools => 'Gästverktyg';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GÄST';

  @override
  String get repeater_status => 'Status';

  @override
  String get repeater_statusSubtitle =>
      'Visa repeaterns status, statistik och grannar';

  @override
  String get repeater_telemetry => 'Telemetri';

  @override
  String get repeater_telemetrySubtitle =>
      'Visa telemetri för sensorer och systemstatistik';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Skicka kommandon till repeatern';

  @override
  String get repeater_neighbors => 'Grannar';

  @override
  String get repeater_neighborsSubtitle => 'Visa zero-hop-grannar.';

  @override
  String get repeater_settings => 'Inställningar';

  @override
  String get repeater_settingsSubtitle => 'Konfigurera repeaterns parametrar';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Synkronisera klockan efter inloggning';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Skicka automatiskt \"clock sync\" efter en lyckad inloggning.';

  @override
  String get repeater_statusTitle => 'Repeaterstatus';

  @override
  String get repeater_routingMode => 'Ruttläge';

  @override
  String get repeater_refresh => 'Uppdatera';

  @override
  String get repeater_statusRequestTimeout =>
      'Tidsgränsen för statusförfrågan överskreds.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Fel vid inläsning av status: $error';
  }

  @override
  String get repeater_systemInformation => 'Systeminformation';

  @override
  String get repeater_battery => 'Batteri';

  @override
  String get repeater_clockAtLogin => 'Klocka (vid inloggning)';

  @override
  String get repeater_uptime => 'Drifttid';

  @override
  String get repeater_queueLength => 'Köns längd';

  @override
  String get repeater_debugFlags => 'Felsökningsflaggor';

  @override
  String get repeater_radioStatistics => 'Radiostatistik';

  @override
  String get repeater_lastRssi => 'Senaste RSSI';

  @override
  String get repeater_lastSnr => 'Senaste SNR';

  @override
  String get repeater_noiseFloor => 'Brusgolv';

  @override
  String get repeater_txAirtime => 'TX-sändningstid';

  @override
  String get repeater_rxAirtime => 'RX-mottagningstid';

  @override
  String get repeater_chanUtil => 'Användning av kanal';

  @override
  String get repeater_packetStatistics => 'Paketstatistik';

  @override
  String get repeater_sent => 'Skickat';

  @override
  String get repeater_received => 'Mottaget';

  @override
  String get repeater_duplicates => 'Dubbletter';

  @override
  String get repeater_packetErrors => 'Paketfel';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days dagar $hours timmar $minutes minuter $seconds sekunder';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Totalt: $total, Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Totalt: $total, Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Totalt: $total';
  }

  @override
  String get repeater_settingsTitle => 'Repeaterinställningar';

  @override
  String get repeater_basicSettings => 'Grundinställningar';

  @override
  String get repeater_repeaterName => 'Repeaterns namn';

  @override
  String get repeater_repeaterNameHelper => 'Visningsnamn för denna repeater';

  @override
  String get repeater_adminPassword => 'Adminlösenord';

  @override
  String get repeater_adminPasswordHelper => 'Lösenord med full åtkomst';

  @override
  String get repeater_guestPassword => 'Gästlösenord';

  @override
  String get repeater_guestPasswordHelper =>
      'Lösenord för skrivskyddad åtkomst';

  @override
  String get repeater_radioSettings => 'Radioinställningar';

  @override
  String get repeater_frequencyMhz => 'Frekvens (MHz)';

  @override
  String get repeater_frequencyHelper => '300–2500 MHz';

  @override
  String get repeater_txPower => 'TX-effekt';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Bandbredd';

  @override
  String get repeater_spreadingFactor => 'Spridningsfaktor';

  @override
  String get repeater_codingRate => 'Kodningsgrad';

  @override
  String get repeater_locationSettings => 'Platsinställningar';

  @override
  String get repeater_latitude => 'Latitud';

  @override
  String get repeater_latitudeHelper => 'Decimalgrader (t.ex. 37.7749)';

  @override
  String get repeater_longitude => 'Längdgrad';

  @override
  String get repeater_longitudeHelper => 'Decimalgrader (t.ex. -122.4194)';

  @override
  String get repeater_features => 'Funktioner';

  @override
  String get repeater_packetForwarding => 'Vidarebefordran av paket';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Låt repeatern vidarebefordra paket';

  @override
  String get repeater_guestAccess => 'Gäståtkomst';

  @override
  String get repeater_guestAccessSubtitle =>
      'Tillåt läsbehörigheter för gäster.';

  @override
  String get repeater_privacyMode => 'Privatläge';

  @override
  String get repeater_privacyModeSubtitle => 'Dölj namn/plats i adverts';

  @override
  String get repeater_advertisementSettings => 'Advertinställningar';

  @override
  String get repeater_localAdvertInterval => 'Lokalt advertintervall';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minuter';
  }

  @override
  String get repeater_floodAdvertInterval => 'Flood-advertintervall';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours timmar';
  }

  @override
  String get repeater_encryptedAdvertInterval => 'Krypterat advertintervall';

  @override
  String get repeater_dangerZone => 'Faraområde';

  @override
  String get repeater_rebootRepeater => 'Starta om repeatern';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Starta om repeaterenheten';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Är du säker på att du vill starta om denna repeater?';

  @override
  String get repeater_regenerateIdentityKey => 'Generera om identitetsnyckel';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Generera ett nytt publikt/privat nyckelpar';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Detta kommer att generera en ny identitet för repeatern. Fortsätta?';

  @override
  String get repeater_eraseFileSystem => 'Radera filsystem';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formatera repeaterns filsystem';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'VARNING: Detta kommer att radera all data på repeatern. Detta kan inte ångras!';

  @override
  String get repeater_eraseSerialOnly =>
      'Radering är endast tillgänglig via seriell konsol.';

  @override
  String repeater_commandSent(String command) {
    return 'Kommandot skickades: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Fel vid skickande av kommando: $error';
  }

  @override
  String get repeater_confirm => 'Bekräfta';

  @override
  String get repeater_settingsSaved =>
      'Inställningarna sparades framgångsrikt.';

  @override
  String get repeater_rxGain => 'Förhöjd RX-förstärkning';

  @override
  String get repeater_rxGainHelper =>
      'Ökad känslighet, högre strömförbrukning (endast för SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Uppdatera förhöjd RX-förstärkning';

  @override
  String get repeater_multiAcks => 'Flera bekräftelser';

  @override
  String get repeater_multiAcksSubtitle =>
      'Bekräfta meddelanden via flera vägar för bättre leverans.';

  @override
  String get repeater_refreshMultiAcks => 'Uppdatera multi-ACK';

  @override
  String get repeater_networkHealth => 'Nätverkets hälsa';

  @override
  String get repeater_loopDetect => 'Identifiering av loopar';

  @override
  String get repeater_loopDetectHelper =>
      'Kasta flood-paket som ser ut som routingloopar';

  @override
  String get repeater_loopDetectOff => 'Av';

  @override
  String get repeater_loopDetectMinimal => 'Minimal';

  @override
  String get repeater_loopDetectModerate => 'Måttlig';

  @override
  String get repeater_loopDetectStrict => 'Strikt';

  @override
  String get repeater_dutyCycle => 'Arbetscykel';

  @override
  String get repeater_dutyCycleHelper => 'Maximal procentandel av sändningstid';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Information om operatören';

  @override
  String get repeater_ownerInfoHelper =>
      'Offentliga metadata för denna repeater';

  @override
  String get repeater_refreshOwnerInfo => 'Uppdatera information om operatören';

  @override
  String get repeater_floodMax => 'Max antal hopp för flood';

  @override
  String get repeater_floodMaxHelper =>
      'Maximalt antal hopp ett flood-paket kan färdas (0-64)';

  @override
  String get repeater_advancedSettings => 'Avancerad';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Finjusteringar för erfarna operatörer';

  @override
  String get repeater_pathHashMode => 'Hash-läge för sökväg';

  @override
  String get repeater_pathHashModeHelper =>
      'Storleken på denna repeaters ID i vägarna för de annonser den skickar: 1 byte (256 ID:n, upp till 64 hopp), 2 byte (65 000 ID:n, upp till 32 hopp), 3 byte (16 miljoner ID:n, upp till 21 hopp). Påverkar inte vidarebefordran: repeatrar med v1.14 eller senare vidarebefordrar alla storlekar, men äldre firmware släpper paket med ID:n på 2 eller 3 byte.';

  @override
  String get repeater_keySettings => 'Ändra identitetsnycklar';

  @override
  String get repeater_keySettingsSubtitle =>
      'Ändra det publika/privata nyckelparet';

  @override
  String get repeater_prvKey => 'Privat nyckel';

  @override
  String get repeater_prvKeyHelper =>
      'En ny privat nyckel, en hexadecimal sträng med 128 tecken.';

  @override
  String get repeater_generatePrvKey => 'Generera ett slumpmässigt nyckelpar';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Avbryt sökningen efter nyckelpar';

  @override
  String get repeater_pubKey => 'Publik nyckel';

  @override
  String get repeater_pubKeyHelper =>
      'Detta är den publika nyckeln som hör till den genererade privata nyckeln. Den kan inte anges direkt.';

  @override
  String get repeater_pubKeyPrefix => 'Önskat prefix';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Sök efter en publik nyckel som börjar med dessa hexadecimala tecken. Förväntat antal försök: $tries.';
  }

  @override
  String get repeater_txDelay => 'TX-fördröjning för flood';

  @override
  String get repeater_txDelayHelper =>
      'Återöverföringsintervall för flood-trafik, som en multiplikator av paketets överföringstid (0-2, standard 0,5). Högre värde = färre kollisioner, men långsammare leverans.';

  @override
  String get repeater_directTxDelay => 'Direkt TX-fördröjning';

  @override
  String get repeater_directTxDelayHelper =>
      'Återöverföringsintervall för direkt (icke-flood) trafik, som en multiplikator av paketets överföringstid (0-2, standard 0,3).';

  @override
  String get repeater_intThresh => 'Tröskelvärde för störning';

  @override
  String get repeater_intThreshHelper =>
      'Tröskelvärde som skickas till radions kalibrering av brusgolvet så att den filtrerar bort störningar över denna nivå. 0 stänger av – höj bara om du ser RX-fel i ett störningsfyllt frekvensband.';

  @override
  String get repeater_agcResetInterval => 'Återställningsintervall för AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Hur ofta radions automatiska förstärkningsreglering ska återställas för att återhämta sig från ett fastlåst förstärkningsläge. Sekunder, avrundat nedåt till en multipel av 4. 0 stänger av periodiska återställningar.';

  @override
  String get repeater_actionsTitle => 'Åtgärder';

  @override
  String get repeater_sendAdvert => 'Skicka flood-advert';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Sänd en flood-advert genom nätverket';

  @override
  String get repeater_sendAdvertZeroHop => 'Skicka zero-hop-advert';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Sänd en advert på ett hopp (utan reläer)';

  @override
  String get repeater_clockSync => 'Synkronisera klockan nu';

  @override
  String get repeater_clockSyncSubtitle =>
      'Ställ din telefons tid till repeatern.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action lyckades';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action misslyckades: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Inställningar sparade – starta om repeatern för att tillämpa dem';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Vissa inställningar misslyckades: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Fel vid sparande av inställningar: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Uppdatera grundinställningar';

  @override
  String get repeater_refreshRadioSettings => 'Uppdatera radioinställningar';

  @override
  String get repeater_refreshTxPower => 'Uppdatera TX-effekt';

  @override
  String get repeater_refreshPacketForwarding =>
      'Uppdatera vidarebefordran av paket';

  @override
  String get repeater_refreshGuestAccess => 'Uppdatera gäståtkomst';

  @override
  String get repeater_refreshPrivacyMode => 'Uppdatera privatläge';

  @override
  String get repeater_refreshAll => 'Uppdatera alla';

  @override
  String get repeater_settingsNotLoaded =>
      'Inställningarna har ännu inte hämtats från den här repeatern.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Vissa inställningar kunde inte hämtas. Använd uppdateringsknapparna för att försöka igen.';

  @override
  String repeater_refreshed(String label) {
    return '$label har uppdaterats';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Fel vid uppdatering av $label';
  }

  @override
  String get repeater_cliTitle => 'Repeaterns CLI';

  @override
  String get repeater_debugNextCommand => 'Felsök nästa kommando';

  @override
  String get repeater_commandHelp => 'Kommandohjälp';

  @override
  String get repeater_clearHistory => 'Rensa historik';

  @override
  String get repeater_noCommandsSent => 'Inga kommandon har skickats ännu';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Skriv ett kommando nedan eller använd snabbkommandon';

  @override
  String get repeater_enterCommandHint => 'Ange kommando...';

  @override
  String get repeater_previousCommand => 'Tidigare kommando';

  @override
  String get repeater_nextCommand => 'Nästa kommando';

  @override
  String get repeater_enterCommandFirst => 'Ange ett kommando först';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI-kommandoram';

  @override
  String repeater_cliCommandError(String error) {
    return 'Fel: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Hämta namn';

  @override
  String get repeater_cliQuickGetRadio => 'Hämta radio';

  @override
  String get repeater_cliQuickGetTx => 'Hämta TX';

  @override
  String get repeater_cliQuickNeighbors => 'Grannar';

  @override
  String get repeater_cliQuickVersion => 'Version';

  @override
  String get repeater_cliQuickAdvertise => 'Skicka advert';

  @override
  String get repeater_cliQuickClock => 'Klocka';

  @override
  String get repeater_cliQuickClockSync => 'Synkronisera klocka';

  @override
  String get repeater_cliQuickDiscovery => 'Upptäck grannar';

  @override
  String get repeater_cliHelpAdvert => 'Skickar ett advert-paket';

  @override
  String get repeater_cliHelpReboot =>
      'Startar om enheten. (notera, du får kanske \'Timeout\' vilket är normalt)';

  @override
  String get repeater_cliHelpClock =>
      'Visar aktuell tid enligt enhetens klocka.';

  @override
  String get repeater_cliHelpPassword =>
      'Ställer in ett nytt administratörslösenord för enheten.';

  @override
  String get repeater_cliHelpVersion =>
      'Visar enhetsversion och firmwarens byggdatum.';

  @override
  String get repeater_cliHelpClearStats =>
      'Återställer olika statistikräknare till noll.';

  @override
  String get repeater_cliHelpSetAf => 'Ställer in sändningstidsfaktorn.';

  @override
  String get repeater_cliHelpSetTx =>
      'Ställer LoRa-sändningseffekten i dBm. (starta om för att tillämpa)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Aktiverar eller inaktiverar repeaterrollen för denna nod.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Rumsserver) Om \'on\' tillåts inloggning med tomt lösenord, men det går inte att posta i rummet. (endast läsning)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Ställer in det maximala antalet hopp för inkommande flood-paket (om >= max vidarebefordras inte paketet).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Ställer in interferensgränsen (i dB). Standardvärdet är 14. Ställ in den på 0 för att inaktivera detektion av kanalinterferens.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Ställer in intervallet för att återställa den automatiska förstärkningsregleringen. Ställ in till 0 för att inaktivera.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Aktiverar eller inaktiverar funktionen \'dubbla ACKs\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Ställer in tidsintervallet i minuter för att skicka ett lokalt (zero-hop) advert-paket. Ställ in på 0 för att inaktivera.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Ställer in tidsintervallet i timmar för att skicka ett advert-paket via flood. Ställ in på 0 för att inaktivera.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Ställer in/uppdaterar gästlösenordet. (för repeatrar kan gästinloggningar skicka \"Get Stats\"-förfrågan)';

  @override
  String get repeater_cliHelpSetName => 'Ställer in namnet i adverten.';

  @override
  String get repeater_cliHelpSetLat =>
      'Ställer in latituden som adverten visar på kartan. (decimalgrader)';

  @override
  String get repeater_cliHelpSetLon =>
      'Ställer in longituden som adverten visar på kartan (decimalgrader).';

  @override
  String get repeater_cliHelpSetRadio =>
      'Ställer in helt nya radioparametrar och sparar dem i inställningar. Kräver kommandot \"reboot\" för att tillämpas.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Ställer in ett (experimentellt) basvärde (måste vara > 1 för effekt) för att applicera en liten fördröjning på mottagna paket, baserat på signalstyrka/poäng. Ställ in på 0 för att inaktivera.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Ställer in en faktor som multipliceras med sändningstiden för ett paket i läget flood och med ett slumpmässigt slot-system för att fördröja dess vidarebefordran (för att minska risken för kollisioner).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Samma som txdelay, men för att applicera en slumpmässig fördröjning vid vidarebefordran av direktlägespaket.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Aktivera/Inaktivera brygga.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Ställ in fördröjning innan paket sänds om.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Välj om bryggan ska återsända mottagna eller skickade paket.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Ställ in baudhastigheten för seriell länk för rs232-bryggor.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Ställ in bryggans hemlighet för espnow-bryggor.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Ställer in anpassad faktor för att justera rapporterad batterispänning (endast stödd på utvalda kort).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Ställer temporära radioparametrar för det angivna antalet minuter, vilket återgår till de ursprungliga radioparametrarna efteråt. (sparar inte i inställningar).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Ändrar ACL. Tar bort matchande post (efter pubkey-prefix) om \"permissions\" är noll. Lägger till en ny post om pubkey-hex har full längd och inte redan finns i ACL. Uppdaterar posten med matchande pubkey-prefix. Behörighetsbitarna varierar med firmware-rollen, men de två lägsta bitarna är: 0 (gäst), 1 (endast läsning), 2 (läsning och skrivning), 3 (administratör).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Hämtar bryggtyp: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Startar paketloggning till filsystemet.';

  @override
  String get repeater_cliHelpLogStop => 'Stoppar paketloggning till filsystem.';

  @override
  String get repeater_cliHelpLogErase =>
      'Raderar paketloggarna från filsystemet.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Visar en lista över andra repeaternoder som hörts via zero-hop-adverts. Varje rad är id-prefix-hex:tidsstämpel:snr×4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Tar bort den första matchande posten (efter pubkey-prefix (hex)) från grannlistan.';

  @override
  String get repeater_cliHelpRegion =>
      '(endast seriellt) Listar alla definierade regioner och aktuella flood-behörigheter.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'OBS: detta är ett specialanrop med flera kommandon. Varje efterföljande kommando är ett regionsnamn (indenterat med blanksteg för att indikera en hierarkisk relation, med minst ett blanksteg). Avslutas genom att skicka en tom rad/kommando.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Söker efter region med det givna namnprefixet (eller \"*\" för det globala scopet). Svarar med \"-> regionnamn (föräldernamn) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Lägger till eller uppdaterar en regionsdefinition med det angivna namnet.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Tar bort en regionsdefinition med det angivna namnet. (måste matcha exakt och inte ha några barnregioner)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Ställer in \'F\'lood-behörigheten för den angivna regionen. (\'*\' för det globala/gamla scopet)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Tar bort \'F\'lood-behörigheten för det angivna området. (OBS: rekommenderas inte att använda detta i detta skede på den globala/gamla omfattningen!!).';

  @override
  String get repeater_cliHelpRegionHome =>
      'Svarar med den aktuella \'hem\'-regionen. (Notera att detta ännu inte har tillämpats, reserverat för framtida användning).';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Ställer in \'hemregionen\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Sparar regionlistan/kartan till lagring.';

  @override
  String get repeater_cliHelpGps =>
      'Visar GPS-status. Om GPS är avstängd svarar den endast med \"off\", annars svarar den med \"on\", status, fix, antal satelliter.';

  @override
  String get repeater_cliHelpGpsOnOff =>
      'Aktiverar/inaktiverar GPS-strömsättningen.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synkroniserar nodens tid med GPS-klockan.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Ställer nodens position till GPS-koordinater och sparar inställningar.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Visar nodens konfiguration för plats i adverts:\n- none: inkludera inte plats i adverts\n- share: dela GPS-plats (från SensorManager)\n- prefs: använd platsen som sparats i inställningarna i adverts';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Ställer in konfigurationen för plats i adverts.';

  @override
  String get repeater_commandsListTitle => 'Kommandolista';

  @override
  String get repeater_commandsListNote =>
      'OBS: för de olika \"set ...\"-kommandona finns det även ett \"get ...\"-kommando.';

  @override
  String get repeater_general => 'Allmänt';

  @override
  String get repeater_settingsCategory => 'Inställningar';

  @override
  String get repeater_bridge => 'Brygga';

  @override
  String get repeater_logging => 'Loggning';

  @override
  String get repeater_neighborsRepeaterOnly => 'Grannar (endast repeater)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Regionhantering (endast repeater)';

  @override
  String get repeater_regionNote =>
      'Regionkommandon har införts för att hantera regiondefinitioner och behörigheter.';

  @override
  String get repeater_gpsManagement => 'GPS-hantering';

  @override
  String get repeater_gpsNote =>
      'Kommandot gps har införts för att hantera platsrelaterade ämnen.';

  @override
  String get repeater_getCategory => 'Hämta värden';

  @override
  String get repeater_powerMgmt => 'Energihantering';

  @override
  String get repeater_sensors => 'Sensorer';

  @override
  String get repeater_cliHelpPowerOff =>
      'Stänger av enheten. (ingen respons förväntas)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Återställer klockan till en känd tidpunkt och startar om enheten.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Skickar en zero-hop-advert (endast närmaste grannar).';

  @override
  String get repeater_cliHelpStartOta =>
      'Startar en firmware-uppdatering via luft, på kompatibla enheter.';

  @override
  String get repeater_cliHelpTime =>
      'Ställer in enhetens klocka till det angivna antalet sekunder sedan Unix-epoken. Klockan kan inte gå bakåt.';

  @override
  String get repeater_cliHelpBoard =>
      'Visar tillverkaren av moderkortet / hårdvaru-identifieraren.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Skickar en förfrågan om att upptäcka närliggande noder. (Endast för repeatrar)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Visar om energisparläget är aktiverat eller avstängt.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Aktiverar eller inaktiverar energisparläget (om det stöds).';

  @override
  String get repeater_cliHelpErase =>
      '(Endast för seriell kommunikation) Formaterar enhetens filsystem. Raderar alla inställningar och kontakter.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Anger den maximala tillåtna arbetscykeln för sändning i procent (1-100). Justerar internt sändningstidsfaktorn.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Ersätter enhetens privata identitetsnyckel. Återstart krävs för att tillämpa. Genererar en ny publik nyckel.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Endast SX126x) Växlar förhöjd RX-förstärkning för bättre känslighet vid högre strömförbrukning.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Anger ägarens kontaktinformation som inkluderas i adverts. Använd \'|\' för radbrytningar.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Ställer in hash-läget för sökvägen: hur många byte av varje hopps hash som hamnar i sökvägen för flood-paket som den här noden skickar. 0 = 1 byte, 1 = 2 byte, 2 = 3 byte.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Ställer in känsligheten för att detektera loopar i routningen: off, minimal, moderate eller strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Endast för seriell kommunikation) Ställer snabbt in bara frekvensen. Kräver omstart. Använd hellre \"set radio\" för alla radioparametrar.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Endast ESPNow-brygga) Anger WiFi-kanalen (1-14) som används av bryggan.';

  @override
  String get repeater_cliHelpGetName => 'Visar det konfigurerade nodnamnet.';

  @override
  String get repeater_cliHelpGetRole =>
      'Visar firmware-rollen (Repeater, Room Server, etc.).';

  @override
  String get repeater_cliHelpGetPublicKey => 'Visar enhetens publika nyckel.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Endast för seriell användning) Visar enhetens privata nyckel. Behandla detta som en hemlighet.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Visar om funktionen för att vidarebefordra paket (som en repeater) är aktiverad eller inaktiverad.';

  @override
  String get repeater_cliHelpGetTx => 'Visar aktuell TX-effekt i dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Visar den konfigurerade radiofrekvensen i MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Visar alla radioparametrar: frekvens, bandbredd, spridningsfaktor, kodningsgrad.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Endast för SX126x) Visar tillståndet för förhöjd RX-förstärkning.';

  @override
  String get repeater_cliHelpGetAf => 'Visar aktuell sändningstidsfaktor.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Visar den aktuella tillåtna arbetscykeln i procent.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Visar gränsen för kanalinterferens i dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Visar återställningsintervallet för AGC i sekunder.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Visar om dubbelbekräftelseläget är aktiverat (1) eller avstängt (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Visar om skrivskyddad gäståtkomst är tillåten.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Visar det lokala advertintervallet i minuter.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Visar intervallet för flood-adverts i timmar.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Visar det angivna gästlösenordet.';

  @override
  String get repeater_cliHelpGetLat => 'Visar den angivna latituden.';

  @override
  String get repeater_cliHelpGetLon => 'Visar den angivna longituden.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Visar grundvärdet för rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Visar txdelay-faktorn i läget flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Visar faktorn för fördröjning i direktläge.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Visar det maximala antalet hopp för flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Visar strängen med kontaktinformation för ägaren.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Visar sökvägens hash-läge (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Visar känsligheten för att detektera loopar.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Endast seriellt) Listar åtkomstkontrollposterna på en repeater.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Visar om bryggan är aktiverad.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Visar bryggans fördröjning i millisekunder.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Visar om bryggan skickar RX- eller TX-paket.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Enbart RS232-brygga) Visar bryggans baud-hastighet.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Endast ESPNow-brygga) Visar WiFi-kanal för bryggan.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Endast ESPNow-brygga) Visar bryggans delade hemlighet.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Endast för NRF52) Visar versionen av bootloadern.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Visar ADC-multiplikatorn (skalning av batterispänning).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Anger om kortet har stöd för energihantering.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Visar aktuell strömkälla: extern eller batteri.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Visar de senaste orsakerna till återställning och avstängning.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Visar batterispänningen vid start i millivolt (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Läser en anpassad sensorinställning efter nyckel.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Skriver en anpassad sensorinställning.';

  @override
  String get repeater_cliHelpSensorList =>
      'Listar alla anpassade sensorinställningar, sidindelade från ett valfritt startindex.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Visar det aktuella standardområdet.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Ställer in standardområdet. Använd \"<null>\" för att rensa.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Listar regioner som tillåter flood-trafik.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Listar regioner som nekar flood-trafik.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Endast för seriell kommunikation) Visar statistik på paketnivå.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Enbart för seriell kommunikation) Visar radiostatistik.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Enbart för seriell kommunikation) Visar statistik för firmwarens kärna.';

  @override
  String get telemetry_receivedData => 'Mottagen telemetridata';

  @override
  String get telemetry_requestTimeout =>
      'Tidsgränsen för telemetriförfrågan överskreds.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Fel vid laddning av telemetri: $error';
  }

  @override
  String get telemetry_noData => 'Inga telemetridata tillgängliga.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batteri';

  @override
  String get telemetry_voltageLabel => 'Spänning';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU-temperatur';

  @override
  String get telemetry_temperatureLabel => 'Temperatur';

  @override
  String get telemetry_currentLabel => 'Ström';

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
  String get telemetry_digitalInputLabel => 'Digital ingång';

  @override
  String get telemetry_digitalOutputLabel => 'Digital utgång';

  @override
  String get telemetry_analogInputLabel => 'Analog ingång';

  @override
  String get telemetry_analogOutputLabel => 'Analog utgång';

  @override
  String get telemetry_genericLabel => 'Allmän sensor';

  @override
  String get telemetry_luminosityLabel => 'Ljusstyrka';

  @override
  String get telemetry_presenceLabel => 'Närvaro';

  @override
  String get telemetry_humidityLabel => 'Luftfuktighet';

  @override
  String get telemetry_accelerometerLabel => 'Accelerometer';

  @override
  String get telemetry_pressureLabel => 'Tryck';

  @override
  String get telemetry_altitudeLabel => 'Höjd';

  @override
  String get telemetry_frequencyLabel => 'Frekvens';

  @override
  String get telemetry_percentageLabel => 'Procent';

  @override
  String get telemetry_concentrationLabel => 'Koncentration';

  @override
  String get telemetry_powerLabel => 'Effekt';

  @override
  String get telemetry_calculatedPowerLabel => 'Beräknad effekt (U × I)';

  @override
  String get telemetry_distanceLabel => 'Avstånd';

  @override
  String get telemetry_energyLabel => 'Energi';

  @override
  String get telemetry_directionLabel => 'Riktning';

  @override
  String get telemetry_timeLabel => 'Tid';

  @override
  String get telemetry_gyrometerLabel => 'Gyrometer';

  @override
  String get telemetry_colourLabel => 'Färg';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Brytare';

  @override
  String get telemetry_polylineLabel => 'Polylinje';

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
  String get telemetry_autoFetchQuantity => 'Antal förfrågningar';

  @override
  String get telemetry_error => 'Det gick inte att hämta data';

  @override
  String get neighbors_receivedData => 'Mottagna data om grannar';

  @override
  String get neighbors_requestTimedOut =>
      'Tidsgränsen för förfrågan om grannar överskreds.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Fel vid inläsning av grannar: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Repeaterns grannar';

  @override
  String get neighbors_noData => 'Inga grannuppgifter finns tillgängliga.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Okänd $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Hördes: $time sedan';
  }

  @override
  String get channelPath_title => 'Paketväg';

  @override
  String get channelPath_viewMap => 'Visa karta';

  @override
  String get channelPath_otherObservedPaths => 'Övriga observerade sökvägar';

  @override
  String get channelPath_repeaterHops => 'Repeaterhopp';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Förlängd timeout för spårning av sökvägen (10 s × hopp)';

  @override
  String get channelPath_noHopDetails =>
      'Hoppdetaljer finns inte för detta paket.';

  @override
  String get channelPath_messageDetails => 'Meddelandets detaljer';

  @override
  String get channelPath_senderLabel => 'Avsändare';

  @override
  String get channelPath_timeLabel => 'Tid för mottagning/skapande';

  @override
  String get channelPath_repeatsLabel => 'Upprepningar';

  @override
  String channelPath_pathLabel(int index) {
    return 'Sökväg $index';
  }

  @override
  String get channelPath_observedLabel => 'Observerat';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Observerad sökväg $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Ingen platsdata';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month kl. $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Okänt';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Direkt';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 av $total hopp';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed av $total hopp';
  }

  @override
  String get channelPath_mapTitle => 'Sökvägskarta';

  @override
  String get channelPath_noRepeaterLocations =>
      'Inga repeaterpositioner finns tillgängliga för denna sökväg.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Sökväg $index (Primär)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Sökväg';

  @override
  String get channelPath_observedPathHeader => 'Observerad sökväg';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Inga hoppdetaljer finns tillgängliga för detta paket.';

  @override
  String get channelPath_unknownRepeater => 'Okänd repeater';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Väntade på sändning via radio, s';

  @override
  String get community_title => 'Gemenskap';

  @override
  String get community_create => 'Skapa gemenskap';

  @override
  String get community_createDesc =>
      'Skapa en ny gemenskap och dela via QR-kod.';

  @override
  String get community_join => 'Gå med';

  @override
  String get community_joinTitle => 'Gå med i gemenskapen';

  @override
  String community_joinConfirmation(String name) {
    return 'Vill du gå med i communityn \"$name\"?';
  }

  @override
  String get community_scanQr => 'Skanna gemenskapens QR-kod';

  @override
  String get community_scanInstructions =>
      'Rikta kameran mot en gemenskaps QR-kod';

  @override
  String get community_showQr => 'Visa QR-kod';

  @override
  String get community_publicChannel => 'Gemenskapens publika kanal';

  @override
  String get community_hashtagChannel => 'Hashtag för gemenskapen';

  @override
  String get community_name => 'Gemenskapens namn';

  @override
  String get community_enterName => 'Ange gemenskapens namn';

  @override
  String community_created(String name) {
    return 'Community \"$name\" har skapats';
  }

  @override
  String community_joined(String name) {
    return 'Medlem i communityn \"$name\"';
  }

  @override
  String get community_qrTitle => 'Dela gemenskap';

  @override
  String community_qrInstructions(String name) {
    return 'Skanna denna QR-kod för att gå med i \"$name\"';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Community-hashtagkanaler kan endast nås av medlemmar i communityn';

  @override
  String get community_invalidQrCode => 'Ogiltig QR-kod för gemenskap';

  @override
  String get community_alreadyMember => 'Är redan medlem';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Du är redan medlem i \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Lägg till gemenskapens publika kanal';

  @override
  String get community_addPublicChannelHint =>
      'Lägg automatiskt till den offentliga kanalen för denna community';

  @override
  String get community_noCommunities =>
      'Du har inte gått med i någon gemenskap ännu';

  @override
  String get community_scanOrCreate =>
      'Skanna en QR-kod eller skapa en community för att komma igång';

  @override
  String get community_manageCommunities => 'Hantera gemenskaper';

  @override
  String get community_delete => 'Lämna gemenskap';

  @override
  String community_deleteConfirm(String name) {
    return 'Lämna \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Detta kommer också att radera $count kanal/kanaler och deras meddelanden.';
  }

  @override
  String community_deleted(String name) {
    return 'Lämnade community \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Regenerera hemlig kod';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Regenerera den hemliga nyckeln för \"$name\"? Alla medlemmar måste scanna den nya QR-koden för att fortsätta kommunicera.';
  }

  @override
  String get community_regenerate => 'Regenerera';

  @override
  String community_secretRegenerated(String name) {
    return 'Hemlighet återskapad för \"$name\"';
  }

  @override
  String get community_updateSecret => 'Uppdatera hemlighet';

  @override
  String community_secretUpdated(String name) {
    return 'Hemlighet uppdaterad för \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Skanna den nya QR-koden för att uppdatera hemligheten för \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Lägg till gemenskapens hashtag';

  @override
  String get community_addHashtagChannelDesc =>
      'Lägg till en hashtag-kanal för denna community';

  @override
  String get community_selectCommunity => 'Välj gemenskap';

  @override
  String get community_regularHashtag => 'Vanlig hashtag';

  @override
  String get community_regularHashtagDesc =>
      'Offentlig hashtag (alla kan gå med)';

  @override
  String get community_communityHashtag => 'Gemenskaps-hashtag';

  @override
  String get community_communityHashtagDesc => 'Endast för medlemmar';

  @override
  String community_forCommunity(String name) {
    return 'För $name';
  }

  @override
  String get listFilter_tooltip => 'Filtrera och sortera';

  @override
  String get listFilter_sortBy => 'Sortera efter';

  @override
  String get listFilter_latestMessages => 'Senaste meddelanden';

  @override
  String get listFilter_heardRecently => 'Hörts nyligen';

  @override
  String get listFilter_az => 'A-Z';

  @override
  String get listFilter_filters => 'Filteralternativ';

  @override
  String get listFilter_all => 'Alla';

  @override
  String get listFilter_favorites => 'Favoriter';

  @override
  String get listFilter_addToFavorites => 'Lägg till i favoriter';

  @override
  String get listFilter_removeFromFavorites => 'Ta bort från favoriter';

  @override
  String get listFilter_removeFromWardrive => 'Ignorera i Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Ta med i Wardrive';

  @override
  String get listFilter_users => 'Användare';

  @override
  String get listFilter_repeaters => 'Repeatrar';

  @override
  String get listFilter_roomServers => 'Rumsservrar';

  @override
  String get listFilter_unreadOnly => 'Endast olästa';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Ny grupp';

  @override
  String get pathTrace_you => 'Du';

  @override
  String get pathTrace_failed => 'Sökvägsspårning misslyckades.';

  @override
  String get pathTrace_notAvailable => 'Sökvägsspårning inte tillgänglig.';

  @override
  String get pathTrace_refreshTooltip => 'Uppdatera sökvägsspårning';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Hoppet bekräftat, ekot hördes inte direkt';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Ett eller flera av hoppen saknar plats!';

  @override
  String get pathTrace_clearTooltip => 'Rensa väg';

  @override
  String get losSelectStartEnd => 'Välj start- och slutnoder för LOS.';

  @override
  String losRunFailed(String error) {
    return 'Synlinjekontroll misslyckades: $error';
  }

  @override
  String get losClearAllPoints => 'Rensa alla punkter';

  @override
  String get losRunToViewElevationProfile => 'Kör LOS för att se höjdprofil';

  @override
  String get losMenuTitle => 'LOS-menyn';

  @override
  String get losMenuSubtitle =>
      'Tryck på noder eller tryck länge på kartan för anpassade punkter';

  @override
  String get losShowDisplayNodes => 'Visa displaynoder';

  @override
  String get losCustomPoints => 'Anpassade punkter';

  @override
  String losCustomPointLabel(int index) {
    return 'Anpassad $index';
  }

  @override
  String get losPointA => 'Punkt A';

  @override
  String get losPointB => 'Punkt B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenn A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenn B: $value $unit';
  }

  @override
  String get losRun => 'Kör LOS';

  @override
  String get losNoElevationData => 'Inga höjddata';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, fri sikt, minsta marginal $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, blockerad av $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: kollar...';

  @override
  String get losStatusNoData => 'LOS: inga data';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total fria, $blocked blockerade, $unknown okända';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Höjddata är inte tillgänglig för ett eller flera prover.';

  @override
  String get losErrorInvalidInput =>
      'Ogiltiga punkter/höjddata för LOS-beräkning.';

  @override
  String get losRenameCustomPoint => 'Byt namn på anpassad punkt';

  @override
  String get losPointName => 'Punktnamn';

  @override
  String get losShowPanelTooltip => 'Visa LOS-panelen';

  @override
  String get losHidePanelTooltip => 'Dölj LOS-panelen';

  @override
  String get losElevationAttribution => 'Höjddata: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Radiohorisont';

  @override
  String get losLegendLosBeam => 'Siktlinje';

  @override
  String get losLegendTerrain => 'Terräng';

  @override
  String get losBlockedSpotsTitle => 'Blockerade punkter';

  @override
  String get losBlockedSpotsHint =>
      'Tryck på en blockerad punkt för att markera den på kartan.';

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
  String get losSelectedObstructionTitle => 'Valt hinder';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Blockerad av $obstruction $heightUnit, $distanceFromA från A och $distanceFromB från B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frekvens';

  @override
  String get losFrequencyInfoTooltip => 'Visa detaljer om beräkningen';

  @override
  String get losFrequencyDialogTitle => 'Beräkning av radiohorisonten';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Med start från k=$baselineK vid $baselineFreq MHz justerar beräkningen k-faktorn till $kFactor för det aktuella $frequencyMHz MHz-bandet, som definierar den böjda radiohorisonten.';
  }

  @override
  String get contacts_pathTrace => 'Spårning';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Vägspårning till repeater';

  @override
  String get contacts_repeaterPing => 'Pinga repeater';

  @override
  String get contacts_roomPathTrace => 'Vägspårning till rumsserver';

  @override
  String get contacts_roomPing => 'Pinga rumsserver';

  @override
  String get contacts_chatTraceRoute => 'Spåra rutt';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Spåra rutt till $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Urklipp är tomt.';

  @override
  String get contacts_invalidAdvertFormat => 'Ogiltiga kontaktuppgifter';

  @override
  String get contacts_contactImported => 'Kontakten har importerats.';

  @override
  String get contacts_contactImportFailed => 'Kontakten kunde inte importeras.';

  @override
  String get discoveredContacts_export => 'Exportera upptäckta kontakter';

  @override
  String get discoveredContacts_import => 'Importera upptäckta kontakter';

  @override
  String discoveredContacts_exported(String path) {
    return 'Upptäckta kontakter exporterades till $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Det gick inte att exportera upptäckta kontakter: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Importerade $count upptäckta kontakter.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Inga kontakter hittades i importfilen.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Importerade: $imported, hoppade över redan kända: $skipped, oläsliga poster: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Filen är inte en export av upptäckta kontakter.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Importfilen är för stor (högst $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Det gick inte att importera upptäckta kontakter: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero-hop-advert';

  @override
  String get contacts_floodAdvert => 'Flood-advert';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Kopiera egen länk «meshcore://»';

  @override
  String get contacts_addContactFromClipboard =>
      'Lägg till kontakt från «meshcore://»-länk i urklipp';

  @override
  String get contacts_scanQrCode => 'Skanna QR-kod';

  @override
  String get contacts_scanQrInstructions =>
      'Rikta kameran mot en QR-kod för en MeshCore-kontakt';

  @override
  String get contacts_qrFromGallery => 'Skanna QR från galleriet';

  @override
  String get contacts_noQrCodeFound =>
      'Ingen QR-kod hittades i den valda bilden.';

  @override
  String get contacts_qrGalleryFailed => 'Kunde inte öppna galleriet.';

  @override
  String get contacts_ShareContact => 'Kopiera kontakt till Urklipp';

  @override
  String get contacts_ShareContactZeroHop => 'Dela kontakt via advert';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Kontakten skickades via advert.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Misslyckades med att skicka kontakt.';

  @override
  String get contacts_contactAdvertCopied => 'Advert kopierad till Urklipp.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopiering av advert till Urklipp misslyckades.';

  @override
  String get notification_activityTitle => 'MeshCore-aktivitet';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meddelanden',
      one: 'meddelande',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kanalmeddelanden',
      one: 'kanalmeddelande',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nya noder',
      one: 'ny nod',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Ny $contactType upptäckt';
  }

  @override
  String get notification_receivedNewMessage => 'Nytt meddelande mottaget';

  @override
  String get notification_sharedLocation => 'Delade en plats';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Delade en plats: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reagerade med $emoji';
  }

  @override
  String get notification_sentGif => 'Skickade en GIF';

  @override
  String get notification_sentImage => 'Skickade en bild';

  @override
  String get notification_actionReply => 'Svara';

  @override
  String get notification_actionMarkRead => 'Markera som läst';

  @override
  String get notification_actionMuteChannel => 'Tysta kanalen';

  @override
  String get notification_replyHint => 'Meddelande';

  @override
  String get notification_you => 'Du';

  @override
  String get notification_replyFailedTitle => 'Svaret skickades inte';

  @override
  String get notification_replyNotConnected =>
      'Ingen anslutning till en radio. Anslut igen i MeshCore Open och skicka ditt svar igen.';

  @override
  String get notification_replyTooLong =>
      'Ditt svar är för långt för att skickas från en notis. Skicka det från MeshCore Open i stället.';

  @override
  String get notification_replyUnavailable =>
      'Det här samtalet finns inte längre på den anslutna radion.';

  @override
  String get notification_replySendFailed =>
      'Ditt svar har kanske inte skickats. Kontrollera i MeshCore Open och försök igen.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open är inte igång. Öppna appen och skicka ditt svar igen.';

  @override
  String get settings_gpxExportRepeaters =>
      'Exportera repeatrar / rumsservrar till GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exporterar repeatrar / rumsservrar med plats till GPX-fil.';

  @override
  String get settings_gpxExportContacts =>
      'Exportera companion-enheter till GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Exporterar companion-enheter med en plats till GPX-fil.';

  @override
  String get settings_gpxExportAll => 'Exportera alla kontakter till GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Exporterar alla kontakter med en plats till GPX-fil.';

  @override
  String get settings_gpxExportSuccess => 'GPX-filen har exporterats.';

  @override
  String get settings_gpxExportNoContacts => 'Inga kontakter att exportera.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Stöds inte på din enhet/operativsystem';

  @override
  String get settings_gpxExportError =>
      'Det uppstod ett fel när data exporterades.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Repeater- och rumsserverplatser';

  @override
  String get settings_gpxExportChat => 'Platser för companion-enheter';

  @override
  String get settings_gpxExportAllContacts => 'Alla kontakters platser';

  @override
  String get settings_gpxExportShareText =>
      'Kartdata exporterad från meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open export av GPX-kartdata';

  @override
  String get snrIndicator_nearByRepeaters => 'Närliggande repeatrar';

  @override
  String get snrIndicator_lastSeen => 'Senast sedd';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Repeatrar som din radio hörde direkt, senast hörda först.';

  @override
  String get snrIndicator_unknownRepeater => 'Okänd repeater';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Den här repeatern finns inte i dina kontakter än. Namn, plats och alternativ visas när radion tar emot dess annonsering.';

  @override
  String get contactsSettings_title => 'Kontaktinställningar';

  @override
  String get contactsSettings_autoAddTitle => 'Automatisk upptäckt';

  @override
  String get contactsSettings_otherTitle =>
      'Andra inställningar relaterade till kontakter';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Lägg till användare automatiskt';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Tillåt companion-radion att automatiskt lägga till upptäckta användare.';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Lägg till repeatrar automatiskt';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Tillåt companion-radion att automatiskt lägga till upptäckta repeatrar.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Lägg automatiskt till rumsservrar';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Tillåt companion-radion att automatiskt lägga till upptäckta rumsservrar.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Lägg till sensorer automatiskt';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Tillåt companion-radion att automatiskt lägga till upptäckta sensorer.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Skriv över den äldsta';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'När kontaktlistan är full ersätts den äldsta icke-favoriterade kontakten.';

  @override
  String get discoveredContacts_Title => 'Lägg till upptäckta kontakter';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Rensa upptäckta kontakter';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'När detta är aktiverat tar appen bort de äldsta upptäckta kontakterna när listan över upptäckta kontakter når sin gräns på $limit poster.';
  }

  @override
  String get discoveredContacts_noMatching => 'Inga matchande kontakter';

  @override
  String get discoveredContacts_searchHint => 'Sök upptäckta kontakter';

  @override
  String get discoveredContacts_contactAdded => 'Kontakt tillagd';

  @override
  String get discoveredContacts_addContact => 'Lägg till kontakt';

  @override
  String get discoveredContacts_copyContact => 'Kopiera kontakt till urklipp';

  @override
  String get discoveredContacts_deleteContact => 'Ta bort kontakt';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Ta bort alla upptäckta kontakter';

  @override
  String get discoveredContacts_discoverDevices => 'Upptäck enheter';

  @override
  String get discoveredContacts_requestName => 'Begär namn';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Det gick inte att begära repeaterns namn';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Det gick inte att upptäcka enheter: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Är du säker på att du vill ta bort alla upptäckta kontakter?';

  @override
  String get discoveredContacts_scan => 'Sök efter noder i närheten';

  @override
  String get discoveredContacts_scanTitle => 'Noder i närheten';

  @override
  String get discoveredContacts_scanExplanation =>
      'Ber noder inom direkt radioräckvidd att identifiera sig. Repeatrar och sensorer svarar. Rumsservrar och companions gör det oftast inte.';

  @override
  String get discoveredContacts_scanning => 'Söker…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noder hittades',
      one: '1 nod hittades',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Inga noder svarade. Repeatrar begränsar hur ofta de svarar, så försök igen om en minut.';

  @override
  String get discoveredContacts_scanAgain => 'Sök igen';

  @override
  String get discoveredContacts_scanFailed =>
      'Det gick inte att skicka sökförfrågan.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signal $snr dB · de hörde oss med $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Finns redan i kontakter';

  @override
  String get discoveredContacts_scanNameLater =>
      'Namnet visas efter nästa annons';

  @override
  String get chat_sendCooldown =>
      'Vänligen vänta en stund innan du skickar igen.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Gå direkt till det äldsta olästa meddelandet';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'När du öppnar en chatt med olästa meddelanden, scrolla till det första olästa meddelandet istället för det senaste.';

  @override
  String get appSettings_languageHu => 'Ungerska';

  @override
  String get appSettings_languageJa => 'Japanska';

  @override
  String get appSettings_languageKo => 'Koreanska';

  @override
  String get radioStats_tooltip => 'Radio- och mesh-statistik';

  @override
  String get radioStats_screenTitle => 'Radiostatistik';

  @override
  String get radioStats_sectionSignal => 'Signal';

  @override
  String get radioStats_sectionAirtime => 'Sändningstid';

  @override
  String get radioStats_notConnected =>
      'Anslut till en enhet för att visa radiostatistik.';

  @override
  String get radioStats_firmwareTooOld =>
      'Radiostatistik kräver companion-firmware v8 eller senare.';

  @override
  String get radioStats_waiting => 'Väntar på data…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Brusgolv: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Senaste RSSI-värde: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Senaste SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'TX-tid (total): $seconds sekunder';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'RX-tid (total): $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Brusgolv (dBm) för de senaste mätningarna.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Brusgolv: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Hämtar radiostatistik…';

  @override
  String get radioStats_settingsTile => 'Radiostatistik';

  @override
  String get radioStats_settingsSubtitle =>
      'Brusgolv, RSSI, SNR och sändningstid';

  @override
  String get translation_title => 'Översättning';

  @override
  String get translation_enableTitle => 'Aktivera översättning';

  @override
  String get translation_enableSubtitle =>
      'Översätt inkommande meddelanden och möjliggör översättning före avsändning.';

  @override
  String get translation_composerTitle => 'Översätt innan du skickar';

  @override
  String get translation_composerSubtitle =>
      'Styr standardläget för översättningsikonen i meddelandefältet.';

  @override
  String get translation_autoIncomingTitle =>
      'Översätt meddelanden automatiskt';

  @override
  String get translation_autoIncomingSubtitle =>
      'Översätter meddelanden automatiskt för aviseringar och för chattar eller kanaler.';

  @override
  String get translation_translateMessage => 'Översätt meddelande';

  @override
  String get translation_targetLanguage => 'Målspråk';

  @override
  String get translation_useAppLanguage => 'Använd appens språk';

  @override
  String get translation_downloadedModelLabel => 'Nedladdad modell';

  @override
  String get translation_presetModelLabel =>
      'Fördefinierad Hugging Face-modell';

  @override
  String get translation_manualUrlLabel => 'Manuell modell-URL';

  @override
  String get translation_downloadModel => 'Ladda ner modellen';

  @override
  String get translation_downloading => 'Nedladdning...';

  @override
  String get translation_working => 'Arbetar...';

  @override
  String get translation_stop => 'Stopp';

  @override
  String get translation_mergingChunks =>
      'Slår samman de nedladdade delarna till en slutlig fil...';

  @override
  String get translation_downloadedModels => 'Nedladdade modeller';

  @override
  String get translation_deleteModel => 'Ta bort modell';

  @override
  String get translation_modelDownloaded =>
      'Översättningsmodellen har laddats ner.';

  @override
  String get translation_downloadStopped => 'Nedladdningen avbruten.';

  @override
  String translation_downloadFailed(String error) {
    return 'Nedladdning misslyckades: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Ange först en URL för en specifik modell.';

  @override
  String get scanner_linuxPairingShowPin => 'Visa PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Dölj PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth‑parnings‑PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Ange PIN för $deviceName (lämna tomt om ingen).';
  }

  @override
  String get translation_messageTranslation => 'Meddelandets översättning';

  @override
  String get translation_translateBeforeSending => 'Översätt innan du skickar';

  @override
  String get translation_composerEnabledHint =>
      'Meddelandena kommer att översättas innan de skickas.';

  @override
  String get translation_composerDisabledHint =>
      'Skicka meddelanden på det språk de ursprungligen skrevs på.';

  @override
  String translation_translateTo(String language) {
    return 'Översätt till $language';
  }

  @override
  String get translation_translationOptions => 'Översättningsalternativ';

  @override
  String get translation_systemLanguage => 'Språk för systemet';

  @override
  String get background_serviceTitle => 'MeshCore körs';

  @override
  String get background_serviceText => 'Håller noden ansluten';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name borttagen';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Det gick inte att ta bort: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Det gick inte att uppdatera kanalen: $error';
  }

  @override
  String get channels_mcmpCompression => 'MCMP-komprimering';

  @override
  String get channels_mcmpCompressionDescription =>
      'Använder modellen mesh-compressor';

  @override
  String get channels_copyPath => 'Kopiera meddelandets sökväg';

  @override
  String get channels_copyPathExtended =>
      'Kopiera meddelandets sökväg (utökad)';

  @override
  String get channels_copiedPath => 'Meddelandets sökväg har kopierats';

  @override
  String get channels_copyPathFailed =>
      'Det gick inte att kopiera meddelandets sökväg';

  @override
  String get settings_copyMsgPathTitle =>
      'Konfigurera kopiering av meddelandets sökväg';

  @override
  String get settings_copyMsgPathDscr =>
      'Redigera mallen som används för att sätta samman sökvägsinformationen för ett kanalmeddelande';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Redigera mallen';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Använd ersättningsmallarna:\n%hopInd% - hoppets ordning\n%hopKey% - hoppets nyckel\n%hopName% - hoppets namn\n%collisionMarker% - markering för repeaterkollision\n%div% - avgränsare (utesluts för sista hoppet)\n%hops% - antal hopp\n\\n - radbrytning';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Slutligt meddelande';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Tillgängliga mallar:\n%senderName% - avsändarens namn\n%path% - sammansatt sökväg\n%hops% - antal hopp\n\\n - radbrytning';

  @override
  String get settings_channelsSendAsBinary =>
      'Skicka utökade format binärt (kanaler)';

  @override
  String get settings_dmSendAsBinary =>
      'Skicka utökade format binärt (direktmeddelanden)';

  @override
  String get contact_typeChat => 'Chatt';

  @override
  String get contact_typeRepeater => 'Repeater';

  @override
  String get contact_typeRoom => 'Rum';

  @override
  String get contact_typeSensor => 'Sensor';

  @override
  String get contact_typeUnknown => 'Okänd';

  @override
  String get map_zoomIn => 'Zooma in';

  @override
  String get map_zoomOut => 'Zooma ut';

  @override
  String get map_centerMap => 'Centrera karta';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth kräver en Chromium-baserad webbläsare.';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS-verifierat';

  @override
  String get pathTrace_legendInferred => 'Antagen position';

  @override
  String get pathMap_viewSingle => 'Enskild';

  @override
  String get pathMap_viewCombined => 'Kombinerat';

  @override
  String get pathMap_play => 'Spela';

  @override
  String get pathMap_pause => 'Pausa';

  @override
  String get pathMap_replay => 'Återspela';

  @override
  String get pathMap_stepBack => 'Föregående hopp';

  @override
  String get pathMap_stepForward => 'Nästa hopp';

  @override
  String get pathMap_animationOn => 'Visa paketanimering';

  @override
  String get pathMap_animationOff => 'Dölj paketanimering';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Hopp $current av $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Observerade vägar: $count';
  }

  @override
  String get pathMap_primary => 'Primär';

  @override
  String pathMap_alternate(int index) {
    return 'Alternativ $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hopp',
      one: '1 hopp',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Delat segment';

  @override
  String get pathMap_legendEstimated => 'Uppskattat segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Används av $count vägar';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hopp saknar position — den visade vägen är ofullständig',
      one: '1 hopp saknar position — den visade vägen är ofullständig',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Visa allt';

  @override
  String get pathMap_hidePath => 'Dölj väg';

  @override
  String get pathMap_showPath => 'Visa väg';

  @override
  String get pathMap_collapsePanel => 'Fäll ihop panel';

  @override
  String get pathMap_expandPanel => 'Expandera panel';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Ingen position';

  @override
  String get pathMap_followPacket => 'Lås vy till paket';

  @override
  String get pathMap_unfollowPacket => 'Lås upp vy från paket';

  @override
  String get chat_canvas => 'MCOimg-canvas';

  @override
  String get chat_canvasV4Title => 'MCOimg v4 vektorcanvas';

  @override
  String get chat_canvasV4SetupTitle => 'Ny vektorcanvas';

  @override
  String get chat_canvasV4Grid => 'Koordinatrutnät';

  @override
  String get chat_canvasV4GridDescription =>
      'Ett mindre rutnät minskar payloaden, ett större ökar precisionen när figurer placeras ut.';

  @override
  String get chat_canvasV4Background => 'Bakgrund';

  @override
  String get chat_canvasV4Transparent => 'Transparent';

  @override
  String get chat_canvasV4Fill => 'Fyllning';

  @override
  String get chat_canvasV4Stroke => 'Kontur';

  @override
  String get chat_canvasV4StrokeWidth => 'Konturtjocklek';

  @override
  String get chat_canvasV4Closed => 'Slut figuren';

  @override
  String get chat_canvasV4HideFigure => 'Dölj figur';

  @override
  String get chat_canvasV4ShowFigure => 'Visa figur';

  @override
  String get chat_canvasV4MoveUp => 'Flytta upp';

  @override
  String get chat_canvasV4MoveDown => 'Flytta ned';

  @override
  String get chat_canvasV4Objects => 'Figurer';

  @override
  String get chat_canvasV4NoObjects =>
      'Det finns inga figurer på canvasen ännu';

  @override
  String get chat_canvasV4Calculate => 'Beräkna slutbilden';

  @override
  String get chat_canvasV4Redo => 'Gör om';

  @override
  String get chat_canvasV4CanvasSettings => 'Canvasinställningar';

  @override
  String get chat_canvasV4InvalidSize => 'Från 1 till 256';

  @override
  String get chat_canvasV4LoadReference => 'Läs in referensbild';

  @override
  String get chat_canvasV4HideReference => 'Dölj referensbild';

  @override
  String get chat_canvasV4ShowReference => 'Visa referensbild';

  @override
  String get chat_canvasV4RemoveReference => 'Ta bort referensbild';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'Referensbilden ingår inte i payloaden';

  @override
  String get chat_canvasV4PaletteFull => 'Dokumentet använder redan 64 färger';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes byte';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'Payloaden överskrider tillgänglig storlek med $bytes byte';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Använd stil';

  @override
  String get chat_canvasV4WaveHint => 'Ange vågens början, slut och djup';

  @override
  String get chat_canvasV4ToolSelect => 'Markera och flytta';

  @override
  String get chat_canvasV4ToolDot => 'Punkt';

  @override
  String get chat_canvasV4ToolPencil => 'Penna';

  @override
  String get chat_canvasV4ToolLine => 'Linje';

  @override
  String get chat_canvasV4ToolPolyline => 'Polylinje';

  @override
  String get chat_canvasV4PolylineHint =>
      'Placera konturens punkter. Tryck på den första punkten eller välj hur du avslutar.';

  @override
  String get chat_canvasV4FinishOpen => 'Avsluta öppen';

  @override
  String get chat_canvasV4FinishClosed => 'Slut formen';

  @override
  String get chat_canvasV4ToolRect => 'Rektangel';

  @override
  String get chat_canvasV4ToolEllipse => 'Ellips';

  @override
  String get chat_canvasV4ToolCircle => 'Cirkel';

  @override
  String get chat_canvasV4ToolWave => 'Våg';

  @override
  String get chat_canvasCrop => 'Beskär/utöka';

  @override
  String get chat_canvasResize => 'Komprimera/sträck ut';

  @override
  String get chat_canvasUnlockSize => 'Lås upp canvasstorleken';

  @override
  String get chat_canvasFormatVer => 'Codecversion';

  @override
  String get chat_canvasPalette => 'Palett';

  @override
  String get chat_canvasPaletteShow => 'Visa paletten';

  @override
  String get chat_canvasPaletteMode => 'Palettprofil';

  @override
  String get chat_canvasPaletteDynamic => 'Dynamisk';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Bassats för den dynamiska paletten';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Färger som faktiskt används';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Observera! Använd den dynamiska paletten med förnuft! Den är främst avsedd för bilder med gradienter, för att bygga en mindre palett och använda färger som inte hör till samma baspalett. Som referens: en mindre baspalett minskar kostnaden för att koda informationen om de använda nyanserna, och ett lägre totalt antal färger minskar kostnaden för varje pixel på canvasen.';

  @override
  String get chat_canvasPaletteAlpha => 'Transparensfärg';

  @override
  String get chat_canvasChangeSize => 'Ändra canvasstorleken';

  @override
  String get chat_canvasTrim => 'Beskär tomt utrymme';

  @override
  String get chat_canvasWidth => 'Bredd';

  @override
  String get chat_canvasHeight => 'Höjd';

  @override
  String get chat_canvasGridShow => 'Visa rutnätet';

  @override
  String get chat_canvasRulerShow => 'Visa linjalen';

  @override
  String get chat_canvasGridColor => 'Rutnätets färg';

  @override
  String get chat_canvasSave => 'Spara till fil';

  @override
  String get chat_canvasLoad => 'Läs in från fil';

  @override
  String get chat_formatBold => 'Fet';

  @override
  String get chat_formatItalic => 'Kursiv';

  @override
  String get chat_formatUnderline => 'Understruken';

  @override
  String get chat_formatStrikethrough => 'Genomstruken';

  @override
  String get chat_formatMono => 'Fast bredd';

  @override
  String get chat_formatColor => 'Textfärg';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Det gick inte att skicka: payloaden överskreds med $count byte. Minska antalet detaljer eller canvasstorleken.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Aktuell payload: $payload';
  }

  @override
  String get chat_canvasActive => 'Visa canvasen';

  @override
  String get chat_canvasShowLockBtn => 'Visa canvasens låsknapp';

  @override
  String get chat_canvasSendToEdit => 'Skicka till canvasen';

  @override
  String get chat_canvasSendToGallery => 'Spara i galleriet';

  @override
  String get chat_canvasGalleryShowPNG => 'Visa originalet (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Visa som Bin';

  @override
  String get chat_canvasGalleryRemove => 'Ta bort';

  @override
  String get chat_canvasGalleryRemoveConfirm =>
      'Ta bort bilden från galleriet?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'MCOimg-version: $received, den nuvarande codecen stöder upp till $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Spara till binär fil';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Det gick inte att skicka: payloaden överskreds med $count byte. Redigera bilden och försök igen.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Komprimeringsnivå';

  @override
  String get chat_canvasCompressionLevelNormal => 'Normal';

  @override
  String get chat_canvasCompressionLevelHigh => 'Hög';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Extrem';

  @override
  String get chat_showHops => 'Visa hopp';

  @override
  String get settings_modSettings => 'Inställningar för modifieringen';

  @override
  String get settings_modSettingsSubtitle =>
      'Det här avsnittet samlar alternativ som saknas i det ursprungliga meshcore_open';

  @override
  String get settings_modSettingsGeneral => 'Allmänt';

  @override
  String get settings_modSettingsVisual => 'Utseende';

  @override
  String get settings_modSettingsMessaging => 'Meddelanden';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Version';

  @override
  String get settings_mcmp_useSign => 'Meddelandesignering';

  @override
  String get settings_mcmp_signed => 'Med signaturkontroll';

  @override
  String get settings_mcmp_noSign => 'Utan signaturkontroll';

  @override
  String get settings_mcmp_senderNameCollision =>
      'Avsändarens namn är inte unikt!';

  @override
  String get chat_mcmpSignatureValid => 'Signaturen är giltig';

  @override
  String get chat_mcmpSignatureInvalid => 'Ogiltig signatur!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'Signaturen kan inte kontrolleras — avsändaren finns inte bland kontakterna';

  @override
  String get chat_mcmpSignatureTransport =>
      'Verifierad genom transportens kryptering';

  @override
  String get chat_mcmpManualRecheckSign => 'Kontrollera signaturen igen';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Signaturkontroll';

  @override
  String get chat_mcmpSigningFailed => 'Det gick inte att signera meddelandet';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3-svar på';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP-tidsstämpel';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'MCMP-tidsstämpeln skiljer sig $time sekunder från paketets tidsstämpel';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'Den signerade MCMP-tidsstämpeln skiljer sig avsevärt från mottagningstiden, med $time sekunder';
  }

  @override
  String get chat_timestampPacket => 'Paketets tidsstämpel';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: visa märket för formatversion';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: visa märket för kodningsalgoritm';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: visa bildens storlek (byte)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: visa upplösningen';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Visa bildernas original i stället för LoRa-versionerna';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Skala originalen i chattarna';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Storleksbegränsning för lottie-ersättningar';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Skala som Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Skärp originalen i chattarna';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Observera! Inaktiverar GIF-animeringen!';

  @override
  String get settings_modSettingsHideChInd => 'Dölj kanalindexet';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Visa avsändarens namn i kanalförhandsvisningen';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Dölj radiostatistiken i rubriken';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'SNR-indikator: utlös vid alla svar från repeatrar, inte bara vid adverts';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Visa citat i inkommande meddelanden som omnämnanden';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Förenklad stil för omnämnanden i meddelanden';

  @override
  String get settings_modSettingsSharedMsgHistory => 'Delad meddelandehistorik';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Sammanslagning av meddelandehistoriken som tagits emot från olika enheter; den slutliga historiken lagras endast i applikationen';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Inaktiverad';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Endast kanaler';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Endast kontakter';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Alla chattar';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Visa komprimeringsgraden';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Ta även med nodens namn';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Dölj zoompanelen på kartan';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Visa meddelandets region';

  @override
  String channels_messageRegion(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'okänd';

  @override
  String get channels_messageRegionNotMatchesWithKnown => 'ingen träff';

  @override
  String get channels_messageRegionEmpty => 'inte angiven';

  @override
  String get settings_defaultRegionScope => 'Nodens standardregion';

  @override
  String get settings_defaultRegionScopeChanged =>
      'Standardregionen har ändrats';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'Det gick inte att ändra regionen';

  @override
  String get settings_defaultRegionScopeEmpty => 'Inte angiven';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Vänta tills synkroniseringen är klar';

  @override
  String get common_reset => 'Återställ';

  @override
  String get connection_autoconnect => 'Anslut automatiskt';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'Inga vidaresändningar har hörts på $time s.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Markera meddelanden som inte skickade om inga vidaresändningar hörs inom så här många sekunder:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Observera! På grund av en mekanism i nodens firmware kan kanalmeddelanden större än ~133 byte fysiskt inte få bekräftelser och kommer alltid att markeras som misslyckade! Använd det här alternativet tillsammans med payloadgränsen i appens inställningar!';

  @override
  String get settings_selfTelemetryShow => 'Visa sensorerna';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Sortera kanalerna efter olästa meddelanden';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'Behåll TCP-anslutningen i bakgrunden';

  @override
  String get settings_modSettingsDPIchange => 'DPI-justering';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Tillämpa på ikoner';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Enfärgade avsändarnamn';

  @override
  String get chat_MCOimgOpenGallery => 'Öppna MCOimg-galleriet';

  @override
  String get chat_additionalActions => 'Åtgärdsmeny';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Allmänt';

  @override
  String get mcogallery_addPack => 'Lägg till paket';

  @override
  String get mcogallery_removePack => 'Ta bort paket';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Bekräfta borttagningen av paketet «$name»';
  }

  @override
  String get mcogallery_addGroup => 'Lägg till grupp';

  @override
  String get mcogallery_removeGroup => 'Ta bort grupp';

  @override
  String get mcogallery_showLora => 'Visa LoRa-varianten';

  @override
  String get mcogallery_showPacked => 'Visa den förbättrade varianten';

  @override
  String get chat_sendSelfContact => 'Skicka min kontakt';

  @override
  String get chat_sendContact => 'Dela kontakt';

  @override
  String get chat_addContact => 'Lägg till kontakt';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact => 'Kontakten finns redan, ersätta den?';

  @override
  String get contacts_addContactByPubkey => 'Lägg till kontakt via nyckel';

  @override
  String get contacts_addContactByPubkey_contactType => 'Kontakttyp';

  @override
  String get chat_contactIsYou => 'Det är din egen kontakt';

  @override
  String chat_contactType(String contacttype) {
    return 'Kontakttyp: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Nod';

  @override
  String get chat_contactTypeRepeater => 'Repeater';

  @override
  String get chat_contactTypeRoom => 'Rumsserver';

  @override
  String get chat_contactTypeSensor => 'Sensor';

  @override
  String get chat_myLocation => 'Skicka min position';

  @override
  String get chat_locationFromMap => 'Skicka koordinater från kartan';

  @override
  String get settings_modSettingsRoomServer => 'Rumsservrar och kontakter';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Visa rumsservrar med meddelandehistorik på samma skärm som kanalerna';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Visa kontakter med historik på samma skärm som kanalerna';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Behåll den tidigare dra-och-släpp-funktionen: att ändra kanalernas ordning ändrar deras ordning på noden, och kontakter eller servrar kan inte sorteras';

  @override
  String get settings_modSettingsMapAndLocation => 'Karta och plats';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Begär alltid plats när kartan öppnas';

  @override
  String get settings_modSettingsExactQuote =>
      'Använd exakt citering för vanliga meddelanden';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Bytegräns för att bygga citatet';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'Standardgränsen är 30. Utöver gränsen läggs 5 byte till som formaterar citatet för klienter som inte stöder den här funktionen';

  @override
  String get settings_appSettingsCustomChemistry => 'Egen';

  @override
  String get map_clearDiscoveredContactsCache => 'Rensa den lokala nodcachen';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Är du säker på att du vill rensa cachen med upptäckta kontakter? Detta påverkar inte kontakterna på själva noden.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Repeatrarnas aktivitet';

  @override
  String get app_connectionLostReconnect =>
      'Anslutningen till noden har brutits, återansluter...';

  @override
  String get app_connectionLostReconnected =>
      'Anslutningen till noden har återupprättats';

  @override
  String get app_connectionLostBreaked => 'Anslutningen till noden har brutits';

  @override
  String get contacts_batchOperations => 'Massåtgärder';

  @override
  String get contacts_batchOperations_notSelected =>
      'Du har inte valt några kontakter att behandla!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Ta bort de valda kontakterna från nodens minne?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'De valda kontakterna har tagits bort';

  @override
  String get contacts_batchOperations_removeFail =>
      'Det gick inte att ta bort kontakterna – kontrollera listan igen';

  @override
  String get contacts_batchOperations_commonSuccess => 'Åtgärden lyckades';

  @override
  String get contacts_batchOperations_commonFail =>
      'Det gick inte att slutföra åtgärden';

  @override
  String get contacts_batchOperations_selectFiltered => 'Välj de filtrerade';

  @override
  String get chat_searchMessages => 'Sök meddelanden';

  @override
  String get chat_searchMessages_placeholder =>
      'Från 3 tecken, skiftlägesokänsligt';

  @override
  String get chat_searchMessages_results => 'Sökresultat';

  @override
  String chat_searchMessages_results_found(int count) {
    return '$count meddelanden hittades';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Kanal $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Rum $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Konversation med $name';
  }

  @override
  String get app_offline => 'Offline';

  @override
  String get app_offline_unableToMessage =>
      'I offlineläge kan du inte skicka meddelanden eller utföra andra åtgärder';

  @override
  String get app_offline_sharedMode => 'Kombinerad historik';

  @override
  String get settings_infoHardware => 'Hårdvara';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 V)';

  @override
  String get chat_sendImage => 'Skicka bild';

  @override
  String get chat_imagePickFailed => 'Kunde inte öppna den bilden';

  @override
  String get imageMessages_enableTitle => 'Aktivera bildmeddelanden';

  @override
  String get imageMessages_enableSubtitle =>
      'Skicka bilder över meshnätet. Kräver en engångsnedladdning av bildmodellen.';

  @override
  String get imageMessages_modelSectionTitle => 'Bildmodell';

  @override
  String get imageMessages_downloadModel => 'Ladda ner';

  @override
  String get imageMessages_cancelDownload => 'Avbryt';

  @override
  String get imageMessages_removeModel => 'Ta bort modellen';

  @override
  String get imageMessages_modelReady => 'Färdig';

  @override
  String get imageMessages_modelNotPublished =>
      'Inte publicerad än — den här versionen kan inte ladda ner den.';

  @override
  String get imageMessages_downloadFailed =>
      'Bildmodellen kunde inte laddas ner.';

  @override
  String get imageMessages_autoProcessTitle => 'Bearbeta bilder automatiskt';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Rekonstruera varje bild så snart den kommer fram. Använder cirka 2 GB minne i ungefär en sekund varje gång; lämna avstängt för att i stället rekonstruera med ett tryck.';

  @override
  String get imageSend_title => 'Skicka bild';

  @override
  String get imageSend_cropNote =>
      'Skalad till 512 × 512 · bildförhållandet bevaras inte';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Komprimerat till ungefär $bytes byte. Mottagarens modell rekonstruerar bilden, så detaljerna skiljer sig.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'Vad mottagarna ser';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Enheten kan inte förhandsgranska rekonstruktionen.';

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
      'Bildmodellen har ännu inte laddats ner. Ladda ner den i Inställningar för att skicka bilder.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'I etern';

  @override
  String get imageSend_quality => 'Kvalitet';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Hög';

  @override
  String get imageSend_packetsLabel => 'Paket';

  @override
  String get imageSend_airtimeLabel => 'Sändningstid';

  @override
  String get imageSend_sizeLabel => 'Nyttolast';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paket',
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
  String get imageSend_radioUnknownTitle => 'Radioinställningarna är okända';

  @override
  String get imageSend_radioUnknownBody =>
      'Anslut till en enhet så att sändningstiden kan beräknas.';

  @override
  String get imageSend_longSendTitle => 'Lång sändning';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Det här upptar kanalen i ungefär $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood-routing: varje repeater inom räckhåll sänder om varje paket, så kanalen är upptagen längre än så.';

  @override
  String get imageSend_parityTitle => 'Lägg till återställningspaket';

  @override
  String get imageSend_paritySubtitle =>
      'Ett extra paket. Gruppmeddelanden kvitteras inte, så det här låter mottagaren återskapa bilden om ett enstaka paket går förlorat.';

  @override
  String get imageSend_send => 'Skicka';

  @override
  String get imageSend_cancel => 'Avbryt';

  @override
  String get imageSend_encodeFailed => 'Den här bilden kunde inte kodas.';

  @override
  String get imageSend_codecDownloading => 'Bildmodellen hämtas fortfarande.';

  @override
  String get imageSend_codecUnavailable =>
      'Bildsändning är inte tillgänglig på den här enheten.';

  @override
  String get imageSend_codecDisabled =>
      'Bildmeddelanden är avstängda i inställningarna.';

  @override
  String get imageSend_deviceUnsupported =>
      'Den här radion kan inte skicka bildpaket. Anslut en enhet med companion-firmware v1.15.0 eller senare.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Bilder färdas som gruppdata och kan därför bara skickas till en kanal — inte i ett direktmeddelande.';

  @override
  String get imageSend_tooLarge =>
      'Bilden kodades till fler paket än mesh-formatet tillåter.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paket',
      one: 'paket',
    );
    return 'Bilden skickades som $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Bilden kunde inte skickas: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Skickar bild — paket $sent av $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nod $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received av $total paket';
  }

  @override
  String get receivedImage_queued => 'Väntar på avkodning';

  @override
  String get receivedImage_tapToDecode => 'Tryck för att avkoda';

  @override
  String get receivedImage_decoding => 'Rekonstruerar… cirka 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Bilden är ofullständig — $received av $total paket har kommit fram';
  }

  @override
  String get receivedImage_corrupt => 'Bilden kunde inte rekonstrueras';

  @override
  String get receivedImage_decoderMissing =>
      'Bild mottagen — bildavkodning är avstängd';

  @override
  String get receivedImage_evicted => 'Bild inte lagrad längre';

  @override
  String get receivedImage_retry => 'Försök igen';

  @override
  String get receivedImage_decodeAgain => 'Avkoda igen';

  @override
  String get receivedImage_openSettings => 'Konfigurera';

  @override
  String get receivedImage_tapToProcess => 'Tryck för att bearbeta';

  @override
  String get receivedImage_save => 'Spara bild';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'AI-rekonstruerad från $bytes byte; finstyrkan genereras och överförs inte.';
  }

  @override
  String get receivedImage_packetInfo => 'Paketinformation';

  @override
  String get receivedImage_parityRecovered =>
      'Ett paket återskapades från återställningspaketet.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Rekonstruerad på $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Kunde inte spara bilden';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'paket',
      one: 'paket',
    );
    return '$bytes byte · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds sekunder';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String get map_copyCoordsFromMap => 'Kopiera koordinater';

  @override
  String get map_coordsCopied => 'Koordinater kopierade';

  @override
  String get appSettings_yandexApiKey => 'API-nyckel för Yandex Tiles';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Inte angiven – OpenStreetMap visas';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Ange din egen nyckel från Yandex utvecklarpanel. Den kostnadsfria Tiles API-nivån tillåter upp till 30 förfrågningar per sekund. Kartdata © Yandex.';

  @override
  String get appSettings_yandexSigningSecret =>
      'Signeringshemlighet för Yandex';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Inte angiven – förfrågningar skickas osignerade';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Valfritt. Klistra in signeringshemligheten som är kopplad till din nyckel i Yandex-konsolen. I valfritt signeringsläge fungerar även osignerade förfrågningar.';

  @override
  String get appSettings_yandexTileScale => 'Upplösning för Yandex-rutor';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Nu: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Högre värden hämtar samma ruta i större pixelstorlek — skarpare på täta skärmar, men mer trafik och cacheutrymme.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Kartrutor från Yandex Maps. Användarvillkor: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Visa markörer från...';

  @override
  String get map_markerStyleTitle => 'Markörstil';

  @override
  String get map_markerStyleColor => 'Fyllningsfärg';

  @override
  String get map_markerStyleIcon => 'Ikon';

  @override
  String get map_removeMarkerForEveryone => 'Ta bort för alla';

  @override
  String get chat_poiRemoved => 'POI borttagen';

  @override
  String get chat_blockSender => 'Blockera avsändare';

  @override
  String get chat_unblockSender => 'Avblockera avsändare';

  @override
  String get chat_senderBlocked => 'avsändare blockerad';

  @override
  String get chat_blockedSenders => 'Blockerade avsändare';

  @override
  String get chat_blockedSendersEmpty => 'Inga blockerade avsändare';

  @override
  String get chat_blockedSendersAllChannels => 'Alla kanaler';

  @override
  String get chat_blockSenderName => 'Avsändarens namn';

  @override
  String get chat_hideBlockedSenderMessages => 'Dölj meddelanderader';

  @override
  String get chat_showBlockedSenderMessages => 'Visa meddelanderader';

  @override
  String get imageSend_previewShowAsReceived => 'Visa som mottaget';

  @override
  String get imageSend_previewShowOriginal => 'Visa original';

  @override
  String get imageSend_previewAsReceived => 'Så här ser mottagarna bilden';

  @override
  String get imageSend_previewDecodeFailed =>
      'Det gick inte att avkoda förhandsgranskningen';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Visa SNR/RSSI för sista hoppet i kanaler';

  @override
  String get repeater_cliClearNeighbors => 'Rensa grannlistan';

  @override
  String get settings_backgroundPermissions =>
      'Begär bakgrundsbehörigheter på nytt';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Kontrollera undantaget från batterioptimering och begär det igen';

  @override
  String get settings_backgroundPermissionsGranted =>
      'Behörigheten är redan beviljad';

  @override
  String get chat_selectSendAction => 'Välj sändningsåtgärd';

  @override
  String get chat_sendImageLora => 'Skicka bild via MeshCore';

  @override
  String get reaction_report => 'Emoji-reaktioner';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'Meddelandehistoriken flyttades bara delvis';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Vid flytten gick det inte att återställa $histories konversationer och $messages enskilda meddelanden. Resten av historiken bevarades.';
  }

  @override
  String get messageHistoryMigrationManage => 'Hantera lagringen';

  @override
  String get settings_modSettingsMessageStorage => 'Meddelandelagring';

  @override
  String get messageHistoryDatabaseTitle => 'Databashantering';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Statistik, återställning och underhåll av meddelandehistoriken';

  @override
  String get messageHistoryDatabaseOverview => 'Databasens status';

  @override
  String get messageHistoryDatabasePath => 'Sökväg till databasen';

  @override
  String get messageHistoryDatabaseFileSize => 'Filstorlek';

  @override
  String get messageHistoryDatabaseDirectCount => 'Direktmeddelanden';

  @override
  String get messageHistoryDatabaseChannelCount => 'Kanalmeddelanden';

  @override
  String get messageHistoryDatabaseReclaimable => 'Kan frigöras';

  @override
  String get messageHistoryDatabaseQuarantine => 'Migreringskarantän';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Avvisade poster: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => 'Inga avvisade poster';

  @override
  String get messageHistoryDatabaseRetry => 'Försök återställa igen';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Kontrollera karantänen på nytt med den aktuella tolken och lägg tillbaka reparerade meddelanden i historiken.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Återställda: $restored, kvar: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Exportera diagnostik';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Skapa en rapport utan meddelandetext och kontaktnycklar.';

  @override
  String get messageHistoryDatabaseRecovery => 'Exportera återställningsdata';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Skapa en fil med enbart de avvisade posterna. Den kan innehålla privata konversationer.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Export av känsliga data';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'Återställningsfilen innehåller den ursprungliga texten i de avvisade meddelandena och identifierare för konversationerna. Granska den innan du delar den med någon.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Ta bort karantänen efter exporten?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'Återställningsfilen har sparats. Vill du ta bort de exporterade avvisade posterna ur databasen?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Ta bort karantänen';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Ta bort de avvisade posterna utan möjlighet till återställning.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Ta bort de avvisade posterna?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'Efter borttagningen går meddelanden i karantän varken att återställa eller exportera.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Underhåll';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Frigör oanvänt utrymme';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Lämna successivt tillbaka oanvända SQLite-sidor till operativsystemet.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Den här databasen kräver först en fullständig VACUUM.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (bygg om databasen helt)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Bygg om databasfilen helt. Det kan ta tid och kräva extra ledigt utrymme.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Bygga om databasen helt?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Stäng inte appen förrän åtgärden är klar. SQLite kan behöva extra utrymme motsvarande databasens nuvarande storlek.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Kopiera sökvägen';

  @override
  String get messageHistoryDatabasePathCopied => 'Sökvägen kopierad';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Filen sparad: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'Filen skickades till systemets delningsmeny';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Borttagna poster: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Åtgärden slutförd';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Åtgärden misslyckades: $error';
  }

  @override
  String get settings_supportDevelopment => 'Stöd utvecklingen';

  @override
  String get donate_intro =>
      'Tack för att du tittade förbi!\nOm du gillar den här modifieringen kan du stödja utvecklingen med en donation.';

  @override
  String get donate_tipLinkLabel => 'Länk för dricks:';

  @override
  String get donate_upstreamAuthor =>
      'Författaren till det ursprungliga meshcore_open — zjs81 — tar emot donationer här:';

  @override
  String get chat_canvasV4ToolText => 'Text';

  @override
  String get chat_canvasV4TextAlignLeft => 'Vänster';

  @override
  String get chat_canvasV4TextAlignCenter => 'Centrerat';

  @override
  String get chat_canvasV4TextAlignRight => 'Höger';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Områdets bredd: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Teckenstorlek: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Skicka vanligt meddelande om det är mindre';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Återskapa upprepningar av långa paket';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Känn igen en RX-loggkopia av vårt eget kanalmeddelande som BLE-ramgränsen kapat';

  @override
  String get chat_canvasV4TextSize => 'Textstorlek';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Tog emot ett paket av okänd undertyp ($namespace, undertyp $subtype version $version); appen kan behöva uppdateras';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Tog emot ett paket i ett format som den här appen inte kan läsa ($namespace); appen kan behöva uppdateras';
  }

  @override
  String get chat_showWithoutMarkdown => 'Visa utan Markdown';

  @override
  String get chat_showWithMarkdown => 'Visa med Markdown';

  @override
  String get channels_scanQrInstructions =>
      'Rikta kameran mot en kanals QR-kod';

  @override
  String get channels_invalidQrCode => 'Det här är ingen QR-kod för en kanal';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Kanalen \"$name\" är redan tillagd';
  }

  @override
  String get channels_shareQrHint =>
      'Skanna QR-koden för att lägga till kanalen.';

  @override
  String get channels_shareSecretKey => 'Hemlig nyckel';

  @override
  String get channels_shareRegionScope => 'Kanalens region';

  @override
  String get channels_shareKeyCopied => 'Hemlig nyckel kopierad';

  @override
  String get channels_shareLinkCopied => 'Länk kopierad';

  @override
  String get channels_shareQrTapToCopy =>
      'Tryck på QR-koden för att kopiera den som en bild.';

  @override
  String get channels_shareQrTapToShare =>
      'Tryck på QR-koden för att spara eller dela den som en bild.';

  @override
  String get channels_shareQrImageCopied => 'QR-koden kopierad som bild';

  @override
  String get channels_shareQrImageFailed =>
      'Det gick inte att skapa bilden med QR-koden';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Kanalen $name finns redan. Uppdatera dess egenskaper?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Ta emot direktmeddelanden utan att vänta på att rutten fullbordas';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Observera! Nodens privata nyckel exporteras till appens minne, så att appen själv dekrypterar paketet i stället för noden.';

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
      'Aktivera snabbare mottagning av direktmeddelanden?\nFör detta hämtas nodens privata nyckel till appens arbetsminne.';

  @override
  String get channelPath_incompletePaths => 'Ofullständiga sökvägar';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Ofullständig sökväg $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Kopiera omvänd rutt';

  @override
  String get channelPath_invertedPathCopied => 'Omvänd rutt kopierad';

  @override
  String get discoveredContacts_alreadyAdded =>
      'Noden finns redan bland kontakterna';

  @override
  String get chat_floodRegionNode => 'Nodens region';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Nodens region: $region';
  }

  @override
  String get chat_floodRegionNone => 'Ingen region';

  @override
  String get chat_stopSending => 'stoppa sändning';

  @override
  String get urlImage_enable => 'Aktivera URL-bilder';

  @override
  String get urlImage_possible =>
      'Möjlig URL-bild; aktivera den i Inställningar.';

  @override
  String get settings_radioSettingsNotApplied =>
      'Radion tillämpade inte dessa inställningar';

  @override
  String get settings_publicKeyCopied => 'Publik nyckel kopierad';

  @override
  String get channels_noFreeSlots => 'Alla kanalplatser är upptagna';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Ogiltig frekvens (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 till 30 dBm';

  @override
  String get repeater_recvErrors => 'Mottagningsfel';

  @override
  String get room_postsStored => 'Inlägg';

  @override
  String get room_postsPushed => 'Skickade inlägg';

  @override
  String get repeater_cliRegionLoadActive =>
      'Regionladdningsläge: skicka ett regionnamn per rad, indraget med blanksteg under sin förälder (lägg till F efter namnet för att tillåta flood). Rader får inget svar. Skicka en tom rad för att avsluta, och sedan \"region save\" för att spara resultatet.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Regionrad, eller tom för att avsluta';

  @override
  String get repeater_cliRegionLoadEnd => '(slut på regionladdning)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definierar en kedja av regioner i ett kommando: varje namn läggs till under det föregående; \"name,parent\" lägger till namnet och fortsätter sedan under den angivna föräldern. Svarar med regionlistan.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Anger det maximala antalet hopp för vidarebefordran av flood-paket utan regionscope (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Anger det maximala antalet hopp för vidarebefordran av flood-adverts (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Visar det maximala antalet hopp för flood-paket utan regionscope.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Visar det maximala antalet hopp för flood-adverts.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Växlar LoRa-frontändmodulens RX-gain (LNA). Kort utan denna modul svarar \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Växlar LoRa-frontändmodulens TX-gain (PA). Kort utan denna modul svarar \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Visar om LoRa-frontändmodulens RX-gain är påslagen.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Visar om LoRa-frontändmodulens TX-gain är påslagen.';

  @override
  String get repeater_bridgeNote =>
      'Endast tillgängligt på firmware byggd med en brygga (RS232 eller ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Över 158 byte: skickas högst $count gånger';
  }

  @override
  String get contacts_notInNodeMemory => 'Inte tillagd i nodens minne';

  @override
  String get contacts_addToNodeTitle => 'Lägga till i nodens minne?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return 'Bara appen känner till $contactName. Inloggning, förfrågningar, delning och meddelanden kräver att kontakten finns i nodens minne.';
  }

  @override
  String get contacts_addToNodeFailed =>
      'Det gick inte att lägga till i nodens minne';

  @override
  String get contacts_addToNodeFull => 'Nodens minne är fullt';

  @override
  String get channels_shareCopyLink => 'Kopiera länk';

  @override
  String get dataFolder_inUseTitle => 'Datamappen används redan';

  @override
  String dataFolder_inUseBody(String path) {
    return 'En annan körande kopia av appen använder den här datamappen:\n$path\n\nStäng den kopian och starta appen igen.';
  }

  @override
  String get dataFolder_unavailableTitle => 'Datamappen kan inte användas';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'Appen sparar sina data i den här mappen men kan inte skapa den eller skriva till den:\n$path\n\nFlytta appen till en mapp där du har skrivbehörighet.';
  }

  @override
  String get dataFolder_missingPath =>
      'Parametern --data-dir anger ingen mapp. Den skrivs så här: --data-dir=<sökväg>.';

  @override
  String get dataFolder_otherFolderHint =>
      'En kopia av appen kan vid start få en egen datamapp: --data-dir=<sökväg>. En relativ sökväg räknas från appens mapp.';

  @override
  String dataFolder_details(String error) {
    return 'Detaljer: $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Data från en tidigare installation hittades';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Tidigare sparade appen sina data i systemmapparna. De kan kopieras till den här datamappen:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Kopiera från:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Storlek: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Storlek: beräknas…';

  @override
  String get dataTransfer_offerCopiedBefore =>
      'De här data har redan kopierats:';

  @override
  String get dataTransfer_offerNote =>
      'De ursprungliga mapparna lämnas som de är. Stäng andra körande kopior av appen innan du kopierar.';

  @override
  String get dataTransfer_copy => 'Kopiera';

  @override
  String get dataTransfer_startEmpty => 'Börja med tomma data';

  @override
  String get dataTransfer_progressTitle => 'Kopierar data';

  @override
  String dataTransfer_progress(String copied, String total) {
    return '$copied av $total kopierat';
  }

  @override
  String get dataTransfer_progressNote =>
      'Om du stänger fönstret avbryts kopieringen; vid nästa start erbjuds den igen.';

  @override
  String get dataTransfer_failedTitle => 'Data kunde inte kopieras';

  @override
  String get dataTransfer_failedBody =>
      'De ursprungliga mapparna ändrades inte. Vid nästa start erbjuds kopieringen igen; stäng först andra kopior av appen.';

  @override
  String get dataCleanup_title => 'Ta bort gamla data?';

  @override
  String get dataCleanup_body =>
      'Vid en tidigare start kopierades data till den här datamappen. Originalen finns kvar i systemmapparna och kan tas bort om allt finns här:';

  @override
  String get dataCleanup_note =>
      'Andra nya kopior av appen erbjuds inte längre de här data. Från de delade mapparna för tillfälliga filer och dokument tas bara de filer bort som kopierats hit.';

  @override
  String get dataCleanup_keep => 'Behåll';

  @override
  String get dataCleanup_progress => 'Tar bort gamla data…';

  @override
  String dataCleanup_partial(int count) {
    return 'Vissa gamla mappar kunde inte tömmas ($count): en annan körande kopia av appen kan hålla deras filer öppna. Vid nästa start frågas det igen.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Använd även för författarens senaste meddelande';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Av: svaret på författarens senaste meddelande innehåller bara ett omnämnande. På: fallet där ditt och andras senaste meddelande inte stämmer överens och är olika meddelanden hanteras korrekt.';

  @override
  String get channelPath_deliveryConfirmedPath =>
      'Leverans bekräftad via sökväg';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Ingen leveransbekräftelse har tagits emot för meddelandet ännu, eller så kunde rutten inte fastställas.';

  @override
  String get channelPath_deliveredDirectly =>
      'Levererat direkt, utan repeatrar';

  @override
  String get channelPath_incompletePathsNote =>
      'Paket med direktmeddelanden bär bara de återstående hoppen, inte hela rutten: varje repeater tar i tur och ordning bort sig själv från den återstående sökvägen.';

  @override
  String get discoveredContacts_previouslyHeard => 'tidigare hörda noder';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'Bakgrundsläget behöver: $requirement. Tryck på alternativet igen för att gå vidare till nästa behörighet.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'Bakgrundsläget är av, det saknas fortfarande: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications =>
      'behörighet för aviseringar';

  @override
  String get map_wardriveRequirementLocationServices =>
      'påslagna platstjänster';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'platsåtkomst ”Tillåt alltid”';

  @override
  String get map_wardriveRequirementBattery =>
      'avstängd batterioptimering för appen';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'tillåten bakgrundsaktivitet (inte begränsad i batteriinställningarna)';

  @override
  String get settings_modSettingsSenderNameScale => 'Storlek på avsändarnamn';

  @override
  String get reviewMode_dialogTitle => 'Aktivera granskningsläge?';

  @override
  String get reviewMode_dialogBody =>
      'Granskningsläget ansluter till en simulerad radio med exempelkontakter, kanaler och meddelanden. Ingen riktig radio behövs.';

  @override
  String get reviewMode_confirm => 'Aktivera';

  @override
  String get reviewMode_cancel => 'Avbryt';

  @override
  String get reviewMode_banner => 'Granskningsläge — simulerad data';

  @override
  String get reviewMode_sendTest => 'Skicka testmeddelande';

  @override
  String get reviewMode_testSent => 'Ett testmeddelande kommer snart.';

  @override
  String get reviewMode_exit => 'Avsluta';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Det gick inte att starta granskningsläget: $error';
  }

  @override
  String get channels_waitForSync =>
      'Kanalerna laddas fortfarande från radion. Försök igen när synkroniseringen är klar.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Namnet är för långt (max $maxBytes byte).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: ange ett värde';
  }

  @override
  String get losMapDetailTooltip => 'Kartdetaljer';

  @override
  String get losUnitsTooltip => 'Enheter';

  @override
  String get losDistance => 'Avstånd';

  @override
  String get losClearance => 'Frigång';

  @override
  String get losBlockedBy => 'Blockeras av';

  @override
  String get losObstruction => 'Hinder';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance från A';
  }

  @override
  String get losWorstBadge => 'VÄRST';

  @override
  String losBlockedAmount(Object amount) {
    return 'Blockerad $amount';
  }

  @override
  String get losFromA => 'Från A';

  @override
  String get losFromB => 'Från B';

  @override
  String get losElevation => 'Höjd';

  @override
  String get losCenterOnMap => 'Centrera på kartan';

  @override
  String get losStatusClear => 'Fri';

  @override
  String get losStatusMarginal => 'Marginell';

  @override
  String get losStatusBlocked => 'Blockerad';

  @override
  String get losStatusCheckingShort => 'Kontrollerar';

  @override
  String get losStatusNoResult => 'Inget resultat';

  @override
  String get losSelectedPill => 'Vald';

  @override
  String get gif_tapToLoad => 'Tryck för att ladda GIF';

  @override
  String get gif_loadFailedRetry =>
      'Det gick inte att ladda GIF\nTryck för att försöka igen';

  @override
  String get qr_cameraPermissionDenied =>
      'Kamerabehörighet nekades.\nAktivera kameraåtkomst i inställningarna.';

  @override
  String get qr_cameraUnsupported => 'Kameran stöds inte på den här enheten.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Det gick inte att starta kameran.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'Bildmodellen kunde inte laddas ned: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => 'Dölj: dold tills du lämnar kartan.';

  @override
  String get map_markerRemoveHint =>
      'Ta bort: förblir dold tills du återställer den från filtermenyn.';

  @override
  String get map_markerRemoved => 'Markör borttagen';

  @override
  String get map_restoreRemovedMarkers => 'Återställ borttagna markörer';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count borttagna';
  }

  @override
  String map_markersRestored(Object count) {
    return 'Återställde $count markörer';
  }

  @override
  String get map_setLocationConfirmTitle => 'Ange som din plats?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Din nod kommer att annonsera denna position:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Ange plats';

  @override
  String get map_locationSetSuccess => 'Nodens plats uppdaterad';

  @override
  String get map_locationSetFailed =>
      'Enheten bekräftade inte den nya platsen. Försök igen.';

  @override
  String map_poiClusterTitle(Object count) {
    return '$count markörer här';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '$count delade markörer. Tryck för att visa dem.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Du och $count markörer';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Delad markör: $label';
  }

  @override
  String map_nodeMarkerSemantics(Object name, Object status, Object type) {
    return '$name, $type, $status';
  }

  @override
  String mapCache_zoomLevel(Object zoom) {
    return 'Zoom $zoom';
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
    return 'Nedladdningen avbröts. $count brickor cachades.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Området är för stort';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Det här området kräver $count brickor, vilket överskrider gränsen på $max. Välj ett mindre område eller sänk maximal zoom.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Detta raderar alla meddelanden i den här konversationen från den här enheten. Det går inte att ångra.';

  @override
  String get channels_clearChatConfirm =>
      'Detta raderar alla meddelanden i den här kanalen från den här enheten, inklusive mottagna bilder. Det går inte att ångra.';

  @override
  String get channels_timeNow => 'nu';

  @override
  String channels_timeMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String channels_timeHours(Object hours) {
    return '$hours h';
  }

  @override
  String channels_timeDays(Object days) {
    return '$days d';
  }

  @override
  String channels_indexChip(Object index) {
    return 'KAN $index';
  }

  @override
  String get reaction_unknownSender => 'Okänd';

  @override
  String get pathMap_noSelfGpsFix => 'Den lokala noden har ingen GPS-fix';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Kunde inte skicka sökvägsspårningen: $error';
  }

  @override
  String get losErrorNoInternet => 'Höjddata kräver internetanslutning';

  @override
  String get losResultStale => 'Föråldrat: antennhöjden har ändrats';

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
  String get telemetry_loading => 'Läser in telemetri…';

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
      'Inte ansluten till en radio. Anslut och försök igen.';

  @override
  String get settings_requiresConnection =>
      'Anslut till en radio för att använda detta';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Ogiltig TX-effekt ($min till $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Kontaktinställningar sparade';

  @override
  String get settings_batteryToggleHint =>
      'Tryck för att växla mellan procent och spänning';

  @override
  String get settings_publicKeyCopyHint => 'Kopiera publik nyckel';

  @override
  String get settings_locationClearHelper =>
      'Lämna båda fälten tomma för att ta bort din plats.';

  @override
  String get settings_locationCleared => 'Platsen borttagen';

  @override
  String get settings_regionFetchDiscovering =>
      'Söker efter repeatrar i närheten…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Frågar repeater $current av $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Inga repeatrar är kända ännu. Lägg till en repeater som kontakt eller vänta tills en annonserar, och försök sedan igen.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Ingen repeater i närheten svarade. Flytta dig närmare en repeater och försök igen.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Routing';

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
  String get appSettings_imageMessagesSection => 'Bildmeddelanden';

  @override
  String get appSettings_showApiKey => 'Visa API-nyckel';

  @override
  String get appSettings_hideApiKey => 'Dölj API-nyckel';

  @override
  String get translation_defaultModelName => 'Modell';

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
  String get repeater_radioDisconnected => 'Radion frånkopplad';

  @override
  String get repeater_radioDisconnectedHint =>
      'Återanslut till din radio för att skicka kommandon, uppdatera eller spara ändringar.';

  @override
  String get repeater_cliSend => 'Skicka kommando';

  @override
  String get repeater_cliCopyTranscript => 'Kopiera utskrift';

  @override
  String get repeater_cliShareTranscript => 'Dela utskrift';

  @override
  String get repeater_cliTranscriptCopied => 'Utskrift kopierad';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Rensa kommandohistoriken? Det går inte att ångra.';

  @override
  String get repeater_cliSearchCommands => 'Sök kommandon';

  @override
  String get repeater_cliNoMatchingCommands => 'Inga matchande kommandon';

  @override
  String get debugLog_clearConfirm =>
      'Rensa alla loggposter? Det går inte att ångra.';

  @override
  String get repeater_unsavedChangesTitle => 'Osparade ändringar';

  @override
  String get repeater_unsavedChangesMessage =>
      'Du har ändringar som inte har sparats i repeatern.';

  @override
  String get repeater_discardChanges => 'Förkasta';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: kommando skickat. Repeatern svarar inte på detta kommando.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $value är inte giltigt';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'TX-effekt $value ligger utanför intervallet ($min till $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'Privat nyckel måste vara exakt $length hexadecimala tecken';
  }

  @override
  String get contacts_advertFailed => 'Kunde inte skicka annonsen';

  @override
  String get contacts_manageGroups => 'Hantera grupper';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Nyckelprefix $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Ansluten till';

  @override
  String get usbChooseSerialPort => 'Välj serieport';

  @override
  String neighbors_durationSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String neighbors_durationMinutes(Object minutes, Object seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get channels_dataScopeQuestion =>
      'Ta bort kanalens data bara för den här noden, eller i den sammanslagna historiken för alla noder i appen?';

  @override
  String get channels_dataScopeThisNode => 'Den här noden';

  @override
  String get channels_dataScopeAllNodes => 'Alla noder';

  @override
  String get chat_historyLinkBanner =>
      'Det finns en meddelandehistorik för en kontakt med det här namnet men en annan nyckel.';

  @override
  String get chat_historyLinkAttach => 'Koppla';

  @override
  String get chat_historyLinkTitle => 'Koppla historiken?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'En historik hittades för en kontakt som heter ”$name” med en annan nyckel ($key). Koppla den till den här chatten bara om du är säker på att det är samma person och inte en namne. De två nycklarna blir då en kontakt i appen.';
  }

  @override
  String get chat_historyLinked => 'Historiken har kopplats.';

  @override
  String get scanner_getNodeTitle => 'Behöver du en ny nod?';

  @override
  String get scanner_getNodeBody =>
      'Plånboksstorlek, kör MeshCore, GPS med dubbla band, vattentät, 5 dagars batteritid.';

  @override
  String get scanner_getNodeAction => 'Skaffa en här';

  @override
  String get scanner_getNodeDisclosure =>
      'Affiliatelänk: varje köp stöder MeshCore Open.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Nätverkskarta';

  @override
  String get networkMap_uploadTitle => 'Dela vad min radio hör';

  @override
  String get networkMap_uploadExplanation =>
      'När detta är på och din radio är ansluten skickar appen en kort sammanfattning av paketen som din radio hör till MeshCore Opens nätverkskarta, så att alla kan se vilka repeaters som finns och hur de hänger ihop. Den skickar varje pakets typ, rutt, antal hopp, signalstyrka och storlek, plus repeaternamn och ungefärliga platser från deras egna annonser. Den skickar aldrig meddelandetext, vem som pratar med vem, kanalnamn, dina kontakter eller din exakta position: platser avrundas till cirka 2 km, och din app får ett nytt slumpmässigt ID varje dag.';

  @override
  String get networkMap_whatWeCollect => 'Vad vi samlar in';

  @override
  String get networkMap_promptTitle => 'Hjälpa till att bygga nätverkskartan?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open kan dela vad din radio hör med den offentliga nätverkskartan på map.meshcoreopen.org, så att alla kan se vilka repeaters som finns och hur de hänger ihop.\n\nDen skickar aldrig meddelandetext, vem som pratar med vem, kanalnamn, dina kontakter eller din exakta position. Platser avrundas till cirka 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Du kan ändra detta när som helst under Inställningar → Appinställningar → Nätverkskarta.';

  @override
  String get networkMap_promptAccept => 'Dela';

  @override
  String get networkMap_promptDecline => 'Nej tack';

  @override
  String get networkMap_statusOff => 'Av. Inget skickas.';

  @override
  String get networkMap_statusWaiting => 'På. Väntar på radioanslutning.';

  @override
  String get networkMap_statusNothingSent => 'På. Inget skickat ännu.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Senast skickat $time. $count paket idag.';
  }

  @override
  String get networkMap_sourceLocal => 'Lokal';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Båda';

  @override
  String get networkMap_sourceLocalHint => 'Noder som din radio har hört';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repeatrar från nätverkskartan online';

  @override
  String get networkMap_sourceBothHint =>
      'Din radios noder och nätverkskartan online';

  @override
  String get networkMap_zoomInHint =>
      'Zooma in för att se nätverkskartan online';

  @override
  String get networkMap_loadFailed =>
      'Det gick inte att ladda nätverkskartan online';

  @override
  String get networkMap_inYourContacts => 'I dina kontakter';

  @override
  String get networkMap_status => 'Status';

  @override
  String get networkMap_statusActive => 'Aktiv den senaste timmen';

  @override
  String get networkMap_statusRecent => 'Hörd under det senaste dygnet';

  @override
  String get networkMap_statusStale => 'Inte hörd på sistone';

  @override
  String get networkMap_confirmed => 'Bekräftad';

  @override
  String get networkMap_singleSource => 'Enskild källa, ännu inte bekräftad';

  @override
  String get networkMap_reports => 'Rapporter';

  @override
  String get networkMap_locationEstimated =>
      'Ungefärlig plats, uppskattad utifrån vilka som hörde den';

  @override
  String get networkMap_locationAdvertised =>
      'Ungefärlig plats, från dess egen annons';

  @override
  String get networkMap_heardByRadio => 'Hörd av din radio';

  @override
  String get networkMap_inYourArea => 'I ditt område';

  @override
  String get networkMap_farAway => 'Långt bort. Hantering når inte dit.';

  @override
  String get networkMap_addToContacts => 'Lägg till i kontakter';

  @override
  String get networkMap_manage => 'Hantera';

  @override
  String get networkMap_addedToContacts => 'Tillagd i kontakter';

  @override
  String get networkMap_addFailed => 'Det gick inte att lägga till i kontakter';

  @override
  String get networkMap_unnamed => 'Namnlös repeater';

  @override
  String get channelPath_sendAttemptsLabel => 'Sändningsförsök';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Dölj kanalens tystningsreglage';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Paus före omsändning: $seconds s';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count försök',
      one: '$count försök',
    );
    return 'Inte spritt i nätet på $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Avsändare';

  @override
  String get channels_senderNameDefault => 'standard';

  @override
  String get channels_senderNameTitle => 'Avsändarnamn';

  @override
  String get channels_senderNameBody =>
      'Du kan ändra namnet för den här kanalen.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max byte';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'En kanal med MCMP-signatur skickar under nodens namn.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Kräver firmware med versionskod 13 eller senare.';

  @override
  String get channels_senderNamePrivateRegion =>
      'Regionens nyckel finns på repeatern, så namnet kan inte ändras.';

  @override
  String get channels_senderNameResetBySign =>
      'Avsändarnamnet som angetts för den här kanalen återställs.';

  @override
  String get powerSaving_title => 'Energisparande';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Tolka förlopp bara vid sändning';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Tolkar inte radioramar för förloppet för direktleverans så länge inga sändningar följs. Mottagning av meddelanden och leveransbekräftelser behålls.';

  @override
  String get powerSaving_cacheChannelKeyHashes => 'Cacha kanalparametrar';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Återanvänder den beräknade hashen för en oförändrad kanalnyckel när inkommande paket behandlas. Kontroll och dekryptering av meddelanden behålls.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Pausa dolda statusanimationer';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Stoppar sändningsprickar och pulserande indikatorer utanför det synliga området, under en annan skärm och när appen är inaktiv. Synliga indikatorer fortsätter att animeras.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Statiska statusindikatorer';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Ersätter animerade sändningsprickar och mjukt pulserande statusindikatorer med statiska, även på skärmen. Statusar, upprepningsräknare och hantering av sändningar behålls.';

  @override
  String get powerSaving_reduceBlePluginLogs =>
      'Färre diagnosloggar för Bluetooth';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Minskar Bluetooths diagnosutdata på Android, iOS och macOS. Varningar, fel och appens ramlogg behålls. Ingen effekt på Windows, Linux eller i en webbläsare.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Skjut upp beskrivningar i ramloggen';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Skapar textbeskrivningen när den behövs för visning eller kopiering. Ramdata och tidsstämplar sparas direkt; loggens innehåll och skyddet av privata data förblir desamma.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'Uppdateringsintervall för gränssnittet';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Slår ihop vanliga uppdateringar under ett flöde av händelser. Ett längre intervall gör visningen mindre omedelbar. Behandlingen av paket och bekräftelser fördröjs inte; ändringar av anslutningsstatus behåller det ursprungliga fönstret på 50 ms.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'Profil';

  @override
  String get powerSaving_disabled => 'Av';

  @override
  String get powerSaving_balanced => 'Balanserad';

  @override
  String get powerSaving_economical => 'Sparsam';

  @override
  String get powerSaving_maximum => 'Maximal besparing';

  @override
  String get powerSaving_custom => 'Egna inställningar';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Intervall för radiostatistik på dold skärm';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Gäller när skärmen för radiostatistik är täckt eller appen är inaktiv. Den synliga skärmen uppdateras fortfarande varje sekund. Andra funktioner kan begära tätare uppdateringar.';

  @override
  String get powerSaving_customDescription =>
      'Minimivärden behåller det ursprungliga beteendet. Dina egna inställningar sparas separat från de färdiga profilerna.';

  @override
  String get powerSaving_presetDescription =>
      'Värdena i en färdig profil är fasta. Välj ”Egna inställningar” för att ändra dem var för sig.';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Pausa avfrågning för dold radioindikator';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Stoppar avfrågningen för indikatorn när den är dold, täckt av en annan skärm eller appen är inaktiv. Sändning av meddelanden och andra användare av avfrågningen behåller de uppdateringar de behöver.';

  @override
  String get powerSaving_batteryInterval =>
      'Avfrågningsintervall för nodens batteri';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Gäller när appen är öppen och i bakgrunden. Tystnadströskeln för anslutningskontrollen är $minutes minuter; längre intervall fördröjer upptäckten av en anslutning som inte svarar. Manuell uppdatering är fortfarande tillgänglig.';
  }

  @override
  String get powerSaving_gpsInterval => 'Uppdateringsintervall för nodens GPS';

  @override
  String get powerSaving_gpsDescription =>
      'Gäller när appen är öppen och i bakgrunden, bara om GPS är påslagen på noden. Ett längre intervall gör nodens visade position mindre aktuell. Telefonens GPS och wardrive ställs in separat.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Pausa bildrensning i viloläge';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'Rensningen körs bara så länge det finns ofullständiga bilder eller nyligen klara bilder som sparas för att känna igen dubbletter. Väntetiden för saknade paket är oförändrad.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Pausa dolda GIF:ar';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Stoppar GIF-bildrutor utanför det synliga området, under en annan skärm och när appen är inaktiv. Uppspelningen fortsätter när du kommer tillbaka, om du inte har pausat GIF:en manuellt.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Paus mellan återanslutningar i bakgrunden';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Bara BLE och TCP, efter de första sex pauserna på 1/2/4/8/16/30 sekunder. Gäller när appen är inaktiv; när du återvänder till appen återställs det normala schemat. En längre paus kan fördröja återställningen av anslutningen. Anslutningstiden läggs till pausen.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'Tillåt CPU-viloläge alltid när det är möjligt';

  @override
  String get powerSaving_cpuSleepBle => 'Vid BLE-anslutning';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Låt enheten vila mellan åtgärder. Enskilda val gäller i bakgrunden; alla aktiva scenarier måste tillåta viloläge. Alternativet ”Alltid” gäller oavsett scenario.';

  @override
  String get powerSaving_cpuSleepProxy => 'När companion-proxyn körs';

  @override
  String get powerSaving_cpuSleepTcp => 'Vid TCP-anslutning';

  @override
  String get powerSaving_cpuSleepTitle => 'CPU-viloläge (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'När wardrive körs';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Alltid, utan undantag';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Släpper helt våra CPU-wakelocks, även under pågående åtgärder. Enhetens viloläge kan fördröja eller avbryta dem. Wakelocks från Android och andra komponenter ändras inte.';

  @override
  String get powerSaving_blePriorityTitle => 'BLE-anslutningsläge till noden';

  @override
  String get powerSaving_blePriorityDescription =>
      'Gäller efter återanslutning till noden. ”Ursprungligt” begär ingen ändring; High prioriterar hastighet, Low power energisparande. Android och noden väljer de faktiska parametrarna; sparläget kan göra överföringen långsammare.';

  @override
  String get powerSaving_bleOriginal => 'Ursprungligt';

  @override
  String get powerSaving_bleBalanced => 'Balanserat (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Hög hastighet (High)';

  @override
  String get powerSaving_bleLowPower => 'Energisparande (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock => 'Håll inte Wi-Fi vaket för TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Tillåt vanlig energisparfunktion för Wi-Fi vid TCP-anslutning till noden, även via Tailscale. Gäller direkt, på skärmen och i bakgrunden; bakgrundstjänsten och inställningen för CPU-viloläge ändras inte. På vissa enheter kan fördröjningar eller avbrott uppstå.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Minska omskrivning av leveransstatistik';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Uppdatera bara den ändrade delen av den sparade leveransstatistiken. Innehåll och ordning förblir desamma, och sparandet fördröjs inte ytterligare.';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS: körning i bakgrunden';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Experimentella alternativ för den inbyggda bakgrundshållningen av TCP. Tillgängliga via ”Egna inställningar”; de ursprungliga värdena behåller nuvarande beteende. Skyddet av bildrutor och GPU förblir påslaget.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Pausa schemaläggning av UI-bildrutor i bakgrunden';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Lättare hantering av native hooks';

  @override
  String get powerSaving_iosImmortalizerMode => 'Läge för bakgrundshållning';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Ursprungligt (hooks och tyst ljud)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Utan ljud (experimentellt)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Utan tyst ljud kan iOS pausa appen och leveransen av meddelanden. Ljudinställningarna sparas men tillämpas inte i det här läget.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'Samplingsfrekvens för tystnadsfilen';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Ursprunglig: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'Enligt den faktiska ljudutgången';

  @override
  String get powerSaving_iosImmortalizerBuffer => 'Önskad ljudbuffert för I/O';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'En begäran till iOS, ingen garanterad hårdvarulängd. ”System” lämnar den ursprungliga inställningen oförändrad. Se det godkända värdet i diagnostiken.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'System (ursprunglig inställning)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Längd på tystnadsslingan';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Ursprungligen 1 sekund. En längre PCM-slinga tar mer minne; någon batteribesparing har inte påvisats.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'Nodens CLI: $nodeName';
  }

  @override
  String get companionCli_description => 'Tjänstekonsol för den anslutna noden';

  @override
  String get companionCli_noNode => 'Ingen nod vald';

  @override
  String get companionCli_localOnly =>
      'Kommandon körs bara på den nod som är ansluten just nu';

  @override
  String get companionCli_sharedHistory => 'Gemensam historik med angiven nod';

  @override
  String get companionCli_empty =>
      'Konsolhistoriken är tom. Prova kommandot ver.';

  @override
  String get companionCli_command => 'Kommando';

  @override
  String get companionCli_send => 'Kör kommando';

  @override
  String get companionCli_emptyReply => 'Ett tomt svar togs emot';

  @override
  String get companionCli_unavailable =>
      'För att skicka krävs en ansluten companion med protokollversion 14 eller senare (MeshCore 1.18+). Historiken är fortfarande tillgänglig.';

  @override
  String get companionCli_busy =>
      'Vänta tills det aktuella kommandot är klart.';

  @override
  String get companionCli_invalidCommand =>
      'Ange ett enda kommando utan radbrytningar eller nollbyte, minst två UTF-8-byte.';

  @override
  String get companionCli_tooLong =>
      'Kommandot överskrider gränsen: högst 172 UTF-8-byte; parametrar till set radio högst 131 byte.';

  @override
  String get companionCli_tagExhausted =>
      'Identifierarna för CLI-förfrågningar är slut. Starta om appen för att börja en ny säker session.';

  @override
  String get companionCli_timeout =>
      'Inget svar kom i tid. Kommandot kan ha körts; det upprepas inte automatiskt. Anslutningen förnyas.';

  @override
  String get companionCli_protocolError =>
      'Noden eller proxyn avvisade förfrågan.';

  @override
  String get companionCli_disconnected =>
      'Anslutningen eller noden har ändrats. Kommandot återupptas inte automatiskt.';

  @override
  String get companionCli_historyError =>
      'Konsolhistoriken kunde inte läsas eller sparas.';

  @override
  String get companionCli_sendFailed =>
      'Sändningen kunde inte bekräftas. Kommandot upprepas inte automatiskt.';

  @override
  String get cliHistory_temporary =>
      'I den här webbläsaren sparas CLI-historiken bara tills sidan laddas om. Den sparas inte i inställningarna.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Rensa den här konsolens historik för den aktuella noden? Andra noders historik behålls. Ett pågående kommando avbryts inte.';

  @override
  String get companionCli_helpNote =>
      'Kommandona körs på den anslutna companion-noden. Tryck på ett kommando för att infoga det, ersätt parametrarna <...> och tryck på skicka. Tillgängligheten beror på firmware och kort.';

  @override
  String get companionCli_helpGetTimezone =>
      'Visar den inställda UTC-förskjutningen i timmar.';

  @override
  String get companionCli_helpSetTimezone =>
      'Ställer in UTC-förskjutningen från −12 till +14 timmar, även med bråkdelar.';

  @override
  String get companionCli_helpSetPin =>
      'Ställer in BLE-PIN-koden. Skriv din egen numeriska PIN-kod efter set pin.';

  @override
  String get companionCli_helpGetCad =>
      'Visar om kanalaktivitetsdetektering (CAD) är på eller av.';

  @override
  String get companionCli_helpSetCad =>
      'Slår på eller av kanalaktivitetsdetektering (CAD).';

  @override
  String get companionCli_helpGetRxGain =>
      'Visar om radiochipets förstärkta mottagningsförstärkning är på.';

  @override
  String get companionCli_helpSetRxGain =>
      'Slår på eller av förstärkt mottagningsförstärkning. Kräver stöd i radiodrivrutinen.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Visar läget för hashlängden i sökvägen för flood-paket: 0 = 1 byte, 1 = 2 byte, 2 = 3 byte per hopp.';

  @override
  String get companionCli_helpSetTx =>
      'Ställer in LoRa-sändeffekten i dBm och tillämpar den direkt via radiodrivrutinen.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Bara firmware som byggts med Wi-Fi-gränssnitt har de här kommandona. Ändrade inställningar kräver omstart.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Visar det inställda Wi-Fi-nätverksnamnet (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Visar det sparade Wi-Fi-lösenordet i klartext.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Visar om Wi-Fi är aktiverat i inställningarna: 0 eller 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Visar om noden just nu är ansluten till Wi-Fi.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Visar nodens IP-adress på Wi-Fi, eller att anslutning saknas.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Ställer in Wi-Fi-nätverksnamnet. Starta om för att tillämpa.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Ställer in Wi-Fi-lösenordet. Starta om för att tillämpa.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Aktiverar (1) eller inaktiverar (0) Wi-Fi. Starta om för att tillämpa.';

  @override
  String get companionCli_helpClearWifi =>
      'Raderar det sparade Wi-Fi-nätverksnamnet och lösenordet. Starta om för att tillämpa.';

  @override
  String get companionCli_helpHardwareTitle => 'Kortspecifika kommandon';

  @override
  String get companionCli_helpHardwareNote =>
      'Kommandona för FEM-förstärkning beror på kortet och front-end-modulen. Fläktkommandona finns på T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Visar fläktläge, temperatur, fläktstatus och nedkylningstid på T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Ställer in fläktläget för T-Beam 1W: på, av eller automatiskt.';

  @override
  String get companionCli_helpSetFanLow =>
      'Ställer in fläktens nedre temperaturtröskel i °C: 0–100, under fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Ställer in fläktens övre temperaturtröskel i °C: över fan.lo, högst 120.';

  @override
  String get updates_automaticCheck => 'Sök efter uppdateringar på GitHub';

  @override
  String get updates_check => 'Sök efter uppdateringar';

  @override
  String get updates_checking => 'Söker efter uppdateringar…';

  @override
  String get updates_available => 'Uppdatering tillgänglig! Öppna utgåvor…';

  @override
  String get updates_found =>
      'En ny version finns tillgänglig! Tryck för att öppna sidan med utgåvor.';

  @override
  String get updates_notFound => 'Inga uppdateringar hittades';

  @override
  String get updates_failed => 'Kunde inte söka efter uppdateringar';

  @override
  String get updates_commitUnknown => 'inte angivet';

  @override
  String get updates_errorMissingCommit =>
      'Det här bygget innehåller inte appens fullständiga commit-SHA.';

  @override
  String get updates_errorUnknownCommit =>
      'Committen för det installerade bygget finns inte i GitHub-arkivet.';

  @override
  String get updates_errorDiverged =>
      'Historiken för det installerade bygget och utgåvan har gått isär; det går inte att avgöra vilket som är nyare.';

  @override
  String get updates_errorNetwork =>
      'GitHub kan inte nås. Kontrollera din internetanslutning.';

  @override
  String get updates_errorTimeout => 'GitHub svarade inte i tid.';

  @override
  String get updates_errorRateLimit =>
      'GitHub har tillfälligt begränsat förfrågningarna. Försök igen senare.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub returnerade HTTP-fel $code.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub returnerade ogiltiga uppgifter om utgåvan eller committen.';

  @override
  String get updates_errorStorage =>
      'Kunde inte spara uppdateringskontrollens status.';

  @override
  String get updates_errorBrowser =>
      'Kunde inte öppna sidan med utgåvor i webbläsaren.';

  @override
  String get notification_lowBatteryTitle => 'Låg batterinivå';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Batterinivå för $deviceName: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Radioinställningarna tillämpades, men noden bekräftade inte den nya storleken på sökvägshashen';

  @override
  String get channels_notificationSettings => 'Aviseringsinställningar';

  @override
  String get channels_notifyAll => 'Alla meddelanden';

  @override
  String get channels_notifyMentionsOnly => 'Endast omnämnanden';

  @override
  String get channels_notifyNone => 'Tyst';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Aviseringar: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Flera kontakter delar detta prefix. Namnet är bara en gissning; kontaktåtgärder är inte tillgängliga för denna post.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Tryck på fler noder för att lägga till hopp, välj hur spårningen returneras och tryck sedan på Kör ruttspårning.';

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
  String get map_pathTraceModeRoundTrip => 'Tur och retur';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Spårningen går ut via dessa hopp och kommer tillbaka samma väg.';

  @override
  String get map_pathTraceModeAsEntered => 'Som inmatat';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Spårningen följer exakt dessa hopp. Lägg själv till hoppen tillbaka till dig.';

  @override
  String get map_pathTraceViewLast => 'Visa senaste resultat';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'Radion bekräftade inte borttagningen. Kontakten togs inte bort.';

  @override
  String get contacts_removeAutoAddNote =>
      'Din radio lägger automatiskt till den här kontakttypen, så den kommer tillbaka nästa gång den skickar en annons. Stäng av automatisk tillägg i kontaktinställningarna för att behålla den borttagen.';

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
      'Gå med i en kanal eller community med dess QR-kod.';

  @override
  String get channels_joinChannelTitle => 'Gå med i kanal';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Lägga till \"$name\" på din radio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" finns redan på din radio';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Uppdatera plats';

  @override
  String get map_locationUpdated => 'Platsen uppdaterad';

  @override
  String map_locationNotShared(String name) {
    return '$name svarade utan plats';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Inget svar från $name';
  }

  @override
  String get repeater_floodMaxAdvert => 'Max antal flood-hopp för advert';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maximalt antal hopp som en flood-advert får färdas (0–64, standard 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Max antal flood-hopp utan region';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maximalt antal hopp för flood utan regionomfång (0–64, standard 64). Ett lågt värde som 3 håller trafik utan region lokal.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Samma som flood max';

  @override
  String get repeater_rxDelay => 'Mottagningsfördröjning';

  @override
  String get repeater_rxDelayHelper =>
      'Håller tillbaka flood-paket som hörs med svag signal innan de vidarebefordras, så att vägar med stark signal går först och färre dubbletter skickas (0–20, 0 stänger av det).';

  @override
  String get repeater_cad => 'Kanalaktivitetsdetektering';

  @override
  String get repeater_cadHelper =>
      'Lyssnar efter aktivitet före sändning och väntar medan kanalen är upptagen. Fungerar tillsammans med störningströskeln.';

  @override
  String get repeater_adcMultiplier => 'Kalibrering av batterispänning';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplikator för avläsningen av batterispänningen (0–10). 0 använder kortets standardvärde.';

  @override
  String get repeater_boardSupportNote =>
      'Alla kort stöder inte detta. Kort som inte stöder det avvisar ändringen.';

  @override
  String get repeater_extraSf => 'Extra spridningsfaktorer';

  @override
  String get repeater_extraSfHelper =>
      'Upp till 3 extra spridningsfaktorer att lyssna på samtidigt, separerade med kommatecken (till exempel 9,10). Lämna tomt för att stänga av.';

  @override
  String get repeater_lr2021Only =>
      'Endast för repeatrar med LR2021-radio. Andra repeatrar har inte den här inställningen och avvisar den.';

  @override
  String get chatBackground_choosePicture => 'Välj en bild';

  @override
  String get chatBackground_fade => 'Tona ut';

  @override
  String get chatBackground_none => 'Ingen';

  @override
  String get chatBackground_picture => 'Bild';

  @override
  String get chatBackground_pictureFailed => 'Kunde inte använda den bilden';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Ditt tema \"$name\" anger bakgrunden i alla chattar. Stäng av det i temat för att använda den här.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Endast för den här chatten';

  @override
  String get chatBackground_title => 'Chattbakgrund';

  @override
  String get themes_accent => 'Accentfärg';

  @override
  String get themes_accentHelp => 'Knappar, markeringar och dina chattbubblor';

  @override
  String get themes_background => 'Bakgrund';

  @override
  String get themes_backgroundHelp => 'En mörk bakgrund ger ett mörkt tema';

  @override
  String get themes_builtIn => 'Inbyggda';

  @override
  String get themes_chatBackground => 'Chattbakgrund';

  @override
  String get themes_chatBackgroundEverywhere => 'Använd i alla chattar';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Ersätter även bakgrunder som är inställda för enskilda chattar';

  @override
  String get themes_chatBackgroundHelp =>
      'Visas i chattar som inte har en egen bakgrund';

  @override
  String get themes_codeCopied => 'Temakoden kopierades';

  @override
  String get themes_copyCode => 'Kopiera temakod';

  @override
  String themes_copyName(String name) {
    return 'Kopia av $name';
  }

  @override
  String get themes_create => 'Skapa tema';

  @override
  String get themes_customize => 'Anpassa en kopia';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standardfärger, följer inställningen Ljust / Mörkt';

  @override
  String themes_deleteConfirm(String name) {
    return 'Radera temat \"$name\"?';
  }

  @override
  String get themes_editTitle => 'Redigera tema';

  @override
  String get themes_exportAll => 'Exportera mina teman';

  @override
  String get themes_exportFailed => 'Kunde inte exportera teman';

  @override
  String get themes_exportFile => 'Exportera till fil';

  @override
  String get themes_hexColor => 'Hex-färg';

  @override
  String get themes_iconChanged => 'Ändrad';

  @override
  String get themes_iconPictureFailed => 'Kunde inte använda den bilden';

  @override
  String get themes_iconRepeater => 'Repeaters';

  @override
  String get themes_iconReset => 'Använd standardikonen';

  @override
  String get themes_iconRoom => 'Rum';

  @override
  String get themes_iconSend => 'Skickaknapp';

  @override
  String get themes_iconSensor => 'Sensorer';

  @override
  String get themes_iconUsePicture => 'Använd en bild';

  @override
  String get themes_icons => 'Ikoner';

  @override
  String get themes_iconsHelp =>
      'Tryck på en ikon för att byta ut den mot en annan ikon eller en egen bild';

  @override
  String get themes_import => 'Importera tema';

  @override
  String get themes_importFile => 'Importera från fil';

  @override
  String get themes_importFileNone => 'Inga teman hittades i filen';

  @override
  String themes_importFileResult(int count) {
    return 'Importerade $count teman';
  }

  @override
  String get themes_importHint => 'Klistra in en temakod';

  @override
  String get themes_importInvalid => 'Det där är ingen giltig temakod';

  @override
  String themes_imported(String name) {
    return 'Lade till temat \"$name\"';
  }

  @override
  String get themes_lowContrast =>
      'Accentfärgen syns dåligt mot den här bakgrunden';

  @override
  String get themes_mapMarkers => 'Kartmarkörer';

  @override
  String get themes_mapMarkersHelp =>
      'Byt ut markörerna för noder och för dig själv på kartan';

  @override
  String get themes_myThemes => 'Mina teman';

  @override
  String get themes_myThemesEmpty =>
      'Skapa ett eget tema genom att välja en bakgrund och en accentfärg.';

  @override
  String get themes_name => 'Namn';

  @override
  String get themes_nameRequired => 'Ge ditt tema ett namn';

  @override
  String get themes_newTitle => 'Nytt tema';

  @override
  String get themes_pasteCode => 'Klistra in temakod';

  @override
  String get themes_preview => 'Förhandsvisning';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'Är det någon på nätet ikväll?';

  @override
  String get themes_previewOutgoing => 'Hör dig tydligt!';

  @override
  String get themes_previewSwitch => 'Aviseringar';

  @override
  String get themes_saveAndUse => 'Spara och använd';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Teman';

  @override
  String get appSettings_holidayAnimations => 'Helganimationer i meddelanden';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Fladdermöss, en kalkon, tomten eller fyrverkerier när någon skickar en helghälsning';

  @override
  String get themes_holidays => 'Helger';

  @override
  String get themes_holidayAutoSwitch => 'Byt automatiskt';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Använder varje helgs tema från 17 dagar före till själva dagen';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Temat $holiday är på automatiskt. Ditt eget tema kommer tillbaka efter helgen.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'På automatiskt';

  @override
  String get holidayGreeting_halloween =>
      'Glad Halloween|Trevlig Halloween|Happy Halloween|Gott Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Glad Thanksgiving|Trevlig Thanksgiving|Happy Thanksgiving|Glad tacksägelsedag';

  @override
  String get holidayGreeting_christmas =>
      'God jul|Glad jul|Trevlig jul|Merry Christmas|God jul och gott nytt år';

  @override
  String get holidayGreeting_newYear =>
      'Gott nytt år|Happy New Year|Ett gott nytt år';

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
  String get appSettings_languagePtPt => 'Portugisiska (Portugal)';

  @override
  String get receivedImage_syntheticBadge => 'AI-rekonstruerad';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Återansluter…';

  @override
  String get connectSheet_title => 'Anslut en radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Återanslut till $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Välj en radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB eller TCP';

  @override
  String get connectSheet_stopReconnecting => 'Sluta återansluta';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Kunde inte nå $name. Kontrollera att den är påslagen och i närheten.';
  }

  @override
  String get chat_composerOffline =>
      'Anslut till en radio för att skicka meddelanden';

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
  String get chess_menuGames => 'Schackpartier';

  @override
  String chess_menuGamesCount(int count) {
    return 'Schackpartier ($count)';
  }

  @override
  String get chess_sheetTitle => 'Schack';

  @override
  String get chess_sectionNewGame => 'Nytt parti';

  @override
  String get chess_sectionYourGames => 'Dina partier';

  @override
  String get chess_sectionInvites => 'Öppna inbjudningar';

  @override
  String get chess_sectionLive => 'Pågående partier';

  @override
  String get chess_sectionFinished => 'Avslutade';

  @override
  String get chess_newChallenge => 'Utmana någon';

  @override
  String get chess_newChallengeSubtitle =>
      'Välj någon som nyligen hörts på den här kanalen';

  @override
  String get chess_newOpenInvite => 'Skicka en öppen inbjudan';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Vem som helst på den här kanalen kan acceptera';

  @override
  String get chess_emptyTitle => 'Inga partier ännu';

  @override
  String get chess_emptySubtitle =>
      'Utmana någon eller skicka en öppen inbjudan. Alla på kanalen kan titta på.';

  @override
  String chess_vs(String white, String black) {
    return '$white mot $black';
  }

  @override
  String get chess_unknownPlayer => 'Okänd';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter utmanade $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Din öppna inbjudan';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Du utmanade $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Parti med $name';
  }

  @override
  String get chess_rowStarting => 'Väntar på att partiet ska starta';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Drag $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name söker ett parti';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name utmanade dig';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Tid per drag: $deadline';
  }

  @override
  String get chess_accept => 'Acceptera';

  @override
  String get chess_decline => 'Avböj';

  @override
  String get chess_remove => 'Ta bort';

  @override
  String get chess_cancelInvite => 'Dra tillbaka inbjudan';

  @override
  String get chess_cancelInviteTitle => 'Dra tillbaka den här inbjudan?';

  @override
  String get chess_sendFailed =>
      'Det gick inte att skicka. Kontrollera radioanslutningen.';

  @override
  String chess_challengeSent(String name) {
    return 'Utmaning skickad till $name';
  }

  @override
  String get chess_inviteSent => 'Öppen inbjudan skickad';

  @override
  String get chess_pickOpponent => 'Vem vill du utmana?';

  @override
  String get chess_noRecentSenders =>
      'Ingen har skrivit på den här kanalen nyligen.';

  @override
  String get chess_deadlineLabel => 'Tid per drag';

  @override
  String get chess_deadlineNone => 'Ingen gräns';

  @override
  String get chess_deadline15m => '15 minuter';

  @override
  String get chess_deadline1h => '1 timme';

  @override
  String get chess_deadline6h => '6 timmar';

  @override
  String get chess_deadline1d => '1 dag';

  @override
  String get chess_deadline3d => '3 dagar';

  @override
  String get chess_colourLabel => 'Din färg';

  @override
  String get chess_colourRandom => 'Slumpmässig';

  @override
  String get chess_colourWhite => 'Vit';

  @override
  String get chess_colourBlack => 'Svart';

  @override
  String get chess_sendChallenge => 'Skicka utmaning';

  @override
  String get chess_postInvite => 'Skicka inbjudan';

  @override
  String get chess_gameGone => 'Det här partiet finns inte längre.';

  @override
  String chess_playerYou(String name) {
    return '$name (du)';
  }

  @override
  String get chess_toMoveChip => 'Vid draget';

  @override
  String get chess_statusYourMove => 'Din tur';

  @override
  String chess_statusWaiting(String name) {
    return 'Väntar på $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name är vid draget';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '$time kvar för det här draget';
  }

  @override
  String get chess_statusOverdue => 'Tiden för det här draget har gått ut';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name erbjuder remi';
  }

  @override
  String get chess_statusUnknownPosition => 'Brädet visas vid nästa drag.';

  @override
  String get chess_statusUnverified =>
      'Spelarna är inte bekräftade ännu. Be om en uppdatering för att kontrollera dem.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Spelare ej bekräftade: den här telefonen hörde inte inbjudan.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Ditt drag kanske inte gick iväg. Tryck på ”Be om uppdatering” för att skicka det igen.';

  @override
  String get chess_actionResign => 'Ge upp';

  @override
  String get chess_actionOfferDraw => 'Erbjud remi';

  @override
  String get chess_actionAcceptDraw => 'Acceptera remi';

  @override
  String get chess_actionClaimTimeout => 'Kräv vinst på tid';

  @override
  String get chess_actionNudge => 'Be om uppdatering';

  @override
  String get chess_actionNudgeTooltip =>
      'Be spelarna skicka det senaste draget igen';

  @override
  String get chess_resignConfirmTitle => 'Ge upp partiet?';

  @override
  String get chess_resignConfirmBody => 'Din motståndare vinner.';

  @override
  String get chess_movesTitle => 'Drag';

  @override
  String get chess_noMovesYet => 'Inga drag ännu';

  @override
  String get chess_movesMissed => '(missat)';

  @override
  String get chess_promoteTitle => 'Förvandla till';

  @override
  String get chess_pieceQueen => 'Dam';

  @override
  String get chess_pieceRook => 'Torn';

  @override
  String get chess_pieceBishop => 'Löpare';

  @override
  String get chess_pieceKnight => 'Springare';

  @override
  String get chess_pieceKing => 'Kung';

  @override
  String get chess_piecePawn => 'Bonde';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, vit';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, svart';
  }

  @override
  String get chess_resultDraw => 'Remi';

  @override
  String chess_resultWon(String name) {
    return '$name vann';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Schackmatt';

  @override
  String get chess_endResignation => 'Uppgivning';

  @override
  String get chess_endTimeout => 'På tid';

  @override
  String get chess_endDrawAgreed => 'Remi överenskommen';

  @override
  String get chess_endStalemate => 'Patt';

  @override
  String get chess_endInsufficient => 'För få pjäser för matt';

  @override
  String get chess_endFiftyMoves => '50-dragsregeln';

  @override
  String get chess_endRepetition => 'Upprepning';

  @override
  String get chess_endCancelled => 'Inbjudan tillbakadragen';

  @override
  String get chess_endDeclined => 'Utmaning avböjd';

  @override
  String get chess_endExpired => 'Inbjudan har gått ut';

  @override
  String get chess_endTaken => 'Någon annan accepterade först';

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
  String get chess_notificationSender => 'Schack';

  @override
  String chess_notifyChallenge(String name) {
    return '$name utmanade dig på ett parti';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name accepterade ditt parti';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name accepterade ditt parti. Du spelar vit, och det är ditt drag.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name avböjde din utmaning';
  }

  @override
  String get chess_notifyTaken => 'Någon annan accepterade partiet först';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Ditt parti har startat. Du spelar vit, och det är ditt drag.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name spelade $move. Din tur.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Ditt parti med $name är slut';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name gav upp. Du vinner.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name erbjuder remi';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name accepterade remin';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name krävde vinst på tid';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name startade ett schackparti med $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name spelade $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name gav upp';
  }

  @override
  String get chess_noticeWatch => 'Titta';

  @override
  String get appSettings_gameNotices => 'Spelaviseringar i kanaler';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Visar schackpartier i kanalschatten. Du kan dölja dem för en kanal i dess meny. Att dölja dem stoppar inte partiet.';

  @override
  String get channels_gameNotices => 'Spelaviseringar';

  @override
  String get channels_gameNoticesShown => 'Visas i den här kanalen';

  @override
  String get channels_gameNoticesHidden => 'Dolda i den här kanalen';

  @override
  String get channels_gameNoticesDefault => 'Enligt appens inställning';

  @override
  String get chess_moveConfirmTitle => 'Spela detta drag?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Är du säker på att du vill spela $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Spela draget';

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
