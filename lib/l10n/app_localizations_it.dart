// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Contatti';

  @override
  String get nav_channels => 'Canali';

  @override
  String get nav_map => 'Mappa';

  @override
  String get common_cancel => 'Annulla';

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
  String get backupRestore_title => 'Backup e ripristino';

  @override
  String get backupRestore_subtitle =>
      'Salva o ripristina i dati dell\'app e le impostazioni della radio';

  @override
  String get backupRestore_import => 'Importa';

  @override
  String get backupRestore_selectImportFile => 'Importa file';

  @override
  String get backupRestore_password => 'Password (facoltativa)';

  @override
  String get backupRestore_items => 'Elementi di backup e ripristino';

  @override
  String get backupRestore_locationSettings => 'Impostazioni di posizione';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Chiave privata (sensibile)';

  @override
  String get backupRestore_ipfsKey => 'Chiave API IPFS (sensibile)';

  @override
  String get backupRestore_stadiaMapKey => 'Chiave API Stadia Maps (sensibile)';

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
  String get common_connect => 'Connetti';

  @override
  String get common_unknownDevice => 'Dispositivo sconosciuto';

  @override
  String get common_save => 'Salva';

  @override
  String get common_delete => 'Elimina';

  @override
  String get common_deleteAll => 'Elimina tutto';

  @override
  String get common_close => 'Chiudi';

  @override
  String get common_done => 'Fatto';

  @override
  String get common_edit => 'Modifica';

  @override
  String get common_add => 'Aggiungi';

  @override
  String get common_settings => 'Impostazioni';

  @override
  String get common_disconnect => 'Disconnetti';

  @override
  String get common_connected => 'Connesso';

  @override
  String get common_disconnected => 'Disconnesso';

  @override
  String get common_create => 'Crea';

  @override
  String get common_continue => 'Continua';

  @override
  String get common_share => 'Condividi';

  @override
  String get common_copy => 'Copia';

  @override
  String get common_retry => 'Riprova';

  @override
  String get common_hide => 'Nascondi';

  @override
  String get common_remove => 'Elimina';

  @override
  String get common_enable => 'Abilita';

  @override
  String get common_disable => 'Disattiva';

  @override
  String get common_undo => 'Annulla';

  @override
  String get messageStatus_sent => 'Inviato';

  @override
  String get messageStatus_delivered => 'Consegnato';

  @override
  String get messageStatus_pending => 'Invio';

  @override
  String get messageStatus_failed => 'Impossibile inviare';

  @override
  String get messageStatus_repeated => 'Ripetizione ricevuta';

  @override
  String get messageStatus_failedChannel =>
      'La tua radio non ha potuto inviare questo messaggio.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Non è stato ancora ascoltato da abbastanza ripetitori. Reinvio $resends volte su $maxResends.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Inviato, ma ascoltato solo tramite $hops ripetitori su $required. Potrebbe essere arrivato più lontano di quanto la tua radio possa sentire.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Inviato. I canali non confermano la consegna, quindi questo significa solo che la tua radio lo ha inviato.';

  @override
  String get messageStatus_sentDirect =>
      'Inviato. In attesa della conferma del contatto.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte',
      one: 'una volta',
    );
    return 'Ascoltato $_temp0. I ripetitori vicini lo hanno inoltrato.';
  }

  @override
  String get common_reboot => 'Riavvia';

  @override
  String get common_loading => 'Caricamento...';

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
  String get common_autoRefresh => 'Aggiornamento automatico';

  @override
  String get common_interval => 'Intervallo';

  @override
  String get common_default => 'Predefinito';

  @override
  String get common_clear => 'Cancella';

  @override
  String get common_send => 'Invia';

  @override
  String get common_apply => 'Applica';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Stabilire una connessione tramite TCP';

  @override
  String get tcpHostLabel => 'Indirizzo IP';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Porta';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Inserisci l\'endpoint e connettiti.';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Connessione a $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'È necessario fornire un indirizzo IP.';

  @override
  String get tcpErrorPortInvalid =>
      'Il numero di porta deve essere compreso tra 1 e 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Il protocollo TCP non è supportato su questa piattaforma.';

  @override
  String get tcpErrorTimedOut => 'La connessione TCP è scaduta.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Impossibile stabilire la connessione TCP: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Ultime connessioni';

  @override
  String get tcpBookmarksSetName => 'Imposta nome del segnalibro';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Quando è contrassegnata come preferita, non viene rimossa dalla cronologia delle connessioni';

  @override
  String get usbScreenTitle => 'Connessione tramite USB';

  @override
  String get usbScreenSubtitle =>
      'Seleziona un dispositivo seriale rilevato e connettiti direttamente al tuo nodo MeshCore.';

  @override
  String get usbScreenStatus => 'Seleziona un dispositivo USB';

  @override
  String get usbScreenNote =>
      'La comunicazione seriale USB è attiva sui dispositivi Android supportati e sulle piattaforme desktop.';

  @override
  String get usbScreenEmptyState =>
      'Nessun dispositivo USB rilevato. Collegarne uno e aggiornare.';

  @override
  String get usbErrorPermissionDenied =>
      'È stato negato l\'accesso tramite USB.';

  @override
  String get usbErrorDeviceMissing =>
      'Il dispositivo USB selezionato non è più disponibile.';

  @override
  String get usbErrorInvalidPort => 'Seleziona un dispositivo USB valido.';

  @override
  String get usbErrorBusy =>
      'Un\'altra richiesta di connessione tramite USB è già in corso.';

  @override
  String get usbErrorNotConnected => 'Non è collegato alcun dispositivo USB.';

  @override
  String get usbErrorOpenFailed =>
      'Impossibile aprire il dispositivo USB selezionato.';

  @override
  String get usbErrorConnectFailed =>
      'Impossibile connettersi al dispositivo USB selezionato.';

  @override
  String get usbErrorUnsupported =>
      'La comunicazione seriale tramite USB non è supportata su questa piattaforma.';

  @override
  String get usbErrorAlreadyActive => 'La connessione USB è già attiva.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Non è stato selezionato alcun dispositivo USB.';

  @override
  String get usbErrorPortClosed => 'La connessione USB non è attiva.';

  @override
  String get usbErrorConnectTimedOut =>
      'La connessione è scaduta. Assicurarsi che il dispositivo abbia il firmware USB Companion.';

  @override
  String get usbFallbackDeviceName => 'Dispositivo Web Serial';

  @override
  String get usbStatus_notConnected => 'Seleziona un dispositivo USB';

  @override
  String get usbStatus_connecting => 'Connessione al dispositivo USB...';

  @override
  String get usbStatus_searching => 'Ricerca di dispositivi USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Errore nella connessione USB: $error';
  }

  @override
  String get scanner_scanning => 'Scansione in corso per i dispositivi...';

  @override
  String get scanner_connecting => 'Connessione...';

  @override
  String get scanner_disconnecting => 'Disconnessione...';

  @override
  String get scanner_notConnected => 'Non connesso';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Connesso a $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Ricerca dispositivi MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Tocca Scansiona per trovare i dispositivi MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Connessione fallita: $error';
  }

  @override
  String get scanner_stop => 'Ferma';

  @override
  String get scanner_scan => 'Scansiona';

  @override
  String get scanner_bluetoothOff => 'Il Bluetooth è disattivato.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Si prega di attivare il Bluetooth per effettuare la scansione dei dispositivi.';

  @override
  String get scanner_chromeRequired => 'Browser Chrome richiesto';

  @override
  String get scanner_chromeRequiredMessage =>
      'Questa applicazione web richiede Google Chrome o un browser basato su Chromium per il supporto Bluetooth.';

  @override
  String get scanner_enableBluetooth => 'Abilita il Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'La funzionalità Bluetooth non è disponibile nel browser. Connettetevi tramite USB invece.';

  @override
  String get device_quickSwitch => 'Passa rapidamente';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Impostazioni';

  @override
  String get settings_deviceInfo => 'Informazioni dispositivo';

  @override
  String get settings_appSettings => 'Impostazioni App';

  @override
  String get settings_appSettingsSubtitle =>
      'Notifiche, messaggi e preferenze della mappa';

  @override
  String get settings_nodeSettings => 'Impostazioni Nodo';

  @override
  String get settings_nodeName => 'Nome Nodo';

  @override
  String get settings_nodeNameNotSet => 'Non impostato';

  @override
  String get settings_nodeNameHint => 'Inserisci nome nodo';

  @override
  String get settings_nodeNameUpdated => 'Nome aggiornato';

  @override
  String get settings_radioSettings => 'Impostazioni Radio';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frequenza, potenza, fattore di diffusione';

  @override
  String get settings_radioSettingsUpdated => 'Impostazioni radio aggiornate';

  @override
  String get settings_regionSettings => 'Regioni';

  @override
  String get settings_regionSettingsSubtitle => 'Gestisci le regioni salvate';

  @override
  String get settings_regionEmptyExplanation =>
      'Le regioni limitano i messaggi flood ai ripetitori di un\'area. Recuperale dai ripetitori vicini o aggiungine una per nome.';

  @override
  String get settings_regionFetchFromRepeaters => 'Recupera dai ripetitori';

  @override
  String get settings_regionDefault => 'Regione predefinita';

  @override
  String get settings_regionDefaultSubtitle =>
      'Usata dai canali senza una regione propria';

  @override
  String get settings_regionDefaultNone => 'Nessuna';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Predefinita della radio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Nessuna regione (senza ambito)';

  @override
  String get settings_regionRadioDefault => 'Regione predefinita della radio';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Salvata sulla radio. I flood inviati senza regione la usano, da questa app e da qualsiasi altra app collegata alla radio.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Regione predefinita della radio aggiornata';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Impossibile aggiornare la regione predefinita della radio';

  @override
  String get settings_regionManagement_screenTitle => 'Gestione delle regioni';

  @override
  String get settings_regionNameHint => 'Inserisci il nome della regione';

  @override
  String get settings_regionAddRegion => 'Aggiungi regione';

  @override
  String get settings_regionFetchRegions => 'Richiedi le regioni ai ripetitori';

  @override
  String get settings_regionFetchRegionsFail => 'Nessuna regione trovata';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Questa regione è già stata aggiunta';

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
  String get settings_regionName => 'Nome della regione';

  @override
  String get settings_regionDeleted => 'Regione eliminata';

  @override
  String get settings_deleteRegion => 'Elimina regione';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Rimuovere \"$region\" dall\'elenco delle regioni?';
  }

  @override
  String get settings_location => 'Posizione';

  @override
  String get settings_locationSubtitle => 'Coordinate GPS';

  @override
  String get settings_locationUpdated =>
      'Posizione e impostazioni GPS aggiornate';

  @override
  String get settings_locationBothRequired =>
      'Inserire sia la latitudine che la longitudine.';

  @override
  String get settings_locationInvalid => 'Latitudine o longitudine non valide.';

  @override
  String get settings_locationGPSEnable => 'Abilita GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Abilita l\'aggiornamento automatico della posizione tramite GPS.';

  @override
  String get settings_locationIntervalSec => 'Intervallo GPS (Secondi)';

  @override
  String get settings_locationIntervalInvalid =>
      'L\'intervallo deve essere di almeno 60 secondi e inferiore a 86400 secondi.';

  @override
  String get settings_latitude => 'Latitudine';

  @override
  String get settings_longitude => 'Longitudine';

  @override
  String get settings_contactSettings => 'Impostazioni dei contatti';

  @override
  String get settings_contactSettingsSubtitle =>
      'Impostazioni per l\'aggiunta dei contatti';

  @override
  String get settings_privacyMode => 'Modalità Privacy';

  @override
  String get settings_privacyModeSubtitle =>
      'Nascondere nome/luogo negli annunci';

  @override
  String get settings_privacyModeToggle =>
      'Attiva la modalità privacy per nascondere il tuo nome e la tua posizione negli annunci.';

  @override
  String get settings_privacyModeEnabled => 'Modalità privacy abilitata';

  @override
  String get settings_privacyModeDisabled => 'Modalità privacy disabilitata';

  @override
  String get settings_privacy => 'Impostazioni sulla privacy';

  @override
  String get settings_privacySubtitle =>
      'Controlla le informazioni che vengono condivise.';

  @override
  String get settings_privacySettingsDescription =>
      'Scegli le informazioni che il tuo dispositivo condivide con gli altri.';

  @override
  String get settings_denyAll => 'Negare tutto';

  @override
  String get settings_allowByContact => 'Solo i contatti che autorizzo';

  @override
  String get settings_allowAll => 'Consenti tutto';

  @override
  String get settings_telemetryBaseMode => 'Modalità di base di telemetria';

  @override
  String get settings_telemetryLocationMode =>
      'Modalità di posizionamento telemetrico';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Modalità di ambiente di telemetria';

  @override
  String get settings_telemetryPerContactHint =>
      'Per consentire un contatto, apri la sua chat e scegli Impostazioni di contatto dal menu.';

  @override
  String get settings_advertLocation => 'Posizione dell\'annuncio';

  @override
  String get settings_advertLocationSubtitle =>
      'Includi la posizione nell\'annuncio';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Annuncio zero-hop automatico all\'aggiornamento GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Quando la posizione GPS cambia, invia un annuncio zero-hop (richiede la posizione nell\'annuncio).';

  @override
  String get settings_multiAck => 'ACK multipli';

  @override
  String get settings_multiAckSubtitle =>
      'Invia ACK aggiuntivi per una consegna migliore; usa più tempo di trasmissione';

  @override
  String get settings_telemetryModeUpdated => 'Modalità telemetria aggiornata';

  @override
  String get settings_actions => 'Azioni';

  @override
  String get settings_export => 'Esporta';

  @override
  String get settings_exportSubtitle =>
      'Esporta contatti e ripetitori come GPX';

  @override
  String get settings_deleteAllPaths => 'Elimina tutti i percorsi';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Cancella tutti i dati di percorso locali dai contatti. I percorsi sul nodo non verranno modificati.';

  @override
  String get settings_sendAdvertisement => 'Invia annuncio';

  @override
  String get settings_sendAdvertisementSubtitle => 'Trasmetti ora la presenza';

  @override
  String get settings_advertisementSent => 'Annuncio inviato';

  @override
  String get settings_syncTime => 'Sincronizza l\'ora';

  @override
  String get settings_syncTimeSubtitle =>
      'Imposta l\'orologio del dispositivo sull\'ora del telefono';

  @override
  String get settings_timeSynchronized => 'Ora sincronizzata';

  @override
  String get settings_refreshContacts => 'Aggiorna contatti';

  @override
  String get settings_refreshContactsSubtitle =>
      'Ricarica l\'elenco dei contatti dal dispositivo';

  @override
  String get settings_rebootDevice => 'Riavvia dispositivo';

  @override
  String get settings_rebootDeviceSubtitle => 'Riavvia il dispositivo MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Sei sicuro di voler riavviare il dispositivo? Sarai disconnesso.';

  @override
  String get settings_debug => 'Risoluzione dei problemi';

  @override
  String get settings_companionDebugLog => 'Registro di debug del companion';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Comandi, risposte e dati grezzi per protocolli BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Log di Debug dell\'App';

  @override
  String get settings_appDebugLogSubtitle =>
      'Messaggi di debug dell\'applicazione';

  @override
  String get settings_about => 'Informazioni';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) versione $version';
  }

  @override
  String get settings_aboutLegalese => '2026 Progetto open source MeshCore';

  @override
  String get settings_aboutDescription =>
      'Un client Flutter open source per i dispositivi MeshCore di rete mesh LoRa.';

  @override
  String get settings_aboutModDescription =>
      'La modifica «Advanced» si basa sull\'originale meshcore_open e introduce modifiche proposte nel repository dell\'applicazione originale oppure specifiche per l\'area di utilizzo e quindi non presentate come pull request.';

  @override
  String get settings_aboutModLink =>
      'Release su Github: \nhttps://github.com/HDDen/meshcore-open/releases \nGruppo della modifica su Telegram: \nhttps://t.me/mcoadvanced \nSito della modifica: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Dati di elevazione LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Nome';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'Nome della scheda';

  @override
  String get settings_infoStatus => 'Stato';

  @override
  String get settings_infoBattery => 'Batteria';

  @override
  String get settings_infoPublicKey => 'Chiave Pubblica';

  @override
  String get settings_infoContactsCount => 'Numero di contatti';

  @override
  String get settings_infoChannelCount => 'Numero di canali';

  @override
  String get settings_infoFirmware => 'Versione del firmware';

  @override
  String get settings_presets => 'Preset';

  @override
  String get settings_presetCustom => 'Personalizzato';

  @override
  String get settings_radioMatchWarning =>
      'Tutti i nodi con cui parli devono usare la stessa frequenza, larghezza di banda e SF. Il coding rate (CR) può essere diverso.';

  @override
  String get settings_frequency => 'Frequenza (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid => 'Frequenza non valida (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Larghezza di banda';

  @override
  String get settings_spreadingFactor => 'Fattore di diffusione';

  @override
  String get settings_codingRate => 'Tasso di Codifica';

  @override
  String get settings_txPower => 'Potenza TX (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min - $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Potenza TX non valida (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Ripetizione \"fuori dalla rete\"';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frequenza impostata su $freq MHz per la ripetizione fuori rete';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Permetti a questo dispositivo di ripetere i pacchetti di rete per gli altri.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'La ripetizione fuori rete richiede una frequenza di 433, 869.495 o 918 MHz';

  @override
  String settings_error(String message) {
    return 'Errore: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle => 'Ritardo di reinvio manuale';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Influisce anche sul meccanismo interno per eliminare le visualizzazioni duplicate dei messaggi in uscita';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Limita il payload in uscita dei canali, byte';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'Il limite considera il testo del messaggio più il nome del mittente. È stato osservato che, quando un messaggio supera un certo numero di byte, le conferme di ripetizione dei pacchetti smettono di essere trasmesse. Questo è particolarmente evidente con le connessioni BLE. La soglia approssimativa alla quale le conferme funzionano ancora è 139 byte. Per TCP/USB, questo limite è di circa 150 byte.';

  @override
  String get settings_quickAnswersTitle => 'Risposte rapide';

  @override
  String get settings_quickAnswersSubtitle =>
      'Un elenco di frasi disponibili come risposte rapide. Vengono assegnate a contatti/canali nelle rispettive impostazioni.';

  @override
  String get settings_quickAnswersAddText => 'Inserisci il testo';

  @override
  String get settings_quickAnswersEditText => 'Modifica risposta';

  @override
  String get settings_quickAnswersSelect => 'Abilita queste risposte';

  @override
  String get settings_quickAnswersExists => 'Esiste già';

  @override
  String get settings_quickAnswersNotAdded =>
      'Non hai ancora aggiunto risposte rapide per questa chat!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Invia alla selezione';

  @override
  String get appSettings_title => 'Impostazioni App';

  @override
  String get appSettings_appearance => 'Aspetto';

  @override
  String get appSettings_theme => 'Tema';

  @override
  String get appSettings_themeSystem => 'Predefinito del sistema';

  @override
  String get appSettings_themeLight => 'Chiaro';

  @override
  String get appSettings_themeDark => 'Scuro';

  @override
  String get appSettings_language => 'Lingua';

  @override
  String get appSettings_languageSystem => 'Predefinito del sistema';

  @override
  String get appSettings_languageEn => 'Inglese';

  @override
  String get appSettings_languageFr => 'Francese';

  @override
  String get appSettings_languageEs => 'Spagnolo';

  @override
  String get appSettings_languageDe => 'Tedesco';

  @override
  String get appSettings_languagePl => 'Polacco';

  @override
  String get appSettings_languageSl => 'Sloveno';

  @override
  String get appSettings_languagePt => 'Portoghese (Brasile)';

  @override
  String get appSettings_languageIt => 'Italiano';

  @override
  String get appSettings_languageZh => 'Cinese';

  @override
  String get appSettings_languageSv => 'Svedese';

  @override
  String get appSettings_languageNl => 'Olandese';

  @override
  String get appSettings_languageSk => 'Slovacco';

  @override
  String get appSettings_languageBg => 'Bulgaro';

  @override
  String get appSettings_languageRu => 'Russo';

  @override
  String get appSettings_languageUk => 'Ucraino';

  @override
  String get repeater_pathHashModeOption0 => '1 byte';

  @override
  String get repeater_pathHashModeOption1 => '2 byte';

  @override
  String get repeater_pathHashModeOption2 => '3 byte';

  @override
  String get repeater_pathHashModeOption3 => '4 byte';

  @override
  String get appSettings_enableMessageTracing =>
      'Abilita tracciamento messaggi';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Mostra metadati dettagliati su instradamento e tempi per i messaggi';

  @override
  String get appSettings_enableTimeSeconds =>
      'Mostra i secondi nelle informazioni del messaggio';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Mostra il pulsante per nascondere la tastiera';

  @override
  String get settings_pathHashModeHelper =>
      'Dimensione di ogni ID di nodo registrato nel percorso dei pacchetti flood inviati da questa radio: 1 byte (256 ID, fino a 64 salti), 2 byte (65.000 ID, fino a 32 salti), 3 byte (16 milioni di ID, fino a 21 salti). ID più grandi riducono le collisioni, ma i ripetitori con firmware precedente alla v1.14 scartano i pacchetti con ID a 2 o 3 byte.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Richiede il firmware $version o successivo';
  }

  @override
  String get appSettings_channelMinHops =>
      'Rinvia i messaggi di canale finché non attraversano abbastanza ripetitori';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Se il tuo messaggio non viene ascoltato al ritorno attraverso abbastanza ripetitori, invialo di nuovo. Usa più tempo di trasmissione.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Salti richiesti: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte',
      one: '1 volta',
    );
    return 'Rinvia fino a $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Conta anche i diversi ripetitori vicini';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Ripetitori vicini richiesti: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ripetitori vicini diversi',
      one: '1 ripetitore vicino',
    );
    return 'Considera il messaggio inviato quando $_temp0 lo ripetono, anche se non senti che prosegue oltre.';
  }

  @override
  String get appSettings_regionOnHopsLine =>
      'Regione accanto al numero di salti';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Mostra la regione di un messaggio di canale sulla stessa riga del numero di salti invece che sotto.';

  @override
  String get appSettings_notifications => 'Notifiche';

  @override
  String get appSettings_enableNotifications => 'Abilita Notifiche';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Ricevi notifiche per messaggi e annunci';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Permesso di notifica negato';

  @override
  String get appSettings_notificationsEnabled => 'Notifiche abilitate';

  @override
  String get appSettings_notificationsDisabled => 'Notifiche disattivate';

  @override
  String get appSettings_messageNotifications => 'Notifiche Messaggi';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Mostra notifica all\'arrivo di nuovi messaggi';

  @override
  String get appSettings_batteryOptimization => 'Attività in background';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Imposta MeshCore Open su \"Non ottimizzare\" nelle impostazioni della batteria per continuare a ricevere i messaggi in background';

  @override
  String get appSettings_channelMessageNotifications =>
      'Notifiche Messaggi Canale';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Mostra notifica all\'arrivo di messaggi nel canale';

  @override
  String get appSettings_advertisementNotifications =>
      'Notifiche degli annunci';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Mostra notifica quando vengono scoperti nuovi nodi';

  @override
  String get appSettings_messaging => 'Messaggi';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Cancella percorso al massimo dei tentativi';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Reimposta il percorso di contatto dopo 5 tentativi di invio falliti';

  @override
  String get appSettings_pathsWillBeCleared =>
      'I percorsi verranno cancellati dopo 5 tentativi falliti.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'I percorsi non verranno cancellati automaticamente.';

  @override
  String get appSettings_autoRouteRotation =>
      'Rotazione automatica del percorso';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Alterna tra i percorsi migliori e la modalità flood';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Rotazione automatica del percorso abilitata';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Rotazione automatica del percorso disabilitata';

  @override
  String get appSettings_maxRouteWeight =>
      'Massimo peso consentito per il percorso';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Il peso massimo che un percorso può accumulare grazie a consegne di successo.';

  @override
  String get appSettings_initialRouteWeight => 'Peso iniziale del percorso';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Peso di partenza per nuovi percorsi';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Aumento del peso del successo';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Peso aggiunto a un percorso dopo una consegna riuscita.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Riduzione del peso associato al fallimento';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Peso rimosso da un percorso dopo un tentativo di consegna fallito.';

  @override
  String get appSettings_maxMessageRetries =>
      'Numero massimo di tentativi di invio del messaggio';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Numero di tentativi di riprova prima di considerare un messaggio come fallito.';

  @override
  String get appSettings_battery => 'Batteria';

  @override
  String get appSettings_batteryChemistry => 'Chimica della batteria';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Impostazione per dispositivo ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Connetti a un dispositivo per scegliere';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_mapDisplay => 'Visualizzazione Mappa';

  @override
  String get appSettings_showRepeaters => 'Mostra Ripetitori';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Mostra i nodi ripetitori sulla mappa';

  @override
  String get appSettings_showChatNodes => 'Mostra Nodi Chat';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Mostra i nodi di chat sulla mappa';

  @override
  String get appSettings_showOtherNodes => 'Mostra altri nodi';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Mostra altri tipi di nodo sulla mappa';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Filtro Temporale';

  @override
  String get appSettings_timeFilterShowAll => 'Mostra tutti i nodi';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Mostra i nodi delle ultime $hours ore';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtro Tempo Mappa';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Mostra i nodi scoperti nel periodo:';

  @override
  String get appSettings_allTime => 'Tutto il tempo';

  @override
  String get appSettings_lastHour => 'Ultima ora';

  @override
  String get appSettings_last6Hours => 'Ultime 6 ore';

  @override
  String get appSettings_last24Hours => 'Ultime 24 ore';

  @override
  String get appSettings_lastWeek => 'Ultima settimana';

  @override
  String get appSettings_rasterTileSource => 'Sorgente tile raster';

  @override
  String get appSettings_stadiaEndpoint => 'Endpoint Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Chiave API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Obbligatoria per usare Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configurata: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Inserisci la chiave API di Stadia Maps. Questa app la usa per le richieste di tile raster.';

  @override
  String get appSettings_offlineMapCache => 'Cache Mappa Offline';

  @override
  String get appSettings_unitsTitle => 'Unità';

  @override
  String get appSettings_unitsMetric => 'Metrico (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperiale (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Nessun\'area selezionata';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Area selezionata (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Risoluzione dei problemi';

  @override
  String get appSettings_appDebugLogging => 'Registrazione Debug App';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Registra i messaggi di debug dell\'app per la risoluzione dei problemi';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Registrazione di debug dell\'app abilitata';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Registrazione di debug dell\'app disabilitata';

  @override
  String get contacts_title => 'Contatti';

  @override
  String get contacts_noContacts => 'Nessun contatto ancora';

  @override
  String get contacts_contactsWillAppear =>
      'I contatti appariranno quando i dispositivi si annunciano.';

  @override
  String get contacts_unread => 'Non letti';

  @override
  String get contacts_searchContactsNoNumber => 'Cerca contatti...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Cerca $number$str contatti...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Cerca $number$str preferiti...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Cerca $number$str utenti...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Cerca $number$str ripetitori...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Cerca $number$str server stanza...';
  }

  @override
  String get contacts_noUnreadContacts => 'Nessun contatto non letto';

  @override
  String get contacts_noContactsFound => 'Nessun contatto o gruppo trovato.';

  @override
  String get contacts_storageFull =>
      'Lo spazio di archiviazione dei contatti sul nodo è pieno. Non si possono aggiungere nuovi nodi finché non vengono rimossi dei contatti.';

  @override
  String get contacts_deleteContact => 'Elimina Contatto';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Eliminare $contactName dai contatti?';
  }

  @override
  String get contacts_removeFromContacts => 'Rimuovi dai contatti';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName passerà in Contatti scoperti. La cronologia della chat verrà eliminata.';
  }

  @override
  String get contacts_keepChatHistory => 'Mantieni la cronologia della chat';

  @override
  String get contacts_remove => 'Rimuovi';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Scoperti nelle vicinanze ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'I nodi che la tua radio sente ma che non hai ancora aggiunto sono elencati in Contatti scoperti';

  @override
  String get contacts_manageRepeater => 'Gestisci ripetitore';

  @override
  String get contacts_requestRegions => 'Richiedi le regioni';

  @override
  String get contacts_manageRoom => 'Gestisci server stanza';

  @override
  String get contacts_roomLogin => 'Accesso server stanza';

  @override
  String get contacts_openChat => 'Apri chat';

  @override
  String get contacts_editGroup => 'Modifica gruppo';

  @override
  String get contacts_deleteGroup => 'Elimina gruppo';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Eliminare \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Nuovo gruppo';

  @override
  String get contacts_newGroupDescription =>
      'Riunisce canali/contatti in una cartella';

  @override
  String get contacts_moreOptions => 'Ulteriori opzioni';

  @override
  String get contacts_searchOpen => 'Apri ricerca';

  @override
  String get contacts_searchClose => 'Chiudi ricerca';

  @override
  String get contacts_groupName => 'Nome gruppo';

  @override
  String get contacts_groupNameRequired => 'Il nome del gruppo è obbligatorio.';

  @override
  String get contacts_groupNameReserved => 'Questo nome del gruppo è riservato';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Il gruppo \"$name\" esiste già.';
  }

  @override
  String get contacts_filterContacts => 'Filtra i contatti...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Nessun contatto corrisponde al tuo filtro';

  @override
  String get contacts_noMembers => 'Nessun membro';

  @override
  String get contacts_lastSeenNow => 'Poco fa';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 ora';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours ore';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 giorno';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days giorni';
  }

  @override
  String get contact_info => 'Informazioni di Contatto';

  @override
  String get contact_settings => 'Impostazioni del contatto';

  @override
  String get contact_telemetry => 'Telemetria';

  @override
  String get contact_lastSeen => 'Ultimo accesso';

  @override
  String get contact_clearChat => 'Cancella chat';

  @override
  String get contact_clearChatConfirm => 'Eliminare i messaggi dalla chat?';

  @override
  String get contact_teleBase => 'Base di telemetria';

  @override
  String get contact_teleBaseSubtitle =>
      'Consenti la condivisione del livello della batteria e della telemetria di base';

  @override
  String get contact_teleLoc => 'Posizione telemetria';

  @override
  String get contact_teleLocSubtitle =>
      'Consenti la condivisione dei dati di posizione';

  @override
  String get contact_teleEnv => 'Ambiente di telemetria';

  @override
  String get contact_teleEnvSubtitle =>
      'Consenti la condivisione dei dati del sensore ambientale';

  @override
  String get channels_title => 'Canali';

  @override
  String get channels_noChannelsConfigured => 'Nessun canale configurato';

  @override
  String get channels_addPublicChannel => 'Aggiungi Canale Pubblico';

  @override
  String get channels_searchChannels => 'Cerca canali...';

  @override
  String get channels_noChannelsFound => 'Nessun canale trovato';

  @override
  String channels_channelIndex(int index) {
    return 'Canale $index';
  }

  @override
  String get channels_public => 'Pubblico';

  @override
  String channels_via(String path) {
    return 'tramite $path';
  }

  @override
  String get channels_private => 'Privato';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Unisciti a uno esistente';

  @override
  String get channels_addSectionCreate => 'Crea nuovo';

  @override
  String get channels_dragToReorder => 'Trascina per riordinare';

  @override
  String get channels_editChannel => 'Modifica canale';

  @override
  String get channels_muteChannel => 'Silenzia, tranne le menzioni';

  @override
  String get channels_unmuteChannel => 'Attiva notifiche canale';

  @override
  String get channels_deleteChannel => 'Elimina canale';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Eliminare \"$name\"? Non può essere annullato.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Impossibile eliminare il canale \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Canale \"$name\" eliminato';
  }

  @override
  String get channels_addChannel => 'Aggiungi canale';

  @override
  String get channels_channelIndexLabel => 'Indice canale';

  @override
  String get channels_channelName => 'Nome canale';

  @override
  String get channels_usePublicChannel => 'Usa il canale pubblico';

  @override
  String get channels_standardPublicPsk => 'PSK pubblico standard';

  @override
  String get channels_pskHex => 'PSK (esadecimale)';

  @override
  String get channels_generateRandomPsk => 'Genera una PSK casuale';

  @override
  String get channels_enterChannelName => 'Inserisci un nome per il canale';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK deve essere composto da 32 caratteri esadecimali.';

  @override
  String channels_channelAdded(String name) {
    return 'Canale \"$name\" aggiunto';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Modifica Canale $index';
  }

  @override
  String get channels_smazCompression => 'Compressione SMAZ';

  @override
  String get channels_cyr2latCompression => 'Compressione Cyr2Lat';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Sostituisce alcuni caratteri cirillici con caratteri latini durante l\'invio.';

  @override
  String get channels_mcotxtCompression => 'Compressione MCOtxt';

  @override
  String get channels_cyr2latSettingsHeading => 'Impostazioni Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Elenco delle sostituzioni';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Modifica la configurazione JSON delle sostituzioni dei caratteri';

  @override
  String get channels_cyr2latSettingsDialogHint =>
      'Mappa JSON delle sostituzioni';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON non corretto: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Canale \"$name\" aggiornato';
  }

  @override
  String get channels_changeWidgetColor => 'Colore del widget';

  @override
  String get channels_changeWidgetTextColor => 'Colore del testo del widget';

  @override
  String get channels_changeGroupEmpty => 'Qui per ora è vuoto';

  @override
  String get channels_allowOrderingInGroup =>
      'Consenti l\'ordinamento dei canali nel gruppo';

  @override
  String get settings_cyr2latProfileAdd => 'Aggiungi profilo Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nome profilo';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Il nome del profilo non può essere vuoto';

  @override
  String get settings_cyr2latProfileAdded => 'Profilo aggiunto con successo';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Profilo aggiornato con successo';

  @override
  String get settings_cyr2latProfileEdit => 'Modifica profilo Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Elimina profilo Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Profilo eliminato con successo';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Sei sicuro di voler eliminare il profilo \"$name\"?';
  }

  @override
  String get settings_mcmpTextLimit => 'Limite di incollamento del testo MCMP';

  @override
  String get settings_sendingDelayForCancellation =>
      'Ritardo di invio per annullamento';

  @override
  String get settings_useSendingDelay => 'Usa ritardo di invio';

  @override
  String get chat_cancelSend => 'annulla invio';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Considerare i messaggi di questi canali come sicuramente consegnati';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'I messaggi verso i canali elencati vengono inviati senza attendere la conferma del nodo e senza ritentativi.';

  @override
  String get channels_publicChannelAdded => 'Canale pubblico aggiunto';

  @override
  String get channels_sortBy => 'Ordina per';

  @override
  String get channels_sortManual => 'Manuale';

  @override
  String get channels_sortAZ => 'A-Z';

  @override
  String get channels_sortLatestMessages => 'Ultimi messaggi';

  @override
  String get channels_sortUnread => 'Non letto';

  @override
  String get channels_createPrivateChannel => 'Crea un Canale Privato';

  @override
  String get channels_createPrivateChannelDesc =>
      'Protetto da una chiave segreta.';

  @override
  String get channels_joinPrivateChannel => 'Unisciti a un Canale Privato';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Inserire manualmente una chiave segreta.';

  @override
  String get channels_joinPublicChannel => 'Unisciti al Canale Pubblico';

  @override
  String get channels_joinPublicChannelDesc =>
      'Chiunque può unirsi a questo canale.';

  @override
  String get channels_joinHashtagChannel => 'Unisciti a un Canale con Hashtag';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Chiunque può unirsi ai canali hashtag.';

  @override
  String get channels_scanQrCode => 'Scansiona un codice QR';

  @override
  String get channels_scanQrCodeComingSoon => 'Arriverà presto';

  @override
  String get channels_enterHashtag => 'Inserisci hashtag';

  @override
  String get channels_hashtagHint => 'es. #team';

  @override
  String get channels_hashtagMcoaHint =>
      'Le maiuscole e «_» sono supportate solo in MCOa';

  @override
  String channels_regionSetTo(String region) {
    return 'Regione: $region';
  }

  @override
  String get channels_regionNotSet => 'Regione: nessuna';

  @override
  String get channels_regionSelect_Title => 'Assegna una regione';

  @override
  String get channels_clearRegion => 'Cancella la regione';

  @override
  String get channels_regionDefaultSuffix => '(predefinita)';

  @override
  String get channels_regionRadioDefaultSuffix => '(predefinita della radio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Questa radio invia i flood senza regione nella sua regione predefinita: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'I messaggi flood di questo canale verranno inoltrati solo dai ripetitori della regione selezionata.';

  @override
  String get channels_regionEmpty => 'Ancora nessuna regione.';

  @override
  String get channels_manageRegions => 'Gestisci le regioni';

  @override
  String get chat_noMessages => 'Nessun messaggio ancora';

  @override
  String get chat_sendMessage => 'Invia messaggio';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Invia un messaggio a $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Invia un messaggio per iniziare';

  @override
  String get chat_originalMessageNotFound => 'Messaggio originale non trovato';

  @override
  String chat_replyingTo(String name) {
    return 'Risposta a $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Rispondi a $name';
  }

  @override
  String get chat_location => 'Posizione';

  @override
  String get chat_typeMessage => 'Digita un messaggio...';

  @override
  String get chat_futureTimestampWarning =>
      'L\'ora di questo messaggio è nel futuro, quindi l\'orologio del mittente potrebbe essere sbagliato. Viene mostrato nell\'ordine di arrivo.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Messaggio troppo lungo (massimo $maxBytes byte).';
  }

  @override
  String get chat_messageCopied => 'Messaggio copiato';

  @override
  String get chat_messageDeleted => 'Messaggio eliminato';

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
  String get chat_retryingMessage => 'Riprovo';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Attendi $seconds secondi prima di reinviare';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Riprova $current/$max';
  }

  @override
  String get chat_sendGif => 'Invia GIF';

  @override
  String get chat_shareMyLocation => 'Condividi la mia posizione';

  @override
  String get chat_noRadioLocation =>
      'La tua radio non ha una posizione impostata';

  @override
  String get chat_removeGif => 'Rimuovi GIF';

  @override
  String get chat_cancelReply => 'Annulla risposta';

  @override
  String get chat_receivedGif => 'GIF ricevuta';

  @override
  String get chat_reply => 'Rispondi';

  @override
  String get chat_addReaction => 'Aggiungi Reazione';

  @override
  String get chat_me => 'Io';

  @override
  String get emojiCategorySmileys => 'Faccine';

  @override
  String get emojiCategoryGestures => 'Gesti';

  @override
  String get emojiCategoryHearts => 'Cuori';

  @override
  String get emojiCategoryObjects => 'Oggetti';

  @override
  String get gifPicker_title => 'Scegli un GIF';

  @override
  String get gifPicker_searchHint => 'Cerca GIF...';

  @override
  String get gifPicker_poweredBy => 'Fornito da GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Nessun GIF trovato';

  @override
  String get gifPicker_failedLoad => 'Impossibile caricare i GIF';

  @override
  String get gifPicker_failedSearch => 'Ricerca delle GIF non riuscita';

  @override
  String get gifPicker_noInternet => 'Nessuna connessione internet';

  @override
  String get debugLog_appTitle => 'Log di Debug dell\'App';

  @override
  String get debugLog_bleTitle => 'Log di Debug BLE';

  @override
  String get debugLog_copyLog => 'Copia log';

  @override
  String get debugLog_clearLog => 'Cancella log';

  @override
  String get debugLog_copied => 'Log di debug copiato';

  @override
  String get debugLog_bleCopied => 'Log BLE copiato';

  @override
  String get debugLog_noEntries => 'Non ci sono ancora log di debug.';

  @override
  String get debugLog_enableInSettings =>
      'Abilita il logging di debug dell\'app nelle impostazioni';

  @override
  String get debugLog_frames => 'Frame';

  @override
  String get debugLog_rawLogRx => 'Log-RX grezzo';

  @override
  String get debugLog_noBleActivity => 'Nessuna attività BLE rilevata ancora.';

  @override
  String debugFrame_length(int count) {
    return 'Lunghezza del Frame: $count byte';
  }

  @override
  String debugFrame_command(String value) {
    return 'Comando: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Frame del messaggio di testo:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Chiave pubblica di destinazione: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Marca temporale: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flag: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Tipo di testo: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Semplice';

  @override
  String debugFrame_text(String text) {
    return '- Testo: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Dump esadecimale:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'salti',
      one: 'salto',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Rimuovi percorso';

  @override
  String get chat_noPathHistoryYet =>
      'Non c\'è ancora una cronologia del percorso.\nInvia un messaggio per scoprire i percorsi.';

  @override
  String get chat_pathCleared =>
      'Percorso cancellato. Il prossimo messaggio riscoprirà il percorso.';

  @override
  String get chat_fullPath => 'Percorso Completo';

  @override
  String get routing_title => 'Instradamento';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => 'Manuale';

  @override
  String get routing_modeAutoHint =>
      'Seleziona automaticamente il percorso migliore noto, ricorrendo al flood quando non ne è noto nessuno.';

  @override
  String get routing_modeFloodHint =>
      'Trasmette tramite ogni ripetitore. È il più affidabile, ma usa più airtime.';

  @override
  String get routing_modeManualHint =>
      'Invia sempre lungo il percorso esatto che hai definito.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Percorso attuale';

  @override
  String get routing_directNoHops =>
      'Diretto — nessun salto tramite ripetitore';

  @override
  String get routing_noPathYet =>
      'Nessun percorso ancora. Il prossimo messaggio userà il flood finché non viene scoperto un percorso.';

  @override
  String get routing_floodBroadcast => 'Trasmissione tramite ogni ripetitore';

  @override
  String get routing_editPath => 'Modifica percorso';

  @override
  String get routing_forgetPath => 'Dimentica percorso';

  @override
  String get routing_knownPaths => 'Percorsi noti';

  @override
  String get routing_knownPathsHint =>
      'Tocca un percorso per passare a quello.';

  @override
  String get routing_inUse => 'In uso';

  @override
  String get routing_qualityStrong => 'Primo salto forte';

  @override
  String get routing_qualityGood => 'Primo salto buono';

  @override
  String get routing_qualityFair => 'Primo salto discreto';

  @override
  String get routing_qualityWorked => 'Ha consegnato';

  @override
  String get routing_qualityFlood => 'Ricevuto via flood';

  @override
  String get routing_qualityUntested => 'Non testato';

  @override
  String routing_lastWorked(String when) {
    return 'ha funzionato $when';
  }

  @override
  String get routing_neverWorked => 'mai confermato';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes consegnati, $failures falliti';
  }

  @override
  String get routing_floodDelivery => 'Consegna flood';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Crea percorso';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count su 64 salti';
  }

  @override
  String get pathEditor_noHops =>
      'Nessun salto ancora. Tocca i ripetitori qui sotto per aggiungerli in ordine, oppure salva senza salti per inviare direttamente.';

  @override
  String get pathEditor_addHops => 'Aggiungi salti in ordine';

  @override
  String get pathEditor_searchRepeaters => 'Cerca ripetitori';

  @override
  String get pathEditor_advancedHex => 'Avanzato: percorso esadecimale grezzo';

  @override
  String get pathEditor_hexLabel => 'Prefissi esadecimali';

  @override
  String get pathEditor_hexHelper =>
      'Due caratteri esadecimali per ogni salto, separati da virgole.';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Non valido: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Massimo 64 salti';

  @override
  String get pathEditor_usePath => 'Utilizza questo percorso';

  @override
  String get pathEditor_removeHop => 'Rimuovi salto';

  @override
  String get pathEditor_unknownHop => 'Ripetitore sconosciuto';

  @override
  String get chat_pathSavedLocally =>
      'Salvato localmente. Connettiti per sincronizzare.';

  @override
  String get chat_pathDeviceConfirmed => 'Confermato dal dispositivo.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'Non ancora confermato dal dispositivo.';

  @override
  String get chat_type => 'Tipo';

  @override
  String get chat_path => 'Percorso';

  @override
  String get chat_viewPathOnMap => 'Mostra il percorso sulla mappa';

  @override
  String get chat_publicKey => 'Chiave pubblica';

  @override
  String get chat_compressOutgoingMessages => 'Comprimi messaggi in uscita';

  @override
  String get chat_floodForced => 'Flood (forzato)';

  @override
  String get chat_directForced => 'Diretto (forzato)';

  @override
  String chat_hopsForced(int count) {
    return '$count salti (forzati)';
  }

  @override
  String get chat_floodAuto => 'Flood (automatico)';

  @override
  String get chat_direct => 'Diretto';

  @override
  String get chat_poiShared => 'POI condiviso';

  @override
  String chat_unread(int count) {
    return 'Non letti: $count';
  }

  @override
  String get chat_markAsUnread => 'Segna come non letto';

  @override
  String get chat_newMessages => 'Nuovi messaggi';

  @override
  String get chat_today => 'Oggi';

  @override
  String get chat_yesterday => 'Ieri';

  @override
  String get chat_openLink => 'Apri il link?';

  @override
  String get chat_openLinkConfirmation =>
      'Vuoi aprire questo link nel tuo browser?';

  @override
  String get chat_open => 'Apri';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Impossibile aprire il link: $url';
  }

  @override
  String get chat_invalidLink => 'Formato di link non valido';

  @override
  String get map_title => 'Mappa nodi';

  @override
  String get map_searchHint => 'Cerca il nome o l\'ID del nodo';

  @override
  String get map_activity => 'Attività';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Recente';

  @override
  String get map_stale => 'Obsoleto';

  @override
  String get map_visible => 'Visibile';

  @override
  String get map_hidden => 'Nascosto';

  @override
  String get map_centerOnNode => 'Centra sul nodo';

  @override
  String get map_centerOnMe => 'Centra sulla mia posizione';

  @override
  String get map_details => 'Dettagli';

  @override
  String get map_noGps => 'Senza GPS';

  @override
  String get map_noResults => 'Nessun nodo corrispondente trovato.';

  @override
  String get map_lineOfSight => 'Linea di vista';

  @override
  String get map_losScreenTitle => 'Linea di vista';

  @override
  String get map_noNodesWithLocation => 'Nessun nodo con dati di posizione';

  @override
  String get map_noNodesLocationHint =>
      'Nessun nodo con una posizione recente. Amplia il filtro temporale o imposta la tua posizione nelle Impostazioni.';

  @override
  String get map_nodesNeedGps =>
      'I nodi devono condividere le loro coordinate GPS\nper apparire sulla mappa';

  @override
  String map_nodesCount(int count) {
    return 'Nodi: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pin: $count';
  }

  @override
  String get map_chat => 'Chat';

  @override
  String get map_repeater => 'Ripetitore';

  @override
  String get map_room => 'Stanza';

  @override
  String get map_sensor => 'Sensore';

  @override
  String get map_pinDm => 'Segnaposto (DM)';

  @override
  String get map_pinPrivate => 'Pin (Privato)';

  @override
  String get map_pinPublic => 'Pin (Pubblico)';

  @override
  String get map_lastSeen => 'Visto l\'ultima volta';

  @override
  String get map_disconnectConfirm =>
      'Sei sicuro di voler disconnetterti da questo dispositivo?';

  @override
  String get map_from => 'Da';

  @override
  String get map_source => 'Fonte';

  @override
  String get map_flags => 'Flag';

  @override
  String get map_type => 'Tipo';

  @override
  String get map_path => 'Percorso';

  @override
  String get map_location => 'Posizione';

  @override
  String get map_estLocation => 'Posizione stimata';

  @override
  String get map_publicKey => 'Chiave pubblica';

  @override
  String get map_publicKeyPrefixHint => 'es. ab12';

  @override
  String get map_shareMarkerHere => 'Condividi segnaposto qui';

  @override
  String get map_setAsMyLocation => 'Imposta come la mia posizione';

  @override
  String get map_pinLabel => 'Etichetta pin';

  @override
  String get map_label => 'Etichetta';

  @override
  String get map_labelUpdateHint =>
      'Usando la stessa etichetta di prima, il segnaposto verrà aggiornato per i destinatari che usano MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Punto di interesse';

  @override
  String get map_sendToContact => 'Invia a contatto';

  @override
  String get map_sendToChannel => 'Invia al canale';

  @override
  String get map_noChannelsAvailable => 'Nessun canale disponibile';

  @override
  String get map_publicLocationShare => 'Condivisione pubblica della posizione';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Stai per condividere una posizione in $channelLabel. Questo canale è pubblico e chiunque abbia la PSK può vederlo.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Connettiti a un dispositivo per condividere i segnaposti';

  @override
  String get map_filterNodes => 'Filtra nodi';

  @override
  String get map_nodeTypes => 'Tipi di nodo';

  @override
  String get map_chatNodes => 'Nodi chat';

  @override
  String get map_repeaters => 'Ripetitori';

  @override
  String get map_otherNodes => 'Altri nodi';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Sovrapposizioni chiave ripetitore';

  @override
  String get map_keyPrefix => 'Prefisso chiave';

  @override
  String get map_filterByKeyPrefix => 'Filtra per prefisso chiave';

  @override
  String get map_publicKeyPrefix => 'Prefisso chiave pubblica';

  @override
  String get map_markers => 'Segnaposti';

  @override
  String get map_showSharedMarkers => 'Mostra segnaposti condivisi';

  @override
  String get map_showGuessedLocations => 'Mostra le posizioni stimate dei nodi';

  @override
  String get map_clusterNodes => 'Raggruppa i nodi vicini';

  @override
  String get map_groupChip => 'Raggruppa';

  @override
  String get map_clusterNodesSubtitle =>
      'Quando si riduce lo zoom, mostra i nodi vicini come un unico cerchio numerato';

  @override
  String get map_showDiscoveryContacts => 'Mostra i contatti scoperti';

  @override
  String get map_guessedLocation => 'Posizione stimata';

  @override
  String get map_lastSeenTime => 'Visto l\'ultima volta';

  @override
  String get map_sharedPin => 'Pin condiviso';

  @override
  String get map_sharedAt => 'Condiviso';

  @override
  String get map_joinRoom => 'Unisciti alla stanza';

  @override
  String get map_manageRepeater => 'Gestisci ripetitore';

  @override
  String get map_manageServer => 'Gestisci server';

  @override
  String get map_tapToAdd =>
      'Tocca i nodi o inserisci qui un hash per aggiungerli al percorso.';

  @override
  String get map_runTrace => 'Esegui tracciamento percorso';

  @override
  String get map_runTraceWithReturnPath => 'Ritorna lungo lo stesso percorso.';

  @override
  String get map_removeLast => 'Rimuovi ultimo';

  @override
  String get map_pathTraceCancelled => 'Tracciamento del percorso annullato.';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'Il percorso deve terminare con il ripetitore di destinazione.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Avvia';

  @override
  String get map_wardriveStop => 'Ferma';

  @override
  String get map_wardriveZeroHopDiscovery => 'Rilevamento senza hop';

  @override
  String get map_wardriveDiscoverySent =>
      'Richiesta di wardrive discovery inviata.';

  @override
  String get map_wardriveUploadCancelled => 'Caricamento wardrive annullato.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive discovery non riuscito: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Richieste: $requests  Risposte: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Ultima richiesta: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'GPS del telefono: non ancora aggiornato';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'GPS del telefono: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'GPS del telefono: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Ancora nessuna risposta di discovery.';

  @override
  String get map_wardriveDataTooltip => 'Dati wardrive';

  @override
  String get map_wardriveUploadData => 'Carica i dati';

  @override
  String get map_wardriveManageUploadSites =>
      'Gestione dei siti di caricamento';

  @override
  String get map_wardriveAutoUpload => 'Caricamento automatico';

  @override
  String get map_wardriveReUpload => 'Carica di nuovo';

  @override
  String get map_wardriveScreenWakelock => 'Mantieni lo schermo attivo';

  @override
  String get map_wardriveExport => 'Esporta';

  @override
  String get map_wardriveImport => 'Importa';

  @override
  String get map_wardriveAutoDiscovery => 'Discovery automatico';

  @override
  String get map_wardriveSecondsSuffix => 's';

  @override
  String get map_wardriveSamplesNoNew => 'Nessun nuovo campione da caricare';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Campioni salvati: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Discovery automatico: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Salvataggio del campione: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Celle di copertura: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Dettaglio della copertura';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Scegli la dimensione dei blocchi di copertura (dimensione = lato del blocco):';

  @override
  String get map_wardriveCoverageRegional => 'Regionale';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 km (precisione 4)';

  @override
  String get map_wardriveCoverageCity => 'Livello città';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 km (precisione 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Quartiere';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle =>
      '~1,2 km (precisione 6)';

  @override
  String get map_wardriveCoverageStreet => 'Livello strada';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 m (precisione 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Livello edificio';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 m (precisione 8)';

  @override
  String get map_wardriveAutoUploadEnabled =>
      'Caricamento automatico attivato.';

  @override
  String get map_wardriveAutoUploadDisabled =>
      'Caricamento automatico disattivato.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Nessun campione wardrive da caricare.';

  @override
  String get map_wardriveUploadingSamples => 'Caricamento dei campioni...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Caricamento su $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Lotto $current di $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Invio di $sent su $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Destinazione: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection =>
      'In attesa della connessione';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Connessione stabilita, caricamento';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Dati caricati, il server li sta elaborando';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Il server ha elaborato i dati, risposta $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'Il caricamento ha superato il timeout; contrassegnato come inviato per questo sito';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Errore del server $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Errore di caricamento: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Caricamento wardrive non riuscito: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Caricamento completato';

  @override
  String get map_wardriveUploadResults => 'Risultati del caricamento';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return 'Campioni caricati: $count';
  }

  @override
  String get map_wardriveSelectUploadSites =>
      'Seleziona i siti su cui caricare:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Nessun sito di caricamento configurato';

  @override
  String get map_wardriveAddSite => 'Aggiungi sito';

  @override
  String get map_wardriveUploadSitesUpdated =>
      'Siti di caricamento aggiornati.';

  @override
  String get map_wardriveAddUploadSite => 'Aggiungi sito di caricamento';

  @override
  String get map_wardriveEditUploadSite => 'Modifica sito di caricamento';

  @override
  String get map_wardriveNameLabel => 'Nome';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize =>
      'Dimensione del lotto di caricamento';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Usa un valore da $min a $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess =>
      'Considera il timeout come successo';

  @override
  String get map_wardriveNameRequired => 'Il nome è obbligatorio';

  @override
  String get map_wardriveNameExists => 'Il nome esiste già';

  @override
  String get map_wardriveValidUrlRequired => 'È necessario un URL valido';

  @override
  String get map_wardriveDeleteSite => 'Elimina sito';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return 'Eliminare «$name»?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Nessun campione wardrive da esportare.';

  @override
  String get map_wardriveExportShareText =>
      'campioni wardrive di meshcore-open';

  @override
  String get map_wardriveSamplesExported =>
      'Campioni wardrive esportati in un file JSON.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Esportazione wardrive non riuscita: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Importa campioni wardrive';

  @override
  String get map_wardriveImportHint => 'Incolla qui il JSON wardrive esportato';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Nessun nuovo campione wardrive importato.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Campioni wardrive importati: $count.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Importazione wardrive non riuscita: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear =>
      'Nessun campione wardrive da cancellare.';

  @override
  String get map_wardriveClearSamplesTitle => 'Cancellare i campioni wardrive?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Verranno eliminati $count campioni salvati da questo dispositivo.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Campioni wardrive cancellati.';

  @override
  String get map_wardriveRepNoLocation =>
      'Il ripetitore non ha fornito la sua posizione';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Attendi $seconds secondi prima di riprovare';
  }

  @override
  String get map_wardriveFollowMe => 'Segui la mia posizione';

  @override
  String get map_wardriveDeleteBlock => 'Elimina blocco';

  @override
  String get map_wardriveInBackground => 'Esegui in background';

  @override
  String get map_wardriveContinuousGPS => 'Posizione GPS continua';

  @override
  String get map_wardriveShowRepeaterCoverage =>
      'Mostra i blocchi di copertura';

  @override
  String get map_wardriveHideRepeaterCoverage =>
      'Nascondi i blocchi di copertura';

  @override
  String get mapCache_title => 'Cache mappa offline';

  @override
  String get mapCache_selectAreaFirst =>
      'Seleziona prima un\'area da memorizzare nella cache.';

  @override
  String get mapCache_noTilesToDownload =>
      'Nessun tile da scaricare per questa area';

  @override
  String get mapCache_downloadTilesTitle => 'Scarica tessere';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Scarica $count tile per l\'uso offline?';
  }

  @override
  String get mapCache_downloadAction => 'Scarica';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Tessere memorizzate nella cache: $count';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Tessere memorizzate nella cache $downloaded ($failed fallite)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Cancella cache offline';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Eliminare tutte le tile di mappa memorizzate nella cache?';

  @override
  String get mapCache_offlineCacheCleared => 'Cache offline eliminata';

  @override
  String get mapCache_noAreaSelected => 'Nessun\'area selezionata';

  @override
  String get mapCache_cacheArea => 'Area cache';

  @override
  String get mapCache_useCurrentView => 'Utilizza la visualizzazione corrente';

  @override
  String get mapCache_zoomRange => 'Intervallo zoom';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Tessere stimate: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Scaricati $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Scarica tessere';

  @override
  String get mapCache_clearCacheButton => 'Svuota cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Download falliti: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Tessere nella cache';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Riepilogo delle tessere nella cache';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'I download offline in blocco sono disattivati per $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'I download offline in blocco per $source sono disattivati in questa configurazione dell\'app.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Fonte: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Tessere nella cache per la fonte: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Nella cache nell\'area/zoom selezionato: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Dimensione approssimativa della cache: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'N $north, S $south, E $east, O $west';
  }

  @override
  String get time_justNow => 'Proprio ora';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minuti fa';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h fa';
  }

  @override
  String time_daysAgo(int days) {
    return '$days giorni fa';
  }

  @override
  String get time_hour => 'ora';

  @override
  String get time_hours => 'ore';

  @override
  String get time_day => 'giorno';

  @override
  String get time_days => 'giorni';

  @override
  String get time_week => 'settimana';

  @override
  String get time_weeks => 'settimane';

  @override
  String get time_month => 'mese';

  @override
  String get time_months => 'mesi';

  @override
  String get time_minutes => 'minuti';

  @override
  String get time_allTime => 'Sempre';

  @override
  String get dialog_disconnect => 'Disconnetti';

  @override
  String get dialog_disconnectConfirm =>
      'Sei sicuro di voler disconnetterti da questo dispositivo?';

  @override
  String get login_repeaterLogin => 'Accesso ripetitore';

  @override
  String get login_roomLogin => 'Accesso server stanza';

  @override
  String get login_password => 'Password';

  @override
  String get login_enterPassword => 'Inserisci password';

  @override
  String get login_showPassword => 'Mostra password';

  @override
  String get login_hidePassword => 'Nascondi password';

  @override
  String get login_savePassword => 'Salva password';

  @override
  String get login_savePasswordSubtitle =>
      'La password verrà memorizzata in modo sicuro su questo dispositivo.';

  @override
  String get login_repeaterDescription =>
      'La password amministratore consente di accedere alle impostazioni e alla CLI. Una password ospite (o un campo vuoto) consente solo di visualizzare lo stato.';

  @override
  String get login_roomDescription =>
      'Inserisci la password della stanza per l\'accesso come ospite o amministratore.';

  @override
  String get login_advanced => 'Avanzate';

  @override
  String get login_routing => 'Instradamento';

  @override
  String get login_routingMode => 'Modalità di routing';

  @override
  String get login_autoUseSavedPath => 'Automatico (usa il percorso salvato)';

  @override
  String get login_forceFloodMode => 'Modalità flood forzata';

  @override
  String get login_managePaths => 'Gestisci percorsi';

  @override
  String get login_login => 'Accedi';

  @override
  String login_attempt(int current, int max) {
    return 'Prova $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Accesso fallito: $error';
  }

  @override
  String get login_failedMessage =>
      'Accesso fallito. La password non è corretta oppure il ripetitore non è raggiungibile.';

  @override
  String get common_reload => 'Ricarica';

  @override
  String get common_clearSearch => 'Cancella ricerca';

  @override
  String get path_currentPathLabel => 'Percorso corrente';

  @override
  String get path_noRepeatersFound =>
      'Non sono stati trovati ripetitori o server stanza.';

  @override
  String get repeater_management => 'Gestione ripetitori';

  @override
  String get room_management => 'Gestione server stanza';

  @override
  String get repeater_guest => 'Informazioni sul ripetitore';

  @override
  String get room_guest => 'Informazioni sul server';

  @override
  String get repeater_managementTools => 'Strumenti di gestione';

  @override
  String get repeater_guestTools => 'Strumenti per gli ospiti';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'OSPITE';

  @override
  String get repeater_status => 'Stato';

  @override
  String get repeater_statusSubtitle =>
      'Visualizza lo stato, le statistiche e i vicini del ripetitore';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Visualizza i dati di telemetria dei sensori e le statistiche di sistema';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Invia comandi al ripetitore';

  @override
  String get repeater_neighbors => 'Vicini';

  @override
  String get repeater_neighborsSubtitle => 'Visualizza vicini Zero Hop.';

  @override
  String get repeater_settings => 'Impostazioni';

  @override
  String get repeater_settingsSubtitle =>
      'Configura i parametri del ripetitore';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Sincronizzazione dell\'orologio dopo il login';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Invia automaticamente il comando \"clock sync\" dopo un login riuscito.';

  @override
  String get repeater_statusTitle => 'Stato del ripetitore';

  @override
  String get repeater_routingMode => 'Modalità di routing';

  @override
  String get repeater_refresh => 'Aggiorna';

  @override
  String get repeater_statusRequestTimeout => 'Richiesta stato scaduta.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Errore nel caricamento dello stato: $error';
  }

  @override
  String get repeater_systemInformation => 'Informazioni di sistema';

  @override
  String get repeater_battery => 'Batteria';

  @override
  String get repeater_clockAtLogin => 'Orologio (all\'accesso)';

  @override
  String get repeater_uptime => 'Tempo di attività';

  @override
  String get repeater_queueLength => 'Lunghezza coda';

  @override
  String get repeater_debugFlags => 'Flag di debug';

  @override
  String get repeater_radioStatistics => 'Statistiche radio';

  @override
  String get repeater_lastRssi => 'Ultimo RSSI';

  @override
  String get repeater_lastSnr => 'Ultimo SNR';

  @override
  String get repeater_noiseFloor => 'Rumore di fondo';

  @override
  String get repeater_txAirtime => 'Tempo di trasmissione TX';

  @override
  String get repeater_rxAirtime => 'Tempo di trasmissione RX';

  @override
  String get repeater_chanUtil => 'Utilizzo del canale';

  @override
  String get repeater_packetStatistics => 'Statistiche pacchetti';

  @override
  String get repeater_sent => 'Inviato';

  @override
  String get repeater_received => 'Ricevuto';

  @override
  String get repeater_duplicates => 'Duplicati';

  @override
  String get repeater_packetErrors => 'Errori dei pacchetti';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days giorni ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Totale: $total, Flood: $flood, Diretto: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Totale: $total, Flood: $flood, Diretto: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Diretto: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Totale: $total';
  }

  @override
  String get repeater_settingsTitle => 'Impostazioni Ripetitore';

  @override
  String get repeater_basicSettings => 'Impostazioni di Base';

  @override
  String get repeater_repeaterName => 'Nome Ripetitore';

  @override
  String get repeater_repeaterNameHelper =>
      'Nome visualizzato per questo ripetitore';

  @override
  String get repeater_adminPassword => 'Password amministratore';

  @override
  String get repeater_adminPasswordHelper => 'Password per accesso completo';

  @override
  String get repeater_guestPassword => 'Password ospite';

  @override
  String get repeater_guestPasswordHelper =>
      'Password per accesso in sola lettura';

  @override
  String get repeater_radioSettings => 'Impostazioni Radio';

  @override
  String get repeater_frequencyMhz => 'Frequenza (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'Potenza TX';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Larghezza di banda';

  @override
  String get repeater_spreadingFactor => 'Fattore di diffusione';

  @override
  String get repeater_codingRate => 'Tasso di Codifica';

  @override
  String get repeater_locationSettings => 'Impostazioni posizione';

  @override
  String get repeater_latitude => 'Latitudine';

  @override
  String get repeater_latitudeHelper => 'Grado decimale (ad esempio, 37.7749)';

  @override
  String get repeater_longitude => 'Longitudine';

  @override
  String get repeater_longitudeHelper =>
      'Grado decimale (ad esempio, -122,4194)';

  @override
  String get repeater_features => 'Caratteristiche';

  @override
  String get repeater_packetForwarding => 'Inoltro pacchetti';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Abilita il ripetitore per inoltrare i pacchetti';

  @override
  String get repeater_guestAccess => 'Accesso ospite';

  @override
  String get repeater_guestAccessSubtitle =>
      'Consenti l\'accesso ospite in sola lettura';

  @override
  String get repeater_privacyMode => 'Modalità Privacy';

  @override
  String get repeater_privacyModeSubtitle =>
      'Nascondi nome/posizione negli annunci';

  @override
  String get repeater_advertisementSettings => 'Impostazioni annuncio';

  @override
  String get repeater_localAdvertInterval => 'Intervallo annuncio locale';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minuti';
  }

  @override
  String get repeater_floodAdvertInterval => 'Intervallo annuncio flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours ore';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Intervallo annuncio crittografato';

  @override
  String get repeater_dangerZone => 'Zona Pericolosa';

  @override
  String get repeater_rebootRepeater => 'Riavvia Ripetitore';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Riavvia il dispositivo ripetitore';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Sei sicuro di voler riavviare questo ripetitore?';

  @override
  String get repeater_regenerateIdentityKey => 'Rigenera Chiave Identità';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Genera una nuova coppia di chiavi pubblica/privata';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Questo genererà una nuova identità per il ripetitore. Procedere?';

  @override
  String get repeater_eraseFileSystem => 'Elimina File System';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formatta il file system del ripetitore';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'ATTENZIONE: Ciò cancellerà tutti i dati sul ripetitore. Non può essere annullato!';

  @override
  String get repeater_eraseSerialOnly =>
      'La cancellazione è disponibile solo tramite console seriale.';

  @override
  String repeater_commandSent(String command) {
    return 'Comando inviato: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Errore nell\'invio del comando: $error';
  }

  @override
  String get repeater_confirm => 'Conferma';

  @override
  String get repeater_settingsSaved => 'Impostazioni salvate con successo';

  @override
  String get repeater_rxGain => 'Aumento del guadagno RX';

  @override
  String get repeater_rxGainHelper =>
      'Maggiore sensibilità, maggiore assorbimento di corrente (solo per SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Aggiorna il guadagno RX aumentato';

  @override
  String get repeater_multiAcks => 'ACK multipli';

  @override
  String get repeater_multiAcksSubtitle =>
      'Conferma la ricezione dei messaggi attraverso più percorsi per una consegna migliore.';

  @override
  String get repeater_refreshMultiAcks => 'Aggiorna ACK multipli';

  @override
  String get repeater_networkHealth => 'Salute della rete';

  @override
  String get repeater_loopDetect => 'Rilevamento di cicli';

  @override
  String get repeater_loopDetectHelper =>
      'Scarta i pacchetti flood che sembrano loop di instradamento';

  @override
  String get repeater_loopDetectOff => 'Disattivato';

  @override
  String get repeater_loopDetectMinimal => 'Minimo';

  @override
  String get repeater_loopDetectModerate => 'Moderato';

  @override
  String get repeater_loopDetectStrict => 'Rigido';

  @override
  String get repeater_dutyCycle => 'Ciclo di lavoro';

  @override
  String get repeater_dutyCycleHelper =>
      'Percentuale massima del tempo di trasmissione';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informazioni sull\'operatore';

  @override
  String get repeater_ownerInfoHelper =>
      'Metadati pubblici per questo ripetitore';

  @override
  String get repeater_refreshOwnerInfo =>
      'Aggiorna le informazioni sull\'operatore';

  @override
  String get repeater_floodMax => 'Numero massimo di salti flood';

  @override
  String get repeater_floodMaxHelper =>
      'Numero massimo di salti che un pacchetto flood può percorrere (0-64)';

  @override
  String get repeater_advancedSettings => 'Avanzato';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Manopole di regolazione per operatori esperti';

  @override
  String get repeater_pathHashMode => 'Modalità di hashing del percorso';

  @override
  String get repeater_pathHashModeHelper =>
      'Dimensione dell’ID di questo ripetitore nei percorsi degli annunci che invia: 1 byte (256 ID, fino a 64 salti), 2 byte (65 mila ID, fino a 32 salti), 3 byte (16 milioni di ID, fino a 21 salti). Non influisce sull’inoltro: i ripetitori con v1.14 o successiva inoltrano tutte le dimensioni, ma i firmware precedenti scartano i pacchetti con ID di 2 o 3 byte.';

  @override
  String get repeater_keySettings => 'Modifica le chiavi di identità';

  @override
  String get repeater_keySettingsSubtitle =>
      'Modifica la coppia di chiavi pubblica/privata';

  @override
  String get repeater_prvKey => 'Chiave privata';

  @override
  String get repeater_prvKeyHelper =>
      'Una nuova chiave privata, una stringa esadecimale di 128 caratteri.';

  @override
  String get repeater_generatePrvKey => 'Genera una coppia di chiavi casuale';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Interrompi la ricerca della coppia di chiavi';

  @override
  String get repeater_pubKey => 'Chiave pubblica';

  @override
  String get repeater_pubKeyHelper =>
      'Questa è la chiave pubblica corrispondente alla chiave privata generata. Non può essere impostata direttamente.';

  @override
  String get repeater_pubKeyPrefix => 'Prefisso desiderato';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Cerca una chiave pubblica che inizi con queste cifre esadecimali. Tentativi previsti: $tries.';
  }

  @override
  String get repeater_txDelay => 'Ritardo TX flood';

  @override
  String get repeater_txDelayHelper =>
      'Intervallo di ritrasmissione per il traffico flood, come moltiplicatore del tempo di trasmissione del pacchetto (da 0 a 2, predefinito 0,5). Un valore più alto significa meno collisioni, ma una consegna più lenta.';

  @override
  String get repeater_directTxDelay => 'Ritardo TX diretto';

  @override
  String get repeater_directTxDelayHelper =>
      'Intervallo di ritrasmissione per il traffico diretto (non flood), come moltiplicatore del tempo di trasmissione del pacchetto (da 0 a 2, predefinito 0,3).';

  @override
  String get repeater_intThresh => 'Soglia di interferenza';

  @override
  String get repeater_intThreshHelper =>
      'Soglia passata alla calibrazione del rumore di fondo della radio, in modo che rifiuti le interferenze superiori a questo livello. 0 disabilita – aumentala solo se si verificano errori RX in una banda rumorosa.';

  @override
  String get repeater_agcResetInterval => 'Intervallo di ripristino di AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Ogni quanto reimpostare il controllo automatico del guadagno della radio per uscire da uno stato di guadagno bloccato. Secondi, arrotondati per difetto a un multiplo di 4. 0 disattiva le reimpostazioni periodiche.';

  @override
  String get repeater_actionsTitle => 'Azioni';

  @override
  String get repeater_sendAdvert => 'Inviare un annuncio flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Trasmettere un annuncio flood attraverso la rete';

  @override
  String get repeater_sendAdvertZeroHop => 'Invia annuncio Zero Hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Trasmettere un annuncio a un solo salto (senza ripetitori)';

  @override
  String get repeater_clockSync => 'Sincronizza l\'orologio ora';

  @override
  String get repeater_clockSyncSubtitle =>
      'Imposta l\'ora del tuo telefono sul ripetitore.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action ha avuto successo';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action non riuscita: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Impostazioni salvate — riavviare il ripetitore per applicare le modifiche';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Alcune impostazioni non sono state salvate: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Errore durante il salvataggio delle impostazioni: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Aggiorna Impostazioni Base';

  @override
  String get repeater_refreshRadioSettings => 'Aggiorna le Impostazioni Radio';

  @override
  String get repeater_refreshTxPower => 'Aggiorna potenza TX';

  @override
  String get repeater_refreshPacketForwarding =>
      'Aggiorna l\'inoltro pacchetti';

  @override
  String get repeater_refreshGuestAccess => 'Aggiorna Accesso Ospite';

  @override
  String get repeater_refreshPrivacyMode => 'Aggiorna Modalità Privacy';

  @override
  String get repeater_refreshAll => 'Aggiorna tutto';

  @override
  String get repeater_settingsNotLoaded =>
      'Le impostazioni non sono ancora state caricate da questo ripetitore.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Alcune impostazioni non sono state caricate. Usa i pulsanti di aggiornamento per riprovare.';

  @override
  String repeater_refreshed(String label) {
    return '$label aggiornato';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Errore durante il ricaricamento di $label';
  }

  @override
  String get repeater_cliTitle => 'CLI del ripetitore';

  @override
  String get repeater_debugNextCommand => 'Debug del prossimo comando';

  @override
  String get repeater_commandHelp => 'Guida ai comandi';

  @override
  String get repeater_clearHistory => 'Cancella Cronologia';

  @override
  String get repeater_noCommandsSent => 'Nessun comando inviato ancora';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Digita un comando qui sotto o usa comandi rapidi';

  @override
  String get repeater_enterCommandHint => 'Inserisci comando...';

  @override
  String get repeater_previousCommand => 'Comando precedente';

  @override
  String get repeater_nextCommand => 'Prossimo comando';

  @override
  String get repeater_enterCommandFirst => 'Inserisci un comando prima';

  @override
  String get repeater_cliCommandFrameTitle => 'Frame del comando CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Errore: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Ottieni Nome';

  @override
  String get repeater_cliQuickGetRadio => 'Ottieni Radio';

  @override
  String get repeater_cliQuickGetTx => 'Ottieni TX';

  @override
  String get repeater_cliQuickNeighbors => 'Vicini';

  @override
  String get repeater_cliQuickVersion => 'Versione';

  @override
  String get repeater_cliQuickAdvertise => 'Annuncia';

  @override
  String get repeater_cliQuickClock => 'Orologio';

  @override
  String get repeater_cliQuickClockSync => 'Sincronizza orologio';

  @override
  String get repeater_cliQuickDiscovery => 'Scopri vicini';

  @override
  String get repeater_cliHelpAdvert => 'Invia un pacchetto di annuncio';

  @override
  String get repeater_cliHelpReboot =>
      'Riavvia il dispositivo. (nota, potresti ottenere \'Timeout\' che è normale)';

  @override
  String get repeater_cliHelpClock =>
      'Mostra l\'ora corrente secondo l\'orologio del dispositivo.';

  @override
  String get repeater_cliHelpPassword =>
      'Imposta una nuova password di amministratore per il dispositivo.';

  @override
  String get repeater_cliHelpVersion =>
      'Mostra la versione del dispositivo e la data di compilazione del firmware.';

  @override
  String get repeater_cliHelpClearStats =>
      'Azzera vari contatori delle statistiche.';

  @override
  String get repeater_cliHelpSetAf =>
      'Imposta il fattore di tempo di trasmissione.';

  @override
  String get repeater_cliHelpSetTx =>
      'Imposta la potenza di trasmissione LoRa in dBm (riavvia per applicare).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Abilita o disabilita il ruolo del ripetitore per questo nodo.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Server stanza) Se \'on\', allora l\'accesso con una password vuota sarà consentito, ma non sarà possibile pubblicare nella stanza. (solo lettura).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Imposta il numero massimo di salti per i pacchetti flood in entrata (se >= max, il pacchetto non viene inoltrato)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Imposta il Limite di Interferenza (in dB). Il valore predefinito è 14. Imposta su 0 per disabilitare il rilevamento delle interferenze del canale.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Imposta l\'intervallo per resettare il controllore Automatico del Guadagno. Imposta su 0 per disabilitare.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Abilita o disabilita la funzione \'ACK doppi\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Imposta l\'intervallo del timer in minuti per inviare un pacchetto di annuncio locale (zero-hop). Imposta su 0 per disabilitare.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Imposta l\'intervallo del timer in ore per inviare un pacchetto di annuncio flood. Imposta su 0 per disabilitare.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Imposta/aggiorna la password dell\'ospite. (per ripetitori, gli accessi degli ospiti possono inviare la richiesta \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Imposta il nome dell\'annuncio.';

  @override
  String get repeater_cliHelpSetLat =>
      'Imposta la latitudine dell\'annuncio sulla mappa. (gradi decimali)';

  @override
  String get repeater_cliHelpSetLon =>
      'Imposta la longitudine dell\'annuncio sulla mappa. (gradi decimali)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Imposta completamente nuovi parametri radio e li salva nelle preferenze. Richiede un comando \"reboot\" per l\'applicazione.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Imposta la base (sperimentale; deve essere > 1 per avere effetto) per applicare un leggero ritardo ai pacchetti ricevuti, in base alla forza del segnale/punteggio. Imposta a 0 per disabilitare.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Imposta un fattore moltiplicativo sul tempo di trasmissione dei pacchetti in modalità flood e su un sistema a slot casuali, per ritardarne l\'inoltro (riducendo la probabilità di collisioni).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Come txdelay, ma per applicare un ritardo casuale all\'inoltro dei pacchetti in modalità diretta.';

  @override
  String get repeater_cliHelpSetBridgeEnabled =>
      'Abilita/disabilita il bridge.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Imposta il ritardo prima di ritrasmettere i pacchetti.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Scegli se il bridge ritrasmette i pacchetti ricevuti o trasmessi.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Imposta la velocità di trasmissione per i ponti rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Imposta il segreto per i ponti espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Imposta un fattore personalizzato per regolare la tensione della batteria riportata (supportato solo su alcune schede).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Imposta parametri radio temporanei per il numero specificato di minuti, per poi tornare ai parametri radio originali. (non salva nelle preferenze).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifica l\'ACL. Rimuove l\'entrata corrispondente (per prefisso di pubkey) se \"permissions\" è zero. Aggiunge una nuova entrata se il pubkey-hex ha lunghezza completa e non è attualmente nell\'ACL. Aggiorna l\'entrata per corrispondenza del prefisso di pubkey. I bit di permesso variano per ogni ruolo di firmware, ma i 2 bit meno significativi sono: 0 (Ospite), 1 (solo lettura), 2 (lettura/scrittura), 3 (Amministratore)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Mostra il tipo di bridge: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Avvia registrazione pacchetti nel file system.';

  @override
  String get repeater_cliHelpLogStop =>
      'Interrompi la registrazione dei pacchetti al file system.';

  @override
  String get repeater_cliHelpLogErase =>
      'Elimina i log del pacchetto dal file system.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Mostra un elenco di altri nodi ripetitori ricevuti tramite annunci zero-hop. Ogni riga è id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Rimuove la prima corrispondenza in base al prefisso (esadecimale) della pubkey, dalla lista dei vicini.';

  @override
  String get repeater_cliHelpRegion =>
      '(solo seriale) Elenca tutte le regioni definite e le autorizzazioni flood correnti.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'NOTA: questa è un\'invocazione multi-comando speciale. Ogni comando successivo è un nome di regione (indentato con spazi per indicare la gerarchia dei genitori, con almeno uno spazio). Terminata inviando una riga vuota/comando.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Cerca la regione con il prefisso del nome dato (o \"*\" per l\'ambito globale). Risponde con \"-> nome-regione (nome-genitore) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Aggiunge o aggiorna una definizione di regione con il nome specificato.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Rimuove una definizione di regione con il dato nome. (deve corrispondere esattamente e non avere regioni figlio)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Imposta il permesso \'F\'lood per la regione specificata. (\'*\' per lo scope globale/legacy)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Rimuove il permesso \'F\'lood per la regione specificata. (NOTA: al momento non è consigliato usarlo sullo scope globale/legacy!!).';

  @override
  String get repeater_cliHelpRegionHome =>
      'Risponde con la regione \'home\' corrente. (Non ancora applicata da nessuna parte, riservata per il futuro)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Imposta la regione \'home\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Salva l\'elenco/mappa delle regioni nella memoria.';

  @override
  String get repeater_cliHelpGps =>
      'Mostra lo stato del GPS. Quando il GPS è spento, risponde solo \"off\", se è acceso risponde con \"on\", stato, fix e numero di satelliti.';

  @override
  String get repeater_cliHelpGpsOnOff =>
      'Attiva/disattiva l\'alimentazione del GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Sincronizza l\'orario del nodo con l\'orologio GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Imposta la posizione del nodo alle coordinate GPS e salva le preferenze.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Mostra la configurazione della posizione negli annunci del nodo:\n- none: non includere la posizione negli annunci\n- share: condividere la posizione GPS (dal SensorManager)\n- prefs: annunciare la posizione memorizzata nelle preferenze';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Imposta la configurazione dell\'annuncio sulla posizione.';

  @override
  String get repeater_commandsListTitle => 'Elenco Comandi';

  @override
  String get repeater_commandsListNote =>
      'NOTA: per i vari comandi \"set...\", esiste anche un comando \"get...\".';

  @override
  String get repeater_general => 'Generale';

  @override
  String get repeater_settingsCategory => 'Impostazioni';

  @override
  String get repeater_bridge => 'Ponte';

  @override
  String get repeater_logging => 'Registrazione';

  @override
  String get repeater_neighborsRepeaterOnly => 'Vicini (solo ripetitore)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Gestione Regione (solo Ripetitore)';

  @override
  String get repeater_regionNote =>
      'Sono stati introdotti i comandi di regione per gestire le definizioni e le autorizzazioni delle regioni.';

  @override
  String get repeater_gpsManagement => 'Gestione GPS';

  @override
  String get repeater_gpsNote =>
      'È stato introdotto il comando gps per gestire le tematiche relative alla posizione.';

  @override
  String get repeater_getCategory => 'Ottenere valori';

  @override
  String get repeater_powerMgmt => 'Gestione dell\'energia';

  @override
  String get repeater_sensors => 'Sensori';

  @override
  String get repeater_cliHelpPowerOff =>
      'Spegne il dispositivo. (non ci si aspetta alcuna risposta)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Riporta l\'orologio a un\'epoca nota e riavvia il dispositivo.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Invia un annuncio che raggiunge solo i vicini immediati (senza passaggi intermedi).';

  @override
  String get repeater_cliHelpStartOta =>
      'Avvia un aggiornamento del firmware tramite la trasmissione radio su schede supportate.';

  @override
  String get repeater_cliHelpTime =>
      'Imposta l\'orario del dispositivo sui secondi dell\'epoca Unix specificati. L\'orario non può andare indietro.';

  @override
  String get repeater_cliHelpBoard =>
      'Indica il produttore della scheda e l\'identificatore hardware.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Invia una richiesta di scoperta di nodi ai vicini. (Solo per ripetitori)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Indica se la modalità di risparmio energetico è attiva o disattivata.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Abilita o disabilita la modalità di risparmio energetico (se supportata).';

  @override
  String get repeater_cliHelpErase =>
      '(Solo seriale) Formatta il file system del dispositivo. Elimina tutte le impostazioni e i contatti.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Imposta il ciclo di trasmissione massimo consentito in percentuale (da 1 a 100). Regola internamente il fattore di tempo di trasmissione.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Sostituisce la chiave privata di identificazione del dispositivo. È necessario riavviare il dispositivo per applicare la modifica. Genera una nuova chiave pubblica.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Solo per SX126x) Permette di attivare un guadagno RX potenziato per una maggiore sensibilità a correnti più elevate.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Definisce la stringa contenente le informazioni di contatto del proprietario, presente negli annunci. Utilizzare \'|\' per i newline.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Imposta la modalità di hashing del percorso: quanti byte dell\'hash di ogni salto entrano nel percorso dei pacchetti flood inviati da questo nodo. 0 = 1 byte, 1 = 2 byte, 2 = 3 byte.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Imposta il livello di sensibilità per il rilevamento dei loop di routing: off, minimal, moderate o strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Solo seriale) Imposta rapidamente solo la frequenza. È necessario riavviare il dispositivo. Per tutti i parametri radio è preferibile \"set radio\".';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Solo per il bridge ESPNow) Imposta il canale Wi-Fi (da 1 a 14) utilizzato dal bridge.';

  @override
  String get repeater_cliHelpGetName => 'Mostra il nome del nodo configurato.';

  @override
  String get repeater_cliHelpGetRole =>
      'Indica il ruolo del firmware (ripetitore, server per stanza, ecc.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Mostra la chiave pubblica del dispositivo.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Solo seriale) Visualizza la chiave privata del dispositivo. Trattala come un\'informazione riservata.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Indica se la funzione di inoltro dei pacchetti (funzione di ripetitore) è attiva o disattivata.';

  @override
  String get repeater_cliHelpGetTx => 'Mostra la potenza TX attuale in dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Mostra la frequenza radio configurata in MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Visualizza tutti i parametri radio: frequenza, larghezza di banda, fattore di spreading, tasso di codifica.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Solo per i moduli SX126x) Mostra lo stato del guadagno potenziato del RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Mostra il fattore di tempo di trasmissione attuale.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Mostra il ciclo di lavoro attuale consentito in percentuale.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Mostra il limite di interferenza del canale in dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Indica l\'intervallo di reset dell\'AGC in secondi.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Indica se la modalità \"ACK doppio\" è attiva (1) o disattivata (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Indica se è consentito l\'accesso in sola lettura per gli ospiti.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Mostra l\'intervallo degli annunci locali in minuti.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Indica l\'intervallo dell\'annuncio flood, espresso in ore.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Visualizza la password ospite configurata.';

  @override
  String get repeater_cliHelpGetLat => 'Mostra la latitudine configurata.';

  @override
  String get repeater_cliHelpGetLon => 'Mostra la longitudine impostata.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Mostra il valore base di rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Mostra il fattore txdelay in modalità flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Mostra il fattore txdelay in modalità diretta.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Mostra il numero massimo di salti del flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Visualizza la stringa contenente le informazioni di contatto del proprietario.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Mostra la modalità \"hash del percorso\" (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Indica la sensibilità alla rilevazione di loop.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Solo seriale) Elenca le voci di controllo degli accessi su un ripetitore.';

  @override
  String get repeater_cliHelpGetBridgeEnabled => 'Indica se il ponte è attivo.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Mostra il ritardo del ponte in millisecondi.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Indica se il bridge sta inviando pacchetti RX o TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Solo per il bridge RS232) Visualizza la velocità di trasmissione del bridge.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Solo per il bridge ESPNow) Visualizza il canale WiFi del bridge.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Solo per il bridge ESPNow) Visualizza la chiave segreta condivisa.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Solo per NRF52) Visualizza la versione del bootloader.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Mostra il moltiplicatore ADC (adattamento della tensione della batteria).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Indica se il sistema dispone di funzionalità di gestione dell\'energia.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Indica la fonte di alimentazione attuale: esterna o batteria.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Mostra le ragioni più recenti per il ripristino e lo spegnimento.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Mostra la tensione della batteria al momento dell\'accensione, misurata in millivolt (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Legge un\'impostazione personalizzata di un sensore tramite la sua chiave.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Definisce una configurazione personalizzata per un sensore.';

  @override
  String get repeater_cliHelpSensorList =>
      'Elenca tutte le impostazioni personalizzate dei sensori, organizzate in pagine a partire da un indice di inizio opzionale.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Mostra l\'ambito predefinito corrente.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Definisce l\'ambito regionale predefinito. Utilizzare \"<null>\" per cancellare.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Elenca le regioni che consentono il traffico flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Elenca le regioni che negano il traffico flood.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Solo seriale) Mostra statistiche a livello di pacchetto.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Solo seriale) Visualizza le statistiche radio.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Solo seriale) Visualizza le statistiche del firmware di base.';

  @override
  String get telemetry_receivedData => 'Dati Telemetria Ricevuti';

  @override
  String get telemetry_requestTimeout => 'Richiesta di telemetria scaduta.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Errore nel caricamento della telemetria: $error';
  }

  @override
  String get telemetry_noData => 'Nessun dato di telemetria disponibile.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Canale $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batteria';

  @override
  String get telemetry_voltageLabel => 'Tensione';

  @override
  String get telemetry_mcuTemperatureLabel => 'Temperatura MCU';

  @override
  String get telemetry_temperatureLabel => 'Temperatura';

  @override
  String get telemetry_currentLabel => 'Corrente';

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
  String get telemetry_digitalInputLabel => 'Ingresso digitale';

  @override
  String get telemetry_digitalOutputLabel => 'Uscita digitale';

  @override
  String get telemetry_analogInputLabel => 'Ingresso analogico';

  @override
  String get telemetry_analogOutputLabel => 'Uscita analogica';

  @override
  String get telemetry_genericLabel => 'Sensore generico';

  @override
  String get telemetry_luminosityLabel => 'Luminosità';

  @override
  String get telemetry_presenceLabel => 'Presenza';

  @override
  String get telemetry_humidityLabel => 'Umidità';

  @override
  String get telemetry_accelerometerLabel => 'Accelerometro';

  @override
  String get telemetry_pressureLabel => 'Pressione';

  @override
  String get telemetry_altitudeLabel => 'Altitudine';

  @override
  String get telemetry_frequencyLabel => 'Frequenza';

  @override
  String get telemetry_percentageLabel => 'Percentuale';

  @override
  String get telemetry_concentrationLabel => 'Concentrazione';

  @override
  String get telemetry_powerLabel => 'Potenza';

  @override
  String get telemetry_calculatedPowerLabel => 'Potenza calcolata (V × I)';

  @override
  String get telemetry_distanceLabel => 'Distanza';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Direzione';

  @override
  String get telemetry_timeLabel => 'Ora';

  @override
  String get telemetry_gyrometerLabel => 'Giroscopio';

  @override
  String get telemetry_colourLabel => 'Colore';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Interruttore';

  @override
  String get telemetry_polylineLabel => 'Polilinea';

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
  String get telemetry_autoFetchQuantity => 'Numero di richieste';

  @override
  String get telemetry_error => 'Impossibile recuperare i dati';

  @override
  String get neighbors_receivedData => 'Dati dei vicini ricevuti';

  @override
  String get neighbors_requestTimedOut => 'Richiesta dei vicini scaduta.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Errore nel caricamento dei vicini: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Vicini del ripetitore';

  @override
  String get neighbors_noData => 'Nessun dato sui vicini disponibile.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Sconosciuto $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Sentito: $time fa';
  }

  @override
  String get channelPath_title => 'Percorso Pacchetto';

  @override
  String get channelPath_viewMap => 'Visualizza mappa';

  @override
  String get channelPath_otherObservedPaths => 'Altri percorsi osservati';

  @override
  String get channelPath_repeaterHops => 'Salti del ripetitore';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Timeout aumentato per il tracciamento del percorso (10 s × salti)';

  @override
  String get channelPath_noHopDetails =>
      'I dettagli dei salti non sono forniti per questo pacchetto.';

  @override
  String get channelPath_messageDetails => 'Dettagli messaggio';

  @override
  String get channelPath_senderLabel => 'Mittente';

  @override
  String get channelPath_timeLabel => 'Ora di ricezione/creazione';

  @override
  String get channelPath_repeatsLabel => 'Ripetizioni';

  @override
  String channelPath_pathLabel(int index) {
    return 'Percorso $index';
  }

  @override
  String get channelPath_observedLabel => 'Osservato';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Percorso osservato $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Nessun dato di posizione';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Sconosciuto';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Diretto';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 di $total salti';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed di $total salti';
  }

  @override
  String get channelPath_mapTitle => 'Mappa del percorso';

  @override
  String get channelPath_noRepeaterLocations =>
      'Non sono disponibili posizioni dei ripetitori per questo percorso.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Percorso $index (Primario)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Percorso';

  @override
  String get channelPath_observedPathHeader => 'Percorso Osservato';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Non sono disponibili i dettagli del salto per questo pacchetto.';

  @override
  String get channelPath_unknownRepeater => 'Ripetitore sconosciuto';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'In attesa dell\'invio via radio, s';

  @override
  String get community_title => 'Comunità';

  @override
  String get community_create => 'Crea Comunità';

  @override
  String get community_createDesc =>
      'Crea una nuova comunità e condividila tramite codice QR.';

  @override
  String get community_join => 'Unisciti';

  @override
  String get community_joinTitle => 'Unisciti alla Community';

  @override
  String community_joinConfirmation(String name) {
    return 'Vuoi unirti alla community \"$name\"?';
  }

  @override
  String get community_scanQr => 'Scansiona il QR Code della Community';

  @override
  String get community_scanInstructions =>
      'Punta la fotocamera su un codice QR della comunità';

  @override
  String get community_showQr => 'Mostra il codice QR';

  @override
  String get community_publicChannel => 'Comunità Pubblica';

  @override
  String get community_hashtagChannel => 'Hashtag della Comunità';

  @override
  String get community_name => 'Nome della Comunità';

  @override
  String get community_enterName => 'Inserisci il nome della comunità';

  @override
  String community_created(String name) {
    return 'Comunità \"$name\" creata';
  }

  @override
  String community_joined(String name) {
    return 'Unito alla comunità \"$name\"';
  }

  @override
  String get community_qrTitle => 'Condividi Comunità';

  @override
  String community_qrInstructions(String name) {
    return 'Scansiona questo codice QR per unirti a $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'I canali hashtag della community sono accessibili solo ai membri della community';

  @override
  String get community_invalidQrCode => 'Codice QR della community non valido';

  @override
  String get community_alreadyMember => 'Già membro';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Sei già un membro di \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Aggiungi Canale Pubblico della Comunità';

  @override
  String get community_addPublicChannelHint =>
      'Aggiungi automaticamente il canale pubblico per questa community';

  @override
  String get community_noCommunities =>
      'Non ti sei ancora unito a nessuna comunità';

  @override
  String get community_scanOrCreate =>
      'Scansiona un codice QR o crea una community per iniziare.';

  @override
  String get community_manageCommunities => 'Gestisci Comunità';

  @override
  String get community_delete => 'Lascia la Comunità';

  @override
  String community_deleteConfirm(String name) {
    return 'Uscire da \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Questo eliminerà anche $count canale/i e i loro messaggi.';
  }

  @override
  String community_deleted(String name) {
    return 'Hai lasciato la comunità \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Rigenera la chiave segreta';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Rigenerare la chiave segreta per \"$name\"? Tutti i membri dovranno scansionare il nuovo codice QR per continuare a comunicare.';
  }

  @override
  String get community_regenerate => 'Rigenera';

  @override
  String community_secretRegenerated(String name) {
    return 'Codice segreto rigenerato per \"$name\"';
  }

  @override
  String get community_updateSecret => 'Aggiorna Segreto';

  @override
  String community_secretUpdated(String name) {
    return 'Segreto aggiornato per \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scansiona il nuovo codice QR per aggiornare il segreto di \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Aggiungi Hashtag della Community';

  @override
  String get community_addHashtagChannelDesc =>
      'Aggiungi un canale con hashtag per questa community';

  @override
  String get community_selectCommunity => 'Seleziona Comunità';

  @override
  String get community_regularHashtag => 'Hashtag regolare';

  @override
  String get community_regularHashtagDesc =>
      'Hashtag pubblico (chiunque può unirsi)';

  @override
  String get community_communityHashtag => 'Hashtag della Comunità';

  @override
  String get community_communityHashtagDesc =>
      'Visibile solo ai membri della comunità';

  @override
  String community_forCommunity(String name) {
    return 'Per $name';
  }

  @override
  String get listFilter_tooltip => 'Filtra e ordina';

  @override
  String get listFilter_sortBy => 'Ordina per';

  @override
  String get listFilter_latestMessages => 'Ultimi messaggi';

  @override
  String get listFilter_heardRecently => 'Rilevato di recente';

  @override
  String get listFilter_az => 'A-Z';

  @override
  String get listFilter_filters => 'Filtri';

  @override
  String get listFilter_all => 'Tutti';

  @override
  String get listFilter_favorites => 'Preferiti';

  @override
  String get listFilter_addToFavorites => 'Aggiungi ai preferiti';

  @override
  String get listFilter_removeFromFavorites => 'Rimuovi dai preferiti';

  @override
  String get listFilter_removeFromWardrive => 'Ignora in Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Considera in Wardrive';

  @override
  String get listFilter_users => 'Utenti';

  @override
  String get listFilter_repeaters => 'Ripetitori';

  @override
  String get listFilter_roomServers => 'Server stanza';

  @override
  String get listFilter_unreadOnly => 'Solo non letti';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Nuovo gruppo';

  @override
  String get pathTrace_you => 'Tu';

  @override
  String get pathTrace_failed => 'Tracciamento del percorso fallito.';

  @override
  String get pathTrace_notAvailable =>
      'Tracciamento del percorso non disponibile.';

  @override
  String get pathTrace_refreshTooltip => 'Aggiorna tracciamento percorso.';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Salto confermato, eco non ricevuta direttamente';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Uno o più salti non hanno una posizione!';

  @override
  String get pathTrace_clearTooltip => 'Cancella percorso';

  @override
  String get losSelectStartEnd =>
      'Seleziona i nodi iniziali e finali per la LOS.';

  @override
  String losRunFailed(String error) {
    return 'Controllo della linea di vista fallito: $error';
  }

  @override
  String get losClearAllPoints => 'Cancella tutti i punti';

  @override
  String get losRunToViewElevationProfile =>
      'Eseguire LOS per visualizzare il profilo altimetrico';

  @override
  String get losMenuTitle => 'Menù LOS';

  @override
  String get losMenuSubtitle =>
      'Tocca i nodi o premi a lungo la mappa per punti personalizzati';

  @override
  String get losShowDisplayNodes => 'Mostra i nodi di visualizzazione';

  @override
  String get losCustomPoints => 'Punti personalizzati';

  @override
  String losCustomPointLabel(int index) {
    return 'Personalizzato $index';
  }

  @override
  String get losPointA => 'Punto A';

  @override
  String get losPointB => 'Punto B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenna A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenna B: $value $unit';
  }

  @override
  String get losRun => 'Esegui LOS';

  @override
  String get losNoElevationData => 'Nessun dato di elevazione';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, LOS libera, margine minimo $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, bloccato da $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: controllo...';

  @override
  String get losStatusNoData => 'LOS: nessun dato';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total libera, $blocked bloccato, $unknown sconosciuto';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Dati di elevazione non disponibili per uno o più campioni.';

  @override
  String get losErrorInvalidInput =>
      'Dati punti/elevazione non validi per il calcolo della LOS.';

  @override
  String get losRenameCustomPoint => 'Rinomina punto personalizzato';

  @override
  String get losPointName => 'Nome del punto';

  @override
  String get losShowPanelTooltip => 'Mostra il pannello LOS';

  @override
  String get losHidePanelTooltip => 'Nascondi il pannello LOS';

  @override
  String get losElevationAttribution =>
      'Dati di elevazione: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Orizzonte radio';

  @override
  String get losLegendLosBeam => 'Linea di vista';

  @override
  String get losLegendTerrain => 'Terreno';

  @override
  String get losBlockedSpotsTitle => 'Punti bloccati';

  @override
  String get losBlockedSpotsHint =>
      'Tocca un punto bloccato per evidenziarlo sulla mappa.';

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
  String get losSelectedObstructionTitle => 'Ostacolo selezionato';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Bloccato da $obstruction $heightUnit, $distanceFromA da A e $distanceFromB da B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frequenza';

  @override
  String get losFrequencyInfoTooltip => 'Visualizza i dettagli del calcolo';

  @override
  String get losFrequencyDialogTitle => 'Calcolo dell’orizzonte radio';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Partendo da k=$baselineK a $baselineFreq MHz, il calcolo regola il fattore k a $kFactor per l\'attuale banda $frequencyMHz MHz, che definisce il limite curvo dell\'orizzonte radio.';
  }

  @override
  String get contacts_pathTrace => 'Traccia Percorso';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Traccia percorso al ripetitore';

  @override
  String get contacts_repeaterPing => 'Ping al ripetitore';

  @override
  String get contacts_roomPathTrace =>
      'Traccia del percorso al server della stanza';

  @override
  String get contacts_roomPing => 'Ping al server della stanza';

  @override
  String get contacts_chatTraceRoute => 'Traccia del percorso';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Traccia percorso verso $name';
  }

  @override
  String get contacts_clipboardEmpty => 'La clipboard è vuota.';

  @override
  String get contacts_invalidAdvertFormat => 'Dati di contatto non validi';

  @override
  String get contacts_contactImported => 'Il contatto è stato importato.';

  @override
  String get contacts_contactImportFailed =>
      'Impossibile importare il contatto.';

  @override
  String get discoveredContacts_export => 'Esporta contatti scoperti';

  @override
  String get discoveredContacts_import => 'Importa contatti scoperti';

  @override
  String discoveredContacts_exported(String path) {
    return 'Contatti scoperti esportati in $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Esportazione dei contatti scoperti non riuscita: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Importati $count contatti scoperti.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Nessun contatto trovato nel file di importazione.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Importati $imported contatti scoperti. Saltati $skipped già noti e $invalid voci illeggibili.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Il file non è un\'esportazione di contatti scoperti.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Il file di importazione è troppo grande (massimo $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Importazione dei contatti scoperti non riuscita: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Annuncio Zero Hop';

  @override
  String get contacts_floodAdvert => 'Annuncio flood';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Copia il proprio link «meshcore://»';

  @override
  String get contacts_addContactFromClipboard =>
      'Aggiungi contatto dal link «meshcore://» negli Appunti';

  @override
  String get contacts_scanQrCode => 'Scansiona codice QR';

  @override
  String get contacts_scanQrInstructions =>
      'Inquadra un codice QR di un contatto MeshCore';

  @override
  String get contacts_qrFromGallery => 'Scansiona QR dalla galleria';

  @override
  String get contacts_noQrCodeFound =>
      'Nessun codice QR trovato nell\'immagine selezionata.';

  @override
  String get contacts_qrGalleryFailed => 'Impossibile aprire la galleria.';

  @override
  String get contacts_ShareContact => 'Copia contatto negli Appunti';

  @override
  String get contacts_ShareContactZeroHop =>
      'Condividi contatto tramite annuncio';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Inviato contatto tramite annuncio.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Invio del contatto non riuscito.';

  @override
  String get contacts_contactAdvertCopied => 'Annuncio copiato negli Appunti.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Copia dell\'annuncio nella Clipboard non riuscita.';

  @override
  String get notification_activityTitle => 'Attività MeshCore';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messaggi',
      one: 'messaggio',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messaggi del canale',
      one: 'messaggio del canale',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nuovi nodi',
      one: 'nuovo nodo',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nuovo $contactType scoperto';
  }

  @override
  String get notification_receivedNewMessage => 'Nuovo messaggio ricevuto';

  @override
  String get notification_sharedLocation => 'Posizione condivisa';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Posizione condivisa: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Ha reagito con $emoji';
  }

  @override
  String get notification_sentGif => 'Ha inviato una GIF';

  @override
  String get notification_sentImage => 'Ha inviato un\'immagine';

  @override
  String get notification_actionReply => 'Rispondi';

  @override
  String get notification_actionMarkRead => 'Segna come letto';

  @override
  String get notification_actionMuteChannel => 'Disattiva l\'audio del canale';

  @override
  String get notification_replyHint => 'Messaggio';

  @override
  String get notification_you => 'Tu';

  @override
  String get notification_replyFailedTitle => 'Risposta non inviata';

  @override
  String get notification_replyNotConnected =>
      'Non connesso a una radio. Riconnettiti in MeshCore Open e invia di nuovo la risposta.';

  @override
  String get notification_replyTooLong =>
      'La tua risposta è troppo lunga per essere inviata da una notifica. Inviala da MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Questa conversazione non è più sulla radio connessa.';

  @override
  String get notification_replySendFailed =>
      'La tua risposta potrebbe non essere stata inviata. Controlla in MeshCore Open e riprova.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open non è in esecuzione. Aprila e invia di nuovo la risposta.';

  @override
  String get settings_gpxExportRepeaters =>
      'Esporta ripetitori / server di stanza in GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Esporta ripetitori / roomserver con una posizione in un file GPX.';

  @override
  String get settings_gpxExportContacts =>
      'Esporta i dispositivi companion in GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Esporta i dispositivi companion con una posizione in un file GPX.';

  @override
  String get settings_gpxExportAll => 'Esporta tutti i contatti in GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Esporta tutti i contatti con una posizione in un file GPX.';

  @override
  String get settings_gpxExportSuccess =>
      'Esportazione del file GPX completata con successo.';

  @override
  String get settings_gpxExportNoContacts => 'Nessun contatto da esportare.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Non supportato sul tuo dispositivo/Sistema Operativo';

  @override
  String get settings_gpxExportError =>
      'Si è verificato un errore durante l\'esportazione.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Posizioni di ripetitori e server stanza';

  @override
  String get settings_gpxExportChat => 'Posizioni dei dispositivi companion';

  @override
  String get settings_gpxExportAllContacts => 'Tutte le posizioni dei contatti';

  @override
  String get settings_gpxExportShareText =>
      'Dati mappa esportati da meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open esportazione dati mappa GPX';

  @override
  String get snrIndicator_nearByRepeaters => 'Ripetitori vicini';

  @override
  String get snrIndicator_lastSeen => 'Ultimo accesso';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Ripetitori che la tua radio ha sentito direttamente, dal più recente al più vecchio.';

  @override
  String get snrIndicator_unknownRepeater => 'Ripetitore sconosciuto';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Questo ripetitore non è ancora tra i contatti. Nome, posizione e opzioni appariranno quando la radio riceverà il suo annuncio.';

  @override
  String get contactsSettings_title => 'Impostazioni dei contatti';

  @override
  String get contactsSettings_autoAddTitle => 'Scoperta automatica';

  @override
  String get contactsSettings_otherTitle =>
      'Altre impostazioni relative ai contatti';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Aggiungere utenti automaticamente';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Consenti al nodo companion di aggiungere automaticamente gli utenti scoperti.';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Aggiungere ripetitori automaticamente';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Consenti al nodo companion di aggiungere automaticamente i ripetitori scoperti.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Aggiungere automaticamente i server delle stanze';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Consenti al nodo companion di aggiungere automaticamente i server stanza scoperti.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Aggiungere automaticamente i sensori';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Consenti al nodo companion di aggiungere automaticamente i sensori scoperti';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Sostituisci il più vecchio';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Quando l\'elenco dei contatti è pieno, il contatto più vecchio non tra i preferiti verrà sostituito.';

  @override
  String get discoveredContacts_Title => 'Aggiungi contatti scoperti';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Rimuovi i contatti scoperti';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Se abilitato, l\'app rimuove i contatti scoperti più vecchi quando l\'elenco dei contatti scoperti raggiunge il limite di $limit voci.';
  }

  @override
  String get discoveredContacts_noMatching => 'Nessun contatto corrispondente';

  @override
  String get discoveredContacts_searchHint => 'Cerca contatti scoperti';

  @override
  String get discoveredContacts_contactAdded => 'Contatto aggiunto';

  @override
  String get discoveredContacts_addContact => 'Aggiungi contatto';

  @override
  String get discoveredContacts_copyContact => 'Copia contatto negli appunti';

  @override
  String get discoveredContacts_deleteContact => 'Elimina Contatto';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Eliminare tutti i contatti scoperti';

  @override
  String get discoveredContacts_discoverDevices => 'Scopri dispositivi';

  @override
  String get discoveredContacts_requestName => 'Richiedi nome';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Impossibile richiedere il nome del ripetitore';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Impossibile rilevare i dispositivi: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Sei sicuro di voler eliminare tutti i contatti scoperti?';

  @override
  String get discoveredContacts_scan => 'Cerca nodi vicini';

  @override
  String get discoveredContacts_scanTitle => 'Nodi vicini';

  @override
  String get discoveredContacts_scanExplanation =>
      'Chiede ai nodi nel raggio radio diretto di identificarsi. Ripetitori e sensori rispondono. I room server e i companion di solito no.';

  @override
  String get discoveredContacts_scanning => 'Ricerca in corso…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodi trovati',
      one: '1 nodo trovato',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Nessun nodo ha risposto. I ripetitori limitano la frequenza delle risposte, riprova tra un minuto.';

  @override
  String get discoveredContacts_scanAgain => 'Cerca di nuovo';

  @override
  String get discoveredContacts_scanFailed =>
      'Impossibile inviare la richiesta di ricerca.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Segnale $snr dB · ci hanno sentito a $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Già nei contatti';

  @override
  String get discoveredContacts_scanNameLater =>
      'Il nome appare dopo il prossimo annuncio';

  @override
  String get chat_sendCooldown =>
      'Si prega di attendere un momento prima di inviare nuovamente.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Vai al messaggio più vecchio non letto';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Quando si apre una chat con messaggi non letti, scorre fino al primo messaggio non letto invece che al più recente.';

  @override
  String get appSettings_languageHu => 'Ungherese';

  @override
  String get appSettings_languageJa => 'Giapponese';

  @override
  String get appSettings_languageKo => 'Coreano';

  @override
  String get radioStats_tooltip => 'Statistiche per radio e reti';

  @override
  String get radioStats_screenTitle => 'Statistiche radio';

  @override
  String get radioStats_sectionSignal => 'Segnale';

  @override
  String get radioStats_sectionAirtime => 'Tempo di trasmissione';

  @override
  String get radioStats_notConnected =>
      'Connettiti a un dispositivo per visualizzare le statistiche radio.';

  @override
  String get radioStats_firmwareTooOld =>
      'Le statistiche radio richiedono il firmware companion versione 8 o successiva.';

  @override
  String get radioStats_waiting => 'In attesa dei dati…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Livello di rumore: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Ultimo valore RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Ultimo SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Tempo di trasmissione TX (totale): $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Tempo di trasmissione RX (totale): $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Livello di rumore (dBm) misurato su campioni recenti.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Livello di rumore: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Recupero delle statistiche radio…';

  @override
  String get radioStats_settingsTile => 'Statistiche radio';

  @override
  String get radioStats_settingsSubtitle =>
      'Livello di rumore, RSSI, rapporto segnale/rumore (SNR) e tempo di trasmissione';

  @override
  String get translation_title => 'Traduzione';

  @override
  String get translation_enableTitle => 'Abilitare la traduzione';

  @override
  String get translation_enableSubtitle =>
      'Tradurre i messaggi in arrivo e consentire la traduzione preventiva prima dell\'invio.';

  @override
  String get translation_composerTitle => 'Tradurre prima di inviare';

  @override
  String get translation_composerSubtitle =>
      'Controlla lo stato predefinito dell\'icona di traduzione nel campo di scrittura.';

  @override
  String get translation_autoIncomingTitle =>
      'Traduci automaticamente i messaggi in arrivo';

  @override
  String get translation_autoIncomingSubtitle =>
      'Traduce automaticamente i messaggi per le notifiche e per le chat o i canali.';

  @override
  String get translation_translateMessage => 'Traduci messaggio';

  @override
  String get translation_targetLanguage => 'Lingua di destinazione';

  @override
  String get translation_useAppLanguage => 'Utilizza la lingua dell\'app';

  @override
  String get translation_downloadedModelLabel => 'Modello scaricato';

  @override
  String get translation_presetModelLabel =>
      'Modello predefinito di Hugging Face';

  @override
  String get translation_manualUrlLabel =>
      'URL del modello inserito manualmente';

  @override
  String get translation_downloadModel => 'Scarica il modello';

  @override
  String get translation_downloading => 'Download in corso...';

  @override
  String get translation_working => 'Elaborazione...';

  @override
  String get translation_stop => 'Interrompi';

  @override
  String get translation_mergingChunks =>
      'Unione dei frammenti scaricati in un unico file...';

  @override
  String get translation_downloadedModels => 'Modelli scaricati';

  @override
  String get translation_deleteModel => 'Elimina modello';

  @override
  String get translation_modelDownloaded => 'Modello di traduzione scaricato.';

  @override
  String get translation_downloadStopped => 'Il download è stato interrotto.';

  @override
  String translation_downloadFailed(String error) {
    return 'Download fallito: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Inserite innanzitutto l\'URL del modello.';

  @override
  String get scanner_linuxPairingShowPin => 'Mostra PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Nascondi il PIN';

  @override
  String get scanner_linuxPairingPinTitle =>
      'PIN per l\'accoppiamento Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Inserire il codice PIN per $deviceName (lasciare vuoto se non presente).';
  }

  @override
  String get translation_messageTranslation => 'Traduzione del messaggio';

  @override
  String get translation_translateBeforeSending => 'Tradurre prima di inviare';

  @override
  String get translation_composerEnabledHint =>
      'I messaggi verranno tradotti prima di essere inviati.';

  @override
  String get translation_composerDisabledHint =>
      'Invia i messaggi nella lingua in cui sono stati scritti.';

  @override
  String translation_translateTo(String language) {
    return 'Tradurre in $language';
  }

  @override
  String get translation_translationOptions => 'Opzioni di traduzione';

  @override
  String get translation_systemLanguage => 'Lingua del sistema';

  @override
  String get background_serviceTitle => 'MeshCore in esecuzione';

  @override
  String get background_serviceText => 'Mantiene la connessione al nodo';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name eliminato';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Impossibile eliminare: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Impossibile aggiornare il canale: $error';
  }

  @override
  String get channels_mcmpCompression => 'Compressione MCMP';

  @override
  String get channels_mcmpCompressionDescription =>
      'Uso del modello mesh-compressor';

  @override
  String get channels_copyPath => 'Copia il percorso del messaggio';

  @override
  String get channels_copyPathExtended =>
      'Copia il percorso del messaggio (esteso)';

  @override
  String get channels_copiedPath => 'Percorso del messaggio copiato';

  @override
  String get channels_copyPathFailed =>
      'Impossibile copiare il percorso del messaggio';

  @override
  String get settings_copyMsgPathTitle =>
      'Configura la copia del percorso del messaggio';

  @override
  String get settings_copyMsgPathDscr =>
      'Modifica il modello con cui vengono composte le informazioni sul percorso di un messaggio di canale';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Modifica del modello';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Usa i modelli di sostituzione:\n%hopInd% - indice del salto\n%hopKey% - prefisso del salto\n%hopName% - nome del salto\n%collisionMarker% - marcatore di collisione dei ripetitori\n%div% - separatore (omesso per l\'ultimo salto)\n%hops% - numero di salti\n\\n - interruzione di riga';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Messaggio finale';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Modelli disponibili:\n%senderName% - nome del mittente\n%path% - percorso composto\n%hops% - numero di salti\n\\n - interruzione di riga';

  @override
  String get settings_channelsSendAsBinary =>
      'Invia i formati estesi in binario (canali)';

  @override
  String get settings_dmSendAsBinary =>
      'Invia i formati estesi in binario (messaggi diretti)';

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Ripetitore';

  @override
  String get contact_typeRoom => 'Stanza';

  @override
  String get contact_typeSensor => 'Sensore';

  @override
  String get contact_typeUnknown => 'Sconosciuto';

  @override
  String get map_zoomIn => 'Ingrandisci';

  @override
  String get map_zoomOut => 'Riduci la visualizzazione';

  @override
  String get map_centerMap => 'Centra mappa';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth richiede un browser basato su Chromium.';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'Confermato da GPS';

  @override
  String get pathTrace_legendInferred => 'Posizione dedotta';

  @override
  String get pathMap_viewSingle => 'Singola';

  @override
  String get pathMap_viewCombined => 'Combinata';

  @override
  String get pathMap_play => 'Riproduci';

  @override
  String get pathMap_pause => 'Pausa';

  @override
  String get pathMap_replay => 'Ripeti';

  @override
  String get pathMap_stepBack => 'Salto precedente';

  @override
  String get pathMap_stepForward => 'Salto successivo';

  @override
  String get pathMap_animationOn => 'Mostra l\'animazione del pacchetto';

  @override
  String get pathMap_animationOff => 'Nascondi l\'animazione del pacchetto';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Salto $current di $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Percorsi osservati: $count';
  }

  @override
  String get pathMap_primary => 'Primario';

  @override
  String pathMap_alternate(int index) {
    return 'Alternativo $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count salti',
      one: '1 salto',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Segmento condiviso';

  @override
  String get pathMap_legendEstimated => 'Segmento stimato';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Utilizzato da $count percorsi';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count salti non hanno una posizione specifica — il percorso mostrato è parziale',
      one:
          '1 salto non ha una posizione specifica — il percorso mostrato è parziale',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Mostra tutti';

  @override
  String get pathMap_hidePath => 'Nascondi percorso';

  @override
  String get pathMap_showPath => 'Mostra percorso';

  @override
  String get pathMap_collapsePanel => 'Comprimi pannello';

  @override
  String get pathMap_expandPanel => 'Espandi pannello';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Nessuna posizione';

  @override
  String get pathMap_followPacket => 'Blocca la vista sul pacchetto';

  @override
  String get pathMap_unfollowPacket => 'Sblocca la vista dal pacchetto';

  @override
  String get chat_canvas => 'Tela MCOimg';

  @override
  String get chat_canvasV4Title => 'Tela vettoriale MCOimg v4';

  @override
  String get chat_canvasV4SetupTitle => 'Nuova tela vettoriale';

  @override
  String get chat_canvasV4Grid => 'Griglia delle coordinate';

  @override
  String get chat_canvasV4GridDescription =>
      'Una griglia più piccola riduce il payload, una più grande aumenta la precisione nel posizionare le figure.';

  @override
  String get chat_canvasV4Background => 'Sfondo';

  @override
  String get chat_canvasV4Transparent => 'Trasparente';

  @override
  String get chat_canvasV4Fill => 'Riempimento';

  @override
  String get chat_canvasV4Stroke => 'Contorno';

  @override
  String get chat_canvasV4StrokeWidth => 'Spessore del contorno';

  @override
  String get chat_canvasV4Closed => 'Chiudi la figura';

  @override
  String get chat_canvasV4HideFigure => 'Nascondi figura';

  @override
  String get chat_canvasV4ShowFigure => 'Mostra figura';

  @override
  String get chat_canvasV4MoveUp => 'Sposta su';

  @override
  String get chat_canvasV4MoveDown => 'Sposta giù';

  @override
  String get chat_canvasV4Objects => 'Figure';

  @override
  String get chat_canvasV4NoObjects => 'Non ci sono ancora figure sulla tela';

  @override
  String get chat_canvasV4Calculate => 'Calcola l\'immagine finale';

  @override
  String get chat_canvasV4Redo => 'Ripeti';

  @override
  String get chat_canvasV4CanvasSettings => 'Impostazioni della tela';

  @override
  String get chat_canvasV4InvalidSize => 'Da 1 a 256';

  @override
  String get chat_canvasV4LoadReference => 'Carica immagine di riferimento';

  @override
  String get chat_canvasV4HideReference => 'Nascondi immagine di riferimento';

  @override
  String get chat_canvasV4ShowReference => 'Mostra immagine di riferimento';

  @override
  String get chat_canvasV4RemoveReference => 'Rimuovi immagine di riferimento';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'L\'immagine di riferimento non rientra nel payload';

  @override
  String get chat_canvasV4PaletteFull => 'Il documento usa già 64 colori';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes byte';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'Il payload supera la dimensione disponibile di $bytes byte';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Applica stile';

  @override
  String get chat_canvasV4WaveHint =>
      'Indica inizio, fine e profondità dell\'onda';

  @override
  String get chat_canvasV4ToolSelect => 'Seleziona e sposta';

  @override
  String get chat_canvasV4ToolDot => 'Punto';

  @override
  String get chat_canvasV4ToolPencil => 'Matita';

  @override
  String get chat_canvasV4ToolLine => 'Linea';

  @override
  String get chat_canvasV4ToolPolyline => 'Polilinea';

  @override
  String get chat_canvasV4PolylineHint =>
      'Posiziona i vertici del contorno. Tocca il primo vertice o scegli come terminare.';

  @override
  String get chat_canvasV4FinishOpen => 'Termina aperta';

  @override
  String get chat_canvasV4FinishClosed => 'Chiudi';

  @override
  String get chat_canvasV4ToolRect => 'Rettangolo';

  @override
  String get chat_canvasV4ToolEllipse => 'Ellisse';

  @override
  String get chat_canvasV4ToolCircle => 'Cerchio';

  @override
  String get chat_canvasV4ToolWave => 'Onda';

  @override
  String get chat_canvasCrop => 'Ritaglia/espandi';

  @override
  String get chat_canvasResize => 'Comprimi/allarga';

  @override
  String get chat_canvasUnlockSize => 'Sblocca la dimensione della tela';

  @override
  String get chat_canvasFormatVer => 'Versione del codec';

  @override
  String get chat_canvasPalette => 'Tavolozza';

  @override
  String get chat_canvasPaletteShow => 'Mostra la tavolozza';

  @override
  String get chat_canvasPaletteMode => 'Profilo della tavolozza';

  @override
  String get chat_canvasPaletteDynamic => 'Dinamica';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Set di base per la tavolozza dinamica';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Colori realmente utilizzati';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Attenzione! Usa la tavolozza dinamica con criterio! È pensata soprattutto per immagini con sfumature, per costruire una tavolozza più piccola e usare colori che non appartengono a una stessa tavolozza di base. Per riferimento: una tavolozza di base più piccola riduce il costo di codifica delle informazioni sulle tonalità usate, e un numero totale di colori minore riduce il costo di ogni pixel della tela.';

  @override
  String get chat_canvasPaletteAlpha => 'Colore di trasparenza';

  @override
  String get chat_canvasChangeSize => 'Modifica la dimensione della tela';

  @override
  String get chat_canvasTrim => 'Ritaglia lo spazio vuoto';

  @override
  String get chat_canvasWidth => 'Larghezza';

  @override
  String get chat_canvasHeight => 'Altezza';

  @override
  String get chat_canvasGridShow => 'Mostra la griglia';

  @override
  String get chat_canvasRulerShow => 'Mostra il righello';

  @override
  String get chat_canvasGridColor => 'Colore della griglia';

  @override
  String get chat_canvasSave => 'Salva su file';

  @override
  String get chat_canvasLoad => 'Carica da file';

  @override
  String get chat_formatBold => 'Grassetto';

  @override
  String get chat_formatItalic => 'Corsivo';

  @override
  String get chat_formatUnderline => 'Sottolineato';

  @override
  String get chat_formatStrikethrough => 'Barrato';

  @override
  String get chat_formatMono => 'Monospazio';

  @override
  String get chat_formatColor => 'Colore del testo';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Invio non riuscito: il payload è stato superato di $count byte. Riduci il numero di dettagli o la dimensione della tela.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Payload attuale: $payload';
  }

  @override
  String get chat_canvasActive => 'Mostra la tela';

  @override
  String get chat_canvasShowLockBtn =>
      'Mostra il pulsante di blocco della tela';

  @override
  String get chat_canvasSendToEdit => 'Invia alla tela';

  @override
  String get chat_canvasSendToGallery => 'Salva nella galleria';

  @override
  String get chat_canvasGalleryShowPNG => 'Mostra l\'originale (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Mostra come Bin';

  @override
  String get chat_canvasGalleryRemove => 'Rimuovi';

  @override
  String get chat_canvasGalleryRemoveConfirm =>
      'Rimuovere l\'immagine dalla galleria?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'Versione MCOimg: $received, il codec attuale supporta fino a $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Salva su file binario';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Invio non riuscito: il payload è stato superato di $count byte. Modifica l\'immagine e riprova.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Livello di compressione';

  @override
  String get chat_canvasCompressionLevelNormal => 'Normale';

  @override
  String get chat_canvasCompressionLevelHigh => 'Alto';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Estremo';

  @override
  String get chat_showHops => 'Mostra i salti';

  @override
  String get settings_modSettings => 'Impostazioni della modifica';

  @override
  String get settings_modSettingsSubtitle =>
      'Questa sezione raccoglie le opzioni assenti nell\'originale meshcore_open';

  @override
  String get settings_modSettingsGeneral => 'Generale';

  @override
  String get settings_modSettingsVisual => 'Aspetto';

  @override
  String get settings_modSettingsMessaging => 'Messaggistica';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Versione';

  @override
  String get settings_mcmp_useSign => 'Firma dei messaggi';

  @override
  String get settings_mcmp_signed => 'Con verifica della firma';

  @override
  String get settings_mcmp_noSign => 'Senza firma';

  @override
  String get settings_mcmp_senderNameCollision =>
      'Il nome del mittente non è univoco!';

  @override
  String get chat_mcmpSignatureValid => 'La firma è valida';

  @override
  String get chat_mcmpSignatureInvalid => 'Firma non valida!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'La firma non può essere verificata: il mittente non è tra i contatti';

  @override
  String get chat_mcmpSignatureTransport =>
      'Autenticato dalla cifratura del trasporto';

  @override
  String get chat_mcmpManualRecheckSign => 'Ricontrolla la firma';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Verifica della firma';

  @override
  String get chat_mcmpSigningFailed => 'Impossibile firmare il messaggio';

  @override
  String get chat_mcmpAnswerTo => 'Risposta MCMPv3 a';

  @override
  String get chat_mcmpSignedTimestamp => 'Timestamp MCMP';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'Il timestamp MCMP differisce da quello del pacchetto di $time secondi';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'Il timestamp MCMP firmato differisce notevolmente dall\'ora di ricezione, di $time secondi';
  }

  @override
  String get chat_timestampPacket => 'Timestamp del pacchetto';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: mostra il badge della versione del formato';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: mostra il badge dell\'algoritmo di codifica';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: mostra il peso dell\'immagine (byte)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: mostra la risoluzione';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Mostra gli originali delle immagini invece delle versioni LoRa';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Ridimensiona gli originali nelle chat';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Limite di dimensione delle sostituzioni lottie';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Ridimensiona con Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Aumenta la nitidezza degli originali nelle chat';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Attenzione! Disattiva l\'animazione delle GIF!';

  @override
  String get settings_modSettingsHideChInd => 'Nascondi l\'indice del canale';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Mostra il nome del mittente nell’anteprima del canale';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Nascondi le statistiche radio nell\'intestazione';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'Indicatore SNR: attivarsi con tutte le risposte dei ripetitori, non solo con gli annunci';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Mostra le citazioni nei messaggi in arrivo come menzioni';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Stile semplificato delle menzioni nei messaggi';

  @override
  String get settings_modSettingsSharedMsgHistory =>
      'Cronologia dei messaggi condivisa';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Unione della cronologia dei messaggi ricevuta da dispositivi diversi; la cronologia finale è conservata solo nell\'applicazione';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Disattivata';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Solo canali';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Solo contatti';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Tutte le chat';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Mostra il grado di compressione';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Considera anche il nome del nodo';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Nascondi il pannello dello zoom sulla mappa';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Mostra la regione del messaggio';

  @override
  String channels_messageRegion(String region) {
    return 'Regione: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'sconosciuta';

  @override
  String get channels_messageRegionNotMatchesWithKnown =>
      'nessuna corrispondenza';

  @override
  String get channels_messageRegionEmpty => 'non impostata';

  @override
  String get settings_defaultRegionScope => 'Regione predefinita del nodo';

  @override
  String get settings_defaultRegionScopeChanged =>
      'Regione predefinita modificata';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'Impossibile modificare la regione';

  @override
  String get settings_defaultRegionScopeEmpty => 'Non impostata';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Attendi il termine della sincronizzazione';

  @override
  String get common_reset => 'Reimposta';

  @override
  String get connection_autoconnect => 'Connessione automatica';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'Nessuna ritrasmissione rilevata da $time s.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Contrassegna i messaggi come non inviati se non si rilevano ritrasmissioni entro questi secondi:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Attenzione! A causa di un meccanismo nel firmware del nodo, i messaggi di canale di oltre ~133 byte non possono fisicamente ricevere conferme e verranno sempre contrassegnati come non riusciti! Usa questa opzione insieme al limite di payload nelle impostazioni dell\'applicazione!';

  @override
  String get settings_selfTelemetryShow => 'Visualizza i sensori';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Ordina i canali per messaggi non letti';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'Mantieni la connessione TCP in background';

  @override
  String get settings_modSettingsDPIchange => 'Regolazione del DPI';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Applica alle icone';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Nomi dei mittenti monocromatici';

  @override
  String get chat_MCOimgOpenGallery => 'Apri la galleria MCOimg';

  @override
  String get chat_additionalActions => 'Menu delle azioni';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Generale';

  @override
  String get mcogallery_addPack => 'Aggiungi pacchetto';

  @override
  String get mcogallery_removePack => 'Rimuovi pacchetto';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Confermi la rimozione del pacchetto «$name»';
  }

  @override
  String get mcogallery_addGroup => 'Aggiungi gruppo';

  @override
  String get mcogallery_removeGroup => 'Rimuovi gruppo';

  @override
  String get mcogallery_showLora => 'Mostra la variante LoRa';

  @override
  String get mcogallery_showPacked => 'Mostra la variante migliorata';

  @override
  String get chat_sendSelfContact => 'Invia il mio contatto';

  @override
  String get chat_sendContact => 'Condividi contatto';

  @override
  String get chat_addContact => 'Aggiungi contatto';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact =>
      'Il contatto esiste già, sostituirlo?';

  @override
  String get contacts_addContactByPubkey => 'Aggiungi contatto tramite chiave';

  @override
  String get contacts_addContactByPubkey_contactType => 'Tipo di contatto';

  @override
  String get chat_contactIsYou => 'Sei tu';

  @override
  String chat_contactType(String contacttype) {
    return 'Tipo di contatto: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Nodo';

  @override
  String get chat_contactTypeRepeater => 'Ripetitore';

  @override
  String get chat_contactTypeRoom => 'Room server';

  @override
  String get chat_contactTypeSensor => 'Sensore';

  @override
  String get chat_myLocation => 'Invia la mia posizione';

  @override
  String get chat_locationFromMap => 'Invia coordinate dalla mappa';

  @override
  String get settings_modSettingsRoomServer => 'Room server e contatti';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Mostra i server con cronologia nella stessa schermata dei canali';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Mostra i contatti con cronologia nella stessa schermata dei canali';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Mantieni il precedente funzionamento del drag-and-drop: cambiare l\'ordine dei canali ne cambia l\'ordine sul nodo e non è possibile ordinare contatti o server';

  @override
  String get settings_modSettingsMapAndLocation => 'Mappa e posizione';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Richiedi sempre la posizione all\'apertura della mappa';

  @override
  String get settings_modSettingsExactQuote =>
      'Usa citazioni precise per i messaggi normali';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Limite di byte per costruire la citazione';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'Il limite predefinito è 30. Oltre al limite vengono aggiunti 5 byte che formattano la citazione per i client che non supportano questa funzione';

  @override
  String get settings_appSettingsCustomChemistry => 'Personalizzata';

  @override
  String get map_clearDiscoveredContactsCache =>
      'Svuota la cache locale dei nodi';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Vuoi davvero svuotare la cache dei contatti scoperti? Questo non influirà sui contatti presenti sul nodo stesso.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Attività dei ripetitori';

  @override
  String get app_connectionLostReconnect =>
      'Connessione al nodo perduta, riconnessione in corso...';

  @override
  String get app_connectionLostReconnected =>
      'Connessione al nodo ripristinata';

  @override
  String get app_connectionLostBreaked => 'Connessione al nodo interrotta';

  @override
  String get contacts_batchOperations => 'Operazioni in blocco';

  @override
  String get contacts_batchOperations_notSelected =>
      'Non hai selezionato alcun contatto da elaborare!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Rimuovere i contatti selezionati dalla memoria del nodo?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'I contatti selezionati sono stati rimossi';

  @override
  String get contacts_batchOperations_removeFail =>
      'Impossibile rimuovere i contatti: controlla di nuovo l\'elenco';

  @override
  String get contacts_batchOperations_commonSuccess =>
      'Operazione completata con successo';

  @override
  String get contacts_batchOperations_commonFail =>
      'Impossibile completare l\'operazione';

  @override
  String get contacts_batchOperations_selectFiltered => 'Seleziona i filtrati';

  @override
  String get chat_searchMessages => 'Ricerca messaggi';

  @override
  String get chat_searchMessages_placeholder =>
      'Da 3 caratteri, senza distinzione tra maiuscole e minuscole';

  @override
  String get chat_searchMessages_results => 'Risultati della ricerca';

  @override
  String chat_searchMessages_results_found(int count) {
    return '$count messaggi trovati';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Canale $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Stanza $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Conversazione con $name';
  }

  @override
  String get app_offline => 'Offline';

  @override
  String get app_offline_unableToMessage =>
      'Non puoi inviare messaggi né eseguire altre azioni in modalità offline';

  @override
  String get app_offline_sharedMode => 'Cronologia combinata';

  @override
  String get settings_infoHardware => 'Hardware';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 V)';

  @override
  String get chat_sendImage => 'Invia immagine';

  @override
  String get chat_imagePickFailed =>
      'Non sono riuscito ad aprire quell\'immagine';

  @override
  String get imageMessages_enableTitle => 'Messaggi con immagini';

  @override
  String get imageMessages_enableSubtitle =>
      'Invia le immagini tramite la mesh. È necessario scaricare il modello dell\'immagine una tantum.';

  @override
  String get imageMessages_modelSectionTitle => 'Modello di immagine';

  @override
  String get imageMessages_downloadModel => 'Scarica';

  @override
  String get imageMessages_cancelDownload => 'Annullare';

  @override
  String get imageMessages_removeModel => 'Rimuovi il modello';

  @override
  String get imageMessages_modelReady => 'Pronto';

  @override
  String get imageMessages_modelNotPublished =>
      'Non pubblicato ancora — questa versione non può scaricarlo.';

  @override
  String get imageMessages_downloadFailed =>
      'Non è stato possibile scaricare il modello di immagine.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Elabora automaticamente le immagini';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Ricostruisci ogni immagine non appena arriva. Utilizza circa 2 GB di memoria per un secondo ogni volta; lascia l\'opzione disattivata per ricostruirle invece con un tocco.';

  @override
  String get imageSend_title => 'Invia immagine';

  @override
  String get imageSend_cropNote =>
      'Ridimensionato a 512 × 512 · rapporto d\'aspetto non conservato';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Compresso a circa $bytes byte. Il modello del destinatario lo ricostruisce, quindi i dettagli saranno diversi.';
  }

  @override
  String get imageSend_viewOriginal => 'Originale';

  @override
  String get imageSend_viewReconstruction => 'Cosa vedono i destinatari';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Questo dispositivo non può mostrare un\'anteprima della ricostruzione.';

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
      'Il modello di immagine non è ancora stato scaricato. Scaricalo nelle Impostazioni per inviare immagini.';

  @override
  String get imageSend_originalSize => 'Originale';

  @override
  String get imageSend_onAirSize => 'In onda';

  @override
  String get imageSend_quality => 'Qualità';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Alta';

  @override
  String get imageSend_packetsLabel => 'Pacchetti';

  @override
  String get imageSend_airtimeLabel => 'Tempo di trasmissione';

  @override
  String get imageSend_sizeLabel => 'Carico utile';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pacchetti',
      one: 'pacchetto',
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
  String get imageSend_radioUnknownTitle => 'Impostazioni radio sconosciute';

  @override
  String get imageSend_radioUnknownBody =>
      'Collegati a un dispositivo in modo che si possa calcolare il tempo di trasmissione.';

  @override
  String get imageSend_longSendTitle => 'Lunga trasmissione';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Il canale resterà occupato per circa $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Instradamento flood: ogni ripetitore nel raggio ritrasmette ogni pacchetto, quindi il canale rimane occupato più a lungo di così.';

  @override
  String get imageSend_parityTitle => 'Pacchetto di recupero';

  @override
  String get imageSend_paritySubtitle =>
      'Un pacchetto aggiuntivo. I messaggi di gruppo non ricevono conferma di ricezione, quindi questo permette al destinatario di ricostruire l\'immagine se un singolo pacchetto viene perso.';

  @override
  String get imageSend_send => 'Invia';

  @override
  String get imageSend_cancel => 'Annullare';

  @override
  String get imageSend_encodeFailed =>
      'Questa immagine non può essere codificata.';

  @override
  String get imageSend_codecDownloading =>
      'Il download del modello di immagine è ancora in corso.';

  @override
  String get imageSend_codecUnavailable =>
      'L\'invio di immagini non è disponibile su questo dispositivo.';

  @override
  String get imageSend_codecDisabled =>
      'I messaggi immagine sono disattivati nelle impostazioni.';

  @override
  String get imageSend_deviceUnsupported =>
      'Questa radio non può inviare pacchetti di immagini. Collegare un dispositivo con firmware companion versione 1.15.0 o successiva.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Le immagini viaggiano come dati di gruppo, quindi possono essere inviate solo a un canale — non tramite messaggio diretto.';

  @override
  String get imageSend_tooLarge =>
      'Quella immagine è stata codificata in un numero di pacchetti superiore a quello consentito dal formato mesh.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pacchetti',
      one: 'pacchetto',
    );
    return 'Immagine inviata come $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'L\'immagine non può essere inviata: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Invio immagine — pacchetto $sent di $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nodo $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received di $total pacchetti';
  }

  @override
  String get receivedImage_queued => 'In attesa di decodificare';

  @override
  String get receivedImage_tapToDecode => 'Tocca per decodificare';

  @override
  String get receivedImage_decoding => 'Ricostruzione… circa 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Immagine incompleta — $received su $total pacchetti ricevuti';
  }

  @override
  String get receivedImage_corrupt => 'Impossibile ricostruire l\'immagine';

  @override
  String get receivedImage_decoderMissing =>
      'Immagine ricevuta — la decodifica delle immagini è disattivata';

  @override
  String get receivedImage_evicted => 'Immagine non più memorizzata';

  @override
  String get receivedImage_retry => 'Prova ancora';

  @override
  String get receivedImage_decodeAgain => 'Decodifica di nuovo';

  @override
  String get receivedImage_openSettings => 'Imposta';

  @override
  String get receivedImage_tapToProcess => 'Premi per elaborare';

  @override
  String get receivedImage_save => 'Salva immagine';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Ricostruito dall\'IA a partire da $bytes byte; i dettagli fini sono generati, non trasmessi.';
  }

  @override
  String get receivedImage_packetInfo => 'Informazioni sul pacchetto';

  @override
  String get receivedImage_parityRecovered =>
      'Un pacchetto è stato ricostruito dal pacchetto di recupero.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Ricostruito in $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Impossibile salvare l\'immagine';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'pacchetti',
      one: 'pacchetto',
    );
    return '$bytes byte · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds secondi';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String get map_copyCoordsFromMap => 'Copia coordinate';

  @override
  String get map_coordsCopied => 'Coordinate copiate';

  @override
  String get appSettings_yandexApiKey => 'Chiave API Yandex Tiles';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Non impostata: viene mostrato OpenStreetMap';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Inserisci la tua chiave dal pannello per sviluppatori di Yandex. Il piano gratuito di Tiles API consente fino a 30 richieste al secondo. Dati mappa © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Segreto di firma Yandex';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Non impostato: le richieste vengono inviate senza firma';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Facoltativo. Incolla il segreto di firma associato alla tua chiave nella console Yandex. Con la modalità di firma opzionale funzionano anche le richieste non firmate.';

  @override
  String get appSettings_yandexTileScale => 'Risoluzione dei tile Yandex';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Attuale: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Valori più alti richiedono lo stesso tile a una dimensione in pixel maggiore: più nitido su schermi densi, ma più traffico e spazio in cache.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Tile della mappa di Yandex Maps. Condizioni d’uso: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Mostra segnaposti da...';

  @override
  String get map_markerStyleTitle => 'Stile del segnaposto';

  @override
  String get map_markerStyleColor => 'Colore di riempimento';

  @override
  String get map_markerStyleIcon => 'Icona';

  @override
  String get map_removeMarkerForEveryone => 'Rimuovi per tutti';

  @override
  String get chat_poiRemoved => 'POI rimosso';

  @override
  String get chat_blockSender => 'Blocca mittente';

  @override
  String get chat_unblockSender => 'Sblocca mittente';

  @override
  String get chat_senderBlocked => 'mittente bloccato';

  @override
  String get chat_blockedSenders => 'Mittenti bloccati';

  @override
  String get chat_blockedSendersEmpty => 'Nessun mittente bloccato';

  @override
  String get chat_blockedSendersAllChannels => 'Tutti i canali';

  @override
  String get chat_blockSenderName => 'Nome del mittente';

  @override
  String get chat_hideBlockedSenderMessages => 'Nascondi le righe dei messaggi';

  @override
  String get chat_showBlockedSenderMessages => 'Mostra le righe dei messaggi';

  @override
  String get imageSend_previewShowAsReceived => 'Come lo vedranno';

  @override
  String get imageSend_previewShowOriginal => 'Mostra originale';

  @override
  String get imageSend_previewAsReceived => 'Ecco cosa vedranno i destinatari';

  @override
  String get imageSend_previewDecodeFailed =>
      'Impossibile decodificare l\'anteprima';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Mostra SNR/RSSI dell\'ultimo salto nei canali';

  @override
  String get repeater_cliClearNeighbors => 'Cancella elenco vicini';

  @override
  String get settings_backgroundPermissions =>
      'Richiedi di nuovo i permessi in background';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Verifica l\'esenzione dall\'ottimizzazione della batteria e richiedila di nuovo';

  @override
  String get settings_backgroundPermissionsGranted =>
      'Il permesso è già concesso';

  @override
  String get chat_selectSendAction => 'Seleziona azione di invio';

  @override
  String get chat_sendImageLora => 'Invia immagine tramite MeshCore';

  @override
  String get reaction_report => 'Reazioni emoji';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'La cronologia dei messaggi è stata migrata solo in parte';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Durante la migrazione non è stato possibile recuperare $histories conversazioni e $messages singoli messaggi. Il resto della cronologia è stato conservato.';
  }

  @override
  String get messageHistoryMigrationManage => 'Gestisci l\'archivio';

  @override
  String get settings_modSettingsMessageStorage => 'Archivio dei messaggi';

  @override
  String get messageHistoryDatabaseTitle => 'Gestione del database';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Statistiche, recupero e manutenzione della cronologia dei messaggi';

  @override
  String get messageHistoryDatabaseOverview => 'Stato del database';

  @override
  String get messageHistoryDatabasePath => 'Percorso del database';

  @override
  String get messageHistoryDatabaseFileSize => 'Dimensione del file';

  @override
  String get messageHistoryDatabaseDirectCount => 'Messaggi diretti';

  @override
  String get messageHistoryDatabaseChannelCount => 'Messaggi dei canali';

  @override
  String get messageHistoryDatabaseReclaimable => 'Spazio recuperabile';

  @override
  String get messageHistoryDatabaseQuarantine => 'Quarantena della migrazione';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Voci scartate: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => 'Nessuna voce scartata';

  @override
  String get messageHistoryDatabaseRetry => 'Riprova il recupero';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Ricontrollare la quarantena con il parser attuale e riportare nella cronologia i messaggi recuperati.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Recuperati: $restored, rimanenti: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Esporta la diagnostica';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Creare un rapporto senza il testo dei messaggi né le chiavi dei contatti.';

  @override
  String get messageHistoryDatabaseRecovery => 'Esporta i dati di recupero';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Creare un file con le sole voci scartate. Può contenere conversazioni private.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Esportazione di dati riservati';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'Il file di recupero contiene il testo originale dei messaggi scartati e gli identificatori delle conversazioni. Controllalo prima di condividerlo con qualcuno.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Eliminare la quarantena dopo l\'esportazione?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'Il file di recupero è stato salvato. Eliminare dal database i dati scartati che sono stati esportati?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Elimina la quarantena';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Eliminare i dati scartati senza possibilità di recupero.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Eliminare i dati scartati?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'Dopo l\'eliminazione i messaggi in quarantena non potranno più essere recuperati né esportati.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Manutenzione';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Libera lo spazio inutilizzato';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Restituire gradualmente al sistema operativo le pagine SQLite non utilizzate.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Per questo database serve prima un VACUUM completo.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (ricostruire completamente il database)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Ricostruire completamente il file del database. L\'operazione può richiedere tempo e spazio libero aggiuntivo.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Ricostruire completamente il database?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Non chiudere l\'applicazione fino al termine dell\'operazione. SQLite potrebbe richiedere spazio aggiuntivo pari alla dimensione attuale del database.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Copia il percorso';

  @override
  String get messageHistoryDatabasePathCopied => 'Percorso copiato';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'File salvato: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'File inviato al menu di condivisione del sistema';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Voci eliminate: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Operazione completata';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Operazione non riuscita: $error';
  }

  @override
  String get settings_supportDevelopment => 'Sostieni lo sviluppo';

  @override
  String get donate_intro =>
      'Grazie per essere passato!\nSe ti piace questa modifica, puoi sostenerne lo sviluppo con una donazione.';

  @override
  String get donate_tipLinkLabel => 'Link per le mance:';

  @override
  String get donate_upstreamAuthor =>
      'L\'autore del meshcore_open originale — zjs81 — accetta donazioni qui:';

  @override
  String get chat_canvasV4ToolText => 'Testo';

  @override
  String get chat_canvasV4TextAlignLeft => 'Sinistra';

  @override
  String get chat_canvasV4TextAlignCenter => 'Centro';

  @override
  String get chat_canvasV4TextAlignRight => 'Destra';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Larghezza area: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Dimensione carattere: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Invia un messaggio normale se è più compatto';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Recupera le ripetizioni dei pacchetti lunghi';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Riconoscere una copia dal registro RX del nostro messaggio di canale troncata dal limite del frame BLE';

  @override
  String get chat_canvasV4TextSize => 'Dimensione del testo';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Ricevuto un pacchetto di sottotipo sconosciuto ($namespace, sottotipo $subtype versione $version); potrebbe essere necessario aggiornare l\'app';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Ricevuto un pacchetto in un formato che questa app non sa leggere ($namespace); potrebbe essere necessario aggiornare l\'app';
  }

  @override
  String get chat_showWithoutMarkdown => 'Mostra senza Markdown';

  @override
  String get chat_showWithMarkdown => 'Mostra con Markdown';

  @override
  String get channels_scanQrInstructions =>
      'Punta la fotocamera sul codice QR di un canale';

  @override
  String get channels_invalidQrCode => 'Questo non è il codice QR di un canale';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Il canale \"$name\" è già stato aggiunto';
  }

  @override
  String get channels_shareQrHint =>
      'Scansiona il codice QR per aggiungere il canale.';

  @override
  String get channels_shareSecretKey => 'Chiave segreta';

  @override
  String get channels_shareRegionScope => 'Regione del canale';

  @override
  String get channels_shareKeyCopied => 'Chiave segreta copiata';

  @override
  String get channels_shareLinkCopied => 'Link copiato';

  @override
  String get channels_shareQrTapToCopy =>
      'Tocca il codice QR per copiarlo come immagine.';

  @override
  String get channels_shareQrTapToShare =>
      'Tocca il codice QR per salvarlo o condividerlo come immagine.';

  @override
  String get channels_shareQrImageCopied => 'Codice QR copiato come immagine';

  @override
  String get channels_shareQrImageFailed =>
      'Impossibile preparare l\'immagine del codice QR';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Il canale $name esiste già. Aggiornarne le proprietà?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Ricevi i messaggi diretti prima che il percorso sia completato';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Attenzione! La chiave privata del nodo verrà esportata nella memoria dell\'app, così che sia l\'app stessa, e non il nodo, a decifrare il pacchetto.';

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
      'Attivare la ricezione accelerata dei messaggi diretti?\nPer farlo, la chiave privata del nodo verrà estratta nella RAM dell\'app.';

  @override
  String get channelPath_incompletePaths => 'Percorsi incompleti';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Percorso incompleto $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Copia il percorso inverso';

  @override
  String get channelPath_invertedPathCopied => 'Percorso inverso copiato';

  @override
  String get discoveredContacts_alreadyAdded =>
      'Nodo già presente nei contatti';

  @override
  String get chat_floodRegionNode => 'Regione del nodo';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Regione del nodo: $region';
  }

  @override
  String get chat_floodRegionNone => 'Nessuna regione';

  @override
  String get chat_stopSending => 'interrompi invio';

  @override
  String get urlImage_enable => 'Abilita immagini URL';

  @override
  String get urlImage_possible =>
      'Possibile immagine URL; abilitala nelle Impostazioni.';

  @override
  String get settings_radioSettingsNotApplied =>
      'La radio non ha applicato queste impostazioni';

  @override
  String get settings_publicKeyCopied => 'Chiave pubblica copiata';

  @override
  String get channels_noFreeSlots => 'Tutti gli slot dei canali sono in uso';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Frequenza non valida (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => 'Da -9 a 30 dBm';

  @override
  String get repeater_recvErrors => 'Errori di ricezione';

  @override
  String get room_postsStored => 'Post';

  @override
  String get room_postsPushed => 'Post Inviati';

  @override
  String get repeater_cliRegionLoadActive =>
      'Modalità di caricamento regioni: invia un nome di regione per riga, indentato con spazi sotto la sua regione padre (aggiungi F dopo il nome per consentire il flood). Le righe non ricevono risposta. Invia una riga vuota per terminare, poi \"region save\" per salvare il risultato.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Riga di regione, o vuota per terminare';

  @override
  String get repeater_cliRegionLoadEnd => '(fine caricamento regioni)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definisce una catena di regioni in un solo comando: ogni nome viene aggiunto sotto il precedente; \"name,parent\" aggiunge il nome e continua sotto il padre indicato. Risponde con l\'elenco delle regioni.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Imposta il numero massimo di salti per l\'inoltro dei pacchetti flood privi di ambito regionale (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Imposta il numero massimo di salti per l\'inoltro degli annunci flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Mostra il numero massimo di salti per i pacchetti flood senza ambito regionale.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Mostra il numero massimo di salti per gli annunci flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Attiva o disattiva il guadagno RX (LNA) del modulo frontend LoRa. Le schede prive di questo modulo rispondono \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Attiva o disattiva il guadagno TX (PA) del modulo frontend LoRa. Le schede prive di questo modulo rispondono \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Mostra se il guadagno RX del modulo frontend LoRa è attivo.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Mostra se il guadagno TX del modulo frontend LoRa è attivo.';

  @override
  String get repeater_bridgeNote =>
      'Disponibile solo su firmware compilato con un bridge (RS232 o ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Oltre 158 byte: inviato al massimo $count volte';
  }

  @override
  String get contacts_notInNodeMemory => 'Non aggiunto alla memoria del nodo';

  @override
  String get contacts_addToNodeTitle => 'Aggiungere alla memoria del nodo?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return 'Solo l\'app conosce $contactName. Per accesso, richieste, condivisione e messaggi il contatto deve essere nella memoria del nodo.';
  }

  @override
  String get contacts_addToNodeFailed =>
      'Impossibile aggiungerlo alla memoria del nodo';

  @override
  String get contacts_addToNodeFull => 'La memoria del nodo è piena';

  @override
  String get channels_shareCopyLink => 'Copia link';

  @override
  String get dataFolder_inUseTitle => 'La cartella dei dati è già in uso';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Un\'altra copia dell\'app in esecuzione sta usando questa cartella dei dati:\n$path\n\nChiudi quella copia e avvia di nuovo l\'app.';
  }

  @override
  String get dataFolder_unavailableTitle =>
      'La cartella dei dati non è utilizzabile';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'L\'app conserva i suoi dati in questa cartella, ma non riesce a crearla né a scriverci:\n$path\n\nSposta l\'app in una cartella in cui è consentita la scrittura.';
  }

  @override
  String get dataFolder_missingPath =>
      'Il parametro --data-dir non indica alcuna cartella. Si scrive così: --data-dir=<percorso>.';

  @override
  String get dataFolder_otherFolderHint =>
      'All\'avvio, a una copia dell\'app si può assegnare una cartella dei dati propria: --data-dir=<percorso>. Un percorso relativo parte dalla cartella dell\'app.';

  @override
  String dataFolder_details(String error) {
    return 'Dettagli: $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Trovati dati di un\'installazione precedente';

  @override
  String dataTransfer_offerBody(String target) {
    return 'In precedenza l\'app conservava i suoi dati nelle cartelle di sistema. Possono essere copiati in questa cartella dei dati:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Copia da:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Dimensione: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Dimensione: calcolo in corso…';

  @override
  String get dataTransfer_offerCopiedBefore =>
      'Questi dati sono già stati copiati:';

  @override
  String get dataTransfer_offerNote =>
      'Le cartelle originali restano come sono. Prima di copiare, chiudi le altre copie dell\'app in esecuzione.';

  @override
  String get dataTransfer_copy => 'Copia';

  @override
  String get dataTransfer_startEmpty => 'Inizia con dati vuoti';

  @override
  String get dataTransfer_progressTitle => 'Copia dei dati';

  @override
  String dataTransfer_progress(String copied, String total) {
    return 'Copiati $copied di $total';
  }

  @override
  String get dataTransfer_progressNote =>
      'Se chiudi la finestra, la copia si interrompe; al prossimo avvio verrà proposta di nuovo.';

  @override
  String get dataTransfer_failedTitle => 'Impossibile copiare i dati';

  @override
  String get dataTransfer_failedBody =>
      'Le cartelle originali non sono state modificate. Al prossimo avvio la copia verrà proposta di nuovo; prima chiudi le altre copie dell\'app.';

  @override
  String get dataCleanup_title => 'Eliminare i vecchi dati?';

  @override
  String get dataCleanup_body =>
      'A un avvio precedente i dati sono stati copiati in questa cartella dei dati. Gli originali sono ancora nelle cartelle di sistema e si possono eliminare se qui c\'è tutto:';

  @override
  String get dataCleanup_note =>
      'Alle altre nuove copie dell\'app questi dati non verranno più proposti. Dalle cartelle condivise dei file temporanei e dei documenti vengono eliminati solo i file copiati qui.';

  @override
  String get dataCleanup_keep => 'Mantieni';

  @override
  String get dataCleanup_progress => 'Eliminazione dei vecchi dati…';

  @override
  String dataCleanup_partial(int count) {
    return 'Non è stato possibile svuotare alcune vecchie cartelle ($count): un\'altra copia dell\'app in esecuzione potrebbe tenere aperti i loro file. Al prossimo avvio la domanda verrà riproposta.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Usa anche per l\'ultimo messaggio dell\'autore';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Disattivato: la risposta all\'ultimo messaggio dell\'autore contiene solo una menzione. Attivato: viene gestito correttamente il caso in cui il tuo ultimo messaggio e quello degli altri non coincidono e sono messaggi diversi.';

  @override
  String get channelPath_deliveryConfirmedPath =>
      'Consegna confermata tramite il percorso';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Per questo messaggio non è ancora arrivata una conferma di consegna, oppure non è stato possibile determinare il percorso.';

  @override
  String get channelPath_deliveredDirectly =>
      'Consegnato direttamente, senza ripetitori';

  @override
  String get channelPath_incompletePathsNote =>
      'I pacchetti dei messaggi diretti contengono solo i salti rimanenti, non il percorso completo: ogni ripetitore, a turno, si toglie dal percorso rimanente.';

  @override
  String get discoveredContacts_previouslyHeard => 'nodi sentiti in precedenza';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'La modalità in background richiede: $requirement. Tocca di nuovo l\'opzione per passare all\'autorizzazione successiva.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'La modalità in background è disattivata, manca ancora: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications =>
      'l\'autorizzazione alle notifiche';

  @override
  String get map_wardriveRequirementLocationServices =>
      'la localizzazione del telefono attiva';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'l\'accesso alla posizione \"Consenti sempre\"';

  @override
  String get map_wardriveRequirementBattery =>
      'l\'ottimizzazione della batteria disattivata per l\'app';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'l\'attività in background consentita (senza restrizioni nelle impostazioni della batteria)';

  @override
  String get settings_modSettingsSenderNameScale =>
      'Dimensione dei nomi dei mittenti';

  @override
  String get reviewMode_dialogTitle => 'Entrare nella modalità revisione?';

  @override
  String get reviewMode_dialogBody =>
      'La modalità revisione si connette a una radio simulata con contatti, canali e messaggi di esempio. Non serve una radio reale.';

  @override
  String get reviewMode_confirm => 'Entra';

  @override
  String get reviewMode_cancel => 'Annulla';

  @override
  String get reviewMode_banner => 'Modalità revisione — dati simulati';

  @override
  String get reviewMode_sendTest => 'Invia messaggio di prova';

  @override
  String get reviewMode_testSent => 'A breve arriverà un messaggio di prova.';

  @override
  String get reviewMode_exit => 'Esci';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Impossibile avviare la modalità revisione: $error';
  }

  @override
  String get channels_waitForSync =>
      'I canali sono ancora in caricamento dalla radio. Riprova quando la sincronizzazione è terminata.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Il nome è troppo lungo (max $maxBytes byte).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: inserisci un valore';
  }

  @override
  String get losMapDetailTooltip => 'Dettaglio mappa';

  @override
  String get losUnitsTooltip => 'Unità';

  @override
  String get losDistance => 'Distanza';

  @override
  String get losClearance => 'Margine libero';

  @override
  String get losBlockedBy => 'Bloccato da';

  @override
  String get losObstruction => 'Ostacolo';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance da A';
  }

  @override
  String get losWorstBadge => 'PEGGIORE';

  @override
  String losBlockedAmount(Object amount) {
    return 'Bloccato $amount';
  }

  @override
  String get losFromA => 'Da A';

  @override
  String get losFromB => 'Da B';

  @override
  String get losElevation => 'Elevazione';

  @override
  String get losCenterOnMap => 'Centra sulla mappa';

  @override
  String get losStatusClear => 'Libero';

  @override
  String get losStatusMarginal => 'Al limite';

  @override
  String get losStatusBlocked => 'Bloccato';

  @override
  String get losStatusCheckingShort => 'Controllo';

  @override
  String get losStatusNoResult => 'Nessun risultato';

  @override
  String get losSelectedPill => 'Selezionato';

  @override
  String get gif_tapToLoad => 'Tocca per caricare la GIF';

  @override
  String get gif_loadFailedRetry =>
      'Impossibile caricare la GIF\nTocca per riprovare';

  @override
  String get qr_cameraPermissionDenied =>
      'Permesso della fotocamera negato.\nAbilita l\'accesso alla fotocamera nelle impostazioni.';

  @override
  String get qr_cameraUnsupported =>
      'Fotocamera non supportata su questo dispositivo.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Avvio della fotocamera non riuscito.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'Impossibile scaricare il modello di immagine: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Nascondi: resta nascosto finché non lasci la mappa.';

  @override
  String get map_markerRemoveHint =>
      'Rimuovi: resta nascosto finché non lo ripristini dal menu dei filtri.';

  @override
  String get map_markerRemoved => 'Segnaposto rimosso';

  @override
  String get map_restoreRemovedMarkers => 'Ripristina segnaposti rimossi';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count rimossi';
  }

  @override
  String map_markersRestored(Object count) {
    return '$count segnaposti ripristinati';
  }

  @override
  String get map_setLocationConfirmTitle => 'Impostare come tua posizione?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Il tuo nodo annuncerà questa posizione:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Imposta posizione';

  @override
  String get map_locationSetSuccess => 'Posizione del nodo aggiornata';

  @override
  String get map_locationSetFailed =>
      'Il dispositivo non ha confermato la nuova posizione. Riprova.';

  @override
  String map_poiClusterTitle(Object count) {
    return '$count segnaposti qui';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '$count segnaposti condivisi. Tocca per elencarli.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Tu e $count segnaposti';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Segnaposto condiviso: $label';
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
    return 'Download annullato. $count tile salvate nella cache.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Area troppo grande';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Quest\'area richiede $count tile, più del limite di $max. Scegli un\'area più piccola o riduci lo zoom massimo.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Questo cancella tutti i messaggi di questa conversazione da questo dispositivo. Non può essere annullato.';

  @override
  String get channels_clearChatConfirm =>
      'Questo cancella tutti i messaggi di questo canale da questo dispositivo, comprese le immagini ricevute. Non può essere annullato.';

  @override
  String get channels_timeNow => 'ora';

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
    return '$days g';
  }

  @override
  String channels_indexChip(Object index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Sconosciuto';

  @override
  String get pathMap_noSelfGpsFix => 'Il nodo locale non ha un fix GPS';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Impossibile inviare il tracciamento del percorso: $error';
  }

  @override
  String get losErrorNoInternet =>
      'I dati di altitudine richiedono una connessione a Internet';

  @override
  String get losResultStale =>
      'Non aggiornato: l\'altezza dell\'antenna è cambiata';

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
  String get telemetry_loading => 'Caricamento della telemetria…';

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
      'Non connesso a una radio. Connettiti e riprova.';

  @override
  String get settings_requiresConnection => 'Connettiti a una radio per usarlo';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Potenza TX non valida ($min - $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved =>
      'Impostazioni del contatto salvate';

  @override
  String get settings_batteryToggleHint =>
      'Tocca per passare tra percentuale e tensione';

  @override
  String get settings_publicKeyCopyHint => 'Copia chiave pubblica';

  @override
  String get settings_locationClearHelper =>
      'Lascia vuoti entrambi i campi per rimuovere la tua posizione.';

  @override
  String get settings_locationCleared => 'Posizione rimossa';

  @override
  String get settings_regionFetchDiscovering => 'Ricerca di ripetitori vicini…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Interrogazione del ripetitore $current di $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Nessun ripetitore noto per ora. Aggiungi un ripetitore come contatto o attendi che ne annunci uno, poi riprova.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Nessun ripetitore vicino ha risposto. Avvicinati a un ripetitore e riprova.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Instradamento';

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
  String get appSettings_imageMessagesSection => 'Messaggi immagine';

  @override
  String get appSettings_showApiKey => 'Mostra chiave API';

  @override
  String get appSettings_hideApiKey => 'Nascondi chiave API';

  @override
  String get translation_defaultModelName => 'Modello';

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
  String get repeater_radioDisconnected => 'Radio disconnessa';

  @override
  String get repeater_radioDisconnectedHint =>
      'Riconnettiti alla radio per inviare comandi, aggiornare o salvare le modifiche.';

  @override
  String get repeater_cliSend => 'Invia comando';

  @override
  String get repeater_cliCopyTranscript => 'Copia trascrizione';

  @override
  String get repeater_cliShareTranscript => 'Condividi trascrizione';

  @override
  String get repeater_cliTranscriptCopied => 'Trascrizione copiata';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Cancellare la cronologia dei comandi? Non può essere annullato.';

  @override
  String get repeater_cliSearchCommands => 'Cerca comandi';

  @override
  String get repeater_cliNoMatchingCommands => 'Nessun comando corrispondente';

  @override
  String get debugLog_clearConfirm =>
      'Cancellare tutte le voci del registro? Non può essere annullato.';

  @override
  String get repeater_unsavedChangesTitle => 'Modifiche non salvate';

  @override
  String get repeater_unsavedChangesMessage =>
      'Hai modifiche non salvate sul ripetitore.';

  @override
  String get repeater_discardChanges => 'Scarta';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: comando inviato. Il ripetitore non risponde a questo comando.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $value non è valido';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'Potenza TX $value fuori intervallo ($min - $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'La chiave privata deve essere di esattamente $length caratteri esadecimali';
  }

  @override
  String get contacts_advertFailed => 'Impossibile inviare l\'annuncio';

  @override
  String get contacts_manageGroups => 'Gestisci gruppi';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Prefisso della chiave $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Connesso a';

  @override
  String get usbChooseSerialPort => 'Scegli porta seriale';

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
      'Eliminare i dati del canale solo per questo nodo o nella cronologia unificata di tutti i nodi dell\'app?';

  @override
  String get channels_dataScopeThisNode => 'Questo nodo';

  @override
  String get channels_dataScopeAllNodes => 'Tutti i nodi';

  @override
  String get chat_historyLinkBanner =>
      'Esiste una cronologia dei messaggi per un contatto con questo nome, ma con un\'altra chiave.';

  @override
  String get chat_historyLinkAttach => 'Collega';

  @override
  String get chat_historyLinkTitle => 'Collegare la cronologia?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'È stata trovata una cronologia per un contatto di nome \"$name\" con un\'altra chiave ($key). Collegala a questa chat solo se sei sicuro che si tratti della stessa persona e non di un omonimo. Le due chiavi diventeranno allora un unico contatto nell\'app.';
  }

  @override
  String get chat_historyLinked => 'La cronologia è stata collegata.';

  @override
  String get scanner_getNodeTitle => 'Ti serve un nuovo nodo?';

  @override
  String get scanner_getNodeBody =>
      'Grande come un portafoglio, funziona con MeshCore, GPS dual-band, impermeabile, 5 giorni di batteria.';

  @override
  String get scanner_getNodeAction => 'Prendilo qui';

  @override
  String get scanner_getNodeDisclosure =>
      'Link di affiliazione: ogni acquisto sostiene MeshCore Open.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Mappa della rete';

  @override
  String get networkMap_uploadTitle => 'Condividi ciò che sente la mia radio';

  @override
  String get networkMap_uploadExplanation =>
      'Quando è attivo e la tua radio è connessa, l\'app invia un breve riepilogo dei pacchetti sentiti dalla tua radio alla mappa della rete di MeshCore Open, così tutti possono vedere quali ripetitori esistono e come sono collegati. Invia tipo, percorso, hop, intensità del segnale e dimensione di ogni pacchetto, oltre a nomi e posizioni approssimative dei ripetitori ricavati dai loro advert. Non invia mai il testo dei messaggi, chi parla con chi, i nomi dei canali, i tuoi contatti né la tua posizione esatta: le posizioni sono arrotondate a circa 2 km e la tua app riceve ogni giorno un nuovo ID casuale.';

  @override
  String get networkMap_whatWeCollect => 'Cosa raccogliamo';

  @override
  String get networkMap_promptTitle =>
      'Vuoi aiutare a costruire la mappa della rete?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open può condividere ciò che sente la tua radio con la mappa pubblica della rete su map.meshcoreopen.org, così tutti possono vedere quali ripetitori esistono e come sono collegati.\n\nNon invia mai il testo dei messaggi, chi parla con chi, i nomi dei canali, i tuoi contatti né la tua posizione esatta. Le posizioni sono arrotondate a circa 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Puoi cambiarlo in qualsiasi momento in Impostazioni → Impostazioni App → Mappa della rete.';

  @override
  String get networkMap_promptAccept => 'Condividi';

  @override
  String get networkMap_promptDecline => 'No, grazie';

  @override
  String get networkMap_statusOff => 'Disattivato. Non viene inviato nulla.';

  @override
  String get networkMap_statusWaiting =>
      'Attivo. In attesa della connessione con la radio.';

  @override
  String get networkMap_statusNothingSent => 'Attivo. Ancora nulla inviato.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Ultimo invio $time. $count pacchetti oggi.';
  }

  @override
  String get networkMap_sourceLocal => 'Locale';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Entrambi';

  @override
  String get networkMap_sourceLocalHint => 'Nodi ricevuti dalla tua radio';

  @override
  String get networkMap_sourceOnlineHint =>
      'Ripetitori dalla mappa di rete online';

  @override
  String get networkMap_sourceBothHint =>
      'Nodi della tua radio e mappa di rete online';

  @override
  String get networkMap_zoomInHint =>
      'Ingrandisci per vedere la mappa della rete online';

  @override
  String get networkMap_loadFailed =>
      'Impossibile caricare la mappa della rete online';

  @override
  String get networkMap_inYourContacts => 'Nei tuoi contatti';

  @override
  String get networkMap_status => 'Stato';

  @override
  String get networkMap_statusActive => 'Attivo nell\'ultima ora';

  @override
  String get networkMap_statusRecent => 'Sentito nell\'ultimo giorno';

  @override
  String get networkMap_statusStale => 'Non sentito di recente';

  @override
  String get networkMap_confirmed => 'Confermato';

  @override
  String get networkMap_singleSource => 'Fonte singola, non ancora confermato';

  @override
  String get networkMap_reports => 'Segnalazioni';

  @override
  String get networkMap_locationEstimated =>
      'Posizione approssimativa, stimata in base a chi l\'ha sentito';

  @override
  String get networkMap_locationAdvertised =>
      'Posizione approssimativa, dal suo advert';

  @override
  String get networkMap_heardByRadio => 'Sentito dalla tua radio';

  @override
  String get networkMap_inYourArea => 'Nella tua zona';

  @override
  String get networkMap_farAway =>
      'Troppo lontano. La gestione non lo raggiungerà.';

  @override
  String get networkMap_addToContacts => 'Aggiungi ai contatti';

  @override
  String get networkMap_manage => 'Gestisci';

  @override
  String get networkMap_addedToContacts => 'Aggiunto ai contatti';

  @override
  String get networkMap_addFailed => 'Impossibile aggiungere ai contatti';

  @override
  String get networkMap_unnamed => 'Ripetitore senza nome';

  @override
  String get channelPath_sendAttemptsLabel => 'Tentativi di invio';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Nascondi l\'interruttore del silenziamento del canale';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Pausa prima del reinvio: $seconds s';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tentativi',
      one: '$count tentativo',
    );
    return 'Non propagato nella rete in $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Mittente';

  @override
  String get channels_senderNameDefault => 'predefinito';

  @override
  String get channels_senderNameTitle => 'Nome del mittente';

  @override
  String get channels_senderNameBody =>
      'Puoi cambiare il nome per questo canale.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max byte';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Un canale con firma MCMP invia con il nome del nodo.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Richiede un firmware con codice di versione 13 o successivo.';

  @override
  String get channels_senderNamePrivateRegion =>
      'La chiave della regione si trova sul ripetitore, quindi il nome non può essere cambiato.';

  @override
  String get channels_senderNameResetBySign =>
      'Il nome del mittente impostato per questo canale verrà reimpostato.';

  @override
  String get powerSaving_title => 'Risparmio energetico';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Analizza l\'avanzamento solo durante l\'invio';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Non analizza i frame radio per l\'avanzamento della consegna diretta finché non ci sono invii tracciati. La ricezione dei messaggi e le conferme di consegna restano invariate.';

  @override
  String get powerSaving_cacheChannelKeyHashes =>
      'Memorizza nella cache i parametri dei canali';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Riutilizza l\'hash calcolato di una chiave di canale invariata durante l\'elaborazione dei pacchetti in arrivo. La verifica e la decifratura dei messaggi restano invariate.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Sospendi le animazioni di stato nascoste';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Ferma i puntini di invio e gli indicatori pulsanti fuori dall\'area visibile, sotto un\'altra schermata e quando l\'app è inattiva. Gli indicatori visibili restano animati.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Indicatori di stato statici';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Sostituisce l\'animazione dei puntini di invio e la pulsazione leggera degli indicatori di stato con indicatori statici, anche sullo schermo. Stati, contatori di ripetizioni ed elaborazione dell\'invio restano invariati.';

  @override
  String get powerSaving_reduceBlePluginLogs =>
      'Meno log diagnostici Bluetooth';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Riduce l\'output diagnostico Bluetooth su Android, iOS e macOS. Avvisi, errori e il registro dei frame dell\'app restano invariati. Nessun effetto su Windows, Linux e nel browser.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Rimanda le descrizioni del registro dei frame';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Crea la descrizione testuale quando serve per la visualizzazione o la copia. I dati del frame e l\'ora vengono salvati subito; il contenuto del registro e la protezione dei dati privati restano invariati.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'Intervallo di aggiornamento dell\'interfaccia';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Raggruppa gli aggiornamenti ordinari durante un flusso di eventi. Un intervallo più lungo rende la visualizzazione meno immediata. L\'elaborazione di pacchetti e conferme non viene ritardata; i cambiamenti di stato della connessione mantengono la finestra originale di 50 ms.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'Profilo';

  @override
  String get powerSaving_disabled => 'Disattivato';

  @override
  String get powerSaving_balanced => 'Bilanciato';

  @override
  String get powerSaving_economical => 'Economico';

  @override
  String get powerSaving_maximum => 'Risparmio massimo';

  @override
  String get powerSaving_custom => 'Impostazioni personalizzate';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Intervallo delle statistiche radio con schermata nascosta';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Si applica quando la schermata delle statistiche radio è coperta o l\'app è inattiva. La schermata visibile continua ad aggiornarsi ogni secondo. Altre funzioni possono richiedere aggiornamenti più frequenti.';

  @override
  String get powerSaving_customDescription =>
      'I valori minimi mantengono il comportamento originale. Le tue impostazioni personalizzate vengono salvate separatamente dai profili predefiniti.';

  @override
  String get powerSaving_presetDescription =>
      'I valori del profilo predefinito sono fissi. Per modificarli singolarmente, scegli \"Impostazioni personalizzate\".';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Sospendi il polling per l\'indicatore radio nascosto';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Interrompe il polling per l\'indicatore quando è nascosto, coperto da un\'altra schermata o l\'app è inattiva. L\'invio dei messaggi e gli altri utilizzi del polling mantengono gli aggiornamenti necessari.';

  @override
  String get powerSaving_batteryInterval =>
      'Intervallo di lettura della batteria del nodo';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Si applica con l\'app aperta e in background. La soglia di silenzio per il controllo della connessione è di $minutes min; un intervallo più lungo ritarda il rilevamento di una connessione muta. L\'aggiornamento manuale resta disponibile.';
  }

  @override
  String get powerSaving_gpsInterval =>
      'Intervallo di aggiornamento del GPS del nodo';

  @override
  String get powerSaving_gpsDescription =>
      'Si applica con l\'app aperta e in background, solo se il GPS è attivo sul nodo. Un intervallo più lungo rende meno attuale la posizione mostrata del nodo. Il GPS del telefono e il wardrive si configurano separatamente.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Sospendi la pulizia delle immagini a riposo';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'La pulizia viene eseguita solo finché ci sono immagini incomplete o immagini appena completate conservate per riconoscere i duplicati. Il tempo di attesa per i pacchetti mancanti non cambia.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Sospendi le GIF nascoste';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Ferma i fotogrammi delle GIF fuori dall\'area visibile, sotto un\'altra schermata e quando l\'app è inattiva. Al ritorno la riproduzione riprende, a meno che tu non abbia messo in pausa la GIF manualmente.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Pausa tra le riconnessioni in background';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Solo BLE e TCP, dopo le prime sei pause di 1/2/4/8/16/30 secondi. Si applica quando l\'app è inattiva; tornando nell\'app si ripristina il ritmo normale. Una pausa più lunga può ritardare il ripristino della connessione. Il tempo di connessione si aggiunge alla pausa.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'Consenti la sospensione della CPU ogni volta che è possibile';

  @override
  String get powerSaving_cpuSleepBle => 'Con una connessione BLE';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Consenti al dispositivo di sospendersi tra un\'operazione e l\'altra. Le singole opzioni si applicano in background; tutti gli scenari attivi devono consentire la sospensione. L\'opzione \"Sempre\" si applica a prescindere dallo scenario.';

  @override
  String get powerSaving_cpuSleepProxy => 'Con il proxy companion in funzione';

  @override
  String get powerSaving_cpuSleepTcp => 'Con una connessione TCP';

  @override
  String get powerSaving_cpuSleepTitle => 'Sospensione della CPU (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'Con il wardrive in funzione';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Sempre, senza eccezioni';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Rilascia del tutto i nostri wake lock della CPU, anche durante le operazioni. La sospensione del dispositivo può ritardarle o interromperle. I wake lock di Android e degli altri componenti non cambiano.';

  @override
  String get powerSaving_blePriorityTitle =>
      'Modalità di connessione BLE al nodo';

  @override
  String get powerSaving_blePriorityDescription =>
      'Si applica dopo la riconnessione al nodo. \"Originale\" non richiede modifiche; High dà priorità alla velocità, Low power al risparmio energetico. I parametri effettivi li scelgono Android e il nodo; la modalità a basso consumo può rallentare lo scambio.';

  @override
  String get powerSaving_bleOriginal => 'Originale';

  @override
  String get powerSaving_bleBalanced => 'Bilanciata (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Alta velocità (High)';

  @override
  String get powerSaving_bleLowPower => 'Risparmio energetico (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock =>
      'Non tenere attivo il Wi-Fi per TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Consenti il normale risparmio energetico del Wi-Fi con una connessione TCP al nodo, anche tramite Tailscale. Si applica subito, sullo schermo e in background; il servizio in background e l\'impostazione di sospensione della CPU non cambiano. Su alcuni dispositivi sono possibili ritardi o interruzioni della connessione.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Riduci la riscrittura delle statistiche di consegna';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Aggiorna solo la parte modificata delle statistiche di consegna salvate. Contenuto e ordine restano invariati, il salvataggio non viene ritardato ulteriormente.';

  @override
  String get powerSaving_iosImmortalizerTitle =>
      'iOS: esecuzione in background';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Opzioni sperimentali per il mantenimento integrato di TCP in background. Disponibili tramite \"Impostazioni personalizzate\"; i valori originali mantengono il comportamento attuale. La protezione dei frame e della GPU resta attiva.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Sospendi la pianificazione dei frame dell\'interfaccia in background';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Elaborazione ridotta degli hook nativi';

  @override
  String get powerSaving_iosImmortalizerMode =>
      'Modalità di mantenimento in background';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Originale (hook e audio silenzioso)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Senza audio (sperimentale)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Senza audio silenzioso, iOS può sospendere l\'app e la consegna dei messaggi. Le impostazioni audio vengono conservate, ma in questa modalità non si applicano.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'Frequenza di campionamento del file di silenzio';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Originale: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'In base all\'uscita audio effettiva';

  @override
  String get powerSaving_iosImmortalizerBuffer => 'Buffer I/O audio preferito';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Una richiesta a iOS, non una durata hardware garantita. \"Sistema\" lascia invariata la preferenza originale. Il valore accettato è visibile nella diagnostica.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'Sistema (preferenza originale)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Durata del ciclo di silenzio';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'In origine 1 secondo. Un ciclo PCM più lungo occupa più memoria; un risparmio di batteria non è stato accertato.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'CLI del nodo: $nodeName';
  }

  @override
  String get companionCli_description =>
      'Console di servizio del nodo connesso';

  @override
  String get companionCli_noNode => 'Nessun nodo selezionato';

  @override
  String get companionCli_localOnly =>
      'I comandi vengono eseguiti solo sul nodo attualmente connesso';

  @override
  String get companionCli_sharedHistory =>
      'Cronologia comune con indicazione del nodo';

  @override
  String get companionCli_empty =>
      'La cronologia della console è vuota. Prova il comando ver.';

  @override
  String get companionCli_command => 'Comando';

  @override
  String get companionCli_send => 'Esegui comando';

  @override
  String get companionCli_emptyReply => 'È arrivata una risposta vuota';

  @override
  String get companionCli_unavailable =>
      'Per inviare serve un companion connesso con versione del protocollo 14 o successiva (MeshCore 1.18+). La cronologia resta consultabile.';

  @override
  String get companionCli_busy => 'Attendi che il comando in corso finisca.';

  @override
  String get companionCli_invalidCommand =>
      'Inserisci un solo comando senza a capo né byte nulli, di almeno due byte UTF-8.';

  @override
  String get companionCli_tooLong =>
      'Il comando supera il limite: al massimo 172 byte UTF-8; i parametri di set radio, al massimo 131 byte.';

  @override
  String get companionCli_tagExhausted =>
      'Gli identificatori delle richieste CLI sono esauriti. Riavvia l\'app per iniziare una nuova sessione sicura.';

  @override
  String get companionCli_timeout =>
      'Nessuna risposta in tempo. Il comando potrebbe essere stato eseguito; non verrà ripetuto automaticamente. La connessione viene rinnovata.';

  @override
  String get companionCli_protocolError =>
      'Il nodo o il proxy ha rifiutato la richiesta.';

  @override
  String get companionCli_disconnected =>
      'La connessione o il nodo sono cambiati. Il comando non riprenderà automaticamente.';

  @override
  String get companionCli_historyError =>
      'Impossibile leggere o salvare la cronologia della console.';

  @override
  String get companionCli_sendFailed =>
      'Non è stato possibile confermare l\'invio. Il comando non verrà ripetuto automaticamente.';

  @override
  String get cliHistory_temporary =>
      'In questo browser la cronologia CLI resta solo fino al ricaricamento della pagina. Non viene salvata nelle impostazioni.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Cancellare la cronologia di questa console per il nodo attuale? La cronologia degli altri nodi verrà conservata. Un comando in esecuzione non verrà annullato.';

  @override
  String get companionCli_helpNote =>
      'I comandi vengono eseguiti sul nodo companion connesso. Tocca un comando per inserirlo, sostituisci i parametri <...> e tocca invia. La disponibilità dipende dal firmware e dalla scheda.';

  @override
  String get companionCli_helpGetTimezone =>
      'Mostra lo scostamento da UTC impostato, in ore.';

  @override
  String get companionCli_helpSetTimezone =>
      'Imposta lo scostamento da UTC da −12 a +14 ore, anche con valori frazionari.';

  @override
  String get companionCli_helpSetPin =>
      'Imposta il PIN BLE. Dopo set pin inserisci il tuo PIN numerico.';

  @override
  String get companionCli_helpGetCad =>
      'Mostra se il rilevamento dell\'attività del canale (CAD) è attivo o disattivo.';

  @override
  String get companionCli_helpSetCad =>
      'Attiva o disattiva il rilevamento dell\'attività del canale (CAD).';

  @override
  String get companionCli_helpGetRxGain =>
      'Mostra se è attivo il guadagno di ricezione potenziato del chip radio.';

  @override
  String get companionCli_helpSetRxGain =>
      'Attiva o disattiva il guadagno di ricezione potenziato. Richiede il supporto del driver radio.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Mostra la modalità di lunghezza dell\'hash del percorso dei pacchetti flood: 0 = 1 byte, 1 = 2 byte, 2 = 3 byte per salto.';

  @override
  String get companionCli_helpSetTx =>
      'Imposta la potenza di trasmissione LoRa in dBm e la applica subito tramite il driver radio.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Questi comandi sono disponibili solo nei firmware compilati con l\'interfaccia Wi-Fi. Le modifiche alla configurazione richiedono un riavvio.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Mostra il nome della rete Wi-Fi impostata (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Mostra in chiaro la password Wi-Fi salvata.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Mostra se il Wi-Fi è abilitato nelle impostazioni: 0 o 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Mostra se il nodo è attualmente connesso al Wi-Fi.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Mostra l\'indirizzo IP del nodo sul Wi-Fi oppure segnala l\'assenza di connessione.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Imposta il nome della rete Wi-Fi. Riavvia per applicarlo.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Imposta la password Wi-Fi. Riavvia per applicarla.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Abilita (1) o disabilita (0) il Wi-Fi. Riavvia per applicare.';

  @override
  String get companionCli_helpClearWifi =>
      'Cancella il nome della rete e la password Wi-Fi salvati. Riavvia per applicare.';

  @override
  String get companionCli_helpHardwareTitle => 'Comandi specifici della scheda';

  @override
  String get companionCli_helpHardwareNote =>
      'I comandi del guadagno FEM dipendono dalla scheda e dal modulo front-end. I comandi della ventola sono disponibili su T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Mostra la modalità della ventola, la temperatura, lo stato della ventola e il tempo di raffreddamento su T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Imposta la modalità della ventola del T-Beam 1W: accesa, spenta o automatica.';

  @override
  String get companionCli_helpSetFanLow =>
      'Imposta la soglia di temperatura inferiore della ventola in °C: 0–100, sotto fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Imposta la soglia di temperatura superiore della ventola in °C: sopra fan.lo, al massimo 120.';

  @override
  String get updates_automaticCheck => 'Cerca aggiornamenti su GitHub';

  @override
  String get updates_check => 'Cerca aggiornamenti';

  @override
  String get updates_checking => 'Ricerca aggiornamenti…';

  @override
  String get updates_available =>
      'Aggiornamento disponibile! Apri le versioni…';

  @override
  String get updates_found =>
      'È disponibile una nuova versione! Tocca per aprire la pagina delle versioni.';

  @override
  String get updates_notFound => 'Nessun aggiornamento trovato';

  @override
  String get updates_failed => 'Impossibile verificare gli aggiornamenti';

  @override
  String get updates_commitUnknown => 'non indicato';

  @override
  String get updates_errorMissingCommit =>
      'Questa build non contiene lo SHA completo del commit dell’applicazione.';

  @override
  String get updates_errorUnknownCommit =>
      'Il commit della build installata non è disponibile nel repository GitHub.';

  @override
  String get updates_errorDiverged =>
      'Le cronologie della build installata e della versione sono divergenti; non è possibile stabilire quale sia più recente.';

  @override
  String get updates_errorNetwork =>
      'GitHub non è raggiungibile. Controlla la connessione Internet.';

  @override
  String get updates_errorTimeout => 'GitHub non ha risposto in tempo.';

  @override
  String get updates_errorRateLimit =>
      'GitHub ha temporaneamente limitato le richieste. Riprova più tardi.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub ha restituito l’errore HTTP $code.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub ha restituito dati della versione o del commit non validi.';

  @override
  String get updates_errorStorage =>
      'Impossibile salvare lo stato della verifica degli aggiornamenti.';

  @override
  String get updates_errorBrowser =>
      'Impossibile aprire la pagina delle versioni nel browser.';

  @override
  String get notification_lowBatteryTitle => 'Batteria scarica';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Batteria di $deviceName: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Le impostazioni radio sono state applicate, ma il nodo non ha confermato la nuova dimensione dell’hash del percorso';

  @override
  String get channels_notificationSettings => 'Impostazioni notifiche';

  @override
  String get channels_notifyAll => 'Tutti i messaggi';

  @override
  String get channels_notifyMentionsOnly => 'Solo menzioni';

  @override
  String get channels_notifyNone => 'Silenziato';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notifiche: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Più contatti condividono questo prefisso. Il nome è solo un\'ipotesi; le azioni sul contatto non sono disponibili per questa voce.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Tocca altri nodi per aggiungere salti, scegli come ritorna la traccia, poi tocca Avvia tracciamento del percorso.';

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
  String get map_pathTraceModeRoundTrip => 'Andata e ritorno';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'La traccia passa per questi salti e torna indietro nello stesso modo.';

  @override
  String get map_pathTraceModeAsEntered => 'Come inserito';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'La traccia segue esattamente questi salti. Aggiungi tu i salti del ritorno.';

  @override
  String get map_pathTraceViewLast => 'Vedi ultimo risultato';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'La radio non ha confermato la rimozione. Il contatto non è stato rimosso.';

  @override
  String get contacts_removeAutoAddNote =>
      'La tua radio aggiunge automaticamente questo tipo di contatto, quindi tornerà alla prossima volta che invierà un annuncio. Disattiva l\'aggiunta automatica nelle impostazioni dei contatti per mantenerlo rimosso.';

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
      'Unisciti a un canale o a una community con il suo codice QR.';

  @override
  String get channels_joinChannelTitle => 'Unisciti al canale';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Aggiungere \"$name\" alla tua radio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" è già sulla tua radio';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Aggiorna posizione';

  @override
  String get map_locationUpdated => 'Posizione aggiornata';

  @override
  String map_locationNotShared(String name) {
    return '$name ha risposto senza posizione';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Nessuna risposta da $name';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Numero massimo di salti in flood per gli advert';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Numero massimo di salti che un advert diffuso in flood può percorrere (0-64, predefinito 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Numero massimo di salti in flood senza regione';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Numero massimo di salti per i flood senza ambito regionale (0-64, predefinito 64). Un valore basso come 3 mantiene locale il traffico senza regione.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Come il massimo in flood';

  @override
  String get repeater_rxDelay => 'Ritardo di ricezione';

  @override
  String get repeater_rxDelayHelper =>
      'Trattiene i pacchetti flood ricevuti con segnale debole prima di inoltrarli, così i percorsi con segnale forte passano per primi e vengono inviati meno duplicati (0-20, 0 lo disattiva).';

  @override
  String get repeater_cad => 'Rilevamento dell\'attività del canale';

  @override
  String get repeater_cadHelper =>
      'Ascolta l\'attività prima di trasmettere e attende finché il canale è occupato. Funziona insieme alla soglia di interferenza.';

  @override
  String get repeater_adcMultiplier =>
      'Calibrazione della tensione della batteria';

  @override
  String get repeater_adcMultiplierHelper =>
      'Moltiplicatore della lettura della tensione della batteria (0-10). 0 usa il valore predefinito della scheda.';

  @override
  String get repeater_boardSupportNote =>
      'Non tutte le schede lo supportano. Le schede non supportate rifiutano la modifica.';

  @override
  String get repeater_extraSf => 'Fattori di diffusione (SF) aggiuntivi';

  @override
  String get repeater_extraSfHelper =>
      'Fino a 3 fattori di diffusione (SF) in più su cui ascoltare contemporaneamente, separati da virgole (ad esempio 9,10). Lascia vuoto per disattivare.';

  @override
  String get repeater_lr2021Only =>
      'Solo per repeater con radio LR2021. Gli altri repeater non hanno questa impostazione e la rifiutano.';

  @override
  String get chatBackground_choosePicture => 'Scegli un\'immagine';

  @override
  String get chatBackground_fade => 'Dissolvenza';

  @override
  String get chatBackground_none => 'Nessuno';

  @override
  String get chatBackground_picture => 'Immagine';

  @override
  String get chatBackground_pictureFailed =>
      'Impossibile usare questa immagine';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Il tuo tema \"$name\" imposta lo sfondo in tutte le chat. Disattivalo nel tema per usare questo.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Solo per questa chat';

  @override
  String get chatBackground_title => 'Sfondo della chat';

  @override
  String get themes_accent => 'Colore di risalto';

  @override
  String get themes_accentHelp =>
      'Pulsanti, elementi evidenziati e i tuoi fumetti nella chat';

  @override
  String get themes_background => 'Sfondo';

  @override
  String get themes_backgroundHelp => 'Uno sfondo scuro crea un tema scuro';

  @override
  String get themes_builtIn => 'Integrati';

  @override
  String get themes_chatBackground => 'Sfondo della chat';

  @override
  String get themes_chatBackgroundEverywhere => 'Usa in tutte le chat';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Sostituisce anche gli sfondi impostati sulle singole chat';

  @override
  String get themes_chatBackgroundHelp =>
      'Mostrato nelle chat che non hanno uno sfondo proprio';

  @override
  String get themes_codeCopied => 'Codice tema copiato';

  @override
  String get themes_copyCode => 'Copia codice tema';

  @override
  String themes_copyName(String name) {
    return 'Copia di $name';
  }

  @override
  String get themes_create => 'Crea tema';

  @override
  String get themes_customize => 'Personalizza una copia';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Colori standard, segue l\'impostazione Chiaro / Scuro';

  @override
  String themes_deleteConfirm(String name) {
    return 'Eliminare il tema \"$name\"?';
  }

  @override
  String get themes_editTitle => 'Modifica tema';

  @override
  String get themes_exportAll => 'Esporta i miei temi';

  @override
  String get themes_exportFailed => 'Impossibile esportare i temi';

  @override
  String get themes_exportFile => 'Esporta su file';

  @override
  String get themes_hexColor => 'Colore esadecimale';

  @override
  String get themes_iconChanged => 'Modificata';

  @override
  String get themes_iconPictureFailed => 'Impossibile usare questa immagine';

  @override
  String get themes_iconRepeater => 'Ripetitori';

  @override
  String get themes_iconReset => 'Usa l\'icona predefinita';

  @override
  String get themes_iconRoom => 'Stanze';

  @override
  String get themes_iconSend => 'Pulsante di invio';

  @override
  String get themes_iconSensor => 'Sensori';

  @override
  String get themes_iconUsePicture => 'Usa un\'immagine';

  @override
  String get themes_icons => 'Icone';

  @override
  String get themes_iconsHelp =>
      'Tocca un\'icona per sostituirla con un\'altra icona o con una tua immagine';

  @override
  String get themes_import => 'Importa tema';

  @override
  String get themes_importFile => 'Importa da file';

  @override
  String get themes_importFileNone => 'Nessun tema trovato in questo file';

  @override
  String themes_importFileResult(int count) {
    return 'Importati $count temi';
  }

  @override
  String get themes_importHint => 'Incolla un codice tema';

  @override
  String get themes_importInvalid => 'Questo non è un codice tema valido';

  @override
  String themes_imported(String name) {
    return 'Tema \"$name\" aggiunto';
  }

  @override
  String get themes_lowContrast =>
      'Il colore di risalto si vede male su questo sfondo';

  @override
  String get themes_mapMarkers => 'Indicatori della mappa';

  @override
  String get themes_mapMarkersHelp =>
      'Sostituisci gli indicatori dei nodi e il tuo sulla mappa';

  @override
  String get themes_myThemes => 'I miei temi';

  @override
  String get themes_myThemesEmpty =>
      'Crea il tuo tema scegliendo uno sfondo e un colore di risalto.';

  @override
  String get themes_name => 'Nome';

  @override
  String get themes_nameRequired => 'Dai un nome al tuo tema';

  @override
  String get themes_newTitle => 'Nuovo tema';

  @override
  String get themes_pasteCode => 'Incolla codice tema';

  @override
  String get themes_preview => 'Anteprima';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'C\'è qualcuno sulla mesh stasera?';

  @override
  String get themes_previewOutgoing => 'Forte e chiaro!';

  @override
  String get themes_previewSwitch => 'Notifiche';

  @override
  String get themes_saveAndUse => 'Salva e usa';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Temi';

  @override
  String get appSettings_holidayAnimations =>
      'Animazioni dei messaggi di festa';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Pipistrelli, tacchino, Babbo Natale o fuochi d\'artificio quando qualcuno invia un augurio di festa';

  @override
  String get themes_holidays => 'Festività';

  @override
  String get themes_holidayAutoSwitch => 'Cambia automaticamente';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Usa il tema di ogni festività da 17 giorni prima fino al giorno stesso';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Il tema $holiday è attivo automaticamente. Il tuo tema tornerà dopo la festività.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Attivo automaticamente';

  @override
  String get holidayGreeting_halloween =>
      'Buon Halloween|Felice Halloween|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Buon Ringraziamento|Buon Thanksgiving|Felice Ringraziamento|Felice Thanksgiving|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Buon Natale|Buone Feste|Felice Natale|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Felice Anno Nuovo|Buon Anno Nuovo|Buon Capodanno|Buon Anno|Felice Anno|Felice Capodanno|Happy New Year';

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
  String get appSettings_languagePtPt => 'Portoghese (Portogallo)';

  @override
  String get receivedImage_syntheticBadge => 'Ricostruita dall\'IA';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Riconnessione…';

  @override
  String get connectSheet_title => 'Connetti una radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Riconnetti a $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Scegli una radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB o TCP';

  @override
  String get connectSheet_stopReconnecting => 'Interrompi la riconnessione';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Impossibile raggiungere $name. Assicurati che sia acceso e nelle vicinanze.';
  }

  @override
  String get chat_composerOffline =>
      'Connettiti a una radio per inviare messaggi';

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
  String get chess_menuGames => 'Partite a scacchi';

  @override
  String chess_menuGamesCount(int count) {
    return 'Partite a scacchi ($count)';
  }

  @override
  String get chess_sheetTitle => 'Scacchi';

  @override
  String get chess_sectionNewGame => 'Nuova partita';

  @override
  String get chess_sectionYourGames => 'Le tue partite';

  @override
  String get chess_sectionInvites => 'Inviti aperti';

  @override
  String get chess_sectionLive => 'Partite in corso';

  @override
  String get chess_sectionFinished => 'Terminate';

  @override
  String get chess_newChallenge => 'Sfida qualcuno';

  @override
  String get chess_newChallengeSubtitle =>
      'Scegli qualcuno sentito di recente su questo canale';

  @override
  String get chess_newOpenInvite => 'Pubblica un invito aperto';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Chiunque su questo canale può accettare';

  @override
  String get chess_emptyTitle => 'Nessuna partita per ora';

  @override
  String get chess_emptySubtitle =>
      'Sfida qualcuno o pubblica un invito aperto. Chiunque sul canale può guardare.';

  @override
  String chess_vs(String white, String black) {
    return '$white contro $black';
  }

  @override
  String get chess_unknownPlayer => 'Sconosciuto';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter ha sfidato $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Il tuo invito aperto';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Hai sfidato $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Partita con $name';
  }

  @override
  String get chess_rowStarting => 'In attesa dell\'inizio della partita';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Mossa $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name cerca una partita';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name ti ha sfidato';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Tempo per mossa: $deadline';
  }

  @override
  String get chess_accept => 'Accetta';

  @override
  String get chess_decline => 'Rifiuta';

  @override
  String get chess_remove => 'Rimuovi';

  @override
  String get chess_cancelInvite => 'Annulla invito';

  @override
  String get chess_cancelInviteTitle => 'Annullare questo invito?';

  @override
  String get chess_sendFailed =>
      'Invio non riuscito. Controlla la connessione alla radio.';

  @override
  String chess_challengeSent(String name) {
    return 'Sfida inviata a $name';
  }

  @override
  String get chess_inviteSent => 'Invito aperto pubblicato';

  @override
  String get chess_pickOpponent => 'Chi sfidare';

  @override
  String get chess_noRecentSenders =>
      'Nessuno ha scritto su questo canale di recente.';

  @override
  String get chess_deadlineLabel => 'Tempo per mossa';

  @override
  String get chess_deadlineNone => 'Nessun limite';

  @override
  String get chess_deadline15m => '15 minuti';

  @override
  String get chess_deadline1h => '1 ora';

  @override
  String get chess_deadline6h => '6 ore';

  @override
  String get chess_deadline1d => '1 giorno';

  @override
  String get chess_deadline3d => '3 giorni';

  @override
  String get chess_colourLabel => 'Il tuo colore';

  @override
  String get chess_colourRandom => 'Casuale';

  @override
  String get chess_colourWhite => 'Bianco';

  @override
  String get chess_colourBlack => 'Nero';

  @override
  String get chess_sendChallenge => 'Invia sfida';

  @override
  String get chess_postInvite => 'Pubblica invito';

  @override
  String get chess_gameGone => 'Questa partita non è più disponibile.';

  @override
  String chess_playerYou(String name) {
    return '$name (tu)';
  }

  @override
  String get chess_toMoveChip => 'Al tratto';

  @override
  String get chess_statusYourMove => 'Tocca a te';

  @override
  String chess_statusWaiting(String name) {
    return 'In attesa di $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Muove $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '$time rimasti per questa mossa';
  }

  @override
  String get chess_statusOverdue => 'Il tempo per questa mossa è scaduto';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name offre la patta';
  }

  @override
  String get chess_statusUnknownPosition =>
      'La scacchiera apparirà con la prossima mossa.';

  @override
  String get chess_statusUnverified =>
      'Giocatori non ancora confermati. Chiedi un aggiornamento per verificarli.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Giocatori non confermati: questo telefono non ha sentito l\'invito.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'La tua mossa potrebbe non essere partita. Tocca «Chiedi aggiornamento» per inviarla di nuovo.';

  @override
  String get chess_actionResign => 'Abbandona';

  @override
  String get chess_actionOfferDraw => 'Offri la patta';

  @override
  String get chess_actionAcceptDraw => 'Accetta la patta';

  @override
  String get chess_actionClaimTimeout => 'Rivendica la vittoria a tempo';

  @override
  String get chess_actionNudge => 'Chiedi aggiornamento';

  @override
  String get chess_actionNudgeTooltip =>
      'Chiedi ai giocatori di rinviare l\'ultima mossa';

  @override
  String get chess_resignConfirmTitle => 'Abbandonare questa partita?';

  @override
  String get chess_resignConfirmBody => 'Il tuo avversario vince.';

  @override
  String get chess_movesTitle => 'Mosse';

  @override
  String get chess_noMovesYet => 'Ancora nessuna mossa';

  @override
  String get chess_movesMissed => '(persa)';

  @override
  String get chess_promoteTitle => 'Promuovi a';

  @override
  String get chess_pieceQueen => 'Donna';

  @override
  String get chess_pieceRook => 'Torre';

  @override
  String get chess_pieceBishop => 'Alfiere';

  @override
  String get chess_pieceKnight => 'Cavallo';

  @override
  String get chess_pieceKing => 'Re';

  @override
  String get chess_piecePawn => 'Pedone';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, bianco';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, nero';
  }

  @override
  String get chess_resultDraw => 'Patta';

  @override
  String chess_resultWon(String name) {
    return '$name ha vinto';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Scacco matto';

  @override
  String get chess_endResignation => 'Abbandono';

  @override
  String get chess_endTimeout => 'A tempo';

  @override
  String get chess_endDrawAgreed => 'Patta concordata';

  @override
  String get chess_endStalemate => 'Stallo';

  @override
  String get chess_endInsufficient => 'Materiale insufficiente per dare matto';

  @override
  String get chess_endFiftyMoves => 'Regola delle 50 mosse';

  @override
  String get chess_endRepetition => 'Ripetizione';

  @override
  String get chess_endCancelled => 'Invito annullato';

  @override
  String get chess_endDeclined => 'Sfida rifiutata';

  @override
  String get chess_endExpired => 'Invito scaduto';

  @override
  String get chess_endTaken => 'Un altro ha accettato per primo';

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
    return '$days g $hours h';
  }

  @override
  String get chess_notificationSender => 'Scacchi';

  @override
  String chess_notifyChallenge(String name) {
    return '$name ti ha sfidato a una partita';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name ha accettato la tua partita';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name ha accettato la tua partita. Giochi con il bianco, tocca a te.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name ha rifiutato la tua sfida';
  }

  @override
  String get chess_notifyTaken =>
      'Un altro ha accettato quella partita per primo';

  @override
  String get chess_notifyGameStartedYourMove =>
      'La tua partita è iniziata. Giochi con il bianco, tocca a te.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name ha giocato $move. Tocca a te.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'La tua partita con $name è finita';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name ha abbandonato. Hai vinto.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name offre la patta';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name ha accettato la patta';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name ha rivendicato la vittoria a tempo';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name ha iniziato una partita a scacchi con $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name ha giocato $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name ha abbandonato';
  }

  @override
  String get chess_noticeWatch => 'Guarda';

  @override
  String get appSettings_gameNotices => 'Avvisi delle partite nei canali';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Mostra le partite di scacchi nella chat del canale. Puoi nasconderle per un canale dal suo menu. Nasconderle non interrompe la partita.';

  @override
  String get channels_gameNotices => 'Avvisi delle partite';

  @override
  String get channels_gameNoticesShown => 'Visibili in questo canale';

  @override
  String get channels_gameNoticesHidden => 'Nascosti in questo canale';

  @override
  String get channels_gameNoticesDefault => 'Secondo l\'impostazione dell\'app';

  @override
  String get chess_moveConfirmTitle => 'Giocare questa mossa?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Vuoi davvero giocare $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Gioca la mossa';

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
