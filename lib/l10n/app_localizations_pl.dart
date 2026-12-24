// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Kontakty';

  @override
  String get nav_channels => 'Kanały';

  @override
  String get nav_map => 'Mapa';

  @override
  String get common_cancel => 'Anuluj';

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
  String get backupRestore_title => 'Kopia zapasowa i przywracanie';

  @override
  String get backupRestore_subtitle =>
      'Zapisz lub przywróć dane aplikacji i ustawienia radia';

  @override
  String get backupRestore_import => 'Importuj';

  @override
  String get backupRestore_selectImportFile => 'Importuj plik';

  @override
  String get backupRestore_password => 'Hasło (opcjonalnie)';

  @override
  String get backupRestore_items => 'Elementy kopii zapasowej i przywracania';

  @override
  String get backupRestore_locationSettings => 'Ustawienia lokalizacji';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Klucz prywatny (wrażliwy)';

  @override
  String get backupRestore_ipfsKey => 'Klucz API IPFS (wrażliwy)';

  @override
  String get backupRestore_stadiaMapKey => 'Klucz API Stadia Maps (wrażliwy)';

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
  String get common_ok => 'Dobrze';

  @override
  String get common_connect => 'Połącz';

  @override
  String get common_unknownDevice => 'Nieznane urządzenie';

  @override
  String get common_save => 'Zapisz';

  @override
  String get common_delete => 'Usuń';

  @override
  String get common_deleteAll => 'Usuń wszystko';

  @override
  String get common_close => 'Zamknij';

  @override
  String get common_done => 'Gotowe';

  @override
  String get common_edit => 'Edytuj';

  @override
  String get common_add => 'Dodaj';

  @override
  String get common_settings => 'Ustawienia';

  @override
  String get common_disconnect => 'Odłącz';

  @override
  String get common_connected => 'Połączono';

  @override
  String get common_disconnected => 'Odłączony';

  @override
  String get common_create => 'Utwórz';

  @override
  String get common_continue => 'Kontynuuj';

  @override
  String get common_share => 'Udostępnij';

  @override
  String get common_copy => 'Kopiuj';

  @override
  String get common_retry => 'Ponów';

  @override
  String get common_hide => 'Ukryj';

  @override
  String get common_remove => 'Usuń';

  @override
  String get common_enable => 'Włącz';

  @override
  String get common_disable => 'Wyłącz';

  @override
  String get common_undo => 'Wycofaj';

  @override
  String get messageStatus_sent => 'Wysłane';

  @override
  String get messageStatus_delivered => 'Dostarczone';

  @override
  String get messageStatus_pending => 'Wysyłanie';

  @override
  String get messageStatus_failed => 'Nie udało się wysłać';

  @override
  String get messageStatus_repeated => 'Usłyszano powtórzenie';

  @override
  String get messageStatus_failedChannel =>
      'Twoje radio nie mogło wysłać tej wiadomości.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Za mało przekaźników jeszcze nie usłyszało. Wysłano ponownie $resends z $maxResends razy.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Wysłane, ale odpowiedź usłyszano tylko przez $hops z $required przekaźników. Mogła jednak dotrzeć dalej, niż Twoje radio jest w stanie usłyszeć.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Wysłane. Kanały nie potwierdzają dostarczenia, więc to oznacza tylko, że Twoje radio je wysłało.';

  @override
  String get messageStatus_sentDirect =>
      'Wysłane. Oczekiwanie na potwierdzenie od kontaktu.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razy',
      many: '$count razy',
      few: '$count razy',
      one: '1 raz',
    );
    return 'Usłyszano powtórnie $_temp0. Pobliskie przekaźniki przekazały je dalej.';
  }

  @override
  String get common_reboot => 'Uruchom ponownie';

  @override
  String get common_loading => 'Ładowanie...';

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
  String get common_autoRefresh => 'Automatyczne odświeżanie';

  @override
  String get common_interval => 'Interwał';

  @override
  String get common_default => 'Domyślne';

  @override
  String get common_clear => 'Wyczyść';

  @override
  String get common_send => 'Wyślij';

  @override
  String get common_apply => 'Zastosuj';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Połącz się za pomocą protokołu TCP';

  @override
  String get tcpHostLabel => 'Adres IP';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Wprowadź adres i połącz';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Łączenie z $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Wymagany jest adres IP.';

  @override
  String get tcpErrorPortInvalid =>
      'Numer portu musi mieścić się w zakresie od 1 do 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Transport TCP nie jest obsługiwany na tej platformie.';

  @override
  String get tcpErrorTimedOut => 'Upłynął limit czasu połączenia TCP.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Błąd połączenia TCP: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Ostatnie połączenia';

  @override
  String get tcpBookmarksSetName => 'Ustaw nazwę zakładki';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Po oznaczeniu jako ulubione nie jest usuwane z historii połączeń';

  @override
  String get usbScreenTitle => 'Połącz przez USB';

  @override
  String get usbScreenSubtitle =>
      'Wybierz wykryte urządzenie szeregowe i połącz się bezpośrednio ze swoim węzłem MeshCore.';

  @override
  String get usbScreenStatus => 'Wybierz urządzenie USB';

  @override
  String get usbScreenNote =>
      'Port szeregowy USB jest aktywny na urządzeniach z systemem Android i platformach stacjonarnych, które go obsługują.';

  @override
  String get usbScreenEmptyState =>
      'Nie znaleziono żadnych urządzeń USB. Podłącz jedno i zaktualizuj.';

  @override
  String get usbErrorPermissionDenied =>
      'Zostało odrzucone żądanie dostępu przez USB.';

  @override
  String get usbErrorDeviceMissing =>
      'Wybrane urządzenie USB nie jest już dostępne.';

  @override
  String get usbErrorInvalidPort => 'Wybierz prawidłowe urządzenie USB.';

  @override
  String get usbErrorBusy =>
      'Kolejne żądanie połączenia przez USB jest już w trakcie realizacji.';

  @override
  String get usbErrorNotConnected => 'Brak podłączonego urządzenia USB.';

  @override
  String get usbErrorOpenFailed =>
      'Nie udało się otworzyć wybranego urządzenia USB.';

  @override
  String get usbErrorConnectFailed =>
      'Nie udało się połączyć z wybranym urządzeniem USB.';

  @override
  String get usbErrorUnsupported =>
      'Port szeregowy USB nie jest obsługiwany na tym urządzeniu.';

  @override
  String get usbErrorAlreadyActive => 'Połączenie USB jest już aktywne.';

  @override
  String get usbErrorNoDeviceSelected => 'Nie wybrano żadnego urządzenia USB.';

  @override
  String get usbErrorPortClosed => 'Połączenie USB nie jest aktywne.';

  @override
  String get usbErrorConnectTimedOut =>
      'Upłynął limit czasu połączenia. Upewnij się, że urządzenie ma oprogramowanie \"USB Companion\".';

  @override
  String get usbFallbackDeviceName => 'Urządzenie Web Serial';

  @override
  String get usbStatus_notConnected => 'Wybierz urządzenie USB';

  @override
  String get usbStatus_connecting => 'Łączenie z urządzeniem USB...';

  @override
  String get usbStatus_searching => 'Wyszukiwanie urządzeń USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Błąd połączenia USB: $error';
  }

  @override
  String get scanner_scanning => 'Skanowanie urządzeń...';

  @override
  String get scanner_connecting => 'Łączenie...';

  @override
  String get scanner_disconnecting => 'Odłączanie...';

  @override
  String get scanner_notConnected => 'Nie połączono';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Połączono z $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Wyszukiwanie urządzeń MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Naciśnij Skan, aby znaleźć urządzenia MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Połączenie nieudane: $error';
  }

  @override
  String get scanner_stop => 'Zatrzymaj';

  @override
  String get scanner_scan => 'Przeskanuj';

  @override
  String get scanner_bluetoothOff => 'Bluetooth jest wyłączony';

  @override
  String get scanner_bluetoothOffMessage =>
      'Prosimy włączyć Bluetooth, aby przeskanować urządzenia.';

  @override
  String get scanner_chromeRequired => 'Wymagana przeglądarka Chrome';

  @override
  String get scanner_chromeRequiredMessage =>
      'Ta aplikacja internetowa wymaga przeglądarki Google Chrome lub opartej na Chromium do obsługi Bluetooth.';

  @override
  String get scanner_enableBluetooth => 'Włącz Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth nie jest dostępny w przeglądarce. Połącz się przez USB.';

  @override
  String get device_quickSwitch => 'Szybka zmiana';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Ustawienia';

  @override
  String get settings_deviceInfo => 'Informacje o urządzeniu';

  @override
  String get settings_appSettings => 'Ustawienia aplikacji';

  @override
  String get settings_appSettingsSubtitle =>
      'Powiadomienia, wiadomości i preferencje mapy';

  @override
  String get settings_nodeSettings => 'Ustawienia węzła';

  @override
  String get settings_nodeName => 'Nazwa węzła';

  @override
  String get settings_nodeNameNotSet => 'Nie ustawiono';

  @override
  String get settings_nodeNameHint => 'Wprowadź nazwę węzła';

  @override
  String get settings_nodeNameUpdated => 'Nazwa zaktualizowana';

  @override
  String get settings_radioSettings => 'Ustawienia radia';

  @override
  String get settings_radioSettingsSubtitle =>
      'Częstotliwość, moc, współczynnik rozpraszania';

  @override
  String get settings_radioSettingsUpdated =>
      'Ustawienia radia zostały zaktualizowane';

  @override
  String get settings_regionSettings => 'Regiony';

  @override
  String get settings_regionSettingsSubtitle =>
      'Zarządzanie zapisanymi regionami';

  @override
  String get settings_regionEmptyExplanation =>
      'Regiony ograniczają wiadomości flood do przekaźników z danego obszaru. Pobierz je z pobliskich przekaźników lub dodaj region po nazwie.';

  @override
  String get settings_regionFetchFromRepeaters => 'Pobierz z przekaźników';

  @override
  String get settings_regionDefault => 'Domyślny region';

  @override
  String get settings_regionDefaultSubtitle =>
      'Używany przez kanały bez własnego regionu';

  @override
  String get settings_regionDefaultNone => 'Brak';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Domyślny region radia ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Brak regionu (bez ograniczenia)';

  @override
  String get settings_regionRadioDefault => 'Domyślny region radia';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Zapisany w radiu. Używają go floody wysłane bez regionu, z tej aplikacji i z każdej innej aplikacji połączonej z radiem.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Zaktualizowano domyślny region radia';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Nie udało się zaktualizować domyślnego regionu radia';

  @override
  String get settings_regionManagement_screenTitle => 'Zarządzanie regionami';

  @override
  String get settings_regionNameHint => 'Wprowadź nazwę regionu';

  @override
  String get settings_regionAddRegion => 'Dodaj region';

  @override
  String get settings_regionFetchRegions => 'Pobierz regiony z repeaterów';

  @override
  String get settings_regionFetchRegionsFail => 'Nie znaleziono regionów';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Ten region został już dodany';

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
  String get settings_regionName => 'Nazwa regionu';

  @override
  String get settings_regionDeleted => 'Region usunięty';

  @override
  String get settings_deleteRegion => 'Usuń region';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Usunąć \"$region\" z listy regionów?';
  }

  @override
  String get settings_location => 'Lokalizacja';

  @override
  String get settings_locationSubtitle => 'Koordynaty GPS';

  @override
  String get settings_locationUpdated =>
      'Lokalizacja i ustawienia GPS zostały zaktualizowane';

  @override
  String get settings_locationBothRequired =>
      'Wprowadź zarówno szerokość, jak i długość geograficzną.';

  @override
  String get settings_locationInvalid =>
      'Nieprawidłowa szerokość geograficzna lub długość geograficzna.';

  @override
  String get settings_locationGPSEnable => 'Włącz GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Włącza automatyczne aktualizowanie pozycji za pomocą GPS.';

  @override
  String get settings_locationIntervalSec => 'Interwał dla GPS (Sekundy)';

  @override
  String get settings_locationIntervalInvalid =>
      'Interwał musi wynosić co najmniej 60 sekund i mniej niż 86400 sekund.';

  @override
  String get settings_latitude => 'Szerokość';

  @override
  String get settings_longitude => 'Długość';

  @override
  String get settings_contactSettings => 'Ustawienia kontaktów';

  @override
  String get settings_contactSettingsSubtitle =>
      'Ustawienia dotyczące sposobu dodawania kontaktów';

  @override
  String get settings_privacyMode => 'Tryb prywatności';

  @override
  String get settings_privacyModeSubtitle =>
      'Ukryj nazwę/lokalizację w rozgłoszeniach';

  @override
  String get settings_privacyModeToggle =>
      'Włącz tryb prywatności, aby ukryć swoją nazwę i lokalizację w rozgłoszeniach.';

  @override
  String get settings_privacyModeEnabled => 'Tryb prywatności włączony';

  @override
  String get settings_privacyModeDisabled => 'Tryb prywatności wyłączony';

  @override
  String get settings_privacy => 'Ustawienia prywatności';

  @override
  String get settings_privacySubtitle =>
      'Kontroluj jakie informacje są udostępniane.';

  @override
  String get settings_privacySettingsDescription =>
      'Wybierz jakie informacje urządzenie udostępni innym.';

  @override
  String get settings_denyAll => 'Odmów wszystkim';

  @override
  String get settings_allowByContact => 'Tylko kontakty, którym zezwolę';

  @override
  String get settings_allowAll => 'Zezwalaj na wszystko';

  @override
  String get settings_telemetryBaseMode => 'Tryb podstawowy telemetrii';

  @override
  String get settings_telemetryLocationMode => 'Tryb położenia telemetrycznego';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Tryb środowiska telemetrycznego';

  @override
  String get settings_telemetryPerContactHint =>
      'Aby zezwolić kontaktowi, otwórz jego czat i wybierz Ustawienia kontaktów z menu.';

  @override
  String get settings_advertLocation => 'Lokalizacja w rozgłoszeniu';

  @override
  String get settings_advertLocationSubtitle =>
      'Uwzględnij lokalizację w rozgłoszeniu';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatyczne rozgłoszenie zero-hop przy aktualizacji GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Gdy lokalizacja GPS się zmieni, wyślij rozgłoszenie zero-hop (wymaga opcji Lokalizacja w rozgłoszeniu).';

  @override
  String get settings_multiAck => 'Wielokrotne potwierdzenia odbioru';

  @override
  String get settings_multiAckSubtitle =>
      'Wysyłaj dodatkowe potwierdzenia ACK dla lepszego dostarczenia; zużywa więcej czasu w eterze';

  @override
  String get settings_telemetryModeUpdated =>
      'Tryb telemetryczny zaktualizowany';

  @override
  String get settings_actions => 'Działania';

  @override
  String get settings_export => 'Eksportuj';

  @override
  String get settings_exportSubtitle =>
      'Eksportuj kontakty i przekaźniki jako GPX';

  @override
  String get settings_deleteAllPaths => 'Usuń wszystkie trasy';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Usuń z kontaktów wszystkie lokalne dane o trasach. Trasy zapisane w węźle nie zostaną zmienione.';

  @override
  String get settings_sendAdvertisement => 'Wyślij rozgłoszenie';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Rozgłoś swoją obecność teraz';

  @override
  String get settings_advertisementSent => 'Rozgłoszenie wysłane';

  @override
  String get settings_syncTime => 'Synchronizacja czasu';

  @override
  String get settings_syncTimeSubtitle =>
      'Ustaw zegar urządzenia na czas telefonu.';

  @override
  String get settings_timeSynchronized => 'Czas zsynchronizowany';

  @override
  String get settings_refreshContacts => 'Odśwież Kontakty';

  @override
  String get settings_refreshContactsSubtitle =>
      'Odśwież listę kontaktów z urządzenia';

  @override
  String get settings_rebootDevice => 'Zrestartuj Urządzenie';

  @override
  String get settings_rebootDeviceSubtitle => 'Zrestartuj urządzenie MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Czy na pewno chcesz zrestartować urządzenie? Będziesz odłączony.';

  @override
  String get settings_debug => 'Debugowanie';

  @override
  String get settings_companionDebugLog =>
      'Dziennik debugowania urządzenia towarzyszącego';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Polecenia, odpowiedzi i surowe dane związane z protokołami BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Dziennik debugowania aplikacji';

  @override
  String get settings_appDebugLogSubtitle => 'Komunikaty debugowania aplikacji';

  @override
  String get settings_about => 'O aplikacji';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) w wersji $version';
  }

  @override
  String get settings_aboutLegalese => 'Projekt MeshCore Open Source 2026';

  @override
  String get settings_aboutDescription =>
      'Otwartoźródłowy klient Flutter dla urządzeń MeshCore LoRa do sieci mesh.';

  @override
  String get settings_aboutModDescription =>
      'Modyfikacja «Advanced» opiera się na oryginalnym meshcore_open i wprowadza zmiany zaproponowane w repozytorium oryginalnej aplikacji lub specyficzne dla obszaru użytkowania, a przez to niezgłoszone jako pull request.';

  @override
  String get settings_aboutModLink =>
      'Wydania na Githubie: \nhttps://github.com/HDDen/meshcore-open/releases \nGrupa modyfikacji na Telegramie: \nhttps://t.me/mcoadvanced \nStrona modyfikacji: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Dane wysokościowe LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Nazwa';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'Nazwa płytki';

  @override
  String get settings_infoStatus => 'Stan';

  @override
  String get settings_infoBattery => 'Bateria';

  @override
  String get settings_infoPublicKey => 'Klucz Publiczny';

  @override
  String get settings_infoContactsCount => 'Liczba kontaktów';

  @override
  String get settings_infoChannelCount => 'Liczba kanałów';

  @override
  String get settings_infoFirmware => 'Wersja firmware\'u';

  @override
  String get settings_presets => 'Presety';

  @override
  String get settings_presetCustom => 'Niestandardowy';

  @override
  String get settings_radioMatchWarning =>
      'Wszystkie węzły, z którymi rozmawiasz, muszą używać tej samej częstotliwości, przepustowości i SF. Współczynnik kodowania (CR) może się różnić.';

  @override
  String get settings_frequency => 'Częstotliwość (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid =>
      'Nieprawidłowa częstotliwość (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Szerokość pasma';

  @override
  String get settings_spreadingFactor => 'Współczynnik rozpraszania';

  @override
  String get settings_codingRate => 'Współczynnik kodowania';

  @override
  String get settings_txPower => 'Moc TX (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min do $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Nieprawidłowa moc TX (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Powtarzanie poza siecią';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Częstotliwość ustawiona na $freq MHz dla powtórzeń poza siecią';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Pozwól temu urządzeniu powtarzać pakiety danych dla innych urządzeń.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Powtarzanie poza siecią wymaga częstotliwości 433, 869.495 lub 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Błąd: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle =>
      'Opóźnienie ręcznego ponownego wysyłania';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Wpływa również na wewnętrzny mechanizm eliminowania podwójnego wyświetlania wiadomości wychodzących';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Ogranicz wychodzący payload kanałów, bajty';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'Limit uwzględnia tekst wiadomości oraz nazwę nadawcy. Zaobserwowano, że gdy wiadomość przekroczy określoną liczbę bajtów, potwierdzenia retransmisji pakietów przestają być przesyłane. Jest to szczególnie widoczne przy połączeniach BLE. Przybliżony próg, przy którym potwierdzenia nadal działają, wynosi 139 bajtów. Dla TCP/USB limit wynosi około 150 bajtów.';

  @override
  String get settings_quickAnswersTitle => 'Szybkie odpowiedzi';

  @override
  String get settings_quickAnswersSubtitle =>
      'Lista fraz dostępnych do wyboru jako szybkie odpowiedzi. Są przypisywane do kontaktów/kanałów w ich ustawieniach.';

  @override
  String get settings_quickAnswersAddText => 'Wpisz tekst';

  @override
  String get settings_quickAnswersEditText => 'Edytuj odpowiedź';

  @override
  String get settings_quickAnswersSelect => 'Włącz te odpowiedzi';

  @override
  String get settings_quickAnswersExists => 'Już istnieje';

  @override
  String get settings_quickAnswersNotAdded =>
      'Nie dodano jeszcze szybkich odpowiedzi dla tego czatu!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Wyślij po wybraniu';

  @override
  String get appSettings_title => 'Ustawienia aplikacji';

  @override
  String get appSettings_appearance => 'Wygląd';

  @override
  String get appSettings_theme => 'Motyw';

  @override
  String get appSettings_themeSystem => 'Domyślne ustawienia systemu';

  @override
  String get appSettings_themeLight => 'Jasny';

  @override
  String get appSettings_themeDark => 'Ciemne';

  @override
  String get appSettings_language => 'Język';

  @override
  String get appSettings_languageSystem => 'Domyślny systemowy';

  @override
  String get appSettings_languageEn => 'Angielski';

  @override
  String get appSettings_languageFr => 'Francuski';

  @override
  String get appSettings_languageEs => 'Hiszpański';

  @override
  String get appSettings_languageDe => 'Niemiecki';

  @override
  String get appSettings_languagePl => 'Polski';

  @override
  String get appSettings_languageSl => 'Słoweński';

  @override
  String get appSettings_languagePt => 'Portugalski (Brazylia)';

  @override
  String get appSettings_languageIt => 'Włoski';

  @override
  String get appSettings_languageZh => 'Chiński';

  @override
  String get appSettings_languageSv => 'Szwedzki';

  @override
  String get appSettings_languageNl => 'Niderlandzki';

  @override
  String get appSettings_languageSk => 'Słowacki';

  @override
  String get appSettings_languageBg => 'Bułgarski';

  @override
  String get appSettings_languageRu => 'Rosyjski';

  @override
  String get appSettings_languageUk => 'Ukraiński';

  @override
  String get repeater_pathHashModeOption0 => '1 bajt';

  @override
  String get repeater_pathHashModeOption1 => '2 bajty';

  @override
  String get repeater_pathHashModeOption2 => '3 bajty';

  @override
  String get repeater_pathHashModeOption3 => '4 bajty';

  @override
  String get appSettings_enableMessageTracing => 'Włącz śledzenie wiadomości';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Pokaż szczegółowe metadane trasowania i czasu dla wiadomości';

  @override
  String get appSettings_enableTimeSeconds =>
      'Pokazuj sekundy w informacji o wiadomości';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Pokaż przycisk ukrywania klawiatury';

  @override
  String get settings_pathHashModeHelper =>
      'Rozmiar identyfikatora węzła zapisywanego w ścieżce wysyłanych pakietów flood: 1 bajt (256 identyfikatorów, do 64 skoków), 2 bajty (65 tys., do 32 skoków), 3 bajty (16 mln, do 21 skoków). Większe identyfikatory zmniejszają kolizje, ale przekaźniki z oprogramowaniem starszym niż v1.14 odrzucają pakiety z identyfikatorami 2- lub 3-bajtowymi.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Wymaga oprogramowania w wersji $version lub nowszej';
  }

  @override
  String get appSettings_channelMinHops =>
      'Wysyłaj ponownie wiadomości kanału, aż przejdą wystarczająco daleko';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Jeśli Twoja wiadomość nie wraca przez wystarczającą liczbę przekaźników, wyślij ją ponownie. Zużywa więcej czasu w eterze.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Wymagane skoki: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razy',
      many: '$count razy',
      few: '$count razy',
      one: '1 raz',
    );
    return 'Wyślij ponownie maksymalnie $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Licz także różne pobliskie przekaźniki';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Wymagane pobliskie przekaźniki: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count różnego pobliskiego przekaźnika',
      many: '$count różnych pobliskich przekaźników',
      few: '$count różne pobliskie przekaźniki',
      one: '1 pobliski przekaźnik',
    );
    return 'Uznaj wiadomość za wysłaną, gdy powtórzy ją $_temp0, nawet jeśli nie słyszysz, jak idzie dalej.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Region obok liczby hopów';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Pokaż region wiadomości kanału w tym samym wierszu co liczba hopów, zamiast pod nią.';

  @override
  String get appSettings_notifications => 'Powiadomienia';

  @override
  String get appSettings_enableNotifications => 'Włącz Powiadomienia';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Otrzymuj powiadomienia o wiadomościach i rozgłoszeniach.';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Odmowa zezwolenia na powiadomienia';

  @override
  String get appSettings_notificationsEnabled => 'Powiadomienia włączone';

  @override
  String get appSettings_notificationsDisabled => 'Powiadomienia wyłączone';

  @override
  String get appSettings_messageNotifications =>
      'Powiadomienia o wiadomościach';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Pokaż powiadomienie przy otrzymywaniu nowych wiadomości';

  @override
  String get appSettings_batteryOptimization => 'Działanie w tle';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Ustaw w ustawieniach baterii aplikacji MeshCore Open opcję „Nie optymalizuj”, aby wiadomości przychodziły w tle';

  @override
  String get appSettings_channelMessageNotifications =>
      'Powiadomienia o Wiadomościach na Kanałach';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Pokaż powiadomienie przy odbieraniu wiadomości z kanału';

  @override
  String get appSettings_advertisementNotifications =>
      'Powiadomienia o rozgłoszeniach';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Wyświetl powiadomienie, gdy zostaną wykryte nowe węzły.';

  @override
  String get appSettings_messaging => 'Wiadomości';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Wyczyść ścieżkę po maks. liczbie prób';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Resetuj ścieżkę kontaktu po 5 nieudanych próbach wysłania';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Ścieżka zostanie wyczyszczona po 5 nieudanych próbach.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Ścieżka nie zostanie automatycznie wyczyszczona.';

  @override
  String get appSettings_autoRouteRotation => 'Automatyczna rotacja trasy';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Przełączaj się między najlepszymi ścieżkami a trybem flood.';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Automatyczna rotacja tras włączona';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Automatyczna rotacja tras wyłączona';

  @override
  String get appSettings_maxRouteWeight => 'Maksymalna waga trasy';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Maksymalna waga, jaką ścieżka może zgromadzić dzięki udanym dostawom.';

  @override
  String get appSettings_initialRouteWeight => 'Początkowa waga trasy';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Początkowa waga dla nowych, odkrytych ścieżek';

  @override
  String get appSettings_routeWeightSuccessIncrement => 'Wzrost wagi sukcesu';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Waga dodana do ścieżki po pomyślnym dostarczeniu';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Zmniejszenie wagi po niepowodzeniu';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Waga usunięta z trasy po nieudanej dostawie';

  @override
  String get appSettings_maxMessageRetries =>
      'Maksymalna liczba prób wysłania wiadomości';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Liczba prób ponownego wysłania wiadomości przed oznaczaniem jej jako nieudanej';

  @override
  String get appSettings_battery => 'Bateria';

  @override
  String get appSettings_batteryChemistry => 'Chemia Baterii';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Ustaw dla urządzenia ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Połącz się z urządzeniem, aby wybrać';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_mapDisplay => 'Wyświetlanie mapy';

  @override
  String get appSettings_showRepeaters => 'Pokaż przekaźniki';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Wyświetl węzły przekaźników na mapie';

  @override
  String get appSettings_showChatNodes => 'Pokaż Węzły Rozmowy';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Wyświetl węzły czatu na mapie';

  @override
  String get appSettings_showOtherNodes => 'Pokaż inne węzły';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Wyświetl inne typy węzłów na mapie';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Filtrowanie Czasu';

  @override
  String get appSettings_timeFilterShowAll => 'Pokaż wszystkie węzły';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Pokaż węzły z ostatnich $hours godzin';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtr czasu mapy';

  @override
  String get appSettings_showNodesDiscoveredWithin => 'Pokaż węzły odkryte w:';

  @override
  String get appSettings_allTime => 'Cały okres';

  @override
  String get appSettings_lastHour => 'Ostatnia godzina';

  @override
  String get appSettings_last6Hours => 'Ostatnie 6 godzin';

  @override
  String get appSettings_last24Hours => 'Ostatnie 24 godziny';

  @override
  String get appSettings_lastWeek => 'Ostatni tydzień';

  @override
  String get appSettings_rasterTileSource => 'Źródło kafelków rastrowych';

  @override
  String get appSettings_stadiaEndpoint => 'Punkt końcowy Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Klucz API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Wymagane do korzystania ze Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Skonfigurowano: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Wprowadź swój klucz API Stadia Maps. Aplikacja używa go do żądań kafelków rastrowych.';

  @override
  String get appSettings_offlineMapCache => 'Pamięć podręczna map offline';

  @override
  String get appSettings_unitsTitle => 'Jednostki';

  @override
  String get appSettings_unitsMetric => 'Metryczne (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperialne (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Nie wybrano żadnego obszaru.';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Wybrany obszar (skala $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Debugowanie';

  @override
  String get appSettings_appDebugLogging => 'Logowanie Debugowania Aplikacji';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Rejestruj komunikaty debugowania aplikacji w celu diagnozowania problemów.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Logowanie debugowania aplikacji włączone';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Logowanie debugowania aplikacji wyłączone.';

  @override
  String get contacts_title => 'Kontakty';

  @override
  String get contacts_noContacts => 'Brak jeszcze kontaktów.';

  @override
  String get contacts_contactsWillAppear =>
      'Kontakty będą wyświetlane, gdy urządzenia nadają rozgłoszenia.';

  @override
  String get contacts_unread => 'Nieprzeczytane';

  @override
  String get contacts_searchContactsNoNumber => 'Wyszukaj kontakty...';

  @override
  String contacts_searchContacts(int number, String str) {
    String _temp0 = intl.Intl.pluralLogic(
      number,
      locale: localeName,
      other: 'kontaktu',
      many: 'kontaktów',
      few: 'kontakty',
      one: 'kontakt',
    );
    return 'Wyszukaj $number$str $_temp0...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Wyszukaj $number$str ulubione...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Wyszukaj $number$str Użytkowników...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Wyszukaj $number$str przekaźników...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Wyszukaj $number$str serwerów Room...';
  }

  @override
  String get contacts_noUnreadContacts => 'Brak nieprzeczytanych kontaktów';

  @override
  String get contacts_noContactsFound =>
      'Brak znalezionych kontaktów ani grup.';

  @override
  String get contacts_storageFull =>
      'Pamięć kontaktów w węźle jest pełna. Nowe węzły nie mogą być dodane, dopóki nie usuniesz kontaktów.';

  @override
  String get contacts_deleteContact => 'Usuń Kontakt';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Usunąć $contactName z kontaktów?';
  }

  @override
  String get contacts_removeFromContacts => 'Usuń z kontaktów';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName trafi do Odkrytych kontaktów. Historia czatu zostanie usunięta.';
  }

  @override
  String get contacts_keepChatHistory => 'Zachowaj historię czatu';

  @override
  String get contacts_remove => 'Usuń';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Odkryte w pobliżu ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Węzły, które słyszy Twoje radio, ale nie zostały jeszcze dodane, znajdziesz w Odkrytych kontaktach';

  @override
  String get contacts_manageRepeater => 'Zarządzaj przekaźnikiem';

  @override
  String get contacts_requestRegions => 'Poproś o regiony';

  @override
  String get contacts_manageRoom => 'Zarządzaj Serwerem Pokoju';

  @override
  String get contacts_roomLogin => 'Logowanie do serwera pokoju';

  @override
  String get contacts_openChat => 'Otwórz czat';

  @override
  String get contacts_editGroup => 'Edytuj Grupę';

  @override
  String get contacts_deleteGroup => 'Usuń Grupę';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Usunąć \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Nowa Grupa';

  @override
  String get contacts_newGroupDescription => 'Łączy kanały/kontakty w folder';

  @override
  String get contacts_moreOptions => 'Więcej opcji';

  @override
  String get contacts_searchOpen => 'Wyszukaj kontakty';

  @override
  String get contacts_searchClose => 'Zamknij wyszukiwanie';

  @override
  String get contacts_groupName => 'Nazwa grupy';

  @override
  String get contacts_groupNameRequired => 'Nazwa grupy jest wymagana';

  @override
  String get contacts_groupNameReserved => 'Ta nazwa grupy jest zastrzeżona';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Grupa \"$name\" już istnieje';
  }

  @override
  String get contacts_filterContacts => 'Filtruj kontakty...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Brak pasujących kontaktów do Twojego filtra';

  @override
  String get contacts_noMembers => 'Brak członków';

  @override
  String get contacts_lastSeenNow => 'niedawno';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 godz.';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours godz.';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 dzień';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days dni';
  }

  @override
  String get contact_info => 'Informacje kontaktowe';

  @override
  String get contact_settings => 'Ustawienia kontaktowe';

  @override
  String get contact_telemetry => 'Telemetria';

  @override
  String get contact_lastSeen => 'Ostatnio widziany';

  @override
  String get contact_clearChat => 'Wyczyść czat';

  @override
  String get contact_clearChatConfirm => 'Usunąć wiadomości z czatu?';

  @override
  String get contact_teleBase => 'Baza telemetryczna';

  @override
  String get contact_teleBaseSubtitle =>
      'Pozwól na udostępnianie poziomu naładowania baterii i podstawowych danych telemetrycznych';

  @override
  String get contact_teleLoc => 'Lokalizacja telemetryczna';

  @override
  String get contact_teleLocSubtitle =>
      'Zezwalaj na udostępnianie danych lokalizacji';

  @override
  String get contact_teleEnv => 'Środowisko telemetryczne';

  @override
  String get contact_teleEnvSubtitle =>
      'Zezwalaj na udostępnianie danych czujników środowiskowych';

  @override
  String get channels_title => 'Kanały';

  @override
  String get channels_noChannelsConfigured => 'Brak skonfigurowanych kanałów';

  @override
  String get channels_addPublicChannel => 'Dodaj kanał publiczny';

  @override
  String get channels_searchChannels => 'Wyszukaj kanały...';

  @override
  String get channels_noChannelsFound => 'Brak znalezionych kanałów';

  @override
  String channels_channelIndex(int index) {
    return 'Kanał $index';
  }

  @override
  String get channels_public => 'Publiczny';

  @override
  String channels_via(String path) {
    return 'przez $path';
  }

  @override
  String get channels_private => 'Prywatny';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Dołącz do istniejącego';

  @override
  String get channels_addSectionCreate => 'Utwórz nowy';

  @override
  String get channels_dragToReorder => 'Przeciągnij, aby zmienić kolejność';

  @override
  String get channels_editChannel => 'Edytuj kanał';

  @override
  String get channels_muteChannel => 'Wycisz, oprócz wzmianek';

  @override
  String get channels_unmuteChannel => 'Wyłącz wyciszenie kanału';

  @override
  String get channels_deleteChannel => 'Usuń kanał';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Usunąć \"$name\"? Nie można tego cofnąć.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Nie udało się usunąć kanału \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanał \"$name\" usunięto';
  }

  @override
  String get channels_addChannel => 'Dodaj Kanał';

  @override
  String get channels_channelIndexLabel => 'Indeks kanału';

  @override
  String get channels_channelName => 'Nazwa kanału';

  @override
  String get channels_usePublicChannel => 'Użyj kanału publicznego';

  @override
  String get channels_standardPublicPsk => 'Standardowy publiczny PSK';

  @override
  String get channels_pskHex => 'PSK (heksadecymalne)';

  @override
  String get channels_generateRandomPsk => 'Wygeneruj losowy klucz PSK';

  @override
  String get channels_enterChannelName => 'Proszę podać nazwę kanału.';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK musi składać się z 32 znaków szesnastkowych.';

  @override
  String channels_channelAdded(String name) {
    return 'Kanał \"$name\" dodany';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Edytuj Kanał $index';
  }

  @override
  String get channels_smazCompression => 'Kompresja SMAZ';

  @override
  String get channels_cyr2latCompression => 'Kompresja Cyr2Lat';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Zastępuje niektóre znaki cyrylicy alfabetem łacińskim podczas wysyłania.';

  @override
  String get channels_mcotxtCompression => 'Kompresja MCOtxt';

  @override
  String get channels_cyr2latSettingsHeading => 'Ustawienia Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Lista zamian';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Edytuj konfigurację JSON zamiany znaków';

  @override
  String get channels_cyr2latSettingsDialogHint => 'Mapa zamian JSON';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Nieprawidłowy JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanał \"$name\" został zaktualizowany';
  }

  @override
  String get channels_changeWidgetColor => 'Kolor widżetu';

  @override
  String get channels_changeWidgetTextColor => 'Kolor tekstu widżetu';

  @override
  String get channels_changeGroupEmpty => 'Na razie jest tu pusto';

  @override
  String get channels_allowOrderingInGroup =>
      'Zezwalaj na porządkowanie kanałów w grupie';

  @override
  String get settings_cyr2latProfileAdd => 'Dodaj profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nazwa profilu';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Nazwa profilu nie może być pusta';

  @override
  String get settings_cyr2latProfileAdded => 'Profil dodano pomyślnie';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Profil został pomyślnie zaktualizowany';

  @override
  String get settings_cyr2latProfileEdit => 'Edytuj profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Usuń profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted =>
      'Profil został pomyślnie usunięty';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Czy na pewno chcesz usunąć profil \"$name\"?';
  }

  @override
  String get settings_mcmpTextLimit => 'Limit wklejania tekstu MCMP';

  @override
  String get settings_sendingDelayForCancellation =>
      'Opóźnienie wysyłania do anulowania';

  @override
  String get settings_useSendingDelay => 'Używaj opóźnienia wysyłania';

  @override
  String get chat_cancelSend => 'anuluj wysyłanie';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Uznawać wiadomości w tych kanałach za na pewno dostarczone';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Wiadomości do wymienionych kanałów są wysyłane bez oczekiwania na potwierdzenie węzła i bez ponownych prób.';

  @override
  String get channels_publicChannelAdded => 'Kanał publiczny dodany';

  @override
  String get channels_sortBy => 'Sortuj po';

  @override
  String get channels_sortManual => 'Ręczna';

  @override
  String get channels_sortAZ => 'Od A do Z';

  @override
  String get channels_sortLatestMessages => 'Najnowsze wiadomości';

  @override
  String get channels_sortUnread => 'Nieprzeczytane';

  @override
  String get channels_createPrivateChannel => 'Utwórz Prywatny Kanał';

  @override
  String get channels_createPrivateChannelDesc =>
      'Zabezpieczony tajnym kluczem.';

  @override
  String get channels_joinPrivateChannel => 'Dołącz do Prywatnego Kanału';

  @override
  String get channels_joinPrivateChannelDesc => 'Ręcznie wprowadź klucz tajny.';

  @override
  String get channels_joinPublicChannel => 'Dołącz do kanału publicznego.';

  @override
  String get channels_joinPublicChannelDesc =>
      'Każdy może dołączyć do tego kanału.';

  @override
  String get channels_joinHashtagChannel =>
      'Dołącz do kanału oznaczanego hashtagiem';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Każdy może dołączyć do kanałów z hashtagami.';

  @override
  String get channels_scanQrCode => 'Skanuj kod QR';

  @override
  String get channels_scanQrCodeComingSoon => 'Wkrótce';

  @override
  String get channels_enterHashtag => 'Wprowadź hashtag';

  @override
  String get channels_hashtagHint => 'np. #zespół';

  @override
  String get channels_hashtagMcoaHint =>
      'Wielkie litery i „_” są obsługiwane tylko w MCOa';

  @override
  String channels_regionSetTo(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_regionNotSet => 'Region: brak';

  @override
  String get channels_regionSelect_Title => 'Przypisz region';

  @override
  String get channels_clearRegion => 'Wyczyść region';

  @override
  String get channels_regionDefaultSuffix => '(domyślny)';

  @override
  String get channels_regionRadioDefaultSuffix => '(domyślny radia)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'To radio wysyła floody bez regionu w swoim regionie domyślnym: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Wiadomości flood na tym kanale będą przekazywane tylko przez przekaźniki z wybranego regionu.';

  @override
  String get channels_regionEmpty => 'Nie ma jeszcze regionów.';

  @override
  String get channels_manageRegions => 'Zarządzaj regionami';

  @override
  String get chat_noMessages => 'Brak jeszcze wiadomości';

  @override
  String get chat_sendMessage => 'Wyślij wiadomość';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Wyślij wiadomość do $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Wyślij wiadomość, aby rozpocząć.';

  @override
  String get chat_originalMessageNotFound =>
      'Nie znaleziono oryginalnej wiadomości';

  @override
  String chat_replyingTo(String name) {
    return 'Odpowiedź dla $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Odpowiedz $name';
  }

  @override
  String get chat_location => 'Lokalizacja';

  @override
  String get chat_typeMessage => 'Wpisz wiadomość...';

  @override
  String get chat_futureTimestampWarning =>
      'Czas tej wiadomości jest w przyszłości, więc zegar nadawcy może być błędny. Wiadomość jest pokazana w kolejności odbioru.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Wiadomość jest za długa (maksymalnie $maxBytes bajtów).';
  }

  @override
  String get chat_messageCopied => 'Wiadomość skopiowana';

  @override
  String get chat_messageDeleted => 'Wiadomość usunięta';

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
  String get chat_retryingMessage => 'Ponawianie wiadomości';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Poczekaj $seconds sekund przed ponownym wysłaniem';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Próba $current/$max';
  }

  @override
  String get chat_sendGif => 'Wyślij GIF';

  @override
  String get chat_shareMyLocation => 'Udostępnij moją lokalizację';

  @override
  String get chat_noRadioLocation =>
      'Twoje radio nie ma ustawionej lokalizacji';

  @override
  String get chat_removeGif => 'Usuń GIF';

  @override
  String get chat_cancelReply => 'Anuluj odpowiedź';

  @override
  String get chat_receivedGif => 'Otrzymano GIF';

  @override
  String get chat_reply => 'Odpowiedz';

  @override
  String get chat_addReaction => 'Dodaj Reakcję';

  @override
  String get chat_me => 'Ja';

  @override
  String get emojiCategorySmileys => 'Emoji';

  @override
  String get emojiCategoryGestures => 'Gesty';

  @override
  String get emojiCategoryHearts => 'Serca';

  @override
  String get emojiCategoryObjects => 'Obiekty';

  @override
  String get gifPicker_title => 'Wybierz GIF';

  @override
  String get gifPicker_searchHint => 'Wyszukaj GIF-y...';

  @override
  String get gifPicker_poweredBy => 'Obsługiwane przez GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Nie znaleziono GIF-ów';

  @override
  String get gifPicker_failedLoad => 'Nie udało się załadować GIF-ów';

  @override
  String get gifPicker_failedSearch => 'Nie udało się wyszukać GIF-ów';

  @override
  String get gifPicker_noInternet => 'Brak połączenia internetowego';

  @override
  String get debugLog_appTitle => 'Dziennik debugowania aplikacji';

  @override
  String get debugLog_bleTitle => 'Dziennik debugowania BLE';

  @override
  String get debugLog_copyLog => 'Kopiuj log';

  @override
  String get debugLog_clearLog => 'Wyczyść dziennik';

  @override
  String get debugLog_copied => 'Skopiowano dziennik debugowania';

  @override
  String get debugLog_bleCopied => 'Skopiowany log BLE';

  @override
  String get debugLog_noEntries => 'Nie ma jeszcze żadnych logów debugowania.';

  @override
  String get debugLog_enableInSettings =>
      'Włącz logowanie debugowania aplikacji w ustawieniach';

  @override
  String get debugLog_frames => 'Ramki';

  @override
  String get debugLog_rawLogRx => 'Surowy log RX';

  @override
  String get debugLog_noBleActivity => 'Brak aktywności BLE.';

  @override
  String debugFrame_length(int count) {
    return 'Długość ramki: $count bajtów';
  }

  @override
  String debugFrame_command(String value) {
    return 'Polecenie: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Ramka wiadomości tekstowej:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Docelowy klucz publiczny: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Znacznik czasu: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flagi: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Typ tekstu: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Interfejs wiersza poleceń';

  @override
  String get debugFrame_textTypePlain => 'Zwykły';

  @override
  String debugFrame_text(String text) {
    return '- Tekst: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Zrzut hex:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'skoków',
      many: 'skoków',
      few: 'skoki',
      one: 'skok',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Usuń ścieżkę';

  @override
  String get chat_noPathHistoryYet =>
      'Brak historii ścieżek.\nWyślij wiadomość, aby odkryć ścieżki.';

  @override
  String get chat_pathCleared =>
      'Ścieżka wyczyszczona. Następna wiadomość odnajdzie trasę.';

  @override
  String get chat_fullPath => 'Pełna ścieżka';

  @override
  String get routing_title => 'Trasowanie';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => 'Ręczny';

  @override
  String get routing_modeAutoHint =>
      'Automatycznie wybiera najlepszą znaną ścieżkę, a gdy żadna nie jest znana, używa flood.';

  @override
  String get routing_modeFloodHint =>
      'Nadaje przez każdy repeater. Najbardziej niezawodna metoda, ale zużywa więcej czasu transmisji.';

  @override
  String get routing_modeManualHint =>
      'Zawsze prowadzi dokładnie po trasie, którą określiłeś.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Obecna trasa';

  @override
  String get routing_directNoHops =>
      'Bezpośrednio – bez pośrednictwa repeaterów';

  @override
  String get routing_noPathYet =>
      'Brak ścieżki. Następna wiadomość pójdzie przez flood, dopóki nie zostanie odkryta trasa.';

  @override
  String get routing_floodBroadcast => 'Transmisja przez każdy przekaźnik';

  @override
  String get routing_editPath => 'Edytuj ścieżkę';

  @override
  String get routing_forgetPath => 'Zapomnij o ścieżce';

  @override
  String get routing_knownPaths => 'Znane trasy';

  @override
  String get routing_knownPathsHint =>
      'Wybierz ścieżkę, aby przełączyć się na nią.';

  @override
  String get routing_inUse => 'W użyciu';

  @override
  String get routing_qualityStrong => 'Silny pierwszy skok';

  @override
  String get routing_qualityGood => 'Dobry pierwszy skok';

  @override
  String get routing_qualityFair => 'Przeciętny pierwszy skok';

  @override
  String get routing_qualityWorked => 'Dostarczała wiadomości';

  @override
  String get routing_qualityFlood => 'Usłyszano przez flood';

  @override
  String get routing_qualityUntested => 'Niesprawdzona';

  @override
  String routing_lastWorked(String when) {
    return 'działała $when';
  }

  @override
  String get routing_neverWorked => 'nigdy nie zostało potwierdzone';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes dostarczono, $failures nieudanych';
  }

  @override
  String get routing_floodDelivery => 'Dostarczanie przez flood';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Stworzenie ścieżki';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count z 64 skoków';
  }

  @override
  String get pathEditor_noHops =>
      'Brak skoków. Stuknij przekaźniki poniżej, aby dodać je po kolei, albo zapisz bez skoków, aby wysyłać bezpośrednio.';

  @override
  String get pathEditor_addHops => 'Dodawaj skoki po kolei';

  @override
  String get pathEditor_searchRepeaters => 'Szukaj przekaźników';

  @override
  String get pathEditor_advancedHex =>
      'Zaawansowane: ścieżka w formacie szesnastkowym';

  @override
  String get pathEditor_hexLabel => 'Prefiksy heksadecymalne';

  @override
  String get pathEditor_hexHelper =>
      'Dwa znaki szesnastkowe na skok, oddzielone przecinkami';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Nieprawidłowe: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maksymalnie 64 skoki';

  @override
  String get pathEditor_usePath => 'Użyj tej ścieżki.';

  @override
  String get pathEditor_removeHop => 'Usuń skok';

  @override
  String get pathEditor_unknownHop => 'Nieznany repeater';

  @override
  String get chat_pathSavedLocally =>
      'Zapisano lokalnie. Połącz się, aby zsynchronizować.';

  @override
  String get chat_pathDeviceConfirmed => 'Potwierdzone przez urządzenie.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'Jeszcze niepotwierdzone przez urządzenie.';

  @override
  String get chat_type => 'Typ';

  @override
  String get chat_path => 'Ścieżka';

  @override
  String get chat_viewPathOnMap => 'Pokaż ścieżkę na mapie';

  @override
  String get chat_publicKey => 'Klucz Publiczny';

  @override
  String get chat_compressOutgoingMessages => 'Kompresuj wychodzące wiadomości';

  @override
  String get chat_floodForced => 'Flood (wymuszony)';

  @override
  String get chat_directForced => 'Bezpośrednio (wymuszono)';

  @override
  String chat_hopsForced(int count) {
    return '$count skoków (wymuszonych)';
  }

  @override
  String get chat_floodAuto => 'Flood (automatyczny)';

  @override
  String get chat_direct => 'Bezpośrednio';

  @override
  String get chat_poiShared => 'Udostępniono POI';

  @override
  String chat_unread(int count) {
    return 'Nieprzeczytane: $count';
  }

  @override
  String get chat_markAsUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get chat_newMessages => 'Nowe wiadomości';

  @override
  String get chat_today => 'Dzisiaj';

  @override
  String get chat_yesterday => 'Wczoraj';

  @override
  String get chat_openLink => 'Otworzyć link?';

  @override
  String get chat_openLinkConfirmation =>
      'Czy chcesz otworzyć ten link w przeglądarce?';

  @override
  String get chat_open => 'Otwórz';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Nie można otworzyć linku: $url';
  }

  @override
  String get chat_invalidLink => 'Nieprawidłowy format linku';

  @override
  String get map_title => 'Mapa węzłów';

  @override
  String get map_searchHint => 'Wyszukaj nazwę lub identyfikator węzła';

  @override
  String get map_activity => 'Aktywność';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Ostatnie';

  @override
  String get map_stale => 'Nieaktualne';

  @override
  String get map_visible => 'Widoczny';

  @override
  String get map_hidden => 'Ukryty';

  @override
  String get map_centerOnNode => 'Wyśrodkuj na węźle';

  @override
  String get map_centerOnMe => 'Wyśrodkuj na mojej lokalizacji';

  @override
  String get map_details => 'Szczegóły';

  @override
  String get map_noGps => 'Brak GPS';

  @override
  String get map_noResults => 'Brak pasujących węzłów';

  @override
  String get map_lineOfSight => 'Linia wzroku';

  @override
  String get map_losScreenTitle => 'Linia wzroku';

  @override
  String get map_noNodesWithLocation => 'Brak węzłów z danymi lokalizacyjnymi';

  @override
  String get map_noNodesLocationHint =>
      'Brak węzłów z ostatnią lokalizacją. Poszerz filtr czasu lub ustaw własną lokalizację w Ustawieniach.';

  @override
  String get map_nodesNeedGps =>
      'Węzły muszą udostępniać swoje współrzędne GPS,\naby pojawić się na mapie.';

  @override
  String map_nodesCount(int count) {
    return 'Węzły: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pinezki: $count';
  }

  @override
  String get map_chat => 'Rozmowa';

  @override
  String get map_repeater => 'Przekaźnik';

  @override
  String get map_room => 'Pokój';

  @override
  String get map_sensor => 'Czujnik';

  @override
  String get map_pinDm => 'Pinezka (DM)';

  @override
  String get map_pinPrivate => 'Pinezka (prywatna)';

  @override
  String get map_pinPublic => 'Pinezka (publiczna)';

  @override
  String get map_lastSeen => 'Ostatni raz widziany';

  @override
  String get map_disconnectConfirm =>
      'Czy na pewno chcesz się odłączyć od tego urządzenia?';

  @override
  String get map_from => 'Od';

  @override
  String get map_source => 'Źródło';

  @override
  String get map_flags => 'Flagi';

  @override
  String get map_type => 'Typ';

  @override
  String get map_path => 'Ścieżka';

  @override
  String get map_location => 'Lokalizacja';

  @override
  String get map_estLocation => 'Szac. lokalizacja';

  @override
  String get map_publicKey => 'Klucz publiczny';

  @override
  String get map_publicKeyPrefixHint => 'np. ab12';

  @override
  String get map_shareMarkerHere => 'Udostępnij znacznik tutaj';

  @override
  String get map_setAsMyLocation => 'Ustaw jako moją lokalizację';

  @override
  String get map_pinLabel => 'Etykieta pinezki';

  @override
  String get map_label => 'Etykieta';

  @override
  String get map_labelUpdateHint =>
      'Użycie tej samej etykiety co wcześniej zaktualizuje znacznik u odbiorców korzystających z MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Punkt zainteresowań';

  @override
  String get map_sendToContact => 'Wyślij do kontaktu';

  @override
  String get map_sendToChannel => 'Wyślij do kanału';

  @override
  String get map_noChannelsAvailable => 'Brak dostępnych kanałów';

  @override
  String get map_publicLocationShare => 'Udostępnij lokalizację publicznie';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Zamierzasz udostępnić lokalizację w $channelLabel. Ten kanał jest publiczny i każdy, kto zna PSK, może ją zobaczyć.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Połącz się z urządzeniem, aby udostępniać znaczniki.';

  @override
  String get map_filterNodes => 'Filtruj Węzły';

  @override
  String get map_nodeTypes => 'Typy węzłów';

  @override
  String get map_chatNodes => 'Węzły czatu';

  @override
  String get map_repeaters => 'Przekaźniki';

  @override
  String get map_otherNodes => 'Inne węzły';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Nakładające się klucze przekaźników';

  @override
  String get map_keyPrefix => 'Prefiks klucza';

  @override
  String get map_filterByKeyPrefix => 'Filtruj po prefiksie klucza';

  @override
  String get map_publicKeyPrefix => 'Prefiks klucza publicznego';

  @override
  String get map_markers => 'Znaczniki';

  @override
  String get map_showSharedMarkers => 'Pokaż udostępnione znaczniki.';

  @override
  String get map_showGuessedLocations =>
      'Pokaż przypuszczalne lokalizacje węzłów';

  @override
  String get map_clusterNodes => 'Grupuj pobliskie węzły';

  @override
  String get map_groupChip => 'Grupy';

  @override
  String get map_clusterNodesSubtitle =>
      'Przy małym powiększeniu pobliskie węzły są pokazywane jako jedno numerowane kółko';

  @override
  String get map_showDiscoveryContacts => 'Pokaż odkryte kontakty';

  @override
  String get map_guessedLocation => 'Przypuszczalna lokalizacja';

  @override
  String get map_lastSeenTime => 'Ostatni raz widziany';

  @override
  String get map_sharedPin => 'Udostępniona pinezka';

  @override
  String get map_sharedAt => 'Udostępnione';

  @override
  String get map_joinRoom => 'Dołącz do pokoju';

  @override
  String get map_manageRepeater => 'Zarządzaj przekaźnikiem';

  @override
  String get map_manageServer => 'Zarządzaj serwerem';

  @override
  String get map_tapToAdd =>
      'Dotknij węzłów lub wpisz tutaj skrót, aby dodać je do ścieżki.';

  @override
  String get map_runTrace => 'Uruchom śledzenie ścieżki';

  @override
  String get map_runTraceWithReturnPath => 'Wróć tą samą ścieżką';

  @override
  String get map_removeLast => 'Usuń ostatni';

  @override
  String get map_pathTraceCancelled => 'Śledzenie ścieżki anulowano.';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'Trasa musi kończyć się docelowym przekaźnikiem.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Start';

  @override
  String get map_wardriveStop => 'Stop';

  @override
  String get map_wardriveZeroHopDiscovery => 'Wykrywanie zero-hop';

  @override
  String get map_wardriveDiscoverySent =>
      'Wysłano żądanie wykrywania wardrive.';

  @override
  String get map_wardriveUploadCancelled => 'Przesyłanie wardrive anulowane.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wykrywanie wardrive nie powiodło się: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Żądania: $requests  Odpowiedzi: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Ostatnie żądanie: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'GPS telefonu: jeszcze nie zaktualizowano';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'GPS telefonu: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'GPS telefonu: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Brak odpowiedzi wykrywania.';

  @override
  String get map_wardriveDataTooltip => 'Dane wardrive';

  @override
  String get map_wardriveUploadData => 'Prześlij dane';

  @override
  String get map_wardriveManageUploadSites => 'Zarządzaj witrynami przesyłania';

  @override
  String get map_wardriveAutoUpload => 'Automatyczne przesyłanie';

  @override
  String get map_wardriveReUpload => 'Wyślij ponownie';

  @override
  String get map_wardriveScreenWakelock => 'Blokada wygaszania ekranu';

  @override
  String get map_wardriveExport => 'Eksport';

  @override
  String get map_wardriveImport => 'Import';

  @override
  String get map_wardriveAutoDiscovery => 'Automatyczne wykrywanie';

  @override
  String get map_wardriveSecondsSuffix => 's';

  @override
  String get map_wardriveSamplesNoNew => 'Brak nowych próbek do wysłania';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Zapisane próbki: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Automatyczne wykrywanie: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Zapis próbki: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Komórki pokrycia: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Szczegółowość pokrycia';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Wybierz rozmiar bloków pokrycia (rozmiar = bok bloku):';

  @override
  String get map_wardriveCoverageRegional => 'Regionalny';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 km (dokładność 4)';

  @override
  String get map_wardriveCoverageCity => 'Poziom miasta';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 km (dokładność 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Dzielnica';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle =>
      '~1,2 km (dokładność 6)';

  @override
  String get map_wardriveCoverageStreet => 'Poziom ulicy';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 m (dokładność 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Poziom budynku';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 m (dokładność 8)';

  @override
  String get map_wardriveAutoUploadEnabled =>
      'Automatyczne przesyłanie włączone.';

  @override
  String get map_wardriveAutoUploadDisabled =>
      'Automatyczne przesyłanie wyłączone.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Brak próbek wardrive do przesłania.';

  @override
  String get map_wardriveUploadingSamples => 'Przesyłanie próbek...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Przesyłanie do $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Partia $current z $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Wysyłanie $sent z $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Cel: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Oczekiwanie na połączenie';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Połączenie ustanowione, przesyłanie';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Dane przesłane, serwer przetwarza';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Serwer przetworzył dane, odpowiedź $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'Przesyłanie przekroczyło czas; oznaczono jako wysłane dla tej witryny';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Błąd serwera $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Błąd przesyłania: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Przesyłanie wardrive nie powiodło się: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Przesyłanie zakończone';

  @override
  String get map_wardriveUploadResults => 'Wyniki przesyłania';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return 'Przesłano próbek: $count';
  }

  @override
  String get map_wardriveSelectUploadSites => 'Wybierz witryny do przesyłania:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Nie skonfigurowano witryn przesyłania';

  @override
  String get map_wardriveAddSite => 'Dodaj witrynę';

  @override
  String get map_wardriveUploadSitesUpdated =>
      'Witryny przesyłania zaktualizowane.';

  @override
  String get map_wardriveAddUploadSite => 'Dodaj witrynę przesyłania';

  @override
  String get map_wardriveEditUploadSite => 'Edytuj witrynę przesyłania';

  @override
  String get map_wardriveNameLabel => 'Nazwa';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Rozmiar partii przesyłania';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Użyj wartości od $min do $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess => 'Traktuj timeout jako sukces';

  @override
  String get map_wardriveNameRequired => 'Nazwa jest wymagana';

  @override
  String get map_wardriveNameExists => 'Nazwa już istnieje';

  @override
  String get map_wardriveValidUrlRequired => 'Wymagany jest prawidłowy URL';

  @override
  String get map_wardriveDeleteSite => 'Usuń witrynę';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return 'Usunąć „$name”?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Brak próbek wardrive do eksportu.';

  @override
  String get map_wardriveExportShareText => 'próbki wardrive meshcore-open';

  @override
  String get map_wardriveSamplesExported =>
      'Próbki wardrive wyeksportowane jako plik JSON.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Eksport wardrive nie powiódł się: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Importuj próbki wardrive';

  @override
  String get map_wardriveImportHint =>
      'Wklej tutaj wyeksportowany JSON wardrive';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Nie zaimportowano nowych próbek wardrive.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Zaimportowano próbek wardrive: $count.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Import wardrive nie powiódł się: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear =>
      'Brak próbek wardrive do wyczyszczenia.';

  @override
  String get map_wardriveClearSamplesTitle => 'Wyczyścić próbki wardrive?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Spowoduje to usunięcie $count zapisanych próbek z tego urządzenia.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Próbki wardrive wyczyszczone.';

  @override
  String get map_wardriveRepNoLocation =>
      'Repeater nie podał swojej lokalizacji';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Odczekaj $seconds sekund przed ponowną próbą';
  }

  @override
  String get map_wardriveFollowMe => 'Śledź moją lokalizację';

  @override
  String get map_wardriveDeleteBlock => 'Usuń blok';

  @override
  String get map_wardriveInBackground => 'Działaj w tle';

  @override
  String get map_wardriveContinuousGPS => 'Ciągła lokalizacja GPS';

  @override
  String get map_wardriveShowRepeaterCoverage => 'Pokaż bloki pokrycia';

  @override
  String get map_wardriveHideRepeaterCoverage => 'Ukryj bloki pokrycia';

  @override
  String get mapCache_title => 'Pamięć podręczna map offline';

  @override
  String get mapCache_selectAreaFirst =>
      'Najpierw wybierz obszar do zapisania w pamięci podręcznej.';

  @override
  String get mapCache_noTilesToDownload =>
      'Brak kafelków do pobrania dla tego obszaru.';

  @override
  String get mapCache_downloadTilesTitle => 'Pobierz kafelki';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Pobrać $count kafelków do użytku offline?';
  }

  @override
  String get mapCache_downloadAction => 'Pobierz';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Zapisano w pamięci podręcznej $count kafelków';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Zapisano w pamięci podręcznej $downloaded kafelków ($failed nieudanych)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle =>
      'Wyczyść pamięć podręczną offline';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Usunąć wszystkie zapisane kafelki mapy?';

  @override
  String get mapCache_offlineCacheCleared =>
      'Wyczyszczono pamięć podręczną offline';

  @override
  String get mapCache_noAreaSelected => 'Nie wybrano żadnego obszaru.';

  @override
  String get mapCache_cacheArea => 'Obszar pamięci podręcznej';

  @override
  String get mapCache_useCurrentView => 'Użyj aktualnego widoku';

  @override
  String get mapCache_zoomRange => 'Zakres przybliżenia';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Szacowana liczba kafelków: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Pobrano $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Pobierz kafelki';

  @override
  String get mapCache_clearCacheButton => 'Wyczyść pamięć podręczną';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Nieudane pobrania: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Kafelki w pamięci podręcznej';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Podsumowanie kafelków w pamięci podręcznej';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Zbiorcze pobieranie offline jest wyłączone dla $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Zbiorcze pobieranie offline dla $source jest wyłączone w tej konfiguracji aplikacji.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Źródło: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Kafelki w pamięci podręcznej dla źródła: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'W pamięci podręcznej w wybranym obszarze/powiększeniu: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Przybliżony rozmiar pamięci podręcznej: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, S $south, E $east, W $west';
  }

  @override
  String get time_justNow => 'Właśnie teraz';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minut temu';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h temu';
  }

  @override
  String time_daysAgo(int days) {
    return '$days dni temu';
  }

  @override
  String get time_hour => 'godzina';

  @override
  String get time_hours => 'godziny';

  @override
  String get time_day => 'dzień';

  @override
  String get time_days => 'dni';

  @override
  String get time_week => 'tydzień';

  @override
  String get time_weeks => 'tygodnie';

  @override
  String get time_month => 'miesiąc';

  @override
  String get time_months => 'miesiące';

  @override
  String get time_minutes => 'minuty';

  @override
  String get time_allTime => 'Cały okres';

  @override
  String get dialog_disconnect => 'Odłącz';

  @override
  String get dialog_disconnectConfirm =>
      'Czy na pewno chcesz się odłączyć od tego urządzenia?';

  @override
  String get login_repeaterLogin => 'Logowanie do przekaźnika';

  @override
  String get login_roomLogin => 'Logowanie do serwera pokoju';

  @override
  String get login_password => 'Hasło';

  @override
  String get login_enterPassword => 'Wprowadź hasło';

  @override
  String get login_showPassword => 'Pokaż hasło';

  @override
  String get login_hidePassword => 'Ukryj hasło';

  @override
  String get login_savePassword => 'Zapisz hasło';

  @override
  String get login_savePasswordSubtitle =>
      'Hasło będzie bezpiecznie przechowywane na tym urządzeniu.';

  @override
  String get login_repeaterDescription =>
      'Hasło administratora odblokowuje ustawienia i CLI. Hasło gościa (lub puste pole) umożliwia tylko podgląd stanu.';

  @override
  String get login_roomDescription =>
      'Wprowadź hasło pokoju, aby uzyskać dostęp gościa lub administratora.';

  @override
  String get login_advanced => 'Zaawansowany';

  @override
  String get login_routing => 'Trasowanie';

  @override
  String get login_routingMode => 'Tryb routingu';

  @override
  String get login_autoUseSavedPath => 'Automatycznie (użyj zapisanej ścieżki)';

  @override
  String get login_forceFloodMode => 'Wymuś tryb flood';

  @override
  String get login_managePaths => 'Zarządzaj Ścieżkami';

  @override
  String get login_login => 'Zaloguj się';

  @override
  String login_attempt(int current, int max) {
    return 'Próba $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Zalogowanie się nie powiodło: $error';
  }

  @override
  String get login_failedMessage =>
      'Logowanie nie powiodło się. Hasło jest nieprawidłowe albo przekaźnik jest nieosiągalny.';

  @override
  String get common_reload => 'Odśwież';

  @override
  String get common_clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get path_currentPathLabel => 'Aktualna ścieżka';

  @override
  String get path_noRepeatersFound =>
      'Nie znaleziono przekaźników ani serwerów pokoi.';

  @override
  String get repeater_management => 'Zarządzanie przekaźnikami';

  @override
  String get room_management => 'Zarządzanie Serwerem Pokoju';

  @override
  String get repeater_guest => 'Informacje o przekaźniku';

  @override
  String get room_guest => 'Informacje o serwerze';

  @override
  String get repeater_managementTools => 'Narzędzia Zarządzania';

  @override
  String get repeater_guestTools => 'Narzędzia dla gości';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GOŚĆ';

  @override
  String get repeater_status => 'Stan';

  @override
  String get repeater_statusSubtitle =>
      'Wyświetl status przekaźnika, statystyki i sąsiadów.';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Wyświetl dane telemetryczne z czujników i statystyki systemu';

  @override
  String get repeater_cli => 'Interfejs wiersza poleceń';

  @override
  String get repeater_cliSubtitle => 'Wyślij polecenia do przekaźnika';

  @override
  String get repeater_neighbors => 'Sąsiedzi';

  @override
  String get repeater_neighborsSubtitle => 'Wyświetl sąsiadów zero-hop.';

  @override
  String get repeater_settings => 'Ustawienia';

  @override
  String get repeater_settingsSubtitle => 'Skonfiguruj parametry przekaźnika';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Synchronizacja zegara po zalogowaniu';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Automatycznie wysyłaj polecenie \"clock sync\" po pomyślnym zalogowaniu.';

  @override
  String get repeater_statusTitle => 'Status przekaźnika';

  @override
  String get repeater_routingMode => 'Tryb routingu';

  @override
  String get repeater_refresh => 'Odśwież';

  @override
  String get repeater_statusRequestTimeout =>
      'Przekroczono czas oczekiwania na status.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Błąd podczas ładowania statusu: $error';
  }

  @override
  String get repeater_systemInformation => 'Informacje o systemie';

  @override
  String get repeater_battery => 'Bateria';

  @override
  String get repeater_clockAtLogin => 'Godzina (przy logowaniu)';

  @override
  String get repeater_uptime => 'Czas pracy';

  @override
  String get repeater_queueLength => 'Długość kolejki';

  @override
  String get repeater_debugFlags => 'Opcje debugowania';

  @override
  String get repeater_radioStatistics => 'Statystyki Radia';

  @override
  String get repeater_lastRssi => 'Ostatni RSSI';

  @override
  String get repeater_lastSnr => 'Ostatnie SNR';

  @override
  String get repeater_noiseFloor => 'Poziom Szumów';

  @override
  String get repeater_txAirtime => 'Czas nadawania TX';

  @override
  String get repeater_rxAirtime => 'Czas odbioru RX';

  @override
  String get repeater_chanUtil => 'Wykorzystanie kanału';

  @override
  String get repeater_packetStatistics => 'Statystyki pakietów';

  @override
  String get repeater_sent => 'Wysłane';

  @override
  String get repeater_received => 'Otrzymano';

  @override
  String get repeater_duplicates => 'Duplikaty';

  @override
  String get repeater_packetErrors => 'Błędy pakietów';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days dni ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Razem: $total, Flood: $flood, Bezpośrednio: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Razem: $total, Flood: $flood, Bezpośrednio: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Bezpośrednie: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Razem: $total';
  }

  @override
  String get repeater_settingsTitle => 'Ustawienia przekaźnika';

  @override
  String get repeater_basicSettings => 'Podstawowe Ustawienia';

  @override
  String get repeater_repeaterName => 'Nazwa przekaźnika';

  @override
  String get repeater_repeaterNameHelper =>
      'Wyświetlana nazwa tego przekaźnika';

  @override
  String get repeater_adminPassword => 'Hasło Administracyjne';

  @override
  String get repeater_adminPasswordHelper => 'Hasło z pełnym dostępem';

  @override
  String get repeater_guestPassword => 'Hasło gościa';

  @override
  String get repeater_guestPasswordHelper => 'Hasło tylko do odczytu';

  @override
  String get repeater_radioSettings => 'Ustawienia radia';

  @override
  String get repeater_frequencyMhz => 'Częstotliwość (MHz)';

  @override
  String get repeater_frequencyHelper => '300–2500 MHz';

  @override
  String get repeater_txPower => 'Moc TX';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Szerokość pasma';

  @override
  String get repeater_spreadingFactor => 'Współczynnik rozpraszania';

  @override
  String get repeater_codingRate => 'Współczynnik kodowania';

  @override
  String get repeater_locationSettings => 'Ustawienia Lokalizacji';

  @override
  String get repeater_latitude => 'Szerokość';

  @override
  String get repeater_latitudeHelper => 'Stopnie dziesiętne (np. 37.7749)';

  @override
  String get repeater_longitude => 'Długość';

  @override
  String get repeater_longitudeHelper => 'Stopnie dziesiętne (np. -122,4194)';

  @override
  String get repeater_features => 'Funkcje';

  @override
  String get repeater_packetForwarding => 'Przekierowanie pakietów';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Pozwól przekaźnikowi przekazywać pakiety.';

  @override
  String get repeater_guestAccess => 'Dostęp dla gości';

  @override
  String get repeater_guestAccessSubtitle =>
      'Umożliw dostęp tylko do odczytu dla gości.';

  @override
  String get repeater_privacyMode => 'Tryb prywatności';

  @override
  String get repeater_privacyModeSubtitle =>
      'Ukryj nazwę/lokalizację w rozgłoszeniach';

  @override
  String get repeater_advertisementSettings => 'Ustawienia rozgłoszeń';

  @override
  String get repeater_localAdvertInterval => 'Interwał rozgłoszenia lokalnego';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minut';
  }

  @override
  String get repeater_floodAdvertInterval => 'Interwał rozgłoszeń flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours godzin';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Interwał Zaszyfrowanego Rozgłoszenia';

  @override
  String get repeater_dangerZone => 'Strefa Zagrożeń';

  @override
  String get repeater_rebootRepeater => 'Zrestartuj Przekaźnik';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Zrestartuj przekaźnik.';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Czy na pewno chcesz zrestartować ten przekaźnik?';

  @override
  String get repeater_regenerateIdentityKey => 'Wygeneruj klucz tożsamości';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Wygeneruj nową parę kluczy publicznych/prywatnych';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Zostanie wygenerowana nowa tożsamość dla przekaźnika. Kontynuować?';

  @override
  String get repeater_eraseFileSystem => 'Wyczyść System Plików';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Sformatuj system plików przekaźnika';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'OSTRZEŻENIE: To spowoduje usunięcie wszystkich danych z przekaźnika. Nie da się tego cofnąć!';

  @override
  String get repeater_eraseSerialOnly =>
      'Usunięcie jest dostępne tylko przez konsolę szeregową.';

  @override
  String repeater_commandSent(String command) {
    return 'Polecenie wysłane: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Błąd podczas wysyłania polecenia: $error';
  }

  @override
  String get repeater_confirm => 'Potwierdź';

  @override
  String get repeater_settingsSaved => 'Ustawienia zostały pomyślnie zapisane.';

  @override
  String get repeater_rxGain => 'Zwiększone wzmocnienie RX';

  @override
  String get repeater_rxGainHelper =>
      'Większa czułość, większe pobieranie prądu (dotyczy tylko SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Odśwież zwiększone wzmocnienie RX';

  @override
  String get repeater_multiAcks => 'Wielokrotne potwierdzenia odbioru';

  @override
  String get repeater_multiAcksSubtitle =>
      'Potwierdź odbiór wiadomości za pomocą różnych ścieżek, aby zapewnić lepszą dostawę.';

  @override
  String get repeater_refreshMultiAcks =>
      'Odświeżanie wielokrotnych potwierdzeń';

  @override
  String get repeater_networkHealth => 'Stan sieci';

  @override
  String get repeater_loopDetect => 'Wykrywanie pętli';

  @override
  String get repeater_loopDetectHelper =>
      'Odrzucaj pakiety flood, które wyglądają jak pętle routingu';

  @override
  String get repeater_loopDetectOff => 'Wyłączony';

  @override
  String get repeater_loopDetectMinimal => 'Minimalny';

  @override
  String get repeater_loopDetectModerate => 'Umiarkowany';

  @override
  String get repeater_loopDetectStrict => 'Surowy';

  @override
  String get repeater_dutyCycle => 'Cykl pracy';

  @override
  String get repeater_dutyCycleHelper => 'Maksymalny procent czasu nadawania';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informacje o operatorze';

  @override
  String get repeater_ownerInfoHelper => 'Publiczne metadane tego przekaźnika';

  @override
  String get repeater_refreshOwnerInfo => 'Odśwież informacje o operatorze';

  @override
  String get repeater_floodMax => 'Maksymalna liczba skoków flood';

  @override
  String get repeater_floodMaxHelper =>
      'Maksymalna liczba skoków, jaką może przebyć pakiet flood (0-64)';

  @override
  String get repeater_advancedSettings => 'Zaawansowany';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Regulowane pokrętła dla doświadczonych operatorów';

  @override
  String get repeater_pathHashMode => 'Tryb haszujący ścieżkę';

  @override
  String get repeater_pathHashModeHelper =>
      'Rozmiar identyfikatora tego przekaźnika w ścieżkach wysyłanych przez niego rozgłoszeń: 1 bajt (256 identyfikatorów, do 64 skoków), 2 bajty (65 tys. identyfikatorów, do 32 skoków), 3 bajty (16 mln identyfikatorów, do 21 skoków). Nie wpływa na przekazywanie: przekaźniki z v1.14 lub nowszą przekazują wszystkie rozmiary, ale starsze oprogramowanie odrzuca pakiety z identyfikatorami 2- lub 3-bajtowymi.';

  @override
  String get repeater_keySettings => 'Zmiana kluczy tożsamości';

  @override
  String get repeater_keySettingsSubtitle =>
      'Zmień parę kluczy publiczny/prywatny';

  @override
  String get repeater_prvKey => 'Klucz prywatny';

  @override
  String get repeater_prvKeyHelper =>
      'Nowy klucz prywatny — ciąg szesnastkowy o długości 128 znaków.';

  @override
  String get repeater_generatePrvKey => 'Wygeneruj losową parę kluczy';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Przerwij wyszukiwanie pary kluczy';

  @override
  String get repeater_pubKey => 'Klucz publiczny';

  @override
  String get repeater_pubKeyHelper =>
      'To jest klucz publiczny odpowiadający wygenerowanemu kluczowi prywatnemu. Nie można go ustawić bezpośrednio.';

  @override
  String get repeater_pubKeyPrefix => 'Żądany prefiks';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Szukaj klucza publicznego zaczynającego się od tych znaków szesnastkowych. Oczekiwana liczba prób: $tries.';
  }

  @override
  String get repeater_txDelay => 'Opóźnienie TX dla flood';

  @override
  String get repeater_txDelayHelper =>
      'Odstęp retransmisji dla ruchu flood jako mnożnik czasu nadawania pakietu (0-2, domyślnie 0,5). Wyższe wartości oznaczają mniej kolizji, ale wolniejsze dostarczanie.';

  @override
  String get repeater_directTxDelay => 'Opóźnienie TX dla ruchu bezpośredniego';

  @override
  String get repeater_directTxDelayHelper =>
      'Odstęp retransmisji dla ruchu bezpośredniego (nie flood) jako mnożnik czasu nadawania pakietu (0-2, domyślnie 0,3).';

  @override
  String get repeater_intThresh => 'Próg zakłóceń';

  @override
  String get repeater_intThreshHelper =>
      'Próg przekazywany do kalibracji poziomu szumów radia, dzięki czemu odrzuca ono zakłócenia powyżej tego poziomu. 0 wyłącza – zwiększaj tylko wtedy, gdy widzisz błędy RX w zaszumionym paśmie.';

  @override
  String get repeater_agcResetInterval => 'Interwał resetowania AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Jak często resetować automatyczną regulację wzmocnienia (AGC) radia, aby wyjść ze stanu zablokowanego wzmocnienia. W sekundach, zaokrąglane w dół do wielokrotności 4. 0 wyłącza okresowe resetowanie.';

  @override
  String get repeater_actionsTitle => 'Działania';

  @override
  String get repeater_sendAdvert => 'Wyślij rozgłoszenie flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Nadaj rozgłoszenie flood przez sieć';

  @override
  String get repeater_sendAdvertZeroHop => 'Wyślij rozgłoszenie zero-hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Nadaj rozgłoszenie na jeden skok (bez przekaźników)';

  @override
  String get repeater_clockSync => 'Synchronizuj zegar';

  @override
  String get repeater_clockSyncSubtitle =>
      'Wyślij czas telefonu do przekaźnika';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action zakończyło się pomyślnie';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action nie powiodło się: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Ustawienia zapisane – uruchom ponownie repeater, aby zastosować zmiany.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Nie udało się zastosować niektórych ustawień: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Błąd zapisu ustawień: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Odśwież Podstawowe Ustawienia';

  @override
  String get repeater_refreshRadioSettings => 'Odśwież ustawienia radia';

  @override
  String get repeater_refreshTxPower => 'Odśwież moc TX';

  @override
  String get repeater_refreshPacketForwarding =>
      'Odśwież przekierowanie pakietów';

  @override
  String get repeater_refreshGuestAccess => 'Odśwież dostęp gościa';

  @override
  String get repeater_refreshPrivacyMode => 'Odśwież Tryb Prywatności';

  @override
  String get repeater_refreshAll => 'Odśwież wszystko';

  @override
  String get repeater_settingsNotLoaded =>
      'Ustawienia nie zostały jeszcze wczytane z tego przekaźnika.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Nie udało się wczytać niektórych ustawień. Użyj przycisków odświeżania, aby spróbować ponownie.';

  @override
  String repeater_refreshed(String label) {
    return '$label odświeżone';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Błąd podczas odświeżania $label';
  }

  @override
  String get repeater_cliTitle => 'CLI przekaźnika';

  @override
  String get repeater_debugNextCommand => 'Debuguj następne polecenie';

  @override
  String get repeater_commandHelp => 'Pomoc';

  @override
  String get repeater_clearHistory => 'Wyczyść historię';

  @override
  String get repeater_noCommandsSent => 'Nie wysłano jeszcze żadnych poleceń';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Wprowadź polecenie poniżej lub użyj szybkich poleceń';

  @override
  String get repeater_enterCommandHint => 'Wprowadź polecenie...';

  @override
  String get repeater_previousCommand => 'Poprzednia komenda';

  @override
  String get repeater_nextCommand => 'Następna komenda';

  @override
  String get repeater_enterCommandFirst => 'Wprowadź najpierw polecenie';

  @override
  String get repeater_cliCommandFrameTitle => 'Ramka polecenia CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Błąd: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Pobierz nazwę';

  @override
  String get repeater_cliQuickGetRadio => 'Pobierz radio';

  @override
  String get repeater_cliQuickGetTx => 'Pobierz TX';

  @override
  String get repeater_cliQuickNeighbors => 'Sąsiedzi';

  @override
  String get repeater_cliQuickVersion => 'Wersja';

  @override
  String get repeater_cliQuickAdvertise => 'Rozgłoś';

  @override
  String get repeater_cliQuickClock => 'Godzina';

  @override
  String get repeater_cliQuickClockSync => 'Synchronizacja zegara';

  @override
  String get repeater_cliQuickDiscovery => 'Odkryj Sąsiadów';

  @override
  String get repeater_cliHelpAdvert => 'Wysyła pakiet rozgłoszeniowy';

  @override
  String get repeater_cliHelpReboot =>
      'Uruchamia ponownie urządzenie. (Uwaga, może pojawić się \'Timeout\', co jest normalne)';

  @override
  String get repeater_cliHelpClock =>
      'Wyświetla aktualny czas zgodnie z zegarem urządzenia.';

  @override
  String get repeater_cliHelpPassword =>
      'Ustawia nowe hasło administratora dla urządzenia.';

  @override
  String get repeater_cliHelpVersion =>
      'Wyświetla wersję urządzenia i datę kompilacji oprogramowania.';

  @override
  String get repeater_cliHelpClearStats =>
      'Resetuje różne wskaźniki statystyk do zera.';

  @override
  String get repeater_cliHelpSetAf => 'Ustawia współczynnik czasu nadawania.';

  @override
  String get repeater_cliHelpSetTx =>
      'Ustawia moc transmisji LoRa w dBm. (zrestartuj, aby zastosować)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Włącza lub wyłącza rolę przekaźnika dla tego węzła.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Serwer pokoju) Jeśli \'on\', to logowanie z pustym hasłem będzie dozwolone, ale nie można publikować w pokoju (tylko czytać).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Ustawia maksymalną liczbę skoków przychodzącego pakietu flood (jeśli >= max, pakiet nie jest przekazywany)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Ustawia Próg Interferencji (w dB). Domyślnie wynosi 14. Ustaw na 0, aby wyłączyć wykrywanie zakłóceń kanału.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Ustawia interwał do zresetowania automatycznego wzmocnienia (AGC). Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Włącza lub wyłącza funkcję \'podwójnych potwierdzeń\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Ustawia interwał timera w minutach do wysyłania pakietu rozgłoszenia lokalnego (zero-hop). Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Ustawia interwał timera w godzinach do wysłania pakietu rozgłoszeniowego typu \"flood\". Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Ustawia/aktualizuje hasło gościa. (dla przekaźników loginy gości mogą wysyłać żądanie \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Ustawia nazwę rozgłoszenia.';

  @override
  String get repeater_cliHelpSetLat =>
      'Ustawia szerokość geograficzną dla mapy w rozgłoszeniu. (stopnie dziesiętne)';

  @override
  String get repeater_cliHelpSetLon =>
      'Ustawia długość geograficzną dla mapy w rozgłoszeniu. (stopnie dziesiętne)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Ustawia nowe parametry radia i zapisuje je w preferencjach. Wymaga polecenia \"reboot\" do zastosowania.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Ustawia (eksperymentalnie) podstawę (musi być > 1, aby działała) do stosowania niewielkiego opóźnienia odebranych pakietów, w oparciu o siłę sygnału/wynik. Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Ustawia współczynnik mnożony przez czas nadawania pakietu w trybie flood i przez losowy system slotów, aby opóźnić jego przekazanie (zmniejszając prawdopodobieństwo kolizji).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Tak samo jak txdelay, ale do stosowania losowego opóźnienia przy przekazywaniu pakietów w trybie bezpośrednim.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Włącz/Wyłącz mostek.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Ustaw czas opóźnienia przed ponownym wysyłaniem pakietów.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Wybierz, czy most będzie ponownie transmitował otrzymywane pakiety, czy też wysyłane.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Ustaw prędkość transmisji magistrali szeregowej dla mostów rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Ustaw sekret dla mostów ESPNOW.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Ustawia niestandardowy współczynnik do korekty zgłaszanego napięcia baterii (obsługa tylko na wybranych płytach).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Ustawia tymczasowe parametry radia na podany czas trwania w minutach, a następnie powraca do oryginalnych parametrów radia. (nie zapisuje zmian w preferencjach).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modyfikuje ACL. Usuwa pasujący wpis (według prefiksu pubkey), jeśli \"permissions\" wynosi zero. Dodaje nowy wpis, jeśli pubkey-hex ma pełną długość i nie znajduje się obecnie w ACL. Aktualizuje wpis, dopasowując prefiks pubkey. Bity uprawnień zależą od roli firmware, ale dolne 2 bity to: 0 (Gość), 1 (tylko odczyt), 2 (odczyt i zapis), 3 (administrator).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Pobiera typ mostka: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Rozpoczyna logowanie pakietów do systemu plików.';

  @override
  String get repeater_cliHelpLogStop =>
      'Zatrzymuje logowanie pakietów do systemu plików.';

  @override
  String get repeater_cliHelpLogErase =>
      'Usuwa logi pakietów z systemu plików.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Wyświetla listę innych węzłów przekaźnikowych usłyszanych przez rozgłoszenia zero-hop. Każda linia to: id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Usuwa pierwszy pasujący wpis (z prefiksem pubkey (hex)) z listy sąsiadów.';

  @override
  String get repeater_cliHelpRegion =>
      '(tylko port szeregowy) Wyświetla wszystkie zdefiniowane regiony i aktualne uprawnienia flood.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'UWAGA: to jest specjalne wywołanie wielokomendowe. Każda następna komenda jest nazwą regionu (wcięta spacjami, aby wskazywać hierarchię nadrzędną, z minimum jedną spacją). Zakończona wysłaniem pustej linii/komendy.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Wyszukuje region o podanym prefiksie nazwy (lub \"*\" dla zakresu globalnego). Odpowiada \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Dodaje lub aktualizuje definicję regionu z podaną nazwą.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Usuwa definicję regionu o podanej nazwie. (musi się dokładnie zgadzać i nie może mieć podregionów).';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Ustawia uprawnienie \'F\' (flood) dla podanego regionu. (\'*\' dla zakresu globalnego/starszego)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Usuwa uprawnienie \'F\' (flood) dla podanego regionu. (UWAGA: na tym etapie NIE zaleca się używania tego na globalnym/starszym zakresie!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Odpowiada aktualnym regionem \'home\'. (Uwaga: jeszcze nigdzie nie jest używany, zarezerwowany na przyszłość).';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Ustawia region \'home\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Zapisuje listę/mapę regionów do pamięci.';

  @override
  String get repeater_cliHelpGps =>
      'Wyświetla status GPS. Jeśli GPS jest wyłączony, odpowiada tylko \"off\", jeśli jest włączony, odpowiada z \"on\", \"status\", \"fix\", liczbą satelitów.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Przełącza zasilanie GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synchronizuje czas węzła z zegarem GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Ustawia pozycję węzła na współrzędne GPS i zapisuje preferencje.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Pokazuje konfigurację lokalizacji w rozgłoszeniach węzła:\n- none: nie uwzględniaj lokalizacji w rozgłoszeniach\n- share: udostępniaj lokalizację GPS (z SensorManager)\n- prefs: rozgłaszaj lokalizację zapisaną w ustawieniach';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Ustawia konfigurację rozgłoszeń lokalizacji.';

  @override
  String get repeater_commandsListTitle => 'Lista poleceń';

  @override
  String get repeater_commandsListNote =>
      'UWAGA: dla różnych poleceń \"set ...\" istnieje również polecenie \"get ...\".';

  @override
  String get repeater_general => 'Ogólne';

  @override
  String get repeater_settingsCategory => 'Ustawienia';

  @override
  String get repeater_bridge => 'Most';

  @override
  String get repeater_logging => 'Rejestrowanie';

  @override
  String get repeater_neighborsRepeaterOnly => 'Sąsiedzi (tylko przekaźnik)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Zarządzanie Regionem (tylko Przekaźnik)';

  @override
  String get repeater_regionNote =>
      'Wprowadzono komendy regionalne w celu zarządzania definicjami i uprawnieniami regionów.';

  @override
  String get repeater_gpsManagement => 'Zarządzanie GPS';

  @override
  String get repeater_gpsNote =>
      'Polecenie gps zostało wprowadzone w celu zarządzania tematami związanymi z lokalizacją.';

  @override
  String get repeater_getCategory => 'Uzyskaj wartości';

  @override
  String get repeater_powerMgmt => 'Zarządzanie energią';

  @override
  String get repeater_sensors => 'Czujniki';

  @override
  String get repeater_cliHelpPowerOff =>
      'Wyłącza urządzenie. (odpowiedź nie jest oczekiwana)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Przywraca zegar do znanego punktu odniesienia i resetuje urządzenie.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Wysyła rozgłoszenie zero-hop (tylko do bezpośrednich sąsiadów).';

  @override
  String get repeater_cliHelpStartOta =>
      'Rozpoczyna bezprzewodową aktualizację oprogramowania (OTA) na obsługiwanych płytkach.';

  @override
  String get repeater_cliHelpTime =>
      'Ustawia zegar urządzenia na określone sekundy od epoki Unix. Zegar nie może się cofać.';

  @override
  String get repeater_cliHelpBoard =>
      'Wyświetla informacje o producencie płytki / identyfikator sprzętu.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Wysyła żądanie wykrywania węzłów do pobliskich sąsiadów. (Tylko przekaźnik)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Pokazuje, czy tryb oszczędzania energii jest włączony, czy wyłączony.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Włącza lub wyłącza tryb oszczędzania energii (jeśli jest obsługiwany).';

  @override
  String get repeater_cliHelpErase =>
      '(Tylko przez port szeregowy) Formatuje system plików urządzenia. Usuwa wszystkie ustawienia i kontakty.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Ustawia maksymalny dopuszczalny cykl przesyłania w procentach (1-100). Automatycznie dostosowuje współczynnik czasu przesyłania.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Zastępuje klucz prywatny identyfikujący urządzenie. Aby zastosować zmianę, wymagane jest ponowne uruchomienie. Generuje nowy klucz publiczny.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(tylko SX126x) Przełącza zwiększone wzmocnienie RX, co poprawia czułość przy wyższym poborze prądu.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Określa ciąg znaków zawierający dane kontaktowe właściciela, który znajduje się w rozgłoszeniach. Użyj \'|\' jako separatora wierszy.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Ustawia tryb haszujący ścieżkę: ile bajtów hasza każdego skoku trafia do ścieżki pakietów flood wysyłanych przez ten węzeł. 0 = 1 bajt, 1 = 2 bajty, 2 = 3 bajty.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Ustawia czułość detekcji pętli routingu: off, minimal, moderate lub strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Tylko przez port szeregowy) Szybko ustawia tylko częstotliwość. Wymagane ponowne uruchomienie. Dla pełnych parametrów radia lepiej użyć \"set radio\".';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Tylko most ESPNow) Ustawia kanał WiFi (od 1 do 14), który jest wykorzystywany przez most.';

  @override
  String get repeater_cliHelpGetName =>
      'Wyświetla nazwę skonfigurowanego węzła.';

  @override
  String get repeater_cliHelpGetRole =>
      'Pokazuje rolę oprogramowania (np. repeater, serwer dla pokoju).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Wyświetla publiczny klucz urządzenia.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Tylko przez port szeregowy) Wyświetla prywatny klucz urządzenia. Traktuj go jako poufny.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Pokazuje, czy funkcja przekierowywania pakietów (funkcja repeatera) jest włączona lub wyłączona.';

  @override
  String get repeater_cliHelpGetTx => 'Pokazuje aktualną moc transmisji w dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Pokazuje skonfigurowaną częstotliwość radiową w MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Wyświetla pełne parametry radia: częstotliwość, szerokość pasma, współczynnik rozpraszania, stopień kodowania.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(tylko SX126x) Wyświetla stan wzmocnienia sygnału RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Pokazuje aktualny współczynnik czasu emisji.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Pokazuje aktualny dopuszczalny cykl pracy w procentach.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Pokazuje próg zakłóceń kanału w dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Pokazuje interwał resetowania AGC w sekundach.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Pokazuje, czy tryb podwójnego potwierdzania jest włączony (1) czy wyłączony (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Pokazuje, czy dozwolony jest dostęp gościa tylko do odczytu.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Pokazuje interwał lokalnych rozgłoszeń w minutach.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Pokazuje interwał rozgłoszeń flood w godzinach.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Wyświetla ustawione hasło dla gościa.';

  @override
  String get repeater_cliHelpGetLat =>
      'Pokazuje ustawioną szerokość geograficzną.';

  @override
  String get repeater_cliHelpGetLon =>
      'Pokazuje ustawioną długość geograficzną.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Pokazuje bazową wartość rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Pokazuje współczynnik txdelay w trybie flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Pokazuje współczynnik txdelay w trybie bezpośrednim.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Pokazuje maksymalną liczbę skoków flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Wyświetla ciąg znaków zawierający dane kontaktowe właściciela.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Pokazuje tryb haszujący ścieżkę (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Pokazuje czułość detekcji pętli.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Tylko przez port szeregowy) Wyświetla wpisy kontroli dostępu w repeaterze.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Pokazuje, czy most jest włączony.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Pokazuje opóźnienie mostu w milisekundach.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Pokazuje, czy most odbiera pakiety RX lub TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Tylko interfejs RS232) Wyświetla prędkość transmisji na interfejsie RS232.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Tylko moduł ESPNow) Wyświetla kanał WiFi modułu.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Tylko most ESPNow) Wyświetla współdzielony sekret mostu.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(tylko dla NRF52) Wyświetla wersję bootloadera.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Pokazuje mnożnik ADC (skalowanie napięcia baterii).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Informuje, czy płytka obsługuje zarządzanie energią.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Pokazuje aktualne źródło zasilania: zewnętrzne lub bateryjne.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Pokazuje najnowsze przyczyny resetowania i wyłączania.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Pokazuje napięcie baterii podczas uruchamiania systemu w miliwoltach (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Odczytuje niestandardowe ustawienie czujnika według klucza.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Zapisuje niestandardowe ustawienie czujnika.';

  @override
  String get repeater_cliHelpSensorList =>
      'Wyświetla wszystkie ustawienia dla niestandardowych czujników, podzielone na strony, z opcjonalnym indeksem początkowym.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Pokazuje aktualny domyślny zakres regionu.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Ustawia domyślny zakres regionu. Użyj wartości \"<null>\", aby go zresetować.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Wymienia regiony, w których ruch flood jest dozwolony.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Wymienia regiony, w których ruch flood jest zabroniony.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Tylko przez port szeregowy) Prezentuje statystyki na poziomie pakietów.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Tylko przez port szeregowy) Prezentuje statystyki radia.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Tylko przez port szeregowy) Wyświetla statystyki rdzenia oprogramowania.';

  @override
  String get telemetry_receivedData => 'Odebrane dane telemetrii';

  @override
  String get telemetry_requestTimeout =>
      'Przekroczono czas oczekiwania na telemetrię.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Błąd podczas ładowania telemetrii: $error';
  }

  @override
  String get telemetry_noData => 'Brak dostępnych danych telemetrycznych.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanał $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Bateria';

  @override
  String get telemetry_voltageLabel => 'Napięcie';

  @override
  String get telemetry_mcuTemperatureLabel => 'Temperatura MCU';

  @override
  String get telemetry_temperatureLabel => 'Temperatura';

  @override
  String get telemetry_currentLabel => 'Prąd';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / $volts V';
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
  String get telemetry_digitalInputLabel => 'Wejście cyfrowe';

  @override
  String get telemetry_digitalOutputLabel => 'Wyjście cyfrowe';

  @override
  String get telemetry_analogInputLabel => 'Wejście analogowe';

  @override
  String get telemetry_analogOutputLabel => 'Wyjście analogowe';

  @override
  String get telemetry_genericLabel => 'Czujnik ogólny';

  @override
  String get telemetry_luminosityLabel => 'Jasność';

  @override
  String get telemetry_presenceLabel => 'Obecność';

  @override
  String get telemetry_humidityLabel => 'Wilgotność';

  @override
  String get telemetry_accelerometerLabel => 'Akcelerometr';

  @override
  String get telemetry_pressureLabel => 'Ciśnienie';

  @override
  String get telemetry_altitudeLabel => 'Wysokość';

  @override
  String get telemetry_frequencyLabel => 'Częstotliwość';

  @override
  String get telemetry_percentageLabel => 'Procent';

  @override
  String get telemetry_concentrationLabel => 'Stężenie';

  @override
  String get telemetry_powerLabel => 'Moc';

  @override
  String get telemetry_calculatedPowerLabel => 'Moc obliczona (U × I)';

  @override
  String get telemetry_distanceLabel => 'Odległość';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Kierunek';

  @override
  String get telemetry_timeLabel => 'Czas';

  @override
  String get telemetry_gyrometerLabel => 'Żyrometr';

  @override
  String get telemetry_colourLabel => 'Kolor';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Przełącznik';

  @override
  String get telemetry_polylineLabel => 'Polilinia';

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
  String get telemetry_autoFetchQuantity => 'Liczba żądań';

  @override
  String get telemetry_error => 'Nie udało się pobrać danych';

  @override
  String get neighbors_receivedData => 'Otrzymano dane sąsiedztwa';

  @override
  String get neighbors_requestTimedOut =>
      'Przekroczono czas oczekiwania na dane o sąsiadach.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Błąd podczas ładowania sąsiadów: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Sąsiedzi przekaźnika';

  @override
  String get neighbors_noData => 'Brak danych dotyczących sąsiadów.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Nieznany $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Usłyszano: $time temu';
  }

  @override
  String get channelPath_title => 'Ścieżka pakietu';

  @override
  String get channelPath_viewMap => 'Wyświetl mapę';

  @override
  String get channelPath_otherObservedPaths => 'Inne zaobserwowane ścieżki';

  @override
  String get channelPath_repeaterHops => 'Skoki przekaźników';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Zwiększony limit czasu śledzenia trasy (10 s × przeskoki)';

  @override
  String get channelPath_noHopDetails =>
      'Dla tego pakietu nie podano szczegółów skoków.';

  @override
  String get channelPath_messageDetails => 'Szczegóły wiadomości';

  @override
  String get channelPath_senderLabel => 'Nadawca';

  @override
  String get channelPath_timeLabel => 'Czas odebrania/utworzenia';

  @override
  String get channelPath_repeatsLabel => 'Powtórzenia';

  @override
  String channelPath_pathLabel(int index) {
    return 'Ścieżka $index';
  }

  @override
  String get channelPath_observedLabel => 'Obserwowane';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Obserwowana ścieżka $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Brak danych lokalizacyjnych';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Nieznane';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Bezpośrednio';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 z $total skoków';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed z $total skoków';
  }

  @override
  String get channelPath_mapTitle => 'Mapa ścieżek';

  @override
  String get channelPath_noRepeaterLocations =>
      'Brak dostępnych lokalizacji przekaźników dla tej ścieżki.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Ścieżka $index (Główna)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Ścieżka';

  @override
  String get channelPath_observedPathHeader => 'Obserwowana ścieżka';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Brak szczegółów skoków dla tego pakietu.';

  @override
  String get channelPath_unknownRepeater => 'Nieznany Przekaźnik';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Oczekiwanie na transmisję radiową, s';

  @override
  String get community_title => 'Społeczność';

  @override
  String get community_create => 'Utwórz Społeczność';

  @override
  String get community_createDesc =>
      'Utwórz nową społeczność i udostępnij za pomocą kodu QR.';

  @override
  String get community_join => 'Dołącz';

  @override
  String get community_joinTitle => 'Dołącz do społeczności';

  @override
  String community_joinConfirmation(String name) {
    return 'Czy chcesz dołączyć do społeczności \"$name\"?';
  }

  @override
  String get community_scanQr => 'Skanuj QR kod społeczności';

  @override
  String get community_scanInstructions =>
      'Skieruj kamerę w kierunku kodu QR społeczności.';

  @override
  String get community_showQr => 'Pokaż kod QR';

  @override
  String get community_publicChannel => 'Publiczny kanał społeczności';

  @override
  String get community_hashtagChannel => 'Hashtag Społeczności';

  @override
  String get community_name => 'Nazwa Społeczności';

  @override
  String get community_enterName => 'Wprowadź nazwę społeczności';

  @override
  String community_created(String name) {
    return 'Społeczność \"$name\" została utworzona';
  }

  @override
  String community_joined(String name) {
    return 'Dołączono do społeczności \"$name\"';
  }

  @override
  String get community_qrTitle => 'Udostępnij społeczność';

  @override
  String community_qrInstructions(String name) {
    return 'Zeskanuj ten kod QR, aby dołączyć do \"$name\"';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Kanały hashtagowe społeczności są dostępne tylko dla członków społeczności';

  @override
  String get community_invalidQrCode => 'Nieprawidłowy kod QR społeczności.';

  @override
  String get community_alreadyMember => 'Już jesteś członkiem.';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Jesteś już członkiem \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Dodaj Kanał Publiczny Społeczności';

  @override
  String get community_addPublicChannelHint =>
      'Automatycznie dodaj kanał publiczny dla tej społeczności.';

  @override
  String get community_noCommunities =>
      'Nie dołączono jeszcze żadnych społeczności.';

  @override
  String get community_scanOrCreate =>
      'Skanuj kod QR lub utwórz społeczność, aby zacząć.';

  @override
  String get community_manageCommunities => 'Zarządzaj społecznościami';

  @override
  String get community_delete => 'Opuszczenie Społeczności';

  @override
  String community_deleteConfirm(String name) {
    return 'Opuścić \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Spowoduje to również usunięcie $count kanału/kanałów i ich wiadomości.';
  }

  @override
  String community_deleted(String name) {
    return 'Opuszczono społeczność \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Zregeneruj sekret';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Wygenerować ponownie tajny klucz dla \"$name\"? Wszyscy członkowie będą musieli zeskanować nowy kod QR, aby kontynuować komunikację.';
  }

  @override
  String get community_regenerate => 'Zregeneruj';

  @override
  String community_secretRegenerated(String name) {
    return 'Sekret wygenerowany ponownie dla \"$name\"';
  }

  @override
  String get community_updateSecret => 'Zaktualizuj tajny klucz';

  @override
  String community_secretUpdated(String name) {
    return 'Sekret zaktualizowany dla \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Skanuj nowy kod QR, aby zaktualizować sekret dla \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Dodaj hashtag społeczności';

  @override
  String get community_addHashtagChannelDesc =>
      'Dodaj kanał z hashtagiem dla tej społeczności';

  @override
  String get community_selectCommunity => 'Wybierz społeczność';

  @override
  String get community_regularHashtag => 'Zwykły hashtag';

  @override
  String get community_regularHashtagDesc =>
      'Publiczny hashtag (każdy może dołączyć)';

  @override
  String get community_communityHashtag => 'Hashtag Społeczności';

  @override
  String get community_communityHashtagDesc =>
      'Dostępne tylko dla członków społeczności';

  @override
  String community_forCommunity(String name) {
    return 'Dla $name';
  }

  @override
  String get listFilter_tooltip => 'Filtruj i sortuj';

  @override
  String get listFilter_sortBy => 'Sortuj po';

  @override
  String get listFilter_latestMessages => 'Najnowsze wiadomości';

  @override
  String get listFilter_heardRecently => 'Słyszano niedawno';

  @override
  String get listFilter_az => 'Od A do Z';

  @override
  String get listFilter_filters => 'Filtry';

  @override
  String get listFilter_all => 'Wszystko';

  @override
  String get listFilter_favorites => 'Ulubione';

  @override
  String get listFilter_addToFavorites => 'Dodaj do ulubionych';

  @override
  String get listFilter_removeFromFavorites => 'Usuń z ulubionych';

  @override
  String get listFilter_removeFromWardrive => 'Ignoruj w Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Uwzględniaj w Wardrive';

  @override
  String get listFilter_users => 'Użytkownicy';

  @override
  String get listFilter_repeaters => 'Przekaźniki';

  @override
  String get listFilter_roomServers => 'Serwery pokoju';

  @override
  String get listFilter_unreadOnly => 'Tylko nieprzeczytane';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Nowa grupa';

  @override
  String get pathTrace_you => 'Ty';

  @override
  String get pathTrace_failed => 'Śledzenie ścieżki nie powiodło się.';

  @override
  String get pathTrace_notAvailable => 'Śledzenie ścieżki niedostępne.';

  @override
  String get pathTrace_refreshTooltip => 'Odśwież śledzenie ścieżki.';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Skok potwierdzony, echo nie zostało usłyszane bezpośrednio';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Co najmniej jeden skok nie ma lokalizacji!';

  @override
  String get pathTrace_clearTooltip => 'Wyczyść ścieżkę';

  @override
  String get losSelectStartEnd => 'Wybierz węzły początkowe i końcowe dla LOS.';

  @override
  String losRunFailed(String error) {
    return 'Sprawdzenie linii wzroku nie powiodło się: $error';
  }

  @override
  String get losClearAllPoints => 'Wyczyść wszystkie punkty';

  @override
  String get losRunToViewElevationProfile =>
      'Uruchom LOS, aby wyświetlić profil wysokości';

  @override
  String get losMenuTitle => 'Menu LOS';

  @override
  String get losMenuSubtitle =>
      'Stuknij węzły lub naciśnij i przytrzymaj mapę, aby uzyskać niestandardowe punkty';

  @override
  String get losShowDisplayNodes => 'Pokaż węzły wyświetlające';

  @override
  String get losCustomPoints => 'Punkty niestandardowe';

  @override
  String losCustomPointLabel(int index) {
    return 'Niestandardowy $index';
  }

  @override
  String get losPointA => 'Punkt A';

  @override
  String get losPointB => 'Punkt B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antena A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antena B: $value $unit';
  }

  @override
  String get losRun => 'Uruchom LOS';

  @override
  String get losNoElevationData => 'Brak danych o wysokości';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, czysty LOS, minimalny prześwit $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, zablokowane przez $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: sprawdzam...';

  @override
  String get losStatusNoData => 'LOS: brak danych';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total bez przeszkód, $blocked zablokowane, $unknown nieznane';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Dane dotyczące wysokości są niedostępne dla jednej lub większej liczby próbek.';

  @override
  String get losErrorInvalidInput =>
      'Nieprawidłowe dane punktów/wysokości do obliczenia LOS.';

  @override
  String get losRenameCustomPoint => 'Zmień nazwę punktu niestandardowego';

  @override
  String get losPointName => 'Nazwa punktu';

  @override
  String get losShowPanelTooltip => 'Pokaż panel LOS';

  @override
  String get losHidePanelTooltip => 'Ukryj panel LOS';

  @override
  String get losElevationAttribution =>
      'Dane dotyczące wysokości: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Horyzont radiowy';

  @override
  String get losLegendLosBeam => 'Linia widoczności';

  @override
  String get losLegendTerrain => 'Teren';

  @override
  String get losBlockedSpotsTitle => 'Zablokowane miejsca';

  @override
  String get losBlockedSpotsHint =>
      'Kliknij zablokowane miejsce, aby je zaznaczyć na mapie.';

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
  String get losSelectedObstructionTitle => 'Wybrana przeszkoda';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Zablokowane przez $obstruction $heightUnit, $distanceFromA od A i $distanceFromB od B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Częstotliwość';

  @override
  String get losFrequencyInfoTooltip => 'Zobacz szczegóły obliczenia';

  @override
  String get losFrequencyDialogTitle => 'Obliczanie horyzontu radiowego';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Zaczynając od k=$baselineK przy $baselineFreq MHz, obliczenia korygują współczynnik k do $kFactor dla bieżącego pasma $frequencyMHz MHz; ten współczynnik wyznacza zakrzywiony limit horyzontu radiowego.';
  }

  @override
  String get contacts_pathTrace => 'Śledzenie Ścieżek';

  @override
  String get contacts_ping => 'Pingować';

  @override
  String get contacts_repeaterPathTrace => 'Śledzenie ścieżki do przekaźnika';

  @override
  String get contacts_repeaterPing => 'Ping przekaźnika';

  @override
  String get contacts_roomPathTrace =>
      'Śledzenie ścieżki do serwera pokojowego';

  @override
  String get contacts_roomPing => 'Pinguj serwer pokoju';

  @override
  String get contacts_chatTraceRoute => 'Śledzenie trasy';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Śledź trasę do $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Schowek jest pusty.';

  @override
  String get contacts_invalidAdvertFormat => 'Nieprawidłowe dane kontaktowe';

  @override
  String get contacts_contactImported => 'Kontakt został zaimportowany.';

  @override
  String get contacts_contactImportFailed =>
      'Kontakt nie został zaimportowany.';

  @override
  String get discoveredContacts_export => 'Eksportuj odkryte kontakty';

  @override
  String get discoveredContacts_import => 'Importuj odkryte kontakty';

  @override
  String discoveredContacts_exported(String path) {
    return 'Wyeksportowano odkryte kontakty do $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Nie udało się wyeksportować odkrytych kontaktów: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Zaimportowano $count odkrytych kontaktów.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Nie znaleziono kontaktów w pliku importu.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Zaimportowano: $imported, pominięto już znane: $skipped, nieczytelne wpisy: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Ten plik nie jest eksportem odkrytych kontaktów.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Plik importu jest zbyt duży (maksymalnie $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Nie udało się zaimportować odkrytych kontaktów: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Rozgłoszenie zero-hop';

  @override
  String get contacts_floodAdvert => 'Rozgłoszenie flood';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Kopiuj własny link «meshcore://»';

  @override
  String get contacts_addContactFromClipboard =>
      'Dodaj kontakt z linku «meshcore://» ze schowka';

  @override
  String get contacts_scanQrCode => 'Skanuj kod QR';

  @override
  String get contacts_scanQrInstructions =>
      'Skieruj kamerę na kod QR kontaktu MeshCore';

  @override
  String get contacts_qrFromGallery => 'Skanuj kod QR z galerii';

  @override
  String get contacts_noQrCodeFound =>
      'Nie znaleziono kodu QR na wybranym obrazie.';

  @override
  String get contacts_qrGalleryFailed => 'Nie udało się otworzyć galerii.';

  @override
  String get contacts_ShareContact => 'Kopiuj kontakt do schowka';

  @override
  String get contacts_ShareContactZeroHop =>
      'Udostępnij kontakt przez rozgłoszenie';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Wysłano kontakt przez rozgłoszenie.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Nie udało się wysłać kontaktu.';

  @override
  String get contacts_contactAdvertCopied =>
      'Rozgłoszenie skopiowano do schowka.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopiowanie rozgłoszenia do schowka nie powiodło się.';

  @override
  String get notification_activityTitle => 'Aktywność MeshCore';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'wiadomości',
      many: 'wiadomości',
      few: 'wiadomości',
      one: 'wiadomość',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'wiadomości kanału',
      many: 'wiadomości kanału',
      few: 'wiadomości kanału',
      one: 'wiadomość kanału',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nowych węzłów',
      many: 'nowych węzłów',
      few: 'nowe węzły',
      one: 'nowy węzeł',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nowy $contactType wykryty';
  }

  @override
  String get notification_receivedNewMessage => 'Otrzymano nową wiadomość';

  @override
  String get notification_sharedLocation => 'Udostępniono lokalizację';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Udostępniono lokalizację: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reakcja $emoji';
  }

  @override
  String get notification_sentGif => 'Wysłano GIF';

  @override
  String get notification_sentImage => 'Wysłano obraz';

  @override
  String get notification_actionReply => 'Odpowiedz';

  @override
  String get notification_actionMarkRead => 'Oznacz jako przeczytane';

  @override
  String get notification_actionMuteChannel => 'Wycisz kanał';

  @override
  String get notification_replyHint => 'Wiadomość';

  @override
  String get notification_you => 'Ty';

  @override
  String get notification_replyFailedTitle => 'Odpowiedź nie została wysłana';

  @override
  String get notification_replyNotConnected =>
      'Brak połączenia z radiem. Połącz się ponownie w MeshCore Open i wyślij odpowiedź jeszcze raz.';

  @override
  String get notification_replyTooLong =>
      'Twoja odpowiedź jest za długa, aby wysłać ją z powiadomienia. Wyślij ją zamiast tego z MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Tej rozmowy nie ma już na podłączonym radiu.';

  @override
  String get notification_replySendFailed =>
      'Twoja odpowiedź mogła nie zostać wysłana. Sprawdź w MeshCore Open i spróbuj ponownie.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open nie jest uruchomiony. Otwórz go i wyślij odpowiedź jeszcze raz.';

  @override
  String get settings_gpxExportRepeaters =>
      'Eksportuj przekaźniki / roomservery do GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Eksportuje przekaźniki / roomservery z lokalizacją do pliku GPX.';

  @override
  String get settings_gpxExportContacts => 'Eksportuj towarzyszy do GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Eksportuje towarzyszy z lokalizacją do pliku GPX.';

  @override
  String get settings_gpxExportAll => 'Eksportuj wszystkie kontakty do GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Eksportuje wszystkie kontakty z lokalizacją do pliku GPX.';

  @override
  String get settings_gpxExportSuccess => 'Pomyślnie wyeksportowano plik GPX.';

  @override
  String get settings_gpxExportNoContacts =>
      'Brak kontaktów do wyeksportowania.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Nieobsługiwane na Twoim urządzeniu/systemie operacyjnym';

  @override
  String get settings_gpxExportError => 'Wystąpił błąd podczas eksportowania.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Lokalizacje przekaźników i roomserverów';

  @override
  String get settings_gpxExportChat => 'Lokalizacje towarzyszy';

  @override
  String get settings_gpxExportAllContacts => 'Wszystkie lokalizacje kontaktów';

  @override
  String get settings_gpxExportShareText =>
      'Dane mapy wyeksportowane z meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'Eksport danych mapy GPX meshcore-open';

  @override
  String get snrIndicator_nearByRepeaters => 'Pobliskie przekaźniki';

  @override
  String get snrIndicator_lastSeen => 'Ostatnio widziany';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Przekaźniki usłyszane bezpośrednio przez Twoje radio, najpierw te ostatnio usłyszane.';

  @override
  String get snrIndicator_unknownRepeater => 'Nieznany przemiennik';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Tego przemiennika nie ma jeszcze w kontaktach. Jego nazwa, lokalizacja i opcje pojawią się, gdy radio odbierze jego ogłoszenie.';

  @override
  String get contactsSettings_title => 'Ustawienia kontaktów';

  @override
  String get contactsSettings_autoAddTitle => 'Automatyczne odnajdywanie';

  @override
  String get contactsSettings_otherTitle =>
      'Inne ustawienia związane z kontaktami';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Automatycznie dodaj użytkowników';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Pozwól towarzyszowi automatycznie dodawać znalezionych użytkowników.';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Automatyczne dodawanie przekaźników';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Zezwól towarzyszowi na automatyczne dodawanie odkrytych przekaźników.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Automatycznie dodaj roomservery';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Zezwól towarzyszowi na automatyczne dodawanie znalezionych roomserverów.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Automatycznie dodaj czujniki';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Zezwól towarzyszowi na automatyczne dodawanie wykrytych czujników.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Nadpisz najstarszy';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Gdy lista kontaktów jest pełna, najstarszy nieulubiony kontakt zostanie zastąpiony.';

  @override
  String get discoveredContacts_Title => 'Dodaj odkryte kontakty';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Usuwaj odkryte kontakty';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Gdy ta opcja jest włączona, aplikacja usuwa najstarsze odkryte kontakty, gdy lista odkrytych osiągnie limit $limit wpisów.';
  }

  @override
  String get discoveredContacts_noMatching => 'Brak pasujących kontaktów';

  @override
  String get discoveredContacts_searchHint => 'Wyszukaj odkryte kontakty';

  @override
  String get discoveredContacts_contactAdded => 'Kontakt dodany';

  @override
  String get discoveredContacts_addContact => 'Dodaj kontakt';

  @override
  String get discoveredContacts_copyContact => 'Kopiuj kontakt do schowka';

  @override
  String get discoveredContacts_deleteContact => 'Usuń kontakt';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Usuń wszystkie odkryte kontakty';

  @override
  String get discoveredContacts_discoverDevices => 'Odkryj urządzenia';

  @override
  String get discoveredContacts_requestName => 'Zażądaj nazwy';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Nie udało się pobrać nazwy przekaźnika';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Nie udało się odkryć urządzeń: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Czy na pewno chcesz usunąć wszystkie znalezione kontakty?';

  @override
  String get discoveredContacts_scan => 'Skanuj pobliskie węzły';

  @override
  String get discoveredContacts_scanTitle => 'Pobliskie węzły';

  @override
  String get discoveredContacts_scanExplanation =>
      'Prosi węzły w bezpośrednim zasięgu radia o zgłoszenie się. Odpowiadają przekaźniki i czujniki. Serwery pokoi i companiony zwykle nie.';

  @override
  String get discoveredContacts_scanning => 'Skanowanie…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Znaleziono $count węzła',
      many: 'Znaleziono $count węzłów',
      few: 'Znaleziono $count węzły',
      one: 'Znaleziono 1 węzeł',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Żaden węzeł nie odpowiedział. Przekaźniki ograniczają częstotliwość odpowiedzi, więc spróbuj ponownie za minutę.';

  @override
  String get discoveredContacts_scanAgain => 'Skanuj ponownie';

  @override
  String get discoveredContacts_scanFailed =>
      'Nie udało się wysłać żądania skanowania.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Sygnał $snr dB · usłyszeli nas z $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Już w kontaktach';

  @override
  String get discoveredContacts_scanNameLater =>
      'Nazwa pojawi się po następnym ogłoszeniu';

  @override
  String get chat_sendCooldown =>
      'Prosimy o chwilowe oczekiwanie przed ponownym wysłaniem.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Przejdź do najstarszej nieodczytanej wiadomości';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Przy otwieraniu czatu z nieodczytanymi wiadomościami, przewijaj, aby przejść do pierwszej nieodczytanej wiadomości, zamiast do najnowszej.';

  @override
  String get appSettings_languageHu => 'Węgierski';

  @override
  String get appSettings_languageJa => 'Japoński';

  @override
  String get appSettings_languageKo => 'Koreański';

  @override
  String get radioStats_tooltip => 'Statystyki radia i sieci mesh';

  @override
  String get radioStats_screenTitle => 'Statystyki radiowe';

  @override
  String get radioStats_sectionSignal => 'Sygnał';

  @override
  String get radioStats_sectionAirtime => 'Czas w eterze';

  @override
  String get radioStats_notConnected =>
      'Połącz się z urządzeniem, aby wyświetlić statystyki radiowe.';

  @override
  String get radioStats_firmwareTooOld =>
      'Statystyki radiowe wymagają oprogramowania Companion w wersji 8 lub nowszej.';

  @override
  String get radioStats_waiting => 'Czekam na dane…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Poziom szumów: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Ostatni poziom RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Ostatni poziom SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Czas nadawania TX (całkowity): $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Czas odbioru RX (całkowity): $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Poziom szumów (dBm) w ostatnich próbkach.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Poziom szumów: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Pobieranie danych dotyczących radia…';

  @override
  String get radioStats_settingsTile => 'Statystyki radiowe';

  @override
  String get radioStats_settingsSubtitle =>
      'Szum tła, RSSI, SNR oraz czas nadawania';

  @override
  String get translation_title => 'Tłumaczenie';

  @override
  String get translation_enableTitle => 'Włącz tłumaczenie';

  @override
  String get translation_enableSubtitle =>
      'Tłumaczenie otrzymywanych wiadomości oraz umożliwienie tłumaczenia przed wysłaniem.';

  @override
  String get translation_composerTitle => 'Przekład przed wysłaniem';

  @override
  String get translation_composerSubtitle =>
      'Kontroluje domyślny stan ikony tłumaczenia w edytorze.';

  @override
  String get translation_autoIncomingTitle =>
      'Automatycznie tłumacz wiadomości';

  @override
  String get translation_autoIncomingSubtitle =>
      'Automatycznie tłumaczy wiadomości do powiadomień oraz do czatów lub kanałów.';

  @override
  String get translation_translateMessage => 'Przetłumacz wiadomość';

  @override
  String get translation_targetLanguage => 'Język docelowy';

  @override
  String get translation_useAppLanguage => 'Użyj języka aplikacji';

  @override
  String get translation_downloadedModelLabel => 'Pobrany model';

  @override
  String get translation_presetModelLabel =>
      'Predefiniowany model Hugging Face';

  @override
  String get translation_manualUrlLabel => 'Ręcznie podany adres URL modelu';

  @override
  String get translation_downloadModel => 'Pobierz model';

  @override
  String get translation_downloading => 'Pobieranie...';

  @override
  String get translation_working => 'Przetwarzanie...';

  @override
  String get translation_stop => 'Zatrzymaj';

  @override
  String get translation_mergingChunks =>
      'Scalanie pobranych fragmentów w jeden plik końcowy...';

  @override
  String get translation_downloadedModels => 'Pobrane modele';

  @override
  String get translation_deleteModel => 'Usuń model';

  @override
  String get translation_modelDownloaded => 'Model tłumaczenia został pobrany.';

  @override
  String get translation_downloadStopped => 'Pobieranie zatrzymane.';

  @override
  String translation_downloadFailed(String error) {
    return 'Nie udało się pobrać: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Najpierw wprowadź adres URL modelu.';

  @override
  String get scanner_linuxPairingShowPin => 'Pokaż PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Ukryj PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'Kod PIN parowania Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Wprowadź kod PIN dla $deviceName (pozostaw puste, jeśli brak).';
  }

  @override
  String get translation_messageTranslation => 'Tłumaczenie wiadomości';

  @override
  String get translation_translateBeforeSending => 'Przekład przed wysłaniem';

  @override
  String get translation_composerEnabledHint =>
      'Komunikaty zostaną przetłumaczone przed wysłaniem.';

  @override
  String get translation_composerDisabledHint =>
      'Wysyłaj wiadomości w języku, w którym zostały wpisane.';

  @override
  String translation_translateTo(String language) {
    return 'Tłumacz na $language';
  }

  @override
  String get translation_translationOptions => 'Opcje tłumaczenia';

  @override
  String get translation_systemLanguage => 'Język systemu';

  @override
  String get background_serviceTitle => 'MeshCore działa';

  @override
  String get background_serviceText => 'Utrzymywanie połączenia z węzłem';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Usunięto $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Nie udało się usunąć: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Nie udało się zaktualizować kanału: $error';
  }

  @override
  String get channels_mcmpCompression => 'Kompresja MCMP';

  @override
  String get channels_mcmpCompressionDescription =>
      'Używanie modelu mesh-compressor';

  @override
  String get channels_copyPath => 'Kopiuj trasę wiadomości';

  @override
  String get channels_copyPathExtended =>
      'Kopiuj trasę wiadomości (rozszerzona)';

  @override
  String get channels_copiedPath => 'Trasa wiadomości skopiowana';

  @override
  String get channels_copyPathFailed =>
      'Nie udało się skopiować trasy wiadomości';

  @override
  String get settings_copyMsgPathTitle =>
      'Konfiguracja kopiowania trasy wiadomości';

  @override
  String get settings_copyMsgPathDscr =>
      'Edytuj szablon składania informacji o trasie wiadomości z kanału';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Edycja szablonu';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Użyj szablonów podstawień:\n%hopInd% - kolejność przeskoku\n%hopKey% - klucz przeskoku\n%hopName% - nazwa przeskoku\n%collisionMarker% - znacznik kolizji repeaterów\n%div% - separator (pomijany przy ostatnim przeskoku)\n%hops% - liczba przeskoków\n\\n - łamanie wiersza';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Wiadomość końcowa';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Dostępne szablony:\n%senderName% - nazwa nadawcy\n%path% - złożona trasa\n%hops% - liczba przeskoków\n\\n - łamanie wiersza';

  @override
  String get settings_channelsSendAsBinary =>
      'Wysyłaj rozszerzone formaty binarnie (kanały)';

  @override
  String get settings_dmSendAsBinary =>
      'Wysyłaj rozszerzone formaty binarnie (wiadomości prywatne)';

  @override
  String get contact_typeChat => 'Czat';

  @override
  String get contact_typeRepeater => 'Przekaźnik';

  @override
  String get contact_typeRoom => 'Pokój';

  @override
  String get contact_typeSensor => 'Czujnik';

  @override
  String get contact_typeUnknown => 'Nieznany';

  @override
  String get map_zoomIn => 'Przybliż';

  @override
  String get map_zoomOut => 'Oddal';

  @override
  String get map_centerMap => 'Wyśrodkuj mapę';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth wymaga przeglądarki Chromium.';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS potwierdzone';

  @override
  String get pathTrace_legendInferred => 'Wywnioskowana pozycja';

  @override
  String get pathMap_viewSingle => 'Pojedyncza';

  @override
  String get pathMap_viewCombined => 'Połączone';

  @override
  String get pathMap_play => 'Odtwórz';

  @override
  String get pathMap_pause => 'Wstrzymaj';

  @override
  String get pathMap_replay => 'Odtwórz ponownie';

  @override
  String get pathMap_stepBack => 'Poprzedni skok';

  @override
  String get pathMap_stepForward => 'Następny skok';

  @override
  String get pathMap_animationOn => 'Pokaż animację pakietu';

  @override
  String get pathMap_animationOff => 'Ukryj animację pakietu';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Skok $current z $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Obserwowane trasy: $count';
  }

  @override
  String get pathMap_primary => 'Główna';

  @override
  String pathMap_alternate(int index) {
    return 'Alt. $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skoku',
      many: '$count skoków',
      few: '$count skoki',
      one: '1 skok',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Wspólny segment';

  @override
  String get pathMap_legendEstimated => 'Szacunkowy segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Wykorzystywane przez $count ścieżek';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count skoku nie ma lokalizacji — pokazana ścieżka jest niekompletna',
      many:
          '$count skoków nie ma lokalizacji — pokazana ścieżka jest niekompletna',
      few:
          '$count skoki nie mają lokalizacji — pokazana ścieżka jest niekompletna',
      one: '1 skok nie ma lokalizacji — pokazana ścieżka jest niekompletna',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Pokaż wszystkie';

  @override
  String get pathMap_hidePath => 'Ukryj ścieżkę';

  @override
  String get pathMap_showPath => 'Wyświetl trasę';

  @override
  String get pathMap_collapsePanel => 'Zwiń panel';

  @override
  String get pathMap_expandPanel => 'Rozwiń panel';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Brak lokalizacji';

  @override
  String get pathMap_followPacket => 'Śledź pakiet';

  @override
  String get pathMap_unfollowPacket => 'Przestań śledzić pakiet';

  @override
  String get chat_canvas => 'Płótno MCOimg';

  @override
  String get chat_canvasV4Title => 'Płótno wektorowe MCOimg v4';

  @override
  String get chat_canvasV4SetupTitle => 'Nowe płótno wektorowe';

  @override
  String get chat_canvasV4Grid => 'Siatka współrzędnych';

  @override
  String get chat_canvasV4GridDescription =>
      'Mniejsza siatka zmniejsza payload, większa zwiększa dokładność rozmieszczania figur.';

  @override
  String get chat_canvasV4Background => 'Tło';

  @override
  String get chat_canvasV4Transparent => 'Przezroczyste';

  @override
  String get chat_canvasV4Fill => 'Wypełnienie';

  @override
  String get chat_canvasV4Stroke => 'Kontur';

  @override
  String get chat_canvasV4StrokeWidth => 'Grubość konturu';

  @override
  String get chat_canvasV4Closed => 'Zamknij figurę';

  @override
  String get chat_canvasV4HideFigure => 'Ukryj figurę';

  @override
  String get chat_canvasV4ShowFigure => 'Pokaż figurę';

  @override
  String get chat_canvasV4MoveUp => 'Przesuń w górę';

  @override
  String get chat_canvasV4MoveDown => 'Przesuń w dół';

  @override
  String get chat_canvasV4Objects => 'Figury';

  @override
  String get chat_canvasV4NoObjects => 'Na płótnie nie ma jeszcze figur';

  @override
  String get chat_canvasV4Calculate => 'Oblicz obraz końcowy';

  @override
  String get chat_canvasV4Redo => 'Ponów';

  @override
  String get chat_canvasV4CanvasSettings => 'Ustawienia płótna';

  @override
  String get chat_canvasV4InvalidSize => 'Od 1 do 256';

  @override
  String get chat_canvasV4LoadReference => 'Wczytaj obraz referencyjny';

  @override
  String get chat_canvasV4HideReference => 'Ukryj obraz referencyjny';

  @override
  String get chat_canvasV4ShowReference => 'Pokaż obraz referencyjny';

  @override
  String get chat_canvasV4RemoveReference => 'Usuń obraz referencyjny';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'Obraz referencyjny nie wchodzi w payload';

  @override
  String get chat_canvasV4PaletteFull => 'Dokument używa już 64 kolorów';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes bajtów';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'Payload przekracza dostępny rozmiar o $bytes bajtów';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Zastosuj styl';

  @override
  String get chat_canvasV4WaveHint => 'Wskaż początek, koniec i głębokość fali';

  @override
  String get chat_canvasV4ToolSelect => 'Zaznacz i przesuń';

  @override
  String get chat_canvasV4ToolDot => 'Punkt';

  @override
  String get chat_canvasV4ToolPencil => 'Ołówek';

  @override
  String get chat_canvasV4ToolLine => 'Linia';

  @override
  String get chat_canvasV4ToolPolyline => 'Łamana';

  @override
  String get chat_canvasV4PolylineHint =>
      'Stawiaj wierzchołki konturu. Dotknij pierwszego wierzchołka lub wybierz sposób zakończenia.';

  @override
  String get chat_canvasV4FinishOpen => 'Zakończ otwartą';

  @override
  String get chat_canvasV4FinishClosed => 'Zamknij';

  @override
  String get chat_canvasV4ToolRect => 'Prostokąt';

  @override
  String get chat_canvasV4ToolEllipse => 'Elipsa';

  @override
  String get chat_canvasV4ToolCircle => 'Koło';

  @override
  String get chat_canvasV4ToolWave => 'Fala';

  @override
  String get chat_canvasCrop => 'Przytnij/rozszerz';

  @override
  String get chat_canvasResize => 'Ściśnij/rozciągnij';

  @override
  String get chat_canvasUnlockSize => 'Odblokuj rozmiar płótna';

  @override
  String get chat_canvasFormatVer => 'Wersja kodeka';

  @override
  String get chat_canvasPalette => 'Paleta';

  @override
  String get chat_canvasPaletteShow => 'Pokaż paletę';

  @override
  String get chat_canvasPaletteMode => 'Profil palety';

  @override
  String get chat_canvasPaletteDynamic => 'Dynamiczna';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Zestaw bazowy palety dynamicznej';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Faktycznie używane kolory';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Uwaga! Używaj palety dynamicznej z rozwagą! Jest przeznaczona przede wszystkim do obrazów z gradientami, aby zbudować mniejszą paletę i użyć kolorów, które nie należą do tej samej palety bazowej. Dla orientacji: mniejsza paleta bazowa obniża koszt zakodowania informacji o użytych odcieniach, a mniejsza łączna liczba kolorów obniża koszt każdego piksela płótna.';

  @override
  String get chat_canvasPaletteAlpha => 'Kolor przezroczystości';

  @override
  String get chat_canvasChangeSize => 'Zmień rozmiar płótna';

  @override
  String get chat_canvasTrim => 'Przytnij puste miejsce';

  @override
  String get chat_canvasWidth => 'Szerokość';

  @override
  String get chat_canvasHeight => 'Wysokość';

  @override
  String get chat_canvasGridShow => 'Pokaż siatkę';

  @override
  String get chat_canvasRulerShow => 'Pokaż linijkę';

  @override
  String get chat_canvasGridColor => 'Kolor siatki';

  @override
  String get chat_canvasSave => 'Zapisz do pliku';

  @override
  String get chat_canvasLoad => 'Wczytaj z pliku';

  @override
  String get chat_formatBold => 'Pogrubienie';

  @override
  String get chat_formatItalic => 'Kursywa';

  @override
  String get chat_formatUnderline => 'Podkreślenie';

  @override
  String get chat_formatStrikethrough => 'Przekreślenie';

  @override
  String get chat_formatMono => 'Czcionka stała';

  @override
  String get chat_formatColor => 'Kolor tekstu';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Nie udało się wysłać — payload przekroczony o $count bajtów. Zmniejsz liczbę szczegółów lub rozmiar płótna.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Bieżący payload: $payload';
  }

  @override
  String get chat_canvasActive => 'Pokaż płótno';

  @override
  String get chat_canvasShowLockBtn => 'Pokaż przycisk blokady płótna';

  @override
  String get chat_canvasSendToEdit => 'Wyślij na płótno';

  @override
  String get chat_canvasSendToGallery => 'Zapisz w galerii';

  @override
  String get chat_canvasGalleryShowPNG => 'Pokaż oryginał (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Pokaż jako Bin';

  @override
  String get chat_canvasGalleryRemove => 'Usuń';

  @override
  String get chat_canvasGalleryRemoveConfirm => 'Usunąć obraz z galerii?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'Wersja MCOimg: $received, bieżący kodek obsługuje do $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Zapisz do pliku binarnego';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Nie udało się wysłać — payload przekroczony o $count bajtów. Popraw obraz i spróbuj ponownie.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Poziom kompresji';

  @override
  String get chat_canvasCompressionLevelNormal => 'Zwykły';

  @override
  String get chat_canvasCompressionLevelHigh => 'Wysoki';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Ekstremalny';

  @override
  String get chat_showHops => 'Pokaż przeskoki';

  @override
  String get settings_modSettings => 'Ustawienia modyfikacji';

  @override
  String get settings_modSettingsSubtitle =>
      'Ta sekcja zawiera opcje, których nie ma w oryginalnym meshcore_open';

  @override
  String get settings_modSettingsGeneral => 'Ogólne';

  @override
  String get settings_modSettingsVisual => 'Wygląd';

  @override
  String get settings_modSettingsMessaging => 'Wiadomości';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Wersja';

  @override
  String get settings_mcmp_useSign => 'Podpisywanie wiadomości';

  @override
  String get settings_mcmp_signed => 'Z weryfikacją podpisu';

  @override
  String get settings_mcmp_noSign => 'Bez podpisu';

  @override
  String get settings_mcmp_senderNameCollision =>
      'Nazwa nadawcy nie jest unikalna!';

  @override
  String get chat_mcmpSignatureValid => 'Podpis jest prawidłowy';

  @override
  String get chat_mcmpSignatureInvalid => 'Nieprawidłowy podpis!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'Nie można zweryfikować podpisu — nadawcy nie ma w kontaktach';

  @override
  String get chat_mcmpSignatureTransport =>
      'Potwierdzone szyfrowaniem transportu';

  @override
  String get chat_mcmpManualRecheckSign => 'Sprawdź podpis ponownie';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Weryfikacja podpisu';

  @override
  String get chat_mcmpSigningFailed => 'Nie udało się podpisać wiadomości';

  @override
  String get chat_mcmpAnswerTo => 'Odpowiedź MCMPv3 na';

  @override
  String get chat_mcmpSignedTimestamp => 'Timestamp MCMP';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'Timestamp MCMP różni się od timestampu pakietu o $time sekund';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'Podpisany timestamp MCMP znacznie różni się od czasu odbioru, o $time sekund';
  }

  @override
  String get chat_timestampPacket => 'Timestamp pakietu';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: pokazuj plakietkę wersji formatu';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: pokazuj plakietkę algorytmu kodowania';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: pokazuj rozmiar obrazu (bajty)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: pokazuj rozdzielczość';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Pokazuj oryginały obrazów zamiast wersji LoRa';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Skaluj oryginały na czatach';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Ograniczenie rozmiaru zamienników lottie';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Skaluj jako Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Wyostrzaj oryginały na czatach';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Uwaga! Wyłącza animację GIF-ów!';

  @override
  String get settings_modSettingsHideChInd => 'Ukryj indeks kanału';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Pokazuj nazwę nadawcy w podglądzie kanału';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Ukryj statystyki radiowe w nagłówku';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'Wskaźnik SNR: reaguj na wszystkie odpowiedzi repeaterów, nie tylko na advert';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Pokazuj cytaty w wiadomościach przychodzących jako wzmianki';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Uproszczony styl wzmianek w wiadomościach';

  @override
  String get settings_modSettingsSharedMsgHistory =>
      'Wspólna historia wiadomości';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Łączenie historii wiadomości otrzymanej z różnych urządzeń; historia końcowa jest przechowywana wyłącznie w aplikacji';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Wyłączona';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Tylko kanały';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Tylko kontakty';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Wszystkie czaty';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Pokazuj stopień kompresji';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Uwzględniaj też nazwę węzła';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Ukryj panel powiększenia na mapie';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Pokazuj region wiadomości';

  @override
  String channels_messageRegion(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'nieznany';

  @override
  String get channels_messageRegionNotMatchesWithKnown => 'brak dopasowania';

  @override
  String get channels_messageRegionEmpty => 'nieustawiony';

  @override
  String get settings_defaultRegionScope => 'Domyślny region węzła';

  @override
  String get settings_defaultRegionScopeChanged => 'Domyślny region zmieniony';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'Nie udało się zmienić regionu';

  @override
  String get settings_defaultRegionScopeEmpty => 'Nieustawiony';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Poczekaj na zakończenie synchronizacji';

  @override
  String get common_reset => 'Resetuj';

  @override
  String get connection_autoconnect => 'Automatyczne łączenie';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'Nie słychać retransmisji od $time s.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Oznaczaj wiadomości jako niewysłane, jeśli w ciągu tylu sekund nie słychać retransmisji:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Uwaga! Z powodu mechanizmu w firmwarze węzła wiadomości kanałowe większe niż ~133 bajty fizycznie nie mogą otrzymać potwierdzeń i zawsze będą oznaczane jako nieudane! Używaj tej opcji razem z ograniczeniem payloadu w ustawieniach aplikacji!';

  @override
  String get settings_selfTelemetryShow => 'Podgląd czujników';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Sortowanie kanałów według nieprzeczytanych wiadomości';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'Utrzymuj połączenie TCP w tle';

  @override
  String get settings_modSettingsDPIchange => 'Regulacja DPI';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Zastosuj do ikon';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Monochromatyczne nazwy nadawców';

  @override
  String get chat_MCOimgOpenGallery => 'Otwórz galerię MCOimg';

  @override
  String get chat_additionalActions => 'Menu akcji';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Ogólne';

  @override
  String get mcogallery_addPack => 'Dodaj pakiet';

  @override
  String get mcogallery_removePack => 'Usuń pakiet';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Potwierdź usunięcie pakietu «$name»';
  }

  @override
  String get mcogallery_addGroup => 'Dodaj grupę';

  @override
  String get mcogallery_removeGroup => 'Usuń grupę';

  @override
  String get mcogallery_showLora => 'Pokaż wariant LoRa';

  @override
  String get mcogallery_showPacked => 'Pokaż wariant ulepszony';

  @override
  String get chat_sendSelfContact => 'Wyślij swój kontakt';

  @override
  String get chat_sendContact => 'Udostępnij kontakt';

  @override
  String get chat_addContact => 'Dodaj kontakt';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact => 'Kontakt już istnieje, zastąpić?';

  @override
  String get contacts_addContactByPubkey => 'Dodaj kontakt według klucza';

  @override
  String get contacts_addContactByPubkey_contactType => 'Typ kontaktu';

  @override
  String get chat_contactIsYou => 'To Twój własny kontakt';

  @override
  String chat_contactType(String contacttype) {
    return 'Typ kontaktu: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Węzeł';

  @override
  String get chat_contactTypeRepeater => 'Przekaźnik';

  @override
  String get chat_contactTypeRoom => 'Serwer pokoju';

  @override
  String get chat_contactTypeSensor => 'Czujnik';

  @override
  String get chat_myLocation => 'Wyślij moją lokalizację';

  @override
  String get chat_locationFromMap => 'Wyślij współrzędne z mapy';

  @override
  String get settings_modSettingsRoomServer => 'Serwery pokoi i kontakty';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Pokazuj serwery z historią na tym samym ekranie co kanały';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Pokazuj kontakty z historią na tym samym ekranie co kanały';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Zachowaj dotychczasowe działanie przeciągania: zmiana kolejności kanałów zmienia ich kolejność na węźle, a kontaktów ani serwerów nie można sortować';

  @override
  String get settings_modSettingsMapAndLocation => 'Mapa i lokalizacja';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Zawsze pytaj o lokalizację przy otwieraniu mapy';

  @override
  String get settings_modSettingsExactQuote =>
      'Używaj dokładnego cytowania w zwykłych wiadomościach';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Limit bajtów na zbudowanie cytatu';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'Domyślny limit to 30. Poza limitem do cytatu dodawane jest jeszcze 5 bajtów formatujących cytat dla klientów, które nie obsługują tej funkcji';

  @override
  String get settings_appSettingsCustomChemistry => 'Własna';

  @override
  String get map_clearDiscoveredContactsCache =>
      'Wyczyść lokalną pamięć podręczną węzłów';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Czy na pewno chcesz wyczyścić pamięć podręczną wykrytych kontaktów? Nie wpłynie to na kontakty na samym węźle.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Aktywność repeaterów';

  @override
  String get app_connectionLostReconnect =>
      'Utracono połączenie z węzłem, trwa ponowne łączenie...';

  @override
  String get app_connectionLostReconnected => 'Połączenie z węzłem przywrócone';

  @override
  String get app_connectionLostBreaked =>
      'Połączenie z węzłem zostało przerwane';

  @override
  String get contacts_batchOperations => 'Operacje zbiorcze';

  @override
  String get contacts_batchOperations_notSelected =>
      'Nie wybrano żadnych kontaktów do przetworzenia!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Usunąć wybrane kontakty z pamięci węzła?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'Wybrane kontakty zostały usunięte';

  @override
  String get contacts_batchOperations_removeFail =>
      'Nie udało się usunąć kontaktów — sprawdź ich listę ponownie';

  @override
  String get contacts_batchOperations_commonSuccess =>
      'Operacja zakończona powodzeniem';

  @override
  String get contacts_batchOperations_commonFail =>
      'Nie udało się zakończyć operacji';

  @override
  String get contacts_batchOperations_selectFiltered =>
      'Wybierz przefiltrowane';

  @override
  String get chat_searchMessages => 'Wyszukiwanie wiadomości';

  @override
  String get chat_searchMessages_placeholder =>
      'Od 3 znaków, bez rozróżniania wielkości liter';

  @override
  String get chat_searchMessages_results => 'Wyniki wyszukiwania';

  @override
  String chat_searchMessages_results_found(int count) {
    return 'Znaleziono $count wiadomości';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Kanał $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Pokój $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Rozmowa z $name';
  }

  @override
  String get app_offline => 'Offline';

  @override
  String get app_offline_unableToMessage =>
      'W trybie offline nie możesz wysyłać wiadomości ani wykonywać innych działań';

  @override
  String get app_offline_sharedMode => 'Połączona historia';

  @override
  String get settings_infoHardware => 'Sprzęt';

  @override
  String get appSettings_batteryLipoHv => 'Bateria LiPo HV (3,0-4,35 V)';

  @override
  String get chat_sendImage => 'Wyślij obraz';

  @override
  String get chat_imagePickFailed => 'Nie udało się otworzyć tego obrazu';

  @override
  String get imageMessages_enableTitle => 'Włącz wiadomości ze zdjęciami';

  @override
  String get imageMessages_enableSubtitle =>
      'Przesyłaj obrazy przez sieć mesh. Wymaga jednorazowego pobrania modelu obrazu.';

  @override
  String get imageMessages_modelSectionTitle => 'Model obrazowy';

  @override
  String get imageMessages_downloadModel => 'Pobierz';

  @override
  String get imageMessages_cancelDownload => 'Anuluj';

  @override
  String get imageMessages_removeModel => 'Usuń model';

  @override
  String get imageMessages_modelReady => 'Gotowy';

  @override
  String get imageMessages_modelNotPublished =>
      'Jeszcze nieopublikowany — ta kompilacja nie może go pobrać.';

  @override
  String get imageMessages_downloadFailed =>
      'Model obrazowy nie mógł zostać pobrany.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Przetwarzaj obrazy automatycznie';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Odtwarzaj każdy obraz zaraz po jego nadejściu. Za każdym razem zużywa około 2 GB pamięci przez sekundę; pozostaw wyłączone, aby zamiast tego odtwarzać obraz dotknięciem.';

  @override
  String get imageSend_title => 'Wyślij obraz';

  @override
  String get imageSend_cropNote =>
      'Zmniejszone do 512 × 512 · proporcje nie zostały zachowane';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Skompresowano do około $bytes bajtów. Model odbiorcy odtworzy obraz, więc szczegóły będą się różnić.';
  }

  @override
  String get imageSend_viewOriginal => 'Oryginał';

  @override
  String get imageSend_viewReconstruction => 'Co widzą odbiorcy';

  @override
  String get imageSend_reconstructionUnavailable =>
      'To urządzenie nie może wyświetlić podglądu rekonstrukcji.';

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
      'Model obrazowy nie jest jeszcze pobrany. Pobierz go w Ustawieniach, aby wysyłać obrazy.';

  @override
  String get imageSend_originalSize => 'Oryginalny';

  @override
  String get imageSend_onAirSize => 'W eterze';

  @override
  String get imageSend_quality => 'Jakość';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Wysoka';

  @override
  String get imageSend_packetsLabel => 'Pakiety';

  @override
  String get imageSend_airtimeLabel => 'Czas w eterze';

  @override
  String get imageSend_sizeLabel => 'Ładunek danych';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pakietów',
      many: 'pakietów',
      few: 'pakiety',
      one: 'pakiet',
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
  String get imageSend_radioUnknownTitle => 'Ustawienia radia nieznane';

  @override
  String get imageSend_radioUnknownBody =>
      'Połącz urządzenie, aby można było obliczyć czas trwania transmisji.';

  @override
  String get imageSend_longSendTitle => 'Długa transmisja';

  @override
  String imageSend_longSendBody(String duration) {
    return 'To zajmie kanał na około $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Routing flood: każdy przekaźnik w zasięgu retransmituje każdy pakiet, przez co kanał pozostaje zajęty dłużej niż ten czas.';

  @override
  String get imageSend_parityTitle => 'Pakiet odzysku';

  @override
  String get imageSend_paritySubtitle =>
      'Jeden dodatkowy pakiet. Wiadomości grupowe nie są potwierdzane, więc pozwala to odbiorcy odtworzyć obraz, jeśli zginie jeden pakiet.';

  @override
  String get imageSend_send => 'Wyślij';

  @override
  String get imageSend_cancel => 'Anuluj';

  @override
  String get imageSend_encodeFailed => 'Ten obraz nie mógł zostać zakodowany.';

  @override
  String get imageSend_codecDownloading =>
      'Model obrazowy jest nadal pobierany.';

  @override
  String get imageSend_codecUnavailable =>
      'Wysyłanie obrazu nie jest dostępne na tym urządzeniu.';

  @override
  String get imageSend_codecDisabled =>
      'Wiadomości ze zdjęciami są wyłączone w ustawieniach.';

  @override
  String get imageSend_deviceUnsupported =>
      'To radio nie może wysyłać pakietów obrazu. Podłącz urządzenie z oprogramowaniem Companion w wersji 1.15.0 lub nowszej.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Obrazy są przesyłane jako dane grupowe, więc można je wysłać tylko do kanału — nie w wiadomości prywatnej.';

  @override
  String get imageSend_tooLarge =>
      'Obraz po zakodowaniu zajmuje więcej pakietów, niż pozwala format sieci mesh.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pakietów',
      many: 'pakietów',
      few: 'pakiety',
      one: 'pakiet',
    );
    return 'Obraz wysłany jako $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Obraz nie mógł zostać wysłany: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Wysyłanie obrazu — pakiet $sent z $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Węzeł $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return 'Otrzymano: $received z $total pakietów';
  }

  @override
  String get receivedImage_queued => 'Oczekiwanie na dekodowanie';

  @override
  String get receivedImage_tapToDecode => 'Stuknij, aby zdekodować';

  @override
  String get receivedImage_decoding => 'Odtwarzanie… około 1 sekundy';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Obraz niepełny — $received z $total pakietów dotarło';
  }

  @override
  String get receivedImage_corrupt => 'Obraz nie może zostać zrekonstruowany';

  @override
  String get receivedImage_decoderMissing =>
      'Otrzymano obraz — dekodowanie obrazów jest wyłączone';

  @override
  String get receivedImage_evicted => 'Obraz nie jest już przechowywany';

  @override
  String get receivedImage_retry => 'Spróbuj ponownie';

  @override
  String get receivedImage_decodeAgain => 'Zdekoduj ponownie';

  @override
  String get receivedImage_openSettings => 'Ustaw';

  @override
  String get receivedImage_tapToProcess => 'Kliknij, aby przetworzyć';

  @override
  String get receivedImage_save => 'Zapisz obraz';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Odtworzony przez AI z $bytes bajtów; drobne szczegóły są generowane, a nie przesyłane.';
  }

  @override
  String get receivedImage_packetInfo => 'Informacje o pakiecie';

  @override
  String get receivedImage_parityRecovered =>
      'Jeden pakiet został odtworzony z pakietu odzysku.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Odtworzono w $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Nie udało się zapisać obrazu';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'pakietów',
      many: 'pakietów',
      few: 'pakiety',
      one: 'pakiet',
    );
    return '$bytes bajtów · $packets $_temp0';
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
  String get map_copyCoordsFromMap => 'Kopiuj współrzędne';

  @override
  String get map_coordsCopied => 'Skopiowano współrzędne';

  @override
  String get appSettings_yandexApiKey => 'Klucz Yandex Tiles API';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Nie ustawiono — wyświetlany jest OpenStreetMap';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Wprowadź własny klucz z panelu dewelopera Yandex. Darmowy plan Tiles API pozwala na maksymalnie 30 żądań na sekundę. Dane mapy © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Sekret podpisu Yandex';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Nie ustawiono — żądania są wysyłane bez podpisu';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Opcjonalne. Wklej sekret podpisu powiązany z Twoim kluczem w konsoli Yandex. W opcjonalnym trybie podpisu działają również żądania bez podpisu.';

  @override
  String get appSettings_yandexTileScale => 'Rozdzielczość kafelków Yandex';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Obecnie: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Wyższe wartości pobierają ten sam kafelek w większym rozmiarze pikseli — ostrzej na gęstych ekranach, ale więcej transferu i miejsca w pamięci podręcznej.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Kafelki mapy: Yandex Maps. Warunki korzystania: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Pokaż znaczniki z...';

  @override
  String get map_markerStyleTitle => 'Styl znacznika';

  @override
  String get map_markerStyleColor => 'Kolor wypełnienia';

  @override
  String get map_markerStyleIcon => 'Ikona';

  @override
  String get map_removeMarkerForEveryone => 'Usuń dla wszystkich';

  @override
  String get chat_poiRemoved => 'Usunięto POI';

  @override
  String get chat_blockSender => 'Zablokuj nadawcę';

  @override
  String get chat_unblockSender => 'Odblokuj nadawcę';

  @override
  String get chat_senderBlocked => 'nadawca zablokowany';

  @override
  String get chat_blockedSenders => 'Zablokowani nadawcy';

  @override
  String get chat_blockedSendersEmpty => 'Brak zablokowanych nadawców';

  @override
  String get chat_blockedSendersAllChannels => 'Wszystkie kanały';

  @override
  String get chat_blockSenderName => 'Nazwa nadawcy';

  @override
  String get chat_hideBlockedSenderMessages => 'Ukryj wiersze wiadomości';

  @override
  String get chat_showBlockedSenderMessages => 'Pokaż wiersze wiadomości';

  @override
  String get imageSend_previewShowAsReceived => 'Pokaż jak u odbiorców';

  @override
  String get imageSend_previewShowOriginal => 'Pokaż oryginał';

  @override
  String get imageSend_previewAsReceived => 'Tak obraz zobaczą odbiorcy';

  @override
  String get imageSend_previewDecodeFailed =>
      'Nie udało się zdekodować podglądu';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Pokaż SNR/RSSI ostatniego przeskoku w kanałach';

  @override
  String get repeater_cliClearNeighbors => 'Wyczyść listę sąsiadów';

  @override
  String get settings_backgroundPermissions =>
      'Ponownie poproś o uprawnienia do pracy w tle';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Sprawdź wyjątek od optymalizacji baterii i poproś o niego ponownie';

  @override
  String get settings_backgroundPermissionsGranted =>
      'Uprawnienie zostało już przyznane';

  @override
  String get chat_selectSendAction => 'Wybierz czynność wysyłania';

  @override
  String get chat_sendImageLora => 'Wyślij obraz przez MeshCore';

  @override
  String get reaction_report => 'Reakcje emoji';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'Historia wiadomości została przeniesiona częściowo';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Podczas przenoszenia nie udało się odtworzyć rozmów: $histories oraz pojedynczych wiadomości: $messages. Pozostała historia została zachowana.';
  }

  @override
  String get messageHistoryMigrationManage => 'Zarządzaj magazynem';

  @override
  String get settings_modSettingsMessageStorage => 'Magazyn wiadomości';

  @override
  String get messageHistoryDatabaseTitle => 'Zarządzanie bazą danych';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Statystyki, odzyskiwanie i konserwacja historii wiadomości';

  @override
  String get messageHistoryDatabaseOverview => 'Stan bazy danych';

  @override
  String get messageHistoryDatabasePath => 'Ścieżka do bazy danych';

  @override
  String get messageHistoryDatabaseFileSize => 'Rozmiar pliku';

  @override
  String get messageHistoryDatabaseDirectCount => 'Wiadomości prywatne';

  @override
  String get messageHistoryDatabaseChannelCount => 'Wiadomości z kanałów';

  @override
  String get messageHistoryDatabaseReclaimable => 'Do odzyskania';

  @override
  String get messageHistoryDatabaseQuarantine => 'Kwarantanna migracji';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Odrzucone wpisy: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => 'Brak odrzuconych wpisów';

  @override
  String get messageHistoryDatabaseRetry => 'Ponów odzyskiwanie';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Ponownie sprawdzić kwarantannę aktualnym parserem i przywrócić naprawione wiadomości do historii.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Odzyskano: $restored, pozostało: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Eksportuj diagnostykę';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Utworzyć raport bez treści wiadomości i kluczy kontaktów.';

  @override
  String get messageHistoryDatabaseRecovery => 'Eksportuj dane do odzyskania';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Utworzyć plik zawierający wyłącznie odrzucone wpisy. Może zawierać prywatne rozmowy.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Eksport danych poufnych';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'Plik odzyskiwania zawiera oryginalną treść odrzuconych wiadomości oraz identyfikatory rozmów. Sprawdź go, zanim komukolwiek go przekażesz.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Usunąć kwarantannę po eksporcie?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'Plik odzyskiwania został zapisany. Usunąć z bazy wyeksportowane odrzucone dane?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Usuń kwarantannę';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Usunąć odrzucone dane bez możliwości ich odzyskania.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Usunąć odrzucone dane?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'Po usunięciu wiadomości z kwarantanny nie będzie już można odzyskać ani wyeksportować.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Konserwacja';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Zwolnij nieużywane miejsce';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Stopniowo zwracać systemowi operacyjnemu nieużywane strony SQLite.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Ta baza wymaga najpierw pełnego VACUUM.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (pełna przebudowa bazy)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Całkowicie przebudować plik bazy danych. Operacja może potrwać i wymagać dodatkowego wolnego miejsca.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Całkowicie przebudować bazę danych?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Nie zamykaj aplikacji do zakończenia operacji. SQLite może potrzebować dodatkowego miejsca wielkości obecnej bazy danych.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Kopiuj ścieżkę';

  @override
  String get messageHistoryDatabasePathCopied => 'Skopiowano ścieżkę';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Zapisano plik: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'Plik przekazany do systemowego menu udostępniania';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Usunięte wpisy: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Operacja zakończona';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Operacja nie powiodła się: $error';
  }

  @override
  String get settings_supportDevelopment => 'Wesprzyj rozwój';

  @override
  String get donate_intro =>
      'Dziękujemy za odwiedziny!\nJeśli podoba Ci się ta modyfikacja, możesz wesprzeć jej rozwój darowizną.';

  @override
  String get donate_tipLinkLabel => 'Link do napiwków:';

  @override
  String get donate_upstreamAuthor =>
      'Autor oryginalnego meshcore_open — zjs81 — przyjmuje darowizny tutaj:';

  @override
  String get chat_canvasV4ToolText => 'Tekst';

  @override
  String get chat_canvasV4TextAlignLeft => 'Do lewej';

  @override
  String get chat_canvasV4TextAlignCenter => 'Do środka';

  @override
  String get chat_canvasV4TextAlignRight => 'Do prawej';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Szerokość obszaru: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Rozmiar czcionki: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Wysyłać zwykłą wiadomość, jeśli jest mniejsza';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Odzyskuj powtórzenia długich pakietów';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Rozpoznawaj kopię naszej wiadomości kanałowej z dziennika RX, uciętą przez limit ramki BLE';

  @override
  String get chat_canvasV4TextSize => 'Rozmiar tekstu';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Odebrano pakiet nieznanego podtypu ($namespace, podtyp $subtype wersja $version); być może trzeba zaktualizować aplikację';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Odebrano pakiet w formacie, którego ta aplikacja nie potrafi odczytać ($namespace); być może trzeba zaktualizować aplikację';
  }

  @override
  String get chat_showWithoutMarkdown => 'Pokaż bez Markdown';

  @override
  String get chat_showWithMarkdown => 'Pokaż z Markdown';

  @override
  String get channels_scanQrInstructions => 'Skieruj kamerę na kod QR kanału';

  @override
  String get channels_invalidQrCode => 'To nie jest kod QR kanału';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Kanał \"$name\" jest już dodany';
  }

  @override
  String get channels_shareQrHint => 'Zeskanuj kod QR, aby dodać kanał.';

  @override
  String get channels_shareSecretKey => 'Tajny klucz';

  @override
  String get channels_shareRegionScope => 'Region kanału';

  @override
  String get channels_shareKeyCopied => 'Skopiowano tajny klucz';

  @override
  String get channels_shareLinkCopied => 'Skopiowano link';

  @override
  String get channels_shareQrTapToCopy =>
      'Dotknij kodu QR, aby skopiować go jako obraz.';

  @override
  String get channels_shareQrTapToShare =>
      'Dotknij kodu QR, aby zapisać go lub udostępnić jako obraz.';

  @override
  String get channels_shareQrImageCopied => 'Skopiowano kod QR jako obraz';

  @override
  String get channels_shareQrImageFailed =>
      'Nie udało się przygotować obrazu z kodem QR';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Kanał $name już istnieje. Zaktualizować jego właściwości?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Odbieraj wiadomości prywatne, nie czekając na przejście całej trasy';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Uwaga! Klucz prywatny węzła zostanie wyeksportowany do pamięci aplikacji, aby pakiet odszyfrowywała sama aplikacja, a nie węzeł.';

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
      'Włączyć przyspieszony odbiór wiadomości prywatnych?\nW tym celu klucz prywatny węzła będzie pobierany do pamięci RAM aplikacji.';

  @override
  String get channelPath_incompletePaths => 'Niepełne ścieżki';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Niepełna ścieżka $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Kopiuj odwrotną trasę';

  @override
  String get channelPath_invertedPathCopied => 'Skopiowano odwrotną trasę';

  @override
  String get discoveredContacts_alreadyAdded => 'Węzeł jest już w kontaktach';

  @override
  String get chat_floodRegionNode => 'Region węzła';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Region węzła: $region';
  }

  @override
  String get chat_floodRegionNone => 'Bez regionu';

  @override
  String get chat_stopSending => 'zatrzymaj wysyłanie';

  @override
  String get urlImage_enable => 'Włącz obrazy z URL';

  @override
  String get urlImage_possible =>
      'Możliwy obraz z URL; włącz go w Ustawieniach.';

  @override
  String get settings_radioSettingsNotApplied =>
      'Radio nie zastosowało tych ustawień';

  @override
  String get settings_publicKeyCopied => 'Skopiowano klucz publiczny';

  @override
  String get channels_noFreeSlots => 'Wszystkie miejsca na kanały są zajęte';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid =>
      'Nieprawidłowa częstotliwość (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 do 30 dBm';

  @override
  String get repeater_recvErrors => 'Błędy Odbioru';

  @override
  String get room_postsStored => 'Posty';

  @override
  String get room_postsPushed => 'Wysłane Posty';

  @override
  String get repeater_cliRegionLoadActive =>
      'Tryb wczytywania regionów: wysyłaj po jednej nazwie regionu w linii, wcięte spacjami pod regionem nadrzędnym (dodaj F po nazwie, aby zezwolić na flood). Linie nie otrzymują odpowiedzi. Wyślij pustą linię, aby zakończyć, a następnie \"region save\", aby zachować wynik.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Linia regionu lub pusta, aby zakończyć';

  @override
  String get repeater_cliRegionLoadEnd => '(koniec wczytywania regionów)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definiuje łańcuch regionów w jednej komendzie: każda nazwa jest dodawana pod poprzednią; \"name,parent\" dodaje nazwę, a następnie kontynuuje pod podanym regionem nadrzędnym. Odpowiada listą regionów.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Ustawia maksymalną liczbę skoków przy przekazywaniu pakietów flood bez przypisanego regionu (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Ustawia maksymalną liczbę skoków przy przekazywaniu rozgłoszeń flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Pokazuje maksymalną liczbę skoków dla pakietów flood bez przypisanego regionu.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Pokazuje maksymalną liczbę skoków dla rozgłoszeń flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Przełącza wzmocnienie RX (LNA) modułu front-end LoRa. Płytki bez tej funkcji odpowiadają \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Przełącza wzmocnienie TX (PA) modułu front-end LoRa. Płytki bez tej funkcji odpowiadają \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Pokazuje, czy wzmocnienie RX modułu front-end LoRa jest włączone.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Pokazuje, czy wzmocnienie TX modułu front-end LoRa jest włączone.';

  @override
  String get repeater_bridgeNote =>
      'Dostępne tylko w firmware zbudowanym z mostkiem (RS232 lub ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Powyżej 158 bajtów: wysyłane maksymalnie $count razy';
  }

  @override
  String get contacts_notInNodeMemory => 'Nie dodano do pamięci węzła';

  @override
  String get contacts_addToNodeTitle => 'Dodać do pamięci węzła?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return 'Tylko aplikacja zna kontakt $contactName. Logowanie, zapytania, udostępnianie i wiadomości wymagają, aby kontakt był w pamięci węzła.';
  }

  @override
  String get contacts_addToNodeFailed => 'Nie udało się dodać do pamięci węzła';

  @override
  String get contacts_addToNodeFull => 'Pamięć węzła jest pełna';

  @override
  String get channels_shareCopyLink => 'Kopiuj link';

  @override
  String get dataFolder_inUseTitle => 'Folder danych jest już używany';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Ten folder danych jest używany przez inną uruchomioną kopię aplikacji:\n$path\n\nZamknij tamtą kopię i uruchom aplikację ponownie.';
  }

  @override
  String get dataFolder_unavailableTitle => 'Nie można użyć folderu danych';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'Aplikacja przechowuje dane w tym folderze, ale nie może go utworzyć ani w nim zapisywać:\n$path\n\nPrzenieś aplikację do folderu z prawem zapisu.';
  }

  @override
  String get dataFolder_missingPath =>
      'Parametr --data-dir nie wskazuje folderu. Zapisuje się go tak: --data-dir=<ścieżka>.';

  @override
  String get dataFolder_otherFolderHint =>
      'Przy uruchomieniu kopii aplikacji można wskazać jej własny folder danych: --data-dir=<ścieżka>. Ścieżka względna jest liczona od folderu aplikacji.';

  @override
  String dataFolder_details(String error) {
    return 'Szczegóły: $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Znaleziono dane wcześniejszej instalacji';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Wcześniej aplikacja przechowywała dane w folderach systemowych. Można je skopiować do tego folderu danych:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Skąd kopiować:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Rozmiar: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Rozmiar: obliczanie…';

  @override
  String get dataTransfer_offerCopiedBefore => 'Te dane były już kopiowane:';

  @override
  String get dataTransfer_offerNote =>
      'Oryginalne foldery pozostaną bez zmian. Przed kopiowaniem zamknij inne uruchomione kopie aplikacji.';

  @override
  String get dataTransfer_copy => 'Kopiuj';

  @override
  String get dataTransfer_startEmpty => 'Zacznij z pustymi danymi';

  @override
  String get dataTransfer_progressTitle => 'Kopiowanie danych';

  @override
  String dataTransfer_progress(String copied, String total) {
    return 'Skopiowano $copied z $total';
  }

  @override
  String get dataTransfer_progressNote =>
      'Zamknięcie okna przerwie kopiowanie; przy następnym uruchomieniu zostanie ono zaproponowane ponownie.';

  @override
  String get dataTransfer_failedTitle => 'Nie udało się skopiować danych';

  @override
  String get dataTransfer_failedBody =>
      'Oryginalne foldery nie zostały zmienione. Przy następnym uruchomieniu kopiowanie zostanie zaproponowane ponownie; najpierw zamknij inne kopie aplikacji.';

  @override
  String get dataCleanup_title => 'Usunąć stare dane?';

  @override
  String get dataCleanup_body =>
      'Przy jednym z wcześniejszych uruchomień dane zostały skopiowane do tego folderu danych. Oryginały nadal są w folderach systemowych i można je usunąć, jeśli tutaj wszystko jest na miejscu:';

  @override
  String get dataCleanup_note =>
      'Innym nowym kopiom aplikacji te dane nie będą już proponowane. Ze wspólnych folderów plików tymczasowych i dokumentów usuwane są tylko pliki skopiowane tutaj.';

  @override
  String get dataCleanup_keep => 'Zachowaj';

  @override
  String get dataCleanup_progress => 'Usuwanie starych danych…';

  @override
  String dataCleanup_partial(int count) {
    return 'Nie udało się opróżnić części starych folderów ($count): ich pliki może trzymać inna uruchomiona kopia aplikacji. Przy następnym uruchomieniu pytanie pojawi się ponownie.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Używaj także dla ostatniej wiadomości autora';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Wyłączone: odpowiedź na ostatnią wiadomość autora zawiera tylko wzmiankę. Włączone: poprawnie obsługiwany jest przypadek, gdy ostatnia wiadomość u Ciebie i u innych się różni i są to różne wiadomości.';

  @override
  String get channelPath_deliveryConfirmedPath =>
      'Dostarczenie potwierdzone ścieżką';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Dla tej wiadomości nie otrzymano jeszcze potwierdzenia dostarczenia lub nie udało się ustalić trasy.';

  @override
  String get channelPath_deliveredDirectly =>
      'Dostarczono bezpośrednio, bez przekaźników';

  @override
  String get channelPath_incompletePathsNote =>
      'Pakiety wiadomości prywatnych zawierają tylko pozostałe skoki, a nie pełną trasę: każdy kolejny przekaźnik usuwa siebie z pozostałej ścieżki.';

  @override
  String get discoveredContacts_previouslyHeard => 'wcześniej usłyszane węzły';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'Tryb w tle wymaga: $requirement. Naciśnij opcję ponownie, aby przejść do następnego uprawnienia.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'Tryb w tle jest wyłączony, brakuje jeszcze: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications =>
      'uprawnienie do powiadomień';

  @override
  String get map_wardriveRequirementLocationServices =>
      'włączona lokalizacja telefonu';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'dostęp do lokalizacji „Zawsze”';

  @override
  String get map_wardriveRequirementBattery =>
      'wyłączona optymalizacja baterii dla aplikacji';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'dozwolona aktywność w tle (bez ograniczeń w ustawieniach baterii)';

  @override
  String get settings_modSettingsSenderNameScale => 'Rozmiar nazw nadawców';

  @override
  String get reviewMode_dialogTitle => 'Włączyć tryb recenzji?';

  @override
  String get reviewMode_dialogBody =>
      'Tryb recenzji łączy się z symulowanym radiem z przykładowymi kontaktami, kanałami i wiadomościami. Prawdziwe radio nie jest potrzebne.';

  @override
  String get reviewMode_confirm => 'Włącz';

  @override
  String get reviewMode_cancel => 'Anuluj';

  @override
  String get reviewMode_banner => 'Tryb recenzji — dane symulowane';

  @override
  String get reviewMode_sendTest => 'Wyślij wiadomość testową';

  @override
  String get reviewMode_testSent => 'Wiadomość testowa wkrótce nadejdzie.';

  @override
  String get reviewMode_exit => 'Wyjdź';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Nie udało się uruchomić trybu recenzji: $error';
  }

  @override
  String get channels_waitForSync =>
      'Kanały są jeszcze wczytywane z radia. Spróbuj ponownie po zakończeniu synchronizacji.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Nazwa jest za długa (maks. $maxBytes bajtów).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: wpisz wartość';
  }

  @override
  String get losMapDetailTooltip => 'Szczegóły mapy';

  @override
  String get losUnitsTooltip => 'Jednostki';

  @override
  String get losDistance => 'Odległość';

  @override
  String get losClearance => 'Prześwit';

  @override
  String get losBlockedBy => 'Zablokowane przez';

  @override
  String get losObstruction => 'Przeszkoda';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance od A';
  }

  @override
  String get losWorstBadge => 'NAJGORSZA';

  @override
  String losBlockedAmount(Object amount) {
    return 'Zablokowane $amount';
  }

  @override
  String get losFromA => 'Od A';

  @override
  String get losFromB => 'Od B';

  @override
  String get losElevation => 'Wysokość';

  @override
  String get losCenterOnMap => 'Wyśrodkuj na mapie';

  @override
  String get losStatusClear => 'Wolne';

  @override
  String get losStatusMarginal => 'Graniczne';

  @override
  String get losStatusBlocked => 'Zablokowane';

  @override
  String get losStatusCheckingShort => 'Sprawdzanie';

  @override
  String get losStatusNoResult => 'Brak wyniku';

  @override
  String get losSelectedPill => 'Wybrano';

  @override
  String get gif_tapToLoad => 'Dotknij, aby wczytać GIF';

  @override
  String get gif_loadFailedRetry =>
      'Nie można wczytać GIF-a\nDotknij, aby spróbować ponownie';

  @override
  String get qr_cameraPermissionDenied =>
      'Odmowa dostępu do aparatu.\nWłącz dostęp do aparatu w ustawieniach.';

  @override
  String get qr_cameraUnsupported =>
      'Aparat nie jest obsługiwany na tym urządzeniu.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Nie udało się uruchomić aparatu.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'Nie udało się pobrać modelu obrazów: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => 'Ukryj: ukryty do czasu opuszczenia mapy.';

  @override
  String get map_markerRemoveHint =>
      'Usuń: pozostaje ukryty, dopóki nie przywrócisz go z menu filtrów.';

  @override
  String get map_markerRemoved => 'Znacznik usunięty';

  @override
  String get map_restoreRemovedMarkers => 'Przywróć usunięte znaczniki';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return 'Usunięto: $count';
  }

  @override
  String map_markersRestored(Object count) {
    return 'Przywrócono znaczniki: $count';
  }

  @override
  String get map_setLocationConfirmTitle => 'Ustawić jako Twoją lokalizację?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Twój węzeł będzie ogłaszał tę pozycję:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Ustaw lokalizację';

  @override
  String get map_locationSetSuccess => 'Zaktualizowano lokalizację węzła';

  @override
  String get map_locationSetFailed =>
      'Urządzenie nie potwierdziło nowej lokalizacji. Spróbuj ponownie.';

  @override
  String map_poiClusterTitle(Object count) {
    return 'Znaczniki tutaj: $count';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return 'Udostępnione znaczniki: $count. Dotknij, aby je wyświetlić.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Ty i znaczniki: $count';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Udostępniony znacznik: $label';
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
    return 'Pobieranie anulowane. Zapisano w pamięci podręcznej kafelki: $count.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Obszar zbyt duży';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Ten obszar wymaga $count kafelków, co przekracza limit $max. Wybierz mniejszy obszar lub zmniejsz maksymalny zoom.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Spowoduje to usunięcie z tego urządzenia wszystkich wiadomości w tej rozmowie. Tej operacji nie można cofnąć.';

  @override
  String get channels_clearChatConfirm =>
      'Spowoduje to usunięcie z tego urządzenia wszystkich wiadomości w tym kanale, w tym odebranych obrazów. Tej operacji nie można cofnąć.';

  @override
  String get channels_timeNow => 'teraz';

  @override
  String channels_timeMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String channels_timeHours(Object hours) {
    return '$hours godz.';
  }

  @override
  String channels_timeDays(Object days) {
    return '$days d';
  }

  @override
  String channels_indexChip(Object index) {
    return 'KN $index';
  }

  @override
  String get reaction_unknownSender => 'Nieznany';

  @override
  String get pathMap_noSelfGpsFix => 'Lokalny węzeł nie ma pozycji GPS';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Nie udało się wysłać śledzenia trasy: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Dane wysokościowe wymagają połączenia z internetem';

  @override
  String get losResultStale => 'Nieaktualne: zmieniono wysokość anteny';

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
  String get telemetry_loading => 'Wczytywanie telemetrii…';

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
      'Brak połączenia z radiem. Połącz się i spróbuj ponownie.';

  @override
  String get settings_requiresConnection =>
      'Połącz się z radiem, aby z tego korzystać';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Nieprawidłowa moc TX (od $min do $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Zapisano ustawienia kontaktu';

  @override
  String get settings_batteryToggleHint =>
      'Dotknij, aby przełączyć między procentami a napięciem';

  @override
  String get settings_publicKeyCopyHint => 'Kopiuj klucz publiczny';

  @override
  String get settings_locationClearHelper =>
      'Pozostaw oba pola puste, aby usunąć swoją lokalizację.';

  @override
  String get settings_locationCleared => 'Lokalizacja usunięta';

  @override
  String get settings_regionFetchDiscovering =>
      'Wyszukiwanie pobliskich przekaźników…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Odpytywanie przekaźnika $current z $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Nie są jeszcze znane żadne przekaźniki. Dodaj przekaźnik jako kontakt lub poczekaj, aż któryś się ogłosi, a następnie spróbuj ponownie.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Żaden pobliski przekaźnik nie odpowiedział. Zbliż się do przekaźnika i spróbuj ponownie.';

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
  String get appSettings_imageMessagesSection => 'Wiadomości z obrazami';

  @override
  String get appSettings_showApiKey => 'Pokaż klucz API';

  @override
  String get appSettings_hideApiKey => 'Ukryj klucz API';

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
  String get repeater_radioDisconnected => 'Radio rozłączone';

  @override
  String get repeater_radioDisconnectedHint =>
      'Połącz się ponownie z radiem, aby wysyłać polecenia, odświeżać lub zapisywać zmiany.';

  @override
  String get repeater_cliSend => 'Wyślij polecenie';

  @override
  String get repeater_cliCopyTranscript => 'Kopiuj zapis';

  @override
  String get repeater_cliShareTranscript => 'Udostępnij zapis';

  @override
  String get repeater_cliTranscriptCopied => 'Skopiowano zapis';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Wyczyścić historię poleceń? Tej operacji nie można cofnąć.';

  @override
  String get repeater_cliSearchCommands => 'Szukaj poleceń';

  @override
  String get repeater_cliNoMatchingCommands => 'Brak pasujących poleceń';

  @override
  String get debugLog_clearConfirm =>
      'Wyczyścić wszystkie wpisy dziennika? Tej operacji nie można cofnąć.';

  @override
  String get repeater_unsavedChangesTitle => 'Niezapisane zmiany';

  @override
  String get repeater_unsavedChangesMessage =>
      'Masz zmiany, które nie zostały zapisane w przekaźniku.';

  @override
  String get repeater_discardChanges => 'Odrzuć';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: polecenie wysłane. Przekaźnik nie odpowiada na to polecenie.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $value jest nieprawidłowe';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'Moc TX $value jest poza zakresem (od $min do $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'Klucz prywatny musi mieć dokładnie $length znaków szesnastkowych';
  }

  @override
  String get contacts_advertFailed => 'Nie udało się wysłać ogłoszenia';

  @override
  String get contacts_manageGroups => 'Zarządzaj grupami';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Prefiks klucza $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Połączono z';

  @override
  String get usbChooseSerialPort => 'Wybierz port szeregowy';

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
    return '$hours godz. $minutes min';
  }

  @override
  String get channels_dataScopeQuestion =>
      'Usunąć dane kanału tylko dla tego węzła czy we wspólnej historii wszystkich węzłów aplikacji?';

  @override
  String get channels_dataScopeThisNode => 'Ten węzeł';

  @override
  String get channels_dataScopeAllNodes => 'Wszystkie węzły';

  @override
  String get chat_historyLinkBanner =>
      'Znaleziono historię wiadomości kontaktu o tej samej nazwie, ale z innym kluczem.';

  @override
  String get chat_historyLinkAttach => 'Dołącz';

  @override
  String get chat_historyLinkTitle => 'Dołączyć historię?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'Znaleziono historię kontaktu o nazwie „$name”, ale z innym kluczem ($key). Dołącz ją do tej rozmowy tylko wtedy, gdy masz pewność, że to ta sama osoba, a nie imiennik. Oba klucze staną się wtedy jednym kontaktem w aplikacji.';
  }

  @override
  String get chat_historyLinked => 'Historia została dołączona.';

  @override
  String get scanner_getNodeTitle => 'Potrzebujesz nowego węzła?';

  @override
  String get scanner_getNodeBody =>
      'Wielkości portfela, z MeshCore, dwuzakresowy GPS, wodoodporny, bateria na 5 dni.';

  @override
  String get scanner_getNodeAction => 'Kup tutaj';

  @override
  String get scanner_getNodeDisclosure =>
      'Link partnerski: każdy zakup wspiera MeshCore Open.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Mapa sieci';

  @override
  String get networkMap_uploadTitle => 'Udostępniaj to, co słyszy moje radio';

  @override
  String get networkMap_uploadExplanation =>
      'Gdy ta opcja jest włączona, a radio połączone, aplikacja wysyła krótkie podsumowanie pakietów słyszanych przez radio do mapy sieci MeshCore Open, aby każdy mógł zobaczyć, jakie repeatery istnieją i jak się łączą. Wysyłany jest typ, trasa, liczba skoków, siła sygnału i rozmiar każdego pakietu oraz nazwy repeaterów i przybliżone lokalizacje z ich własnych rozgłoszeń. Nigdy nie wysyła treści wiadomości, informacji o tym, kto z kim rozmawia, nazw kanałów, Twoich kontaktów ani Twojej dokładnej pozycji: lokalizacje są zaokrąglane do około 2 km, a aplikacja co dzień dostaje nowy losowy identyfikator.';

  @override
  String get networkMap_whatWeCollect => 'Co zbieramy';

  @override
  String get networkMap_promptTitle => 'Pomóc w budowie mapy sieci?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open może udostępniać to, co słyszy Twoje radio, publicznej mapie sieci na map.meshcoreopen.org, aby każdy mógł zobaczyć, jakie repeatery istnieją i jak się łączą.\n\nNigdy nie wysyła treści wiadomości, informacji o tym, kto z kim rozmawia, nazw kanałów, Twoich kontaktów ani Twojej dokładnej pozycji. Lokalizacje są zaokrąglane do około 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Możesz to zmienić w dowolnym momencie w Ustawienia → Ustawienia aplikacji → Mapa sieci.';

  @override
  String get networkMap_promptAccept => 'Udostępnij';

  @override
  String get networkMap_promptDecline => 'Nie, dziękuję';

  @override
  String get networkMap_statusOff => 'Wyłączone. Nic nie jest wysyłane.';

  @override
  String get networkMap_statusWaiting =>
      'Włączone. Oczekiwanie na połączenie z radiem.';

  @override
  String get networkMap_statusNothingSent =>
      'Włączone. Nic jeszcze nie wysłano.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Ostatnio wysłano $time. Pakiety dzisiaj: $count.';
  }

  @override
  String get networkMap_sourceLocal => 'Lokalna';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Obie';

  @override
  String get networkMap_sourceLocalHint => 'Węzły odebrane przez twoje radio';

  @override
  String get networkMap_sourceOnlineHint =>
      'Przekaźniki z internetowej mapy sieci';

  @override
  String get networkMap_sourceBothHint =>
      'Węzły twojego radia i internetowa mapa sieci';

  @override
  String get networkMap_zoomInHint =>
      'Przybliż, aby zobaczyć mapę sieci online';

  @override
  String get networkMap_loadFailed => 'Nie udało się wczytać mapy sieci online';

  @override
  String get networkMap_inYourContacts => 'W Twoich kontaktach';

  @override
  String get networkMap_status => 'Stan';

  @override
  String get networkMap_statusActive => 'Aktywny w ostatniej godzinie';

  @override
  String get networkMap_statusRecent => 'Słyszany w ostatniej dobie';

  @override
  String get networkMap_statusStale => 'Dawno niesłyszany';

  @override
  String get networkMap_confirmed => 'Potwierdzony';

  @override
  String get networkMap_singleSource => 'Jedno źródło, jeszcze niepotwierdzone';

  @override
  String get networkMap_reports => 'Raporty';

  @override
  String get networkMap_locationEstimated =>
      'Przybliżona lokalizacja, oszacowana na podstawie tego, kto go słyszał';

  @override
  String get networkMap_locationAdvertised =>
      'Przybliżona lokalizacja, z jego własnego rozgłoszenia';

  @override
  String get networkMap_heardByRadio => 'Słyszany przez Twoje radio';

  @override
  String get networkMap_inYourArea => 'W Twojej okolicy';

  @override
  String get networkMap_farAway => 'Daleko. Zarządzanie tam nie dotrze.';

  @override
  String get networkMap_addToContacts => 'Dodaj do kontaktów';

  @override
  String get networkMap_manage => 'Zarządzaj';

  @override
  String get networkMap_addedToContacts => 'Dodano do kontaktów';

  @override
  String get networkMap_addFailed => 'Nie udało się dodać do kontaktów';

  @override
  String get networkMap_unnamed => 'Repeater bez nazwy';

  @override
  String get channelPath_sendAttemptsLabel => 'Próby wysłania';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Ukryj przełącznik wyciszenia kanału';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Przerwa przed ponownym wysłaniem: $seconds s';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count próby',
      many: '$count prób',
      few: '$count prób',
      one: '$count próby',
    );
    return 'Nie rozeszło się po sieci w ciągu $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Nadawca';

  @override
  String get channels_senderNameDefault => 'domyślnie';

  @override
  String get channels_senderNameTitle => 'Nazwa nadawcy';

  @override
  String get channels_senderNameBody => 'Możesz zmienić nazwę dla tego kanału.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max bajtów';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Kanał z podpisem MCMP wysyła pod nazwą węzła.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Wymaga oprogramowania z kodem wersji 13 lub nowszym.';

  @override
  String get channels_senderNamePrivateRegion =>
      'Klucz regionu jest przechowywany na przekaźniku, więc nazwy nie można zmienić.';

  @override
  String get channels_senderNameResetBySign =>
      'Nazwa nadawcy ustawiona dla tego kanału zostanie zresetowana.';

  @override
  String get powerSaving_title => 'Oszczędzanie energii';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Analizuj postęp tylko podczas wysyłania';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Nie analizuje ramek radiowych pod kątem postępu dostarczania wiadomości prywatnych, gdy nie są śledzone żadne wysyłki. Odbiór wiadomości i potwierdzenia dostarczenia pozostają bez zmian.';

  @override
  String get powerSaving_cacheChannelKeyHashes => 'Buforuj parametry kanałów';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Ponownie używa obliczonego skrótu niezmienionego klucza kanału przy przetwarzaniu przychodzących pakietów. Weryfikacja i odszyfrowywanie wiadomości pozostają bez zmian.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Wstrzymuj ukryte animacje stanu';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Zatrzymuje kropki wysyłania i pulsujące wskaźniki poza widocznym obszarem, pod innym ekranem i gdy aplikacja jest nieaktywna. Na ekranie animacja pozostaje.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Statyczne wskaźniki stanu';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Zastępuje animację kropek wysyłania i łagodne pulsowanie wskaźników stanu statycznymi wskaźnikami, także na ekranie. Stany, liczniki powtórzeń i obsługa wysyłania pozostają bez zmian.';

  @override
  String get powerSaving_reduceBlePluginLogs =>
      'Mniej dzienników diagnostycznych Bluetooth';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Ogranicza diagnostyczne komunikaty Bluetooth na Androidzie, iOS i macOS. Ostrzeżenia, błędy i dziennik ramek aplikacji pozostają. Nie działa w Windows, Linuksie ani w przeglądarce.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Odkładaj opisy ramek w dzienniku';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Tworzy opis tekstowy dopiero wtedy, gdy jest potrzebny do wyświetlenia lub skopiowania. Dane ramki i czas zapisu są zapisywane od razu; zawartość dziennika i ochrona danych prywatnych się nie zmieniają.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'Interwał odświeżania interfejsu';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Łączy zwykłe aktualizacje podczas strumienia zdarzeń. Dłuższy interwał sprawia, że wyświetlane dane są mniej bieżące. Przetwarzanie pakietów i potwierdzeń nie jest opóźniane; zmiany stanu połączenia zachowują pierwotne okno 50 ms.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'Profil';

  @override
  String get powerSaving_disabled => 'Wyłączone';

  @override
  String get powerSaving_balanced => 'Zrównoważony';

  @override
  String get powerSaving_economical => 'Oszczędny';

  @override
  String get powerSaving_maximum => 'Maksymalna oszczędność';

  @override
  String get powerSaving_custom => 'Własne ustawienia';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Interwał statystyk radia na ukrytym ekranie';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Działa, gdy ekran statystyk radia jest zasłonięty innym ekranem lub aplikacja jest nieaktywna. Widoczny ekran nadal odświeża się co sekundę. Inne funkcje mogą żądać częstszych aktualizacji.';

  @override
  String get powerSaving_customDescription =>
      'Wartości minimalne zachowują pierwotne działanie. Własne ustawienia są przechowywane oddzielnie od gotowych profili.';

  @override
  String get powerSaving_presetDescription =>
      'Wartości gotowego profilu są stałe. Aby zmieniać parametry osobno, wybierz „Własne ustawienia”.';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Wstrzymuj odpytywanie dla ukrytego wskaźnika radia';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Wyłącza odpytywanie dla wskaźnika, gdy jest ukryty, zasłonięty innym ekranem lub aplikacja jest nieaktywna. Wysyłanie wiadomości i inni odbiorcy odpytywania zachowują potrzebne aktualizacje.';

  @override
  String get powerSaving_batteryInterval => 'Interwał odczytu baterii węzła';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Działa przy otwartej aplikacji i w tle. Próg ciszy dla kontroli połączenia: $minutes min; zwiększenie interwału spowalnia wykrycie milczącego połączenia. Ręczne odświeżanie pozostaje dostępne.';
  }

  @override
  String get powerSaving_gpsInterval => 'Interwał aktualizacji GPS węzła';

  @override
  String get powerSaving_gpsDescription =>
      'Działa przy otwartej aplikacji i w tle, tylko jeśli GPS jest włączony w węźle. Dłuższy interwał zmniejsza aktualność wyświetlanej pozycji węzła. GPS telefonu i wardrive ustawia się osobno.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Wstrzymuj czyszczenie obrazów w bezczynności';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'Czyszczenie działa tylko wtedy, gdy są niekompletne obrazy lub tymczasowo zachowane dane chroniące przed duplikatami. Czas oczekiwania na brakujące pakiety się nie zmienia.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Wstrzymuj ukryte GIF-y';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Zatrzymuje klatki GIF poza widocznym obszarem, pod innym ekranem i gdy aplikacja jest nieaktywna. Po powrocie odtwarzanie jest wznawiane, chyba że GIF został wstrzymany ręcznie.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Przerwa między ponownymi połączeniami w tle';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Tylko BLE i TCP, po pierwszych sześciu przerwach 1/2/4/8/16/30 sekund. Działa, gdy aplikacja jest nieaktywna; powrót do aplikacji przywraca zwykły harmonogram. Dłuższa przerwa może opóźnić przywrócenie połączenia. Czas łączenia dodaje się do przerwy.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'Zezwalaj na uśpienie CPU zawsze, gdy to możliwe';

  @override
  String get powerSaving_cpuSleepBle => 'Przy połączeniu BLE';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Pozwala urządzeniu zasypiać między operacjami. Pojedyncze opcje działają w tle; uśpienie muszą dopuszczać wszystkie aktywne scenariusze. Opcja „Zawsze” działa niezależnie od scenariusza.';

  @override
  String get powerSaving_cpuSleepProxy => 'Przy działającym proxy companion';

  @override
  String get powerSaving_cpuSleepTcp => 'Przy połączeniu TCP';

  @override
  String get powerSaving_cpuSleepTitle => 'Uśpienie CPU (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'Przy działającym wardrive';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Zawsze, bez wyjątków';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Całkowicie zwalnia nasze blokady CPU, także w trakcie operacji. Uśpienie urządzenia może je opóźnić lub przerwać. Blokady Androida i innych komponentów się nie zmieniają.';

  @override
  String get powerSaving_blePriorityTitle => 'Tryb połączenia BLE z węzłem';

  @override
  String get powerSaving_blePriorityDescription =>
      'Stosowany po ponownym połączeniu z węzłem. Tryb pierwotny niczego nie żąda; High daje pierwszeństwo szybkości, Low power oszczędzaniu energii. Faktyczne parametry wybierają Android i węzeł; tryb oszczędny może spowolnić wymianę danych.';

  @override
  String get powerSaving_bleOriginal => 'Pierwotny';

  @override
  String get powerSaving_bleBalanced => 'Zrównoważony (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Wysoka szybkość (High)';

  @override
  String get powerSaving_bleLowPower => 'Oszczędzanie energii (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock => 'Nie utrzymuj Wi-Fi dla TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Pozwala na zwykłe oszczędzanie energii Wi-Fi przy połączeniu TCP z węzłem, także przez Tailscale. Działa od razu, na ekranie i w tle; usługa w tle i ustawienie uśpienia CPU pozostają bez zmian. Na niektórych urządzeniach możliwe są opóźnienia lub zerwania połączenia.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Ograniczaj nadpisywanie statystyk dostarczania';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Aktualizuje tylko zmienioną część zgromadzonych statystyk dostarczania. Zawartość i kolejność się nie zmieniają, zapis nie jest dodatkowo odkładany.';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS: utrzymanie w tle';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Eksperymentalne parametry wbudowanego utrzymania TCP w tle. Dostępne w „Własnych ustawieniach”; wartości pierwotne zachowują obecne działanie. Ochrona klatek i GPU pozostaje włączona.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Wstrzymuj planowanie klatek UI w tle';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Lżejsza obsługa natywnych hooków';

  @override
  String get powerSaving_iosImmortalizerMode => 'Tryb utrzymania w tle';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Standardowy (hooki i ciche audio)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Bez audio (eksperymentalnie)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Bez cichego audio iOS może wstrzymać aplikację i dostarczanie wiadomości. Ustawienia audio są zachowane, ale w tym trybie nie są stosowane.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'Częstotliwość pliku ciszy';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Pierwotna: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'Według faktycznego wyjścia audio';

  @override
  String get powerSaving_iosImmortalizerBuffer => 'Preferowany bufor audio I/O';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Żądanie do iOS, a nie gwarantowany czas sprzętowy. „Systemowy” pozostawia pierwotną preferencję. Przyjętą wartość sprawdź w diagnostyce.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'Systemowy (pierwotna preferencja)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Długość pętli ciszy';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Pierwotnie 1 sekunda. Dłuższa pętla PCM zajmuje więcej pamięci; oszczędności baterii nie wykazano.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'CLI węzła: $nodeName';
  }

  @override
  String get companionCli_description => 'Konsola serwisowa podłączonego węzła';

  @override
  String get companionCli_noNode => 'Nie wybrano węzła';

  @override
  String get companionCli_localOnly =>
      'Polecenia są wykonywane tylko na obecnie podłączonym węźle';

  @override
  String get companionCli_sharedHistory =>
      'Wspólna historia ze wskazaniem węzła';

  @override
  String get companionCli_empty =>
      'Historia konsoli jest pusta. Wypróbuj polecenie ver.';

  @override
  String get companionCli_command => 'Polecenie';

  @override
  String get companionCli_send => 'Wykonaj polecenie';

  @override
  String get companionCli_emptyReply => 'Otrzymano pustą odpowiedź';

  @override
  String get companionCli_unavailable =>
      'Do wysyłania potrzebny jest podłączony companion z wersją protokołu 14 lub nowszą (MeshCore 1.18+). Historię można nadal przeglądać.';

  @override
  String get companionCli_busy => 'Poczekaj na odpowiedź na bieżące polecenie.';

  @override
  String get companionCli_invalidCommand =>
      'Wpisz jedno polecenie bez znaków nowego wiersza i bajtów zerowych, co najmniej dwa bajty UTF-8.';

  @override
  String get companionCli_tooLong =>
      'Polecenie przekracza dozwoloną długość: maksymalnie 172 bajty UTF-8; parametry set radio maksymalnie 131 bajtów.';

  @override
  String get companionCli_tagExhausted =>
      'Wyczerpano identyfikatory żądań CLI. Uruchom aplikację ponownie, aby rozpocząć nową bezpieczną sesję.';

  @override
  String get companionCli_timeout =>
      'Nie otrzymano odpowiedzi na czas. Polecenie mogło zostać wykonane; nie zostanie automatycznie powtórzone. Połączenie jest odnawiane.';

  @override
  String get companionCli_protocolError => 'Węzeł lub proxy odrzucił żądanie.';

  @override
  String get companionCli_disconnected =>
      'Połączenie lub węzeł się zmieniły. Wykonanie polecenia nie zostanie automatycznie wznowione.';

  @override
  String get companionCli_historyError =>
      'Nie udało się odczytać ani zapisać historii konsoli.';

  @override
  String get companionCli_sendFailed =>
      'Nie udało się potwierdzić wysłania polecenia. Nie zostanie ono automatycznie powtórzone.';

  @override
  String get cliHistory_temporary =>
      'W przeglądarce historia CLI jest przechowywana tylko do przeładowania strony. Nie jest zapisywana w ustawieniach.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Wyczyścić historię tej konsoli dla bieżącego węzła? Historia innych węzłów zostanie zachowana. Wykonywane polecenie nie zostanie anulowane.';

  @override
  String get companionCli_helpNote =>
      'Polecenia są wykonywane na podłączonym węźle companion. Naciśnij polecenie, aby je wstawić, zastąp parametry <...> i naciśnij wysyłanie. Dostępność zależy od oprogramowania i płytki.';

  @override
  String get companionCli_helpGetTimezone =>
      'Pokazuje ustawione przesunięcie względem UTC w godzinach.';

  @override
  String get companionCli_helpSetTimezone =>
      'Ustawia przesunięcie względem UTC od −12 do +14 godzin, także ułamkowe.';

  @override
  String get companionCli_helpSetPin =>
      'Ustawia PIN dla BLE. Po set pin wpisz własny numeryczny PIN.';

  @override
  String get companionCli_helpGetCad =>
      'Pokazuje, czy wykrywanie aktywności kanału (CAD) jest włączone.';

  @override
  String get companionCli_helpSetCad =>
      'Włącza lub wyłącza wykrywanie aktywności kanału (CAD).';

  @override
  String get companionCli_helpGetRxGain =>
      'Pokazuje stan zwiększonego wzmocnienia odbioru układu radiowego.';

  @override
  String get companionCli_helpSetRxGain =>
      'Włącza lub wyłącza zwiększone wzmocnienie odbioru. Wymaga obsługi przez sterownik układu radiowego.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Pokazuje tryb długości hasza ścieżki pakietów flood: 0 — 1 bajt, 1 — 2 bajty, 2 — 3 bajty na skok.';

  @override
  String get companionCli_helpSetTx =>
      'Ustawia moc nadawania LoRa w dBm i od razu stosuje ją przez sterownik układu radiowego.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Te polecenia są dostępne tylko w kompilacjach z interfejsem Wi-Fi. Zmiany ustawień wymagają ponownego uruchomienia.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Pokazuje ustawioną nazwę sieci Wi-Fi (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Pokazuje zapisane hasło Wi-Fi jawnym tekstem.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Pokazuje, czy Wi-Fi jest dozwolone w ustawieniach: 0 lub 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Pokazuje, czy węzeł jest teraz połączony z Wi-Fi.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Pokazuje adres IP węzła w sieci Wi-Fi albo brak połączenia.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Ustawia nazwę sieci Wi-Fi. Zmiana wymaga ponownego uruchomienia.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Ustawia hasło Wi-Fi. Zmiana wymaga ponownego uruchomienia.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Włącza (1) lub wyłącza (0) Wi-Fi. Zmiana wymaga ponownego uruchomienia.';

  @override
  String get companionCli_helpClearWifi =>
      'Usuwa zapisane nazwę sieci i hasło Wi-Fi. Zmiana wymaga ponownego uruchomienia.';

  @override
  String get companionCli_helpHardwareTitle => 'Polecenia konkretnych płytek';

  @override
  String get companionCli_helpHardwareNote =>
      'Polecenia wzmocnienia FEM zależą od płytki i modułu front-end. Polecenia wentylatora są dostępne w T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Pokazuje tryb wentylatora, temperaturę, stan i czas chłodzenia w T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Ustawia tryb wentylatora T-Beam 1W: włączony, wyłączony lub automatyczny.';

  @override
  String get companionCli_helpSetFanLow =>
      'Ustawia dolny próg temperatury wentylatora w °C: 0–100, poniżej fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Ustawia górny próg temperatury wentylatora w °C: powyżej fan.lo, najwyżej 120.';

  @override
  String get updates_automaticCheck => 'Sprawdzaj aktualizacje w GitHub';

  @override
  String get updates_check => 'Sprawdź aktualizacje';

  @override
  String get updates_checking => 'Sprawdzanie aktualizacji…';

  @override
  String get updates_available => 'Dostępna aktualizacja! Otwórz stronę wydań…';

  @override
  String get updates_found =>
      'Dostępna jest nowa wersja! Naciśnij, aby otworzyć stronę wydań.';

  @override
  String get updates_notFound => 'Nie znaleziono aktualizacji';

  @override
  String get updates_failed => 'Nie udało się sprawdzić aktualizacji';

  @override
  String get updates_commitUnknown => 'nie podano';

  @override
  String get updates_errorMissingCommit =>
      'Ta kompilacja nie zawiera pełnego SHA commitu aplikacji.';

  @override
  String get updates_errorUnknownCommit =>
      'Commit zainstalowanej kompilacji nie jest dostępny w repozytorium GitHub.';

  @override
  String get updates_errorDiverged =>
      'Historie zainstalowanej kompilacji i wydania rozeszły się; nie można ustalić, które jest nowsze.';

  @override
  String get updates_errorNetwork =>
      'Nie można połączyć się z GitHub. Sprawdź połączenie z internetem.';

  @override
  String get updates_errorTimeout =>
      'GitHub nie odpowiedział w wyznaczonym czasie.';

  @override
  String get updates_errorRateLimit =>
      'GitHub tymczasowo ograniczył liczbę żądań. Spróbuj ponownie później.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub zwrócił błąd HTTP $code.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub zwrócił nieprawidłowe dane wydania lub commitu.';

  @override
  String get updates_errorStorage =>
      'Nie udało się zapisać stanu sprawdzania aktualizacji.';

  @override
  String get updates_errorBrowser =>
      'Nie udało się otworzyć strony wydań w przeglądarce.';

  @override
  String get notification_lowBatteryTitle => 'Niski poziom baterii';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Poziom baterii $deviceName: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Ustawienia radia zostały zastosowane, ale węzeł nie potwierdził nowego rozmiaru skrótu trasy';

  @override
  String get channels_notificationSettings => 'Ustawienia powiadomień';

  @override
  String get channels_notifyAll => 'Wszystkie wiadomości';

  @override
  String get channels_notifyMentionsOnly => 'Tylko wzmianki';

  @override
  String get channels_notifyNone => 'Wyciszone';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Powiadomienia: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Kilka kontaktów ma ten sam prefiks. Nazwa jest tylko przypuszczeniem; działania na kontakcie są niedostępne dla tego wpisu.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Dotknij kolejnych węzłów, aby dodać skoki, wybierz sposób powrotu śledzenia, a potem dotknij Uruchom śledzenie ścieżki.';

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
  String get map_pathTraceModeRoundTrip => 'Tam i z powrotem';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Śledzenie idzie przez te skoki i wraca tą samą drogą.';

  @override
  String get map_pathTraceModeAsEntered => 'Jak wprowadzono';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Śledzenie przechodzi dokładnie przez te skoki. Skoki powrotne do siebie dodaj samodzielnie.';

  @override
  String get map_pathTraceViewLast => 'Zobacz ostatni wynik';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'Radio nie potwierdziło usunięcia. Kontakt nie został usunięty.';

  @override
  String get contacts_removeAutoAddNote =>
      'Twoje radio automatycznie dodaje ten typ kontaktu, więc wróci przy następnym rozgłoszeniu. Wyłącz automatyczne dodawanie w ustawieniach Kontaktów, aby go usunąć na stałe.';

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
      'Dołącz do kanału lub społeczności za pomocą kodu QR.';

  @override
  String get channels_joinChannelTitle => 'Dołącz do kanału';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Dodać \"$name\" do Twojego radia?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" jest już w Twoim radiu';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Zaktualizuj lokalizację';

  @override
  String get map_locationUpdated => 'Lokalizacja zaktualizowana';

  @override
  String map_locationNotShared(String name) {
    return '$name odpowiedział bez lokalizacji';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Brak odpowiedzi od $name';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Maks. liczba skoków flood dla advertów';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maksymalna liczba skoków, które może pokonać rozgłaszany (flood) advert (0-64, domyślnie 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Maks. liczba skoków flood bez zakresu';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maksymalna liczba skoków dla floodów bez zakresu regionu (0-64, domyślnie 64). Niska wartość, np. 3, utrzymuje ruch bez zakresu lokalnie.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Jak maks. flood';

  @override
  String get repeater_rxDelay => 'Opóźnienie odbioru';

  @override
  String get repeater_rxDelayHelper =>
      'Wstrzymuje pakiety flood odebrane ze słabym sygnałem przed przekazaniem dalej, dzięki czemu ścieżki z silnym sygnałem są pierwsze i wysyłanych jest mniej duplikatów (0-20, 0 wyłącza).';

  @override
  String get repeater_cad => 'Wykrywanie aktywności kanału';

  @override
  String get repeater_cadHelper =>
      'Nasłuchuje aktywności przed nadawaniem i czeka, dopóki kanał jest zajęty. Działa razem z progiem zakłóceń.';

  @override
  String get repeater_adcMultiplier => 'Kalibracja napięcia baterii';

  @override
  String get repeater_adcMultiplierHelper =>
      'Mnożnik odczytu napięcia baterii (0-10). 0 używa wartości domyślnej płytki.';

  @override
  String get repeater_boardSupportNote =>
      'Nie każda płytka to obsługuje. Nieobsługiwane płytki odrzucają zmianę.';

  @override
  String get repeater_extraSf => 'Dodatkowe współczynniki rozpraszania';

  @override
  String get repeater_extraSfHelper =>
      'Do 3 dodatkowych współczynników rozpraszania, na których nasłuchiwać jednocześnie, oddzielonych przecinkami (na przykład 9,10). Pozostaw puste, aby wyłączyć.';

  @override
  String get repeater_lr2021Only =>
      'Tylko dla przekaźników z radiem LR2021. Inne przekaźniki nie mają tego ustawienia i je odrzucają.';

  @override
  String get chatBackground_choosePicture => 'Wybierz zdjęcie';

  @override
  String get chatBackground_fade => 'Zanikanie';

  @override
  String get chatBackground_none => 'Brak';

  @override
  String get chatBackground_picture => 'Zdjęcie';

  @override
  String get chatBackground_pictureFailed => 'Nie udało się użyć tego zdjęcia';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Twój motyw „$name” ustawia tło w każdym czacie. Wyłącz to w motywie, aby użyć tego tła.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Tylko w tym czacie';

  @override
  String get chatBackground_title => 'Tło czatu';

  @override
  String get themes_accent => 'Akcent';

  @override
  String get themes_accentHelp => 'Przyciski, wyróżnienia i Twoje dymki czatu';

  @override
  String get themes_background => 'Tło';

  @override
  String get themes_backgroundHelp => 'Ciemne tło tworzy ciemny motyw';

  @override
  String get themes_builtIn => 'Wbudowane';

  @override
  String get themes_chatBackground => 'Tło czatu';

  @override
  String get themes_chatBackgroundEverywhere => 'Użyj w każdym czacie';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Zastępuje też tła ustawione w pojedynczych czatach';

  @override
  String get themes_chatBackgroundHelp =>
      'Pokazywane w czatach, które nie mają własnego tła';

  @override
  String get themes_codeCopied => 'Skopiowano kod motywu';

  @override
  String get themes_copyCode => 'Kopiuj kod motywu';

  @override
  String themes_copyName(String name) {
    return '$name – kopia';
  }

  @override
  String get themes_create => 'Utwórz motyw';

  @override
  String get themes_customize => 'Dostosuj kopię';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standardowe kolory, zależą od ustawienia Jasny / Ciemny';

  @override
  String themes_deleteConfirm(String name) {
    return 'Usunąć motyw „$name”?';
  }

  @override
  String get themes_editTitle => 'Edytuj motyw';

  @override
  String get themes_exportAll => 'Eksportuj moje motywy';

  @override
  String get themes_exportFailed => 'Nie udało się wyeksportować motywów';

  @override
  String get themes_exportFile => 'Eksportuj do pliku';

  @override
  String get themes_hexColor => 'Kolor szesnastkowy';

  @override
  String get themes_iconChanged => 'Zmieniono';

  @override
  String get themes_iconPictureFailed => 'Nie udało się użyć tego zdjęcia';

  @override
  String get themes_iconRepeater => 'Przekaźniki';

  @override
  String get themes_iconReset => 'Użyj domyślnej ikony';

  @override
  String get themes_iconRoom => 'Pokoje';

  @override
  String get themes_iconSend => 'Przycisk wysyłania';

  @override
  String get themes_iconSensor => 'Czujniki';

  @override
  String get themes_iconUsePicture => 'Użyj zdjęcia';

  @override
  String get themes_icons => 'Ikony';

  @override
  String get themes_iconsHelp =>
      'Dotknij ikony, aby zamienić ją na inną ikonę lub własne zdjęcie';

  @override
  String get themes_import => 'Importuj motyw';

  @override
  String get themes_importFile => 'Importuj z pliku';

  @override
  String get themes_importFileNone => 'Nie znaleziono motywów w tym pliku';

  @override
  String themes_importFileResult(int count) {
    return 'Zaimportowano motywy: $count';
  }

  @override
  String get themes_importHint => 'Wklej kod motywu';

  @override
  String get themes_importInvalid => 'To nie jest prawidłowy kod motywu';

  @override
  String themes_imported(String name) {
    return 'Dodano motyw „$name”';
  }

  @override
  String get themes_lowContrast =>
      'Kolor akcentu jest słabo widoczny na tym tle';

  @override
  String get themes_mapMarkers => 'Znaczniki na mapie';

  @override
  String get themes_mapMarkersHelp =>
      'Zamień znaczniki węzłów i swojej pozycji na mapie';

  @override
  String get themes_myThemes => 'Moje motywy';

  @override
  String get themes_myThemesEmpty =>
      'Stwórz własny motyw, wybierając tło i kolor akcentu.';

  @override
  String get themes_name => 'Nazwa';

  @override
  String get themes_nameRequired => 'Nadaj motywowi nazwę';

  @override
  String get themes_newTitle => 'Nowy motyw';

  @override
  String get themes_pasteCode => 'Wklej kod motywu';

  @override
  String get themes_preview => 'Podgląd';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'Ktoś jest dziś wieczorem w sieci?';

  @override
  String get themes_previewOutgoing => 'Odbiór głośny i wyraźny!';

  @override
  String get themes_previewSwitch => 'Powiadomienia';

  @override
  String get themes_saveAndUse => 'Zapisz i użyj';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Motywy';

  @override
  String get appSettings_holidayAnimations =>
      'Animacje świątecznych wiadomości';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Nietoperze, indyk, Mikołaj lub fajerwerki, gdy ktoś wyśle świąteczne życzenia';

  @override
  String get themes_holidays => 'Święta';

  @override
  String get themes_holidayAutoSwitch => 'Przełączaj automatycznie';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Używa motywu każdego święta od 17 dni przed nim aż do samego dnia';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Motyw $holiday jest włączony automatycznie. Twój własny motyw wróci po świętach.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Włączony automatycznie';

  @override
  String get holidayGreeting_halloween =>
      'Wesołego Halloween|Szczęśliwego Halloween|Straszne Halloween|Cukierek albo psikus|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Szczęśliwego Święta Dziękczynienia|Wesołego Święta Dziękczynienia|Szczęśliwego Dnia Dziękczynienia|Wesołego Dnia Dziękczynienia|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Wesołych Świąt|Wesołych Świąt Bożego Narodzenia|Wesołej Gwiazdki|Radosnych Świąt|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Szczęśliwego Nowego Roku|Dobrego Nowego Roku|Udanego Nowego Roku|Happy New Year';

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
  String get appSettings_languagePtPt => 'Portugalski (Portugalia)';

  @override
  String get receivedImage_syntheticBadge => 'Odtworzone przez AI';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Ponowne łączenie…';

  @override
  String get connectSheet_title => 'Połącz z radiem';

  @override
  String connectSheet_reconnect(String name) {
    return 'Połącz ponownie z $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Wybierz radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB lub TCP';

  @override
  String get connectSheet_stopReconnecting => 'Zatrzymaj ponowne łączenie';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Nie można połączyć z $name. Upewnij się, że jest włączone i w pobliżu.';
  }

  @override
  String get chat_composerOffline =>
      'Połącz się z radiem, aby wysyłać wiadomości';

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
  String get chess_menuGames => 'Gry w szachy';

  @override
  String chess_menuGamesCount(int count) {
    return 'Gry w szachy ($count)';
  }

  @override
  String get chess_sheetTitle => 'Szachy';

  @override
  String get chess_sectionNewGame => 'Nowa gra';

  @override
  String get chess_sectionYourGames => 'Twoje gry';

  @override
  String get chess_sectionInvites => 'Otwarte zaproszenia';

  @override
  String get chess_sectionLive => 'Gry w toku';

  @override
  String get chess_sectionFinished => 'Zakończone';

  @override
  String get chess_newChallenge => 'Rzuć komuś wyzwanie';

  @override
  String get chess_newChallengeSubtitle =>
      'Wybierz kogoś ostatnio słyszanego na tym kanale';

  @override
  String get chess_newOpenInvite => 'Opublikuj otwarte zaproszenie';

  @override
  String get chess_newOpenInviteSubtitle => 'Każdy na tym kanale może przyjąć';

  @override
  String get chess_emptyTitle => 'Brak gier';

  @override
  String get chess_emptySubtitle =>
      'Rzuć komuś wyzwanie lub opublikuj otwarte zaproszenie. Każdy na kanale może oglądać.';

  @override
  String chess_vs(String white, String black) {
    return '$white vs $black';
  }

  @override
  String get chess_unknownPlayer => 'Nieznany';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter rzuca wyzwanie: $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Twoje otwarte zaproszenie';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Rzucono wyzwanie: $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Gra z $name';
  }

  @override
  String get chess_rowStarting => 'Oczekiwanie na początek gry';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Ruch $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name szuka partii';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name rzuca Ci wyzwanie';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Czas na ruch: $deadline';
  }

  @override
  String get chess_accept => 'Przyjmij';

  @override
  String get chess_decline => 'Odrzuć';

  @override
  String get chess_remove => 'Usuń';

  @override
  String get chess_cancelInvite => 'Anuluj zaproszenie';

  @override
  String get chess_cancelInviteTitle => 'Anulować to zaproszenie?';

  @override
  String get chess_sendFailed =>
      'Nie udało się wysłać. Sprawdź połączenie z radiem.';

  @override
  String chess_challengeSent(String name) {
    return 'Wyzwanie wysłane do: $name';
  }

  @override
  String get chess_inviteSent => 'Otwarte zaproszenie opublikowane';

  @override
  String get chess_pickOpponent => 'Kogo wyzwać';

  @override
  String get chess_noRecentSenders => 'Nikt ostatnio nie pisał na tym kanale.';

  @override
  String get chess_deadlineLabel => 'Czas na ruch';

  @override
  String get chess_deadlineNone => 'Bez limitu';

  @override
  String get chess_deadline15m => '15 minut';

  @override
  String get chess_deadline1h => '1 godzina';

  @override
  String get chess_deadline6h => '6 godzin';

  @override
  String get chess_deadline1d => '1 dzień';

  @override
  String get chess_deadline3d => '3 dni';

  @override
  String get chess_colourLabel => 'Twój kolor';

  @override
  String get chess_colourRandom => 'Losowy';

  @override
  String get chess_colourWhite => 'Białe';

  @override
  String get chess_colourBlack => 'Czarne';

  @override
  String get chess_sendChallenge => 'Wyślij wyzwanie';

  @override
  String get chess_postInvite => 'Opublikuj zaproszenie';

  @override
  String get chess_gameGone => 'Ta gra jest już niedostępna.';

  @override
  String chess_playerYou(String name) {
    return '$name (Ty)';
  }

  @override
  String get chess_toMoveChip => 'Na ruchu';

  @override
  String get chess_statusYourMove => 'Twój ruch';

  @override
  String chess_statusWaiting(String name) {
    return 'Oczekiwanie na: $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Ruch: $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Pozostało $time na ten ruch';
  }

  @override
  String get chess_statusOverdue => 'Czas na ten ruch minął';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name proponuje remis';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Szachownica pojawi się wraz z następnym ruchem.';

  @override
  String get chess_statusUnverified =>
      'Gracze nie zostali jeszcze potwierdzeni. Poproś o aktualizację, aby ich sprawdzić.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Gracze niepotwierdzeni: ten telefon nie słyszał zaproszenia.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Twój ruch mógł nie zostać wysłany. Dotknij „Poproś o aktualizację”, aby wysłać go ponownie.';

  @override
  String get chess_actionResign => 'Poddaj się';

  @override
  String get chess_actionOfferDraw => 'Zaproponuj remis';

  @override
  String get chess_actionAcceptDraw => 'Przyjmij remis';

  @override
  String get chess_actionClaimTimeout => 'Zgłoś wygraną na czas';

  @override
  String get chess_actionNudge => 'Poproś o aktualizację';

  @override
  String get chess_actionNudgeTooltip =>
      'Poproś graczy o ponowne wysłanie ostatniego ruchu';

  @override
  String get chess_resignConfirmTitle => 'Poddać tę grę?';

  @override
  String get chess_resignConfirmBody => 'Przeciwnik wygrywa.';

  @override
  String get chess_movesTitle => 'Ruchy';

  @override
  String get chess_noMovesYet => 'Brak ruchów';

  @override
  String get chess_movesMissed => '(pominięty)';

  @override
  String get chess_promoteTitle => 'Promuj na';

  @override
  String get chess_pieceQueen => 'Hetman';

  @override
  String get chess_pieceRook => 'Wieża';

  @override
  String get chess_pieceBishop => 'Goniec';

  @override
  String get chess_pieceKnight => 'Skoczek';

  @override
  String get chess_pieceKing => 'Król';

  @override
  String get chess_piecePawn => 'Pion';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, białe';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, czarne';
  }

  @override
  String get chess_resultDraw => 'Remis';

  @override
  String chess_resultWon(String name) {
    return 'Wygrywa $name';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Szach mat';

  @override
  String get chess_endResignation => 'Poddanie';

  @override
  String get chess_endTimeout => 'Na czas';

  @override
  String get chess_endDrawAgreed => 'Remis za zgodą';

  @override
  String get chess_endStalemate => 'Pat';

  @override
  String get chess_endInsufficient => 'Zbyt mało figur do mata';

  @override
  String get chess_endFiftyMoves => 'Reguła 50 posunięć';

  @override
  String get chess_endRepetition => 'Powtórzenie pozycji';

  @override
  String get chess_endCancelled => 'Zaproszenie anulowane';

  @override
  String get chess_endDeclined => 'Wyzwanie odrzucone';

  @override
  String get chess_endExpired => 'Zaproszenie wygasło';

  @override
  String get chess_endTaken => 'Ktoś inny przyjął pierwszy';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours godz. $minutes min';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days d $hours godz.';
  }

  @override
  String get chess_notificationSender => 'Szachy';

  @override
  String chess_notifyChallenge(String name) {
    return '$name rzuca Ci wyzwanie w szachy';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name przyjął(-ęła) Twoją grę';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name przyjął(-ęła) Twoją grę. Grasz białymi, Twój ruch.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name odrzucił(a) Twoje wyzwanie';
  }

  @override
  String get chess_notifyTaken => 'Ktoś inny przyjął tę grę pierwszy';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Twoja gra się rozpoczęła. Grasz białymi, Twój ruch.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name zagrał(a) $move. Twój ruch.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Twoja gra z $name dobiegła końca';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name poddał(a) się. Wygrywasz.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name proponuje remis';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name przyjął(-ęła) remis';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name zgłosił(a) wygraną na czas';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name rozpoczął partię szachów z $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name zagrał $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name poddał się';
  }

  @override
  String get chess_noticeWatch => 'Oglądaj';

  @override
  String get appSettings_gameNotices => 'Powiadomienia o grach na kanałach';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Pokazuje partie szachów na czacie kanału. Możesz je ukryć dla jednego kanału w jego menu. Ukrycie nie przerywa gry.';

  @override
  String get channels_gameNotices => 'Powiadomienia o grach';

  @override
  String get channels_gameNoticesShown => 'Widoczne na tym kanale';

  @override
  String get channels_gameNoticesHidden => 'Ukryte na tym kanale';

  @override
  String get channels_gameNoticesDefault => 'Zgodnie z ustawieniem aplikacji';

  @override
  String get chess_moveConfirmTitle => 'Zagrać ten ruch?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Na pewno chcesz zagrać $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Zagraj';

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
