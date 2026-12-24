// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Névjegyek';

  @override
  String get nav_channels => 'Csatornák';

  @override
  String get nav_map => 'Térkép';

  @override
  String get common_cancel => 'Mégsem';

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
  String get backupRestore_title => 'Mentés és visszaállítás';

  @override
  String get backupRestore_subtitle =>
      'Alkalmazásadatok és rádióbeállítások mentése vagy visszaállítása';

  @override
  String get backupRestore_import => 'Importálás';

  @override
  String get backupRestore_selectImportFile => 'Fájl importálása';

  @override
  String get backupRestore_password => 'Jelszó (opcionális)';

  @override
  String get backupRestore_items => 'Mentési és visszaállítási elemek';

  @override
  String get backupRestore_locationSettings => 'Helybeállítások';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Privát kulcs (érzékeny)';

  @override
  String get backupRestore_ipfsKey => 'IPFS API-kulcs (érzékeny)';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API-kulcs (érzékeny)';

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
  String get common_connect => 'Csatlakozás';

  @override
  String get common_unknownDevice => 'Ismeretlen eszköz';

  @override
  String get common_save => 'Mentés';

  @override
  String get common_delete => 'Töröl';

  @override
  String get common_deleteAll => 'Összes törlése';

  @override
  String get common_close => 'Bezárás';

  @override
  String get common_done => 'Kész';

  @override
  String get common_edit => 'Szerkesztés';

  @override
  String get common_add => 'Hozzáadás';

  @override
  String get common_settings => 'Beállítások';

  @override
  String get common_disconnect => 'Leválasztás';

  @override
  String get common_connected => 'Csatlakozva';

  @override
  String get common_disconnected => 'Szétkapcsolt';

  @override
  String get common_create => 'Létrehozás';

  @override
  String get common_continue => 'Folytatás';

  @override
  String get common_share => 'Megosztás';

  @override
  String get common_copy => 'Másolás';

  @override
  String get common_retry => 'Próbálja újra';

  @override
  String get common_hide => 'Elrejt';

  @override
  String get common_remove => 'Távolítsa el';

  @override
  String get common_enable => 'Engedélyezés';

  @override
  String get common_disable => 'Letiltás';

  @override
  String get common_undo => 'Visszavonás';

  @override
  String get messageStatus_sent => 'Elküldve';

  @override
  String get messageStatus_delivered => 'Kézbesítve';

  @override
  String get messageStatus_pending => 'Küldés';

  @override
  String get messageStatus_failed => 'Nem sikerült elküldeni';

  @override
  String get messageStatus_repeated => 'Hallott ismétlés';

  @override
  String get messageStatus_failedChannel =>
      'A rádió nem tudta elküldeni ezt az üzenetet.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Még nem hallották vissza elég átjátszó segítségével. Újraküldve $resends alkalomból $maxResends alkalomból.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Elküldve, de csak $hops / $required átjátszón keresztül hallották vissza. Lehet, hogy a rádió hatókörénél tovább is eljutott.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Elküldve. A csatornák nem erősítik meg a kézbesítést, ezért ez csak azt jelenti, hogy a rádió elküldötte.';

  @override
  String get messageStatus_sentDirect =>
      'Elküldve. Várakozás a névjegy megerősítésére.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alkalommal',
      one: 'egyszer',
    );
    return '$_temp0 hallották vissza. A közeli átjátszók továbbították.';
  }

  @override
  String get common_reboot => 'Indítsa újra';

  @override
  String get common_loading => 'Betöltés...';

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
  String get common_autoRefresh => 'Automatikus frissítés';

  @override
  String get common_interval => 'Intervallum';

  @override
  String get common_default => 'Alapértelmezett';

  @override
  String get common_clear => 'Törlés';

  @override
  String get common_send => 'Küldés';

  @override
  String get common_apply => 'Alkalmaz';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Csatlakozzon TCP-n keresztül';

  @override
  String get tcpHostLabel => 'IP-cím';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Adja meg a végpontot, és csatlakozzon';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Csatlakozás a következőhöz: $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Az IP-cím megadása kötelező.';

  @override
  String get tcpErrorPortInvalid => 'A portnak 1 és 65535 között kell lennie.';

  @override
  String get tcpErrorUnsupported =>
      'A TCP-átvitel nem támogatott ezen a platformon.';

  @override
  String get tcpErrorTimedOut => 'A TCP-kapcsolat túllépte az időkorlátot.';

  @override
  String tcpConnectionFailed(String error) {
    return 'A TCP-kapcsolat sikertelen: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Legutóbbi kapcsolatok';

  @override
  String get tcpBookmarksSetName => 'Könyvjelző nevének beállítása';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Ha kedvencként van megjelölve, nem törlődik a kapcsolati előzményekből';

  @override
  String get usbScreenTitle => 'Csatlakoztassa USB-n keresztül';

  @override
  String get usbScreenSubtitle =>
      'Válasszon egy észlelt soros eszközt, és csatlakozzon közvetlenül a MeshCore csomóponthoz.';

  @override
  String get usbScreenStatus => 'Válasszon ki egy USB-eszközt';

  @override
  String get usbScreenNote =>
      'Az USB-soros aktív a támogatott Android-eszközökön és asztali platformokon.';

  @override
  String get usbScreenEmptyState =>
      'Nem található USB-eszköz. Csatlakoztasson egyet, és frissítse.';

  @override
  String get usbErrorPermissionDenied => 'Az USB-engedély megtagadva.';

  @override
  String get usbErrorDeviceMissing =>
      'A kiválasztott USB-eszköz már nem érhető el.';

  @override
  String get usbErrorInvalidPort => 'Válasszon ki egy érvényes USB-eszközt.';

  @override
  String get usbErrorBusy =>
      'Egy másik USB-csatlakozási kérelem már folyamatban van.';

  @override
  String get usbErrorNotConnected => 'Nincs USB-eszköz csatlakoztatva.';

  @override
  String get usbErrorOpenFailed =>
      'Nem sikerült megnyitni a kiválasztott USB-eszközt.';

  @override
  String get usbErrorConnectFailed =>
      'Nem sikerült csatlakozni a kiválasztott USB-eszközhöz.';

  @override
  String get usbErrorUnsupported =>
      'Az USB-soros nem támogatott ezen a platformon.';

  @override
  String get usbErrorAlreadyActive => 'Az USB-kapcsolat már aktív.';

  @override
  String get usbErrorNoDeviceSelected => 'Nem lett kiválasztva USB-eszköz.';

  @override
  String get usbErrorPortClosed => 'Az USB-csatlakozás nincs nyitva.';

  @override
  String get usbErrorConnectTimedOut =>
      'A kapcsolódás túllépte az időkorlátot. Győződjön meg arról, hogy az eszköz rendelkezik USB Companion firmware-rel.';

  @override
  String get usbFallbackDeviceName => 'Web Serial eszköz';

  @override
  String get usbStatus_notConnected => 'Válasszon ki egy USB-eszközt';

  @override
  String get usbStatus_connecting => 'Csatlakozás USB-eszközhöz...';

  @override
  String get usbStatus_searching => 'USB-eszközök keresése...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB csatlakozás sikertelen: $error';
  }

  @override
  String get scanner_scanning => 'Eszközök keresése...';

  @override
  String get scanner_connecting => 'Csatlakozás...';

  @override
  String get scanner_disconnecting => 'Leválasztás...';

  @override
  String get scanner_notConnected => 'Nincs csatlakoztatva';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Csatlakozva a következőhöz: $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'MeshCore eszközök keresése...';

  @override
  String get scanner_tapToScan =>
      'Koppintson a Letapogatás gombra a MeshCore-eszközök megkereséséhez';

  @override
  String scanner_connectionFailed(String error) {
    return 'A csatlakozás sikertelen: $error';
  }

  @override
  String get scanner_stop => 'Leállítás';

  @override
  String get scanner_scan => 'Keresés';

  @override
  String get scanner_bluetoothOff => 'Bluetooth ki van kapcsolva';

  @override
  String get scanner_bluetoothOffMessage =>
      'Kérjük, kapcsolja be a Bluetooth-t az eszközök kereséséhez';

  @override
  String get scanner_chromeRequired => 'Chrome böngésző szükséges';

  @override
  String get scanner_chromeRequiredMessage =>
      'Ehhez a webes alkalmazáshoz Google Chrome vagy Chromium-alapú böngésző szükséges a Bluetooth támogatásához.';

  @override
  String get scanner_enableBluetooth => 'Bluetooth engedélyezése';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'A Bluetooth nem érhető el a böngészőben. Inkább csatlakoztasson USB-n keresztül.';

  @override
  String get device_quickSwitch => 'Gyors váltás';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Beállítások';

  @override
  String get settings_deviceInfo => 'Készülék Info';

  @override
  String get settings_appSettings => 'Alkalmazásbeállítások';

  @override
  String get settings_appSettingsSubtitle =>
      'Értesítések, üzenetküldés és térképbeállítások';

  @override
  String get settings_nodeSettings => 'Csomópont beállításai';

  @override
  String get settings_nodeName => 'Csomópont neve';

  @override
  String get settings_nodeNameNotSet => 'Nincs beállítva';

  @override
  String get settings_nodeNameHint => 'Írja be a csomópont nevét';

  @override
  String get settings_nodeNameUpdated => 'Név frissítve';

  @override
  String get settings_radioSettings => 'Rádióbeállítások';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frekvencia, teljesítmény, szórási tényező';

  @override
  String get settings_radioSettingsUpdated => 'A rádió beállításai frissítve';

  @override
  String get settings_regionSettings => 'Régiók';

  @override
  String get settings_regionSettingsSubtitle => 'A mentett régiók kezelése';

  @override
  String get settings_regionEmptyExplanation =>
      'A tájak a megadott terület átjátszóira korlátozzák a flood üzeneteket. Töltse le őket a közeli átjátszókról, vagy adjon hozzá tájat név szerint.';

  @override
  String get settings_regionFetchFromRepeaters => 'Lekérés az átjátszókról';

  @override
  String get settings_regionDefault => 'Alapértelmezett táj';

  @override
  String get settings_regionDefaultSubtitle =>
      'Azok a csatornák használják, amelyeknek nincs saját tájuk';

  @override
  String get settings_regionDefaultNone => 'Nincs';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Rádió alapértelmezése ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Nincs táj (korlátlan)';

  @override
  String get settings_regionRadioDefault => 'A rádió alapértelmezett tája';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'A rádión van tárolva. A táj nélkül küldött flood üzenetekhez ezt használja, ebből az alkalmazásból és a rádióhoz csatlakozó bármely másik alkalmazásból is.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'A rádió alapértelmezett tája frissítve';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Nem sikerült frissíteni a rádió alapértelmezett tájat';

  @override
  String get settings_regionManagement_screenTitle => 'Régiók kezelése';

  @override
  String get settings_regionNameHint => 'Adja meg a régió nevét';

  @override
  String get settings_regionAddRegion => 'Régió hozzáadása';

  @override
  String get settings_regionFetchRegions => 'Régiók lekérése az átjátszóktól';

  @override
  String get settings_regionFetchRegionsFail => 'Nem található régió';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Ez a régió már hozzá van adva';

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
  String get settings_regionName => 'A régió neve';

  @override
  String get settings_regionDeleted => 'A régió törölve';

  @override
  String get settings_deleteRegion => 'Régió törlése';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Eltávolítja a(z) \"$region\" régiót a listából?';
  }

  @override
  String get settings_location => 'Hely';

  @override
  String get settings_locationSubtitle => 'GPS koordináták';

  @override
  String get settings_locationUpdated => 'A hely- és GPS-beállítások frissítve';

  @override
  String get settings_locationBothRequired =>
      'Adja meg a szélességi és hosszúsági fokokat is.';

  @override
  String get settings_locationInvalid =>
      'Érvénytelen szélesség vagy hosszúság.';

  @override
  String get settings_locationGPSEnable => 'GPS engedélyezése';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Lehetővé teszi a GPS számára a hely automatikus frissítését.';

  @override
  String get settings_locationIntervalSec => 'GPS intervallum (másodperc)';

  @override
  String get settings_locationIntervalInvalid =>
      'Az intervallumnak legalább 60 másodpercnek kell lennie, és kevesebbnek kell lennie 86 400 másodpercnél.';

  @override
  String get settings_latitude => 'Szélesség';

  @override
  String get settings_longitude => 'Hosszúság';

  @override
  String get settings_contactSettings => 'Névjegybeállítások';

  @override
  String get settings_contactSettingsSubtitle =>
      'A névjegyek hozzáadásának beállításai.';

  @override
  String get settings_privacyMode => 'Adatvédelmi mód';

  @override
  String get settings_privacyModeSubtitle =>
      'Név/hely elrejtése az advertekben';

  @override
  String get settings_privacyModeToggle =>
      'Kapcsolja be az adatvédelmi módot, hogy elrejtse nevét és tartózkodási helyét az advertekben.';

  @override
  String get settings_privacyModeEnabled => 'Az adatvédelmi mód engedélyezve';

  @override
  String get settings_privacyModeDisabled => 'Az adatvédelmi mód letiltva';

  @override
  String get settings_privacy => 'Adatvédelmi beállítások';

  @override
  String get settings_privacySubtitle =>
      'Szabályozza, hogy milyen információkat osztanak meg.';

  @override
  String get settings_privacySettingsDescription =>
      'Válassza ki, milyen információkat osszon meg eszköze másokkal.';

  @override
  String get settings_denyAll => 'Minden tiltása';

  @override
  String get settings_allowByContact =>
      'Csak az általam engedélyezett névjegyek';

  @override
  String get settings_allowAll => 'Minden engedélyezése';

  @override
  String get settings_telemetryBaseMode => 'Telemetriai alapmód';

  @override
  String get settings_telemetryLocationMode =>
      'Telemetriás helymeghatározási mód';

  @override
  String get settings_telemetryEnvironmentMode => 'Telemetriás környezeti mód';

  @override
  String get settings_telemetryPerContactHint =>
      'Ha engedélyezni szeretné a kapcsolatot, nyissa meg a csevegését, és válassza a menüben a Kapcsolati beállítások lehetőséget.';

  @override
  String get settings_advertLocation => 'Helyadat az advertben';

  @override
  String get settings_advertLocationSubtitle =>
      'Helyadat hozzáadása az adverthez.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatikus zero-hop advert GPS-frissítéskor';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Ha a GPS-helyzet megváltozik, zero-hop advertet küld (a „Helyadat az advertben” beállítás szükséges).';

  @override
  String get settings_multiAck => 'Multi-ACK';

  @override
  String get settings_multiAckSubtitle =>
      'További ACK-kat küld a jobb kézbesítés érdekében; több adásidőt igényel';

  @override
  String get settings_telemetryModeUpdated => 'Telemetriai mód frissítve';

  @override
  String get settings_actions => 'Műveletek';

  @override
  String get settings_export => 'Exportálás';

  @override
  String get settings_exportSubtitle =>
      'Névjegyek és átjátszók exportálása GPX-ként';

  @override
  String get settings_deleteAllPaths => 'Az összes útvonal törlése';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Törli a névjegyek összes helyi útvonaladatát. A csomóponton tárolt útvonalakat ez nem érinti.';

  @override
  String get settings_sendAdvertisement => 'Advert küldése';

  @override
  String get settings_sendAdvertisementSubtitle => 'Jelenlét sugárzása most';

  @override
  String get settings_advertisementSent => 'Advert elküldve';

  @override
  String get settings_syncTime => 'Idő szinkronizálása';

  @override
  String get settings_syncTimeSubtitle =>
      'Az eszköz órájának beállítása a telefon idejére';

  @override
  String get settings_timeSynchronized => 'Idő szinkronizálva';

  @override
  String get settings_refreshContacts => 'Névjegyek frissítése';

  @override
  String get settings_refreshContactsSubtitle =>
      'Névjegylista újratöltése az eszközről';

  @override
  String get settings_rebootDevice => 'Eszköz újraindítása';

  @override
  String get settings_rebootDeviceSubtitle => 'Indítsa újra a MeshCore eszközt';

  @override
  String get settings_rebootDeviceConfirm =>
      'Biztosan újra akarja indítani az eszközt? Megszakad a kapcsolat.';

  @override
  String get settings_debug => 'Hibakeresés';

  @override
  String get settings_companionDebugLog => 'Companion hibakeresési napló';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB parancsok, válaszok és nyers adatok';

  @override
  String get settings_appDebugLog => 'Alkalmazás hibakeresési naplója';

  @override
  String get settings_appDebugLogSubtitle => 'Alkalmazás hibakeresési üzenetei';

  @override
  String get settings_about => 'Az alkalmazásról';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) v$version';
  }

  @override
  String get settings_aboutLegalese => '2026 MeshCore nyílt forráskódú projekt';

  @override
  String get settings_aboutDescription =>
      'Nyílt forráskódú Flutter kliens MeshCore LoRa mesh hálózati eszközökhöz.';

  @override
  String get settings_aboutModDescription =>
      'Az «Advanced» módosítás az eredeti meshcore_open alapjain készült, és olyan változtatásokat tartalmaz, amelyeket az eredeti alkalmazás tárolójában javasoltak, vagy amelyek a felhasználási területre jellemzők, ezért nem pull requestként lettek beküldve.';

  @override
  String get settings_aboutModLink =>
      'Kiadások a Githubon: \nhttps://github.com/HDDen/meshcore-open/releases \nA módosítás csoportja Telegramon: \nhttps://t.me/mcoadvanced \nA módosítás webhelye: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS magassági adatok: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Név';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'Panel megnevezése';

  @override
  String get settings_infoStatus => 'Állapot';

  @override
  String get settings_infoBattery => 'Akkumulátor';

  @override
  String get settings_infoPublicKey => 'Nyilvános kulcs';

  @override
  String get settings_infoContactsCount => 'Névjegyek száma';

  @override
  String get settings_infoChannelCount => 'Csatornaszám';

  @override
  String get settings_infoFirmware => 'Firmware-verzió';

  @override
  String get settings_presets => 'Előbeállítások';

  @override
  String get settings_presetCustom => 'Egyéni';

  @override
  String get settings_radioMatchWarning =>
      'Az összes csomóponttal, amelyhez kapcsolódik, azonos frekvenciát, sávszélességet és SF-et kell használni. A kódolási arány (CR) eltérhet.';

  @override
  String get settings_frequency => 'Frekvencia (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid =>
      'Érvénytelen frekvencia (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Sávszélesség';

  @override
  String get settings_spreadingFactor => 'Szórási tényező';

  @override
  String get settings_codingRate => 'Kódolási sebesség';

  @override
  String get settings_txPower => 'TX teljesítmény (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min–$max dBm';
  }

  @override
  String get settings_txPowerInvalid =>
      'Érvénytelen TX teljesítmény (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Hálózaton kívüli ismétlés';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return '$freq MHz frekvencia beállítva a hálózaton kívüli ismétléshez';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Engedélyezze az eszköznek, hogy megismételje a mesh-csomagokat mások számára';

  @override
  String get settings_clientRepeatFreqWarning =>
      'A hálózaton kívüli ismétlés 433, 869.495 vagy 918 MHz frekvenciát igényel';

  @override
  String settings_error(String message) {
    return 'Hiba: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle =>
      'Kézi újraküldési késleltetés';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Hatással van a kimenő üzenetek duplikált megjelenítését megszüntető belső mechanizmusra is';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Kimenő csatorna-payload korlátozása, bájt';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'A korlát a szöveg mellett a küldő nevét is figyelembe veszi. Megfigyelhető, hogy egy bizonyos bájtszám felett a csomagismétlési visszaigazolások már nem továbbítódnak. Ez különösen BLE-kapcsolatoknál látható. A hozzávetőleges küszöb, amelynél a visszaigazolások még működnek, 139 bájt. TCP/USB esetén ez a határ körülbelül 150 bájt.';

  @override
  String get settings_quickAnswersTitle => 'Gyors válaszok';

  @override
  String get settings_quickAnswersSubtitle =>
      'Gyors válaszként kiválasztható kifejezések listája. Ezeket a névjegyekhez/csatornákhoz lehet rendelni a beállításaikban.';

  @override
  String get settings_quickAnswersAddText => 'Kérjük, adja meg a szöveget';

  @override
  String get settings_quickAnswersEditText => 'Válasz szerkesztése';

  @override
  String get settings_quickAnswersSelect =>
      'Ezeknek a válaszoknak az engedélyezése';

  @override
  String get settings_quickAnswersExists => 'Már létezik';

  @override
  String get settings_quickAnswersNotAdded =>
      'Ehhez a csevegéshez még nem adott hozzá gyors válaszokat!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Küldés kiválasztáskor';

  @override
  String get appSettings_title => 'Alkalmazásbeállítások';

  @override
  String get appSettings_appearance => 'Megjelenés';

  @override
  String get appSettings_theme => 'Téma';

  @override
  String get appSettings_themeSystem => 'Rendszer alapértelmezett';

  @override
  String get appSettings_themeLight => 'Világos';

  @override
  String get appSettings_themeDark => 'Sötét';

  @override
  String get appSettings_language => 'Nyelv';

  @override
  String get appSettings_languageSystem => 'Rendszer alapértelmezett';

  @override
  String get appSettings_languageEn => 'Angol';

  @override
  String get appSettings_languageFr => 'Français';

  @override
  String get appSettings_languageEs => 'Español';

  @override
  String get appSettings_languageDe => 'Deutsch';

  @override
  String get appSettings_languagePl => 'Polski';

  @override
  String get appSettings_languageSl => 'Slovenščina';

  @override
  String get appSettings_languagePt => 'Português (Brasil)';

  @override
  String get appSettings_languageIt => 'Italiano';

  @override
  String get appSettings_languageZh => '中文';

  @override
  String get appSettings_languageSv => 'Svenska';

  @override
  String get appSettings_languageNl => 'Nederlands';

  @override
  String get appSettings_languageSk => 'Slovenčina';

  @override
  String get appSettings_languageBg => 'Български';

  @override
  String get appSettings_languageRu => 'Русский';

  @override
  String get appSettings_languageUk => 'Українська';

  @override
  String get repeater_pathHashModeOption0 => '1 bájt';

  @override
  String get repeater_pathHashModeOption1 => '2 bájt';

  @override
  String get repeater_pathHashModeOption2 => '3 bájt';

  @override
  String get repeater_pathHashModeOption3 => '4 bájt';

  @override
  String get appSettings_enableMessageTracing => 'Üzenetkövetés engedélyezése';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Az üzenetek részletes útválasztási és időzítési metaadatainak megjelenítése';

  @override
  String get appSettings_enableTimeSeconds =>
      'Másodpercek megjelenítése az üzenetadatokban';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Billentyűzet elrejtése gomb megjelenítése';

  @override
  String get settings_pathHashModeHelper =>
      'Az elküldött flood csomagok útvonalában rögzített csomópontazonosító mérete: 1 bájt (256 azonosító, legfeljebb 64 ugrás), 2 bájt (65 ezer, legfeljebb 32 ugrás), 3 bájt (16 millió, legfeljebb 21 ugrás). A nagyobb azonosítók csökkentik az ütközéseket, de az v1.14-nél régebbi firmware-t futtató átjátszók eldobják a 2 vagy 3 bájtos azonosítókat tartalmazó csomagokat.';

  @override
  String settings_requiresFirmware(Object version) {
    return '$version vagy újabb firmware szükséges';
  }

  @override
  String get appSettings_channelMinHops =>
      'A csatornaüzenetek újraküldése, amíg elég messzék el';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Ha az üzenet nem érkezik vissza elég átjátszón keresztül, küldje el újra. Több adásidőt igényel.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Szükséges ugrások: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-szer',
      one: '1-szer',
    );
    return 'Legfeljebb $_temp0 újraküldés';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'A közeli különböző átjátszókat is számolja';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Szükséges közeli átjátszók: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count különböző közeli átjátszó',
      one: '1 közeli átjátszó',
    );
    return 'Az üzenetet elküldöttnek tekinti, ha $_temp0 továbbítja, még ha nem is hallja, hogy tovább halad.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Táj a ugrásszám mellett';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'A csatornaüzenet tája az ugrásszámmal azonos sorban jelenik meg, nem alatta.';

  @override
  String get appSettings_notifications => 'Értesítések';

  @override
  String get appSettings_enableNotifications => 'Értesítések engedélyezése';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Értesítések fogadása üzenetekről és advertekről';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Értesítési engedély megtagadva';

  @override
  String get appSettings_notificationsEnabled => 'Értesítések engedélyezve';

  @override
  String get appSettings_notificationsDisabled => 'Az értesítések letiltva';

  @override
  String get appSettings_messageNotifications => 'Üzenetértesítések';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Értesítés megjelenítése új üzenetek fogadásakor';

  @override
  String get appSettings_batteryOptimization => 'Háttérben futó tevékenység';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Állítsa be a MeshCore Open alkalmazást az akkumulátorbeállításokban a „Ne optimalizálja” értékre, hogy az üzenetek a háttérben is érkezzenek';

  @override
  String get appSettings_channelMessageNotifications =>
      'Csatorna üzenetek értesítései';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Értesítés megjelenítése csatornaüzenetek fogadásakor';

  @override
  String get appSettings_advertisementNotifications => 'Advert-értesítések';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Értesítés megjelenítése új csomópontok felfedezésekor';

  @override
  String get appSettings_messaging => 'Üzenetküldés';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Útvonal törlése a Max. újrapróbálkozásnál';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'A névjegy útvonalának visszaállítása 5 sikertelen küldési kísérlet után';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Az útvonalak 5 sikertelen újrapróbálkozás után törlődnek';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Az útvonalak nem törlődnek automatikusan';

  @override
  String get appSettings_autoRouteRotation => 'Automatikus útvonalváltás';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Ciklikus váltás a legjobb útvonalak és a flood mód között';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Az automatikus útvonalváltás engedélyezve';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Az automatikus útvonalváltás letiltva';

  @override
  String get appSettings_maxRouteWeight => 'Maximális útvonalsúly';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Maximális súly, amelyet egy útvonal a sikeres kézbesítésekből felhalmozhat';

  @override
  String get appSettings_initialRouteWeight => 'Az útvonal kezdeti súlya';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Kezdősúly az újonnan felfedezett utakhoz';

  @override
  String get appSettings_routeWeightSuccessIncrement => 'Siker súlynövekedés';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Sikeres kézbesítés után az útvonalhoz hozzáadott súly';

  @override
  String get appSettings_routeWeightFailureDecrement => 'Hiba súlycsökkentés';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Sikertelen kézbesítés után az útvonalról levont súly';

  @override
  String get appSettings_maxMessageRetries =>
      'Üzenet újrapróbálkozások maximális száma';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Az üzenet sikertelenként való megjelölése előtti újrapróbálkozások száma';

  @override
  String get appSettings_battery => 'Akkumulátor';

  @override
  String get appSettings_batteryChemistry => 'Akkumulátor kémia';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Beállítás eszközenként ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'A választáshoz csatlakozzon egy eszközhöz';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2 V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2 V)';

  @override
  String get appSettings_mapDisplay => 'Térkép megjelenítése';

  @override
  String get appSettings_showRepeaters => 'Átjátszók megjelenítése';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Az átjátszó csomópontok megjelenítése a térképen';

  @override
  String get appSettings_showChatNodes => 'Chat csomópontok megjelenítése';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'A csevegési csomópontok megjelenítése a térképen';

  @override
  String get appSettings_showOtherNodes => 'Más csomópontok megjelenítése';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Más csomóponttípusok megjelenítése a térképen';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Időszűrő';

  @override
  String get appSettings_timeFilterShowAll =>
      'Az összes csomópont megjelenítése';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Az elmúlt $hours óra csomópontjainak megjelenítése';
  }

  @override
  String get appSettings_mapTimeFilter => 'Térkép időszűrő';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Az alábbi időszakban felfedezett csomópontok megjelenítése:';

  @override
  String get appSettings_allTime => 'Teljes időszak';

  @override
  String get appSettings_lastHour => 'Utolsó óra';

  @override
  String get appSettings_last6Hours => 'Utolsó 6 óra';

  @override
  String get appSettings_last24Hours => 'Az elmúlt 24 óra';

  @override
  String get appSettings_lastWeek => 'Az elmúlt hét';

  @override
  String get appSettings_rasterTileSource => 'Raszteres csempeforrás';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia végpont';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API-kulcs';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'A Stadia Maps használatához kötelező';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Konfigurálva: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Adja meg a Stadia Maps API-kulcsát. Az alkalmazás ezt használja raszteres csempekérésekhez.';

  @override
  String get appSettings_offlineMapCache => 'Offline térképgyorsítótár';

  @override
  String get appSettings_unitsTitle => 'Egységek';

  @override
  String get appSettings_unitsMetric => 'Metrikus (m/km)';

  @override
  String get appSettings_unitsImperial => 'Birodalmi (ft/mi)';

  @override
  String get appSettings_noAreaSelected => 'Nincs kiválasztott terület';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Kijelölt terület (nagyítás $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Hibakeresés';

  @override
  String get appSettings_appDebugLogging =>
      'Alkalmazások hibakeresési naplózása';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'A hibaelhárításhoz naplózza az alkalmazás hibakeresési üzeneteit';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Alkalmazások hibakeresési naplózása engedélyezve';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Az alkalmazáshibakeresési naplózás letiltva';

  @override
  String get contacts_title => 'Névjegyek';

  @override
  String get contacts_noContacts => 'Még nincsenek névjegyek';

  @override
  String get contacts_contactsWillAppear =>
      'A névjegyek akkor jelennek meg, amikor az eszközök advertet küldenek';

  @override
  String get contacts_unread => 'Nem olvasott';

  @override
  String get contacts_searchContactsNoNumber => 'Névjegyek keresése...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Keresés $number$str névjegy között...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Keresés $number$str kedvenc között...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Keresés $number$str felhasználó között...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Keresés $number$str átjátszó között...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Keresés $number$str szobaszerver között...';
  }

  @override
  String get contacts_noUnreadContacts => 'Nincsenek olvasatlan névjegyek';

  @override
  String get contacts_noContactsFound => 'Nem található névjegy vagy csoport';

  @override
  String get contacts_storageFull =>
      'A csomópont névjegytárhelye megtelt. Új csomópontokat nem lehet hozzáadni, amíg nem távolít el névjegyeket.';

  @override
  String get contacts_deleteContact => 'Névjegy törlése';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Eltávolítja a(z) $contactName névjegyet?';
  }

  @override
  String get contacts_removeFromContacts => 'Eltávolítás a névjegyek közül';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName átkerül a Felfedezett kapcsolatok közé. A csevegési előzmények törlődnek.';
  }

  @override
  String get contacts_keepChatHistory => 'A csevegés előzményeinek megőrzése';

  @override
  String get contacts_remove => 'Eltávolítás';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Közelben felfedezve ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Azok a csomópontok, amelyeket a rádió hall, de még nem adt hozzá, a Felfedezett kapcsolatok listáján szerepelnek';

  @override
  String get contacts_manageRepeater => 'Átjátszó kezelése';

  @override
  String get contacts_requestRegions => 'Régiók lekérése';

  @override
  String get contacts_manageRoom => 'Szobaszerver kezelése';

  @override
  String get contacts_roomLogin => 'Szobaszerver bejelentkezés';

  @override
  String get contacts_openChat => 'Csevegés megnyitása';

  @override
  String get contacts_editGroup => 'Csoport szerkesztése';

  @override
  String get contacts_deleteGroup => 'Csoport törlése';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Eltávolítja a következőt: \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Új csoport';

  @override
  String get contacts_newGroupDescription =>
      'Csatornákat/névjegyeket egy mappába von össze';

  @override
  String get contacts_moreOptions => 'További lehetőségek';

  @override
  String get contacts_searchOpen => 'Névjegyek keresése';

  @override
  String get contacts_searchClose => 'Keresés bezárása';

  @override
  String get contacts_groupName => 'Csoport neve';

  @override
  String get contacts_groupNameRequired => 'A csoportnév megadása kötelező';

  @override
  String get contacts_groupNameReserved => 'Ez a csoportnév fenntartva';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'A \"$name\" csoport már létezik';
  }

  @override
  String get contacts_filterContacts => 'Névjegyek szűrése...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Egyetlen névjegy sem felel meg a szűrőnek';

  @override
  String get contacts_noMembers => 'Nincsenek tagok';

  @override
  String get contacts_lastSeenNow => 'nemrég';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 óra';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours óra';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 nap';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days nap';
  }

  @override
  String get contact_info => 'Elérhetőségi adatok';

  @override
  String get contact_settings => 'Névjegy beállításai';

  @override
  String get contact_telemetry => 'Telemetria';

  @override
  String get contact_lastSeen => 'Utoljára látott';

  @override
  String get contact_clearChat => 'Csevegés törlése';

  @override
  String get contact_clearChatConfirm => 'Törli az üzeneteket a csevegésből?';

  @override
  String get contact_teleBase => 'Telemetriai bázis';

  @override
  String get contact_teleBaseSubtitle =>
      'Az akkumulátor töltöttségi szintjének és az alapvető telemetria megosztásának engedélyezése';

  @override
  String get contact_teleLoc => 'Telemetriás hely';

  @override
  String get contact_teleLocSubtitle =>
      'Helyadatok megosztásának engedélyezése';

  @override
  String get contact_teleEnv => 'Telemetriai környezet';

  @override
  String get contact_teleEnvSubtitle =>
      'A környezetérzékelő adatainak megosztásának engedélyezése';

  @override
  String get channels_title => 'Csatornák';

  @override
  String get channels_noChannelsConfigured =>
      'Nincsenek konfigurálva csatornák';

  @override
  String get channels_addPublicChannel => 'Nyilvános csatorna hozzáadása';

  @override
  String get channels_searchChannels => 'Csatornák keresése...';

  @override
  String get channels_noChannelsFound => 'Nem található csatorna';

  @override
  String channels_channelIndex(int index) {
    return 'Csatorna $index';
  }

  @override
  String get channels_public => 'Nyilvános';

  @override
  String channels_via(String path) {
    return 'ezen keresztül: $path';
  }

  @override
  String get channels_private => 'Magán';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Csatlakozás meglévőhöz';

  @override
  String get channels_addSectionCreate => 'Új létrehozása';

  @override
  String get channels_dragToReorder => 'Húzza az átrendezéshez';

  @override
  String get channels_editChannel => 'Csatorna szerkesztése';

  @override
  String get channels_muteChannel => 'Némítás, kivéve az említéseket';

  @override
  String get channels_unmuteChannel => 'Csatorna némításának feloldása';

  @override
  String get channels_deleteChannel => 'Csatorna törlése';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Törli a következőt: \"$name\"? Ezt nem lehet visszavonni.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Nem sikerült törölni a \"$name\" csatornát';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'A \"$name\" csatorna törölve';
  }

  @override
  String get channels_addChannel => 'Csatorna hozzáadása';

  @override
  String get channels_channelIndexLabel => 'Csatorna indexe';

  @override
  String get channels_channelName => 'Csatorna neve';

  @override
  String get channels_usePublicChannel => 'Nyilvános csatorna használata';

  @override
  String get channels_standardPublicPsk => 'Normál nyilvános PSK';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Véletlenszerű PSK generálása';

  @override
  String get channels_enterChannelName => 'Kérjük, adja meg a csatorna nevét';

  @override
  String get channels_pskMustBe32Hex =>
      'A PSK-nak 32 hexadecimális karakterből kell állnia';

  @override
  String channels_channelAdded(String name) {
    return 'A \"$name\" csatorna hozzáadva';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Csatorna szerkesztése $index';
  }

  @override
  String get channels_smazCompression => 'SMAZ tömörítés';

  @override
  String get channels_cyr2latCompression => 'Cyr2Lat tömörítés';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Küldéskor egyes cirill karaktereket latin karakterekre cserél.';

  @override
  String get channels_mcotxtCompression => 'MCOtxt tömörítés';

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat beállítás';

  @override
  String get channels_cyr2latSettingsSubheading => 'A helyettesítők listája';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Szerkessze a karaktercsere JSON-konfigurációját';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON cseretérkép';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Érvénytelen JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'A \"$name\" csatorna frissítve';
  }

  @override
  String get channels_changeWidgetColor => 'Widget színe';

  @override
  String get channels_changeWidgetTextColor => 'A widget szövegének színe';

  @override
  String get channels_changeGroupEmpty => 'Itt egyelőre üres';

  @override
  String get channels_allowOrderingInGroup =>
      'Csatornák rendezésének engedélyezése a csoporton belül';

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat profil hozzáadása';

  @override
  String get settings_cyr2latProfileName => 'Profil neve';

  @override
  String get settings_cyr2latProfileNameEmpty => 'A profilnév nem lehet üres';

  @override
  String get settings_cyr2latProfileAdded => 'A profil sikeresen hozzáadva';

  @override
  String get settings_cyr2latProfileUpdated => 'A profil sikeresen frissítve';

  @override
  String get settings_cyr2latProfileEdit => 'Szerkessze a Cyr2Lat profilt';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat profil törlése';

  @override
  String get settings_cyr2latProfileDeleted => 'A profil sikeresen törölve';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Biztos benne, hogy törölni kívánja a(z) \"$name\" profilt?';
  }

  @override
  String get settings_mcmpTextLimit => 'MCMP szövegbeillesztési korlát';

  @override
  String get settings_sendingDelayForCancellation =>
      'Küldési késleltetés visszavonáshoz';

  @override
  String get settings_useSendingDelay => 'Küldési késleltetés használata';

  @override
  String get chat_cancelSend => 'küldés megszakítása';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Ezeken a csatornákon az üzeneteket biztosan kézbesítettnek tekinti';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'A felsorolt csatornákra küldött üzenetek a csomópont visszaigazolásának megvárása és újraküldések nélkül mennek ki.';

  @override
  String get channels_publicChannelAdded => 'Nyilvános csatorna hozzáadva';

  @override
  String get channels_sortBy => 'Rendezés';

  @override
  String get channels_sortManual => 'Kézi';

  @override
  String get channels_sortAZ => 'A-Z';

  @override
  String get channels_sortLatestMessages => 'Legújabb üzenetek';

  @override
  String get channels_sortUnread => 'Nem olvasott';

  @override
  String get channels_createPrivateChannel =>
      'Hozzon létre egy privát csatornát';

  @override
  String get channels_createPrivateChannelDesc => 'Titkos kulccsal biztosítva.';

  @override
  String get channels_joinPrivateChannel =>
      'Csatlakozzon egy privát csatornához';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Adjon meg kézzel egy titkos kulcsot.';

  @override
  String get channels_joinPublicChannel =>
      'Csatlakozzon a nyilvános csatornához';

  @override
  String get channels_joinPublicChannelDesc =>
      'Bárki csatlakozhat ehhez a csatornához.';

  @override
  String get channels_joinHashtagChannel =>
      'Csatlakozzon egy hashtag-csatornához';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Bárki csatlakozhat a hashtag csatornákhoz.';

  @override
  String get channels_scanQrCode => 'QR-kód beolvasása';

  @override
  String get channels_scanQrCodeComingSoon => 'Hamarosan';

  @override
  String get channels_enterHashtag => 'Írja be a hashtaget';

  @override
  String get channels_hashtagHint => 'például #csapat';

  @override
  String get channels_hashtagMcoaHint =>
      'A nagybetűk és a „_” csak MCOa-ban támogatottak';

  @override
  String channels_regionSetTo(String region) {
    return 'Régió: $region';
  }

  @override
  String get channels_regionNotSet => 'Régió: nincs';

  @override
  String get channels_regionSelect_Title => 'Régió hozzárendelése';

  @override
  String get channels_clearRegion => 'Régió törlése';

  @override
  String get channels_regionDefaultSuffix => '(alapértelmezett)';

  @override
  String get channels_regionRadioDefaultSuffix => '(rádió alapértelmezése)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Ez a rádió a táj nélküli flood üzeneteket az alapértelmezett tájában küldi: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'A csatorna flood üzeneteit csak a kiválasztott táj átjátszói továbbítják.';

  @override
  String get channels_regionEmpty => 'Még nincsenek tájak.';

  @override
  String get channels_manageRegions => 'Tájak kezelése';

  @override
  String get chat_noMessages => 'Még nincsenek üzenetek';

  @override
  String get chat_sendMessage => 'Üzenet küldése';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Üzenet küldése a következő címre: $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'A kezdéshez küldjön üzenetet';

  @override
  String get chat_originalMessageNotFound => 'Az eredeti üzenet nem található';

  @override
  String chat_replyingTo(String name) {
    return 'Válasz erre: $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Válasz erre: $name';
  }

  @override
  String get chat_location => 'Hely';

  @override
  String get chat_typeMessage => 'Írjon be egy üzenetet...';

  @override
  String get chat_futureTimestampWarning =>
      'Az üzenet időpontja a jövőben van, ezért a feladó órája hibás lehet. Az érkezés sorrendjében látható.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Az üzenet túl hosszú (max. $maxBytes bájt).';
  }

  @override
  String get chat_messageCopied => 'Üzenet másolva';

  @override
  String get chat_messageDeleted => 'Üzenet törölve';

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
  String get chat_retryingMessage => 'Üzenet újrapróbálkozása';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Újraküldés előtt várjon $seconds másodpercet';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Újrapróbálkozás $current/$max';
  }

  @override
  String get chat_sendGif => 'GIF küldése';

  @override
  String get chat_shareMyLocation => 'Saját helyem megosztása';

  @override
  String get chat_noRadioLocation => 'A rádiónak nincs beállított helye';

  @override
  String get chat_removeGif => 'GIF eltávolítása';

  @override
  String get chat_cancelReply => 'Válasz visszavonása';

  @override
  String get chat_receivedGif => 'GIF érkezett';

  @override
  String get chat_reply => 'Válasz';

  @override
  String get chat_addReaction => 'Reakció hozzáadása';

  @override
  String get chat_me => 'Én';

  @override
  String get emojiCategorySmileys => 'Hangulatjelek';

  @override
  String get emojiCategoryGestures => 'Gesztusok';

  @override
  String get emojiCategoryHearts => 'Szívek';

  @override
  String get emojiCategoryObjects => 'Objektumok';

  @override
  String get gifPicker_title => 'Válasszon egy GIF-et';

  @override
  String get gifPicker_searchHint => 'GIF-ek keresése...';

  @override
  String get gifPicker_poweredBy => 'Üzemeltető: GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Nem található GIF';

  @override
  String get gifPicker_failedLoad => 'Nem sikerült betölteni a GIF-eket';

  @override
  String get gifPicker_failedSearch => 'Nem sikerült a GIF-ek keresése';

  @override
  String get gifPicker_noInternet => 'Nincs internet kapcsolat';

  @override
  String get debugLog_appTitle => 'Alkalmazás hibakeresési naplója';

  @override
  String get debugLog_bleTitle => 'BLE hibakeresési napló';

  @override
  String get debugLog_copyLog => 'Napló másolása';

  @override
  String get debugLog_clearLog => 'Napló törlése';

  @override
  String get debugLog_copied => 'Hibakeresési napló másolva';

  @override
  String get debugLog_bleCopied => 'BLE napló másolva';

  @override
  String get debugLog_noEntries => 'Még nincsenek hibakeresési naplók';

  @override
  String get debugLog_enableInSettings =>
      'Engedélyezze az alkalmazás hibakeresési naplózását a beállításokban';

  @override
  String get debugLog_frames => 'Keretek';

  @override
  String get debugLog_rawLogRx => 'Nyers Log-RX';

  @override
  String get debugLog_noBleActivity => 'Még nincs BLE tevékenység';

  @override
  String debugFrame_length(int count) {
    return 'Keret hossza: $count bájt';
  }

  @override
  String debugFrame_command(String value) {
    return 'Parancs: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Szöveges üzenet keret:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Cél PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Időbélyeg: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Jelzők: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Szöveg típusa: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Egyszerű';

  @override
  String debugFrame_text(String text) {
    return '- Szöveg: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hex dump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ugrás',
      one: 'ugrás',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Távolítsa el az útvonalat';

  @override
  String get chat_noPathHistoryYet =>
      'Még nincs úttörténet.\nÜzenet küldése utak felfedezéséhez.';

  @override
  String get chat_pathCleared =>
      'Útvonal törölve. A következő üzenet újra felfedezi az útvonalat.';

  @override
  String get chat_fullPath => 'Teljes útvonal';

  @override
  String get routing_title => 'Útválasztás';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => 'Kézi';

  @override
  String get routing_modeAutoHint =>
      'Automatikusan kiválasztja a legjobb ismert útvonalat, és flood módot használ, ha egy sem ismert.';

  @override
  String get routing_modeFloodHint =>
      'Minden átjátszón keresztül sugároz. A legmegbízhatóbb, de több adásidőt használ.';

  @override
  String get routing_modeManualHint =>
      'Mindig pontosan az Ön által megadott útvonalon küld.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Jelenlegi útvonal';

  @override
  String get routing_directNoHops => 'Közvetlen – nincs átjátszó ugrás';

  @override
  String get routing_noPathYet =>
      'Még nincs útvonal. A következő üzenet flood módban megy ki, amíg nem sikerül útvonalat felderíteni.';

  @override
  String get routing_floodBroadcast => 'Sugárzás minden átjátszón keresztül';

  @override
  String get routing_editPath => 'Útvonal szerkesztése';

  @override
  String get routing_forgetPath => 'Útvonal elfelejtése';

  @override
  String get routing_knownPaths => 'Ismert utak';

  @override
  String get routing_knownPathsHint => 'Koppintson egy útvonalra a váltáshoz.';

  @override
  String get routing_inUse => 'Használatban';

  @override
  String get routing_qualityStrong => 'Erős első ugrás';

  @override
  String get routing_qualityGood => 'Jó első ugrás';

  @override
  String get routing_qualityFair => 'Elfogadható első ugrás';

  @override
  String get routing_qualityWorked => 'Már kézbesített';

  @override
  String get routing_qualityFlood => 'Floodon keresztül hallott';

  @override
  String get routing_qualityUntested => 'Nem tesztelt';

  @override
  String routing_lastWorked(String when) {
    return 'működött $when';
  }

  @override
  String get routing_neverWorked => 'soha nem erősítették meg';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes kézbesítve, $failures sikertelen';
  }

  @override
  String get routing_floodDelivery => 'Flood-kézbesítés';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Útvonal összeállítása';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count 64 ugrásból';
  }

  @override
  String get pathEditor_noHops =>
      'Még nincs ugrás. Koppintson az alábbi átjátszókra, ha sorrendben szeretné felvenni őket, vagy mentse ugrás nélkül a közvetlen küldéshez.';

  @override
  String get pathEditor_addHops => 'Ugrások hozzáadása sorrendben';

  @override
  String get pathEditor_searchRepeaters => 'Átjátszók keresése';

  @override
  String get pathEditor_advancedHex => 'Haladó: nyers hexadecimális útvonal';

  @override
  String get pathEditor_hexLabel => 'Hexadecimális előtagok';

  @override
  String get pathEditor_hexHelper =>
      'Két hexadecimális karakter ugrásonként, vesszővel elválasztva';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Érvénytelen: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximum 64 ugrás';

  @override
  String get pathEditor_usePath => 'Használja ezt az utat';

  @override
  String get pathEditor_removeHop => 'Távolítsa el az ugrást';

  @override
  String get pathEditor_unknownHop => 'Ismeretlen átjátszó';

  @override
  String get chat_pathSavedLocally =>
      'Helyben mentve. A szinkronizáláshoz csatlakozzon.';

  @override
  String get chat_pathDeviceConfirmed => 'Az eszköz megerősítette.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Az eszköz még nem erősítette meg.';

  @override
  String get chat_type => 'Típus';

  @override
  String get chat_path => 'Útvonal';

  @override
  String get chat_viewPathOnMap => 'Útvonal megtekintése a térképen';

  @override
  String get chat_publicKey => 'Nyilvános kulcs';

  @override
  String get chat_compressOutgoingMessages => 'A kimenő üzenetek tömörítése';

  @override
  String get chat_floodForced => 'Flood (kényszerített)';

  @override
  String get chat_directForced => 'Közvetlen (kényszerített)';

  @override
  String chat_hopsForced(int count) {
    return '$count ugrás (kényszerített)';
  }

  @override
  String get chat_floodAuto => 'Flood (automatikus)';

  @override
  String get chat_direct => 'Közvetlen';

  @override
  String get chat_poiShared => 'POI megosztva';

  @override
  String chat_unread(int count) {
    return 'Olvasatlan: $count';
  }

  @override
  String get chat_markAsUnread => 'Megjelölés olvasatlanként';

  @override
  String get chat_newMessages => 'Új üzenetek';

  @override
  String get chat_today => 'Ma';

  @override
  String get chat_yesterday => 'Tegnap';

  @override
  String get chat_openLink => 'Link megnyitása?';

  @override
  String get chat_openLinkConfirmation =>
      'Meg akarja nyitni ezt a hivatkozást a böngészőjében?';

  @override
  String get chat_open => 'Megnyitás';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Nem sikerült megnyitni a linket: $url';
  }

  @override
  String get chat_invalidLink => 'Érvénytelen linkformátum';

  @override
  String get map_title => 'Csomópont térkép';

  @override
  String get map_searchHint =>
      'Keresés a csomópont nevében vagy azonosítójában';

  @override
  String get map_activity => 'Tevékenység';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Legutóbbi';

  @override
  String get map_stale => 'Elavult';

  @override
  String get map_visible => 'Látható';

  @override
  String get map_hidden => 'Rejtett';

  @override
  String get map_centerOnNode => 'Középre a csomóponton';

  @override
  String get map_centerOnMe => 'Középre a saját helyemre';

  @override
  String get map_details => 'Részletek';

  @override
  String get map_noGps => 'Nincs GPS';

  @override
  String get map_noResults => 'Nincsenek megfelelő csomópontok';

  @override
  String get map_lineOfSight => 'Látóvonal';

  @override
  String get map_losScreenTitle => 'Látóvonal';

  @override
  String get map_noNodesWithLocation =>
      'Nincsenek helyadatokkal rendelkező csomópontok';

  @override
  String get map_noNodesLocationHint =>
      'Nincsenek friss helyzetű csomópontok. Bővítse az időszűrőt, vagy állítsa be a saját helyét a Beállításokban.';

  @override
  String get map_nodesNeedGps =>
      'A csomópontoknak meg kell osztaniuk GPS-koordinátáikat,\nhogy megjelenjenek a térképen';

  @override
  String map_nodesCount(int count) {
    return 'Csomópontok: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Jelölők: $count';
  }

  @override
  String get map_chat => 'Csevegés';

  @override
  String get map_repeater => 'Átjátszó';

  @override
  String get map_room => 'Szoba';

  @override
  String get map_sensor => 'Érzékelő';

  @override
  String get map_pinDm => 'Jelölő (DM)';

  @override
  String get map_pinPrivate => 'Jelölő (privát)';

  @override
  String get map_pinPublic => 'Jelölő (nyilvános)';

  @override
  String get map_lastSeen => 'Utoljára látott';

  @override
  String get map_disconnectConfirm =>
      'Biztosan bontani akarja a kapcsolatot ezzel az eszközzel?';

  @override
  String get map_from => 'Feladó';

  @override
  String get map_source => 'Forrás';

  @override
  String get map_flags => 'Jelzők';

  @override
  String get map_type => 'Típus';

  @override
  String get map_path => 'Útvonal';

  @override
  String get map_location => 'Hely';

  @override
  String get map_estLocation => 'Becsült hely';

  @override
  String get map_publicKey => 'Nyilvános kulcs';

  @override
  String get map_publicKeyPrefixHint => 'pl. ab12';

  @override
  String get map_shareMarkerHere => 'Jelölő megosztása itt';

  @override
  String get map_setAsMyLocation => 'Beállítás helyemként';

  @override
  String get map_pinLabel => 'Jelölő felirata';

  @override
  String get map_label => 'Címke';

  @override
  String get map_labelUpdateHint =>
      'Ha ugyanazt a címkét használja, mint korábban, a jelölő frissül a MeshCore Open-t használó címzetteknél.';

  @override
  String get map_pointOfInterest => 'Érdekes pont';

  @override
  String get map_sendToContact => 'Küldés névjegynek';

  @override
  String get map_sendToChannel => 'Küldés a csatornára';

  @override
  String get map_noChannelsAvailable => 'Nincs elérhető csatorna';

  @override
  String get map_publicLocationShare => 'Nyilvános helymegosztás';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Arra készül, hogy megosszon egy helyet itt: $channelLabel. Ez a csatorna nyilvános, és a PSK birtokában bárki láthatja.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Csatlakozzon egy eszközhöz a jelölők megosztásához';

  @override
  String get map_filterNodes => 'Csomópontok szűrése';

  @override
  String get map_nodeTypes => 'Csomópont típusok';

  @override
  String get map_chatNodes => 'Chat csomópontok';

  @override
  String get map_repeaters => 'Átjátszók';

  @override
  String get map_otherNodes => 'Egyéb csomópontok';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Átjátszókulcs-átfedések';

  @override
  String get map_keyPrefix => 'Kulcselőtag';

  @override
  String get map_filterByKeyPrefix => 'Szűrés kulcs előtagja szerint';

  @override
  String get map_publicKeyPrefix => 'Nyilvános kulcs előtagja';

  @override
  String get map_markers => 'Jelölők';

  @override
  String get map_showSharedMarkers => 'Megosztott jelölők megjelenítése';

  @override
  String get map_showGuessedLocations =>
      'Becsült csomóponthelyek megjelenítése';

  @override
  String get map_clusterNodes => 'Közeli csomópontok csoportosítása';

  @override
  String get map_groupChip => 'Csoportok';

  @override
  String get map_clusterNodesSubtitle =>
      'Kicsinyített nézetben a közeli csomópontok egyetlen számozott körként jelennek meg';

  @override
  String get map_showDiscoveryContacts => 'Felfedezési névjegyek megjelenítése';

  @override
  String get map_guessedLocation => 'Becsült hely';

  @override
  String get map_lastSeenTime => 'Utoljára látott időpont';

  @override
  String get map_sharedPin => 'Megosztott jelölő';

  @override
  String get map_sharedAt => 'Megosztva';

  @override
  String get map_joinRoom => 'Csatlakozás a szobához';

  @override
  String get map_manageRepeater => 'Átjátszó kezelése';

  @override
  String get map_manageServer => 'Kiszolgáló kezelése';

  @override
  String get map_tapToAdd =>
      'Érintse meg a csomópontokat, vagy írjon be ide egy hash-t, hogy hozzáadja őket az útvonalhoz.';

  @override
  String get map_runTrace => 'Útvonal-nyomkövetés indítása';

  @override
  String get map_runTraceWithReturnPath =>
      'Visszatérés ugyanazon az útvonalon.';

  @override
  String get map_removeLast => 'Utolsó eltávolítása';

  @override
  String get map_pathTraceCancelled => 'Útvonal-nyomkövetés megszakítva.';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'Az útvonalnak a célátjátszóval kell végződnie.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Indítás';

  @override
  String get map_wardriveStop => 'Leállítás';

  @override
  String get map_wardriveZeroHopDiscovery => 'Zero-hop felderítés';

  @override
  String get map_wardriveDiscoverySent =>
      'Wardrive felderítési kérés elküldve.';

  @override
  String get map_wardriveUploadCancelled => 'Wardrive feltöltés megszakítva.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive felderítés sikertelen: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Kérések: $requests  Válaszok: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Utolsó kérés: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'Telefon GPS: még nincs frissítve';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'Telefon GPS: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'Telefon GPS: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Még nincs felderítési válasz.';

  @override
  String get map_wardriveDataTooltip => 'Wardrive adatok';

  @override
  String get map_wardriveUploadData => 'Adatok feltöltése';

  @override
  String get map_wardriveManageUploadSites => 'Feltöltési helyek kezelése';

  @override
  String get map_wardriveAutoUpload => 'Automatikus feltöltés';

  @override
  String get map_wardriveReUpload => 'Feltöltés újra';

  @override
  String get map_wardriveScreenWakelock => 'Képernyő ébren tartása';

  @override
  String get map_wardriveExport => 'Exportálás';

  @override
  String get map_wardriveImport => 'Importálás';

  @override
  String get map_wardriveAutoDiscovery => 'Automatikus felderítés';

  @override
  String get map_wardriveSecondsSuffix => 'mp';

  @override
  String get map_wardriveSamplesNoNew => 'Nincs új minta a feltöltéshez';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Mentett minták: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Automatikus felderítés: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Minta mentése: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Lefedettségi cellák: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'A lefedettség részletessége';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Válassza ki a lefedettségi blokkok méretét (méret = a blokk oldala):';

  @override
  String get map_wardriveCoverageRegional => 'Regionális';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 km (pontosság 4)';

  @override
  String get map_wardriveCoverageCity => 'Városi szint';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 km (pontosság 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Városrész';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle =>
      '~1,2 km (pontosság 6)';

  @override
  String get map_wardriveCoverageStreet => 'Utcaszint';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 m (pontosság 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Épületszint';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 m (pontosság 8)';

  @override
  String get map_wardriveAutoUploadEnabled =>
      'Automatikus feltöltés bekapcsolva.';

  @override
  String get map_wardriveAutoUploadDisabled =>
      'Automatikus feltöltés kikapcsolva.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Nincs feltölthető wardrive minta.';

  @override
  String get map_wardriveUploadingSamples => 'Minták feltöltése...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Feltöltés ide: $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return '$current/$total. csomag';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return '$sent/$total küldése';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Cél: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Kapcsolatra várakozás';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Kapcsolat létrejött, feltöltés';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Adatok feltöltve, szerver feldolgoz';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'A szerver feldolgozta az adatokat, válasz: $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'A feltöltés túllépte az időkorlátot; ennél a helynél elküldöttként jelölve';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Szerverhiba: $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Feltöltési hiba: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Wardrive feltöltés sikertelen: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Feltöltés kész';

  @override
  String get map_wardriveUploadResults => 'Feltöltési eredmények';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return '$count minta feltöltve';
  }

  @override
  String get map_wardriveSelectUploadSites =>
      'Válassza ki a feltöltési helyeket:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Nincs feltöltési hely beállítva';

  @override
  String get map_wardriveAddSite => 'Hely hozzáadása';

  @override
  String get map_wardriveUploadSitesUpdated => 'Feltöltési helyek frissítve.';

  @override
  String get map_wardriveAddUploadSite => 'Feltöltési hely hozzáadása';

  @override
  String get map_wardriveEditUploadSite => 'Feltöltési hely szerkesztése';

  @override
  String get map_wardriveNameLabel => 'Név';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Feltöltési csomagméret';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Adjon meg $min és $max közötti értéket';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess =>
      'Időtúllépés sikeresnek vétele';

  @override
  String get map_wardriveNameRequired => 'A név kötelező';

  @override
  String get map_wardriveNameExists => 'Ez a név már létezik';

  @override
  String get map_wardriveValidUrlRequired => 'Érvényes URL szükséges';

  @override
  String get map_wardriveDeleteSite => 'Hely törlése';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return 'Törli ezt: „$name”?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Nincs exportálható wardrive minta.';

  @override
  String get map_wardriveExportShareText => 'meshcore-open wardrive minták';

  @override
  String get map_wardriveSamplesExported =>
      'Wardrive minták JSON-fájlba exportálva.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Wardrive exportálás sikertelen: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Wardrive minták importálása';

  @override
  String get map_wardriveImportHint =>
      'Illessze be ide az exportált wardrive JSON-t';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Nem lett új wardrive minta importálva.';

  @override
  String map_wardriveSamplesImported(int count) {
    return '$count wardrive minta importálva.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Wardrive importálás sikertelen: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear => 'Nincs törölhető wardrive minta.';

  @override
  String get map_wardriveClearSamplesTitle => 'Törli a wardrive mintákat?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Ez $count mentett mintát töröl erről az eszközről.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive minták törölve.';

  @override
  String get map_wardriveRepNoLocation =>
      'Az átjátszó nem adta meg a helyzetét';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Várjon $seconds másodpercet az újrapróbálkozás előtt';
  }

  @override
  String get map_wardriveFollowMe => 'Kövesse a helyzetemet';

  @override
  String get map_wardriveDeleteBlock => 'Blokk törlése';

  @override
  String get map_wardriveInBackground => 'Futtatás a háttérben';

  @override
  String get map_wardriveContinuousGPS => 'Folyamatos GPS-helymeghatározás';

  @override
  String get map_wardriveShowRepeaterCoverage =>
      'Lefedettségi blokkok megjelenítése';

  @override
  String get map_wardriveHideRepeaterCoverage =>
      'Lefedettségi blokkok elrejtése';

  @override
  String get mapCache_title => 'Offline térképgyorsítótár';

  @override
  String get mapCache_selectAreaFirst =>
      'Válassza ki a gyorsítótárba helyezendő területet';

  @override
  String get mapCache_noTilesToDownload =>
      'Ehhez a területhez nem lehet letölteni csempét';

  @override
  String get mapCache_downloadTilesTitle => 'Csempe letöltése';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return '$count csempe letöltése offline használatra?';
  }

  @override
  String get mapCache_downloadAction => 'Letöltés';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count csempe gyorsítótárazva';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded csempe gyorsítótárazva ($failed sikertelen)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Offline gyorsítótár törlése';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Eltávolítja az összes gyorsítótárazott térképcsempét?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline gyorsítótár törölve';

  @override
  String get mapCache_noAreaSelected => 'Nincs kiválasztott terület';

  @override
  String get mapCache_cacheArea => 'Gyorsítótár terület';

  @override
  String get mapCache_useCurrentView => 'Az aktuális nézet használata';

  @override
  String get mapCache_zoomRange => 'Zoom tartomány';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Becsült csempék: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Letöltve $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Csempék letöltése';

  @override
  String get mapCache_clearCacheButton => 'Törölje a gyorsítótárat';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Sikertelen letöltések: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Gyorsítótárazott csempék';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Gyorsítótárazott csempék összegzése';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Az offline tömeges letöltés le van tiltva ehhez: $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Az offline tömeges letöltés ehhez a forráshoz ebben az alkalmazáskonfigurációban le van tiltva: $source.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Forrás: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Gyorsítótárazott csempék a forráshoz: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'A kijelölt területen/nagyításon gyorsítótárazva: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Hozzávetőleges gyorsítótár-méret: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'É $north, D $south, K $east, Ny $west';
  }

  @override
  String get time_justNow => 'Éppen most';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes perce';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours órája';
  }

  @override
  String time_daysAgo(int days) {
    return '$days napja';
  }

  @override
  String get time_hour => 'óra';

  @override
  String get time_hours => 'óra';

  @override
  String get time_day => 'nap';

  @override
  String get time_days => 'nap';

  @override
  String get time_week => 'hét';

  @override
  String get time_weeks => 'hét';

  @override
  String get time_month => 'hónap';

  @override
  String get time_months => 'hónap';

  @override
  String get time_minutes => 'perc';

  @override
  String get time_allTime => 'Teljes időszak';

  @override
  String get dialog_disconnect => 'Leválasztás';

  @override
  String get dialog_disconnectConfirm =>
      'Biztosan bontani akarja a kapcsolatot ezzel az eszközzel?';

  @override
  String get login_repeaterLogin => 'Átjátszó bejelentkezés';

  @override
  String get login_roomLogin => 'Szobaszerver bejelentkezés';

  @override
  String get login_password => 'Jelszó';

  @override
  String get login_enterPassword => 'Adja meg a jelszót';

  @override
  String get login_showPassword => 'Jelszó megjelenítése';

  @override
  String get login_hidePassword => 'Jelszó elrejtése';

  @override
  String get login_savePassword => 'Jelszó mentése';

  @override
  String get login_savePasswordSubtitle =>
      'A jelszó biztonságosan lesz tárolva ezen az eszközön';

  @override
  String get login_repeaterDescription =>
      'Az adminisztrátori jelszó hozzáférést ad a beállításokhoz és a CLI-hez. A vendégjelszó (vagy üres mező) csak az állapot megtekintését engedi.';

  @override
  String get login_roomDescription =>
      'Adja meg a szoba jelszavát a vendég vagy adminisztrátori hozzáféréshez.';

  @override
  String get login_advanced => 'Fejlett';

  @override
  String get login_routing => 'Útválasztás';

  @override
  String get login_routingMode => 'Útválasztási mód';

  @override
  String get login_autoUseSavedPath =>
      'Automatikus (mentett útvonal használata)';

  @override
  String get login_forceFloodMode => 'Kényszerített flood mód';

  @override
  String get login_managePaths => 'Útvonalak kezelése';

  @override
  String get login_login => 'Bejelentkezés';

  @override
  String login_attempt(int current, int max) {
    return 'Kísérlet $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Sikertelen bejelentkezés: $error';
  }

  @override
  String get login_failedMessage =>
      'Sikertelen bejelentkezés. Vagy hibás a jelszó, vagy az átjátszó nem érhető el.';

  @override
  String get common_reload => 'Újratöltés';

  @override
  String get common_clearSearch => 'Keresés törlése';

  @override
  String get path_currentPathLabel => 'Jelenlegi útvonal';

  @override
  String get path_noRepeatersFound =>
      'Nem található átjátszó vagy szobaszerver.';

  @override
  String get repeater_management => 'Átjátszók kezelése';

  @override
  String get room_management => 'Szobaszerver-kezelés';

  @override
  String get repeater_guest => 'Átjátszó információ';

  @override
  String get room_guest => 'Szobaszerver információ';

  @override
  String get repeater_managementTools => 'Kezelőeszközök';

  @override
  String get repeater_guestTools => 'Vendégeszközök';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'VENDÉG';

  @override
  String get repeater_status => 'Állapot';

  @override
  String get repeater_statusSubtitle =>
      'Tekintse meg az átjátszó állapotát, a statisztikákat és a szomszédokat';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Tekintse meg az érzékelők telemetriáját és a rendszerstatisztikát';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Parancsok küldése az átjátszónak';

  @override
  String get repeater_neighbors => 'Szomszédok';

  @override
  String get repeater_neighborsSubtitle =>
      'Tekintse meg a zero-hop szomszédokat.';

  @override
  String get repeater_settings => 'Beállítások';

  @override
  String get repeater_settingsSubtitle => 'Állítsa be az átjátszó paramétereit';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Óra szinkronizálás bejelentkezés után';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'A „clock sync” parancs automatikus küldése sikeres bejelentkezés után';

  @override
  String get repeater_statusTitle => 'Átjátszó állapota';

  @override
  String get repeater_routingMode => 'Útválasztási mód';

  @override
  String get repeater_refresh => 'Frissítés';

  @override
  String get repeater_statusRequestTimeout =>
      'Az állapotkérés túllépte az időkorlátot.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Hiba az állapot betöltésekor: $error';
  }

  @override
  String get repeater_systemInformation => 'Rendszerinformációk';

  @override
  String get repeater_battery => 'Akkumulátor';

  @override
  String get repeater_clockAtLogin => 'Óra (bejelentkezéskor)';

  @override
  String get repeater_uptime => 'Üzemidő';

  @override
  String get repeater_queueLength => 'Sor hossza';

  @override
  String get repeater_debugFlags => 'Hibakeresési jelzők';

  @override
  String get repeater_radioStatistics => 'Rádióstatisztika';

  @override
  String get repeater_lastRssi => 'Utolsó RSSI';

  @override
  String get repeater_lastSnr => 'Utolsó SNR';

  @override
  String get repeater_noiseFloor => 'Zajpadló';

  @override
  String get repeater_txAirtime => 'TX adásidő';

  @override
  String get repeater_rxAirtime => 'RX adásidő';

  @override
  String get repeater_chanUtil => 'Csatornahasználat';

  @override
  String get repeater_packetStatistics => 'Csomagstatisztika';

  @override
  String get repeater_sent => 'Elküldve';

  @override
  String get repeater_received => 'Fogadva';

  @override
  String get repeater_duplicates => 'Ismétlődések';

  @override
  String get repeater_packetErrors => 'Csomaghibák';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days nap $hoursó ${minutes}p ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Összesen: $total, Flood: $flood, Közvetlen: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Összesen: $total, Flood: $flood, Közvetlen: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Közvetlen: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Összesen: $total';
  }

  @override
  String get repeater_settingsTitle => 'Átjátszó beállításai';

  @override
  String get repeater_basicSettings => 'Alapbeállítások';

  @override
  String get repeater_repeaterName => 'Átjátszó neve';

  @override
  String get repeater_repeaterNameHelper => 'Az átjátszó megjelenítési neve';

  @override
  String get repeater_adminPassword => 'Admin jelszó';

  @override
  String get repeater_adminPasswordHelper => 'Teljes hozzáférési jelszó';

  @override
  String get repeater_guestPassword => 'Vendégjelszó';

  @override
  String get repeater_guestPasswordHelper =>
      'Csak olvasható hozzáférési jelszó';

  @override
  String get repeater_radioSettings => 'Rádióbeállítások';

  @override
  String get repeater_frequencyMhz => 'Frekvencia (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX teljesítmény';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Sávszélesség';

  @override
  String get repeater_spreadingFactor => 'Szórási tényező';

  @override
  String get repeater_codingRate => 'Kódolási sebesség';

  @override
  String get repeater_locationSettings => 'Helybeállítások';

  @override
  String get repeater_latitude => 'Szélesség';

  @override
  String get repeater_latitudeHelper => 'Tizedes fokok (pl. 37,7749)';

  @override
  String get repeater_longitude => 'Hosszúság';

  @override
  String get repeater_longitudeHelper => 'Tizedes fokok (pl. -122,4194)';

  @override
  String get repeater_features => 'Funkciók';

  @override
  String get repeater_packetForwarding => 'Csomagtovábbítás';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Az átjátszó csomagtovábbításának engedélyezése';

  @override
  String get repeater_guestAccess => 'Vendég hozzáférés';

  @override
  String get repeater_guestAccessSubtitle =>
      'Csak olvasási hozzáférés engedélyezése a vendégek számára';

  @override
  String get repeater_privacyMode => 'Adatvédelmi mód';

  @override
  String get repeater_privacyModeSubtitle =>
      'Név/hely elrejtése az advertekben';

  @override
  String get repeater_advertisementSettings => 'Advert-beállítások';

  @override
  String get repeater_localAdvertInterval => 'Helyi advert-intervallum';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String get repeater_floodAdvertInterval => 'Flood advert-intervallum';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours óra';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Titkosított advert-intervallum';

  @override
  String get repeater_dangerZone => 'Veszélyzóna';

  @override
  String get repeater_rebootRepeater => 'Átjátszó újraindítása';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Indítsa újra az átjátszó eszközt';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Biztosan újraindítja ezt az átjátszót?';

  @override
  String get repeater_regenerateIdentityKey => 'Identitáskulcs újragenerálása';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Új nyilvános/privát kulcspár létrehozása';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Ez új identitást generál az átjátszó számára. Folytatja?';

  @override
  String get repeater_eraseFileSystem => 'Fájlrendszer törlése';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formázza meg az átjátszó fájlrendszerét';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'FIGYELMEZTETÉS: Ezzel törli az átjátszón lévő összes adatot. Ezt nem lehet visszavonni!';

  @override
  String get repeater_eraseSerialOnly =>
      'A törlés csak soros konzolon érhető el.';

  @override
  String repeater_commandSent(String command) {
    return 'Parancs elküldve: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Hiba a parancs küldésekor: $error';
  }

  @override
  String get repeater_confirm => 'Erősítse meg';

  @override
  String get repeater_settingsSaved => 'A beállítások sikeresen elmentve';

  @override
  String get repeater_rxGain => 'Megnövelt RX-erősítés';

  @override
  String get repeater_rxGainHelper =>
      'Nagyobb érzékenység, nagyobb áramfelvétel (csak SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Frissítse a megnövelt RX-erősítést';

  @override
  String get repeater_multiAcks => 'Multi-ACK';

  @override
  String get repeater_multiAcksSubtitle =>
      'Nyugtázza az üzeneteket több úton a jobb kézbesítés érdekében';

  @override
  String get repeater_refreshMultiAcks => 'Többszörös ACK-ek frissítése';

  @override
  String get repeater_networkHealth => 'Hálózat állapota';

  @override
  String get repeater_loopDetect => 'Hurokérzékelés';

  @override
  String get repeater_loopDetectHelper =>
      'Az útválasztási huroknak tűnő flood-csomagok eldobása';

  @override
  String get repeater_loopDetectOff => 'Kikapcsolva';

  @override
  String get repeater_loopDetectMinimal => 'Minimális';

  @override
  String get repeater_loopDetectModerate => 'Mérsékelt';

  @override
  String get repeater_loopDetectStrict => 'Szigorú';

  @override
  String get repeater_dutyCycle => 'Üzemi ciklus';

  @override
  String get repeater_dutyCycleHelper => 'Az adásidő maximális százaléka';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Üzemeltető információ';

  @override
  String get repeater_ownerInfoHelper =>
      'Nyilvános metaadatok ehhez az átjátszóhoz';

  @override
  String get repeater_refreshOwnerInfo => 'Frissítse az operátor adatait';

  @override
  String get repeater_floodMax => 'Flood max. ugrásszám';

  @override
  String get repeater_floodMaxHelper =>
      'Egy flood-csomag által megtehető ugrások maximális száma (0-64)';

  @override
  String get repeater_advancedSettings => 'Haladó';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Hangológombok tapasztalt kezelőknek';

  @override
  String get repeater_pathHashMode => 'Útvonal hash mód';

  @override
  String get repeater_pathHashModeHelper =>
      'Az átjátszó azonosítójának mérete az általa küldött hirdetések útvonalaiban: 1 bájt (256 azonosító, legfeljebb 64 ugrás), 2 bájt (65 ezer azonosító, legfeljebb 32 ugrás), 3 bájt (16 millió azonosító, legfeljebb 21 ugrás). A továbbítást nem befolyásolja: a v1.14 vagy újabb átjátszók minden méretet továbbítanak, a régebbi firmware viszont eldobja a 2 vagy 3 bájtos azonosítójú csomagokat.';

  @override
  String get repeater_keySettings => 'A csomópont kulcsainak cseréje';

  @override
  String get repeater_keySettingsSubtitle =>
      'A nyilvános/privát kulcspár módosítása';

  @override
  String get repeater_prvKey => 'Privát kulcs';

  @override
  String get repeater_prvKeyHelper =>
      'Új privát kulcs — 128 karakteres hexadecimális karakterlánc.';

  @override
  String get repeater_generatePrvKey => 'Véletlenszerű kulcspár létrehozása';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'A kulcspár keresésének megszakítása';

  @override
  String get repeater_pubKey => 'Nyilvános kulcs';

  @override
  String get repeater_pubKeyHelper =>
      'Ez a létrehozott privát kulcshoz tartozó nyilvános kulcs. Közvetlenül nem állítható be.';

  @override
  String get repeater_pubKeyPrefix => 'Kívánt előtag';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Olyan nyilvános kulcs keresése, amely ezekkel a hexadecimális karakterekkel kezdődik. Várható próbálkozások száma: $tries.';
  }

  @override
  String get repeater_txDelay => 'Flood TX késleltetés';

  @override
  String get repeater_txDelayHelper =>
      'Az újraküldések közötti időköz flood-forgalomnál, a csomag adásidejének szorzójaként (0-2, alapértelmezett 0,5). Magasabb érték = kevesebb ütközés, de lassabb kézbesítés.';

  @override
  String get repeater_directTxDelay => 'Közvetlen TX késleltetés';

  @override
  String get repeater_directTxDelayHelper =>
      'Az újraküldések közötti időköz közvetlen (nem flood) forgalomnál, a csomag adásidejének szorzójaként (0-2, alapértelmezett 0,3).';

  @override
  String get repeater_intThresh => 'Interferencia küszöb';

  @override
  String get repeater_intThreshHelper =>
      'A rádió zajszint-kalibrációjának átadott küszöbérték, amely felett a rádió elutasítja az interferenciát. A 0 letiltja – csak akkor emelje, ha zajos sávban RX-hibákat lát.';

  @override
  String get repeater_agcResetInterval => 'AGC-visszaállítási intervallum';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Milyen gyakran kell visszaállítani a rádió automatikus erősítésszabályozását, hogy helyreálljon a beragadt erősítési állapotból. Másodpercben, 4 többszörösére lefelé kerekítve. A 0 letiltja az időszakos visszaállításokat.';

  @override
  String get repeater_actionsTitle => 'Műveletek';

  @override
  String get repeater_sendAdvert => 'Flood advert küldése';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Flood advert sugárzása a hálózaton keresztül';

  @override
  String get repeater_sendAdvertZeroHop => 'Zero-hop advert küldése';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Egyugrásos advert sugárzása (továbbítás nélkül)';

  @override
  String get repeater_clockSync => 'Óra szinkronizálása most';

  @override
  String get repeater_clockSyncSubtitle =>
      'A telefon idejének átküldése az átjátszóra';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action sikerült';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action sikertelen: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'A beállítások mentve – az érvénybe léptetéshez indítsa újra az átjátszót';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Néhány beállítás nem sikerült: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Hiba a beállítások mentésekor: $error';
  }

  @override
  String get repeater_refreshBasicSettings =>
      'Frissítse az alapvető beállításokat';

  @override
  String get repeater_refreshRadioSettings => 'Frissítse a rádióbeállításokat';

  @override
  String get repeater_refreshTxPower => 'TX teljesítmény frissítése';

  @override
  String get repeater_refreshPacketForwarding => 'Csomagtovábbítás frissítése';

  @override
  String get repeater_refreshGuestAccess => 'Vendég hozzáférés frissítése';

  @override
  String get repeater_refreshPrivacyMode => 'Frissítse az adatvédelmi módot';

  @override
  String get repeater_refreshAll => 'Összes frissítése';

  @override
  String get repeater_settingsNotLoaded =>
      'A beállításokat még nem töltöttük le erről az átjátszóról.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Néhány beállítást nem sikerült betölteni. Az újrapróbálkozáshoz használja a frissítés gombokat.';

  @override
  String repeater_refreshed(String label) {
    return '$label frissítve';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Hiba a(z) $label frissítésekor';
  }

  @override
  String get repeater_cliTitle => 'Átjátszó CLI';

  @override
  String get repeater_debugNextCommand => 'Következő parancs hibakeresése';

  @override
  String get repeater_commandHelp => 'Parancs súgó';

  @override
  String get repeater_clearHistory => 'Törölje az előzményeket';

  @override
  String get repeater_noCommandsSent => 'Még nem küldtek parancsot';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Írjon be egy parancsot alább, vagy használjon gyorsparancsokat';

  @override
  String get repeater_enterCommandHint => 'Írja be a parancsot...';

  @override
  String get repeater_previousCommand => 'Előző parancs';

  @override
  String get repeater_nextCommand => 'Következő parancs';

  @override
  String get repeater_enterCommandFirst => 'Először írjon be egy parancsot';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI parancskeret';

  @override
  String repeater_cliCommandError(String error) {
    return 'Hiba: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Név lekérése';

  @override
  String get repeater_cliQuickGetRadio => 'Rádió lekérése';

  @override
  String get repeater_cliQuickGetTx => 'TX lekérése';

  @override
  String get repeater_cliQuickNeighbors => 'Szomszédok';

  @override
  String get repeater_cliQuickVersion => 'Változat';

  @override
  String get repeater_cliQuickAdvertise => 'Advert küldése';

  @override
  String get repeater_cliQuickClock => 'Óra';

  @override
  String get repeater_cliQuickClockSync => 'Óra szinkronizálás';

  @override
  String get repeater_cliQuickDiscovery => 'Fedezze fel a szomszédokat';

  @override
  String get repeater_cliHelpAdvert => 'Advert-csomagot küld';

  @override
  String get repeater_cliHelpReboot =>
      'Újraindítja az eszközt. (megjegyzendő, hogy \"Időtúllépés\" jelenik meg, ami normális)';

  @override
  String get repeater_cliHelpClock =>
      'Megjeleníti az aktuális időt az eszköz órája szerint.';

  @override
  String get repeater_cliHelpPassword =>
      'Új rendszergazdai jelszót állít be az eszközhöz.';

  @override
  String get repeater_cliHelpVersion =>
      'Megmutatja az eszköz verzióját és a firmware fordításának dátumát.';

  @override
  String get repeater_cliHelpClearStats =>
      'Nullára állítja a különböző statisztikai számlálókat.';

  @override
  String get repeater_cliHelpSetAf => 'Beállítja az adásidő-tényezőt.';

  @override
  String get repeater_cliHelpSetTx =>
      'A LoRa adási teljesítményét dBm-ben állítja be. (az érvénybe léptetéshez újraindítás szükséges)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Engedélyezi vagy letiltja a csomópont átjátszó szerepét.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Szobaszerver) Ha \'on\', akkor az üres jelszavas bejelentkezés engedélyezett, de a szobába nem lehet bejegyzést küldeni. (csak olvasás)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Beállítja a bejövő flood-csomag ugrásainak maximális számát (ha >= max, a csomagot nem továbbítja)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Beállítja az interferencia küszöböt (DB-ben). Az alapértelmezett érték 14. Állítsa 0-ra a csatornainterferencia-érzékelés letiltásához.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Beállítja az automatikus erősítésszabályozó (AGC) alaphelyzetbe állításának intervallumát. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Engedélyezi vagy letiltja a „dupla ACK” funkciót.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Beállítja a helyi (zero-hop) advert-csomag küldésének időzítőintervallumát percben. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Beállítja a flood advert-csomag küldésének időzítőintervallumát órában. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Beállítja/frissíti a vendég jelszavát. (Átjátszók esetén a vendégbejelentkezés elküldheti a \"Statisztikák lekérése\" kérést)';

  @override
  String get repeater_cliHelpSetName => 'Beállítja az advertben küldött nevet.';

  @override
  String get repeater_cliHelpSetLat =>
      'Beállítja az advertben a térképhez küldött földrajzi szélességet (tizedes fokban).';

  @override
  String get repeater_cliHelpSetLon =>
      'Beállítja az advertben a térképhez küldött földrajzi hosszúságot (tizedes fokban).';

  @override
  String get repeater_cliHelpSetRadio =>
      'Teljesen új rádióparamétereket állít be, és elmenti őket a beállítások közé. Az érvénybe léptetéshez \"reboot\" parancs szükséges.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Beállítja a (kísérleti) bázist (az effektushoz > 1-nek kell lennie) a fogadott csomagok enyhe késleltetéséhez, a jelerősség/pontszám alapján. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Beállítja azt a tényezőt, amellyel a flood módú csomag adásidejét megszorozza, és egy véletlenszerű időrés-rendszerrel együtt késlelteti a továbbítását (az ütközések valószínűségének csökkentésére).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Ugyanaz, mint a txdelay, de véletlenszerű késleltetés alkalmazására a közvetlen módú csomagok továbbítására.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Híd engedélyezése/letiltása.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Állítsa be a késleltetést a csomagok újraküldése előtt.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Válassza ki, hogy a híd a fogadott vagy az elküldött csomagokat küldje-e újra.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Soros kapcsolat átviteli sebességének beállítása rs232 hidakhoz.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Állítsa be a hídtitkot espnow hidakhoz.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Egyéni tényezőt állít be a jelentett akkumulátorfeszültség beállításához (csak bizonyos kártyákon támogatott).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Ideiglenes rádióparamétereket állít be a megadott számú percre, majd visszaáll az eredeti rádióparaméterekre. (NEM menti a beállításokba).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Módosítja az ACL-t. Eltávolítja a megfelelő bejegyzést (pubkey előtag alapján), ha a „permissions” értéke nulla. Új bejegyzést ad hozzá, ha a pubkey-hex teljes hosszúságú, és jelenleg nincs az ACL-ben. Frissíti a bejegyzést a pubkey előtag egyeztetésével. Az engedélybitek firmware-szerepkörönként változnak, de az alsó 2 bit a következő: 0 (Vendég), 1 (Csak olvasható), 2 (Olvasás, írás), 3 (Adminisztrátor)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Lekérdezi a híd típusát: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Elindítja a csomagnaplózást a fájlrendszerbe.';

  @override
  String get repeater_cliHelpLogStop =>
      'Leállítja a csomagok naplózását a fájlrendszerbe.';

  @override
  String get repeater_cliHelpLogErase =>
      'Törli a csomagnaplókat a fájlrendszerből.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Megjeleníti a zero-hop adverteken keresztül hallott többi átjátszó csomópont listáját. Minden sor formátuma: id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Eltávolítja az első egyező bejegyzést (a pubkey előtag (hex) alapján) a szomszédok listájából.';

  @override
  String get repeater_cliHelpRegion =>
      '(csak soros porton) Felsorolja az összes meghatározott régiót és az aktuális flood-engedélyeket.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'MEGJEGYZÉS: ez egy speciális többparancsos hívás. Minden következő parancs egy régiónév (szóközökkel behúzva a szülőhierarchiát jelölve, legalább egy szóközzel). Üres sor/parancs küldésével megszűnik.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Régiót keres adott név előtaggal (vagy \"*\" a globális hatókörhöz). A válasz a következővel: \"-> régiónév (szülőnév) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Adott névvel rendelkező régiódefiníció hozzáadása vagy frissítése.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Eltávolítja a megadott nevű régiódefiníciót. (pontosan meg kell egyeznie, és nem lehetnek alárendelt régiók)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Beállítja az \'F\'lood engedélyt az adott régióhoz. (\"*\" a globális/örökölt hatókörre)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Eltávolítja az \'F\'lood engedélyt az adott régióhoz. (MEGJEGYZÉS: ebben a szakaszban NEM tanácsos ezt használni a globális/örökölt hatókörön!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Az aktuális „otthoni” régióval válaszol. (Még sehol nem alkalmazzák, a jövőre fenntartva)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Beállítja az „otthoni” régiót.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Megőrzi a régiólistát/leképezést a tárhelyen.';

  @override
  String get repeater_cliHelpGps =>
      'Megadja a GPS állapotát. Ha a GPS ki van kapcsolva, csak ennyit válaszol: off; ha be van kapcsolva, a válasz: on, status, fix, műholdak száma';

  @override
  String get repeater_cliHelpGpsOnOff =>
      'Be- vagy kikapcsolja a GPS tápellátását.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Szinkronizálja a csomópont idejét a gps órával.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Beállítja a csomópont pozícióját a gps koordinátákra és menti a beállításokat.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Megjeleníti, hogyan küldi a csomópont a helyadatot az advertekben:\n- none: az advertek nem tartalmaznak helyadatot\n- share: a GPS-helyzet megosztása (forrás: SensorManager)\n- prefs: a beállításokban tárolt hely küldése az advertekben';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Beállítja, hogyan küldje a csomópont a helyadatot az advertekben.';

  @override
  String get repeater_commandsListTitle => 'Parancslista';

  @override
  String get repeater_commandsListNote =>
      'MEGJEGYZÉS: a különféle \"set ...\" parancsokhoz van egy \"get ...\" parancs is.';

  @override
  String get repeater_general => 'Általános';

  @override
  String get repeater_settingsCategory => 'Beállítások';

  @override
  String get repeater_bridge => 'Híd';

  @override
  String get repeater_logging => 'Naplózás';

  @override
  String get repeater_neighborsRepeaterOnly => 'Szomszédok (csak átjátszó)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Régiókezelés (csak átjátszó)';

  @override
  String get repeater_regionNote =>
      'Régióparancsok kerültek bevezetésre a régiódefiníciók és engedélyek kezelésére.';

  @override
  String get repeater_gpsManagement => 'GPS kezelés';

  @override
  String get repeater_gpsNote =>
      'A gps parancs bevezetésre került a helyhez kapcsolódó témák kezeléséhez.';

  @override
  String get repeater_getCategory => 'Értékek lekérdezése';

  @override
  String get repeater_powerMgmt => 'Energiagazdálkodás';

  @override
  String get repeater_sensors => 'Érzékelők';

  @override
  String get repeater_cliHelpPowerOff =>
      'Kikapcsolja a készüléket. (nem várható válasz)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Visszaállítja az órát egy ismert kezdőidőpontra (epoch), és újraindítja az eszközt.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Zero-hop advertet küld (csak a közvetlen szomszédoknak).';

  @override
  String get repeater_cliHelpStartOta =>
      'Elindít egy vezeték nélküli firmware-frissítést a támogatott kártyákon.';

  @override
  String get repeater_cliHelpTime =>
      'Beállítja az eszköz óráját a megadott Unix-időre (az epoch óta eltelt másodpercek). Az óra nem tud visszafelé mozogni.';

  @override
  String get repeater_cliHelpBoard =>
      'Megmutatja a kártya gyártóját/hardver azonosítóját.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Csomópont-felderítési kérelmet küld a közeli szomszédoknak. (Csak átjátszó)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Megmutatja, hogy az energiatakarékos mód be vagy ki van-e kapcsolva.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Engedélyezi vagy letiltja az energiatakarékos módot (ahol támogatott).';

  @override
  String get repeater_cliHelpErase =>
      '(Csak soros) Formázza az eszköz fájlrendszerét. Törli az összes beállítást és névjegyet.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Beállítja a maximális megengedett átviteli munkaciklust százalékban (1-100). Belsőleg állítja be az adásidő-tényezőt.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Lecseréli az eszközazonosító privát kulcsot. Az érvénybe léptetéshez újraindítás szükséges. Új nyilvános kulcsot generál.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(csak SX126x) Be- vagy kikapcsolja a megnövelt RX-erősítést a jobb érzékenység érdekében, nagyobb áramfelvétel mellett.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Beállítja az advertekben szereplő, a tulajdonos elérhetőségét tartalmazó szöveget. Új sorhoz használja a \'|\' jelet.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Beállítja az útvonal-kivonat módot: az egyes ugrások kivonatából hány bájt kerül a csomópont által küldött flood csomagok útvonalába. 0 = 1 bájt, 1 = 2 bájt, 2 = 3 bájt.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Beállítja az útválasztási hurok észlelésének érzékenységét: off, minimal, moderate vagy strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Csak soros) Gyorsan beállítja csak a frekvenciát. Újraindítás szükséges. A teljes rádióparaméterekhez inkább a „set radio” parancsot használja.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Csak ESPNow híd) Beállítja a híd által használt WiFi csatornát (1-14).';

  @override
  String get repeater_cliHelpGetName =>
      'Megjeleníti a konfigurált csomópont nevét.';

  @override
  String get repeater_cliHelpGetRole =>
      'Megmutatja a firmware szerepkörét (Repeater, Room Server stb.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Megjeleníti az eszköz nyilvános kulcsát.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Csak soros) Az eszköz privát kulcsát mutatja. Kezelje titokként.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Megmutatja, hogy a csomagtovábbítás (átjátszó szerepkör) be vagy ki van-e kapcsolva.';

  @override
  String get repeater_cliHelpGetTx =>
      'Az aktuális TX teljesítményt mutatja dBm-ben.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Megjeleníti a beállított rádiófrekvenciát MHz-ben.';

  @override
  String get repeater_cliHelpGetRadio =>
      'A teljes rádióparamétereket mutatja: frekvencia, sávszélesség, szórási tényező, kódolási sebesség.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(csak SX126x) Megjeleníti az RX megnövelt erősítési állapotát.';

  @override
  String get repeater_cliHelpGetAf =>
      'Megmutatja az aktuális adásidő-tényezőt.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Megjeleníti az aktuális megengedett munkaciklust százalékban.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'A csatorna interferencia küszöbértékét mutatja dB-ben.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Az AGC-visszaállítási intervallumot mutatja másodpercben.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Megmutatja, hogy a dupla ACK mód be van-e kapcsolva (1) vagy ki (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Megmutatja, hogy a vendég csak olvasási hozzáférés engedélyezett-e.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Megjeleníti a helyi advert-intervallumot percben.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Megjeleníti a flood advert-intervallumot órában.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Megjeleníti a beállított vendégjelszót.';

  @override
  String get repeater_cliHelpGetLat =>
      'Megjeleníti a beállított szélességi fokot.';

  @override
  String get repeater_cliHelpGetLon => 'A beállított hosszúságot mutatja.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Az rxdelay alapértékét mutatja.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Megjeleníti a flood mód txdelay tényezőjét.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'A közvetlen módú txdelay tényezőt mutatja.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Megjeleníti a flood-csomagok maximális ugrásszámát.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Megjeleníti a tulajdonos kapcsolatfelvételi adatait.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Az útvonal-kivonat módot mutatja (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'A hurokérzékelés érzékenységét mutatja.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Csak soros) Felsorolja a hozzáférés-vezérlési bejegyzéseket az átjátszón.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Megmutatja, hogy a híd engedélyezve van-e.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'A híd késleltetését mutatja ms-ban.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Megmutatja, hogy a híd RX vagy TX csomagokat naplóz-e.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(csak RS232 híd) A híd adatátviteli sebességét mutatja.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(csak ESPNow híd) A híd WiFi csatornáját mutatja.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Csak ESPNow híd) Megjeleníti a híd megosztott titkát.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Csak NRF52) A rendszerbetöltő verzióját mutatja.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Az ADC szorzót mutatja (akkumulátor-feszültség skálázás).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Jelzi, hogy a kártya támogatja-e az energiagazdálkodást.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Az aktuális áramforrást mutatja: külső vagy akkumulátor.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Megmutatja a legutóbbi alaphelyzetbe állítás és leállítás okait.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Megmutatja a rendszerindítási akkumulátorfeszültséget mV-ban.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Kulcs segítségével beolvassa az egyéni szenzorbeállítást.';

  @override
  String get repeater_cliHelpSensorSet => 'Egyéni szenzorbeállítást ír.';

  @override
  String get repeater_cliHelpSensorList =>
      'Felsorolja az összes egyéni érzékelőbeállítást, oldalszámozással az opcionális kezdőindexből.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Megjeleníti az aktuális alapértelmezett régióhatókört.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Beállítja az alapértelmezett régióhatókört. A törléshez adja meg a \"<null>\" értéket.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Felsorolja azokat a régiókat, amelyek engedélyezik a flood-forgalmat.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Felsorolja azokat a régiókat, amelyek tiltják a flood-forgalmat.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Csak soros) Csomag szintű statisztikákat jelenít meg.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Csak soros) Rádióstatisztikák megjelenítése.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Csak soros) Az alapvető firmware-statisztikák megjelenítése.';

  @override
  String get telemetry_receivedData => 'Fogadott telemetriai adatok';

  @override
  String get telemetry_requestTimeout =>
      'A telemetriakérés túllépte az időkorlátot.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Hiba a telemetria betöltésekor: $error';
  }

  @override
  String get telemetry_noData => 'Nincsenek telemetriai adatok.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Csatorna $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Akkumulátor';

  @override
  String get telemetry_voltageLabel => 'Feszültség';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU hőmérséklet';

  @override
  String get telemetry_temperatureLabel => 'Hőmérséklet';

  @override
  String get telemetry_currentLabel => 'Áramerősség';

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
  String get telemetry_digitalInputLabel => 'Digitális bemenet';

  @override
  String get telemetry_digitalOutputLabel => 'Digitális kimenet';

  @override
  String get telemetry_analogInputLabel => 'Analóg bemenet';

  @override
  String get telemetry_analogOutputLabel => 'Analóg kimenet';

  @override
  String get telemetry_genericLabel => 'Általános érzékelő';

  @override
  String get telemetry_luminosityLabel => 'Fényesség';

  @override
  String get telemetry_presenceLabel => 'Jelenlét';

  @override
  String get telemetry_humidityLabel => 'Páratartalom';

  @override
  String get telemetry_accelerometerLabel => 'Gyorsulásmérő';

  @override
  String get telemetry_pressureLabel => 'Nyomás';

  @override
  String get telemetry_altitudeLabel => 'Magasság';

  @override
  String get telemetry_frequencyLabel => 'Frekvencia';

  @override
  String get telemetry_percentageLabel => 'Százalék';

  @override
  String get telemetry_concentrationLabel => 'Koncentráció';

  @override
  String get telemetry_powerLabel => 'Teljesítmény';

  @override
  String get telemetry_calculatedPowerLabel => 'Számított teljesítmény (U × I)';

  @override
  String get telemetry_distanceLabel => 'Távolság';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Irány';

  @override
  String get telemetry_timeLabel => 'Idő';

  @override
  String get telemetry_gyrometerLabel => 'Girométer';

  @override
  String get telemetry_colourLabel => 'Szín';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Kapcsoló';

  @override
  String get telemetry_polylineLabel => 'Vonallánc';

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
  String get telemetry_autoFetchQuantity => 'Kérések száma';

  @override
  String get telemetry_error => 'Nem sikerült lekérni az adatokat';

  @override
  String get neighbors_receivedData => 'Fogadott szomszédadatok';

  @override
  String get neighbors_requestTimedOut =>
      'A szomszédok lekérése túllépte az időkorlátot.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Hiba a szomszédok betöltésekor: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Az átjátszó szomszédai';

  @override
  String get neighbors_noData =>
      'A szomszédokról nem állnak rendelkezésre adatok.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Ismeretlen $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Hallva: $time ezelőtt';
  }

  @override
  String get channelPath_title => 'Csomag útvonala';

  @override
  String get channelPath_viewMap => 'Térkép megtekintése';

  @override
  String get channelPath_otherObservedPaths => 'Egyéb megfigyelt utak';

  @override
  String get channelPath_repeaterHops => 'Átjátszó-ugrások';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Megnövelt időkorlát az útvonalkövetéshez (10 mp × ugrások)';

  @override
  String get channelPath_noHopDetails =>
      'Ennél a csomagnál nincsenek megadva az ugrások részletei.';

  @override
  String get channelPath_messageDetails => 'Üzenet részletei';

  @override
  String get channelPath_senderLabel => 'Feladó';

  @override
  String get channelPath_timeLabel => 'Fogadás/létrehozás ideje';

  @override
  String get channelPath_repeatsLabel => 'Ismétlések';

  @override
  String channelPath_pathLabel(int index) {
    return '$index. útvonal';
  }

  @override
  String get channelPath_observedLabel => 'Megfigyelt';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Megfigyelt útvonal $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Nincsenek helyadatok';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Ismeretlen';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Közvetlen';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 / $total ugrás';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed / $total ugrás';
  }

  @override
  String get channelPath_mapTitle => 'Útvonal térkép';

  @override
  String get channelPath_noRepeaterLocations =>
      'Nincs elérhető átjátszó hely ehhez az útvonalhoz.';

  @override
  String channelPath_primaryPath(int index) {
    return '$index. útvonal (elsődleges)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Útvonal';

  @override
  String get channelPath_observedPathHeader => 'Megfigyelt útvonal';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Ehhez a csomaghoz nem állnak rendelkezésre ugrási részletek.';

  @override
  String get channelPath_unknownRepeater => 'Ismeretlen átjátszó';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Várakozás rádiós továbbításra, mp';

  @override
  String get community_title => 'Közösség';

  @override
  String get community_create => 'Közösség létrehozása';

  @override
  String get community_createDesc =>
      'Hozzon létre egy új közösséget, és ossza meg QR-kóddal.';

  @override
  String get community_join => 'Csatlakozás';

  @override
  String get community_joinTitle => 'Csatlakozás a közösséghez';

  @override
  String community_joinConfirmation(String name) {
    return 'Szeretne csatlakozni a(z) \"$name\" közösséghez?';
  }

  @override
  String get community_scanQr => 'Közösségi QR beolvasása';

  @override
  String get community_scanInstructions =>
      'Irányítsa a kamerát egy közösségi QR-kódra';

  @override
  String get community_showQr => 'QR-kód megjelenítése';

  @override
  String get community_publicChannel => 'Közösségi Nyilvános';

  @override
  String get community_hashtagChannel => 'Közösségi hashtag';

  @override
  String get community_name => 'Közösség neve';

  @override
  String get community_enterName => 'Adja meg a közösség nevét';

  @override
  String community_created(String name) {
    return 'A \"$name\" közösség létrehozva';
  }

  @override
  String community_joined(String name) {
    return 'Csatlakozott a \"$name\" közösséghez';
  }

  @override
  String get community_qrTitle => 'Közösség megosztása';

  @override
  String community_qrInstructions(String name) {
    return 'Olvassa be ezt a QR-kódot a(z) \"$name\" közösséghez való csatlakozáshoz';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'A közösségi hashtag csatornákhoz csak a közösség tagjai csatlakozhatnak';

  @override
  String get community_invalidQrCode => 'Érvénytelen közösségi QR-kód';

  @override
  String get community_alreadyMember => 'Már tag';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Ön már tagja a(z) \"$name\" közösségnek.';
  }

  @override
  String get community_addPublicChannel =>
      'Közösségi nyilvános csatorna hozzáadása';

  @override
  String get community_addPublicChannelHint =>
      'Nyilvános csatorna automatikus hozzáadása ehhez a közösséghez';

  @override
  String get community_noCommunities =>
      'Még nem csatlakozott egyetlen közösséghez sem';

  @override
  String get community_scanOrCreate =>
      'Olvassa be a QR-kódot, vagy hozzon létre egy közösséget a kezdéshez';

  @override
  String get community_manageCommunities => 'Közösségek kezelése';

  @override
  String get community_delete => 'Kilépés a közösségből';

  @override
  String community_deleteConfirm(String name) {
    return 'Kilép a(z) „$name” közösségből?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Ezzel $count csatornát és azok üzeneteit is törli.';
  }

  @override
  String community_deleted(String name) {
    return 'Kilépett a \"$name\" közösségből';
  }

  @override
  String get community_regenerateSecret => 'Titok újragenerálása';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Újragenerálja a titkos kulcsot a következőhöz: \"$name\"? A kommunikáció folytatásához minden tagnak be kell olvasnia az új QR-kódot.';
  }

  @override
  String get community_regenerate => 'Újragenerálás';

  @override
  String community_secretRegenerated(String name) {
    return 'Titok újra létrehozva a következőhöz: \"$name\"';
  }

  @override
  String get community_updateSecret => 'Frissítse a Titkot';

  @override
  String community_secretUpdated(String name) {
    return 'Titok frissítve a következőhöz: \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Olvassa be az új QR-kódot a „$name” titkának frissítéséhez';
  }

  @override
  String get community_addHashtagChannel => 'Közösségi hashtag hozzáadása';

  @override
  String get community_addHashtagChannelDesc =>
      'Adjon hozzá egy hashtag-csatornát ehhez a közösséghez';

  @override
  String get community_selectCommunity => 'Közösség kiválasztása';

  @override
  String get community_regularHashtag => 'Normál hashtag';

  @override
  String get community_regularHashtagDesc =>
      'Nyilvános hashtag (bárki csatlakozhat)';

  @override
  String get community_communityHashtag => 'Közösségi hashtag';

  @override
  String get community_communityHashtagDesc =>
      'Privát a közösség tagjai számára';

  @override
  String community_forCommunity(String name) {
    return '$name számára';
  }

  @override
  String get listFilter_tooltip => 'Szűrés és rendezés';

  @override
  String get listFilter_sortBy => 'Rendezés';

  @override
  String get listFilter_latestMessages => 'Legújabb üzenetek';

  @override
  String get listFilter_heardRecently => 'Nemrég hallott';

  @override
  String get listFilter_az => 'A-Z';

  @override
  String get listFilter_filters => 'Szűrők';

  @override
  String get listFilter_all => 'Összes';

  @override
  String get listFilter_favorites => 'Kedvencek';

  @override
  String get listFilter_addToFavorites => 'Hozzáadás a kedvencekhez';

  @override
  String get listFilter_removeFromFavorites => 'Eltávolítás a kedvencek közül';

  @override
  String get listFilter_removeFromWardrive =>
      'Figyelmen kívül hagyás a Wardrive-ban';

  @override
  String get listFilter_returnToWardrive => 'Figyelembevétel a Wardrive-ban';

  @override
  String get listFilter_users => 'Felhasználók';

  @override
  String get listFilter_repeaters => 'Átjátszók';

  @override
  String get listFilter_roomServers => 'Szobaszerverek';

  @override
  String get listFilter_unreadOnly => 'Csak olvasatlan';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Új csoport';

  @override
  String get pathTrace_you => 'Ön';

  @override
  String get pathTrace_failed => 'Az útvonal nyomon követése nem sikerült.';

  @override
  String get pathTrace_notAvailable => 'Útvonal nyomkövetés nem érhető el.';

  @override
  String get pathTrace_refreshTooltip => 'Útvonal-nyomkövetés frissítése.';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Az ugrás megerősítve, a visszhang nem hallható közvetlenül';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Egy vagy több ugrásnak nincs helyadata!';

  @override
  String get pathTrace_clearTooltip => 'Útvonal törlése.';

  @override
  String get losSelectStartEnd =>
      'Válassza ki a LOS kezdő és záró csomópontját.';

  @override
  String losRunFailed(String error) {
    return 'A rálátás ellenőrzése sikertelen: $error';
  }

  @override
  String get losClearAllPoints => 'Törölje az összes pontot';

  @override
  String get losRunToViewElevationProfile =>
      'Futtassa a LOS-t a magassági profil megtekintéséhez';

  @override
  String get losMenuTitle => 'LOS menü';

  @override
  String get losMenuSubtitle =>
      'Érintse meg a csomópontokat, vagy tartsa lenyomva a térképet az egyéni pontokhoz';

  @override
  String get losShowDisplayNodes => 'Megjelenítési csomópontok megjelenítése';

  @override
  String get losCustomPoints => 'Egyedi pontok';

  @override
  String losCustomPointLabel(int index) {
    return 'Egyéni $index';
  }

  @override
  String get losPointA => 'A pont';

  @override
  String get losPointB => 'B pont';

  @override
  String losAntennaA(String value, String unit) {
    return 'A antenna: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'B antenna: $value $unit';
  }

  @override
  String get losRun => 'Futtassa a LOS-t';

  @override
  String get losNoElevationData => 'Nincsenek magassági adatok';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, tiszta LOS, minimális szabad magasság $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, blokkolta: $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: ellenőrzés...';

  @override
  String get losStatusNoData => 'LOS: nincs adat';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total tiszta, $blocked blokkolva, $unknown ismeretlen';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Egy vagy több mintához nem állnak rendelkezésre magassági adatok.';

  @override
  String get losErrorInvalidInput =>
      'Érvénytelen pont- vagy magassági adatok a LOS-számításhoz.';

  @override
  String get losRenameCustomPoint => 'Egyéni pont átnevezése';

  @override
  String get losPointName => 'Pont neve';

  @override
  String get losShowPanelTooltip => 'LOS panel megjelenítése';

  @override
  String get losHidePanelTooltip => 'LOS panel elrejtése';

  @override
  String get losElevationAttribution =>
      'Magassági adatok: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Rádióhorizont';

  @override
  String get losLegendLosBeam => 'LOS-sugár';

  @override
  String get losLegendTerrain => 'Terep';

  @override
  String get losBlockedSpotsTitle => 'Blokkolt helyek';

  @override
  String get losBlockedSpotsHint =>
      'Koppintson egy blokkolt helyre, hogy kijelölje azt a térképen.';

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
  String get losSelectedObstructionTitle => 'Kiválasztott akadály';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Blokkolja: $obstruction $heightUnit, $distanceFromA A-tól és $distanceFromB B-től ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frekvencia';

  @override
  String get losFrequencyInfoTooltip => 'Tekintse meg a számítás részleteit';

  @override
  String get losFrequencyDialogTitle => 'Rádióhorizont számítás';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'A k=$baselineK értéktől kezdve $baselineFreq MHz-en a számítás az aktuális $frequencyMHz MHz-es sávhoz $kFactor értékre igazítja a k-tényezőt, amely meghatározza az ívelt rádióhorizont-határt.';
  }

  @override
  String get contacts_pathTrace => 'Útvonal-nyomkövetés';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace =>
      'Útvonal nyomkövetése az átjátszóhoz';

  @override
  String get contacts_repeaterPing => 'Átjátszó pingelése';

  @override
  String get contacts_roomPathTrace => 'Útvonal nyomkövetése a szobaszerverhez';

  @override
  String get contacts_roomPing => 'Szobaszerver pingelése';

  @override
  String get contacts_chatTraceRoute => 'Útvonal-nyomkövetés';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Útvonal nyomon követése ide: $name';
  }

  @override
  String get contacts_clipboardEmpty => 'A vágólap üres.';

  @override
  String get contacts_invalidAdvertFormat => 'Érvénytelen névjegyadatok';

  @override
  String get contacts_contactImported => 'A névjegy importálása megtörtént.';

  @override
  String get contacts_contactImportFailed =>
      'Nem sikerült importálni a névjegyet.';

  @override
  String get discoveredContacts_export => 'Felfedezett kapcsolatok exportálása';

  @override
  String get discoveredContacts_import => 'Felfedezett kapcsolatok importálása';

  @override
  String discoveredContacts_exported(String path) {
    return 'A felfedezett kapcsolatok exportálva ide: $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'A felfedezett kapcsolatok exportálása nem sikerült: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count felfedezett kapcsolat importálva.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Az importfájlban nem találhatók kapcsolatok.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Importálva: $imported, kihagyva már ismert: $skipped, olvashatatlan bejegyzés: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'A fájl nem felfedezett kapcsolatok exportja.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Az importfájl túl nagy (legfeljebb $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'A felfedezett kapcsolatok importálása nem sikerült: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero-hop advert';

  @override
  String get contacts_floodAdvert => 'Flood advert';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Saját «meshcore://» hivatkozás másolása';

  @override
  String get contacts_addContactFromClipboard =>
      'Névjegy hozzáadása «meshcore://» hivatkozásból a vágólapról';

  @override
  String get contacts_scanQrCode => 'QR-kód beolvasása';

  @override
  String get contacts_scanQrInstructions =>
      'Irányítsa a kamerát a MeshCore névjegy QR-kódjára';

  @override
  String get contacts_qrFromGallery => 'QR-kód beolvasása a galériából';

  @override
  String get contacts_noQrCodeFound =>
      'A kiválasztott képen nem található QR-kód.';

  @override
  String get contacts_qrGalleryFailed => 'A galéria nem nyitható meg.';

  @override
  String get contacts_ShareContact => 'Névjegy másolása a vágólapra';

  @override
  String get contacts_ShareContactZeroHop => 'Névjegy megosztása adverttel';

  @override
  String get contacts_zeroHopContactAdvertSent => 'Névjegy elküldve adverttel.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Nem sikerült elküldeni a névjegyet.';

  @override
  String get contacts_contactAdvertCopied => 'Az advert a vágólapra másolva.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Az advert vágólapra másolása nem sikerült.';

  @override
  String get notification_activityTitle => 'MeshCore tevékenység';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'üzenet',
      one: 'üzenet',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'csatornaüzenet',
      one: 'csatornaüzenet',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'új csomópont',
      one: 'új csomópont',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Új $contactType felfedezve';
  }

  @override
  String get notification_receivedNewMessage => 'Új üzenet érkezett';

  @override
  String get notification_sharedLocation => 'Helyzet megosztva';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Helyzet megosztva: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reakció: $emoji';
  }

  @override
  String get notification_sentGif => 'GIF elküldve';

  @override
  String get notification_sentImage => 'Kép elküldve';

  @override
  String get notification_actionReply => 'Válasz';

  @override
  String get notification_actionMarkRead => 'Megjelölés olvasottként';

  @override
  String get notification_actionMuteChannel => 'Csatorna némítása';

  @override
  String get notification_replyHint => 'Üzenet';

  @override
  String get notification_you => 'Ön';

  @override
  String get notification_replyFailedTitle => 'A válasz nem lett elküldve';

  @override
  String get notification_replyNotConnected =>
      'Nincs csatlakozás rádióhoz. Csatlakozzon újra a MeshCore Open alkalmazásban, és küldje el a választ újra.';

  @override
  String get notification_replyTooLong =>
      'A válasz túl hosszú ahhoz, hogy értesítésből küldhető legyen. Küldje el helyette a MeshCore Open alkalmazásból.';

  @override
  String get notification_replyUnavailable =>
      'Ez a beszélgetés már nincs a csatlakoztatott rádión.';

  @override
  String get notification_replySendFailed =>
      'Előfordulhat, hogy a válasz nem ment el. Ellenőrizze a MeshCore Open alkalmazásban, és próbálja újra.';

  @override
  String get notification_replyAppNotRunning =>
      'A MeshCore Open nem fut. Nyissa meg, és küldje el a választ újra.';

  @override
  String get settings_gpxExportRepeaters =>
      'Átjátszók / szobaszerver exportálása GPX-be';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exportálja az átjátszókat / szobaszervereket a hellyel GPX-fájlba.';

  @override
  String get settings_gpxExportContacts =>
      'Companion eszközök exportálása GPX-be';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'A helyadattal rendelkező companion eszközöket GPX-fájlba exportálja.';

  @override
  String get settings_gpxExportAll => 'Az összes névjegy exportálása a GPX-be';

  @override
  String get settings_gpxExportAllSubtitle =>
      'A hellyel rendelkező összes névjegyet GPX-fájlba exportálja.';

  @override
  String get settings_gpxExportSuccess => 'A GPX fájl sikeresen exportálva.';

  @override
  String get settings_gpxExportNoContacts =>
      'Nincsenek exportálandó névjegyek.';

  @override
  String get settings_gpxExportNotAvailable => 'Az Ön eszköze/OS nem támogatja';

  @override
  String get settings_gpxExportError => 'Hiba történt az exportálás során.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Átjátszók és szobaszerverek helyei';

  @override
  String get settings_gpxExportChat => 'Companion eszközök helyei';

  @override
  String get settings_gpxExportAllContacts => 'Az összes névjegy helye';

  @override
  String get settings_gpxExportShareText =>
      'A térképadatok a meshcore-openből exportálva';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open GPX térképadatok exportálása';

  @override
  String get snrIndicator_nearByRepeaters => 'Közeli átjátszók';

  @override
  String get snrIndicator_lastSeen => 'Utoljára látott';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Azok az átjátszók, amelyeket a rádió közvetlenül hallott, a legutóbb hallottak elöl.';

  @override
  String get snrIndicator_unknownRepeater => 'Ismeretlen átjátszó';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Ez az átjátszó még nincs a névjegyek között. Neve, helyzete és műveletei akkor jelennek meg, amikor a rádió megkapja a hirdetését.';

  @override
  String get contactsSettings_title => 'Névjegyek beállításai';

  @override
  String get contactsSettings_autoAddTitle => 'Automatikus felfedezés';

  @override
  String get contactsSettings_otherTitle =>
      'Egyéb, névjegyekkel kapcsolatos beállítások';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Felhasználók automatikus hozzáadása';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Engedélyezze a companion eszköz számára, hogy automatikusan hozzáadja a felfedezett felhasználókat.';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Átjátszók automatikus hozzáadása';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Engedélyezze a companion eszköz számára, hogy automatikusan hozzáadja a felfedezett átjátszókat.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Szobaszerverek automatikus hozzáadása';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Engedélyezze a companion eszköz számára, hogy automatikusan hozzáadja a felfedezett szobaszervereket.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Érzékelők automatikus hozzáadása';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Engedélyezze a companion eszköz számára a felfedezett érzékelők automatikus hozzáadását.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'A legrégebbi felülírása';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Amikor a névjegylista megtelik, a legrégebbi, nem kedvenc névjegy lecserélődik.';

  @override
  String get discoveredContacts_Title => 'Felfedezett névjegyek hozzáadása';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Felfedezett kapcsolatok eltávolítása';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Ha engedélyezve van, az alkalmazás eltávolítja a legrégebbi felfedezett kapcsolatokat, amint a felfedezési lista eléri a(z) $limit bejegyzéses korlátot.';
  }

  @override
  String get discoveredContacts_noMatching => 'Nincsenek megfelelő névjegyek';

  @override
  String get discoveredContacts_searchHint =>
      'Keresés a talált névjegyek között';

  @override
  String get discoveredContacts_contactAdded => 'Névjegy hozzáadva';

  @override
  String get discoveredContacts_addContact => 'Névjegy hozzáadása';

  @override
  String get discoveredContacts_copyContact => 'Névjegy másolása a vágólapra';

  @override
  String get discoveredContacts_deleteContact =>
      'A felfedezett névjegy törlése';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Törölje az összes felfedezett névjegyet';

  @override
  String get discoveredContacts_discoverDevices => 'Eszközök felfedezése';

  @override
  String get discoveredContacts_requestName => 'Név lekérése';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Nem sikerült lekérni az átjátszó nevét';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Nem sikerült felfedezni az eszközöket: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Biztosan törli az összes felfedezett névjegyet?';

  @override
  String get discoveredContacts_scan => 'Közeli csomópontok keresése';

  @override
  String get discoveredContacts_scanTitle => 'Közeli csomópontok';

  @override
  String get discoveredContacts_scanExplanation =>
      'Felkéri a közvetlen rádiótávolságon belüli csomópontokat, hogy azonosítsák magukat. Az átjátszók és az érzékelők válaszolnak. A szobaszerverek és a kísérők általában nem.';

  @override
  String get discoveredContacts_scanning => 'Keresés…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count csomópont található',
      one: '1 csomópont található',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Egy csomópont sem válaszolt. Az átjátszók korlátozzák a válaszok gyakoriságát, ezért próbálja újra egy perc múlva.';

  @override
  String get discoveredContacts_scanAgain => 'Keresés újra';

  @override
  String get discoveredContacts_scanFailed =>
      'Nem sikerült elküldeni a keresési kérést.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Jel: $snr dB · ők $remoteSnr dB-lel hallottak minket';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Már a kapcsolatok között';

  @override
  String get discoveredContacts_scanNameLater =>
      'A neve a következő hirdetése után jelenik meg';

  @override
  String get chat_sendCooldown =>
      'Kérjük, várjon egy pillanatot, mielőtt újra elküldi.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Ugrás a legrégebbi olvasatlanra';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Olvasatlan üzeneteket tartalmazó csevegés megnyitásakor a legutóbbi helyett az első olvasatlan üzenethez görget.';

  @override
  String get appSettings_languageHu => 'Magyar';

  @override
  String get appSettings_languageJa => 'Japán';

  @override
  String get appSettings_languageKo => 'Koreai';

  @override
  String get radioStats_tooltip => 'Rádió és mesh statisztika';

  @override
  String get radioStats_screenTitle => 'Rádió statisztika';

  @override
  String get radioStats_sectionSignal => 'Jel';

  @override
  String get radioStats_sectionAirtime => 'Műsoridő';

  @override
  String get radioStats_notConnected =>
      'Csatlakozzon egy eszközhöz a rádióstatisztikák megtekintéséhez.';

  @override
  String get radioStats_firmwareTooOld =>
      'A rádióstatisztikákhoz v8-as vagy újabb companion firmware szükséges.';

  @override
  String get radioStats_waiting => 'Várakozás az adatokra…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Zajszint: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Utolsó RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Utolsó SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'TX adásidő (összesen): $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'RX adásidő (összesen): $seconds s';
  }

  @override
  String get radioStats_chartCaption => 'Zajszint (dBm) a legutóbbi mintákban.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Zajszint: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Rádióstatisztikák lekérése…';

  @override
  String get radioStats_settingsTile => 'Rádió statisztika';

  @override
  String get radioStats_settingsSubtitle => 'Zajszint, RSSI, SNR és adásidő';

  @override
  String get translation_title => 'Fordítás';

  @override
  String get translation_enableTitle => 'Fordítás engedélyezése';

  @override
  String get translation_enableSubtitle =>
      'Fordítsa le a bejövő üzeneteket, és engedélyezze a küldés előtti fordítást.';

  @override
  String get translation_composerTitle => 'Küldés előtt fordítsa le';

  @override
  String get translation_composerSubtitle =>
      'Az üzenetszerkesztő fordítási ikonjának alapértelmezett állapotát szabályozza.';

  @override
  String get translation_autoIncomingTitle =>
      'A bejövő üzenetek automatikus fordítása';

  @override
  String get translation_autoIncomingSubtitle =>
      'Automatikusan lefordítja az üzeneteket értesítésekhez, csevegéshez vagy csatornához.';

  @override
  String get translation_translateMessage => 'Üzenet fordítása';

  @override
  String get translation_targetLanguage => 'Célnyelv';

  @override
  String get translation_useAppLanguage => 'Használja az alkalmazás nyelvét';

  @override
  String get translation_downloadedModelLabel => 'Letöltött modell';

  @override
  String get translation_presetModelLabel =>
      'Előre beállított Hugging Face modell';

  @override
  String get translation_manualUrlLabel => 'Kézi modell URL';

  @override
  String get translation_downloadModel => 'Modell letöltése';

  @override
  String get translation_downloading => 'Letöltés...';

  @override
  String get translation_working => 'Folyamatban...';

  @override
  String get translation_stop => 'Leállítás';

  @override
  String get translation_mergingChunks =>
      'Letöltött darabok egyesítése a végső fájlba...';

  @override
  String get translation_downloadedModels => 'Letöltött modellek';

  @override
  String get translation_deleteModel => 'Modell törlése';

  @override
  String get translation_modelDownloaded => 'Fordítási modell letöltve.';

  @override
  String get translation_downloadStopped => 'A letöltés leállt.';

  @override
  String translation_downloadFailed(String error) {
    return 'Letöltés sikertelen: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Először adja meg a modell URL-jét.';

  @override
  String get scanner_linuxPairingShowPin => 'PIN-kód megjelenítése';

  @override
  String get scanner_linuxPairingHidePin => 'PIN elrejtése';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth párosítási PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Írja be a $deviceName PIN-kódját (ha nincs, hagyja üresen).';
  }

  @override
  String get translation_messageTranslation => 'Üzenet fordítás';

  @override
  String get translation_translateBeforeSending => 'Küldés előtt fordítsa le';

  @override
  String get translation_composerEnabledHint =>
      'Az üzeneteket elküldés előtt lefordítják.';

  @override
  String get translation_composerDisabledHint =>
      'Üzeneteket küldhet az eredeti gépelt nyelven.';

  @override
  String translation_translateTo(String language) {
    return 'Fordítás erre a nyelvre: $language';
  }

  @override
  String get translation_translationOptions => 'Fordítási lehetőségek';

  @override
  String get translation_systemLanguage => 'Rendszer nyelve';

  @override
  String get background_serviceTitle => 'MeshCore fut';

  @override
  String get background_serviceText => 'A csomópont kapcsolatának fenntartása';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Törölve $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Nem sikerült törölni: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Nem sikerült frissíteni a csatornát: $error';
  }

  @override
  String get channels_mcmpCompression => 'MCMP tömörítés';

  @override
  String get channels_mcmpCompressionDescription =>
      'mesh-compressor modell használata';

  @override
  String get channels_copyPath => 'Üzenet útvonalának másolása';

  @override
  String get channels_copyPathExtended =>
      'Üzenet útvonalának másolása (bővített)';

  @override
  String get channels_copiedPath => 'Az üzenet útvonala másolva';

  @override
  String get channels_copyPathFailed =>
      'Az üzenet útvonalát nem sikerült másolni';

  @override
  String get settings_copyMsgPathTitle =>
      'Az üzenetútvonal másolásának beállítása';

  @override
  String get settings_copyMsgPathDscr =>
      'A csatornaüzenet útvonalinformációit összeállító sablon szerkesztése';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Sablon szerkesztése';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Használja a helyettesítő sablonokat:\n%hopInd% - az ugrás sorszáma\n%hopKey% - az ugrás kulcsa\n%hopName% - az ugrás neve\n%collisionMarker% - átjátszóütközés jelölése\n%div% - elválasztó (az utolsó ugrásnál kimarad)\n%hops% - ugrások száma\n\\n - sortörés';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Végleges üzenet';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Elérhető sablonok:\n%senderName% - a küldő neve\n%path% - az összeállított útvonal\n%hops% - ugrások száma\n\\n - sortörés';

  @override
  String get settings_channelsSendAsBinary =>
      'Bővített formátumok küldése binárisan (csatornák)';

  @override
  String get settings_dmSendAsBinary =>
      'Bővített formátumok küldése binárisan (közvetlen üzenetek)';

  @override
  String get contact_typeChat => 'Felhasználó';

  @override
  String get contact_typeRepeater => 'Átjátszó';

  @override
  String get contact_typeRoom => 'Szoba';

  @override
  String get contact_typeSensor => 'Érzékelő';

  @override
  String get contact_typeUnknown => 'Ismeretlen';

  @override
  String get map_zoomIn => 'Nagyítás';

  @override
  String get map_zoomOut => 'Kicsinyítés';

  @override
  String get map_centerMap => 'Térkép középre igazítása';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'A Web Bluetooth használatához Chromium böngésző szükséges';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS megerősítve';

  @override
  String get pathTrace_legendInferred => 'Kikövetkeztetett pozíció';

  @override
  String get pathMap_viewSingle => 'Egyetlen';

  @override
  String get pathMap_viewCombined => 'Kombinált';

  @override
  String get pathMap_play => 'Lejátszás';

  @override
  String get pathMap_pause => 'Szünet';

  @override
  String get pathMap_replay => 'Visszajátszás';

  @override
  String get pathMap_stepBack => 'Előző ugrás';

  @override
  String get pathMap_stepForward => 'Következő ugrás';

  @override
  String get pathMap_animationOn => 'Csomaganimáció megjelenítése';

  @override
  String get pathMap_animationOff => 'Csomaganimáció elrejtése';

  @override
  String pathMap_hopOf(int current, int total) {
    return '$current ugrás / $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Megfigyelt útvonalak: $count';
  }

  @override
  String get pathMap_primary => 'Elsődleges';

  @override
  String pathMap_alternate(int index) {
    return 'Alt $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ugrás',
      one: '1 ugrás',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Megosztott szegmens';

  @override
  String get pathMap_legendEstimated => 'Becsült szegmens';

  @override
  String pathMap_sharedNodeCount(int count) {
    return '$count útvonal használja';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ugrásnak nincs helyadata — a megjelenített útvonal részleges',
      one: '1 ugrásnak nincs helyadata — a megjelenített útvonal részleges',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Összes megjelenítése';

  @override
  String get pathMap_hidePath => 'Útvonal elrejtése';

  @override
  String get pathMap_showPath => 'Útvonal megjelenítése';

  @override
  String get pathMap_collapsePanel => 'Panel összecsukása';

  @override
  String get pathMap_expandPanel => 'Panel kibontása';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Nincs helyadat';

  @override
  String get pathMap_followPacket => 'Nézet zárolása a csomaghoz';

  @override
  String get pathMap_unfollowPacket => 'A nézet feloldása a csomagból';

  @override
  String get chat_canvas => 'MCOimg vászon';

  @override
  String get chat_canvasV4Title => 'MCOimg v4 vektoros vászon';

  @override
  String get chat_canvasV4SetupTitle => 'Új vektoros vászon';

  @override
  String get chat_canvasV4Grid => 'Koordinátarács';

  @override
  String get chat_canvasV4GridDescription =>
      'A kisebb rács csökkenti a payloadot, a nagyobb pontosabbá teszi az alakzatok elhelyezését.';

  @override
  String get chat_canvasV4Background => 'Háttér';

  @override
  String get chat_canvasV4Transparent => 'Átlátszó';

  @override
  String get chat_canvasV4Fill => 'Kitöltés';

  @override
  String get chat_canvasV4Stroke => 'Körvonal';

  @override
  String get chat_canvasV4StrokeWidth => 'Körvonal vastagsága';

  @override
  String get chat_canvasV4Closed => 'Alakzat lezárása';

  @override
  String get chat_canvasV4HideFigure => 'Alakzat elrejtése';

  @override
  String get chat_canvasV4ShowFigure => 'Alakzat megjelenítése';

  @override
  String get chat_canvasV4MoveUp => 'Mozgatás felfelé';

  @override
  String get chat_canvasV4MoveDown => 'Mozgatás lefelé';

  @override
  String get chat_canvasV4Objects => 'Alakzatok';

  @override
  String get chat_canvasV4NoObjects => 'A vásznon még nincsenek alakzatok';

  @override
  String get chat_canvasV4Calculate => 'Végső kép kiszámítása';

  @override
  String get chat_canvasV4Redo => 'Újra';

  @override
  String get chat_canvasV4CanvasSettings => 'Vászon beállításai';

  @override
  String get chat_canvasV4InvalidSize => '1-től 256-ig';

  @override
  String get chat_canvasV4LoadReference => 'Referenciakép betöltése';

  @override
  String get chat_canvasV4HideReference => 'Referenciakép elrejtése';

  @override
  String get chat_canvasV4ShowReference => 'Referenciakép megjelenítése';

  @override
  String get chat_canvasV4RemoveReference => 'Referenciakép eltávolítása';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'A referenciakép nem része a payloadnak';

  @override
  String get chat_canvasV4PaletteFull => 'A dokumentum már 64 színt használ';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes bájt';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'A payload $bytes bájttal meghaladja a rendelkezésre álló méretet';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Stílus alkalmazása';

  @override
  String get chat_canvasV4WaveHint =>
      'Adja meg a hullám kezdetét, végét és mélységét';

  @override
  String get chat_canvasV4ToolSelect => 'Kijelölés és mozgatás';

  @override
  String get chat_canvasV4ToolDot => 'Pont';

  @override
  String get chat_canvasV4ToolPencil => 'Ceruza';

  @override
  String get chat_canvasV4ToolLine => 'Vonal';

  @override
  String get chat_canvasV4ToolPolyline => 'Töröttvonal';

  @override
  String get chat_canvasV4PolylineHint =>
      'Helyezze el a körvonal csúcsait. Koppintson az első csúcsra, vagy válassza ki a befejezés módját.';

  @override
  String get chat_canvasV4FinishOpen => 'Befejezés nyitottan';

  @override
  String get chat_canvasV4FinishClosed => 'Lezárás';

  @override
  String get chat_canvasV4ToolRect => 'Téglalap';

  @override
  String get chat_canvasV4ToolEllipse => 'Ellipszis';

  @override
  String get chat_canvasV4ToolCircle => 'Kör';

  @override
  String get chat_canvasV4ToolWave => 'Hullám';

  @override
  String get chat_canvasCrop => 'Vágás/bővítés';

  @override
  String get chat_canvasResize => 'Zsugorítás/nyújtás';

  @override
  String get chat_canvasUnlockSize => 'A vászon méretének feloldása';

  @override
  String get chat_canvasFormatVer => 'Kodekverzió';

  @override
  String get chat_canvasPalette => 'Paletta';

  @override
  String get chat_canvasPaletteShow => 'Paletta megjelenítése';

  @override
  String get chat_canvasPaletteMode => 'Palettaprofil';

  @override
  String get chat_canvasPaletteDynamic => 'Dinamikus';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Alapkészlet a dinamikus palettához';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Ténylegesen használt színek';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Figyelem! A dinamikus palettát megfontoltan használja! Elsősorban átmenetes képekhez készült, hogy kisebb palettát lehessen felépíteni és olyan színeket használni, amelyek nem tartoznak ugyanahhoz az alappalettához. Tájékoztatásul: a kisebb alappaletta csökkenti a használt árnyalatokról szóló információ kódolásának költségét, a kisebb összes színszám pedig csökkenti a vászon minden egyes képpontjának költségét.';

  @override
  String get chat_canvasPaletteAlpha => 'Átlátszóság színe';

  @override
  String get chat_canvasChangeSize => 'A vászon méretének módosítása';

  @override
  String get chat_canvasTrim => 'Üres rész levágása';

  @override
  String get chat_canvasWidth => 'Szélesség';

  @override
  String get chat_canvasHeight => 'Magasság';

  @override
  String get chat_canvasGridShow => 'Rács megjelenítése';

  @override
  String get chat_canvasRulerShow => 'Vonalzó megjelenítése';

  @override
  String get chat_canvasGridColor => 'A rács színe';

  @override
  String get chat_canvasSave => 'Mentés fájlba';

  @override
  String get chat_canvasLoad => 'Betöltés fájlból';

  @override
  String get chat_formatBold => 'Félkövér';

  @override
  String get chat_formatItalic => 'Dőlt';

  @override
  String get chat_formatUnderline => 'Aláhúzott';

  @override
  String get chat_formatStrikethrough => 'Áthúzott';

  @override
  String get chat_formatMono => 'Írógépbetű';

  @override
  String get chat_formatColor => 'Szöveg színe';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'A küldés nem sikerült — a payload $count bájttal túllépve. Csökkentse a részletek számát vagy a vászon méretét.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Jelenlegi payload: $payload';
  }

  @override
  String get chat_canvasActive => 'Vászon megjelenítése';

  @override
  String get chat_canvasShowLockBtn =>
      'A vászon zárolás gombjának megjelenítése';

  @override
  String get chat_canvasSendToEdit => 'Küldés a vászonra';

  @override
  String get chat_canvasSendToGallery => 'Mentés a galériába';

  @override
  String get chat_canvasGalleryShowPNG => 'Eredeti megjelenítése (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Megjelenítés Binként';

  @override
  String get chat_canvasGalleryRemove => 'Eltávolítás';

  @override
  String get chat_canvasGalleryRemoveConfirm =>
      'Eltávolítja a képet a galériából?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'MCOimg-verzió: $received, a jelenlegi kodek eddig támogatja: $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Mentés bináris fájlba';

  @override
  String chat_canvasCannotSend(int count) {
    return 'A küldés nem sikerült — a payload $count bájttal túllépve. Szerkessze a képet, és próbálja újra.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Tömörítési szint';

  @override
  String get chat_canvasCompressionLevelNormal => 'Normál';

  @override
  String get chat_canvasCompressionLevelHigh => 'Magas';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Extrém';

  @override
  String get chat_showHops => 'Ugrások megjelenítése';

  @override
  String get settings_modSettings => 'A módosítás beállításai';

  @override
  String get settings_modSettingsSubtitle =>
      'Ebben a szakaszban azok a beállítások szerepelnek, amelyek az eredeti meshcore_openből hiányoznak';

  @override
  String get settings_modSettingsGeneral => 'Általános';

  @override
  String get settings_modSettingsVisual => 'Megjelenés';

  @override
  String get settings_modSettingsMessaging => 'Üzenetküldés';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Verzió';

  @override
  String get settings_mcmp_useSign => 'Üzenetek aláírása';

  @override
  String get settings_mcmp_signed => 'Aláírás-ellenőrzéssel';

  @override
  String get settings_mcmp_noSign => 'Aláírás nélkül';

  @override
  String get settings_mcmp_senderNameCollision => 'A küldő neve nem egyedi!';

  @override
  String get chat_mcmpSignatureValid => 'Az aláírás érvényes';

  @override
  String get chat_mcmpSignatureInvalid => 'Érvénytelen aláírás!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'Az aláírás nem ellenőrizhető — a küldő nincs a névjegyek között';

  @override
  String get chat_mcmpSignatureTransport =>
      'A szállítási réteg titkosítása igazolta';

  @override
  String get chat_mcmpManualRecheckSign => 'Aláírás ismételt ellenőrzése';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Aláírás ellenőrzése';

  @override
  String get chat_mcmpSigningFailed => 'Az üzenetet nem sikerült aláírni';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3 válasz erre:';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP időbélyeg';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'Az MCMP időbélyeg $time másodperccel eltér a csomag időbélyegétől';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'Az aláírt MCMP időbélyeg jelentősen, $time másodperccel eltér a fogadás idejétől';
  }

  @override
  String get chat_timestampPacket => 'A csomag időbélyege';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: a formátumverzió jelvényének megjelenítése';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: a kódolási algoritmus jelvényének megjelenítése';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: a kép méretének megjelenítése (bájt)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: a felbontás megjelenítése';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'A képek eredetijének megjelenítése a LoRa-változatok helyett';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Az eredetik átméretezése a csevegésekben';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'A lottie-helyettesítők méretének korlátozása';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Átméretezés Nearest Neighbor módszerrel';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Az eredetik élesítése a csevegésekben';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Figyelem! Kikapcsolja a GIF-animációt!';

  @override
  String get settings_modSettingsHideChInd => 'A csatorna indexének elrejtése';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Feladó nevének megjelenítése a csatorna előnézetében';

  @override
  String get settings_modSettingsHideRadioStats =>
      'A rádióstatisztika elrejtése a fejlécben';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'SNR-jelző: minden átjátszóválaszra reagáljon, ne csak az advertre';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Az idézetek megjelenítése a bejövő üzenetekben említésként';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Az említések egyszerűsített stílusa az üzenetekben';

  @override
  String get settings_modSettingsSharedMsgHistory => 'Közös üzenetelőzmények';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'A különböző eszközökről kapott üzenetelőzmények egyesítése; a végleges előzmények csak az alkalmazásban tárolódnak';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Kikapcsolva';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Csak csatornák';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Csak névjegyek';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Minden csevegés';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'A tömörítés mértékének megjelenítése';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'A csomópont nevének figyelembevétele is';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'A nagyítási panel elrejtése a térképen';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Az üzenet régiójának megjelenítése';

  @override
  String channels_messageRegion(String region) {
    return 'Régió: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'ismeretlen';

  @override
  String get channels_messageRegionNotMatchesWithKnown => 'nincs egyezés';

  @override
  String get channels_messageRegionEmpty => 'nincs beállítva';

  @override
  String get settings_defaultRegionScope =>
      'A csomópont alapértelmezett régiója';

  @override
  String get settings_defaultRegionScopeChanged =>
      'Az alapértelmezett régió módosítva';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'A régiót nem sikerült módosítani';

  @override
  String get settings_defaultRegionScopeEmpty => 'Nincs beállítva';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Várja meg a szinkronizálás végét';

  @override
  String get common_reset => 'Visszaállítás';

  @override
  String get connection_autoconnect => 'Automatikus csatlakozás';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return '$time másodperce nem hallható újrasugárzás.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Jelölje az üzeneteket elküldetlenként, ha ennyi másodpercen belül nem hallható újrasugárzás:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Figyelem! A csomópont firmware-ének egyik mechanizmusa miatt a ~133 bájtnál nagyobb csatornaüzenetek fizikailag nem kaphatnak visszaigazolást, és mindig sikertelenként lesznek megjelölve! Ezt a beállítást a payload alkalmazásbeli korlátjával együtt használja!';

  @override
  String get settings_selfTelemetryShow => 'Érzékelők megtekintése';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Csatornák rendezése olvasatlan üzenetek szerint';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'A TCP-kapcsolat fenntartása a háttérben';

  @override
  String get settings_modSettingsDPIchange => 'DPI-beállítás';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Alkalmazás az ikonokra';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Egyszínű feladónevek';

  @override
  String get chat_MCOimgOpenGallery => 'MCOimg galéria megnyitása';

  @override
  String get chat_additionalActions => 'Műveletek menü';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Általános';

  @override
  String get mcogallery_addPack => 'Csomag hozzáadása';

  @override
  String get mcogallery_removePack => 'Csomag eltávolítása';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Erősítse meg a(z) «$name» csomag eltávolítását';
  }

  @override
  String get mcogallery_addGroup => 'Csoport hozzáadása';

  @override
  String get mcogallery_removeGroup => 'Csoport eltávolítása';

  @override
  String get mcogallery_showLora => 'A LoRa-változat megjelenítése';

  @override
  String get mcogallery_showPacked => 'A javított változat megjelenítése';

  @override
  String get chat_sendSelfContact => 'Saját névjegy küldése';

  @override
  String get chat_sendContact => 'Névjegy megosztása';

  @override
  String get chat_addContact => 'Névjegy hozzáadása';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact => 'A névjegy már létezik, lecseréli?';

  @override
  String get contacts_addContactByPubkey => 'Névjegy hozzáadása kulcs alapján';

  @override
  String get contacts_addContactByPubkey_contactType => 'Névjegy típusa';

  @override
  String get chat_contactIsYou => 'Ez a saját névjegye';

  @override
  String chat_contactType(String contacttype) {
    return 'Névjegy típusa: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Csomópont';

  @override
  String get chat_contactTypeRepeater => 'Átjátszó';

  @override
  String get chat_contactTypeRoom => 'Szobaszerver';

  @override
  String get chat_contactTypeSensor => 'Érzékelő';

  @override
  String get chat_myLocation => 'A helyzetem elküldése';

  @override
  String get chat_locationFromMap => 'Koordináták küldése a térképről';

  @override
  String get settings_modSettingsRoomServer => 'Szobaszerverek és névjegyek';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Az előzményekkel rendelkező szerverek megjelenítése a csatornákkal egy képernyőn';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Az előzményekkel rendelkező névjegyek megjelenítése a csatornákkal egy képernyőn';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'A korábbi fogd-és-vidd működés megtartása: a csatornák sorrendjének módosítása a csomóponton is módosítja a sorrendjüket, a névjegyek és szerverek pedig nem rendezhetők';

  @override
  String get settings_modSettingsMapAndLocation => 'Térkép és helymeghatározás';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'A térkép megnyitásakor mindig kérje le a helyet';

  @override
  String get settings_modSettingsExactQuote =>
      'Pontos idézés használata a normál üzenetekhez';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Bájtkorlát az idézet felépítéséhez';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'Az alapértelmezett korlát 30. A korláton túl további 5 bájt kerül az idézethez, amely azt formázza az e funkciót nem támogató kliensek számára';

  @override
  String get settings_appSettingsCustomChemistry => 'Egyéni';

  @override
  String get map_clearDiscoveredContactsCache =>
      'A csomópontok helyi gyorsítótárának törlése';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Biztosan törli a felfedezett névjegyek gyorsítótárát? Ez nem érinti a csomóponton lévő névjegyeket.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Átjátszók aktivitása';

  @override
  String get app_connectionLostReconnect =>
      'A kapcsolat a csomóponttal megszakadt, újracsatlakozás folyamatban...';

  @override
  String get app_connectionLostReconnected =>
      'A kapcsolat a csomóponttal helyreállt';

  @override
  String get app_connectionLostBreaked =>
      'A kapcsolat a csomóponttal megszakadt';

  @override
  String get contacts_batchOperations => 'Kötegelt műveletek';

  @override
  String get contacts_batchOperations_notSelected =>
      'Nem választott ki névjegyeket a feldolgozáshoz!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Eltávolítja a kijelölt névjegyeket a csomópont memóriájából?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'A kijelölt névjegyek eltávolítva';

  @override
  String get contacts_batchOperations_removeFail =>
      'A névjegyeket nem sikerült eltávolítani — ellenőrizze újra a listát';

  @override
  String get contacts_batchOperations_commonSuccess => 'A művelet sikeres volt';

  @override
  String get contacts_batchOperations_commonFail =>
      'A műveletet nem sikerült befejezni';

  @override
  String get contacts_batchOperations_selectFiltered => 'Szűrtek kijelölése';

  @override
  String get chat_searchMessages => 'Üzenetek keresése';

  @override
  String get chat_searchMessages_placeholder =>
      'Legalább 3 karakter, kis- és nagybetű nem számít';

  @override
  String get chat_searchMessages_results => 'Keresési eredmények';

  @override
  String chat_searchMessages_results_found(int count) {
    return '$count üzenet található';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return '$name csatorna';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return '$name szoba';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Beszélgetés vele: $name';
  }

  @override
  String get app_offline => 'Offline';

  @override
  String get app_offline_unableToMessage =>
      'Offline módban nem küldhet üzenetet és nem végezhet más műveletet';

  @override
  String get app_offline_sharedMode => 'Egyesített előzmények';

  @override
  String get settings_infoHardware => 'Hardver';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 V)';

  @override
  String get chat_sendImage => 'Kép küldése';

  @override
  String get chat_imagePickFailed => 'Nem sikerült megnyitni ezt a képet';

  @override
  String get imageMessages_enableTitle => 'Képüzenetek engedélyezése';

  @override
  String get imageMessages_enableSubtitle =>
      'Képek küldése a mesh hálózaton. Ehhez egyszer le kell tölteni a képmodellt.';

  @override
  String get imageMessages_modelSectionTitle => 'Képmodell';

  @override
  String get imageMessages_downloadModel => 'Letöltés';

  @override
  String get imageMessages_cancelDownload => 'Mégsem';

  @override
  String get imageMessages_removeModel => 'Modell eltávolítása';

  @override
  String get imageMessages_modelReady => 'Kész';

  @override
  String get imageMessages_modelNotPublished =>
      'Még nincs közzétéve — ez az alkalmazásverzió nem tudja letölteni.';

  @override
  String get imageMessages_downloadFailed =>
      'A képmodellt nem sikerült letölteni.';

  @override
  String get imageMessages_autoProcessTitle => 'Képek automatikus feldolgozása';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Minden képet rekonstruál, amint megérkezik. Ez minden alkalommal körülbelül egy másodpercig nagyjából 2 GB memóriát használ; hagyja kikapcsolva, ha inkább koppintással szeretné rekonstruálni.';

  @override
  String get imageSend_title => 'Kép küldése';

  @override
  String get imageSend_cropNote =>
      '512 × 512 méretre átméretezve · a képarány nem marad meg';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Tömörítve körülbelül $bytes bájtra. A címzett modellje rekonstruálja, így a részletek eltérnek.';
  }

  @override
  String get imageSend_viewOriginal => 'Eredeti';

  @override
  String get imageSend_viewReconstruction => 'Amit a címzettek látnak';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Ezen az eszközön nem jeleníthető meg a rekonstrukció előnézete.';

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
      'A képmodell még nincs letöltve. Töltse le a Beállításokban a képek küldéséhez.';

  @override
  String get imageSend_originalSize => 'Eredeti';

  @override
  String get imageSend_onAirSize => 'Éterben';

  @override
  String get imageSend_quality => 'Minőség';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Magas';

  @override
  String get imageSend_packetsLabel => 'Csomagok';

  @override
  String get imageSend_airtimeLabel => 'Adásidő';

  @override
  String get imageSend_sizeLabel => 'Hasznos adat';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'csomag',
      one: 'csomag',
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
  String get imageSend_radioUnknownTitle => 'A rádióbeállítások ismeretlenek';

  @override
  String get imageSend_radioUnknownBody =>
      'Csatlakozzon egy eszközhöz, hogy az adásidő kiszámítható legyen.';

  @override
  String get imageSend_longSendTitle => 'Hosszú adás';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Ez körülbelül $duration ideig foglalja a csatornát.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood útvonalválasztás: a hatótávolságon belüli minden átjátszó továbbítja az egyes csomagokat, így a csatorna ennél tovább marad foglalt.';

  @override
  String get imageSend_parityTitle => 'Helyreállító csomag hozzáadása';

  @override
  String get imageSend_paritySubtitle =>
      'Egy extra csomag. A csoportos üzeneteket nem nyugtázzák, így ez lehetővé teszi a fogadónak, hogy egyetlen elveszett csomag esetén is helyreállítsa a képet.';

  @override
  String get imageSend_send => 'Küldés';

  @override
  String get imageSend_cancel => 'Mégse';

  @override
  String get imageSend_encodeFailed => 'Ezt a képet nem sikerült kódolni.';

  @override
  String get imageSend_codecDownloading => 'A képmodell még töltődik.';

  @override
  String get imageSend_codecUnavailable =>
      'A képküldés nem érhető el ezen az eszközön.';

  @override
  String get imageSend_codecDisabled =>
      'A képüzenetek ki vannak kapcsolva a beállításokban.';

  @override
  String get imageSend_deviceUnsupported =>
      'Ez a rádió nem tud képcsomagokat küldeni. Csatlakozzon egy 1.15.0-s vagy újabb companion firmware-t futtató eszközhöz.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'A képek csoportos adatként utaznak, ezért csak csatornára küldhetők — közvetlen üzenetben nem.';

  @override
  String get imageSend_tooLarge =>
      'A kép több csomagra kódolódott, mint amennyit a mesh formátum megenged.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'csomagként',
      one: 'csomagként',
    );
    return 'Kép elküldve $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'A képet nem sikerült elküldeni: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Kép küldése — $sent/$total csomag';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return '$prefix csomópont';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received / $total csomag';
  }

  @override
  String get receivedImage_queued => 'Dekódolásra vár';

  @override
  String get receivedImage_tapToDecode => 'Koppintson a dekódoláshoz';

  @override
  String get receivedImage_decoding => 'Rekonstrukció… kb. 1 mp';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'A kép hiányos: $received / $total csomag érkezett meg';
  }

  @override
  String get receivedImage_corrupt => 'A képet nem sikerült rekonstruálni';

  @override
  String get receivedImage_decoderMissing =>
      'Kép érkezett — a képdekódolás ki van kapcsolva';

  @override
  String get receivedImage_evicted => 'A kép már nincs tárolva';

  @override
  String get receivedImage_retry => 'Próbálja újra';

  @override
  String get receivedImage_decodeAgain => 'Dekódolás újra';

  @override
  String get receivedImage_openSettings => 'Beállítás';

  @override
  String get receivedImage_tapToProcess => 'Koppintson a feldolgozáshoz';

  @override
  String get receivedImage_save => 'Kép mentése';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'AI-jel rekonstruálva $bytes bájtból; a finom részletek generáltak, nem továbbítottak.';
  }

  @override
  String get receivedImage_packetInfo => 'Csomag adatai';

  @override
  String get receivedImage_parityRecovered =>
      'Egy csomag újra lett építve a helyreállító csomagból.';

  @override
  String receivedImage_decodeTime(int ms) {
    return '$ms ms alatt rekonstruálva';
  }

  @override
  String get receivedImage_saveFailed => 'A képet nem sikerült elmenteni';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'csomag',
      one: 'csomag',
    );
    return '$bytes bájt · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds mp';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes p $seconds mp';
  }

  @override
  String get map_copyCoordsFromMap => 'Koordináták másolása';

  @override
  String get map_coordsCopied => 'Koordináták másolva';

  @override
  String get appSettings_yandexApiKey => 'Yandex Tiles API-kulcs';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Nincs beállítva – az OpenStreetMap jelenik meg';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Adja meg saját kulcsát a Yandex fejlesztői felületéről. Az ingyenes Tiles API csomag másodpercenként legfeljebb 30 kérést enged. Térképadatok © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Yandex aláírási titok';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Nincs beállítva – a kérések aláírás nélkül mennek ki';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Nem kötelező. Illessze be a Yandex konzolban a kulcshoz kötött aláírási titkot. Opcionális aláírási módban az aláírás nélküli kérések is működnek.';

  @override
  String get appSettings_yandexTileScale => 'Yandex csempefelbontás';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Jelenleg: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'A nagyobb értékek ugyanazt a csempét nagyobb pixelméretben kérik – élesebb sűrű kijelzőn, de több forgalom és gyorsítótár.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Térképcsempék: Yandex Maps. Felhasználási feltételek: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Jelölők megjelenítése innen...';

  @override
  String get map_markerStyleTitle => 'Jelölő stílusa';

  @override
  String get map_markerStyleColor => 'Kitöltőszín';

  @override
  String get map_markerStyleIcon => 'Ikon';

  @override
  String get map_removeMarkerForEveryone => 'Eltávolítás mindenkinek';

  @override
  String get chat_poiRemoved => 'POI eltávolítva';

  @override
  String get chat_blockSender => 'Feladó letiltása';

  @override
  String get chat_unblockSender => 'Feladó feloldása';

  @override
  String get chat_senderBlocked => 'a feladó le van tiltva';

  @override
  String get chat_blockedSenders => 'Letiltott feladók';

  @override
  String get chat_blockedSendersEmpty => 'Nincs letiltott feladó';

  @override
  String get chat_blockedSendersAllChannels => 'Minden csatorna';

  @override
  String get chat_blockSenderName => 'Feladó neve';

  @override
  String get chat_hideBlockedSenderMessages => 'Üzenetsorok elrejtése';

  @override
  String get chat_showBlockedSenderMessages => 'Üzenetsorok megjelenítése';

  @override
  String get imageSend_previewShowAsReceived => 'Így látják a címzettek';

  @override
  String get imageSend_previewShowOriginal => 'Eredeti megjelenítése';

  @override
  String get imageSend_previewAsReceived =>
      'A címzettek így fogják látni a képet';

  @override
  String get imageSend_previewDecodeFailed =>
      'Az előnézetet nem sikerült dekódolni';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Az utolsó ugrás SNR/RSSI értékének megjelenítése a csatornákban';

  @override
  String get repeater_cliClearNeighbors => 'Szomszédok listájának törlése';

  @override
  String get settings_backgroundPermissions => 'Háttérengedélyek újrakérése';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Az akkumulátor-optimalizálás alóli kivétel ellenőrzése és újrakérése';

  @override
  String get settings_backgroundPermissionsGranted =>
      'Az engedély már meg van adva';

  @override
  String get chat_selectSendAction => 'Küldési művelet kiválasztása';

  @override
  String get chat_sendImageLora => 'Kép küldése MeshCore-on keresztül';

  @override
  String get reaction_report => 'Emoji reakciók';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'Az üzenetelőzmények csak részben lettek átköltöztetve';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Az átköltöztetés során $histories beszélgetést és $messages külön üzenetet nem sikerült helyreállítani. A többi előzmény megmaradt.';
  }

  @override
  String get messageHistoryMigrationManage => 'Tároló kezelése';

  @override
  String get settings_modSettingsMessageStorage => 'Üzenettároló';

  @override
  String get messageHistoryDatabaseTitle => 'Adatbázis kezelése';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Az üzenetelőzmények statisztikája, helyreállítása és karbantartása';

  @override
  String get messageHistoryDatabaseOverview => 'Az adatbázis állapota';

  @override
  String get messageHistoryDatabasePath => 'Az adatbázis elérési útja';

  @override
  String get messageHistoryDatabaseFileSize => 'Fájlméret';

  @override
  String get messageHistoryDatabaseDirectCount => 'Közvetlen üzenetek';

  @override
  String get messageHistoryDatabaseChannelCount => 'Csatornaüzenetek';

  @override
  String get messageHistoryDatabaseReclaimable => 'Felszabadítható';

  @override
  String get messageHistoryDatabaseQuarantine => 'Átköltöztetési karantén';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Elutasított bejegyzések: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty =>
      'Nincsenek elutasított bejegyzések';

  @override
  String get messageHistoryDatabaseRetry => 'Helyreállítás újrapróbálása';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'A karantén újbóli ellenőrzése a jelenlegi elemzővel, és a helyreállított üzenetek visszahelyezése az előzményekbe.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Helyreállítva: $restored, hátravan: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Diagnosztika exportálása';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Jelentés készítése az üzenetek szövege és a névjegykulcsok nélkül.';

  @override
  String get messageHistoryDatabaseRecovery =>
      'Helyreállítási adatok exportálása';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Fájl készítése kizárólag az elutasított bejegyzésekkel. Magánbeszélgetéseket is tartalmazhat.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Bizalmas adatok exportálása';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'A helyreállítási fájl az elutasított üzenetek eredeti szövegét és a beszélgetések azonosítóit tartalmazza. Nézze át, mielőtt bárkinek továbbadja.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Törli a karantént az exportálás után?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'A helyreállítási fájl elmentve. Törölhetők az exportált elutasított adatok az adatbázisból?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Karantén törlése';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Az elutasított adatok törlése a helyreállítás lehetősége nélkül.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Törli az elutasított adatokat?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'A törlés után a karanténban lévő üzenetek többé nem állíthatók helyre és nem exportálhatók.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Karbantartás';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Nem használt hely felszabadítása';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'A nem használt SQLite-lapok fokozatos visszaadása az operációs rendszernek.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Ehhez az adatbázishoz először teljes VACUUM szükséges.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (az adatbázis teljes újraépítése)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Az adatbázisfájl teljes újraépítése. A művelet eltarthat egy ideig, és további szabad helyet igényelhet.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Teljesen újraépíti az adatbázist?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Ne zárja be az alkalmazást a művelet befejezéséig. Az SQLite-nak a jelenlegi adatbázis méretével megegyező további helyre lehet szüksége.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Elérési út másolása';

  @override
  String get messageHistoryDatabasePathCopied => 'Elérési út kimásolva';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Fájl elmentve: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'A fájl átadva a rendszer megosztási menüjének';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Törölt bejegyzések: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete =>
      'A művelet befejeződött';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'A művelet nem sikerült: $error';
  }

  @override
  String get settings_supportDevelopment => 'Fejlesztés támogatása';

  @override
  String get donate_intro =>
      'Köszönjük, hogy benézett!\nHa tetszik a módosítás, adománnyal támogathatja a fejlesztését.';

  @override
  String get donate_tipLinkLabel => 'Borravaló link:';

  @override
  String get donate_upstreamAuthor =>
      'Az eredeti meshcore_open szerzője — zjs81 — itt fogad adományokat:';

  @override
  String get chat_canvasV4ToolText => 'Szöveg';

  @override
  String get chat_canvasV4TextAlignLeft => 'Balra';

  @override
  String get chat_canvasV4TextAlignCenter => 'Középre';

  @override
  String get chat_canvasV4TextAlignRight => 'Jobbra';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Terület szélessége: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Betűméret: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Sima üzenet küldése, ha az kisebb';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Hosszú csomagok ismétléseinek helyreállítása';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'A saját csatornaüzenetünk RX-naplóbeli másolatának felismerése, amelyet a BLE-keret korlátja levágott';

  @override
  String get chat_canvasV4TextSize => 'Szövegméret';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Ismeretlen altípusú csomag érkezett ($namespace, altípus $subtype, verzió $version); lehet, hogy frissíteni kell az alkalmazást';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Olyan formátumú csomag érkezett, amelyet ez az alkalmazás nem tud olvasni ($namespace); lehet, hogy frissíteni kell az alkalmazást';
  }

  @override
  String get chat_showWithoutMarkdown => 'Megjelenítés Markdown nélkül';

  @override
  String get chat_showWithMarkdown => 'Megjelenítés Markdownnal';

  @override
  String get channels_scanQrInstructions =>
      'Irányítsa a kamerát egy csatorna QR-kódjára';

  @override
  String get channels_invalidQrCode => 'Ez nem csatorna QR-kód';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'A \"$name\" csatorna már hozzá van adva';
  }

  @override
  String get channels_shareQrHint =>
      'Olvassa be a QR-kódot a csatorna hozzáadásához.';

  @override
  String get channels_shareSecretKey => 'Titkos kulcs';

  @override
  String get channels_shareRegionScope => 'A csatorna régiója';

  @override
  String get channels_shareKeyCopied => 'Titkos kulcs kimásolva';

  @override
  String get channels_shareLinkCopied => 'Hivatkozás kimásolva';

  @override
  String get channels_shareQrTapToCopy =>
      'Koppintson a QR-kódra, hogy képként másolja.';

  @override
  String get channels_shareQrTapToShare =>
      'Koppintson a QR-kódra, hogy képként mentse vagy megossza.';

  @override
  String get channels_shareQrImageCopied => 'QR-kód képként kimásolva';

  @override
  String get channels_shareQrImageFailed =>
      'Nem sikerült elkészíteni a QR-kód képét';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'A(z) $name csatorna már létezik. Frissíti a tulajdonságait?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Közvetlen üzenetek fogadása az útvonal teljes bejárása előtt';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Figyelem! A csomópont privát kulcsa exportálásra kerül az alkalmazás memóriájába, így a csomagot maga az alkalmazás fejti vissza, nem a csomópont.';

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
      'Bekapcsolja a közvetlen üzenetek gyorsított fogadását?\nEhhez az alkalmazás kiolvassa a csomópont privát kulcsát a saját RAM-jába.';

  @override
  String get channelPath_incompletePaths => 'Hiányos útvonalak';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Hiányos útvonal $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Fordított útvonal másolása';

  @override
  String get channelPath_invertedPathCopied => 'Fordított útvonal másolva';

  @override
  String get discoveredContacts_alreadyAdded =>
      'A csomópont már a névjegyek között van';

  @override
  String get chat_floodRegionNode => 'Csomópont régiója';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Csomópont régiója: $region';
  }

  @override
  String get chat_floodRegionNone => 'Nincs régió';

  @override
  String get chat_stopSending => 'küldés leállítása';

  @override
  String get urlImage_enable => 'URL-képek engedélyezése';

  @override
  String get urlImage_possible =>
      'Lehetséges URL-kép; engedélyezze a Beállításokban.';

  @override
  String get settings_radioSettingsNotApplied =>
      'A rádió nem alkalmazta ezeket a beállításokat';

  @override
  String get settings_publicKeyCopied => 'Nyilvános kulcs másolva';

  @override
  String get channels_noFreeSlots => 'Minden csatornahely foglalt';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid =>
      'Érvénytelen frekvencia (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9-től 30 dBm-ig';

  @override
  String get repeater_recvErrors => 'Vételi hibák';

  @override
  String get room_postsStored => 'Bejegyzések';

  @override
  String get room_postsPushed => 'Kiküldött bejegyzések';

  @override
  String get repeater_cliRegionLoadActive =>
      'Régióbetöltési mód: soronként küldjön egy régiónevet, szóközökkel behúzva a szülője alá (a név után egy F hozzáadásával engedélyezhető a flood). A sorokra nem érkezik válasz. Egy üres sor küldésével fejezze be, majd a \"region save\" paranccsal mentse az eredményt.';

  @override
  String get repeater_cliRegionLoadHint => 'Régiósor, vagy üres a befejezéshez';

  @override
  String get repeater_cliRegionLoadEnd => '(régióbetöltés vége)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Egy paranccsal régiók láncát határozza meg: minden név az előző alá kerül; a \"name,parent\" hozzáadja a nevet, majd a megadott szülő alatt folytatja. Válaszként a régiólistát adja.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Beállítja a régióhatókör nélküli flood-csomagok továbbításának maximális ugrásszámát (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Beállítja a flood advertek továbbításának maximális ugrásszámát (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Megjeleníti a régióhatókör nélküli flood-csomagok maximális ugrásszámát.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Megjeleníti a flood advertek maximális ugrásszámát.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Ki-/bekapcsolja a LoRa front-end modul RX erősítését (LNA). Az ezzel nem rendelkező áramkörök válasza \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Ki-/bekapcsolja a LoRa front-end modul TX erősítését (PA). Az ezzel nem rendelkező áramkörök válasza \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Megjeleníti, hogy a LoRa front-end modul RX erősítése be van-e kapcsolva.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Megjeleníti, hogy a LoRa front-end modul TX erősítése be van-e kapcsolva.';

  @override
  String get repeater_bridgeNote =>
      'Csak híddal (RS232 vagy ESP-NOW) épített firmware-en érhető el.';

  @override
  String chat_longMessageRetryNote(int count) {
    return '158 bájt felett: legfeljebb $count alkalommal küldve';
  }

  @override
  String get contacts_notInNodeMemory => 'Nincs a csomópont memóriájában';

  @override
  String get contacts_addToNodeTitle => 'Hozzáadja a csomópont memóriájához?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return 'A(z) $contactName csak az alkalmazás számára ismert. A bejelentkezéshez, a kérésekhez, a megosztáshoz és az üzenetekhez a csomópont memóriájában kell lennie.';
  }

  @override
  String get contacts_addToNodeFailed =>
      'Nem sikerült hozzáadni a csomópont memóriájához';

  @override
  String get contacts_addToNodeFull => 'A csomópont memóriája megtelt';

  @override
  String get channels_shareCopyLink => 'Hivatkozás másolása';

  @override
  String get dataFolder_inUseTitle => 'Az adatmappa már használatban van';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Ezt az adatmappát az alkalmazás egy másik futó példánya használja:\n$path\n\nZárja be azt a példányt, majd indítsa újra az alkalmazást.';
  }

  @override
  String get dataFolder_unavailableTitle => 'Az adatmappa nem használható';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'Az alkalmazás ebben a mappában tárolja az adatait, de nem tudja létrehozni, és nem tud bele írni:\n$path\n\nHelyezze át az alkalmazást egy írható mappába.';
  }

  @override
  String get dataFolder_missingPath =>
      'A --data-dir paraméter nem ad meg mappát. Így kell írni: --data-dir=<útvonal>.';

  @override
  String get dataFolder_otherFolderHint =>
      'Indításkor az alkalmazás egy példányának saját adatmappa adható meg: --data-dir=<útvonal>. A relatív útvonal az alkalmazás mappájától számít.';

  @override
  String dataFolder_details(String error) {
    return 'Részletek: $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Egy korábbi telepítés adatai találhatók';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Korábban az alkalmazás a rendszermappákban tárolta az adatait. Ezek átmásolhatók ebbe az adatmappába:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Másolás innen:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Méret: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Méret: számítás…';

  @override
  String get dataTransfer_offerCopiedBefore =>
      'Ezeket az adatokat már átmásolták:';

  @override
  String get dataTransfer_offerNote =>
      'Az eredeti mappák változatlanok maradnak. Másolás előtt zárja be az alkalmazás többi futó példányát.';

  @override
  String get dataTransfer_copy => 'Másolás';

  @override
  String get dataTransfer_startEmpty => 'Indítás üres adatokkal';

  @override
  String get dataTransfer_progressTitle => 'Adatok másolása';

  @override
  String dataTransfer_progress(String copied, String total) {
    return 'Átmásolva: $copied / $total';
  }

  @override
  String get dataTransfer_progressNote =>
      'Az ablak bezárása megszakítja a másolást; a következő indításkor újra felajánljuk.';

  @override
  String get dataTransfer_failedTitle => 'Az adatokat nem sikerült átmásolni';

  @override
  String get dataTransfer_failedBody =>
      'Az eredeti mappák nem változtak. A következő indításkor újra felajánljuk a másolást; előtte zárja be az alkalmazás többi példányát.';

  @override
  String get dataCleanup_title => 'Törli a régi adatokat?';

  @override
  String get dataCleanup_body =>
      'Egy korábbi indításkor az adatok átkerültek ebbe az adatmappába. Az eredetiek még a rendszermappákban vannak, és törölhetők, ha itt minden megvan:';

  @override
  String get dataCleanup_note =>
      'Az alkalmazás többi új példányának ezeket az adatokat már nem ajánljuk fel. A közös ideiglenes és dokumentummappákból csak az ide másolt fájlok törlődnek.';

  @override
  String get dataCleanup_keep => 'Megtartás';

  @override
  String get dataCleanup_progress => 'A régi adatok törlése…';

  @override
  String dataCleanup_partial(int count) {
    return 'Néhány régi mappát nem sikerült kiüríteni ($count): a fájljaikat az alkalmazás egy másik futó példánya tarthatja nyitva. A következő indításkor újra rákérdezünk.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'A szerző legutóbbi üzenetéhez is';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Kikapcsolva a szerző legutóbbi üzenetére adott válasz csak egy említést tartalmaz. Bekapcsolva helyesen kezeli azt az esetet, amikor az Ön és a többiek legutóbbi üzenete nincs szinkronban, és különböző üzenetek.';

  @override
  String get channelPath_deliveryConfirmedPath =>
      'Kézbesítés megerősítve ezen az útvonalon';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Ehhez az üzenethez még nem érkezett kézbesítési visszaigazolás, vagy az útvonalat nem sikerült megállapítani.';

  @override
  String get channelPath_deliveredDirectly =>
      'Közvetlenül kézbesítve, átjátszók nélkül';

  @override
  String get channelPath_incompletePathsNote =>
      'A közvetlen üzenetek csomagjai csak a hátralévő ugrásokat hordozzák, nem a teljes útvonalat: minden következő átjátszó kiveszi magát a hátralévő útvonalból.';

  @override
  String get discoveredContacts_previouslyHeard =>
      'korábban hallott csomópontok';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'A háttérmódhoz szükséges: $requirement. Koppintson újra a lehetőségre a következő engedélyhez.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'A háttérmód ki van kapcsolva, még hiányzik: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications => 'az értesítési engedély';

  @override
  String get map_wardriveRequirementLocationServices =>
      'bekapcsolt helymeghatározás a telefonon';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'helyhozzáférés „Mindig engedélyezve”';

  @override
  String get map_wardriveRequirementBattery =>
      'kikapcsolt akkumulátor-optimalizálás az alkalmazáshoz';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'engedélyezett háttértevékenység (korlátozás nélkül az akkumulátor-beállításokban)';

  @override
  String get settings_modSettingsSenderNameScale => 'Feladónevek mérete';

  @override
  String get reviewMode_dialogTitle => 'Belép az áttekintő módba?';

  @override
  String get reviewMode_dialogBody =>
      'Az áttekintő mód egy szimulált rádióhoz csatlakozik, mintakapcsolatokkal, csatornákkal és üzenetekkel. Nincs szükség valódi rádióra.';

  @override
  String get reviewMode_confirm => 'Belépés';

  @override
  String get reviewMode_cancel => 'Mégsem';

  @override
  String get reviewMode_banner => 'Áttekintő mód — szimulált adatok';

  @override
  String get reviewMode_sendTest => 'Tesztüzenet küldése';

  @override
  String get reviewMode_testSent => 'Hamarosan megérkezik egy tesztüzenet.';

  @override
  String get reviewMode_exit => 'Kilépés';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Az áttekintő mód nem indítható el: $error';
  }

  @override
  String get channels_waitForSync =>
      'A csatornák még töltődnek a rádióról. Próbálja újra, ha a szinkronizálás befejeződött.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'A név túl hosszú (legfeljebb $maxBytes bájt).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: adjon meg értéket';
  }

  @override
  String get losMapDetailTooltip => 'Térkép részletessége';

  @override
  String get losUnitsTooltip => 'Mértékegységek';

  @override
  String get losDistance => 'Távolság';

  @override
  String get losClearance => 'Szabad tér';

  @override
  String get losBlockedBy => 'Akadályozó';

  @override
  String get losObstruction => 'Akadály';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance A-tól';
  }

  @override
  String get losWorstBadge => 'LEGROSSZABB';

  @override
  String losBlockedAmount(Object amount) {
    return 'Takarás: $amount';
  }

  @override
  String get losFromA => 'A-tól';

  @override
  String get losFromB => 'B-től';

  @override
  String get losElevation => 'Magasság';

  @override
  String get losCenterOnMap => 'Középre a térképen';

  @override
  String get losStatusClear => 'Szabad';

  @override
  String get losStatusMarginal => 'Határeset';

  @override
  String get losStatusBlocked => 'Takart';

  @override
  String get losStatusCheckingShort => 'Ellenőrzés';

  @override
  String get losStatusNoResult => 'Nincs eredmény';

  @override
  String get losSelectedPill => 'Kiválasztva';

  @override
  String get gif_tapToLoad => 'Koppintson a GIF betöltéséhez';

  @override
  String get gif_loadFailedRetry =>
      'A GIF nem tölthető be\nKoppintson az újrapróbáláshoz';

  @override
  String get qr_cameraPermissionDenied =>
      'Kamera-engedély megtagadva.\nEngedélyezze a kamera hozzáférést a beállításokban.';

  @override
  String get qr_cameraUnsupported =>
      'A kamera nem támogatott ezen az eszközön.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'A kamera indítása sikertelen.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'A képmodell letöltése sikertelen: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Elrejtés: a térkép elhagyásáig rejtve marad.';

  @override
  String get map_markerRemoveHint =>
      'Eltávolítás: a szűrőmenüből való visszaállításig rejtve marad.';

  @override
  String get map_markerRemoved => 'Jelölő eltávolítva';

  @override
  String get map_restoreRemovedMarkers => 'Eltávolított jelölők visszaállítása';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count eltávolítva';
  }

  @override
  String map_markersRestored(Object count) {
    return '$count jelölő visszaállítva';
  }

  @override
  String get map_setLocationConfirmTitle => 'Beállítja saját helyzetként?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'A csomópont ezt a pozíciót fogja hirdetni:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Helyzet beállítása';

  @override
  String get map_locationSetSuccess => 'A csomópont helyzete frissítve';

  @override
  String get map_locationSetFailed =>
      'Az eszköz nem erősítette meg az új helyzetet. Próbálja újra.';

  @override
  String map_poiClusterTitle(Object count) {
    return '$count jelölő itt';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '$count megosztott jelölő. Koppintson a listázáshoz.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Ön és $count jelölő';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Megosztott jelölő: $label';
  }

  @override
  String map_nodeMarkerSemantics(Object name, Object status, Object type) {
    return '$name, $type, $status';
  }

  @override
  String mapCache_zoomLevel(Object zoom) {
    return 'Nagyítás: $zoom';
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
    return 'A letöltés megszakítva. $count csempe gyorsítótárazva.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Túl nagy terület';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Ehhez a területhez $count csempe kell, ami meghaladja a $max korlátot. Válasszon kisebb területet, vagy csökkentse a maximális nagyítást.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Ez törli a beszélgetés összes üzenetét erről az eszközről. A művelet nem vonható vissza.';

  @override
  String get channels_clearChatConfirm =>
      'Ez törli a csatorna összes üzenetét erről az eszközről, a fogadott képekkel együtt. A művelet nem vonható vissza.';

  @override
  String get channels_timeNow => 'most';

  @override
  String channels_timeMinutes(Object minutes) {
    return '$minutes p';
  }

  @override
  String channels_timeHours(Object hours) {
    return '$hours ó';
  }

  @override
  String channels_timeDays(Object days) {
    return '$days n';
  }

  @override
  String channels_indexChip(Object index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Ismeretlen';

  @override
  String get pathMap_noSelfGpsFix => 'A helyi csomópontnak nincs GPS-jelzése';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Nem sikerült elküldeni az útvonalkövetést: $error';
  }

  @override
  String get losErrorNoInternet =>
      'A magassági adatokhoz internetkapcsolat szükséges';

  @override
  String get losResultStale => 'Elavult: az antennamagasság megváltozott';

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
  String get telemetry_loading => 'Telemetria betöltése…';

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
      'Nincs kapcsolat rádióval. Csatlakozzon, és próbálja újra.';

  @override
  String get settings_requiresConnection =>
      'A használathoz csatlakozzon egy rádióhoz';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Érvénytelen TX teljesítmény ($min – $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Kapcsolatbeállítások mentve';

  @override
  String get settings_batteryToggleHint =>
      'Koppintson a százalék és a feszültség közötti váltáshoz';

  @override
  String get settings_publicKeyCopyHint => 'Nyilvános kulcs másolása';

  @override
  String get settings_locationClearHelper =>
      'A helyzet törléséhez hagyja üresen mindkét mezőt.';

  @override
  String get settings_locationCleared => 'Helyzet eltávolítva';

  @override
  String get settings_regionFetchDiscovering => 'Közeli átjátszók keresése…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return '$current. átjátszó lekérdezése ($total közül)…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Még nem ismert egyetlen átjátszó sem. Adjon hozzá egy átjátszót kapcsolatként, vagy várja meg, amíg egy hirdet, majd próbálja újra.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Egyik közeli átjátszó sem válaszolt. Menjen közelebb egy átjátszóhoz, és próbálja újra.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Útválasztás';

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
  String get appSettings_imageMessagesSection => 'Képüzenetek';

  @override
  String get appSettings_showApiKey => 'API-kulcs megjelenítése';

  @override
  String get appSettings_hideApiKey => 'API-kulcs elrejtése';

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
  String get repeater_radioDisconnected => 'A rádió lecsatlakozott';

  @override
  String get repeater_radioDisconnectedHint =>
      'Csatlakozzon újra a rádióhoz parancsok küldéséhez, frissítéshez vagy a módosítások mentéséhez.';

  @override
  String get repeater_cliSend => 'Parancs küldése';

  @override
  String get repeater_cliCopyTranscript => 'Átirat másolása';

  @override
  String get repeater_cliShareTranscript => 'Átirat megosztása';

  @override
  String get repeater_cliTranscriptCopied => 'Átirat másolva';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Törli a parancselőzményeket? A művelet nem vonható vissza.';

  @override
  String get repeater_cliSearchCommands => 'Parancsok keresése';

  @override
  String get repeater_cliNoMatchingCommands => 'Nincs egyező parancs';

  @override
  String get debugLog_clearConfirm =>
      'Törli az összes naplóbejegyzést? A művelet nem vonható vissza.';

  @override
  String get repeater_unsavedChangesTitle => 'Nem mentett módosítások';

  @override
  String get repeater_unsavedChangesMessage =>
      'Vannak módosítások, amelyek nincsenek elmentve az átjátszóra.';

  @override
  String get repeater_discardChanges => 'Elvetés';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: parancs elküldve. Az átjátszó nem válaszol erre a parancsra.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $value érvénytelen';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'A(z) $value TX teljesítmény tartományon kívül van ($min – $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'A privát kulcsnak pontosan $length hexadecimális karakterből kell állnia';
  }

  @override
  String get contacts_advertFailed => 'Nem sikerült elküldeni a hirdetést';

  @override
  String get contacts_manageGroups => 'Csoportok kezelése';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Kulcselőtag: $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Csatlakozva:';

  @override
  String get usbChooseSerialPort => 'Soros port kiválasztása';

  @override
  String neighbors_durationSeconds(Object seconds) {
    return '$seconds mp';
  }

  @override
  String neighbors_durationMinutes(Object minutes, Object seconds) {
    return '$minutes p $seconds mp';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours ó $minutes p';
  }

  @override
  String get channels_dataScopeQuestion =>
      'Csak ennél a csomópontnál törli a csatorna adatait, vagy az alkalmazás összes csomópontjának egyesített előzményeiben?';

  @override
  String get channels_dataScopeThisNode => 'Ez a csomópont';

  @override
  String get channels_dataScopeAllNodes => 'Összes csomópont';

  @override
  String get chat_historyLinkBanner =>
      'Ugyanilyen nevű, de más kulcsú névjegyhez tartozó üzenetelőzmény található.';

  @override
  String get chat_historyLinkAttach => 'Csatolás';

  @override
  String get chat_historyLinkTitle => 'Csatolja az előzményeket?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'Egy „$name” nevű, de más kulcsú ($key) névjegyhez előzmények találhatók. Csak akkor csatolja őket ehhez a beszélgetéshez, ha biztos benne, hogy ugyanarról a személyről van szó, és nem névrokonról. A két kulcs ezután egy névjegy lesz az alkalmazásban.';
  }

  @override
  String get chat_historyLinked => 'Az előzmények csatolva.';

  @override
  String get scanner_getNodeTitle => 'Új csomópontra van szükséged?';

  @override
  String get scanner_getNodeBody =>
      'Pénztárca méretű, MeshCore-t futtat, kétsávos GPS, vízálló, 5 napos akkumulátor.';

  @override
  String get scanner_getNodeAction => 'Itt szerezhetsz egyet';

  @override
  String get scanner_getNodeDisclosure =>
      'Partnerlink: minden vásárlás a MeshCore Opent támogatja.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Hálózati térkép';

  @override
  String get networkMap_uploadTitle => 'Megosztom, amit a rádióm hall';

  @override
  String get networkMap_uploadExplanation =>
      'Ha ez be van kapcsolva és a rádió csatlakozik, az alkalmazás rövid összefoglalót küld a rádió által hallott csomagokról a MeshCore Open hálózati térképére, hogy mindenki lássa, milyen repeaterek léteznek és hogyan kapcsolódnak egymáshoz. Elküldi az egyes csomagok típusát, útvonalát, ugrásszámát, jelerősségét és méretét, valamint a repeaterek nevét és hozzávetőleges helyét a saját advertjeikből. Soha nem küld üzenetszöveget, azt, hogy ki kivel beszélget, csatornaneveket, a kapcsolataidat vagy a pontos helyzetedet: a helyek kb. 2 km-re kerekítettek, az alkalmazásod pedig naponta új véletlenszerű azonosítót kap.';

  @override
  String get networkMap_whatWeCollect => 'Mit gyűjtünk';

  @override
  String get networkMap_promptTitle => 'Segítesz a hálózati térkép építésében?';

  @override
  String get networkMap_promptBody =>
      'A MeshCore Open megoszthatja, amit a rádiód hall, a nyilvános hálózati térképpel a map.meshcoreopen.org oldalon, hogy mindenki lássa, milyen repeaterek léteznek és hogyan kapcsolódnak egymáshoz.\n\nSoha nem küld üzenetszöveget, azt, hogy ki kivel beszélget, csatornaneveket, a kapcsolataidat vagy a pontos helyzetedet. A helyek kb. 2 km-re kerekítettek.';

  @override
  String get networkMap_promptSettingsHint =>
      'Ezt bármikor módosíthatod: Beállítások → Alkalmazásbeállítások → Hálózati térkép.';

  @override
  String get networkMap_promptAccept => 'Megosztás';

  @override
  String get networkMap_promptDecline => 'Köszönöm, nem';

  @override
  String get networkMap_statusOff => 'Kikapcsolva. Semmi sem kerül elküldésre.';

  @override
  String get networkMap_statusWaiting =>
      'Bekapcsolva. Várakozás a rádiókapcsolatra.';

  @override
  String get networkMap_statusNothingSent =>
      'Bekapcsolva. Még nem ment el semmi.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Utoljára elküldve: $time. Ma $count csomag.';
  }

  @override
  String get networkMap_sourceLocal => 'Helyi';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Mindkettő';

  @override
  String get networkMap_sourceLocalHint => 'A rádiód által hallott csomópontok';

  @override
  String get networkMap_sourceOnlineHint =>
      'Átjátszók az online hálózati térképről';

  @override
  String get networkMap_sourceBothHint =>
      'A rádiód csomópontjai és az online hálózati térkép';

  @override
  String get networkMap_zoomInHint =>
      'Nagyíts rá az online hálózati térkép megtekintéséhez';

  @override
  String get networkMap_loadFailed =>
      'Nem sikerült betölteni az online hálózati térképet';

  @override
  String get networkMap_inYourContacts => 'A kapcsolataid között';

  @override
  String get networkMap_status => 'Állapot';

  @override
  String get networkMap_statusActive => 'Aktív az elmúlt órában';

  @override
  String get networkMap_statusRecent => 'Hallva az elmúlt napban';

  @override
  String get networkMap_statusStale => 'Mostanában nem hallható';

  @override
  String get networkMap_confirmed => 'Megerősítve';

  @override
  String get networkMap_singleSource => 'Egyetlen forrás, még nem megerősített';

  @override
  String get networkMap_reports => 'Jelentések';

  @override
  String get networkMap_locationEstimated =>
      'Hozzávetőleges hely, a hallók alapján becsülve';

  @override
  String get networkMap_locationAdvertised =>
      'Hozzávetőleges hely, a saját advertjéből';

  @override
  String get networkMap_heardByRadio => 'A rádiód hallja';

  @override
  String get networkMap_inYourArea => 'A közeledben';

  @override
  String get networkMap_farAway => 'Messze van. A kezelés nem éri el.';

  @override
  String get networkMap_addToContacts => 'Hozzáadás a kapcsolatokhoz';

  @override
  String get networkMap_manage => 'Kezelés';

  @override
  String get networkMap_addedToContacts => 'Hozzáadva a kapcsolatokhoz';

  @override
  String get networkMap_addFailed => 'Nem sikerült hozzáadni a kapcsolatokhoz';

  @override
  String get networkMap_unnamed => 'Névtelen repeater';

  @override
  String get channelPath_sendAttemptsLabel => 'Küldési kísérletek';

  @override
  String get settings_modSettingsHideChannelMute =>
      'A csatorna némítási kapcsolójának elrejtése';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Szünet az újraküldés előtt: $seconds mp';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kísérlet',
      one: '$count kísérlet',
    );
    return '$_temp0 alatt sem terjedt tovább a hálózatban.';
  }

  @override
  String get channels_senderNameLabel => 'Feladó';

  @override
  String get channels_senderNameDefault => 'alapértelmezett';

  @override
  String get channels_senderNameTitle => 'Feladó neve';

  @override
  String get channels_senderNameBody =>
      'Ennél a csatornánál módosíthatja a nevet.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max bájt';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Az MCMP-aláírással rendelkező csatorna a csomópont nevével küld.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Legalább 13-as verziókódú firmware szükséges.';

  @override
  String get channels_senderNamePrivateRegion =>
      'A régió kulcsa az átjátszón van, ezért a név nem módosítható.';

  @override
  String get channels_senderNameResetBySign =>
      'A csatornához beállított feladónév visszaáll.';

  @override
  String get powerSaving_title => 'Energiatakarékosság';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Előrehaladás feldolgozása csak küldéskor';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Nem dolgozza fel a rádiókereteket a közvetlen kézbesítés előrehaladásához, amíg nincs követett küldés. Az üzenetek fogadása és a kézbesítési visszaigazolások megmaradnak.';

  @override
  String get powerSaving_cacheChannelKeyHashes =>
      'Csatornaparaméterek gyorsítótárazása';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'A bejövő csomagok feldolgozásakor újrahasználja egy változatlan csatornakulcs kiszámított hash-ét. Az üzenetek ellenőrzése és visszafejtése megmarad.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Rejtett állapotanimációk szüneteltetése';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Megállítja a küldési pontokat és a pulzáló jelzőket a látható területen kívül, egy másik képernyő alatt és inaktív alkalmazásnál. A látható jelzők animálva maradnak.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Statikus állapotjelzők';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'A küldési pontok animációját és az állapotjelzők lágy pulzálását statikus jelzőkre cseréli, a képernyőn is. Az állapotok, az ismétlésszámlálók és a küldés feldolgozása megmarad.';

  @override
  String get powerSaving_reduceBlePluginLogs =>
      'Kevesebb Bluetooth-diagnosztikai napló';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Csökkenti a Bluetooth diagnosztikai kimenetét Androidon, iOS-en és macOS-en. A figyelmeztetések, a hibák és az alkalmazás keretnaplója megmarad. Windowson, Linuxon és böngészőben nincs hatása.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'A keretnapló leírásainak elhalasztása';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'A szöveges leírást akkor készíti el, amikor megjelenítéshez vagy másoláshoz szükség van rá. A keret adatai és az időbélyeg azonnal mentésre kerülnek; a napló tartalma és a személyes adatok védelme nem változik.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'A felület frissítési időköze';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Eseményfolyam közben összevonja a szokásos frissítéseket. Hosszabb időköz mellett a megjelenítés kevésbé azonnali. A csomagok és visszaigazolások feldolgozása nem késik; a kapcsolat állapotának változásai megtartják az eredeti 50 ms-os ablakot.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'Profil';

  @override
  String get powerSaving_disabled => 'Kikapcsolva';

  @override
  String get powerSaving_balanced => 'Kiegyensúlyozott';

  @override
  String get powerSaving_economical => 'Takarékos';

  @override
  String get powerSaving_maximum => 'Maximális takarékosság';

  @override
  String get powerSaving_custom => 'Saját beállítások';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Rádióstatisztika időköze rejtett képernyőnél';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds mp';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Akkor érvényes, ha a rádióstatisztika képernyőjét egy másik képernyő takarja, vagy az alkalmazás inaktív. A látható képernyő továbbra is másodpercenként frissül. Más funkciók gyakoribb frissítést kérhetnek.';

  @override
  String get powerSaving_customDescription =>
      'A minimális értékek megtartják az eredeti működést. A saját beállítások a kész profiloktól külön tárolódnak.';

  @override
  String get powerSaving_presetDescription =>
      'A kész profil értékei rögzítettek. Az egyenkénti módosításhoz válassza a „Saját beállítások” lehetőséget.';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Lekérdezés szüneteltetése rejtett rádiójelzőnél';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Leállítja a jelző lekérdezését, ha az rejtett, egy másik képernyő takarja, vagy az alkalmazás inaktív. Az üzenetküldés és a lekérdezés más felhasználói megkapják a szükséges frissítéseket.';

  @override
  String get powerSaving_batteryInterval =>
      'A csomópont akkumulátorának lekérdezési időköze';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Megnyitott alkalmazásnál és a háttérben is érvényes. A kapcsolatfigyelés csendküszöbe $minutes perc; hosszabb időköz késlelteti a nem válaszoló kapcsolat felismerését. A kézi frissítés továbbra is elérhető.';
  }

  @override
  String get powerSaving_gpsInterval =>
      'A csomópont GPS-ének frissítési időköze';

  @override
  String get powerSaving_gpsDescription =>
      'Megnyitott alkalmazásnál és a háttérben is érvényes, csak ha a csomóponton be van kapcsolva a GPS. Hosszabb időköz mellett a csomópont megjelenített pozíciója kevésbé friss. A telefon GPS-e és a wardrive külön állítható be.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Képtisztítás szüneteltetése tétlenségkor';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'A tisztítás csak addig fut, amíg vannak befejezetlen képek vagy a duplikátumok felismerésére megőrzött, nemrég befejezett képek. A hiányzó csomagokra várás ideje nem változik.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Rejtett GIF-ek szüneteltetése';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Megállítja a GIF-képkockákat a látható területen kívül, egy másik képernyő alatt és inaktív alkalmazásnál. Visszatéréskor a lejátszás folytatódik, hacsak nem állította meg kézzel a GIF-et.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Szünet az újracsatlakozások között a háttérben';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Csak BLE és TCP esetén, az első hat 1/2/4/8/16/30 másodperces szünet után. Inaktív alkalmazásnál érvényes; az alkalmazásba visszatérve visszaáll a szokásos ütemezés. Hosszabb szünet késleltetheti a kapcsolat helyreállását. A csatlakozás ideje hozzáadódik a szünethez.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'CPU-alvás engedélyezése mindig, amikor lehetséges';

  @override
  String get powerSaving_cpuSleepBle => 'BLE-kapcsolat esetén';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Engedélyezi, hogy az eszköz a műveletek között alvó állapotba kerüljön. Az egyes beállítások a háttérben érvényesek; minden aktív forgatókönyvnek engedélyeznie kell az alvást. A „Mindig” beállítás a forgatókönyvtől függetlenül érvényes.';

  @override
  String get powerSaving_cpuSleepProxy => 'Futó companion-proxy esetén';

  @override
  String get powerSaving_cpuSleepTcp => 'TCP-kapcsolat esetén';

  @override
  String get powerSaving_cpuSleepTitle => 'CPU-alvás (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'Futó wardrive esetén';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Mindig, kivétel nélkül';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Teljesen feloldja a CPU-ébrentartásainkat, műveletek közben is. Az eszköz alvása késleltetheti vagy megszakíthatja őket. Az Android és más összetevők ébrentartásai nem változnak.';

  @override
  String get powerSaving_blePriorityTitle =>
      'BLE-kapcsolat módja a csomóponthoz';

  @override
  String get powerSaving_blePriorityDescription =>
      'A csomóponthoz való újracsatlakozás után érvényes. Az eredeti mód nem kér változtatást; a High a sebességet, a Low power az energiatakarékosságot részesíti előnyben. A tényleges paramétereket az Android és a csomópont választja; a takarékos mód lassíthatja az adatcserét.';

  @override
  String get powerSaving_bleOriginal => 'Eredeti';

  @override
  String get powerSaving_bleBalanced => 'Kiegyensúlyozott (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Nagy sebesség (High)';

  @override
  String get powerSaving_bleLowPower => 'Energiatakarékos (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock =>
      'Ne tartsa ébren a Wi-Fit a TCP-hez';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Engedélyezi a Wi-Fi szokásos energiatakarékosságát a csomóponthoz fűződő TCP-kapcsolat közben, Tailscale esetén is. Azonnal érvényes, a képernyőn és a háttérben; a háttérszolgáltatás és a CPU-alvás beállítása nem változik. Egyes eszközökön késések vagy kapcsolatmegszakadások fordulhatnak elő.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'A kézbesítési statisztika újraírásának csökkentése';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Csak a tárolt kézbesítési statisztika megváltozott részét frissíti. A tartalom és a sorrend nem változik, a mentés nem késik tovább.';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS: háttérben tartás';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Kísérleti beállítások a TCP beépített háttérben tartásához. A „Saját beállítások” alatt érhetők el; az eredeti értékek megtartják a jelenlegi működést. A képkockák és a GPU védelme bekapcsolva marad.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'UI-képkockák ütemezésének szüneteltetése a háttérben';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'A natív hookok könnyített feldolgozása';

  @override
  String get powerSaving_iosImmortalizerMode => 'Háttérben tartási mód';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Szokásos (hookok és néma hang)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Hang nélkül (kísérleti)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Néma hang nélkül az iOS felfüggesztheti az alkalmazást és az üzenetek kézbesítését. A hangbeállítások megmaradnak, de ebben a módban nem érvényesek.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'A csendfájl mintavételi frekvenciája';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Eredeti: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'A tényleges hangkimenet szerint';

  @override
  String get powerSaving_iosImmortalizerBuffer =>
      'Előnyben részesített hang I/O-puffer';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Kérés az iOS felé, nem garantált hardveres időtartam. A „Rendszer” változatlanul hagyja az eredeti beállítást. Az elfogadott értéket a diagnosztikában találja.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'Rendszer (eredeti beállítás)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'A csendhurok hossza';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Eredetileg 1 másodperc. A hosszabb PCM-hurok több memóriát foglal; akkumulátor-megtakarítást eddig nem igazoltak.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'Csomópont CLI: $nodeName';
  }

  @override
  String get companionCli_description =>
      'A csatlakoztatott csomópont szervizkonzolja';

  @override
  String get companionCli_noNode => 'Nincs kiválasztott csomópont';

  @override
  String get companionCli_localOnly =>
      'A parancsok csak az éppen csatlakoztatott csomóponton futnak';

  @override
  String get companionCli_sharedHistory =>
      'Közös előzmények a csomópont megjelölésével';

  @override
  String get companionCli_empty =>
      'A konzol előzményei üresek. Próbálja ki a ver parancsot.';

  @override
  String get companionCli_command => 'Parancs';

  @override
  String get companionCli_send => 'Parancs futtatása';

  @override
  String get companionCli_emptyReply => 'Üres válasz érkezett';

  @override
  String get companionCli_unavailable =>
      'A küldéshez legalább 14-es protokollverziójú csatlakoztatott companion eszköz szükséges (MeshCore 1.18+). Az előzmények továbbra is megtekinthetők.';

  @override
  String get companionCli_busy =>
      'Várja meg, amíg az aktuális parancs befejeződik.';

  @override
  String get companionCli_invalidCommand =>
      'Adjon meg egyetlen parancsot sortörés és nullbájt nélkül, legalább két UTF-8 bájttal.';

  @override
  String get companionCli_tooLong =>
      'A parancs túllépi a korlátot: legfeljebb 172 UTF-8 bájt; a set radio paraméterei legfeljebb 131 bájt.';

  @override
  String get companionCli_tagExhausted =>
      'A CLI-kérések azonosítói elfogytak. Indítsa újra az alkalmazást egy új, biztonságos munkamenethez.';

  @override
  String get companionCli_timeout =>
      'A válasz túllépte az időkorlátot. A parancs lefuthatott; automatikusan nem ismétlődik. A kapcsolat megújul.';

  @override
  String get companionCli_protocolError =>
      'A csomópont vagy a proxy elutasította a kérést.';

  @override
  String get companionCli_disconnected =>
      'A kapcsolat vagy a csomópont megváltozott. A parancs nem folytatódik automatikusan.';

  @override
  String get companionCli_historyError =>
      'A konzol előzményeit nem sikerült beolvasni vagy menteni.';

  @override
  String get companionCli_sendFailed =>
      'A küldést nem sikerült megerősíteni. A parancs automatikusan nem ismétlődik.';

  @override
  String get cliHistory_temporary =>
      'Ebben a böngészőben a CLI-előzmények csak az oldal újratöltéséig maradnak meg. Nem kerülnek a beállításokba.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Törli ennek a konzolnak az előzményeit az aktuális csomóponthoz? A többi csomópont előzményei megmaradnak. A futó parancs nem szakad meg.';

  @override
  String get companionCli_helpNote =>
      'A parancsok a csatlakoztatott companion csomóponton futnak. Koppintson egy parancsra a beszúrásához, cserélje le a <...> paramétereket, majd koppintson a küldésre. Az elérhetőség a firmware-től és a paneltől függ.';

  @override
  String get companionCli_helpGetTimezone =>
      'Megmutatja a beállított UTC-eltolást órában.';

  @override
  String get companionCli_helpSetTimezone =>
      'Beállítja az UTC-eltolást −12 és +14 óra között, tört értékekkel is.';

  @override
  String get companionCli_helpSetPin =>
      'Beállítja a BLE PIN-kódot. A set pin után adja meg saját számjegyes PIN-kódját.';

  @override
  String get companionCli_helpGetCad =>
      'Megmutatja, hogy be van-e kapcsolva a csatornaaktivitás-érzékelés (CAD).';

  @override
  String get companionCli_helpSetCad =>
      'Be- vagy kikapcsolja a csatornaaktivitás-érzékelést (CAD).';

  @override
  String get companionCli_helpGetRxGain =>
      'Megmutatja a rádiócsip megnövelt vételi erősítésének állapotát.';

  @override
  String get companionCli_helpSetRxGain =>
      'Be- vagy kikapcsolja a megnövelt vételi erősítést. A rádiócsip illesztőprogramjának támogatása szükséges.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Megmutatja a flood csomagok útvonal-kivonatának hosszmódját: 0 = 1 bájt, 1 = 2 bájt, 2 = 3 bájt ugrásonként.';

  @override
  String get companionCli_helpSetTx =>
      'Beállítja a LoRa adóteljesítményét dBm-ben, és a rádió-illesztőprogramon keresztül azonnal alkalmazza.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Ezek a parancsok csak a Wi-Fi-interfésszel fordított firmware-ben érhetők el. A beállítások módosítása újraindítást igényel.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Megmutatja a beállított Wi-Fi-hálózatnevet (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Egyszerű szövegként megmutatja a mentett Wi-Fi-jelszót.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Megmutatja, hogy a Wi-Fi engedélyezve van-e a beállításokban: 0 vagy 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Megmutatja, hogy a csomópont jelenleg csatlakozik-e Wi-Fi-hez.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Megmutatja a csomópont IP-címét a Wi-Fi-hálózaton, vagy jelzi, hogy nincs kapcsolat.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Beállítja a Wi-Fi-hálózat nevét. Az alkalmazáshoz újraindítás szükséges.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Beállítja a Wi-Fi-jelszót. Az alkalmazáshoz újraindítás szükséges.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Engedélyezi (1) vagy letiltja (0) a Wi-Fi-t. Az alkalmazáshoz újraindítás szükséges.';

  @override
  String get companionCli_helpClearWifi =>
      'Törli a mentett Wi-Fi-hálózatnevet és -jelszót. Az alkalmazáshoz újraindítás szükséges.';

  @override
  String get companionCli_helpHardwareTitle => 'Panelspecifikus parancsok';

  @override
  String get companionCli_helpHardwareNote =>
      'Az FEM-erősítés parancsai a paneltől és az előtétmodultól függenek. A ventilátorparancsok a T-Beam 1W-n érhetők el.';

  @override
  String get companionCli_helpGetFan =>
      'Megmutatja a ventilátor módját, a hőmérsékletet, a ventilátor állapotát és a hűtési időt a T-Beam 1W-n.';

  @override
  String get companionCli_helpSetFan =>
      'Beállítja a T-Beam 1W ventilátorának módját: be, ki vagy automatikus.';

  @override
  String get companionCli_helpSetFanLow =>
      'Beállítja a ventilátor alsó hőmérsékleti küszöbét °C-ban: 0–100, a fan.hi alatt.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Beállítja a ventilátor felső hőmérsékleti küszöbét °C-ban: a fan.lo felett, legfeljebb 120.';

  @override
  String get updates_automaticCheck => 'Frissítések keresése a GitHubon';

  @override
  String get updates_check => 'Frissítések keresése';

  @override
  String get updates_checking => 'Frissítések keresése…';

  @override
  String get updates_available => 'Frissítés érhető el! Kiadások megnyitása…';

  @override
  String get updates_found =>
      'Új verzió érhető el! Koppints a kiadások oldalának megnyitásához.';

  @override
  String get updates_notFound => 'Nem található frissítés';

  @override
  String get updates_failed => 'Nem sikerült frissítéseket keresni';

  @override
  String get updates_commitUnknown => 'nincs megadva';

  @override
  String get updates_errorMissingCommit =>
      'Ez a build nem tartalmazza az alkalmazás commitjának teljes SHA-azonosítóját.';

  @override
  String get updates_errorUnknownCommit =>
      'A telepített build commitja nem érhető el a GitHub-tárolóban.';

  @override
  String get updates_errorDiverged =>
      'A telepített build és a kiadás előzményei eltérő ágra kerültek; nem állapítható meg, melyik az újabb.';

  @override
  String get updates_errorNetwork =>
      'A GitHub nem érhető el. Ellenőrizd az internetkapcsolatot.';

  @override
  String get updates_errorTimeout => 'A GitHub nem válaszolt időben.';

  @override
  String get updates_errorRateLimit =>
      'A GitHub átmenetileg korlátozta a kéréseket. Próbáld újra később.';

  @override
  String updates_errorHttp(int code) {
    return 'A GitHub $code HTTP-hibát adott vissza.';
  }

  @override
  String get updates_errorResponse =>
      'A GitHub érvénytelen kiadási vagy commitadatokat adott vissza.';

  @override
  String get updates_errorStorage =>
      'Nem sikerült menteni a frissítéskeresés állapotát.';

  @override
  String get updates_errorBrowser =>
      'Nem sikerült megnyitni a kiadások oldalát a böngészőben.';

  @override
  String get notification_lowBatteryTitle => 'Alacsony töltöttség';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceName akkumulátorának töltöttsége: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'A rádióbeállítások érvénybe léptek, de a csomópont nem erősítette meg az útvonalhash új méretét';

  @override
  String get channels_notificationSettings => 'Értesítési beállítások';

  @override
  String get channels_notifyAll => 'Összes üzenet';

  @override
  String get channels_notifyMentionsOnly => 'Csak említések';

  @override
  String get channels_notifyNone => 'Némít';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Értesítések: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Több névjegynek azonos az előtagja. A név csak feltételezés; a névjegyműveletek ennél a bejegyzésnél nem érhetők el.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Koppints további csomópontokra ugrások hozzáadásához, válaszd ki a nyomkövetés visszatérését, majd koppints az Útvonal-nyomkövetés indítása gombra.';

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
  String get map_pathTraceModeRoundTrip => 'Oda-vissza';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'A nyomkövetés ezeken az ugrásokon át megy ki, és ugyanazon az úton jön vissza.';

  @override
  String get map_pathTraceModeAsEntered => 'Megadott sorrendben';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'A nyomkövetés pontosan ezeket az ugrásokat követi. A hozzád visszavezető ugrásokat magadnak kell hozzáadnod.';

  @override
  String get map_pathTraceViewLast => 'Utolsó eredmény megtekintése';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'A rádió nem erősítette meg az eltávolítást. A névjegy nem lett eltávolítva.';

  @override
  String get contacts_removeAutoAddNote =>
      'A rádiód automatikusan hozzáadja ezt a névjegytípust, ezért a következő hirdetésekor visszakerül. Az eltávolítás megtartásához kapcsold ki az automatikus hozzáadást a Névjegyek beállításaiban.';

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
      'Csatlakozz csatornához vagy közösséghez a QR-kódja alapján.';

  @override
  String get channels_joinChannelTitle => 'Csatlakozás csatornához';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Hozzáadod a(z) \"$name\" csatornát a rádiódhoz?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return 'A(z) \"$name\" már a rádiódon van';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Hely frissítése';

  @override
  String get map_locationUpdated => 'Hely frissítve';

  @override
  String map_locationNotShared(String name) {
    return '$name helyadat nélkül válaszolt';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Nincs válasz tőle: $name';
  }

  @override
  String get repeater_floodMaxAdvert => 'Advert flood max ugrás';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'A flood advert által megtehető legtöbb ugrás (0-64, alapértelmezett 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Régió nélküli flood max ugrás';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'A régióhatókör nélküli flood üzenetek legtöbb ugrása (0-64, alapértelmezett 64). Egy alacsony érték, például 3, helyben tartja a régió nélküli forgalmat.';

  @override
  String get repeater_floodMaxUnscopedUnset =>
      'Megegyezik a flood max értékével';

  @override
  String get repeater_rxDelay => 'Vételi késleltetés';

  @override
  String get repeater_rxDelayHelper =>
      'Visszatartja a gyenge jellel hallott flood csomagokat a továbbítás előtt, így az erős jelű útvonalak mennek előre, és kevesebb duplikátum kerül elküldésre (0-20, a 0 kikapcsolja).';

  @override
  String get repeater_cad => 'Csatornaaktivitás-érzékelés';

  @override
  String get repeater_cadHelper =>
      'Adás előtt figyeli a tevékenységet, és vár, amíg a csatorna foglalt. Az interferencia küszöbbel együtt működik.';

  @override
  String get repeater_adcMultiplier => 'Akkumulátorfeszültség kalibrálása';

  @override
  String get repeater_adcMultiplierHelper =>
      'Az akkumulátorfeszültség-olvasás szorzója (0-10). A 0 a panel alapértelmezett értékét használja.';

  @override
  String get repeater_boardSupportNote =>
      'Nem minden panel támogatja ezt. A nem támogató panelek elutasítják a módosítást.';

  @override
  String get repeater_extraSf => 'További Spreading Factorok (SF)';

  @override
  String get repeater_extraSfHelper =>
      'Legfeljebb 3 további Spreading Factor (SF), amelyeken egyszerre figyel, vesszővel elválasztva (például 9,10). Hagyja üresen a kikapcsoláshoz.';

  @override
  String get repeater_lr2021Only =>
      'Csak LR2021 rádiós átjátszókhoz. A többi átjátszó nem rendelkezik ezzel a beállítással, és elutasítja azt.';

  @override
  String get chatBackground_choosePicture => 'Kép kiválasztása';

  @override
  String get chatBackground_fade => 'Halványítás';

  @override
  String get chatBackground_none => 'Nincs';

  @override
  String get chatBackground_picture => 'Kép';

  @override
  String get chatBackground_pictureFailed =>
      'Ezt a képet nem sikerült használni';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'A(z) „$name” témád minden csevegésben beállítja a hátteret. Kapcsold ki ezt a témában, hogy ezt használhasd.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Csak ennél a csevegésnél';

  @override
  String get chatBackground_title => 'Csevegés háttere';

  @override
  String get themes_accent => 'Kiemelőszín';

  @override
  String get themes_accentHelp =>
      'Gombok, kiemelések és a saját üzenetbuborékaid';

  @override
  String get themes_background => 'Háttér';

  @override
  String get themes_backgroundHelp => 'Sötét háttérrel sötét téma lesz';

  @override
  String get themes_builtIn => 'Beépített';

  @override
  String get themes_chatBackground => 'Csevegés háttere';

  @override
  String get themes_chatBackgroundEverywhere => 'Használat minden csevegésben';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Az egyes csevegésekhez beállított hátteret is felülírja';

  @override
  String get themes_chatBackgroundHelp =>
      'Azokban a csevegésekben jelenik meg, amelyeknek nincs saját hátterük';

  @override
  String get themes_codeCopied => 'Témakód másolva';

  @override
  String get themes_copyCode => 'Témakód másolása';

  @override
  String themes_copyName(String name) {
    return '$name másolata';
  }

  @override
  String get themes_create => 'Téma létrehozása';

  @override
  String get themes_customize => 'Másolat testreszabása';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Alapszínek, a Világos / Sötét beállítást követi';

  @override
  String themes_deleteConfirm(String name) {
    return 'Törlöd a(z) „$name” témát?';
  }

  @override
  String get themes_editTitle => 'Téma szerkesztése';

  @override
  String get themes_exportAll => 'Témáim exportálása';

  @override
  String get themes_exportFailed => 'A témákat nem sikerült exportálni';

  @override
  String get themes_exportFile => 'Exportálás fájlba';

  @override
  String get themes_hexColor => 'Hexa színkód';

  @override
  String get themes_iconChanged => 'Módosítva';

  @override
  String get themes_iconPictureFailed => 'Ezt a képet nem sikerült használni';

  @override
  String get themes_iconRepeater => 'Átjátszók';

  @override
  String get themes_iconReset => 'Alapértelmezett ikon használata';

  @override
  String get themes_iconRoom => 'Szobák';

  @override
  String get themes_iconSend => 'Küldés gomb';

  @override
  String get themes_iconSensor => 'Érzékelők';

  @override
  String get themes_iconUsePicture => 'Kép használata';

  @override
  String get themes_icons => 'Ikonok';

  @override
  String get themes_iconsHelp =>
      'Koppints egy ikonra, hogy másik ikonra vagy saját képre cseréld';

  @override
  String get themes_import => 'Téma importálása';

  @override
  String get themes_importFile => 'Importálás fájlból';

  @override
  String get themes_importFileNone => 'Nem található téma ebben a fájlban';

  @override
  String themes_importFileResult(int count) {
    return '$count téma importálva';
  }

  @override
  String get themes_importHint => 'Illeszd be a téma kódját';

  @override
  String get themes_importInvalid => 'Ez nem érvényes témakód';

  @override
  String themes_imported(String name) {
    return 'A(z) „$name” téma hozzáadva';
  }

  @override
  String get themes_lowContrast =>
      'A kiemelőszín nehezen látszik ezen a háttéren';

  @override
  String get themes_mapMarkers => 'Térképjelölők';

  @override
  String get themes_mapMarkersHelp =>
      'Cseréld le a csomópontok és a te jelölődet a térképen';

  @override
  String get themes_myThemes => 'Saját témáim';

  @override
  String get themes_myThemesEmpty =>
      'Készíts saját témát egy háttér és egy kiemelőszín kiválasztásával.';

  @override
  String get themes_name => 'Név';

  @override
  String get themes_nameRequired => 'Adj nevet a témádnak';

  @override
  String get themes_newTitle => 'Új téma';

  @override
  String get themes_pasteCode => 'Témakód beillesztése';

  @override
  String get themes_preview => 'Előnézet';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'Van valaki a hálón ma este?';

  @override
  String get themes_previewOutgoing => 'Hangosan és tisztán!';

  @override
  String get themes_previewSwitch => 'Értesítések';

  @override
  String get themes_saveAndUse => 'Mentés és használat';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Témák';

  @override
  String get appSettings_holidayAnimations => 'Ünnepi üzenet-animációk';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Denevérek, pulyka, Mikulás vagy tűzijáték, ha valaki ünnepi jókívánságot küld';

  @override
  String get themes_holidays => 'Ünnepek';

  @override
  String get themes_holidayAutoSwitch => 'Automatikus váltás';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Minden ünnep témáját használja az ünnep előtt 17 nappal kezdve, magán az ünnepen is';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'A(z) $holiday téma automatikusan be van kapcsolva. Az ünnep után visszaáll a saját témád.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Automatikusan bekapcsolva';

  @override
  String get holidayGreeting_halloween =>
      'Boldog Halloweent|Boldog Halloween|Boldog Halloweent kívánok|Vidám Halloweent|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Boldog hálaadást|Boldog hálaadás napot|Boldog Thanksgivinget|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Boldog karácsonyt|Kellemes karácsonyi ünnepeket|Kellemes ünnepeket|Áldott karácsonyt|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Boldog új évet|Boldog újévet|Boldog új esztendőt|BÚÉK|Happy New Year';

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
  String get appSettings_languagePtPt => 'Português (Portugal)';

  @override
  String get receivedImage_syntheticBadge => 'MI által rekonstruálva';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Újracsatlakozás…';

  @override
  String get connectSheet_title => 'Rádió csatlakoztatása';

  @override
  String connectSheet_reconnect(String name) {
    return 'Újracsatlakozás: $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Rádió kiválasztása';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB vagy TCP';

  @override
  String get connectSheet_stopReconnecting => 'Újracsatlakozás leállítása';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Nem érhető el: $name. Ellenőrizze, hogy be van-e kapcsolva és a közelben van-e.';
  }

  @override
  String get chat_composerOffline => 'Üzenetküldéshez csatlakozzon rádióhoz';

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
  String get chess_menuGames => 'Sakkjátszmák';

  @override
  String chess_menuGamesCount(int count) {
    return 'Sakkjátszmák ($count)';
  }

  @override
  String get chess_sheetTitle => 'Sakk';

  @override
  String get chess_sectionNewGame => 'Új játszma';

  @override
  String get chess_sectionYourGames => 'Játszmáid';

  @override
  String get chess_sectionInvites => 'Nyitott felkérések';

  @override
  String get chess_sectionLive => 'Élő játszmák';

  @override
  String get chess_sectionFinished => 'Befejezett';

  @override
  String get chess_newChallenge => 'Kihívás valakinek';

  @override
  String get chess_newChallengeSubtitle =>
      'Válassz valakit, akit nemrég hallottál ezen a csatornán';

  @override
  String get chess_newOpenInvite => 'Nyitott felkérés közzététele';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Bárki elfogadhatja ezen a csatornán';

  @override
  String get chess_emptyTitle => 'Még nincs játszma';

  @override
  String get chess_emptySubtitle =>
      'Hívj ki valakit, vagy tegyél közzé nyitott felkérést. A csatornán bárki nézheti.';

  @override
  String chess_vs(String white, String black) {
    return '$white – $black';
  }

  @override
  String get chess_unknownPlayer => 'Ismeretlen';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter kihívta: $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Nyitott felkérésed';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Kihívtad: $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Játszma vele: $name';
  }

  @override
  String get chess_rowStarting => 'Várakozás a játszma kezdetére';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return '$number. lépés · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name ellenfelet keres';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name kihívott téged';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Idő lépésenként: $deadline';
  }

  @override
  String get chess_accept => 'Elfogadás';

  @override
  String get chess_decline => 'Elutasítás';

  @override
  String get chess_remove => 'Eltávolítás';

  @override
  String get chess_cancelInvite => 'Felkérés visszavonása';

  @override
  String get chess_cancelInviteTitle => 'Visszavonod ezt a felkérést?';

  @override
  String get chess_sendFailed =>
      'A küldés nem sikerült. Ellenőrizd a rádiókapcsolatot.';

  @override
  String chess_challengeSent(String name) {
    return 'Kihívás elküldve: $name';
  }

  @override
  String get chess_inviteSent => 'Nyitott felkérés közzétéve';

  @override
  String get chess_pickOpponent => 'Kit hívsz ki?';

  @override
  String get chess_noRecentSenders => 'Ezen a csatornán nemrég senki sem írt.';

  @override
  String get chess_deadlineLabel => 'Idő lépésenként';

  @override
  String get chess_deadlineNone => 'Nincs korlát';

  @override
  String get chess_deadline15m => '15 perc';

  @override
  String get chess_deadline1h => '1 óra';

  @override
  String get chess_deadline6h => '6 óra';

  @override
  String get chess_deadline1d => '1 nap';

  @override
  String get chess_deadline3d => '3 nap';

  @override
  String get chess_colourLabel => 'Színed';

  @override
  String get chess_colourRandom => 'Véletlen';

  @override
  String get chess_colourWhite => 'Világos';

  @override
  String get chess_colourBlack => 'Sötét';

  @override
  String get chess_sendChallenge => 'Kihívás küldése';

  @override
  String get chess_postInvite => 'Felkérés közzététele';

  @override
  String get chess_gameGone => 'Ez a játszma már nem elérhető.';

  @override
  String chess_playerYou(String name) {
    return '$name (te)';
  }

  @override
  String get chess_toMoveChip => 'Lépésen van';

  @override
  String get chess_statusYourMove => 'Te lépsz';

  @override
  String chess_statusWaiting(String name) {
    return 'Várakozás rá: $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name lép';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Erre a lépésre még $time van hátra';
  }

  @override
  String get chess_statusOverdue => 'Az erre a lépésre szánt idő lejárt';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name döntetlent ajánl';
  }

  @override
  String get chess_statusUnknownPosition =>
      'A tábla a következő lépéssel jelenik meg.';

  @override
  String get chess_statusUnverified =>
      'A játékosok még nincsenek megerősítve. Kérj frissítést az ellenőrzésükhöz.';

  @override
  String get chess_statusPlayersUnchecked =>
      'A játékosok nincsenek megerősítve: ez a telefon nem hallotta a felkérést.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Előfordulhat, hogy a lépésed nem ment el. Koppints a „Frissítés kérése” gombra az újraküldéshez.';

  @override
  String get chess_actionResign => 'Feladás';

  @override
  String get chess_actionOfferDraw => 'Döntetlen ajánlása';

  @override
  String get chess_actionAcceptDraw => 'Döntetlen elfogadása';

  @override
  String get chess_actionClaimTimeout => 'Nyerés követelése időtúllépés miatt';

  @override
  String get chess_actionNudge => 'Frissítés kérése';

  @override
  String get chess_actionNudgeTooltip =>
      'Kérd meg a játékosokat, hogy küldjék el újra a legutóbbi lépést';

  @override
  String get chess_resignConfirmTitle => 'Feladod ezt a játszmát?';

  @override
  String get chess_resignConfirmBody => 'Az ellenfeled nyer.';

  @override
  String get chess_movesTitle => 'Lépések';

  @override
  String get chess_noMovesYet => 'Még nincs lépés';

  @override
  String get chess_movesMissed => '(kimaradt)';

  @override
  String get chess_promoteTitle => 'Átváltozás';

  @override
  String get chess_pieceQueen => 'Vezér';

  @override
  String get chess_pieceRook => 'Bástya';

  @override
  String get chess_pieceBishop => 'Futó';

  @override
  String get chess_pieceKnight => 'Huszár';

  @override
  String get chess_pieceKing => 'Király';

  @override
  String get chess_piecePawn => 'Gyalog';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, világos';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, sötét';
  }

  @override
  String get chess_resultDraw => 'Döntetlen';

  @override
  String chess_resultWon(String name) {
    return '$name nyert';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Matt';

  @override
  String get chess_endResignation => 'Feladás';

  @override
  String get chess_endTimeout => 'Időtúllépés';

  @override
  String get chess_endDrawAgreed => 'Megegyezéses döntetlen';

  @override
  String get chess_endStalemate => 'Patt';

  @override
  String get chess_endInsufficient => 'Nincs elég figura a mattadáshoz';

  @override
  String get chess_endFiftyMoves => 'Ötvenlépéses szabály';

  @override
  String get chess_endRepetition => 'Állásismétlés';

  @override
  String get chess_endCancelled => 'Felkérés visszavonva';

  @override
  String get chess_endDeclined => 'Kihívás elutasítva';

  @override
  String get chess_endExpired => 'A felkérés lejárt';

  @override
  String get chess_endTaken => 'Valaki más előbb elfogadta';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours ó $minutes perc';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days n $hours ó';
  }

  @override
  String get chess_notificationSender => 'Sakk';

  @override
  String chess_notifyChallenge(String name) {
    return '$name kihívott egy játszmára';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name elfogadta a játszmádat';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name elfogadta a játszmádat. Világossal játszol, te lépsz.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name elutasította a kihívásodat';
  }

  @override
  String get chess_notifyTaken => 'Valaki más előbb elfogadta ezt a játszmát';

  @override
  String get chess_notifyGameStartedYourMove =>
      'A játszmád elindult. Világossal játszol, te lépsz.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name lépett: $move. Te jössz.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'A $name elleni játszmád véget ért';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name feladta. Te nyertél.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name döntetlent ajánl';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name elfogadta a döntetlent';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name időtúllépés miatt nyerést követelt';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name sakkjátszmát kezdett $opponent ellen';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name ezt lépte: $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name feladta';
  }

  @override
  String get chess_noticeWatch => 'Megtekintés';

  @override
  String get appSettings_gameNotices => 'Játszmaértesítések a csatornákon';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Megjeleníti a sakkjátszmákat a csatorna csevegésében. Egy csatornán a menüjéből elrejtheted. Az elrejtés nem állítja le a játszmát.';

  @override
  String get channels_gameNotices => 'Játszmaértesítések';

  @override
  String get channels_gameNoticesShown => 'Látszik ezen a csatornán';

  @override
  String get channels_gameNoticesHidden => 'Rejtve ezen a csatornán';

  @override
  String get channels_gameNoticesDefault => 'Az alkalmazás alapértelmezése';

  @override
  String get chess_moveConfirmTitle => 'Meglépi ezt a lépést?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Biztosan ezt szeretnéd lépni: $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Lépés';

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
