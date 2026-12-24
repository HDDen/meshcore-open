// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Kontakte';

  @override
  String get nav_channels => 'Kanäle';

  @override
  String get nav_map => 'Karte';

  @override
  String get common_cancel => 'Abbrechen';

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
  String get backupRestore_title => 'Sichern & Wiederherstellen';

  @override
  String get backupRestore_subtitle =>
      'App-Daten und Funkeinstellungen sichern oder wiederherstellen';

  @override
  String get backupRestore_import => 'Importieren';

  @override
  String get backupRestore_selectImportFile => 'Datei importieren';

  @override
  String get backupRestore_password => 'Passwort (optional)';

  @override
  String get backupRestore_items =>
      'Elemente für Sicherung und Wiederherstellung';

  @override
  String get backupRestore_locationSettings => 'Standorteinstellungen';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Privater Schlüssel (sensibel)';

  @override
  String get backupRestore_ipfsKey => 'IPFS-API-Schlüssel (sensibel)';

  @override
  String get backupRestore_stadiaMapKey =>
      'Stadia-Maps-API-Schlüssel (sensibel)';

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
  String get common_unknownDevice => 'Unbekanntes Gerät';

  @override
  String get common_save => 'Speichern';

  @override
  String get common_delete => 'Löschen';

  @override
  String get common_deleteAll => 'Alles löschen';

  @override
  String get common_close => 'Schließen';

  @override
  String get common_done => 'Fertig';

  @override
  String get common_edit => 'Bearbeiten';

  @override
  String get common_add => 'Hinzufügen';

  @override
  String get common_settings => 'Einstellungen';

  @override
  String get common_disconnect => 'Trennen';

  @override
  String get common_connected => 'Verbunden';

  @override
  String get common_disconnected => 'Getrennt';

  @override
  String get common_create => 'Erstellen';

  @override
  String get common_continue => 'Fortfahren';

  @override
  String get common_share => 'Teilen';

  @override
  String get common_copy => 'Kopieren';

  @override
  String get common_retry => 'Wiederholen';

  @override
  String get common_hide => 'Ausblenden';

  @override
  String get common_remove => 'Entfernen';

  @override
  String get common_enable => 'Aktivieren';

  @override
  String get common_disable => 'Deaktivieren';

  @override
  String get common_undo => 'Rückgängig machen';

  @override
  String get messageStatus_sent => 'Gesendet';

  @override
  String get messageStatus_delivered => 'Zugestellt';

  @override
  String get messageStatus_pending => 'Wird gesendet';

  @override
  String get messageStatus_failed => 'Senden fehlgeschlagen';

  @override
  String get messageStatus_repeated => 'Mehrfach gehört';

  @override
  String get messageStatus_failedChannel =>
      'Ihr Funkgerät konnte diese Nachricht nicht senden.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Noch nicht über genügend Repeater gehört. $resends von $maxResends Malen erneut gesendet.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Gesendet, aber nur über $hops von $required Repeatern zurückgehört. Möglicherweise ist sie weiter gelangt, als Ihr Funkgerät hören kann.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Gesendet. Kanäle bestätigen keine Zustellung, das bedeutet also nur, dass Ihr Funkgerät sie gesendet hat.';

  @override
  String get messageStatus_sentDirect =>
      'Gesendet. Warten auf die Bestätigung des Kontakts.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal',
      one: 'einmal',
    );
    return 'Gehört $_temp0. Repeater in der Nähe haben sie weitergeleitet.';
  }

  @override
  String get common_reboot => 'Neustart';

  @override
  String get common_loading => 'Lädt...';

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
  String get common_autoRefresh => 'Automatische Aktualisierung';

  @override
  String get common_interval => 'Intervall';

  @override
  String get common_default => 'Standard';

  @override
  String get common_clear => 'Leeren';

  @override
  String get common_send => 'Senden';

  @override
  String get common_apply => 'Übernehmen';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Verbinden über TCP';

  @override
  String get tcpHostLabel => 'IP-Adresse';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Endpunkt eingeben und verbinden';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Verbindung zu $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Eine IP-Adresse ist erforderlich.';

  @override
  String get tcpErrorPortInvalid =>
      'Die Portnummer muss zwischen 1 und 65535 liegen.';

  @override
  String get tcpErrorUnsupported =>
      'TCP wird auf dieser Plattform nicht unterstützt.';

  @override
  String get tcpErrorTimedOut => 'Zeitüberschreitung der TCP-Verbindung.';

  @override
  String tcpConnectionFailed(String error) {
    return 'TCP-Verbindung fehlgeschlagen: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Letzte Verbindungen';

  @override
  String get tcpBookmarksSetName => 'Namen für Lesezeichen festlegen';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Wenn als Favorit markiert, wird sie nicht aus dem Verbindungsverlauf entfernt';

  @override
  String get usbScreenTitle => 'Über USB verbinden';

  @override
  String get usbScreenSubtitle =>
      'Wählen Sie ein erkanntes serielles Gerät aus, um sich direkt mit Ihrem MeshCore-Knoten zu verbinden.';

  @override
  String get usbScreenStatus => 'Wählen Sie ein USB-Gerät aus';

  @override
  String get usbScreenNote =>
      'USB-Seriell ist auf unterstützten Android-Geräten und Desktop-Plattformen verfügbar.';

  @override
  String get usbScreenEmptyState =>
      'Keine USB-Geräte gefunden. Schließen Sie eines an und aktualisieren Sie.';

  @override
  String get usbErrorPermissionDenied =>
      'Die USB-Berechtigung wurde abgelehnt.';

  @override
  String get usbErrorDeviceMissing =>
      'Das ausgewählte USB-Gerät ist nicht mehr verfügbar.';

  @override
  String get usbErrorInvalidPort => 'Wählen Sie ein gültiges USB-Gerät aus.';

  @override
  String get usbErrorBusy =>
      'Eine weitere Anfrage für eine USB-Verbindung ist bereits in Bearbeitung.';

  @override
  String get usbErrorNotConnected => 'Es ist kein USB-Gerät angeschlossen.';

  @override
  String get usbErrorOpenFailed =>
      'Das ausgewählte USB-Gerät konnte nicht geöffnet werden.';

  @override
  String get usbErrorConnectFailed =>
      'Mit dem ausgewählten USB-Gerät konnte keine Verbindung hergestellt werden.';

  @override
  String get usbErrorUnsupported =>
      'USB-Seriell wird auf dieser Plattform nicht unterstützt.';

  @override
  String get usbErrorAlreadyActive =>
      'Eine USB-Verbindung ist bereits hergestellt.';

  @override
  String get usbErrorNoDeviceSelected => 'Kein USB-Gerät wurde ausgewählt.';

  @override
  String get usbErrorPortClosed => 'Die USB-Verbindung ist nicht aktiv.';

  @override
  String get usbErrorConnectTimedOut =>
      'Zeitüberschreitung bei der Verbindung. Stellen Sie sicher, dass das Gerät über USB-Companion-Firmware verfügt.';

  @override
  String get usbFallbackDeviceName => 'Web-Serial-Gerät';

  @override
  String get usbStatus_notConnected => 'Wählen Sie ein USB-Gerät aus';

  @override
  String get usbStatus_connecting =>
      'Verbindung zum USB-Gerät wird hergestellt...';

  @override
  String get usbStatus_searching => 'Suche nach USB-Geräten...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB-Verbindung fehlgeschlagen: $error';
  }

  @override
  String get scanner_scanning => 'Suche nach Geräten...';

  @override
  String get scanner_connecting => 'Verbinde...';

  @override
  String get scanner_disconnecting => 'Trenne...';

  @override
  String get scanner_notConnected => 'Nicht verbunden';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Verbunden mit $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Suche nach MeshCore-Geräten...';

  @override
  String get scanner_tapToScan =>
      'Tippen Sie auf Scannen, um MeshCore-Geräte zu finden.';

  @override
  String scanner_connectionFailed(String error) {
    return 'Verbindung fehlgeschlagen: $error';
  }

  @override
  String get scanner_stop => 'Stopp';

  @override
  String get scanner_scan => 'Scannen';

  @override
  String get scanner_bluetoothOff => 'Bluetooth ist deaktiviert.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Bitte aktivieren Sie Bluetooth, um nach Geräten zu suchen.';

  @override
  String get scanner_chromeRequired => 'Chrome Browser erforderlich';

  @override
  String get scanner_chromeRequiredMessage =>
      'Diese Webanwendung erfordert Google Chrome oder einen Chromium-basierten Browser für die Bluetooth-Unterstützung.';

  @override
  String get scanner_enableBluetooth => 'Bluetooth aktivieren';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth ist im Browser nicht verfügbar. Verwenden Sie stattdessen eine USB-Verbindung.';

  @override
  String get device_quickSwitch => 'Schnellwechsel';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Einstellungen';

  @override
  String get settings_deviceInfo => 'Geräteinformationen';

  @override
  String get settings_appSettings => 'App-Einstellungen';

  @override
  String get settings_appSettingsSubtitle =>
      'Benachrichtigungen, Nachrichten und Karten-Einstellungen';

  @override
  String get settings_nodeSettings => 'Knoteneinstellungen';

  @override
  String get settings_nodeName => 'Knotenname';

  @override
  String get settings_nodeNameNotSet => 'Nicht festgelegt';

  @override
  String get settings_nodeNameHint => 'Geben Sie den Knotennamen ein';

  @override
  String get settings_nodeNameUpdated => 'Name aktualisiert';

  @override
  String get settings_radioSettings => 'Funk-Einstellungen';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frequenz, Leistung, Spreading-Faktor';

  @override
  String get settings_radioSettingsUpdated => 'Funkparameter aktualisiert';

  @override
  String get settings_regionSettings => 'Regionen';

  @override
  String get settings_regionSettingsSubtitle =>
      'Gespeicherte Regionen verwalten';

  @override
  String get settings_regionEmptyExplanation =>
      'Regionen begrenzen Flood-Nachrichten auf die Repeater eines Gebiets. Rufen Sie sie von Repeatern in der Nähe ab oder fügen Sie eine nach Namen hinzu.';

  @override
  String get settings_regionFetchFromRepeaters => 'Von Repeatern abrufen';

  @override
  String get settings_regionDefault => 'Standardregion';

  @override
  String get settings_regionDefaultSubtitle =>
      'Wird von Kanälen ohne eigene Region verwendet';

  @override
  String get settings_regionDefaultNone => 'Keine';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Radio-Standard ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Keine Region (ohne Bereich)';

  @override
  String get settings_regionRadioDefault => 'Standardregion des Radios';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Auf dem Radio gespeichert. Floods ohne Region verwenden sie, von dieser App und von jeder anderen App, die mit dem Radio verbunden ist.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Standardregion des Radios aktualisiert';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Standardregion des Radios konnte nicht aktualisiert werden';

  @override
  String get settings_regionManagement_screenTitle => 'Regions-Verwaltung';

  @override
  String get settings_regionNameHint => 'Regions-Namen eingeben';

  @override
  String get settings_regionAddRegion => 'Region hinzufügen';

  @override
  String get settings_regionFetchRegions => 'Regionen von Repeatern abrufen';

  @override
  String get settings_regionFetchRegionsFail => 'Keine Regionen gefunden';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Diese Region wurde bereits hinzugefügt';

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
  String get settings_regionName => 'Regions-Name';

  @override
  String get settings_regionDeleted => 'Region entfernt';

  @override
  String get settings_deleteRegion => 'Region entfernen';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Region \"$region\" aus der Liste entfernen?';
  }

  @override
  String get settings_location => 'Ort';

  @override
  String get settings_locationSubtitle => 'GPS-Koordinaten';

  @override
  String get settings_locationUpdated =>
      'Standort und GPS-Einstellungen aktualisiert';

  @override
  String get settings_locationBothRequired =>
      'Bitte geben Sie sowohl Breiten- als auch Längengrad ein.';

  @override
  String get settings_locationInvalid => 'Ungültiger Breiten- oder Längengrad.';

  @override
  String get settings_locationGPSEnable => 'GPS aktivieren';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Ermöglicht GPS, den Standort automatisch zu aktualisieren.';

  @override
  String get settings_locationIntervalSec => 'GPS-Intervall (Sekunden)';

  @override
  String get settings_locationIntervalInvalid =>
      'Das Intervall muss mindestens 60 Sekunden und weniger als 86400 Sekunden betragen.';

  @override
  String get settings_latitude => 'Breitengrad';

  @override
  String get settings_longitude => 'Längengrad';

  @override
  String get settings_contactSettings => 'Kontakteinstellungen';

  @override
  String get settings_contactSettingsSubtitle =>
      'Einstellungen für das Hinzufügen von Kontakten';

  @override
  String get settings_privacyMode => 'Privatsphärenmodus';

  @override
  String get settings_privacyModeSubtitle =>
      'Name und Standort in Ankündigungen verbergen';

  @override
  String get settings_privacyModeToggle =>
      'Privatsphärenmodus aktivieren, um Namen und Standort in Ankündigungen zu verbergen.';

  @override
  String get settings_privacyModeEnabled => 'Privatsphärenmodus aktiviert';

  @override
  String get settings_privacyModeDisabled => 'Privatsphärenmodus deaktiviert';

  @override
  String get settings_privacy => 'Datenschutzeinstellungen';

  @override
  String get settings_privacySubtitle =>
      'Steuern Sie, welche Informationen freigegeben werden.';

  @override
  String get settings_privacySettingsDescription =>
      'Wählen Sie aus, welche Informationen Ihr Gerät mit anderen teilt.';

  @override
  String get settings_denyAll => 'Alles verweigern';

  @override
  String get settings_allowByContact => 'Nur von mir erlaubte Kontakte';

  @override
  String get settings_allowAll => 'Alles zulassen';

  @override
  String get settings_telemetryBaseMode => 'Telemetrie-Basismodus';

  @override
  String get settings_telemetryLocationMode => 'Telemetrie-Standortmodus';

  @override
  String get settings_telemetryEnvironmentMode => 'Telemetrie-Umgebungsmodus';

  @override
  String get settings_telemetryPerContactHint =>
      'Um einen Kontakt zuzulassen, öffnen Sie den zugehörigen Chat und wählen Sie im Menü Kontakteinstellungen aus.';

  @override
  String get settings_advertLocation => 'Standort in Ankündigung';

  @override
  String get settings_advertLocationSubtitle =>
      'Standort in die Ankündigung einschließen.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatische Zero-Hop-Ankündigung bei GPS-Update';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Wenn sich der GPS-Standort ändert, eine Zero-Hop-Ankündigung senden (erfordert Standort in der Ankündigung).';

  @override
  String get settings_multiAck => 'Mehrfach-ACKs';

  @override
  String get settings_multiAckSubtitle =>
      'Zusätzliche ACKs für eine bessere Zustellung senden; erhöht die Sendezeit';

  @override
  String get settings_telemetryModeUpdated => 'Telemetriemodus aktualisiert';

  @override
  String get settings_actions => 'Aktionen';

  @override
  String get settings_export => 'Exportieren';

  @override
  String get settings_exportSubtitle =>
      'Kontakte und Repeater als GPX exportieren';

  @override
  String get settings_deleteAllPaths => 'Alle Pfade löschen';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Alle lokalen Pfaddaten aus den Kontakten entfernen. Die Pfade auf dem Knoten bleiben unverändert.';

  @override
  String get settings_sendAdvertisement => 'Ankündigung senden';

  @override
  String get settings_sendAdvertisementSubtitle => 'Präsenz jetzt senden';

  @override
  String get settings_advertisementSent => 'Ankündigung gesendet';

  @override
  String get settings_syncTime => 'Zeit synchronisieren';

  @override
  String get settings_syncTimeSubtitle =>
      'Geräteuhr auf die Zeit des Telefons setzen';

  @override
  String get settings_timeSynchronized => 'Zeit synchronisiert';

  @override
  String get settings_refreshContacts => 'Kontakte aktualisieren';

  @override
  String get settings_refreshContactsSubtitle =>
      'Kontaktliste vom Gerät neu laden';

  @override
  String get settings_rebootDevice => 'Gerät neu starten';

  @override
  String get settings_rebootDeviceSubtitle => 'MeshCore-Gerät neu starten';

  @override
  String get settings_rebootDeviceConfirm =>
      'Sind Sie sicher, dass Sie das Gerät neu starten möchten? Sie werden getrennt.';

  @override
  String get settings_debug => 'Fehlerbehebung';

  @override
  String get settings_companionDebugLog => 'Companion-Debug-Protokoll';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB-Befehle, Antworten und Rohdaten';

  @override
  String get settings_appDebugLog => 'App-Debug-Protokoll';

  @override
  String get settings_appDebugLogSubtitle => 'App-Debug-Nachrichten';

  @override
  String get settings_about => 'Über';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod), Version $version';
  }

  @override
  String get settings_aboutLegalese => '2026 MeshCore Open-Source-Projekt';

  @override
  String get settings_aboutDescription =>
      'Ein Open-Source-Flutter-Client für MeshCore LoRa-Meshnetzwerkgeräte.';

  @override
  String get settings_aboutModDescription =>
      'Die «Advanced»-Modifikation basiert auf dem ursprünglichen meshcore_open und enthält Änderungen, die im Repository der Originalanwendung vorgeschlagen wurden oder speziell auf das Einsatzgebiet zugeschnitten sind und daher nicht als Pull Request eingereicht wurden.';

  @override
  String get settings_aboutModLink =>
      'Releases auf Github: \nhttps://github.com/HDDen/meshcore-open/releases \nMod-Gruppe auf Telegram: \nhttps://t.me/mcoadvanced \nWebsite der Mod: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS-Höhendaten: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Name';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'Board-Bezeichnung';

  @override
  String get settings_infoStatus => 'Status';

  @override
  String get settings_infoBattery => 'Akku';

  @override
  String get settings_infoPublicKey => 'Öffentlicher Schlüssel';

  @override
  String get settings_infoContactsCount => 'Kontakte';

  @override
  String get settings_infoChannelCount => 'Kanäle';

  @override
  String get settings_infoFirmware => 'Firmware-Version';

  @override
  String get settings_presets => 'Voreinstellungen';

  @override
  String get settings_presetCustom => 'Benutzerdefiniert';

  @override
  String get settings_radioMatchWarning =>
      'Alle Knoten, mit denen Sie kommunizieren, müssen dieselbe Frequenz, Bandbreite und SF verwenden. Die Coderate (CR) darf abweichen.';

  @override
  String get settings_frequency => 'Frequenz (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid => 'Ungültige Frequenz (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bandbreite';

  @override
  String get settings_spreadingFactor => 'Spreading-Faktor';

  @override
  String get settings_codingRate => 'Kodierungsrate';

  @override
  String get settings_txPower => 'Sendeleistung (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min bis $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Ungültige Sendeleistung (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Off-Grid-Weiterleitung';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frequenz für die Weiterleitung ohne Netzstrom auf $freq MHz gesetzt';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Dieses Gerät kann Mesh-Pakete für andere weiterleiten';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Off-Grid-Weiterleitung erfordert die Frequenz 433, 869.495 oder 918 MHz';

  @override
  String settings_error(String message) {
    return 'Fehler: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle =>
      'Verzögerung für manuelles erneutes Senden';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Beeinflusst auch den internen Mechanismus zur Vermeidung doppelter Anzeige ausgehender Nachrichten';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Ausgehende Payload für Kanäle begrenzen, Byte';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'Das Limit berücksichtigt den Nachrichtentext plus den Namen des Absenders. Es wurde beobachtet, dass ab einer bestimmten Nachrichtengröße in Bytes keine Paket-Wiederholungsbestätigungen mehr übertragen werden. Das ist besonders bei BLE-Verbindungen sichtbar. Der ungefähre Schwellenwert, bei dem Bestätigungen noch funktionieren, liegt bei 139 Byte. Für TCP/USB liegt dieses Limit bei etwa 150 Byte.';

  @override
  String get settings_quickAnswersTitle => 'Schnellantworten';

  @override
  String get settings_quickAnswersSubtitle =>
      'Eine Liste von Phrasen, die als Schnellantworten ausgewählt werden können. Sie werden Kontakten/Kanälen in deren Einstellungen zugewiesen.';

  @override
  String get settings_quickAnswersAddText => 'Bitte Text eingeben';

  @override
  String get settings_quickAnswersEditText => 'Antwort bearbeiten';

  @override
  String get settings_quickAnswersSelect => 'Diese Antworten aktivieren';

  @override
  String get settings_quickAnswersExists => 'Existiert bereits';

  @override
  String get settings_quickAnswersNotAdded =>
      'Du hast für diesen Chat noch keine Schnellantworten hinzugefügt!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Bei Auswahl senden';

  @override
  String get appSettings_title => 'App-Einstellungen';

  @override
  String get appSettings_appearance => 'Erscheinungsbild';

  @override
  String get appSettings_theme => 'Design';

  @override
  String get appSettings_themeSystem => 'Systemstandard';

  @override
  String get appSettings_themeLight => 'Hell';

  @override
  String get appSettings_themeDark => 'Dunkel';

  @override
  String get appSettings_language => 'Sprache';

  @override
  String get appSettings_languageSystem => 'Systemstandard';

  @override
  String get appSettings_languageEn => 'Englisch';

  @override
  String get appSettings_languageFr => 'Französisch';

  @override
  String get appSettings_languageEs => 'Spanisch';

  @override
  String get appSettings_languageDe => 'Deutsch';

  @override
  String get appSettings_languagePl => 'Polnisch';

  @override
  String get appSettings_languageSl => 'Slowenisch';

  @override
  String get appSettings_languagePt => 'Portugiesisch (Brasilien)';

  @override
  String get appSettings_languageIt => 'Italienisch';

  @override
  String get appSettings_languageZh => 'Chinesisch';

  @override
  String get appSettings_languageSv => 'Schwedisch';

  @override
  String get appSettings_languageNl => 'Niederländisch';

  @override
  String get appSettings_languageSk => 'Slowakisch';

  @override
  String get appSettings_languageBg => 'Bulgarisch';

  @override
  String get appSettings_languageRu => 'Russisch';

  @override
  String get appSettings_languageUk => 'Ukrainisch';

  @override
  String get repeater_pathHashModeOption0 => '1 Byte';

  @override
  String get repeater_pathHashModeOption1 => '2 Bytes';

  @override
  String get repeater_pathHashModeOption2 => '3 Bytes';

  @override
  String get repeater_pathHashModeOption3 => '4 Bytes';

  @override
  String get appSettings_enableMessageTracing =>
      'Nachrichtenverfolgung aktivieren';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Detaillierte Routing- und Zeitmetadaten für Nachrichten anzeigen';

  @override
  String get appSettings_enableTimeSeconds =>
      'Sekunden in Nachrichteninformationen anzeigen';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Schaltfläche zum Ausblenden der Tastatur anzeigen';

  @override
  String get settings_pathHashModeHelper =>
      'Größe der einzelnen Knoten-ID, die im Pfad der von diesem Funkgerät gesendeten Flood-Pakete aufgezeichnet wird: 1 Byte (256 IDs, bis zu 64 Hops), 2 Bytes (65.000 IDs, bis zu 32 Hops), 3 Bytes (16 Millionen IDs, bis zu 21 Hops). Größere IDs verringern Kollisionen, aber Repeater mit einer Firmware älter als v1.14 verwerfen Pakete mit 2- oder 3-Byte-IDs.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Erfordert Firmware $version oder neuer';
  }

  @override
  String get appSettings_channelMinHops =>
      'Kanalnachrichten erneut senden, bis sie weit genug gelangen';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Wenn Ihre Nachricht nicht über genügend Repeater zurückgehört wird, senden Sie sie erneut. Erhöht die Sendezeit.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Erforderliche Hops: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal',
      one: '1-mal',
    );
    return 'Bis zu $_temp0 erneut senden';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Auch verschiedene Repeater in der Nähe zählen';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Erforderliche Repeater in der Nähe: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verschiedene Repeater in der Nähe',
      one: '1 Repeater in der Nähe',
    );
    return 'Die Nachricht als gesendet betrachten, wenn $_temp0 sie wiederholen, auch wenn Sie nicht hören, wie sie weiterläuft.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Region neben der Hop-Anzahl';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Die Region einer Kanalnachricht in derselben Zeile wie die Hop-Anzahl anzeigen statt darunter.';

  @override
  String get appSettings_notifications => 'Benachrichtigungen';

  @override
  String get appSettings_enableNotifications => 'Benachrichtigungen aktivieren';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Benachrichtigungen für Nachrichten und Ankündigungen erhalten';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Benachrichtigungsberechtigung verweigert';

  @override
  String get appSettings_notificationsEnabled => 'Benachrichtigungen aktiviert';

  @override
  String get appSettings_notificationsDisabled =>
      'Benachrichtigungen deaktiviert';

  @override
  String get appSettings_messageNotifications =>
      'Direktnachrichten-Benachrichtigungen';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Benachrichtigung anzeigen, wenn neue Direktnachrichten eingehen';

  @override
  String get appSettings_batteryOptimization => 'Hintergrundaktivität';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Setzen Sie MeshCore Open in den Akkueinstellungen auf „Nicht optimieren“, damit Nachrichten auch im Hintergrund ankommen';

  @override
  String get appSettings_channelMessageNotifications =>
      'Kanalnachrichten-Benachrichtigungen';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Benachrichtigung anzeigen, wenn neue Kanalnachrichten eingehen';

  @override
  String get appSettings_advertisementNotifications =>
      'Ankündigungsbenachrichtigungen';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Benachrichtigung anzeigen, wenn neue Knoten entdeckt werden';

  @override
  String get appSettings_messaging => 'Nachrichten';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Pfad bei maximalen Wiederholungsversuchen löschen';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Kontaktpfade nach 5 fehlgeschlagenen Sendeversuchen zurücksetzen';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Pfade werden nach 5 fehlgeschlagenen Wiederholungen gelöscht.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Pfade werden nicht automatisch gelöscht.';

  @override
  String get appSettings_autoRouteRotation => 'Automatische Routenrotation';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Zwischen den besten Pfaden und dem Flood-Modus wechseln';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Automatische Routenrotation aktiviert';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Automatische Routenrotation deaktiviert';

  @override
  String get appSettings_maxRouteWeight => 'Maximales Routengewicht';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Maximales Gewicht, das ein Pfad durch erfolgreiche Zustellungen erreichen kann.';

  @override
  String get appSettings_initialRouteWeight => 'Anfangs-Streckengewicht';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Ausgangsgewicht für neu entdeckte Pfade';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Erhöhung des Erfolgsgewichts';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Gewicht, das einem Pfad nach erfolgreicher Zustellung hinzugefügt wird.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Reduzierung des Gewichts bei Fehlern';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Gewicht, das nach einer fehlgeschlagenen Zustellung von einem Pfad abgezogen wird';

  @override
  String get appSettings_maxMessageRetries =>
      'Maximale Anzahl an Wiederholungsversuchen';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Anzahl der Versuche, eine Nachricht erneut zu senden, bevor sie als fehlgeschlagen markiert wird.';

  @override
  String get appSettings_battery => 'Akku';

  @override
  String get appSettings_batteryChemistry => 'Batteriechemie';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Pro Gerät festgelegt ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Zum Auswählen mit einem Gerät verbinden';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0–4,2 V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6–3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0–4,2V)';

  @override
  String get appSettings_mapDisplay => 'Kartendarstellung';

  @override
  String get appSettings_showRepeaters => 'Repeater anzeigen';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Repeater-Knoten auf der Karte anzeigen';

  @override
  String get appSettings_showChatNodes => 'Chat-Knoten anzeigen';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Chat-Knoten auf der Karte anzeigen';

  @override
  String get appSettings_showOtherNodes => 'Andere Knoten anzeigen';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Andere Knotentypen auf der Karte anzeigen';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Zeitfilter';

  @override
  String get appSettings_timeFilterShowAll => 'Alle Knoten anzeigen';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Knoten der letzten $hours Stunden anzeigen';
  }

  @override
  String get appSettings_mapTimeFilter => 'Karten-Zeitfilter';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Knoten anzeigen, die in diesem Zeitraum entdeckt wurden:';

  @override
  String get appSettings_allTime => 'Gesamter Zeitraum';

  @override
  String get appSettings_lastHour => 'Letzte Stunde';

  @override
  String get appSettings_last6Hours => 'Letzte 6 Stunden';

  @override
  String get appSettings_last24Hours => 'Letzte 24 Stunden';

  @override
  String get appSettings_lastWeek => 'Letzte Woche';

  @override
  String get appSettings_rasterTileSource => 'Quelle für Rasterkacheln';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia-Endpunkt';

  @override
  String get appSettings_stadiaApiKey => 'Stadia-API-Schlüssel';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Für die Nutzung von Stadia Maps erforderlich';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Konfiguriert: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Geben Sie Ihren Stadia-Maps-API-Schlüssel ein. Die App verwendet ihn für Rasterkachel-Anfragen.';

  @override
  String get appSettings_offlineMapCache => 'Offline-Karten-Cache';

  @override
  String get appSettings_unitsTitle => 'Einheiten';

  @override
  String get appSettings_unitsMetric => 'Metrisch (m/km)';

  @override
  String get appSettings_unitsImperial => 'Imperial (ft/mi)';

  @override
  String get appSettings_noAreaSelected => 'Kein Bereich ausgewählt';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Bereich ausgewählt (Zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Debug';

  @override
  String get appSettings_appDebugLogging => 'App-Debug-Protokollierung';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'App-Debug-Nachrichten zur Fehlerbehebung protokollieren';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'App-Debug-Protokollierung aktiviert';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'App-Debug-Protokollierung deaktiviert';

  @override
  String get contacts_title => 'Kontakte';

  @override
  String get contacts_noContacts => 'Noch keine Kontakte';

  @override
  String get contacts_contactsWillAppear =>
      'Kontakte werden angezeigt, wenn Geräte Ankündigungen senden.';

  @override
  String get contacts_unread => 'Ungelesen';

  @override
  String get contacts_searchContactsNoNumber => 'Kontakte suchen...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Suche $number$str Kontakte...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Suche $number$str Favoriten...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Suche $number$str Benutzer...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Suche $number$str Repeater...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Suche $number$str Raumserver...';
  }

  @override
  String get contacts_noUnreadContacts => 'Keine ungelesenen Kontakte';

  @override
  String get contacts_noContactsFound =>
      'Keine Kontakte oder Gruppen gefunden.';

  @override
  String get contacts_storageFull =>
      'Der Kontaktspeicher auf dem Knoten ist voll. Neue Knoten lassen sich erst wieder hinzufügen, wenn Kontakte entfernt wurden.';

  @override
  String get contacts_deleteContact => 'Kontakt löschen';

  @override
  String contacts_removeConfirm(String contactName) {
    return '$contactName aus den Kontakten entfernen?';
  }

  @override
  String get contacts_removeFromContacts => 'Aus Kontakten entfernen';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName wird zu „Entdeckte Kontakte“ verschoben. Der Chatverlauf wird gelöscht.';
  }

  @override
  String get contacts_keepChatHistory => 'Chatverlauf behalten';

  @override
  String get contacts_remove => 'Entfernen';

  @override
  String contacts_discoveredNearby(int count) {
    return 'In der Nähe entdeckt ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Knoten, die Ihr Funkgerät hört, aber noch nicht hinzugefügt hat, stehen unter „Entdeckte Kontakte“.';

  @override
  String get contacts_manageRepeater => 'Repeater verwalten';

  @override
  String get contacts_requestRegions => 'Regionen anfordern';

  @override
  String get contacts_manageRoom => 'Raumserver verwalten';

  @override
  String get contacts_roomLogin => 'Raumserver-Login';

  @override
  String get contacts_openChat => 'Chat öffnen';

  @override
  String get contacts_editGroup => 'Gruppe bearbeiten';

  @override
  String get contacts_deleteGroup => 'Gruppe löschen';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Gruppe \"$groupName\" löschen?';
  }

  @override
  String get contacts_newGroup => 'Neue Gruppe';

  @override
  String get contacts_newGroupDescription =>
      'Fasst Kanäle/Kontakte in einem Ordner zusammen';

  @override
  String get contacts_moreOptions => 'Weitere Optionen';

  @override
  String get contacts_searchOpen => 'Suche öffnen';

  @override
  String get contacts_searchClose => 'Suche schließen';

  @override
  String get contacts_groupName => 'Gruppenname';

  @override
  String get contacts_groupNameRequired => 'Der Gruppenname ist erforderlich.';

  @override
  String get contacts_groupNameReserved => 'Dieser Gruppenname ist reserviert';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Die Gruppe \"$name\" existiert bereits.';
  }

  @override
  String get contacts_filterContacts => 'Kontakte filtern...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Keine Kontakte passen zu Ihrem Filter';

  @override
  String get contacts_noMembers => 'Keine Mitglieder';

  @override
  String get contacts_lastSeenNow => 'gerade eben';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes Min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 Std.';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours Std.';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 Tag';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days Tage';
  }

  @override
  String get contact_info => 'Kontaktinformationen';

  @override
  String get contact_settings => 'Kontakteinstellungen';

  @override
  String get contact_telemetry => 'Telemetrie';

  @override
  String get contact_lastSeen => 'Zuletzt gesehen';

  @override
  String get contact_clearChat => 'Chat löschen';

  @override
  String get contact_clearChatConfirm => 'Chat wirklich leeren?';

  @override
  String get contact_teleBase => 'Telemetriebasis';

  @override
  String get contact_teleBaseSubtitle =>
      'Erlauben des Freigebens des Batteriestands und der grundlegenden Telemetrie';

  @override
  String get contact_teleLoc => 'Telemetrieort';

  @override
  String get contact_teleLocSubtitle => 'Teilen von Standortdaten zulassen';

  @override
  String get contact_teleEnv => 'Telemetrieumgebung';

  @override
  String get contact_teleEnvSubtitle =>
      'Teilen von Umgebungssensordaten zulassen';

  @override
  String get channels_title => 'Kanäle';

  @override
  String get channels_noChannelsConfigured => 'Keine Kanäle konfiguriert';

  @override
  String get channels_addPublicChannel => 'Öffentlichen Kanal hinzufügen';

  @override
  String get channels_searchChannels => 'Kanäle suchen...';

  @override
  String get channels_noChannelsFound => 'Keine Kanäle gefunden';

  @override
  String channels_channelIndex(int index) {
    return 'Kanal $index';
  }

  @override
  String get channels_public => 'Öffentlich';

  @override
  String channels_via(String path) {
    return 'über $path';
  }

  @override
  String get channels_private => 'Privat';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Bestehendem beitreten';

  @override
  String get channels_addSectionCreate => 'Neuen erstellen';

  @override
  String get channels_dragToReorder => 'Zum Umsortieren ziehen';

  @override
  String get channels_editChannel => 'Kanal bearbeiten';

  @override
  String get channels_muteChannel => 'Stummschalten, außer Erwähnungen';

  @override
  String get channels_unmuteChannel => 'Stummschaltung des Kanals aufheben';

  @override
  String get channels_deleteChannel => 'Kanal löschen';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Kanal \"$name\" löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Kanal $name konnte nicht gelöscht werden';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanal \"$name\" gelöscht';
  }

  @override
  String get channels_addChannel => 'Kanal hinzufügen';

  @override
  String get channels_channelIndexLabel => 'Kanalindex';

  @override
  String get channels_channelName => 'Kanalname';

  @override
  String get channels_usePublicChannel => 'Öffentlichen Kanal verwenden';

  @override
  String get channels_standardPublicPsk => 'Öffentlicher Standard-PSK';

  @override
  String get channels_pskHex => 'PSK (Hexadezimal)';

  @override
  String get channels_generateRandomPsk => 'Zufälligen PSK generieren';

  @override
  String get channels_enterChannelName =>
      'Bitte geben Sie einen Kanalnamen ein';

  @override
  String get channels_pskMustBe32Hex =>
      'Der PSK muss 32 hexadezimale Zeichen haben.';

  @override
  String channels_channelAdded(String name) {
    return 'Kanal \"$name\" hinzugefügt';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Kanal $index bearbeiten';
  }

  @override
  String get channels_smazCompression => 'SMAZ-Komprimierung';

  @override
  String get channels_cyr2latCompression => 'Cyr2Lat-Komprimierung';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Ersetzt beim Senden einige kyrillische Zeichen durch lateinische Zeichen.';

  @override
  String get channels_mcotxtCompression => 'MCOtxt-Komprimierung';

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat-Einstellungen';

  @override
  String get channels_cyr2latSettingsSubheading => 'Ersetzungsliste';

  @override
  String get channels_cyr2latSettingsDscr =>
      'JSON-Konfiguration für Zeichenersetzungen bearbeiten';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON-Ersetzungstabelle';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Ungültiges JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanal \"$name\" aktualisiert';
  }

  @override
  String get channels_changeWidgetColor => 'Widget-Farbe';

  @override
  String get channels_changeWidgetTextColor => 'Textfarbe des Widgets';

  @override
  String get channels_changeGroupEmpty => 'Hier ist es vorerst leer';

  @override
  String get channels_allowOrderingInGroup =>
      'Kanalsortierung innerhalb der Gruppe erlauben';

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat-Profil hinzufügen';

  @override
  String get settings_cyr2latProfileName => 'Profilname';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Der Profilname darf nicht leer sein';

  @override
  String get settings_cyr2latProfileAdded => 'Profil erfolgreich hinzugefügt';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Profil erfolgreich aktualisiert';

  @override
  String get settings_cyr2latProfileEdit => 'Cyr2Lat-Profil bearbeiten';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat-Profil löschen';

  @override
  String get settings_cyr2latProfileDeleted => 'Profil erfolgreich gelöscht';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Möchten Sie das Profil \"$name\" wirklich löschen?';
  }

  @override
  String get settings_mcmpTextLimit => 'MCMP-Texteinfügelimit';

  @override
  String get settings_sendingDelayForCancellation =>
      'Sendeverzögerung zum Abbrechen';

  @override
  String get settings_useSendingDelay => 'Sendeverzögerung verwenden';

  @override
  String get chat_cancelSend => 'Senden abbrechen';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Nachrichten in diesen Kanälen als sicher zugestellt betrachten';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Nachrichten an die aufgeführten Kanäle werden ohne Warten auf die Bestätigung des Knotens und ohne Wiederholungen gesendet.';

  @override
  String get channels_publicChannelAdded => 'Öffentlicher Kanal hinzugefügt';

  @override
  String get channels_sortBy => 'Sortieren nach';

  @override
  String get channels_sortManual => 'Manuell';

  @override
  String get channels_sortAZ => 'A bis Z';

  @override
  String get channels_sortLatestMessages => 'Neueste Nachrichten';

  @override
  String get channels_sortUnread => 'Ungelesen';

  @override
  String get channels_createPrivateChannel => 'Erstelle einen privaten Kanal';

  @override
  String get channels_createPrivateChannelDesc =>
      'Verschlüsselt mit einem geheimen Schlüssel.';

  @override
  String get channels_joinPrivateChannel =>
      'Treten Sie einem privaten Kanal bei';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Manuelle Eingabe eines geheimen Schlüssels.';

  @override
  String get channels_joinPublicChannel => 'Tritt dem öffentlichen Kanal bei';

  @override
  String get channels_joinPublicChannelDesc =>
      'Jeder kann diesem Kanal beitreten.';

  @override
  String get channels_joinHashtagChannel =>
      'Treten Sie einem Hashtag-Kanal bei';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Jeder kann sich bei Hashtag-Kanälen beteiligen.';

  @override
  String get channels_scanQrCode => 'Scannen Sie einen QR-Code';

  @override
  String get channels_scanQrCodeComingSoon => 'Bald verfügbar';

  @override
  String get channels_enterHashtag => 'Gib Hashtag ein';

  @override
  String get channels_hashtagHint => 'z.B. #team';

  @override
  String get channels_hashtagMcoaHint =>
      'Großbuchstaben und „_“ werden nur in MCOa unterstützt';

  @override
  String channels_regionSetTo(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_regionNotSet => 'Region: keine';

  @override
  String get channels_regionSelect_Title => 'Region auswählen';

  @override
  String get channels_clearRegion => 'Region zurücksetzen';

  @override
  String get channels_regionDefaultSuffix => '(Standard)';

  @override
  String get channels_regionRadioDefaultSuffix => '(Radio-Standard)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Dieses Radio sendet Floods ohne Region in seiner Standardregion: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Flood-Nachrichten in diesem Kanal werden nur von Repeatern in der ausgewählten Region weitergeleitet.';

  @override
  String get channels_regionEmpty => 'Noch keine Regionen.';

  @override
  String get channels_manageRegions => 'Regionen verwalten';

  @override
  String get chat_noMessages => 'Noch keine Nachrichten.';

  @override
  String get chat_sendMessage => 'Nachricht senden';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Nachricht an $contactName senden';
  }

  @override
  String get chat_sendMessageToStart =>
      'Senden Sie eine Nachricht, um zu beginnen.';

  @override
  String get chat_originalMessageNotFound => 'Originalnachricht nicht gefunden';

  @override
  String chat_replyingTo(String name) {
    return 'Antworten an $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Antwort an $name';
  }

  @override
  String get chat_location => 'Ort';

  @override
  String get chat_typeMessage => 'Nachricht eingeben...';

  @override
  String get chat_futureTimestampWarning =>
      'Die Uhrzeit dieser Nachricht liegt in der Zukunft, daher könnte die Uhr des Absenders falsch gehen. Sie wird in der Reihenfolge ihres Eintreffens angezeigt.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Nachricht zu lang (max. $maxBytes Bytes).';
  }

  @override
  String get chat_messageCopied => 'Nachricht kopiert';

  @override
  String get chat_messageDeleted => 'Nachricht gelöscht';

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
  String get chat_retryingMessage => 'Nachricht wird erneut gesendet.';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Bitte warte $seconds Sekunden vor dem erneuten Senden';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Wiederholen $current/$max';
  }

  @override
  String get chat_sendGif => 'GIF senden';

  @override
  String get chat_shareMyLocation => 'Meinen Standort teilen';

  @override
  String get chat_noRadioLocation =>
      'Ihr Funkgerät hat keinen Standort festgelegt';

  @override
  String get chat_removeGif => 'GIF entfernen';

  @override
  String get chat_cancelReply => 'Antwort abbrechen';

  @override
  String get chat_receivedGif => 'GIF empfangen';

  @override
  String get chat_reply => 'Antworten';

  @override
  String get chat_addReaction => 'Reaktion hinzufügen';

  @override
  String get chat_me => 'Ich';

  @override
  String get emojiCategorySmileys => 'Emoticons';

  @override
  String get emojiCategoryGestures => 'Gesten';

  @override
  String get emojiCategoryHearts => 'Herz';

  @override
  String get emojiCategoryObjects => 'Objekte';

  @override
  String get gifPicker_title => 'Wähle ein GIF';

  @override
  String get gifPicker_searchHint => 'Suche nach GIFs...';

  @override
  String get gifPicker_poweredBy => 'Bereitgestellt von GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Keine GIFs gefunden';

  @override
  String get gifPicker_failedLoad => 'GIFs konnten nicht geladen werden.';

  @override
  String get gifPicker_failedSearch => 'Suche nach GIFs fehlgeschlagen';

  @override
  String get gifPicker_noInternet => 'Keine Internetverbindung';

  @override
  String get debugLog_appTitle => 'App-Debug-Protokoll';

  @override
  String get debugLog_bleTitle => 'BLE-Debug-Protokoll';

  @override
  String get debugLog_copyLog => 'Kopieren des Protokolls';

  @override
  String get debugLog_clearLog => 'Protokoll löschen';

  @override
  String get debugLog_copied => 'Debug-Protokoll kopiert';

  @override
  String get debugLog_bleCopied => 'BLE-Protokoll kopiert';

  @override
  String get debugLog_noEntries => 'Noch keine Debug-Protokolle vorhanden';

  @override
  String get debugLog_enableInSettings =>
      'App-Debug-Protokollierung in den Einstellungen aktivieren';

  @override
  String get debugLog_frames => 'Rahmen';

  @override
  String get debugLog_rawLogRx => 'Roh-Log-RX';

  @override
  String get debugLog_noBleActivity => 'Bisher keine BLE-Aktivität';

  @override
  String debugFrame_length(int count) {
    return 'Rahmenlänge: $count Bytes';
  }

  @override
  String debugFrame_command(String value) {
    return 'Befehl: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Textnachrichten-Rahmen:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Öffentlicher Schlüssel des Ziels: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Zeitstempel: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flags: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Textart: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Befehlszeilen-Schnittstelle';

  @override
  String get debugFrame_textTypePlain => 'Einfach';

  @override
  String debugFrame_text(String text) {
    return '- Text: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hex-Dump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hops',
      one: 'Hop',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Pfad entfernen';

  @override
  String get chat_noPathHistoryYet =>
      'Keine Pfadhistorie vorhanden.\nSende eine Nachricht, um Pfade zu entdecken.';

  @override
  String get chat_pathCleared =>
      'Pfad zurückgesetzt. Nächste Nachricht wird Route neu entdecken.';

  @override
  String get chat_fullPath => 'Vollständiger Pfad';

  @override
  String get routing_title => 'Routing';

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
      'Wählt automatisch den besten bekannten Pfad und wechselt auf Flood, wenn keiner bekannt ist.';

  @override
  String get routing_modeFloodHint =>
      'Über alle Repeater senden. Am zuverlässigsten, aber mit höherem Funkzeitbedarf.';

  @override
  String get routing_modeManualHint =>
      'Sendet immer genau über den von Ihnen festgelegten Pfad.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Aktuelle Route';

  @override
  String get routing_directNoHops => 'Direkt - keine Repeater-Hops';

  @override
  String get routing_noPathYet =>
      'Noch kein Pfad gefunden. Die nächste Nachricht geht per Flood, bis eine Route entdeckt ist.';

  @override
  String get routing_floodBroadcast => 'Über alle Repeater senden';

  @override
  String get routing_editPath => 'Pfad bearbeiten';

  @override
  String get routing_forgetPath => 'Pfad vergessen';

  @override
  String get routing_knownPaths => 'Bekannte Pfade';

  @override
  String get routing_knownPathsHint =>
      'Tippen Sie auf einen Pfad, um zu ihm zu wechseln.';

  @override
  String get routing_inUse => 'In Verwendung';

  @override
  String get routing_qualityStrong => 'Starker erster Hop';

  @override
  String get routing_qualityGood => 'Guter erster Hop';

  @override
  String get routing_qualityFair => 'Ausreichender erster Hop';

  @override
  String get routing_qualityWorked => 'Hat zugestellt';

  @override
  String get routing_qualityFlood => 'Per Flood gehört';

  @override
  String get routing_qualityUntested => 'Nicht getestet';

  @override
  String routing_lastWorked(String when) {
    return 'funktionierte $when';
  }

  @override
  String get routing_neverWorked => 'nie bestätigt';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes zugestellt, $failures fehlgeschlagen';
  }

  @override
  String get routing_floodDelivery => 'Flood-Zustellung';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Pfad erstellen';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count von 64 Hops';
  }

  @override
  String get pathEditor_noHops =>
      'Noch keine Hops hinzugefügt. Tippen Sie unten auf Repeater, um sie in Reihenfolge hinzuzufügen, oder speichern Sie ohne Hops, um direkt zu senden.';

  @override
  String get pathEditor_addHops => 'Hops in Reihenfolge hinzufügen';

  @override
  String get pathEditor_searchRepeaters => 'Repeater suchen';

  @override
  String get pathEditor_advancedHex => 'Erweitert: roher Hex-Pfad';

  @override
  String get pathEditor_hexLabel => 'Hex-Präfixe';

  @override
  String get pathEditor_hexHelper =>
      'Zwei Hex-Zeichen pro Hop, durch Kommas getrennt';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Ungültig: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximal 64 Hops';

  @override
  String get pathEditor_usePath => 'Diesen Pfad verwenden';

  @override
  String get pathEditor_removeHop => 'Hop entfernen';

  @override
  String get pathEditor_unknownHop => 'Unbekannter Repeater';

  @override
  String get chat_pathSavedLocally =>
      'Lokal gespeichert. Zum Synchronisieren verbinden.';

  @override
  String get chat_pathDeviceConfirmed => 'Vom Gerät bestätigt.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Vom Gerät noch nicht bestätigt.';

  @override
  String get chat_type => 'Typ';

  @override
  String get chat_path => 'Pfad';

  @override
  String get chat_viewPathOnMap => 'Pfad auf der Karte anzeigen';

  @override
  String get chat_publicKey => 'Öffentlicher Schlüssel';

  @override
  String get chat_compressOutgoingMessages =>
      'Komprimieren ausgehender Nachrichten';

  @override
  String get chat_floodForced => 'Flood (erzwungen)';

  @override
  String get chat_directForced => 'Direkt (erzwungen)';

  @override
  String chat_hopsForced(int count) {
    return '$count Hops (erzwungen)';
  }

  @override
  String get chat_floodAuto => 'Flood (automatisch)';

  @override
  String get chat_direct => 'Direkt';

  @override
  String get chat_poiShared => 'Geteilter POI';

  @override
  String chat_unread(int count) {
    return 'Ungelesen: $count';
  }

  @override
  String get chat_markAsUnread => 'Als ungelesen markieren';

  @override
  String get chat_newMessages => 'Neue Nachrichten';

  @override
  String get chat_today => 'Heute';

  @override
  String get chat_yesterday => 'Gestern';

  @override
  String get chat_openLink => 'Link öffnen?';

  @override
  String get chat_openLinkConfirmation =>
      'Möchten Sie diesen Link in Ihrem Browser öffnen?';

  @override
  String get chat_open => 'Öffnen';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Link konnte nicht geöffnet werden: $url';
  }

  @override
  String get chat_invalidLink => 'Ungültiges Link-Format';

  @override
  String get map_title => 'Karte';

  @override
  String get map_searchHint => 'Nach Knotenname oder ID suchen';

  @override
  String get map_activity => 'Aktivität';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Kürzlich';

  @override
  String get map_stale => 'Veraltet';

  @override
  String get map_visible => 'Sichtbar';

  @override
  String get map_hidden => 'Versteckt';

  @override
  String get map_centerOnNode => 'Auf Knoten zentrieren';

  @override
  String get map_centerOnMe => 'Auf meinen Standort zentrieren';

  @override
  String get map_details => 'Details';

  @override
  String get map_noGps => 'Kein GPS';

  @override
  String get map_noResults => 'Keine passenden Knoten gefunden';

  @override
  String get map_lineOfSight => 'Sichtlinie';

  @override
  String get map_losScreenTitle => 'Sichtlinie';

  @override
  String get map_noNodesWithLocation => 'Keine Knoten mit Standortdaten';

  @override
  String get map_noNodesLocationHint =>
      'Keine Knoten mit einem aktuellen Standort. Erweitern Sie den Zeitfilter oder legen Sie Ihren eigenen Standort in den Einstellungen fest.';

  @override
  String get map_nodesNeedGps =>
      'Knoten müssen ihre GPS-Koordinaten teilen,\num auf der Karte zu erscheinen.';

  @override
  String map_nodesCount(int count) {
    return 'Knoten: $count';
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
  String get map_room => 'Raumserver';

  @override
  String get map_sensor => 'Sensor';

  @override
  String get map_pinDm => 'Pin (Kontakt)';

  @override
  String get map_pinPrivate => 'Pin (Privat)';

  @override
  String get map_pinPublic => 'Pin (Öffentlich)';

  @override
  String get map_lastSeen => 'Zuletzt gesehen';

  @override
  String get map_disconnectConfirm =>
      'Sind Sie sicher, dass Sie sich von diesem Gerät trennen möchten?';

  @override
  String get map_from => 'Von';

  @override
  String get map_source => 'Quelle';

  @override
  String get map_flags => 'Flags';

  @override
  String get map_type => 'Typ';

  @override
  String get map_path => 'Pfad';

  @override
  String get map_location => 'Standort';

  @override
  String get map_estLocation => 'Geschätzter Standort';

  @override
  String get map_publicKey => 'Öffentlicher Schlüssel';

  @override
  String get map_publicKeyPrefixHint => 'z. B. ab12';

  @override
  String get map_shareMarkerHere => 'Marker hier teilen';

  @override
  String get map_setAsMyLocation => 'Als meine aktuelle Position festlegen';

  @override
  String get map_pinLabel => 'Pin-Beschriftung';

  @override
  String get map_label => 'Beschriftung';

  @override
  String get map_labelUpdateHint =>
      'Wenn Sie denselben Namen verwenden wie zuvor, wird die Markierung bei MeshCore Open-Empfängern aktualisiert.';

  @override
  String get map_pointOfInterest => 'Punkt von Interesse';

  @override
  String get map_sendToContact => 'An Kontakt senden';

  @override
  String get map_sendToChannel => 'An Kanal senden';

  @override
  String get map_noChannelsAvailable => 'Keine Kanäle verfügbar';

  @override
  String get map_publicLocationShare => 'Öffentliche Standortfreigabe';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Sie sind dabei, einen Standort in $channelLabel zu teilen. Dieser Kanal ist öffentlich und jeder mit dem PSK kann ihn sehen.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Mit einem Gerät verbinden, um Marker zu teilen';

  @override
  String get map_filterNodes => 'Knoten filtern';

  @override
  String get map_nodeTypes => 'Knotentypen';

  @override
  String get map_chatNodes => 'Chat-Knoten';

  @override
  String get map_repeaters => 'Repeater';

  @override
  String get map_otherNodes => 'Andere Knoten';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Repeater-Schlüsselüberlappungen';

  @override
  String get map_keyPrefix => 'Schlüsselpräfix';

  @override
  String get map_filterByKeyPrefix => 'Nach Schlüsselpräfix filtern';

  @override
  String get map_publicKeyPrefix => 'Präfix des öffentlichen Schlüssels';

  @override
  String get map_markers => 'Marker';

  @override
  String get map_showSharedMarkers => 'Gemeinsam genutzte Marker anzeigen';

  @override
  String get map_showGuessedLocations => 'Vermutete Knotenstandorte anzeigen';

  @override
  String get map_clusterNodes => 'Nahegelegene Knoten gruppieren';

  @override
  String get map_groupChip => 'Gruppe';

  @override
  String get map_clusterNodesSubtitle =>
      'Beim Herauszoomen nahegelegene Knoten als einen nummerierten Kreis anzeigen';

  @override
  String get map_showDiscoveryContacts => 'Entdeckte Kontakte anzeigen';

  @override
  String get map_guessedLocation => 'Vermuteter Standort';

  @override
  String get map_lastSeenTime => 'Letzte Sichtung';

  @override
  String get map_sharedPin => 'Gemeinsamer Pin';

  @override
  String get map_sharedAt => 'Geteilt am';

  @override
  String get map_joinRoom => 'Raum beitreten';

  @override
  String get map_manageRepeater => 'Repeater verwalten';

  @override
  String get map_manageServer => 'Server verwalten';

  @override
  String get map_tapToAdd =>
      'Tippen Sie auf Knoten oder geben Sie hier einen Hash ein, um sie zum Pfad hinzuzufügen.';

  @override
  String get map_runTrace => 'Pfadverfolgung starten';

  @override
  String get map_runTraceWithReturnPath =>
      'Auf dem gleichen Pfad zurückkehren.';

  @override
  String get map_removeLast => 'Letztes entfernen';

  @override
  String get map_pathTraceCancelled => 'Pfadverfolgung abgebrochen.';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'Die Route muss beim Ziel-Repeater enden.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Start';

  @override
  String get map_wardriveStop => 'Stopp';

  @override
  String get map_wardriveZeroHopDiscovery => 'Zero-Hop-Erkennung';

  @override
  String get map_wardriveDiscoverySent =>
      'Wardrive-Discovery-Anfrage gesendet.';

  @override
  String get map_wardriveUploadCancelled => 'Wardrive-Upload abgebrochen.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive-Discovery fehlgeschlagen: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Anfragen: $requests  Antworten: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Letzte Anfrage: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'Telefon-GPS: noch nicht aktualisiert';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'Telefon-GPS: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'Telefon-GPS: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Noch keine Discovery-Antworten.';

  @override
  String get map_wardriveDataTooltip => 'Wardrive-Daten';

  @override
  String get map_wardriveUploadData => 'Daten hochladen';

  @override
  String get map_wardriveManageUploadSites => 'Upload-Ziele verwalten';

  @override
  String get map_wardriveAutoUpload => 'Autoupload';

  @override
  String get map_wardriveReUpload => 'Erneut hochladen';

  @override
  String get map_wardriveScreenWakelock => 'Bildschirm-Wakelock';

  @override
  String get map_wardriveExport => 'Exportieren';

  @override
  String get map_wardriveImport => 'Importieren';

  @override
  String get map_wardriveAutoDiscovery => 'Auto-Discovery';

  @override
  String get map_wardriveSecondsSuffix => 's';

  @override
  String get map_wardriveSamplesNoNew => 'Keine neuen Messwerte zum Hochladen';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Gespeicherte Samples: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Auto-Discovery: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Sample speichern: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Abdeckungszellen: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Auflösung der Abdeckung';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Größe der Abdeckungsquadrate wählen (Größe = Seitenlänge des Blocks):';

  @override
  String get map_wardriveCoverageRegional => 'Regional';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 km (Präzision 4)';

  @override
  String get map_wardriveCoverageCity => 'Stadtebene';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 km (Präzision 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Stadtteil';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle =>
      '~1,2 km (Präzision 6)';

  @override
  String get map_wardriveCoverageStreet => 'Straßenebene';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 m (Präzision 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Gebäudeebene';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 m (Präzision 8)';

  @override
  String get map_wardriveAutoUploadEnabled => 'Autoupload aktiviert.';

  @override
  String get map_wardriveAutoUploadDisabled => 'Autoupload deaktiviert.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Keine Wardrive-Samples zum Hochladen.';

  @override
  String get map_wardriveUploadingSamples => 'Samples werden hochgeladen...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Upload zu $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Batch $current von $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Sende $sent von $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Ziel: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Warte auf Verbindung';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Verbindung hergestellt, Upload läuft';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Daten hochgeladen, Server verarbeitet';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Server hat Daten verarbeitet, Antwort $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'Upload-Timeout; für diese Site als gesendet markiert';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Serverfehler $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Upload-Fehler: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Wardrive-Upload fehlgeschlagen: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Upload abgeschlossen';

  @override
  String get map_wardriveUploadResults => 'Upload-Ergebnisse';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return '$count Samples hochgeladen';
  }

  @override
  String get map_wardriveSelectUploadSites => 'Sites zum Hochladen auswählen:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Keine Upload-Sites konfiguriert';

  @override
  String get map_wardriveAddSite => 'Site hinzufügen';

  @override
  String get map_wardriveUploadSitesUpdated => 'Upload-Sites aktualisiert.';

  @override
  String get map_wardriveAddUploadSite => 'Upload-Site hinzufügen';

  @override
  String get map_wardriveEditUploadSite => 'Upload-Site bearbeiten';

  @override
  String get map_wardriveNameLabel => 'Name';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Upload-Batchgröße';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Wert von $min bis $max verwenden';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess =>
      'Timeout als Erfolg behandeln';

  @override
  String get map_wardriveNameRequired => 'Name ist erforderlich';

  @override
  String get map_wardriveNameExists => 'Name existiert bereits';

  @override
  String get map_wardriveValidUrlRequired => 'Gültige URL erforderlich';

  @override
  String get map_wardriveDeleteSite => 'Site löschen';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Keine Wardrive-Samples zum Exportieren.';

  @override
  String get map_wardriveExportShareText => 'meshcore-open Wardrive-Samples';

  @override
  String get map_wardriveSamplesExported =>
      'Wardrive-Samples als JSON-Datei exportiert.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Wardrive-Export fehlgeschlagen: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Wardrive-Samples importieren';

  @override
  String get map_wardriveImportHint =>
      'Exportiertes Wardrive-JSON hier einfügen';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Keine neuen Wardrive-Samples importiert.';

  @override
  String map_wardriveSamplesImported(int count) {
    return '$count Wardrive-Samples importiert.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Wardrive-Import fehlgeschlagen: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear =>
      'Keine Wardrive-Samples zum Löschen.';

  @override
  String get map_wardriveClearSamplesTitle => 'Wardrive-Samples löschen?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Dadurch werden $count gespeicherte Samples von diesem Gerät gelöscht.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive-Samples gelöscht.';

  @override
  String get map_wardriveRepNoLocation => 'Repeater-Standort nicht verfügbar';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Bitte $seconds Sekunden warten, bevor die Suche erneut gestartet wird';
  }

  @override
  String get map_wardriveFollowMe => 'Meinem Standort folgen';

  @override
  String get map_wardriveDeleteBlock => 'Block löschen';

  @override
  String get map_wardriveInBackground => 'Im Hintergrund ausführen';

  @override
  String get map_wardriveContinuousGPS => 'Kontinuierliche GPS-Ortung';

  @override
  String get map_wardriveShowRepeaterCoverage =>
      'Wardrive-Abdeckungsblöcke anzeigen';

  @override
  String get map_wardriveHideRepeaterCoverage =>
      'Wardrive-Abdeckungsblöcke ausblenden';

  @override
  String get mapCache_title => 'Offline-Karten-Cache';

  @override
  String get mapCache_selectAreaFirst =>
      'Wählen Sie zuerst einen Bereich zum Zwischenspeichern aus.';

  @override
  String get mapCache_noTilesToDownload =>
      'Keine Kacheln für diese Region zum Herunterladen verfügbar.';

  @override
  String get mapCache_downloadTilesTitle => 'Kacheln herunterladen';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return '$count Kacheln für die Offline-Nutzung herunterladen?';
  }

  @override
  String get mapCache_downloadAction => 'Herunterladen';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count Kacheln zwischengespeichert';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded Kacheln zwischengespeichert ($failed fehlgeschlagen)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Offline-Cache leeren';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Alle zwischengespeicherten Kartenkacheln entfernen?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline-Cache gelöscht';

  @override
  String get mapCache_noAreaSelected => 'Kein Bereich ausgewählt';

  @override
  String get mapCache_cacheArea => 'Bereich zwischenspeichern';

  @override
  String get mapCache_useCurrentView => 'Aktuelle Ansicht verwenden';

  @override
  String get mapCache_zoomRange => 'Zoombereich';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Geschätzte Kacheln: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Heruntergeladen $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Kacheln herunterladen';

  @override
  String get mapCache_clearCacheButton => 'Cache leeren';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Fehlgeschlagene Downloads: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Zwischengespeicherte Kacheln';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Übersicht der zwischengespeicherten Kacheln';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Offline-Massendownloads sind für $source deaktiviert.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Offline-Massendownloads sind für $source in dieser App-Konfiguration deaktiviert.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Quelle: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Zwischengespeicherte Kacheln für die Quelle: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Im gewählten Bereich/Zoom zwischengespeichert: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Ungefähre Cache-Größe: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, S $south, O $east, W $west';
  }

  @override
  String get time_justNow => 'Gerade eben';

  @override
  String time_minutesAgo(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String time_hoursAgo(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String time_daysAgo(int days) {
    return 'vor $days Tagen';
  }

  @override
  String get time_hour => 'Stunde';

  @override
  String get time_hours => 'Stunden';

  @override
  String get time_day => 'Tag';

  @override
  String get time_days => 'Tage';

  @override
  String get time_week => 'Woche';

  @override
  String get time_weeks => 'Wochen';

  @override
  String get time_month => 'Monat';

  @override
  String get time_months => 'Monate';

  @override
  String get time_minutes => 'Minuten';

  @override
  String get time_allTime => 'Ganzer Zeitraum';

  @override
  String get dialog_disconnect => 'Trennen';

  @override
  String get dialog_disconnectConfirm =>
      'Sind Sie sicher, dass Sie sich von diesem Gerät trennen möchten?';

  @override
  String get login_repeaterLogin => 'Beim Repeater anmelden';

  @override
  String get login_roomLogin => 'Raum-Login';

  @override
  String get login_password => 'Passwort';

  @override
  String get login_enterPassword => 'Passwort eingeben';

  @override
  String get login_showPassword => 'Passwort anzeigen';

  @override
  String get login_hidePassword => 'Passwort ausblenden';

  @override
  String get login_savePassword => 'Passwort speichern';

  @override
  String get login_savePasswordSubtitle =>
      'Das Passwort wird auf diesem Gerät sicher gespeichert.';

  @override
  String get login_repeaterDescription =>
      'Das Admin-Passwort gibt Einstellungen und CLI frei. Ein Gast-Passwort (oder eine leere Eingabe) erlaubt nur die Statusanzeige.';

  @override
  String get login_roomDescription =>
      'Geben Sie das Raumkennwort für den Gast- oder Admin-Zugang ein.';

  @override
  String get login_advanced => 'Erweitert';

  @override
  String get login_routing => 'Routen';

  @override
  String get login_routingMode => 'Routenmodus';

  @override
  String get login_autoUseSavedPath =>
      'Automatisch (gespeicherten Pfad verwenden)';

  @override
  String get login_forceFloodMode => 'Flood-Modus erzwingen';

  @override
  String get login_managePaths => 'Pfadverwaltung';

  @override
  String get login_login => 'Anmelden';

  @override
  String login_attempt(int current, int max) {
    return 'Versuch $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Anmeldung fehlgeschlagen: $error';
  }

  @override
  String get login_failedMessage =>
      'Anmeldung fehlgeschlagen. Entweder ist das Passwort falsch oder der Repeater ist nicht erreichbar.';

  @override
  String get common_reload => 'Neu laden';

  @override
  String get common_clearSearch => 'Suche löschen';

  @override
  String get path_currentPathLabel => 'Aktueller Pfad';

  @override
  String get path_noRepeatersFound =>
      'Keine Repeater oder Raumserver gefunden.';

  @override
  String get repeater_management => 'Repeater-Verwaltung';

  @override
  String get room_management => 'Raum-Server-Verwaltung';

  @override
  String get repeater_guest => 'Repeater-Informationen';

  @override
  String get room_guest => 'Informationen zum Raumserver';

  @override
  String get repeater_managementTools => 'Verwaltungstools';

  @override
  String get repeater_guestTools => 'Gastwerkzeuge';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GAST';

  @override
  String get repeater_status => 'Status';

  @override
  String get repeater_statusSubtitle =>
      'Repeater-Status, Statistiken und Nachbarn anzeigen';

  @override
  String get repeater_telemetry => 'Telemetrie';

  @override
  String get repeater_telemetrySubtitle =>
      'Telemetriedaten und Systemstatistiken anzeigen';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Befehle an den Repeater senden';

  @override
  String get repeater_neighbors => 'Nachbarn';

  @override
  String get repeater_neighborsSubtitle => 'Zero-Hop-Nachbarn anzeigen.';

  @override
  String get repeater_settings => 'Einstellungen';

  @override
  String get repeater_settingsSubtitle => 'Repeater-Parameter konfigurieren';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Uhrzeit-Synchronisation nach dem Anmelden';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Automatisch \"clock sync\" nach erfolgreicher Anmeldung senden.';

  @override
  String get repeater_statusTitle => 'Repeater-Status';

  @override
  String get repeater_routingMode => 'Routing-Modus';

  @override
  String get repeater_refresh => 'Aktualisieren';

  @override
  String get repeater_statusRequestTimeout => 'Statusanfrage abgelaufen.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Fehler beim Laden des Status: $error';
  }

  @override
  String get repeater_systemInformation => 'Systeminformationen';

  @override
  String get repeater_battery => 'Akku';

  @override
  String get repeater_clockAtLogin => 'Uhr (bei Anmeldung)';

  @override
  String get repeater_uptime => 'Betriebszeit';

  @override
  String get repeater_queueLength => 'Warteschlangenlänge';

  @override
  String get repeater_debugFlags => 'Debug-Flags';

  @override
  String get repeater_radioStatistics => 'Funkstatistiken';

  @override
  String get repeater_lastRssi => 'Letzter RSSI';

  @override
  String get repeater_lastSnr => 'Letzter SNR';

  @override
  String get repeater_noiseFloor => 'Rauschpegel';

  @override
  String get repeater_txAirtime => 'TX-Sendezeit';

  @override
  String get repeater_rxAirtime => 'RX-Empfangszeit';

  @override
  String get repeater_chanUtil => 'Nutzung des Kanals';

  @override
  String get repeater_packetStatistics => 'Paketstatistiken';

  @override
  String get repeater_sent => 'Gesendet';

  @override
  String get repeater_received => 'Empfangen';

  @override
  String get repeater_duplicates => 'Duplikate';

  @override
  String get repeater_packetErrors => 'Paketfehler';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days Tage ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Gesamt: $total, Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Gesamt: $total, Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Direkt: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Gesamt: $total';
  }

  @override
  String get repeater_settingsTitle => 'Repeater-Einstellungen';

  @override
  String get repeater_basicSettings => 'Grundeinstellungen';

  @override
  String get repeater_repeaterName => 'Repeatername';

  @override
  String get repeater_repeaterNameHelper => 'Anzeigename für diesen Repeater';

  @override
  String get repeater_adminPassword => 'Admin-Passwort';

  @override
  String get repeater_adminPasswordHelper => 'Passwort für Vollzugriff';

  @override
  String get repeater_guestPassword => 'Gast-Passwort';

  @override
  String get repeater_guestPasswordHelper => 'Passwort für Lesezugriff';

  @override
  String get repeater_radioSettings => 'Funk-Einstellungen';

  @override
  String get repeater_frequencyMhz => 'Frequenz (MHz)';

  @override
  String get repeater_frequencyHelper => '300–2500 MHz';

  @override
  String get repeater_txPower => 'Sendeleistung';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Bandbreite';

  @override
  String get repeater_spreadingFactor => 'Spreading-Faktor';

  @override
  String get repeater_codingRate => 'Kodierungsrate';

  @override
  String get repeater_locationSettings => 'Standorteinstellungen';

  @override
  String get repeater_latitude => 'Breitengrad';

  @override
  String get repeater_latitudeHelper => 'Dezimalgrad (z.B. 37,7749)';

  @override
  String get repeater_longitude => 'Längengrad';

  @override
  String get repeater_longitudeHelper => 'Dezimalgrad (z.B. -122,4194)';

  @override
  String get repeater_features => 'Funktionen';

  @override
  String get repeater_packetForwarding => 'Paketweiterleitung';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Den Repeater aktivieren, um Pakete weiterzuleiten';

  @override
  String get repeater_guestAccess => 'Gastzugriff';

  @override
  String get repeater_guestAccessSubtitle => 'Nur-Lese-Gastzugriff erlauben';

  @override
  String get repeater_privacyMode => 'Privatsphärenmodus';

  @override
  String get repeater_privacyModeSubtitle =>
      'Name und Standort in Ankündigungen verbergen';

  @override
  String get repeater_advertisementSettings => 'Ankündigungseinstellungen';

  @override
  String get repeater_localAdvertInterval => 'Lokales Ankündigungsintervall';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get repeater_floodAdvertInterval => 'Flood-Ankündigungsintervall';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours Stunden';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Intervall für verschlüsselte Ankündigungen';

  @override
  String get repeater_dangerZone => 'Gefahrenzone';

  @override
  String get repeater_rebootRepeater => 'Repeater neu starten';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Repeater-Gerät neu starten';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Sind Sie sicher, dass Sie diesen Repeater neu starten möchten?';

  @override
  String get repeater_regenerateIdentityKey =>
      'Identitätsschlüssel neu erzeugen';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Neues öffentlich-privates Schlüsselpaar erzeugen';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Dies erzeugt eine neue Identität für den Repeater. Fortfahren?';

  @override
  String get repeater_eraseFileSystem => 'Dateisystem löschen';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Das Dateisystem des Repeaters formatieren';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'WARNUNG: Dies löscht alle Daten auf dem Repeater. Dies kann nicht rückgängig gemacht werden!';

  @override
  String get repeater_eraseSerialOnly =>
      'Löschen ist nur über die serielle Konsole verfügbar.';

  @override
  String repeater_commandSent(String command) {
    return 'Befehl gesendet: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Fehler beim Senden des Befehls: $error';
  }

  @override
  String get repeater_confirm => 'Bestätigen';

  @override
  String get repeater_settingsSaved => 'Einstellungen erfolgreich gespeichert';

  @override
  String get repeater_rxGain => 'Erhöhte RX-Verstärkung';

  @override
  String get repeater_rxGainHelper =>
      'Höhere Empfindlichkeit, höherer Stromverbrauch (nur SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Erhöhte RX-Verstärkung aktualisieren';

  @override
  String get repeater_multiAcks => 'Mehrfach-ACKs';

  @override
  String get repeater_multiAcksSubtitle =>
      'Nachrichten über mehrere Pfade bestätigen, um die Zustellung zu verbessern';

  @override
  String get repeater_refreshMultiAcks => 'Mehrfach-ACKs aktualisieren';

  @override
  String get repeater_networkHealth => 'Netzwerkzustand';

  @override
  String get repeater_loopDetect => 'Schleifenerkennung';

  @override
  String get repeater_loopDetectHelper =>
      'Flood-Pakete verwerfen, die wie Routing-Schleifen aussehen';

  @override
  String get repeater_loopDetectOff => 'Aus';

  @override
  String get repeater_loopDetectMinimal => 'Minimal';

  @override
  String get repeater_loopDetectModerate => 'Mäßig';

  @override
  String get repeater_loopDetectStrict => 'Streng';

  @override
  String get repeater_dutyCycle => 'Duty-Cycle';

  @override
  String get repeater_dutyCycleHelper =>
      'Höchster zulässiger Prozentsatz der Sendezeit';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Betreiberinformationen';

  @override
  String get repeater_ownerInfoHelper =>
      'Öffentliche Metadaten für diesen Repeater';

  @override
  String get repeater_refreshOwnerInfo =>
      'Betreiberinformationen aktualisieren';

  @override
  String get repeater_floodMax => 'Maximale Flood-Hops';

  @override
  String get repeater_floodMaxHelper =>
      'Maximale Anzahl von Hops, die ein Flood-Paket zurücklegen darf (0-64)';

  @override
  String get repeater_advancedSettings => 'Erweitert';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Feinabstimmung für erfahrene Betreiber';

  @override
  String get repeater_pathHashMode => 'Hash-Modus für Pfade';

  @override
  String get repeater_pathHashModeHelper =>
      'Größe der ID dieses Repeaters in den Pfaden seiner gesendeten Ankündigungen: 1 Byte (256 IDs, bis zu 64 Hops), 2 Bytes (65.000 IDs, bis zu 32 Hops), 3 Bytes (16 Millionen IDs, bis zu 21 Hops). Beeinflusst die Weiterleitung nicht: Repeater ab v1.14 leiten alle Größen weiter, ältere Firmware verwirft Pakete mit 2- oder 3-Byte-IDs.';

  @override
  String get repeater_keySettings => 'Identitätsschlüssel ändern';

  @override
  String get repeater_keySettingsSubtitle =>
      'Öffentliches/privates Schlüsselpaar ändern';

  @override
  String get repeater_prvKey => 'Privater Schlüssel';

  @override
  String get repeater_prvKeyHelper =>
      'Ein neuer privater Schlüssel, eine 128-stellige Hex-Zeichenfolge.';

  @override
  String get repeater_generatePrvKey => 'Zufälliges Schlüsselpaar erzeugen';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Suche nach Schlüsselpaar abbrechen';

  @override
  String get repeater_pubKey => 'Öffentlicher Schlüssel';

  @override
  String get repeater_pubKeyHelper =>
      'Dies ist der öffentliche Schlüssel zum erzeugten privaten Schlüssel. Er kann nicht direkt gesetzt werden.';

  @override
  String get repeater_pubKeyPrefix => 'Gewünschtes Präfix';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Suche nach einem öffentlichen Schlüssel, der mit diesen Hex-Zeichen beginnt. Erwartete Anzahl Versuche: $tries.';
  }

  @override
  String get repeater_txDelay => 'Flood-TX-Verzögerung';

  @override
  String get repeater_txDelayHelper =>
      'Abstand der Weiterleitung für Flood-Verkehr als Faktor der Paket-Sendezeit (0-2, Standard 0,5). Höher = weniger Kollisionen, aber langsamere Zustellung.';

  @override
  String get repeater_directTxDelay => 'Direkte TX-Verzögerung';

  @override
  String get repeater_directTxDelayHelper =>
      'Abstand der Weiterleitung für direkten (Nicht-Flood-)Verkehr als Faktor der Paket-Sendezeit (0-2, Standard 0,3).';

  @override
  String get repeater_intThresh => 'Interferenzschwelle';

  @override
  String get repeater_intThreshHelper =>
      'Schwelle für die Rauschboden-Kalibrierung des Radios; ignoriert Interferenzen oberhalb dieses Werts. 0 deaktiviert - nur erhöhen, wenn in einem verrauschten Band RX-Fehler auftreten.';

  @override
  String get repeater_agcResetInterval => 'AGC-Reset-Intervall';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Wie oft die automatische Verstärkungsregelung zurückgesetzt werden soll, um aus einem festgefahrenen Verstärkungszustand zu kommen. Sekunden, auf ein Vielfaches von 4 abgerundet. 0 deaktiviert periodische Resets.';

  @override
  String get repeater_actionsTitle => 'Aktionen';

  @override
  String get repeater_sendAdvert => 'Flood-Ankündigung senden';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Eine Flood-Ankündigung über das Netzwerk senden';

  @override
  String get repeater_sendAdvertZeroHop => 'Zero-Hop-Ankündigung senden';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Eine Ein-Hop-Ankündigung ohne Weiterleiter senden';

  @override
  String get repeater_clockSync => 'Uhr jetzt synchronisieren';

  @override
  String get repeater_clockSyncSubtitle =>
      'Die Zeit Ihres Telefons an den Repeater übertragen';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action erfolgreich';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action fehlgeschlagen: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Einstellungen gespeichert - starten Sie den Repeater neu, um sie anzuwenden';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Einige Einstellungen sind fehlgeschlagen: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Fehler beim Speichern der Einstellungen: $error';
  }

  @override
  String get repeater_refreshBasicSettings =>
      'Grundeinstellungen aktualisieren';

  @override
  String get repeater_refreshRadioSettings =>
      'Funk-Einstellungen aktualisieren';

  @override
  String get repeater_refreshTxPower => 'Sendeleistung aktualisieren';

  @override
  String get repeater_refreshPacketForwarding =>
      'Paketweiterleitung aktualisieren';

  @override
  String get repeater_refreshGuestAccess => 'Gastzugriff aktualisieren';

  @override
  String get repeater_refreshPrivacyMode => 'Privatsphärenmodus aktualisieren';

  @override
  String get repeater_refreshAll => 'Alle aktualisieren';

  @override
  String get repeater_settingsNotLoaded =>
      'Die Einstellungen wurden von diesem Repeater noch nicht geladen.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Einige Einstellungen konnten nicht geladen werden. Verwenden Sie die Aktualisieren-Schaltflächen, um es erneut zu versuchen.';

  @override
  String repeater_refreshed(String label) {
    return '$label aktualisiert';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Fehler beim Aktualisieren von $label';
  }

  @override
  String get repeater_cliTitle => 'Repeater-CLI';

  @override
  String get repeater_debugNextCommand => 'Nächsten Befehl debuggen';

  @override
  String get repeater_commandHelp => 'Befehls-Hilfe';

  @override
  String get repeater_clearHistory => 'Verlauf löschen';

  @override
  String get repeater_noCommandsSent => 'Noch keine Befehle gesendet';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Geben Sie unten einen Befehl ein oder verwenden Sie die Schnellbefehle';

  @override
  String get repeater_enterCommandHint => 'Befehl eingeben...';

  @override
  String get repeater_previousCommand => 'Vorheriger Befehl';

  @override
  String get repeater_nextCommand => 'Nächster Befehl';

  @override
  String get repeater_enterCommandFirst => 'Geben Sie zuerst einen Befehl ein';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI-Befehlsframe';

  @override
  String repeater_cliCommandError(String error) {
    return 'Fehler: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Name abrufen';

  @override
  String get repeater_cliQuickGetRadio => 'Funkdaten abrufen';

  @override
  String get repeater_cliQuickGetTx => 'TX abrufen';

  @override
  String get repeater_cliQuickNeighbors => 'Nachbarn';

  @override
  String get repeater_cliQuickVersion => 'Version';

  @override
  String get repeater_cliQuickAdvertise => 'Ankündigen';

  @override
  String get repeater_cliQuickClock => 'Uhr';

  @override
  String get repeater_cliQuickClockSync => 'Uhr synchronisieren';

  @override
  String get repeater_cliQuickDiscovery => 'Nachbarn entdecken';

  @override
  String get repeater_cliHelpAdvert => 'Sendet eine Ankündigung';

  @override
  String get repeater_cliHelpReboot =>
      'Startet das Gerät neu. (Beachten Sie, dass es möglicherweise zu einer \'Timeout\'-Situation kommt, was normal ist.)';

  @override
  String get repeater_cliHelpClock =>
      'Zeigt die aktuelle Uhrzeit laut Geräteuhr an.';

  @override
  String get repeater_cliHelpPassword =>
      'Legt ein neues Administrator-Passwort für das Gerät fest.';

  @override
  String get repeater_cliHelpVersion =>
      'Zeigt die Geräteversion und das Datum des Firmware-Builds an.';

  @override
  String get repeater_cliHelpClearStats =>
      'Setzt verschiedene Statistikzähler auf null zurück.';

  @override
  String get repeater_cliHelpSetAf => 'Legt den Sendezeitfaktor fest.';

  @override
  String get repeater_cliHelpSetTx =>
      'Legt die LoRa-Sendeleistung in dBm fest. (Neustart erforderlich, um die Änderungen anzuwenden)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Aktiviert oder deaktiviert die Repeater-Rolle für diesen Knoten.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Raumserver) Wenn \'on\', wird die Anmeldung mit einem leeren Passwort erlaubt, aber es kann nicht in den Raum gepostet werden. (nur Lesezugriff)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Legt die maximale Anzahl an Hops für eingehende Flood-Pakete fest (wenn >= max, wird das Paket nicht weitergeleitet)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Legt die Interferenzschwelle (in dB) fest. Der Standardwert ist 14. Auf 0 setzen, um die Erkennung von Kanalinterferenzen zu deaktivieren.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Legt das Intervall für das Zurücksetzen der automatischen Verstärkungsregelung fest. Auf 0 setzen, um die Funktion zu deaktivieren.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Aktiviert oder deaktiviert die Funktion \'Doppel-ACKs\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Legt das Timer-Intervall in Minuten fest, um ein lokales (Zero-Hop-)Ankündigungspaket zu senden. Auf 0 setzen, um die Funktion zu deaktivieren.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Legt das Timer-Intervall in Stunden für den Versand eines Flood-Ankündigungspakets fest. Auf 0 setzen, um es zu deaktivieren.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Legt das Gastpasswort fest oder aktualisiert es. (für Repeater können Gast-Logins die \"Get Stats\"-Anfrage senden)';

  @override
  String get repeater_cliHelpSetName => 'Legt den Anzeigenamen fest.';

  @override
  String get repeater_cliHelpSetLat =>
      'Legt den Breitengrad der Ankündigung fest. (Dezimalgrad)';

  @override
  String get repeater_cliHelpSetLon =>
      'Legt den Längengrad der Ankündigung fest. (Dezimalgrad)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Legt komplett neue Radio-Parameter fest und speichert diese als Präferenzen. Benötigt einen \"reboot\"-Befehl, um sie anzuwenden.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Legt die (experimentelle) Basis (muss > 1 sein, um zu wirken) für eine leichte Verzögerung empfangener Pakete fest, basierend auf Signalstärke/Bewertung. Auf 0 setzen, um die Funktion zu deaktivieren.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Legt einen Faktor fest, der mit der Sendezeit eines Flood-Mode-Pakets und mit einem zufälligen Slot-System multipliziert wird, um dessen Weiterleitung zu verzögern (um Kollisionen zu vermeiden).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Ähnlich wie txdelay, aber zum Anwenden einer zufälligen Verzögerung bei der Weiterleitung von Direktmodus-Paketen.';

  @override
  String get repeater_cliHelpSetBridgeEnabled =>
      'Brücke aktivieren/deaktivieren.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Setze Verzögerung vor erneuter Übertragung von Paketen.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Wählen Sie, ob die Brücke empfangene oder gesendete Pakete erneut übertragen soll.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Setze die serielle Link-Baudrate für RS232-Brücken.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Legt das Brückenpasswort für espnow-Brücken fest.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Legt einen benutzerdefinierten Faktor zur Anpassung der gemeldeten Batteriespannung fest (nur auf ausgewählten Boards unterstützt).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Legt vorübergehende Funkparameter für die angegebene Anzahl von Minuten fest und kehrt anschließend zu den ursprünglichen Funkparametern zurück (wird nicht in den Einstellungen gespeichert).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Ändert die ACL. Entfernt den passenden Eintrag (anhand des Pubkey-Präfixes), wenn \"permissions\" auf 0 steht. Fügt einen neuen Eintrag hinzu, wenn pubkey-hex die volle Länge hat und nicht bereits in der ACL vorhanden ist. Aktualisiert den Eintrag anhand des übereinstimmenden Pubkey-Präfixes. Berechtigungsbits variieren je nach Firmware-Rolle, aber die unteren 2 Bits sind: 0 (Gast), 1 (Nur Lesen), 2 (Lesen/Schreiben), 3 (Admin)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Ruft den Brückentyp ab: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Beginnt die Paketprotokollierung in das Dateisystem.';

  @override
  String get repeater_cliHelpLogStop =>
      'Stoppt das Paketprotokollieren in das Dateisystem.';

  @override
  String get repeater_cliHelpLogErase =>
      'Löscht die Paketprotokolle aus dem Dateisystem.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Zeigt eine Liste anderer Repeater-Knoten an, die über Zero-Hop-Ankündigung gehört wurden. Jede Zeile ist id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Entfernt das erste übereinstimmende Element (über Pubkey-Präfix (hex)) aus der Liste der Nachbarn.';

  @override
  String get repeater_cliHelpRegion =>
      '(nur seriell) Listet alle definierten Regionen und die aktuellen Flood-Berechtigungen auf.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'Hinweis: Dies ist ein spezieller Mehrbefehl-Aufruf. Jeder nachfolgende Befehl ist ein Regionsname (eingerückt mit Leerzeichen zur Angabe der übergeordneten Hierarchie, mit mindestens einem Leerzeichen). Beendet durch das Senden einer Leerzeile.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Sucht die Region mit dem gegebenen Namenspräfix (oder \"*\" für den globalen Scope) und antwortet mit \"-> region-name (parent-name) \'F\'\".';

  @override
  String get repeater_cliHelpRegionPut =>
      'Fügt eine Region-Definition mit dem angegebenen Namen hinzu oder aktualisiert diese.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Löscht eine Regiondefinition mit dem angegebenen Namen. (muss genau übereinstimmen und keine Kindregionen haben)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Legt die \'F\'lood-Berechtigung für die angegebene Region fest. (\'*\' für den globalen/Legacy-Bereich)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Entfernt die \"F\"lood-Berechtigung für die angegebene Region. (ANMERKUNG: in dieser Phase wird nicht empfohlen, dies auf dem globalen/legacy-Bereich zu verwenden!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Antwortet mit der aktuellen \'Home\'-Region. (Wird bisher nirgendwo angewendet, für zukünftige Zwecke reserviert)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Legt die \'Home\'-Region fest.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Speichert die Regionenliste/Karte in den Speicher.';

  @override
  String get repeater_cliHelpGps =>
      'Zeigt den GPS-Status an. Wenn GPS deaktiviert ist, antwortet es nur mit \"off\", wenn es eingeschaltet ist, antwortet es mit \"on\", Status, Fix und Satellitenanzahl.';

  @override
  String get repeater_cliHelpGpsOnOff =>
      'Schaltet die GPS-Stromversorgung ein/aus.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synchronisiert die Knotenzeit mit der GPS-Uhr.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Setze die Position des Knotens auf GPS-Koordinaten und speichere die Präferenzen.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Zeigt die Standort-Konfiguration der Ankündigungen des Knotens:\n- none: Standort nicht in Ankündigungen aufnehmen\n- share: GPS-Standort teilen (vom SensorManager)\n- prefs: in den Einstellungen gespeicherten Standort ankündigen';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Legt die Standort-Konfiguration der Ankündigungen fest.';

  @override
  String get repeater_commandsListTitle => 'Befehlsliste';

  @override
  String get repeater_commandsListNote =>
      'HINWEIS: Für die verschiedenen „set ...“-Befehle gibt es auch einen „get ...“-Befehl.';

  @override
  String get repeater_general => 'Allgemein';

  @override
  String get repeater_settingsCategory => 'Einstellungen';

  @override
  String get repeater_bridge => 'Brücke';

  @override
  String get repeater_logging => 'Protokollierung';

  @override
  String get repeater_neighborsRepeaterOnly => 'Nachbarn (nur Repeater)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Regionenverwaltung (nur Repeater)';

  @override
  String get repeater_regionNote =>
      'Region-Befehle wurden eingeführt, um Region-Definitionen und Berechtigungen zu verwalten.';

  @override
  String get repeater_gpsManagement => 'GPS-Verwaltung';

  @override
  String get repeater_gpsNote =>
      'Der Befehl gps wurde eingeführt, um standortbezogene Themen zu verwalten.';

  @override
  String get repeater_getCategory => 'Werte erhalten';

  @override
  String get repeater_powerMgmt => 'Energieverwaltung';

  @override
  String get repeater_sensors => 'Sensoren';

  @override
  String get repeater_cliHelpPowerOff =>
      'Schaltet das Gerät aus. (keine Antwort erwartet)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Setzt die Uhr auf einen bekannten Zeitpunkt zurück und startet das Gerät neu.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Sendet eine Zero-Hop-Ankündigung (nur an unmittelbare Nachbarn).';

  @override
  String get repeater_cliHelpStartOta =>
      'Startet ein Firmware-Update über Funk, das auf unterstützten Boards durchgeführt wird.';

  @override
  String get repeater_cliHelpTime =>
      'Stellt die Geräteuhr auf die angegebene Unix-Epoche in Sekunden ein. Die Uhr kann nicht zurückgestellt werden.';

  @override
  String get repeater_cliHelpBoard =>
      'Zeigt den Hersteller/die Hardware-Kennung an.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Sendet eine Anfrage zur Entdeckung von Nachbarn in der Nähe. (Nur bei Repeatern)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Zeigt an, ob der Energiesparmodus aktiviert oder deaktiviert ist.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Aktiviert oder deaktiviert den Energiesparmodus (falls unterstützt).';

  @override
  String get repeater_cliHelpErase =>
      '(Nur für serielle Schnittstellen) Formatiert das Dateisystem des Geräts. Löscht alle Einstellungen und Kontakte.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Legt den maximal zulässigen Sende-Duty-Cycle als Prozentsatz fest (1-100). Passt intern den Sendezeitfaktor an.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Ersetzt den privaten Schlüssel zur Geräteidentifizierung. Zum Übernehmen ist ein Neustart erforderlich. Generiert einen neuen öffentlichen Schlüssel.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Nur für SX126x) Schaltet die erhöhte RX-Verstärkung ein oder aus, um die Empfindlichkeit bei höherem Stromverbrauch zu verbessern.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Definiert den String mit den Kontaktinformationen des Eigentümers, der in den Ankündigungen enthalten ist. Verwenden Sie \'|\' für Zeilenumbrüche.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Legt den Pfad-Hash-Modus fest: wie viele Bytes des Hashs jedes Hops in den Pfad der Flood-Pakete eingehen, die dieser Knoten sendet. 0 = 1 Byte, 1 = 2 Bytes, 2 = 3 Bytes.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Legt die Empfindlichkeit der Schleifenerkennung fest: off, minimal, moderate oder strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Nur für die serielle Schnittstelle) Ermöglicht die schnelle Einstellung der Frequenz. Nach der Einstellung ist ein Neustart erforderlich. Für die vollständige Einstellung aller Radio-Parameter wird der Befehl \"set radio\" empfohlen.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Nur für ESPNow-Brücke) Legt den verwendeten WLAN-Kanal (1-14) für die Brücke fest.';

  @override
  String get repeater_cliHelpGetName =>
      'Zeigt den konfigurierten Knotennamen an.';

  @override
  String get repeater_cliHelpGetRole =>
      'Zeigt die Funktion der Firmware an (Repeater, Raumserver usw.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Zeigt den öffentlichen Schlüssel des Geräts an.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Nur für serielle Kommunikation) Zeigt den privaten Schlüssel des Geräts an. Behandeln Sie diesen als ein Geheimnis.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Zeigt an, ob die Weiterleitung von Paketen (als Repeater) aktiviert oder deaktiviert ist.';

  @override
  String get repeater_cliHelpGetTx =>
      'Zeigt die aktuelle Sendeleistung in dBm an.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Zeigt die konfigurierte Funkfrequenz in MHz an.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Zeigt alle Funkparameter an: Frequenz, Bandbreite, Spreading-Faktor, Codierungsrate.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Nur für SX126x) Zeigt den Zustand des verstärkten Empfangs (RX).';

  @override
  String get repeater_cliHelpGetAf => 'Zeigt den aktuellen Sendezeitfaktor an.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Zeigt den aktuell zulässigen Duty-Cycle als Prozentsatz an.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Zeigt die Schwelle für Kanalinterferenzen in dB an.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Zeigt das Intervall für die Rücksetzung des AGC in Sekunden an.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Zeigt an, ob der Doppel-ACK-Modus aktiviert (1) oder deaktiviert (0) ist.';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Zeigt an, ob der schreibgeschützte Gastzugriff erlaubt ist.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Zeigt das lokale Ankündigungsintervall in Minuten an.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Zeigt das Flood-Ankündigungsintervall in Stunden an.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Zeigt das konfigurierte Gast-Passwort an.';

  @override
  String get repeater_cliHelpGetLat =>
      'Zeigt den konfigurierten Breitengrad an.';

  @override
  String get repeater_cliHelpGetLon =>
      'Zeigt den konfigurierten Längengrad an.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Zeigt den rxdelay-Basiswert an.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Zeigt den txdelay-Faktor im Flood-Modus an.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Zeigt den txdelay-Faktor im Direktmodus an.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Zeigt die maximale Anzahl von Hops für Flood-Pakete an.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Zeigt die Zeichenkette mit den Kontaktinformationen des Eigentümers an.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Zeigt den Pfad-Hash-Modus (0/1/2) an.';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Zeigt die Empfindlichkeit der Schleifenerkennung an.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Nur für serielle Kommunikation) Zeigt die Zugriffskontrolleinträge auf einem Repeater an.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Zeigt an, ob die Brücke aktiviert ist.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Zeigt die Verzögerung der Brücke in Millisekunden an.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Zeigt an, ob die Brücke RX- oder TX-Pakete protokolliert.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Nur für RS232-Verbindungen) Zeigt die Baudrate der Verbindung an.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Nur für ESPNow-Brücke) Zeigt den WLAN-Kanal der Brücke an.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Nur für ESPNow-Brücke) Zeigt das gemeinsam genutzte Geheimnis der Brücke.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Nur für NRF52) Zeigt die Version des Bootloaders an.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Zeigt den ADC-Multiplikator (Skalierung der Batteriespannung) an.';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Gibt an, ob das Board Energieverwaltung unterstützt.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Zeigt die aktuelle Stromquelle an: extern oder Batterie.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Zeigt die aktuellsten Gründe für einen Neustart und Herunterfahren an.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Zeigt die Batteriespannung beim Start in Millivolt (mV) an.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Liest eine benutzerdefinierte Sensoreinstellung anhand ihres Schlüssels.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Schreibt eine benutzerdefinierte Sensoreinstellung.';

  @override
  String get repeater_cliHelpSensorList =>
      'Listet alle benutzerdefinierten Sensoreinstellungen seitenweise auf, optional ab einem Startindex.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Zeigt den aktuellen Standard-Region-Bereich an.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Definiert den Standard-Regionenbereich. Verwenden Sie \"<null>\", um diesen zu löschen.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Nennt die Regionen, die Flood-Verkehr zulassen.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Nennt die Regionen, die Flood-Verkehr verbieten.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Nur für serielle Verbindungen) Zeigt Statistiken auf Paketebene.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Nur seriell) Zeigt Radiostatistiken an.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Nur für serielle Schnittstellen) Zeigt grundlegende Firmware-Statistiken.';

  @override
  String get telemetry_receivedData => 'Empfangene Telemetriedaten';

  @override
  String get telemetry_requestTimeout =>
      'Telemetrie-Anfrage hat zu lange gedauert.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Fehler beim Laden der Telemetrie: $error';
  }

  @override
  String get telemetry_noData => 'Keine Telemetriedaten verfügbar.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Akku';

  @override
  String get telemetry_voltageLabel => 'Spannung';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU-Temperatur';

  @override
  String get telemetry_temperatureLabel => 'Temperatur';

  @override
  String get telemetry_currentLabel => 'Stromstärke';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / ${volts}V';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '$volts Volt';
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
  String get telemetry_digitalInputLabel => 'Digitaleingang';

  @override
  String get telemetry_digitalOutputLabel => 'Digitalausgang';

  @override
  String get telemetry_analogInputLabel => 'Analogeingang';

  @override
  String get telemetry_analogOutputLabel => 'Analogausgang';

  @override
  String get telemetry_genericLabel => 'Allgemeiner Sensor';

  @override
  String get telemetry_luminosityLabel => 'Helligkeit';

  @override
  String get telemetry_presenceLabel => 'Anwesenheit';

  @override
  String get telemetry_humidityLabel => 'Luftfeuchtigkeit';

  @override
  String get telemetry_accelerometerLabel => 'Beschleunigungsmesser';

  @override
  String get telemetry_pressureLabel => 'Druck';

  @override
  String get telemetry_altitudeLabel => 'Höhe';

  @override
  String get telemetry_frequencyLabel => 'Frequenz';

  @override
  String get telemetry_percentageLabel => 'Prozentsatz';

  @override
  String get telemetry_concentrationLabel => 'Konzentration';

  @override
  String get telemetry_powerLabel => 'Leistung';

  @override
  String get telemetry_calculatedPowerLabel => 'Berechnete Leistung (U × I)';

  @override
  String get telemetry_distanceLabel => 'Entfernung';

  @override
  String get telemetry_energyLabel => 'Energie';

  @override
  String get telemetry_directionLabel => 'Richtung';

  @override
  String get telemetry_timeLabel => 'Zeit';

  @override
  String get telemetry_gyrometerLabel => 'Gyroskop';

  @override
  String get telemetry_colourLabel => 'Farbe';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Schalter';

  @override
  String get telemetry_polylineLabel => 'Polylinie';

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
  String get telemetry_autoFetchQuantity => 'Anzahl der Anfragen';

  @override
  String get telemetry_error => 'Daten konnten nicht abgerufen werden';

  @override
  String get neighbors_receivedData => 'Empfangene Nachbarsdaten';

  @override
  String get neighbors_requestTimedOut =>
      'Anfrage durch Timeout fehlgeschlagen.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Fehler beim Laden der Nachbarn: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Nachbarn des Repeaters';

  @override
  String get neighbors_noData => 'Keine Nachbarsdaten verfügbar.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Unbekannt $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Gehört vor: $time';
  }

  @override
  String get channelPath_title => 'Paketpfad';

  @override
  String get channelPath_viewMap => 'Karte anzeigen';

  @override
  String get channelPath_otherObservedPaths => 'Sonstige beobachtete Pfade';

  @override
  String get channelPath_repeaterHops => 'Repeater-Hops';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Erhöhtes Timeout für die Pfadverfolgung (10 s × Hops)';

  @override
  String get channelPath_noHopDetails =>
      'Für dieses Paket sind keine Hop-Details verfügbar.';

  @override
  String get channelPath_messageDetails => 'Nachrichtendetails';

  @override
  String get channelPath_senderLabel => 'Absender';

  @override
  String get channelPath_timeLabel => 'Empfangs-/Erstellungszeit';

  @override
  String get channelPath_repeatsLabel => 'Wiederholungen';

  @override
  String channelPath_pathLabel(int index) {
    return 'Pfad $index';
  }

  @override
  String get channelPath_observedLabel => 'Beobachtet';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Beobachteter Pfad $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Keine Standortdaten';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Unbekannt';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Direkt';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 von $total Hops';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed von $total Hops';
  }

  @override
  String get channelPath_mapTitle => 'Pfadkarte';

  @override
  String get channelPath_noRepeaterLocations =>
      'Für diesen Pfad stehen keine Repeater-Positionen zur Verfügung.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Pfad $index (Primär)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Pfad';

  @override
  String get channelPath_observedPathHeader => 'Beobachteter Pfad';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Keine Informationen zu dieser Paketroute verfügbar.';

  @override
  String get channelPath_unknownRepeater => 'Unbekannter Repeater';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Warten auf Übertragung per Funk, Sek.';

  @override
  String get community_title => 'Gemeinschaft';

  @override
  String get community_create => 'Erstelle Community';

  @override
  String get community_createDesc =>
      'Erstelle eine neue Community und teile sie über den QR-Code.';

  @override
  String get community_join => 'Beitreten';

  @override
  String get community_joinTitle => 'Tritt der Community bei';

  @override
  String community_joinConfirmation(String name) {
    return 'Möchten Sie sich der Community \"$name\" anschließen?';
  }

  @override
  String get community_scanQr => 'Scannen Sie den Community-QR-Code';

  @override
  String get community_scanInstructions =>
      'Richten Sie die Kamera auf einen Community-QR-Code.';

  @override
  String get community_showQr => 'Zeige QR-Code';

  @override
  String get community_publicChannel => 'Community Öffentlich';

  @override
  String get community_hashtagChannel => 'Community-Hashtag';

  @override
  String get community_name => 'Community-Name';

  @override
  String get community_enterName => 'Bitte Community-Name eingeben';

  @override
  String community_created(String name) {
    return 'Community \"$name\" wurde erstellt';
  }

  @override
  String community_joined(String name) {
    return 'Community \"$name\" beigetreten';
  }

  @override
  String get community_qrTitle => 'Teile Community';

  @override
  String community_qrInstructions(String name) {
    return 'Scannen Sie diesen QR-Code, um sich \"$name\" anzuschließen.';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Community-Hashtag-Kanäle können nur von Mitgliedern der Community betreten werden';

  @override
  String get community_invalidQrCode => 'Ungültiger Community-QR-Code';

  @override
  String get community_alreadyMember => 'Bereits Mitglied';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Sie sind bereits Mitglied von \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Füge einen öffentlichen Community-Kanal hinzu';

  @override
  String get community_addPublicChannelHint =>
      'Automatisch den öffentlichen Kanal für diese Community hinzufügen';

  @override
  String get community_noCommunities => 'Noch keiner Community beigetreten';

  @override
  String get community_scanOrCreate =>
      'Scannen Sie einen QR-Code oder erstellen Sie eine Community, um loszulegen.';

  @override
  String get community_manageCommunities => 'Verwalten von Communities';

  @override
  String get community_delete => 'Verlasse Community';

  @override
  String community_deleteConfirm(String name) {
    return '\"$name\" verlassen?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Dies löscht auch $count Kanal/Kanäle und deren Nachrichten.';
  }

  @override
  String community_deleted(String name) {
    return 'Community \"$name\" verlassen';
  }

  @override
  String get community_regenerateSecret => 'Neugenerierung des Schlüssels';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Den geheimen Schlüssel für \"$name\" neu generieren? Alle Mitglieder müssen den neuen QR-Code scannen, um die Kommunikation fortzusetzen.';
  }

  @override
  String get community_regenerate => 'Neu generieren';

  @override
  String community_secretRegenerated(String name) {
    return 'Schlüssel für \"$name\" neu generiert';
  }

  @override
  String get community_updateSecret => 'Aktualisieren Sie den Schlüssel';

  @override
  String community_secretUpdated(String name) {
    return 'Schlüssel für \"$name\" aktualisiert';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scannen Sie den neuen QR-Code, um das Geheimnis für \"$name\" zu aktualisieren.';
  }

  @override
  String get community_addHashtagChannel =>
      'Füge einen Community-Hashtag hinzu';

  @override
  String get community_addHashtagChannelDesc =>
      'Füge einen Hashtag-Kanal für diese Community hinzu';

  @override
  String get community_selectCommunity => 'Wählen Sie eine Community';

  @override
  String get community_regularHashtag => 'Regulärer Hashtag';

  @override
  String get community_regularHashtagDesc =>
      'Öffentlicher Hashtag (jeder kann teilnehmen)';

  @override
  String get community_communityHashtag => 'Community-Hashtag';

  @override
  String get community_communityHashtagDesc =>
      'Nur für Mitglieder der Community';

  @override
  String community_forCommunity(String name) {
    return 'Für $name';
  }

  @override
  String get listFilter_tooltip => 'Filtern und sortieren';

  @override
  String get listFilter_sortBy => 'Sortiere nach';

  @override
  String get listFilter_latestMessages => 'Letzte Nachrichten';

  @override
  String get listFilter_heardRecently => 'Kürzlich gehört';

  @override
  String get listFilter_az => 'Von A bis Z';

  @override
  String get listFilter_filters => 'Filter';

  @override
  String get listFilter_all => 'Alle';

  @override
  String get listFilter_favorites => 'Favoriten';

  @override
  String get listFilter_addToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get listFilter_removeFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get listFilter_removeFromWardrive => 'Im Wardrive ignorieren';

  @override
  String get listFilter_returnToWardrive => 'Zum Wardrive zurückholen';

  @override
  String get listFilter_users => 'Benutzer';

  @override
  String get listFilter_repeaters => 'Repeater';

  @override
  String get listFilter_roomServers => 'Raumserver';

  @override
  String get listFilter_unreadOnly => 'Nicht gelesen';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Neue Gruppe';

  @override
  String get pathTrace_you => 'Du';

  @override
  String get pathTrace_failed => 'Pfadverfolgung fehlgeschlagen.';

  @override
  String get pathTrace_notAvailable => 'Pfadverfolgung nicht verfügbar.';

  @override
  String get pathTrace_refreshTooltip => 'Pfadverfolgung aktualisieren.';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Hop bestätigt, Echo nicht direkt gehört';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Bei einem oder mehreren Hops fehlt der Standort!';

  @override
  String get pathTrace_clearTooltip => 'Pfad löschen';

  @override
  String get losSelectStartEnd =>
      'Wählen Sie Start- und Endknoten für LOS aus.';

  @override
  String losRunFailed(String error) {
    return 'Sichtlinienprüfung fehlgeschlagen: $error';
  }

  @override
  String get losClearAllPoints => 'Löschen Sie alle Punkte';

  @override
  String get losRunToViewElevationProfile =>
      'Führen Sie LOS aus, um das Höhenprofil anzuzeigen';

  @override
  String get losMenuTitle => 'LOS-Menü';

  @override
  String get losMenuSubtitle =>
      'Tippen Sie auf Knoten oder drücken Sie lange auf die Karte, um benutzerdefinierte Punkte zu setzen';

  @override
  String get losShowDisplayNodes => 'Anzeigeknoten anzeigen';

  @override
  String get losCustomPoints => 'Benutzerdefinierte Punkte';

  @override
  String losCustomPointLabel(int index) {
    return 'Benutzerdefiniert $index';
  }

  @override
  String get losPointA => 'Punkt A';

  @override
  String get losPointB => 'Punkt B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenne A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenne B: $value $unit';
  }

  @override
  String get losRun => 'Führen Sie LOS aus';

  @override
  String get losNoElevationData => 'Keine Höhendaten';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, freie Sichtlinie, Mindestabstand $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, blockiert durch $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: Überprüfen...';

  @override
  String get losStatusNoData => 'LOS: keine Daten';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'Sichtlinie: $clear/$total frei, $blocked blockiert, $unknown unbekannt';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Für einen oder mehrere Messpunkte sind keine Höhendaten verfügbar.';

  @override
  String get losErrorInvalidInput =>
      'Ungültige Punkte/Höhendaten für die LOS-Berechnung.';

  @override
  String get losRenameCustomPoint =>
      'Benennen Sie den benutzerdefinierten Punkt um';

  @override
  String get losPointName => 'Punktname';

  @override
  String get losShowPanelTooltip => 'LOS-Panel anzeigen';

  @override
  String get losHidePanelTooltip => 'LOS-Panel ausblenden';

  @override
  String get losElevationAttribution => 'Höhendaten: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Funkhorizont';

  @override
  String get losLegendLosBeam => 'Sichtlinie';

  @override
  String get losLegendTerrain => 'Gelände';

  @override
  String get losBlockedSpotsTitle => 'Blockierte Stellen';

  @override
  String get losBlockedSpotsHint =>
      'Klicken Sie auf einen blockierten Bereich, um ihn auf der Karte hervorzuheben.';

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
  String get losSelectedObstructionTitle => 'Ausgewähltes Hindernis';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Blockiert durch $obstruction $heightUnit, $distanceFromA von A und $distanceFromB von B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frequenz';

  @override
  String get losFrequencyInfoTooltip => 'Details zur Berechnung anzeigen';

  @override
  String get losFrequencyDialogTitle => 'Berechnung des Funkhorizonts';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Ausgehend von k=$baselineK bei $baselineFreq MHz passt die Berechnung den k-Faktor auf $kFactor für das aktuelle $frequencyMHz MHz-Band an, das die gekrümmte Funkhorizontobergrenze definiert.';
  }

  @override
  String get contacts_pathTrace => 'Pfadverfolgung';

  @override
  String get contacts_ping => 'Pingen';

  @override
  String get contacts_repeaterPathTrace => 'Pfadverfolgung zum Repeater';

  @override
  String get contacts_repeaterPing => 'Repeater pingen';

  @override
  String get contacts_roomPathTrace => 'Pfadverfolgung zum Raumserver';

  @override
  String get contacts_roomPing => 'Raumserver anpingen';

  @override
  String get contacts_chatTraceRoute => 'Pfadverfolgungsroute';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Route nach $name verfolgen';
  }

  @override
  String get contacts_clipboardEmpty => 'Die Zwischenablage ist leer.';

  @override
  String get contacts_invalidAdvertFormat => 'Ungültige Kontaktdaten';

  @override
  String get contacts_contactImported => 'Kontakt wurde importiert.';

  @override
  String get contacts_contactImportFailed =>
      'Kontakt konnte nicht importiert werden';

  @override
  String get discoveredContacts_export => 'Entdeckte Kontakte exportieren';

  @override
  String get discoveredContacts_import => 'Entdeckte Kontakte importieren';

  @override
  String discoveredContacts_exported(String path) {
    return 'Entdeckte Kontakte exportiert nach $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Export von entdeckten Kontakten fehlgeschlagen: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count entdeckte Kontakte importiert.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Keine Kontakte in Importdatei gefunden.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return '$imported entdeckte Kontakte importiert. $skipped bereits bekannte und $invalid unlesbare Einträge übersprungen.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Die Datei ist kein Export entdeckter Kontakte.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Die Importdatei ist zu groß (maximal $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Import von entdeckten Kontakten fehlgeschlagen: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero-Hop-Ankündigung';

  @override
  String get contacts_floodAdvert => 'Flood-Ankündigung';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Eigenen Link «meshcore://» kopieren';

  @override
  String get contacts_addContactFromClipboard =>
      'Kontakt per «meshcore://»-Link aus der Zwischenablage hinzufügen';

  @override
  String get contacts_scanQrCode => 'QR-Code scannen';

  @override
  String get contacts_scanQrInstructions =>
      'Richten Sie die Kamera auf einen QR-Code eines MeshCore-Kontakts';

  @override
  String get contacts_qrFromGallery => 'QR-Code aus der Galerie scannen';

  @override
  String get contacts_noQrCodeFound =>
      'Im ausgewählten Bild wurde kein QR-Code gefunden.';

  @override
  String get contacts_qrGalleryFailed =>
      'Die Galerie konnte nicht geöffnet werden.';

  @override
  String get contacts_ShareContact => 'Kontakt in die Zwischenablage kopieren';

  @override
  String get contacts_ShareContactZeroHop => 'Kontakt per Ankündigung teilen';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Kontakt per Ankündigung gesendet';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Kontakt konnte nicht gesendet werden.';

  @override
  String get contacts_contactAdvertCopied =>
      'Ankündigung in die Zwischenablage kopiert.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopieren der Ankündigung in die Zwischenablage fehlgeschlagen.';

  @override
  String get notification_activityTitle => 'MeshCore-Aktivität';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nachrichten',
      one: 'Nachricht',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kanalnachrichten',
      one: 'Kanalnachricht',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'neue Knoten',
      one: 'neuer Knoten',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Neuer $contactType entdeckt';
  }

  @override
  String get notification_receivedNewMessage => 'Neue Nachricht empfangen';

  @override
  String get notification_sharedLocation => 'Standort geteilt';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Standort geteilt: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Mit $emoji reagiert';
  }

  @override
  String get notification_sentGif => 'GIF gesendet';

  @override
  String get notification_sentImage => 'Bild gesendet';

  @override
  String get notification_actionReply => 'Antworten';

  @override
  String get notification_actionMarkRead => 'Als gelesen markieren';

  @override
  String get notification_actionMuteChannel => 'Kanal stummschalten';

  @override
  String get notification_replyHint => 'Nachricht';

  @override
  String get notification_you => 'Du';

  @override
  String get notification_replyFailedTitle => 'Antwort nicht gesendet';

  @override
  String get notification_replyNotConnected =>
      'Keine Verbindung zu einem Funkgerät. Stellen Sie die Verbindung in MeshCore Open wieder her und senden Sie Ihre Antwort erneut.';

  @override
  String get notification_replyTooLong =>
      'Ihre Antwort ist zu lang, um aus einer Benachrichtigung heraus gesendet zu werden. Senden Sie sie stattdessen aus MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Diese Unterhaltung ist auf dem verbundenen Funkgerät nicht mehr vorhanden.';

  @override
  String get notification_replySendFailed =>
      'Ihre Antwort wurde möglicherweise nicht gesendet. Prüfen Sie dies in MeshCore Open und versuchen Sie es erneut.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open wird nicht ausgeführt. Öffnen Sie die App und senden Sie Ihre Antwort erneut.';

  @override
  String get settings_gpxExportRepeaters =>
      'Repeater und Raumserver als GPX exportieren';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exportiert Repeater und Raumserver mit einem Standort in eine GPX-Datei.';

  @override
  String get settings_gpxExportContacts => 'Chat-Knoten als GPX exportieren';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Exportiert Chat-Knoten mit einem Standort in eine GPX-Datei.';

  @override
  String get settings_gpxExportAll => 'Alle Knoten als GPX exportieren';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Exportiert alle Knoten mit einem Standort in eine GPX-Datei.';

  @override
  String get settings_gpxExportSuccess => 'GPX-Datei erfolgreich exportiert.';

  @override
  String get settings_gpxExportNoContacts => 'Keine Kontakte zum Exportieren.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Nicht auf Ihrem Gerät/Betriebssystem unterstützt';

  @override
  String get settings_gpxExportError =>
      'Beim Export ist ein Fehler aufgetreten.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Repeater- und Raumserver-Standorte';

  @override
  String get settings_gpxExportChat => 'Standorte der Chat-Knoten';

  @override
  String get settings_gpxExportAllContacts => 'Alle Kontaktstandorte';

  @override
  String get settings_gpxExportShareText =>
      'GPX-Kartendaten aus meshcore-open exportiert';

  @override
  String get settings_gpxExportShareSubject =>
      'GPX-Kartendaten aus meshcore-open exportieren';

  @override
  String get snrIndicator_nearByRepeaters => 'In der Nähe befindliche Repeater';

  @override
  String get snrIndicator_lastSeen => 'Zuletzt gesehen';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Repeater, die Ihr Funkgerät direkt gehört hat, zuletzt gehört zuerst.';

  @override
  String get snrIndicator_unknownRepeater => 'Unbekannter Repeater';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Dieser Repeater ist noch nicht in deinen Kontakten. Name, Standort und Aktionen erscheinen, sobald dein Funkgerät seine Ankündigung empfängt.';

  @override
  String get contactsSettings_title => 'Kontakteinstellungen';

  @override
  String get contactsSettings_autoAddTitle => 'Automatische Erkennung';

  @override
  String get contactsSettings_otherTitle =>
      'Weitere Einstellungen zu Kontakten';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Automatische Hinzufügung von Benutzern';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Ermöglichen Sie dem Begleiter, automatisch entdeckte Benutzer hinzuzufügen';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Automatisch Repeater hinzufügen';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Ermöglichen Sie dem Begleiter, automatisch entdeckte Repeater hinzuzufügen.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Automatisch Raumserver hinzufügen';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Ermöglichen Sie dem Begleiter, entdeckte Raumserver automatisch hinzuzufügen';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Automatisch Sensoren hinzufügen';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Ermöglichen Sie dem Begleiter, automatisch entdeckte Sensoren hinzuzufügen';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Überschreiben des Ältesten';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Wenn die Kontaktliste voll ist, wird der älteste nicht favorisierte Kontakt ersetzt.';

  @override
  String get discoveredContacts_Title => 'Entdeckte Kontakte hinzufügen';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Liste entdeckter Kontakte kürzen';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Wenn aktiviert, wird die Liste der entdeckten Kontakte auf $limit Kontakte begrenzt.';
  }

  @override
  String get discoveredContacts_noMatching => 'Keine passenden Kontakte';

  @override
  String get discoveredContacts_searchHint => 'Entdeckte Kontakte suchen';

  @override
  String get discoveredContacts_contactAdded => 'Kontakt hinzugefügt';

  @override
  String get discoveredContacts_addContact => 'Kontakt hinzufügen';

  @override
  String get discoveredContacts_copyContact =>
      'Kontakt in die Zwischenablage kopieren';

  @override
  String get discoveredContacts_deleteContact => 'Kontakt löschen';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Alle entdeckten Kontakte löschen';

  @override
  String get discoveredContacts_discoverDevices => 'Geräte entdecken';

  @override
  String get discoveredContacts_requestName => 'Namen anfordern';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Der Name des Repeaters konnte nicht angefordert werden';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Geräte konnten nicht entdeckt werden: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Sind Sie sicher, dass Sie alle gefundenen Kontakte löschen möchten?';

  @override
  String get discoveredContacts_scan => 'Nach Knoten in der Nähe suchen';

  @override
  String get discoveredContacts_scanTitle => 'Knoten in der Nähe';

  @override
  String get discoveredContacts_scanExplanation =>
      'Fordert Knoten in direkter Funkreichweite auf, sich zu melden. Repeater und Sensoren antworten. Raumserver und Companions meist nicht.';

  @override
  String get discoveredContacts_scanning => 'Suche läuft…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Knoten gefunden',
      one: '1 Knoten gefunden',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Kein Knoten hat geantwortet. Repeater begrenzen, wie oft sie antworten. Versuchen Sie es in einer Minute erneut.';

  @override
  String get discoveredContacts_scanAgain => 'Erneut suchen';

  @override
  String get discoveredContacts_scanFailed =>
      'Die Suchanfrage konnte nicht gesendet werden.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signal $snr dB · sie haben uns mit $remoteSnr dB gehört';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Bereits in den Kontakten';

  @override
  String get discoveredContacts_scanNameLater =>
      'Name erscheint nach der nächsten Ankündigung';

  @override
  String get chat_sendCooldown =>
      'Bitte warten Sie einen Moment, bevor Sie erneut senden.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Zum ältesten, nicht gelesenen Eintrag springen';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Beim Öffnen eines Chats mit ungelesenen Nachrichten zur ersten ungelesenen Nachricht statt zur neuesten scrollen.';

  @override
  String get appSettings_languageHu => 'Ungarisch';

  @override
  String get appSettings_languageJa => 'Japanisch';

  @override
  String get appSettings_languageKo => 'Koreanisch';

  @override
  String get radioStats_tooltip => 'Daten zu Radio- und Mesh-Netzwerken';

  @override
  String get radioStats_screenTitle => 'Funkstatistik';

  @override
  String get radioStats_sectionSignal => 'Signal';

  @override
  String get radioStats_sectionAirtime => 'Sendezeit';

  @override
  String get radioStats_notConnected =>
      'Verbinden Sie ein Gerät, um Radiostatistiken anzuzeigen.';

  @override
  String get radioStats_firmwareTooOld =>
      'Für die Verwendung der Funkstatistiken ist die Firmware-Version 8 oder höher erforderlich.';

  @override
  String get radioStats_waiting => 'Warte auf Daten…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Rauschpegel: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Letzter RSSI-Wert: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Letzter SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Gesamt-TX-Zeit: $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Gesamt-RX-Zeit: $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Rauschpegel (dBm) basierend auf den letzten Messwerten.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Rauschpegel: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Funkstatistik wird abgerufen…';

  @override
  String get radioStats_settingsTile => 'Funkstatistik';

  @override
  String get radioStats_settingsSubtitle =>
      'Rauschpegel, RSSI, Signal-Rausch-Verhältnis (SNR) und Sendezeit';

  @override
  String get translation_title => 'Übersetzung';

  @override
  String get translation_enableTitle => 'Aktivieren Sie die Übersetzung';

  @override
  String get translation_enableSubtitle =>
      'Nachrichten empfangen und übersetzen sowie die Möglichkeit bieten, Nachrichten vor dem Versenden zu übersetzen.';

  @override
  String get translation_composerTitle => 'Übersetzen Sie vor dem Versenden';

  @override
  String get translation_composerSubtitle =>
      'Steuert den Standardzustand des Übersetzungssymbols im Eingabefeld.';

  @override
  String get translation_autoIncomingTitle =>
      'Nachrichten automatisch übersetzen';

  @override
  String get translation_autoIncomingSubtitle =>
      'Übersetzt Nachrichten für Benachrichtigungen sowie für Chats oder Kanäle automatisch.';

  @override
  String get translation_translateMessage => 'Nachricht übersetzen';

  @override
  String get translation_targetLanguage => 'Zielsprache';

  @override
  String get translation_useAppLanguage => 'Verwenden Sie die App-Sprache';

  @override
  String get translation_downloadedModelLabel => 'Heruntergeladenes Modell';

  @override
  String get translation_presetModelLabel =>
      'Vordefiniertes Hugging-Face-Modell';

  @override
  String get translation_manualUrlLabel => 'Manuelle Modell-URL';

  @override
  String get translation_downloadModel => 'Modell herunterladen';

  @override
  String get translation_downloading => 'Herunterladen...';

  @override
  String get translation_working => 'Arbeiten...';

  @override
  String get translation_stop => 'Stopp';

  @override
  String get translation_mergingChunks =>
      'Zusammenführen der heruntergeladenen Teile in die finale Datei...';

  @override
  String get translation_downloadedModels => 'Heruntergeladene Modelle';

  @override
  String get translation_deleteModel => 'Modell löschen';

  @override
  String get translation_modelDownloaded =>
      'Übersetzungsmodell heruntergeladen.';

  @override
  String get translation_downloadStopped => 'Herunterladen abgebrochen.';

  @override
  String translation_downloadFailed(String error) {
    return 'Download fehlgeschlagen: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Geben Sie zunächst die URL eines Modells ein.';

  @override
  String get scanner_linuxPairingShowPin => 'PIN anzeigen';

  @override
  String get scanner_linuxPairingHidePin => 'PIN ausblenden';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth-Paarungs-PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Geben Sie die PIN für $deviceName ein (leer lassen, falls keine).';
  }

  @override
  String get translation_messageTranslation => 'Nachricht übersetzen';

  @override
  String get translation_translateBeforeSending =>
      'Übersetzen Sie vor dem Versenden';

  @override
  String get translation_composerEnabledHint =>
      'Die Nachrichten werden vor dem Versenden übersetzt.';

  @override
  String get translation_composerDisabledHint =>
      'Nachrichten in der ursprünglichen, getippten Sprache senden.';

  @override
  String translation_translateTo(String language) {
    return 'Übersetzen Sie auf $language';
  }

  @override
  String get translation_translationOptions => 'Übersetzungsmöglichkeiten';

  @override
  String get translation_systemLanguage => 'Sprache des Systems';

  @override
  String get background_serviceTitle => 'MeshCore läuft';

  @override
  String get background_serviceText =>
      'Verbindung zum Knoten wird aufrechterhalten';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Übersetzungsmodell $name gelöscht';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Löschen fehlgeschlagen: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Kanal konnte nicht aktualisiert werden: $error';
  }

  @override
  String get channels_mcmpCompression => 'MCMP-Komprimierung';

  @override
  String get channels_mcmpCompressionDescription =>
      'Verwendet das mesh-compressor-Modell';

  @override
  String get channels_copyPath => 'Nachrichtenpfad kopieren';

  @override
  String get channels_copyPathExtended =>
      'Nachrichtenpfad kopieren (erweitert)';

  @override
  String get channels_copiedPath => 'Nachrichtenpfad kopiert';

  @override
  String get channels_copyPathFailed =>
      'Kopieren des Nachrichtenpfads fehlgeschlagen';

  @override
  String get settings_copyMsgPathTitle =>
      'Kopieren des Nachrichtenpfads konfigurieren';

  @override
  String get settings_copyMsgPathDscr =>
      'Vorlage für die Pfadinformationen einer Kanalnachricht bearbeiten';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Vorlage bearbeiten';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Verfügbare Platzhalter:\n%hopInd% - Hop-Index\n%hopKey% - Hop-Präfix\n%hopName% - Hop-Name\n%collisionMarker% - Markierung für Repeater-Kollision\n%div% - Trennzeichen (beim letzten Hop entfällt es)\n%hops% - Anzahl der Hops\n\\n - Zeilenumbruch';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Endgültige Nachricht';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Platzhalter:\n%senderName% - sichtbarer Absendername\n%path% - fertig zusammengesetzter Pfad\n%hops% - Anzahl der Hops\n\\n - Zeilenumbruch';

  @override
  String get settings_channelsSendAsBinary =>
      'Erweiterte Daten binär senden (Kanäle)';

  @override
  String get settings_dmSendAsBinary =>
      'Erweiterte Daten binär senden (Direktnachrichten)';

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Repeater';

  @override
  String get contact_typeRoom => 'Raumserver';

  @override
  String get contact_typeSensor => 'Sensor';

  @override
  String get contact_typeUnknown => 'Unbekannt';

  @override
  String get map_zoomIn => 'Vergrößern';

  @override
  String get map_zoomOut => 'Verkleinern';

  @override
  String get map_centerMap => 'Karte zentrieren';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth benötigt einen Chromium-Browser.';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS bestätigt';

  @override
  String get pathTrace_legendInferred => 'Abgeleitete Position';

  @override
  String get pathMap_viewSingle => 'Einzeln';

  @override
  String get pathMap_viewCombined => 'Kombiniert';

  @override
  String get pathMap_play => 'Abspielen';

  @override
  String get pathMap_pause => 'Pause';

  @override
  String get pathMap_replay => 'Erneut abspielen';

  @override
  String get pathMap_stepBack => 'Vorheriger Hop';

  @override
  String get pathMap_stepForward => 'Nächster Hop';

  @override
  String get pathMap_animationOn => 'Paketanimation anzeigen';

  @override
  String get pathMap_animationOff => 'Paketanimation ausblenden';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Hop $current von $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Beobachtete Pfade: $count';
  }

  @override
  String get pathMap_primary => 'Primär';

  @override
  String pathMap_alternate(int index) {
    return 'Alternative $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hops',
      one: '1 Hop',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Gemeinsamer Abschnitt';

  @override
  String get pathMap_legendEstimated => 'Geschätzter Abschnitt';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Verwendet von $count Pfaden';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Hops haben keinen Standort - der angezeigte Pfad ist unvollständig',
      one: '1 Hop hat keinen Standort - der angezeigte Pfad ist unvollständig',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Alle anzeigen';

  @override
  String get pathMap_hidePath => 'Pfad ausblenden';

  @override
  String get pathMap_showPath => 'Pfad anzeigen';

  @override
  String get pathMap_collapsePanel => 'Panel einklappen';

  @override
  String get pathMap_expandPanel => 'Panel ausklappen';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Keine Standortdaten';

  @override
  String get pathMap_followPacket => 'Ansicht auf Paket fixieren';

  @override
  String get pathMap_unfollowPacket => 'Fixierung aufheben';

  @override
  String get chat_canvas => 'MCOimg-Leinwand';

  @override
  String get chat_canvasV4Title => 'MCOimg v4 Vektor-Leinwand';

  @override
  String get chat_canvasV4SetupTitle => 'Neue Vektor-Leinwand';

  @override
  String get chat_canvasV4Grid => 'Koordinatengitter';

  @override
  String get chat_canvasV4GridDescription =>
      'Ein kleineres Gitter verringert die Nutzlast, ein größeres erhöht die Genauigkeit beim Platzieren der Figuren.';

  @override
  String get chat_canvasV4Background => 'Hintergrund';

  @override
  String get chat_canvasV4Transparent => 'Transparent';

  @override
  String get chat_canvasV4Fill => 'Füllung';

  @override
  String get chat_canvasV4Stroke => 'Kontur';

  @override
  String get chat_canvasV4StrokeWidth => 'Konturstärke';

  @override
  String get chat_canvasV4Closed => 'Figur schließen';

  @override
  String get chat_canvasV4HideFigure => 'Figur ausblenden';

  @override
  String get chat_canvasV4ShowFigure => 'Figur einblenden';

  @override
  String get chat_canvasV4MoveUp => 'Nach oben';

  @override
  String get chat_canvasV4MoveDown => 'Nach unten';

  @override
  String get chat_canvasV4Objects => 'Figuren';

  @override
  String get chat_canvasV4NoObjects =>
      'Auf der Leinwand sind noch keine Figuren';

  @override
  String get chat_canvasV4Calculate => 'Endbild berechnen';

  @override
  String get chat_canvasV4Redo => 'Wiederholen';

  @override
  String get chat_canvasV4CanvasSettings => 'Leinwandeinstellungen';

  @override
  String get chat_canvasV4InvalidSize => 'Von 1 bis 256';

  @override
  String get chat_canvasV4LoadReference => 'Vorlagebild laden';

  @override
  String get chat_canvasV4HideReference => 'Vorlagebild ausblenden';

  @override
  String get chat_canvasV4ShowReference => 'Vorlagebild einblenden';

  @override
  String get chat_canvasV4RemoveReference => 'Vorlagebild entfernen';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'Das Vorlagebild gehört nicht zur Nutzlast';

  @override
  String get chat_canvasV4PaletteFull =>
      'Das Dokument verwendet bereits 64 Farben';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Nutzlast: $bytes Bytes';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'Die Nutzlast überschreitet die verfügbare Größe um $bytes Bytes';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Stil anwenden';

  @override
  String get chat_canvasV4WaveHint =>
      'Anfang, Ende und Tiefe der Welle festlegen';

  @override
  String get chat_canvasV4ToolSelect => 'Auswählen und verschieben';

  @override
  String get chat_canvasV4ToolDot => 'Punkt';

  @override
  String get chat_canvasV4ToolPencil => 'Stift';

  @override
  String get chat_canvasV4ToolLine => 'Linie';

  @override
  String get chat_canvasV4ToolPolyline => 'Polylinie';

  @override
  String get chat_canvasV4PolylineHint =>
      'Setzen Sie die Konturpunkte. Tippen Sie auf den ersten Punkt oder wählen Sie, wie abgeschlossen wird.';

  @override
  String get chat_canvasV4FinishOpen => 'Offen abschließen';

  @override
  String get chat_canvasV4FinishClosed => 'Schließen';

  @override
  String get chat_canvasV4ToolRect => 'Rechteck';

  @override
  String get chat_canvasV4ToolEllipse => 'Ellipse';

  @override
  String get chat_canvasV4ToolCircle => 'Kreis';

  @override
  String get chat_canvasV4ToolWave => 'Welle';

  @override
  String get chat_canvasCrop => 'Zuschneiden/erweitern';

  @override
  String get chat_canvasResize => 'Skalieren';

  @override
  String get chat_canvasUnlockSize => 'Leinwandgröße entsperren';

  @override
  String get chat_canvasFormatVer => 'Codec-Version';

  @override
  String get chat_canvasPalette => 'Palette';

  @override
  String get chat_canvasPaletteShow => 'Palette anzeigen';

  @override
  String get chat_canvasPaletteMode => 'Palettenvorlage';

  @override
  String get chat_canvasPaletteDynamic => 'Dynamisch';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Basissatz für dynamische Palette';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Tatsächlich verwendete Farben';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Bitte beachten! Nutzen Sie die dynamische Palette mit Bedacht! Sie ist vor allem für Bilder mit Farbverläufen gedacht, um eine kleinere Palette zu erzeugen und Farben zu verwenden, die nicht zur selben Basispalette gehören. Zur Orientierung: eine kleinere Basispalette senkt die Kosten für die Codierung der verwendeten Farbtöne, und eine geringere Gesamtzahl an Farben senkt die Kosten pro Pixel auf der Leinwand.';

  @override
  String get chat_canvasPaletteAlpha => 'Transparenzfarbe';

  @override
  String get chat_canvasChangeSize => 'Leinwandgröße ändern';

  @override
  String get chat_canvasTrim => 'Leere Ränder entfernen';

  @override
  String get chat_canvasWidth => 'Breite';

  @override
  String get chat_canvasHeight => 'Höhe';

  @override
  String get chat_canvasGridShow => 'Raster anzeigen';

  @override
  String get chat_canvasRulerShow => 'Lineal anzeigen';

  @override
  String get chat_canvasGridColor => 'Rasterfarbe';

  @override
  String get chat_canvasSave => 'In Datei speichern';

  @override
  String get chat_canvasLoad => 'Aus Datei laden';

  @override
  String get chat_formatBold => 'Fett';

  @override
  String get chat_formatItalic => 'Kursiv';

  @override
  String get chat_formatUnderline => 'Unterstrichen';

  @override
  String get chat_formatStrikethrough => 'Durchgestrichen';

  @override
  String get chat_formatMono => 'Monospace';

  @override
  String get chat_formatColor => 'Textfarbe';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Senden fehlgeschlagen – die Nutzlast wurde um $count Bytes überschritten. Bitte reduzieren Sie die Anzahl der Details oder die Leinwandgröße.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Aktuelle Nutzlast: $payload';
  }

  @override
  String get chat_canvasActive => 'Leinwand anzeigen';

  @override
  String get chat_canvasShowLockBtn =>
      'Sperrschaltfläche der Leinwand anzeigen';

  @override
  String get chat_canvasSendToEdit => 'An Leinwand senden';

  @override
  String get chat_canvasSendToGallery => 'In Galerie speichern';

  @override
  String get chat_canvasGalleryShowPNG => 'Original anzeigen (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Als Bin anzeigen';

  @override
  String get chat_canvasGalleryRemove => 'Entfernen';

  @override
  String get chat_canvasGalleryRemoveConfirm =>
      'Bild aus der Galerie entfernen?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'MCOimg-Formatversion: $received, der aktuelle Codec unterstützt bis $current';
  }

  @override
  String get chat_canvasSaveBinary => 'In Binärdatei speichern';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Senden fehlgeschlagen – die Nutzlast wurde um $count Bytes überschritten. Bitte bearbeiten Sie das Bild und versuchen Sie es erneut.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Kompressionsstufe';

  @override
  String get chat_canvasCompressionLevelNormal => 'Normal';

  @override
  String get chat_canvasCompressionLevelHigh => 'Hoch';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Extrem';

  @override
  String get chat_showHops => 'Hops anzeigen';

  @override
  String get settings_modSettings => 'Modifikationseinstellungen';

  @override
  String get settings_modSettingsSubtitle =>
      'Dieser Bereich enthält Optionen, die im ursprünglichen meshcore_open fehlen';

  @override
  String get settings_modSettingsGeneral => 'Allgemein';

  @override
  String get settings_modSettingsVisual => 'Darstellung';

  @override
  String get settings_modSettingsMessaging => 'Nachrichten';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Version';

  @override
  String get settings_mcmp_useSign => 'Nachrichtensignierung';

  @override
  String get settings_mcmp_signed => 'Mit Signaturprüfung';

  @override
  String get settings_mcmp_noSign => 'Ohne Signatur';

  @override
  String get settings_mcmp_senderNameCollision =>
      'Absendername ist nicht eindeutig!';

  @override
  String get chat_mcmpSignatureValid => 'Signatur ist gültig';

  @override
  String get chat_mcmpSignatureInvalid => 'Ungültige Signatur!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'Signatur kann nicht geprüft werden — Absender ist nicht in den Kontakten';

  @override
  String get chat_mcmpSignatureTransport =>
      'Durch verschlüsselten Transport authentifiziert';

  @override
  String get chat_mcmpManualRecheckSign => 'Signatur manuell erneut prüfen';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Signaturprüfung';

  @override
  String get chat_mcmpSigningFailed => 'Signieren der Nachricht fehlgeschlagen';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3-Antwort auf';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP-Zeitstempel';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'MCMP-Zeitstempel weicht um $time Sekunden vom Paket-Zeitstempel ab';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'Der signierte MCMP-Zeitstempel weicht deutlich von der Empfangszeit ab, um $time Sekunden';
  }

  @override
  String get chat_timestampPacket => 'Paket-Zeitstempel';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: Badge mit Formatversion anzeigen';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: Badge mit Codierungsalgorithmus anzeigen';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: Bildgröße (Bytes) anzeigen';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: Auflösung anzeigen';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Originalbilder anstelle der LoRa-Versionen anzeigen';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Originalbilder im Chat skalieren';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Größenbegrenzung für Lottie-Ersetzungen';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Mit Nearest Neighbor skalieren';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Originalbilder im Chat scharf zeichnen';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Achtung! Deaktiviert die GIF-Animation!';

  @override
  String get settings_modSettingsHideChInd => 'Kanalindex ausblenden';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Absendernamen in der Kanalvorschau anzeigen';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Funkstatistik in der Kopfzeile ausblenden';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'SNR-Anzeige: bei allen Repeater-Antworten auslösen, nicht nur bei Ankündigungen';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Zitate in eingehenden Nachrichten als Erwähnungen anzeigen';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Vereinfachte Darstellung von Erwähnungen in Nachrichten';

  @override
  String get settings_modSettingsSharedMsgHistory =>
      'Gemeinsamer Nachrichtenverlauf';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Zusammenführen des Nachrichtenverlaufs von verschiedenen Geräten; der zusammengeführte Verlauf wird nur in der Anwendung gespeichert';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Deaktiviert';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Nur Kanäle';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Nur Kontakte';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Alle Chats';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Kompressionsrate anzeigen';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Absendername ebenfalls berücksichtigen';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Zoom-Leiste der Karte ausblenden';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Region der Nachricht anzeigen';

  @override
  String channels_messageRegion(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'unbekannt';

  @override
  String get channels_messageRegionNotMatchesWithKnown =>
      'keine Übereinstimmung';

  @override
  String get channels_messageRegionEmpty => 'nicht gesetzt';

  @override
  String get settings_defaultRegionScope => 'Standardregion des Knotens';

  @override
  String get settings_defaultRegionScopeChanged => 'Standardregion geändert';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'Ändern der Region fehlgeschlagen';

  @override
  String get settings_defaultRegionScopeEmpty => 'Derzeit nicht gesetzt';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Bitte warten, bis die Synchronisierung abgeschlossen ist';

  @override
  String get common_reset => 'Zurücksetzen';

  @override
  String get connection_autoconnect => 'Automatisch verbinden';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'Seit $time Sekunden keine Weiterleitungen gehört.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Nachrichten als nicht gesendet anzeigen, wenn innerhalb dieser Sekundenzahl keine Weiterleitungen gehört werden:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Achtung! Aufgrund eines Mechanismus in der Firmware des Knotens können Kanalnachrichten über ~133 Bytes physisch keine Selbstwiederholungen empfangen und werden immer als fehlgeschlagen markiert! Bitte verwenden Sie diese Option zusammen mit der Nutzlastbegrenzung in den App-Einstellungen!';

  @override
  String get settings_selfTelemetryShow => 'Sensoren anzeigen';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Kanäle nach ungelesenen Nachrichten sortieren';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'TCP-Verbindung im Hintergrund aufrechterhalten';

  @override
  String get settings_modSettingsDPIchange => 'DPI ändern';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Auf Symbole anwenden';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Einfarbige Absendernamen';

  @override
  String get chat_MCOimgOpenGallery => 'MCOimg-Galerie öffnen';

  @override
  String get chat_additionalActions => 'Chat-Aktionsmenü';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Allgemein';

  @override
  String get mcogallery_addPack => 'Paket hinzufügen';

  @override
  String get mcogallery_removePack => 'Paket entfernen';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Entfernen des Pakets «$name» bestätigen';
  }

  @override
  String get mcogallery_addGroup => 'Gruppe hinzufügen';

  @override
  String get mcogallery_removeGroup => 'Gruppe entfernen';

  @override
  String get mcogallery_showLora => 'LoRa-Variante anzeigen';

  @override
  String get mcogallery_showPacked => 'Verbesserte Variante anzeigen';

  @override
  String get chat_sendSelfContact => 'Eigenen Kontakt senden';

  @override
  String get chat_sendContact => 'Kontakt teilen';

  @override
  String get chat_addContact => 'Kontakt hinzufügen';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact =>
      'Kontakt existiert bereits, ersetzen?';

  @override
  String get contacts_addContactByPubkey =>
      'Kontakt per öffentlichem Schlüssel hinzufügen';

  @override
  String get contacts_addContactByPubkey_contactType => 'Kontakttyp';

  @override
  String get chat_contactIsYou => 'Das ist Ihr eigener Kontakt';

  @override
  String chat_contactType(String contacttype) {
    return 'Kontakttyp: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Knoten';

  @override
  String get chat_contactTypeRepeater => 'Repeater';

  @override
  String get chat_contactTypeRoom => 'Room-Server';

  @override
  String get chat_contactTypeSensor => 'Sensor';

  @override
  String get chat_myLocation => 'Meinen Standort teilen';

  @override
  String get chat_locationFromMap => 'Standort aus der Karte teilen';

  @override
  String get settings_modSettingsRoomServer => 'Room-Server und Kontakte';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Room-Server mit Nachrichtenverlauf gemeinsam mit Kanälen auf einem Bildschirm anzeigen';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Kontakte mit Nachrichtenverlauf gemeinsam mit Kanälen auf einem Bildschirm anzeigen';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Bestehende Drag-and-drop-Funktion beibehalten: die Reihenfolge der Kanäle ändert deren Reihenfolge auf dem Knoten, Kontakte und Server lassen sich nicht sortieren';

  @override
  String get settings_modSettingsMapAndLocation => 'Karte und Standort';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Beim Öffnen der Karte immer den Standort abfragen';

  @override
  String get settings_modSettingsExactQuote =>
      'Präzises Zitieren für normale Nachrichten verwenden';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Byte-Limit für den Zitatausschnitt';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'Standardlimit ist 30. Zusätzlich zum Limit kommen 5 Bytes hinzu, die das Zitat für Clients ohne Unterstützung dieser Funktion kennzeichnen';

  @override
  String get settings_appSettingsCustomChemistry => 'Benutzerdefiniert';

  @override
  String get map_clearDiscoveredContactsCache => 'Lokalen Knoten-Cache leeren';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Möchten Sie den Cache der entdeckten Kontakte wirklich leeren? Die Kontakte auf dem Knoten selbst sind davon nicht betroffen.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Repeater-Aktivität';

  @override
  String get app_connectionLostReconnect =>
      'Verbindung zum Knoten verloren; Verbindung wird wiederhergestellt...';

  @override
  String get app_connectionLostReconnected => 'Wieder mit dem Knoten verbunden';

  @override
  String get app_connectionLostBreaked =>
      'Verbindung zum Knoten wurde getrennt';

  @override
  String get contacts_batchOperations => 'Sammelaktionen';

  @override
  String get contacts_batchOperations_notSelected =>
      'Sie haben keine Kontakte zur Verarbeitung ausgewählt!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Ausgewählte Kontakte vom Knoten entfernen?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'Ausgewählte Kontakte wurden entfernt';

  @override
  String get contacts_batchOperations_removeFail =>
      'Entfernen der Kontakte fehlgeschlagen – bitte prüfen Sie die Kontakte erneut';

  @override
  String get contacts_batchOperations_commonSuccess => 'Vorgang erfolgreich';

  @override
  String get contacts_batchOperations_commonFail => 'Vorgang fehlgeschlagen';

  @override
  String get contacts_batchOperations_selectFiltered => 'Gefilterte auswählen';

  @override
  String get chat_searchMessages => 'Nachrichtensuche';

  @override
  String get chat_searchMessages_placeholder =>
      'Ab 3 Zeichen, Groß-/Kleinschreibung egal';

  @override
  String get chat_searchMessages_results => 'Suchergebnisse';

  @override
  String chat_searchMessages_results_found(int count) {
    return '$count Nachrichten gefunden';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Kanal $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Raumserver $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Unterhaltung mit $name';
  }

  @override
  String get app_offline => 'Offline';

  @override
  String get app_offline_unableToMessage =>
      'Im Offline-Modus können Sie keine Nachrichten senden oder andere Aktionen ausführen';

  @override
  String get app_offline_sharedMode => 'Zusammengeführter Verlauf';

  @override
  String get settings_infoHardware => 'Hardware';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0–4,35 V)';

  @override
  String get chat_sendImage => 'Bild senden';

  @override
  String get chat_imagePickFailed => 'Konnte dieses Bild nicht öffnen.';

  @override
  String get imageMessages_enableTitle => 'Bildnachrichten aktivieren';

  @override
  String get imageMessages_enableSubtitle =>
      'Bilder über das Netzwerk senden. Einmaliges Herunterladen eines Bildmodells erforderlich.';

  @override
  String get imageMessages_modelSectionTitle => 'Bildmodell';

  @override
  String get imageMessages_downloadModel => 'Herunterladen';

  @override
  String get imageMessages_cancelDownload => 'Abbrechen';

  @override
  String get imageMessages_removeModel => 'Modell entfernen';

  @override
  String get imageMessages_modelReady => 'Bereit';

  @override
  String get imageMessages_modelNotPublished =>
      'Noch nicht veröffentlicht – dieser Build kann es nicht herunterladen.';

  @override
  String get imageMessages_downloadFailed =>
      'Das Bildmodell konnte nicht heruntergeladen werden.';

  @override
  String get imageMessages_autoProcessTitle => 'Automatisch Bilder verarbeiten';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Jedes Bild sofort nach dem Eintreffen rekonstruieren. Belegt jedes Mal für etwa eine Sekunde rund 2 GB Arbeitsspeicher; ausgeschaltet lassen, um stattdessen per Tippen zu rekonstruieren.';

  @override
  String get imageSend_title => 'Bild senden';

  @override
  String get imageSend_cropNote =>
      'Auf 512 × 512 skaliert · Seitenverhältnis nicht erhalten';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Auf etwa $bytes Bytes komprimiert. Das Modell des Empfängers rekonstruiert das Bild, daher weichen Details ab.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'Was die Empfänger sehen';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Dieses Gerät kann die Rekonstruktion nicht in der Vorschau anzeigen.';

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
      'Das Bildmodell wurde noch nicht heruntergeladen. Laden Sie es in den Einstellungen herunter, um Bilder zu senden.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'Über Funk';

  @override
  String get imageSend_quality => 'Qualität';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Hoch';

  @override
  String get imageSend_packetsLabel => 'Pakete';

  @override
  String get imageSend_airtimeLabel => 'Sendezeit';

  @override
  String get imageSend_sizeLabel => 'Nutzlast';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pakete',
      one: 'Paket',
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
  String get imageSend_radioUnknownTitle => 'Radioeinstellungen unbekannt';

  @override
  String get imageSend_radioUnknownBody =>
      'Verbinden Sie das Gerät, damit die Sendezeit berechnet werden kann.';

  @override
  String get imageSend_longSendTitle => 'Lange Übertragung';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Dies belegt den Kanal für etwa $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood-Routing: Jeder Repeater im Bereich leitet jedes Paket weiter, wodurch der Kanal länger als dieser Zeitraum beschäftigt bleibt.';

  @override
  String get imageSend_parityTitle => 'Wiederherstellungspaket';

  @override
  String get imageSend_paritySubtitle =>
      'Ein zusätzliches Paket. Gruppen-Nachrichten werden nicht bestätigt, daher kann der Empfänger das Bild rekonstruieren, falls ein Paket verloren geht.';

  @override
  String get imageSend_send => 'Senden';

  @override
  String get imageSend_cancel => 'Abbrechen';

  @override
  String get imageSend_encodeFailed =>
      'Dieses Bild konnte nicht kodiert werden.';

  @override
  String get imageSend_codecDownloading =>
      'Das Bildmodell wird noch heruntergeladen.';

  @override
  String get imageSend_codecUnavailable =>
      'Bildversand ist auf diesem Gerät nicht verfügbar.';

  @override
  String get imageSend_codecDisabled =>
      'Bildnachrichten sind in den Einstellungen deaktiviert.';

  @override
  String get imageSend_deviceUnsupported =>
      'Dieses Radio kann keine Bildpakete senden. Verbinden Sie ein Gerät mit der Companion-Firmware-Version 1.15.0 oder neuer.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Bilder werden als Gruppendaten übertragen, daher können sie nur an einen Kanal gesendet werden – nicht per Direktnachricht.';

  @override
  String get imageSend_tooLarge =>
      'Dieses Bild wurde in mehr Pakete kodiert, als das Mesh-Format zulässt.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pakete',
      one: 'Paket',
    );
    return 'Bild gesendet als $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Das Bild konnte nicht gesendet werden: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Bildversand — Paket $sent von $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Knoten $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received von $total Paketen';
  }

  @override
  String get receivedImage_queued => 'Warten auf die Dekodierung';

  @override
  String get receivedImage_tapToDecode => 'Tippen Sie, um zu dekodieren';

  @override
  String get receivedImage_decoding => 'Rekonstruktion… ca. 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Bild unvollständig — $received von $total Paketen eingetroffen';
  }

  @override
  String get receivedImage_corrupt =>
      'Das Bild konnte nicht rekonstruiert werden.';

  @override
  String get receivedImage_decoderMissing =>
      'Bild empfangen — Bilddekodierung ist ausgeschaltet';

  @override
  String get receivedImage_evicted => 'Bild nicht mehr gespeichert';

  @override
  String get receivedImage_retry => 'Versuchen Sie es erneut';

  @override
  String get receivedImage_decodeAgain => 'Erneut dekodieren';

  @override
  String get receivedImage_openSettings => 'Einrichten';

  @override
  String get receivedImage_tapToProcess => 'Tippen Sie, um zu verarbeiten';

  @override
  String get receivedImage_save => 'Bild speichern';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'KI-rekonstruiert aus $bytes Bytes; feine Details werden erzeugt und nicht übertragen.';
  }

  @override
  String get receivedImage_packetInfo => 'Paketinfo';

  @override
  String get receivedImage_parityRecovered =>
      'Ein Paket wurde aus dem Wiederherstellungspaket rekonstruiert.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'In $ms ms rekonstruiert';
  }

  @override
  String get receivedImage_saveFailed =>
      'Das Bild konnte nicht gespeichert werden';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'Pakete',
      one: 'Paket',
    );
    return '$bytes Bytes · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds s';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes Min $seconds Sek';
  }

  @override
  String get map_copyCoordsFromMap => 'Koordinaten kopieren';

  @override
  String get map_coordsCopied => 'Koordinaten kopiert';

  @override
  String get appSettings_yandexApiKey => 'Yandex-Tiles-API-Schlüssel';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Nicht gesetzt – OpenStreetMap wird angezeigt';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Geben Sie Ihren eigenen Schlüssel aus dem Yandex-Entwicklerkonto ein. Der kostenlose Tiles-API-Tarif erlaubt bis zu 30 Anfragen pro Sekunde. Kartendaten © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Yandex-Signaturgeheimnis';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Nicht gesetzt – Anfragen gehen unsigniert raus';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Optional. Fügen Sie das Signaturgeheimnis ein, das mit Ihrem Schlüssel in der Yandex-Konsole verknüpft ist. Im optionalen Signaturmodus funktionieren auch unsignierte Anfragen.';

  @override
  String get appSettings_yandexTileScale => 'Yandex-Kachelauflösung';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Aktuell: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Höhere Werte fordern dieselbe Kachel in größerer Pixelgröße an – schärfer auf dichten Displays, aber mehr Datenverkehr und Cache-Bedarf.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Kartenkacheln von Yandex Maps. Nutzungsbedingungen: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Markierungen anzeigen von …';

  @override
  String get map_markerStyleTitle => 'Markierungsstil';

  @override
  String get map_markerStyleColor => 'Füllfarbe';

  @override
  String get map_markerStyleIcon => 'Symbol';

  @override
  String get map_removeMarkerForEveryone => 'Für alle entfernen';

  @override
  String get chat_poiRemoved => 'POI entfernt';

  @override
  String get chat_blockSender => 'Absender blockieren';

  @override
  String get chat_unblockSender => 'Absender entsperren';

  @override
  String get chat_senderBlocked => 'Absender blockiert';

  @override
  String get chat_blockedSenders => 'Blockierte Absender';

  @override
  String get chat_blockedSendersEmpty => 'Keine blockierten Absender';

  @override
  String get chat_blockedSendersAllChannels => 'Alle Kanäle';

  @override
  String get chat_blockSenderName => 'Absendername';

  @override
  String get chat_hideBlockedSenderMessages => 'Nachrichtenzeilen ausblenden';

  @override
  String get chat_showBlockedSenderMessages => 'Nachrichtenzeilen anzeigen';

  @override
  String get imageSend_previewShowAsReceived => 'So sehen es die Empfänger';

  @override
  String get imageSend_previewShowOriginal => 'Original anzeigen';

  @override
  String get imageSend_previewAsReceived =>
      'So wird das Bild bei den Empfängern aussehen';

  @override
  String get imageSend_previewDecodeFailed =>
      'Vorschau konnte nicht dekodiert werden';

  @override
  String get settings_modSettingsLastHopSignal =>
      'SNR/RSSI des letzten Hops in Kanälen anzeigen';

  @override
  String get repeater_cliClearNeighbors => 'Nachbarliste leeren';

  @override
  String get settings_backgroundPermissions =>
      'Hintergrundberechtigungen erneut anfordern';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Ausnahme von der Akkuoptimierung prüfen und erneut anfordern';

  @override
  String get settings_backgroundPermissionsGranted =>
      'Berechtigung ist bereits erteilt';

  @override
  String get chat_selectSendAction => 'Sendeaktion auswählen';

  @override
  String get chat_sendImageLora => 'Bild über MeshCore senden';

  @override
  String get reaction_report => 'Emoji-Reaktionen';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'Nachrichtenverlauf wurde nur teilweise übertragen';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Beim Übertragen konnten $histories Unterhaltungen und $messages einzelne Nachrichten nicht wiederhergestellt werden. Der übrige Verlauf blieb erhalten.';
  }

  @override
  String get messageHistoryMigrationManage => 'Speicher verwalten';

  @override
  String get settings_modSettingsMessageStorage => 'Nachrichtenspeicher';

  @override
  String get messageHistoryDatabaseTitle => 'Datenbankverwaltung';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Statistik, Wiederherstellung und Wartung des Nachrichtenverlaufs';

  @override
  String get messageHistoryDatabaseOverview => 'Zustand der Datenbank';

  @override
  String get messageHistoryDatabasePath => 'Pfad zur Datenbank';

  @override
  String get messageHistoryDatabaseFileSize => 'Dateigröße';

  @override
  String get messageHistoryDatabaseDirectCount => 'Direktnachrichten';

  @override
  String get messageHistoryDatabaseChannelCount => 'Kanalnachrichten';

  @override
  String get messageHistoryDatabaseReclaimable => 'Freigebbar';

  @override
  String get messageHistoryDatabaseQuarantine => 'Migrationsquarantäne';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Abgewiesene Einträge: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty =>
      'Keine abgewiesenen Einträge';

  @override
  String get messageHistoryDatabaseRetry =>
      'Wiederherstellung erneut versuchen';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Die Quarantäne mit dem aktuellen Parser erneut prüfen und wiederhergestellte Nachrichten in den Verlauf zurückgeben.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Wiederhergestellt: $restored, verbleibend: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Diagnose exportieren';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Einen Bericht ohne Nachrichtentexte und Kontaktschlüssel erstellen.';

  @override
  String get messageHistoryDatabaseRecovery =>
      'Wiederherstellungsdaten exportieren';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Eine Datei nur mit den abgewiesenen Einträgen erstellen. Sie kann private Unterhaltungen enthalten.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Export vertraulicher Daten';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'Die Wiederherstellungsdatei enthält den ursprünglichen Text der abgewiesenen Nachrichten und Kennungen der Unterhaltungen. Prüfe sie, bevor du sie jemandem weitergibst.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Quarantäne nach dem Export löschen?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'Die Wiederherstellungsdatei wurde gespeichert. Sollen die exportierten abgewiesenen Daten aus der Datenbank gelöscht werden?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Quarantäne löschen';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Abgewiesene Daten ohne Möglichkeit zur Wiederherstellung löschen.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Abgewiesene Daten löschen?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'Nach dem Löschen können Nachrichten aus der Quarantäne weder erneut wiederhergestellt noch exportiert werden.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Wartung';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Ungenutzten Speicher freigeben';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Ungenutzte SQLite-Seiten schrittweise an das Betriebssystem zurückgeben.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Für diese Datenbank ist zuerst ein vollständiges VACUUM nötig.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (Datenbank vollständig neu aufbauen)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Die Datenbankdatei vollständig neu aufbauen. Das kann dauern und zusätzlichen freien Speicher erfordern.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Datenbank vollständig neu aufbauen?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Schließe die Anwendung nicht, bis der Vorgang abgeschlossen ist. SQLite benötigt möglicherweise zusätzlichen Speicher in der Größe der aktuellen Datenbank.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Pfad kopieren';

  @override
  String get messageHistoryDatabasePathCopied => 'Pfad kopiert';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Datei gespeichert: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'Datei an das Teilen-Menü des Systems übergeben';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Gelöschte Einträge: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Vorgang abgeschlossen';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Vorgang fehlgeschlagen: $error';
  }

  @override
  String get settings_supportDevelopment => 'Entwicklung unterstützen';

  @override
  String get donate_intro =>
      'Danke fürs Vorbeischauen!\nWenn dir die Modifikation gefällt, kannst du ihre Entwicklung mit einer Spende unterstützen.';

  @override
  String get donate_tipLinkLabel => 'Link für Trinkgeld:';

  @override
  String get donate_upstreamAuthor =>
      'Der Autor des ursprünglichen meshcore_open — zjs81 — nimmt Spenden hier entgegen:';

  @override
  String get chat_canvasV4ToolText => 'Text';

  @override
  String get chat_canvasV4TextAlignLeft => 'Links';

  @override
  String get chat_canvasV4TextAlignCenter => 'Zentriert';

  @override
  String get chat_canvasV4TextAlignRight => 'Rechts';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Bereichsbreite: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Schriftgröße: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Normale Nachricht senden, wenn sie kleiner ist';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Wiederholungen langer Pakete wiederherstellen';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Eine vom BLE-Frame-Limit abgeschnittene RX-Log-Kopie der eigenen Kanalnachricht erkennen';

  @override
  String get chat_canvasV4TextSize => 'Textgröße';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Paket mit unbekanntem Subtyp empfangen ($namespace, Subtyp $subtype Version $version); möglicherweise muss die App aktualisiert werden';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Paket in einem Format empfangen, das diese App nicht lesen kann ($namespace); möglicherweise muss die App aktualisiert werden';
  }

  @override
  String get chat_showWithoutMarkdown => 'Ohne Markdown anzeigen';

  @override
  String get chat_showWithMarkdown => 'Mit Markdown anzeigen';

  @override
  String get channels_scanQrInstructions =>
      'Richten Sie die Kamera auf einen Kanal-QR-Code';

  @override
  String get channels_invalidQrCode => 'Das ist kein Kanal-QR-Code';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Kanal \"$name\" ist bereits hinzugefügt';
  }

  @override
  String get channels_shareQrHint =>
      'Scannen Sie den QR-Code, um den Kanal hinzuzufügen.';

  @override
  String get channels_shareSecretKey => 'Geheimer Schlüssel';

  @override
  String get channels_shareRegionScope => 'Region des Kanals';

  @override
  String get channels_shareKeyCopied => 'Geheimer Schlüssel kopiert';

  @override
  String get channels_shareLinkCopied => 'Link kopiert';

  @override
  String get channels_shareQrTapToCopy =>
      'Tippen Sie auf den QR-Code, um ihn als Bild zu kopieren.';

  @override
  String get channels_shareQrTapToShare =>
      'Tippen Sie auf den QR-Code, um ihn als Bild zu speichern oder zu teilen.';

  @override
  String get channels_shareQrImageCopied => 'QR-Code als Bild kopiert';

  @override
  String get channels_shareQrImageFailed =>
      'Das Bild mit dem QR-Code konnte nicht erstellt werden';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Kanal $name existiert bereits. Seine Eigenschaften aktualisieren?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Direktnachrichten empfangen, bevor die Route vollständig durchlaufen ist';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Achtung! Der private Schlüssel des Knotens wird in den Speicher der App exportiert, damit die App das Paket selbst entschlüsselt und nicht der Knoten.';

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
      'Schnelleren Empfang von Direktnachrichten aktivieren?\nDazu wird der private Schlüssel des Knotens in den Arbeitsspeicher der App ausgelesen.';

  @override
  String get channelPath_incompletePaths => 'Unvollständige Pfade';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Unvollständiger Pfad $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Umgekehrte Route kopieren';

  @override
  String get channelPath_invertedPathCopied => 'Umgekehrte Route kopiert';

  @override
  String get discoveredContacts_alreadyAdded =>
      'Knoten ist bereits in den Kontakten';

  @override
  String get chat_floodRegionNode => 'Knotenregion';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Knotenregion: $region';
  }

  @override
  String get chat_floodRegionNone => 'Keine Region';

  @override
  String get chat_stopSending => 'Senden stoppen';

  @override
  String get urlImage_enable => 'URL-Bilder anzeigen';

  @override
  String get urlImage_possible =>
      'Mögliches URL-Bild; in den Einstellungen aktivieren.';

  @override
  String get settings_radioSettingsNotApplied =>
      'Das Funkgerät hat diese Einstellungen nicht übernommen';

  @override
  String get settings_publicKeyCopied => 'Öffentlicher Schlüssel kopiert';

  @override
  String get channels_noFreeSlots => 'Alle Kanal-Slots sind belegt';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Ungültige Frequenz (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 bis 30 dBm';

  @override
  String get repeater_recvErrors => 'Empfangsfehler';

  @override
  String get room_postsStored => 'Beiträge';

  @override
  String get room_postsPushed => 'Gesendete Beiträge';

  @override
  String get repeater_cliRegionLoadActive =>
      'Regions-Ladevorgang: Sende pro Zeile einen Regionsnamen, eingerückt mit Leerzeichen unter der übergeordneten Region (F nach dem Namen anhängen, um Flood zu erlauben). Zeilen erhalten keine Antwort. Sende eine Leerzeile zum Abschließen, dann \"region save\", um das Ergebnis zu speichern.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Regionszeile, oder leer zum Abschließen';

  @override
  String get repeater_cliRegionLoadEnd => '(Ende des Regions-Ladevorgangs)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definiert in einem Befehl eine Kette von Regionen: Jeder Name wird unter dem vorherigen hinzugefügt; \"name,parent\" fügt den Namen hinzu und setzt dann unter der angegebenen übergeordneten Region fort. Antwortet mit der Regionsliste.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Legt die maximale Hop-Anzahl für die Weiterleitung von Flood-Paketen ohne Region-Scope fest (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Legt die maximale Hop-Anzahl für die Weiterleitung von Flood-Ankündigungen fest (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Zeigt die maximale Hop-Anzahl für Flood-Pakete ohne Region-Scope an.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Zeigt die maximale Hop-Anzahl für Flood-Ankündigungen an.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Schaltet den RX-Gain (LNA) des LoRa-Frontend-Moduls um. Boards ohne dieses Modul antworten mit \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Schaltet den TX-Gain (PA) des LoRa-Frontend-Moduls um. Boards ohne dieses Modul antworten mit \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Zeigt, ob der RX-Gain des LoRa-Frontend-Moduls aktiviert ist.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Zeigt, ob der TX-Gain des LoRa-Frontend-Moduls aktiviert ist.';

  @override
  String get repeater_bridgeNote =>
      'Nur verfügbar bei Firmware, die mit einer Bridge (RS232 oder ESP-NOW) gebaut wurde.';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Über 158 Byte: wird höchstens $count Mal gesendet';
  }

  @override
  String get contacts_notInNodeMemory => 'Nicht zum Knotenspeicher hinzugefügt';

  @override
  String get contacts_addToNodeTitle => 'Zum Knotenspeicher hinzufügen?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return '$contactName ist nur der App bekannt. Für Anmeldung, Anfragen, Teilen und Nachrichten muss der Kontakt im Knotenspeicher sein.';
  }

  @override
  String get contacts_addToNodeFailed =>
      'Konnte nicht zum Knotenspeicher hinzugefügt werden';

  @override
  String get contacts_addToNodeFull => 'Der Knotenspeicher ist voll';

  @override
  String get channels_shareCopyLink => 'Link kopieren';

  @override
  String get dataFolder_inUseTitle => 'Der Datenordner wird bereits verwendet';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Eine andere laufende Kopie der App verwendet diesen Datenordner:\n$path\n\nSchließen Sie diese Kopie und starten Sie die App erneut.';
  }

  @override
  String get dataFolder_unavailableTitle =>
      'Der Datenordner kann nicht verwendet werden';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'Die App speichert ihre Daten in diesem Ordner, kann ihn aber nicht anlegen oder nicht hineinschreiben:\n$path\n\nVerschieben Sie die App in einen Ordner mit Schreibrechten.';
  }

  @override
  String get dataFolder_missingPath =>
      'Der Parameter --data-dir nennt keinen Ordner. Er wird so geschrieben: --data-dir=<Pfad>.';

  @override
  String get dataFolder_otherFolderHint =>
      'Einer Kopie der App kann beim Start ein eigener Datenordner zugewiesen werden: --data-dir=<Pfad>. Ein relativer Pfad gilt ab dem Ordner der App.';

  @override
  String dataFolder_details(String error) {
    return 'Details: $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Daten einer früheren Installation gefunden';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Früher speicherte die App ihre Daten in den Systemordnern. Sie können in diesen Datenordner kopiert werden:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Kopieren aus:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Größe: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Größe: wird berechnet…';

  @override
  String get dataTransfer_offerCopiedBefore =>
      'Diese Daten wurden bereits kopiert:';

  @override
  String get dataTransfer_offerNote =>
      'Die ursprünglichen Ordner bleiben unverändert. Schließen Sie vor dem Kopieren andere laufende Kopien der App.';

  @override
  String get dataTransfer_copy => 'Kopieren';

  @override
  String get dataTransfer_startEmpty => 'Mit leeren Daten starten';

  @override
  String get dataTransfer_progressTitle => 'Daten werden kopiert';

  @override
  String dataTransfer_progress(String copied, String total) {
    return '$copied von $total kopiert';
  }

  @override
  String get dataTransfer_progressNote =>
      'Wird das Fenster geschlossen, bricht das Kopieren ab; beim nächsten Start wird es erneut angeboten.';

  @override
  String get dataTransfer_failedTitle =>
      'Die Daten konnten nicht kopiert werden';

  @override
  String get dataTransfer_failedBody =>
      'Die ursprünglichen Ordner wurden nicht verändert. Beim nächsten Start wird das Kopieren erneut angeboten; schließen Sie vorher andere Kopien der App.';

  @override
  String get dataCleanup_title => 'Alte Daten löschen?';

  @override
  String get dataCleanup_body =>
      'Bei einem früheren Start wurden die Daten in diesen Datenordner kopiert. Die Originale liegen noch in den Systemordnern und können gelöscht werden, wenn hier alles vorhanden ist:';

  @override
  String get dataCleanup_note =>
      'Anderen neuen Kopien der App werden diese Daten nicht mehr angeboten. Aus den gemeinsamen Ordnern für temporäre Dateien und Dokumente werden nur die hierher kopierten Dateien gelöscht.';

  @override
  String get dataCleanup_keep => 'Behalten';

  @override
  String get dataCleanup_progress => 'Alte Daten werden gelöscht…';

  @override
  String dataCleanup_partial(int count) {
    return 'Einige alte Ordner konnten nicht geleert werden ($count): Ihre Dateien werden möglicherweise von einer anderen laufenden Kopie der App gehalten. Beim nächsten Start wird erneut gefragt.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Auch für die letzte Nachricht des Autors verwenden';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Aus: Die Antwort auf die letzte Nachricht des Autors enthält nur eine Erwähnung. Ein: Korrekt behandelt wird auch der Fall, dass die letzte Nachricht bei Ihnen und bei den anderen nicht übereinstimmt und es verschiedene Nachrichten sind.';

  @override
  String get channelPath_deliveryConfirmedPath =>
      'Zustellung bestätigt über Pfad';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Für diese Nachricht ist noch keine Zustellbestätigung eingegangen, oder die Route konnte nicht ermittelt werden.';

  @override
  String get channelPath_deliveredDirectly =>
      'Direkt zugestellt, ohne Repeater';

  @override
  String get channelPath_incompletePathsNote =>
      'Pakete von Direktnachrichten enthalten nur die verbleibenden Hops, nicht die vollständige Route: Jeder Repeater entfernt sich der Reihe nach selbst aus dem verbleibenden Pfad.';

  @override
  String get discoveredContacts_previouslyHeard => 'früher gehörte Knoten';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'Für den Hintergrundmodus wird benötigt: $requirement. Tippen Sie erneut auf die Option, um zur nächsten Berechtigung zu gelangen.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'Der Hintergrundmodus ist aus, es fehlt noch: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications =>
      'die Berechtigung für Benachrichtigungen';

  @override
  String get map_wardriveRequirementLocationServices =>
      'eingeschaltete Standortdienste';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'Standortzugriff „Immer zulassen“';

  @override
  String get map_wardriveRequirementBattery =>
      'ausgeschaltete Akkuoptimierung für die App';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'erlaubte Hintergrundaktivität (nicht eingeschränkt in den Akkueinstellungen)';

  @override
  String get settings_modSettingsSenderNameScale => 'Größe der Absendernamen';

  @override
  String get reviewMode_dialogTitle => 'Prüfmodus aktivieren?';

  @override
  String get reviewMode_dialogBody =>
      'Der Prüfmodus verbindet sich mit einem simulierten Radio mit Beispielkontakten, Kanälen und Nachrichten. Es wird kein echtes Radio benötigt.';

  @override
  String get reviewMode_confirm => 'Aktivieren';

  @override
  String get reviewMode_cancel => 'Abbrechen';

  @override
  String get reviewMode_banner => 'Prüfmodus — simulierte Daten';

  @override
  String get reviewMode_sendTest => 'Testnachricht senden';

  @override
  String get reviewMode_testSent => 'Eine Testnachricht trifft in Kürze ein.';

  @override
  String get reviewMode_exit => 'Beenden';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Prüfmodus konnte nicht gestartet werden: $error';
  }

  @override
  String get channels_waitForSync =>
      'Kanäle werden noch vom Radio geladen. Versuchen Sie es erneut, wenn die Synchronisierung abgeschlossen ist.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Name ist zu lang (max. $maxBytes Bytes).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: Wert eingeben';
  }

  @override
  String get losMapDetailTooltip => 'Kartendetails';

  @override
  String get losUnitsTooltip => 'Einheiten';

  @override
  String get losDistance => 'Entfernung';

  @override
  String get losClearance => 'Freiraum';

  @override
  String get losBlockedBy => 'Blockiert durch';

  @override
  String get losObstruction => 'Hindernis';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance von A';
  }

  @override
  String get losWorstBadge => 'SCHLECHTESTES';

  @override
  String losBlockedAmount(Object amount) {
    return 'Blockiert $amount';
  }

  @override
  String get losFromA => 'Von A';

  @override
  String get losFromB => 'Von B';

  @override
  String get losElevation => 'Höhe';

  @override
  String get losCenterOnMap => 'Auf Karte zentrieren';

  @override
  String get losStatusClear => 'Frei';

  @override
  String get losStatusMarginal => 'Grenzwertig';

  @override
  String get losStatusBlocked => 'Blockiert';

  @override
  String get losStatusCheckingShort => 'Prüfung';

  @override
  String get losStatusNoResult => 'Kein Ergebnis';

  @override
  String get losSelectedPill => 'Ausgewählt';

  @override
  String get gif_tapToLoad => 'Zum Laden des GIFs tippen';

  @override
  String get gif_loadFailedRetry =>
      'GIF kann nicht geladen werden\nTippen, um es erneut zu versuchen';

  @override
  String get qr_cameraPermissionDenied =>
      'Kamerazugriff verweigert.\nBitte aktivieren Sie den Kamerazugriff in den Einstellungen.';

  @override
  String get qr_cameraUnsupported =>
      'Kamera wird auf diesem Gerät nicht unterstützt.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Kamera konnte nicht gestartet werden.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'Das Bildmodell konnte nicht heruntergeladen werden: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Ausblenden: bleibt ausgeblendet, bis du die Karte verlässt.';

  @override
  String get map_markerRemoveHint =>
      'Entfernen: bleibt ausgeblendet, bis du es über das Filtermenü wiederherstellst.';

  @override
  String get map_markerRemoved => 'Marker entfernt';

  @override
  String get map_restoreRemovedMarkers => 'Entfernte Marker wiederherstellen';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count entfernt';
  }

  @override
  String map_markersRestored(Object count) {
    return '$count Marker wiederhergestellt';
  }

  @override
  String get map_setLocationConfirmTitle => 'Als deinen Standort festlegen?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Dein Knoten wird diese Position bekannt geben:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Standort festlegen';

  @override
  String get map_locationSetSuccess => 'Knotenstandort aktualisiert';

  @override
  String get map_locationSetFailed =>
      'Das Gerät hat den neuen Standort nicht bestätigt. Versuche es erneut.';

  @override
  String map_poiClusterTitle(Object count) {
    return '$count Marker hier';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '$count geteilte Marker. Tippen, um sie aufzulisten.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Du und $count Marker';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Geteilter Marker: $label';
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
    return 'Download abgebrochen. $count Kacheln im Cache.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Bereich zu groß';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Dieser Bereich benötigt $count Kacheln, mehr als das Limit von $max. Wähle einen kleineren Bereich oder verringere den maximalen Zoom.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Dadurch werden alle Nachrichten dieser Unterhaltung von diesem Gerät gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get channels_clearChatConfirm =>
      'Dadurch werden alle Nachrichten dieses Kanals von diesem Gerät gelöscht, einschließlich empfangener Bilder. Das kann nicht rückgängig gemacht werden.';

  @override
  String get channels_timeNow => 'jetzt';

  @override
  String channels_timeMinutes(Object minutes) {
    return '$minutes Min.';
  }

  @override
  String channels_timeHours(Object hours) {
    return '$hours Std.';
  }

  @override
  String channels_timeDays(Object days) {
    return '$days T.';
  }

  @override
  String channels_indexChip(Object index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Unbekannt';

  @override
  String get pathMap_noSelfGpsFix => 'Lokaler Knoten hat keinen GPS-Fix';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Pfadverfolgung konnte nicht gesendet werden: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Für Höhendaten wird eine Internetverbindung benötigt';

  @override
  String get losResultStale => 'Veraltet: Antennenhöhe wurde geändert';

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
  String get telemetry_loading => 'Telemetrie wird geladen…';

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
      'Nicht mit einem Funkgerät verbunden. Verbinde dich und versuche es erneut.';

  @override
  String get settings_requiresConnection =>
      'Verbinde dich mit einem Funkgerät, um dies zu nutzen';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Ungültige Sendeleistung ($min bis $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved =>
      'Kontakteinstellungen gespeichert';

  @override
  String get settings_batteryToggleHint =>
      'Tippen, um zwischen Prozent und Spannung zu wechseln';

  @override
  String get settings_publicKeyCopyHint => 'Öffentlichen Schlüssel kopieren';

  @override
  String get settings_locationClearHelper =>
      'Lass beide Felder leer, um deinen Standort zu entfernen.';

  @override
  String get settings_locationCleared => 'Standort entfernt';

  @override
  String get settings_regionFetchDiscovering =>
      'Suche nach Repeatern in der Nähe…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Frage Repeater $current von $total ab…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Noch keine Repeater bekannt. Füge einen Repeater als Kontakt hinzu oder warte, bis einer sich ankündigt, und versuche es dann erneut.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Kein Repeater in der Nähe hat geantwortet. Gehe näher an einen Repeater heran und versuche es erneut.';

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
  String get appSettings_imageMessagesSection => 'Bildnachrichten';

  @override
  String get appSettings_showApiKey => 'API-Schlüssel anzeigen';

  @override
  String get appSettings_hideApiKey => 'API-Schlüssel verbergen';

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
  String get repeater_radioDisconnected => 'Funkgerät getrennt';

  @override
  String get repeater_radioDisconnectedHint =>
      'Verbinde dich erneut mit deinem Funkgerät, um Befehle zu senden, zu aktualisieren oder Änderungen zu speichern.';

  @override
  String get repeater_cliSend => 'Befehl senden';

  @override
  String get repeater_cliCopyTranscript => 'Protokoll kopieren';

  @override
  String get repeater_cliShareTranscript => 'Protokoll teilen';

  @override
  String get repeater_cliTranscriptCopied => 'Protokoll kopiert';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Befehlsverlauf löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get repeater_cliSearchCommands => 'Befehle suchen';

  @override
  String get repeater_cliNoMatchingCommands => 'Keine passenden Befehle';

  @override
  String get debugLog_clearConfirm =>
      'Alle Protokolleinträge löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get repeater_unsavedChangesTitle => 'Ungespeicherte Änderungen';

  @override
  String get repeater_unsavedChangesMessage =>
      'Es gibt Änderungen, die nicht im Repeater gespeichert wurden.';

  @override
  String get repeater_discardChanges => 'Verwerfen';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: Befehl gesendet. Der Repeater antwortet auf diesen Befehl nicht.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $value ist ungültig';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'Sendeleistung $value liegt außerhalb des Bereichs ($min bis $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'Der private Schlüssel muss genau $length Hex-Zeichen lang sein';
  }

  @override
  String get contacts_advertFailed => 'Advert konnte nicht gesendet werden';

  @override
  String get contacts_manageGroups => 'Gruppen verwalten';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Schlüsselpräfix $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Verbunden mit';

  @override
  String get usbChooseSerialPort => 'Serielle Schnittstelle wählen';

  @override
  String neighbors_durationSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String neighbors_durationMinutes(Object minutes, Object seconds) {
    return '$minutes Min. $seconds s';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String get channels_dataScopeQuestion =>
      'Die Daten des Kanals nur für diesen Knoten löschen oder im zusammengeführten Verlauf aller Knoten der App?';

  @override
  String get channels_dataScopeThisNode => 'Dieser Knoten';

  @override
  String get channels_dataScopeAllNodes => 'Alle Knoten';

  @override
  String get chat_historyLinkBanner =>
      'Für einen Kontakt mit diesem Namen, aber einem anderen Schlüssel gibt es einen Nachrichtenverlauf.';

  @override
  String get chat_historyLinkAttach => 'Übernehmen';

  @override
  String get chat_historyLinkTitle => 'Verlauf übernehmen?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'Für einen Kontakt namens „$name“ mit einem anderen Schlüssel ($key) wurde ein Verlauf gefunden. Übernehmen Sie ihn in diesen Chat nur, wenn Sie sicher sind, dass es dieselbe Person ist und kein Namensvetter. Die beiden Schlüssel werden dann in der App zu einem Kontakt.';
  }

  @override
  String get chat_historyLinked => 'Der Verlauf wurde übernommen.';

  @override
  String get scanner_getNodeTitle => 'Brauchst du einen neuen Node?';

  @override
  String get scanner_getNodeBody =>
      'Im Hosentaschenformat, mit MeshCore, Dualband-GPS, wasserdicht und 5 Tage Akkulaufzeit.';

  @override
  String get scanner_getNodeAction => 'Hier holen';

  @override
  String get scanner_getNodeDisclosure =>
      'Affiliate-Link: Jeder Kauf unterstützt MeshCore Open.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Netzwerkkarte';

  @override
  String get networkMap_uploadTitle => 'Teilen, was mein Funkgerät hört';

  @override
  String get networkMap_uploadExplanation =>
      'Wenn dies aktiviert und dein Funkgerät verbunden ist, sendet die App eine kurze Zusammenfassung der Pakete, die dein Funkgerät empfängt, an die MeshCore-Open-Netzwerkkarte, damit alle sehen können, welche Repeater es gibt und wie sie verbunden sind. Gesendet werden Typ, Route, Hops, Signalstärke und Größe jedes Pakets sowie Repeater-Namen und ungefähre Standorte aus deren eigenen Adverts. Nie gesendet werden Nachrichtentexte, wer mit wem spricht, Kanalnamen, deine Kontakte oder dein genauer Standort: Standorte werden auf etwa 2 km gerundet, und deine App erhält jeden Tag eine neue zufällige ID.';

  @override
  String get networkMap_whatWeCollect => 'Was wir erfassen';

  @override
  String get networkMap_promptTitle => 'Beim Aufbau der Netzwerkkarte helfen?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open kann teilen, was dein Funkgerät hört, und zwar mit der öffentlichen Netzwerkkarte unter map.meshcoreopen.org, damit alle sehen können, welche Repeater es gibt und wie sie verbunden sind.\n\nEs werden nie Nachrichtentexte, wer mit wem spricht, Kanalnamen, deine Kontakte oder dein genauer Standort gesendet. Standorte werden auf etwa 2 km gerundet.';

  @override
  String get networkMap_promptSettingsHint =>
      'Du kannst dies jederzeit unter Einstellungen → App-Einstellungen → Netzwerkkarte ändern.';

  @override
  String get networkMap_promptAccept => 'Teilen';

  @override
  String get networkMap_promptDecline => 'Nein danke';

  @override
  String get networkMap_statusOff => 'Aus. Es wird nichts gesendet.';

  @override
  String get networkMap_statusWaiting =>
      'An. Warte auf eine Funkgerät-Verbindung.';

  @override
  String get networkMap_statusNothingSent => 'An. Noch nichts gesendet.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Zuletzt gesendet $time. Heute $count Pakete.';
  }

  @override
  String get networkMap_sourceLocal => 'Lokal';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Beides';

  @override
  String get networkMap_sourceLocalHint =>
      'Von deinem Funkgerät gehörte Knoten';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repeater aus der Online-Netzwerkkarte';

  @override
  String get networkMap_sourceBothHint =>
      'Knoten deines Funkgeräts und die Online-Netzwerkkarte';

  @override
  String get networkMap_zoomInHint =>
      'Zoome hinein, um die Online-Netzwerkkarte zu sehen';

  @override
  String get networkMap_loadFailed =>
      'Online-Netzwerkkarte konnte nicht geladen werden';

  @override
  String get networkMap_inYourContacts => 'In deinen Kontakten';

  @override
  String get networkMap_status => 'Status';

  @override
  String get networkMap_statusActive => 'Aktiv in der letzten Stunde';

  @override
  String get networkMap_statusRecent => 'Am letzten Tag gehört';

  @override
  String get networkMap_statusStale => 'Zuletzt nicht gehört';

  @override
  String get networkMap_confirmed => 'Bestätigt';

  @override
  String get networkMap_singleSource => 'Einzelne Quelle, noch nicht bestätigt';

  @override
  String get networkMap_reports => 'Meldungen';

  @override
  String get networkMap_locationEstimated =>
      'Ungefährer Standort, geschätzt anhand der Empfänger';

  @override
  String get networkMap_locationAdvertised =>
      'Ungefährer Standort, aus dem eigenen Advert';

  @override
  String get networkMap_heardByRadio => 'Von deinem Funkgerät gehört';

  @override
  String get networkMap_inYourArea => 'In deiner Nähe';

  @override
  String get networkMap_farAway =>
      'Weit entfernt. Verwaltung ist nicht möglich.';

  @override
  String get networkMap_addToContacts => 'Zu Kontakten hinzufügen';

  @override
  String get networkMap_manage => 'Verwalten';

  @override
  String get networkMap_addedToContacts => 'Zu Kontakten hinzugefügt';

  @override
  String get networkMap_addFailed => 'Hinzufügen zu Kontakten fehlgeschlagen';

  @override
  String get networkMap_unnamed => 'Unbenannter Repeater';

  @override
  String get channelPath_sendAttemptsLabel => 'Sendeversuche';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Schalter für Kanal-Stummschaltung ausblenden';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Pause vor dem erneuten Senden: $seconds s';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Versuchen',
      one: '$count Versuch',
    );
    return 'In $_temp0 nicht im Mesh verbreitet.';
  }

  @override
  String get channels_senderNameLabel => 'Absender';

  @override
  String get channels_senderNameDefault => 'Standard';

  @override
  String get channels_senderNameTitle => 'Absendername';

  @override
  String get channels_senderNameBody =>
      'Sie können den Namen für diesen Kanal ändern.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max Bytes';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Ein Kanal mit MCMP-Signatur sendet unter dem Namen des Knotens.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Erfordert Firmware mit Versionscode 13 oder neuer.';

  @override
  String get channels_senderNamePrivateRegion =>
      'Der Schlüssel der Region liegt auf dem Repeater, daher kann der Name nicht geändert werden.';

  @override
  String get channels_senderNameResetBySign =>
      'Der für diesen Kanal festgelegte Absendername wird zurückgesetzt.';

  @override
  String get powerSaving_title => 'Energiesparen';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Fortschritt nur beim Senden auswerten';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Wertet Funkframes für den Fortschritt der Direktzustellung nicht aus, solange keine Sendungen verfolgt werden. Nachrichtenempfang und Zustellbestätigungen bleiben erhalten.';

  @override
  String get powerSaving_cacheChannelKeyHashes =>
      'Kanalparameter zwischenspeichern';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Verwendet den berechneten Hash eines unveränderten Kanalschlüssels bei der Verarbeitung eingehender Pakete erneut. Prüfung und Entschlüsselung der Nachrichten bleiben erhalten.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Verborgene Statusanimationen pausieren';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Hält Sendepunkte und pulsierende Anzeigen außerhalb des sichtbaren Bereichs, unter einem anderen Bildschirm und bei inaktiver App an. Sichtbare Anzeigen bleiben animiert.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Statische Statusanzeigen';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Ersetzt animierte Sendepunkte und sanft pulsierende Statusanzeigen durch statische, auch auf dem Bildschirm. Status, Wiederholungszähler und Sendeverarbeitung bleiben erhalten.';

  @override
  String get powerSaving_reduceBlePluginLogs =>
      'Weniger Bluetooth-Diagnoseprotokolle';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Reduziert die Bluetooth-Diagnoseausgabe unter Android, iOS und macOS. Warnungen, Fehler und das Frame-Protokoll der App bleiben erhalten. Unter Windows, Linux und im Browser ohne Wirkung.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Beschreibungen im Frame-Protokoll aufschieben';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Erstellt die Textbeschreibung erst, wenn sie zur Anzeige oder zum Kopieren gebraucht wird. Frame-Daten und Zeitstempel werden sofort gespeichert; Inhalt des Protokolls und Schutz privater Daten bleiben gleich.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'Aktualisierungsintervall der Oberfläche';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Fasst gewöhnliche Aktualisierungen bei einem Strom von Ereignissen zusammen. Ein längeres Intervall macht die Anzeige weniger aktuell. Die Verarbeitung von Paketen und Bestätigungen wird nicht verzögert; Änderungen des Verbindungsstatus behalten das ursprüngliche 50-ms-Fenster.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'Profil';

  @override
  String get powerSaving_disabled => 'Aus';

  @override
  String get powerSaving_balanced => 'Ausgewogen';

  @override
  String get powerSaving_economical => 'Sparsam';

  @override
  String get powerSaving_maximum => 'Maximale Einsparung';

  @override
  String get powerSaving_custom => 'Eigene Einstellungen';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Intervall der Funkstatistik bei verborgenem Bildschirm';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Gilt, wenn der Bildschirm der Funkstatistik verdeckt oder die App inaktiv ist. Der sichtbare Bildschirm wird weiterhin jede Sekunde aktualisiert. Andere Funktionen können häufigere Aktualisierungen anfordern.';

  @override
  String get powerSaving_customDescription =>
      'Minimalwerte behalten das ursprüngliche Verhalten bei. Eigene Werte werden getrennt von den Profilen gespeichert.';

  @override
  String get powerSaving_presetDescription =>
      'Die Werte des Profils sind fest. Um sie einzeln anzupassen, wählen Sie „Eigene Einstellungen“.';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Abfrage für verborgene Funkanzeige pausieren';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Beendet die Abfrage für die Anzeige, wenn sie verborgen oder verdeckt ist oder die App inaktiv ist. Das Senden von Nachrichten und andere Nutzer der Abfrage erhalten weiterhin die benötigten Aktualisierungen.';

  @override
  String get powerSaving_batteryInterval =>
      'Abfrageintervall für den Akku des Knotens';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Gilt bei geöffneter App und im Hintergrund. Die Schwelle für Funkstille der Verbindungsüberwachung beträgt $minutes Minuten; längere Intervalle verzögern das Erkennen einer stummen Verbindung. Manuelles Aktualisieren bleibt verfügbar.';
  }

  @override
  String get powerSaving_gpsInterval =>
      'Aktualisierungsintervall für GPS des Knotens';

  @override
  String get powerSaving_gpsDescription =>
      'Gilt bei geöffneter App und im Hintergrund, nur wenn GPS auf dem Knoten eingeschaltet ist. Ein längeres Intervall macht die angezeigte Position des Knotens weniger aktuell. GPS des Telefons und Wardrive werden separat eingestellt.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Bildbereinigung im Leerlauf pausieren';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'Die Bereinigung läuft nur, solange unvollständige Bilder oder kürzlich fertige Bilder zum Erkennen von Duplikaten vorhanden sind. Die Wartezeit für fehlende Pakete bleibt gleich.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Verborgene GIFs pausieren';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Hält GIF-Frames außerhalb des sichtbaren Bereichs, unter einem anderen Bildschirm und bei inaktiver App an. Bei der Rückkehr wird die Wiedergabe fortgesetzt, sofern das GIF nicht manuell pausiert wurde.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Pause zwischen Wiederverbindungen im Hintergrund';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Nur BLE und TCP, nach den ersten sechs Pausen von 1/2/4/8/16/30 Sekunden. Gilt bei inaktiver App; die Rückkehr zur App stellt den normalen Ablauf wieder her. Eine längere Pause kann die Wiederherstellung der Verbindung verzögern. Die Verbindungsdauer kommt zur Pause hinzu.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'CPU-Schlaf immer erlauben, wenn möglich';

  @override
  String get powerSaving_cpuSleepBle => 'Bei BLE-Verbindung';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Dem Gerät erlauben, zwischen Vorgängen zu schlafen. Einzelne Optionen gelten im Hintergrund; alle aktiven Szenarien müssen den Schlaf erlauben. Die Option „Immer“ gilt unabhängig vom Szenario.';

  @override
  String get powerSaving_cpuSleepProxy => 'Bei laufendem Companion-Proxy';

  @override
  String get powerSaving_cpuSleepTcp => 'Bei TCP-Verbindung';

  @override
  String get powerSaving_cpuSleepTitle => 'CPU-Schlaf (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'Bei laufendem Wardrive';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Immer, ohne Ausnahmen';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Gibt unsere CPU-Wakelocks vollständig frei, auch während Vorgängen. Der Geräteschlaf kann sie verzögern oder unterbrechen. Wakelocks von Android und anderen Komponenten bleiben unverändert.';

  @override
  String get powerSaving_blePriorityTitle => 'BLE-Verbindungsmodus zum Knoten';

  @override
  String get powerSaving_blePriorityDescription =>
      'Gilt nach dem erneuten Verbinden mit dem Knoten. „Ursprünglich“ fordert nichts an; High bevorzugt Geschwindigkeit, Low power das Energiesparen. Die tatsächlichen Parameter wählen Android und der Knoten; der Sparmodus kann die Übertragung verlangsamen.';

  @override
  String get powerSaving_bleOriginal => 'Ursprünglich';

  @override
  String get powerSaving_bleBalanced => 'Ausgewogen (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Hohe Geschwindigkeit (High)';

  @override
  String get powerSaving_bleLowPower => 'Energiesparen (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock => 'WLAN-Sperre für TCP freigeben';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Normales WLAN-Energiesparen bei einer TCP-Verbindung zum Knoten erlauben, auch über Tailscale. Gilt sofort, auf dem Bildschirm und im Hintergrund; der Hintergrunddienst und die Einstellung für den CPU-Schlaf bleiben unverändert. Auf manchen Geräten sind Verzögerungen oder Verbindungsabbrüche möglich.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Neuschreiben der Zustellstatistik reduzieren';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Nur den geänderten Teil der gespeicherten Zustellstatistik aktualisieren. Inhalt und Reihenfolge bleiben gleich, das Speichern wird nicht zusätzlich verzögert.';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS: Hintergrundausführung';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Experimentelle Optionen für das integrierte Halten von TCP im Hintergrund. Verfügbar über „Eigene Einstellungen“; die ursprünglichen Werte behalten das aktuelle Verhalten. Der Schutz von Frames und GPU bleibt aktiv.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'UI-Frame-Planung im Hintergrund pausieren';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Native Hooks reduziert verarbeiten';

  @override
  String get powerSaving_iosImmortalizerMode =>
      'Modus des Haltens im Hintergrund';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Ursprünglich (Hooks und stilles Audio)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Ohne Audio (experimentell)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Ohne stilles Audio kann iOS die App und die Zustellung von Nachrichten anhalten. Audioeinstellungen bleiben gespeichert, werden in diesem Modus aber nicht angewendet.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'Abtastrate der Stille-Datei';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Ursprünglich: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'Nach dem tatsächlichen Audioausgang';

  @override
  String get powerSaving_iosImmortalizerBuffer =>
      'Bevorzugter Audio-I/O-Puffer';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Eine Anfrage an iOS, keine garantierte Hardwaredauer. „System“ lässt die ursprüngliche Vorgabe unverändert. Den angenommenen Wert finden Sie in der Diagnose.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'System (ursprüngliche Vorgabe)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Länge der Stille-Schleife';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Ursprünglich 1 Sekunde. Eine längere PCM-Schleife belegt mehr Speicher; eine Akkuersparnis ist nicht nachgewiesen.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'Knoten-CLI: $nodeName';
  }

  @override
  String get companionCli_description =>
      'Dienstkonsole des verbundenen Knotens';

  @override
  String get companionCli_noNode => 'Kein Knoten ausgewählt';

  @override
  String get companionCli_localOnly =>
      'Befehle werden nur auf dem aktuell verbundenen Knoten ausgeführt';

  @override
  String get companionCli_sharedHistory =>
      'Gemeinsamer Verlauf mit Angabe des Knotens';

  @override
  String get companionCli_empty =>
      'Der Konsolenverlauf ist leer. Probieren Sie den Befehl ver.';

  @override
  String get companionCli_command => 'Befehl';

  @override
  String get companionCli_send => 'Befehl ausführen';

  @override
  String get companionCli_emptyReply => 'Leere Antwort erhalten';

  @override
  String get companionCli_unavailable =>
      'Zum Senden ist ein verbundener Companion mit Protokollversion 14 oder neuer (MeshCore 1.18+) nötig. Der Verlauf bleibt einsehbar.';

  @override
  String get companionCli_busy =>
      'Warten Sie, bis der aktuelle Befehl abgeschlossen ist.';

  @override
  String get companionCli_invalidCommand =>
      'Geben Sie einen einzelnen Befehl ohne Zeilenumbrüche und Nullbytes ein, mindestens zwei UTF-8-Bytes.';

  @override
  String get companionCli_tooLong =>
      'Der Befehl überschreitet das Limit: höchstens 172 UTF-8-Bytes; Parameter von set radio höchstens 131 Bytes.';

  @override
  String get companionCli_tagExhausted =>
      'Die Kennungen für CLI-Anfragen sind aufgebraucht. Starten Sie die App neu, um eine neue sichere Sitzung zu beginnen.';

  @override
  String get companionCli_timeout =>
      'Keine Antwort rechtzeitig erhalten. Der Befehl wurde möglicherweise ausgeführt; er wird nicht automatisch wiederholt. Die Verbindung wird erneuert.';

  @override
  String get companionCli_protocolError =>
      'Der Knoten oder der Proxy hat die Anfrage abgelehnt.';

  @override
  String get companionCli_disconnected =>
      'Die Verbindung oder der Knoten hat sich geändert. Der Befehl wird nicht automatisch fortgesetzt.';

  @override
  String get companionCli_historyError =>
      'Der Konsolenverlauf konnte nicht gelesen oder gespeichert werden.';

  @override
  String get companionCli_sendFailed =>
      'Das Senden konnte nicht bestätigt werden. Der Befehl wird nicht automatisch wiederholt.';

  @override
  String get cliHistory_temporary =>
      'In diesem Browser bleibt der CLI-Verlauf nur bis zum Neuladen der Seite erhalten. Er wird nicht in den Einstellungen gespeichert.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Verlauf dieser Konsole für den aktuellen Knoten löschen? Der Verlauf anderer Knoten bleibt erhalten. Ein laufender Befehl wird nicht abgebrochen.';

  @override
  String get companionCli_helpNote =>
      'Die Befehle werden auf dem verbundenen Companion-Knoten ausgeführt. Tippen Sie auf einen Befehl, um ihn einzufügen, ersetzen Sie die Parameter <...> und tippen Sie auf Senden. Die Verfügbarkeit hängt von Firmware und Board ab.';

  @override
  String get companionCli_helpGetTimezone =>
      'Zeigt den eingestellten UTC-Versatz in Stunden an.';

  @override
  String get companionCli_helpSetTimezone =>
      'Legt den UTC-Versatz von −12 bis +14 Stunden fest, auch mit Bruchteilen.';

  @override
  String get companionCli_helpSetPin =>
      'Legt die BLE-PIN fest. Geben Sie nach set pin Ihre eigene numerische PIN ein.';

  @override
  String get companionCli_helpGetCad =>
      'Zeigt an, ob die Kanalaktivitätserkennung (CAD) ein- oder ausgeschaltet ist.';

  @override
  String get companionCli_helpSetCad =>
      'Schaltet die Kanalaktivitätserkennung (CAD) ein oder aus.';

  @override
  String get companionCli_helpGetRxGain =>
      'Zeigt an, ob die erhöhte Empfangsverstärkung des Funkchips aktiviert ist.';

  @override
  String get companionCli_helpSetRxGain =>
      'Schaltet die erhöhte Empfangsverstärkung ein oder aus. Erfordert Unterstützung durch den Funktreiber.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Zeigt den Modus der Pfad-Hash-Länge von Flood-Paketen: 0 = 1 Byte, 1 = 2 Bytes, 2 = 3 Bytes pro Hop.';

  @override
  String get companionCli_helpSetTx =>
      'Legt die LoRa-Sendeleistung in dBm fest und wendet sie über den Funktreiber sofort an.';

  @override
  String get companionCli_helpWifiTitle => 'WLAN';

  @override
  String get companionCli_helpWifiNote =>
      'Diese Befehle gibt es nur in Firmware-Builds mit WLAN-Schnittstelle. Änderungen der Einstellungen erfordern einen Neustart.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Zeigt den eingestellten WLAN-Netzwerknamen (SSID) an.';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Zeigt das gespeicherte WLAN-Passwort im Klartext an.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Zeigt an, ob WLAN in den Einstellungen aktiviert ist: 0 oder 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Zeigt an, ob der Knoten gerade mit dem WLAN verbunden ist.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Zeigt die IP-Adresse des Knotens im WLAN an oder meldet, dass keine Verbindung besteht.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Legt den WLAN-Netzwerknamen fest. Wird nach einem Neustart wirksam.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Legt das WLAN-Passwort fest. Wird nach einem Neustart wirksam.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Aktiviert (1) oder deaktiviert (0) WLAN. Wird nach einem Neustart wirksam.';

  @override
  String get companionCli_helpClearWifi =>
      'Löscht den gespeicherten WLAN-Netzwerknamen und das Passwort. Wird nach einem Neustart wirksam.';

  @override
  String get companionCli_helpHardwareTitle => 'Board-spezifische Befehle';

  @override
  String get companionCli_helpHardwareNote =>
      'Die Befehle zur FEM-Verstärkung hängen vom Board und vom Front-End-Modul ab. Die Lüfterbefehle gibt es auf dem T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Zeigt Lüftermodus, Temperatur, Lüfterzustand und Abkühlzeit auf dem T-Beam 1W an.';

  @override
  String get companionCli_helpSetFan =>
      'Legt den Lüftermodus des T-Beam 1W fest: ein, aus oder automatisch.';

  @override
  String get companionCli_helpSetFanLow =>
      'Legt die untere Temperaturschwelle des Lüfters in °C fest: 0–100, unter fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Legt die obere Temperaturschwelle des Lüfters in °C fest: über fan.lo, höchstens 120.';

  @override
  String get updates_automaticCheck => 'Auf GitHub nach Updates suchen';

  @override
  String get updates_check => 'Nach Updates suchen';

  @override
  String get updates_checking => 'Suche nach Updates…';

  @override
  String get updates_available => 'Update verfügbar! Zu den Releases…';

  @override
  String get updates_found =>
      'Eine neue Version ist verfügbar! Tippen, um die Release-Seite zu öffnen.';

  @override
  String get updates_notFound => 'Keine Updates gefunden';

  @override
  String get updates_failed => 'Suche nach Updates fehlgeschlagen';

  @override
  String get updates_commitUnknown => 'nicht angegeben';

  @override
  String get updates_errorMissingCommit =>
      'Dieser Build enthält nicht den vollständigen Commit-SHA der Anwendung.';

  @override
  String get updates_errorUnknownCommit =>
      'Der Commit des installierten Builds ist im GitHub-Repository nicht verfügbar.';

  @override
  String get updates_errorDiverged =>
      'Die Historien des installierten Builds und des Releases sind auseinanderentwickelt; ihre Reihenfolge lässt sich nicht bestimmen.';

  @override
  String get updates_errorNetwork =>
      'GitHub ist nicht erreichbar. Prüfe deine Internetverbindung.';

  @override
  String get updates_errorTimeout =>
      'GitHub hat nicht rechtzeitig geantwortet.';

  @override
  String get updates_errorRateLimit =>
      'GitHub hat die Anfragen vorübergehend begrenzt. Versuche es später erneut.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub hat den HTTP-Fehler $code zurückgegeben.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub hat ungültige Release- oder Commit-Daten zurückgegeben.';

  @override
  String get updates_errorStorage =>
      'Der Status der Update-Prüfung konnte nicht gespeichert werden.';

  @override
  String get updates_errorBrowser =>
      'Die Release-Seite konnte nicht im Browser geöffnet werden.';

  @override
  String get notification_lowBatteryTitle => 'Niedriger Akkustand';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Akkustand von $deviceName: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Die Funkeinstellungen wurden übernommen, aber das Gerät hat die neue Pfad-Hash-Größe nicht bestätigt';

  @override
  String get channels_notificationSettings => 'Benachrichtigungseinstellungen';

  @override
  String get channels_notifyAll => 'Alle Nachrichten';

  @override
  String get channels_notifyMentionsOnly => 'Nur Erwähnungen';

  @override
  String get channels_notifyNone => 'Stummgeschaltet';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Benachrichtigungen: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Mehrere Kontakte haben dieses Präfix. Der Name ist nur eine Vermutung; Kontaktaktionen sind für diesen Eintrag nicht verfügbar.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Tippen Sie auf weitere Knoten, um Hops hinzuzufügen, wählen Sie den Rückweg der Verfolgung und tippen Sie dann auf Pfadverfolgung starten.';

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
  String get map_pathTraceModeRoundTrip => 'Hin und zurück';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Die Verfolgung geht über diese Hops hinaus und kommt auf demselben Weg zurück.';

  @override
  String get map_pathTraceModeAsEntered => 'Wie eingegeben';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Die Verfolgung folgt genau diesen Hops. Fügen Sie die Hops zurück zu Ihnen selbst hinzu.';

  @override
  String get map_pathTraceViewLast => 'Letztes Ergebnis anzeigen';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'Das Funkgerät hat das Entfernen nicht bestätigt. Der Kontakt wurde nicht entfernt.';

  @override
  String get contacts_removeAutoAddNote =>
      'Ihr Funkgerät fügt diesen Kontakttyp automatisch hinzu, daher kommt er beim nächsten Advert zurück. Deaktivieren Sie in den Kontakteinstellungen das automatische Hinzufügen, um ihn entfernt zu lassen.';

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
      'Einem Kanal oder einer Community per QR-Code beitreten.';

  @override
  String get channels_joinChannelTitle => 'Kanal beitreten';

  @override
  String channels_joinChannelConfirm(String name) {
    return '\"$name\" zu Ihrem Funkgerät hinzufügen?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" ist bereits auf Ihrem Funkgerät';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Standort aktualisieren';

  @override
  String get map_locationUpdated => 'Standort aktualisiert';

  @override
  String map_locationNotShared(String name) {
    return '$name hat ohne Standort geantwortet';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Keine Antwort von $name';
  }

  @override
  String get repeater_floodMaxAdvert => 'Maximale Sprünge für Advert-Flood';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maximale Anzahl Sprünge, die ein per Flood verbreiteter Advert zurücklegen darf (0-64, Standard 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Maximale Sprünge für Flood ohne Region';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maximale Sprünge für Floods ohne Regionsbereich (0-64, Standard 64). Ein niedriger Wert wie 3 hält Verkehr ohne Region lokal.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Wie maximale Flood-Sprünge';

  @override
  String get repeater_rxDelay => 'Empfangsverzögerung';

  @override
  String get repeater_rxDelayHelper =>
      'Hält Flood-Pakete, die mit schwachem Signal empfangen wurden, vor der Weiterleitung zurück, damit Pfade mit starkem Signal zuerst drankommen und weniger Duplikate gesendet werden (0-20, 0 schaltet es aus).';

  @override
  String get repeater_cad => 'Kanalaktivitätserkennung';

  @override
  String get repeater_cadHelper =>
      'Hört vor dem Senden auf Aktivität und wartet, solange der Kanal belegt ist. Arbeitet zusammen mit der Interferenzschwelle.';

  @override
  String get repeater_adcMultiplier => 'Kalibrierung der Batteriespannung';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplikator für die Messung der Batteriespannung (0-10). 0 verwendet den Standardwert der Platine.';

  @override
  String get repeater_boardSupportNote =>
      'Nicht jede Platine unterstützt dies. Nicht unterstützte Platinen lehnen die Änderung ab.';

  @override
  String get repeater_extraSf => 'Zusätzliche Spreading-Faktoren (SF)';

  @override
  String get repeater_extraSfHelper =>
      'Bis zu 3 weitere Spreading-Faktoren (SF), auf denen gleichzeitig gehört wird, durch Kommas getrennt (zum Beispiel 9,10). Leer lassen, um es auszuschalten.';

  @override
  String get repeater_lr2021Only =>
      'Nur für Repeater mit LR2021-Funkmodul. Andere Repeater haben diese Einstellung nicht und lehnen sie ab.';

  @override
  String get chatBackground_choosePicture => 'Bild auswählen';

  @override
  String get chatBackground_fade => 'Abblenden';

  @override
  String get chatBackground_none => 'Kein Hintergrund';

  @override
  String get chatBackground_picture => 'Bild';

  @override
  String get chatBackground_pictureFailed =>
      'Das Bild konnte nicht verwendet werden';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Ihr Design „$name“ legt den Hintergrund in jedem Chat fest. Schalten Sie das im Design aus, um diesen zu verwenden.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Nur für diesen Chat';

  @override
  String get chatBackground_title => 'Chat-Hintergrund';

  @override
  String get themes_accent => 'Akzent';

  @override
  String get themes_accentHelp =>
      'Schaltflächen, Hervorhebungen und Ihre Chat-Blasen';

  @override
  String get themes_background => 'Hintergrund';

  @override
  String get themes_backgroundHelp =>
      'Ein dunkler Hintergrund ergibt ein dunkles Design';

  @override
  String get themes_builtIn => 'Vorinstalliert';

  @override
  String get themes_chatBackground => 'Chat-Hintergrund';

  @override
  String get themes_chatBackgroundEverywhere => 'In jedem Chat verwenden';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Ersetzt auch Hintergründe, die für einzelne Chats gesetzt wurden';

  @override
  String get themes_chatBackgroundHelp =>
      'Wird in Chats gezeigt, die keinen eigenen Hintergrund haben';

  @override
  String get themes_codeCopied => 'Design-Code kopiert';

  @override
  String get themes_copyCode => 'Design-Code kopieren';

  @override
  String themes_copyName(String name) {
    return '$name Kopie';
  }

  @override
  String get themes_create => 'Design erstellen';

  @override
  String get themes_customize => 'Kopie anpassen';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standardfarben, folgt der Einstellung Hell / Dunkel';

  @override
  String themes_deleteConfirm(String name) {
    return 'Design „$name“ löschen?';
  }

  @override
  String get themes_editTitle => 'Design bearbeiten';

  @override
  String get themes_exportAll => 'Meine Designs exportieren';

  @override
  String get themes_exportFailed => 'Designs konnten nicht exportiert werden';

  @override
  String get themes_exportFile => 'In Datei exportieren';

  @override
  String get themes_hexColor => 'Hex-Farbe';

  @override
  String get themes_iconChanged => 'Geändert';

  @override
  String get themes_iconPictureFailed =>
      'Das Bild konnte nicht verwendet werden';

  @override
  String get themes_iconRepeater => 'Repeater';

  @override
  String get themes_iconReset => 'Standardsymbol verwenden';

  @override
  String get themes_iconRoom => 'Raumserver';

  @override
  String get themes_iconSend => 'Senden-Schaltfläche';

  @override
  String get themes_iconSensor => 'Sensoren';

  @override
  String get themes_iconUsePicture => 'Bild verwenden';

  @override
  String get themes_icons => 'Symbole';

  @override
  String get themes_iconsHelp =>
      'Tippen Sie auf ein Symbol, um es durch ein anderes Symbol oder ein eigenes Bild zu ersetzen';

  @override
  String get themes_import => 'Design importieren';

  @override
  String get themes_importFile => 'Aus Datei importieren';

  @override
  String get themes_importFileNone =>
      'In dieser Datei wurden keine Designs gefunden';

  @override
  String themes_importFileResult(int count) {
    return '$count Designs importiert';
  }

  @override
  String get themes_importHint => 'Design-Code einfügen';

  @override
  String get themes_importInvalid => 'Das ist kein gültiger Design-Code';

  @override
  String themes_imported(String name) {
    return 'Design „$name“ hinzugefügt';
  }

  @override
  String get themes_lowContrast =>
      'Der Akzent ist auf diesem Hintergrund schlecht zu sehen';

  @override
  String get themes_mapMarkers => 'Kartenmarkierungen';

  @override
  String get themes_mapMarkersHelp =>
      'Ersetzen Sie die Markierungen für Knoten und für Sie selbst auf der Karte';

  @override
  String get themes_myThemes => 'Meine Designs';

  @override
  String get themes_myThemesEmpty =>
      'Erstellen Sie ein eigenes Design, indem Sie einen Hintergrund und eine Akzentfarbe wählen.';

  @override
  String get themes_name => 'Name';

  @override
  String get themes_nameRequired => 'Geben Sie Ihrem Design einen Namen';

  @override
  String get themes_newTitle => 'Neues Design';

  @override
  String get themes_pasteCode => 'Design-Code einfügen';

  @override
  String get themes_preview => 'Vorschau';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'Ist heute Abend jemand im Mesh?';

  @override
  String get themes_previewOutgoing => 'Laut und deutlich!';

  @override
  String get themes_previewSwitch => 'Benachrichtigungen';

  @override
  String get themes_saveAndUse => 'Speichern und verwenden';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Designs';

  @override
  String get appSettings_holidayAnimations =>
      'Feiertags-Animationen in Nachrichten';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Fledermäuse, ein Truthahn, der Weihnachtsmann oder Feuerwerk, wenn jemand einen Feiertagsgruß schreibt';

  @override
  String get themes_holidays => 'Feiertage';

  @override
  String get themes_holidayAutoSwitch => 'Automatisch wechseln';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Nutzt das Design jedes Feiertags ab 17 Tage vorher bis zum Feiertag selbst';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Das Design „$holiday“ ist automatisch aktiv. Nach dem Feiertag kommt Ihr eigenes Design zurück.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Automatisch aktiv';

  @override
  String get holidayGreeting_halloween =>
      'Frohes Halloween|Fröhliches Halloween|Happy Halloween|Schaurig schönes Halloween|Gruselige Halloween|Süßes oder Saures';

  @override
  String get holidayGreeting_thanksgiving =>
      'Frohes Thanksgiving|Schönes Thanksgiving|Frohes Erntedankfest|Happy Thanksgiving|Schönes Erntedankfest';

  @override
  String get holidayGreeting_christmas =>
      'Frohe Weihnachten|Fröhliche Weihnachten|Frohes Fest|Schöne Weihnachten|Merry Christmas|Gesegnete Weihnachten|Frohe Weihnachtstage';

  @override
  String get holidayGreeting_newYear =>
      'Frohes neues Jahr|Gutes neues Jahr|Guten Rutsch|Prosit Neujahr|Happy New Year|Ein gutes neues Jahr|Guten Rutsch ins neue Jahr|Frohes Neues';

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
  String get appSettings_languagePtPt => 'Portugiesisch (Portugal)';

  @override
  String get receivedImage_syntheticBadge => 'KI-rekonstruiert';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Verbindung wird wiederhergestellt…';

  @override
  String get connectSheet_title => 'Funkgerät verbinden';

  @override
  String connectSheet_reconnect(String name) {
    return 'Erneut mit $name verbinden';
  }

  @override
  String get connectSheet_chooseRadio => 'Funkgerät auswählen';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB oder TCP';

  @override
  String get connectSheet_stopReconnecting => 'Wiederverbindung abbrechen';

  @override
  String connectSheet_reconnectFailed(String name) {
    return '$name ist nicht erreichbar. Stellen Sie sicher, dass es eingeschaltet und in der Nähe ist.';
  }

  @override
  String get chat_composerOffline =>
      'Mit einem Funkgerät verbinden, um Nachrichten zu senden';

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
  String get chess_menuGames => 'Schachpartien';

  @override
  String chess_menuGamesCount(int count) {
    return 'Schachpartien ($count)';
  }

  @override
  String get chess_sheetTitle => 'Schach';

  @override
  String get chess_sectionNewGame => 'Neue Partie';

  @override
  String get chess_sectionYourGames => 'Ihre Partien';

  @override
  String get chess_sectionInvites => 'Offene Einladungen';

  @override
  String get chess_sectionLive => 'Laufende Partien';

  @override
  String get chess_sectionFinished => 'Beendet';

  @override
  String get chess_newChallenge => 'Jemanden herausfordern';

  @override
  String get chess_newChallengeSubtitle =>
      'Zuletzt in diesem Kanal gehörte Person wählen';

  @override
  String get chess_newOpenInvite => 'Offene Einladung senden';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Jeder in diesem Kanal kann annehmen';

  @override
  String get chess_emptyTitle => 'Noch keine Partien';

  @override
  String get chess_emptySubtitle =>
      'Fordern Sie jemanden heraus oder senden Sie eine offene Einladung. Jeder im Kanal kann zusehen.';

  @override
  String chess_vs(String white, String black) {
    return '$white gegen $black';
  }

  @override
  String get chess_unknownPlayer => 'Unbekannt';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter hat $target herausgefordert';
  }

  @override
  String get chess_rowYourOpenInvite => 'Ihre offene Einladung';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Sie haben $name herausgefordert';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Partie mit $name';
  }

  @override
  String get chess_rowStarting => 'Warten auf den Spielbeginn';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Zug $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name sucht eine Partie';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name hat Sie herausgefordert';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Bedenkzeit pro Zug: $deadline';
  }

  @override
  String get chess_accept => 'Annehmen';

  @override
  String get chess_decline => 'Ablehnen';

  @override
  String get chess_remove => 'Entfernen';

  @override
  String get chess_cancelInvite => 'Einladung zurückziehen';

  @override
  String get chess_cancelInviteTitle => 'Diese Einladung zurückziehen?';

  @override
  String get chess_sendFailed =>
      'Senden fehlgeschlagen. Funkverbindung prüfen.';

  @override
  String chess_challengeSent(String name) {
    return 'Herausforderung an $name gesendet';
  }

  @override
  String get chess_inviteSent => 'Offene Einladung gesendet';

  @override
  String get chess_pickOpponent => 'Wen herausfordern';

  @override
  String get chess_noRecentSenders =>
      'In diesem Kanal hat zuletzt niemand geschrieben.';

  @override
  String get chess_deadlineLabel => 'Bedenkzeit pro Zug';

  @override
  String get chess_deadlineNone => 'Keine Begrenzung';

  @override
  String get chess_deadline15m => '15 Minuten';

  @override
  String get chess_deadline1h => '1 Stunde';

  @override
  String get chess_deadline6h => '6 Stunden';

  @override
  String get chess_deadline1d => '1 Tag';

  @override
  String get chess_deadline3d => '3 Tage';

  @override
  String get chess_colourLabel => 'Ihre Farbe';

  @override
  String get chess_colourRandom => 'Zufällig';

  @override
  String get chess_colourWhite => 'Weiß';

  @override
  String get chess_colourBlack => 'Schwarz';

  @override
  String get chess_sendChallenge => 'Herausforderung senden';

  @override
  String get chess_postInvite => 'Einladung senden';

  @override
  String get chess_gameGone => 'Diese Partie ist nicht mehr verfügbar.';

  @override
  String chess_playerYou(String name) {
    return '$name (Sie)';
  }

  @override
  String get chess_toMoveChip => 'Am Zug';

  @override
  String get chess_statusYourMove => 'Sie sind am Zug';

  @override
  String chess_statusWaiting(String name) {
    return 'Warten auf $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name ist am Zug';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Noch $time für diesen Zug';
  }

  @override
  String get chess_statusOverdue => 'Die Zeit für diesen Zug ist abgelaufen';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name bietet Remis an';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Das Brett erscheint mit dem nächsten Zug.';

  @override
  String get chess_statusUnverified =>
      'Spieler noch nicht bestätigt. Aktualisierung anfordern, um sie zu prüfen.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Spieler nicht bestätigt: Dieses Telefon hat die Einladung nicht gehört.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Ihr Zug wurde möglicherweise nicht gesendet. Tippen Sie auf „Aktualisierung anfordern“, um ihn erneut zu senden.';

  @override
  String get chess_actionResign => 'Aufgeben';

  @override
  String get chess_actionOfferDraw => 'Remis anbieten';

  @override
  String get chess_actionAcceptDraw => 'Remis annehmen';

  @override
  String get chess_actionClaimTimeout => 'Sieg wegen Zeit beanspruchen';

  @override
  String get chess_actionNudge => 'Aktualisierung anfordern';

  @override
  String get chess_actionNudgeTooltip =>
      'Die Spieler bitten, den letzten Zug erneut zu senden';

  @override
  String get chess_resignConfirmTitle => 'Partie aufgeben?';

  @override
  String get chess_resignConfirmBody => 'Ihr Gegner gewinnt.';

  @override
  String get chess_movesTitle => 'Züge';

  @override
  String get chess_noMovesYet => 'Noch keine Züge';

  @override
  String get chess_movesMissed => '(verpasst)';

  @override
  String get chess_promoteTitle => 'Umwandeln in';

  @override
  String get chess_pieceQueen => 'Dame';

  @override
  String get chess_pieceRook => 'Turm';

  @override
  String get chess_pieceBishop => 'Läufer';

  @override
  String get chess_pieceKnight => 'Springer';

  @override
  String get chess_pieceKing => 'König';

  @override
  String get chess_piecePawn => 'Bauer';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, weiß';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, schwarz';
  }

  @override
  String get chess_resultDraw => 'Remis';

  @override
  String chess_resultWon(String name) {
    return '$name hat gewonnen';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Schachmatt';

  @override
  String get chess_endResignation => 'Aufgabe';

  @override
  String get chess_endTimeout => 'Zeit';

  @override
  String get chess_endDrawAgreed => 'Remis vereinbart';

  @override
  String get chess_endStalemate => 'Patt';

  @override
  String get chess_endInsufficient => 'Nicht genug Material für ein Matt';

  @override
  String get chess_endFiftyMoves => '50-Züge-Regel';

  @override
  String get chess_endRepetition => 'Stellungswiederholung';

  @override
  String get chess_endCancelled => 'Einladung zurückgezogen';

  @override
  String get chess_endDeclined => 'Herausforderung abgelehnt';

  @override
  String get chess_endExpired => 'Einladung abgelaufen';

  @override
  String get chess_endTaken => 'Jemand anderes war schneller';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days T. $hours Std.';
  }

  @override
  String get chess_notificationSender => 'Schach';

  @override
  String chess_notifyChallenge(String name) {
    return '$name hat Sie zu einer Partie herausgefordert';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name hat Ihre Partie angenommen';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name hat Ihre Partie angenommen. Sie spielen Weiß und sind am Zug.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name hat Ihre Herausforderung abgelehnt';
  }

  @override
  String get chess_notifyTaken =>
      'Jemand anderes hat die Partie zuerst angenommen';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Ihre Partie hat begonnen. Sie spielen Weiß und sind am Zug.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name hat $move gespielt. Sie sind am Zug.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Ihre Partie mit $name ist beendet';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name hat aufgegeben. Sie gewinnen.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name bietet Remis an';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name hat das Remis angenommen';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name hat den Sieg wegen Zeit beansprucht';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name hat eine Schachpartie mit $opponent begonnen';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name hat $move gespielt';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name hat aufgegeben';
  }

  @override
  String get chess_noticeWatch => 'Zuschauen';

  @override
  String get appSettings_gameNotices => 'Spielhinweise in Kanälen';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Zeigt Schachpartien im Kanal. Für einen Kanal kannst du sie im Menü ausblenden. Das Spiel läuft weiter.';

  @override
  String get channels_gameNotices => 'Spielhinweise';

  @override
  String get channels_gameNoticesShown => 'In diesem Kanal sichtbar';

  @override
  String get channels_gameNoticesHidden => 'In diesem Kanal ausgeblendet';

  @override
  String get channels_gameNoticesDefault => 'Entspricht der App-Einstellung';

  @override
  String get chess_moveConfirmTitle => 'Diesen Zug spielen?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Möchten Sie $move wirklich spielen?';
  }

  @override
  String get chess_moveConfirmPlay => 'Zug spielen';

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
