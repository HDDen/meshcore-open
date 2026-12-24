// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Contacten';

  @override
  String get nav_channels => 'Kanalen';

  @override
  String get nav_map => 'Kaart';

  @override
  String get common_cancel => 'Annuleren';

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
  String get backupRestore_title => 'Back-up en herstel';

  @override
  String get backupRestore_subtitle =>
      'App-gegevens en radio-instellingen opslaan of herstellen';

  @override
  String get backupRestore_import => 'Importeren';

  @override
  String get backupRestore_selectImportFile => 'Bestand importeren';

  @override
  String get backupRestore_password => 'Wachtwoord (optioneel)';

  @override
  String get backupRestore_items => 'Items voor back-up en herstel';

  @override
  String get backupRestore_locationSettings => 'Locatie-instellingen';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Privésleutel (gevoelig)';

  @override
  String get backupRestore_ipfsKey => 'IPFS API-sleutel (gevoelig)';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API-sleutel (gevoelig)';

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
  String get common_connect => 'Verbinden';

  @override
  String get common_unknownDevice => 'Onbekend apparaat';

  @override
  String get common_save => 'Opslaan';

  @override
  String get common_delete => 'Verwijderen';

  @override
  String get common_deleteAll => 'Alles verwijderen';

  @override
  String get common_close => 'Sluiten';

  @override
  String get common_done => 'Klaar';

  @override
  String get common_edit => 'Bewerken';

  @override
  String get common_add => 'Toevoegen';

  @override
  String get common_settings => 'Instellingen';

  @override
  String get common_disconnect => 'Verbinding verbreken';

  @override
  String get common_connected => 'Verbonden';

  @override
  String get common_disconnected => 'Verbinding verbroken';

  @override
  String get common_create => 'Aanmaken';

  @override
  String get common_continue => 'Doorgaan';

  @override
  String get common_share => 'Delen';

  @override
  String get common_copy => 'Kopiëren';

  @override
  String get common_retry => 'Nogmaals proberen';

  @override
  String get common_hide => 'Verbergen';

  @override
  String get common_remove => 'Verwijderen';

  @override
  String get common_enable => 'Inschakelen';

  @override
  String get common_disable => 'Uitschakelen';

  @override
  String get common_undo => 'Ongedaan maken';

  @override
  String get messageStatus_sent => 'Verzonden';

  @override
  String get messageStatus_delivered => 'Afgeleverd';

  @override
  String get messageStatus_pending => 'Verzenden';

  @override
  String get messageStatus_failed => 'Niet verzonden';

  @override
  String get messageStatus_repeated => 'Herhaling gehoord';

  @override
  String get messageStatus_failedChannel =>
      'Je radio kon dit bericht niet verzenden.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Nog niet via genoeg repeaters gehoord. $resends van $maxResends keer opnieuw verzonden.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Verzonden, maar slechts via $hops van $required repeaters teruggehoord. Het kan verder zijn gekomen dan je radio kan horen.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Verzonden. Kanalen bevestigen geen aflevering, dus dit betekent alleen dat je radio het heeft verzonden.';

  @override
  String get messageStatus_sentDirect =>
      'Verzonden. Wachten op bevestiging van het contact.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer',
      one: 'Eén keer',
    );
    return '$_temp0 herhaald gehoord. Repeaters in de buurt hebben het doorgestuurd.';
  }

  @override
  String get common_reboot => 'Herstarten';

  @override
  String get common_loading => 'Laden...';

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
  String get common_autoRefresh => 'Automatisch vernieuwen';

  @override
  String get common_interval => 'Tijdsinterval';

  @override
  String get common_default => 'Standaard';

  @override
  String get common_clear => 'Wissen';

  @override
  String get common_send => 'Verzenden';

  @override
  String get common_apply => 'Toepassen';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Verbind via TCP';

  @override
  String get tcpHostLabel => 'IP-adres';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Poort';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Voer het eindpunt in en verbind';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Verbinding maken met $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Host is vereist.';

  @override
  String get tcpErrorPortInvalid =>
      'De poortwaarde moet tussen 1 en 65535 liggen.';

  @override
  String get tcpErrorUnsupported =>
      'TCP-transport wordt niet ondersteund op dit platform.';

  @override
  String get tcpErrorTimedOut => 'Time-out bij de TCP-verbinding.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Verbinding met TCP mislukt: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Laatste verbindingen';

  @override
  String get tcpBookmarksSetName => 'Naam voor bladwijzer instellen';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Wanneer gemarkeerd als favoriet, wordt deze niet uit de verbindingsgeschiedenis verwijderd';

  @override
  String get usbScreenTitle => 'Verbind via USB';

  @override
  String get usbScreenSubtitle =>
      'Selecteer een gedetecteerd serieel apparaat en maak direct verbinding met uw MeshCore-node.';

  @override
  String get usbScreenStatus => 'Selecteer een USB-apparaat';

  @override
  String get usbScreenNote =>
      'USB-serieel is actief op ondersteunde Android-apparaten en desktop-platforms.';

  @override
  String get usbScreenEmptyState =>
      'Geen USB-apparaten gevonden. Sluit er een aan en herlaad.';

  @override
  String get usbErrorPermissionDenied => 'Toegang via USB is geweigerd.';

  @override
  String get usbErrorDeviceMissing =>
      'Het geselecteerde USB-apparaat is niet meer beschikbaar.';

  @override
  String get usbErrorInvalidPort => 'Selecteer een geldig USB-apparaat.';

  @override
  String get usbErrorBusy =>
      'Een ander verzoek om een USB-verbinding is al in behandeling.';

  @override
  String get usbErrorNotConnected => 'Er is geen USB-apparaat aangesloten.';

  @override
  String get usbErrorOpenFailed =>
      'Kon het geselecteerde USB-apparaat niet openen.';

  @override
  String get usbErrorConnectFailed =>
      'Kon geen verbinding maken met het geselecteerde USB-apparaat.';

  @override
  String get usbErrorUnsupported =>
      'USB-serieel wordt niet ondersteund op dit platform.';

  @override
  String get usbErrorAlreadyActive => 'Een USB-verbinding is al actief.';

  @override
  String get usbErrorNoDeviceSelected => 'Geen USB-apparaat is geselecteerd.';

  @override
  String get usbErrorPortClosed => 'De USB-verbinding is niet actief.';

  @override
  String get usbErrorConnectTimedOut =>
      'Time-out bij het verbinden. Zorg ervoor dat het apparaat USB Companion-firmware heeft.';

  @override
  String get usbFallbackDeviceName => 'Web Serial-apparaat';

  @override
  String get usbStatus_notConnected => 'Selecteer een USB-apparaat';

  @override
  String get usbStatus_connecting => 'Verbinding maken met USB-apparaat...';

  @override
  String get usbStatus_searching => 'Zoeken naar USB-apparaten...';

  @override
  String usbConnectionFailed(String error) {
    return 'Fout bij de USB-verbinding: $error';
  }

  @override
  String get scanner_scanning => 'Scannen naar apparaten...';

  @override
  String get scanner_connecting => 'Verbinden...';

  @override
  String get scanner_disconnecting => 'Verbinding verbreken...';

  @override
  String get scanner_notConnected => 'Niet verbonden';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Verbonden met $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Zoeken naar MeshCore apparaten...';

  @override
  String get scanner_tapToScan =>
      'Tik op Scannen om MeshCore-apparaten te vinden';

  @override
  String scanner_connectionFailed(String error) {
    return 'Verbinding mislukt: $error';
  }

  @override
  String get scanner_stop => 'Stoppen';

  @override
  String get scanner_scan => 'Scannen';

  @override
  String get scanner_bluetoothOff => 'Bluetooth is uitgeschakeld';

  @override
  String get scanner_bluetoothOffMessage =>
      'Zorg ervoor dat Bluetooth is ingeschakeld om naar apparaten te zoeken.';

  @override
  String get scanner_chromeRequired => 'Chrome-browser vereist';

  @override
  String get scanner_chromeRequiredMessage =>
      'Deze webapplicatie vereist Google Chrome of een op Chromium gebaseerde browser voor Bluetooth-ondersteuning.';

  @override
  String get scanner_enableBluetooth => 'Activeer Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth is niet beschikbaar in de browser. Verbind dan via USB.';

  @override
  String get device_quickSwitch => 'Snel wisselen';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Instellingen';

  @override
  String get settings_deviceInfo => 'Apparaatinformatie';

  @override
  String get settings_appSettings => 'App Instellingen';

  @override
  String get settings_appSettingsSubtitle =>
      'Notificaties, berichten en kaartinstellingen';

  @override
  String get settings_nodeSettings => 'Node Instellingen';

  @override
  String get settings_nodeName => 'Nodenaam';

  @override
  String get settings_nodeNameNotSet => 'Niet ingesteld';

  @override
  String get settings_nodeNameHint => 'Voer nodenaam in';

  @override
  String get settings_nodeNameUpdated => 'Naam bijgewerkt';

  @override
  String get settings_radioSettings => 'Radio Instellingen';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frequentie, vermogen, spreidingsfactor';

  @override
  String get settings_radioSettingsUpdated => 'Radio instellingen bijgewerkt';

  @override
  String get settings_regionSettings => 'Regio\'s';

  @override
  String get settings_regionSettingsSubtitle => 'Opgeslagen regio\'s beheren';

  @override
  String get settings_regionEmptyExplanation =>
      'Regio\'s beperken flood-berichten tot repeaters in een gebied. Haal ze op bij repeaters in de buurt of voeg er een toe op naam.';

  @override
  String get settings_regionFetchFromRepeaters => 'Ophalen bij repeaters';

  @override
  String get settings_regionDefault => 'Standaardregio';

  @override
  String get settings_regionDefaultSubtitle =>
      'Gebruikt door kanalen zonder eigen regio';

  @override
  String get settings_regionDefaultNone => 'Geen';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Standaard van radio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Geen regio (onbeperkt)';

  @override
  String get settings_regionRadioDefault => 'Standaardregio van radio';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Opgeslagen op de radio. Floods zonder regio gebruiken deze, vanuit deze app en vanuit elke andere app die met de radio is verbonden.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Standaardregio van radio bijgewerkt';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Kan de standaardregio van de radio niet bijwerken';

  @override
  String get settings_regionManagement_screenTitle => 'Regiobeheer';

  @override
  String get settings_regionNameHint => 'Voer de naam van de regio in';

  @override
  String get settings_regionAddRegion => 'Regio toevoegen';

  @override
  String get settings_regionFetchRegions =>
      'Regio\'s opvragen bij de repeaters';

  @override
  String get settings_regionFetchRegionsFail => 'Geen regio\'s gevonden';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Deze regio is al toegevoegd';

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
  String get settings_regionName => 'Naam van de regio';

  @override
  String get settings_regionDeleted => 'Regio verwijderd';

  @override
  String get settings_deleteRegion => 'Regio verwijderen';

  @override
  String settings_deleteRegionConfirm(String region) {
    return '\"$region\" uit de lijst met regio\'s verwijderen?';
  }

  @override
  String get settings_location => 'Locatie';

  @override
  String get settings_locationSubtitle => 'GPS coördinaten';

  @override
  String get settings_locationUpdated =>
      'Locatie- en GPS-instellingen bijgewerkt';

  @override
  String get settings_locationBothRequired =>
      'Voer zowel breedte- als lengtegraad in.';

  @override
  String get settings_locationInvalid =>
      'Ongeldige breedtegraad of lengtegraad.';

  @override
  String get settings_locationGPSEnable => 'GPS inschakelen';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Activeer automatisch locatieupdates via GPS.';

  @override
  String get settings_locationIntervalSec => 'Interval voor GPS (Seconden)';

  @override
  String get settings_locationIntervalInvalid =>
      'Het interval moet minstens 60 seconden en minder dan 86400 seconden zijn.';

  @override
  String get settings_latitude => 'Breedtegraad';

  @override
  String get settings_longitude => 'Lengtegraad';

  @override
  String get settings_contactSettings => 'Contactinstellingen';

  @override
  String get settings_contactSettingsSubtitle =>
      'Instellingen voor het toevoegen van contacten';

  @override
  String get settings_privacyMode => 'Privacy-modus';

  @override
  String get settings_privacyModeSubtitle =>
      'Naam/locatie verbergen in adverts';

  @override
  String get settings_privacyModeToggle =>
      'Schakel de privacymodus in om je naam en locatie in adverts te verbergen.';

  @override
  String get settings_privacyModeEnabled => 'Privacy modus is ingeschakeld';

  @override
  String get settings_privacyModeDisabled => 'Privacy modus is uitgeschakeld';

  @override
  String get settings_privacy => 'Privacyinstellingen';

  @override
  String get settings_privacySubtitle =>
      'Beheer welke informatie wordt gedeeld';

  @override
  String get settings_privacySettingsDescription =>
      'Kies welke informatie uw apparaat deelt met anderen';

  @override
  String get settings_denyAll => 'Weiger alles';

  @override
  String get settings_allowByContact => 'Alleen contacten die ik toesta';

  @override
  String get settings_allowAll => 'Alles toestaan';

  @override
  String get settings_telemetryBaseMode => 'Telemetrie-basismodus';

  @override
  String get settings_telemetryLocationMode => 'Telemetrie-locatiemodus';

  @override
  String get settings_telemetryEnvironmentMode => 'Telemetrie-omgevingsmodus';

  @override
  String get settings_telemetryPerContactHint =>
      'Om een contact toe te staan, open je de chat en kies je Contactinstellingen in het menu.';

  @override
  String get settings_advertLocation => 'Locatie in advert';

  @override
  String get settings_advertLocationSubtitle => 'Locatie opnemen in advert.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatische zero-hop-advert bij GPS-update';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Wanneer de GPS-locatie verandert, een zero-hop-advert verzenden (vereist locatie in advert).';

  @override
  String get settings_multiAck => 'Meerdere bevestigingen';

  @override
  String get settings_multiAckSubtitle =>
      'Stuur extra ACKs voor betere aflevering; gebruikt meer zendtijd';

  @override
  String get settings_telemetryModeUpdated => 'Telemetrie-modus bijgewerkt';

  @override
  String get settings_actions => 'Acties';

  @override
  String get settings_export => 'Exporteren';

  @override
  String get settings_exportSubtitle =>
      'Contacten en repeaters exporteren als GPX';

  @override
  String get settings_deleteAllPaths => 'Alle paden verwijderen';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Alle lokale routegegevens van contacten wissen. Routes op de node worden niet beïnvloed.';

  @override
  String get settings_sendAdvertisement => 'Advert verzenden';

  @override
  String get settings_sendAdvertisementSubtitle => 'Nu aanwezigheid uitzenden';

  @override
  String get settings_advertisementSent => 'Advert verzonden';

  @override
  String get settings_syncTime => 'Tijd Synchroniseren';

  @override
  String get settings_syncTimeSubtitle =>
      'Stel de apparaatklok in op de tijd van de telefoon.';

  @override
  String get settings_timeSynchronized => 'Tijd gesynchroniseerd';

  @override
  String get settings_refreshContacts => 'Contacten vernieuwen';

  @override
  String get settings_refreshContactsSubtitle =>
      'Contactlijst opnieuw laden van het apparaat';

  @override
  String get settings_rebootDevice => 'Apparaat opnieuw opstarten';

  @override
  String get settings_rebootDeviceSubtitle => 'Herstart het MeshCore-apparaat';

  @override
  String get settings_rebootDeviceConfirm =>
      'Ben je er zeker van dat je het apparaat opnieuw wilt opstarten? Je wordt losgekoppeld.';

  @override
  String get settings_debug => 'Foutopsporing';

  @override
  String get settings_companionDebugLog => 'Debuglog van de companion';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB commando\'s, antwoorden en ruwe data';

  @override
  String get settings_appDebugLog => 'Debuglog van de app';

  @override
  String get settings_appDebugLogSubtitle => 'Toepassingsdebugberichten';

  @override
  String get settings_about => 'Over';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) versie $version';
  }

  @override
  String get settings_aboutLegalese => '2026 MeshCore open-sourceproject';

  @override
  String get settings_aboutDescription =>
      'Een open-source Flutter client voor MeshCore LoRa mesh netwerkapparaten.';

  @override
  String get settings_aboutModDescription =>
      'De «Advanced»-modificatie is gebaseerd op het originele meshcore_open en bevat wijzigingen die in de repository van de originele applicatie zijn voorgesteld of die specifiek zijn voor het gebruiksgebied en daarom niet als pull request zijn ingediend.';

  @override
  String get settings_aboutModLink =>
      'Releases op Github: \nhttps://github.com/HDDen/meshcore-open/releases \nGroep van de modificatie op Telegram: \nhttps://t.me/mcoadvanced \nWebsite van de modificatie: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS-hoogtegegevens: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Naam';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'Boardnaam';

  @override
  String get settings_infoStatus => 'Status';

  @override
  String get settings_infoBattery => 'Batterij';

  @override
  String get settings_infoPublicKey => 'Openbare Sleutel';

  @override
  String get settings_infoContactsCount => 'Aantal Contacten';

  @override
  String get settings_infoChannelCount => 'Aantal Kanalen';

  @override
  String get settings_infoFirmware => 'Firmwareversie';

  @override
  String get settings_presets => 'Voorinstellingen';

  @override
  String get settings_presetCustom => 'Aangepast';

  @override
  String get settings_radioMatchWarning =>
      'Alle nodes waarmee je communiceert moeten dezelfde frequentie, bandbreedte en SF gebruiken. De coderingssnelheid (CR) mag verschillen.';

  @override
  String get settings_frequency => 'Frequentie (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid => 'Ongeldige frequentie (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bandbreedte';

  @override
  String get settings_spreadingFactor => 'Spreidingsfactor';

  @override
  String get settings_codingRate => 'Coderingsratio';

  @override
  String get settings_txPower => 'TX-Vermogen (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min tot $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Ongeldig TX-vermogen (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Off-Grid Herhalen';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frequentie ingesteld op $freq MHz voor off-grid herhalen';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Laat dit apparaat de berichten van andere apparaten doorsturen.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Off-Grid Herhalen vereist een frequentie van 433, 869.495 of 918 MHz';

  @override
  String settings_error(String message) {
    return 'Fout: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle =>
      'Vertraging voor handmatig opnieuw verzenden';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Beïnvloedt ook het interne mechanisme om dubbele weergave van uitgaande berichten te voorkomen';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Uitgaande payload voor kanalen beperken, bytes';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'De limiet houdt rekening met de berichttekst plus de naam van de afzender. Er is waargenomen dat zodra een bericht een bepaald aantal bytes overschrijdt, bevestigingen voor pakket-herhaling niet meer worden verzonden. Dit is vooral merkbaar bij BLE-verbindingen. De geschatte drempel waarbij bevestigingen nog werken is 139 bytes. Voor TCP/USB is deze limiet ongeveer 150 bytes.';

  @override
  String get settings_quickAnswersTitle => 'Snelle antwoorden';

  @override
  String get settings_quickAnswersSubtitle =>
      'Een lijst met zinnen die als snelle antwoorden kunnen worden geselecteerd. Ze worden toegewezen aan contacten/kanalen in hun instellingen.';

  @override
  String get settings_quickAnswersAddText => 'Voer je tekst in';

  @override
  String get settings_quickAnswersEditText => 'Antwoord bewerken';

  @override
  String get settings_quickAnswersSelect => 'Deze antwoorden inschakelen';

  @override
  String get settings_quickAnswersExists => 'Bestaat al';

  @override
  String get settings_quickAnswersNotAdded =>
      'Je hebt nog geen snelle antwoorden voor deze chat toegevoegd!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Verzenden bij selectie';

  @override
  String get appSettings_title => 'App Instellingen';

  @override
  String get appSettings_appearance => 'Uiterlijk';

  @override
  String get appSettings_theme => 'Thema';

  @override
  String get appSettings_themeSystem => 'Systeemstandaard';

  @override
  String get appSettings_themeLight => 'Licht';

  @override
  String get appSettings_themeDark => 'Donker';

  @override
  String get appSettings_language => 'Taal';

  @override
  String get appSettings_languageSystem => 'Systeemstandaard';

  @override
  String get appSettings_languageEn => 'Engels';

  @override
  String get appSettings_languageFr => 'Frans';

  @override
  String get appSettings_languageEs => 'Spaans';

  @override
  String get appSettings_languageDe => 'Duits';

  @override
  String get appSettings_languagePl => 'Pools';

  @override
  String get appSettings_languageSl => 'Sloveens';

  @override
  String get appSettings_languagePt => 'Portugees (Brazilië)';

  @override
  String get appSettings_languageIt => 'Italiaans';

  @override
  String get appSettings_languageZh => 'Chinees';

  @override
  String get appSettings_languageSv => 'Zweeds';

  @override
  String get appSettings_languageNl => 'Nederlands';

  @override
  String get appSettings_languageSk => 'Slowaaks';

  @override
  String get appSettings_languageBg => 'Bulgaars';

  @override
  String get appSettings_languageRu => 'Russisch';

  @override
  String get appSettings_languageUk => 'Oekraïens';

  @override
  String get repeater_pathHashModeOption0 => '1 byte';

  @override
  String get repeater_pathHashModeOption1 => '2 bytes';

  @override
  String get repeater_pathHashModeOption2 => '3 bytes';

  @override
  String get repeater_pathHashModeOption3 => '4 bytes';

  @override
  String get appSettings_enableMessageTracing => 'Berichttracking inschakelen';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Gedetailleerde routerings- en timing-metadata voor berichten weergeven';

  @override
  String get appSettings_enableTimeSeconds =>
      'Seconden tonen in berichtinformatie';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Knop voor toetsenbord verbergen tonen';

  @override
  String get settings_pathHashModeHelper =>
      'Grootte van elke node-ID die wordt vastgelegd in het pad van flood-pakketten die deze radio verzendt: 1 byte (256 ID\'s, tot 64 hops), 2 bytes (65K ID\'s, tot 32 hops), 3 bytes (16M ID\'s, tot 21 hops). Grotere ID\'s verminderen botsingen, maar repeaters met firmware ouder dan v1.14 laten pakketten met 2- of 3-byte-ID\'s vallen.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Vereist firmware $version of nieuwer';
  }

  @override
  String get appSettings_channelMinHops =>
      'Kanaalberichten opnieuw verzenden tot ze ver genoeg komen';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Als je bericht niet via genoeg repeaters terug wordt gehoord, verstuur het dan opnieuw. Gebruikt meer zendtijd.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Vereiste hops: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer',
      one: '1 keer',
    );
    return 'Maximaal $_temp0 opnieuw verzenden';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Tel ook verschillende repeaters in de buurt mee';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Vereiste repeaters in de buurt: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verschillende repeaters in de buurt',
      one: '1 repeater in de buurt',
    );
    return 'Beschouw het bericht als verzonden wanneer $_temp0 het herhalen, ook als je niet hoort dat het verder reist.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Regio naast aantal hops';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Toon de regio van een kanaalbericht op dezelfde regel als het aantal hops in plaats van eronder.';

  @override
  String get appSettings_notifications => 'Notificaties';

  @override
  String get appSettings_enableNotifications => 'Notificaties inschakelen';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Ontvang meldingen voor berichten en adverts';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Toestemming tot notificaties geweigerd';

  @override
  String get appSettings_notificationsEnabled =>
      'Notificaties zijn ingeschakeld';

  @override
  String get appSettings_notificationsDisabled =>
      'Notificaties zijn uitgeschakeld';

  @override
  String get appSettings_messageNotifications => 'Berichtnotificaties';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Toon notificatie bij het ontvangen van nieuwe berichten';

  @override
  String get appSettings_batteryOptimization => 'Achtergrondactiviteit';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Zet MeshCore Open op \"Niet optimaliseren\" in de batterij-instellingen zodat berichten op de achtergrond blijven binnenkomen';

  @override
  String get appSettings_channelMessageNotifications =>
      'Kanaalberichtnotificaties';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Toon notificatie bij het ontvangen van kanaalberichten';

  @override
  String get appSettings_advertisementNotifications => 'Advert-meldingen';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Toon notificatie wanneer nieuwe nodes worden ontdekt';

  @override
  String get appSettings_messaging => 'Berichten';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Pad wissen na max. aantal pogingen';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Reset contactpad na 5 mislukte verzendpogingen';

  @override
  String get appSettings_pathsWillBeCleared =>
      'De paden worden na 5 mislukte pogingen leeggehaald.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Paden worden niet automatisch gewist';

  @override
  String get appSettings_autoRouteRotation => 'Route Automatisch Roteren';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Afwisselen tussen de beste paden en floodmodus';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Automatische route rotatie ingeschakeld';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Automatische route rotatie is uitgeschakeld';

  @override
  String get appSettings_maxRouteWeight => 'Maximaal routegewicht';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Het maximale gewicht dat een route kan bereiken door succesvolle leveringen.';

  @override
  String get appSettings_initialRouteWeight => 'Begingewicht van de route';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Startgewicht voor nieuwe, ontdekte routes';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Gewichtstoename bij succes';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Gewicht wordt toegevoegd aan een route na een succesvolle levering.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Gewichtsafname bij mislukking';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Gewicht verwijderd van een pad na een mislukte levering';

  @override
  String get appSettings_maxMessageRetries => 'Max. aantal nieuwe pogingen';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Aantal pogingen om een bericht opnieuw te versturen voordat het als mislukt wordt gemarkeerd';

  @override
  String get appSettings_battery => 'Batterij';

  @override
  String get appSettings_batteryChemistry => 'Batterijchemie';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Instellen per apparaat ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Verbind met een apparaat om te selecteren';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_mapDisplay => 'Kaartweergave';

  @override
  String get appSettings_showRepeaters => 'Toon Repeaters';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Toon repeaternodes op de kaart';

  @override
  String get appSettings_showChatNodes => 'Chat Nodes tonen';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Chatnodes weergeven op de kaart';

  @override
  String get appSettings_showOtherNodes => 'Toon Andere Nodes';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Toon andere nodetypes op de kaart';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Filter op tijd';

  @override
  String get appSettings_timeFilterShowAll => 'Alle nodes tonen';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Toon nodes van de laatste $hours uur';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filter tijd op kaart';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Toon nodes ontdekt binnen:';

  @override
  String get appSettings_allTime => 'Onbeperkt';

  @override
  String get appSettings_lastHour => 'Afgelopen uur';

  @override
  String get appSettings_last6Hours => 'Afgelopen 6 uur';

  @override
  String get appSettings_last24Hours => 'Afgelopen 24 uur';

  @override
  String get appSettings_lastWeek => 'Afgelopen week';

  @override
  String get appSettings_rasterTileSource => 'Rastertegelbron';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia-eindpunt';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API-sleutel';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Vereist voor gebruik van Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Geconfigureerd: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Voer je Stadia Maps API-sleutel in. De app gebruikt die voor rastertegelverzoeken.';

  @override
  String get appSettings_offlineMapCache => 'Offline Kaartcache';

  @override
  String get appSettings_unitsTitle => 'Eenheden';

  @override
  String get appSettings_unitsMetric => 'Metrisch (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperiaal (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Geen gebied geselecteerd';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Geselecteerd gebied (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Foutopsporing';

  @override
  String get appSettings_appDebugLogging => 'App-debuglogging';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Log app debugberichten voor probleemoplossing';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'App debug logging is ingeschakeld';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'App debug logging is uitgeschakeld';

  @override
  String get contacts_title => 'Contacten';

  @override
  String get contacts_noContacts => 'Nog geen contacten.';

  @override
  String get contacts_contactsWillAppear =>
      'Contacten verschijnen zodra apparaten adverts uitzenden';

  @override
  String get contacts_unread => 'Ongelezen';

  @override
  String get contacts_searchContactsNoNumber => 'Zoek contacten...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Zoek $number$str contacten...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Zoek $number$str favorieten...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Zoek $number$str gebruikers...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Zoek $number$str Repeaters...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Zoek $number$str Room servers...';
  }

  @override
  String get contacts_noUnreadContacts => 'Geen ongelezen contacten';

  @override
  String get contacts_noContactsFound => 'Geen contacten of groepen gevonden.';

  @override
  String get contacts_storageFull =>
      'De contactopslag op de node is vol. Nieuwe nodes kunnen pas worden toegevoegd als er contacten zijn verwijderd.';

  @override
  String get contacts_deleteContact => 'Verwijder Contact';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Verwijder $contactName uit de contacten?';
  }

  @override
  String get contacts_removeFromContacts => 'Verwijderen uit contacten';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName wordt verplaatst naar Ontdekte contacten. De chatgeschiedenis wordt verwijderd.';
  }

  @override
  String get contacts_keepChatHistory => 'Chatgeschiedenis behouden';

  @override
  String get contacts_remove => 'Verwijderen';

  @override
  String contacts_discoveredNearby(int count) {
    return 'In de buurt ontdekt ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Nodes die je radio hoort maar nog niet heeft toegevoegd, staan bij Ontdekte contacten';

  @override
  String get contacts_manageRepeater => 'Beheer Repeater';

  @override
  String get contacts_requestRegions => 'Regio\'s opvragen';

  @override
  String get contacts_manageRoom => 'Beheer Ruimte Server';

  @override
  String get contacts_roomLogin => 'Inloggen op roomserver';

  @override
  String get contacts_openChat => 'Open gesprek';

  @override
  String get contacts_editGroup => 'Groep bewerken';

  @override
  String get contacts_deleteGroup => 'Groep verwijderen';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return '\"$groupName\" verwijderen?';
  }

  @override
  String get contacts_newGroup => 'Nieuwe Groep';

  @override
  String get contacts_newGroupDescription =>
      'Voegt kanalen/contacten samen in een map';

  @override
  String get contacts_moreOptions => 'Meer opties';

  @override
  String get contacts_searchOpen => 'Zoek contactpersonen';

  @override
  String get contacts_searchClose => 'Zoeken sluiten';

  @override
  String get contacts_groupName => 'Groepnaam';

  @override
  String get contacts_groupNameRequired => 'De groepnaam is verplicht.';

  @override
  String get contacts_groupNameReserved => 'Deze groepsnaam is gereserveerd';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'De groep \"$name\" bestaat al.';
  }

  @override
  String get contacts_filterContacts => 'Filter contacten...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Geen contacten matchen met uw filter';

  @override
  String get contacts_noMembers => 'Geen leden';

  @override
  String get contacts_lastSeenNow => 'zojuist';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 uur';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours uur';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 dag';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days dagen';
  }

  @override
  String get contact_info => 'Contactinformatie';

  @override
  String get contact_settings => 'Contactinstellingen';

  @override
  String get contact_telemetry => 'Telemetrie';

  @override
  String get contact_lastSeen => 'Laatst gezien';

  @override
  String get contact_clearChat => 'Chat leegmaken';

  @override
  String get contact_clearChatConfirm => 'Berichten uit de chat verwijderen?';

  @override
  String get contact_teleBase => 'Telemetriebasis';

  @override
  String get contact_teleBaseSubtitle =>
      'Delen van batterijniveau en basistelemetrie toestaan';

  @override
  String get contact_teleLoc => 'Telemetrielocatie';

  @override
  String get contact_teleLocSubtitle => 'Locatiegegevens delen toestaan';

  @override
  String get contact_teleEnv => 'Telemetrieomgeving';

  @override
  String get contact_teleEnvSubtitle => 'Delen van omgevingsensordata toestaan';

  @override
  String get channels_title => 'Kanalen';

  @override
  String get channels_noChannelsConfigured => 'Geen kanalen geconfigureerd';

  @override
  String get channels_addPublicChannel => 'Openbaar kanaal toevoegen';

  @override
  String get channels_searchChannels => 'Zoek kanalen...';

  @override
  String get channels_noChannelsFound => 'Geen kanalen gevonden';

  @override
  String channels_channelIndex(int index) {
    return 'Kanaal $index';
  }

  @override
  String get channels_public => 'Openbaar';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Privé';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Deelnemen aan bestaand';

  @override
  String get channels_addSectionCreate => 'Nieuw aanmaken';

  @override
  String get channels_dragToReorder => 'Sleep om te herschikken';

  @override
  String get channels_editChannel => 'Kanaal bewerken';

  @override
  String get channels_muteChannel => 'Dempen, behalve vermeldingen';

  @override
  String get channels_unmuteChannel => 'Kanaal dempen opheffen';

  @override
  String get channels_deleteChannel => 'Kanaal verwijderen';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Verwijderen \"$name\"? Dit kan niet worden teruggedraaid.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Kan kanaal \"$name\" niet verwijderen';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanaal \"$name\" verwijderd';
  }

  @override
  String get channels_addChannel => 'Kanaal toevoegen';

  @override
  String get channels_channelIndexLabel => 'Kanaalindex';

  @override
  String get channels_channelName => 'Kanaalnaam';

  @override
  String get channels_usePublicChannel => 'Openbaar kanaal gebruiken';

  @override
  String get channels_standardPublicPsk => 'Standaard openbare PSK';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Willekeurige PSK genereren';

  @override
  String get channels_enterChannelName => 'Voer een kanaalnaam in';

  @override
  String get channels_pskMustBe32Hex =>
      'De PSK moet 32 hexadecimale tekens zijn.';

  @override
  String channels_channelAdded(String name) {
    return 'Kanaal \"$name\" toegevoegd';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Bewerk Kanaal $index';
  }

  @override
  String get channels_smazCompression => 'SMAZ compressie';

  @override
  String get channels_cyr2latCompression => 'Cyr2Lat compressie';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Vervangt sommige Cyrillische tekens door Latijnse tekens bij het verzenden.';

  @override
  String get channels_mcotxtCompression => 'MCOtxt-compressie';

  @override
  String get channels_cyr2latSettingsHeading => 'Instellingen Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Lijst met vervangingen';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Bewerk de JSON-configuratie voor tekenvervanging';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON-vervangingskaart';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Onjuiste JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanaal \"$name\" is bijgewerkt';
  }

  @override
  String get channels_changeWidgetColor => 'Widgetkleur';

  @override
  String get channels_changeWidgetTextColor => 'Tekstkleur van widget';

  @override
  String get channels_changeGroupEmpty => 'Hier is het voorlopig leeg';

  @override
  String get channels_allowOrderingInGroup =>
      'Kanalen ordenen binnen de groep toestaan';

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat-profiel toevoegen';

  @override
  String get settings_cyr2latProfileName => 'Profielnaam';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Profielnaam mag niet leeg zijn';

  @override
  String get settings_cyr2latProfileAdded => 'Profiel succesvol toegevoegd';

  @override
  String get settings_cyr2latProfileUpdated => 'Profiel succesvol bijgewerkt';

  @override
  String get settings_cyr2latProfileEdit => 'Cyr2Lat-profiel bewerken';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat-profiel verwijderen';

  @override
  String get settings_cyr2latProfileDeleted => 'Profiel succesvol verwijderd';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Weet je zeker dat je het profiel \"$name\" wilt verwijderen?';
  }

  @override
  String get settings_mcmpTextLimit => 'MCMP-tekstplaklimiet';

  @override
  String get settings_sendingDelayForCancellation =>
      'Verzendvertraging voor annuleren';

  @override
  String get settings_useSendingDelay => 'Verzendvertraging gebruiken';

  @override
  String get chat_cancelSend => 'verzenden annuleren';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Berichten in deze kanalen als zeker afgeleverd beschouwen';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Berichten naar de vermelde kanalen worden verzonden zonder op de bevestiging van de node te wachten en zonder nieuwe pogingen.';

  @override
  String get channels_publicChannelAdded => 'Open kanaal toegevoegd';

  @override
  String get channels_sortBy => 'Sorteren op';

  @override
  String get channels_sortManual => 'Handmatig';

  @override
  String get channels_sortAZ => 'Alfabetisch';

  @override
  String get channels_sortLatestMessages => 'Recente berichten';

  @override
  String get channels_sortUnread => 'Ongelezen';

  @override
  String get channels_createPrivateChannel => 'Privékanaal aanmaken';

  @override
  String get channels_createPrivateChannelDesc =>
      'Beveiligd met een geheime sleutel.';

  @override
  String get channels_joinPrivateChannel => 'Deelnemen aan privékanaal';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Voer handmatig een geheime sleutel in.';

  @override
  String get channels_joinPublicChannel => 'Deelnemen aan openbaar kanaal';

  @override
  String get channels_joinPublicChannelDesc =>
      'Iedereen kan toetreden tot dit kanaal.';

  @override
  String get channels_joinHashtagChannel => 'Toetreden tot een hashtag-kanaal';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Iedereen kan toetreden tot hashtag-kanalen.';

  @override
  String get channels_scanQrCode => 'Scan een QR-code';

  @override
  String get channels_scanQrCodeComingSoon => 'Binnenkort beschikbaar';

  @override
  String get channels_enterHashtag => 'Voer hashtag in';

  @override
  String get channels_hashtagHint => 'bijv. #team';

  @override
  String get channels_hashtagMcoaHint =>
      'Hoofdletters en “_” worden alleen in MCOa ondersteund';

  @override
  String channels_regionSetTo(String region) {
    return 'Regio: $region';
  }

  @override
  String get channels_regionNotSet => 'Regio: geen';

  @override
  String get channels_regionSelect_Title => 'Regio toewijzen';

  @override
  String get channels_clearRegion => 'Regio wissen';

  @override
  String get channels_regionDefaultSuffix => '(standaard)';

  @override
  String get channels_regionRadioDefaultSuffix => '(standaard van radio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Deze radio verstuurt floods zonder regio in zijn standaardregio: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Flood-berichten op dit kanaal worden alleen doorgestuurd door repeaters in de geselecteerde regio.';

  @override
  String get channels_regionEmpty => 'Nog geen regio\'s.';

  @override
  String get channels_manageRegions => 'Regio\'s beheren';

  @override
  String get chat_noMessages => 'Nog geen berichten.';

  @override
  String get chat_sendMessage => 'Verzend bericht';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Verstuur een bericht naar $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Een bericht sturen om te beginnen';

  @override
  String get chat_originalMessageNotFound => 'Origineel bericht niet gevonden';

  @override
  String chat_replyingTo(String name) {
    return 'Reageren op $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Reageer op $name';
  }

  @override
  String get chat_location => 'Locatie';

  @override
  String get chat_typeMessage => 'Typ een bericht...';

  @override
  String get chat_futureTimestampWarning =>
      'De tijd van dit bericht ligt in de toekomst, dus de klok van de afzender klopt mogelijk niet. Het wordt getoond in de volgorde van ontvangst.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Bericht is te lang (max $maxBytes bytes).';
  }

  @override
  String get chat_messageCopied => 'Bericht gekopieerd';

  @override
  String get chat_messageDeleted => 'Bericht verwijderd';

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
  String get chat_retryingMessage => 'Bericht opnieuw verzenden';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Wacht $seconds seconden voordat je opnieuw verzendt';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Poging $current/$max';
  }

  @override
  String get chat_sendGif => 'GIF verzenden';

  @override
  String get chat_shareMyLocation => 'Mijn locatie delen';

  @override
  String get chat_noRadioLocation => 'Je radio heeft geen locatie ingesteld';

  @override
  String get chat_removeGif => 'GIF verwijderen';

  @override
  String get chat_cancelReply => 'Antwoord annuleren';

  @override
  String get chat_receivedGif => 'GIF ontvangen';

  @override
  String get chat_reply => 'Reageren';

  @override
  String get chat_addReaction => 'Reactie toevoegen';

  @override
  String get chat_me => 'Ik';

  @override
  String get emojiCategorySmileys => 'Smileys';

  @override
  String get emojiCategoryGestures => 'Gebaren';

  @override
  String get emojiCategoryHearts => 'Hartjes';

  @override
  String get emojiCategoryObjects => 'Objecten';

  @override
  String get gifPicker_title => 'Kies een GIF';

  @override
  String get gifPicker_searchHint => 'Zoek GIFs...';

  @override
  String get gifPicker_poweredBy => 'Mogelijk gemaakt door GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Geen GIFs gevonden';

  @override
  String get gifPicker_failedLoad => 'GIF\'s konden niet worden geladen';

  @override
  String get gifPicker_failedSearch => 'Zoeken naar GIF\'s mislukt';

  @override
  String get gifPicker_noInternet => 'Geen internetverbinding';

  @override
  String get debugLog_appTitle => 'Debuglog van de app';

  @override
  String get debugLog_bleTitle => 'BLE-debuglogboek';

  @override
  String get debugLog_copyLog => 'Kopieer log';

  @override
  String get debugLog_clearLog => 'Log wissen';

  @override
  String get debugLog_copied => 'Debuglog gekopieerd';

  @override
  String get debugLog_bleCopied => 'BLE log gekopieerd';

  @override
  String get debugLog_noEntries => 'Nog geen debug logs beschikbaar.';

  @override
  String get debugLog_enableInSettings =>
      'Schakel app-debuglogging in via de instellingen';

  @override
  String get debugLog_frames => 'Frames';

  @override
  String get debugLog_rawLogRx => 'Niet-verwerkt Log-RX';

  @override
  String get debugLog_noBleActivity => 'Geen BLE-activiteit nog.';

  @override
  String debugFrame_length(int count) {
    return 'Frame Lengte: $count bytes';
  }

  @override
  String debugFrame_command(String value) {
    return 'Commando: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Tekstbericht-frame:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Bestemming PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Tijdstempel: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Vlaggen: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Teksttype: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Platte tekst';

  @override
  String debugFrame_text(String text) {
    return '- Tekst: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hex-dump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hops',
      one: 'hop',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Pad verwijderen';

  @override
  String get chat_noPathHistoryYet =>
      'Geen geschiedenis van paden nog beschikbaar.\nVerzend een bericht om paden te ontdekken.';

  @override
  String get chat_pathCleared =>
      'Pad gewist. Het volgende bericht zoekt de route opnieuw.';

  @override
  String get chat_fullPath => 'Volledig pad';

  @override
  String get routing_title => 'Routering';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => 'Handmatig';

  @override
  String get routing_modeAutoHint =>
      'Kiest automatisch het beste bekende pad en gebruikt flood als er geen pad bekend is.';

  @override
  String get routing_modeFloodHint =>
      'Zendt uit via elke repeater. Het meest betrouwbaar, maar gebruikt meer zendtijd.';

  @override
  String get routing_modeManualHint =>
      'Verzendt altijd via het exacte pad dat u heeft ingesteld.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Huidige route';

  @override
  String get routing_directNoHops => 'Direct – zonder tussenliggende schakels';

  @override
  String get routing_noPathYet =>
      'Nog geen pad. Het volgende bericht gaat via flood totdat er een route is ontdekt.';

  @override
  String get routing_floodBroadcast => 'Uitgezonden via elke repeater';

  @override
  String get routing_editPath => 'Pad bewerken';

  @override
  String get routing_forgetPath => 'Vergeet het pad';

  @override
  String get routing_knownPaths => 'Bekende routes';

  @override
  String get routing_knownPathsHint =>
      'Tik op een pad om ernaar over te schakelen.';

  @override
  String get routing_inUse => 'In gebruik';

  @override
  String get routing_qualityStrong => 'Sterke eerste hop';

  @override
  String get routing_qualityGood => 'Goede eerste hop';

  @override
  String get routing_qualityFair => 'Redelijke eerste hop';

  @override
  String get routing_qualityWorked => 'Heeft afgeleverd';

  @override
  String get routing_qualityFlood => 'Gehoord via flood';

  @override
  String get routing_qualityUntested => 'Niet getest';

  @override
  String routing_lastWorked(String when) {
    return 'werkte $when';
  }

  @override
  String get routing_neverWorked => 'nooit bevestigd';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes afgeleverd, $failures mislukt';
  }

  @override
  String get routing_floodDelivery => 'Levering via flood';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Pad creëren';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count van 64 hops';
  }

  @override
  String get pathEditor_noHops =>
      'Nog geen hops. Tik hieronder op repeaters om ze in volgorde toe te voegen, of sla op zonder hops om direct te verzenden.';

  @override
  String get pathEditor_addHops => 'Voeg hops toe in de juiste volgorde.';

  @override
  String get pathEditor_searchRepeaters => 'Zoek repeaters';

  @override
  String get pathEditor_advancedHex => 'Geavanceerd: ruw hex-pad';

  @override
  String get pathEditor_hexLabel => 'Hex-prefixen';

  @override
  String get pathEditor_hexHelper =>
      'Twee hex-tekens per stap, gescheiden door komma\'s';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Ongeldig: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximaal 64 hops';

  @override
  String get pathEditor_usePath => 'Gebruik deze route.';

  @override
  String get pathEditor_removeHop => 'Verwijder de hop';

  @override
  String get pathEditor_unknownHop => 'Onbekende repeater';

  @override
  String get chat_pathSavedLocally =>
      'Opgeslagen lokaal. Verbinden om te synchroniseren.';

  @override
  String get chat_pathDeviceConfirmed => 'Apparaat bevestigd.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Apparaat nog niet bevestigd.';

  @override
  String get chat_type => 'Type';

  @override
  String get chat_path => 'Pad';

  @override
  String get chat_viewPathOnMap => 'Pad op kaart bekijken';

  @override
  String get chat_publicKey => 'Openbare Sleutel';

  @override
  String get chat_compressOutgoingMessages => 'Uitgaande berichten comprimeren';

  @override
  String get chat_floodForced => 'Flood (afgedwongen)';

  @override
  String get chat_directForced => 'Direct (afgedwongen)';

  @override
  String chat_hopsForced(int count) {
    return '$count hops (afgedwongen)';
  }

  @override
  String get chat_floodAuto => 'Flood (automatisch)';

  @override
  String get chat_direct => 'Direct';

  @override
  String get chat_poiShared => 'Gedeelde POI';

  @override
  String chat_unread(int count) {
    return 'Ongelezen: $count';
  }

  @override
  String get chat_markAsUnread => 'Markeer als ongelezen';

  @override
  String get chat_newMessages => 'Nieuwe berichten';

  @override
  String get chat_today => 'Vandaag';

  @override
  String get chat_yesterday => 'Gisteren';

  @override
  String get chat_openLink => 'Link openen?';

  @override
  String get chat_openLinkConfirmation =>
      'Wil je deze link in je browser openen?';

  @override
  String get chat_open => 'Openen';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Kan link niet openen: $url';
  }

  @override
  String get chat_invalidLink => 'Ongeldig linkformaat';

  @override
  String get map_title => 'Nodekaart';

  @override
  String get map_searchHint => 'Zoek op naam of ID van de node';

  @override
  String get map_activity => 'Activiteit';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Recent';

  @override
  String get map_stale => 'Verouderd';

  @override
  String get map_visible => 'Zichtbaar';

  @override
  String get map_hidden => 'Verborgen';

  @override
  String get map_centerOnNode => 'Centreer op node';

  @override
  String get map_centerOnMe => 'Centreren op mijn locatie';

  @override
  String get map_details => 'Details';

  @override
  String get map_noGps => 'Geen GPS';

  @override
  String get map_noResults => 'Geen overeenkomende nodes';

  @override
  String get map_lineOfSight => 'Zichtlijn';

  @override
  String get map_losScreenTitle => 'Zichtlijn';

  @override
  String get map_noNodesWithLocation => 'Geen nodes met locatiegegevens';

  @override
  String get map_noNodesLocationHint =>
      'Geen nodes met een recente locatie. Verruim het tijdfilter of stel je eigen locatie in bij Instellingen.';

  @override
  String get map_nodesNeedGps =>
      'Nodes moeten hun GPS-coördinaten delen\nom op de kaart te verschijnen';

  @override
  String map_nodesCount(int count) {
    return 'Nodes: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pins: $count';
  }

  @override
  String get map_chat => 'Chat';

  @override
  String get map_repeater => 'Repeater';

  @override
  String get map_room => 'Ruimte';

  @override
  String get map_sensor => 'Sensor';

  @override
  String get map_pinDm => 'Speld (DM)';

  @override
  String get map_pinPrivate => 'Speld (privé)';

  @override
  String get map_pinPublic => 'Speld (openbaar)';

  @override
  String get map_lastSeen => 'Laatst gezien';

  @override
  String get map_disconnectConfirm =>
      'Ben je er zeker van dat je verbinding met dit apparaat wilt verbreken?';

  @override
  String get map_from => 'Van';

  @override
  String get map_source => 'Bron';

  @override
  String get map_flags => 'Vlaggen';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Pad';

  @override
  String get map_location => 'Locatie';

  @override
  String get map_estLocation => 'Gesch. locatie';

  @override
  String get map_publicKey => 'Publieke sleutel';

  @override
  String get map_publicKeyPrefixHint => 'bijv. ab12';

  @override
  String get map_shareMarkerHere => 'Deel marker hier';

  @override
  String get map_setAsMyLocation => 'Stel dit in als mijn locatie';

  @override
  String get map_pinLabel => 'Label van de speld';

  @override
  String get map_label => 'Label';

  @override
  String get map_labelUpdateHint =>
      'Als je hetzelfde label als eerder gebruikt, wordt de markering bijgewerkt voor ontvangers met MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Interessepunt';

  @override
  String get map_sendToContact => 'Verzenden naar contact';

  @override
  String get map_sendToChannel => 'Verzenden naar kanaal';

  @override
  String get map_noChannelsAvailable => 'Geen kanalen beschikbaar';

  @override
  String get map_publicLocationShare => 'Openbare locatie delen';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'U gaat een locatie delen in $channelLabel. Dit kanaal is openbaar en iedereen met de PSK kan het zien.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Verbind met een apparaat om markers te delen';

  @override
  String get map_filterNodes => 'Nodes filteren';

  @override
  String get map_nodeTypes => 'Nodetypes';

  @override
  String get map_chatNodes => 'Chatnodes';

  @override
  String get map_repeaters => 'Repeaters';

  @override
  String get map_otherNodes => 'Andere Nodes';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Overlappende repeatersleutels';

  @override
  String get map_keyPrefix => 'Prefix sleutel';

  @override
  String get map_filterByKeyPrefix => 'Filteren op sleutelprefix';

  @override
  String get map_publicKeyPrefix => 'Prefix van de openbare sleutel';

  @override
  String get map_markers => 'Markeringen';

  @override
  String get map_showSharedMarkers => 'Toon gedeelde markeringen';

  @override
  String get map_showGuessedLocations =>
      'Toon de geschatte locaties van de nodes';

  @override
  String get map_clusterNodes => 'Nodes in de buurt groeperen';

  @override
  String get map_groupChip => 'Groep';

  @override
  String get map_clusterNodesSubtitle =>
      'Toon nodes in de buurt bij uitzoomen als één genummerde cirkel';

  @override
  String get map_showDiscoveryContacts => 'Ontdekte contacten weergeven';

  @override
  String get map_guessedLocation => 'Geschatte locatie';

  @override
  String get map_lastSeenTime => 'Tijdstip laatst gezien';

  @override
  String get map_sharedPin => 'Gedeelde pin';

  @override
  String get map_sharedAt => 'Gedeeld';

  @override
  String get map_joinRoom => 'Room betreden';

  @override
  String get map_manageRepeater => 'Beheer Repeater';

  @override
  String get map_manageServer => 'Server beheren';

  @override
  String get map_tapToAdd =>
      'Tik op knooppunten of voer hier een hash in om ze aan het pad toe te voegen.';

  @override
  String get map_runTrace => 'Padtracering starten';

  @override
  String get map_runTraceWithReturnPath => 'Terugkeren op hetzelfde pad.';

  @override
  String get map_removeLast => 'Verwijder Laatste';

  @override
  String get map_pathTraceCancelled => 'Pad traceren geannuleerd';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'De route moet eindigen bij de doelrepeater.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Starten';

  @override
  String get map_wardriveStop => 'Stoppen';

  @override
  String get map_wardriveZeroHopDiscovery => 'Ontdekking zonder hops';

  @override
  String get map_wardriveDiscoverySent =>
      'Wardrive discovery-verzoek verzonden.';

  @override
  String get map_wardriveUploadCancelled => 'Wardrive-upload geannuleerd.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive discovery is mislukt: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Verzoeken: $requests  Antwoorden: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Laatste verzoek: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'GPS van de telefoon: nog niet bijgewerkt';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'GPS van de telefoon: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'GPS van de telefoon: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Nog geen discovery-antwoorden.';

  @override
  String get map_wardriveDataTooltip => 'Wardrive-gegevens';

  @override
  String get map_wardriveUploadData => 'Gegevens uploaden';

  @override
  String get map_wardriveManageUploadSites => 'Uploadsites beheren';

  @override
  String get map_wardriveAutoUpload => 'Automatisch uploaden';

  @override
  String get map_wardriveReUpload => 'Opnieuw uploaden';

  @override
  String get map_wardriveScreenWakelock => 'Scherm aan houden';

  @override
  String get map_wardriveExport => 'Exporteren';

  @override
  String get map_wardriveImport => 'Importeren';

  @override
  String get map_wardriveAutoDiscovery => 'Automatische discovery';

  @override
  String get map_wardriveSecondsSuffix => 's';

  @override
  String get map_wardriveSamplesNoNew => 'Geen nieuwe samples om te uploaden';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Opgeslagen samples: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Automatische discovery: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Opslaan van de sample: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Dekkingscellen: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Detailniveau van de dekking';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Kies de grootte van de dekkingsblokken (grootte = zijde van het blok):';

  @override
  String get map_wardriveCoverageRegional => 'Regionaal';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 km (precisie 4)';

  @override
  String get map_wardriveCoverageCity => 'Stadsniveau';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 km (precisie 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Wijk';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle => '~1,2 km (precisie 6)';

  @override
  String get map_wardriveCoverageStreet => 'Straatniveau';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 m (precisie 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Gebouwniveau';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 m (precisie 8)';

  @override
  String get map_wardriveAutoUploadEnabled =>
      'Automatisch uploaden ingeschakeld.';

  @override
  String get map_wardriveAutoUploadDisabled =>
      'Automatisch uploaden uitgeschakeld.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Geen wardrive-samples om te uploaden.';

  @override
  String get map_wardriveUploadingSamples => 'Samples uploaden...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Uploaden naar $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Batch $current van $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return '$sent van $total verzonden';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Doel: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Wachten op de verbinding';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Verbinding tot stand gebracht, uploaden';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Gegevens geüpload, de server verwerkt ze';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'De server heeft de gegevens verwerkt, antwoord $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'De upload heeft de time-out overschreden; gemarkeerd als verzonden voor deze site';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Serverfout $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Uploadfout: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Wardrive-upload is mislukt: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Upload voltooid';

  @override
  String get map_wardriveUploadResults => 'Uploadresultaten';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return 'Geüploade samples: $count';
  }

  @override
  String get map_wardriveSelectUploadSites =>
      'Selecteer de sites waarnaar geüpload moet worden:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Geen uploadsites geconfigureerd';

  @override
  String get map_wardriveAddSite => 'Site toevoegen';

  @override
  String get map_wardriveUploadSitesUpdated => 'Uploadsites bijgewerkt.';

  @override
  String get map_wardriveAddUploadSite => 'Uploadsite toevoegen';

  @override
  String get map_wardriveEditUploadSite => 'Uploadsite wijzigen';

  @override
  String get map_wardriveNameLabel => 'Naam';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Grootte van de uploadbatch';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Gebruik een waarde van $min tot $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess =>
      'Time-out als succes beschouwen';

  @override
  String get map_wardriveNameRequired => 'De naam is verplicht';

  @override
  String get map_wardriveNameExists => 'De naam bestaat al';

  @override
  String get map_wardriveValidUrlRequired => 'Er is een geldige URL vereist';

  @override
  String get map_wardriveDeleteSite => 'Site verwijderen';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return '«$name» verwijderen?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Geen wardrive-samples om te exporteren.';

  @override
  String get map_wardriveExportShareText =>
      'wardrive-samples van meshcore-open';

  @override
  String get map_wardriveSamplesExported =>
      'Wardrive-samples geëxporteerd naar een JSON-bestand.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Wardrive-export is mislukt: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Wardrive-samples importeren';

  @override
  String get map_wardriveImportHint =>
      'Plak hier de geëxporteerde wardrive-JSON';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Geen nieuwe wardrive-samples geïmporteerd.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Geïmporteerde wardrive-samples: $count.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Wardrive-import is mislukt: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear =>
      'Geen wardrive-samples om te wissen.';

  @override
  String get map_wardriveClearSamplesTitle => 'Wardrive-samples wissen?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Hiermee worden $count opgeslagen samples van dit apparaat verwijderd.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive-samples gewist.';

  @override
  String get map_wardriveRepNoLocation =>
      'De repeater heeft geen locatie doorgegeven';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Wacht $seconds seconden voordat je het opnieuw probeert';
  }

  @override
  String get map_wardriveFollowMe => 'Mijn locatie volgen';

  @override
  String get map_wardriveDeleteBlock => 'Blok verwijderen';

  @override
  String get map_wardriveInBackground => 'Op de achtergrond uitvoeren';

  @override
  String get map_wardriveContinuousGPS => 'Continue GPS-locatie';

  @override
  String get map_wardriveShowRepeaterCoverage => 'Dekkingsblokken weergeven';

  @override
  String get map_wardriveHideRepeaterCoverage => 'Dekkingsblokken verbergen';

  @override
  String get mapCache_title => 'Offline Kaarten Cache';

  @override
  String get mapCache_selectAreaFirst =>
      'Selecteer eerst een gebied om in de cache op te slaan';

  @override
  String get mapCache_noTilesToDownload =>
      'Geen tiles te downloaden voor dit gebied.';

  @override
  String get mapCache_downloadTilesTitle => 'Tiles downloaden';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Download $count tegels voor offline gebruik?';
  }

  @override
  String get mapCache_downloadAction => 'Downloaden';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count tegels gecachet';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded tegels gecachet ($failed mislukt)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Cache offline opschonen';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Alle gecachte kaarttiles verwijderen?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline cache gewist';

  @override
  String get mapCache_noAreaSelected => 'Geen gebied geselecteerd';

  @override
  String get mapCache_cacheArea => 'Cache-gebied';

  @override
  String get mapCache_useCurrentView => 'Gebruik Huidige Weergave';

  @override
  String get mapCache_zoomRange => 'Zoom Bereik';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Geschatte tegels: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Gedownload $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Tegels downloaden';

  @override
  String get mapCache_clearCacheButton => 'Cache legen';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Mislukte downloads: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Tegels in cache';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Overzicht van tegels in cache';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Offline bulkdownloads zijn uitgeschakeld voor $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Offline bulkdownloads voor $source zijn uitgeschakeld in deze app-configuratie.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Bron: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Tegels in cache voor de bron: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'In cache in het geselecteerde gebied/zoomniveau: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Geschatte cachegrootte: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, Z $south, O $east, W $west';
  }

  @override
  String get time_justNow => 'Zojuist';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minuten geleden';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours uur geleden';
  }

  @override
  String time_daysAgo(int days) {
    return '$days dagen geleden';
  }

  @override
  String get time_hour => 'uur';

  @override
  String get time_hours => 'uren';

  @override
  String get time_day => 'dag';

  @override
  String get time_days => 'dagen';

  @override
  String get time_week => 'week';

  @override
  String get time_weeks => 'weken';

  @override
  String get time_month => 'maand';

  @override
  String get time_months => 'maanden';

  @override
  String get time_minutes => 'minuten';

  @override
  String get time_allTime => 'Alle tijd';

  @override
  String get dialog_disconnect => 'Verbinding verbreken';

  @override
  String get dialog_disconnectConfirm =>
      'Ben je er zeker van dat je verbinding met dit apparaat wilt verbreken?';

  @override
  String get login_repeaterLogin => 'Inloggen Repeater';

  @override
  String get login_roomLogin => 'Inloggen op roomserver';

  @override
  String get login_password => 'Wachtwoord';

  @override
  String get login_enterPassword => 'Wachtwoord invoeren';

  @override
  String get login_showPassword => 'Wachtwoord tonen';

  @override
  String get login_hidePassword => 'Wachtwoord verbergen';

  @override
  String get login_savePassword => 'Wachtwoord opslaan';

  @override
  String get login_savePasswordSubtitle =>
      'Het wachtwoord wordt veilig op dit apparaat opgeslagen.';

  @override
  String get login_repeaterDescription =>
      'Het beheerderswachtwoord geeft toegang tot instellingen en de CLI. Een gastwachtwoord (of een leeg veld) geeft alleen de status weer.';

  @override
  String get login_roomDescription =>
      'Voer het wachtwoord van de kamer in voor gast- of beheerderstoegang.';

  @override
  String get login_advanced => 'Geavanceerd';

  @override
  String get login_routing => 'Routering';

  @override
  String get login_routingMode => 'Routeerwijze';

  @override
  String get login_autoUseSavedPath => 'Automatisch (gebruik opgeslagen pad)';

  @override
  String get login_forceFloodMode => 'Floodmodus afdwingen';

  @override
  String get login_managePaths => 'Padbeheer';

  @override
  String get login_login => 'Inloggen';

  @override
  String login_attempt(int current, int max) {
    return 'Poging $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Inloggen mislukt: $error';
  }

  @override
  String get login_failedMessage =>
      'Inloggen mislukt. Het wachtwoord is onjuist of de repeater is niet bereikbaar.';

  @override
  String get common_reload => 'Opnieuw laden';

  @override
  String get common_clearSearch => 'Zoekopdracht wissen';

  @override
  String get path_currentPathLabel => 'Huidig pad';

  @override
  String get path_noRepeatersFound => 'Geen repeaters of roomservers gevonden.';

  @override
  String get repeater_management => 'Beheer Repeaters';

  @override
  String get room_management => 'Beheer roomserver';

  @override
  String get repeater_guest => 'Repeaterinformatie';

  @override
  String get room_guest => 'Roomserverinformatie';

  @override
  String get repeater_managementTools => 'Beheerfuncties';

  @override
  String get repeater_guestTools => 'Gastenfuncties';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GAST';

  @override
  String get repeater_status => 'Status';

  @override
  String get repeater_statusSubtitle =>
      'Status, statistieken en buren bekijken';

  @override
  String get repeater_telemetry => 'Telemetrie';

  @override
  String get repeater_telemetrySubtitle =>
      'Bekijk telemetrie van sensoren en systeemgegevens';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Verzend commando\'s naar de repeater';

  @override
  String get repeater_neighbors => 'Buren';

  @override
  String get repeater_neighborsSubtitle => 'Bekijk zero-hop-buren.';

  @override
  String get repeater_settings => 'Instellingen';

  @override
  String get repeater_settingsSubtitle => 'Configureer repeaterparameters';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Na het inloggen, klok synchroniseren';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Automatisch \"clock sync\" versturen na een succesvolle inlog.';

  @override
  String get repeater_statusTitle => 'Status repeater';

  @override
  String get repeater_routingMode => 'Routeerwijze';

  @override
  String get repeater_refresh => 'Vernieuwen';

  @override
  String get repeater_statusRequestTimeout => 'Time-out bij statusverzoek.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Fout bij het laden van de status: $error';
  }

  @override
  String get repeater_systemInformation => 'Systeeminformatie';

  @override
  String get repeater_battery => 'Batterij';

  @override
  String get repeater_clockAtLogin => 'Tijd (bij aanmelden)';

  @override
  String get repeater_uptime => 'Bedrijfstijd';

  @override
  String get repeater_queueLength => 'Wachtrijlengte';

  @override
  String get repeater_debugFlags => 'Debugvlaggen';

  @override
  String get repeater_radioStatistics => 'Radiostatistieken';

  @override
  String get repeater_lastRssi => 'Laatste RSSI';

  @override
  String get repeater_lastSnr => 'Laatste SNR';

  @override
  String get repeater_noiseFloor => 'Ruisvloer';

  @override
  String get repeater_txAirtime => 'TX-zendtijd';

  @override
  String get repeater_rxAirtime => 'RX-tijd';

  @override
  String get repeater_chanUtil => 'Kanaalbezetting';

  @override
  String get repeater_packetStatistics => 'Pakketstatistieken';

  @override
  String get repeater_sent => 'Verzonden';

  @override
  String get repeater_received => 'Ontvangen';

  @override
  String get repeater_duplicates => 'Duplicaten';

  @override
  String get repeater_packetErrors => 'Pakketfouten';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days dagen $hours uur $minutes minuten $seconds seconden';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Totaal: $total, Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Totaal: $total, Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Totaal: $total';
  }

  @override
  String get repeater_settingsTitle => 'Repeaterinstellingen';

  @override
  String get repeater_basicSettings => 'Basisinstellingen';

  @override
  String get repeater_repeaterName => 'Repeaternaam';

  @override
  String get repeater_repeaterNameHelper => 'Weergavenaam voor deze repeater';

  @override
  String get repeater_adminPassword => 'Admin wachtwoord';

  @override
  String get repeater_adminPasswordHelper =>
      'Wachtwoord voor volledige toegang';

  @override
  String get repeater_guestPassword => 'Gast wachtwoord';

  @override
  String get repeater_guestPasswordHelper =>
      'Wachtwoord voor alleen-lezentoegang';

  @override
  String get repeater_radioSettings => 'Radio Instellingen';

  @override
  String get repeater_frequencyMhz => 'Frequentie (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX-vermogen';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Bandbreedte';

  @override
  String get repeater_spreadingFactor => 'Spreidingsfactor';

  @override
  String get repeater_codingRate => 'Coderingsratio';

  @override
  String get repeater_locationSettings => 'Locatie-instellingen';

  @override
  String get repeater_latitude => 'Breedtegraad';

  @override
  String get repeater_latitudeHelper => 'Decimale graden (bijv. 37.7749)';

  @override
  String get repeater_longitude => 'Lengtegraad';

  @override
  String get repeater_longitudeHelper => 'Decimale graden (bijv. -122.4194)';

  @override
  String get repeater_features => 'Kenmerken';

  @override
  String get repeater_packetForwarding => 'Pakketten doorsturen';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Repeater instellen om pakketten door te sturen';

  @override
  String get repeater_guestAccess => 'Toegang voor Gasten';

  @override
  String get repeater_guestAccessSubtitle =>
      'Alleen-lezentoegang voor gasten toestaan';

  @override
  String get repeater_privacyMode => 'Privacymodus';

  @override
  String get repeater_privacyModeSubtitle =>
      'Naam/locatie verbergen in adverts';

  @override
  String get repeater_advertisementSettings => 'Advert-instellingen';

  @override
  String get repeater_localAdvertInterval => 'Interval voor lokale adverts';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minuten';
  }

  @override
  String get repeater_floodAdvertInterval => 'Interval voor flood-adverts';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours uur';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Interval voor versleutelde adverts';

  @override
  String get repeater_dangerZone => 'Gevaarzone';

  @override
  String get repeater_rebootRepeater => 'Herstart Repeater';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Herstart het repeaterapparaat';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Ben je er zeker van dat je deze repeater opnieuw wilt opstarten?';

  @override
  String get repeater_regenerateIdentityKey =>
      'Identiteit sleutel opnieuw genereren';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Nieuw sleutelpaar (publiek/privé) genereren';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Dit genereert een nieuwe identiteit voor de repeater. Doorgaan?';

  @override
  String get repeater_eraseFileSystem => 'Bestandssysteem wissen';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formateer het bestandsysteem van de repeater';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'WAARSCHUWING: Dit zal alle gegevens op de repeater wissen. Dit kan niet worden teruggedraaid!';

  @override
  String get repeater_eraseSerialOnly =>
      'Verwijderen is alleen beschikbaar via de seriële console.';

  @override
  String repeater_commandSent(String command) {
    return 'Commando verzonden: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Fout bij het verzenden van de opdracht: $error';
  }

  @override
  String get repeater_confirm => 'Bevestigen';

  @override
  String get repeater_settingsSaved => 'Instellingen succesvol opgeslagen';

  @override
  String get repeater_rxGain => 'Verhoogde RX-versterking';

  @override
  String get repeater_rxGainHelper =>
      'Hogere gevoeligheid, groter stroomverbruik (alleen voor SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Verhoogde RX-versterking vernieuwen';

  @override
  String get repeater_multiAcks => 'Meerdere bevestigingen';

  @override
  String get repeater_multiAcksSubtitle =>
      'Bevestig berichten via verschillende routes voor een betere levering.';

  @override
  String get repeater_refreshMultiAcks => 'Meerdere bevestigingen vernieuwen';

  @override
  String get repeater_networkHealth => 'Netwerkgezondheid';

  @override
  String get repeater_loopDetect => 'Lusdetectie';

  @override
  String get repeater_loopDetectHelper =>
      'Flood-pakketten weggooien die op routinglussen lijken';

  @override
  String get repeater_loopDetectOff => 'Uit';

  @override
  String get repeater_loopDetectMinimal => 'Minimaal';

  @override
  String get repeater_loopDetectModerate => 'Matig';

  @override
  String get repeater_loopDetectStrict => 'Strikt';

  @override
  String get repeater_dutyCycle => 'Werkcyclus';

  @override
  String get repeater_dutyCycleHelper => 'Maximaal percentage van de zendtijd';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informatie over de operator';

  @override
  String get repeater_ownerInfoHelper => 'Openbare metadata voor deze repeater';

  @override
  String get repeater_refreshOwnerInfo =>
      'Informatie over de operator vernieuwen';

  @override
  String get repeater_floodMax => 'Maximaal aantal flood-hops';

  @override
  String get repeater_floodMaxHelper =>
      'Maximaal aantal hops dat een flood-pakket mag afleggen (0-64)';

  @override
  String get repeater_advancedSettings => 'Geavanceerd';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Regelhendels voor ervaren gebruikers';

  @override
  String get repeater_pathHashMode => 'Hash-modus voor paden';

  @override
  String get repeater_pathHashModeHelper =>
      'Grootte van de ID van deze repeater in de paden van de aankondigingen die hij verzendt: 1 byte (256 IDs, maximaal 64 hops), 2 bytes (65.000 IDs, maximaal 32 hops), 3 bytes (16 miljoen IDs, maximaal 21 hops). Heeft geen invloed op doorsturen: repeaters met v1.14 of nieuwer sturen alle groottes door, maar oudere firmware verwerpt pakketten met IDs van 2 of 3 bytes.';

  @override
  String get repeater_keySettings => 'Identiteitssleutels wijzigen';

  @override
  String get repeater_keySettingsSubtitle =>
      'Het publieke/privésleutelpaar wijzigen';

  @override
  String get repeater_prvKey => 'Privésleutel';

  @override
  String get repeater_prvKeyHelper =>
      'Een nieuwe privésleutel, een hexadecimale reeks van 128 tekens.';

  @override
  String get repeater_generatePrvKey => 'Een willekeurig sleutelpaar genereren';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Zoeken naar het sleutelpaar afbreken';

  @override
  String get repeater_pubKey => 'Publieke sleutel';

  @override
  String get repeater_pubKeyHelper =>
      'Dit is de publieke sleutel die bij de gegenereerde privésleutel hoort. Je kunt deze niet direct instellen.';

  @override
  String get repeater_pubKeyPrefix => 'Gewenste prefix';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Zoek een publieke sleutel die met deze hexadecimale tekens begint. Verwacht aantal pogingen: $tries.';
  }

  @override
  String get repeater_txDelay => 'Vertraging bij Flood TX';

  @override
  String get repeater_txDelayHelper =>
      'Herzendinterval voor flood-verkeer, als veelvoud van de zendtijd van het pakket (0-2, standaard 0,5). Hoger = minder botsingen, maar tragere levering.';

  @override
  String get repeater_directTxDelay => 'Vertraging bij direct TX';

  @override
  String get repeater_directTxDelayHelper =>
      'Herzendinterval voor direct (niet-flood) verkeer, als veelvoud van de zendtijd van het pakket (0-2, standaard 0,3).';

  @override
  String get repeater_intThresh => 'Grenswaarde voor interferentie';

  @override
  String get repeater_intThreshHelper =>
      'Drempelwaarde die aan de ruisvloerkalibratie van de radio wordt doorgegeven, zodat storingen boven dit niveau worden geweerd. 0 schakelt uit – verhoog deze waarde alleen als u RX-fouten ziet in een storingsrijke band.';

  @override
  String get repeater_agcResetInterval =>
      'Interval voor het opnieuw instellen van AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Hoe vaak de automatische versterkingsregeling (AGC) van de radio wordt gereset om te herstellen van een vastgelopen versterking. In seconden, naar beneden afgerond op een veelvoud van 4. 0 schakelt periodieke resets uit.';

  @override
  String get repeater_actionsTitle => 'Acties';

  @override
  String get repeater_sendAdvert => 'Flood-advert verzenden';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Een flood-advert via het netwerk uitzenden';

  @override
  String get repeater_sendAdvertZeroHop => 'Zero-hop-advert verzenden';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Een advert over één hop uitzenden (zonder repeaters)';

  @override
  String get repeater_clockSync => 'Synchroniseer klok nu';

  @override
  String get repeater_clockSyncSubtitle =>
      'Stuur de tijd van je telefoon naar de repeater';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action is gelukt';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action mislukt: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Instellingen opgeslagen — herstart de repeater om ze toe te passen';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Sommige instellingen zijn mislukt: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Fout bij het opslaan van de instellingen: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Basisinstellingen vernieuwen';

  @override
  String get repeater_refreshRadioSettings =>
      'Radiozender Instellingen Verversen';

  @override
  String get repeater_refreshTxPower => 'TX-vermogen vernieuwen';

  @override
  String get repeater_refreshPacketForwarding =>
      'Pakketten doorsturen vernieuwen';

  @override
  String get repeater_refreshGuestAccess => 'Gasttoegang vernieuwen';

  @override
  String get repeater_refreshPrivacyMode => 'Privacymode vernieuwen';

  @override
  String get repeater_refreshAll => 'Alles vernieuwen';

  @override
  String get repeater_settingsNotLoaded =>
      'De instellingen van deze repeater zijn nog niet geladen.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Sommige instellingen konden niet worden geladen. Gebruik de vernieuwknoppen om het opnieuw te proberen.';

  @override
  String repeater_refreshed(String label) {
    return '$label is vernieuwd';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Fout bij het vernieuwen van $label';
  }

  @override
  String get repeater_cliTitle => 'Repeater-CLI';

  @override
  String get repeater_debugNextCommand => 'Debug Volgende Commando';

  @override
  String get repeater_commandHelp => 'Commandohulp';

  @override
  String get repeater_clearHistory => 'Geschiedenis Verwijderen';

  @override
  String get repeater_noCommandsSent => 'Nog geen commando\'s verzonden.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Typ een opdracht hieronder of gebruik snelle commando\'s';

  @override
  String get repeater_enterCommandHint => 'Voer commando in...';

  @override
  String get repeater_previousCommand => 'Vorige opdracht';

  @override
  String get repeater_nextCommand => 'Volgende opdracht';

  @override
  String get repeater_enterCommandFirst => 'Voer eerst een commando in';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI Commando Frame';

  @override
  String repeater_cliCommandError(String error) {
    return 'Fout: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Naam opvragen';

  @override
  String get repeater_cliQuickGetRadio => 'Radio-instellingen opvragen';

  @override
  String get repeater_cliQuickGetTx => 'TX opvragen';

  @override
  String get repeater_cliQuickNeighbors => 'Buren opvragen';

  @override
  String get repeater_cliQuickVersion => 'Versie opvragen';

  @override
  String get repeater_cliQuickAdvertise => 'Advert verzenden';

  @override
  String get repeater_cliQuickClock => 'Tijd opvragen';

  @override
  String get repeater_cliQuickClockSync => 'Kloksynchronisatie';

  @override
  String get repeater_cliQuickDiscovery => 'Ontdek Buren';

  @override
  String get repeater_cliHelpAdvert => 'Verstuurt een advert-pakket';

  @override
  String get repeater_cliHelpReboot =>
      'Herstart het apparaat. (let op, je krijgt mogelijk een \'Timeout\', wat normaal is)';

  @override
  String get repeater_cliHelpClock =>
      'Toont de huidige tijd volgens de klok van het apparaat.';

  @override
  String get repeater_cliHelpPassword =>
      'Stelt een nieuw beheerderswachtwoord in voor het apparaat.';

  @override
  String get repeater_cliHelpVersion =>
      'Toont de apparaatversie en firmware-bouwdatum.';

  @override
  String get repeater_cliHelpClearStats =>
      'Reset verschillende statistiek-tellers naar nul.';

  @override
  String get repeater_cliHelpSetAf => 'Stelt de airtime-factor in.';

  @override
  String get repeater_cliHelpSetTx =>
      'Stelt het LoRa-zendvermogen in dBm in. (herstart om toe te passen)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Activeert of deactiveert de repeater rol van deze node.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Roomserver) Als \'on\', is inloggen met een leeg wachtwoord toegestaan, maar kan er niet in de kamer worden gepost. (alleen lezen)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Stelt het maximale aantal hops van een inkomend flood-pakket in (indien >= max, wordt het pakket niet doorgestuurd)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Stelt de interferentiedrempel (in dB) in. Standaardwaarde is 14. Stel in op 0 om het detecteren van kanaalinterferentie uit te schakelen.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Stelt het interval in om de Auto Gain Controller te resetten. Stel in op 0 om dit uit te schakelen.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Activeert of deactiveert de functie \'dubbele ACK\'s\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Stelt het timerinterval in minuten in om een lokale (zero-hop) advert te versturen. Stel in op 0 om uit te schakelen.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Stelt het timerinterval in uren in om een flood-advert te versturen. Stel in op 0 om dit uit te schakelen.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Stelt het gastwachtwoord in of werkt het bij. (bij repeaters kunnen gast-logins het \"Get Stats\"-verzoek verzenden)';

  @override
  String get repeater_cliHelpSetName =>
      'Stelt de naam in die in adverts wordt uitgezonden.';

  @override
  String get repeater_cliHelpSetLat =>
      'Stelt de breedtegraad in die in adverts voor de kaart wordt meegestuurd. (decimale graden)';

  @override
  String get repeater_cliHelpSetLon =>
      'Stelt de lengtegraad in die in adverts voor de kaart wordt meegestuurd. (decimale graden)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Stelt volledig nieuwe radio parameters in en slaat deze op in de instellingen. Vereist een \"reboot\" commando om toe te passen.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Stelt (experimenteel) een basis in (moet > 1 zijn voor effect) om een lichte vertraging toe te passen op ontvangen pakketten, gebaseerd op signaalsterkte/score. Stel in op 0 om uit te schakelen.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Stelt een factor in die wordt vermenigvuldigd met de zendtijd van een pakket in floodmodus en met een willekeurig slotsysteem, om het doorsturen ervan te vertragen. (om de kans op botsingen te verkleinen)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Vergelijkbaar met txdelay, maar voor het toepassen van een willekeurige vertraging bij het doorsturen van pakketten in directe modus.';

  @override
  String get repeater_cliHelpSetBridgeEnabled =>
      'Brug inschakelen/uitschakelen.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Vertraging instellen voor het opnieuw verzenden van pakketten.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Kies of de brug ontvangen pakketten of verzonden pakketten opnieuw moet versturen.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Stel de seriële link baudrate in voor rs232 bruggen.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Stel bridge-geheim in voor espnow bridges.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Stelt een aangepaste factor in om de gerapporteerde batterijspanning aan te passen (alleen ondersteund op bepaalde boards).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Stelt tijdelijke radio parameters in voor het opgegeven aantal minuten, en keert daarna terug naar de originele radio parameters. (wordt niet opgeslagen in de voorkeuren).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Wijzigt de ACL. Verwijder de overeenkomstige entry (door pubkey prefix) als \"permissions\" 0 is. Voeg een nieuwe entry toe als pubkey-hex volledig is en niet momenteel in de ACL staat. Update de entry door matching pubkey prefix. Toestemming bits variëren per firmware rol, maar de onderste 2 bits zijn: 0 (Gast), 1 (Alleen lezen), 2 (Lezen/schrijven), 3 (Admin)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Toont het brugtype: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Start pakketlogging naar het bestandssysteem.';

  @override
  String get repeater_cliHelpLogStop =>
      'Stoppen met het loggen van pakketten naar het bestandssysteem.';

  @override
  String get repeater_cliHelpLogErase =>
      'Verwijdert de pakketlogs uit het bestandssysteem.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Toont een lijst met andere repeater-nodes die via zero-hop-adverts zijn gehoord. Elke regel is id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Verwijdert de eerste overeenkomende vermelding (via pubkey prefix (hex)) uit de lijst van buren.';

  @override
  String get repeater_cliHelpRegion =>
      '(Alleen serieel) Toont alle gedefinieerde regio\'s en de huidige flood-rechten.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'LET OP: dit is een speciale multi-command aanroep. Elke volgende opdracht is een regionaam (ingesprongen met spaties om de bovenliggende hiërarchie aan te geven, met minimaal één spatie). Beëindigd door een lege regel/opdracht te sturen.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Zoekt naar een regio met het gegeven naamvoorvoegsel (of \"*\" voor de globale scope). Antwoordt met \"-> regio-naam (ouder-naam) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Voegt een regiodefinitie met de gegeven naam toe of werkt deze bij.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Verwijdert een regio-definitie met de gegeven naam. (moet exact overeenkomen en geen kindregio\'s hebben)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Stelt de \'F\'lood-toestemming in voor de opgegeven regio. (\'*\' voor de globale/oude scope)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Verwijdert de \'F\'lood-toestemming voor de gegeven regio. (LET OP: op dit moment niet aanbevolen om dit op de globale/oude scope te gebruiken!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Antwoordt met de huidige \'thuis\'-regio. (Op dit moment nergens toegepast, gereserveerd voor toekomstig gebruik)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Stelt de \'thuis\'-regio in.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Bewaar de lijst/kaart van de regio\'s naar de opslag.';

  @override
  String get repeater_cliHelpGps =>
      'Geeft de status van de GPS. Wanneer de GPS uit staat, antwoordt het alleen met \"off\", als het aan staat, antwoordt het met \"on\", status, fix, sat count.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Schakelt de GPS aan of uit.';

  @override
  String get repeater_cliHelpGpsSync => 'Synchroniseer node met GPS-klok.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Stel de positie van de node vast als GPS-coördinaten en sla de voorkeuren op.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Toont de configuratie van de locatie in adverts van de node:\n- none: locatie niet in adverts opnemen\n- share: GPS-locatie delen (van SensorManager)\n- prefs: de in de voorkeuren opgeslagen locatie in adverts opnemen';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Stelt de configuratie van de locatie in adverts in.';

  @override
  String get repeater_commandsListTitle => 'Commandenlijst';

  @override
  String get repeater_commandsListNote =>
      'LET OP: voor de verschillende \"set ...\" commando\'s is er ook een \"get ...\" commando.';

  @override
  String get repeater_general => 'Algemeen';

  @override
  String get repeater_settingsCategory => 'Instellingen';

  @override
  String get repeater_bridge => 'Brug';

  @override
  String get repeater_logging => 'Loggen';

  @override
  String get repeater_neighborsRepeaterOnly => 'Buren (Alleen repeaters)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Regiobeheer (Alleen Repeater)';

  @override
  String get repeater_regionNote =>
      'Regio-commando\'s zijn geïntroduceerd om regio-definities en permissies te beheren.';

  @override
  String get repeater_gpsManagement => 'Beheer GPS';

  @override
  String get repeater_gpsNote =>
      'Het gps-commando is geïntroduceerd om locatiegerelateerde onderwerpen te beheren.';

  @override
  String get repeater_getCategory => 'Waarden verkrijgen';

  @override
  String get repeater_powerMgmt => 'Energiebeheer';

  @override
  String get repeater_sensors => 'Sensoren';

  @override
  String get repeater_cliHelpPowerOff =>
      'Zorgt ervoor dat het apparaat wordt uitgeschakeld. (geen reactie verwacht)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Stelt de klok terug naar een bekende tijd en start het apparaat opnieuw op.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Verstuurt een zero-hop-advert (alleen directe buren).';

  @override
  String get repeater_cliHelpStartOta =>
      'Start een firmware-update via de lucht op ondersteunde boards.';

  @override
  String get repeater_cliHelpTime =>
      'Stelt de klok van het apparaat in op de gegeven Unix-tijd (aantal seconden vanaf de Unix-epoch). De klok kan niet teruggedraaid worden.';

  @override
  String get repeater_cliHelpBoard =>
      'Geeft de fabrikant van het board en/of de hardware-identificatie weer.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Stuurt een verzoek om buren in de buurt te ontdekken. (Alleen van toepassing op een repeater)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Geeft aan of de energiebesparingsmodus is ingeschakeld of uitgeschakeld.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Activeert of deactiveert de energiebesparingsmodus (indien ondersteund).';

  @override
  String get repeater_cliHelpErase =>
      '(Alleen voor seriële verbindingen) Formateert het bestandssysteem van het apparaat. Verwijdert alle instellingen en contacten.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Stelt de maximaal toegestane werkcyclus voor zenden in als percentage (1-100). Past intern de airtime-factor aan.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Vervangt de private sleutel van de apparaatidentiteit. Een herstart is vereist om deze wijziging toe te passen. Genereert een nieuwe publieke sleutel.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Alleen voor SX126x-chips) Schakelt de versterkte RX-gain in om de gevoeligheid te verbeteren bij een hoger stroomverbruik.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Definieert de string met contactgegevens van de eigenaar, die in adverts wordt opgenomen. Gebruik \'|\' voor nieuwe regels.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Stelt de hash-modus voor paden in: hoeveel bytes van de hash van elke hop in het pad komen van de floodpakketten die deze node verzendt. 0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Stelt de gevoeligheid van de detectie van routinglussen in: off, minimal, moderate of strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Alleen voor seriële communicatie) Stelt snel alleen de frequentie in. Herstart is vereist. Gebruik bij voorkeur \"set radio\" voor alle radioparameters.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Alleen voor ESPNow-brug) Stelt het WiFi-kanaal (1-14) in dat door de brug wordt gebruikt.';

  @override
  String get repeater_cliHelpGetName =>
      'Toont de geconfigureerde naam van de node.';

  @override
  String get repeater_cliHelpGetRole =>
      'Geeft de rol van de firmware aan (Repeater, Room Server, enz.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Toont de openbare sleutel van het apparaat.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Alleen voor seriële communicatie) Toont de private sleutel van het apparaat. Behandel dit als een geheim.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Geeft aan of het doorsturen van pakketten (als repeater) is ingeschakeld of uitgeschakeld.';

  @override
  String get repeater_cliHelpGetTx => 'Toont het huidige zendvermogen in dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Toont de geconfigureerde frequentie in MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Geeft alle radioparameters weer: frequentie, bandbreedte, spreidfactor, codegraad.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Alleen voor SX126x-chips) Toont de status van de versterking van de RX-ontvangst.';

  @override
  String get repeater_cliHelpGetAf => 'Geeft de huidige airtime-factor weer.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Toont de huidige toegestane duty cycle als een percentage.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Toont de drempelwaarde voor kanaalinterferentie in dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Geeft het interval in seconden aan voor het resetten van de AGC (Automatic Gain Control).';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Geeft aan of de modus \"dubbele bevestiging\" is ingeschakeld (1) of uitgeschakeld (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Geeft aan of alleen-lezentoegang voor gasten is toegestaan.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Toont het interval voor lokale adverts in minuten.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Toont het interval voor flood-adverts in uren.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Toont het ingestelde gastwachtwoord.';

  @override
  String get repeater_cliHelpGetLat => 'Toont de ingestelde breedtegraad.';

  @override
  String get repeater_cliHelpGetLon => 'Toont de ingestelde lengtegraad.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Toont de basiswaarde van de rx-vertraging.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Geeft de factor weer die de vertraging in de flood-modus bepaalt.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Geeft de factor voor de vertraging in de directe modus weer.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Toont het maximale aantal flood-hops.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Toont de string met contactgegevens van de eigenaar.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Toont de node-ID-groottemodus die in adverts wordt gebruikt (0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Geeft de gevoeligheid voor het detecteren van lusvorming weer.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Alleen serieel) Geeft de toegangscontroles weer op een repeater.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Geeft aan of de brug is ingeschakeld.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Geeft de vertraging van de brug in milliseconden weer.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Toont of de brug RX- of TX-pakketten logt.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Alleen RS232-brug) Toont de baud-snelheid van de brug.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Alleen voor ESPNow-brug) Toont het WiFi-kanaal van de brug.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Alleen voor ESPNow-brug) Toont het gedeelde geheim van de brug.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Alleen voor NRF52) Toont de versie van de bootloader.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Toont de ADC-vermenigvuldiging (schalen van de batterijspanning).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Geeft aan of het board ondersteuning heeft voor energiebeheer.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Geeft de huidige stroombron aan: extern of batterij.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Geeft de meest recente redenen voor het opnieuw opstarten en afsluiten weer.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Geeft de batterijspanning in mV weer, direct na het opstarten.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Leest een aangepaste sensorinstelling op basis van een sleutel.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Schrijft een aangepaste sensorinstelling.';

  @override
  String get repeater_cliHelpSensorList =>
      'Toont alle aangepaste sensorinstellingen, per pagina vanaf een optionele startindex.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Toont de huidige standaard regio-scope.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Stelt de standaard regio-scope in. Gebruik \"<null>\" om deze te wissen.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Toont de regio\'s die flood-verkeer toestaan.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Toont de regio\'s die flood-verkeer weigeren.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Alleen voor seriële verbindingen) Toont statistieken op pakketniveau.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Alleen voor seriële verbindingen) Toont radiostatistieken.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Alleen voor seriële communicatie) Toont statistieken van de firmwarekern.';

  @override
  String get telemetry_receivedData => 'Ontvangen Telemetriedata';

  @override
  String get telemetry_requestTimeout => 'Time-out bij telemetrieverzoek.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Fout bij het laden van de telemetrie: $error';
  }

  @override
  String get telemetry_noData => 'Geen telemetriedata beschikbaar.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanaal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batterij';

  @override
  String get telemetry_voltageLabel => 'Spanning';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU-temperatuur';

  @override
  String get telemetry_temperatureLabel => 'Temperatuur';

  @override
  String get telemetry_currentLabel => 'Stroom';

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
  String get telemetry_digitalInputLabel => 'Digitale ingang';

  @override
  String get telemetry_digitalOutputLabel => 'Digitale uitgang';

  @override
  String get telemetry_analogInputLabel => 'Analoge ingang';

  @override
  String get telemetry_analogOutputLabel => 'Analoge uitgang';

  @override
  String get telemetry_genericLabel => 'Algemene sensor';

  @override
  String get telemetry_luminosityLabel => 'Lichtsterkte';

  @override
  String get telemetry_presenceLabel => 'Aanwezigheid';

  @override
  String get telemetry_humidityLabel => 'Luchtvochtigheid';

  @override
  String get telemetry_accelerometerLabel => 'Versnellingsmeter';

  @override
  String get telemetry_pressureLabel => 'Druk';

  @override
  String get telemetry_altitudeLabel => 'Hoogte';

  @override
  String get telemetry_frequencyLabel => 'Frequentie';

  @override
  String get telemetry_percentageLabel => 'Percentage';

  @override
  String get telemetry_concentrationLabel => 'Concentratie';

  @override
  String get telemetry_powerLabel => 'Vermogen';

  @override
  String get telemetry_calculatedPowerLabel => 'Berekend vermogen (U × I)';

  @override
  String get telemetry_distanceLabel => 'Afstand';

  @override
  String get telemetry_energyLabel => 'Energie';

  @override
  String get telemetry_directionLabel => 'Richting';

  @override
  String get telemetry_timeLabel => 'Tijd';

  @override
  String get telemetry_gyrometerLabel => 'Gyrometer';

  @override
  String get telemetry_colourLabel => 'Kleur';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Schakelaar';

  @override
  String get telemetry_polylineLabel => 'Polylijn';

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
  String get telemetry_autoFetchQuantity => 'Aantal aanvragen';

  @override
  String get telemetry_error => 'Kan gegevens niet ophalen';

  @override
  String get neighbors_receivedData => 'Ontvangen Buurdata';

  @override
  String get neighbors_requestTimedOut =>
      'Time-out bij het opvragen van buren.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Fout bij het laden van buren: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Buren van de repeater';

  @override
  String get neighbors_noData => 'Geen gegevens van buren beschikbaar.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Onbekende $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Gehoord: $time geleden';
  }

  @override
  String get channelPath_title => 'Pakketpad';

  @override
  String get channelPath_viewMap => 'Kaart bekijken';

  @override
  String get channelPath_otherObservedPaths => 'Overige Waargenomen Paden';

  @override
  String get channelPath_repeaterHops => 'Repeater-hops';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Verhoogde time-out voor het traceren van het pad (10 s × hops)';

  @override
  String get channelPath_noHopDetails =>
      'Voor dit pakket zijn geen hopdetails beschikbaar.';

  @override
  String get channelPath_messageDetails => 'Details Bericht';

  @override
  String get channelPath_senderLabel => 'Afzender';

  @override
  String get channelPath_timeLabel => 'Tijd van ontvangst/aanmaak';

  @override
  String get channelPath_repeatsLabel => 'Herhalingen';

  @override
  String channelPath_pathLabel(int index) {
    return 'Pad $index';
  }

  @override
  String get channelPath_observedLabel => 'Waargenomen';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Waargenomen pad $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Geen locatiegegevens';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Onbekend';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Direct';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 van $total hops';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed van $total hops';
  }

  @override
  String get channelPath_mapTitle => 'Padkaart';

  @override
  String get channelPath_noRepeaterLocations =>
      'Geen repeaterlocaties beschikbaar voor dit pad.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Pad $index (primair)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Pad';

  @override
  String get channelPath_observedPathHeader => 'Waargenomen Pad';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Geen hopdetails beschikbaar voor dit pakket.';

  @override
  String get channelPath_unknownRepeater => 'Onbekende repeater';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Wachtte op verzending via radio, s';

  @override
  String get community_title => 'Gemeenschap';

  @override
  String get community_create => 'Maak Gemeenschap';

  @override
  String get community_createDesc =>
      'Maak een nieuwe community en deel deze via QR-code.';

  @override
  String get community_join => 'Sluit aan';

  @override
  String get community_joinTitle => 'Lid worden van de community';

  @override
  String community_joinConfirmation(String name) {
    return 'Wil je je aansluiten bij de community \"$name\"?';
  }

  @override
  String get community_scanQr => 'Scan Gemeenschap QR';

  @override
  String get community_scanInstructions =>
      'Richt de camera op een QR-code van een community';

  @override
  String get community_showQr => 'Toon QR-code';

  @override
  String get community_publicChannel => 'Gemeenschap Openbaar';

  @override
  String get community_hashtagChannel => 'Community-hashtag';

  @override
  String get community_name => 'Gemeenschapnaam';

  @override
  String get community_enterName => 'Voer de gemeenschapsnaam in';

  @override
  String community_created(String name) {
    return 'Gemeenschap \"$name\" is aangemaakt';
  }

  @override
  String community_joined(String name) {
    return 'Lid geworden van de community \"$name\"';
  }

  @override
  String get community_qrTitle => 'Deel Gemeenschap';

  @override
  String community_qrInstructions(String name) {
    return 'Scan deze QR-code om je aan te sluiten bij $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Community hashtag-kanalen zijn alleen toegankelijk voor leden van de community';

  @override
  String get community_invalidQrCode => 'Ongeldige community QR-code';

  @override
  String get community_alreadyMember => 'Al lid';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'U bent al lid van \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Voeg een Openbaar Gemeenschapskanaal toe';

  @override
  String get community_addPublicChannelHint =>
      'Automatisch het openbare kanaal voor deze community toevoegen';

  @override
  String get community_noCommunities =>
      'Nog bij geen enkele community aangesloten';

  @override
  String get community_scanOrCreate =>
      'Scan een QR-code of maak een community aan om te beginnen';

  @override
  String get community_manageCommunities => 'Beheer Gemeenschappen';

  @override
  String get community_delete => 'Community verlaten';

  @override
  String community_deleteConfirm(String name) {
    return '\"$name\" verlaten?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Dit verwijdert ook $count kanaal/kanalen en hun berichten.';
  }

  @override
  String community_deleted(String name) {
    return 'Community \"$name\" verlaten';
  }

  @override
  String get community_regenerateSecret => 'Geheim opnieuw genereren';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'De geheime sleutel voor \"$name\" opnieuw genereren? Alle leden moeten de nieuwe QR-code scannen om verder te communiceren.';
  }

  @override
  String get community_regenerate => 'Opnieuw genereren';

  @override
  String community_secretRegenerated(String name) {
    return 'Geheim opnieuw gegenereerd voor \"$name\"';
  }

  @override
  String get community_updateSecret => 'Geheim bijwerken';

  @override
  String community_secretUpdated(String name) {
    return 'Geheim gewijzigd voor \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scan de nieuwe QR-code om het geheim voor \"$name\" bij te werken';
  }

  @override
  String get community_addHashtagChannel => 'Voeg Community Hashtag toe';

  @override
  String get community_addHashtagChannelDesc =>
      'Voeg een hashtag-kanaal toe aan deze community';

  @override
  String get community_selectCommunity => 'Community selecteren';

  @override
  String get community_regularHashtag => 'Gewone Hashtag';

  @override
  String get community_regularHashtagDesc =>
      'Open hashtag (iedereen kan deelnemen)';

  @override
  String get community_communityHashtag => 'Community-hashtag';

  @override
  String get community_communityHashtagDesc =>
      'Alleen zichtbaar voor leden van de community';

  @override
  String community_forCommunity(String name) {
    return 'Voor $name';
  }

  @override
  String get listFilter_tooltip => 'Filteren en sorteren';

  @override
  String get listFilter_sortBy => 'Sorteren op';

  @override
  String get listFilter_latestMessages => 'Recente berichten';

  @override
  String get listFilter_heardRecently => 'Recent gehoord';

  @override
  String get listFilter_az => 'Alfabetisch';

  @override
  String get listFilter_filters => 'Filters';

  @override
  String get listFilter_all => 'Alles';

  @override
  String get listFilter_favorites => 'Favorieten';

  @override
  String get listFilter_addToFavorites => 'Toevoegen aan favorieten';

  @override
  String get listFilter_removeFromFavorites => 'Verwijderen uit favorieten';

  @override
  String get listFilter_removeFromWardrive => 'Negeren in Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Meenemen in Wardrive';

  @override
  String get listFilter_users => 'Gebruikers';

  @override
  String get listFilter_repeaters => 'Repeaters';

  @override
  String get listFilter_roomServers => 'Roomservers';

  @override
  String get listFilter_unreadOnly => 'Alleen ongelezen';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Nieuwe groep';

  @override
  String get pathTrace_you => 'Jij';

  @override
  String get pathTrace_failed => 'Padtrace mislukt.';

  @override
  String get pathTrace_notAvailable => 'Padtrace niet beschikbaar.';

  @override
  String get pathTrace_refreshTooltip => 'Padtrace vernieuwen.';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Hop bevestigd, echo niet rechtstreeks gehoord';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Bij een of meer hops ontbreekt een locatie!';

  @override
  String get pathTrace_clearTooltip => 'Pad wissen.';

  @override
  String get losSelectStartEnd => 'Selecteer begin- en eindnode voor LOS.';

  @override
  String losRunFailed(String error) {
    return 'Zichtlijncontrole mislukt: $error';
  }

  @override
  String get losClearAllPoints => 'Wis alle punten';

  @override
  String get losRunToViewElevationProfile =>
      'Voer LOS uit om het hoogteprofiel te bekijken';

  @override
  String get losMenuTitle => 'LOS-menu';

  @override
  String get losMenuSubtitle =>
      'Tik op nodes of druk lang op de kaart voor aangepaste punten';

  @override
  String get losShowDisplayNodes => 'Weergavenodes tonen';

  @override
  String get losCustomPoints => 'Aangepaste punten';

  @override
  String losCustomPointLabel(int index) {
    return 'Aangepast $index';
  }

  @override
  String get losPointA => 'Punt A';

  @override
  String get losPointB => 'Punt B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenne A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenne B: $value $unit';
  }

  @override
  String get losRun => 'Voer LOS uit';

  @override
  String get losNoElevationData => 'Geen hoogtegegevens';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, vrije LOS, min. vrije ruimte $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, geblokkeerd door $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: controleren...';

  @override
  String get losStatusNoData => 'LOS: geen gegevens';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total vrij, $blocked geblokkeerd, $unknown onbekend';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Hoogtegegevens niet beschikbaar voor een of meer meetpunten.';

  @override
  String get losErrorInvalidInput =>
      'Ongeldige punten/hoogtegegevens voor LOS-berekening.';

  @override
  String get losRenameCustomPoint => 'Hernoem aangepast punt';

  @override
  String get losPointName => 'Puntnaam';

  @override
  String get losShowPanelTooltip => 'Toon LOS-paneel';

  @override
  String get losHidePanelTooltip => 'LOS-paneel verbergen';

  @override
  String get losElevationAttribution =>
      'Hoogtegegevens: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Radiohorizon';

  @override
  String get losLegendLosBeam => 'Zichtlijn';

  @override
  String get losLegendTerrain => 'Terrein';

  @override
  String get losBlockedSpotsTitle => 'Geblokkeerde plekken';

  @override
  String get losBlockedSpotsHint =>
      'Tik op een geblokkeerd gebied om het op de kaart te markeren.';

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
  String get losSelectedObstructionTitle => 'Geselecteerd obstakel';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Geblokkeerd door $obstruction $heightUnit, $distanceFromA vanaf A en $distanceFromB vanaf B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frequentie';

  @override
  String get losFrequencyInfoTooltip => 'Bekijk details van de berekening';

  @override
  String get losFrequencyDialogTitle => 'Berekening van de radiohorizon';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Beginnend met k=$baselineK bij $baselineFreq MHz, wordt bij de berekening de k-factor naar $kFactor aangepast voor de huidige $frequencyMHz MHz-band, die de gebogen radiohorizonkap definieert.';
  }

  @override
  String get contacts_pathTrace => 'Pad Traceren';

  @override
  String get contacts_ping => 'Pingen';

  @override
  String get contacts_repeaterPathTrace => 'Pad traceren naar repeater';

  @override
  String get contacts_repeaterPing => 'Repeater pingen';

  @override
  String get contacts_roomPathTrace => 'Padtrace naar room server';

  @override
  String get contacts_roomPing => 'Ping kamer server';

  @override
  String get contacts_chatTraceRoute => 'Route traceren';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Route traceren naar $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Klembord is leeg.';

  @override
  String get contacts_invalidAdvertFormat => 'Ongeldige contactgegevens';

  @override
  String get contacts_contactImported => 'Contact is geïmporteerd.';

  @override
  String get contacts_contactImportFailed =>
      'Contact kon niet geïmporteerd worden.';

  @override
  String get discoveredContacts_export => 'Ontdekte contacten exporteren';

  @override
  String get discoveredContacts_import => 'Ontdekte contacten importeren';

  @override
  String discoveredContacts_exported(String path) {
    return 'Ontdekte contacten geëxporteerd naar $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Exporteren van ontdekte contacten mislukt: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count ontdekte contacten geïmporteerd.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Geen contacten gevonden in het importbestand.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return '$imported ontdekte contacten geïmporteerd. $skipped al bekende en $invalid onleesbare items overgeslagen.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Het bestand is geen export van ontdekte contacten.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Het importbestand is te groot (maximaal $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Importeren van ontdekte contacten mislukt: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero-hop-advert';

  @override
  String get contacts_floodAdvert => 'Flood-advert';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Eigen link «meshcore://» kopiëren';

  @override
  String get contacts_addContactFromClipboard =>
      'Contact toevoegen via «meshcore://»-link uit klembord';

  @override
  String get contacts_scanQrCode => 'QR-code scannen';

  @override
  String get contacts_scanQrInstructions =>
      'Richt de camera op een QR-code van een MeshCore-contact';

  @override
  String get contacts_qrFromGallery => 'QR scannen uit galerij';

  @override
  String get contacts_noQrCodeFound =>
      'Geen QR-code gevonden in de geselecteerde afbeelding.';

  @override
  String get contacts_qrGalleryFailed => 'Kon de galerij niet openen.';

  @override
  String get contacts_ShareContact => 'Contact naar Klembord kopiëren';

  @override
  String get contacts_ShareContactZeroHop => 'Contact delen via advert';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Contact verzonden via advert.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Mislukt om contact te verzenden';

  @override
  String get contacts_contactAdvertCopied => 'Advert gekopieerd naar klembord.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopiëren van advert naar klembord is mislukt.';

  @override
  String get notification_activityTitle => 'MeshCore Activiteit';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'berichten',
      one: 'bericht',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kanaalberichten',
      one: 'kanaalbericht',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nieuwe nodes',
      one: 'nieuwe node',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nieuw $contactType ontdekt';
  }

  @override
  String get notification_receivedNewMessage => 'Nieuw bericht ontvangen';

  @override
  String get notification_sharedLocation => 'Locatie gedeeld';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Locatie gedeeld: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Gereageerd met $emoji';
  }

  @override
  String get notification_sentGif => 'GIF verzonden';

  @override
  String get notification_sentImage => 'Afbeelding verzonden';

  @override
  String get notification_actionReply => 'Reageren';

  @override
  String get notification_actionMarkRead => 'Markeer als gelezen';

  @override
  String get notification_actionMuteChannel => 'Kanaal dempen';

  @override
  String get notification_replyHint => 'Bericht';

  @override
  String get notification_you => 'Jij';

  @override
  String get notification_replyFailedTitle => 'Antwoord niet verzonden';

  @override
  String get notification_replyNotConnected =>
      'Niet verbonden met een radio. Maak opnieuw verbinding in MeshCore Open en verzend je antwoord opnieuw.';

  @override
  String get notification_replyTooLong =>
      'Je antwoord is te lang om vanuit een melding te verzenden. Verzend het vanuit MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Dit gesprek staat niet meer op de verbonden radio.';

  @override
  String get notification_replySendFailed =>
      'Je antwoord is mogelijk niet verzonden. Controleer dit in MeshCore Open en probeer het opnieuw.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open is niet actief. Open de app en verzend je antwoord opnieuw.';

  @override
  String get settings_gpxExportRepeaters =>
      'Exporteer repeaters / roomserver naar GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exporteert repeaters / roomserver met een locatie naar GPX-bestand.';

  @override
  String get settings_gpxExportContacts => 'Companions exporteren naar GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Exporteert companions met een locatie naar een GPX-bestand.';

  @override
  String get settings_gpxExportAll => 'Alle contacten exporteren naar GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Exporteert alle contacten met een locatie naar een GPX-bestand.';

  @override
  String get settings_gpxExportSuccess => 'GPX-bestand succesvol geëxporteerd.';

  @override
  String get settings_gpxExportNoContacts => 'Geen contacten om te exporteren.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Niet ondersteund op je apparaat/besturingssysteem';

  @override
  String get settings_gpxExportError => 'Er was een fout bij het exporteren.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Locaties van repeaters en roomservers';

  @override
  String get settings_gpxExportChat => 'Locaties van companions';

  @override
  String get settings_gpxExportAllContacts => 'Alle contactlocaties';

  @override
  String get settings_gpxExportShareText =>
      'Kaartgegevens geëxporteerd uit meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open GPX kaartgegevens exporteren';

  @override
  String get snrIndicator_nearByRepeaters => 'Repeaters in de buurt';

  @override
  String get snrIndicator_lastSeen => 'Laatst gezien';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Repeaters die je radio rechtstreeks heeft gehoord, meest recent gehoord eerst.';

  @override
  String get snrIndicator_unknownRepeater => 'Onbekende repeater';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Deze repeater staat nog niet in je contacten. Naam, locatie en opties verschijnen zodra je radio de aankondiging ontvangt.';

  @override
  String get contactsSettings_title => 'Instellingen voor contacten';

  @override
  String get contactsSettings_autoAddTitle => 'Automatische detectie';

  @override
  String get contactsSettings_otherTitle =>
      'Andere instellingen voor contactgerelateerde zaken';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Gebruikers automatisch toevoegen';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Sta toe dat de companion automatisch ontdekte gebruikers toevoegt';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Repeaters automatisch toevoegen';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Sta toe dat de companion automatisch ontdekte repeaters toevoegt';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Roomservers automatisch toevoegen';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Sta toe dat de companion automatisch ontdekte roomservers toevoegt.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Automatisch sensoren toevoegen';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Sta toe dat de companion automatisch ontdekte sensoren toevoegt';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Overschrijf Oudste';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Wanneer de contactenlijst vol is, wordt de oudste niet-favoriete contactpersoon vervangen.';

  @override
  String get discoveredContacts_Title => 'Ontdekte contacten toevoegen';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Ontdekte contacten verwijderen';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Indien ingeschakeld verwijdert de app de oudste ontdekte contacten zodra de lijst met ontdekte contacten de limiet van $limit items bereikt.';
  }

  @override
  String get discoveredContacts_noMatching => 'Geen overeenkomende contacten';

  @override
  String get discoveredContacts_searchHint => 'Ontdekte contacten zoeken';

  @override
  String get discoveredContacts_contactAdded => 'Contact toegevoegd';

  @override
  String get discoveredContacts_addContact => 'Contact toevoegen';

  @override
  String get discoveredContacts_copyContact => 'Kopieer contact naar klembord';

  @override
  String get discoveredContacts_deleteContact => 'Contact verwijderen';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Verwijder alle ontdekte contacten';

  @override
  String get discoveredContacts_discoverDevices => 'Apparaten ontdekken';

  @override
  String get discoveredContacts_requestName => 'Naam opvragen';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Kan de naam van de repeater niet opvragen';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Kan geen apparaten ontdekken: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Weet u zeker dat u alle ontdekte contacten wilt verwijderen?';

  @override
  String get discoveredContacts_scan => 'Zoeken naar nodes in de buurt';

  @override
  String get discoveredContacts_scanTitle => 'Nodes in de buurt';

  @override
  String get discoveredContacts_scanExplanation =>
      'Vraagt nodes binnen direct radiobereik zich bekend te maken. Repeaters en sensoren antwoorden. Room servers en companions meestal niet.';

  @override
  String get discoveredContacts_scanning => 'Zoeken…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes gevonden',
      one: '1 node gevonden',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Geen enkele node antwoordde. Repeaters beperken hoe vaak ze antwoorden, dus probeer het over een minuut opnieuw.';

  @override
  String get discoveredContacts_scanAgain => 'Opnieuw zoeken';

  @override
  String get discoveredContacts_scanFailed =>
      'Kan het zoekverzoek niet verzenden.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signaal $snr dB · zij hoorden ons met $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Al in contacten';

  @override
  String get discoveredContacts_scanNameLater =>
      'Naam verschijnt na de volgende advert';

  @override
  String get chat_sendCooldown => 'Wacht even voordat je opnieuw verzendt.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Ga naar het oudste ongelezen bericht';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Bij het openen van een chat met ongelezen berichten, scroll dan naar het eerste ongelezen bericht, in plaats van naar het meest recente.';

  @override
  String get appSettings_languageHu => 'Hongaars';

  @override
  String get appSettings_languageJa => 'Japans';

  @override
  String get appSettings_languageKo => 'Koreaans';

  @override
  String get radioStats_tooltip => 'Radio- en meshstatistieken';

  @override
  String get radioStats_screenTitle => 'Radiostatistieken';

  @override
  String get radioStats_sectionSignal => 'Signaal';

  @override
  String get radioStats_sectionAirtime => 'Zendtijd';

  @override
  String get radioStats_notConnected =>
      'Verbind met een apparaat om radio-statistieken te bekijken.';

  @override
  String get radioStats_firmwareTooOld =>
      'Radiostatistieken vereisen companion-firmware v8 of nieuwer.';

  @override
  String get radioStats_waiting => 'Wacht op gegevens…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Ruisvloer: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Laatste RSSI-waarde: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Laatste SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'TX-tijd (totaal): $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Tijd besteed met RX (totaal): $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Ruisvloer (dBm) over recente metingen.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Ruisvloer: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Radio-statistieken ophalen…';

  @override
  String get radioStats_settingsTile => 'Statistieken over radio';

  @override
  String get radioStats_settingsSubtitle => 'Ruisvloer, RSSI, SNR en zendtijd';

  @override
  String get translation_title => 'Vertaling';

  @override
  String get translation_enableTitle => 'Activeer vertaling';

  @override
  String get translation_enableSubtitle =>
      'Vertaal inkomende berichten en maak het mogelijk om berichten vooraf te vertalen.';

  @override
  String get translation_composerTitle => 'Vertaal voor verzending';

  @override
  String get translation_composerSubtitle =>
      'Stelt de standaardstatus van het vertaalpictogram in de berichteditor in.';

  @override
  String get translation_autoIncomingTitle => 'Berichten automatisch vertalen';

  @override
  String get translation_autoIncomingSubtitle =>
      'Vertaalt berichten automatisch voor meldingen en voor chats of kanalen.';

  @override
  String get translation_translateMessage => 'Bericht vertalen';

  @override
  String get translation_targetLanguage => 'Doeltaal';

  @override
  String get translation_useAppLanguage => 'Gebruik de taal van de app';

  @override
  String get translation_downloadedModelLabel => 'Gedownload model';

  @override
  String get translation_presetModelLabel =>
      'Voorgeprogrammeerd Hugging Face-model';

  @override
  String get translation_manualUrlLabel => 'Handmatige model-URL';

  @override
  String get translation_downloadModel => 'Download het model';

  @override
  String get translation_downloading => 'Downloaden...';

  @override
  String get translation_working => 'Bezig...';

  @override
  String get translation_stop => 'Stoppen';

  @override
  String get translation_mergingChunks =>
      'Het samenvoegen van de gedownloade stukken tot één eindbestand...';

  @override
  String get translation_downloadedModels => 'Gedownloade modellen';

  @override
  String get translation_deleteModel => 'Model verwijderen';

  @override
  String get translation_modelDownloaded => 'Vertaalmodel gedownload.';

  @override
  String get translation_downloadStopped => 'Download is afgebroken.';

  @override
  String translation_downloadFailed(String error) {
    return 'Download mislukt: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Voer eerst een URL van een model in.';

  @override
  String get scanner_linuxPairingShowPin => 'Toon PIN';

  @override
  String get scanner_linuxPairingHidePin => 'PIN verbergen';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth‑koppelings‑PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Voer PIN in voor $deviceName (laat leeg als er geen is).';
  }

  @override
  String get translation_messageTranslation => 'Berichtvertaling';

  @override
  String get translation_translateBeforeSending => 'Vertaal voor verzending';

  @override
  String get translation_composerEnabledHint =>
      'De berichten worden vertaald voordat ze verzonden worden.';

  @override
  String get translation_composerDisabledHint =>
      'Stuur berichten in de oorspronkelijke, getypte taal.';

  @override
  String translation_translateTo(String language) {
    return 'Vertalen naar $language';
  }

  @override
  String get translation_translationOptions => 'Opties voor vertaling';

  @override
  String get translation_systemLanguage => 'Taal van het systeem';

  @override
  String get background_serviceTitle => 'MeshCore actief';

  @override
  String get background_serviceText => 'Verbinding met de node wordt behouden';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name verwijderd';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Verwijderen mislukt: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Kan kanaal niet bijwerken: $error';
  }

  @override
  String get channels_mcmpCompression => 'MCMP-compressie';

  @override
  String get channels_mcmpCompressionDescription =>
      'Gebruikt het mesh-compressor-model';

  @override
  String get channels_copyPath => 'Berichtpad kopiëren';

  @override
  String get channels_copyPathExtended => 'Berichtpad kopiëren (uitgebreid)';

  @override
  String get channels_copiedPath => 'Berichtpad gekopieerd';

  @override
  String get channels_copyPathFailed =>
      'Kopiëren van het berichtpad is mislukt';

  @override
  String get settings_copyMsgPathTitle =>
      'Kopiëren van het berichtpad instellen';

  @override
  String get settings_copyMsgPathDscr =>
      'Het sjabloon aanpassen waarmee de padinformatie van een kanaalbericht wordt samengesteld';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Sjabloon aanpassen';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Gebruik de vervangingssjablonen:\n%hopInd% - volgorde van de hop\n%hopKey% - sleutel van de hop\n%hopName% - naam van de hop\n%collisionMarker% - markering van repeatercollisie\n%div% - scheidingsteken (wordt weggelaten bij de laatste hop)\n%hops% - aantal hops\n\\n - regeleinde';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Definitief bericht';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Beschikbare sjablonen:\n%senderName% - naam van de afzender\n%path% - samengesteld pad\n%hops% - aantal hops\n\\n - regeleinde';

  @override
  String get settings_channelsSendAsBinary =>
      'Uitgebreide formaten binair verzenden (kanalen)';

  @override
  String get settings_dmSendAsBinary =>
      'Uitgebreide formaten binair verzenden (privéberichten)';

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Repeater';

  @override
  String get contact_typeRoom => 'Room';

  @override
  String get contact_typeSensor => 'Sensor';

  @override
  String get contact_typeUnknown => 'Onbekend';

  @override
  String get map_zoomIn => 'Inzoomen';

  @override
  String get map_zoomOut => 'Uitzoomen';

  @override
  String get map_centerMap => 'Kaart centreren';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth vereist een Chromium-browser.';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS-locatie bevestigd';

  @override
  String get pathTrace_legendInferred => 'Afgeleide positie';

  @override
  String get pathMap_viewSingle => 'Enkel';

  @override
  String get pathMap_viewCombined => 'Gezamenlijk';

  @override
  String get pathMap_play => 'Afspelen';

  @override
  String get pathMap_pause => 'Pauze';

  @override
  String get pathMap_replay => 'Herhalen';

  @override
  String get pathMap_stepBack => 'Vorige hop';

  @override
  String get pathMap_stepForward => 'Volgende hop';

  @override
  String get pathMap_animationOn => 'Pakketanimatie tonen';

  @override
  String get pathMap_animationOff => 'Pakketanimatie verbergen';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Hop $current van $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Waargenomen paden: $count';
  }

  @override
  String get pathMap_primary => 'Primair';

  @override
  String pathMap_alternate(int index) {
    return 'Alternatief $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops',
      one: '1 hop',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Gedeeld segment';

  @override
  String get pathMap_legendEstimated => 'Geschat segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Gebruikt door $count paden';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count hops hebben geen locatie — het weergegeven pad is onvolledig',
      one: '1 hop heeft geen locatie — het weergegeven pad is onvolledig',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Toon alles';

  @override
  String get pathMap_hidePath => 'Verberg pad';

  @override
  String get pathMap_showPath => 'Toon pad';

  @override
  String get pathMap_collapsePanel => 'Paneel inklappen';

  @override
  String get pathMap_expandPanel => 'Paneel uitklappen';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Geen locatie';

  @override
  String get pathMap_followPacket => 'Weergave vergrendelen op pakket';

  @override
  String get pathMap_unfollowPacket => 'Weergave ontgrendelen van pakket';

  @override
  String get chat_canvas => 'MCOimg-canvas';

  @override
  String get chat_canvasV4Title => 'MCOimg v4 vectorcanvas';

  @override
  String get chat_canvasV4SetupTitle => 'Nieuw vectorcanvas';

  @override
  String get chat_canvasV4Grid => 'Coördinatenraster';

  @override
  String get chat_canvasV4GridDescription =>
      'Een kleiner raster verkleint de payload, een groter raster verhoogt de nauwkeurigheid waarmee figuren worden geplaatst.';

  @override
  String get chat_canvasV4Background => 'Achtergrond';

  @override
  String get chat_canvasV4Transparent => 'Transparant';

  @override
  String get chat_canvasV4Fill => 'Vulling';

  @override
  String get chat_canvasV4Stroke => 'Contour';

  @override
  String get chat_canvasV4StrokeWidth => 'Contourdikte';

  @override
  String get chat_canvasV4Closed => 'Figuur sluiten';

  @override
  String get chat_canvasV4HideFigure => 'Figuur verbergen';

  @override
  String get chat_canvasV4ShowFigure => 'Figuur tonen';

  @override
  String get chat_canvasV4MoveUp => 'Omhoog';

  @override
  String get chat_canvasV4MoveDown => 'Omlaag';

  @override
  String get chat_canvasV4Objects => 'Figuren';

  @override
  String get chat_canvasV4NoObjects =>
      'Er staan nog geen figuren op het canvas';

  @override
  String get chat_canvasV4Calculate => 'Eindafbeelding berekenen';

  @override
  String get chat_canvasV4Redo => 'Opnieuw';

  @override
  String get chat_canvasV4CanvasSettings => 'Canvasinstellingen';

  @override
  String get chat_canvasV4InvalidSize => 'Van 1 tot 256';

  @override
  String get chat_canvasV4LoadReference => 'Referentieafbeelding laden';

  @override
  String get chat_canvasV4HideReference => 'Referentieafbeelding verbergen';

  @override
  String get chat_canvasV4ShowReference => 'Referentieafbeelding tonen';

  @override
  String get chat_canvasV4RemoveReference => 'Referentieafbeelding verwijderen';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'De referentieafbeelding hoort niet bij de payload';

  @override
  String get chat_canvasV4PaletteFull => 'Het document gebruikt al 64 kleuren';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes bytes';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'De payload overschrijdt de beschikbare grootte met $bytes bytes';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Stijl toepassen';

  @override
  String get chat_canvasV4WaveHint =>
      'Geef het begin, het einde en de diepte van de golf aan';

  @override
  String get chat_canvasV4ToolSelect => 'Selecteren en verplaatsen';

  @override
  String get chat_canvasV4ToolDot => 'Punt';

  @override
  String get chat_canvasV4ToolPencil => 'Potlood';

  @override
  String get chat_canvasV4ToolLine => 'Lijn';

  @override
  String get chat_canvasV4ToolPolyline => 'Polylijn';

  @override
  String get chat_canvasV4PolylineHint =>
      'Plaats de punten van de contour. Tik op het eerste punt of kies hoe u afsluit.';

  @override
  String get chat_canvasV4FinishOpen => 'Open afsluiten';

  @override
  String get chat_canvasV4FinishClosed => 'Sluiten';

  @override
  String get chat_canvasV4ToolRect => 'Rechthoek';

  @override
  String get chat_canvasV4ToolEllipse => 'Ellips';

  @override
  String get chat_canvasV4ToolCircle => 'Cirkel';

  @override
  String get chat_canvasV4ToolWave => 'Golf';

  @override
  String get chat_canvasCrop => 'Bijsnijden/uitbreiden';

  @override
  String get chat_canvasResize => 'Samendrukken/uitrekken';

  @override
  String get chat_canvasUnlockSize => 'Canvasgrootte ontgrendelen';

  @override
  String get chat_canvasFormatVer => 'Codecversie';

  @override
  String get chat_canvasPalette => 'Palet';

  @override
  String get chat_canvasPaletteShow => 'Palet weergeven';

  @override
  String get chat_canvasPaletteMode => 'Paletprofiel';

  @override
  String get chat_canvasPaletteDynamic => 'Dynamisch';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Basisset voor het dynamische palet';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Daadwerkelijk gebruikte kleuren';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Let op! Gebruik het dynamische palet met verstand! Het is vooral bedoeld voor afbeeldingen met gradiënten, om een kleiner palet op te bouwen en kleuren te gebruiken die niet tot hetzelfde basispalet behoren. Ter informatie: een kleiner basispalet verlaagt de kosten voor het coderen van de informatie over de gebruikte tinten, en een lager totaal aantal kleuren verlaagt de kosten van elke pixel op het canvas.';

  @override
  String get chat_canvasPaletteAlpha => 'Transparantiekleur';

  @override
  String get chat_canvasChangeSize => 'Canvasgrootte wijzigen';

  @override
  String get chat_canvasTrim => 'Lege ruimte wegsnijden';

  @override
  String get chat_canvasWidth => 'Breedte';

  @override
  String get chat_canvasHeight => 'Hoogte';

  @override
  String get chat_canvasGridShow => 'Raster weergeven';

  @override
  String get chat_canvasRulerShow => 'Meetlat weergeven';

  @override
  String get chat_canvasGridColor => 'Rasterkleur';

  @override
  String get chat_canvasSave => 'Opslaan in een bestand';

  @override
  String get chat_canvasLoad => 'Laden uit een bestand';

  @override
  String get chat_formatBold => 'Vet';

  @override
  String get chat_formatItalic => 'Cursief';

  @override
  String get chat_formatUnderline => 'Onderstreept';

  @override
  String get chat_formatStrikethrough => 'Doorgehaald';

  @override
  String get chat_formatMono => 'Monospace';

  @override
  String get chat_formatColor => 'Tekstkleur';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Verzenden mislukt: de payload is met $count bytes overschreden. Verminder het aantal details of de canvasgrootte.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Huidige payload: $payload';
  }

  @override
  String get chat_canvasActive => 'Canvas weergeven';

  @override
  String get chat_canvasShowLockBtn =>
      'Vergrendelknop van het canvas weergeven';

  @override
  String get chat_canvasSendToEdit => 'Naar het canvas sturen';

  @override
  String get chat_canvasSendToGallery => 'Opslaan in de galerij';

  @override
  String get chat_canvasGalleryShowPNG => 'Origineel weergeven (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Als Bin weergeven';

  @override
  String get chat_canvasGalleryRemove => 'Verwijderen';

  @override
  String get chat_canvasGalleryRemoveConfirm =>
      'Afbeelding uit de galerij verwijderen?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'MCOimg-versie: $received, de huidige codec ondersteunt tot $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Opslaan in een binair bestand';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Verzenden mislukt: de payload is met $count bytes overschreden. Pas de afbeelding aan en probeer het opnieuw.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Compressieniveau';

  @override
  String get chat_canvasCompressionLevelNormal => 'Normaal';

  @override
  String get chat_canvasCompressionLevelHigh => 'Hoog';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Extreem';

  @override
  String get chat_showHops => 'Hops weergeven';

  @override
  String get settings_modSettings => 'Instellingen van de modificatie';

  @override
  String get settings_modSettingsSubtitle =>
      'In deze sectie staan opties die in het originele meshcore_open ontbreken';

  @override
  String get settings_modSettingsGeneral => 'Algemeen';

  @override
  String get settings_modSettingsVisual => 'Weergave';

  @override
  String get settings_modSettingsMessaging => 'Berichten';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Versie';

  @override
  String get settings_mcmp_useSign => 'Handtekeningcontrole';

  @override
  String get settings_mcmp_signed => 'Met handtekeningcontrole';

  @override
  String get settings_mcmp_noSign => 'Zonder handtekeningcontrole';

  @override
  String get settings_mcmp_senderNameCollision =>
      'De naam van de afzender is niet uniek!';

  @override
  String get chat_mcmpSignatureValid => 'De handtekening is geldig';

  @override
  String get chat_mcmpSignatureInvalid => 'Ongeldige handtekening!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'De handtekening kan niet worden gecontroleerd — de afzender staat niet in de contacten';

  @override
  String get chat_mcmpSignatureTransport =>
      'Bevestigd door de versleuteling van het transport';

  @override
  String get chat_mcmpManualRecheckSign => 'Handtekening opnieuw controleren';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Handtekeningcontrole';

  @override
  String get chat_mcmpSigningFailed =>
      'Het bericht kon niet worden ondertekend';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3-antwoord op';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP-timestamp';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'MCMP-timestamp wijkt $time seconden af van de timestamp van het pakket';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'De ondertekende MCMP-timestamp wijkt sterk af van het ontvangsttijdstip, met $time seconden';
  }

  @override
  String get chat_timestampPacket => 'Timestamp van het pakket';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: badge met formaatversie weergeven';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: badge met coderingsalgoritme weergeven';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: gewicht van de afbeelding weergeven (bytes)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: resolutie weergeven';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Originelen van afbeeldingen weergeven in plaats van de LoRa-versies';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Originelen in chats schalen';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Groottebeperking van lottie-vervangingen';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Schalen als Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Originelen in chats verscherpen';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Let op! Schakelt de animatie van GIF\'s uit!';

  @override
  String get settings_modSettingsHideChInd => 'Kanaalindex verbergen';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Naam van afzender tonen in kanaalvoorbeeld';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Radiostatistieken in de koptekst verbergen';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'SNR-indicator: reageren op alle antwoorden van repeaters, niet alleen op adverts';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Citaten in inkomende berichten als vermeldingen weergeven';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Vereenvoudigde stijl van vermeldingen in berichten';

  @override
  String get settings_modSettingsSharedMsgHistory =>
      'Gedeelde berichtgeschiedenis';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Samenvoegen van de berichtgeschiedenis die van verschillende apparaten is ontvangen; de uiteindelijke geschiedenis wordt alleen in de applicatie bewaard';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Uitgeschakeld';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Alleen kanalen';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Alleen contacten';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Alle chats';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Compressiegraad weergeven';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Ook de naam van de node meerekenen';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Zoompaneel op de kaart verbergen';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Regio van het bericht weergeven';

  @override
  String channels_messageRegion(String region) {
    return 'Regio: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'onbekend';

  @override
  String get channels_messageRegionNotMatchesWithKnown => 'geen overeenkomst';

  @override
  String get channels_messageRegionEmpty => 'niet ingesteld';

  @override
  String get settings_defaultRegionScope => 'Standaardregio van de node';

  @override
  String get settings_defaultRegionScopeChanged => 'Standaardregio gewijzigd';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'De regio kon niet worden gewijzigd';

  @override
  String get settings_defaultRegionScopeEmpty => 'Niet ingesteld';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Wacht tot de synchronisatie is voltooid';

  @override
  String get common_reset => 'Opnieuw instellen';

  @override
  String get connection_autoconnect => 'Automatisch verbinden';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'Al $time s geen retransmissies gehoord.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Berichten als niet verzonden markeren als er binnen dit aantal seconden geen retransmissies worden gehoord:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Let op! Door een mechanisme in de firmware van de node kunnen kanaalberichten groter dan ~133 bytes fysiek geen bevestigingen ontvangen en worden ze altijd als mislukt gemarkeerd! Gebruik deze optie samen met de payloadlimiet in de app-instellingen!';

  @override
  String get settings_selfTelemetryShow => 'Sensoren bekijken';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Kanalen sorteren op ongelezen berichten';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'TCP-verbinding op de achtergrond in stand houden';

  @override
  String get settings_modSettingsDPIchange => 'DPI-aanpassing';

  @override
  String get settings_modSettingsDPIchangeToIcons =>
      'Toepassen op pictogrammen';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Eenkleurige afzendernamen';

  @override
  String get chat_MCOimgOpenGallery => 'MCOimg-galerij openen';

  @override
  String get chat_additionalActions => 'Actiemenu';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Algemeen';

  @override
  String get mcogallery_addPack => 'Pakket toevoegen';

  @override
  String get mcogallery_removePack => 'Pakket verwijderen';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Bevestig het verwijderen van het pakket «$name»';
  }

  @override
  String get mcogallery_addGroup => 'Groep toevoegen';

  @override
  String get mcogallery_removeGroup => 'Groep verwijderen';

  @override
  String get mcogallery_showLora => 'LoRa-variant weergeven';

  @override
  String get mcogallery_showPacked => 'Verbeterde variant weergeven';

  @override
  String get chat_sendSelfContact => 'Mijn contact verzenden';

  @override
  String get chat_sendContact => 'Contact delen';

  @override
  String get chat_addContact => 'Contact toevoegen';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact => 'Het contact bestaat al, vervangen?';

  @override
  String get contacts_addContactByPubkey => 'Contact toevoegen via sleutel';

  @override
  String get contacts_addContactByPubkey_contactType => 'Contacttype';

  @override
  String get chat_contactIsYou => 'Dit is je eigen contact';

  @override
  String chat_contactType(String contacttype) {
    return 'Contacttype: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Node';

  @override
  String get chat_contactTypeRepeater => 'Repeater';

  @override
  String get chat_contactTypeRoom => 'Roomserver';

  @override
  String get chat_contactTypeSensor => 'Sensor';

  @override
  String get chat_myLocation => 'Mijn locatie verzenden';

  @override
  String get chat_locationFromMap => 'Coördinaten van de kaart verzenden';

  @override
  String get settings_modSettingsRoomServer => 'Roomservers en contacten';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Servers met geschiedenis op hetzelfde scherm als de kanalen weergeven';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Contacten met geschiedenis op hetzelfde scherm als de kanalen weergeven';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'De oude werking van slepen-en-neerzetten behouden: de volgorde van de kanalen wijzigen wijzigt hun volgorde op de node, en contacten of servers kunnen niet worden gesorteerd';

  @override
  String get settings_modSettingsMapAndLocation => 'Kaart en locatie';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Bij het openen van de kaart altijd de locatie opvragen';

  @override
  String get settings_modSettingsExactQuote =>
      'Nauwkeurig citeren gebruiken voor gewone berichten';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Bytelimiet voor het opbouwen van het citaat';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'De standaardlimiet is 30. Naast de limiet komen er 5 bytes bij die het citaat opmaken voor clients die deze functie niet ondersteunen';

  @override
  String get settings_appSettingsCustomChemistry => 'Aangepast';

  @override
  String get map_clearDiscoveredContactsCache =>
      'Lokale cache van nodes wissen';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Weet je zeker dat je de cache met ontdekte contacten wilt wissen? Dit heeft geen invloed op de contacten op de node zelf.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Activiteit van repeaters';

  @override
  String get app_connectionLostReconnect =>
      'Verbinding met de node verbroken, opnieuw verbinden...';

  @override
  String get app_connectionLostReconnected => 'Verbinding met de node hersteld';

  @override
  String get app_connectionLostBreaked => 'Verbinding met de node verbroken';

  @override
  String get contacts_batchOperations => 'Bulkbewerkingen';

  @override
  String get contacts_batchOperations_notSelected =>
      'Je hebt geen contacten geselecteerd om te verwerken!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Geselecteerde contacten uit het geheugen van de node verwijderen?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'De geselecteerde contacten zijn verwijderd';

  @override
  String get contacts_batchOperations_removeFail =>
      'De contacten konden niet worden verwijderd: controleer de lijst opnieuw';

  @override
  String get contacts_batchOperations_commonSuccess =>
      'De bewerking is voltooid';

  @override
  String get contacts_batchOperations_commonFail =>
      'De bewerking kon niet worden voltooid';

  @override
  String get contacts_batchOperations_selectFiltered => 'Gefilterde selecteren';

  @override
  String get chat_searchMessages => 'Berichten zoeken';

  @override
  String get chat_searchMessages_placeholder =>
      'Vanaf 3 tekens, hoofdletterongevoelig';

  @override
  String get chat_searchMessages_results => 'Zoekresultaten';

  @override
  String chat_searchMessages_results_found(int count) {
    return '$count berichten gevonden';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Kanaal $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Room $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Gesprek met $name';
  }

  @override
  String get app_offline => 'Offline';

  @override
  String get app_offline_unableToMessage =>
      'In de offlinemodus kunt u geen berichten verzenden of andere handelingen uitvoeren';

  @override
  String get app_offline_sharedMode => 'Gecombineerde geschiedenis';

  @override
  String get settings_infoHardware => 'Hardware';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 V)';

  @override
  String get chat_sendImage => 'Afbeelding verzenden';

  @override
  String get chat_imagePickFailed => 'Kon die afbeelding niet openen';

  @override
  String get imageMessages_enableTitle => 'Afbeeldingsberichten inschakelen';

  @override
  String get imageMessages_enableSubtitle =>
      'Afbeeldingen verzenden via de mesh. Vereist een eenmalige download van een beeldmodel.';

  @override
  String get imageMessages_modelSectionTitle => 'Beeldmodel';

  @override
  String get imageMessages_downloadModel => 'Downloaden';

  @override
  String get imageMessages_cancelDownload => 'Annuleren';

  @override
  String get imageMessages_removeModel => 'Model verwijderen';

  @override
  String get imageMessages_modelReady => 'Klaar';

  @override
  String get imageMessages_modelNotPublished =>
      'Nog niet gepubliceerd — deze versie kan dit niet downloaden.';

  @override
  String get imageMessages_downloadFailed =>
      'Het beeldmodel kon niet worden gedownload.';

  @override
  String get imageMessages_autoProcessTitle => 'Beeldverwerking automatisch';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstrueer elk beeld zodra het binnenkomt. Gebruikt telkens ongeveer 2 GB geheugen gedurende een seconde; laat dit uit om in plaats daarvan met een tik te reconstrueren.';

  @override
  String get imageSend_title => 'Afbeelding verzenden';

  @override
  String get imageSend_cropNote =>
      'Aangepast naar 512 × 512 · beeldverhouding niet behouden';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Gecomprimeerd tot ongeveer $bytes bytes. Het model van de ontvanger reconstrueert de afbeelding, dus details zullen afwijken.';
  }

  @override
  String get imageSend_viewOriginal => 'Origineel';

  @override
  String get imageSend_viewReconstruction => 'Wat ontvangers zien';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Dit apparaat kan geen voorbeeld van de reconstructie tonen.';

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
      'Het afbeeldingsmodel is nog niet gedownload. Download het in Instellingen om afbeeldingen te verzenden.';

  @override
  String get imageSend_originalSize => 'Oorspronkelijk';

  @override
  String get imageSend_onAirSize => 'In de ether';

  @override
  String get imageSend_quality => 'Kwaliteit';

  @override
  String get imageSend_qualityStandard => 'Standaard';

  @override
  String get imageSend_qualityHigh => 'Hoog';

  @override
  String get imageSend_packetsLabel => 'Pakketten';

  @override
  String get imageSend_airtimeLabel => 'Zendtijd';

  @override
  String get imageSend_sizeLabel => 'Payload';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pakketten',
      one: 'pakket',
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
  String get imageSend_radioUnknownTitle => 'Radio-instellingen onbekend';

  @override
  String get imageSend_radioUnknownBody =>
      'Verbinding maken met een apparaat zodat de uitzendtijd kan worden berekend.';

  @override
  String get imageSend_longSendTitle => 'Lange transmissie';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Dit houdt het kanaal ongeveer $duration bezet.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood-routing: elke repeater binnen bereik zendt elk pakket opnieuw uit, waardoor het kanaal langer bezet blijft dan dit.';

  @override
  String get imageSend_parityTitle => 'Herstelpakket';

  @override
  String get imageSend_paritySubtitle =>
      'Eén extra pakket. Groepsberichten worden niet bevestigd, waardoor de ontvanger hiermee het beeld kan herstellen als één pakket verloren gaat.';

  @override
  String get imageSend_send => 'Stuur';

  @override
  String get imageSend_cancel => 'Annuleren';

  @override
  String get imageSend_encodeFailed => 'Dit beeld kon niet worden gecodeerd.';

  @override
  String get imageSend_codecDownloading =>
      'Het beeldmodel wordt nog steeds gedownload.';

  @override
  String get imageSend_codecUnavailable =>
      'Het verzenden van een afbeelding is niet mogelijk op dit apparaat.';

  @override
  String get imageSend_codecDisabled =>
      'Berichten met afbeeldingen zijn uitgeschakeld in de instellingen.';

  @override
  String get imageSend_deviceUnsupported =>
      'Deze radio kan geen beeldpakketten verzenden. Verbind een apparaat met companion-firmware versie 1.15.0 of nieuwer.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Afbeeldingen worden verzonden als groepsgegevens, dus ze kunnen alleen naar een kanaal worden gestuurd — niet in een direct bericht.';

  @override
  String get imageSend_tooLarge =>
      'Die afbeelding werd gecodeerd in meer pakketten dan het mesh-formaat toelaat.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pakketten',
      one: 'pakket',
    );
    return 'Afbeelding verzonden als $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Het beeld kon niet worden verzonden: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Beeld verzenden — pakket $sent van $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Node $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received van de $total pakketten';
  }

  @override
  String get receivedImage_queued => 'Wachten op decoderen';

  @override
  String get receivedImage_tapToDecode => 'Tik om te decoderen';

  @override
  String get receivedImage_decoding => 'Reconstrueren… ongeveer 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Afbeelding onvolledig — $received van $total pakketten ontvangen';
  }

  @override
  String get receivedImage_corrupt =>
      'Afbeelding kon niet worden gereconstrueerd';

  @override
  String get receivedImage_decoderMissing =>
      'Beeld ontvangen — beelddecodering is uitgeschakeld';

  @override
  String get receivedImage_evicted => 'Afbeelding niet langer opgeslagen';

  @override
  String get receivedImage_retry => 'Probeer het opnieuw';

  @override
  String get receivedImage_decodeAgain => 'Opnieuw decoderen';

  @override
  String get receivedImage_openSettings => 'Instellen';

  @override
  String get receivedImage_tapToProcess => 'Tik om te verwerken';

  @override
  String get receivedImage_save => 'Afbeelding opslaan';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Door AI gereconstrueerd uit $bytes bytes; fijne details zijn gegenereerd, niet verzonden.';
  }

  @override
  String get receivedImage_packetInfo => 'Pakketinfo';

  @override
  String get receivedImage_parityRecovered =>
      'Eén pakket is hersteld met het herstelpakket.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Gereconstrueerd in $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Kon de afbeelding niet opslaan';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'pakketten',
      one: 'pakket',
    );
    return '$bytes bytes · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds s';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes m $seconds s';
  }

  @override
  String get map_copyCoordsFromMap => 'Coördinaten kopiëren';

  @override
  String get map_coordsCopied => 'Coördinaten gekopieerd';

  @override
  String get appSettings_yandexApiKey => 'Yandex Tiles API-sleutel';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Niet ingesteld — OpenStreetMap wordt getoond';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Voer je eigen sleutel uit het Yandex-ontwikkelaarsdashboard in. Het gratis Tiles API-niveau staat maximaal 30 verzoeken per seconde toe. Kaartgegevens © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Yandex-ondertekeningsgeheim';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Niet ingesteld — verzoeken gaan ongetekend uit';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Optioneel. Plak het ondertekeningsgeheim dat aan je sleutel is gekoppeld in de Yandex-console. In de optionele ondertekeningsmodus werken ook niet-ondertekende verzoeken.';

  @override
  String get appSettings_yandexTileScale => 'Yandex-tegelresolutie';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Nu: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Hogere waarden vragen dezelfde tegel op groter pixelformaat — scherper op dichte schermen, maar meer verkeer en cacheruimte.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Kaarttegels van Yandex Maps. Gebruiksvoorwaarden: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Markeringen tonen van...';

  @override
  String get map_markerStyleTitle => 'Markeringsstijl';

  @override
  String get map_markerStyleColor => 'Vulkleur';

  @override
  String get map_markerStyleIcon => 'Pictogram';

  @override
  String get map_removeMarkerForEveryone => 'Voor iedereen verwijderen';

  @override
  String get chat_poiRemoved => 'POI verwijderd';

  @override
  String get chat_blockSender => 'Afzender blokkeren';

  @override
  String get chat_unblockSender => 'Afzender deblokkeren';

  @override
  String get chat_senderBlocked => 'afzender geblokkeerd';

  @override
  String get chat_blockedSenders => 'Geblokkeerde afzenders';

  @override
  String get chat_blockedSendersEmpty => 'Geen geblokkeerde afzenders';

  @override
  String get chat_blockedSendersAllChannels => 'Alle kanalen';

  @override
  String get chat_blockSenderName => 'Naam afzender';

  @override
  String get chat_hideBlockedSenderMessages => 'Berichtregels verbergen';

  @override
  String get chat_showBlockedSenderMessages => 'Berichtregels tonen';

  @override
  String get imageSend_previewShowAsReceived => 'Tonen zoals ontvangen';

  @override
  String get imageSend_previewShowOriginal => 'Origineel tonen';

  @override
  String get imageSend_previewAsReceived => 'Zo zien ontvangers de afbeelding';

  @override
  String get imageSend_previewDecodeFailed =>
      'Kan de voorbeeldweergave niet decoderen';

  @override
  String get settings_modSettingsLastHopSignal =>
      'SNR/RSSI van de laatste hop tonen in kanalen';

  @override
  String get repeater_cliClearNeighbors => 'Burenlijst wissen';

  @override
  String get settings_backgroundPermissions =>
      'Achtergrondrechten opnieuw aanvragen';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Controleer de uitzondering op batterijoptimalisatie en vraag deze opnieuw aan';

  @override
  String get settings_backgroundPermissionsGranted =>
      'Toestemming is al verleend';

  @override
  String get chat_selectSendAction => 'Verzendactie selecteren';

  @override
  String get chat_sendImageLora => 'Afbeelding verzenden via MeshCore';

  @override
  String get reaction_report => 'Emoji-reacties';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'Berichtgeschiedenis is gedeeltelijk overgezet';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Bij het overzetten konden $histories gesprekken en $messages losse berichten niet worden hersteld. De overige geschiedenis is bewaard gebleven.';
  }

  @override
  String get messageHistoryMigrationManage => 'Opslag beheren';

  @override
  String get settings_modSettingsMessageStorage => 'Berichtenopslag';

  @override
  String get messageHistoryDatabaseTitle => 'Databasebeheer';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Statistieken, herstel en onderhoud van de berichtgeschiedenis';

  @override
  String get messageHistoryDatabaseOverview => 'Status van de database';

  @override
  String get messageHistoryDatabasePath => 'Pad naar de database';

  @override
  String get messageHistoryDatabaseFileSize => 'Bestandsgrootte';

  @override
  String get messageHistoryDatabaseDirectCount => 'Directe berichten';

  @override
  String get messageHistoryDatabaseChannelCount => 'Kanaalberichten';

  @override
  String get messageHistoryDatabaseReclaimable => 'Vrij te maken';

  @override
  String get messageHistoryDatabaseQuarantine => 'Migratiequarantaine';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Afgewezen items: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => 'Geen afgewezen items';

  @override
  String get messageHistoryDatabaseRetry => 'Herstel opnieuw proberen';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'De quarantaine opnieuw controleren met de huidige parser en herstelde berichten terugzetten in de geschiedenis.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Hersteld: $restored, resterend: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Diagnostiek exporteren';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Een rapport maken zonder berichtteksten en contactsleutels.';

  @override
  String get messageHistoryDatabaseRecovery => 'Herstelgegevens exporteren';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Een bestand maken met alleen de afgewezen items. Het kan privégesprekken bevatten.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Export van vertrouwelijke gegevens';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'Het herstelbestand bevat de oorspronkelijke tekst van de afgewezen berichten en de identificatoren van de gesprekken. Controleer het voordat je het met iemand deelt.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Quarantaine na de export verwijderen?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'Het herstelbestand is opgeslagen. De geëxporteerde afgewezen gegevens uit de database verwijderen?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Quarantaine verwijderen';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'De afgewezen gegevens verwijderen zonder mogelijkheid tot herstel.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Afgewezen gegevens verwijderen?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'Na het verwijderen kunnen berichten uit de quarantaine niet meer worden hersteld of geëxporteerd.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Onderhoud';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Ongebruikte ruimte vrijgeven';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Ongebruikte SQLite-pagina\'s geleidelijk teruggeven aan het besturingssysteem.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Voor deze database is eerst een volledige VACUUM nodig.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (database volledig opnieuw opbouwen)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Het databasebestand volledig opnieuw opbouwen. Dit kan tijd kosten en extra vrije ruimte vereisen.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'De database volledig opnieuw opbouwen?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Sluit de app niet af totdat de bewerking klaar is. SQLite heeft mogelijk extra ruimte nodig ter grootte van de huidige database.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Pad kopiëren';

  @override
  String get messageHistoryDatabasePathCopied => 'Pad gekopieerd';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Bestand opgeslagen: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'Bestand doorgegeven aan het deelmenu van het systeem';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Verwijderde items: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Bewerking voltooid';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Bewerking mislukt: $error';
  }

  @override
  String get settings_supportDevelopment => 'Ontwikkeling steunen';

  @override
  String get donate_intro =>
      'Bedankt voor je bezoek!\nAls deze modificatie je bevalt, kun je de ontwikkeling ervan steunen met een donatie.';

  @override
  String get donate_tipLinkLabel => 'Link voor fooien:';

  @override
  String get donate_upstreamAuthor =>
      'De auteur van de originele meshcore_open — zjs81 — accepteert donaties hier:';

  @override
  String get chat_canvasV4ToolText => 'Tekst';

  @override
  String get chat_canvasV4TextAlignLeft => 'Links';

  @override
  String get chat_canvasV4TextAlignCenter => 'Gecentreerd';

  @override
  String get chat_canvasV4TextAlignRight => 'Rechts';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Breedte van het vlak: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Tekengrootte: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Gewoon bericht sturen als het kleiner is';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Herhalingen van lange pakketten herstellen';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Een door de BLE-framelimiet afgekapte RX-logkopie van ons eigen kanaalbericht herkennen';

  @override
  String get chat_canvasV4TextSize => 'Tekstgrootte';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Pakket met onbekend subtype ontvangen ($namespace, subtype $subtype versie $version); mogelijk moet de app worden bijgewerkt';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Pakket ontvangen in een indeling die deze app niet kan lezen ($namespace); mogelijk moet de app worden bijgewerkt';
  }

  @override
  String get chat_showWithoutMarkdown => 'Weergeven zonder Markdown';

  @override
  String get chat_showWithMarkdown => 'Weergeven met Markdown';

  @override
  String get channels_scanQrInstructions =>
      'Richt de camera op de QR-code van een kanaal';

  @override
  String get channels_invalidQrCode => 'Dit is geen QR-code van een kanaal';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Kanaal \"$name\" is al toegevoegd';
  }

  @override
  String get channels_shareQrHint =>
      'Scan de QR-code om het kanaal toe te voegen.';

  @override
  String get channels_shareSecretKey => 'Geheime sleutel';

  @override
  String get channels_shareRegionScope => 'Regio van het kanaal';

  @override
  String get channels_shareKeyCopied => 'Geheime sleutel gekopieerd';

  @override
  String get channels_shareLinkCopied => 'Link gekopieerd';

  @override
  String get channels_shareQrTapToCopy =>
      'Tik op de QR-code om deze als afbeelding te kopiëren.';

  @override
  String get channels_shareQrTapToShare =>
      'Tik op de QR-code om deze als afbeelding op te slaan of te delen.';

  @override
  String get channels_shareQrImageCopied => 'QR-code gekopieerd als afbeelding';

  @override
  String get channels_shareQrImageFailed =>
      'De afbeelding met de QR-code kon niet worden gemaakt';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Kanaal $name bestaat al. De eigenschappen ervan bijwerken?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Privéberichten ontvangen voordat de route volledig is afgelegd';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Let op! De privésleutel van de node wordt naar het geheugen van de app geëxporteerd, zodat de app het pakket zelf ontsleutelt in plaats van de node.';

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
      'Sneller ontvangen van privéberichten inschakelen?\nDaarvoor wordt de privésleutel van de node in het werkgeheugen van de app geladen.';

  @override
  String get channelPath_incompletePaths => 'Onvolledige paden';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Onvolledig pad $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Omgekeerde route kopiëren';

  @override
  String get channelPath_invertedPathCopied => 'Omgekeerde route gekopieerd';

  @override
  String get discoveredContacts_alreadyAdded => 'Node staat al in de contacten';

  @override
  String get chat_floodRegionNode => 'Regio van de node';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Regio van de node: $region';
  }

  @override
  String get chat_floodRegionNone => 'Geen regio';

  @override
  String get chat_stopSending => 'verzenden stoppen';

  @override
  String get urlImage_enable => 'URL-afbeeldingen inschakelen';

  @override
  String get urlImage_possible =>
      'Mogelijke URL-afbeelding; schakel dit in bij Instellingen.';

  @override
  String get settings_radioSettingsNotApplied =>
      'De radio heeft deze instellingen niet toegepast';

  @override
  String get settings_publicKeyCopied => 'Openbare sleutel gekopieerd';

  @override
  String get channels_noFreeSlots => 'Alle kanaalslots zijn bezet';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Ongeldige frequentie (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 tot 30 dBm';

  @override
  String get repeater_recvErrors => 'Ontvangstfouten';

  @override
  String get room_postsStored => 'Opgeslagen posts';

  @override
  String get room_postsPushed => 'Verzonden posts';

  @override
  String get repeater_cliRegionLoadActive =>
      'Regio-laadmodus: verstuur per regel één regionaam, ingesprongen met spaties onder de bovenliggende regio (voeg F toe na de naam om flood toe te staan). Regels krijgen geen antwoord. Verstuur een lege regel om te voltooien en dan \"region save\" om het resultaat te bewaren.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Regioregel, of leeg om te voltooien';

  @override
  String get repeater_cliRegionLoadEnd => '(einde van regio-laadmodus)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definieert een keten van regio\'s in één commando: elke naam wordt onder de vorige toegevoegd; \"name,parent\" voegt de naam toe en gaat dan verder onder de opgegeven bovenliggende regio. Antwoordt met de regiolijst.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Stelt het maximale aantal hops in voor het doorsturen van flood-pakketten zonder regio-scope (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Stelt het maximale aantal hops in voor het doorsturen van flood-adverts (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Toont het maximale aantal hops voor flood-pakketten zonder regio-scope.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Toont het maximale aantal hops voor flood-adverts.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Schakelt de RX-versterking (LNA) van de LoRa-frontendmodule. Boards zonder deze module antwoorden met \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Schakelt de TX-versterking (PA) van de LoRa-frontendmodule. Boards zonder deze module antwoorden met \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Toont of de RX-versterking van de LoRa-frontendmodule aan staat.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Toont of de TX-versterking van de LoRa-frontendmodule aan staat.';

  @override
  String get repeater_bridgeNote =>
      'Alleen beschikbaar bij firmware gebouwd met een bridge (RS232 of ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Meer dan 158 bytes: maximaal $count keer verzonden';
  }

  @override
  String get contacts_notInNodeMemory => 'Niet in het geheugen van de node';

  @override
  String get contacts_addToNodeTitle =>
      'Toevoegen aan het geheugen van de node?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return '$contactName is alleen bekend bij de app. Voor inloggen, verzoeken, delen en berichten moet het contact in het geheugen van de node staan.';
  }

  @override
  String get contacts_addToNodeFailed =>
      'Toevoegen aan het geheugen van de node is mislukt';

  @override
  String get contacts_addToNodeFull => 'Het geheugen van de node is vol';

  @override
  String get channels_shareCopyLink => 'Link kopiëren';

  @override
  String get dataFolder_inUseTitle => 'De gegevensmap is al in gebruik';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Een andere actieve kopie van de app gebruikt deze gegevensmap:\n$path\n\nSluit die kopie en start de app opnieuw.';
  }

  @override
  String get dataFolder_unavailableTitle =>
      'De gegevensmap kan niet worden gebruikt';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'De app bewaart zijn gegevens in deze map, maar kan de map niet aanmaken of er niet in schrijven:\n$path\n\nVerplaats de app naar een map waarin geschreven mag worden.';
  }

  @override
  String get dataFolder_missingPath =>
      'De parameter --data-dir noemt geen map. Hij wordt zo geschreven: --data-dir=<pad>.';

  @override
  String get dataFolder_otherFolderHint =>
      'Een kopie van de app kan bij het starten een eigen gegevensmap krijgen: --data-dir=<pad>. Een relatief pad telt vanaf de map van de app.';

  @override
  String dataFolder_details(String error) {
    return 'Details: $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Gegevens van een eerdere installatie gevonden';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Vroeger bewaarde de app zijn gegevens in de systeemmappen. Ze kunnen naar deze gegevensmap worden gekopieerd:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Kopiëren uit:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Grootte: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Grootte: wordt berekend…';

  @override
  String get dataTransfer_offerCopiedBefore =>
      'Deze gegevens zijn al eerder gekopieerd:';

  @override
  String get dataTransfer_offerNote =>
      'De oorspronkelijke mappen blijven zoals ze zijn. Sluit voor het kopiëren andere actieve kopieën van de app.';

  @override
  String get dataTransfer_copy => 'Kopiëren';

  @override
  String get dataTransfer_startEmpty => 'Beginnen met lege gegevens';

  @override
  String get dataTransfer_progressTitle => 'Gegevens kopiëren';

  @override
  String dataTransfer_progress(String copied, String total) {
    return '$copied van $total gekopieerd';
  }

  @override
  String get dataTransfer_progressNote =>
      'Als je het venster sluit, stopt het kopiëren; bij de volgende start wordt het opnieuw aangeboden.';

  @override
  String get dataTransfer_failedTitle =>
      'De gegevens konden niet worden gekopieerd';

  @override
  String get dataTransfer_failedBody =>
      'De oorspronkelijke mappen zijn niet gewijzigd. Bij de volgende start wordt het kopiëren opnieuw aangeboden; sluit eerst andere kopieën van de app.';

  @override
  String get dataCleanup_title => 'Oude gegevens verwijderen?';

  @override
  String get dataCleanup_body =>
      'Bij een eerdere start zijn de gegevens naar deze gegevensmap gekopieerd. De originelen staan nog in de systeemmappen en kunnen weg als hier alles aanwezig is:';

  @override
  String get dataCleanup_note =>
      'Andere nieuwe kopieën van de app krijgen deze gegevens niet meer aangeboden. Uit de gedeelde mappen voor tijdelijke bestanden en documenten worden alleen de hierheen gekopieerde bestanden verwijderd.';

  @override
  String get dataCleanup_keep => 'Behouden';

  @override
  String get dataCleanup_progress => 'Oude gegevens verwijderen…';

  @override
  String dataCleanup_partial(int count) {
    return 'Sommige oude mappen konden niet worden geleegd ($count): mogelijk houdt een andere actieve kopie van de app hun bestanden vast. Bij de volgende start wordt het opnieuw gevraagd.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Ook gebruiken voor het laatste bericht van de auteur';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Uit: het antwoord op het laatste bericht van de auteur bevat alleen een vermelding. Aan: het geval waarin jouw laatste bericht en dat van anderen niet overeenkomen en verschillende berichten zijn, wordt correct afgehandeld.';

  @override
  String get channelPath_deliveryConfirmedPath => 'Bezorging bevestigd via pad';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Voor dit bericht is nog geen bezorgbevestiging ontvangen, of de route kon niet worden bepaald.';

  @override
  String get channelPath_deliveredDirectly =>
      'Direct bezorgd, zonder repeaters';

  @override
  String get channelPath_incompletePathsNote =>
      'Pakketten van directe berichten bevatten alleen de resterende hops, niet de volledige route: elke repeater haalt zichzelf op zijn beurt uit het resterende pad.';

  @override
  String get discoveredContacts_previouslyHeard => 'eerder gehoorde nodes';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'De achtergrondmodus heeft nodig: $requirement. Tik opnieuw op de optie om naar de volgende toestemming te gaan.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'De achtergrondmodus staat uit, er ontbreekt nog: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications =>
      'de toestemming voor meldingen';

  @override
  String get map_wardriveRequirementLocationServices =>
      'ingeschakelde locatievoorzieningen';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'locatietoegang \'Altijd toestaan\'';

  @override
  String get map_wardriveRequirementBattery =>
      'uitgeschakelde batterijoptimalisatie voor de app';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'toegestane achtergrondactiviteit (niet beperkt in de batterij-instellingen)';

  @override
  String get settings_modSettingsSenderNameScale => 'Grootte van afzendernamen';

  @override
  String get reviewMode_dialogTitle => 'Beoordelingsmodus starten?';

  @override
  String get reviewMode_dialogBody =>
      'De beoordelingsmodus maakt verbinding met een gesimuleerde radio met voorbeeldcontacten, kanalen en berichten. Een echte radio is niet nodig.';

  @override
  String get reviewMode_confirm => 'Starten';

  @override
  String get reviewMode_cancel => 'Annuleren';

  @override
  String get reviewMode_banner => 'Beoordelingsmodus — gesimuleerde gegevens';

  @override
  String get reviewMode_sendTest => 'Testbericht sturen';

  @override
  String get reviewMode_testSent => 'Er komt zo een testbericht binnen.';

  @override
  String get reviewMode_exit => 'Afsluiten';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Beoordelingsmodus kon niet worden gestart: $error';
  }

  @override
  String get channels_waitForSync =>
      'Kanalen worden nog van de radio geladen. Probeer het opnieuw als de synchronisatie klaar is.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Naam is te lang (max. $maxBytes bytes).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: voer een waarde in';
  }

  @override
  String get losMapDetailTooltip => 'Kaartdetail';

  @override
  String get losUnitsTooltip => 'Eenheden';

  @override
  String get losDistance => 'Afstand';

  @override
  String get losClearance => 'Vrije ruimte';

  @override
  String get losBlockedBy => 'Geblokkeerd door';

  @override
  String get losObstruction => 'Obstakel';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance van A';
  }

  @override
  String get losWorstBadge => 'SLECHTST';

  @override
  String losBlockedAmount(Object amount) {
    return '$amount geblokkeerd';
  }

  @override
  String get losFromA => 'Van A';

  @override
  String get losFromB => 'Van B';

  @override
  String get losElevation => 'Hoogte';

  @override
  String get losCenterOnMap => 'Centreren op kaart';

  @override
  String get losStatusClear => 'Vrij';

  @override
  String get losStatusMarginal => 'Marginaal';

  @override
  String get losStatusBlocked => 'Geblokkeerd';

  @override
  String get losStatusCheckingShort => 'Controleren';

  @override
  String get losStatusNoResult => 'Geen resultaat';

  @override
  String get losSelectedPill => 'Geselecteerd';

  @override
  String get gif_tapToLoad => 'Tik om GIF te laden';

  @override
  String get gif_loadFailedRetry =>
      'Kan GIF niet laden\nTik om opnieuw te proberen';

  @override
  String get qr_cameraPermissionDenied =>
      'Cameratoestemming geweigerd.\nSchakel cameratoegang in bij de instellingen.';

  @override
  String get qr_cameraUnsupported =>
      'Camera wordt niet ondersteund op dit apparaat.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Kan de camera niet starten.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'Het afbeeldingsmodel kon niet worden gedownload: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Verbergen: verborgen totdat je de kaart verlaat.';

  @override
  String get map_markerRemoveHint =>
      'Verwijderen: blijft verborgen totdat je het herstelt via het filtermenu.';

  @override
  String get map_markerRemoved => 'Markering verwijderd';

  @override
  String get map_restoreRemovedMarkers => 'Verwijderde markeringen herstellen';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count verwijderd';
  }

  @override
  String map_markersRestored(Object count) {
    return '$count markeringen hersteld';
  }

  @override
  String get map_setLocationConfirmTitle => 'Instellen als jouw locatie?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Je node adverteert deze positie:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Locatie instellen';

  @override
  String get map_locationSetSuccess => 'Nodelocatie bijgewerkt';

  @override
  String get map_locationSetFailed =>
      'Het apparaat heeft de nieuwe locatie niet bevestigd. Probeer het opnieuw.';

  @override
  String map_poiClusterTitle(Object count) {
    return '$count markeringen hier';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '$count gedeelde markeringen. Tik om ze weer te geven.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Jij en $count markeringen';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Gedeelde markering: $label';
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
    return 'Download geannuleerd. $count tegels in cache opgeslagen.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Gebied te groot';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Dit gebied vereist $count tegels, meer dan de limiet van $max. Kies een kleiner gebied of verlaag de maximale zoom.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Hiermee worden alle berichten in dit gesprek van dit apparaat gewist. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get channels_clearChatConfirm =>
      'Hiermee worden alle berichten in dit kanaal van dit apparaat gewist, inclusief ontvangen afbeeldingen. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get channels_timeNow => 'nu';

  @override
  String channels_timeMinutes(Object minutes) {
    return '${minutes}m';
  }

  @override
  String channels_timeHours(Object hours) {
    return '${hours}u';
  }

  @override
  String channels_timeDays(Object days) {
    return '${days}d';
  }

  @override
  String channels_indexChip(Object index) {
    return 'KN $index';
  }

  @override
  String get reaction_unknownSender => 'Onbekend';

  @override
  String get pathMap_noSelfGpsFix => 'Lokale node heeft geen GPS-fix';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Padtracering kon niet worden verzonden: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Hoogtegegevens vereisen een internetverbinding';

  @override
  String get losResultStale => 'Verouderd: antennehoogte is gewijzigd';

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
  String get telemetry_loading => 'Telemetrie laden…';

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
      'Niet verbonden met een radio. Maak verbinding en probeer het opnieuw.';

  @override
  String get settings_requiresConnection =>
      'Maak verbinding met een radio om dit te gebruiken';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Ongeldig TX-vermogen ($min tot $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Contactinstellingen opgeslagen';

  @override
  String get settings_batteryToggleHint =>
      'Tik om te wisselen tussen procent en spanning';

  @override
  String get settings_publicKeyCopyHint => 'Publieke sleutel kopiëren';

  @override
  String get settings_locationClearHelper =>
      'Laat beide velden leeg om je locatie te verwijderen.';

  @override
  String get settings_locationCleared => 'Locatie verwijderd';

  @override
  String get settings_regionFetchDiscovering => 'Repeaters in de buurt zoeken…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Repeater $current van $total wordt gevraagd…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Er zijn nog geen repeaters bekend. Voeg een repeater toe als contact of wacht tot er een adverteert en probeer het dan opnieuw.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Geen repeaters in de buurt hebben geantwoord. Ga dichter bij een repeater staan en probeer het opnieuw.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Routering';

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
  String get appSettings_imageMessagesSection => 'Afbeeldingsberichten';

  @override
  String get appSettings_showApiKey => 'API-sleutel tonen';

  @override
  String get appSettings_hideApiKey => 'API-sleutel verbergen';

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
  String get repeater_radioDisconnected => 'Radio losgekoppeld';

  @override
  String get repeater_radioDisconnectedHint =>
      'Maak opnieuw verbinding met je radio om commando\'s te verzenden, te vernieuwen of wijzigingen op te slaan.';

  @override
  String get repeater_cliSend => 'Commando verzenden';

  @override
  String get repeater_cliCopyTranscript => 'Transcript kopiëren';

  @override
  String get repeater_cliShareTranscript => 'Transcript delen';

  @override
  String get repeater_cliTranscriptCopied => 'Transcript gekopieerd';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Commandogeschiedenis wissen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String get repeater_cliSearchCommands => 'Commando\'s zoeken';

  @override
  String get repeater_cliNoMatchingCommands =>
      'Geen overeenkomende commando\'s';

  @override
  String get debugLog_clearConfirm =>
      'Alle logboekvermeldingen wissen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String get repeater_unsavedChangesTitle => 'Niet-opgeslagen wijzigingen';

  @override
  String get repeater_unsavedChangesMessage =>
      'Je hebt wijzigingen die niet zijn opgeslagen op de repeater.';

  @override
  String get repeater_discardChanges => 'Verwerpen';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: commando verzonden. De repeater antwoordt niet op dit commando.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $value is niet geldig';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'TX-vermogen $value valt buiten het bereik ($min tot $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'De privésleutel moet precies $length hexadecimale tekens bevatten';
  }

  @override
  String get contacts_advertFailed => 'Advertentie kon niet worden verzonden';

  @override
  String get contacts_manageGroups => 'Groepen beheren';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Sleutelprefix $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Verbonden met';

  @override
  String get usbChooseSerialPort => 'Seriële poort kiezen';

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
    return '${hours}u ${minutes}m';
  }

  @override
  String get channels_dataScopeQuestion =>
      'De gegevens van het kanaal alleen voor deze node verwijderen, of in de samengevoegde geschiedenis van alle nodes in de app?';

  @override
  String get channels_dataScopeThisNode => 'Deze node';

  @override
  String get channels_dataScopeAllNodes => 'Alle nodes';

  @override
  String get chat_historyLinkBanner =>
      'Er bestaat een berichtgeschiedenis voor een contact met deze naam, maar met een andere sleutel.';

  @override
  String get chat_historyLinkAttach => 'Koppelen';

  @override
  String get chat_historyLinkTitle => 'Geschiedenis koppelen?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'Er is een geschiedenis gevonden voor een contact met de naam \"$name\" en een andere sleutel ($key). Koppel die alleen aan deze chat als je zeker weet dat het dezelfde persoon is en geen naamgenoot. De twee sleutels worden dan één contact in de app.';
  }

  @override
  String get chat_historyLinked => 'De geschiedenis is gekoppeld.';

  @override
  String get scanner_getNodeTitle => 'Een nieuwe node nodig?';

  @override
  String get scanner_getNodeBody =>
      'Zo klein als een portemonnee, draait MeshCore, dual-band GPS, waterdicht, 5 dagen accuduur.';

  @override
  String get scanner_getNodeAction => 'Haal er hier een';

  @override
  String get scanner_getNodeDisclosure =>
      'Affiliatelink: elke aankoop steunt MeshCore Open.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Netwerkkaart';

  @override
  String get networkMap_uploadTitle => 'Delen wat mijn radio hoort';

  @override
  String get networkMap_uploadExplanation =>
      'Als dit aan staat en je radio verbonden is, stuurt de app een korte samenvatting van de pakketten die je radio hoort naar de MeshCore Open-netwerkkaart, zodat iedereen kan zien welke repeaters er zijn en hoe ze met elkaar verbonden zijn. Per pakket wordt het type, de route, het aantal hops, de signaalsterkte en de grootte verstuurd, plus repeaternamen en globale locaties uit hun eigen adverts. Er worden nooit berichttekst, wie met wie praat, kanaalnamen, je contacten of je exacte positie verstuurd: locaties worden afgerond op ongeveer 2 km en je app krijgt elke dag een nieuw willekeurig ID.';

  @override
  String get networkMap_whatWeCollect => 'Wat we verzamelen';

  @override
  String get networkMap_promptTitle => 'Helpen de netwerkkaart te bouwen?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open kan delen wat je radio hoort met de openbare netwerkkaart op map.meshcoreopen.org, zodat iedereen kan zien welke repeaters er zijn en hoe ze met elkaar verbonden zijn.\n\nEr worden nooit berichttekst, wie met wie praat, kanaalnamen, je contacten of je exacte positie verstuurd. Locaties worden afgerond op ongeveer 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Je kunt dit op elk moment wijzigen via Instellingen → App Instellingen → Netwerkkaart.';

  @override
  String get networkMap_promptAccept => 'Delen';

  @override
  String get networkMap_promptDecline => 'Nee, bedankt';

  @override
  String get networkMap_statusOff => 'Uit. Er wordt niets verstuurd.';

  @override
  String get networkMap_statusWaiting => 'Aan. Wachten op een radioverbinding.';

  @override
  String get networkMap_statusNothingSent => 'Aan. Nog niets verstuurd.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Laatst verstuurd $time. $count pakketten vandaag.';
  }

  @override
  String get networkMap_sourceLocal => 'Lokaal';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Beide';

  @override
  String get networkMap_sourceLocalHint => 'Nodes die je radio heeft ontvangen';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repeaters van de online netwerkkaart';

  @override
  String get networkMap_sourceBothHint =>
      'Nodes van je radio en de online netwerkkaart';

  @override
  String get networkMap_zoomInHint =>
      'Zoom in om de online netwerkkaart te zien';

  @override
  String get networkMap_loadFailed => 'Kan de online netwerkkaart niet laden';

  @override
  String get networkMap_inYourContacts => 'In je contacten';

  @override
  String get networkMap_status => 'Status';

  @override
  String get networkMap_statusActive => 'Actief in het laatste uur';

  @override
  String get networkMap_statusRecent => 'Gehoord in de afgelopen dag';

  @override
  String get networkMap_statusStale => 'Onlangs niet gehoord';

  @override
  String get networkMap_confirmed => 'Bevestigd';

  @override
  String get networkMap_singleSource => 'Eén bron, nog niet bevestigd';

  @override
  String get networkMap_reports => 'Meldingen';

  @override
  String get networkMap_locationEstimated =>
      'Globale locatie, geschat op basis van wie het hoorde';

  @override
  String get networkMap_locationAdvertised =>
      'Globale locatie, uit zijn eigen advert';

  @override
  String get networkMap_heardByRadio => 'Gehoord door je radio';

  @override
  String get networkMap_inYourArea => 'In jouw omgeving';

  @override
  String get networkMap_farAway => 'Ver weg. Beheer bereikt het niet.';

  @override
  String get networkMap_addToContacts => 'Toevoegen aan contacten';

  @override
  String get networkMap_manage => 'Beheren';

  @override
  String get networkMap_addedToContacts => 'Toegevoegd aan contacten';

  @override
  String get networkMap_addFailed => 'Kan niet aan contacten toevoegen';

  @override
  String get networkMap_unnamed => 'Naamloze repeater';

  @override
  String get channelPath_sendAttemptsLabel => 'Verzendpogingen';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Schakelaar voor kanaaldempen verbergen';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Pauze voor opnieuw verzenden: $seconds s';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pogingen',
      one: '$count poging',
    );
    return 'Niet over het mesh verspreid in $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Afzender';

  @override
  String get channels_senderNameDefault => 'standaard';

  @override
  String get channels_senderNameTitle => 'Afzendernaam';

  @override
  String get channels_senderNameBody =>
      'Je kunt de naam voor dit kanaal wijzigen.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max bytes';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Een kanaal met MCMP-handtekening verzendt onder de naam van de node.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Vereist firmware met versiecode 13 of nieuwer.';

  @override
  String get channels_senderNamePrivateRegion =>
      'De sleutel van de regio staat op de repeater, dus de naam kan niet worden gewijzigd.';

  @override
  String get channels_senderNameResetBySign =>
      'De voor dit kanaal ingestelde afzendernaam wordt teruggezet.';

  @override
  String get powerSaving_title => 'Energiebesparing';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Voortgang alleen tijdens verzenden ontleden';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Ontleedt geen radioframes voor de voortgang van directe bezorging zolang er geen verzendingen worden gevolgd. Ontvangst van berichten en bezorgbevestigingen blijven behouden.';

  @override
  String get powerSaving_cacheChannelKeyHashes => 'Kanaalparameters cachen';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Hergebruikt de berekende hash van een ongewijzigde kanaalsleutel bij het verwerken van inkomende pakketten. Controle en ontsleuteling van berichten blijven behouden.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Verborgen statusanimaties pauzeren';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Stopt verzendpuntjes en pulserende indicatoren buiten het zichtbare gebied, onder een ander scherm en als de app inactief is. Zichtbare indicatoren blijven geanimeerd.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Statische statusindicatoren';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Vervangt de animatie van verzendpuntjes en het zachte pulseren van statusindicatoren door statische indicatoren, ook op het scherm. Statussen, herhalingstellers en verwerking van verzendingen blijven behouden.';

  @override
  String get powerSaving_reduceBlePluginLogs => 'Minder Bluetooth-diagnoselogs';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Vermindert de Bluetooth-diagnose-uitvoer op Android, iOS en macOS. Waarschuwingen, fouten en het framelogboek van de app blijven behouden. Geen effect op Windows, Linux of in een browser.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Beschrijvingen in het framelogboek uitstellen';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Maakt de tekstbeschrijving pas wanneer die nodig is voor weergave of kopiëren. Framegegevens en tijdstempels worden direct opgeslagen; de inhoud van het logboek en de bescherming van privégegevens blijven gelijk.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'Bijwerkinterval van de interface';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Voegt gewone updates samen tijdens een stroom van gebeurtenissen. Een langer interval maakt de weergave minder actueel. Verwerking van pakketten en bevestigingen wordt niet vertraagd; wijzigingen van de verbindingsstatus houden het oorspronkelijke venster van 50 ms.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'Profiel';

  @override
  String get powerSaving_disabled => 'Uit';

  @override
  String get powerSaving_balanced => 'Gebalanceerd';

  @override
  String get powerSaving_economical => 'Zuinig';

  @override
  String get powerSaving_maximum => 'Maximale besparing';

  @override
  String get powerSaving_custom => 'Eigen instellingen';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Interval van radiostatistieken bij verborgen scherm';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Geldt wanneer het scherm met radiostatistieken bedekt is of de app inactief is. Het zichtbare scherm wordt nog steeds elke seconde bijgewerkt. Andere functies kunnen vaker updates aanvragen.';

  @override
  String get powerSaving_customDescription =>
      'Minimale waarden behouden het oorspronkelijke gedrag. Je eigen instellingen worden apart van de vooringestelde profielen bewaard.';

  @override
  String get powerSaving_presetDescription =>
      'De waarden van een vooringesteld profiel liggen vast. Kies \'Eigen instellingen\' om ze afzonderlijk aan te passen.';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Opvragen voor verborgen radio-indicator pauzeren';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Stopt het opvragen voor de indicator wanneer die verborgen of bedekt is of de app inactief is. Het verzenden van berichten en andere gebruikers van het opvragen houden de updates die ze nodig hebben.';

  @override
  String get powerSaving_batteryInterval =>
      'Opvraaginterval van de batterij van de node';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Geldt met de app open en op de achtergrond. De stiltedrempel voor de verbindingscontrole is $minutes minuten; langere intervallen vertragen het herkennen van een verbinding die niet reageert. Handmatig bijwerken blijft beschikbaar.';
  }

  @override
  String get powerSaving_gpsInterval =>
      'Bijwerkinterval van de GPS van de node';

  @override
  String get powerSaving_gpsDescription =>
      'Geldt met de app open en op de achtergrond, alleen als GPS op de node is ingeschakeld. Een langer interval maakt de weergegeven positie van de node minder actueel. GPS van de telefoon en wardrive worden apart ingesteld.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Opschonen van afbeeldingen in rust pauzeren';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'Opschonen gebeurt alleen zolang er onvolledige afbeeldingen zijn of onlangs voltooide afbeeldingen die bewaard worden om duplicaten te herkennen. De wachttijd voor ontbrekende pakketten blijft gelijk.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Verborgen GIF\'s pauzeren';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Stopt GIF-frames buiten het zichtbare gebied, onder een ander scherm en als de app inactief is. Bij terugkeer gaat het afspelen verder, tenzij je de GIF handmatig hebt gepauzeerd.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Pauze tussen herverbindingen op de achtergrond';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Alleen BLE en TCP, na de eerste zes pauzes van 1/2/4/8/16/30 seconden. Geldt als de app inactief is; terugkeren naar de app herstelt het normale ritme. Een langere pauze kan het herstel van de verbinding vertragen. De verbindingstijd komt bij de pauze.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'CPU-slaap altijd toestaan wanneer mogelijk';

  @override
  String get powerSaving_cpuSleepBle => 'Bij een BLE-verbinding';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Het apparaat laten slapen tussen bewerkingen. Afzonderlijke keuzes gelden op de achtergrond; alle actieve scenario\'s moeten slaap toestaan. De optie \'Altijd\' geldt ongeacht het scenario.';

  @override
  String get powerSaving_cpuSleepProxy => 'Terwijl de companion-proxy draait';

  @override
  String get powerSaving_cpuSleepTcp => 'Bij een TCP-verbinding';

  @override
  String get powerSaving_cpuSleepTitle => 'CPU-slaap (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'Terwijl wardrive draait';

  @override
  String get powerSaving_cpuSleepUnconditional =>
      'Altijd, zonder uitzonderingen';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Geeft onze CPU-wake-locks volledig vrij, ook tijdens bewerkingen. Slaap van het apparaat kan ze vertragen of onderbreken. Wake-locks van Android en andere onderdelen blijven ongewijzigd.';

  @override
  String get powerSaving_blePriorityTitle => 'BLE-verbindingsmodus met de node';

  @override
  String get powerSaving_blePriorityDescription =>
      'Geldt na opnieuw verbinden met de node. \'Oorspronkelijk\' vraagt niets aan; High geeft voorrang aan snelheid, Low power aan energiebesparing. Android en de node kiezen de werkelijke parameters; de zuinige modus kan de uitwisseling vertragen.';

  @override
  String get powerSaving_bleOriginal => 'Oorspronkelijk';

  @override
  String get powerSaving_bleBalanced => 'Gebalanceerd (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Hoge snelheid (High)';

  @override
  String get powerSaving_bleLowPower => 'Energiebesparing (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock =>
      'Wifi niet wakker houden voor TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Normale energiebesparing van wifi toestaan bij een TCP-verbinding met de node, ook via Tailscale. Geldt direct, op het scherm en op de achtergrond; de achtergronddienst en de instelling voor CPU-slaap blijven ongewijzigd. Op sommige apparaten zijn vertragingen of verbroken verbindingen mogelijk.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Herschrijven van bezorgstatistieken beperken';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Alleen het gewijzigde deel van de opgeslagen bezorgstatistieken bijwerken. Inhoud en volgorde blijven gelijk, het opslaan wordt niet extra uitgesteld.';

  @override
  String get powerSaving_iosImmortalizerTitle =>
      'iOS: uitvoering op de achtergrond';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Experimentele opties voor het ingebouwde vasthouden van TCP op de achtergrond. Beschikbaar via \'Eigen instellingen\'; de oorspronkelijke waarden behouden het huidige gedrag. Bescherming van frames en GPU blijft ingeschakeld.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Planning van UI-frames op de achtergrond pauzeren';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Lichtere verwerking van native hooks';

  @override
  String get powerSaving_iosImmortalizerMode =>
      'Modus voor vasthouden op de achtergrond';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Oorspronkelijk (hooks en stille audio)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Zonder audio (experimenteel)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Zonder stille audio kan iOS de app en de bezorging van berichten pauzeren. Audio-instellingen blijven bewaard, maar worden in deze modus niet toegepast.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'Samplefrequentie van het stiltebestand';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Oorspronkelijk: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'Volgens de werkelijke audio-uitvoer';

  @override
  String get powerSaving_iosImmortalizerBuffer =>
      'Voorkeursbuffer voor audio-I/O';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Een verzoek aan iOS, geen gegarandeerde hardwareduur. \'Systeem\' laat de oorspronkelijke voorkeur ongewijzigd. Bekijk de geaccepteerde waarde in de diagnose.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'Systeem (oorspronkelijke voorkeur)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Lengte van de stiltelus';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Oorspronkelijk 1 seconde. Een langere PCM-lus gebruikt meer geheugen; een batterijbesparing is niet aangetoond.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'CLI van node: $nodeName';
  }

  @override
  String get companionCli_description => 'Serviceconsole van de verbonden node';

  @override
  String get companionCli_noNode => 'Geen node geselecteerd';

  @override
  String get companionCli_localOnly =>
      'Opdrachten worden alleen uitgevoerd op de momenteel verbonden node';

  @override
  String get companionCli_sharedHistory =>
      'Gedeelde geschiedenis met vermelding van de node';

  @override
  String get companionCli_empty =>
      'De consolegeschiedenis is leeg. Probeer de opdracht ver.';

  @override
  String get companionCli_command => 'Opdracht';

  @override
  String get companionCli_send => 'Opdracht uitvoeren';

  @override
  String get companionCli_emptyReply => 'Er is een leeg antwoord ontvangen';

  @override
  String get companionCli_unavailable =>
      'Voor verzenden is een verbonden companion met protocolversie 14 of nieuwer (MeshCore 1.18+) nodig. De geschiedenis blijft beschikbaar.';

  @override
  String get companionCli_busy => 'Wacht tot de huidige opdracht klaar is.';

  @override
  String get companionCli_invalidCommand =>
      'Voer één opdracht in zonder regeleinden of nulbytes, van minstens twee UTF-8-bytes.';

  @override
  String get companionCli_tooLong =>
      'De opdracht overschrijdt de limiet: maximaal 172 UTF-8-bytes; parameters van set radio maximaal 131 bytes.';

  @override
  String get companionCli_tagExhausted =>
      'De ID\'s voor CLI-verzoeken zijn op. Start de app opnieuw om een nieuwe veilige sessie te beginnen.';

  @override
  String get companionCli_timeout =>
      'Er kwam niet op tijd een antwoord. De opdracht is mogelijk uitgevoerd; ze wordt niet automatisch herhaald. De verbinding wordt vernieuwd.';

  @override
  String get companionCli_protocolError =>
      'De node of de proxy heeft het verzoek geweigerd.';

  @override
  String get companionCli_disconnected =>
      'De verbinding of de node is gewijzigd. De opdracht wordt niet automatisch hervat.';

  @override
  String get companionCli_historyError =>
      'De consolegeschiedenis kon niet worden gelezen of opgeslagen.';

  @override
  String get companionCli_sendFailed =>
      'Het verzenden kon niet worden bevestigd. De opdracht wordt niet automatisch herhaald.';

  @override
  String get cliHistory_temporary =>
      'In deze browser blijft de CLI-geschiedenis alleen bewaard tot de pagina opnieuw wordt geladen. Ze wordt niet in de instellingen opgeslagen.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'De geschiedenis van deze console voor de huidige node wissen? De geschiedenis van andere nodes blijft bewaard. Een lopende opdracht wordt niet geannuleerd.';

  @override
  String get companionCli_helpNote =>
      'De opdrachten worden uitgevoerd op de verbonden companion-node. Tik op een opdracht om die in te voegen, vervang de parameters <...> en tik op verzenden. Beschikbaarheid hangt af van firmware en board.';

  @override
  String get companionCli_helpGetTimezone =>
      'Toont de ingestelde UTC-afwijking in uren.';

  @override
  String get companionCli_helpSetTimezone =>
      'Stelt de UTC-afwijking in van −12 tot +14 uur, ook met fracties.';

  @override
  String get companionCli_helpSetPin =>
      'Stelt de BLE-pincode in. Typ na set pin je eigen numerieke pincode.';

  @override
  String get companionCli_helpGetCad =>
      'Toont of kanaalactiviteitsdetectie (CAD) aan of uit staat.';

  @override
  String get companionCli_helpSetCad =>
      'Zet kanaalactiviteitsdetectie (CAD) aan of uit.';

  @override
  String get companionCli_helpGetRxGain =>
      'Toont of de verhoogde ontvangstversterking van de radiochip is ingeschakeld.';

  @override
  String get companionCli_helpSetRxGain =>
      'Zet de verhoogde ontvangstversterking aan of uit. Vereist ondersteuning door het radiostuurprogramma.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Toont de modus voor de lengte van de pad-hash van floodpakketten: 0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes per hop.';

  @override
  String get companionCli_helpSetTx =>
      'Stelt het LoRa-zendvermogen in dBm in en past het direct toe via het radiostuurprogramma.';

  @override
  String get companionCli_helpWifiTitle => 'Wifi';

  @override
  String get companionCli_helpWifiNote =>
      'Alleen firmware die met de wifi-interface is gebouwd, ondersteunt deze opdrachten. Wijzigingen in de instellingen vereisen een herstart.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Toont de ingestelde wifinetwerknaam (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Toont het opgeslagen wifiwachtwoord als platte tekst.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Toont of wifi in de instellingen is ingeschakeld: 0 of 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Toont of de node nu met wifi is verbonden.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Toont het IP-adres van de node op wifi, of meldt dat er geen verbinding is.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Stelt de wifinetwerknaam in. Herstart om toe te passen.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Stelt het wifiwachtwoord in. Herstart om toe te passen.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Schakelt wifi in (1) of uit (0). Herstart om toe te passen.';

  @override
  String get companionCli_helpClearWifi =>
      'Wist de opgeslagen wifinetwerknaam en het wachtwoord. Herstart om toe te passen.';

  @override
  String get companionCli_helpHardwareTitle => 'Board-specifieke opdrachten';

  @override
  String get companionCli_helpHardwareNote =>
      'De opdrachten voor FEM-versterking hangen af van het board en de front-endmodule. De ventilatoropdrachten zijn beschikbaar op de T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Toont de ventilatormodus, temperatuur, ventilatorstatus en afkoeltijd op de T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Stelt de ventilatormodus van de T-Beam 1W in: aan, uit of automatisch.';

  @override
  String get companionCli_helpSetFanLow =>
      'Stelt de onderste temperatuurdrempel van de ventilator in °C in: 0–100, onder fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Stelt de bovenste temperatuurdrempel van de ventilator in °C in: boven fan.lo, maximaal 120.';

  @override
  String get updates_automaticCheck => 'Op GitHub naar updates zoeken';

  @override
  String get updates_check => 'Naar updates zoeken';

  @override
  String get updates_checking => 'Zoeken naar updates…';

  @override
  String get updates_available => 'Update beschikbaar! Open de releases…';

  @override
  String get updates_found =>
      'Er is een nieuwe versie beschikbaar! Tik om de releasepagina te openen.';

  @override
  String get updates_notFound => 'Geen updates gevonden';

  @override
  String get updates_failed => 'Kon niet naar updates zoeken';

  @override
  String get updates_commitUnknown => 'niet opgegeven';

  @override
  String get updates_errorMissingCommit =>
      'Deze build bevat niet de volledige commit-SHA van de app.';

  @override
  String get updates_errorUnknownCommit =>
      'De commit van de geïnstalleerde build is niet beschikbaar in de GitHub-repository.';

  @override
  String get updates_errorDiverged =>
      'De geschiedenissen van de geïnstalleerde build en de release zijn uiteengelopen; welke nieuwer is, kan niet worden bepaald.';

  @override
  String get updates_errorNetwork =>
      'GitHub is niet bereikbaar. Controleer je internetverbinding.';

  @override
  String get updates_errorTimeout => 'GitHub heeft niet op tijd gereageerd.';

  @override
  String get updates_errorRateLimit =>
      'GitHub heeft verzoeken tijdelijk beperkt. Probeer het later opnieuw.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub heeft HTTP-fout $code geretourneerd.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub heeft ongeldige release- of commitgegevens geretourneerd.';

  @override
  String get updates_errorStorage =>
      'De status van de updatecontrole kon niet worden opgeslagen.';

  @override
  String get updates_errorBrowser =>
      'De releasepagina kon niet in de browser worden geopend.';

  @override
  String get notification_lowBatteryTitle => 'Batterij bijna leeg';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Batterijniveau van $deviceName: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'De radio-instellingen zijn toegepast, maar de node heeft de nieuwe pad-hashgrootte niet bevestigd';

  @override
  String get channels_notificationSettings => 'Meldingsinstellingen';

  @override
  String get channels_notifyAll => 'Alle berichten';

  @override
  String get channels_notifyMentionsOnly => 'Alleen vermeldingen';

  @override
  String get channels_notifyNone => 'Gedempt';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Meldingen: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Meerdere contacten delen dit voorvoegsel. De naam is slechts een vermoeden; contactacties zijn voor dit item niet beschikbaar.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Tik op meer nodes om hops toe te voegen, kies hoe de trace terugkomt en tik dan op Padtrace uitvoeren.';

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
  String get map_pathTraceModeRoundTrip => 'Heen en terug';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'De trace gaat via deze hops heen en komt op dezelfde weg terug.';

  @override
  String get map_pathTraceModeAsEntered => 'Zoals ingevoerd';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'De trace volgt precies deze hops. Voeg zelf de hops terug naar jou toe.';

  @override
  String get map_pathTraceViewLast => 'Laatste resultaat bekijken';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'De radio heeft de verwijdering niet bevestigd. Het contact is niet verwijderd.';

  @override
  String get contacts_removeAutoAddNote =>
      'Je radio voegt dit contacttype automatisch toe, dus het komt terug zodra het weer een advert verstuurt. Zet automatisch toevoegen uit in de Contactinstellingen om het verwijderd te houden.';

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
      'Word lid van een kanaal of community via de QR-code.';

  @override
  String get channels_joinChannelTitle => 'Lid worden van kanaal';

  @override
  String channels_joinChannelConfirm(String name) {
    return '\"$name\" aan je radio toevoegen?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" staat al op je radio';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Locatie bijwerken';

  @override
  String get map_locationUpdated => 'Locatie bijgewerkt';

  @override
  String map_locationNotShared(String name) {
    return '$name antwoordde zonder locatie';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Geen antwoord van $name';
  }

  @override
  String get repeater_floodMaxAdvert => 'Max. flood-hops voor adverts';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maximaal aantal hops dat een geflooded advert mag afleggen (0-64, standaard 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Max. flood-hops zonder scope';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maximaal aantal hops voor floods zonder regioscope (0-64, standaard 64). Een lage waarde zoals 3 houdt verkeer zonder scope lokaal.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Gelijk aan flood-max';

  @override
  String get repeater_rxDelay => 'Ontvangstvertraging';

  @override
  String get repeater_rxDelayHelper =>
      'Houdt flood-pakketten die met een zwak signaal zijn ontvangen even vast voordat ze worden doorgestuurd, zodat paden met een sterk signaal voorgaan en er minder duplicaten worden verzonden (0-20, 0 schakelt het uit).';

  @override
  String get repeater_cad => 'Kanaalactiviteitsdetectie';

  @override
  String get repeater_cadHelper =>
      'Luister naar activiteit voordat er wordt gezonden en wacht zolang het kanaal bezet is. Werkt samen met de grenswaarde voor interferentie.';

  @override
  String get repeater_adcMultiplier => 'Kalibratie batterijspanning';

  @override
  String get repeater_adcMultiplierHelper =>
      'Vermenigvuldigingsfactor voor de uitgelezen batterijspanning (0-10). 0 gebruikt de standaardwaarde van het bord.';

  @override
  String get repeater_boardSupportNote =>
      'Niet elk bord ondersteunt dit. Niet-ondersteunde borden weigeren de wijziging.';

  @override
  String get repeater_extraSf => 'Extra spreadingfactors';

  @override
  String get repeater_extraSfHelper =>
      'Tot 3 extra spreadingfactors om tegelijk op te luisteren, gescheiden door komma\'s (bijvoorbeeld 9,10). Laat leeg om uit te schakelen.';

  @override
  String get repeater_lr2021Only =>
      'Alleen voor repeaters met een LR2021-radio. Andere repeaters hebben deze instelling niet en weigeren haar.';

  @override
  String get chatBackground_choosePicture => 'Kies een afbeelding';

  @override
  String get chatBackground_fade => 'Vervagen';

  @override
  String get chatBackground_none => 'Geen';

  @override
  String get chatBackground_picture => 'Afbeelding';

  @override
  String get chatBackground_pictureFailed =>
      'Die afbeelding kon niet worden gebruikt';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Je thema \"$name\" stelt de achtergrond in voor elke chat. Zet dat uit in het thema om deze te gebruiken.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Alleen voor deze chat';

  @override
  String get chatBackground_title => 'Chatachtergrond';

  @override
  String get themes_accent => 'Accent';

  @override
  String get themes_accentHelp => 'Knoppen, markeringen en je chatballonnen';

  @override
  String get themes_background => 'Achtergrond';

  @override
  String get themes_backgroundHelp =>
      'Een donkere achtergrond geeft een donker thema';

  @override
  String get themes_builtIn => 'Ingebouwd';

  @override
  String get themes_chatBackground => 'Chatachtergrond';

  @override
  String get themes_chatBackgroundEverywhere => 'In elke chat gebruiken';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Vervangt ook achtergronden die voor afzonderlijke chats zijn ingesteld';

  @override
  String get themes_chatBackgroundHelp =>
      'Getoond in chats die geen eigen achtergrond hebben';

  @override
  String get themes_codeCopied => 'Themacode gekopieerd';

  @override
  String get themes_copyCode => 'Themacode kopiëren';

  @override
  String themes_copyName(String name) {
    return 'Kopie van $name';
  }

  @override
  String get themes_create => 'Thema maken';

  @override
  String get themes_customize => 'Kopie aanpassen';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standaardkleuren, volgt de instelling Licht / Donker';

  @override
  String themes_deleteConfirm(String name) {
    return 'Thema \"$name\" verwijderen?';
  }

  @override
  String get themes_editTitle => 'Thema bewerken';

  @override
  String get themes_exportAll => 'Mijn thema\'s exporteren';

  @override
  String get themes_exportFailed => 'Thema\'s konden niet worden geëxporteerd';

  @override
  String get themes_exportFile => 'Exporteren naar bestand';

  @override
  String get themes_hexColor => 'Hexkleur';

  @override
  String get themes_iconChanged => 'Gewijzigd';

  @override
  String get themes_iconPictureFailed =>
      'Die afbeelding kon niet worden gebruikt';

  @override
  String get themes_iconRepeater => 'Repeaters';

  @override
  String get themes_iconReset => 'Standaardpictogram gebruiken';

  @override
  String get themes_iconRoom => 'Rooms';

  @override
  String get themes_iconSend => 'Verzendknop';

  @override
  String get themes_iconSensor => 'Sensoren';

  @override
  String get themes_iconUsePicture => 'Een afbeelding gebruiken';

  @override
  String get themes_icons => 'Pictogrammen';

  @override
  String get themes_iconsHelp =>
      'Tik op een pictogram om het te vervangen door een ander pictogram of je eigen afbeelding';

  @override
  String get themes_import => 'Thema importeren';

  @override
  String get themes_importFile => 'Importeren uit bestand';

  @override
  String get themes_importFileNone => 'Geen thema\'s gevonden in dat bestand';

  @override
  String themes_importFileResult(int count) {
    return '$count thema\'s geïmporteerd';
  }

  @override
  String get themes_importHint => 'Plak een themacode';

  @override
  String get themes_importInvalid => 'Dit is geen geldige themacode';

  @override
  String themes_imported(String name) {
    return 'Thema \"$name\" toegevoegd';
  }

  @override
  String get themes_lowContrast =>
      'Het accent is slecht te zien op deze achtergrond';

  @override
  String get themes_mapMarkers => 'Kaartmarkeringen';

  @override
  String get themes_mapMarkersHelp =>
      'Vervang de markeringen voor nodes en voor jezelf op de kaart';

  @override
  String get themes_myThemes => 'Mijn thema\'s';

  @override
  String get themes_myThemesEmpty =>
      'Maak je eigen thema door een achtergrond en een accentkleur te kiezen.';

  @override
  String get themes_name => 'Naam';

  @override
  String get themes_nameRequired => 'Geef je thema een naam';

  @override
  String get themes_newTitle => 'Nieuw thema';

  @override
  String get themes_pasteCode => 'Themacode plakken';

  @override
  String get themes_preview => 'Voorbeeld';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'Is er vanavond iemand op de mesh?';

  @override
  String get themes_previewOutgoing => 'Luid en duidelijk!';

  @override
  String get themes_previewSwitch => 'Meldingen';

  @override
  String get themes_saveAndUse => 'Opslaan en gebruiken';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Thema\'s';

  @override
  String get appSettings_holidayAnimations => 'Feestdaganimaties in berichten';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Vleermuizen, een kalkoen, de Kerstman of vuurwerk wanneer iemand een feestdagwens stuurt';

  @override
  String get themes_holidays => 'Feestdagen';

  @override
  String get themes_holidayAutoSwitch => 'Automatisch wisselen';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Gebruikt het thema van elke feestdag vanaf 17 dagen ervoor tot de dag zelf';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Het thema $holiday staat automatisch aan. Na de feestdag komt je eigen thema terug.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Automatisch aan';

  @override
  String get holidayGreeting_halloween =>
      'Fijne Halloween|Gelukkige Halloween|Happy Halloween|Gruwelijke Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Fijne Thanksgiving|Gelukkige Thanksgiving|Happy Thanksgiving|Fijne Thanksgiving Day';

  @override
  String get holidayGreeting_christmas =>
      'Vrolijk kerstfeest|Fijne kerst|Prettige kerstdagen|Zalig kerstfeest|Vrolijk kerst|Zalig kerst|Merry Christmas|Fijne feestdagen|Prettige feestdagen';

  @override
  String get holidayGreeting_newYear =>
      'Gelukkig Nieuwjaar|Gelukkig nieuw jaar|Prettig nieuwjaar|Een gelukkig nieuwjaar|Happy New Year|Zalig nieuwjaar|Fijne jaarwisseling';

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
  String get appSettings_languagePtPt => 'Portugees (Portugal)';

  @override
  String get receivedImage_syntheticBadge => 'Door AI gereconstrueerd';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Opnieuw verbinden…';

  @override
  String get connectSheet_title => 'Radio verbinden';

  @override
  String connectSheet_reconnect(String name) {
    return 'Opnieuw verbinden met $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Kies een radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB of TCP';

  @override
  String get connectSheet_stopReconnecting => 'Opnieuw verbinden stoppen';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Kan $name niet bereiken. Controleer of het aan staat en in de buurt is.';
  }

  @override
  String get chat_composerOffline =>
      'Verbind met een radio om berichten te versturen';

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
  String get chess_menuGames => 'Schaakpartijen';

  @override
  String chess_menuGamesCount(int count) {
    return 'Schaakpartijen ($count)';
  }

  @override
  String get chess_sheetTitle => 'Schaken';

  @override
  String get chess_sectionNewGame => 'Nieuwe partij';

  @override
  String get chess_sectionYourGames => 'Je partijen';

  @override
  String get chess_sectionInvites => 'Open uitnodigingen';

  @override
  String get chess_sectionLive => 'Lopende partijen';

  @override
  String get chess_sectionFinished => 'Beëindigd';

  @override
  String get chess_newChallenge => 'Iemand uitdagen';

  @override
  String get chess_newChallengeSubtitle =>
      'Kies iemand die recent op dit kanaal te horen was';

  @override
  String get chess_newOpenInvite => 'Open uitnodiging plaatsen';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Iedereen op dit kanaal kan accepteren';

  @override
  String get chess_emptyTitle => 'Nog geen partijen';

  @override
  String get chess_emptySubtitle =>
      'Daag iemand uit of plaats een open uitnodiging. Iedereen op het kanaal kan meekijken.';

  @override
  String chess_vs(String white, String black) {
    return '$white tegen $black';
  }

  @override
  String get chess_unknownPlayer => 'Onbekend';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter heeft $target uitgedaagd';
  }

  @override
  String get chess_rowYourOpenInvite => 'Je open uitnodiging';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Je hebt $name uitgedaagd';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Partij met $name';
  }

  @override
  String get chess_rowStarting => 'Wachten tot de partij begint';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Zet $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name zoekt een tegenstander';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name heeft je uitgedaagd';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Tijd per zet: $deadline';
  }

  @override
  String get chess_accept => 'Accepteren';

  @override
  String get chess_decline => 'Weigeren';

  @override
  String get chess_remove => 'Verwijderen';

  @override
  String get chess_cancelInvite => 'Uitnodiging intrekken';

  @override
  String get chess_cancelInviteTitle => 'Deze uitnodiging intrekken?';

  @override
  String get chess_sendFailed =>
      'Verzenden mislukt. Controleer de radioverbinding.';

  @override
  String chess_challengeSent(String name) {
    return 'Uitdaging verstuurd naar $name';
  }

  @override
  String get chess_inviteSent => 'Open uitnodiging geplaatst';

  @override
  String get chess_pickOpponent => 'Wie uitdagen';

  @override
  String get chess_noRecentSenders =>
      'Er heeft recent niemand op dit kanaal gepost.';

  @override
  String get chess_deadlineLabel => 'Tijd per zet';

  @override
  String get chess_deadlineNone => 'Geen limiet';

  @override
  String get chess_deadline15m => '15 minuten';

  @override
  String get chess_deadline1h => '1 uur';

  @override
  String get chess_deadline6h => '6 uur';

  @override
  String get chess_deadline1d => '1 dag';

  @override
  String get chess_deadline3d => '3 dagen';

  @override
  String get chess_colourLabel => 'Je kleur';

  @override
  String get chess_colourRandom => 'Willekeurig';

  @override
  String get chess_colourWhite => 'Wit';

  @override
  String get chess_colourBlack => 'Zwart';

  @override
  String get chess_sendChallenge => 'Uitdaging versturen';

  @override
  String get chess_postInvite => 'Uitnodiging plaatsen';

  @override
  String get chess_gameGone => 'Deze partij is niet meer beschikbaar.';

  @override
  String chess_playerYou(String name) {
    return '$name (jij)';
  }

  @override
  String get chess_toMoveChip => 'Aan zet';

  @override
  String get chess_statusYourMove => 'Jij bent aan zet';

  @override
  String chess_statusWaiting(String name) {
    return 'Wachten op $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name is aan zet';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Nog $time voor deze zet';
  }

  @override
  String get chess_statusOverdue => 'De tijd voor deze zet is om';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name biedt remise aan';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Het bord verschijnt bij de volgende zet.';

  @override
  String get chess_statusUnverified =>
      'Spelers nog niet bevestigd. Vraag om een update om ze te controleren.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Spelers niet bevestigd: deze telefoon heeft de uitnodiging niet gehoord.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Je zet is mogelijk niet verstuurd. Tik op ‘Om update vragen’ om hem opnieuw te versturen.';

  @override
  String get chess_actionResign => 'Opgeven';

  @override
  String get chess_actionOfferDraw => 'Remise aanbieden';

  @override
  String get chess_actionAcceptDraw => 'Remise accepteren';

  @override
  String get chess_actionClaimTimeout => 'Winst op tijd claimen';

  @override
  String get chess_actionNudge => 'Om update vragen';

  @override
  String get chess_actionNudgeTooltip =>
      'Vraag de spelers de laatste zet opnieuw te sturen';

  @override
  String get chess_resignConfirmTitle => 'Deze partij opgeven?';

  @override
  String get chess_resignConfirmBody => 'Je tegenstander wint.';

  @override
  String get chess_movesTitle => 'Zetten';

  @override
  String get chess_noMovesYet => 'Nog geen zetten';

  @override
  String get chess_movesMissed => '(gemist)';

  @override
  String get chess_promoteTitle => 'Promoveren tot';

  @override
  String get chess_pieceQueen => 'Dame';

  @override
  String get chess_pieceRook => 'Toren';

  @override
  String get chess_pieceBishop => 'Loper';

  @override
  String get chess_pieceKnight => 'Paard';

  @override
  String get chess_pieceKing => 'Koning';

  @override
  String get chess_piecePawn => 'Pion';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, wit';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, zwart';
  }

  @override
  String get chess_resultDraw => 'Remise';

  @override
  String chess_resultWon(String name) {
    return '$name heeft gewonnen';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Schaakmat';

  @override
  String get chess_endResignation => 'Opgave';

  @override
  String get chess_endTimeout => 'Op tijd';

  @override
  String get chess_endDrawAgreed => 'Remise overeengekomen';

  @override
  String get chess_endStalemate => 'Pat';

  @override
  String get chess_endInsufficient => 'Te weinig stukken voor mat';

  @override
  String get chess_endFiftyMoves => '50-zettenregel';

  @override
  String get chess_endRepetition => 'Herhaling';

  @override
  String get chess_endCancelled => 'Uitnodiging ingetrokken';

  @override
  String get chess_endDeclined => 'Uitdaging geweigerd';

  @override
  String get chess_endExpired => 'Uitnodiging verlopen';

  @override
  String get chess_endTaken => 'Iemand anders was eerder';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours u $minutes min';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days d $hours u';
  }

  @override
  String get chess_notificationSender => 'Schaken';

  @override
  String chess_notifyChallenge(String name) {
    return '$name heeft je uitgedaagd voor een partij';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name heeft je partij geaccepteerd';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name heeft je partij geaccepteerd. Je speelt wit en bent aan zet.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name heeft je uitdaging geweigerd';
  }

  @override
  String get chess_notifyTaken =>
      'Iemand anders heeft die partij eerder geaccepteerd';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Je partij is begonnen. Je speelt wit en bent aan zet.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name speelde $move. Je bent aan zet.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Je partij met $name is afgelopen';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name heeft opgegeven. Jij wint.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name biedt remise aan';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name heeft de remise geaccepteerd';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name heeft winst op tijd geclaimd';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name begon een schaakpartij met $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name speelde $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name gaf op';
  }

  @override
  String get chess_noticeWatch => 'Kijken';

  @override
  String get appSettings_gameNotices => 'Spelmeldingen in kanalen';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Toont schaakpartijen in de kanaalchat. Je kunt ze voor één kanaal verbergen via het menu. Verbergen stopt het spel niet.';

  @override
  String get channels_gameNotices => 'Spelmeldingen';

  @override
  String get channels_gameNoticesShown => 'Zichtbaar in dit kanaal';

  @override
  String get channels_gameNoticesHidden => 'Verborgen in dit kanaal';

  @override
  String get channels_gameNoticesDefault => 'Volgens de app-instelling';

  @override
  String get chess_moveConfirmTitle => 'Deze zet spelen?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Weet je zeker dat je $move wilt spelen?';
  }

  @override
  String get chess_moveConfirmPlay => 'Zet spelen';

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
