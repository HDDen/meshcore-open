// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Contactos';

  @override
  String get nav_channels => 'Canales';

  @override
  String get nav_map => 'Mapa';

  @override
  String get common_cancel => 'Cancelar';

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
  String get backupRestore_title => 'Copia de seguridad y restauración';

  @override
  String get backupRestore_subtitle =>
      'Guarda o restaura los datos de la app y los ajustes de la radio';

  @override
  String get backupRestore_import => 'Importar';

  @override
  String get backupRestore_selectImportFile => 'Importar archivo';

  @override
  String get backupRestore_password => 'Contraseña (opcional)';

  @override
  String get backupRestore_items =>
      'Elementos de la copia de seguridad y restauración';

  @override
  String get backupRestore_locationSettings => 'Ajustes de ubicación';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Clave privada (sensible)';

  @override
  String get backupRestore_ipfsKey => 'Clave de API de IPFS (sensible)';

  @override
  String get backupRestore_stadiaMapKey =>
      'Clave de API de Stadia Maps (sensible)';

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
  String get common_ok => 'Aceptar';

  @override
  String get common_connect => 'Conectar';

  @override
  String get common_unknownDevice => 'Dispositivo Desconocido';

  @override
  String get common_save => 'Guardar';

  @override
  String get common_delete => 'Eliminar';

  @override
  String get common_deleteAll => 'Eliminar todo';

  @override
  String get common_close => 'Cerrar';

  @override
  String get common_done => 'Hecho';

  @override
  String get common_edit => 'Editar';

  @override
  String get common_add => 'Añadir';

  @override
  String get common_settings => 'Configuración';

  @override
  String get common_disconnect => 'Desconectar';

  @override
  String get common_connected => 'Conectado';

  @override
  String get common_disconnected => 'Desconectado';

  @override
  String get common_create => 'Crear';

  @override
  String get common_continue => 'Continuar';

  @override
  String get common_share => 'Compartir';

  @override
  String get common_copy => 'Copiar';

  @override
  String get common_retry => 'Reintentar';

  @override
  String get common_hide => 'Ocultar';

  @override
  String get common_remove => 'Eliminar';

  @override
  String get common_enable => 'Activar';

  @override
  String get common_disable => 'Desactivar';

  @override
  String get common_undo => 'Deshacer';

  @override
  String get messageStatus_sent => 'Enviado';

  @override
  String get messageStatus_delivered => 'Entregado';

  @override
  String get messageStatus_pending => 'Enviando';

  @override
  String get messageStatus_failed => 'No se pudo enviar';

  @override
  String get messageStatus_repeated => 'Repetición escuchada';

  @override
  String get messageStatus_failedChannel =>
      'Tu radio no pudo enviar este mensaje.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Aún no se ha escuchado a través de suficientes repetidores. Reenviado $resends de $maxResends veces.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Enviado, pero solo se ha recibido de vuelta a través de $hops de $required repetidores. Puede que haya llegado más lejos de lo que tu radio puede oír.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Enviado. Los canales no confirman la entrega, así que esto solo significa que tu radio lo ha enviado.';

  @override
  String get messageStatus_sentDirect =>
      'Enviado. Esperando la confirmación del contacto.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: 'una vez',
    );
    return 'Escuchado $_temp0. Los repetidores cercanos lo han reenviado.';
  }

  @override
  String get common_reboot => 'Reiniciar';

  @override
  String get common_loading => 'Cargando...';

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
  String get common_autoRefresh => 'Actualización automática';

  @override
  String get common_interval => 'Intervalo';

  @override
  String get common_default => 'Predeterminado';

  @override
  String get common_clear => 'Borrar';

  @override
  String get common_send => 'Enviar';

  @override
  String get common_apply => 'Aplicar';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Establecer conexión a través de TCP';

  @override
  String get tcpHostLabel => 'Dirección IP';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Puerto';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Ingrese la dirección y conéctese.';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Conectándose a $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Se requiere la dirección IP.';

  @override
  String get tcpErrorPortInvalid => 'El puerto debe estar entre 1 y 65535.';

  @override
  String get tcpErrorUnsupported =>
      'El protocolo de transporte TCP no está soportado en esta plataforma.';

  @override
  String get tcpErrorTimedOut => 'La conexión TCP ha caducado.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Error en la conexión TCP: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Últimas conexiones';

  @override
  String get tcpBookmarksSetName => 'Asignar nombre al marcador';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Cuando se marca como favorito, no se elimina del historial de conexiones';

  @override
  String get usbScreenTitle => 'Conecte mediante USB';

  @override
  String get usbScreenSubtitle =>
      'Seleccione un dispositivo serie detectado y conéctese directamente a su nodo MeshCore.';

  @override
  String get usbScreenStatus => 'Seleccione un dispositivo USB';

  @override
  String get usbScreenNote =>
      'La comunicación serial a través de USB está activa en dispositivos Android compatibles y en plataformas de escritorio.';

  @override
  String get usbScreenEmptyState =>
      'No se encontraron dispositivos USB. Conecte uno y vuelva a intentar.';

  @override
  String get usbErrorPermissionDenied =>
      'Se denegó el permiso de acceso a través de USB.';

  @override
  String get usbErrorDeviceMissing =>
      'El dispositivo USB seleccionado ya no está disponible.';

  @override
  String get usbErrorInvalidPort => 'Seleccione un dispositivo USB válido.';

  @override
  String get usbErrorBusy =>
      'Ya se ha iniciado una solicitud de conexión USB adicional.';

  @override
  String get usbErrorNotConnected => 'No hay ningún dispositivo USB conectado.';

  @override
  String get usbErrorOpenFailed =>
      'No se pudo abrir el dispositivo USB seleccionado.';

  @override
  String get usbErrorConnectFailed =>
      'No se pudo conectar con el dispositivo USB seleccionado.';

  @override
  String get usbErrorUnsupported =>
      'La comunicación serial a través de USB no está soportada en esta plataforma.';

  @override
  String get usbErrorAlreadyActive => 'La conexión USB ya está activa.';

  @override
  String get usbErrorNoDeviceSelected =>
      'No se ha seleccionado ningún dispositivo USB.';

  @override
  String get usbErrorPortClosed => 'La conexión USB no está activa.';

  @override
  String get usbErrorConnectTimedOut =>
      'La conexión ha caducado. Asegúrese de que el dispositivo tenga el firmware USB Companion.';

  @override
  String get usbFallbackDeviceName => 'Dispositivo Web Serial';

  @override
  String get usbStatus_notConnected => 'Seleccione un dispositivo USB';

  @override
  String get usbStatus_connecting => 'Conectándose al dispositivo USB...';

  @override
  String get usbStatus_searching => 'Buscando dispositivos USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Error al conectar mediante USB: $error';
  }

  @override
  String get scanner_scanning => 'Escaneando dispositivos...';

  @override
  String get scanner_connecting => 'Conectando...';

  @override
  String get scanner_disconnecting => 'Desconectando...';

  @override
  String get scanner_notConnected => 'No conectado';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Conectado a $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Buscando dispositivos MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Pulsa Escanear para encontrar dispositivos MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Error de conexión: $error';
  }

  @override
  String get scanner_stop => 'Detener';

  @override
  String get scanner_scan => 'Escanear';

  @override
  String get scanner_bluetoothOff => 'Bluetooth está desactivado.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Por favor, active el Bluetooth para escanear dispositivos.';

  @override
  String get scanner_chromeRequired => 'Navegador Chrome requerido';

  @override
  String get scanner_chromeRequiredMessage =>
      'Esta aplicación web requiere Google Chrome o un navegador basado en Chromium para el soporte de Bluetooth.';

  @override
  String get scanner_enableBluetooth => 'Habilitar Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'La funcionalidad Bluetooth no está disponible en el navegador. Conéctese mediante USB en su lugar.';

  @override
  String get device_quickSwitch => 'Cambiar rápidamente';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Configuración';

  @override
  String get settings_deviceInfo => 'Información del dispositivo';

  @override
  String get settings_appSettings => 'Configuración de la App';

  @override
  String get settings_appSettingsSubtitle =>
      'Notificaciones, mensajes y preferencias de mapa';

  @override
  String get settings_nodeSettings => 'Configuración del Nodo';

  @override
  String get settings_nodeName => 'Nombre del nodo';

  @override
  String get settings_nodeNameNotSet => 'No está configurado';

  @override
  String get settings_nodeNameHint => 'Introducir nombre de nodo';

  @override
  String get settings_nodeNameUpdated => 'Nombre actualizado';

  @override
  String get settings_radioSettings => 'Configuración de Radio';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frecuencia, potencia, factor de dispersión';

  @override
  String get settings_radioSettingsUpdated => 'Ajustes de radio actualizados';

  @override
  String get settings_regionSettings => 'Regiones';

  @override
  String get settings_regionSettingsSubtitle =>
      'Gestionar las regiones guardadas';

  @override
  String get settings_regionEmptyExplanation =>
      'Las regiones limitan los mensajes Flood a los repetidores de una zona. Obténlas de los repetidores cercanos o añade una por su nombre.';

  @override
  String get settings_regionFetchFromRepeaters => 'Obtener de repetidores';

  @override
  String get settings_regionDefault => 'Región predeterminada';

  @override
  String get settings_regionDefaultSubtitle =>
      'Se usa en los canales sin región propia';

  @override
  String get settings_regionDefaultNone => 'Ninguna';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Predeterminada de la radio ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Sin región (sin ámbito)';

  @override
  String get settings_regionRadioDefault => 'Región predeterminada de la radio';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Guardada en la radio. Los Flood enviados sin región la usan, desde esta app y desde cualquier otra app conectada a la radio.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Región predeterminada de la radio actualizada';

  @override
  String get settings_regionRadioDefaultFailed =>
      'No se pudo actualizar la región predeterminada de la radio';

  @override
  String get settings_regionManagement_screenTitle => 'Gestión de regiones';

  @override
  String get settings_regionNameHint => 'Introduce el nombre de la región';

  @override
  String get settings_regionAddRegion => 'Añadir región';

  @override
  String get settings_regionFetchRegions =>
      'Solicitar regiones a los repetidores';

  @override
  String get settings_regionFetchRegionsFail => 'No se han encontrado regiones';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Esta región ya está añadida';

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
  String get settings_regionName => 'Nombre de la región';

  @override
  String get settings_regionDeleted => 'Región eliminada';

  @override
  String get settings_deleteRegion => 'Eliminar región';

  @override
  String settings_deleteRegionConfirm(String region) {
    return '¿Eliminar \"$region\" de la lista de regiones?';
  }

  @override
  String get settings_location => 'Ubicación';

  @override
  String get settings_locationSubtitle => 'Coordenadas GPS';

  @override
  String get settings_locationUpdated =>
      'Ubicación y configuración de GPS actualizadas';

  @override
  String get settings_locationBothRequired =>
      'Introduzca tanto la latitud como la longitud.';

  @override
  String get settings_locationInvalid => 'Latitud o longitud no válidas.';

  @override
  String get settings_locationGPSEnable => 'Habilitar GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Habilita la actualización automática de la ubicación mediante GPS.';

  @override
  String get settings_locationIntervalSec => 'Intervalo para GPS (Segundos)';

  @override
  String get settings_locationIntervalInvalid =>
      'El intervalo debe ser de al menos 60 segundos y menor que 86400 segundos.';

  @override
  String get settings_latitude => 'Latitud';

  @override
  String get settings_longitude => 'Longitud';

  @override
  String get settings_contactSettings => 'Configuración de contacto';

  @override
  String get settings_contactSettingsSubtitle =>
      'Configuración de cómo se agregan los contactos.';

  @override
  String get settings_privacyMode => 'Modo de privacidad';

  @override
  String get settings_privacyModeSubtitle =>
      'Ocultar nombre/ubicación en anuncios';

  @override
  String get settings_privacyModeToggle =>
      'Activar el modo de privacidad para ocultar tu nombre y ubicación en los anuncios.';

  @override
  String get settings_privacyModeEnabled => 'Modo de privacidad activado';

  @override
  String get settings_privacyModeDisabled => 'Modo de privacidad desactivado';

  @override
  String get settings_privacy => 'Configuración de privacidad';

  @override
  String get settings_privacySubtitle =>
      'Controlar qué información se comparte.';

  @override
  String get settings_privacySettingsDescription =>
      'Elige qué información comparte tu dispositivo con otros.';

  @override
  String get settings_denyAll => 'Denegar todo';

  @override
  String get settings_allowByContact => 'Solo los contactos que yo permita';

  @override
  String get settings_allowAll => 'Permitir todo';

  @override
  String get settings_telemetryBaseMode => 'Modo base de telemetría';

  @override
  String get settings_telemetryLocationMode =>
      'Modo de ubicación de telemetría';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Modo de entorno de telemetría';

  @override
  String get settings_telemetryPerContactHint =>
      'Para permitir un contacto, abre su chat y elige Configuración de contacto en el menú.';

  @override
  String get settings_advertLocation => 'Ubicación de anuncio';

  @override
  String get settings_advertLocationSubtitle => 'Incluir ubicación en anuncio';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Anuncio de cero saltos automático al actualizar GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Cuando cambie la ubicación GPS, enviar un anuncio de cero saltos (requiere ubicación en anuncio).';

  @override
  String get settings_multiAck => 'Múltiples respuestas de confirmación';

  @override
  String get settings_multiAckSubtitle =>
      'Enviar confirmaciones adicionales para mejorar la entrega; usa más tiempo de emisión';

  @override
  String get settings_telemetryModeUpdated => 'Modo de telemetría actualizado';

  @override
  String get settings_actions => 'Acciones';

  @override
  String get settings_export => 'Exportar';

  @override
  String get settings_exportSubtitle =>
      'Exportar contactos y repetidores como GPX';

  @override
  String get settings_deleteAllPaths => 'Eliminar todas las rutas';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Borrar todos los datos de ruta locales de los contactos. Las rutas en el nodo no se verán afectadas.';

  @override
  String get settings_sendAdvertisement => 'Enviar anuncio';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Difundir la presencia ahora';

  @override
  String get settings_advertisementSent => 'Anuncio enviado';

  @override
  String get settings_syncTime => 'Sincronizar hora';

  @override
  String get settings_syncTimeSubtitle =>
      'Establecer la hora del dispositivo con la del teléfono';

  @override
  String get settings_timeSynchronized => 'Hora sincronizada';

  @override
  String get settings_refreshContacts => 'Actualizar contactos';

  @override
  String get settings_refreshContactsSubtitle =>
      'Recargar lista de contactos del dispositivo';

  @override
  String get settings_rebootDevice => 'Reiniciar dispositivo';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Reiniciar el dispositivo MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      '¿Está seguro de que desea reiniciar el dispositivo? Se desconectará.';

  @override
  String get settings_debug => 'Depuración';

  @override
  String get settings_companionDebugLog =>
      'Registro de depuración del compañero';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Comandos, respuestas y datos brutos para protocolos BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Registro de Depuración de la App';

  @override
  String get settings_appDebugLogSubtitle =>
      'Mensajes de depuración de la aplicación';

  @override
  String get settings_about => 'Acerca de';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) v$version';
  }

  @override
  String get settings_aboutLegalese => 'Proyecto MeshCore Open Source 2026';

  @override
  String get settings_aboutDescription =>
      'Un cliente Flutter de código abierto para dispositivos MeshCore de malla LoRa.';

  @override
  String get settings_aboutModDescription =>
      'La modificación «Advanced» se basa en el meshcore_open original e incorpora cambios propuestos en el repositorio de la aplicación original o específicos del área de uso y, por tanto, no presentados como pull requests.';

  @override
  String get settings_aboutModLink =>
      'Versiones en Github: \nhttps://github.com/HDDen/meshcore-open/releases \nGrupo de la modificación en Telegram: \nhttps://t.me/mcoadvanced \nSitio web de la modificación: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Datos de elevación LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Nombre';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'Nombre de la placa';

  @override
  String get settings_infoStatus => 'Estado';

  @override
  String get settings_infoBattery => 'Batería';

  @override
  String get settings_infoPublicKey => 'Clave pública';

  @override
  String get settings_infoContactsCount => 'Número de contactos';

  @override
  String get settings_infoChannelCount => 'Número de canales';

  @override
  String get settings_infoFirmware => 'Versión del firmware';

  @override
  String get settings_presets => 'Preajustes';

  @override
  String get settings_presetCustom => 'Personalizado';

  @override
  String get settings_radioMatchWarning =>
      'Todos los nodos con los que hablas deben usar la misma frecuencia, ancho de banda y SF. La tasa de codificación (CR) puede ser distinta.';

  @override
  String get settings_frequency => 'Frecuencia (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid => 'Frecuencia inválida (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Ancho de banda';

  @override
  String get settings_spreadingFactor => 'Factor de dispersión';

  @override
  String get settings_codingRate => 'Tasa de codificación';

  @override
  String get settings_txPower => 'Potencia TX (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min a $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Potencia de TX inválida (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Repetición fuera de la red';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frecuencia fijada en $freq MHz para la repetición sin conexión';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Permita que este dispositivo repita los paquetes de red para otros usuarios.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'La repetición fuera de la red requiere una frecuencia de 433, 869.495 o 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Error: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle => 'Retardo de reenvío manual';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'También afecta al mecanismo interno para eliminar renderizados duplicados de mensajes salientes';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Limitar el payload saliente de canales, bytes';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'El límite tiene en cuenta el texto del mensaje más el nombre del remitente. Se ha observado que, cuando un mensaje supera cierto número de bytes, las confirmaciones de repetición de paquetes dejan de transmitirse. Esto se nota especialmente con conexiones BLE. El umbral aproximado en el que las confirmaciones aún funcionan es de 139 bytes. Para TCP/USB, este límite es de ~150 bytes.';

  @override
  String get settings_quickAnswersTitle => 'Respuestas rápidas';

  @override
  String get settings_quickAnswersSubtitle =>
      'Una lista de frases disponibles para seleccionar como respuestas rápidas. Se asignan a contactos/canales en sus ajustes.';

  @override
  String get settings_quickAnswersAddText => 'Introduce tu texto';

  @override
  String get settings_quickAnswersEditText => 'Editar respuesta';

  @override
  String get settings_quickAnswersSelect => 'Activar estas respuestas';

  @override
  String get settings_quickAnswersExists => 'Ya existe';

  @override
  String get settings_quickAnswersNotAdded =>
      '¡Aún no has añadido respuestas rápidas para este chat!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Enviar al seleccionar';

  @override
  String get appSettings_title => 'Configuración de la App';

  @override
  String get appSettings_appearance => 'Apariencia';

  @override
  String get appSettings_theme => 'Tema';

  @override
  String get appSettings_themeSystem => 'Valor predeterminado del sistema';

  @override
  String get appSettings_themeLight => 'Claro';

  @override
  String get appSettings_themeDark => 'Oscuro';

  @override
  String get appSettings_language => 'Idioma';

  @override
  String get appSettings_languageSystem => 'Predeterminado del sistema';

  @override
  String get appSettings_languageEn => 'Inglés';

  @override
  String get appSettings_languageFr => 'Francés';

  @override
  String get appSettings_languageEs => 'Español';

  @override
  String get appSettings_languageDe => 'Alemán';

  @override
  String get appSettings_languagePl => 'Polaco';

  @override
  String get appSettings_languageSl => 'Esloveno';

  @override
  String get appSettings_languagePt => 'Portugués (Brasil)';

  @override
  String get appSettings_languageIt => 'Italiano';

  @override
  String get appSettings_languageZh => 'Chino';

  @override
  String get appSettings_languageSv => 'Sueco';

  @override
  String get appSettings_languageNl => 'Neerlandés';

  @override
  String get appSettings_languageSk => 'Eslovaco';

  @override
  String get appSettings_languageBg => 'Búlgaro';

  @override
  String get appSettings_languageRu => 'Ruso';

  @override
  String get appSettings_languageUk => 'Ucraniano';

  @override
  String get repeater_pathHashModeOption0 => '1 byte';

  @override
  String get repeater_pathHashModeOption1 => '2 bytes';

  @override
  String get repeater_pathHashModeOption2 => '3 bytes';

  @override
  String get repeater_pathHashModeOption3 => '4 bytes';

  @override
  String get appSettings_enableMessageTracing =>
      'Habilitar seguimiento de mensajes';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Mostrar metadatos detallados de enrutamiento y tiempo para los mensajes';

  @override
  String get appSettings_enableTimeSeconds =>
      'Mostrar segundos en la información del mensaje';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Mostrar botón para ocultar el teclado';

  @override
  String get settings_pathHashModeHelper =>
      'Tamaño de cada ID de nodo registrado en la ruta de los paquetes Flood que envía esta radio: 1 byte (256 IDs, hasta 64 saltos), 2 bytes (65.000 IDs, hasta 32 saltos), 3 bytes (16 millones de IDs, hasta 21 saltos). Los IDs más grandes reducen las colisiones, pero los repetidores con un firmware anterior a la v1.14 descartan los paquetes con IDs de 2 o 3 bytes.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Requiere el firmware $version o posterior';
  }

  @override
  String get appSettings_channelMinHops =>
      'Reenviar los mensajes de canal hasta que pasen por suficientes repetidores';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Si tu mensaje no se escucha de vuelta a través de suficientes repetidores, envíalo otra vez. Usa más tiempo de emisión.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Saltos requeridos: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return 'Reenviar hasta $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Contar también repetidores cercanos distintos';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Repetidores cercanos requeridos: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repetidores cercanos distintos',
      one: '1 repetidor cercano',
    );
    return 'Considerar el mensaje como enviado cuando $_temp0 lo repitan, aunque no oigas que avance más.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Región junto al número de saltos';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Mostrar la región de un mensaje de canal en la misma línea que su número de saltos en lugar de debajo.';

  @override
  String get appSettings_notifications => 'Notificaciones';

  @override
  String get appSettings_enableNotifications => 'Habilitar notificaciones';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Recibir notificaciones para mensajes y anuncios';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Permiso de notificación denegado';

  @override
  String get appSettings_notificationsEnabled => 'Notificaciones activadas';

  @override
  String get appSettings_notificationsDisabled => 'Notificaciones desactivadas';

  @override
  String get appSettings_messageNotifications => 'Notificaciones de mensajes';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Mostrar notificación al recibir nuevos mensajes';

  @override
  String get appSettings_batteryOptimization => 'Actividad en segundo plano';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Establece MeshCore Open en \"No optimizar\" en los ajustes de batería para que los mensajes sigan llegando en segundo plano';

  @override
  String get appSettings_channelMessageNotifications =>
      'Notificaciones de mensajes del canal';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Mostrar notificación al recibir mensajes del canal';

  @override
  String get appSettings_advertisementNotifications =>
      'Notificaciones de anuncios';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Mostrar notificación cuando se descubren nuevos nodos';

  @override
  String get appSettings_messaging => 'Mensajería';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Borrar ruta al máximo de reintentos';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Restablecer la ruta de contacto después de 5 intentos de envío fallidos';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Las rutas se borrarán después de 5 intentos fallidos.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Las rutas no se eliminarán automáticamente.';

  @override
  String get appSettings_autoRouteRotation => 'Rotación automática de rutas';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Alternar entre las mejores rutas y el modo Flood';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Rotación de ruta automática habilitada';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Rotación de ruta automática desactivada';

  @override
  String get appSettings_maxRouteWeight => 'Peso máximo permitido para la ruta';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Peso máximo que una ruta puede acumular gracias a entregas exitosas.';

  @override
  String get appSettings_initialRouteWeight => 'Peso inicial de la ruta';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Peso inicial para rutas recién descubiertas';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Incremento de peso para el éxito';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Peso añadido a una ruta después de una entrega exitosa.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Reducción del peso asociado al fallo';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Peso retirado de una ruta después de un intento de entrega fallido.';

  @override
  String get appSettings_maxMessageRetries =>
      'Número máximo de reintentos de envío de mensajes';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Número de intentos de reintento antes de marcar un mensaje como fallido.';

  @override
  String get appSettings_battery => 'Batería';

  @override
  String get appSettings_batteryChemistry => 'Química de la batería';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Configurar por dispositivo ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Conéctate a un dispositivo para elegir';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2 V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2 V)';

  @override
  String get appSettings_mapDisplay => 'Visualización del mapa';

  @override
  String get appSettings_showRepeaters => 'Mostrar repetidores';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Mostrar nodos de repetidor en el mapa';

  @override
  String get appSettings_showChatNodes => 'Mostrar nodos de chat';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Mostrar nodos de chat en el mapa';

  @override
  String get appSettings_showOtherNodes => 'Mostrar otros nodos';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Mostrar otros tipos de nodo en el mapa';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Filtro de tiempo';

  @override
  String get appSettings_timeFilterShowAll => 'Mostrar todos los nodos';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Mostrar nodos de las últimas $hours horas';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtro de tiempo del mapa';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Mostrar nodos descubiertos dentro de:';

  @override
  String get appSettings_allTime => 'Todo el tiempo';

  @override
  String get appSettings_lastHour => 'Última hora';

  @override
  String get appSettings_last6Hours => 'Últimas 6 horas';

  @override
  String get appSettings_last24Hours => 'Últimas 24 horas';

  @override
  String get appSettings_lastWeek => 'Última semana';

  @override
  String get appSettings_rasterTileSource => 'Fuente de teselas ráster';

  @override
  String get appSettings_stadiaEndpoint => 'Punto de acceso de Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Clave API de Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Obligatorio para usar Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configurado: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Introduce tu clave API de Stadia Maps. La aplicación la usa para solicitar teselas ráster.';

  @override
  String get appSettings_offlineMapCache => 'Caché de mapa sin conexión';

  @override
  String get appSettings_unitsTitle => 'Unidades';

  @override
  String get appSettings_unitsMetric => 'Métrico (m/km)';

  @override
  String get appSettings_unitsImperial => 'Imperial (pies/millas)';

  @override
  String get appSettings_noAreaSelected => 'No se ha seleccionado ningún área';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Área seleccionada (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Depuración';

  @override
  String get appSettings_appDebugLogging => 'Registro de Depuración de la App';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Registrar mensajes de depuración de la app para solucionar problemas';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Registro de depuración de la aplicación habilitado';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'El registro de depuración de la aplicación está desactivado';

  @override
  String get contacts_title => 'Contactos';

  @override
  String get contacts_noContacts => 'Aún no hay contactos.';

  @override
  String get contacts_contactsWillAppear =>
      'Los contactos aparecerán cuando los dispositivos anuncien.';

  @override
  String get contacts_unread => 'No leído';

  @override
  String get contacts_searchContactsNoNumber => 'Buscar contactos...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Buscar $number$str contactos...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Buscar $number$str favoritos...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Buscar $number$str usuarios...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Buscar $number$str repetidores...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Buscar $number$str servidores de sala...';
  }

  @override
  String get contacts_noUnreadContacts => 'No hay contactos sin leer';

  @override
  String get contacts_noContactsFound =>
      'No se encontraron contactos ni grupos.';

  @override
  String get contacts_storageFull =>
      'El almacenamiento de contactos del nodo está lleno. No se pueden añadir nodos nuevos hasta que se eliminen contactos.';

  @override
  String get contacts_deleteContact => 'Eliminar contacto';

  @override
  String contacts_removeConfirm(String contactName) {
    return '¿Eliminar $contactName de los contactos?';
  }

  @override
  String get contacts_removeFromContacts => 'Quitar de contactos';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName pasará a Contactos descubiertos. Se eliminará el historial del chat.';
  }

  @override
  String get contacts_keepChatHistory => 'Conservar el historial del chat';

  @override
  String get contacts_remove => 'Eliminar';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Descubiertos cercanos ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Los nodos que tu radio oye pero que aún no has añadido aparecen en Contactos descubiertos';

  @override
  String get contacts_manageRepeater => 'Gestionar repetidor';

  @override
  String get contacts_requestRegions => 'Solicitar regiones';

  @override
  String get contacts_manageRoom => 'Gestionar servidor de sala';

  @override
  String get contacts_roomLogin => 'Inicio de sesión en sala';

  @override
  String get contacts_openChat => 'Abrir chat';

  @override
  String get contacts_editGroup => 'Editar grupo';

  @override
  String get contacts_deleteGroup => 'Eliminar grupo';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return '¿Eliminar \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Nuevo Grupo';

  @override
  String get contacts_newGroupDescription =>
      'Agrupa canales/contactos en una carpeta';

  @override
  String get contacts_moreOptions => 'Más opciones';

  @override
  String get contacts_searchOpen => 'Buscar contactos';

  @override
  String get contacts_searchClose => 'Cerrar búsqueda';

  @override
  String get contacts_groupName => 'Nombre del grupo';

  @override
  String get contacts_groupNameRequired => 'El nombre del grupo es obligatorio';

  @override
  String get contacts_groupNameReserved =>
      'Este nombre de grupo está reservado';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'El grupo \"$name\" ya existe';
  }

  @override
  String get contacts_filterContacts => 'Filtrar contactos...';

  @override
  String get contacts_noContactsMatchFilter =>
      'No hay contactos que coincidan con tu filtro';

  @override
  String get contacts_noMembers => 'Sin miembros';

  @override
  String get contacts_lastSeenNow => 'recientemente';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 hora';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours horas';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 día';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days días';
  }

  @override
  String get contact_info => 'Información de contacto';

  @override
  String get contact_settings => 'Configuración de contacto';

  @override
  String get contact_telemetry => 'Telemetría';

  @override
  String get contact_lastSeen => 'Visto por última vez';

  @override
  String get contact_clearChat => 'Borrar chat';

  @override
  String get contact_clearChatConfirm => '¿Eliminar los mensajes del chat?';

  @override
  String get contact_teleBase => 'Base de Telemetría';

  @override
  String get contact_teleBaseSubtitle =>
      'Permitir el intercambio de nivel de batería y telemetría básica';

  @override
  String get contact_teleLoc => 'Ubicación de telemetría';

  @override
  String get contact_teleLocSubtitle =>
      'Permitir el intercambio de datos de ubicación';

  @override
  String get contact_teleEnv => 'Entorno de Telemetría';

  @override
  String get contact_teleEnvSubtitle =>
      'Permitir el intercambio de datos de sensores de entorno';

  @override
  String get channels_title => 'Canales';

  @override
  String get channels_noChannelsConfigured => 'No se han configurado canales';

  @override
  String get channels_addPublicChannel => 'Añadir Canal Público';

  @override
  String get channels_searchChannels => 'Buscar canales...';

  @override
  String get channels_noChannelsFound => 'No se encontraron canales';

  @override
  String channels_channelIndex(int index) {
    return 'Canal $index';
  }

  @override
  String get channels_public => 'Público';

  @override
  String channels_via(String path) {
    return 'vía $path';
  }

  @override
  String get channels_private => 'Privado';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Unirse a una existente';

  @override
  String get channels_addSectionCreate => 'Crear una nueva';

  @override
  String get channels_dragToReorder => 'Arrastra para reordenar';

  @override
  String get channels_editChannel => 'Editar canal';

  @override
  String get channels_muteChannel => 'Silenciar, excepto menciones';

  @override
  String get channels_unmuteChannel => 'Reactivar notificaciones del canal';

  @override
  String get channels_deleteChannel => 'Eliminar canal';

  @override
  String channels_deleteChannelConfirm(String name) {
    return '¿Eliminar \"$name\"? Esto no se puede deshacer.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'No se pudo eliminar el canal \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Canal \"$name\" eliminado';
  }

  @override
  String get channels_addChannel => 'Añadir Canal';

  @override
  String get channels_channelIndexLabel => 'Índice de Canal';

  @override
  String get channels_channelName => 'Nombre del canal';

  @override
  String get channels_usePublicChannel => 'Usar Canal Público';

  @override
  String get channels_standardPublicPsk => 'PSK estándar público';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Generar PSK aleatorio';

  @override
  String get channels_enterChannelName =>
      'Por favor, introduce un nombre de canal';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK debe ser de 32 caracteres hexadecimales.';

  @override
  String channels_channelAdded(String name) {
    return 'Canal \"$name\" añadido';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Editar Canal $index';
  }

  @override
  String get channels_smazCompression => 'Compresión SMAZ';

  @override
  String get channels_cyr2latCompression => 'Compresión Cyr2Lat';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Reemplaza algunos caracteres cirílicos con caracteres latinos al enviar.';

  @override
  String get channels_mcotxtCompression => 'Compresión MCOtxt';

  @override
  String get channels_cyr2latSettingsHeading => 'Configuración de Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Lista de sustituciones';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Editar la configuración JSON de sustitución de caracteres';

  @override
  String get channels_cyr2latSettingsDialogHint => 'Mapa JSON de sustituciones';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON incorrecto: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Canal \"$name\" actualizado';
  }

  @override
  String get channels_changeWidgetColor => 'Color del widget';

  @override
  String get channels_changeWidgetTextColor => 'Color del texto del widget';

  @override
  String get channels_changeGroupEmpty => 'Aquí no hay nada por ahora';

  @override
  String get channels_allowOrderingInGroup =>
      'Permitir ordenar canales dentro del grupo';

  @override
  String get settings_cyr2latProfileAdd => 'Añadir perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nombre del perfil';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'El nombre del perfil no puede estar vacío';

  @override
  String get settings_cyr2latProfileAdded => 'Perfil añadido correctamente';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Perfil actualizado correctamente';

  @override
  String get settings_cyr2latProfileEdit => 'Editar perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Eliminar perfil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Perfil eliminado correctamente';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return '¿Está seguro de que desea eliminar el perfil \"$name\"?';
  }

  @override
  String get settings_mcmpTextLimit => 'Límite de pegado de texto MCMP';

  @override
  String get settings_sendingDelayForCancellation =>
      'Retardo de envío para cancelación';

  @override
  String get settings_useSendingDelay => 'Usar retardo de envío';

  @override
  String get chat_cancelSend => 'cancelar envío';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Considerar los mensajes de estos canales como entregados con seguridad';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Los mensajes a los canales indicados se envían sin esperar la confirmación del nodo y sin reintentos.';

  @override
  String get channels_publicChannelAdded => 'Canal público añadido';

  @override
  String get channels_sortBy => 'Ordenar por';

  @override
  String get channels_sortManual => 'Manual';

  @override
  String get channels_sortAZ => 'De la A a la Z';

  @override
  String get channels_sortLatestMessages => 'Últimos mensajes';

  @override
  String get channels_sortUnread => 'Sin leer';

  @override
  String get channels_createPrivateChannel => 'Crear un Canal Privado';

  @override
  String get channels_createPrivateChannelDesc =>
      'Cifrado con una clave secreta.';

  @override
  String get channels_joinPrivateChannel => 'Únete a un Canal Privado';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Introducir manualmente una clave secreta.';

  @override
  String get channels_joinPublicChannel => 'Únete al Canal Público';

  @override
  String get channels_joinPublicChannelDesc =>
      'Cualquiera puede unirse a este canal.';

  @override
  String get channels_joinHashtagChannel => 'Únete a un Canal con Hashtag';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Cualquiera puede unirse a los canales de hashtag.';

  @override
  String get channels_scanQrCode => 'Escanear un Código QR';

  @override
  String get channels_scanQrCodeComingSoon => 'Próximamente';

  @override
  String get channels_enterHashtag => 'Introducir hashtag';

  @override
  String get channels_hashtagHint => 'ej. #equipo';

  @override
  String get channels_hashtagMcoaHint =>
      'Las mayúsculas y «_» solo se admiten en MCOa';

  @override
  String channels_regionSetTo(String region) {
    return 'Región: $region';
  }

  @override
  String get channels_regionNotSet => 'Región: ninguna';

  @override
  String get channels_regionSelect_Title => 'Asignar región';

  @override
  String get channels_clearRegion => 'Borrar región';

  @override
  String get channels_regionDefaultSuffix => '(predeterminada)';

  @override
  String get channels_regionRadioDefaultSuffix =>
      '(predeterminada de la radio)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Esta radio envía los Flood sin región en su región predeterminada: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Los mensajes Flood de este canal solo los reenviarán los repetidores de la región seleccionada.';

  @override
  String get channels_regionEmpty => 'Aún no hay regiones.';

  @override
  String get channels_manageRegions => 'Gestionar regiones';

  @override
  String get chat_noMessages => 'Aún no hay mensajes';

  @override
  String get chat_sendMessage => 'Enviar mensaje';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Enviar un mensaje a $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Enviar un mensaje para comenzar';

  @override
  String get chat_originalMessageNotFound => 'Mensaje original no encontrado';

  @override
  String chat_replyingTo(String name) {
    return 'Responder a $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Responder a $name';
  }

  @override
  String get chat_location => 'Ubicación';

  @override
  String get chat_typeMessage => 'Escribe un mensaje...';

  @override
  String get chat_futureTimestampWarning =>
      'La hora de este mensaje está en el futuro, por lo que el reloj del remitente puede estar mal. Se muestra en el orden en que llegó.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Mensaje demasiado largo (máximo $maxBytes bytes).';
  }

  @override
  String get chat_messageCopied => 'Mensaje copiado';

  @override
  String get chat_messageDeleted => 'Mensaje borrado';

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
  String get chat_retryingMessage => 'Reintentando…';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Espera $seconds segundos antes de reenviar';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Reintento $current/$max';
  }

  @override
  String get chat_sendGif => 'Enviar GIF';

  @override
  String get chat_shareMyLocation => 'Compartir mi ubicación';

  @override
  String get chat_noRadioLocation => 'Tu radio no tiene una ubicación definida';

  @override
  String get chat_removeGif => 'Quitar GIF';

  @override
  String get chat_cancelReply => 'Cancelar respuesta';

  @override
  String get chat_receivedGif => 'GIF recibido';

  @override
  String get chat_reply => 'Responder';

  @override
  String get chat_addReaction => 'Añadir Reacción';

  @override
  String get chat_me => 'Yo';

  @override
  String get emojiCategorySmileys => 'Emoticones';

  @override
  String get emojiCategoryGestures => 'Gestos';

  @override
  String get emojiCategoryHearts => 'Corazones';

  @override
  String get emojiCategoryObjects => 'Objetos';

  @override
  String get gifPicker_title => 'Elegir un GIF';

  @override
  String get gifPicker_searchHint => 'Buscar GIFs...';

  @override
  String get gifPicker_poweredBy => 'Con tecnología de GIPHY';

  @override
  String get gifPicker_noGifsFound => 'No se encontraron GIFs';

  @override
  String get gifPicker_failedLoad => 'No se pudieron cargar los GIFs';

  @override
  String get gifPicker_failedSearch =>
      'No se pudo realizar la búsqueda de GIFs';

  @override
  String get gifPicker_noInternet => 'No hay conexión a internet';

  @override
  String get debugLog_appTitle => 'Registro de Depuración de la App';

  @override
  String get debugLog_bleTitle => 'Registro de Depuración BLE';

  @override
  String get debugLog_copyLog => 'Copiar registro';

  @override
  String get debugLog_clearLog => 'Borrar registro';

  @override
  String get debugLog_copied => 'Registro de depuración copiado';

  @override
  String get debugLog_bleCopied => 'Registro BLE copiado';

  @override
  String get debugLog_noEntries => 'Aún no hay registros de depuración.';

  @override
  String get debugLog_enableInSettings =>
      'Habilitar el registro de depuración de la aplicación en la configuración';

  @override
  String get debugLog_frames => 'Tramas';

  @override
  String get debugLog_rawLogRx => 'Registro bruto RX';

  @override
  String get debugLog_noBleActivity => 'Aún no hay actividad BLE';

  @override
  String debugFrame_length(int count) {
    return 'Longitud de la trama: $count bytes';
  }

  @override
  String debugFrame_command(String value) {
    return 'Comando: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Trama de mensaje de texto:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Destino PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Marca de tiempo: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Banderas: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Tipo de texto: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Plano';

  @override
  String debugFrame_text(String text) {
    return '- Texto: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Volcado hexadecimal:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'saltos',
      one: 'salto',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Eliminar ruta';

  @override
  String get chat_noPathHistoryYet =>
      'Aún no hay historial de rutas.\nEnvía un mensaje para descubrir rutas.';

  @override
  String get chat_pathCleared =>
      'Ruta borrada. El siguiente mensaje redescubrirá la ruta.';

  @override
  String get chat_fullPath => 'Ruta completa';

  @override
  String get routing_title => 'Enrutamiento';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => 'Manual';

  @override
  String get routing_modeAutoHint =>
      'Selecciona automáticamente la mejor ruta conocida y, si no hay ninguna, usa el modo Flood.';

  @override
  String get routing_modeFloodHint =>
      'Transmite por todos los repetidores. Es la opción más fiable, pero usa más tiempo de aire.';

  @override
  String get routing_modeManualHint =>
      'Siempre sigue exactamente la ruta que has definido.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Ruta actual';

  @override
  String get routing_directNoHops => 'Directo — sin saltos de repetidor';

  @override
  String get routing_noPathYet =>
      'Aún no hay una ruta. El siguiente mensaje usará Flood hasta que se descubra una ruta.';

  @override
  String get routing_floodBroadcast => 'Transmisión por todos los repetidores';

  @override
  String get routing_editPath => 'Editar ruta';

  @override
  String get routing_forgetPath => 'Olvidar ruta';

  @override
  String get routing_knownPaths => 'Rutas conocidas';

  @override
  String get routing_knownPathsHint => 'Toca una ruta para cambiar a ella.';

  @override
  String get routing_inUse => 'En uso';

  @override
  String get routing_qualityStrong => 'Primer salto fuerte';

  @override
  String get routing_qualityGood => 'Primer salto bueno';

  @override
  String get routing_qualityFair => 'Primer salto aceptable';

  @override
  String get routing_qualityWorked => 'Ha entregado';

  @override
  String get routing_qualityFlood => 'Escuchado vía Flood';

  @override
  String get routing_qualityUntested => 'Sin probar';

  @override
  String routing_lastWorked(String when) {
    return 'funcionó $when';
  }

  @override
  String get routing_neverWorked => 'nunca confirmado';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes entregados, $failures fallidos';
  }

  @override
  String get routing_floodDelivery => 'Entrega Flood';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Crear ruta';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count de 64 saltos';
  }

  @override
  String get pathEditor_noHops =>
      'Aún no se han añadido saltos. Toca los repetidores de abajo para añadirlos en orden, o guarda la ruta sin saltos para enviarla directamente.';

  @override
  String get pathEditor_addHops => 'Añadir los saltos en orden';

  @override
  String get pathEditor_searchRepeaters => 'Buscar repetidores';

  @override
  String get pathEditor_advancedHex =>
      'Avanzado: ruta hexadecimal sin procesar';

  @override
  String get pathEditor_hexLabel => 'Prefijos hexadecimales';

  @override
  String get pathEditor_hexHelper =>
      'Dos caracteres hexadecimales por salto, separados por comas.';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Inválido: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Máximo 64 saltos';

  @override
  String get pathEditor_usePath => 'Usar esta ruta';

  @override
  String get pathEditor_removeHop => 'Eliminar salto';

  @override
  String get pathEditor_unknownHop => 'Repetidor desconocido';

  @override
  String get chat_pathSavedLocally =>
      'Guardado localmente. Conéctate para sincronizar.';

  @override
  String get chat_pathDeviceConfirmed => 'Dispositivo confirmado.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Dispositivo aún no confirmado.';

  @override
  String get chat_type => 'Tipo';

  @override
  String get chat_path => 'Ruta';

  @override
  String get chat_viewPathOnMap => 'Ver la ruta en el mapa';

  @override
  String get chat_publicKey => 'Clave pública';

  @override
  String get chat_compressOutgoingMessages => 'Comprimir mensajes salientes';

  @override
  String get chat_floodForced => 'Flood (forzado)';

  @override
  String get chat_directForced => 'Directo (forzado)';

  @override
  String chat_hopsForced(int count) {
    return '$count saltos (forzados)';
  }

  @override
  String get chat_floodAuto => 'Flood (automático)';

  @override
  String get chat_direct => 'Directo';

  @override
  String get chat_poiShared => 'Punto de interés compartido';

  @override
  String chat_unread(int count) {
    return 'Sin leer: $count';
  }

  @override
  String get chat_markAsUnread => 'Marcar como no leído';

  @override
  String get chat_newMessages => 'Nuevos mensajes';

  @override
  String get chat_today => 'Hoy';

  @override
  String get chat_yesterday => 'Ayer';

  @override
  String get chat_openLink => '¿Abrir enlace?';

  @override
  String get chat_openLinkConfirmation =>
      '¿Quieres abrir este enlace en tu navegador?';

  @override
  String get chat_open => 'Abrir';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'No se pudo abrir el enlace: $url';
  }

  @override
  String get chat_invalidLink => 'Formato de enlace no válido';

  @override
  String get map_title => 'Mapa de nodos';

  @override
  String get map_searchHint => 'Buscar por nombre o ID del nodo';

  @override
  String get map_activity => 'Actividad';

  @override
  String get map_online => 'En línea';

  @override
  String get map_recent => 'Reciente';

  @override
  String get map_stale => 'Antiguo';

  @override
  String get map_visible => 'Visible';

  @override
  String get map_hidden => 'Oculto';

  @override
  String get map_centerOnNode => 'Enfocar en el nodo';

  @override
  String get map_centerOnMe => 'Centrar en mi ubicación';

  @override
  String get map_details => 'Detalles';

  @override
  String get map_noGps => 'Sin GPS';

  @override
  String get map_noResults => 'No se encontraron nodos coincidentes.';

  @override
  String get map_lineOfSight => 'Línea de visión';

  @override
  String get map_losScreenTitle => 'Línea de visión';

  @override
  String get map_noNodesWithLocation => 'No hay nodos con datos de ubicación';

  @override
  String get map_noNodesLocationHint =>
      'No hay nodos con una ubicación reciente. Amplía el filtro de tiempo o define tu ubicación en Configuración.';

  @override
  String get map_nodesNeedGps =>
      'Los nodos necesitan compartir sus coordenadas GPS\npara aparecer en el mapa';

  @override
  String map_nodesCount(int count) {
    return 'Nodos: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pines: $count';
  }

  @override
  String get map_chat => 'Chat';

  @override
  String get map_repeater => 'Repetidor';

  @override
  String get map_room => 'Sala';

  @override
  String get map_sensor => 'Sensor';

  @override
  String get map_pinDm => 'Marcador (DM)';

  @override
  String get map_pinPrivate => 'Pin (privado)';

  @override
  String get map_pinPublic => 'Pin (público)';

  @override
  String get map_lastSeen => 'Última vez visto';

  @override
  String get map_disconnectConfirm =>
      '¿Está seguro de que desea desconectarse de este dispositivo?';

  @override
  String get map_from => 'De';

  @override
  String get map_source => 'Fuente';

  @override
  String get map_flags => 'Banderas';

  @override
  String get map_type => 'Tipo';

  @override
  String get map_path => 'Ruta';

  @override
  String get map_location => 'Ubicación';

  @override
  String get map_estLocation => 'Ubic. estimada';

  @override
  String get map_publicKey => 'Clave pública';

  @override
  String get map_publicKeyPrefixHint => 'p. ej. ab12';

  @override
  String get map_shareMarkerHere => 'Compartir marcador aquí';

  @override
  String get map_setAsMyLocation => 'Establecer mi ubicación';

  @override
  String get map_pinLabel => 'Etiqueta del pin';

  @override
  String get map_label => 'Etiqueta';

  @override
  String get map_labelUpdateHint =>
      'Si usas la misma etiqueta que antes, el marcador se actualizará para los destinatarios de MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Punto de interés';

  @override
  String get map_sendToContact => 'Enviar a contacto';

  @override
  String get map_sendToChannel => 'Enviar a canal';

  @override
  String get map_noChannelsAvailable => 'No hay canales disponibles';

  @override
  String get map_publicLocationShare => 'Compartir ubicación pública';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Estás a punto de compartir una ubicación en $channelLabel. Este canal es público y cualquiera con la PSK puede verla.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Conéctate a un dispositivo para compartir marcadores';

  @override
  String get map_filterNodes => 'Filtrar nodos';

  @override
  String get map_nodeTypes => 'Tipos de nodo';

  @override
  String get map_chatNodes => 'Nodos de chat';

  @override
  String get map_repeaters => 'Repetidores';

  @override
  String get map_otherNodes => 'Otros nodos';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Superposiciones de claves de repetidores';

  @override
  String get map_keyPrefix => 'Prefijo de clave';

  @override
  String get map_filterByKeyPrefix => 'Filtrar por prefijo de clave';

  @override
  String get map_publicKeyPrefix => 'Prefijo de clave pública';

  @override
  String get map_markers => 'Marcadores';

  @override
  String get map_showSharedMarkers => 'Mostrar marcadores compartidos';

  @override
  String get map_showGuessedLocations =>
      'Mostrar las ubicaciones estimadas de los nodos.';

  @override
  String get map_clusterNodes => 'Agrupar los nodos cercanos';

  @override
  String get map_groupChip => 'Agrupar';

  @override
  String get map_clusterNodesSubtitle =>
      'Al alejar el zoom, mostrar los nodos cercanos en un único círculo numerado';

  @override
  String get map_showDiscoveryContacts => 'Mostrar contactos de descubrimiento';

  @override
  String get map_guessedLocation => 'Ubicación estimada';

  @override
  String get map_lastSeenTime => 'Hora de última vez visto';

  @override
  String get map_sharedPin => 'Pin compartido';

  @override
  String get map_sharedAt => 'Compartido';

  @override
  String get map_joinRoom => 'Unirse a la sala';

  @override
  String get map_manageRepeater => 'Gestionar repetidor';

  @override
  String get map_manageServer => 'Gestionar el servidor';

  @override
  String get map_tapToAdd =>
      'Toque los nodos o introduzca aquí un hash para añadirlos a la ruta.';

  @override
  String get map_runTrace => 'Ejecutar traza de ruta';

  @override
  String get map_runTraceWithReturnPath => 'Volver por la misma ruta.';

  @override
  String get map_removeLast => 'Eliminar último';

  @override
  String get map_pathTraceCancelled => 'Traza de ruta cancelada.';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'La ruta debe terminar en el repetidor de destino.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Iniciar';

  @override
  String get map_wardriveStop => 'Detener';

  @override
  String get map_wardriveZeroHopDiscovery => 'Descubrimiento sin saltos';

  @override
  String get map_wardriveDiscoverySent =>
      'Solicitud de discovery wardrive enviada.';

  @override
  String get map_wardriveUploadCancelled => 'Carga de wardrive cancelada.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Discovery wardrive falló: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Solicitudes: $requests  Respuestas: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Última solicitud: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'GPS del teléfono: aún no actualizado';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'GPS del teléfono: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'GPS del teléfono: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Aún no hay respuestas de discovery.';

  @override
  String get map_wardriveDataTooltip => 'Datos de wardrive';

  @override
  String get map_wardriveUploadData => 'Subir datos';

  @override
  String get map_wardriveManageUploadSites => 'Gestionar sitios de subida';

  @override
  String get map_wardriveAutoUpload => 'Subida automática';

  @override
  String get map_wardriveReUpload => 'Volver a subir';

  @override
  String get map_wardriveScreenWakelock => 'Mantener la pantalla encendida';

  @override
  String get map_wardriveExport => 'Exportar';

  @override
  String get map_wardriveImport => 'Importar';

  @override
  String get map_wardriveAutoDiscovery => 'Discovery automático';

  @override
  String get map_wardriveSecondsSuffix => 's';

  @override
  String get map_wardriveSamplesNoNew => 'No hay muestras nuevas para subir';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Muestras guardadas: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Discovery automático: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Guardado de muestra: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Celdas de cobertura: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Detalle de la cobertura';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Elige el tamaño de los bloques de cobertura (tamaño = lado del bloque):';

  @override
  String get map_wardriveCoverageRegional => 'Regional';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 km (precisión 4)';

  @override
  String get map_wardriveCoverageCity => 'Nivel de ciudad';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 km (precisión 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Barrio';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle =>
      '~1,2 km (precisión 6)';

  @override
  String get map_wardriveCoverageStreet => 'Nivel de calle';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 m (precisión 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Nivel de edificio';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 m (precisión 8)';

  @override
  String get map_wardriveAutoUploadEnabled => 'Subida automática activada.';

  @override
  String get map_wardriveAutoUploadDisabled => 'Subida automática desactivada.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'No hay muestras wardrive para subir.';

  @override
  String get map_wardriveUploadingSamples => 'Subiendo muestras...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Subiendo a $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Lote $current de $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Enviando $sent de $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Destino: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Esperando conexión';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Conexión establecida, subiendo';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Datos subidos, procesando en servidor';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Servidor procesó los datos, respuesta $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'La subida agotó el tiempo; marcada como enviada para este sitio';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Error del servidor $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Error de subida: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Subida wardrive fallida: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Subida completa';

  @override
  String get map_wardriveUploadResults => 'Resultados de subida';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return '$count muestras subidas';
  }

  @override
  String get map_wardriveSelectUploadSites => 'Selecciona sitios para subir:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'No hay sitios de subida configurados';

  @override
  String get map_wardriveAddSite => 'Añadir sitio';

  @override
  String get map_wardriveUploadSitesUpdated => 'Sitios de subida actualizados.';

  @override
  String get map_wardriveAddUploadSite => 'Añadir sitio de subida';

  @override
  String get map_wardriveEditUploadSite => 'Editar sitio de subida';

  @override
  String get map_wardriveNameLabel => 'Nombre';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Tamaño de lote de subida';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Usa un valor de $min a $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess => 'Tratar timeout como éxito';

  @override
  String get map_wardriveNameRequired => 'El nombre es obligatorio';

  @override
  String get map_wardriveNameExists => 'El nombre ya existe';

  @override
  String get map_wardriveValidUrlRequired => 'Se requiere una URL válida';

  @override
  String get map_wardriveDeleteSite => 'Eliminar sitio';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return '¿Eliminar «$name»?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'No hay muestras wardrive para exportar.';

  @override
  String get map_wardriveExportShareText =>
      'muestras wardrive de meshcore-open';

  @override
  String get map_wardriveSamplesExported =>
      'Muestras wardrive exportadas como archivo JSON.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Exportación wardrive fallida: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Importar muestras wardrive';

  @override
  String get map_wardriveImportHint => 'Pega aquí el JSON wardrive exportado';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'No se importaron muestras wardrive nuevas.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Se importaron $count muestras wardrive.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Importación wardrive fallida: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear =>
      'No hay muestras wardrive para borrar.';

  @override
  String get map_wardriveClearSamplesTitle => '¿Borrar muestras wardrive?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Esto eliminará $count muestras guardadas de este dispositivo.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Muestras wardrive borradas.';

  @override
  String get map_wardriveRepNoLocation =>
      'El repetidor no ha proporcionado su ubicación';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Espera $seconds segundos antes de volver a intentarlo';
  }

  @override
  String get map_wardriveFollowMe => 'Seguir mi ubicación';

  @override
  String get map_wardriveDeleteBlock => 'Eliminar bloque';

  @override
  String get map_wardriveInBackground => 'Ejecutar en segundo plano';

  @override
  String get map_wardriveContinuousGPS => 'Ubicación GPS continua';

  @override
  String get map_wardriveShowRepeaterCoverage =>
      'Mostrar los bloques de cobertura';

  @override
  String get map_wardriveHideRepeaterCoverage =>
      'Ocultar los bloques de cobertura';

  @override
  String get mapCache_title => 'Caché de mapa sin conexión';

  @override
  String get mapCache_selectAreaFirst =>
      'Selecciona primero un área para almacenar en caché';

  @override
  String get mapCache_noTilesToDownload =>
      'No hay teselas para descargar para esta área.';

  @override
  String get mapCache_downloadTilesTitle => 'Descargar teselas';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return '¿Descargar $count teselas para uso sin conexión?';
  }

  @override
  String get mapCache_downloadAction => 'Descargar';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Teselas almacenadas: $count';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Teselas almacenadas: $downloaded ($failed fallidas)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Borrar caché sin conexión';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      '¿Eliminar todas las teselas del mapa almacenadas en caché?';

  @override
  String get mapCache_offlineCacheCleared => 'Caché sin conexión borrada';

  @override
  String get mapCache_noAreaSelected => 'No se ha seleccionado ningún área';

  @override
  String get mapCache_cacheArea => 'Área de caché';

  @override
  String get mapCache_useCurrentView => 'Usar vista actual';

  @override
  String get mapCache_zoomRange => 'Rango de zoom';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Teselas estimadas: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Descargados $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Descargar teselas';

  @override
  String get mapCache_clearCacheButton => 'Borrar caché';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Descargas fallidas: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Teselas en caché';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Resumen de teselas en caché';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Las descargas masivas sin conexión están desactivadas para $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Las descargas masivas sin conexión para $source están desactivadas en esta configuración de la aplicación.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Fuente: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Teselas en caché para la fuente: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'En caché en el área/zoom seleccionado: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Tamaño aproximado de la caché: $size';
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
  String get time_justNow => 'Justo ahora';

  @override
  String time_minutesAgo(int minutes) {
    return 'hace $minutes min.';
  }

  @override
  String time_hoursAgo(int hours) {
    return 'hace $hours h';
  }

  @override
  String time_daysAgo(int days) {
    return 'hace $days días';
  }

  @override
  String get time_hour => 'hora';

  @override
  String get time_hours => 'horas';

  @override
  String get time_day => 'día';

  @override
  String get time_days => 'días';

  @override
  String get time_week => 'semana';

  @override
  String get time_weeks => 'semanas';

  @override
  String get time_month => 'mes';

  @override
  String get time_months => 'meses';

  @override
  String get time_minutes => 'minutos';

  @override
  String get time_allTime => 'Todo el tiempo';

  @override
  String get dialog_disconnect => 'Desconectar';

  @override
  String get dialog_disconnectConfirm =>
      '¿Está seguro de que desea desconectarse de este dispositivo?';

  @override
  String get login_repeaterLogin => 'Inicio de sesión del repetidor';

  @override
  String get login_roomLogin => 'Inicio de sesión en la sala';

  @override
  String get login_password => 'Contraseña';

  @override
  String get login_enterPassword => 'Introduce la contraseña';

  @override
  String get login_showPassword => 'Mostrar contraseña';

  @override
  String get login_hidePassword => 'Ocultar contraseña';

  @override
  String get login_savePassword => 'Guardar contraseña';

  @override
  String get login_savePasswordSubtitle =>
      'La contraseña se almacenará de forma segura en este dispositivo.';

  @override
  String get login_repeaterDescription =>
      'La contraseña de administrador permite acceder a los ajustes y a la CLI. Una contraseña de invitado (o dejarla en blanco) solo permite ver el estado.';

  @override
  String get login_roomDescription =>
      'Introduce la contraseña de la sala para acceder como invitado o administrador.';

  @override
  String get login_advanced => 'Avanzado';

  @override
  String get login_routing => 'Enrutamiento';

  @override
  String get login_routingMode => 'Modo de enrutamiento';

  @override
  String get login_autoUseSavedPath => 'Auto (usar la ruta guardada)';

  @override
  String get login_forceFloodMode => 'Forzar modo Flood';

  @override
  String get login_managePaths => 'Gestionar rutas';

  @override
  String get login_login => 'Iniciar sesión';

  @override
  String login_attempt(int current, int max) {
    return 'Intento $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Error de inicio de sesión: $error';
  }

  @override
  String get login_failedMessage =>
      'El inicio de sesión ha fallado. La contraseña es incorrecta o el repetidor no está disponible.';

  @override
  String get common_reload => 'Recargar';

  @override
  String get common_clearSearch => 'Borrar búsqueda';

  @override
  String get path_currentPathLabel => 'Ruta actual';

  @override
  String get path_noRepeatersFound =>
      'No se encontraron repetidores ni servidores de sala.';

  @override
  String get repeater_management => 'Gestión de repetidores';

  @override
  String get room_management => 'Administración del servidor de sala';

  @override
  String get repeater_guest => 'Información del repetidor';

  @override
  String get room_guest => 'Información del servidor';

  @override
  String get repeater_managementTools => 'Herramientas de gestión';

  @override
  String get repeater_guestTools => 'Herramientas para invitados';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'INVITADO';

  @override
  String get repeater_status => 'Estado';

  @override
  String get repeater_statusSubtitle =>
      'Ver el estado, las estadísticas y los vecinos del repetidor';

  @override
  String get repeater_telemetry => 'Telemetría';

  @override
  String get repeater_telemetrySubtitle =>
      'Ver la telemetría de los sensores y las estadísticas del sistema';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Enviar comandos al repetidor';

  @override
  String get repeater_neighbors => 'Vecinos';

  @override
  String get repeater_neighborsSubtitle => 'Ver vecinos Zero Hop.';

  @override
  String get repeater_settings => 'Configuración';

  @override
  String get repeater_settingsSubtitle => 'Configurar parámetros del repetidor';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Sincronización del reloj después de iniciar sesión';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Enviar automáticamente \"clock sync\" después de un inicio de sesión exitoso.';

  @override
  String get repeater_statusTitle => 'Estado del Repetidor';

  @override
  String get repeater_routingMode => 'Modo de enrutamiento';

  @override
  String get repeater_refresh => 'Actualizar';

  @override
  String get repeater_statusRequestTimeout =>
      'Se agotó el tiempo de espera de la solicitud de estado.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Error al cargar el estado: $error';
  }

  @override
  String get repeater_systemInformation => 'Información del sistema';

  @override
  String get repeater_battery => 'Batería';

  @override
  String get repeater_clockAtLogin => 'Reloj (al inicio de sesión)';

  @override
  String get repeater_uptime => 'Tiempo de actividad';

  @override
  String get repeater_queueLength => 'Longitud de la cola';

  @override
  String get repeater_debugFlags => 'Banderas de depuración';

  @override
  String get repeater_radioStatistics => 'Estadísticas de radio';

  @override
  String get repeater_lastRssi => 'Último RSSI';

  @override
  String get repeater_lastSnr => 'Último SNR';

  @override
  String get repeater_noiseFloor => 'Nivel de ruido';

  @override
  String get repeater_txAirtime => 'Tiempo de aire TX';

  @override
  String get repeater_rxAirtime => 'Tiempo de aire RX';

  @override
  String get repeater_chanUtil => 'Utilización del canal';

  @override
  String get repeater_packetStatistics => 'Estadísticas de paquetes';

  @override
  String get repeater_sent => 'Enviados';

  @override
  String get repeater_received => 'Recibidos';

  @override
  String get repeater_duplicates => 'Duplicados';

  @override
  String get repeater_packetErrors => 'Errores de paquetes';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days días ${hours}h $minutes min $seconds s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Directo: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Directo: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Directo: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Total: $total';
  }

  @override
  String get repeater_settingsTitle => 'Ajustes del repetidor';

  @override
  String get repeater_basicSettings => 'Ajustes básicos';

  @override
  String get repeater_repeaterName => 'Nombre del repetidor';

  @override
  String get repeater_repeaterNameHelper =>
      'Nombre visible para este repetidor';

  @override
  String get repeater_adminPassword => 'Contraseña de administrador';

  @override
  String get repeater_adminPasswordHelper => 'Contraseña de acceso completo';

  @override
  String get repeater_guestPassword => 'Contraseña de invitado';

  @override
  String get repeater_guestPasswordHelper =>
      'Contraseña de acceso de solo lectura';

  @override
  String get repeater_radioSettings => 'Ajustes de radio';

  @override
  String get repeater_frequencyMhz => 'Frecuencia (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'Potencia TX';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Ancho de banda';

  @override
  String get repeater_spreadingFactor => 'Factor de dispersión';

  @override
  String get repeater_codingRate => 'Tasa de codificación';

  @override
  String get repeater_locationSettings => 'Ajustes de ubicación';

  @override
  String get repeater_latitude => 'Latitud';

  @override
  String get repeater_latitudeHelper =>
      'Grados decimales (por ejemplo, 37.7749)';

  @override
  String get repeater_longitude => 'Longitud';

  @override
  String get repeater_longitudeHelper =>
      'Grados decimales (por ejemplo, -122.4194)';

  @override
  String get repeater_features => 'Funciones';

  @override
  String get repeater_packetForwarding => 'Reenvío de paquetes';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Permitir que el repetidor reenvíe paquetes';

  @override
  String get repeater_guestAccess => 'Acceso de invitado';

  @override
  String get repeater_guestAccessSubtitle =>
      'Permitir acceso de invitado de solo lectura';

  @override
  String get repeater_privacyMode => 'Modo de privacidad';

  @override
  String get repeater_privacyModeSubtitle =>
      'Ocultar nombre/ubicación en anuncios';

  @override
  String get repeater_advertisementSettings => 'Ajustes de anuncios';

  @override
  String get repeater_localAdvertInterval => 'Intervalo de anuncio local';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get repeater_floodAdvertInterval => 'Intervalo de anuncio Flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours horas';
  }

  @override
  String get repeater_encryptedAdvertInterval => 'Intervalo de anuncio cifrado';

  @override
  String get repeater_dangerZone => 'Zona de peligro';

  @override
  String get repeater_rebootRepeater => 'Reiniciar repetidor';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Reiniciar el dispositivo repetidor';

  @override
  String get repeater_rebootRepeaterConfirm =>
      '¿Está seguro de que desea reiniciar este repetidor?';

  @override
  String get repeater_regenerateIdentityKey => 'Regenerar clave de identidad';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Generar una nueva pareja de claves pública/privada';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Esto generará una nueva identidad para el repetidor. ¿Continuar?';

  @override
  String get repeater_eraseFileSystem => 'Borrar sistema de archivos';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formatear el sistema de archivos del repetidor';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'ADVERTENCIA: Esto borrará todos los datos del repetidor. ¡Esto no se puede deshacer!';

  @override
  String get repeater_eraseSerialOnly =>
      'Borrar solo está disponible a través de la consola serie.';

  @override
  String repeater_commandSent(String command) {
    return 'Comando enviado: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Error al enviar el comando: $error';
  }

  @override
  String get repeater_confirm => 'Confirmar';

  @override
  String get repeater_settingsSaved => 'Ajustes guardados correctamente';

  @override
  String get repeater_rxGain => 'Ganancia RX aumentada';

  @override
  String get repeater_rxGainHelper =>
      'Mayor sensibilidad, mayor consumo de corriente (solo para SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Actualizar la ganancia RX aumentada';

  @override
  String get repeater_multiAcks => 'ACK múltiples';

  @override
  String get repeater_multiAcksSubtitle =>
      'Confirmar la recepción de mensajes a través de múltiples rutas para una mejor entrega.';

  @override
  String get repeater_refreshMultiAcks => 'Actualizar ACK múltiples';

  @override
  String get repeater_networkHealth => 'Salud de la red';

  @override
  String get repeater_loopDetect => 'Detección de bucles';

  @override
  String get repeater_loopDetectHelper =>
      'Descarta los paquetes de inundación que parezcan bucles de enrutamiento.';

  @override
  String get repeater_loopDetectOff => 'Desactivado';

  @override
  String get repeater_loopDetectMinimal => 'Mínimo';

  @override
  String get repeater_loopDetectModerate => 'Moderado';

  @override
  String get repeater_loopDetectStrict => 'Estricto';

  @override
  String get repeater_dutyCycle => 'Ciclo de trabajo';

  @override
  String get repeater_dutyCycleHelper => 'Porcentaje máximo de tiempo de aire';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Información del propietario';

  @override
  String get repeater_ownerInfoHelper =>
      'Metadatos públicos para este repetidor';

  @override
  String get repeater_refreshOwnerInfo =>
      'Actualizar información del propietario';

  @override
  String get repeater_floodMax => 'Máximo de saltos Flood';

  @override
  String get repeater_floodMaxHelper =>
      'Número máximo de saltos que puede recorrer un paquete de inundación (0-64)';

  @override
  String get repeater_advancedSettings => 'Ajustes avanzados';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Controles de ajuste para operadores experimentados';

  @override
  String get repeater_pathHashMode => 'Modo de hash de ruta';

  @override
  String get repeater_pathHashModeHelper =>
      'Tamaño del ID de este repetidor en las rutas de los anuncios que envía: 1 byte (256 ID, hasta 64 saltos), 2 bytes (65 mil ID, hasta 32 saltos), 3 bytes (16 millones de ID, hasta 21 saltos). No afecta a la retransmisión: los repetidores con v1.14 o posterior retransmiten todos los tamaños, pero el firmware anterior descarta paquetes con ID de 2 o 3 bytes.';

  @override
  String get repeater_keySettings => 'Cambiar las claves de identidad';

  @override
  String get repeater_keySettingsSubtitle =>
      'Cambiar el par de claves pública/privada';

  @override
  String get repeater_prvKey => 'Clave privada';

  @override
  String get repeater_prvKeyHelper =>
      'Una nueva clave privada, una cadena hexadecimal de 128 caracteres.';

  @override
  String get repeater_generatePrvKey => 'Generar un par de claves aleatorio';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Interrumpir la búsqueda del par de claves';

  @override
  String get repeater_pubKey => 'Clave pública';

  @override
  String get repeater_pubKeyHelper =>
      'Esta es la clave pública que corresponde a la clave privada generada. No se puede establecer directamente.';

  @override
  String get repeater_pubKeyPrefix => 'Prefijo deseado';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Busca una clave pública que empiece por estos dígitos hexadecimales. Intentos previstos: $tries.';
  }

  @override
  String get repeater_txDelay => 'Retraso TX Flood';

  @override
  String get repeater_txDelayHelper =>
      'Espaciado de retransmisión para el tráfico de inundación, como un multiplicador del tiempo de transmisión del paquete (0-2, valor predeterminado 0.5). Un valor más alto significa menos colisiones, pero una entrega más lenta.';

  @override
  String get repeater_directTxDelay => 'Retraso TX directo';

  @override
  String get repeater_directTxDelayHelper =>
      'Espaciado de retransmisión para el tráfico directo (sin inundación), como un multiplicador del tiempo de transmisión del paquete (0-2, valor predeterminado 0.3).';

  @override
  String get repeater_intThresh => 'Límite de interferencia';

  @override
  String get repeater_intThreshHelper =>
      'Se establece un umbral para la calibración del nivel de ruido de la radio, de modo que rechaza las interferencias que superen este nivel. 0 deshabilita: solo aumente este valor si observa errores en una banda de frecuencia con mucho ruido.';

  @override
  String get repeater_agcResetInterval => 'Intervalo de reinicio de AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Frecuencia con la que se restablece el control automático de ganancia de la radio para recuperarse de un estado de ganancia bloqueada. En segundos, redondeado hacia abajo a un múltiplo de 4. 0 desactiva los restablecimientos periódicos.';

  @override
  String get repeater_actionsTitle => 'Acciones';

  @override
  String get repeater_sendAdvert => 'Enviar anuncio Flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Transmitir un anuncio Flood a través de la red.';

  @override
  String get repeater_sendAdvertZeroHop => 'Enviar anuncio Zero Hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Transmite un anuncio de un solo salto (sin retransmisiones).';

  @override
  String get repeater_clockSync => 'Sincronizar reloj ahora';

  @override
  String get repeater_clockSyncSubtitle =>
      'Envía la hora de tu teléfono al repetidor.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action completado correctamente';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return 'Error en $action: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Configuración guardada — reinicie el repetidor para aplicar los cambios.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Algunas configuraciones no se pudieron aplicar: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Error al guardar la configuración: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Actualizar Configuración Básica';

  @override
  String get repeater_refreshRadioSettings => 'Actualizar Ajustes de Radio';

  @override
  String get repeater_refreshTxPower => 'Actualizar potencia TX';

  @override
  String get repeater_refreshPacketForwarding =>
      'Actualizar reenvío de paquetes';

  @override
  String get repeater_refreshGuestAccess => 'Actualizar acceso de invitado';

  @override
  String get repeater_refreshPrivacyMode => 'Actualizar modo de privacidad';

  @override
  String get repeater_refreshAll => 'Actualizar todo';

  @override
  String get repeater_settingsNotLoaded =>
      'Los ajustes aún no se han cargado desde este repetidor.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Algunos ajustes no se han podido cargar. Usa los botones de actualización para reintentarlo.';

  @override
  String repeater_refreshed(String label) {
    return '$label actualizado';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Error al refrescar $label';
  }

  @override
  String get repeater_cliTitle => 'CLI del repetidor';

  @override
  String get repeater_debugNextCommand => 'Depurar el siguiente comando';

  @override
  String get repeater_commandHelp => 'Ayuda';

  @override
  String get repeater_clearHistory => 'Borrar historial';

  @override
  String get repeater_noCommandsSent => 'Aún no se han enviado comandos.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Escriba un comando a continuación o use comandos rápidos';

  @override
  String get repeater_enterCommandHint => 'Escribir comando...';

  @override
  String get repeater_previousCommand => 'Comando anterior';

  @override
  String get repeater_nextCommand => 'Siguiente comando';

  @override
  String get repeater_enterCommandFirst => 'Escriba un comando primero';

  @override
  String get repeater_cliCommandFrameTitle => 'Trama de comando CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Error: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Obtener Nombre';

  @override
  String get repeater_cliQuickGetRadio => 'Obtener Radio';

  @override
  String get repeater_cliQuickGetTx => 'Obtener TX';

  @override
  String get repeater_cliQuickNeighbors => 'Vecinos';

  @override
  String get repeater_cliQuickVersion => 'Versión';

  @override
  String get repeater_cliQuickAdvertise => 'Anunciar';

  @override
  String get repeater_cliQuickClock => 'Reloj';

  @override
  String get repeater_cliQuickClockSync => 'Sincronización del reloj';

  @override
  String get repeater_cliQuickDiscovery => 'Descubrir Vecinos';

  @override
  String get repeater_cliHelpAdvert => 'Envía un paquete de anuncio';

  @override
  String get repeater_cliHelpReboot =>
      'Reinicia el dispositivo. (ten en cuenta, es normal que aparezca \'Timeout\')';

  @override
  String get repeater_cliHelpClock =>
      'Muestra la hora actual según el reloj del dispositivo.';

  @override
  String get repeater_cliHelpPassword =>
      'Establece una nueva contraseña de administrador para el dispositivo.';

  @override
  String get repeater_cliHelpVersion =>
      'Muestra la versión del dispositivo y la fecha de compilación del firmware.';

  @override
  String get repeater_cliHelpClearStats =>
      'Reinicia varios contadores de estadísticas a cero.';

  @override
  String get repeater_cliHelpSetAf => 'Establece el factor de tiempo de aire.';

  @override
  String get repeater_cliHelpSetTx =>
      'Establece la potencia de transmisión LoRa en dBm (reboot para aplicar).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Habilita o deshabilita el rol del repetidor para este nodo.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Servidor de la sala) Si es \'on\', entonces el inicio de sesión con una contraseña en blanco estará permitido, pero no se podrá publicar en la sala. (solo lectura).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Establece el número máximo de saltos de paquetes Flood entrantes (si es >= máximo, el paquete no se enruta).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Establece el Umbral de Interferencia (en dB). El valor predeterminado es 14. Establecerlo en 0 desactiva la detección de interferencias del canal.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Establece el intervalo para restablecer el Control Automático de Ganancia. Establecer en 0 para desactivarlo.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Habilita o deshabilita la función de \'ACKs dobles\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Establece el intervalo del temporizador en minutos para enviar un paquete de anuncio local (sin salto). Establecer en 0 para desactivarlo.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Establece el intervalo del temporizador en horas para enviar un paquete de anuncio por inundación. Establecer en 0 para desactivarlo.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Establece/actualiza la contraseña del invitado. (para repetidores, los inicios de sesión de invitado pueden enviar la solicitud \"Obtener Estadísticas\")';

  @override
  String get repeater_cliHelpSetName => 'Establece el nombre del anuncio.';

  @override
  String get repeater_cliHelpSetLat =>
      'Establece la latitud del anuncio en el mapa. (grados decimales)';

  @override
  String get repeater_cliHelpSetLon =>
      'Establece la longitud del anuncio en el mapa. (grados decimales)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Establece parámetros de radio completamente nuevos y los guarda en las preferencias. Requiere un comando \"reboot\" para aplicarlos.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Configura (experimental) la base (debe ser > 1 para que tenga efecto) para aplicar un ligero retraso a los paquetes recibidos, según la fuerza de la señal/puntuación. Establece en 0 para desactivar.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Establece un factor multiplicado con el tiempo de aire para un paquete de modo Flood y con un sistema de ranura aleatorio, para retrasar su reenvío (para disminuir la probabilidad de colisiones).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Igual que txdelay, pero para aplicar un retraso aleatorio a la transferencia de paquetes en modo directo.';

  @override
  String get repeater_cliHelpSetBridgeEnabled =>
      'Habilitar/Deshabilitar puente.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Establecer retraso antes de retransmitir paquetes.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Elige si el puente retransmitirá paquetes recibidos o paquetes transmitidos.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Establecer la velocidad de baudios del enlace serial para los puentes rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Establecer secreto de puente para puentes espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Establece un factor personalizado para ajustar el voltaje de la batería reportado (solo compatible con algunas placas).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Establece parámetros de radio temporales para el número dado de minutos, volviendo a los parámetros de radio originales posteriormente. (no guarda en preferencias).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifica el ACL. Elimina la entrada coincidente (por prefijo de pubkey) si \"permissions\" es cero. Añade una nueva entrada si el pubkey-hex tiene longitud completa y no está actualmente en el ACL. Actualiza la entrada mediante el prefijo de pubkey coincidente. Los bits de permiso varían según el rol del firmware, pero los dos bits inferiores son: 0 (Invitado), 1 (Solo lectura), 2 (Lectura/escritura), 3 (Administrador).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Obtiene el tipo de puente: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Inicia el registro de paquetes en el sistema de archivos.';

  @override
  String get repeater_cliHelpLogStop =>
      'Detener el registro de paquetes al sistema de archivos.';

  @override
  String get repeater_cliHelpLogErase =>
      'Elimina los registros del paquete del sistema de archivos.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Muestra una lista de otros nodos repetidores escuchados a través de anuncios de un solo salto. Cada línea es id-prefix-hex:marca de tiempo:snr×4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Elimina la primera entrada coincidente (por prefijo de pubkey (hex)) de la lista de vecinos.';

  @override
  String get repeater_cliHelpRegion =>
      '(solo serial) Lista todas las regiones definidas y los permisos Flood actuales.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'NOTA: esta es una invocación multicomando especial. Cada comando subsiguiente es un nombre de región (indentado con espacios para indicar la jerarquía padre, con un espacio mínimo). Terminado enviando una línea en blanco/comando.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Busca la región con el prefijo de nombre dado (o \"*\" para el ámbito global). Responde con \"-> nombre-región (nombre-padre) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Agrega o actualiza una definición de región con el nombre dado.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Elimina una definición de región con el nombre dado. (debe coincidir exactamente y no tener regiones hijas)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Establece el permiso de inundación (\'F\'lood) para la región dada. (\'*\' para el ámbito global/legado)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Elimina el permiso de \'F\'lood para la región especificada. (NOTA: ¡¡en esta etapa NO se recomienda utilizarlo en el ámbito global/legado!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Responde con la región \'home\' actual. (Aún no se ha aplicado en ninguna parte, reservado para el futuro).';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Establece la región \'home\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Persiste la lista/mapa de regiones al almacenamiento.';

  @override
  String get repeater_cliHelpGps =>
      'Muestra el estado del GPS. Cuando el GPS está apagado, responde solo con \"off\"; si está encendido, responde con \"on\", estado, fijación, número de satélites.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Activa o desactiva el modo GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Sincroniza la hora del nodo con el reloj GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Establece la posición del nodo a las coordenadas GPS y guarda las preferencias.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Muestra la configuración de ubicación en los anuncios del nodo:\n- none: no incluir la ubicación en los anuncios\n- share: compartir la ubicación GPS (del SensorManager)\n- prefs: anunciar la ubicación guardada en las preferencias';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Establece la configuración de ubicación en los anuncios.';

  @override
  String get repeater_commandsListTitle => 'Lista de comandos';

  @override
  String get repeater_commandsListNote =>
      'NOTA: para los diversos comandos \"set...\", también existe un comando \"get...\".';

  @override
  String get repeater_general => 'General';

  @override
  String get repeater_settingsCategory => 'Configuración';

  @override
  String get repeater_bridge => 'Puente';

  @override
  String get repeater_logging => 'Registro';

  @override
  String get repeater_neighborsRepeaterOnly => 'Vecinos (solo repetidor)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Gestión de Regiones (solo Repetidor)';

  @override
  String get repeater_regionNote =>
      'Se han introducido los comandos de región para gestionar las definiciones y permisos de la región.';

  @override
  String get repeater_gpsManagement => 'Gestión de GPS';

  @override
  String get repeater_gpsNote =>
      'Se ha introducido un comando GPS para gestionar temas relacionados con la ubicación.';

  @override
  String get repeater_getCategory => 'Obtener valores';

  @override
  String get repeater_powerMgmt => 'Gestión de la energía';

  @override
  String get repeater_sensors => 'Sensores';

  @override
  String get repeater_cliHelpPowerOff =>
      'Apaga el dispositivo. (no se espera respuesta)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Restablece el reloj a una fecha conocida y reinicia el dispositivo.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Envía un anuncio Zero Hop (solo para los vecinos inmediatos).';

  @override
  String get repeater_cliHelpStartOta =>
      'Inicia una actualización de firmware por aire en las placas compatibles.';

  @override
  String get repeater_cliHelpTime =>
      'Establece la hora del dispositivo en los segundos correspondientes a la época Unix. La hora no puede retroceder.';

  @override
  String get repeater_cliHelpBoard =>
      'Muestra el fabricante de la placa base / identificador de hardware.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Envía una solicitud de descubrimiento de nodos a los vecinos cercanos. (Solo para repetidores)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Indica si el modo de ahorro de energía está activado o desactivado.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Activa o desactiva el modo de ahorro de energía (si está disponible).';

  @override
  String get repeater_cliHelpErase =>
      '(Solo serie) Formatea el sistema de archivos del dispositivo. Elimina todas las configuraciones y contactos.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Establece el ciclo de transmisión máximo permitido como un porcentaje (1-100). Ajusta internamente el factor de tiempo de aire.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Reemplaza la clave privada de identificación del dispositivo. Se requiere reiniciar para aplicar. Genera una nueva clave pública.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Solo para SX126x) Activa/desactiva el amplificador de la RX para mejorar la sensibilidad a corrientes más altas.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Define la cadena de información de contacto del propietario que se incluye en los anuncios. Utilice \'|\' para indicar nuevas líneas.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Establece el modo de hash de ruta: cuántos bytes del hash de cada salto entran en la ruta de los paquetes de inundación que envía este nodo. 0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Establece la sensibilidad para la detección de bucles de enrutamiento: off, minimal, moderate o strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Solo serie) Establece rápidamente solo la frecuencia. Se requiere reiniciar. Para todos los parámetros de radio, es preferible \"set radio\".';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Solo para el puente ESPNow) Establece el canal de WiFi (1-14) que utiliza el puente.';

  @override
  String get repeater_cliHelpGetName =>
      'Muestra el nombre del nodo configurado.';

  @override
  String get repeater_cliHelpGetRole =>
      'Muestra el rol del firmware (Repetidor, Servidor de sala, etc.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Muestra la clave pública del dispositivo.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Solo serie) Muestra la clave privada del dispositivo. Trátala como una información confidencial.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Indica si el reenvío de paquetes (función de repetidor) está activado o desactivado.';

  @override
  String get repeater_cliHelpGetTx => 'Muestra la potencia TX actual en dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Muestra la frecuencia de radio configurada en MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Muestra todos los parámetros de radio: frecuencia, ancho de banda, factor de dispersión, tasa de codificación.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Solo para SX126x) Muestra el estado de ganancia amplificada del receptor.';

  @override
  String get repeater_cliHelpGetAf =>
      'Muestra el factor de tiempo de aire actual.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Muestra el ciclo de trabajo actual permitido como un porcentaje.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Muestra el umbral de interferencia del canal en dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Muestra el intervalo de reinicio del AGC en segundos.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Indica si el modo de confirmación doble está activado (1) o desactivado (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Indica si se permite el acceso de solo lectura para los usuarios invitados.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Muestra el intervalo de anuncios locales en minutos.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Muestra el intervalo de anuncios de inundación en horas.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Muestra la contraseña de invitado configurada.';

  @override
  String get repeater_cliHelpGetLat => 'Muestra la latitud configurada.';

  @override
  String get repeater_cliHelpGetLon => 'Muestra la longitud configurada.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Muestra el valor base de rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Muestra el factor txdelay en modo de inundación.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Muestra el factor txdelay en modo directo.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Muestra el número máximo de saltos Flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Muestra la cadena de información de contacto del propietario.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Muestra el modo de hash de ruta (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Muestra la sensibilidad en la detección de bucles.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Solo serie) Enumera las entradas de control de acceso en un repetidor.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Indica si el puente está habilitado.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Muestra el retardo del puente en milisegundos.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Indica si el puente registra los paquetes RX o TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Solo puente RS232) Muestra la velocidad de transmisión del puente.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Solo para el puente ESPNow) Muestra el canal WiFi del puente.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Solo para el puente ESPNow) Muestra el secreto compartido por el puente.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Solo NRF52) Muestra la versión del cargador de arranque.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Muestra el multiplicador del ADC (escalado de voltaje de la batería).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Indica si el sistema cuenta con funciones de gestión de energía.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Indica la fuente de energía actual: externa o batería.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Muestra las razones más recientes de reinicio y apagado.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Muestra el voltaje de la batería al encender el sistema en milivoltios (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Lee una configuración de sensor personalizada por su clave.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Escribe una configuración de sensor personalizada.';

  @override
  String get repeater_cliHelpSensorList =>
      'Muestra todas las configuraciones de sensores personalizadas, paginadas a partir de un índice de inicio opcional.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Muestra el ámbito predeterminado actual.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Establece el ámbito regional predeterminado. Utilice \"<null>\" para borrarlo.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Enumera las regiones que permiten el tráfico de inundación.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Enumera las regiones que deniegan el tráfico de inundación.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Solo serie) Muestra estadísticas a nivel de paquetes.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Solo serie) Muestra estadísticas de radio.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Solo serie) Muestra estadísticas del núcleo del firmware.';

  @override
  String get telemetry_receivedData => 'Datos de Telemetría Recibidos';

  @override
  String get telemetry_requestTimeout => 'Solicitud de telemetría ha expirado.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Error al cargar la telemetría: $error';
  }

  @override
  String get telemetry_noData => 'No hay datos de telemetría disponibles.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Canal $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Batería';

  @override
  String get telemetry_voltageLabel => 'Voltaje';

  @override
  String get telemetry_mcuTemperatureLabel => 'Temperatura del MCU';

  @override
  String get telemetry_temperatureLabel => 'Temperatura';

  @override
  String get telemetry_currentLabel => 'Corriente';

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
  String get telemetry_digitalInputLabel => 'Entrada digital';

  @override
  String get telemetry_digitalOutputLabel => 'Salida digital';

  @override
  String get telemetry_analogInputLabel => 'Entrada analógica';

  @override
  String get telemetry_analogOutputLabel => 'Salida analógica';

  @override
  String get telemetry_genericLabel => 'Sensor genérico';

  @override
  String get telemetry_luminosityLabel => 'Luminosidad';

  @override
  String get telemetry_presenceLabel => 'Presencia';

  @override
  String get telemetry_humidityLabel => 'Humedad';

  @override
  String get telemetry_accelerometerLabel => 'Acelerómetro';

  @override
  String get telemetry_pressureLabel => 'Presión';

  @override
  String get telemetry_altitudeLabel => 'Altitud';

  @override
  String get telemetry_frequencyLabel => 'Frecuencia';

  @override
  String get telemetry_percentageLabel => 'Porcentaje';

  @override
  String get telemetry_concentrationLabel => 'Concentración';

  @override
  String get telemetry_powerLabel => 'Potencia';

  @override
  String get telemetry_calculatedPowerLabel => 'Potencia calculada (V × I)';

  @override
  String get telemetry_distanceLabel => 'Distancia';

  @override
  String get telemetry_energyLabel => 'Energía';

  @override
  String get telemetry_directionLabel => 'Dirección';

  @override
  String get telemetry_timeLabel => 'Hora';

  @override
  String get telemetry_gyrometerLabel => 'Giroscopio';

  @override
  String get telemetry_colourLabel => 'Color';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Interruptor';

  @override
  String get telemetry_polylineLabel => 'Polilínea';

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
  String get telemetry_autoFetchQuantity => 'Número de solicitudes';

  @override
  String get telemetry_error => 'No se pudieron obtener los datos';

  @override
  String get neighbors_receivedData => 'Datos de vecinos recibidos';

  @override
  String get neighbors_requestTimedOut =>
      'Se agotó el tiempo de espera de la solicitud de vecinos.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Error al cargar vecinos: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Vecinos del repetidor';

  @override
  String get neighbors_noData => 'No hay datos de vecinos disponibles.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Desconocido $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Escuchado hace $time';
  }

  @override
  String get channelPath_title => 'Ruta del paquete';

  @override
  String get channelPath_viewMap => 'Ver mapa';

  @override
  String get channelPath_otherObservedPaths => 'Otras rutas observadas';

  @override
  String get channelPath_repeaterHops => 'Saltos del repetidor';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Tiempo de espera ampliado para el trazado de la ruta (10 s × saltos)';

  @override
  String get channelPath_noHopDetails =>
      'No se proporcionan detalles de los saltos para este paquete.';

  @override
  String get channelPath_messageDetails => 'Detalles del mensaje';

  @override
  String get channelPath_senderLabel => 'Remitente';

  @override
  String get channelPath_timeLabel => 'Hora de recepción/creación';

  @override
  String get channelPath_repeatsLabel => 'Repeticiones';

  @override
  String channelPath_pathLabel(int index) {
    return 'Ruta $index';
  }

  @override
  String get channelPath_observedLabel => 'Observado';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Ruta observada $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Sin datos de ubicación';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month a las $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Desconocido';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Directo';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 de $total saltos';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed de $total saltos';
  }

  @override
  String get channelPath_mapTitle => 'Mapa de Rutas';

  @override
  String get channelPath_noRepeaterLocations =>
      'No hay ubicaciones disponibles para el repetidor en esta ruta.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Ruta $index (Principal)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Ruta';

  @override
  String get channelPath_observedPathHeader => 'Ruta Observada';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'No hay detalles de salto disponibles para este paquete.';

  @override
  String get channelPath_unknownRepeater => 'Repetidor Desconocido';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Esperando transmisión por radio, s';

  @override
  String get community_title => 'Comunidad';

  @override
  String get community_create => 'Crear Comunidad';

  @override
  String get community_createDesc =>
      'Crear una nueva comunidad y compartir a través de código QR.';

  @override
  String get community_join => 'Únete';

  @override
  String get community_joinTitle => 'Únete a la comunidad';

  @override
  String community_joinConfirmation(String name) {
    return '¿Quieres unirte a la comunidad \"$name\"?';
  }

  @override
  String get community_scanQr => 'Escanear Código QR de la Comunidad';

  @override
  String get community_scanInstructions =>
      'Apunte la cámara a un código QR de la comunidad';

  @override
  String get community_showQr => 'Mostrar Código QR';

  @override
  String get community_publicChannel => 'Canal público de la comunidad';

  @override
  String get community_hashtagChannel => 'Hashtag de la Comunidad';

  @override
  String get community_name => 'Nombre de la comunidad';

  @override
  String get community_enterName => 'Introducir nombre de comunidad';

  @override
  String community_created(String name) {
    return 'Comunidad \"$name\" creada';
  }

  @override
  String community_joined(String name) {
    return 'Se unió a la comunidad \"$name\"';
  }

  @override
  String get community_qrTitle => 'Compartir Comunidad';

  @override
  String community_qrInstructions(String name) {
    return 'Escanear este código QR para unirte a $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Los canales de hashtag de la comunidad solo son accesibles para los miembros de la comunidad';

  @override
  String get community_invalidQrCode => 'Código QR de comunidad no válido';

  @override
  String get community_alreadyMember => 'Ya eres Miembro';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Ya eres miembro de \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Añadir Canal Público de la Comunidad';

  @override
  String get community_addPublicChannelHint =>
      'Añade automáticamente el canal público para esta comunidad.';

  @override
  String get community_noCommunities =>
      'Aún no te has unido a ninguna comunidad.';

  @override
  String get community_scanOrCreate =>
      'Escanear un código QR o crear una comunidad para comenzar';

  @override
  String get community_manageCommunities => 'Gestionar Comunidades';

  @override
  String get community_delete => 'Salir de la Comunidad';

  @override
  String community_deleteConfirm(String name) {
    return '¿Salir de \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Esto también eliminará $count canal(es) y sus mensajes.';
  }

  @override
  String community_deleted(String name) {
    return 'Has salido de la comunidad \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Regenerar secreto';

  @override
  String community_regenerateSecretConfirm(String name) {
    return '¿Regenerar la clave secreta para \"$name\"? Todos los miembros deberán escanear el nuevo código QR para seguir comunicándose.';
  }

  @override
  String get community_regenerate => 'Regenerar';

  @override
  String community_secretRegenerated(String name) {
    return 'Código secreto regenerado para \"$name\"';
  }

  @override
  String get community_updateSecret => 'Actualizar secreto';

  @override
  String community_secretUpdated(String name) {
    return 'Secreto actualizado para \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Escanear el nuevo código QR para actualizar el secreto de \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Añadir Hashtag de la Comunidad';

  @override
  String get community_addHashtagChannelDesc =>
      'Añadir un canal con hashtag para esta comunidad';

  @override
  String get community_selectCommunity => 'Seleccionar Comunidad';

  @override
  String get community_regularHashtag => 'Hashtag normal';

  @override
  String get community_regularHashtagDesc =>
      'Hashtag público (cualquiera puede unirse)';

  @override
  String get community_communityHashtag => 'Hashtag de la Comunidad';

  @override
  String get community_communityHashtagDesc =>
      'Exclusivo para miembros de la comunidad';

  @override
  String community_forCommunity(String name) {
    return 'Para $name';
  }

  @override
  String get listFilter_tooltip => 'Filtrar y ordenar';

  @override
  String get listFilter_sortBy => 'Ordenar por';

  @override
  String get listFilter_latestMessages => 'Últimos mensajes';

  @override
  String get listFilter_heardRecently => 'Escuchado recientemente';

  @override
  String get listFilter_az => 'De la A a la Z';

  @override
  String get listFilter_filters => 'Filtros';

  @override
  String get listFilter_all => 'Todas';

  @override
  String get listFilter_favorites => 'Favoritos';

  @override
  String get listFilter_addToFavorites => 'Añadir a favoritos';

  @override
  String get listFilter_removeFromFavorites => 'Eliminar de favoritos';

  @override
  String get listFilter_removeFromWardrive => 'Ignorar en Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Tener en cuenta en Wardrive';

  @override
  String get listFilter_users => 'Usuarios';

  @override
  String get listFilter_repeaters => 'Repetidores';

  @override
  String get listFilter_roomServers => 'Servidores de sala';

  @override
  String get listFilter_unreadOnly => 'Solo sin leer';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Nuevo grupo';

  @override
  String get pathTrace_you => 'Tú';

  @override
  String get pathTrace_failed => 'El trazado de ruta falló.';

  @override
  String get pathTrace_notAvailable => 'El trazado de ruta no está disponible.';

  @override
  String get pathTrace_refreshTooltip => 'Actualizar trazado de ruta';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Salto confirmado, eco no escuchado directamente';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Uno o más de los saltos carecen de una ubicación';

  @override
  String get pathTrace_clearTooltip => 'Borrar ruta';

  @override
  String get losSelectStartEnd =>
      'Seleccione los nodos de inicio y fin para LOS.';

  @override
  String losRunFailed(String error) {
    return 'Error en la comprobación de la línea de visión: $error';
  }

  @override
  String get losClearAllPoints => 'Borrar todos los puntos';

  @override
  String get losRunToViewElevationProfile =>
      'Ejecute LOS para ver el perfil de elevación';

  @override
  String get losMenuTitle => 'Menú LOS';

  @override
  String get losMenuSubtitle =>
      'Toque nodos o mantenga presionado el mapa para puntos personalizados';

  @override
  String get losShowDisplayNodes => 'Mostrar nodos de visualización';

  @override
  String get losCustomPoints => 'Puntos personalizados';

  @override
  String losCustomPointLabel(int index) {
    return 'Personalizado $index';
  }

  @override
  String get losPointA => 'Punto A';

  @override
  String get losPointB => 'Punto B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antena A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antena B: $value $unit';
  }

  @override
  String get losRun => 'Ejecutar LOS';

  @override
  String get losNoElevationData => 'Sin datos de elevación';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, LOS despejada, margen mínimo $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, bloqueado por $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: comprobando...';

  @override
  String get losStatusNoData => 'LOS: sin datos';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total claro, $blocked bloqueado, $unknown desconocido';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Datos de elevación no disponibles para una o más muestras.';

  @override
  String get losErrorInvalidInput =>
      'Datos de puntos/elevación no válidos para el cálculo de LOS.';

  @override
  String get losRenameCustomPoint =>
      'Cambiar el nombre del punto personalizado';

  @override
  String get losPointName => 'Nombre del punto';

  @override
  String get losShowPanelTooltip => 'Mostrar panel LOS';

  @override
  String get losHidePanelTooltip => 'Ocultar panel LOS';

  @override
  String get losElevationAttribution =>
      'Datos de elevación: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Horizonte radioeléctrico';

  @override
  String get losLegendLosBeam => 'Línea de visión';

  @override
  String get losLegendTerrain => 'Terreno';

  @override
  String get losBlockedSpotsTitle => 'Puntos bloqueados';

  @override
  String get losBlockedSpotsHint =>
      'Seleccione un punto bloqueado para resaltarlo en el mapa.';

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
  String get losSelectedObstructionTitle => 'Obstrucción seleccionada';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Bloqueado por $obstruction $heightUnit, a $distanceFromA de A y a $distanceFromB de B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frecuencia';

  @override
  String get losFrequencyInfoTooltip => 'Ver detalles del cálculo';

  @override
  String get losFrequencyDialogTitle => 'Cálculo del horizonte radioeléctrico';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'A partir de k=$baselineK en $baselineFreq MHz, el cálculo ajusta el factor k a $kFactor para la banda actual de $frequencyMHz MHz, que define el límite curvo del horizonte de radio.';
  }

  @override
  String get contacts_pathTrace => 'Traza de ruta';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Traza de ruta al repetidor';

  @override
  String get contacts_repeaterPing => 'Hacer ping al repetidor';

  @override
  String get contacts_roomPathTrace => 'Traza de ruta al servidor de sala';

  @override
  String get contacts_roomPing => 'Hacer ping al servidor de sala';

  @override
  String get contacts_chatTraceRoute => 'Ruta de trazado';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Traza de ruta a $name';
  }

  @override
  String get contacts_clipboardEmpty => 'El portapapeles está vacío.';

  @override
  String get contacts_invalidAdvertFormat => 'Datos de contacto no válidos';

  @override
  String get contacts_contactImported => 'El contacto ha sido importado.';

  @override
  String get contacts_contactImportFailed =>
      'Contacto no se importó correctamente.';

  @override
  String get discoveredContacts_export => 'Exportar contactos descubiertos';

  @override
  String get discoveredContacts_import => 'Importar contactos descubiertos';

  @override
  String discoveredContacts_exported(String path) {
    return 'Contactos descubiertos exportados a $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Error al exportar contactos descubiertos: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count contactos descubiertos importados.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'No se encontraron contactos en el archivo de importación.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Se importaron $imported contactos descubiertos. Se omitieron $skipped ya conocidos y $invalid entradas ilegibles.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'El archivo no es una exportación de contactos descubiertos.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'El archivo de importación es demasiado grande (máximo $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Error al importar contactos descubiertos: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Anuncio Zero Hop';

  @override
  String get contacts_floodAdvert => 'Anuncio Flood';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Copiar el enlace propio «meshcore://»';

  @override
  String get contacts_addContactFromClipboard =>
      'Agregar contacto con el enlace «meshcore://» del portapapeles';

  @override
  String get contacts_scanQrCode => 'Escanear un Código QR';

  @override
  String get contacts_scanQrInstructions =>
      'Apunta la cámara a un código QR de contacto de MeshCore';

  @override
  String get contacts_qrFromGallery => 'Escanear QR desde la galería';

  @override
  String get contacts_noQrCodeFound =>
      'No se encontró ningún código QR en la imagen seleccionada.';

  @override
  String get contacts_qrGalleryFailed => 'No se pudo abrir la galería.';

  @override
  String get contacts_ShareContact => 'Copiar contacto al portapapeles';

  @override
  String get contacts_ShareContactZeroHop =>
      'Compartir contacto por anuncio de un solo salto';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Contacto enviado por anuncio.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'No se pudo enviar el contacto.';

  @override
  String get contacts_contactAdvertCopied => 'Anuncio copiado al portapapeles.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'No se pudo copiar el anuncio al portapapeles.';

  @override
  String get notification_activityTitle => 'Actividad de MeshCore';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mensajes',
      one: 'mensaje',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mensajes de canal',
      one: 'mensaje de canal',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nuevos nodos',
      one: 'nuevo nodo',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nuevo $contactType descubierto';
  }

  @override
  String get notification_receivedNewMessage => 'Nuevo mensaje recibido';

  @override
  String get notification_sharedLocation => 'Ubicación compartida';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Ubicación compartida: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reaccionó con $emoji';
  }

  @override
  String get notification_sentGif => 'Envió un GIF';

  @override
  String get notification_sentImage => 'Envió una imagen';

  @override
  String get notification_actionReply => 'Responder';

  @override
  String get notification_actionMarkRead => 'Marcar como leído';

  @override
  String get notification_actionMuteChannel => 'Silenciar el canal';

  @override
  String get notification_replyHint => 'Mensaje';

  @override
  String get notification_you => 'Tú';

  @override
  String get notification_replyFailedTitle => 'Respuesta no enviada';

  @override
  String get notification_replyNotConnected =>
      'Sin conexión con una radio. Vuelve a conectarte en MeshCore Open y envía tu respuesta de nuevo.';

  @override
  String get notification_replyTooLong =>
      'Tu respuesta es demasiado larga para enviarla desde una notificación. Envíala desde MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Esta conversación ya no está en la radio conectada.';

  @override
  String get notification_replySendFailed =>
      'Puede que tu respuesta no se haya enviado. Compruébalo en MeshCore Open e inténtalo de nuevo.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open no está en ejecución. Ábrelo y envía tu respuesta de nuevo.';

  @override
  String get settings_gpxExportRepeaters =>
      'Exportar repetidores / servidores de sala a GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exporta repetidores o servidores de sala con una ubicación a un archivo GPX.';

  @override
  String get settings_gpxExportContacts => 'Exportar compañeros a GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Exporta compañeros con una ubicación a un archivo GPX.';

  @override
  String get settings_gpxExportAll => 'Exportar todos los contactos a GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Exporta todos los contactos con una ubicación a un archivo GPX.';

  @override
  String get settings_gpxExportSuccess => 'Archivo GPX exportado con éxito.';

  @override
  String get settings_gpxExportNoContacts => 'No hay contactos para exportar.';

  @override
  String get settings_gpxExportNotAvailable =>
      'No compatible con tu dispositivo o sistema operativo';

  @override
  String get settings_gpxExportError => 'Hubo un error al exportar.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Ubicaciones de repetidores y servidores de sala';

  @override
  String get settings_gpxExportChat => 'Ubicaciones de compañeros';

  @override
  String get settings_gpxExportAllContacts =>
      'Todas las ubicaciones de contactos';

  @override
  String get settings_gpxExportShareText =>
      'Datos del mapa exportados desde meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'Exportación GPX de datos de mapa de meshcore-open';

  @override
  String get snrIndicator_nearByRepeaters => 'Repetidores cercanos';

  @override
  String get snrIndicator_lastSeen => 'Visto por última vez';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Repetidores que tu radio ha oído directamente, del más reciente al más antiguo.';

  @override
  String get snrIndicator_unknownRepeater => 'Repetidor desconocido';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Este repetidor aún no está en tus contactos. Su nombre, ubicación y opciones aparecerán cuando tu radio reciba su anuncio.';

  @override
  String get contactsSettings_title => 'Configuración de contactos';

  @override
  String get contactsSettings_autoAddTitle => 'Detección automática';

  @override
  String get contactsSettings_otherTitle =>
      'Otras configuraciones relacionadas con el contacto';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Agregar usuarios automáticamente';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Permitir que el compañero agregue automáticamente a los usuarios descubiertos.';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Agregar repetidores automáticamente';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Permitir que el compañero agregue automáticamente los repetidores descubiertos.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Agregar automáticamente servidores de sala';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Permitir que el compañero agregue automáticamente los servidores de salas descubiertos.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Agregar sensores automáticamente';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Permitir que el compañero agregue automáticamente los sensores descubiertos.';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Sobreescribir el más antiguo';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Cuando la lista de contactos esté llena, se reemplazará el contacto no favorito más antiguo.';

  @override
  String get discoveredContacts_Title => 'Agregar contactos descubiertos';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Expulsar contactos descubiertos';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Si está activado, la aplicación elimina los contactos descubiertos más antiguos cuando la lista de descubrimiento alcanza su límite de $limit entradas.';
  }

  @override
  String get discoveredContacts_noMatching =>
      'No se encontraron contactos coincidentes';

  @override
  String get discoveredContacts_searchHint => 'Buscar contactos descubiertos';

  @override
  String get discoveredContacts_contactAdded => 'Contacto agregado';

  @override
  String get discoveredContacts_addContact => 'Agregar contacto';

  @override
  String get discoveredContacts_copyContact =>
      'Copiar contacto al portapapeles';

  @override
  String get discoveredContacts_deleteContact => 'Eliminar contacto';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Eliminar Todos los Contactos Descubiertos';

  @override
  String get discoveredContacts_discoverDevices => 'Descubrir dispositivos';

  @override
  String get discoveredContacts_requestName => 'Solicitar nombre';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'No se pudo solicitar el nombre del repetidor';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'No se pudieron descubrir los dispositivos: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      '¿Está seguro de que desea eliminar todos los contactos descubiertos?';

  @override
  String get discoveredContacts_scan => 'Buscar nodos cercanos';

  @override
  String get discoveredContacts_scanTitle => 'Nodos cercanos';

  @override
  String get discoveredContacts_scanExplanation =>
      'Pide a los nodos dentro del alcance directo de radio que se identifiquen. Los repetidores y sensores responden. Los servidores de sala y los compañeros normalmente no.';

  @override
  String get discoveredContacts_scanning => 'Buscando…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodos encontrados',
      one: '1 nodo encontrado',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Ningún nodo respondió. Los repetidores limitan la frecuencia de sus respuestas, así que inténtalo de nuevo en un minuto.';

  @override
  String get discoveredContacts_scanAgain => 'Buscar de nuevo';

  @override
  String get discoveredContacts_scanFailed =>
      'No se pudo enviar la solicitud de búsqueda.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Señal $snr dB · nos oyeron a $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Ya está en contactos';

  @override
  String get discoveredContacts_scanNameLater =>
      'El nombre aparece tras su próximo anuncio';

  @override
  String get chat_sendCooldown =>
      'Por favor, espere un momento antes de reenviar.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Salta a los mensajes más antiguos sin leer';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Cuando abras una conversación con mensajes sin leer, desplázate hacia el primer mensaje sin leer en lugar del más reciente.';

  @override
  String get appSettings_languageHu => 'Húngaro';

  @override
  String get appSettings_languageJa => 'Japonés';

  @override
  String get appSettings_languageKo => 'Coreano';

  @override
  String get radioStats_tooltip => 'Estadísticas de radio y malla';

  @override
  String get radioStats_screenTitle => 'Estadísticas de radio';

  @override
  String get radioStats_sectionSignal => 'Señal';

  @override
  String get radioStats_sectionAirtime => 'Tiempo de emisión';

  @override
  String get radioStats_notConnected =>
      'Conéctese a un dispositivo para visualizar estadísticas de radio.';

  @override
  String get radioStats_firmwareTooOld =>
      'Las estadísticas de radio requieren el firmware Companion v8 o posterior.';

  @override
  String get radioStats_waiting => 'Esperando datos…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Nivel de ruido: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Último RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Último SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Tiempo de emisión TX (total): $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Tiempo de aire RX (total): $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Nivel de ruido (dBm) en muestras recientes.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Nivel de ruido: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Obteniendo estadísticas de la radio…';

  @override
  String get radioStats_settingsTile => 'Estadísticas de radio';

  @override
  String get radioStats_settingsSubtitle =>
      'Nivel de ruido, RSSI, SNR y tiempo de transmisión';

  @override
  String get translation_title => 'Traducción';

  @override
  String get translation_enableTitle => 'Habilitar la traducción';

  @override
  String get translation_enableSubtitle =>
      'Traducir los mensajes entrantes y permitir la traducción previa al envío.';

  @override
  String get translation_composerTitle => 'Traducir antes de enviar';

  @override
  String get translation_composerSubtitle =>
      'Controla el estado predeterminado del icono de traducción del editor de mensajes.';

  @override
  String get translation_autoIncomingTitle =>
      'Traducir mensajes automáticamente';

  @override
  String get translation_autoIncomingSubtitle =>
      'Traduce mensajes para notificaciones y para chats o canales automáticamente.';

  @override
  String get translation_translateMessage => 'Traducir mensaje';

  @override
  String get translation_targetLanguage => 'Idioma de destino';

  @override
  String get translation_useAppLanguage =>
      'Utilizar el idioma de la aplicación';

  @override
  String get translation_downloadedModelLabel => 'Modelo descargado';

  @override
  String get translation_presetModelLabel =>
      'Modelo predefinido de Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL manual del modelo';

  @override
  String get translation_downloadModel => 'Descargar el modelo';

  @override
  String get translation_downloading => 'Descargando...';

  @override
  String get translation_working => 'Trabajando...';

  @override
  String get translation_stop => 'Detener';

  @override
  String get translation_mergingChunks =>
      'Combinando los fragmentos descargados en el archivo final...';

  @override
  String get translation_downloadedModels => 'Modelos descargados';

  @override
  String get translation_deleteModel => 'Eliminar modelo';

  @override
  String get translation_modelDownloaded => 'Modelo de traducción descargado.';

  @override
  String get translation_downloadStopped => 'La descarga se ha detenido.';

  @override
  String translation_downloadFailed(String error) {
    return 'No se pudo descargar: $error';
  }

  @override
  String get translation_enterUrlFirst =>
      'Primero, introduzca la URL del modelo.';

  @override
  String get scanner_linuxPairingShowPin => 'Mostrar código PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Ocultar PIN';

  @override
  String get scanner_linuxPairingPinTitle =>
      'PIN para emparejar dispositivos Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Introduzca el código PIN para $deviceName (deje en blanco si no hay ninguno).';
  }

  @override
  String get translation_messageTranslation => 'Traducción del mensaje';

  @override
  String get translation_translateBeforeSending => 'Traducir antes de enviar';

  @override
  String get translation_composerEnabledHint =>
      'Los mensajes serán traducidos antes de ser enviados.';

  @override
  String get translation_composerDisabledHint =>
      'Envía los mensajes en el idioma en que se escribieron.';

  @override
  String translation_translateTo(String language) {
    return 'Traducir a $language';
  }

  @override
  String get translation_translationOptions => 'Opciones de traducción';

  @override
  String get translation_systemLanguage => 'Idioma del sistema';

  @override
  String get background_serviceTitle => 'MeshCore en ejecución';

  @override
  String get background_serviceText => 'Manteniendo el nodo conectado';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Eliminado $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'No se pudo eliminar: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'No se pudo actualizar el canal: $error';
  }

  @override
  String get channels_mcmpCompression => 'Compresión MCMP';

  @override
  String get channels_mcmpCompressionDescription =>
      'Usando el modelo mesh-compressor';

  @override
  String get channels_copyPath => 'Copiar la ruta del mensaje';

  @override
  String get channels_copyPathExtended =>
      'Copiar la ruta del mensaje (ampliada)';

  @override
  String get channels_copiedPath => 'Ruta del mensaje copiada';

  @override
  String get channels_copyPathFailed =>
      'No se ha podido copiar la ruta del mensaje';

  @override
  String get settings_copyMsgPathTitle =>
      'Configurar la copia de la ruta del mensaje';

  @override
  String get settings_copyMsgPathDscr =>
      'Editar la plantilla con la que se compone la información de la ruta de un mensaje de canal';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Edición de la plantilla';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Usa las plantillas de sustitución:\n%hopInd% - orden del salto\n%hopKey% - prefijo del salto\n%hopName% - nombre del salto\n%collisionMarker% - marca de colisión de repetidores\n%div% - separador (se omite en el último salto)\n%hops% - cantidad de saltos\n\\n - salto de línea';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Mensaje final';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Plantillas disponibles:\n%senderName% - nombre del remitente\n%path% - ruta ya compuesta\n%hops% - cantidad de saltos\n\\n - salto de línea';

  @override
  String get settings_channelsSendAsBinary =>
      'Enviar los formatos ampliados en binario (canales)';

  @override
  String get settings_dmSendAsBinary =>
      'Enviar los formatos ampliados en binario (mensajes directos)';

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Repetidor';

  @override
  String get contact_typeRoom => 'Sala';

  @override
  String get contact_typeSensor => 'Sensor';

  @override
  String get contact_typeUnknown => 'Desconocido';

  @override
  String get map_zoomIn => 'Acercar';

  @override
  String get map_zoomOut => 'Alejar';

  @override
  String get map_centerMap => 'Centrar mapa';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth requiere un navegador Chromium.';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'Confirmado mediante GPS';

  @override
  String get pathTrace_legendInferred => 'Posición estimada';

  @override
  String get pathMap_viewSingle => 'Individual';

  @override
  String get pathMap_viewCombined => 'Combinado';

  @override
  String get pathMap_play => 'Reproducir';

  @override
  String get pathMap_pause => 'Pausa';

  @override
  String get pathMap_replay => 'Repetir';

  @override
  String get pathMap_stepBack => 'Salto anterior';

  @override
  String get pathMap_stepForward => 'Siguiente salto';

  @override
  String get pathMap_animationOn => 'Mostrar animación del paquete';

  @override
  String get pathMap_animationOff => 'Ocultar la animación del paquete';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Salto $current de $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Rutas observadas: $count';
  }

  @override
  String get pathMap_primary => 'Principal';

  @override
  String pathMap_alternate(int index) {
    return 'Alternativo $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltos',
      one: '1 salto',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Segmento compartido';

  @override
  String get pathMap_legendEstimated => 'Segmento estimado';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Utilizado en $count rutas.';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltos no tienen ubicación — la ruta mostrada es parcial',
      one: '1 salto no tiene ubicación — la ruta mostrada es parcial',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Mostrar todas';

  @override
  String get pathMap_hidePath => 'Ocultar ruta';

  @override
  String get pathMap_showPath => 'Mostrar ruta';

  @override
  String get pathMap_collapsePanel => 'Cerrar panel';

  @override
  String get pathMap_expandPanel => 'Ampliar panel';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Sin ubicación';

  @override
  String get pathMap_followPacket => 'Seguir paquete';

  @override
  String get pathMap_unfollowPacket => 'Dejar de seguir el paquete';

  @override
  String get chat_canvas => 'Lienzo MCOimg';

  @override
  String get chat_canvasV4Title => 'Lienzo vectorial MCOimg v4';

  @override
  String get chat_canvasV4SetupTitle => 'Nuevo lienzo vectorial';

  @override
  String get chat_canvasV4Grid => 'Cuadrícula de coordenadas';

  @override
  String get chat_canvasV4GridDescription =>
      'Una cuadrícula más pequeña reduce el payload; una más grande mejora la precisión al colocar las figuras.';

  @override
  String get chat_canvasV4Background => 'Fondo';

  @override
  String get chat_canvasV4Transparent => 'Transparente';

  @override
  String get chat_canvasV4Fill => 'Relleno';

  @override
  String get chat_canvasV4Stroke => 'Contorno';

  @override
  String get chat_canvasV4StrokeWidth => 'Grosor del contorno';

  @override
  String get chat_canvasV4Closed => 'Cerrar la figura';

  @override
  String get chat_canvasV4HideFigure => 'Ocultar figura';

  @override
  String get chat_canvasV4ShowFigure => 'Mostrar figura';

  @override
  String get chat_canvasV4MoveUp => 'Subir';

  @override
  String get chat_canvasV4MoveDown => 'Bajar';

  @override
  String get chat_canvasV4Objects => 'Figuras';

  @override
  String get chat_canvasV4NoObjects => 'Todavía no hay figuras en el lienzo';

  @override
  String get chat_canvasV4Calculate => 'Calcular la imagen final';

  @override
  String get chat_canvasV4Redo => 'Rehacer';

  @override
  String get chat_canvasV4CanvasSettings => 'Ajustes del lienzo';

  @override
  String get chat_canvasV4InvalidSize => 'De 1 a 256';

  @override
  String get chat_canvasV4LoadReference => 'Cargar imagen de referencia';

  @override
  String get chat_canvasV4HideReference => 'Ocultar imagen de referencia';

  @override
  String get chat_canvasV4ShowReference => 'Mostrar imagen de referencia';

  @override
  String get chat_canvasV4RemoveReference => 'Eliminar imagen de referencia';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'La imagen de referencia no se incluye en el payload';

  @override
  String get chat_canvasV4PaletteFull => 'El documento ya usa 64 colores';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes bytes';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'El payload supera el tamaño disponible en $bytes bytes';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Aplicar estilo';

  @override
  String get chat_canvasV4WaveHint =>
      'Indica el inicio, el final y la profundidad de la onda';

  @override
  String get chat_canvasV4ToolSelect => 'Seleccionar y mover';

  @override
  String get chat_canvasV4ToolDot => 'Punto';

  @override
  String get chat_canvasV4ToolPencil => 'Lápiz';

  @override
  String get chat_canvasV4ToolLine => 'Línea';

  @override
  String get chat_canvasV4ToolPolyline => 'Polilínea';

  @override
  String get chat_canvasV4PolylineHint =>
      'Coloca los vértices del contorno. Toca el primer vértice o elige cómo terminar.';

  @override
  String get chat_canvasV4FinishOpen => 'Terminar abierta';

  @override
  String get chat_canvasV4FinishClosed => 'Cerrar';

  @override
  String get chat_canvasV4ToolRect => 'Rectángulo';

  @override
  String get chat_canvasV4ToolEllipse => 'Elipse';

  @override
  String get chat_canvasV4ToolCircle => 'Círculo';

  @override
  String get chat_canvasV4ToolWave => 'Onda';

  @override
  String get chat_canvasCrop => 'Recortar/ampliar';

  @override
  String get chat_canvasResize => 'Comprimir/estirar';

  @override
  String get chat_canvasUnlockSize => 'Desbloquear el tamaño del lienzo';

  @override
  String get chat_canvasFormatVer => 'Versión del códec';

  @override
  String get chat_canvasPalette => 'Paleta';

  @override
  String get chat_canvasPaletteShow => 'Mostrar la paleta';

  @override
  String get chat_canvasPaletteMode => 'Perfil de paleta';

  @override
  String get chat_canvasPaletteDynamic => 'Dinámica';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Conjunto base para la paleta dinámica';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Colores realmente usados';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      '¡Atención! ¡Usa la paleta dinámica con criterio! Está pensada sobre todo para imágenes con degradados, para construir una paleta más pequeña y usar colores que no pertenecen a una misma paleta base. Como referencia: una paleta base más pequeña reduce el coste de codificar la información sobre los tonos usados, y un número total de colores menor reduce el coste de cada píxel del lienzo.';

  @override
  String get chat_canvasPaletteAlpha => 'Color de transparencia';

  @override
  String get chat_canvasChangeSize => 'Cambiar el tamaño del lienzo';

  @override
  String get chat_canvasTrim => 'Recortar el espacio vacío';

  @override
  String get chat_canvasWidth => 'Ancho';

  @override
  String get chat_canvasHeight => 'Alto';

  @override
  String get chat_canvasGridShow => 'Mostrar la rejilla';

  @override
  String get chat_canvasRulerShow => 'Mostrar la regla';

  @override
  String get chat_canvasGridColor => 'Color de la rejilla';

  @override
  String get chat_canvasSave => 'Guardar en un archivo';

  @override
  String get chat_canvasLoad => 'Cargar desde un archivo';

  @override
  String get chat_formatBold => 'Negrita';

  @override
  String get chat_formatItalic => 'Cursiva';

  @override
  String get chat_formatUnderline => 'Subrayado';

  @override
  String get chat_formatStrikethrough => 'Tachado';

  @override
  String get chat_formatMono => 'Monoespaciado';

  @override
  String get chat_formatColor => 'Color del texto';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'No se ha podido enviar: el payload se ha excedido en $count bytes. Reduce la cantidad de detalles o el tamaño del lienzo.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Payload actual: $payload';
  }

  @override
  String get chat_canvasActive => 'Mostrar el lienzo';

  @override
  String get chat_canvasShowLockBtn => 'Mostrar el botón de bloqueo del lienzo';

  @override
  String get chat_canvasSendToEdit => 'Enviar al lienzo';

  @override
  String get chat_canvasSendToGallery => 'Guardar en la galería';

  @override
  String get chat_canvasGalleryShowPNG => 'Mostrar el original (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Mostrar como Bin';

  @override
  String get chat_canvasGalleryRemove => 'Eliminar';

  @override
  String get chat_canvasGalleryRemoveConfirm =>
      '¿Eliminar la imagen de la galería?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'Versión de MCOimg: $received, el códec actual admite hasta $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Guardar en un archivo binario';

  @override
  String chat_canvasCannotSend(int count) {
    return 'No se ha podido enviar: el payload se ha excedido en $count bytes. Edita la imagen e inténtalo de nuevo.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Nivel de compresión';

  @override
  String get chat_canvasCompressionLevelNormal => 'Normal';

  @override
  String get chat_canvasCompressionLevelHigh => 'Alto';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Extremo';

  @override
  String get chat_showHops => 'Mostrar los saltos';

  @override
  String get settings_modSettings => 'Ajustes de la modificación';

  @override
  String get settings_modSettingsSubtitle =>
      'Esta sección reúne opciones que no existen en el meshcore_open original';

  @override
  String get settings_modSettingsGeneral => 'General';

  @override
  String get settings_modSettingsVisual => 'Aspecto';

  @override
  String get settings_modSettingsMessaging => 'Mensajería';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Versión';

  @override
  String get settings_mcmp_useSign => 'Firma de mensajes';

  @override
  String get settings_mcmp_signed => 'Con verificación de la firma';

  @override
  String get settings_mcmp_noSign => 'Sin firma';

  @override
  String get settings_mcmp_senderNameCollision =>
      '¡El nombre del remitente no es único!';

  @override
  String get chat_mcmpSignatureValid => 'La firma es válida';

  @override
  String get chat_mcmpSignatureInvalid => '¡Firma no válida!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'La firma no se puede verificar: el remitente no está en los contactos';

  @override
  String get chat_mcmpSignatureTransport =>
      'Autenticado por el cifrado del transporte';

  @override
  String get chat_mcmpManualRecheckSign => 'Volver a comprobar la firma';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Comprobación de la firma';

  @override
  String get chat_mcmpSigningFailed => 'No se ha podido firmar el mensaje';

  @override
  String get chat_mcmpAnswerTo => 'Respuesta MCMPv3 a';

  @override
  String get chat_mcmpSignedTimestamp => 'Marca de tiempo MCMP';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'La marca de tiempo MCMP difiere de la del paquete en $time segundos';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'La marca de tiempo MCMP firmada difiere notablemente de la hora de recepción, en $time segundos';
  }

  @override
  String get chat_timestampPacket => 'Marca de tiempo del paquete';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: mostrar la etiqueta de versión del formato';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: mostrar la etiqueta del algoritmo de codificación';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: mostrar el peso de la imagen (bytes)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: mostrar la resolución';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Mostrar los originales de las imágenes en lugar de las versiones LoRa';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Escalar los originales en los chats';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Límite de tamaño de los reemplazos lottie';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Escalar como Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Aumentar la nitidez de los originales en los chats';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      '¡Atención! ¡Desactiva la animación de los GIF!';

  @override
  String get settings_modSettingsHideChInd => 'Ocultar el índice del canal';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Mostrar el nombre del remitente en la vista previa del canal';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Ocultar las estadísticas de radio en la cabecera';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'Indicador SNR: activarse con todas las respuestas de los repetidores, no solo con los anuncios';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Mostrar las citas de los mensajes entrantes como menciones';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Estilo simplificado de las menciones en los mensajes';

  @override
  String get settings_modSettingsSharedMsgHistory =>
      'Historial de mensajes compartido';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Combinación del historial de mensajes recibido de distintos dispositivos; el historial resultante se guarda solo en la aplicación';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Desactivado';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Solo canales';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Solo contactos';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Todos los chats';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Mostrar el grado de compresión';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Tener en cuenta también el nombre del nodo';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Ocultar el panel de zoom en el mapa';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Mostrar la región del mensaje';

  @override
  String channels_messageRegion(String region) {
    return 'Región: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'desconocida';

  @override
  String get channels_messageRegionNotMatchesWithKnown => 'sin coincidencias';

  @override
  String get channels_messageRegionEmpty => 'sin asignar';

  @override
  String get settings_defaultRegionScope => 'Región del nodo por defecto';

  @override
  String get settings_defaultRegionScopeChanged =>
      'Región por defecto cambiada';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'No se ha podido cambiar la región';

  @override
  String get settings_defaultRegionScopeEmpty => 'Sin asignar';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Espera a que termine la sincronización';

  @override
  String get common_reset => 'Restablecer';

  @override
  String get connection_autoconnect => 'Conexión automática';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'No se han oído retransmisiones durante $time s.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Marcar los mensajes como no enviados si no se oyen retransmisiones en estos segundos:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      '¡Atención! Por un mecanismo del firmware del nodo, los mensajes de canal de más de ~133 bytes no pueden recibir físicamente confirmaciones y siempre se marcarán como fallidos. Usa esta opción junto con el límite de payload en los ajustes de la aplicación.';

  @override
  String get settings_selfTelemetryShow => 'Ver los sensores';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Ordenar los canales por mensajes no leídos';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'Mantener la conexión TCP en segundo plano';

  @override
  String get settings_modSettingsDPIchange => 'Ajuste del DPI';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Aplicar a los iconos';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Nombres de remitente monocromos';

  @override
  String get chat_MCOimgOpenGallery => 'Abrir la galería MCOimg';

  @override
  String get chat_additionalActions => 'Menú de acciones';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'General';

  @override
  String get mcogallery_addPack => 'Añadir paquete';

  @override
  String get mcogallery_removePack => 'Eliminar paquete';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Confirma la eliminación del paquete «$name»';
  }

  @override
  String get mcogallery_addGroup => 'Añadir grupo';

  @override
  String get mcogallery_removeGroup => 'Eliminar grupo';

  @override
  String get mcogallery_showLora => 'Mostrar la variante LoRa';

  @override
  String get mcogallery_showPacked => 'Mostrar la variante mejorada';

  @override
  String get chat_sendSelfContact => 'Enviar mi contacto';

  @override
  String get chat_sendContact => 'Compartir contacto';

  @override
  String get chat_addContact => 'Añadir contacto';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact =>
      'El contacto ya existe, ¿reemplazarlo?';

  @override
  String get contacts_addContactByPubkey => 'Añadir contacto por clave';

  @override
  String get contacts_addContactByPubkey_contactType => 'Tipo de contacto';

  @override
  String get chat_contactIsYou => 'Es tu propio contacto';

  @override
  String chat_contactType(String contacttype) {
    return 'Tipo de contacto: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Nodo';

  @override
  String get chat_contactTypeRepeater => 'Repetidor';

  @override
  String get chat_contactTypeRoom => 'Servidor de sala';

  @override
  String get chat_contactTypeSensor => 'Sensor';

  @override
  String get chat_myLocation => 'Enviar mi ubicación';

  @override
  String get chat_locationFromMap => 'Enviar coordenadas del mapa';

  @override
  String get settings_modSettingsRoomServer => 'Servidores de sala y contactos';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Mostrar los servidores con historial en la misma pantalla que los canales';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Mostrar los contactos con historial en la misma pantalla que los canales';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Mantener el comportamiento anterior de arrastrar y soltar: cambiar el orden de los canales cambia su orden en el nodo, y no se pueden ordenar los contactos ni los servidores';

  @override
  String get settings_modSettingsMapAndLocation => 'Mapa y ubicación';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Solicitar siempre la ubicación al abrir el mapa';

  @override
  String get settings_modSettingsExactQuote =>
      'Usar citas precisas en los mensajes normales';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Límite de bytes para construir la cita';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'El límite predeterminado es 30. Además del límite, se añaden 5 bytes que dan formato a la cita para los clientes que no admiten esta función';

  @override
  String get settings_appSettingsCustomChemistry => 'Personalizada';

  @override
  String get map_clearDiscoveredContactsCache =>
      'Borrar la caché local de nodos';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      '¿Seguro que quieres borrar la caché de contactos descubiertos? Esto no afectará a los contactos del propio nodo.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Actividad de los repetidores';

  @override
  String get app_connectionLostReconnect =>
      'Se ha perdido la conexión con el nodo, reconectando...';

  @override
  String get app_connectionLostReconnected =>
      'Conexión con el nodo restablecida';

  @override
  String get app_connectionLostBreaked => 'Conexión con el nodo interrumpida';

  @override
  String get contacts_batchOperations => 'Operaciones masivas';

  @override
  String get contacts_batchOperations_notSelected =>
      '¡No has seleccionado ningún contacto para procesar!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      '¿Eliminar los contactos seleccionados de la memoria del nodo?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'Los contactos seleccionados se han eliminado';

  @override
  String get contacts_batchOperations_removeFail =>
      'No se han podido eliminar los contactos: comprueba la lista de nuevo';

  @override
  String get contacts_batchOperations_commonSuccess =>
      'La operación se ha realizado correctamente';

  @override
  String get contacts_batchOperations_commonFail =>
      'No se ha podido completar la operación';

  @override
  String get contacts_batchOperations_selectFiltered =>
      'Seleccionar los filtrados';

  @override
  String get chat_searchMessages => 'Buscar mensajes';

  @override
  String get chat_searchMessages_placeholder =>
      'Desde 3 caracteres, sin distinguir mayúsculas';

  @override
  String get chat_searchMessages_results => 'Resultados de la búsqueda';

  @override
  String chat_searchMessages_results_found(int count) {
    return '$count mensajes encontrados';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Canal $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Sala $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Conversación con $name';
  }

  @override
  String get app_offline => 'Sin conexión';

  @override
  String get app_offline_unableToMessage =>
      'No puedes enviar mensajes ni realizar otras acciones sin conexión';

  @override
  String get app_offline_sharedMode => 'Historial combinado';

  @override
  String get settings_infoHardware => 'Hardware';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3.0-4.35V)';

  @override
  String get chat_sendImage => 'Enviar imagen';

  @override
  String get chat_imagePickFailed => 'No se pudo abrir esa imagen';

  @override
  String get imageMessages_enableTitle => 'Mensajes de imagen';

  @override
  String get imageMessages_enableSubtitle =>
      'Enviar imágenes a través de la malla. Requiere descargar una sola vez un modelo de imagen.';

  @override
  String get imageMessages_modelSectionTitle => 'Modelo de imagen';

  @override
  String get imageMessages_downloadModel => 'Descargar';

  @override
  String get imageMessages_cancelDownload => 'Cancelar';

  @override
  String get imageMessages_removeModel => 'Eliminar modelo';

  @override
  String get imageMessages_modelReady => 'Listo';

  @override
  String get imageMessages_modelNotPublished =>
      'Aún no publicado — esta versión no puede descargarlo.';

  @override
  String get imageMessages_downloadFailed =>
      'El modelo de imagen no pudo ser descargado.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Procesar imágenes automáticamente';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstruya cada imagen tan pronto como llegue. Utiliza aproximadamente 2 GB de memoria durante un segundo cada vez; desactívelo para reconstruir con un toque.';

  @override
  String get imageSend_title => 'Enviar imagen';

  @override
  String get imageSend_cropNote =>
      'Redimensionado a 512 × 512 · la relación de aspecto no se conservó';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Comprimido a unos $bytes bytes. El modelo del receptor lo reconstruye, así que los detalles serán distintos.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'Lo que ven los destinatarios';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Este dispositivo no puede previsualizar la reconstrucción.';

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
      'El modelo de imagen aún no se ha descargado. Descárgalo en Configuración para enviar imágenes.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'En emisión';

  @override
  String get imageSend_quality => 'Calidad';

  @override
  String get imageSend_qualityStandard => 'Estándar';

  @override
  String get imageSend_qualityHigh => 'Alta';

  @override
  String get imageSend_packetsLabel => 'Paquetes';

  @override
  String get imageSend_airtimeLabel => 'Tiempo en el aire';

  @override
  String get imageSend_sizeLabel => 'Carga útil';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paquetes',
      one: 'paquete',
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
  String get imageSend_radioUnknownTitle =>
      'Configuración de radio desconocida';

  @override
  String get imageSend_radioUnknownBody =>
      'Conéctese a un dispositivo para que se pueda calcular el tiempo en el aire.';

  @override
  String get imageSend_longSendTitle => 'Larga transmisión';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Esto ocupará el canal durante aproximadamente $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Enrutamiento Flood: cada repetidor dentro del rango retransmite cada paquete, por lo que el canal permanece ocupado durante más tiempo que esto.';

  @override
  String get imageSend_parityTitle => 'Paquete de recuperación';

  @override
  String get imageSend_paritySubtitle =>
      'Un paquete adicional. Los mensajes grupales no reciben confirmación, por lo que esto permite al receptor reconstruir la imagen si se pierde un solo paquete.';

  @override
  String get imageSend_send => 'Enviar';

  @override
  String get imageSend_cancel => 'Cancelar';

  @override
  String get imageSend_encodeFailed => 'Esta imagen no pudo ser codificada.';

  @override
  String get imageSend_codecDownloading =>
      'El modelo de imagen todavía se está descargando.';

  @override
  String get imageSend_codecUnavailable =>
      'El envío de imágenes no está disponible en este dispositivo.';

  @override
  String get imageSend_codecDisabled =>
      'Los mensajes de imagen están desactivados en la configuración.';

  @override
  String get imageSend_deviceUnsupported =>
      'Esta radio no puede enviar paquetes de imagen. Conecte un dispositivo con el firmware Companion versión 1.15.0 o superior.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Las imágenes se transmiten como datos grupales, por lo que solo se pueden enviar a un canal, no mediante mensajes directos.';

  @override
  String get imageSend_tooLarge =>
      'Esa imagen se codificó en más paquetes de los que permite el formato de malla.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paquetes',
      one: 'paquete',
    );
    return 'Imagen enviada como $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'La imagen no pudo ser enviada: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Envío de imagen — paquete $sent de $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Nodo $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received de $total paquetes';
  }

  @override
  String get receivedImage_queued => 'Esperando la decodificación';

  @override
  String get receivedImage_tapToDecode => 'Toque para decodificar';

  @override
  String get receivedImage_decoding =>
      'Reconstruyendo… aproximadamente 1 segundo';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Imagen incompleta — $received de $total paquetes llegados';
  }

  @override
  String get receivedImage_corrupt => 'La imagen no pudo ser reconstruida';

  @override
  String get receivedImage_decoderMissing =>
      'Imagen recibida — la decodificación de imágenes está desactivada';

  @override
  String get receivedImage_evicted => 'Imagen ya no almacenada';

  @override
  String get receivedImage_retry => 'Inténtalo de nuevo';

  @override
  String get receivedImage_decodeAgain => 'Decodificar de nuevo';

  @override
  String get receivedImage_openSettings => 'Configurar';

  @override
  String get receivedImage_tapToProcess => 'Toque para procesar';

  @override
  String get receivedImage_save => 'Guardar imagen';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Reconstruido por IA a partir de $bytes bytes; los detalles finos se generan, no se transmiten.';
  }

  @override
  String get receivedImage_packetInfo => 'Información del paquete';

  @override
  String get receivedImage_parityRecovered =>
      'Un paquete se reconstruyó a partir del paquete de recuperación.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Reconstruido en $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'No se pudo guardar la imagen';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'paquetes',
      one: 'paquete',
    );
    return '$bytes bytes · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds segundos';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String get map_copyCoordsFromMap => 'Copiar coordenadas';

  @override
  String get map_coordsCopied => 'Coordenadas copiadas';

  @override
  String get appSettings_yandexApiKey => 'Clave de Yandex Tiles API';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Sin configurar: se muestra OpenStreetMap';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Introduce tu propia clave del panel de desarrollador de Yandex. El plan gratuito de Tiles API permite hasta 30 solicitudes por segundo. Datos del mapa © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Secreto de firma de Yandex';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Sin configurar: las solicitudes se envían sin firma';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Opcional. Pega el secreto de firma asociado a tu clave en la consola de Yandex. Con el modo de firma opcional, las solicitudes sin firma también funcionan.';

  @override
  String get appSettings_yandexTileScale => 'Resolución de teselas de Yandex';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Actual: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Los valores más altos solicitan la misma tesela en mayor tamaño de píxel: más nítida en pantallas densas, pero más tráfico y espacio en caché.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Teselas del mapa de Yandex Maps. Condiciones de uso: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Mostrar marcadores de...';

  @override
  String get map_markerStyleTitle => 'Estilo del marcador';

  @override
  String get map_markerStyleColor => 'Color de relleno';

  @override
  String get map_markerStyleIcon => 'Icono';

  @override
  String get map_removeMarkerForEveryone => 'Quitar para todos';

  @override
  String get chat_poiRemoved => 'POI eliminado';

  @override
  String get chat_blockSender => 'Bloquear remitente';

  @override
  String get chat_unblockSender => 'Desbloquear remitente';

  @override
  String get chat_senderBlocked => 'remitente bloqueado';

  @override
  String get chat_blockedSenders => 'Remitentes bloqueados';

  @override
  String get chat_blockedSendersEmpty => 'No hay remitentes bloqueados';

  @override
  String get chat_blockedSendersAllChannels => 'Todos los canales';

  @override
  String get chat_blockSenderName => 'Nombre del remitente';

  @override
  String get chat_hideBlockedSenderMessages => 'Ocultar las filas de mensajes';

  @override
  String get chat_showBlockedSenderMessages => 'Mostrar las filas de mensajes';

  @override
  String get imageSend_previewShowAsReceived => 'Ver como lo recibirán';

  @override
  String get imageSend_previewShowOriginal => 'Ver original';

  @override
  String get imageSend_previewAsReceived =>
      'Así verán la imagen los destinatarios';

  @override
  String get imageSend_previewDecodeFailed =>
      'No se pudo decodificar la vista previa';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Mostrar SNR/RSSI del último salto en los canales';

  @override
  String get repeater_cliClearNeighbors => 'Borrar lista de vecinos';

  @override
  String get settings_backgroundPermissions =>
      'Volver a solicitar permisos en segundo plano';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Comprobar la exención de optimización de batería y solicitarla de nuevo';

  @override
  String get settings_backgroundPermissionsGranted =>
      'El permiso ya está concedido';

  @override
  String get chat_selectSendAction => 'Seleccionar acción de envío';

  @override
  String get chat_sendImageLora => 'Enviar imagen mediante MeshCore';

  @override
  String get reaction_report => 'Reacciones con emoji';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'El historial de mensajes se migró parcialmente';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Durante la migración no se pudieron recuperar $histories conversaciones ni $messages mensajes sueltos. El resto del historial se conservó.';
  }

  @override
  String get messageHistoryMigrationManage => 'Gestionar el almacenamiento';

  @override
  String get settings_modSettingsMessageStorage => 'Almacenamiento de mensajes';

  @override
  String get messageHistoryDatabaseTitle => 'Gestión de la base de datos';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Estadísticas, recuperación y mantenimiento del historial de mensajes';

  @override
  String get messageHistoryDatabaseOverview => 'Estado de la base de datos';

  @override
  String get messageHistoryDatabasePath => 'Ruta de la base de datos';

  @override
  String get messageHistoryDatabaseFileSize => 'Tamaño del archivo';

  @override
  String get messageHistoryDatabaseDirectCount => 'Mensajes directos';

  @override
  String get messageHistoryDatabaseChannelCount => 'Mensajes de canales';

  @override
  String get messageHistoryDatabaseReclaimable => 'Espacio recuperable';

  @override
  String get messageHistoryDatabaseQuarantine => 'Cuarentena de la migración';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Entradas rechazadas: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty =>
      'No hay entradas rechazadas';

  @override
  String get messageHistoryDatabaseRetry => 'Reintentar la recuperación';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Volver a comprobar la cuarentena con el analizador actual y devolver al historial los mensajes reparados.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Recuperados: $restored, restantes: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Exportar diagnóstico';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Crear un informe sin el texto de los mensajes ni las claves de los contactos.';

  @override
  String get messageHistoryDatabaseRecovery => 'Exportar datos de recuperación';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Crear un archivo solo con las entradas rechazadas. Puede contener conversaciones privadas.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Exportación de datos confidenciales';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'El archivo de recuperación contiene el texto original de los mensajes rechazados y los identificadores de las conversaciones. Revísalo antes de compartirlo con alguien.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      '¿Eliminar la cuarentena tras la exportación?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'El archivo de recuperación ya se ha guardado. ¿Eliminar de la base de datos los datos rechazados que se han exportado?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Eliminar la cuarentena';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Eliminar los datos rechazados sin posibilidad de recuperarlos.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      '¿Eliminar los datos rechazados?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'Tras la eliminación, los mensajes en cuarentena ya no se podrán recuperar ni exportar.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Mantenimiento';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Liberar espacio no utilizado';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Devolver gradualmente al sistema operativo las páginas de SQLite que no se usan.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Esta base de datos requiere primero un VACUUM completo.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (reconstruir la base por completo)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Reconstruir por completo el archivo de la base de datos. Puede llevar tiempo y requerir espacio libre adicional.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      '¿Reconstruir por completo la base de datos?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'No cierres la aplicación hasta que termine la operación. SQLite puede necesitar espacio adicional del tamaño de la base de datos actual.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Copiar la ruta';

  @override
  String get messageHistoryDatabasePathCopied => 'Ruta copiada';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Archivo guardado: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'Archivo enviado al menú de compartir del sistema';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Entradas eliminadas: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Operación completada';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'La operación no se completó: $error';
  }

  @override
  String get settings_supportDevelopment => 'Apoyar el desarrollo';

  @override
  String get donate_intro =>
      '¡Gracias por pasarte!\nSi te gusta esta modificación, puedes apoyar su desarrollo con una donación.';

  @override
  String get donate_tipLinkLabel => 'Enlace para propinas:';

  @override
  String get donate_upstreamAuthor =>
      'El autor del meshcore_open original — zjs81 — acepta donaciones aquí:';

  @override
  String get chat_canvasV4ToolText => 'Texto';

  @override
  String get chat_canvasV4TextAlignLeft => 'Izquierda';

  @override
  String get chat_canvasV4TextAlignCenter => 'Centro';

  @override
  String get chat_canvasV4TextAlignRight => 'Derecha';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Ancho del área: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Tamaño de fuente: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Enviar un mensaje normal si es más compacto';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Recuperar las repeticiones de paquetes largos';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Reconocer una copia del registro RX de nuestro propio mensaje de canal recortada por el límite de trama BLE';

  @override
  String get chat_canvasV4TextSize => 'Tamaño del texto';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Se recibió un paquete de subtipo desconocido ($namespace, subtipo $subtype versión $version); puede que haga falta actualizar la aplicación';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Se recibió un paquete en un formato que esta aplicación no puede leer ($namespace); puede que haga falta actualizar la aplicación';
  }

  @override
  String get chat_showWithoutMarkdown => 'Mostrar sin Markdown';

  @override
  String get chat_showWithMarkdown => 'Mostrar con Markdown';

  @override
  String get channels_scanQrInstructions =>
      'Apunte la cámara a un código QR de canal';

  @override
  String get channels_invalidQrCode => 'Este no es un código QR de canal';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'El canal \"$name\" ya está añadido';
  }

  @override
  String get channels_shareQrHint =>
      'Escanee el código QR para añadir el canal.';

  @override
  String get channels_shareSecretKey => 'Clave secreta';

  @override
  String get channels_shareRegionScope => 'Región del canal';

  @override
  String get channels_shareKeyCopied => 'Clave secreta copiada';

  @override
  String get channels_shareLinkCopied => 'Enlace copiado';

  @override
  String get channels_shareQrTapToCopy =>
      'Toque el código QR para copiarlo como imagen.';

  @override
  String get channels_shareQrTapToShare =>
      'Toque el código QR para guardarlo o compartirlo como imagen.';

  @override
  String get channels_shareQrImageCopied => 'Código QR copiado como imagen';

  @override
  String get channels_shareQrImageFailed =>
      'No se pudo preparar la imagen del código QR';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'El canal $name ya existe. ¿Actualizar sus propiedades?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Recibir mensajes directos sin esperar a que se complete la ruta';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      '¡Atención! La clave privada del nodo se exportará a la memoria de la aplicación para que sea la propia aplicación, y no el nodo, quien descifre el paquete.';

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
      '¿Activar la recepción acelerada de mensajes directos?\nPara ello, la clave privada del nodo se extraerá a la memoria RAM de la aplicación.';

  @override
  String get channelPath_incompletePaths => 'Rutas incompletas';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Ruta incompleta $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Copiar la ruta inversa';

  @override
  String get channelPath_invertedPathCopied => 'Ruta inversa copiada';

  @override
  String get discoveredContacts_alreadyAdded =>
      'El nodo ya está en los contactos';

  @override
  String get chat_floodRegionNode => 'Región del nodo';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Región del nodo: $region';
  }

  @override
  String get chat_floodRegionNone => 'Sin región';

  @override
  String get chat_stopSending => 'detener envío';

  @override
  String get urlImage_enable => 'Habilitar imágenes de URL';

  @override
  String get urlImage_possible =>
      'Posible imagen de URL; actívala en Configuración.';

  @override
  String get settings_radioSettingsNotApplied =>
      'La radio no aplicó esta configuración';

  @override
  String get settings_publicKeyCopied => 'Clave pública copiada';

  @override
  String get channels_noFreeSlots => 'Todos los espacios de canal están en uso';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Frecuencia inválida (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 a 30 dBm';

  @override
  String get repeater_recvErrors => 'Errores de Recepción';

  @override
  String get room_postsStored => 'Publicaciones';

  @override
  String get room_postsPushed => 'Publicaciones Enviadas';

  @override
  String get repeater_cliRegionLoadActive =>
      'Modo de carga de regiones: envíe un nombre de región por línea, sangrado con espacios bajo su región padre (añada F después del nombre para permitir Flood). Las líneas no reciben respuesta. Envíe una línea vacía para terminar y luego \"region save\" para guardar el resultado.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Línea de región, o vacía para terminar';

  @override
  String get repeater_cliRegionLoadEnd => '(fin de la carga de regiones)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Define una cadena de regiones en un solo comando: cada nombre se añade bajo el anterior; \"name,parent\" añade el nombre y continúa bajo el padre indicado. Responde con la lista de regiones.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Establece el número máximo de saltos para reenviar paquetes Flood que no tienen ámbito regional (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Establece el número máximo de saltos para reenviar anuncios Flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Muestra el número máximo de saltos para los paquetes Flood sin ámbito.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Muestra el número máximo de saltos para los anuncios Flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Activa o desactiva la ganancia RX (LNA) del módulo frontal de LoRa. Las placas que no lo tengan responden \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Activa o desactiva la ganancia TX (PA) del módulo frontal de LoRa. Las placas que no lo tengan responden \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Muestra si la ganancia RX del módulo frontal de LoRa está activada.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Muestra si la ganancia TX del módulo frontal de LoRa está activada.';

  @override
  String get repeater_bridgeNote =>
      'Solo disponible en firmware compilado con un puente (RS232 o ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Más de 158 bytes: se envía como máximo $count veces';
  }

  @override
  String get contacts_notInNodeMemory => 'No añadido a la memoria del nodo';

  @override
  String get contacts_addToNodeTitle => '¿Añadir a la memoria del nodo?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return 'Solo la aplicación conoce el contacto $contactName. Para iniciar sesión, enviar solicitudes, compartirlo y enviar mensajes, debe estar en la memoria del nodo.';
  }

  @override
  String get contacts_addToNodeFailed =>
      'No se pudo añadir a la memoria del nodo';

  @override
  String get contacts_addToNodeFull => 'La memoria del nodo está llena';

  @override
  String get channels_shareCopyLink => 'Copiar enlace';

  @override
  String get dataFolder_inUseTitle => 'La carpeta de datos ya está en uso';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Otra copia de la aplicación en ejecución está usando esta carpeta de datos:\n$path\n\nCierra esa copia y vuelve a iniciar la aplicación.';
  }

  @override
  String get dataFolder_unavailableTitle =>
      'No se puede usar la carpeta de datos';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'La aplicación guarda sus datos en esta carpeta, pero no puede crearla ni escribir en ella:\n$path\n\nMueve la aplicación a una carpeta en la que se pueda escribir.';
  }

  @override
  String get dataFolder_missingPath =>
      'El parámetro --data-dir no indica ninguna carpeta. Se escribe así: --data-dir=<ruta>.';

  @override
  String get dataFolder_otherFolderHint =>
      'Al iniciar una copia de la aplicación se le puede asignar su propia carpeta de datos: --data-dir=<ruta>. Una ruta relativa se cuenta desde la carpeta de la aplicación.';

  @override
  String dataFolder_details(String error) {
    return 'Detalles: $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Se han encontrado datos de una instalación anterior';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Antes la aplicación guardaba sus datos en las carpetas del sistema. Se pueden copiar a esta carpeta de datos:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Copiar desde:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Tamaño: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Tamaño: calculando…';

  @override
  String get dataTransfer_offerCopiedBefore => 'Estos datos ya se copiaron:';

  @override
  String get dataTransfer_offerNote =>
      'Las carpetas originales se quedan como están. Antes de copiar, cierra las demás copias de la aplicación en ejecución.';

  @override
  String get dataTransfer_copy => 'Copiar';

  @override
  String get dataTransfer_startEmpty => 'Empezar con datos vacíos';

  @override
  String get dataTransfer_progressTitle => 'Copiando datos';

  @override
  String dataTransfer_progress(String copied, String total) {
    return 'Copiado $copied de $total';
  }

  @override
  String get dataTransfer_progressNote =>
      'Si cierras la ventana, la copia se interrumpe y se volverá a ofrecer en el próximo inicio.';

  @override
  String get dataTransfer_failedTitle => 'No se han podido copiar los datos';

  @override
  String get dataTransfer_failedBody =>
      'Las carpetas originales no han cambiado. En el próximo inicio se volverá a ofrecer la copia; antes, cierra las demás copias de la aplicación.';

  @override
  String get dataCleanup_title => '¿Eliminar los datos antiguos?';

  @override
  String get dataCleanup_body =>
      'En un inicio anterior los datos se copiaron a esta carpeta de datos. Los originales siguen en las carpetas del sistema y se pueden eliminar si aquí está todo:';

  @override
  String get dataCleanup_note =>
      'Las demás copias nuevas de la aplicación ya no recibirán la oferta de estos datos. De las carpetas compartidas temporal y de documentos solo se eliminan los archivos copiados aquí.';

  @override
  String get dataCleanup_keep => 'Conservar';

  @override
  String get dataCleanup_progress => 'Eliminando los datos antiguos…';

  @override
  String dataCleanup_partial(int count) {
    return 'No se han podido vaciar algunas carpetas antiguas ($count): puede que otra copia de la aplicación en ejecución tenga abiertos sus archivos. En el próximo inicio se volverá a preguntar.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Usar también para el último mensaje del autor';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Desactivado: la respuesta al último mensaje del autor solo incluye una mención. Activado: se gestiona correctamente el caso en que tu último mensaje y el de los demás no coinciden y son mensajes distintos.';

  @override
  String get channelPath_deliveryConfirmedPath =>
      'Entrega confirmada por la ruta';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Todavía no se ha recibido confirmación de entrega para este mensaje, o no se ha podido determinar la ruta.';

  @override
  String get channelPath_deliveredDirectly =>
      'Entregado directamente, sin repetidores';

  @override
  String get channelPath_incompletePathsNote =>
      'Los paquetes de mensajes directos solo llevan los saltos restantes, no la ruta completa: cada repetidor, a su vez, se quita a sí mismo de la ruta restante.';

  @override
  String get discoveredContacts_previouslyHeard => 'nodos oídos anteriormente';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'El modo en segundo plano necesita: $requirement. Pulsa la opción otra vez para pasar al siguiente permiso.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'El modo en segundo plano está desactivado, todavía falta: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications =>
      'el permiso de notificaciones';

  @override
  String get map_wardriveRequirementLocationServices =>
      'la ubicación del teléfono activada';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'acceso a la ubicación «Permitir siempre»';

  @override
  String get map_wardriveRequirementBattery =>
      'la optimización de batería desactivada para la aplicación';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'actividad en segundo plano permitida (sin restricción en los ajustes de batería)';

  @override
  String get settings_modSettingsSenderNameScale =>
      'Tamaño de los nombres de remitente';

  @override
  String get reviewMode_dialogTitle => '¿Entrar en el modo de revisión?';

  @override
  String get reviewMode_dialogBody =>
      'El modo de revisión se conecta a una radio simulada con contactos, canales y mensajes de ejemplo. No se necesita una radio real.';

  @override
  String get reviewMode_confirm => 'Entrar';

  @override
  String get reviewMode_cancel => 'Cancelar';

  @override
  String get reviewMode_banner => 'Modo de revisión — datos simulados';

  @override
  String get reviewMode_sendTest => 'Enviar mensaje de prueba';

  @override
  String get reviewMode_testSent => 'En breve llegará un mensaje de prueba.';

  @override
  String get reviewMode_exit => 'Salir';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'No se pudo iniciar el modo de revisión: $error';
  }

  @override
  String get channels_waitForSync =>
      'Los canales aún se están cargando desde la radio. Inténtalo de nuevo cuando termine la sincronización.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'El nombre es demasiado largo (máx. $maxBytes bytes).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: introduce un valor';
  }

  @override
  String get losMapDetailTooltip => 'Detalle del mapa';

  @override
  String get losUnitsTooltip => 'Unidades';

  @override
  String get losDistance => 'Distancia';

  @override
  String get losClearance => 'Margen libre';

  @override
  String get losBlockedBy => 'Bloqueado por';

  @override
  String get losObstruction => 'Obstáculo';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance desde A';
  }

  @override
  String get losWorstBadge => 'PEOR';

  @override
  String losBlockedAmount(Object amount) {
    return 'Bloqueado $amount';
  }

  @override
  String get losFromA => 'Desde A';

  @override
  String get losFromB => 'Desde B';

  @override
  String get losElevation => 'Elevación';

  @override
  String get losCenterOnMap => 'Centrar en el mapa';

  @override
  String get losStatusClear => 'Despejado';

  @override
  String get losStatusMarginal => 'Marginal';

  @override
  String get losStatusBlocked => 'Bloqueado';

  @override
  String get losStatusCheckingShort => 'Comprobando';

  @override
  String get losStatusNoResult => 'Sin resultado';

  @override
  String get losSelectedPill => 'Seleccionado';

  @override
  String get gif_tapToLoad => 'Toca para cargar el GIF';

  @override
  String get gif_loadFailedRetry =>
      'No se puede cargar el GIF\nToca para reintentar';

  @override
  String get qr_cameraPermissionDenied =>
      'Permiso de cámara denegado.\nActiva el acceso a la cámara en los ajustes.';

  @override
  String get qr_cameraUnsupported =>
      'Cámara no compatible con este dispositivo.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'No se pudo iniciar la cámara.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'No se pudo descargar el modelo de imagen: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Ocultar: permanece oculto hasta que salgas del mapa.';

  @override
  String get map_markerRemoveHint =>
      'Eliminar: permanece oculto hasta que lo restaures desde el menú de filtros.';

  @override
  String get map_markerRemoved => 'Marcador eliminado';

  @override
  String get map_restoreRemovedMarkers => 'Restaurar marcadores eliminados';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count eliminados';
  }

  @override
  String map_markersRestored(Object count) {
    return '$count marcadores restaurados';
  }

  @override
  String get map_setLocationConfirmTitle => '¿Establecer como tu ubicación?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Tu nodo anunciará esta posición:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Establecer ubicación';

  @override
  String get map_locationSetSuccess => 'Ubicación del nodo actualizada';

  @override
  String get map_locationSetFailed =>
      'El dispositivo no confirmó la nueva ubicación. Inténtalo de nuevo.';

  @override
  String map_poiClusterTitle(Object count) {
    return '$count marcadores aquí';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '$count marcadores compartidos. Toca para verlos.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Tú y $count marcadores';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Marcador compartido: $label';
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
    return 'Descarga cancelada. $count teselas en caché.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Área demasiado grande';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Esta área necesita $count teselas, más que el límite de $max. Elige un área más pequeña o reduce el zoom máximo.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Esto borra todos los mensajes de esta conversación de este dispositivo. No se puede deshacer.';

  @override
  String get channels_clearChatConfirm =>
      'Esto borra todos los mensajes de este canal de este dispositivo, incluidas las imágenes recibidas. No se puede deshacer.';

  @override
  String get channels_timeNow => 'ahora';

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
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Desconocido';

  @override
  String get pathMap_noSelfGpsFix => 'El nodo local no tiene fijación GPS';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'No se pudo enviar el trazado de ruta: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Los datos de elevación requieren conexión a internet';

  @override
  String get losResultStale => 'Desactualizado: la altura de la antena cambió';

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
  String get telemetry_loading => 'Cargando telemetría…';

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
      'No hay conexión con una radio. Conéctate e inténtalo de nuevo.';

  @override
  String get settings_requiresConnection =>
      'Conéctate a una radio para usar esto';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Potencia TX inválida ($min a $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Ajustes del contacto guardados';

  @override
  String get settings_batteryToggleHint =>
      'Toca para alternar entre porcentaje y voltaje';

  @override
  String get settings_publicKeyCopyHint => 'Copiar clave pública';

  @override
  String get settings_locationClearHelper =>
      'Deja ambos campos vacíos para eliminar tu ubicación.';

  @override
  String get settings_locationCleared => 'Ubicación eliminada';

  @override
  String get settings_regionFetchDiscovering =>
      'Buscando repetidores cercanos…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Consultando al repetidor $current de $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Aún no se conoce ningún repetidor. Añade un repetidor como contacto o espera a que anuncie su presencia, e inténtalo de nuevo.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Ningún repetidor cercano respondió. Acércate a un repetidor e inténtalo de nuevo.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Enrutamiento';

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
  String get appSettings_imageMessagesSection => 'Mensajes con imágenes';

  @override
  String get appSettings_showApiKey => 'Mostrar clave de API';

  @override
  String get appSettings_hideApiKey => 'Ocultar clave de API';

  @override
  String get translation_defaultModelName => 'Modelo';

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
  String get repeater_radioDisconnected => 'Radio desconectada';

  @override
  String get repeater_radioDisconnectedHint =>
      'Vuelve a conectarte a tu radio para enviar comandos, actualizar o guardar cambios.';

  @override
  String get repeater_cliSend => 'Enviar comando';

  @override
  String get repeater_cliCopyTranscript => 'Copiar transcripción';

  @override
  String get repeater_cliShareTranscript => 'Compartir transcripción';

  @override
  String get repeater_cliTranscriptCopied => 'Transcripción copiada';

  @override
  String get repeater_cliClearHistoryConfirm =>
      '¿Borrar el historial de comandos? No se puede deshacer.';

  @override
  String get repeater_cliSearchCommands => 'Buscar comandos';

  @override
  String get repeater_cliNoMatchingCommands => 'Ningún comando coincide';

  @override
  String get debugLog_clearConfirm =>
      '¿Borrar todas las entradas del registro? No se puede deshacer.';

  @override
  String get repeater_unsavedChangesTitle => 'Cambios sin guardar';

  @override
  String get repeater_unsavedChangesMessage =>
      'Tienes cambios que no se han guardado en el repetidor.';

  @override
  String get repeater_discardChanges => 'Descartar';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: comando enviado. El repetidor no responde a este comando.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $value no es válido';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'La potencia TX $value está fuera de rango ($min a $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'La clave privada debe tener exactamente $length caracteres hexadecimales';
  }

  @override
  String get contacts_advertFailed => 'No se pudo enviar el anuncio';

  @override
  String get contacts_manageGroups => 'Gestionar grupos';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Prefijo de clave $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Conectado a';

  @override
  String get usbChooseSerialPort => 'Elegir puerto serie';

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
      '¿Eliminar los datos del canal solo para este nodo o en el historial combinado de todos los nodos de la aplicación?';

  @override
  String get channels_dataScopeThisNode => 'Este nodo';

  @override
  String get channels_dataScopeAllNodes => 'Todos los nodos';

  @override
  String get chat_historyLinkBanner =>
      'Existe un historial de mensajes de un contacto con este nombre, pero con otra clave.';

  @override
  String get chat_historyLinkAttach => 'Vincular';

  @override
  String get chat_historyLinkTitle => '¿Vincular el historial?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'Se ha encontrado un historial de un contacto llamado «$name» con otra clave ($key). Vincúlalo a este chat solo si estás seguro de que es la misma persona y no alguien con el mismo nombre. Las dos claves pasarán a ser un único contacto en la aplicación.';
  }

  @override
  String get chat_historyLinked => 'El historial se ha vinculado.';

  @override
  String get scanner_getNodeTitle => '¿Necesitas un nodo nuevo?';

  @override
  String get scanner_getNodeBody =>
      'Tamaño cartera, funciona con MeshCore, GPS de doble banda, resistente al agua y 5 días de batería.';

  @override
  String get scanner_getNodeAction => 'Consíguelo aquí';

  @override
  String get scanner_getNodeDisclosure =>
      'Enlace de afiliado: cada compra apoya a MeshCore Open.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Mapa de la red';

  @override
  String get networkMap_uploadTitle => 'Compartir lo que escucha mi radio';

  @override
  String get networkMap_uploadExplanation =>
      'Cuando esto está activado y tu radio está conectada, la app envía un breve resumen de los paquetes que escucha tu radio al mapa de la red de MeshCore Open, para que todos puedan ver qué repetidores existen y cómo se conectan. Envía el tipo, la ruta, los saltos, la intensidad de señal y el tamaño de cada paquete, además de los nombres y ubicaciones aproximadas de los repetidores a partir de sus propios adverts. Nunca envía el texto de los mensajes, quién habla con quién, nombres de canales, tus contactos ni tu posición exacta: las ubicaciones se redondean a unos 2 km y tu app recibe un ID aleatorio nuevo cada día.';

  @override
  String get networkMap_whatWeCollect => 'Qué recopilamos';

  @override
  String get networkMap_promptTitle => '¿Ayudar a construir el mapa de la red?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open puede compartir lo que escucha tu radio con el mapa público de la red en map.meshcoreopen.org, para que todos puedan ver qué repetidores existen y cómo se conectan.\n\nNunca envía el texto de los mensajes, quién habla con quién, nombres de canales, tus contactos ni tu posición exacta. Las ubicaciones se redondean a unos 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Puedes cambiarlo cuando quieras en Configuración → Configuración de la App → Mapa de la red.';

  @override
  String get networkMap_promptAccept => 'Compartir';

  @override
  String get networkMap_promptDecline => 'No, gracias';

  @override
  String get networkMap_statusOff => 'Desactivado. No se envía nada.';

  @override
  String get networkMap_statusWaiting =>
      'Activado. Esperando conexión con la radio.';

  @override
  String get networkMap_statusNothingSent =>
      'Activado. Aún no se ha enviado nada.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Último envío $time. $count paquetes hoy.';
  }

  @override
  String get networkMap_sourceLocal => 'Local';

  @override
  String get networkMap_sourceOnline => 'En línea';

  @override
  String get networkMap_sourceBoth => 'Ambos';

  @override
  String get networkMap_sourceLocalHint => 'Nodos que ha recibido tu radio';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repetidores del mapa de red en línea';

  @override
  String get networkMap_sourceBothHint =>
      'Nodos de tu radio y el mapa de red en línea';

  @override
  String get networkMap_zoomInHint =>
      'Acerca el zoom para ver el mapa de la red en línea';

  @override
  String get networkMap_loadFailed =>
      'No se pudo cargar el mapa de la red en línea';

  @override
  String get networkMap_inYourContacts => 'En tus contactos';

  @override
  String get networkMap_status => 'Estado';

  @override
  String get networkMap_statusActive => 'Activo en la última hora';

  @override
  String get networkMap_statusRecent => 'Escuchado en el último día';

  @override
  String get networkMap_statusStale => 'No escuchado recientemente';

  @override
  String get networkMap_confirmed => 'Confirmado';

  @override
  String get networkMap_singleSource => 'Fuente única, aún sin confirmar';

  @override
  String get networkMap_reports => 'Reportes';

  @override
  String get networkMap_locationEstimated =>
      'Ubicación aproximada, estimada según quién lo escuchó';

  @override
  String get networkMap_locationAdvertised =>
      'Ubicación aproximada, de su propio advert';

  @override
  String get networkMap_heardByRadio => 'Escuchado por tu radio';

  @override
  String get networkMap_inYourArea => 'En tu zona';

  @override
  String get networkMap_farAway =>
      'Muy lejos. La administración no podrá alcanzarlo.';

  @override
  String get networkMap_addToContacts => 'Añadir a contactos';

  @override
  String get networkMap_manage => 'Administrar';

  @override
  String get networkMap_addedToContacts => 'Añadido a contactos';

  @override
  String get networkMap_addFailed => 'No se pudo añadir a contactos';

  @override
  String get networkMap_unnamed => 'Repetidor sin nombre';

  @override
  String get channelPath_sendAttemptsLabel => 'Intentos de envío';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Ocultar el interruptor de silencio del canal';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Pausa antes de reenviar: $seconds s';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count intentos',
      one: '$count intento',
    );
    return 'No se ha propagado por la red en $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Remitente';

  @override
  String get channels_senderNameDefault => 'predeterminado';

  @override
  String get channels_senderNameTitle => 'Nombre del remitente';

  @override
  String get channels_senderNameBody =>
      'Puedes cambiar el nombre para este canal.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max bytes';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Un canal con firma MCMP envía con el nombre del nodo.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Requiere firmware con código de versión 13 o posterior.';

  @override
  String get channels_senderNamePrivateRegion =>
      'La clave de la región está en el repetidor, así que no se puede cambiar el nombre.';

  @override
  String get channels_senderNameResetBySign =>
      'Se restablecerá el nombre de remitente definido para este canal.';

  @override
  String get powerSaving_title => 'Ahorro de energía';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Analizar el progreso solo al enviar';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'No analiza las tramas de radio para el progreso de entrega directa mientras no haya envíos en seguimiento. La recepción de mensajes y las confirmaciones de entrega se mantienen.';

  @override
  String get powerSaving_cacheChannelKeyHashes =>
      'Guardar en caché los parámetros de los canales';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Reutiliza el hash calculado de una clave de canal sin cambios al procesar paquetes entrantes. La verificación y el descifrado de los mensajes se mantienen.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Pausar animaciones de estado ocultas';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Detiene los puntos de envío y los indicadores pulsantes fuera del área visible, bajo otra pantalla y con la aplicación inactiva. Los indicadores visibles siguen animados.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Indicadores de estado estáticos';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Sustituye la animación de los puntos de envío y el pulso suave de los indicadores de estado por indicadores estáticos, también en pantalla. Los estados, los contadores de repeticiones y el procesamiento del envío se mantienen.';

  @override
  String get powerSaving_reduceBlePluginLogs =>
      'Menos registros de diagnóstico de Bluetooth';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Reduce la salida de diagnóstico de Bluetooth en Android, iOS y macOS. Las advertencias, los errores y el registro de tramas de la aplicación se mantienen. No tiene efecto en Windows, Linux ni en el navegador.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Aplazar las descripciones del registro de tramas';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Genera la descripción de texto cuando hace falta para mostrarla o copiarla. Los datos de la trama y la hora se guardan de inmediato; el contenido del registro y la protección de datos privados no cambian.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'Intervalo de actualización de la interfaz';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Agrupa las actualizaciones normales durante un flujo de eventos. Un intervalo mayor hace que lo mostrado sea menos inmediato. El procesamiento de paquetes y confirmaciones no se retrasa; los cambios de estado de la conexión conservan la ventana original de 50 ms.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'Perfil';

  @override
  String get powerSaving_disabled => 'Desactivado';

  @override
  String get powerSaving_balanced => 'Equilibrado';

  @override
  String get powerSaving_economical => 'Económico';

  @override
  String get powerSaving_maximum => 'Ahorro máximo';

  @override
  String get powerSaving_custom => 'Ajustes propios';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Intervalo de estadísticas de radio con la pantalla oculta';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Se aplica cuando la pantalla de estadísticas de radio está cubierta o la aplicación está inactiva. La pantalla visible se sigue actualizando cada segundo. Otras funciones pueden pedir actualizaciones más frecuentes.';

  @override
  String get powerSaving_customDescription =>
      'Los valores mínimos mantienen el comportamiento original. Tus ajustes propios se guardan aparte de los perfiles predefinidos.';

  @override
  String get powerSaving_presetDescription =>
      'Los valores del perfil predefinido son fijos. Para cambiarlos por separado, elige «Ajustes propios».';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Pausar el sondeo del indicador de radio oculto';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Detiene el sondeo para el indicador cuando está oculto, cubierto por otra pantalla o la aplicación está inactiva. El envío de mensajes y otros usos del sondeo conservan las actualizaciones que necesitan.';

  @override
  String get powerSaving_batteryInterval =>
      'Intervalo de consulta de la batería del nodo';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Se aplica con la aplicación abierta y en segundo plano. El umbral de silencio para vigilar la conexión es de $minutes min; un intervalo mayor retrasa la detección de una conexión que no responde. La actualización manual sigue disponible.';
  }

  @override
  String get powerSaving_gpsInterval =>
      'Intervalo de actualización del GPS del nodo';

  @override
  String get powerSaving_gpsDescription =>
      'Se aplica con la aplicación abierta y en segundo plano, solo si el GPS está activado en el nodo. Un intervalo mayor hace que la posición mostrada del nodo sea menos actual. El GPS del teléfono y el wardrive se configuran por separado.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Pausar la limpieza de imágenes en reposo';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'La limpieza solo se ejecuta mientras haya imágenes incompletas o imágenes recién completadas guardadas para reconocer duplicados. El tiempo de espera de los paquetes que faltan no cambia.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Pausar GIF ocultos';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Detiene los fotogramas de los GIF fuera del área visible, bajo otra pantalla y con la aplicación inactiva. Al volver, la reproducción se reanuda salvo que hayas pausado el GIF manualmente.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Pausa entre reconexiones en segundo plano';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Solo BLE y TCP, después de las seis primeras pausas de 1/2/4/8/16/30 segundos. Se aplica con la aplicación inactiva; al volver a la aplicación se recupera el ritmo normal. Una pausa mayor puede retrasar la recuperación de la conexión. El tiempo de conexión se suma a la pausa.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'Permitir que la CPU duerma siempre que sea posible';

  @override
  String get powerSaving_cpuSleepBle => 'Con conexión BLE';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Permitir que el dispositivo duerma entre operaciones. Las opciones individuales se aplican en segundo plano; todos los escenarios activos deben permitir el reposo. La opción «Siempre» se aplica sea cual sea el escenario.';

  @override
  String get powerSaving_cpuSleepProxy => 'Con el proxy companion en marcha';

  @override
  String get powerSaving_cpuSleepTcp => 'Con conexión TCP';

  @override
  String get powerSaving_cpuSleepTitle => 'Reposo de la CPU (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'Con el wardrive en marcha';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Siempre, sin excepciones';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Libera por completo nuestros bloqueos de activación de la CPU, también durante las operaciones. El reposo del dispositivo puede retrasarlas o interrumpirlas. Los bloqueos de Android y de otros componentes no cambian.';

  @override
  String get powerSaving_blePriorityTitle => 'Modo de conexión BLE con el nodo';

  @override
  String get powerSaving_blePriorityDescription =>
      'Se aplica tras volver a conectar con el nodo. «Original» no solicita cambios; High prioriza la velocidad, Low power el ahorro de energía. Android y el nodo eligen los parámetros reales; el modo de ahorro puede ralentizar el intercambio.';

  @override
  String get powerSaving_bleOriginal => 'Original';

  @override
  String get powerSaving_bleBalanced => 'Equilibrado (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Alta velocidad (High)';

  @override
  String get powerSaving_bleLowPower => 'Ahorro de energía (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock =>
      'No mantener el Wi-Fi activo para TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Permitir el ahorro de energía normal del Wi-Fi con una conexión TCP al nodo, incluida Tailscale. Se aplica de inmediato, en pantalla y en segundo plano; el servicio en segundo plano y el ajuste de reposo de la CPU no cambian. En algunos dispositivos puede haber retrasos o cortes de conexión.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Reducir la reescritura de las estadísticas de entrega';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Actualizar solo la parte modificada de las estadísticas de entrega guardadas. El contenido y el orden no cambian, y el guardado no se retrasa más.';

  @override
  String get powerSaving_iosImmortalizerTitle =>
      'iOS: ejecución en segundo plano';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Opciones experimentales para el mantenimiento integrado de TCP en segundo plano. Disponibles en «Ajustes propios»; los valores originales mantienen el comportamiento actual. La protección de fotogramas y GPU sigue activada.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Pausar la planificación de fotogramas de la interfaz en segundo plano';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Procesamiento reducido de los hooks nativos';

  @override
  String get powerSaving_iosImmortalizerMode =>
      'Modo de mantenimiento en segundo plano';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Original (hooks y audio silencioso)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Sin audio (experimental)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Sin audio silencioso, iOS puede suspender la aplicación y la entrega de mensajes. Los ajustes de audio se guardan, pero no se aplican en este modo.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'Frecuencia de muestreo del archivo de silencio';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Original: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'Según la salida de audio real';

  @override
  String get powerSaving_iosImmortalizerBuffer =>
      'Búfer de E/S de audio preferido';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Una solicitud a iOS, no una duración de hardware garantizada. «Sistema» deja la preferencia original sin cambios. Consulta el valor aceptado en el diagnóstico.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'Sistema (preferencia original)';

  @override
  String get powerSaving_iosImmortalizerLoop =>
      'Duración del bucle de silencio';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Original: 1 segundo. Un bucle PCM más largo ocupa más memoria; no se ha comprobado ningún ahorro de batería.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'CLI del nodo: $nodeName';
  }

  @override
  String get companionCli_description =>
      'Consola de servicio del nodo conectado';

  @override
  String get companionCli_noNode => 'Ningún nodo seleccionado';

  @override
  String get companionCli_localOnly =>
      'Los comandos solo se ejecutan en el nodo conectado actualmente';

  @override
  String get companionCli_sharedHistory =>
      'Historial común con indicación del nodo';

  @override
  String get companionCli_empty =>
      'El historial de la consola está vacío. Prueba el comando ver.';

  @override
  String get companionCli_command => 'Comando';

  @override
  String get companionCli_send => 'Ejecutar comando';

  @override
  String get companionCli_emptyReply => 'Se ha recibido una respuesta vacía';

  @override
  String get companionCli_unavailable =>
      'Para enviar hace falta un companion conectado con versión de protocolo 14 o posterior (MeshCore 1.18+). El historial sigue disponible.';

  @override
  String get companionCli_busy => 'Espera a que termine el comando actual.';

  @override
  String get companionCli_invalidCommand =>
      'Introduce un solo comando sin saltos de línea ni bytes nulos, de al menos dos bytes UTF-8.';

  @override
  String get companionCli_tooLong =>
      'El comando supera el límite: 172 bytes UTF-8 como máximo; los parámetros de set radio, 131 bytes como máximo.';

  @override
  String get companionCli_tagExhausted =>
      'Se han agotado los identificadores de las solicitudes CLI. Reinicia la aplicación para empezar una nueva sesión segura.';

  @override
  String get companionCli_timeout =>
      'No llegó respuesta a tiempo. Puede que el comando se haya ejecutado; no se repetirá automáticamente. La conexión se está renovando.';

  @override
  String get companionCli_protocolError =>
      'El nodo o el proxy rechazó la solicitud.';

  @override
  String get companionCli_disconnected =>
      'La conexión o el nodo han cambiado. El comando no se reanudará automáticamente.';

  @override
  String get companionCli_historyError =>
      'No se ha podido leer ni guardar el historial de la consola.';

  @override
  String get companionCli_sendFailed =>
      'No se ha podido confirmar el envío. El comando no se repetirá automáticamente.';

  @override
  String get cliHistory_temporary =>
      'En este navegador el historial de CLI solo se conserva hasta que se recarga la página. No se guarda en los ajustes.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      '¿Borrar el historial de esta consola para el nodo actual? El historial de los demás nodos se conservará. Un comando en ejecución no se cancelará.';

  @override
  String get companionCli_helpNote =>
      'Los comandos se ejecutan en el nodo companion conectado. Pulsa un comando para insertarlo, sustituye los parámetros <...> y pulsa enviar. La disponibilidad depende del firmware y de la placa.';

  @override
  String get companionCli_helpGetTimezone =>
      'Muestra el desfase configurado respecto a UTC en horas.';

  @override
  String get companionCli_helpSetTimezone =>
      'Establece el desfase respecto a UTC de −12 a +14 horas, también con fracciones.';

  @override
  String get companionCli_helpSetPin =>
      'Establece el PIN de BLE. Después de set pin, escribe tu propio PIN numérico.';

  @override
  String get companionCli_helpGetCad =>
      'Muestra si la detección de actividad del canal (CAD) está activada o desactivada.';

  @override
  String get companionCli_helpSetCad =>
      'Activa o desactiva la detección de actividad del canal (CAD).';

  @override
  String get companionCli_helpGetRxGain =>
      'Muestra si está activada la ganancia de recepción aumentada del chip de radio.';

  @override
  String get companionCli_helpSetRxGain =>
      'Activa o desactiva la ganancia de recepción aumentada. Requiere compatibilidad del controlador de radio.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Muestra el modo de longitud del hash de ruta de los paquetes de inundación: 0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes por salto.';

  @override
  String get companionCli_helpSetTx =>
      'Establece la potencia de transmisión LoRa en dBm y la aplica de inmediato mediante el controlador de radio.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Estos comandos solo están disponibles en compilaciones de firmware con interfaz Wi-Fi. Los cambios de configuración requieren reiniciar.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Muestra el nombre de la red Wi-Fi configurada (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Muestra la contraseña Wi-Fi guardada en texto plano.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Muestra si el Wi-Fi está habilitado en la configuración: 0 o 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Muestra si el nodo está conectado ahora a una red Wi-Fi.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Muestra la dirección IP del nodo en la red Wi-Fi o indica que no hay conexión.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Establece el nombre de la red Wi-Fi. Se aplica tras reiniciar.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Establece la contraseña Wi-Fi. Se aplica tras reiniciar.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Habilita (1) o deshabilita (0) el Wi-Fi. Se aplica tras reiniciar.';

  @override
  String get companionCli_helpClearWifi =>
      'Borra el nombre de red y la contraseña Wi-Fi guardados. Se aplica tras reiniciar.';

  @override
  String get companionCli_helpHardwareTitle => 'Comandos específicos de placa';

  @override
  String get companionCli_helpHardwareNote =>
      'Los comandos de ganancia FEM dependen de la placa y del módulo de radiofrecuencia. Los comandos del ventilador están disponibles en T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Muestra el modo del ventilador, la temperatura, el estado del ventilador y el tiempo de enfriamiento en T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Establece el modo del ventilador del T-Beam 1W: encendido, apagado o automático.';

  @override
  String get companionCli_helpSetFanLow =>
      'Establece el umbral inferior de temperatura del ventilador en °C: 0–100, por debajo de fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Establece el umbral superior de temperatura del ventilador en °C: por encima de fan.lo, como máximo 120.';

  @override
  String get updates_automaticCheck => 'Buscar actualizaciones en GitHub';

  @override
  String get updates_check => 'Buscar actualizaciones';

  @override
  String get updates_checking => 'Buscando actualizaciones…';

  @override
  String get updates_available => '¡Hay una actualización! Abrir versiones…';

  @override
  String get updates_found =>
      '¡Hay una nueva versión! Toca para abrir la página de versiones.';

  @override
  String get updates_notFound => 'No se encontraron actualizaciones';

  @override
  String get updates_failed => 'No se pudieron buscar actualizaciones';

  @override
  String get updates_commitUnknown => 'no indicado';

  @override
  String get updates_errorMissingCommit =>
      'Esta compilación no contiene el SHA completo del commit de la aplicación.';

  @override
  String get updates_errorUnknownCommit =>
      'El commit de la compilación instalada no está disponible en el repositorio de GitHub.';

  @override
  String get updates_errorDiverged =>
      'Los historiales de la compilación instalada y de la versión han divergido; no se puede determinar cuál es más reciente.';

  @override
  String get updates_errorNetwork =>
      'No se puede acceder a GitHub. Comprueba tu conexión a Internet.';

  @override
  String get updates_errorTimeout => 'GitHub no respondió a tiempo.';

  @override
  String get updates_errorRateLimit =>
      'GitHub ha limitado temporalmente las solicitudes. Inténtalo de nuevo más tarde.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub devolvió el error HTTP $code.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub devolvió datos de versión o commit no válidos.';

  @override
  String get updates_errorStorage =>
      'No se pudo guardar el estado de la búsqueda de actualizaciones.';

  @override
  String get updates_errorBrowser =>
      'No se pudo abrir la página de versiones en el navegador.';

  @override
  String get notification_lowBatteryTitle => 'Batería baja';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Batería de $deviceName: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Se aplicaron los ajustes de radio, pero el nodo no confirmó el nuevo tamaño del hash de ruta';

  @override
  String get channels_notificationSettings => 'Configuración de notificaciones';

  @override
  String get channels_notifyAll => 'Todos los mensajes';

  @override
  String get channels_notifyMentionsOnly => 'Solo menciones';

  @override
  String get channels_notifyNone => 'Silenciado';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notificaciones: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Varios contactos comparten este prefijo. El nombre es solo una suposición; las acciones de contacto no están disponibles para esta entrada.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Toca más nodos para añadir saltos, elige cómo vuelve la traza y toca Ejecutar traza de ruta.';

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
  String get map_pathTraceModeRoundTrip => 'Ida y vuelta';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'La traza sale por estos saltos y vuelve por el mismo camino.';

  @override
  String get map_pathTraceModeAsEntered => 'Tal como se introdujo';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'La traza sigue estos saltos exactamente. Añade tú mismo los saltos de vuelta hacia ti.';

  @override
  String get map_pathTraceViewLast => 'Ver último resultado';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'La radio no confirmó la eliminación. El contacto no se eliminó.';

  @override
  String get contacts_removeAutoAddNote =>
      'Tu radio añade automáticamente este tipo de contacto, así que volverá la próxima vez que envíe un anuncio. Desactiva la adición automática en los ajustes de Contactos para mantenerlo eliminado.';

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
      'Únete a un canal o comunidad con su código QR.';

  @override
  String get channels_joinChannelTitle => 'Unirse al canal';

  @override
  String channels_joinChannelConfirm(String name) {
    return '¿Añadir \"$name\" a tu radio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" ya está en tu radio';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Actualizar ubicación';

  @override
  String get map_locationUpdated => 'Ubicación actualizada';

  @override
  String map_locationNotShared(String name) {
    return '$name respondió sin ubicación';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Sin respuesta de $name';
  }

  @override
  String get repeater_floodMaxAdvert => 'Máximo de saltos de anuncio Flood';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Máximo de saltos que puede recorrer un anuncio Flood (0-64, por defecto 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Máximo de saltos Flood sin región';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Máximo de saltos para Flood sin ámbito de región (0-64, por defecto 64). Un valor bajo como 3 mantiene local el tráfico sin región.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Igual que el máximo Flood';

  @override
  String get repeater_rxDelay => 'Retardo de recepción';

  @override
  String get repeater_rxDelayHelper =>
      'Retiene los paquetes Flood oídos con señal débil antes de reenviarlos, para que las rutas con señal fuerte vayan primero y se envíen menos duplicados (0-20, 0 lo desactiva).';

  @override
  String get repeater_cad => 'Detección de actividad del canal';

  @override
  String get repeater_cadHelper =>
      'Escucha si hay actividad antes de transmitir y espera mientras el canal está ocupado. Funciona junto con el límite de interferencia.';

  @override
  String get repeater_adcMultiplier => 'Calibración del voltaje de la batería';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplicador de la lectura del voltaje de la batería (0-10). 0 usa el valor por defecto de la placa.';

  @override
  String get repeater_boardSupportNote =>
      'No todas las placas lo admiten. Las placas no compatibles rechazan el cambio.';

  @override
  String get repeater_extraSf => 'Factores de propagación (SF) adicionales';

  @override
  String get repeater_extraSfHelper =>
      'Hasta 3 factores de propagación (SF) más para escuchar a la vez, separados por comas (por ejemplo 9,10). Déjalo vacío para desactivarlo.';

  @override
  String get repeater_lr2021Only =>
      'Solo para repetidores con radio LR2021. Los demás repetidores no tienen este ajuste y lo rechazan.';

  @override
  String get chatBackground_choosePicture => 'Elegir una imagen';

  @override
  String get chatBackground_fade => 'Difuminado';

  @override
  String get chatBackground_none => 'Ninguno';

  @override
  String get chatBackground_picture => 'Imagen';

  @override
  String get chatBackground_pictureFailed => 'No se pudo usar esa imagen';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Tu tema \"$name\" define el fondo en todos los chats. Desactívalo en el tema para usar este.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Solo para este chat';

  @override
  String get chatBackground_title => 'Fondo del chat';

  @override
  String get themes_accent => 'Acento';

  @override
  String get themes_accentHelp => 'Botones, resaltados y tus burbujas de chat';

  @override
  String get themes_background => 'Fondo';

  @override
  String get themes_backgroundHelp => 'Un fondo oscuro crea un tema oscuro';

  @override
  String get themes_builtIn => 'Incluidos';

  @override
  String get themes_chatBackground => 'Fondo del chat';

  @override
  String get themes_chatBackgroundEverywhere => 'Usar en todos los chats';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'También reemplaza los fondos de chats individuales';

  @override
  String get themes_chatBackgroundHelp =>
      'Se muestra en los chats que no tienen fondo propio';

  @override
  String get themes_codeCopied => 'Código del tema copiado';

  @override
  String get themes_copyCode => 'Copiar código del tema';

  @override
  String themes_copyName(String name) {
    return 'Copia de $name';
  }

  @override
  String get themes_create => 'Crear tema';

  @override
  String get themes_customize => 'Personalizar una copia';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Colores estándar, sigue el ajuste Claro / Oscuro';

  @override
  String themes_deleteConfirm(String name) {
    return '¿Eliminar el tema \"$name\"?';
  }

  @override
  String get themes_editTitle => 'Editar tema';

  @override
  String get themes_exportAll => 'Exportar mis temas';

  @override
  String get themes_exportFailed => 'No se pudieron exportar los temas';

  @override
  String get themes_exportFile => 'Exportar a archivo';

  @override
  String get themes_hexColor => 'Color hexadecimal';

  @override
  String get themes_iconChanged => 'Cambiado';

  @override
  String get themes_iconPictureFailed => 'No se pudo usar esa imagen';

  @override
  String get themes_iconRepeater => 'Repetidores';

  @override
  String get themes_iconReset => 'Usar el icono predeterminado';

  @override
  String get themes_iconRoom => 'Salas';

  @override
  String get themes_iconSend => 'Botón de enviar';

  @override
  String get themes_iconSensor => 'Sensores';

  @override
  String get themes_iconUsePicture => 'Usar una imagen';

  @override
  String get themes_icons => 'Iconos';

  @override
  String get themes_iconsHelp =>
      'Toca un icono para cambiarlo por otro icono o por tu propia imagen';

  @override
  String get themes_import => 'Importar tema';

  @override
  String get themes_importFile => 'Importar desde archivo';

  @override
  String get themes_importFileNone => 'No se encontraron temas en ese archivo';

  @override
  String themes_importFileResult(int count) {
    return 'Se importaron $count temas';
  }

  @override
  String get themes_importHint => 'Pega un código de tema';

  @override
  String get themes_importInvalid => 'Ese no es un código de tema válido';

  @override
  String themes_imported(String name) {
    return 'Se agregó el tema \"$name\"';
  }

  @override
  String get themes_lowContrast => 'El acento casi no se ve sobre este fondo';

  @override
  String get themes_mapMarkers => 'Marcadores del mapa';

  @override
  String get themes_mapMarkersHelp =>
      'Cambia los marcadores de los nodos y el tuyo en el mapa';

  @override
  String get themes_myThemes => 'Mis temas';

  @override
  String get themes_myThemesEmpty =>
      'Crea tu propio tema eligiendo un fondo y un color de acento.';

  @override
  String get themes_name => 'Nombre';

  @override
  String get themes_nameRequired => 'Ponle un nombre a tu tema';

  @override
  String get themes_newTitle => 'Tema nuevo';

  @override
  String get themes_pasteCode => 'Pegar código del tema';

  @override
  String get themes_preview => 'Vista previa';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => '¿Alguien en la malla esta noche?';

  @override
  String get themes_previewOutgoing => '¡Fuerte y claro!';

  @override
  String get themes_previewSwitch => 'Notificaciones';

  @override
  String get themes_saveAndUse => 'Guardar y usar';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Temas';

  @override
  String get appSettings_holidayAnimations =>
      'Animaciones de mensajes festivos';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Murciélagos, un pavo, Papá Noel o fuegos artificiales cuando alguien envía un saludo festivo';

  @override
  String get themes_holidays => 'Fiestas';

  @override
  String get themes_holidayAutoSwitch => 'Cambiar automáticamente';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Usa el tema de cada fiesta desde 17 días antes hasta el día mismo';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'El tema de $holiday se activó automáticamente. Tu propio tema vuelve después de la fiesta.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Activado automáticamente';

  @override
  String get holidayGreeting_halloween =>
      'Feliz Halloween|Feliz Noche de Brujas|Feliz Noche de Halloween|Felices Halloween|Truco o trato';

  @override
  String get holidayGreeting_thanksgiving =>
      'Feliz Día de Acción de Gracias|Feliz Thanksgiving|Feliz Día de Gracias|Feliz Acción de Gracias';

  @override
  String get holidayGreeting_christmas =>
      'Feliz Navidad|Felices Fiestas|Feliz Nochebuena|Felices Navidades|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Feliz Año Nuevo|Próspero Año Nuevo|Feliz Año|Feliz Nochevieja|Próspero Año|Happy New Year';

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
  String get appSettings_languagePtPt => 'Portugués (Portugal)';

  @override
  String get receivedImage_syntheticBadge => 'Reconstruida con IA';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Sin conexión · $name';
  }

  @override
  String get appBar_offline => 'Sin conexión';

  @override
  String get appBar_reconnecting => 'Reconectando…';

  @override
  String get connectSheet_title => 'Conectar una radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Reconectar con $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Elegir una radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB o TCP';

  @override
  String get connectSheet_stopReconnecting => 'Dejar de reconectar';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'No se pudo conectar con $name. Comprueba que esté encendida y cerca.';
  }

  @override
  String get chat_composerOffline =>
      'Conéctate a una radio para enviar mensajes';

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
  String get chess_menuGames => 'Partidas de ajedrez';

  @override
  String chess_menuGamesCount(int count) {
    return 'Partidas de ajedrez ($count)';
  }

  @override
  String get chess_sheetTitle => 'Ajedrez';

  @override
  String get chess_sectionNewGame => 'Nueva partida';

  @override
  String get chess_sectionYourGames => 'Tus partidas';

  @override
  String get chess_sectionInvites => 'Invitaciones abiertas';

  @override
  String get chess_sectionLive => 'Partidas en vivo';

  @override
  String get chess_sectionFinished => 'Terminadas';

  @override
  String get chess_newChallenge => 'Retar a alguien';

  @override
  String get chess_newChallengeSubtitle =>
      'Elige a alguien oído recientemente en este canal';

  @override
  String get chess_newOpenInvite => 'Publicar una invitación abierta';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Cualquiera en este canal puede aceptar';

  @override
  String get chess_emptyTitle => 'Aún no hay partidas';

  @override
  String get chess_emptySubtitle =>
      'Reta a alguien o publica una invitación abierta. Cualquiera en el canal puede mirar.';

  @override
  String chess_vs(String white, String black) {
    return '$white contra $black';
  }

  @override
  String get chess_unknownPlayer => 'Desconocido';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter ha retado a $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Tu invitación abierta';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Has retado a $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Partida con $name';
  }

  @override
  String get chess_rowStarting => 'Esperando a que empiece la partida';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Jugada $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name busca partida';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name te ha retado';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Tiempo por jugada: $deadline';
  }

  @override
  String get chess_accept => 'Aceptar';

  @override
  String get chess_decline => 'Rechazar';

  @override
  String get chess_remove => 'Quitar';

  @override
  String get chess_cancelInvite => 'Cancelar invitación';

  @override
  String get chess_cancelInviteTitle => '¿Cancelar esta invitación?';

  @override
  String get chess_sendFailed =>
      'No se pudo enviar. Revisa la conexión con la radio.';

  @override
  String chess_challengeSent(String name) {
    return 'Reto enviado a $name';
  }

  @override
  String get chess_inviteSent => 'Invitación abierta publicada';

  @override
  String get chess_pickOpponent => 'A quién retar';

  @override
  String get chess_noRecentSenders =>
      'Nadie ha publicado en este canal recientemente.';

  @override
  String get chess_deadlineLabel => 'Tiempo por jugada';

  @override
  String get chess_deadlineNone => 'Sin límite';

  @override
  String get chess_deadline15m => '15 minutos';

  @override
  String get chess_deadline1h => '1 hora';

  @override
  String get chess_deadline6h => '6 horas';

  @override
  String get chess_deadline1d => '1 día';

  @override
  String get chess_deadline3d => '3 días';

  @override
  String get chess_colourLabel => 'Tu color';

  @override
  String get chess_colourRandom => 'Aleatorio';

  @override
  String get chess_colourWhite => 'Blancas';

  @override
  String get chess_colourBlack => 'Negras';

  @override
  String get chess_sendChallenge => 'Enviar reto';

  @override
  String get chess_postInvite => 'Publicar invitación';

  @override
  String get chess_gameGone => 'Esta partida ya no está disponible.';

  @override
  String chess_playerYou(String name) {
    return '$name (tú)';
  }

  @override
  String get chess_toMoveChip => 'Su turno';

  @override
  String get chess_statusYourMove => 'Te toca';

  @override
  String chess_statusWaiting(String name) {
    return 'Esperando a $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Mueve $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Quedan $time para esta jugada';
  }

  @override
  String get chess_statusOverdue => 'Se acabó el tiempo de esta jugada';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name ofrece tablas';
  }

  @override
  String get chess_statusUnknownPosition =>
      'El tablero aparecerá con la siguiente jugada.';

  @override
  String get chess_statusUnverified =>
      'Jugadores aún sin confirmar. Pide una actualización para comprobarlos.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Jugadores sin confirmar: este teléfono no oyó la invitación.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Es posible que tu jugada no se haya enviado. Toca «Pedir actualización» para enviarla de nuevo.';

  @override
  String get chess_actionResign => 'Abandonar';

  @override
  String get chess_actionOfferDraw => 'Ofrecer tablas';

  @override
  String get chess_actionAcceptDraw => 'Aceptar tablas';

  @override
  String get chess_actionClaimTimeout => 'Reclamar victoria por tiempo';

  @override
  String get chess_actionNudge => 'Pedir actualización';

  @override
  String get chess_actionNudgeTooltip =>
      'Pide a los jugadores que reenvíen la última jugada';

  @override
  String get chess_resignConfirmTitle => '¿Abandonar esta partida?';

  @override
  String get chess_resignConfirmBody => 'Tu oponente gana.';

  @override
  String get chess_movesTitle => 'Jugadas';

  @override
  String get chess_noMovesYet => 'Aún no hay jugadas';

  @override
  String get chess_movesMissed => '(perdida)';

  @override
  String get chess_promoteTitle => 'Coronar a';

  @override
  String get chess_pieceQueen => 'Dama';

  @override
  String get chess_pieceRook => 'Torre';

  @override
  String get chess_pieceBishop => 'Alfil';

  @override
  String get chess_pieceKnight => 'Caballo';

  @override
  String get chess_pieceKing => 'Rey';

  @override
  String get chess_piecePawn => 'Peón';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, blancas';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, negras';
  }

  @override
  String get chess_resultDraw => 'Tablas';

  @override
  String chess_resultWon(String name) {
    return 'Ganó $name';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Jaque mate';

  @override
  String get chess_endResignation => 'Abandono';

  @override
  String get chess_endTimeout => 'Por tiempo';

  @override
  String get chess_endDrawAgreed => 'Tablas por acuerdo';

  @override
  String get chess_endStalemate => 'Rey ahogado';

  @override
  String get chess_endInsufficient => 'Material insuficiente para dar mate';

  @override
  String get chess_endFiftyMoves => 'Regla de los 50 movimientos';

  @override
  String get chess_endRepetition => 'Repetición';

  @override
  String get chess_endCancelled => 'Invitación cancelada';

  @override
  String get chess_endDeclined => 'Reto rechazado';

  @override
  String get chess_endExpired => 'Invitación caducada';

  @override
  String get chess_endTaken => 'Otra persona aceptó antes';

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
  String get chess_notificationSender => 'Ajedrez';

  @override
  String chess_notifyChallenge(String name) {
    return '$name te ha retado a una partida';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name ha aceptado tu partida';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name ha aceptado tu partida. Juegas con blancas, te toca.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name ha rechazado tu reto';
  }

  @override
  String get chess_notifyTaken => 'Otra persona aceptó esa partida antes';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Tu partida ha empezado. Juegas con blancas, te toca.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name jugó $move. Te toca.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Tu partida con $name ha terminado';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name abandonó. Ganas tú.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name ofrece tablas';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name ha aceptado las tablas';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name reclamó la victoria por tiempo';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name empezó una partida de ajedrez con $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name jugó $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name abandonó';
  }

  @override
  String get chess_noticeWatch => 'Ver';

  @override
  String get appSettings_gameNotices => 'Avisos de partidas en los canales';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Muestra las partidas de ajedrez en el chat del canal. Puedes ocultarlas en un canal desde su menú. Ocultarlas no detiene la partida.';

  @override
  String get channels_gameNotices => 'Avisos de partidas';

  @override
  String get channels_gameNoticesShown => 'Visibles en este canal';

  @override
  String get channels_gameNoticesHidden => 'Ocultos en este canal';

  @override
  String get channels_gameNoticesDefault => 'Según el ajuste de la aplicación';

  @override
  String get chess_moveConfirmTitle => '¿Jugar esta jugada?';

  @override
  String chess_moveConfirmBody(String move) {
    return '¿Seguro que quieres jugar $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Jugar';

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
