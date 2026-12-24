// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Contacts';

  @override
  String get nav_channels => 'Canaux';

  @override
  String get nav_map => 'Carte';

  @override
  String get common_cancel => 'Annuler';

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
  String get backupRestore_title => 'Sauvegarde et restauration';

  @override
  String get backupRestore_subtitle =>
      'Enregistrer ou restaurer les données de l\'application et les réglages de la radio';

  @override
  String get backupRestore_import => 'Importer';

  @override
  String get backupRestore_selectImportFile => 'Importer un fichier';

  @override
  String get backupRestore_password => 'Mot de passe (facultatif)';

  @override
  String get backupRestore_items => 'Éléments de sauvegarde et de restauration';

  @override
  String get backupRestore_locationSettings => 'Réglages de position';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Clé privée (sensible)';

  @override
  String get backupRestore_ipfsKey => 'Clé API IPFS (sensible)';

  @override
  String get backupRestore_stadiaMapKey => 'Clé API Stadia Maps (sensible)';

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
  String get common_ok => 'D\'accord';

  @override
  String get common_connect => 'Connecter';

  @override
  String get common_unknownDevice => 'Appareil inconnu';

  @override
  String get common_save => 'Enregistrer';

  @override
  String get common_delete => 'Supprimer';

  @override
  String get common_deleteAll => 'Tout supprimer';

  @override
  String get common_close => 'Fermer';

  @override
  String get common_done => 'Terminé';

  @override
  String get common_edit => 'Modifier';

  @override
  String get common_add => 'Ajouter';

  @override
  String get common_settings => 'Paramètres';

  @override
  String get common_disconnect => 'Déconnecter';

  @override
  String get common_connected => 'Connecté';

  @override
  String get common_disconnected => 'Déconnecté';

  @override
  String get common_create => 'Créer';

  @override
  String get common_continue => 'Continuer';

  @override
  String get common_share => 'Partager';

  @override
  String get common_copy => 'Copier';

  @override
  String get common_retry => 'Réessayer';

  @override
  String get common_hide => 'Masquer';

  @override
  String get common_remove => 'Supprimer';

  @override
  String get common_enable => 'Activer';

  @override
  String get common_disable => 'Désactiver';

  @override
  String get common_undo => 'Annuler';

  @override
  String get messageStatus_sent => 'Envoyé';

  @override
  String get messageStatus_delivered => 'Livré';

  @override
  String get messageStatus_pending => 'Envoi en cours';

  @override
  String get messageStatus_failed => 'Échec de l\'envoi';

  @override
  String get messageStatus_repeated => 'Répétition entendue';

  @override
  String get messageStatus_failedChannel =>
      'Votre radio n\'a pas pu envoyer ce message.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Pas encore entendu par assez de répéteurs. Renvoyé $resends fois sur $maxResends.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Envoyé, mais entendu en retour via seulement $hops répéteurs sur $required. Le message a pu aller plus loin que ce que votre radio peut entendre.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Envoyé. Les canaux ne confirment pas la livraison : cela signifie seulement que votre radio l\'a envoyé.';

  @override
  String get messageStatus_sentDirect =>
      'Envoyé. En attente de la confirmation du contact.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: 'une fois',
    );
    return 'Entendu $_temp0. Les répéteurs proches l\'ont relayé.';
  }

  @override
  String get common_reboot => 'Redémarrer';

  @override
  String get common_loading => 'Chargement...';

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
  String get common_autoRefresh => 'Actualisation automatique';

  @override
  String get common_interval => 'Intervalle';

  @override
  String get common_default => 'Par défaut';

  @override
  String get common_clear => 'Effacer';

  @override
  String get common_send => 'Envoyer';

  @override
  String get common_apply => 'Appliquer';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Établir une connexion via TCP';

  @override
  String get tcpHostLabel => 'Adresse IP';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected =>
      'Entrez l\'adresse de destination et connectez-vous.';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Connexion à $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Une adresse IP est obligatoire.';

  @override
  String get tcpErrorPortInvalid =>
      'Le port doit être compris entre 1 et 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Le protocole TCP n\'est pas pris en charge sur cette plateforme.';

  @override
  String get tcpErrorTimedOut => 'La connexion TCP a expiré.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Échec de la connexion TCP : $error';
  }

  @override
  String get tcpBookmarksLabel => 'Dernières connexions';

  @override
  String get tcpBookmarksSetName => 'Définir le nom du favori';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Lorsqu’elle est marquée comme favorite, elle n’est pas supprimée de l’historique des connexions';

  @override
  String get usbScreenTitle => 'Connexion via USB';

  @override
  String get usbScreenSubtitle =>
      'Sélectionnez un périphérique série détecté et connectez-vous directement à votre nœud MeshCore.';

  @override
  String get usbScreenStatus => 'Sélectionnez un périphérique USB';

  @override
  String get usbScreenNote =>
      'La communication série USB est active sur les appareils Android et les plateformes de bureau compatibles.';

  @override
  String get usbScreenEmptyState =>
      'Aucun périphérique USB n\'a été trouvé. Veuillez en brancher un et actualiser.';

  @override
  String get usbErrorPermissionDenied => 'L\'accès via USB a été refusé.';

  @override
  String get usbErrorDeviceMissing =>
      'Le périphérique USB sélectionné n\'est plus disponible.';

  @override
  String get usbErrorInvalidPort => 'Sélectionnez un périphérique USB valide.';

  @override
  String get usbErrorBusy =>
      'Une autre demande de connexion USB est déjà en cours.';

  @override
  String get usbErrorNotConnected => 'Aucun appareil USB n\'est connecté.';

  @override
  String get usbErrorOpenFailed =>
      'Impossible d\'ouvrir l\'appareil USB sélectionné.';

  @override
  String get usbErrorConnectFailed =>
      'Impossible de se connecter à l\'appareil USB sélectionné.';

  @override
  String get usbErrorUnsupported =>
      'La communication série USB n\'est pas prise en charge sur cette plateforme.';

  @override
  String get usbErrorAlreadyActive => 'Une connexion USB est déjà établie.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Aucun appareil USB n\'a été sélectionné.';

  @override
  String get usbErrorPortClosed => 'La connexion USB n\'est pas établie.';

  @override
  String get usbErrorConnectTimedOut =>
      'La connexion a expiré. Assurez-vous que l\'appareil dispose du firmware USB Companion.';

  @override
  String get usbFallbackDeviceName => 'Périphérique Web Serial';

  @override
  String get usbStatus_notConnected => 'Sélectionnez un périphérique USB';

  @override
  String get usbStatus_connecting => 'Connexion au périphérique USB...';

  @override
  String get usbStatus_searching => 'Recherche de périphériques USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Échec de la connexion USB : $error';
  }

  @override
  String get scanner_scanning => 'Recherche de périphériques...';

  @override
  String get scanner_connecting => 'Connexion en cours...';

  @override
  String get scanner_disconnecting => 'Déconnexion...';

  @override
  String get scanner_notConnected => 'Non connecté';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Connecté à $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Recherche des appareils MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Appuyez sur Scanner pour trouver les appareils MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Échec de la connexion : $error';
  }

  @override
  String get scanner_stop => 'Arrêter';

  @override
  String get scanner_scan => 'Scanner';

  @override
  String get scanner_bluetoothOff => 'Le Bluetooth est désactivé.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Veuillez activer le Bluetooth pour rechercher des appareils.';

  @override
  String get scanner_chromeRequired => 'Navigateur Chrome requis';

  @override
  String get scanner_chromeRequiredMessage =>
      'Cette application web nécessite Google Chrome ou un navigateur basé sur Chromium pour le support Bluetooth.';

  @override
  String get scanner_enableBluetooth => 'Activer le Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'La fonctionnalité Bluetooth n\'est pas disponible dans le navigateur. Veuillez vous connecter via USB à la place.';

  @override
  String get device_quickSwitch => 'Basculement rapide';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Paramètres';

  @override
  String get settings_deviceInfo => 'Informations du périphérique';

  @override
  String get settings_appSettings => 'Paramètres de l\'application';

  @override
  String get settings_appSettingsSubtitle =>
      'Notifications, messagerie et préférences de carte';

  @override
  String get settings_nodeSettings => 'Paramètres du nœud';

  @override
  String get settings_nodeName => 'Nom du nœud';

  @override
  String get settings_nodeNameNotSet => 'Non défini';

  @override
  String get settings_nodeNameHint => 'Entrer le nom du nœud';

  @override
  String get settings_nodeNameUpdated => 'Nom mis à jour';

  @override
  String get settings_radioSettings => 'Paramètres Radio';

  @override
  String get settings_radioSettingsSubtitle =>
      'Fréquence, puissance, facteur d\'étalement';

  @override
  String get settings_radioSettingsUpdated => 'Paramètres radio mis à jour';

  @override
  String get settings_regionSettings => 'Régions';

  @override
  String get settings_regionSettingsSubtitle =>
      'Gérer les régions enregistrées';

  @override
  String get settings_regionEmptyExplanation =>
      'Les régions limitent les messages flood aux répéteurs d\'une zone. Récupérez-les à partir des répéteurs proches ou ajoutez-en une par son nom.';

  @override
  String get settings_regionFetchFromRepeaters =>
      'Récupérer depuis les répéteurs';

  @override
  String get settings_regionDefault => 'Région par défaut';

  @override
  String get settings_regionDefaultSubtitle =>
      'Utilisée par les canaux qui n\'ont pas leur propre région';

  @override
  String get settings_regionDefaultNone => 'Aucune';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Par défaut de la radio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Aucune région (sans portée)';

  @override
  String get settings_regionRadioDefault => 'Région par défaut de la radio';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Enregistrée sur la radio. Les floods envoyés sans région l\'utilisent, depuis cette application et toute autre application connectée à la radio.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Région par défaut de la radio mise à jour';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Impossible de mettre à jour la région par défaut de la radio';

  @override
  String get settings_regionManagement_screenTitle => 'Gestion des régions';

  @override
  String get settings_regionNameHint => 'Saisissez le nom de la région';

  @override
  String get settings_regionAddRegion => 'Ajouter une région';

  @override
  String get settings_regionFetchRegions =>
      'Demander les régions aux répéteurs';

  @override
  String get settings_regionFetchRegionsFail => 'Aucune région trouvée';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Cette région est déjà ajoutée';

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
  String get settings_regionName => 'Nom de la région';

  @override
  String get settings_regionDeleted => 'Région supprimée';

  @override
  String get settings_deleteRegion => 'Supprimer la région';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Supprimer « $region » de la liste des régions ?';
  }

  @override
  String get settings_location => 'Emplacement';

  @override
  String get settings_locationSubtitle => 'Coordonnées GPS';

  @override
  String get settings_locationUpdated =>
      'Emplacement et paramètres GPS mis à jour';

  @override
  String get settings_locationBothRequired =>
      'Entrez la latitude et la longitude.';

  @override
  String get settings_locationInvalid => 'Latitude ou longitude invalide.';

  @override
  String get settings_locationGPSEnable => 'Activer le GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Activer la mise à jour automatique de la localisation via GPS';

  @override
  String get settings_locationIntervalSec =>
      'Intervalle de mise à jour du GPS (secondes)';

  @override
  String get settings_locationIntervalInvalid =>
      'L\'intervalle doit être compris entre 60 et 86400 secondes.';

  @override
  String get settings_latitude => 'Latitude';

  @override
  String get settings_longitude => 'Longitude';

  @override
  String get settings_contactSettings => 'Paramètres de contact';

  @override
  String get settings_contactSettingsSubtitle =>
      'Paramètres pour l\'ajout de contacts';

  @override
  String get settings_privacyMode => 'Mode de confidentialité';

  @override
  String get settings_privacyModeSubtitle =>
      'Masquer le nom et la localisation dans les annonces';

  @override
  String get settings_privacyModeToggle =>
      'Activez le mode confidentialité pour masquer votre nom et votre localisation dans les annonces.';

  @override
  String get settings_privacyModeEnabled => 'Mode de confidentialité activé';

  @override
  String get settings_privacyModeDisabled =>
      'Mode de confidentialité désactivé';

  @override
  String get settings_privacy => 'Paramètres de confidentialité';

  @override
  String get settings_privacySubtitle => 'Contrôlez les informations partagées';

  @override
  String get settings_privacySettingsDescription =>
      'Choisissez les informations que votre appareil partage avec les autres.';

  @override
  String get settings_denyAll => 'Refuser tout';

  @override
  String get settings_allowByContact =>
      'Uniquement les contacts que j’autorise';

  @override
  String get settings_allowAll => 'Autoriser tout';

  @override
  String get settings_telemetryBaseMode => 'Mode de base Télémétrie';

  @override
  String get settings_telemetryLocationMode =>
      'Mode de localisation de la télémétrie';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Mode d\'environnement de la télémétrie';

  @override
  String get settings_telemetryPerContactHint =>
      'Pour autoriser un contact, ouvrez son chat et choisissez Paramètres de contact dans le menu.';

  @override
  String get settings_advertLocation => 'Localisation de l\'annonce';

  @override
  String get settings_advertLocationSubtitle =>
      'Inclure la localisation dans l\'annonce';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Annonce Zero Hop automatique lors de la mise à jour GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Lorsque la position GPS change, envoyer une annonce Zero Hop (nécessite la position dans l\'annonce).';

  @override
  String get settings_multiAck => 'Plusieurs accusés de réception';

  @override
  String get settings_multiAckSubtitle =>
      'Envoyer des ACK supplémentaires pour une meilleure livraison ; utilise plus de temps d\'antenne';

  @override
  String get settings_telemetryModeUpdated =>
      'Le mode télémétrie a été mis à jour';

  @override
  String get settings_actions => 'Actions';

  @override
  String get settings_export => 'Exporter';

  @override
  String get settings_exportSubtitle =>
      'Exporter les contacts et répéteurs au format GPX';

  @override
  String get settings_deleteAllPaths => 'Supprimer tous les chemins';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Effacer toutes les données de chemin locales des contacts. Les chemins enregistrés sur le nœud ne seront pas affectés.';

  @override
  String get settings_sendAdvertisement => 'S\'annoncer';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Diffuser la présence maintenant';

  @override
  String get settings_advertisementSent => 'Annonce envoyée';

  @override
  String get settings_syncTime => 'Synchroniser l\'heure';

  @override
  String get settings_syncTimeSubtitle =>
      'Régler l\'heure de l\'appareil sur celle du téléphone.';

  @override
  String get settings_timeSynchronized => 'Heure synchronisée';

  @override
  String get settings_refreshContacts => 'Actualiser les contacts';

  @override
  String get settings_refreshContactsSubtitle =>
      'Recharger la liste des contacts depuis l\'appareil';

  @override
  String get settings_rebootDevice => 'Redémarrer l\'appareil';

  @override
  String get settings_rebootDeviceSubtitle => 'Redémarrer l\'appareil MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Êtes-vous sûr de vouloir redémarrer l\'appareil ? Vous serez déconnecté.';

  @override
  String get settings_debug => 'Débogage';

  @override
  String get settings_companionDebugLog => 'Journal de débogage du compagnon';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Commandes, réponses et données brutes pour les protocoles BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Journal de débogage de l\'application';

  @override
  String get settings_appDebugLogSubtitle =>
      'Messages de débogage de l\'application';

  @override
  String get settings_about => 'À propos';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) v$version';
  }

  @override
  String get settings_aboutLegalese => 'Projet open source MeshCore 2026';

  @override
  String get settings_aboutDescription =>
      'Client Flutter open source pour les appareils de réseau maillé LoRa MeshCore.';

  @override
  String get settings_aboutModDescription =>
      'La modification « Advanced » est basée sur le meshcore_open original et apporte des changements proposés dans le dépôt de l\'application originale ou spécifiques à la zone d\'utilisation, et donc non soumis sous forme de pull requests.';

  @override
  String get settings_aboutModLink =>
      'Versions sur Github : \nhttps://github.com/HDDen/meshcore-open/releases \nGroupe de la modification sur Telegram : \nhttps://t.me/mcoadvanced \nSite de la modification : \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Données d\'élévation LOS : Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Nom';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'Nom de la carte';

  @override
  String get settings_infoStatus => 'État';

  @override
  String get settings_infoBattery => 'Batterie';

  @override
  String get settings_infoPublicKey => 'Clé publique';

  @override
  String get settings_infoContactsCount => 'Nombre de contacts';

  @override
  String get settings_infoChannelCount => 'Nombre de canaux';

  @override
  String get settings_infoFirmware => 'Version du firmware';

  @override
  String get settings_presets => 'Préréglages';

  @override
  String get settings_presetCustom => 'Personnalisé';

  @override
  String get settings_radioMatchWarning =>
      'Tous les nœuds avec lesquels vous communiquez doivent utiliser la même fréquence, la même bande passante et le même SF. Le taux de codage (CR) peut être différent.';

  @override
  String get settings_frequency => 'Fréquence (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid => 'Fréquence invalide (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bande passante';

  @override
  String get settings_spreadingFactor => 'Facteur d\'étalement (SF)';

  @override
  String get settings_codingRate => 'Taux de codage (CR)';

  @override
  String get settings_txPower => 'Puissance TX (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min à $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Puissance TX invalide (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Répétition hors réseau';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Fréquence réglée sur $freq MHz pour la répétition hors réseau';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Permettre à cet appareil de relayer les paquets du maillage pour les autres.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'La répétition hors réseau nécessite une fréquence de 433, 869.495 ou 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Erreur : $message';
  }

  @override
  String get settings_channelResendTimeoutTitle => 'Délai de renvoi manuel';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Affecte également le mécanisme interne qui évite l’affichage en double des messages sortants';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Limiter le payload sortant des canaux, octets';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'La limite tient compte du texte du message ainsi que du nom de l’expéditeur. Il a été observé qu’au-delà d’un certain nombre d’octets, les accusés de répétition des paquets cessent d’être transmis. C’est particulièrement visible avec les connexions BLE. Le seuil approximatif auquel les accusés fonctionnent encore est de 139 octets. Pour TCP/USB, cette limite est d’environ 150 octets.';

  @override
  String get settings_quickAnswersTitle => 'Réponses rapides';

  @override
  String get settings_quickAnswersSubtitle =>
      'Liste de phrases disponibles comme réponses rapides. Elles sont attribuées aux contacts/canaux dans leurs paramètres.';

  @override
  String get settings_quickAnswersAddText => 'Veuillez saisir votre texte';

  @override
  String get settings_quickAnswersEditText => 'Modifier la réponse';

  @override
  String get settings_quickAnswersSelect => 'Activer ces réponses';

  @override
  String get settings_quickAnswersExists => 'Existe déjà';

  @override
  String get settings_quickAnswersNotAdded =>
      'Vous n’avez pas encore ajouté de réponses rapides pour cette discussion !';

  @override
  String get settings_quickAnswersSendAtSelect => 'Envoyer à la sélection';

  @override
  String get appSettings_title => 'Paramètres de l\'application';

  @override
  String get appSettings_appearance => 'Apparence';

  @override
  String get appSettings_theme => 'Thème';

  @override
  String get appSettings_themeSystem => 'Défaut système';

  @override
  String get appSettings_themeLight => 'Clair';

  @override
  String get appSettings_themeDark => 'Sombre';

  @override
  String get appSettings_language => 'Langue';

  @override
  String get appSettings_languageSystem => 'Par défaut du système';

  @override
  String get appSettings_languageEn => 'Anglais';

  @override
  String get appSettings_languageFr => 'Français';

  @override
  String get appSettings_languageEs => 'Espagnol';

  @override
  String get appSettings_languageDe => 'Allemand';

  @override
  String get appSettings_languagePl => 'Polonais';

  @override
  String get appSettings_languageSl => 'Slovène';

  @override
  String get appSettings_languagePt => 'Portugais (Brésil)';

  @override
  String get appSettings_languageIt => 'Italien';

  @override
  String get appSettings_languageZh => 'Chinois';

  @override
  String get appSettings_languageSv => 'Suédois';

  @override
  String get appSettings_languageNl => 'Néerlandais';

  @override
  String get appSettings_languageSk => 'Slovaque';

  @override
  String get appSettings_languageBg => 'Bulgare';

  @override
  String get appSettings_languageRu => 'Russe';

  @override
  String get appSettings_languageUk => 'Ukrainien';

  @override
  String get repeater_pathHashModeOption0 => '1 octet';

  @override
  String get repeater_pathHashModeOption1 => '2 octets';

  @override
  String get repeater_pathHashModeOption2 => '3 octets';

  @override
  String get repeater_pathHashModeOption3 => '4 octets';

  @override
  String get appSettings_enableMessageTracing =>
      'Activer le traçage des messages';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Afficher les métadonnées détaillées de routage et de synchronisation des messages';

  @override
  String get appSettings_enableTimeSeconds =>
      'Afficher les secondes dans les informations du message';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Afficher le bouton pour masquer le clavier';

  @override
  String get settings_pathHashModeHelper =>
      'Taille de chaque ID de nœud enregistré dans le chemin des paquets flood envoyés par cette radio : 1 octet (256 ID, jusqu\'à 64 sauts), 2 octets (65 000 ID, jusqu\'à 32 sauts), 3 octets (16 millions d\'ID, jusqu\'à 21 sauts). Des ID plus grands réduisent les collisions, mais les répéteurs exécutant un firmware antérieur à la v1.14 ignorent les paquets avec des ID de 2 ou 3 octets.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Nécessite le firmware $version ou une version ultérieure';
  }

  @override
  String get appSettings_channelMinHops =>
      'Renvoyer les messages de canal jusqu\'à ce qu\'ils passent par assez de répéteurs';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Si votre message n\'est pas entendu au retour via assez de répéteurs, renvoyez-le. Utilise plus de temps d\'antenne.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Sauts requis : $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: '1 fois',
    );
    return 'Renvoyer jusqu\'à $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Compter aussi les différents répéteurs proches';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Répéteurs proches requis : $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count répéteurs proches différents',
      one: '1 répéteur proche',
    );
    return 'Considérer le message comme envoyé quand $_temp0 le répètent, même si vous ne l\'entendez pas aller plus loin.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Région à côté du nombre de sauts';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Afficher la région d\'un message de canal sur la même ligne que son nombre de sauts plutôt qu\'en dessous.';

  @override
  String get appSettings_notifications => 'Notifications';

  @override
  String get appSettings_enableNotifications => 'Activer les notifications';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Recevoir des notifications pour les messages et les annonces';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Permission de notification refusée';

  @override
  String get appSettings_notificationsEnabled => 'Notifications activées';

  @override
  String get appSettings_notificationsDisabled => 'Notifications désactivées';

  @override
  String get appSettings_messageNotifications => 'Notifications de messages';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Afficher une notification lors de la réception de nouveaux messages';

  @override
  String get appSettings_batteryOptimization => 'Activité en arrière-plan';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Définissez MeshCore Open sur « Ne pas optimiser » dans les paramètres de batterie pour que les messages continuent d\'arriver en arrière-plan';

  @override
  String get appSettings_channelMessageNotifications =>
      'Notifications des messages de canal';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Afficher une notification lors de la réception des messages de canal';

  @override
  String get appSettings_advertisementNotifications =>
      'Notifications d\'annonces';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Afficher une notification lors de la découverte de nouveaux nœuds';

  @override
  String get appSettings_messaging => 'Messagerie';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Effacer le chemin après le nombre maximal de tentatives';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Réinitialiser le chemin de contact après 5 tentatives d\'envoi infructueuses';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Les chemins seront effacés après 5 échecs.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Les chemins ne seront pas effacés automatiquement.';

  @override
  String get appSettings_autoRouteRotation => 'Rotation automatique du routage';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Alterner entre les meilleurs chemins et le mode flood';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Rotation automatique du routage activée';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Rotation automatique du routage désactivée';

  @override
  String get appSettings_maxRouteWeight => 'Poids maximal du chemin';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Poids maximal qu\'un chemin peut accumuler grâce aux livraisons réussies.';

  @override
  String get appSettings_initialRouteWeight => 'Poids initial de l\'itinéraire';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Poids de départ pour les nouveaux chemins découverts';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Incrément du poids de succès';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Poids ajouté à un chemin après une livraison réussie.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Décrément du poids d\'échec';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Poids retiré d\'un chemin après une tentative de livraison infructueuse.';

  @override
  String get appSettings_maxMessageRetries =>
      'Nombre maximal de tentatives d\'envoi';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Nombre de tentatives avant de marquer un message comme ayant échoué.';

  @override
  String get appSettings_battery => 'Batterie';

  @override
  String get appSettings_batteryChemistry => 'Chimie de la batterie';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Définir par appareil ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Connectez un appareil pour choisir';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_mapDisplay => 'Affichage de la carte';

  @override
  String get appSettings_showRepeaters => 'Afficher les répéteurs';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Afficher les nœuds répéteurs sur la carte';

  @override
  String get appSettings_showChatNodes => 'Afficher les nœuds de discussion';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Afficher les nœuds de chat sur la carte';

  @override
  String get appSettings_showOtherNodes => 'Afficher d\'autres nœuds';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Afficher d\'autres types de nœuds sur la carte';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Filtre du temps';

  @override
  String get appSettings_timeFilterShowAll => 'Afficher tous les nœuds';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Afficher les nœuds des $hours dernières heures';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtre temporel de la carte';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Afficher les nœuds découverts au cours de :';

  @override
  String get appSettings_allTime => 'Tout le temps';

  @override
  String get appSettings_lastHour => 'Dernière heure';

  @override
  String get appSettings_last6Hours => 'Dernières 6 heures';

  @override
  String get appSettings_last24Hours => 'Dernières 24 heures';

  @override
  String get appSettings_lastWeek => 'Dernière semaine';

  @override
  String get appSettings_rasterTileSource => 'Source de tuiles raster';

  @override
  String get appSettings_stadiaEndpoint => 'Point de terminaison Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Clé API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Requis pour l’utilisation de Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configuré : $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Entrez votre clé API Stadia Maps. Cette application l’utilise pour les requêtes de tuiles raster.';

  @override
  String get appSettings_offlineMapCache => 'Cache de carte hors ligne';

  @override
  String get appSettings_unitsTitle => 'Unités';

  @override
  String get appSettings_unitsMetric => 'Métrique (m/km)';

  @override
  String get appSettings_unitsImperial => 'Impérial (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Aucune zone sélectionnée';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Zone sélectionnée (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Débogage';

  @override
  String get appSettings_appDebugLogging =>
      'Journalisation des débogages de l\'application';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Journaliser les messages de débogage de l\'application pour le dépannage.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Journalisation de débogage de l\'application activée';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Journalisation de débogage de l\'application désactivée';

  @override
  String get contacts_title => 'Contacts';

  @override
  String get contacts_noContacts => 'Aucun contact trouvé.';

  @override
  String get contacts_contactsWillAppear =>
      'Les contacts apparaîtront lorsque les appareils diffuseront leur annonce.';

  @override
  String get contacts_unread => 'Non lu';

  @override
  String get contacts_searchContactsNoNumber => 'Rechercher des contacts...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Rechercher $number$str contacts...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Rechercher $number$str Favoris...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Rechercher $number$str utilisateurs...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Rechercher $number$str Répéteurs...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Rechercher $number$str room servers...';
  }

  @override
  String get contacts_noUnreadContacts => 'Aucun contact non lu';

  @override
  String get contacts_noContactsFound => 'Aucun contact ou groupe trouvé.';

  @override
  String get contacts_storageFull =>
      'Le stockage des contacts sur le nœud est plein. Impossible d\'ajouter de nouveaux nœuds tant que des contacts ne sont pas supprimés.';

  @override
  String get contacts_deleteContact => 'Supprimer le contact';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Supprimer $contactName des contacts ?';
  }

  @override
  String get contacts_removeFromContacts => 'Retirer des contacts';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName sera déplacé vers Contacts découverts. L\'historique du chat sera supprimé.';
  }

  @override
  String get contacts_keepChatHistory => 'Conserver l\'historique du chat';

  @override
  String get contacts_remove => 'Supprimer';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Découverts à proximité ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Les nœuds que votre radio entend sans les avoir encore ajoutés sont listés dans Contacts découverts';

  @override
  String get contacts_manageRepeater => 'Gérer le répéteur';

  @override
  String get contacts_requestRegions => 'Demander les régions';

  @override
  String get contacts_manageRoom => 'Gérer le room server';

  @override
  String get contacts_roomLogin => 'Connexion au room server';

  @override
  String get contacts_openChat => 'Ouvrir le chat';

  @override
  String get contacts_editGroup => 'Modifier le groupe';

  @override
  String get contacts_deleteGroup => 'Supprimer le groupe';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Supprimer le groupe \"$groupName\" ?';
  }

  @override
  String get contacts_newGroup => 'Nouveau groupe';

  @override
  String get contacts_newGroupDescription =>
      'Regroupe les canaux/contacts dans un dossier';

  @override
  String get contacts_moreOptions => 'Plus d\'options';

  @override
  String get contacts_searchOpen => 'Rechercher des contacts';

  @override
  String get contacts_searchClose => 'Fermer la recherche';

  @override
  String get contacts_groupName => 'Nom du groupe';

  @override
  String get contacts_groupNameRequired => 'Le nom du groupe est obligatoire.';

  @override
  String get contacts_groupNameReserved => 'Ce nom de groupe est réservé';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Le groupe \"$name\" existe déjà.';
  }

  @override
  String get contacts_filterContacts => 'Filtrer les contacts...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Aucun contact ne correspond à votre filtre.';

  @override
  String get contacts_noMembers => 'Aucun membre';

  @override
  String get contacts_lastSeenNow => 'À l\'instant';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 heure';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours heures';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 jour';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days jours';
  }

  @override
  String get contact_info => 'Informations de contact';

  @override
  String get contact_settings => 'Paramètres de contact';

  @override
  String get contact_telemetry => 'Télémétrie';

  @override
  String get contact_lastSeen => 'Vu pour la dernière fois';

  @override
  String get contact_clearChat => 'Effacer la conversation';

  @override
  String get contact_clearChatConfirm =>
      'Supprimer les messages de la discussion ?';

  @override
  String get contact_teleBase => 'Base de télémétrie';

  @override
  String get contact_teleBaseSubtitle =>
      'Autoriser le partage du niveau de batterie et de la télémétrie de base';

  @override
  String get contact_teleLoc => 'Emplacement de télémétrie';

  @override
  String get contact_teleLocSubtitle =>
      'Autoriser le partage des données de localisation';

  @override
  String get contact_teleEnv => 'Environnement Télémétrie';

  @override
  String get contact_teleEnvSubtitle =>
      'Autoriser le partage des données des capteurs d\'environnement';

  @override
  String get channels_title => 'Canaux';

  @override
  String get channels_noChannelsConfigured => 'Aucun canal configuré';

  @override
  String get channels_addPublicChannel => 'Ajouter un canal public';

  @override
  String get channels_searchChannels => 'Rechercher des canaux...';

  @override
  String get channels_noChannelsFound => 'Aucun canal trouvé';

  @override
  String channels_channelIndex(int index) {
    return 'Canal $index';
  }

  @override
  String get channels_public => 'Public';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Privé';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Rejoindre un canal existant';

  @override
  String get channels_addSectionCreate => 'Créer un nouveau';

  @override
  String get channels_dragToReorder => 'Faites glisser pour réorganiser';

  @override
  String get channels_editChannel => 'Modifier le canal';

  @override
  String get channels_muteChannel =>
      'Désactiver les notifications, sauf les mentions';

  @override
  String get channels_unmuteChannel => 'Réactiver les notifications du canal';

  @override
  String get channels_deleteChannel => 'Supprimer le canal';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Supprimer \"$name\" ? Cette action est irréversible.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Échec de la suppression du canal \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Canal \"$name\" supprimé';
  }

  @override
  String get channels_addChannel => 'Ajouter un canal';

  @override
  String get channels_channelIndexLabel => 'Index du canal';

  @override
  String get channels_channelName => 'Nom du canal';

  @override
  String get channels_usePublicChannel => 'Utiliser le canal public';

  @override
  String get channels_standardPublicPsk => 'PSK public standard';

  @override
  String get channels_pskHex => 'PSK (Hexadécimal)';

  @override
  String get channels_generateRandomPsk => 'Générer une PSK aléatoire';

  @override
  String get channels_enterChannelName => 'Veuillez entrer un nom de canal';

  @override
  String get channels_pskMustBe32Hex =>
      'La PSK doit contenir 32 caractères hexadécimaux.';

  @override
  String channels_channelAdded(String name) {
    return 'Le canal \"$name\" a été ajouté';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Modifier le Canal $index';
  }

  @override
  String get channels_smazCompression => 'Compression SMAZ';

  @override
  String get channels_cyr2latCompression => 'Compression Cyr2Lat';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Remplace certains caractères cyrilliques par des caractères latins lors de l\'envoi.';

  @override
  String get channels_mcotxtCompression => 'Compression MCOtxt';

  @override
  String get channels_cyr2latSettingsHeading => 'Paramètres Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Liste des remplacements';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Modifier la configuration JSON des remplacements de caractères';

  @override
  String get channels_cyr2latSettingsDialogHint =>
      'Tableau de remplacement JSON';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON incorrect : $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Le canal \"$name\" a été mis à jour';
  }

  @override
  String get channels_changeWidgetColor => 'Couleur du widget';

  @override
  String get channels_changeWidgetTextColor => 'Couleur du texte du widget';

  @override
  String get channels_changeGroupEmpty => 'C\'est vide pour le moment';

  @override
  String get channels_allowOrderingInGroup =>
      'Autoriser le tri des canaux dans le groupe';

  @override
  String get settings_cyr2latProfileAdd => 'Ajouter un profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nom du profil';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Le nom du profil ne peut pas être vide';

  @override
  String get settings_cyr2latProfileAdded => 'Profil ajouté avec succès';

  @override
  String get settings_cyr2latProfileUpdated => 'Profil mis à jour avec succès';

  @override
  String get settings_cyr2latProfileEdit => 'Modifier le profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Supprimer le profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Profil supprimé avec succès';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Êtes-vous sûr de vouloir supprimer le profil \"$name\" ?';
  }

  @override
  String get settings_mcmpTextLimit => 'Limite de collage du texte MCMP';

  @override
  String get settings_sendingDelayForCancellation =>
      'Délai d’envoi pour annulation';

  @override
  String get settings_useSendingDelay => 'Utiliser le délai d’envoi';

  @override
  String get chat_cancelSend => 'annuler l’envoi';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Considérer les messages de ces canaux comme livrés d\'office';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Les messages vers les canaux listés sont envoyés sans attendre la confirmation du nœud et sans nouvelles tentatives.';

  @override
  String get channels_publicChannelAdded => 'Canal public ajouté';

  @override
  String get channels_sortBy => 'Trier par';

  @override
  String get channels_sortManual => 'Manuel';

  @override
  String get channels_sortAZ => 'A à Z';

  @override
  String get channels_sortLatestMessages => 'Derniers messages';

  @override
  String get channels_sortUnread => 'Non lus';

  @override
  String get channels_createPrivateChannel => 'Créer un Canal Privé';

  @override
  String get channels_createPrivateChannelDesc =>
      'Sécurisé avec une clé secrète.';

  @override
  String get channels_joinPrivateChannel => 'Rejoindre un Canal Privé';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Entrer manuellement une clé secrète.';

  @override
  String get channels_joinPublicChannel => 'Rejoindre le canal public';

  @override
  String get channels_joinPublicChannelDesc =>
      'Tout le monde peut rejoindre ce canal.';

  @override
  String get channels_joinHashtagChannel => 'Rejoindre un Canal Hashtag';

  @override
  String get channels_joinHashtagChannelDesc =>
      'N\'importe qui peut rejoindre les canaux #hashtag.';

  @override
  String get channels_scanQrCode => 'Scanner un QR code';

  @override
  String get channels_scanQrCodeComingSoon => 'Bientôt disponible';

  @override
  String get channels_enterHashtag => 'Entrez le hashtag';

  @override
  String get channels_hashtagHint => 'ex. #equipe';

  @override
  String get channels_hashtagMcoaHint =>
      'Les majuscules et « _ » ne sont prises en charge que dans MCOa';

  @override
  String channels_regionSetTo(String region) {
    return 'Région : $region';
  }

  @override
  String get channels_regionNotSet => 'Région : aucune';

  @override
  String get channels_regionSelect_Title => 'Attribuer une région';

  @override
  String get channels_clearRegion => 'Effacer la région';

  @override
  String get channels_regionDefaultSuffix => '(par défaut)';

  @override
  String get channels_regionRadioDefaultSuffix => '(défaut de la radio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Cette radio envoie les floods sans région dans sa région par défaut : $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Les messages flood de ce canal ne seront relayés que par les répéteurs de la région sélectionnée.';

  @override
  String get channels_regionEmpty => 'Aucune région pour le moment.';

  @override
  String get channels_manageRegions => 'Gérer les régions';

  @override
  String get chat_noMessages => 'Aucun message pour le moment';

  @override
  String get chat_sendMessage => 'Envoyer un message';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Envoyer un message à $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Envoyer un message pour commencer';

  @override
  String get chat_originalMessageNotFound => 'Message d\'origine non trouvé';

  @override
  String chat_replyingTo(String name) {
    return 'Réponse à $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Répondre à $name';
  }

  @override
  String get chat_location => 'Emplacement';

  @override
  String get chat_typeMessage => 'Saisir un message...';

  @override
  String get chat_futureTimestampWarning =>
      'L\'heure de ce message est dans le futur, l\'horloge de l\'expéditeur est peut-être incorrecte. Il est affiché dans l\'ordre d\'arrivée.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Message trop long (max $maxBytes octets).';
  }

  @override
  String get chat_messageCopied => 'Message copié';

  @override
  String get chat_messageDeleted => 'Message supprimé';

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
  String get chat_retryingMessage => 'Nouvelle tentative d\'envoi du message';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Veuillez attendre $seconds secondes avant de renvoyer';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Essai $current/$max';
  }

  @override
  String get chat_sendGif => 'Envoyer un GIF';

  @override
  String get chat_shareMyLocation => 'Partager ma position';

  @override
  String get chat_noRadioLocation => 'Votre radio n\'a pas de position définie';

  @override
  String get chat_removeGif => 'Supprimer le GIF';

  @override
  String get chat_cancelReply => 'Annuler la réponse';

  @override
  String get chat_receivedGif => 'GIF reçu';

  @override
  String get chat_reply => 'Répondre';

  @override
  String get chat_addReaction => 'Ajouter une réaction';

  @override
  String get chat_me => 'Moi';

  @override
  String get emojiCategorySmileys => 'Émojis';

  @override
  String get emojiCategoryGestures => 'Gestes';

  @override
  String get emojiCategoryHearts => 'Cœurs';

  @override
  String get emojiCategoryObjects => 'Objets';

  @override
  String get gifPicker_title => 'Choisir un GIF';

  @override
  String get gifPicker_searchHint => 'Rechercher des GIF...';

  @override
  String get gifPicker_poweredBy => 'Propulsé par GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Aucun GIF trouvé';

  @override
  String get gifPicker_failedLoad => 'Impossible de charger les GIFs';

  @override
  String get gifPicker_failedSearch => 'Recherche de GIFs échouée';

  @override
  String get gifPicker_noInternet => 'Aucune connexion internet';

  @override
  String get debugLog_appTitle => 'Journal de débogage de l\'application';

  @override
  String get debugLog_bleTitle => 'Journal de débogage BLE';

  @override
  String get debugLog_copyLog => 'Copier le journal';

  @override
  String get debugLog_clearLog => 'Effacer le journal';

  @override
  String get debugLog_copied => 'Journal de débogage copié';

  @override
  String get debugLog_bleCopied => 'Journal BLE copié';

  @override
  String get debugLog_noEntries => 'Aucun journal de débogage pour le moment.';

  @override
  String get debugLog_enableInSettings =>
      'Activer le débogage de l\'application dans les paramètres';

  @override
  String get debugLog_frames => 'Trames';

  @override
  String get debugLog_rawLogRx => 'Enregistrement brut - RX';

  @override
  String get debugLog_noBleActivity =>
      'Pas d\'activité BLE enregistrée pour le moment.';

  @override
  String debugFrame_length(int count) {
    return 'Longueur de la trame : $count octets';
  }

  @override
  String debugFrame_command(String value) {
    return 'Commande : 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Trame de message texte :';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Clé publique de destination : $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Horodatage : $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Indicateurs : 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Type de texte : $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Texte brut';

  @override
  String debugFrame_text(String text) {
    return '- Texte : \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Dump hexadécimal :';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sauts',
      one: 'saut',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Supprimer le chemin';

  @override
  String get chat_noPathHistoryYet =>
      'Aucun historique de parcours disponible.\nEnvoyez un message pour découvrir les parcours.';

  @override
  String get chat_pathCleared =>
      'Chemin effacé. Le prochain message redécouvrira la route.';

  @override
  String get chat_fullPath => 'Chemin complet';

  @override
  String get routing_title => 'Routage';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => 'Manuel';

  @override
  String get routing_modeAutoHint =>
      'Sélectionne automatiquement le meilleur chemin connu, et utilise le flood si aucun chemin n\'est connu.';

  @override
  String get routing_modeFloodHint =>
      'Diffusion via tous les répéteurs. La méthode la plus fiable, mais qui utilise plus de temps d\'antenne.';

  @override
  String get routing_modeManualHint =>
      'Envoie toujours selon le chemin exact que vous avez défini.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Route actuelle';

  @override
  String get routing_directNoHops => 'Direct — sans relais';

  @override
  String get routing_noPathYet =>
      'Aucun chemin pour le moment. Le prochain message passera en flood jusqu\'à ce qu\'une route soit découverte.';

  @override
  String get routing_floodBroadcast => 'Diffusion via tous les répéteurs';

  @override
  String get routing_editPath => 'Modifier le chemin';

  @override
  String get routing_forgetPath => 'Oublier le chemin';

  @override
  String get routing_knownPaths => 'Chemins connus';

  @override
  String get routing_knownPathsHint => 'Touchez un chemin pour l\'utiliser.';

  @override
  String get routing_inUse => 'En cours d\'utilisation';

  @override
  String get routing_qualityStrong => 'Premier saut fort';

  @override
  String get routing_qualityGood => 'Premier saut correct';

  @override
  String get routing_qualityFair => 'Premier saut moyen';

  @override
  String get routing_qualityWorked => 'A déjà fonctionné';

  @override
  String get routing_qualityFlood => 'Entendu via flood';

  @override
  String get routing_qualityUntested => 'Non testé';

  @override
  String routing_lastWorked(String when) {
    return 'a fonctionné $when';
  }

  @override
  String get routing_neverWorked => 'jamais confirmé';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes livrés, $failures échoués';
  }

  @override
  String get routing_floodDelivery => 'Livraison flood';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Créer un chemin';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count sur 64 sauts';
  }

  @override
  String get pathEditor_noHops =>
      'Aucun saut pour le moment. Touchez les répéteurs ci-dessous pour les ajouter dans l\'ordre, ou enregistrez sans saut pour envoyer directement.';

  @override
  String get pathEditor_addHops => 'Ajouter les sauts dans l\'ordre';

  @override
  String get pathEditor_searchRepeaters => 'Rechercher des répéteurs';

  @override
  String get pathEditor_advancedHex => 'Avancé : chemin hexadécimal brut';

  @override
  String get pathEditor_hexLabel => 'Préfixes hexadécimaux';

  @override
  String get pathEditor_hexHelper =>
      'Deux caractères hexadécimaux par saut, séparés par des virgules.';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Invalide : $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximum 64 sauts';

  @override
  String get pathEditor_usePath => 'Utiliser ce chemin';

  @override
  String get pathEditor_removeHop => 'Supprimer le saut';

  @override
  String get pathEditor_unknownHop => 'Répéteur non identifié';

  @override
  String get chat_pathSavedLocally =>
      'Sauvegardé localement. Connectez-vous pour synchroniser.';

  @override
  String get chat_pathDeviceConfirmed => 'Confirmé par l\'appareil.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'Pas encore confirmé par l\'appareil.';

  @override
  String get chat_type => 'Type';

  @override
  String get chat_path => 'Chemin';

  @override
  String get chat_viewPathOnMap => 'Voir le chemin sur la carte';

  @override
  String get chat_publicKey => 'Clé publique';

  @override
  String get chat_compressOutgoingMessages =>
      'Compresser les messages sortants';

  @override
  String get chat_floodForced => 'Flood (forcé)';

  @override
  String get chat_directForced => 'Direct (forcé)';

  @override
  String chat_hopsForced(int count) {
    return '$count sauts (forcés)';
  }

  @override
  String get chat_floodAuto => 'Flood (auto)';

  @override
  String get chat_direct => 'Direct';

  @override
  String get chat_poiShared => 'Point d\'intérêt partagé';

  @override
  String chat_unread(int count) {
    return 'Non lu : $count';
  }

  @override
  String get chat_markAsUnread => 'Marquer comme non lu';

  @override
  String get chat_newMessages => 'Nouveaux messages';

  @override
  String get chat_today => 'Aujourd\'hui';

  @override
  String get chat_yesterday => 'Hier';

  @override
  String get chat_openLink => 'Ouvrir le lien ?';

  @override
  String get chat_openLinkConfirmation =>
      'Voulez-vous ouvrir ce lien dans votre navigateur ?';

  @override
  String get chat_open => 'Ouvrir';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Impossible d\'ouvrir le lien : $url';
  }

  @override
  String get chat_invalidLink => 'Format de lien invalide';

  @override
  String get map_title => 'Carte des nœuds';

  @override
  String get map_searchHint => 'Rechercher par nom ou ID de nœud';

  @override
  String get map_activity => 'Activité';

  @override
  String get map_online => 'En ligne';

  @override
  String get map_recent => 'Récents';

  @override
  String get map_stale => 'Obsolète';

  @override
  String get map_visible => 'Visible';

  @override
  String get map_hidden => 'Masqué';

  @override
  String get map_centerOnNode => 'Centrer sur le nœud';

  @override
  String get map_centerOnMe => 'Centrer sur ma localisation';

  @override
  String get map_details => 'Détails';

  @override
  String get map_noGps => 'Aucun GPS';

  @override
  String get map_noResults => 'Aucun nœud correspondant';

  @override
  String get map_lineOfSight => 'Ligne de vue';

  @override
  String get map_losScreenTitle => 'Ligne de vue';

  @override
  String get map_noNodesWithLocation =>
      'Aucun nœud avec des données de localisation';

  @override
  String get map_noNodesLocationHint =>
      'Aucun nœud avec une localisation récente. Élargissez le filtre temporel ou définissez votre localisation dans Paramètres.';

  @override
  String get map_nodesNeedGps =>
      'Les nœuds doivent partager leurs coordonnées GPS\npour apparaître sur la carte.';

  @override
  String map_nodesCount(int count) {
    return 'Nœuds : $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Épingles : $count';
  }

  @override
  String get map_chat => 'Nœud de discussion';

  @override
  String get map_repeater => 'Répéteur';

  @override
  String get map_room => 'Room server';

  @override
  String get map_sensor => 'Capteur';

  @override
  String get map_pinDm => 'Épingle (DM)';

  @override
  String get map_pinPrivate => 'Épingle (privé)';

  @override
  String get map_pinPublic => 'Épingle (public)';

  @override
  String get map_lastSeen => 'Vu pour la dernière fois';

  @override
  String get map_disconnectConfirm =>
      'Êtes-vous sûr de vouloir vous déconnecter de cet appareil ?';

  @override
  String get map_from => 'De';

  @override
  String get map_source => 'Source';

  @override
  String get map_flags => 'Drapeaux';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Chemin';

  @override
  String get map_location => 'Localisation';

  @override
  String get map_estLocation => 'Localisation estimée';

  @override
  String get map_publicKey => 'Clé publique';

  @override
  String get map_publicKeyPrefixHint => 'p. ex. ab12';

  @override
  String get map_shareMarkerHere => 'Partager le marqueur ici';

  @override
  String get map_setAsMyLocation => 'Définir comme ma localisation';

  @override
  String get map_pinLabel => 'Libellé de l\'épingle';

  @override
  String get map_label => 'Étiquette';

  @override
  String get map_labelUpdateHint =>
      'Utiliser la même étiquette qu’avant mettra à jour le marqueur pour les destinataires utilisant MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Point d\'intérêt';

  @override
  String get map_sendToContact => 'Envoyer au contact';

  @override
  String get map_sendToChannel => 'Envoyer sur le canal';

  @override
  String get map_noChannelsAvailable => 'Aucun canal disponible';

  @override
  String get map_publicLocationShare => 'Partage public de localisation';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Vous êtes sur le point de partager une localisation dans $channelLabel. Ce canal est public et toute personne disposant de la PSK peut la voir.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Connectez-vous à un appareil pour partager des marqueurs';

  @override
  String get map_filterNodes => 'Filtrer les nœuds';

  @override
  String get map_nodeTypes => 'Types de nœuds';

  @override
  String get map_chatNodes => 'Nœuds de chat';

  @override
  String get map_repeaters => 'Répéteurs';

  @override
  String get map_otherNodes => 'Autres nœuds';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Chevauchements de clés de répéteur';

  @override
  String get map_keyPrefix => 'Préfixe de clé';

  @override
  String get map_filterByKeyPrefix => 'Filtrer par préfixe de clé';

  @override
  String get map_publicKeyPrefix => 'Préfixe de clé publique';

  @override
  String get map_markers => 'Marqueurs';

  @override
  String get map_showSharedMarkers => 'Afficher les marqueurs partagés';

  @override
  String get map_showGuessedLocations =>
      'Afficher les emplacements estimés des nœuds';

  @override
  String get map_clusterNodes => 'Grouper les nœuds à proximité';

  @override
  String get map_groupChip => 'Grouper';

  @override
  String get map_clusterNodesSubtitle =>
      'En zoom arrière, afficher les nœuds à proximité dans un seul cercle numéroté';

  @override
  String get map_showDiscoveryContacts => 'Afficher les contacts de découverte';

  @override
  String get map_guessedLocation => 'Localisation estimée';

  @override
  String get map_lastSeenTime => 'Vu pour la dernière fois';

  @override
  String get map_sharedPin => 'Épingle partagée';

  @override
  String get map_sharedAt => 'Partagé';

  @override
  String get map_joinRoom => 'Rejoindre le room server';

  @override
  String get map_manageRepeater => 'Gérer le répéteur';

  @override
  String get map_manageServer => 'Gérer le room server';

  @override
  String get map_tapToAdd =>
      'Appuyez sur les nœuds ou saisissez un hash ici pour les ajouter au chemin.';

  @override
  String get map_runTrace => 'Exécuter le traçage de chemin';

  @override
  String get map_runTraceWithReturnPath => 'Revenir sur le même chemin.';

  @override
  String get map_removeLast => 'Supprimer le dernier';

  @override
  String get map_pathTraceCancelled => 'Traçage de chemin annulé';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'L\'itinéraire doit se terminer par le répéteur cible.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Démarrer';

  @override
  String get map_wardriveStop => 'Arrêter';

  @override
  String get map_wardriveZeroHopDiscovery => 'Découverte sans saut';

  @override
  String get map_wardriveDiscoverySent =>
      'Requête de discovery wardrive envoyée.';

  @override
  String get map_wardriveUploadCancelled => 'Téléversement wardrive annulé.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Discovery wardrive échouée : $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Requêtes : $requests  Réponses : $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Dernière requête : $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'GPS du téléphone : pas encore mis à jour';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'GPS du téléphone : $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'GPS du téléphone : $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses =>
      'Aucune réponse de discovery pour le moment.';

  @override
  String get map_wardriveDataTooltip => 'Données wardrive';

  @override
  String get map_wardriveUploadData => 'Téléverser les données';

  @override
  String get map_wardriveManageUploadSites =>
      'Gérer les sites de téléversement';

  @override
  String get map_wardriveAutoUpload => 'Téléversement auto';

  @override
  String get map_wardriveReUpload => 'Renvoyer';

  @override
  String get map_wardriveScreenWakelock => 'Wakelock écran';

  @override
  String get map_wardriveExport => 'Exporter';

  @override
  String get map_wardriveImport => 'Importer';

  @override
  String get map_wardriveAutoDiscovery => 'Discovery auto';

  @override
  String get map_wardriveSecondsSuffix => 's';

  @override
  String get map_wardriveSamplesNoNew => 'Aucun nouvel échantillon à envoyer';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Échantillons enregistrés : $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Discovery auto : $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Enregistrement échantillon : $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Cellules de couverture : $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Détail de la couverture';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Choisissez la taille des blocs de couverture (taille = côté du bloc) :';

  @override
  String get map_wardriveCoverageRegional => 'Régional';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 km (précision 4)';

  @override
  String get map_wardriveCoverageCity => 'Niveau ville';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 km (précision 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Quartier';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle =>
      '~1,2 km (précision 6)';

  @override
  String get map_wardriveCoverageStreet => 'Niveau rue';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 m (précision 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Niveau bâtiment';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 m (précision 8)';

  @override
  String get map_wardriveAutoUploadEnabled => 'Téléversement auto activé.';

  @override
  String get map_wardriveAutoUploadDisabled => 'Téléversement auto désactivé.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Aucun échantillon wardrive à téléverser.';

  @override
  String get map_wardriveUploadingSamples =>
      'Téléversement des échantillons...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Téléversement vers $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Lot $current sur $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Envoi $sent sur $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Cible : $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Attente de connexion';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Connexion établie, téléversement';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Données téléversées, traitement serveur';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Serveur a traité les données, réponse $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'Téléversement expiré ; marqué comme envoyé pour ce site';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Erreur serveur $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Erreur de téléversement : $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Téléversement wardrive échoué : $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Téléversement terminé';

  @override
  String get map_wardriveUploadResults => 'Résultats du téléversement';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return '$count échantillons téléversés';
  }

  @override
  String get map_wardriveSelectUploadSites =>
      'Sélectionnez les sites de téléversement :';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Aucun site de téléversement configuré';

  @override
  String get map_wardriveAddSite => 'Ajouter un site';

  @override
  String get map_wardriveUploadSitesUpdated =>
      'Sites de téléversement mis à jour.';

  @override
  String get map_wardriveAddUploadSite => 'Ajouter un site de téléversement';

  @override
  String get map_wardriveEditUploadSite => 'Modifier le site de téléversement';

  @override
  String get map_wardriveNameLabel => 'Nom';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Taille du lot de téléversement';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Utilisez une valeur de $min à $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess =>
      'Traiter le timeout comme un succès';

  @override
  String get map_wardriveNameRequired => 'Le nom est requis';

  @override
  String get map_wardriveNameExists => 'Le nom existe déjà';

  @override
  String get map_wardriveValidUrlRequired => 'URL valide requise';

  @override
  String get map_wardriveDeleteSite => 'Supprimer le site';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Aucun échantillon wardrive à exporter.';

  @override
  String get map_wardriveExportShareText =>
      'échantillons wardrive meshcore-open';

  @override
  String get map_wardriveSamplesExported =>
      'Échantillons wardrive exportés en fichier JSON.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Export wardrive échoué : $error';
  }

  @override
  String get map_wardriveImportSamples => 'Importer des échantillons wardrive';

  @override
  String get map_wardriveImportHint => 'Collez ici le JSON wardrive exporté';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Aucun nouvel échantillon wardrive importé.';

  @override
  String map_wardriveSamplesImported(int count) {
    return '$count échantillons wardrive importés.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Import wardrive échoué : $error';
  }

  @override
  String get map_wardriveNoSamplesToClear =>
      'Aucun échantillon wardrive à effacer.';

  @override
  String get map_wardriveClearSamplesTitle =>
      'Effacer les échantillons wardrive ?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Cela supprimera $count échantillons enregistrés de cet appareil.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Échantillons wardrive effacés.';

  @override
  String get map_wardriveRepNoLocation =>
      'Le répéteur n\'a pas fourni sa position';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Patientez $seconds secondes avant de réessayer';
  }

  @override
  String get map_wardriveFollowMe => 'Suivre ma position';

  @override
  String get map_wardriveDeleteBlock => 'Supprimer le bloc';

  @override
  String get map_wardriveInBackground => 'Exécuter en arrière-plan';

  @override
  String get map_wardriveContinuousGPS => 'Localisation GPS continue';

  @override
  String get map_wardriveShowRepeaterCoverage =>
      'Afficher les blocs de couverture';

  @override
  String get map_wardriveHideRepeaterCoverage =>
      'Masquer les blocs de couverture';

  @override
  String get mapCache_title => 'Cache de carte hors ligne';

  @override
  String get mapCache_selectAreaFirst =>
      'Sélectionnez d\'abord une zone à mettre en cache';

  @override
  String get mapCache_noTilesToDownload =>
      'Aucune tuile à télécharger pour cette zone.';

  @override
  String get mapCache_downloadTilesTitle => 'Télécharger les tuiles';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Télécharger $count tuiles pour une utilisation hors ligne ?';
  }

  @override
  String get mapCache_downloadAction => 'Télécharger';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count tuiles mises en cache';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded tuiles mises en cache ($failed en échec)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Effacer le cache hors ligne';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Supprimer toutes les tuiles de carte mises en cache ?';

  @override
  String get mapCache_offlineCacheCleared =>
      'Le cache hors ligne a été effacé.';

  @override
  String get mapCache_noAreaSelected => 'Aucune zone sélectionnée';

  @override
  String get mapCache_cacheArea => 'Zone à mettre en cache';

  @override
  String get mapCache_useCurrentView => 'Utiliser la vue actuelle';

  @override
  String get mapCache_zoomRange => 'Plage de zoom';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Estimation des tuiles : $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return '$completed / $total téléchargées';
  }

  @override
  String get mapCache_downloadTilesButton => 'Télécharger les tuiles';

  @override
  String get mapCache_clearCacheButton => 'Vider le cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Téléchargements échoués : $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Tuiles en cache';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Récapitulatif des tuiles en cache';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Les téléchargements groupés hors ligne sont désactivés pour $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Les téléchargements groupés hors ligne pour $source sont désactivés dans cette configuration de l\'application.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Source : $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Tuiles en cache pour la source : $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'En cache dans la zone/le zoom sélectionné : $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Taille approximative du cache : $size';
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
  String get time_justNow => 'Maintenant';

  @override
  String time_minutesAgo(int minutes) {
    return 'il y a $minutes min';
  }

  @override
  String time_hoursAgo(int hours) {
    return 'il y a $hours h';
  }

  @override
  String time_daysAgo(int days) {
    return 'il y a $days j';
  }

  @override
  String get time_hour => 'heure';

  @override
  String get time_hours => 'heures';

  @override
  String get time_day => 'jour';

  @override
  String get time_days => 'jours';

  @override
  String get time_week => 'semaine';

  @override
  String get time_weeks => 'semaines';

  @override
  String get time_month => 'mois';

  @override
  String get time_months => 'mois';

  @override
  String get time_minutes => 'minutes';

  @override
  String get time_allTime => 'Tout le temps';

  @override
  String get dialog_disconnect => 'Déconnecter';

  @override
  String get dialog_disconnectConfirm =>
      'Êtes-vous sûr de vouloir vous déconnecter de cet appareil ?';

  @override
  String get login_repeaterLogin => 'Connexion au répéteur';

  @override
  String get login_roomLogin => 'Connexion au room server';

  @override
  String get login_password => 'Mot de passe';

  @override
  String get login_enterPassword => 'Entrez votre mot de passe';

  @override
  String get login_showPassword => 'Afficher le mot de passe';

  @override
  String get login_hidePassword => 'Masquer le mot de passe';

  @override
  String get login_savePassword => 'Sauvegarder le mot de passe';

  @override
  String get login_savePasswordSubtitle =>
      'Le mot de passe sera stocké en toute sécurité sur cet appareil.';

  @override
  String get login_repeaterDescription =>
      'Le mot de passe administrateur donne accès aux paramètres et à la CLI. Un mot de passe invité (ou un champ vide) permet uniquement de consulter l’état.';

  @override
  String get login_roomDescription =>
      'Entrez le mot de passe du room server pour un accès invité ou administrateur.';

  @override
  String get login_advanced => 'Avancé';

  @override
  String get login_routing => 'Routage';

  @override
  String get login_routingMode => 'Mode de routage';

  @override
  String get login_autoUseSavedPath => 'Auto (utiliser le chemin sauvegardé)';

  @override
  String get login_forceFloodMode => 'Mode flood forcé';

  @override
  String get login_managePaths => 'Gérer les chemins';

  @override
  String get login_login => 'Connexion';

  @override
  String login_attempt(int current, int max) {
    return 'Tentative $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Connexion échouée : $error';
  }

  @override
  String get login_failedMessage =>
      'Connexion échouée. Soit le mot de passe est incorrect, soit le répéteur est injoignable.';

  @override
  String get common_reload => 'Recharger';

  @override
  String get common_clearSearch => 'Effacer la recherche';

  @override
  String get path_currentPathLabel => 'Chemin actuel';

  @override
  String get path_noRepeatersFound => 'Aucun répéteur ou room server trouvé.';

  @override
  String get repeater_management => 'Gestion des répéteurs';

  @override
  String get room_management => 'Gestion du room server';

  @override
  String get repeater_guest => 'Informations sur le répéteur';

  @override
  String get room_guest => 'Informations sur le serveur';

  @override
  String get repeater_managementTools => 'Outils de Gestion';

  @override
  String get repeater_guestTools => 'Outils pour les invités';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'INVITÉ';

  @override
  String get repeater_status => 'État';

  @override
  String get repeater_statusSubtitle =>
      'Afficher l\'état, les statistiques et les voisins du répéteur';

  @override
  String get repeater_telemetry => 'Télémétrie';

  @override
  String get repeater_telemetrySubtitle =>
      'Afficher la télémétrie des capteurs et les statistiques du système';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Envoyer des commandes au répéteur';

  @override
  String get repeater_neighbors => 'Voisins';

  @override
  String get repeater_neighborsSubtitle => 'Afficher les voisins sans relais.';

  @override
  String get repeater_settings => 'Paramètres';

  @override
  String get repeater_settingsSubtitle =>
      'Configurer les paramètres du répéteur';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Synchronisation de l\'horloge après la connexion';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Envoyer automatiquement \"clock sync\" après une connexion réussie.';

  @override
  String get repeater_statusTitle => 'État du répéteur';

  @override
  String get repeater_routingMode => 'Mode de routage';

  @override
  String get repeater_refresh => 'Rafraîchir';

  @override
  String get repeater_statusRequestTimeout => 'La demande d\'état a expiré.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Erreur lors du chargement du statut : $error';
  }

  @override
  String get repeater_systemInformation => 'Informations Système';

  @override
  String get repeater_battery => 'Batterie';

  @override
  String get repeater_clockAtLogin => 'Horloge (à la connexion)';

  @override
  String get repeater_uptime => 'Temps de fonctionnement';

  @override
  String get repeater_queueLength => 'Longueur de la file d\'attente';

  @override
  String get repeater_debugFlags => 'Marqueurs de débogage';

  @override
  String get repeater_radioStatistics => 'Statistiques Radio';

  @override
  String get repeater_lastRssi => 'Dernier RSSI';

  @override
  String get repeater_lastSnr => 'Dernier SNR';

  @override
  String get repeater_noiseFloor => 'Niveau de Bruit';

  @override
  String get repeater_txAirtime => 'Temps d\'antenne TX';

  @override
  String get repeater_rxAirtime => 'Temps d\'antenne RX';

  @override
  String get repeater_chanUtil => 'Utilisation du canal';

  @override
  String get repeater_packetStatistics => 'Statistiques des paquets';

  @override
  String get repeater_sent => 'Envoyé';

  @override
  String get repeater_received => 'Reçu';

  @override
  String get repeater_duplicates => 'Doublons';

  @override
  String get repeater_packetErrors => 'Erreurs de paquets';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days jours ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Total : $total, Flood : $flood, Direct : $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Total : $total, Flood : $flood, Direct : $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood : $flood, Direct : $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Total : $total';
  }

  @override
  String get repeater_settingsTitle => 'Paramètres du répéteur';

  @override
  String get repeater_basicSettings => 'Paramètres de base';

  @override
  String get repeater_repeaterName => 'Nom du répéteur';

  @override
  String get repeater_repeaterNameHelper => 'Nom affiché de ce répéteur';

  @override
  String get repeater_adminPassword => 'Mot de passe Administrateur';

  @override
  String get repeater_adminPasswordHelper => 'Mot de passe d\'accès complet';

  @override
  String get repeater_guestPassword => 'Mot de passe invité';

  @override
  String get repeater_guestPasswordHelper =>
      'Mot de passe d\'accès en lecture seule';

  @override
  String get repeater_radioSettings => 'Paramètres Radio';

  @override
  String get repeater_frequencyMhz => 'Fréquence (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'Puissance TX';

  @override
  String get repeater_txPowerHelper => '1 à 30 dBm';

  @override
  String get repeater_bandwidth => 'Bande passante';

  @override
  String get repeater_spreadingFactor => 'Facteur d\'étalement (SF)';

  @override
  String get repeater_codingRate => 'Taux de codage (CR)';

  @override
  String get repeater_locationSettings => 'Paramètres de localisation';

  @override
  String get repeater_latitude => 'Latitude';

  @override
  String get repeater_latitudeHelper =>
      'Degrés décimaux (par exemple, 37.7749)';

  @override
  String get repeater_longitude => 'Longitude';

  @override
  String get repeater_longitudeHelper =>
      'Degrés décimaux (par exemple, -122,4194)';

  @override
  String get repeater_features => 'Fonctionnalités';

  @override
  String get repeater_packetForwarding => 'Mode répéteur';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Activer le répéteur pour transmettre des paquets';

  @override
  String get repeater_guestAccess => 'Accès Invité';

  @override
  String get repeater_guestAccessSubtitle =>
      'Autoriser l\'accès invité en lecture seule';

  @override
  String get repeater_privacyMode => 'Mode de confidentialité';

  @override
  String get repeater_privacyModeSubtitle =>
      'Masquer le nom et la localisation dans les annonces';

  @override
  String get repeater_advertisementSettings => 'Paramètres d\'annonces';

  @override
  String get repeater_localAdvertInterval =>
      'Intervalle des annonces locales (0 saut)';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get repeater_floodAdvertInterval => 'Intervalle des annonces flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours heures';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Intervalle d\'annonces cryptées';

  @override
  String get repeater_dangerZone => 'Zone dangereuse';

  @override
  String get repeater_rebootRepeater => 'Redémarrer le répéteur';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Redémarrer l\'appareil répéteur';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Êtes-vous sûr de vouloir redémarrer ce répéteur ?';

  @override
  String get repeater_regenerateIdentityKey => 'Régénérer la clé d\'identité';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Générer une nouvelle paire de clés publique/privée';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Cela générera une nouvelle identité pour le répéteur. Continuer ?';

  @override
  String get repeater_eraseFileSystem => 'Supprimer le système de fichiers';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formater le système de fichiers du répéteur';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'AVERTISSEMENT : Cela effacera toutes les données du répéteur. Cela ne peut pas être annulé !';

  @override
  String get repeater_eraseSerialOnly =>
      'Erase n\'est disponible que via la console série.';

  @override
  String repeater_commandSent(String command) {
    return 'Commande envoyée : $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Erreur lors de l\'envoi de la commande : $error';
  }

  @override
  String get repeater_confirm => 'Confirmer';

  @override
  String get repeater_settingsSaved =>
      'Les paramètres ont été enregistrés avec succès.';

  @override
  String get repeater_rxGain => 'Gain RX renforcé';

  @override
  String get repeater_rxGainHelper =>
      'Meilleure sensibilité, consommation de courant plus élevée (uniquement pour les modèles SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Actualiser le gain RX renforcé';

  @override
  String get repeater_multiAcks => 'Plusieurs accusés de réception';

  @override
  String get repeater_multiAcksSubtitle =>
      'Accuser réception des messages via plusieurs chemins pour une meilleure livraison.';

  @override
  String get repeater_refreshMultiAcks =>
      'Rafraîchir les accusés de réception multiples';

  @override
  String get repeater_networkHealth => 'Santé du réseau';

  @override
  String get repeater_loopDetect => 'Détection de boucles';

  @override
  String get repeater_loopDetectHelper =>
      'Rejeter les paquets flood qui semblent former des boucles de routage.';

  @override
  String get repeater_loopDetectOff => 'Désactivé';

  @override
  String get repeater_loopDetectMinimal => 'Minimal';

  @override
  String get repeater_loopDetectModerate => 'Modéré';

  @override
  String get repeater_loopDetectStrict => 'Strict';

  @override
  String get repeater_dutyCycle => 'Cycle de fonctionnement';

  @override
  String get repeater_dutyCycleHelper =>
      'Pourcentage maximal de temps d\'antenne';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informations sur l\'opérateur';

  @override
  String get repeater_ownerInfoHelper =>
      'Métadonnées publiques pour cet appareil';

  @override
  String get repeater_refreshOwnerInfo =>
      'Rafraîchir les informations de l\'opérateur';

  @override
  String get repeater_floodMax => 'Nombre maximal de sauts en flood';

  @override
  String get repeater_floodMaxHelper =>
      'Nombre maximal de sauts qu\'un paquet flood peut parcourir (0-64)';

  @override
  String get repeater_advancedSettings => 'Avancé';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Réglages avancés pour les opérateurs expérimentés';

  @override
  String get repeater_pathHashMode => 'Mode de hachage de chemin';

  @override
  String get repeater_pathHashModeHelper =>
      'Taille de l’identifiant de ce répéteur dans les chemins des annonces qu’il envoie : 1 octet (256 identifiants, jusqu’à 64 sauts), 2 octets (65 000 identifiants, jusqu’à 32 sauts), 3 octets (16 millions d’identifiants, jusqu’à 21 sauts). Sans effet sur la retransmission : les répéteurs en v1.14 ou ultérieure retransmettent toutes les tailles, mais les anciens firmwares rejettent les paquets avec des identifiants de 2 ou 3 octets.';

  @override
  String get repeater_keySettings => 'Modifier les clés d\'identité';

  @override
  String get repeater_keySettingsSubtitle =>
      'Modifier la paire de clés publique/privée';

  @override
  String get repeater_prvKey => 'Clé privée';

  @override
  String get repeater_prvKeyHelper =>
      'Une nouvelle clé privée, une chaîne hexadécimale de 128 caractères.';

  @override
  String get repeater_generatePrvKey => 'Générer une paire de clés aléatoire';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Interrompre la recherche de la paire de clés';

  @override
  String get repeater_pubKey => 'Clé publique';

  @override
  String get repeater_pubKeyHelper =>
      'Il s\'agit de la clé publique correspondant à la clé privée générée. Elle ne peut pas être définie directement.';

  @override
  String get repeater_pubKeyPrefix => 'Préfixe souhaité';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Rechercher une clé publique commençant par ces caractères hexadécimaux. Nombre d\'essais prévu : $tries.';
  }

  @override
  String get repeater_txDelay => 'Délai de transmission en flood';

  @override
  String get repeater_txDelayHelper =>
      'Intervalle de retransmission pour le trafic flood, en multipliant le temps d\'émission des paquets (0-2, valeur par défaut : 0,5). Une valeur plus élevée réduit les collisions, mais ralentit la transmission.';

  @override
  String get repeater_directTxDelay => 'Délai de transmission direct';

  @override
  String get repeater_directTxDelayHelper =>
      'Intervalle de retransmission pour le trafic direct (non flood), en multipliant le temps de transmission des paquets (0-2, valeur par défaut : 0,3).';

  @override
  String get repeater_intThresh => 'Seuil de perturbation';

  @override
  String get repeater_intThreshHelper =>
      'Seuil transmis à la calibration du niveau de bruit de la radio, afin de rejeter les interférences supérieures à ce niveau. 0 désactive – n\'augmentez cette valeur que si vous constatez des erreurs RX dans une bande de fréquences bruyante.';

  @override
  String get repeater_agcResetInterval =>
      'Intervalle de réinitialisation de l\'AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Fréquence de réinitialisation du contrôle automatique de gain de la radio, pour sortir d\'un état de gain bloqué. En secondes, arrondi au multiple de 4 inférieur. 0 désactive les réinitialisations périodiques.';

  @override
  String get repeater_actionsTitle => 'Actions';

  @override
  String get repeater_sendAdvert => 'Envoyer une annonce flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Diffuser une annonce flood via le réseau.';

  @override
  String get repeater_sendAdvertZeroHop => 'Envoyer une annonce Zero Hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Diffuser une annonce d\'un seul saut (sans relais)';

  @override
  String get repeater_clockSync => 'Synchroniser l\'heure maintenant';

  @override
  String get repeater_clockSyncSubtitle =>
      'Envoyez l\'heure de votre téléphone au répéteur.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action a réussi';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action a échoué : $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Paramètres sauvegardés — redémarrer le répéteur pour appliquer les modifications.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Certaines configurations ont échoué : $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Erreur lors de la sauvegarde des paramètres : $error';
  }

  @override
  String get repeater_refreshBasicSettings =>
      'Rafraîchir les paramètres de base';

  @override
  String get repeater_refreshRadioSettings => 'Rafraîchir les paramètres Radio';

  @override
  String get repeater_refreshTxPower => 'Rafraîchir la puissance TX';

  @override
  String get repeater_refreshPacketForwarding =>
      'Rafraîchir le transfert de paquets';

  @override
  String get repeater_refreshGuestAccess => 'Rafraîchir l\'accès invité';

  @override
  String get repeater_refreshPrivacyMode =>
      'Rafraîchir le Mode Confidentialité';

  @override
  String get repeater_refreshAll => 'Tout rafraîchir';

  @override
  String get repeater_settingsNotLoaded =>
      'Les paramètres n\'ont pas encore été chargés depuis ce répéteur.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Certains paramètres n\'ont pas pu être chargés. Utilisez les boutons de rafraîchissement pour réessayer.';

  @override
  String repeater_refreshed(String label) {
    return '$label rafraîchi';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Erreur lors du rafraîchissement de $label';
  }

  @override
  String get repeater_cliTitle => 'CLI du répéteur';

  @override
  String get repeater_debugNextCommand => 'Déboguer la prochaine commande';

  @override
  String get repeater_commandHelp => 'Aide';

  @override
  String get repeater_clearHistory => 'Effacer l\'historique';

  @override
  String get repeater_noCommandsSent =>
      'Aucune commande n\'a encore été envoyée.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Saisissez une commande ci-dessous ou utilisez les commandes rapides';

  @override
  String get repeater_enterCommandHint => 'Entrer la commande...';

  @override
  String get repeater_previousCommand => 'Commande précédente';

  @override
  String get repeater_nextCommand => 'Prochaine commande';

  @override
  String get repeater_enterCommandFirst => 'Entrez d\'abord une commande';

  @override
  String get repeater_cliCommandFrameTitle => 'Trame de commande CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Erreur : $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Obtenir le nom';

  @override
  String get repeater_cliQuickGetRadio => 'Obtenir la radio';

  @override
  String get repeater_cliQuickGetTx => 'Obtenir TX';

  @override
  String get repeater_cliQuickNeighbors => 'Voisins';

  @override
  String get repeater_cliQuickVersion => 'Version';

  @override
  String get repeater_cliQuickAdvertise => 'Diffuser';

  @override
  String get repeater_cliQuickClock => 'Horloge';

  @override
  String get repeater_cliQuickClockSync => 'Synchronisation de l\'horloge';

  @override
  String get repeater_cliQuickDiscovery => 'Découvrir les voisins';

  @override
  String get repeater_cliHelpAdvert => 'Envoie un paquet d\'annonce';

  @override
  String get repeater_cliHelpReboot =>
      'Redémarre l\'appareil. (Note, vous risquez d\'obtenir \'Timeout\' ce qui est normal)';

  @override
  String get repeater_cliHelpClock =>
      'Affiche l\'heure actuelle selon l\'horloge de l\'appareil.';

  @override
  String get repeater_cliHelpPassword =>
      'Définit un nouveau mot de passe administrateur pour l\'appareil.';

  @override
  String get repeater_cliHelpVersion =>
      'Affiche la version du périphérique et la date de construction du micrologiciel.';

  @override
  String get repeater_cliHelpClearStats =>
      'Réinitialise divers compteurs de statistiques à zéro.';

  @override
  String get repeater_cliHelpSetAf => 'Définit le facteur de temps d\'antenne.';

  @override
  String get repeater_cliHelpSetTx =>
      'Définit la puissance de transmission LoRa en dBm (redémarrage requis pour appliquer).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Active ou désactive le rôle du répéteur pour ce nœud.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Room server) Si \'on\', la connexion avec un mot de passe vide est autorisée, mais sans pouvoir publier dans le room server. (lecture seule uniquement)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Définit le nombre maximal de sauts pour les paquets flood entrants (si >= max, le paquet n\'est pas acheminé).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Définit le seuil d\'interférence (en dB). La valeur par défaut est de 14. Définir sur 0 désactive la détection des interférences de canal.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Définit l\'intervalle pour réinitialiser le contrôleur de gain automatique. Mettez à 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Active ou désactive la fonctionnalité « double ACKs ».';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Définit l\'intervalle, en minutes, entre chaque émission d\'une annonce locale (sans relais). Définir sur 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Définit l\'intervalle du minuteur en heures pour envoyer un paquet d\'annonce flood. Définir sur 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Définit/met à jour le mot de passe de l\'invité. (pour les répéteurs, les connexions d\'invités peuvent envoyer la requête \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Définit le nom de l\'annonce.';

  @override
  String get repeater_cliHelpSetLat =>
      'Définit la latitude de la carte des annonces. (degrés décimaux)';

  @override
  String get repeater_cliHelpSetLon =>
      'Définit la longitude de la carte de l\'annonce. (degrés décimaux)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Définit complètement de nouveaux paramètres de radio et les enregistre dans les préférences. Nécessite une commande \"reboot\" pour les appliquer.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Définit la base (expérimental ; doit être > 1 pour avoir un effet) pour appliquer un léger délai aux paquets reçus, en fonction de la force du signal/score. Définir sur 0 pour désactiver.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Définit un facteur multiplié par le temps d\'antenne d\'un paquet en mode flood, avec un système de créneaux aléatoires, afin de retarder sa retransmission (pour diminuer la probabilité de collisions).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Identique à txdelay, mais pour appliquer un délai aléatoire au transfert des paquets en mode direct.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Activer/Désactiver le pont.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Définir le délai avant de renvoyer les paquets.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Choisissez si le pont retransmettra les paquets reçus ou les paquets transmis.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Définir la vitesse de communication série pour les ponts Rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Définir le secret du pont pour les ponts espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Définit un facteur personnalisé pour ajuster la tension de la batterie signalée (uniquement pris en charge sur certaines cartes).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Définit des paramètres radio temporaires pour le nombre de minutes donné, puis revient aux paramètres radio d\'origine. (ne sauvegarde pas dans les préférences).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifie l’ACL. Supprime l’entrée correspondante (par préfixe de clé publique) si \"permissions\" est égal à zéro. Ajoute une nouvelle entrée si la clé publique hexadécimale a une longueur complète et n’est pas actuellement dans l’ACL. Met à jour l’entrée en fonction du préfixe de clé publique. Les bits de permission varient en fonction du rôle du firmware, mais les 2 bits inférieurs sont : 0 (Invité), 1 (Lecture seule), 2 (Lecture/écriture), 3 (Administrateur).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Obtient le type de pont : none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Démarre l\'enregistrement des paquets dans le système de fichiers.';

  @override
  String get repeater_cliHelpLogStop =>
      'Arrêter de journaliser les paquets vers le système de fichiers.';

  @override
  String get repeater_cliHelpLogErase =>
      'Supprime les journaux de paquets du système de fichiers.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Affiche une liste d\'autres nœuds répéteurs entendus via des annonces sans relais. Chaque ligne est id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Supprime la première entrée correspondante (par préfixe de clé publique (hexadécimal)) de la liste des voisins.';

  @override
  String get repeater_cliHelpRegion =>
      '(série uniquement) Liste toutes les régions définies et les autorisations flood actuelles.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'REMARQUE : il s\'agit d\'une invocation multi-commande spéciale. Chaque commande subséquente est un nom de région (indenté avec des espaces pour indiquer la hiérarchie parent, avec un minimum d\'un espace). Terminé par l\'envoi d\'une ligne vide/commande.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Recherche la région avec le préfixe de nom donné (ou \"*\" pour l\'étendue globale). Répond avec \"-> nom-de-région (nom-parent) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Ajoute ou met à jour une définition de région avec le nom donné.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Supprime une définition de région avec le nom donné. (doit correspondre exactement et ne pas avoir de régions enfants)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Définit l\'autorisation \'F\'lood pour la région donnée. (\'*\' pour la portée globale/héritée)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Supprime l\'autorisation \'F\'lood pour la région donnée. (NOTE : à ce stade, il n\'est pas conseillé de l\'utiliser sur l\'étendue globale/héritée !! )';

  @override
  String get repeater_cliHelpRegionHome =>
      'Répond avec la région \'maison\' actuelle. (Pas encore appliquée, réservée à une utilisation future)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Définit la région \'maison\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Conserve la liste/la carte des régions dans le stockage.';

  @override
  String get repeater_cliHelpGps =>
      'Affiche l’état du GPS. Lorsque le GPS est éteint, il répond uniquement « off » ; s’il est allumé, il répond « on », l’état, le fix, le nombre de satellites.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Activer/désactiver le GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synchronise l\'heure du nœud avec l\'horloge GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Définit la position du nœud aux coordonnées GPS et enregistre les préférences.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Donne la configuration de l\'annonce de la localisation du nœud :\n- none : ne pas inclure la localisation dans les annonces\n- share : partager la localisation GPS (du SensorManager)\n- prefs : annoncer la localisation stockée dans les préférences';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Définit la configuration de l\'annonce de localisation.';

  @override
  String get repeater_commandsListTitle => 'Liste des commandes';

  @override
  String get repeater_commandsListNote =>
      'NOTE : pour les diverses commandes « set »..., il existe également une commande « get »...';

  @override
  String get repeater_general => 'Général';

  @override
  String get repeater_settingsCategory => 'Paramètres';

  @override
  String get repeater_bridge => 'Pont';

  @override
  String get repeater_logging => 'Journalisation';

  @override
  String get repeater_neighborsRepeaterOnly => 'Voisins (Uniquement répéteur)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Gestion des régions (uniquement pour le répéteur)';

  @override
  String get repeater_regionNote =>
      'Les commandes de région ont été introduites pour gérer les définitions et les autorisations des régions.';

  @override
  String get repeater_gpsManagement => 'Gestion GPS';

  @override
  String get repeater_gpsNote =>
      'La commande gps a été introduite pour gérer les sujets liés à la localisation.';

  @override
  String get repeater_getCategory => 'Obtenir des valeurs';

  @override
  String get repeater_powerMgmt => 'Gestion de l\'énergie';

  @override
  String get repeater_sensors => 'Capteurs';

  @override
  String get repeater_cliHelpPowerOff =>
      'Éteint l\'appareil. (aucune réponse n\'est attendue)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Réinitialise l\'horloge à une époque connue et redémarre l\'appareil.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Envoie une annonce sans relais (uniquement aux voisins immédiats).';

  @override
  String get repeater_cliHelpStartOta =>
      'Démarre une mise à jour du firmware par voie radio sur les cartes prises en charge.';

  @override
  String get repeater_cliHelpTime =>
      'Définit l\'heure de l\'appareil sur les secondes de l\'époque Unix spécifiée. L\'heure ne peut pas reculer.';

  @override
  String get repeater_cliHelpBoard =>
      'Indique le fabricant de la carte / l\'identifiant du matériel.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Envoie une requête de découverte de nœuds aux voisins proches. (Uniquement pour les répéteurs)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Indique si le mode d\'économie d\'énergie est activé ou désactivé.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Active ou désactive le mode d\'économie d\'énergie (si pris en charge).';

  @override
  String get repeater_cliHelpErase =>
      '(Série uniquement) Formate le système de fichiers de l\'appareil. Efface tous les paramètres et les contacts.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Définit le cycle de transmission maximal autorisé en pourcentage (de 1 à 100). Ajuste automatiquement le facteur de temps d\'émission.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Remplace la clé privée d\'identification de l\'appareil. Un redémarrage est nécessaire pour appliquer. Génère une nouvelle clé publique.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Uniquement pour les SX126x) Active le gain RX amplifié pour une meilleure sensibilité à des courants plus élevés.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Définit la chaîne d\'informations de contact du propriétaire, qui figure dans les annonces. Utilisez \'|\' pour les sauts de ligne.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Définit le mode de hachage de chemin : combien d\'octets du hachage de chaque saut entrent dans le chemin des paquets flood envoyés par ce nœud. 0 = 1 octet, 1 = 2 octets, 2 = 3 octets.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Définit la sensibilité de la détection des boucles de routage : off, minimal, moderate ou strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Série uniquement) Permet de régler rapidement la fréquence seule. Redémarrage nécessaire. Il est préférable d\'utiliser \"set radio\" pour configurer tous les paramètres radio.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Uniquement pour le pont ESPNow) Définit le canal WiFi (de 1 à 14) utilisé par le pont.';

  @override
  String get repeater_cliHelpGetName => 'Affiche le nom du nœud configuré.';

  @override
  String get repeater_cliHelpGetRole =>
      'Indique le rôle du firmware (répéteur, room server, etc.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Affiche la clé publique du dispositif.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Série uniquement) Affiche la clé privée de l\'appareil. Traitez-la comme une information confidentielle.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Indique si le transfert de paquets (rôle de répéteur) est activé ou désactivé.';

  @override
  String get repeater_cliHelpGetTx =>
      'Indique la puissance TX actuelle en dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Affiche la fréquence radio configurée en MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Affiche tous les paramètres radio : fréquence, largeur de bande, facteur d\'étalement, taux de codage.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Uniquement pour les SX126x) Affiche l\'état du gain amplifié de la réception.';

  @override
  String get repeater_cliHelpGetAf =>
      'Indique le facteur de temps d\'antenne actuel.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Affiche le cycle de fonctionnement actuel autorisé en pourcentage.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Indique le seuil d\'interférence du canal en dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Indique l\'intervalle de réinitialisation de l\'AGC en secondes.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Indique si le mode \"double ACK\" est activé (1) ou désactivé (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Indique si l\'accès en lecture seule pour les invités est autorisé.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Indique l\'intervalle des annonces locales en minutes.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Indique l\'intervalle des annonces flood en heures.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Affiche le mot de passe invité configuré.';

  @override
  String get repeater_cliHelpGetLat => 'Affiche la latitude configurée.';

  @override
  String get repeater_cliHelpGetLon => 'Affiche la longitude configurée.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Affiche la valeur de base de rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Indique le facteur txdelay en mode flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Indique le facteur txdelay en mode direct.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Indique le nombre maximal de sauts en flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Affiche la chaîne d\'informations de contact du propriétaire.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Affiche le mode \"hash de chemin\" (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Affiche la sensibilité de la détection des boucles.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Série uniquement) Liste les entrées de contrôle d\'accès sur un répéteur.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Indique si le pont est activé.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Indique le délai du pont en millisecondes.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Indique si le pont transmet des paquets RX ou TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Uniquement pour le pont RS232) Affiche la vitesse de communication du pont.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Uniquement pour le pont ESPNow) Affiche le canal WiFi du pont.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Uniquement pour le pont ESPNow) Affiche la clé partagée du pont.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Uniquement pour le NRF52) Affiche la version du chargeur initial.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Affiche le multiplicateur de l\'ADC (mise à l\'échelle de la tension de la batterie).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Indique si le système dispose de fonctionnalités de gestion de l\'alimentation.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Indique la source d\'alimentation actuelle : externe ou batterie.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Indique les raisons les plus récentes de réinitialisation et d\'arrêt.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Affiche la tension de la batterie au démarrage, en millivolts (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Lit une valeur de configuration personnalisée pour un capteur à partir de sa clé.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Crée une configuration personnalisée pour un capteur.';

  @override
  String get repeater_cliHelpSensorList =>
      'Affiche toutes les configurations de capteurs personnalisées, avec une pagination à partir d\'un index de départ optionnel.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Affiche la portée régionale par défaut actuelle.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Définit la portée régionale par défaut. Utilisez \"<null>\" pour la réinitialiser.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Liste les régions qui autorisent le trafic flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Liste les régions qui interdisent le trafic flood.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Série uniquement) Affiche des statistiques au niveau des paquets.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Série uniquement) Affiche les statistiques de la radio.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Série uniquement) Affiche les statistiques du cœur du firmware.';

  @override
  String get telemetry_receivedData => 'Données de télémétrie reçues';

  @override
  String get telemetry_requestTimeout => 'Demande de télémétrie expirée.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Erreur lors du chargement de la télémétrie : $error';
  }

  @override
  String get telemetry_noData => 'Aucune donnée de télémétrie disponible.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Canal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batterie';

  @override
  String get telemetry_voltageLabel => 'Tension';

  @override
  String get telemetry_mcuTemperatureLabel => 'Température du MCU';

  @override
  String get telemetry_temperatureLabel => 'Température';

  @override
  String get telemetry_currentLabel => 'Courant';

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
  String get telemetry_digitalInputLabel => 'Entrée numérique';

  @override
  String get telemetry_digitalOutputLabel => 'Sortie numérique';

  @override
  String get telemetry_analogInputLabel => 'Entrée analogique';

  @override
  String get telemetry_analogOutputLabel => 'Sortie analogique';

  @override
  String get telemetry_genericLabel => 'Capteur générique';

  @override
  String get telemetry_luminosityLabel => 'Luminosité';

  @override
  String get telemetry_presenceLabel => 'Présence';

  @override
  String get telemetry_humidityLabel => 'Humidité';

  @override
  String get telemetry_accelerometerLabel => 'Accéléromètre';

  @override
  String get telemetry_pressureLabel => 'Pression';

  @override
  String get telemetry_altitudeLabel => 'Altitude';

  @override
  String get telemetry_frequencyLabel => 'Fréquence';

  @override
  String get telemetry_percentageLabel => 'Pourcentage';

  @override
  String get telemetry_concentrationLabel => 'Concentration';

  @override
  String get telemetry_powerLabel => 'Puissance';

  @override
  String get telemetry_calculatedPowerLabel => 'Puissance calculée (U × I)';

  @override
  String get telemetry_distanceLabel => 'Distance';

  @override
  String get telemetry_energyLabel => 'Énergie';

  @override
  String get telemetry_directionLabel => 'Direction';

  @override
  String get telemetry_timeLabel => 'Heure';

  @override
  String get telemetry_gyrometerLabel => 'Gyromètre';

  @override
  String get telemetry_colourLabel => 'Couleur';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Interrupteur';

  @override
  String get telemetry_polylineLabel => 'Polyligne';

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
  String get telemetry_autoFetchQuantity => 'Nombre de requêtes';

  @override
  String get telemetry_error => 'Impossible de récupérer les données';

  @override
  String get neighbors_receivedData => 'Données des voisins reçues';

  @override
  String get neighbors_requestTimedOut => 'La demande des voisins a expiré.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Erreur lors du chargement des voisins : $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Voisins du répéteur';

  @override
  String get neighbors_noData =>
      'Aucune donnée concernant les voisins disponible.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Clé publique inconnue $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Entendu : il y a $time';
  }

  @override
  String get channelPath_title => 'Chemin de paquet';

  @override
  String get channelPath_viewMap => 'Afficher la carte';

  @override
  String get channelPath_otherObservedPaths => 'Autres chemins observés';

  @override
  String get channelPath_repeaterHops => 'Sauts du répéteur';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Délai de traçage du chemin augmenté (10 s × sauts)';

  @override
  String get channelPath_noHopDetails =>
      'Les détails des sauts ne sont pas fournis pour ce paquet.';

  @override
  String get channelPath_messageDetails => 'Détails du message';

  @override
  String get channelPath_senderLabel => 'Expéditeur';

  @override
  String get channelPath_timeLabel => 'Heure de réception/création';

  @override
  String get channelPath_repeatsLabel => 'Répétitions';

  @override
  String channelPath_pathLabel(int index) {
    return 'Chemin $index';
  }

  @override
  String get channelPath_observedLabel => 'Observé';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Chemin observé $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Aucune donnée de localisation';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Inconnu';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Direct';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 sur $total sauts';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed sur $total sauts';
  }

  @override
  String get channelPath_mapTitle => 'Carte du chemin';

  @override
  String get channelPath_noRepeaterLocations =>
      'Aucune position de répéteur disponible pour ce chemin.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Chemin $index (Principal)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Chemin';

  @override
  String get channelPath_observedPathHeader => 'Chemin observé';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Aucun détail de saut disponible pour ce paquet.';

  @override
  String get channelPath_unknownRepeater => 'Répéteur Inconnu';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Attente de transmission radio, s';

  @override
  String get community_title => 'Communauté';

  @override
  String get community_create => 'Créer une Communauté';

  @override
  String get community_createDesc =>
      'Créer une nouvelle communauté et la partager via QR code.';

  @override
  String get community_join => 'Rejoindre';

  @override
  String get community_joinTitle => 'Rejoindre la communauté';

  @override
  String community_joinConfirmation(String name) {
    return 'Souhaitez-vous rejoindre la communauté \"$name\" ?';
  }

  @override
  String get community_scanQr => 'Scanner un QR code de communauté';

  @override
  String get community_scanInstructions =>
      'Pointez l\'appareil photo vers un QR code de communauté.';

  @override
  String get community_showQr => 'Afficher le QR Code';

  @override
  String get community_publicChannel => 'Canal public de communauté';

  @override
  String get community_hashtagChannel => 'Hashtag Communauté';

  @override
  String get community_name => 'Nom de la communauté';

  @override
  String get community_enterName => 'Entrez le nom de la communauté';

  @override
  String community_created(String name) {
    return 'Communauté \"$name\" créée';
  }

  @override
  String community_joined(String name) {
    return 'Rejoint la communauté \"$name\"';
  }

  @override
  String get community_qrTitle => 'Partager Communauté';

  @override
  String community_qrInstructions(String name) {
    return 'Scanner ce QR code pour rejoindre $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Les canaux hashtag de la communauté ne sont accessibles qu\'aux membres de la communauté';

  @override
  String get community_invalidQrCode => 'QR code de communauté non valide';

  @override
  String get community_alreadyMember => 'Déjà membre';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Vous êtes déjà membre de \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Ajouter un Canal Public de la Communauté';

  @override
  String get community_addPublicChannelHint =>
      'Ajouter automatiquement le canal public pour cette communauté';

  @override
  String get community_noCommunities =>
      'Aucune communauté rejointe pour le moment.';

  @override
  String get community_scanOrCreate =>
      'Scanner un QR code ou créer une communauté pour commencer';

  @override
  String get community_manageCommunities => 'Gérer les Communautés';

  @override
  String get community_delete => 'Quitter la communauté';

  @override
  String community_deleteConfirm(String name) {
    return 'Quitter \"$name\" ?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Cela supprimera également $count canal/canaux et leurs messages.';
  }

  @override
  String community_deleted(String name) {
    return 'Communauté \"$name\" quittée';
  }

  @override
  String get community_regenerateSecret => 'Régénérer le secret';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Régénérer la clé secrète pour \"$name\" ? Tous les membres devront scanner le nouveau QR code pour continuer à communiquer.';
  }

  @override
  String get community_regenerate => 'Régénérer';

  @override
  String community_secretRegenerated(String name) {
    return 'Secret régénéré pour \"$name\"';
  }

  @override
  String get community_updateSecret => 'Mettre à jour le secret';

  @override
  String community_secretUpdated(String name) {
    return 'Secret mis à jour pour \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scanner le nouveau QR code pour mettre à jour le secret de \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Ajouter un Hashtag Communauté';

  @override
  String get community_addHashtagChannelDesc =>
      'Ajouter un canal hashtag pour cette communauté';

  @override
  String get community_selectCommunity => 'Sélectionner Communauté';

  @override
  String get community_regularHashtag => 'Hashtag standard';

  @override
  String get community_regularHashtagDesc =>
      'Hashtag public (tout le monde peut rejoindre)';

  @override
  String get community_communityHashtag => 'Hashtag de la communauté';

  @override
  String get community_communityHashtagDesc =>
      'Exclusif aux membres de la communauté';

  @override
  String community_forCommunity(String name) {
    return 'Pour $name';
  }

  @override
  String get listFilter_tooltip => 'Filtrer et trier';

  @override
  String get listFilter_sortBy => 'Trier par';

  @override
  String get listFilter_latestMessages => 'Derniers messages';

  @override
  String get listFilter_heardRecently => 'Entendus récemment';

  @override
  String get listFilter_az => 'A à Z';

  @override
  String get listFilter_filters => 'Filtres';

  @override
  String get listFilter_all => 'Tout';

  @override
  String get listFilter_favorites => 'Favoris';

  @override
  String get listFilter_addToFavorites => 'Ajouter à mes favoris';

  @override
  String get listFilter_removeFromFavorites => 'Supprimer des favoris';

  @override
  String get listFilter_removeFromWardrive => 'Ignorer dans Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Prendre en compte dans Wardrive';

  @override
  String get listFilter_users => 'Utilisateurs';

  @override
  String get listFilter_repeaters => 'Répéteurs';

  @override
  String get listFilter_roomServers => 'Room servers';

  @override
  String get listFilter_unreadOnly => 'Messages non lus seulement';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Nouveau groupe';

  @override
  String get pathTrace_you => 'Vous';

  @override
  String get pathTrace_failed => 'Échec du traçage du chemin.';

  @override
  String get pathTrace_notAvailable => 'Le traçage du chemin est indisponible.';

  @override
  String get pathTrace_refreshTooltip => 'Actualiser le traçage du chemin';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Saut confirmé, écho non entendu directement';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Un ou plusieurs des sauts manquent d\'une localisation !';

  @override
  String get pathTrace_clearTooltip => 'Effacer le chemin';

  @override
  String get losSelectStartEnd =>
      'Sélectionnez les nœuds de début et de fin pour LOS.';

  @override
  String losRunFailed(String error) {
    return 'Échec de la vérification de la ligne de vue : $error';
  }

  @override
  String get losClearAllPoints => 'Effacer tous les points';

  @override
  String get losRunToViewElevationProfile =>
      'Exécutez LOS pour afficher le profil d\'altitude';

  @override
  String get losMenuTitle => 'Menu LOS';

  @override
  String get losMenuSubtitle =>
      'Appuyez sur les nœuds ou appuyez longuement sur la carte pour des points personnalisés';

  @override
  String get losShowDisplayNodes => 'Afficher les nœuds d\'affichage';

  @override
  String get losCustomPoints => 'Points personnalisés';

  @override
  String losCustomPointLabel(int index) {
    return 'Personnalisé $index';
  }

  @override
  String get losPointA => 'Point A';

  @override
  String get losPointB => 'Point B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenne A : $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenne B : $value $unit';
  }

  @override
  String get losRun => 'Exécuter la LOS';

  @override
  String get losNoElevationData => 'Aucune donnée d\'altitude';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, LOS clair, dégagement minimal $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, bloqué par $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS : vérification...';

  @override
  String get losStatusNoData => 'LOS : aucune donnée';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS : $clear/$total clair, $blocked bloqué, $unknown inconnu';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Données d\'altitude indisponibles pour un ou plusieurs échantillons.';

  @override
  String get losErrorInvalidInput =>
      'Données de points/d\'altitude non valides pour le calcul de la LOS.';

  @override
  String get losRenameCustomPoint => 'Renommer le point personnalisé';

  @override
  String get losPointName => 'Nom du point';

  @override
  String get losShowPanelTooltip => 'Afficher le panneau LOS';

  @override
  String get losHidePanelTooltip => 'Masquer le panneau LOS';

  @override
  String get losElevationAttribution =>
      'Données d’altitude : Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Horizon radio';

  @override
  String get losLegendLosBeam => 'Ligne de visée';

  @override
  String get losLegendTerrain => 'Terrain';

  @override
  String get losBlockedSpotsTitle => 'Points bloqués';

  @override
  String get losBlockedSpotsHint =>
      'Sélectionnez un emplacement bloqué pour le mettre en évidence sur la carte.';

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
  String get losSelectedObstructionTitle => 'Obstruction sélectionnée';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Bloqué par $obstruction $heightUnit, à $distanceFromA de A et à $distanceFromB de B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Fréquence';

  @override
  String get losFrequencyInfoTooltip => 'Voir les détails du calcul';

  @override
  String get losFrequencyDialogTitle => 'Calcul de l’horizon radio';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'À partir de k=$baselineK à $baselineFreq MHz, le calcul ajuste le facteur k à $kFactor pour la bande actuelle de $frequencyMHz MHz, ce qui définit la limite incurvée de l\'horizon radio.';
  }

  @override
  String get contacts_pathTrace => 'Traçage de chemin';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Tracer le chemin vers le répéteur';

  @override
  String get contacts_repeaterPing => 'Pinguer le répéteur';

  @override
  String get contacts_roomPathTrace => 'Traçage du chemin vers le room server';

  @override
  String get contacts_roomPing => 'Pinguer le room server';

  @override
  String get contacts_chatTraceRoute => 'Tracer le chemin';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Tracer l\'itinéraire vers $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Le presse-papiers est vide.';

  @override
  String get contacts_invalidAdvertFormat => 'Données de contact non valides';

  @override
  String get contacts_contactImported => 'Le contact a été importé.';

  @override
  String get contacts_contactImportFailed =>
      'Échec de l\'importation du contact.';

  @override
  String get discoveredContacts_export => 'Exporter les contacts découverts';

  @override
  String get discoveredContacts_import => 'Importer les contacts découverts';

  @override
  String discoveredContacts_exported(String path) {
    return 'Contacts découverts exportés vers $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Impossible d\'exporter les contacts découverts: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count contacts découverts importés.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Aucun contact trouvé dans le fichier d\'importation.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return '$imported contacts découverts importés. $skipped déjà connus et $invalid entrées illisibles ignorés.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Le fichier n\'est pas un export de contacts découverts.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Le fichier d\'importation est trop volumineux (maximum $maxMb Mo).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Impossible d\'importer les contacts découverts: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Annonce Zero Hop';

  @override
  String get contacts_floodAdvert => 'Annonce flood';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Copier son propre lien « meshcore:// »';

  @override
  String get contacts_addContactFromClipboard =>
      'Ajouter un contact par lien « meshcore:// » depuis le presse-papiers';

  @override
  String get contacts_scanQrCode => 'Scanner un QR code';

  @override
  String get contacts_scanQrInstructions =>
      'Pointez l\'appareil photo sur le QR code d\'un contact MeshCore';

  @override
  String get contacts_qrFromGallery => 'Scanner un QR depuis la galerie';

  @override
  String get contacts_noQrCodeFound =>
      'Aucun QR code trouvé dans l\'image sélectionnée.';

  @override
  String get contacts_qrGalleryFailed => 'Impossible d\'ouvrir la galerie.';

  @override
  String get contacts_ShareContact =>
      'Copier le contact dans le presse-papiers';

  @override
  String get contacts_ShareContactZeroHop => 'Partager un contact par annonce';

  @override
  String get contacts_zeroHopContactAdvertSent => 'Contact envoyé par annonce.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Échec de l\'envoi du contact.';

  @override
  String get contacts_contactAdvertCopied =>
      'Annonce copiée dans le presse-papiers.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'La copie de l\'annonce vers le presse-papiers a échoué.';

  @override
  String get notification_activityTitle => 'Activité MeshCore';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messages',
      one: 'message',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'messages de canal',
      one: 'message de canal',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nouveaux nœuds',
      one: 'nouveau nœud',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nouveau $contactType découvert';
  }

  @override
  String get notification_receivedNewMessage => 'Nouveau message reçu';

  @override
  String get notification_sharedLocation => 'Position partagée';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Position partagée : $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'A réagi avec $emoji';
  }

  @override
  String get notification_sentGif => 'A envoyé un GIF';

  @override
  String get notification_sentImage => 'A envoyé une image';

  @override
  String get notification_actionReply => 'Répondre';

  @override
  String get notification_actionMarkRead => 'Marquer comme lu';

  @override
  String get notification_actionMuteChannel => 'Désactiver le son du canal';

  @override
  String get notification_replyHint => 'Message';

  @override
  String get notification_you => 'Vous';

  @override
  String get notification_replyFailedTitle => 'Réponse non envoyée';

  @override
  String get notification_replyNotConnected =>
      'Non connecté à une radio. Reconnectez-vous dans MeshCore Open et renvoyez votre réponse.';

  @override
  String get notification_replyTooLong =>
      'Votre réponse est trop longue pour être envoyée depuis une notification. Envoyez-la depuis MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Cette conversation n\'est plus disponible sur la radio connectée.';

  @override
  String get notification_replySendFailed =>
      'Votre réponse n\'a peut-être pas été envoyée. Vérifiez dans MeshCore Open et réessayez.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open n\'est pas actif. Ouvrez l\'application et renvoyez votre réponse.';

  @override
  String get settings_gpxExportRepeaters =>
      'Exporter les répéteurs / room servers au format GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exporte les répéteurs / roomserver avec une localisation vers un fichier GPX.';

  @override
  String get settings_gpxExportContacts =>
      'Exporter les compagnons au format GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Exporte les compagnons avec un emplacement vers un fichier GPX.';

  @override
  String get settings_gpxExportAll =>
      'Exporter tous les contacts au format GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Exporte tous les contacts avec une localisation vers un fichier GPX.';

  @override
  String get settings_gpxExportSuccess => 'Fichier GPX exporté avec succès.';

  @override
  String get settings_gpxExportNoContacts => 'Aucun contact à exporter.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Non pris en charge sur votre appareil/Système d\'exploitation';

  @override
  String get settings_gpxExportError =>
      'Une erreur s\'est produite lors de l\'exportation.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Emplacements des répéteurs et room servers';

  @override
  String get settings_gpxExportChat => 'Emplacements des compagnons';

  @override
  String get settings_gpxExportAllContacts =>
      'Tous les emplacements des contacts';

  @override
  String get settings_gpxExportShareText =>
      'Données de carte exportées à partir de meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'Export des données de carte GPX de meshcore-open';

  @override
  String get snrIndicator_nearByRepeaters => 'Répéteurs à proximité';

  @override
  String get snrIndicator_lastSeen => 'Vu pour la dernière fois';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Les répéteurs entendus directement par votre radio, du plus récent au plus ancien.';

  @override
  String get snrIndicator_unknownRepeater => 'Répéteur inconnu';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Ce répéteur ne figure pas encore dans vos contacts. Son nom, sa position et ses options apparaîtront lorsque votre radio recevra son annonce.';

  @override
  String get contactsSettings_title => 'Paramètres des contacts';

  @override
  String get contactsSettings_autoAddTitle => 'Découverte automatique';

  @override
  String get contactsSettings_otherTitle =>
      'Autres paramètres liés aux contacts';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Ajouter automatiquement les utilisateurs';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Autoriser le compagnon à ajouter automatiquement les utilisateurs découverts';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Ajouter automatiquement les répéteurs';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Autoriser le compagnon à ajouter automatiquement les répéteurs découverts';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Ajouter automatiquement les room servers';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Autoriser le compagnon à ajouter automatiquement les room servers découverts';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Ajouter automatiquement les capteurs';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Autoriser le compagnon à ajouter automatiquement les capteurs découverts.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Écraser le plus ancien';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Lorsque la liste de contacts est pleine, le contact le plus ancien non favori sera remplacé.';

  @override
  String get discoveredContacts_Title => 'Ajouter des contacts découverts';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Évincer les contacts découverts';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Lorsque cette option est activée, l\'application supprime les contacts découverts les plus anciens dès que la liste de découverte atteint sa limite de $limit entrées.';
  }

  @override
  String get discoveredContacts_noMatching => 'Aucun contact correspondant';

  @override
  String get discoveredContacts_searchHint =>
      'Rechercher des contacts découverts';

  @override
  String get discoveredContacts_contactAdded => 'Contact ajouté';

  @override
  String get discoveredContacts_addContact => 'Ajouter un contact';

  @override
  String get discoveredContacts_copyContact =>
      'Copier le contact dans le presse-papiers';

  @override
  String get discoveredContacts_deleteContact =>
      'Supprimer le contact découvert';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Supprimer tous les contacts découverts';

  @override
  String get discoveredContacts_discoverDevices => 'Découvrir les appareils';

  @override
  String get discoveredContacts_requestName => 'Demander le nom';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Impossible de demander le nom du répéteur';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Échec de la découverte des appareils : $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Êtes-vous sûr de vouloir supprimer tous les contacts découverts ?';

  @override
  String get discoveredContacts_scan => 'Rechercher les nœuds proches';

  @override
  String get discoveredContacts_scanTitle => 'Nœuds proches';

  @override
  String get discoveredContacts_scanExplanation =>
      'Demande aux nœuds à portée radio directe de s\'identifier. Les répéteurs et les capteurs répondent. Les serveurs de salon et les compagnons généralement pas.';

  @override
  String get discoveredContacts_scanning => 'Recherche…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nœuds trouvés',
      one: '1 nœud trouvé',
      zero: 'Aucun nœud trouvé',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Aucun nœud n\'a répondu. Les répéteurs limitent la fréquence de leurs réponses, réessayez dans une minute.';

  @override
  String get discoveredContacts_scanAgain => 'Rechercher à nouveau';

  @override
  String get discoveredContacts_scanFailed =>
      'Impossible d\'envoyer la demande de recherche.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signal $snr dB · ils nous ont reçus à $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Déjà dans les contacts';

  @override
  String get discoveredContacts_scanNameLater =>
      'Le nom apparaîtra après sa prochaine annonce';

  @override
  String get chat_sendCooldown =>
      'Veuillez patienter un instant avant de réessayer.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Accéder au message le plus ancien non lu';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Lors de l\'ouverture d\'une conversation contenant des messages non lus, défiler jusqu\'au premier message non lu plutôt que jusqu\'au dernier.';

  @override
  String get appSettings_languageHu => 'Hongrois';

  @override
  String get appSettings_languageJa => 'Japonais';

  @override
  String get appSettings_languageKo => 'Coréen';

  @override
  String get radioStats_tooltip =>
      'Statistiques des radios et des réseaux sans fil';

  @override
  String get radioStats_screenTitle => 'Statistiques de radio';

  @override
  String get radioStats_sectionSignal => 'Signal';

  @override
  String get radioStats_sectionAirtime => 'Temps d\'antenne';

  @override
  String get radioStats_notConnected =>
      'Connectez-vous à un appareil pour visualiser les statistiques de la radio.';

  @override
  String get radioStats_firmwareTooOld =>
      'Les statistiques radio nécessitent un firmware compagnon v8 ou une version ultérieure.';

  @override
  String get radioStats_waiting => 'En attente des données…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Niveau de bruit : $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Dernier RSSI : $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Dernier SNR : $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Temps d\'antenne TX (total) : $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Temps d\'antenne RX (total) : $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Niveau de bruit (dBm) sur les échantillons récents.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Niveau de bruit : $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting =>
      'Récupération des statistiques de la radio…';

  @override
  String get radioStats_settingsTile => 'Statistiques de radio';

  @override
  String get radioStats_settingsSubtitle =>
      'Niveau de bruit, RSSI, rapport signal/bruit (SNR) et temps d\'antenne';

  @override
  String get translation_title => 'Traduction';

  @override
  String get translation_enableTitle => 'Activer la traduction';

  @override
  String get translation_enableSubtitle =>
      'Traduire les messages entrants et permettre la traduction avant l\'envoi.';

  @override
  String get translation_composerTitle => 'Traduire avant d\'envoyer';

  @override
  String get translation_composerSubtitle =>
      'Contrôle l\'état par défaut de l\'icône de traduction de la zone de saisie.';

  @override
  String get translation_autoIncomingTitle =>
      'Traduire automatiquement les messages';

  @override
  String get translation_autoIncomingSubtitle =>
      'Traduit automatiquement les messages pour les notifications et pour les discussions ou les canaux.';

  @override
  String get translation_translateMessage => 'Traduire le message';

  @override
  String get translation_targetLanguage => 'Langue cible';

  @override
  String get translation_useAppLanguage =>
      'Utiliser la langue de l\'application';

  @override
  String get translation_downloadedModelLabel => 'Modèle téléchargé';

  @override
  String get translation_presetModelLabel => 'Modèle Hugging Face préconfiguré';

  @override
  String get translation_manualUrlLabel => 'URL du modèle (saisie manuelle)';

  @override
  String get translation_downloadModel => 'Télécharger le modèle';

  @override
  String get translation_downloading => 'Téléchargement...';

  @override
  String get translation_working => 'Traitement en cours...';

  @override
  String get translation_stop => 'Arrêtez';

  @override
  String get translation_mergingChunks =>
      'Fusion des fragments téléchargés dans le fichier final...';

  @override
  String get translation_downloadedModels => 'Modèles téléchargés';

  @override
  String get translation_deleteModel => 'Supprimer le modèle';

  @override
  String get translation_modelDownloaded => 'Modèle de traduction téléchargé.';

  @override
  String get translation_downloadStopped =>
      'Le téléchargement a été interrompu.';

  @override
  String translation_downloadFailed(String error) {
    return 'Échec du téléchargement : $error';
  }

  @override
  String get translation_enterUrlFirst => 'Entrez d\'abord l\'URL du modèle.';

  @override
  String get scanner_linuxPairingShowPin => 'Afficher le code PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Masquer le code PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'Code PIN d\'appairage Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Entrez le code PIN pour $deviceName (laissez vide s\'il n\'y en a pas).';
  }

  @override
  String get translation_messageTranslation => 'Traduction du message';

  @override
  String get translation_translateBeforeSending => 'Traduire avant d\'envoyer';

  @override
  String get translation_composerEnabledHint =>
      'Les messages seront traduits avant d\'être envoyés.';

  @override
  String get translation_composerDisabledHint =>
      'Envoyez des messages dans la langue originale, telle que vous l\'avez tapée.';

  @override
  String translation_translateTo(String language) {
    return 'Traduire en $language';
  }

  @override
  String get translation_translationOptions => 'Options de traduction';

  @override
  String get translation_systemLanguage => 'Langue du système';

  @override
  String get background_serviceTitle => 'MeshCore en cours d\'exécution';

  @override
  String get background_serviceText => 'Maintien de la connexion au nœud';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Supprimé $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Échec de la mise à jour du canal : $error';
  }

  @override
  String get channels_mcmpCompression => 'Compression MCMP';

  @override
  String get channels_mcmpCompressionDescription =>
      'Utilisation du modèle mesh-compressor';

  @override
  String get channels_copyPath => 'Copier le chemin du message';

  @override
  String get channels_copyPathExtended =>
      'Copier le chemin du message (étendu)';

  @override
  String get channels_copiedPath => 'Chemin du message copié';

  @override
  String get channels_copyPathFailed =>
      'Impossible de copier le chemin du message';

  @override
  String get settings_copyMsgPathTitle =>
      'Configurer la copie du chemin du message';

  @override
  String get settings_copyMsgPathDscr =>
      'Modifier le modèle de composition des informations sur le chemin d\'un message de canal';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Modification du modèle';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Utilisez les modèles de substitution :\n%hopInd% - ordre du saut\n%hopKey% - clé du saut\n%hopName% - nom du saut\n%collisionMarker% - marque de collision de répéteurs\n%div% - séparateur (omis pour le dernier saut)\n%hops% - nombre de sauts\n\\n - retour à la ligne';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Message final';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Modèles disponibles :\n%senderName% - nom de l\'expéditeur\n%path% - chemin composé\n%hops% - nombre de sauts\n\\n - retour à la ligne';

  @override
  String get settings_channelsSendAsBinary =>
      'Envoyer les formats étendus en binaire (canaux)';

  @override
  String get settings_dmSendAsBinary =>
      'Envoyer les formats étendus en binaire (messages privés)';

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Répéteur';

  @override
  String get contact_typeRoom => 'Salon';

  @override
  String get contact_typeSensor => 'Capteur';

  @override
  String get contact_typeUnknown => 'Inconnu';

  @override
  String get map_zoomIn => 'Zoom avant';

  @override
  String get map_zoomOut => 'Zoom arrière';

  @override
  String get map_centerMap => 'Centrer la carte';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth nécessite un navigateur Chromium.';

  @override
  String channels_communityShortId(String id) {
    return 'ID : $id…';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS confirmé';

  @override
  String get pathTrace_legendInferred => 'Position déduite';

  @override
  String get pathMap_viewSingle => 'Simple';

  @override
  String get pathMap_viewCombined => 'Combiné';

  @override
  String get pathMap_play => 'Lecture';

  @override
  String get pathMap_pause => 'Pause';

  @override
  String get pathMap_replay => 'Rejouer';

  @override
  String get pathMap_stepBack => 'Saut précédent';

  @override
  String get pathMap_stepForward => 'Saut suivant';

  @override
  String get pathMap_animationOn => 'Afficher l\'animation des paquets';

  @override
  String get pathMap_animationOff => 'Masquer l\'animation des paquets';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Saut $current sur $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Chemins observés : $count';
  }

  @override
  String get pathMap_primary => 'Principal';

  @override
  String pathMap_alternate(int index) {
    return 'Alternative $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sauts',
      one: '$count saut',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Segment partagé';

  @override
  String get pathMap_legendEstimated => 'Segment estimé';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Utilisé par $count chemins';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count sauts n\'ont pas de localisation — le chemin indiqué est partiel',
      one:
          '$count saut n\'a pas de localisation — le chemin indiqué est partiel',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Afficher tout';

  @override
  String get pathMap_hidePath => 'Masquer le chemin';

  @override
  String get pathMap_showPath => 'Afficher le chemin';

  @override
  String get pathMap_collapsePanel => 'Réduire le panneau';

  @override
  String get pathMap_expandPanel => 'Développer le panneau';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Aucune localisation';

  @override
  String get pathMap_followPacket => 'Verrouiller la vue sur le paquet';

  @override
  String get pathMap_unfollowPacket => 'Déverrouiller la vue du paquet';

  @override
  String get chat_canvas => 'Toile MCOimg';

  @override
  String get chat_canvasV4Title => 'Toile vectorielle MCOimg v4';

  @override
  String get chat_canvasV4SetupTitle => 'Nouvelle toile vectorielle';

  @override
  String get chat_canvasV4Grid => 'Grille de coordonnées';

  @override
  String get chat_canvasV4GridDescription =>
      'Une grille plus petite réduit la charge utile ; une grille plus grande améliore la précision du placement des figures.';

  @override
  String get chat_canvasV4Background => 'Arrière-plan';

  @override
  String get chat_canvasV4Transparent => 'Transparent';

  @override
  String get chat_canvasV4Fill => 'Remplissage';

  @override
  String get chat_canvasV4Stroke => 'Contour';

  @override
  String get chat_canvasV4StrokeWidth => 'Épaisseur du contour';

  @override
  String get chat_canvasV4Closed => 'Fermer la figure';

  @override
  String get chat_canvasV4HideFigure => 'Masquer la figure';

  @override
  String get chat_canvasV4ShowFigure => 'Afficher la figure';

  @override
  String get chat_canvasV4MoveUp => 'Monter';

  @override
  String get chat_canvasV4MoveDown => 'Descendre';

  @override
  String get chat_canvasV4Objects => 'Figures';

  @override
  String get chat_canvasV4NoObjects =>
      'Il n\'y a encore aucune figure sur la toile';

  @override
  String get chat_canvasV4Calculate => 'Calculer l\'image finale';

  @override
  String get chat_canvasV4Redo => 'Rétablir';

  @override
  String get chat_canvasV4CanvasSettings => 'Paramètres de la toile';

  @override
  String get chat_canvasV4InvalidSize => 'De 1 à 256';

  @override
  String get chat_canvasV4LoadReference => 'Charger une image de référence';

  @override
  String get chat_canvasV4HideReference => 'Masquer l\'image de référence';

  @override
  String get chat_canvasV4ShowReference => 'Afficher l\'image de référence';

  @override
  String get chat_canvasV4RemoveReference => 'Supprimer l\'image de référence';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'L\'image de référence n\'est pas incluse dans la charge utile';

  @override
  String get chat_canvasV4PaletteFull => 'Le document utilise déjà 64 couleurs';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Charge utile : $bytes octets';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'La charge utile dépasse la taille disponible de $bytes octets';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Appliquer le style';

  @override
  String get chat_canvasV4WaveHint =>
      'Indiquez le début, la fin et la profondeur de la vague';

  @override
  String get chat_canvasV4ToolSelect => 'Sélectionner et déplacer';

  @override
  String get chat_canvasV4ToolDot => 'Point';

  @override
  String get chat_canvasV4ToolPencil => 'Crayon';

  @override
  String get chat_canvasV4ToolLine => 'Ligne';

  @override
  String get chat_canvasV4ToolPolyline => 'Polyligne';

  @override
  String get chat_canvasV4PolylineHint =>
      'Placez les sommets du contour. Touchez le premier sommet ou choisissez comment terminer.';

  @override
  String get chat_canvasV4FinishOpen => 'Terminer ouverte';

  @override
  String get chat_canvasV4FinishClosed => 'Fermer';

  @override
  String get chat_canvasV4ToolRect => 'Rectangle';

  @override
  String get chat_canvasV4ToolEllipse => 'Ellipse';

  @override
  String get chat_canvasV4ToolCircle => 'Cercle';

  @override
  String get chat_canvasV4ToolWave => 'Vague';

  @override
  String get chat_canvasCrop => 'Rogner/agrandir';

  @override
  String get chat_canvasResize => 'Compresser/étirer';

  @override
  String get chat_canvasUnlockSize => 'Déverrouiller la taille de la toile';

  @override
  String get chat_canvasFormatVer => 'Version du codec';

  @override
  String get chat_canvasPalette => 'Palette';

  @override
  String get chat_canvasPaletteShow => 'Afficher la palette';

  @override
  String get chat_canvasPaletteMode => 'Profil de palette';

  @override
  String get chat_canvasPaletteDynamic => 'Dynamique';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Jeu de base pour la palette dynamique';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Couleurs réellement utilisées';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Attention ! Utilisez la palette dynamique à bon escient ! Elle est avant tout destinée aux images avec des dégradés, afin de construire une palette plus petite et d\'utiliser des couleurs qui n\'appartiennent pas à une même palette de base. Pour information : une palette de base plus petite réduit le coût d\'encodage des informations sur les teintes utilisées, et un nombre total de couleurs plus faible réduit le coût de chaque pixel de la toile.';

  @override
  String get chat_canvasPaletteAlpha => 'Couleur de transparence';

  @override
  String get chat_canvasChangeSize => 'Modifier la taille de la toile';

  @override
  String get chat_canvasTrim => 'Rogner les zones vides';

  @override
  String get chat_canvasWidth => 'Largeur';

  @override
  String get chat_canvasHeight => 'Hauteur';

  @override
  String get chat_canvasGridShow => 'Afficher la grille';

  @override
  String get chat_canvasRulerShow => 'Afficher la règle';

  @override
  String get chat_canvasGridColor => 'Couleur de la grille';

  @override
  String get chat_canvasSave => 'Enregistrer dans un fichier';

  @override
  String get chat_canvasLoad => 'Charger depuis un fichier';

  @override
  String get chat_formatBold => 'Gras';

  @override
  String get chat_formatItalic => 'Italique';

  @override
  String get chat_formatUnderline => 'Souligné';

  @override
  String get chat_formatStrikethrough => 'Barré';

  @override
  String get chat_formatMono => 'Monospace';

  @override
  String get chat_formatColor => 'Couleur du texte';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Échec de l\'envoi : la charge utile est dépassée de $count octets. Réduisez le nombre de détails ou la taille de la toile.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Charge utile actuelle : $payload';
  }

  @override
  String get chat_canvasActive => 'Afficher la toile';

  @override
  String get chat_canvasShowLockBtn =>
      'Afficher le bouton de verrouillage de la toile';

  @override
  String get chat_canvasSendToEdit => 'Envoyer vers la toile';

  @override
  String get chat_canvasSendToGallery => 'Enregistrer dans la galerie';

  @override
  String get chat_canvasGalleryShowPNG => 'Afficher l\'original (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Afficher en Bin';

  @override
  String get chat_canvasGalleryRemove => 'Supprimer';

  @override
  String get chat_canvasGalleryRemoveConfirm =>
      'Supprimer l\'image de la galerie ?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'Version MCOimg : $received, le codec actuel prend en charge jusqu\'à $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Enregistrer dans un fichier binaire';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Échec de l\'envoi : la charge utile est dépassée de $count octets. Modifiez l\'image et réessayez.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Niveau de compression';

  @override
  String get chat_canvasCompressionLevelNormal => 'Normal';

  @override
  String get chat_canvasCompressionLevelHigh => 'Élevé';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Extrême';

  @override
  String get chat_showHops => 'Afficher les sauts';

  @override
  String get settings_modSettings => 'Paramètres de la modification';

  @override
  String get settings_modSettingsSubtitle =>
      'Cette section regroupe les options absentes du meshcore_open original';

  @override
  String get settings_modSettingsGeneral => 'Général';

  @override
  String get settings_modSettingsVisual => 'Apparence';

  @override
  String get settings_modSettingsMessaging => 'Messagerie';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Version';

  @override
  String get settings_mcmp_useSign => 'Vérification de la signature';

  @override
  String get settings_mcmp_signed => 'Avec vérification de la signature';

  @override
  String get settings_mcmp_noSign => 'Sans vérification de la signature';

  @override
  String get settings_mcmp_senderNameCollision =>
      'Le nom de l\'expéditeur n\'est pas unique !';

  @override
  String get chat_mcmpSignatureValid => 'La signature est valide';

  @override
  String get chat_mcmpSignatureInvalid => 'Signature non valide !';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'La signature ne peut pas être vérifiée — l\'expéditeur n\'est pas dans les contacts';

  @override
  String get chat_mcmpSignatureTransport =>
      'Authentifié par le chiffrement du transport';

  @override
  String get chat_mcmpManualRecheckSign => 'Revérifier la signature';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Vérification de la signature';

  @override
  String get chat_mcmpSigningFailed => 'Impossible de signer le message';

  @override
  String get chat_mcmpAnswerTo => 'Réponse MCMPv3 à';

  @override
  String get chat_mcmpSignedTimestamp => 'Horodatage MCMP';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'L\'horodatage MCMP diffère de celui du paquet de $time secondes';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'L\'horodatage MCMP signé diffère nettement de l\'heure de réception, de $time secondes';
  }

  @override
  String get chat_timestampPacket => 'Horodatage du paquet';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg : afficher le badge de version du format';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg : afficher le badge de l\'algorithme d\'encodage';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg : afficher le poids de l\'image (octets)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg : afficher la résolution';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Afficher les originaux des images au lieu des versions LoRa';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Mettre à l\'échelle les originaux dans les discussions';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Limite de taille des remplacements lottie';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Mettre à l\'échelle en Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Augmenter la netteté des originaux dans les discussions';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Attention ! Désactive l\'animation des GIF !';

  @override
  String get settings_modSettingsHideChInd => 'Masquer l\'index du canal';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Afficher le nom de l’expéditeur dans l’aperçu du canal';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Masquer les statistiques radio dans l\'en-tête';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'Indicateur SNR : réagir à toutes les réponses des répéteurs, pas seulement aux annonces';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Afficher les citations des messages entrants comme des mentions';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Style simplifié des mentions dans les messages';

  @override
  String get settings_modSettingsSharedMsgHistory =>
      'Historique des messages partagé';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Fusion de l\'historique des messages reçu de différents appareils ; l\'historique final est stocké uniquement dans l\'application';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Désactivé';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels =>
      'Canaux uniquement';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts =>
      'Contacts uniquement';

  @override
  String get settings_modSettingsSharedMsgHistoryAll =>
      'Toutes les discussions';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Afficher le taux de compression';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Prendre également en compte le nom du nœud';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Masquer le panneau de zoom sur la carte';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Afficher la région du message';

  @override
  String channels_messageRegion(String region) {
    return 'Région : $region';
  }

  @override
  String get channels_messageRegionUnknown => 'inconnue';

  @override
  String get channels_messageRegionNotMatchesWithKnown =>
      'aucune correspondance';

  @override
  String get channels_messageRegionEmpty => 'non définie';

  @override
  String get settings_defaultRegionScope => 'Région du nœud par défaut';

  @override
  String get settings_defaultRegionScopeChanged => 'Région par défaut modifiée';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'Impossible de modifier la région';

  @override
  String get settings_defaultRegionScopeEmpty => 'Non définie';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Attendez la fin de la synchronisation';

  @override
  String get common_reset => 'Réinitialiser';

  @override
  String get connection_autoconnect => 'Connexion automatique';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'Aucune retransmission entendue depuis $time s.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Marquer les messages comme non envoyés si aucune retransmission n\'est entendue dans ce délai (en secondes) :';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Attention ! En raison d\'un mécanisme du firmware du nœud, les messages de canal de plus de ~133 octets ne peuvent physiquement pas recevoir de confirmations et seront toujours marqués comme échoués ! Utilisez cette option conjointement avec la limite de charge utile dans les paramètres de l\'application !';

  @override
  String get settings_selfTelemetryShow => 'Consulter les capteurs';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Trier les canaux par messages non lus';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'Maintenir la connexion TCP en arrière-plan';

  @override
  String get settings_modSettingsDPIchange => 'Réglage du DPI';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Appliquer aux icônes';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Noms d\'expéditeur monochromes';

  @override
  String get chat_MCOimgOpenGallery => 'Ouvrir la galerie MCOimg';

  @override
  String get chat_additionalActions => 'Menu d\'actions';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Général';

  @override
  String get mcogallery_addPack => 'Ajouter un paquet';

  @override
  String get mcogallery_removePack => 'Supprimer le paquet';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Confirmez la suppression du paquet « $name »';
  }

  @override
  String get mcogallery_addGroup => 'Ajouter un groupe';

  @override
  String get mcogallery_removeGroup => 'Supprimer le groupe';

  @override
  String get mcogallery_showLora => 'Afficher la variante LoRa';

  @override
  String get mcogallery_showPacked => 'Afficher la variante améliorée';

  @override
  String get chat_sendSelfContact => 'Envoyer mon contact';

  @override
  String get chat_sendContact => 'Partager le contact';

  @override
  String get chat_addContact => 'Ajouter le contact';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact =>
      'Le contact existe déjà, le remplacer ?';

  @override
  String get contacts_addContactByPubkey => 'Ajouter un contact par clé';

  @override
  String get contacts_addContactByPubkey_contactType => 'Type de contact';

  @override
  String get chat_contactIsYou => 'C\'est votre propre contact';

  @override
  String chat_contactType(String contacttype) {
    return 'Type de contact : $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Nœud';

  @override
  String get chat_contactTypeRepeater => 'Répéteur';

  @override
  String get chat_contactTypeRoom => 'Serveur de salon';

  @override
  String get chat_contactTypeSensor => 'Capteur';

  @override
  String get chat_myLocation => 'Envoyer ma position';

  @override
  String get chat_locationFromMap => 'Envoyer des coordonnées depuis la carte';

  @override
  String get settings_modSettingsRoomServer => 'Serveurs de salon et contacts';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Afficher les serveurs avec un historique sur le même écran que les canaux';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Afficher les contacts avec un historique sur le même écran que les canaux';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Conserver l\'ancien fonctionnement du glisser-déposer : changer l\'ordre des canaux modifie leur ordre sur le nœud, et il est impossible de trier les contacts ou les serveurs';

  @override
  String get settings_modSettingsMapAndLocation => 'Carte et localisation';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Toujours demander la localisation à l\'ouverture de la carte';

  @override
  String get settings_modSettingsExactQuote =>
      'Utiliser les citations précises pour les messages normaux';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Limite d\'octets pour construire la citation';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'La limite par défaut est 30. En plus de la limite, 5 octets sont ajoutés pour mettre en forme la citation à l\'intention des clients qui ne prennent pas en charge cette fonction';

  @override
  String get settings_appSettingsCustomChemistry => 'Personnalisée';

  @override
  String get map_clearDiscoveredContactsCache =>
      'Vider le cache local des nœuds';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Voulez-vous vraiment vider le cache des contacts découverts ? Cela n\'affectera pas les contacts du nœud lui-même.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Activité des répéteurs';

  @override
  String get app_connectionLostReconnect =>
      'Connexion au nœud perdue, reconnexion en cours...';

  @override
  String get app_connectionLostReconnected => 'Connexion au nœud rétablie';

  @override
  String get app_connectionLostBreaked => 'Connexion au nœud interrompue';

  @override
  String get contacts_batchOperations => 'Opérations en lot';

  @override
  String get contacts_batchOperations_notSelected =>
      'Vous n\'avez sélectionné aucun contact à traiter !';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Supprimer les contacts sélectionnés de la mémoire du nœud ?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'Les contacts sélectionnés ont été supprimés';

  @override
  String get contacts_batchOperations_removeFail =>
      'Impossible de supprimer les contacts : vérifiez à nouveau la liste';

  @override
  String get contacts_batchOperations_commonSuccess => 'L\'opération a réussi';

  @override
  String get contacts_batchOperations_commonFail =>
      'Impossible de terminer l\'opération';

  @override
  String get contacts_batchOperations_selectFiltered =>
      'Sélectionner les éléments filtrés';

  @override
  String get chat_searchMessages => 'Recherche de messages';

  @override
  String get chat_searchMessages_placeholder =>
      'À partir de 3 caractères, insensible à la casse';

  @override
  String get chat_searchMessages_results => 'Résultats de la recherche';

  @override
  String chat_searchMessages_results_found(int count) {
    return '$count messages trouvés';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Canal $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Salon $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Conversation avec $name';
  }

  @override
  String get app_offline => 'Hors ligne';

  @override
  String get app_offline_unableToMessage =>
      'Vous ne pouvez pas envoyer de messages ni effectuer d\'autres actions en mode hors ligne';

  @override
  String get app_offline_sharedMode => 'Historique combiné';

  @override
  String get settings_infoHardware => 'Matériel';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 V)';

  @override
  String get chat_sendImage => 'Envoyer une image';

  @override
  String get chat_imagePickFailed => 'Impossible d\'ouvrir cette image';

  @override
  String get imageMessages_enableTitle => 'Messages avec images';

  @override
  String get imageMessages_enableSubtitle =>
      'Envoyer des images via le maillage. Nécessite un téléchargement unique du modèle d\'image.';

  @override
  String get imageMessages_modelSectionTitle => 'Modèle d\'image';

  @override
  String get imageMessages_downloadModel => 'Télécharger';

  @override
  String get imageMessages_cancelDownload => 'Annuler';

  @override
  String get imageMessages_removeModel => 'Supprimer le modèle';

  @override
  String get imageMessages_modelReady => 'Prêt';

  @override
  String get imageMessages_modelNotPublished =>
      'Pas encore publié — cette version ne peut pas le télécharger.';

  @override
  String get imageMessages_downloadFailed =>
      'Le modèle d\'image n\'a pas pu être téléchargé.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Traiter automatiquement les images';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstruire chaque image dès son arrivée. Utilise environ 2 Go de mémoire pendant une seconde à chaque fois ; laissez désactivé pour reconstruire d\'un simple toucher.';

  @override
  String get imageSend_title => 'Envoyer une image';

  @override
  String get imageSend_cropNote =>
      'Redimensionné à 512 × 512 · le rapport d’aspect n’a pas été conservé';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Compressé à environ $bytes octets. Le modèle du récepteur le reconstruit, les détails seront donc différents.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'Ce que voient les destinataires';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Cet appareil ne peut pas prévisualiser la reconstitution.';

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
      'Le modèle d\'image n\'est pas encore téléchargé. Téléchargez-le dans Paramètres pour envoyer des images.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'Sur les ondes';

  @override
  String get imageSend_quality => 'Qualité';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Élevée';

  @override
  String get imageSend_packetsLabel => 'Paquets';

  @override
  String get imageSend_airtimeLabel => 'Durée de diffusion';

  @override
  String get imageSend_sizeLabel => 'Charge utile';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paquets',
      one: 'paquet',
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
  String get imageSend_radioUnknownTitle => 'Réglages de la radio inconnus';

  @override
  String get imageSend_radioUnknownBody =>
      'Connectez-vous à un appareil afin que le temps d\'antenne puisse être calculé.';

  @override
  String get imageSend_longSendTitle => 'Longue transmission';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Cela occupera le canal pendant environ $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Routage flood : chaque répéteur à portée retransmet chaque paquet, de sorte que le canal reste occupé plus longtemps que cela.';

  @override
  String get imageSend_parityTitle => 'Paquet de récupération';

  @override
  String get imageSend_paritySubtitle =>
      'Un paquet supplémentaire. Les messages de groupe ne sont pas acquittés ; ce paquet permet donc au destinataire de reconstruire l\'image si un seul paquet est perdu.';

  @override
  String get imageSend_send => 'Envoyer';

  @override
  String get imageSend_cancel => 'Annuler';

  @override
  String get imageSend_encodeFailed => 'Cette image ne peut pas être encodée.';

  @override
  String get imageSend_codecDownloading =>
      'Le modèle d\'image est toujours en téléchargement.';

  @override
  String get imageSend_codecUnavailable =>
      'L\'envoi d\'images n\'est pas disponible sur cet appareil.';

  @override
  String get imageSend_codecDisabled =>
      'Les messages d\'images sont désactivés dans les paramètres.';

  @override
  String get imageSend_deviceUnsupported =>
      'Cette radio ne peut pas envoyer de paquets d\'images. Connectez un appareil exécutant le firmware compagnon version 1.15.0 ou ultérieure.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Les images se déplacent en tant que données de groupe, elles ne peuvent donc être envoyées que sur un canal — et non par message direct.';

  @override
  String get imageSend_tooLarge =>
      'Cette image a été encodée en plus de paquets que le format de maillage ne permet.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paquets',
      one: 'paquet',
    );
    return 'Image envoyée en $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'L\'image n\'a pas pu être envoyée : $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Envoi de l\'image — paquet $sent sur $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nœud $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received sur $total paquets';
  }

  @override
  String get receivedImage_queued => 'En attente de décodage';

  @override
  String get receivedImage_tapToDecode => 'Touchez pour décoder';

  @override
  String get receivedImage_decoding => 'Reconstitution… environ 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Image incomplète — $received sur $total paquets reçus';
  }

  @override
  String get receivedImage_corrupt => 'L\'image n\'a pas pu être reconstruite';

  @override
  String get receivedImage_decoderMissing =>
      'Image reçue — le décodage des images est désactivé';

  @override
  String get receivedImage_evicted => 'L\'image n\'est plus stockée';

  @override
  String get receivedImage_retry => 'Réessayez';

  @override
  String get receivedImage_decodeAgain => 'Décoder à nouveau';

  @override
  String get receivedImage_openSettings => 'Configurer';

  @override
  String get receivedImage_tapToProcess => 'Touchez pour traiter';

  @override
  String get receivedImage_save => 'Enregistrer l\'image';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Reconstruit par IA à partir de $bytes octets ; les détails fins sont générés, pas transmis.';
  }

  @override
  String get receivedImage_packetInfo => 'Informations sur le paquet';

  @override
  String get receivedImage_parityRecovered =>
      'Un paquet a été reconstitué à partir du paquet de récupération.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Reconstitué en $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Impossible d\'enregistrer l\'image';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'paquets',
      one: 'paquet',
    );
    return '$bytes octets · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds s';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes minutes $seconds secondes';
  }

  @override
  String get map_copyCoordsFromMap => 'Copier les coordonnées';

  @override
  String get map_coordsCopied => 'Coordonnées copiées';

  @override
  String get appSettings_yandexApiKey => 'Clé API Yandex Tiles';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Non définie — OpenStreetMap est affiché';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Saisissez votre propre clé depuis le tableau de bord développeur Yandex. Le palier gratuit de Tiles API autorise jusqu’à 30 requêtes par seconde. Données cartographiques © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Secret de signature Yandex';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Non défini — les requêtes partent sans signature';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Facultatif. Collez le secret de signature associé à votre clé dans la console Yandex. En mode de signature optionnel, les requêtes non signées fonctionnent aussi.';

  @override
  String get appSettings_yandexTileScale => 'Résolution des tuiles Yandex';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Actuel : $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Des valeurs plus élevées demandent la même tuile en plus grande taille de pixels — plus net sur les écrans denses, mais plus de trafic et de cache.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Tuiles de carte par Yandex Maps. Conditions d’utilisation : \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Afficher les marqueurs de…';

  @override
  String get map_markerStyleTitle => 'Style du marqueur';

  @override
  String get map_markerStyleColor => 'Couleur de remplissage';

  @override
  String get map_markerStyleIcon => 'Icône';

  @override
  String get map_removeMarkerForEveryone => 'Supprimer pour tous';

  @override
  String get chat_poiRemoved => 'POI supprimé';

  @override
  String get chat_blockSender => 'Bloquer l\'expéditeur';

  @override
  String get chat_unblockSender => 'Débloquer l\'expéditeur';

  @override
  String get chat_senderBlocked => 'expéditeur bloqué';

  @override
  String get chat_blockedSenders => 'Expéditeurs bloqués';

  @override
  String get chat_blockedSendersEmpty => 'Aucun expéditeur bloqué';

  @override
  String get chat_blockedSendersAllChannels => 'Tous les canaux';

  @override
  String get chat_blockSenderName => 'Nom de l\'expéditeur';

  @override
  String get chat_hideBlockedSenderMessages => 'Masquer les lignes de messages';

  @override
  String get chat_showBlockedSenderMessages =>
      'Afficher les lignes de messages';

  @override
  String get imageSend_previewShowAsReceived => 'Voir comme à la réception';

  @override
  String get imageSend_previewShowOriginal => 'Voir l\'original';

  @override
  String get imageSend_previewAsReceived =>
      'Voici ce que verront les destinataires';

  @override
  String get imageSend_previewDecodeFailed => 'Impossible de décoder l\'aperçu';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Afficher le SNR/RSSI du dernier saut dans les canaux';

  @override
  String get repeater_cliClearNeighbors => 'Effacer la liste des voisins';

  @override
  String get settings_backgroundPermissions =>
      'Redemander les autorisations d\'arrière-plan';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Vérifier l\'exemption d\'optimisation de la batterie et la redemander';

  @override
  String get settings_backgroundPermissionsGranted =>
      'L\'autorisation est déjà accordée';

  @override
  String get chat_selectSendAction => 'Sélectionner une action d’envoi';

  @override
  String get chat_sendImageLora => 'Envoyer une image via MeshCore';

  @override
  String get reaction_report => 'Réactions emoji';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'L\'historique des messages n\'a été migré que partiellement';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Lors de la migration, $histories conversations et $messages messages isolés n\'ont pas pu être restaurés. Le reste de l\'historique a été conservé.';
  }

  @override
  String get messageHistoryMigrationManage => 'Gérer le stockage';

  @override
  String get settings_modSettingsMessageStorage => 'Stockage des messages';

  @override
  String get messageHistoryDatabaseTitle => 'Gestion de la base de données';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Statistiques, récupération et maintenance de l\'historique des messages';

  @override
  String get messageHistoryDatabaseOverview => 'État de la base de données';

  @override
  String get messageHistoryDatabasePath => 'Chemin de la base de données';

  @override
  String get messageHistoryDatabaseFileSize => 'Taille du fichier';

  @override
  String get messageHistoryDatabaseDirectCount => 'Messages directs';

  @override
  String get messageHistoryDatabaseChannelCount => 'Messages de canaux';

  @override
  String get messageHistoryDatabaseReclaimable => 'Récupérable';

  @override
  String get messageHistoryDatabaseQuarantine => 'Quarantaine de migration';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Entrées rejetées : $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => 'Aucune entrée rejetée';

  @override
  String get messageHistoryDatabaseRetry => 'Relancer la récupération';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Revérifier la quarantaine avec l\'analyseur actuel et remettre dans l\'historique les messages réparés.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Récupérés : $restored, restants : $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Exporter le diagnostic';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Créer un rapport sans le texte des messages ni les clés des contacts.';

  @override
  String get messageHistoryDatabaseRecovery =>
      'Exporter les données de récupération';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Créer un fichier contenant uniquement les entrées rejetées. Il peut contenir des conversations privées.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Export de données confidentielles';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'Le fichier de récupération contient le texte d\'origine des messages rejetés et les identifiants des conversations. Vérifiez-le avant de le transmettre à qui que ce soit.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Supprimer la quarantaine après l\'export ?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'Le fichier de récupération a été enregistré. Supprimer de la base les données rejetées qui ont été exportées ?';

  @override
  String get messageHistoryDatabaseClearQuarantine =>
      'Supprimer la quarantaine';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Supprimer les données rejetées sans possibilité de récupération.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Supprimer les données rejetées ?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'Après la suppression, les messages en quarantaine ne pourront plus être récupérés ni exportés.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Maintenance';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Libérer l\'espace inutilisé';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Rendre progressivement au système d\'exploitation les pages SQLite inutilisées.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Cette base nécessite d\'abord un VACUUM complet.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (reconstruire entièrement la base)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Reconstruire entièrement le fichier de la base. L\'opération peut être longue et nécessiter de l\'espace libre supplémentaire.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Reconstruire entièrement la base de données ?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Ne fermez pas l\'application avant la fin de l\'opération. SQLite peut avoir besoin d\'un espace supplémentaire équivalent à la taille actuelle de la base.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Copier le chemin';

  @override
  String get messageHistoryDatabasePathCopied => 'Chemin copié';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Fichier enregistré : $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'Fichier transmis au menu de partage du système';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Entrées supprimées : $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Opération terminée';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Échec de l\'opération : $error';
  }

  @override
  String get settings_supportDevelopment => 'Soutenir le développement';

  @override
  String get donate_intro =>
      'Merci de votre visite !\nSi cette modification vous plaît, vous pouvez soutenir son développement par un don.';

  @override
  String get donate_tipLinkLabel => 'Lien pour les pourboires :';

  @override
  String get donate_upstreamAuthor =>
      'L\'auteur du meshcore_open original — zjs81 — accepte les dons ici :';

  @override
  String get chat_canvasV4ToolText => 'Texte';

  @override
  String get chat_canvasV4TextAlignLeft => 'Gauche';

  @override
  String get chat_canvasV4TextAlignCenter => 'Centre';

  @override
  String get chat_canvasV4TextAlignRight => 'Droite';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Largeur de la zone : $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Taille de police : $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Envoyer un message normal s\'il est plus compact';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Récupérer les répétitions des paquets longs';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Reconnaître une copie du journal RX de notre propre message de canal tronquée par la limite de trame BLE';

  @override
  String get chat_canvasV4TextSize => 'Taille du texte';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Paquet reçu d\'un sous-type inconnu ($namespace, sous-type $subtype version $version) ; l\'application doit peut-être être mise à jour';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Paquet reçu dans un format que cette application ne peut pas lire ($namespace) ; l\'application doit peut-être être mise à jour';
  }

  @override
  String get chat_showWithoutMarkdown => 'Afficher sans Markdown';

  @override
  String get chat_showWithMarkdown => 'Afficher avec Markdown';

  @override
  String get channels_scanQrInstructions =>
      'Pointez l\'appareil photo vers le QR code d\'un canal';

  @override
  String get channels_invalidQrCode => 'Ce n\'est pas un QR code de canal';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Le canal \"$name\" est déjà ajouté';
  }

  @override
  String get channels_shareQrHint =>
      'Scannez le QR code pour ajouter le canal.';

  @override
  String get channels_shareSecretKey => 'Clé secrète';

  @override
  String get channels_shareRegionScope => 'Région du canal';

  @override
  String get channels_shareKeyCopied => 'Clé secrète copiée';

  @override
  String get channels_shareLinkCopied => 'Lien copié';

  @override
  String get channels_shareQrTapToCopy =>
      'Touchez le QR code pour le copier en tant qu\'image.';

  @override
  String get channels_shareQrTapToShare =>
      'Touchez le QR code pour l\'enregistrer ou le partager en tant qu\'image.';

  @override
  String get channels_shareQrImageCopied => 'QR code copié en tant qu\'image';

  @override
  String get channels_shareQrImageFailed =>
      'Impossible de préparer l\'image du QR code';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Le canal $name existe déjà. Mettre à jour ses propriétés ?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Recevoir les messages privés sans attendre la fin de la route';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Attention ! La clé privée du nœud sera exportée dans la mémoire de l\'application, afin que le paquet soit déchiffré par l\'application elle-même et non par le nœud.';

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
      'Activer la réception accélérée des messages privés ?\nPour cela, la clé privée du nœud sera extraite dans la mémoire vive de l\'application.';

  @override
  String get channelPath_incompletePaths => 'Chemins incomplets';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Chemin incomplet $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Copier la route inverse';

  @override
  String get channelPath_invertedPathCopied => 'Route inverse copiée';

  @override
  String get discoveredContacts_alreadyAdded => 'Nœud déjà dans les contacts';

  @override
  String get chat_floodRegionNode => 'Région du nœud';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Région du nœud : $region';
  }

  @override
  String get chat_floodRegionNone => 'Aucune région';

  @override
  String get chat_stopSending => 'arrêter l’envoi';

  @override
  String get urlImage_enable => 'Activer les images URL';

  @override
  String get urlImage_possible =>
      'Image URL possible ; activez-la dans les Paramètres.';

  @override
  String get settings_radioSettingsNotApplied =>
      'La radio n\'a pas appliqué ces paramètres';

  @override
  String get settings_publicKeyCopied => 'Clé publique copiée';

  @override
  String get channels_noFreeSlots =>
      'Tous les emplacements de canaux sont utilisés';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Fréquence invalide (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 à 30 dBm';

  @override
  String get repeater_recvErrors => 'Erreurs de réception';

  @override
  String get room_postsStored => 'Publications';

  @override
  String get room_postsPushed => 'Publications envoyées';

  @override
  String get repeater_cliRegionLoadActive =>
      'Mode de chargement des régions : envoyez un nom de région par ligne, indenté avec des espaces sous sa région parente (ajoutez F après le nom pour autoriser le flood). Les lignes ne reçoivent pas de réponse. Envoyez une ligne vide pour terminer, puis \"region save\" pour conserver le résultat.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Ligne de région, ou vide pour terminer';

  @override
  String get repeater_cliRegionLoadEnd => '(fin du chargement des régions)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Définit une chaîne de régions en une seule commande : chaque nom est ajouté sous le précédent ; \"name,parent\" ajoute le nom, puis continue sous le parent indiqué. Répond avec la liste des régions.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Définit le nombre maximal de sauts pour la retransmission des paquets flood sans portée régionale (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Définit le nombre maximal de sauts pour la retransmission des annonces flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Affiche le nombre maximal de sauts pour les paquets flood sans portée régionale.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Affiche le nombre maximal de sauts pour les annonces flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Active ou désactive le gain RX (LNA) du module frontal LoRa. Les cartes qui n\'en ont pas répondent \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Active ou désactive le gain TX (PA) du module frontal LoRa. Les cartes qui n\'en ont pas répondent \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Indique si le gain RX du module frontal LoRa est activé.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Indique si le gain TX du module frontal LoRa est activé.';

  @override
  String get repeater_bridgeNote =>
      'Disponible uniquement sur un firmware compilé avec un pont (RS232 ou ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Plus de 158 octets : envoi au maximum $count fois';
  }

  @override
  String get contacts_notInNodeMemory => 'Non ajouté à la mémoire du nœud';

  @override
  String get contacts_addToNodeTitle => 'Ajouter à la mémoire du nœud ?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return 'Seule l\'application connaît $contactName. La connexion, les requêtes, le partage et les messages exigent que le contact soit dans la mémoire du nœud.';
  }

  @override
  String get contacts_addToNodeFailed =>
      'Impossible de l\'ajouter à la mémoire du nœud';

  @override
  String get contacts_addToNodeFull => 'La mémoire du nœud est pleine';

  @override
  String get channels_shareCopyLink => 'Copier le lien';

  @override
  String get dataFolder_inUseTitle => 'Le dossier de données est déjà utilisé';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Une autre copie de l\'application en cours d\'exécution utilise ce dossier de données :\n$path\n\nFermez cette copie, puis relancez l\'application.';
  }

  @override
  String get dataFolder_unavailableTitle =>
      'Le dossier de données est inutilisable';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'L\'application conserve ses données dans ce dossier, mais ne peut ni le créer ni y écrire :\n$path\n\nDéplacez l\'application dans un dossier où l\'écriture est autorisée.';
  }

  @override
  String get dataFolder_missingPath =>
      'Le paramètre --data-dir n\'indique aucun dossier. Il s\'écrit ainsi : --data-dir=<chemin>.';

  @override
  String get dataFolder_otherFolderHint =>
      'Au démarrage, une copie de l\'application peut recevoir son propre dossier de données : --data-dir=<chemin>. Un chemin relatif part du dossier de l\'application.';

  @override
  String dataFolder_details(String error) {
    return 'Détails : $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Données d\'une installation précédente trouvées';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Auparavant, l\'application conservait ses données dans les dossiers système. Elles peuvent être copiées dans ce dossier de données :\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Copier depuis :';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Taille : $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Taille : calcul en cours…';

  @override
  String get dataTransfer_offerCopiedBefore =>
      'Ces données ont déjà été copiées :';

  @override
  String get dataTransfer_offerNote =>
      'Les dossiers d\'origine restent tels quels. Avant de copier, fermez les autres copies de l\'application en cours d\'exécution.';

  @override
  String get dataTransfer_copy => 'Copier';

  @override
  String get dataTransfer_startEmpty => 'Démarrer avec des données vides';

  @override
  String get dataTransfer_progressTitle => 'Copie des données';

  @override
  String dataTransfer_progress(String copied, String total) {
    return '$copied copiés sur $total';
  }

  @override
  String get dataTransfer_progressNote =>
      'Fermer la fenêtre interrompt la copie ; elle sera proposée de nouveau au prochain démarrage.';

  @override
  String get dataTransfer_failedTitle => 'Impossible de copier les données';

  @override
  String get dataTransfer_failedBody =>
      'Les dossiers d\'origine n\'ont pas été modifiés. La copie sera proposée de nouveau au prochain démarrage ; fermez d\'abord les autres copies de l\'application.';

  @override
  String get dataCleanup_title => 'Supprimer les anciennes données ?';

  @override
  String get dataCleanup_body =>
      'Lors d\'un démarrage précédent, les données ont été copiées dans ce dossier de données. Les originaux sont toujours dans les dossiers système et peuvent être supprimés si tout est bien ici :';

  @override
  String get dataCleanup_note =>
      'Ces données ne seront plus proposées aux autres nouvelles copies de l\'application. Des dossiers partagés temporaire et « Documents », seuls les fichiers copiés ici sont supprimés.';

  @override
  String get dataCleanup_keep => 'Conserver';

  @override
  String get dataCleanup_progress => 'Suppression des anciennes données…';

  @override
  String dataCleanup_partial(int count) {
    return 'Certains anciens dossiers n\'ont pas pu être vidés ($count) : une autre copie de l\'application en cours d\'exécution utilise peut-être leurs fichiers. La question sera reposée au prochain démarrage.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Utiliser aussi pour le dernier message de l\'auteur';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Désactivé : la réponse au dernier message de l\'auteur ne contient qu\'une mention. Activé : le cas où votre dernier message et celui des autres sont désynchronisés et sont des messages différents est traité correctement.';

  @override
  String get channelPath_deliveryConfirmedPath =>
      'Livraison confirmée par le chemin';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Aucune confirmation de livraison n\'a encore été reçue pour ce message, ou la route n\'a pas pu être déterminée.';

  @override
  String get channelPath_deliveredDirectly =>
      'Livré directement, sans répéteurs';

  @override
  String get channelPath_incompletePathsNote =>
      'Les paquets des messages directs ne transportent que les sauts restants, pas la route complète : chaque répéteur se retire à son tour du chemin restant.';

  @override
  String get discoveredContacts_previouslyHeard =>
      'nœuds entendus précédemment';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'Le mode arrière-plan nécessite : $requirement. Touchez à nouveau l\'option pour passer à l\'autorisation suivante.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'Le mode arrière-plan est désactivé, il manque encore : $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications =>
      'l\'autorisation des notifications';

  @override
  String get map_wardriveRequirementLocationServices =>
      'la localisation du téléphone activée';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'l\'accès à la position « Toujours autoriser »';

  @override
  String get map_wardriveRequirementBattery =>
      'l\'optimisation de la batterie désactivée pour l\'application';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'l\'activité en arrière-plan autorisée (sans restriction dans les paramètres de batterie)';

  @override
  String get settings_modSettingsSenderNameScale =>
      'Taille des noms d\'expéditeur';

  @override
  String get reviewMode_dialogTitle => 'Activer le mode revue ?';

  @override
  String get reviewMode_dialogBody =>
      'Le mode revue se connecte à une radio simulée avec des contacts, canaux et messages d\'exemple. Aucune radio réelle n\'est nécessaire.';

  @override
  String get reviewMode_confirm => 'Activer';

  @override
  String get reviewMode_cancel => 'Annuler';

  @override
  String get reviewMode_banner => 'Mode revue — données simulées';

  @override
  String get reviewMode_sendTest => 'Envoyer un message test';

  @override
  String get reviewMode_testSent => 'Un message test arrivera sous peu.';

  @override
  String get reviewMode_exit => 'Quitter';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Impossible de démarrer le mode revue : $error';
  }

  @override
  String get channels_waitForSync =>
      'Les canaux sont encore en cours de chargement depuis la radio. Réessayez quand la synchronisation sera terminée.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Le nom est trop long (max. $maxBytes octets).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field : saisissez une valeur';
  }

  @override
  String get losMapDetailTooltip => 'Détail de la carte';

  @override
  String get losUnitsTooltip => 'Unités';

  @override
  String get losDistance => 'Distance';

  @override
  String get losClearance => 'Dégagement';

  @override
  String get losBlockedBy => 'Bloqué par';

  @override
  String get losObstruction => 'Obstacle';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance depuis A';
  }

  @override
  String get losWorstBadge => 'PIRE';

  @override
  String losBlockedAmount(Object amount) {
    return 'Bloqué $amount';
  }

  @override
  String get losFromA => 'Depuis A';

  @override
  String get losFromB => 'Depuis B';

  @override
  String get losElevation => 'Altitude';

  @override
  String get losCenterOnMap => 'Centrer sur la carte';

  @override
  String get losStatusClear => 'Dégagé';

  @override
  String get losStatusMarginal => 'Limite';

  @override
  String get losStatusBlocked => 'Bloqué';

  @override
  String get losStatusCheckingShort => 'Vérification';

  @override
  String get losStatusNoResult => 'Aucun résultat';

  @override
  String get losSelectedPill => 'Sélectionné';

  @override
  String get gif_tapToLoad => 'Touchez pour charger le GIF';

  @override
  String get gif_loadFailedRetry =>
      'Impossible de charger le GIF\nTouchez pour réessayer';

  @override
  String get qr_cameraPermissionDenied =>
      'Autorisation de la caméra refusée.\nVeuillez activer l\'accès à la caméra dans les réglages.';

  @override
  String get qr_cameraUnsupported =>
      'Caméra non prise en charge sur cet appareil.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Échec du démarrage de la caméra.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'Le modèle d\'image n\'a pas pu être téléchargé : $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Masquer : masqué jusqu\'à ce que vous quittiez la carte.';

  @override
  String get map_markerRemoveHint =>
      'Supprimer : reste masqué jusqu\'à sa restauration depuis le menu des filtres.';

  @override
  String get map_markerRemoved => 'Marqueur supprimé';

  @override
  String get map_restoreRemovedMarkers => 'Restaurer les marqueurs supprimés';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count supprimé(s)';
  }

  @override
  String map_markersRestored(Object count) {
    return '$count marqueurs restaurés';
  }

  @override
  String get map_setLocationConfirmTitle => 'Définir comme votre position ?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Votre nœud annoncera cette position :\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Définir la position';

  @override
  String get map_locationSetSuccess => 'Position du nœud mise à jour';

  @override
  String get map_locationSetFailed =>
      'L\'appareil n\'a pas confirmé la nouvelle position. Réessayez.';

  @override
  String map_poiClusterTitle(Object count) {
    return '$count marqueurs ici';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '$count marqueurs partagés. Touchez pour les lister.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Vous et $count marqueurs';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Marqueur partagé : $label';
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
    return '$size o';
  }

  @override
  String mapCache_sizeKilobytes(Object size) {
    return '$size Ko';
  }

  @override
  String mapCache_sizeMegabytes(Object size) {
    return '$size Mo';
  }

  @override
  String mapCache_sizeGigabytes(Object size) {
    return '$size Go';
  }

  @override
  String mapCache_downloadCancelled(Object count) {
    return 'Téléchargement annulé. $count tuiles mises en cache.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Zone trop grande';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Cette zone nécessite $count tuiles, soit plus que la limite de $max. Choisissez une zone plus petite ou réduisez le zoom maximal.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Cela efface tous les messages de cette conversation sur cet appareil. Action irréversible.';

  @override
  String get channels_clearChatConfirm =>
      'Cela efface tous les messages de ce canal sur cet appareil, y compris les images reçues. Action irréversible.';

  @override
  String get channels_timeNow => 'maint.';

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
    return '$days j';
  }

  @override
  String channels_indexChip(Object index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Inconnu';

  @override
  String get pathMap_noSelfGpsFix => 'Le nœud local n\'a pas de position GPS';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Impossible d\'envoyer la trace du chemin : $error';
  }

  @override
  String get losErrorNoInternet =>
      'Les données d\'altitude nécessitent une connexion Internet';

  @override
  String get losResultStale => 'Obsolète : la hauteur de l\'antenne a changé';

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
  String get telemetry_loading => 'Chargement de la télémétrie…';

  @override
  String telemetry_axisValue(Object x, Object y, Object z) {
    return 'X : $x, Y : $y, Z : $z';
  }

  @override
  String telemetry_colourValue(Object blue, Object green, Object red) {
    return 'R : $red, V : $green, B : $blue';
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
      'Non connecté à une radio. Connectez-vous et réessayez.';

  @override
  String get settings_requiresConnection =>
      'Connectez-vous à une radio pour l\'utiliser';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Puissance TX invalide ($min à $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved =>
      'Paramètres du contact enregistrés';

  @override
  String get settings_batteryToggleHint =>
      'Touchez pour basculer entre pourcentage et tension';

  @override
  String get settings_publicKeyCopyHint => 'Copier la clé publique';

  @override
  String get settings_locationClearHelper =>
      'Laissez les deux champs vides pour supprimer votre position.';

  @override
  String get settings_locationCleared => 'Position supprimée';

  @override
  String get settings_regionFetchDiscovering =>
      'Recherche de répéteurs à proximité…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Interrogation du répéteur $current sur $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Aucun répéteur connu pour le moment. Ajoutez un répéteur comme contact ou attendez qu\'un répéteur s\'annonce, puis réessayez.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Aucun répéteur à proximité n\'a répondu. Rapprochez-vous d\'un répéteur et réessayez.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Routage';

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
  String get appSettings_imageMessagesSection => 'Messages image';

  @override
  String get appSettings_showApiKey => 'Afficher la clé API';

  @override
  String get appSettings_hideApiKey => 'Masquer la clé API';

  @override
  String get translation_defaultModelName => 'Modèle';

  @override
  String translation_downloadProgressBytes(Object current, Object fileName) {
    return '$fileName : $current Mo';
  }

  @override
  String translation_downloadProgressTotal(
    Object current,
    Object fileName,
    Object percent,
    Object total,
  ) {
    return '$fileName : $current / $total Mo ($percent %)';
  }

  @override
  String translation_downloadedModelDetails(Object size, Object source) {
    return '$size Mo • $source';
  }

  @override
  String get repeater_radioDisconnected => 'Radio déconnectée';

  @override
  String get repeater_radioDisconnectedHint =>
      'Reconnectez-vous à votre radio pour envoyer des commandes, actualiser ou enregistrer les modifications.';

  @override
  String get repeater_cliSend => 'Envoyer la commande';

  @override
  String get repeater_cliCopyTranscript => 'Copier la transcription';

  @override
  String get repeater_cliShareTranscript => 'Partager la transcription';

  @override
  String get repeater_cliTranscriptCopied => 'Transcription copiée';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Effacer l\'historique des commandes ? Action irréversible.';

  @override
  String get repeater_cliSearchCommands => 'Rechercher des commandes';

  @override
  String get repeater_cliNoMatchingCommands => 'Aucune commande correspondante';

  @override
  String get debugLog_clearConfirm =>
      'Effacer toutes les entrées du journal ? Action irréversible.';

  @override
  String get repeater_unsavedChangesTitle => 'Modifications non enregistrées';

  @override
  String get repeater_unsavedChangesMessage =>
      'Vous avez des modifications non enregistrées sur le répéteur.';

  @override
  String get repeater_discardChanges => 'Abandonner';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action : commande envoyée. Le répéteur ne répond pas à cette commande.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting : $value n\'est pas valide';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'Puissance TX $value hors plage ($min à $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'La clé privée doit comporter exactement $length caractères hexadécimaux';
  }

  @override
  String get contacts_advertFailed => 'Impossible d\'envoyer l\'annonce';

  @override
  String get contacts_manageGroups => 'Gérer les groupes';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Préfixe de clé $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID : $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Connecté à';

  @override
  String get usbChooseSerialPort => 'Choisir le port série';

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
      'Supprimer les données du canal pour ce nœud seulement, ou dans l\'historique fusionné de tous les nœuds de l\'application ?';

  @override
  String get channels_dataScopeThisNode => 'Ce nœud';

  @override
  String get channels_dataScopeAllNodes => 'Tous les nœuds';

  @override
  String get chat_historyLinkBanner =>
      'Un historique de messages existe pour un contact portant ce nom, mais avec une autre clé.';

  @override
  String get chat_historyLinkAttach => 'Rattacher';

  @override
  String get chat_historyLinkTitle => 'Rattacher l\'historique ?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'Un historique a été trouvé pour un contact nommé « $name » avec une autre clé ($key). Ne le rattachez à cette conversation que si vous êtes sûr qu\'il s\'agit de la même personne et non d\'un homonyme. Les deux clés deviendront alors un seul contact dans l\'application.';
  }

  @override
  String get chat_historyLinked => 'L\'historique a été rattaché.';

  @override
  String get scanner_getNodeTitle => 'Besoin d\'un nouveau nœud ?';

  @override
  String get scanner_getNodeBody =>
      'Format portefeuille, fonctionne avec MeshCore, GPS bi-bande, étanche, 5 jours d\'autonomie.';

  @override
  String get scanner_getNodeAction => 'Obtenez-le ici';

  @override
  String get scanner_getNodeDisclosure =>
      'Lien d\'affiliation : chaque achat soutient MeshCore Open.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Carte du réseau';

  @override
  String get networkMap_uploadTitle => 'Partager ce que ma radio entend';

  @override
  String get networkMap_uploadExplanation =>
      'Lorsque cette option est activée et que votre radio est connectée, l\'application envoie un court résumé des paquets entendus par votre radio à la carte du réseau MeshCore Open, afin que chacun puisse voir quels répéteurs existent et comment ils sont reliés. Elle envoie le type, la route, les sauts, la puissance du signal et la taille de chaque paquet, ainsi que les noms et les positions approximatives des répéteurs issus de leurs propres adverts. Elle n\'envoie jamais le texte des messages, qui parle à qui, les noms des canaux, vos contacts ni votre position exacte : les positions sont arrondies à environ 2 km, et votre application reçoit chaque jour un nouvel identifiant aléatoire.';

  @override
  String get networkMap_whatWeCollect => 'Ce que nous collectons';

  @override
  String get networkMap_promptTitle =>
      'Aider à construire la carte du réseau ?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open peut partager ce que votre radio entend avec la carte publique du réseau sur map.meshcoreopen.org, afin que chacun puisse voir quels répéteurs existent et comment ils sont reliés.\n\nElle n\'envoie jamais le texte des messages, qui parle à qui, les noms des canaux, vos contacts ni votre position exacte. Les positions sont arrondies à environ 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Vous pouvez modifier cela à tout moment dans Paramètres → Paramètres de l\'application → Carte du réseau.';

  @override
  String get networkMap_promptAccept => 'Partager';

  @override
  String get networkMap_promptDecline => 'Non merci';

  @override
  String get networkMap_statusOff => 'Désactivé. Rien n\'est envoyé.';

  @override
  String get networkMap_statusWaiting =>
      'Activé. En attente d\'une connexion radio.';

  @override
  String get networkMap_statusNothingSent =>
      'Activé. Rien n\'a encore été envoyé.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Dernier envoi $time. $count paquets aujourd\'hui.';
  }

  @override
  String get networkMap_sourceLocal => 'Local';

  @override
  String get networkMap_sourceOnline => 'En ligne';

  @override
  String get networkMap_sourceBoth => 'Les deux';

  @override
  String get networkMap_sourceLocalHint => 'Nœuds reçus par votre radio';

  @override
  String get networkMap_sourceOnlineHint =>
      'Répéteurs de la carte du réseau en ligne';

  @override
  String get networkMap_sourceBothHint =>
      'Nœuds de votre radio et carte du réseau en ligne';

  @override
  String get networkMap_zoomInHint =>
      'Zoomez pour voir la carte du réseau en ligne';

  @override
  String get networkMap_loadFailed =>
      'Impossible de charger la carte du réseau en ligne';

  @override
  String get networkMap_inYourContacts => 'Dans vos contacts';

  @override
  String get networkMap_status => 'Statut';

  @override
  String get networkMap_statusActive => 'Actif durant la dernière heure';

  @override
  String get networkMap_statusRecent => 'Entendu durant le dernier jour';

  @override
  String get networkMap_statusStale => 'Pas entendu récemment';

  @override
  String get networkMap_confirmed => 'Confirmé';

  @override
  String get networkMap_singleSource => 'Source unique, pas encore confirmé';

  @override
  String get networkMap_reports => 'Rapports';

  @override
  String get networkMap_locationEstimated =>
      'Position approximative, estimée d\'après ceux qui l\'ont entendu';

  @override
  String get networkMap_locationAdvertised =>
      'Position approximative, issue de son propre advert';

  @override
  String get networkMap_heardByRadio => 'Entendu par votre radio';

  @override
  String get networkMap_inYourArea => 'Dans votre zone';

  @override
  String get networkMap_farAway =>
      'Trop loin. La gestion ne pourra pas l\'atteindre.';

  @override
  String get networkMap_addToContacts => 'Ajouter aux contacts';

  @override
  String get networkMap_manage => 'Gérer';

  @override
  String get networkMap_addedToContacts => 'Ajouté aux contacts';

  @override
  String get networkMap_addFailed => 'Impossible d\'ajouter aux contacts';

  @override
  String get networkMap_unnamed => 'Répéteur sans nom';

  @override
  String get channelPath_sendAttemptsLabel => 'Tentatives d\'envoi';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Masquer l\'interrupteur de sourdine du canal';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Pause avant de renvoyer : $seconds s';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tentatives',
      one: '$count tentative',
    );
    return 'Non propagé sur le réseau en $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Expéditeur';

  @override
  String get channels_senderNameDefault => 'par défaut';

  @override
  String get channels_senderNameTitle => 'Nom de l\'expéditeur';

  @override
  String get channels_senderNameBody =>
      'Vous pouvez changer le nom pour ce canal.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max octets';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Un canal avec signature MCMP envoie sous le nom du nœud.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Nécessite un firmware avec un code de version 13 ou plus récent.';

  @override
  String get channels_senderNamePrivateRegion =>
      'La clé de la région se trouve sur le répéteur, le nom ne peut donc pas être changé.';

  @override
  String get channels_senderNameResetBySign =>
      'Le nom d\'expéditeur défini pour ce canal sera réinitialisé.';

  @override
  String get powerSaving_title => 'Économie d\'énergie';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Analyser la progression seulement pendant l\'envoi';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'N\'analyse pas les trames radio pour la progression de la livraison directe tant qu\'aucun envoi n\'est suivi. La réception des messages et les accusés de livraison sont conservés.';

  @override
  String get powerSaving_cacheChannelKeyHashes =>
      'Mettre en cache les paramètres des canaux';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Réutilise le hachage calculé d\'une clé de canal inchangée lors du traitement des paquets entrants. La vérification et le déchiffrement des messages sont conservés.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Suspendre les animations d\'état masquées';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Arrête les points d\'envoi et les indicateurs pulsants hors de la zone visible, sous un autre écran et lorsque l\'application est inactive. Les indicateurs visibles restent animés.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Indicateurs d\'état statiques';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Remplace l\'animation des points d\'envoi et la pulsation douce des indicateurs d\'état par des indicateurs statiques, y compris à l\'écran. Les états, les compteurs de répétitions et le traitement de l\'envoi sont conservés.';

  @override
  String get powerSaving_reduceBlePluginLogs =>
      'Moins de journaux de diagnostic Bluetooth';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Réduit la sortie de diagnostic Bluetooth sur Android, iOS et macOS. Les avertissements, les erreurs et le journal des trames de l\'application sont conservés. Sans effet sous Windows, Linux et dans un navigateur.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Différer les descriptions du journal des trames';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Produit la description textuelle quand elle est nécessaire à l\'affichage ou à la copie. Les données de la trame et l\'heure sont enregistrées immédiatement ; le contenu du journal et la protection des données privées restent les mêmes.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'Intervalle de mise à jour de l\'interface';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Regroupe les mises à jour ordinaires lors d\'un flux d\'événements. Un intervalle plus long rend l\'affichage moins réactif. Le traitement des paquets et des accusés n\'est pas retardé ; les changements d\'état de la connexion gardent la fenêtre d\'origine de 50 ms.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'Profil';

  @override
  String get powerSaving_disabled => 'Désactivé';

  @override
  String get powerSaving_balanced => 'Équilibré';

  @override
  String get powerSaving_economical => 'Économe';

  @override
  String get powerSaving_maximum => 'Économie maximale';

  @override
  String get powerSaving_custom => 'Réglages personnalisés';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Intervalle des statistiques radio sur un écran masqué';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'S\'applique lorsque l\'écran des statistiques radio est recouvert ou que l\'application est inactive. L\'écran visible reste actualisé chaque seconde. D\'autres fonctions peuvent demander des mises à jour plus fréquentes.';

  @override
  String get powerSaving_customDescription =>
      'Les valeurs minimales conservent le comportement d\'origine. Vos réglages personnalisés sont enregistrés séparément des profils prédéfinis.';

  @override
  String get powerSaving_presetDescription =>
      'Les valeurs du profil prédéfini sont fixes. Pour les modifier individuellement, choisissez « Réglages personnalisés ».';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Suspendre l\'interrogation pour un indicateur radio masqué';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Arrête l\'interrogation pour l\'indicateur lorsqu\'il est masqué, recouvert par un autre écran ou que l\'application est inactive. L\'envoi des messages et les autres utilisateurs de l\'interrogation conservent les mises à jour dont ils ont besoin.';

  @override
  String get powerSaving_batteryInterval =>
      'Intervalle d\'interrogation de la batterie du nœud';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'S\'applique avec l\'application ouverte et en arrière-plan. Le seuil de silence pour la surveillance de la connexion est de $minutes min ; un intervalle plus long retarde la détection d\'une connexion muette. L\'actualisation manuelle reste disponible.';
  }

  @override
  String get powerSaving_gpsInterval =>
      'Intervalle de mise à jour du GPS du nœud';

  @override
  String get powerSaving_gpsDescription =>
      'S\'applique avec l\'application ouverte et en arrière-plan, seulement si le GPS est activé sur le nœud. Un intervalle plus long rend la position affichée du nœud moins actuelle. Le GPS du téléphone et le wardrive se règlent séparément.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Suspendre le nettoyage des images au repos';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'Le nettoyage ne s\'exécute que tant qu\'il y a des images incomplètes ou des images récemment terminées conservées pour reconnaître les doublons. Le délai d\'attente des paquets manquants ne change pas.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Suspendre les GIF masqués';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Arrête les images des GIF hors de la zone visible, sous un autre écran et lorsque l\'application est inactive. La lecture reprend au retour, sauf si vous avez mis le GIF en pause manuellement.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Pause entre les reconnexions en arrière-plan';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'BLE et TCP seulement, après les six premières pauses de 1/2/4/8/16/30 secondes. S\'applique lorsque l\'application est inactive ; le retour dans l\'application rétablit le rythme normal. Une pause plus longue peut retarder le rétablissement de la connexion. La durée de connexion s\'ajoute à la pause.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'Autoriser la veille du CPU chaque fois que possible';

  @override
  String get powerSaving_cpuSleepBle => 'Avec une connexion BLE';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Autoriser l\'appareil à se mettre en veille entre les opérations. Les choix individuels s\'appliquent en arrière-plan ; tous les scénarios actifs doivent autoriser la veille. L\'option « Toujours » s\'applique quel que soit le scénario.';

  @override
  String get powerSaving_cpuSleepProxy =>
      'Pendant que le proxy companion fonctionne';

  @override
  String get powerSaving_cpuSleepTcp => 'Avec une connexion TCP';

  @override
  String get powerSaving_cpuSleepTitle => 'Veille du CPU (Android)';

  @override
  String get powerSaving_cpuSleepWardrive =>
      'Pendant que le wardrive fonctionne';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Toujours, sans exception';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Libère entièrement nos verrous de réveil du CPU, y compris pendant les opérations. La veille de l\'appareil peut les retarder ou les interrompre. Les verrous d\'Android et des autres composants ne changent pas.';

  @override
  String get powerSaving_blePriorityTitle => 'Mode de connexion BLE au nœud';

  @override
  String get powerSaving_blePriorityDescription =>
      'S\'applique après la reconnexion au nœud. « D\'origine » ne demande aucun changement ; High privilégie la vitesse, Low power l\'économie d\'énergie. Android et le nœud choisissent les paramètres réels ; le mode économe peut ralentir les échanges.';

  @override
  String get powerSaving_bleOriginal => 'D\'origine';

  @override
  String get powerSaving_bleBalanced => 'Équilibré (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Haute vitesse (High)';

  @override
  String get powerSaving_bleLowPower => 'Économie d\'énergie (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock =>
      'Ne pas maintenir le Wi-Fi actif pour TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Autoriser l\'économie d\'énergie normale du Wi-Fi avec une connexion TCP au nœud, y compris via Tailscale. S\'applique immédiatement, à l\'écran et en arrière-plan ; le service d\'arrière-plan et le réglage de veille du CPU ne changent pas. Sur certains appareils, des retards ou des coupures de connexion sont possibles.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Réduire la réécriture des statistiques de livraison';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Mettre à jour seulement la partie modifiée des statistiques de livraison enregistrées. Le contenu et l\'ordre restent les mêmes, l\'enregistrement n\'est pas retardé davantage.';

  @override
  String get powerSaving_iosImmortalizerTitle =>
      'iOS : exécution en arrière-plan';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Options expérimentales pour le maintien intégré de TCP en arrière-plan. Disponibles via « Réglages personnalisés » ; les valeurs d\'origine conservent le comportement actuel. La protection des images et du GPU reste activée.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Suspendre la planification des images de l\'interface en arrière-plan';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Traitement allégé des hooks natifs';

  @override
  String get powerSaving_iosImmortalizerMode =>
      'Mode de maintien en arrière-plan';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'D\'origine (hooks et audio silencieux)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Sans audio (expérimental)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Sans audio silencieux, iOS peut suspendre l\'application et la livraison des messages. Les paramètres audio sont conservés, mais ne s\'appliquent pas dans ce mode.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'Fréquence d\'échantillonnage du fichier de silence';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'D\'origine : 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'Selon la sortie audio réelle';

  @override
  String get powerSaving_iosImmortalizerBuffer => 'Tampon d\'E/S audio préféré';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Une demande à iOS, pas une durée matérielle garantie. « Système » laisse la préférence d\'origine inchangée. Consultez la valeur acceptée dans le diagnostic.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'Système (préférence d\'origine)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Durée de la boucle de silence';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'À l\'origine : 1 seconde. Une boucle PCM plus longue occupe plus de mémoire ; aucune économie de batterie n\'a été établie.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'CLI du nœud : $nodeName';
  }

  @override
  String get companionCli_description => 'Console de service du nœud connecté';

  @override
  String get companionCli_noNode => 'Aucun nœud sélectionné';

  @override
  String get companionCli_localOnly =>
      'Les commandes ne s\'exécutent que sur le nœud actuellement connecté';

  @override
  String get companionCli_sharedHistory =>
      'Historique commun avec indication du nœud';

  @override
  String get companionCli_empty =>
      'L\'historique de la console est vide. Essayez la commande ver.';

  @override
  String get companionCli_command => 'Commande';

  @override
  String get companionCli_send => 'Exécuter la commande';

  @override
  String get companionCli_emptyReply => 'Une réponse vide a été reçue';

  @override
  String get companionCli_unavailable =>
      'L\'envoi nécessite un companion connecté avec une version de protocole 14 ou plus récente (MeshCore 1.18+). L\'historique reste consultable.';

  @override
  String get companionCli_busy => 'Attendez la fin de la commande en cours.';

  @override
  String get companionCli_invalidCommand =>
      'Saisissez une seule commande sans saut de ligne ni octet nul, d\'au moins deux octets UTF-8.';

  @override
  String get companionCli_tooLong =>
      'La commande dépasse la limite : 172 octets UTF-8 au maximum ; les paramètres de set radio, 131 octets au maximum.';

  @override
  String get companionCli_tagExhausted =>
      'Les identifiants des requêtes CLI sont épuisés. Redémarrez l\'application pour commencer une nouvelle session sûre.';

  @override
  String get companionCli_timeout =>
      'Aucune réponse n\'est arrivée à temps. La commande a peut-être été exécutée ; elle ne sera pas répétée automatiquement. La connexion est en cours de renouvellement.';

  @override
  String get companionCli_protocolError =>
      'Le nœud ou le proxy a refusé la requête.';

  @override
  String get companionCli_disconnected =>
      'La connexion ou le nœud a changé. La commande ne reprendra pas automatiquement.';

  @override
  String get companionCli_historyError =>
      'Impossible de lire ou d\'enregistrer l\'historique de la console.';

  @override
  String get companionCli_sendFailed =>
      'L\'envoi n\'a pas pu être confirmé. La commande ne sera pas répétée automatiquement.';

  @override
  String get cliHistory_temporary =>
      'Dans ce navigateur, l\'historique CLI n\'est conservé que jusqu\'au rechargement de la page. Il n\'est pas enregistré dans les réglages.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Effacer l\'historique de cette console pour le nœud actuel ? L\'historique des autres nœuds sera conservé. Une commande en cours ne sera pas annulée.';

  @override
  String get companionCli_helpNote =>
      'Les commandes s\'exécutent sur le nœud companion connecté. Touchez une commande pour l\'insérer, remplacez les paramètres <...> puis touchez Envoyer. La disponibilité dépend du firmware et de la carte.';

  @override
  String get companionCli_helpGetTimezone =>
      'Indique le décalage UTC configuré, en heures.';

  @override
  String get companionCli_helpSetTimezone =>
      'Définit le décalage UTC de −12 à +14 heures, valeurs fractionnaires comprises.';

  @override
  String get companionCli_helpSetPin =>
      'Définit le code PIN BLE. Après set pin, saisissez votre propre code PIN numérique.';

  @override
  String get companionCli_helpGetCad =>
      'Indique si la détection d\'activité du canal (CAD) est activée ou désactivée.';

  @override
  String get companionCli_helpSetCad =>
      'Active ou désactive la détection d\'activité du canal (CAD).';

  @override
  String get companionCli_helpGetRxGain =>
      'Indique si le gain de réception renforcé de la puce radio est activé.';

  @override
  String get companionCli_helpSetRxGain =>
      'Active ou désactive le gain de réception renforcé. Nécessite la prise en charge par le pilote radio.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Indique le mode de longueur du hachage de chemin des paquets flood : 0 = 1 octet, 1 = 2 octets, 2 = 3 octets par saut.';

  @override
  String get companionCli_helpSetTx =>
      'Définit la puissance d\'émission LoRa en dBm et l\'applique immédiatement via le pilote radio.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Seuls les firmwares compilés avec l\'interface Wi-Fi prennent en charge ces commandes. Les changements de configuration nécessitent un redémarrage.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Indique le nom du réseau Wi-Fi configuré (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Affiche en clair le mot de passe Wi-Fi enregistré.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Indique si le Wi-Fi est autorisé dans les réglages : 0 ou 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Indique si le nœud est actuellement connecté au Wi-Fi.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Indique l\'adresse IP du nœud sur le Wi-Fi, ou l\'absence de connexion.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Définit le nom du réseau Wi-Fi. Redémarrez pour l\'appliquer.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Définit le mot de passe Wi-Fi. Redémarrez pour l\'appliquer.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Active (1) ou désactive (0) le Wi-Fi. Redémarrez pour l\'appliquer.';

  @override
  String get companionCli_helpClearWifi =>
      'Efface le nom de réseau et le mot de passe Wi-Fi enregistrés. Redémarrez pour l\'appliquer.';

  @override
  String get companionCli_helpHardwareTitle => 'Commandes propres à la carte';

  @override
  String get companionCli_helpHardwareNote =>
      'Les commandes de gain FEM dépendent de la carte et du module frontal. Les commandes du ventilateur sont disponibles sur le T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Indique le mode du ventilateur, la température, l\'état du ventilateur et le délai de refroidissement sur le T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Définit le mode du ventilateur du T-Beam 1W : marche, arrêt ou automatique.';

  @override
  String get companionCli_helpSetFanLow =>
      'Définit le seuil de température bas du ventilateur en °C : 0–100, inférieur à fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Définit le seuil de température haut du ventilateur en °C : supérieur à fan.lo, 120 au maximum.';

  @override
  String get updates_automaticCheck => 'Rechercher les mises à jour sur GitHub';

  @override
  String get updates_check => 'Rechercher des mises à jour';

  @override
  String get updates_checking => 'Recherche de mises à jour…';

  @override
  String get updates_available => 'Mise à jour disponible ! Voir les versions…';

  @override
  String get updates_found =>
      'Une nouvelle version est disponible ! Appuyez pour ouvrir la page des versions.';

  @override
  String get updates_notFound => 'Aucune mise à jour trouvée';

  @override
  String get updates_failed => 'Impossible de rechercher les mises à jour';

  @override
  String get updates_commitUnknown => 'non renseigné';

  @override
  String get updates_errorMissingCommit =>
      'Cette compilation ne contient pas le SHA complet du commit de l’application.';

  @override
  String get updates_errorUnknownCommit =>
      'Le commit de la compilation installée n’est pas disponible dans le dépôt GitHub.';

  @override
  String get updates_errorDiverged =>
      'Les historiques de la compilation installée et de la version ont divergé ; impossible de déterminer laquelle est la plus récente.';

  @override
  String get updates_errorNetwork =>
      'GitHub est inaccessible. Vérifiez votre connexion Internet.';

  @override
  String get updates_errorTimeout => 'GitHub n’a pas répondu à temps.';

  @override
  String get updates_errorRateLimit =>
      'GitHub a temporairement limité les requêtes. Réessayez plus tard.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub a renvoyé l’erreur HTTP $code.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub a renvoyé des données de version ou de commit invalides.';

  @override
  String get updates_errorStorage =>
      'Impossible d’enregistrer l’état de la recherche de mises à jour.';

  @override
  String get updates_errorBrowser =>
      'Impossible d’ouvrir la page des versions dans le navigateur.';

  @override
  String get notification_lowBatteryTitle => 'Batterie faible';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Batterie de $deviceName : $percent %';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Les paramètres radio ont été appliqués, mais le nœud n’a pas confirmé la nouvelle taille du hachage du chemin';

  @override
  String get channels_notificationSettings => 'Paramètres des notifications';

  @override
  String get channels_notifyAll => 'Tous les messages';

  @override
  String get channels_notifyMentionsOnly => 'Mentions uniquement';

  @override
  String get channels_notifyNone => 'Désactivé';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notifications: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Plusieurs contacts partagent ce préfixe. Le nom n\'est qu\'une supposition ; les actions de contact sont indisponibles pour cette entrée.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Touchez d\'autres nœuds pour ajouter des sauts, choisissez le retour de la trace, puis touchez Lancer le traçage de chemin.';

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
  String get map_pathTraceModeRoundTrip => 'Aller-retour';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'La trace passe par ces sauts et revient par le même chemin.';

  @override
  String get map_pathTraceModeAsEntered => 'Tel que saisi';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'La trace suit exactement ces sauts. Ajoutez vous-même les sauts du retour.';

  @override
  String get map_pathTraceViewLast => 'Voir le dernier résultat';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'La radio n\'a pas confirmé la suppression. Le contact n\'a pas été supprimé.';

  @override
  String get contacts_removeAutoAddNote =>
      'Votre radio ajoute automatiquement ce type de contact, il reviendra donc à sa prochaine annonce. Désactivez l\'ajout automatique dans les paramètres des contacts pour le garder supprimé.';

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
      'Rejoignez un canal ou une communauté avec son QR code.';

  @override
  String get channels_joinChannelTitle => 'Rejoindre le canal';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Ajouter \"$name\" à votre radio ?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" est déjà sur votre radio';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Actualiser la position';

  @override
  String get map_locationUpdated => 'Position actualisée';

  @override
  String map_locationNotShared(String name) {
    return '$name a répondu sans position';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Aucune réponse de $name';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Nombre maximal de sauts en flood pour les adverts';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Nombre maximal de sauts qu’un advert diffusé en flood peut parcourir (0-64, 8 par défaut)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Nombre maximal de sauts en flood sans région';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Nombre maximal de sauts pour les floods sans portée régionale (0-64, 64 par défaut). Une valeur faible comme 3 garde le trafic sans région local.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Comme le maximum en flood';

  @override
  String get repeater_rxDelay => 'Délai de réception';

  @override
  String get repeater_rxDelayHelper =>
      'Retient les paquets flood reçus avec un signal faible avant de les retransmettre, afin que les chemins à signal fort passent en premier et que moins de doublons soient envoyés (0-20, 0 désactive).';

  @override
  String get repeater_cad => 'Détection d’activité du canal';

  @override
  String get repeater_cadHelper =>
      'Écoute l’activité avant d’émettre et attend tant que le canal est occupé. Fonctionne avec le seuil de perturbation.';

  @override
  String get repeater_adcMultiplier => 'Calibrage de la tension de la batterie';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplicateur de la mesure de tension de la batterie (0-10). 0 utilise la valeur par défaut de la carte.';

  @override
  String get repeater_boardSupportNote =>
      'Toutes les cartes ne le prennent pas en charge. Les cartes non compatibles refusent la modification.';

  @override
  String get repeater_extraSf => 'Facteurs de répartition (SF) supplémentaires';

  @override
  String get repeater_extraSfHelper =>
      'Jusqu’à 3 facteurs de répartition (SF) supplémentaires à écouter en même temps, séparés par des virgules (par exemple 9,10). Laissez vide pour désactiver.';

  @override
  String get repeater_lr2021Only =>
      'Uniquement pour les répéteurs dotés d’une radio LR2021. Les autres répéteurs n’ont pas ce paramètre et le refusent.';

  @override
  String get chatBackground_choosePicture => 'Choisir une image';

  @override
  String get chatBackground_fade => 'Atténuation';

  @override
  String get chatBackground_none => 'Aucun';

  @override
  String get chatBackground_picture => 'Image';

  @override
  String get chatBackground_pictureFailed =>
      'Impossible d\'utiliser cette image';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Votre thème « $name » définit le fond dans toutes les discussions. Désactivez cette option dans le thème pour utiliser celui-ci.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Seulement pour cette discussion';

  @override
  String get chatBackground_title => 'Fond de discussion';

  @override
  String get themes_accent => 'Accent';

  @override
  String get themes_accentHelp =>
      'Boutons, éléments en surbrillance et vos bulles de discussion';

  @override
  String get themes_background => 'Fond';

  @override
  String get themes_backgroundHelp => 'Un fond sombre donne un thème sombre';

  @override
  String get themes_builtIn => 'Intégrés';

  @override
  String get themes_chatBackground => 'Fond de discussion';

  @override
  String get themes_chatBackgroundEverywhere =>
      'Utiliser dans toutes les discussions';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Remplace aussi les fonds définis pour chaque discussion';

  @override
  String get themes_chatBackgroundHelp =>
      'Affiché dans les discussions qui n\'ont pas leur propre fond';

  @override
  String get themes_codeCopied => 'Code du thème copié';

  @override
  String get themes_copyCode => 'Copier le code du thème';

  @override
  String themes_copyName(String name) {
    return 'Copie de $name';
  }

  @override
  String get themes_create => 'Créer un thème';

  @override
  String get themes_customize => 'Personnaliser une copie';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Couleurs standard, suit le réglage Clair / Sombre';

  @override
  String themes_deleteConfirm(String name) {
    return 'Supprimer le thème « $name » ?';
  }

  @override
  String get themes_editTitle => 'Modifier le thème';

  @override
  String get themes_exportAll => 'Exporter mes thèmes';

  @override
  String get themes_exportFailed => 'Impossible d\'exporter les thèmes';

  @override
  String get themes_exportFile => 'Exporter vers un fichier';

  @override
  String get themes_hexColor => 'Couleur hexadécimale';

  @override
  String get themes_iconChanged => 'Modifiée';

  @override
  String get themes_iconPictureFailed => 'Impossible d\'utiliser cette image';

  @override
  String get themes_iconRepeater => 'Répéteurs';

  @override
  String get themes_iconReset => 'Utiliser l\'icône par défaut';

  @override
  String get themes_iconRoom => 'Salles';

  @override
  String get themes_iconSend => 'Bouton d\'envoi';

  @override
  String get themes_iconSensor => 'Capteurs';

  @override
  String get themes_iconUsePicture => 'Utiliser une image';

  @override
  String get themes_icons => 'Icônes';

  @override
  String get themes_iconsHelp =>
      'Touchez une icône pour la remplacer par une autre icône ou par votre propre image';

  @override
  String get themes_import => 'Importer un thème';

  @override
  String get themes_importFile => 'Importer depuis un fichier';

  @override
  String get themes_importFileNone => 'Aucun thème trouvé dans ce fichier';

  @override
  String themes_importFileResult(int count) {
    return '$count thèmes importés';
  }

  @override
  String get themes_importHint => 'Collez un code de thème';

  @override
  String get themes_importInvalid => 'Ce code de thème n\'est pas valide';

  @override
  String themes_imported(String name) {
    return 'Thème « $name » ajouté';
  }

  @override
  String get themes_lowContrast => 'L\'accent est difficile à voir sur ce fond';

  @override
  String get themes_mapMarkers => 'Marqueurs de la carte';

  @override
  String get themes_mapMarkersHelp =>
      'Remplacez les marqueurs des nœuds et le vôtre sur la carte';

  @override
  String get themes_myThemes => 'Mes thèmes';

  @override
  String get themes_myThemesEmpty =>
      'Créez votre propre thème en choisissant un fond et une couleur d\'accent.';

  @override
  String get themes_name => 'Nom';

  @override
  String get themes_nameRequired => 'Donnez un nom à votre thème';

  @override
  String get themes_newTitle => 'Nouveau thème';

  @override
  String get themes_pasteCode => 'Coller le code du thème';

  @override
  String get themes_preview => 'Aperçu';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'Quelqu\'un sur le réseau ce soir ?';

  @override
  String get themes_previewOutgoing => 'Fort et clair !';

  @override
  String get themes_previewSwitch => 'Notifications';

  @override
  String get themes_saveAndUse => 'Enregistrer et utiliser';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Thèmes';

  @override
  String get appSettings_holidayAnimations => 'Animations des messages de fête';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Chauves-souris, dinde, Père Noël ou feux d\'artifice quand quelqu\'un envoie des vœux de fête';

  @override
  String get themes_holidays => 'Fêtes';

  @override
  String get themes_holidayAutoSwitch => 'Changer automatiquement';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Utilise le thème de chaque fête de 17 jours avant jusqu\'au jour même';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Le thème $holiday est activé automatiquement. Votre propre thème reviendra après la fête.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Activé automatiquement';

  @override
  String get holidayGreeting_halloween =>
      'Joyeux Halloween|Joyeuse Halloween|Bon Halloween|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Joyeux Thanksgiving|Joyeuse Action de grâce|Joyeux Jour de l\'Action de grâce|Bon Thanksgiving|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Joyeux Noël|Joyeuses fêtes|Bon Noël|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Bonne année|Bonne et heureuse année|Happy New Year';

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
  String get appSettings_languagePtPt => 'Portugais (Portugal)';

  @override
  String get receivedImage_syntheticBadge => 'Reconstruite par IA';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Hors ligne · $name';
  }

  @override
  String get appBar_offline => 'Hors ligne';

  @override
  String get appBar_reconnecting => 'Reconnexion…';

  @override
  String get connectSheet_title => 'Connecter une radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Se reconnecter à $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Choisir une radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB ou TCP';

  @override
  String get connectSheet_stopReconnecting => 'Arrêter la reconnexion';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Impossible de joindre $name. Vérifiez qu\'elle est allumée et à proximité.';
  }

  @override
  String get chat_composerOffline =>
      'Connectez-vous à une radio pour envoyer des messages';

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
  String get chess_menuGames => 'Parties d\'échecs';

  @override
  String chess_menuGamesCount(int count) {
    return 'Parties d\'échecs ($count)';
  }

  @override
  String get chess_sheetTitle => 'Échecs';

  @override
  String get chess_sectionNewGame => 'Nouvelle partie';

  @override
  String get chess_sectionYourGames => 'Vos parties';

  @override
  String get chess_sectionInvites => 'Invitations ouvertes';

  @override
  String get chess_sectionLive => 'Parties en direct';

  @override
  String get chess_sectionFinished => 'Terminées';

  @override
  String get chess_newChallenge => 'Défier quelqu\'un';

  @override
  String get chess_newChallengeSubtitle =>
      'Choisissez une personne entendue récemment sur ce canal';

  @override
  String get chess_newOpenInvite => 'Publier une invitation ouverte';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Toute personne sur ce canal peut accepter';

  @override
  String get chess_emptyTitle => 'Aucune partie pour l\'instant';

  @override
  String get chess_emptySubtitle =>
      'Défiez quelqu\'un ou publiez une invitation ouverte. Tout le monde sur le canal peut regarder.';

  @override
  String chess_vs(String white, String black) {
    return '$white contre $black';
  }

  @override
  String get chess_unknownPlayer => 'Inconnu';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter a défié $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Votre invitation ouverte';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Vous avez défié $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Partie avec $name';
  }

  @override
  String get chess_rowStarting => 'En attente du début de la partie';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Coup $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name cherche un adversaire';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name vous a défié';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Temps par coup : $deadline';
  }

  @override
  String get chess_accept => 'Accepter';

  @override
  String get chess_decline => 'Refuser';

  @override
  String get chess_remove => 'Retirer';

  @override
  String get chess_cancelInvite => 'Annuler l\'invitation';

  @override
  String get chess_cancelInviteTitle => 'Annuler cette invitation ?';

  @override
  String get chess_sendFailed =>
      'Envoi impossible. Vérifiez la connexion à la radio.';

  @override
  String chess_challengeSent(String name) {
    return 'Défi envoyé à $name';
  }

  @override
  String get chess_inviteSent => 'Invitation ouverte publiée';

  @override
  String get chess_pickOpponent => 'Qui défier';

  @override
  String get chess_noRecentSenders =>
      'Personne n\'a publié sur ce canal récemment.';

  @override
  String get chess_deadlineLabel => 'Temps par coup';

  @override
  String get chess_deadlineNone => 'Sans limite';

  @override
  String get chess_deadline15m => '15 minutes';

  @override
  String get chess_deadline1h => '1 heure';

  @override
  String get chess_deadline6h => '6 heures';

  @override
  String get chess_deadline1d => '1 jour';

  @override
  String get chess_deadline3d => '3 jours';

  @override
  String get chess_colourLabel => 'Votre couleur';

  @override
  String get chess_colourRandom => 'Aléatoire';

  @override
  String get chess_colourWhite => 'Blancs';

  @override
  String get chess_colourBlack => 'Noirs';

  @override
  String get chess_sendChallenge => 'Envoyer le défi';

  @override
  String get chess_postInvite => 'Publier l\'invitation';

  @override
  String get chess_gameGone => 'Cette partie n\'est plus disponible.';

  @override
  String chess_playerYou(String name) {
    return '$name (vous)';
  }

  @override
  String get chess_toMoveChip => 'Au trait';

  @override
  String get chess_statusYourMove => 'À vous de jouer';

  @override
  String chess_statusWaiting(String name) {
    return 'En attente de $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name au trait';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '$time restant pour ce coup';
  }

  @override
  String get chess_statusOverdue => 'Le temps pour ce coup est écoulé';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name propose la nulle';
  }

  @override
  String get chess_statusUnknownPosition =>
      'L\'échiquier apparaîtra au prochain coup.';

  @override
  String get chess_statusUnverified =>
      'Joueurs pas encore confirmés. Demandez une mise à jour pour les vérifier.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Joueurs non confirmés : ce téléphone n\'a pas entendu l\'invitation.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Votre coup n\'est peut-être pas parti. Appuyez sur « Demander une mise à jour » pour le renvoyer.';

  @override
  String get chess_actionResign => 'Abandonner';

  @override
  String get chess_actionOfferDraw => 'Proposer la nulle';

  @override
  String get chess_actionAcceptDraw => 'Accepter la nulle';

  @override
  String get chess_actionClaimTimeout => 'Réclamer la victoire au temps';

  @override
  String get chess_actionNudge => 'Demander une mise à jour';

  @override
  String get chess_actionNudgeTooltip =>
      'Demander aux joueurs de renvoyer le dernier coup';

  @override
  String get chess_resignConfirmTitle => 'Abandonner cette partie ?';

  @override
  String get chess_resignConfirmBody => 'Votre adversaire gagne.';

  @override
  String get chess_movesTitle => 'Coups';

  @override
  String get chess_noMovesYet => 'Aucun coup pour l\'instant';

  @override
  String get chess_movesMissed => '(manqué)';

  @override
  String get chess_promoteTitle => 'Promouvoir en';

  @override
  String get chess_pieceQueen => 'Dame';

  @override
  String get chess_pieceRook => 'Tour';

  @override
  String get chess_pieceBishop => 'Fou';

  @override
  String get chess_pieceKnight => 'Cavalier';

  @override
  String get chess_pieceKing => 'Roi';

  @override
  String get chess_piecePawn => 'Pion';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square : $piece, blancs';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square : $piece, noirs';
  }

  @override
  String get chess_resultDraw => 'Nulle';

  @override
  String chess_resultWon(String name) {
    return '$name a gagné';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Échec et mat';

  @override
  String get chess_endResignation => 'Abandon';

  @override
  String get chess_endTimeout => 'Au temps';

  @override
  String get chess_endDrawAgreed => 'Nulle par accord';

  @override
  String get chess_endStalemate => 'Pat';

  @override
  String get chess_endInsufficient => 'Matériel insuffisant pour mater';

  @override
  String get chess_endFiftyMoves => 'Règle des 50 coups';

  @override
  String get chess_endRepetition => 'Répétition';

  @override
  String get chess_endCancelled => 'Invitation annulée';

  @override
  String get chess_endDeclined => 'Défi refusé';

  @override
  String get chess_endExpired => 'Invitation expirée';

  @override
  String get chess_endTaken => 'Quelqu\'un d\'autre a accepté avant';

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
    return '$days j $hours h';
  }

  @override
  String get chess_notificationSender => 'Échecs';

  @override
  String chess_notifyChallenge(String name) {
    return '$name vous a défié à une partie';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name a accepté votre partie';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name a accepté votre partie. Vous jouez les blancs, à vous de jouer.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name a refusé votre défi';
  }

  @override
  String get chess_notifyTaken =>
      'Quelqu\'un d\'autre a accepté cette partie avant';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Votre partie a commencé. Vous jouez les blancs, à vous de jouer.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name a joué $move. À vous de jouer.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Votre partie avec $name est terminée';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name a abandonné. Vous gagnez.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name propose la nulle';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name a accepté la nulle';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name a réclamé la victoire au temps';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name a commencé une partie d\'échecs avec $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name a joué $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name a abandonné';
  }

  @override
  String get chess_noticeWatch => 'Regarder';

  @override
  String get appSettings_gameNotices => 'Annonces de parties dans les canaux';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Affiche les parties d\'échecs dans le canal. Vous pouvez les masquer pour un canal dans son menu. Les masquer n\'arrête pas la partie.';

  @override
  String get channels_gameNotices => 'Annonces de parties';

  @override
  String get channels_gameNoticesShown => 'Affichées dans ce canal';

  @override
  String get channels_gameNoticesHidden => 'Masquées dans ce canal';

  @override
  String get channels_gameNoticesDefault => 'Réglage de l\'application';

  @override
  String get chess_moveConfirmTitle => 'Jouer ce coup ?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Voulez-vous vraiment jouer $move ?';
  }

  @override
  String get chess_moveConfirmPlay => 'Jouer le coup';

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
