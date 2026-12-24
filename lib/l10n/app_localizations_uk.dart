// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Контакти';

  @override
  String get nav_channels => 'Канали';

  @override
  String get nav_map => 'Карта';

  @override
  String get common_cancel => 'Скасувати';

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
  String get backupRestore_title => 'Резервне копіювання';

  @override
  String get backupRestore_subtitle =>
      'Збереження та відновлення даних застосунку й налаштувань радіо';

  @override
  String get backupRestore_import => 'Імпорт';

  @override
  String get backupRestore_selectImportFile => 'Імпорт файлу';

  @override
  String get backupRestore_password => 'Пароль (необов\'язково)';

  @override
  String get backupRestore_items => 'Елементи резервної копії та відновлення';

  @override
  String get backupRestore_locationSettings => 'Налаштування місцезнаходження';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Приватний ключ (секретний)';

  @override
  String get backupRestore_ipfsKey => 'Ключ API IPFS (секретний)';

  @override
  String get backupRestore_stadiaMapKey => 'Ключ API Stadia Maps (секретний)';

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
  String get common_ok => 'ОК';

  @override
  String get common_connect => 'Підключити';

  @override
  String get common_unknownDevice => 'Невідомий пристрій';

  @override
  String get common_save => 'Зберегти';

  @override
  String get common_delete => 'Видалити';

  @override
  String get common_deleteAll => 'Видалити все';

  @override
  String get common_close => 'Закрити';

  @override
  String get common_done => 'Готово';

  @override
  String get common_edit => 'Редагувати';

  @override
  String get common_add => 'Додати';

  @override
  String get common_settings => 'Налаштування';

  @override
  String get common_disconnect => 'Відключити';

  @override
  String get common_connected => 'Підключено';

  @override
  String get common_disconnected => 'Відключено';

  @override
  String get common_create => 'Створити';

  @override
  String get common_continue => 'Продовжити';

  @override
  String get common_share => 'Поділитись';

  @override
  String get common_copy => 'Копіювати';

  @override
  String get common_retry => 'Повторити';

  @override
  String get common_hide => 'Приховати';

  @override
  String get common_remove => 'Прибрати';

  @override
  String get common_enable => 'Увімкнути';

  @override
  String get common_disable => 'Вимкнути';

  @override
  String get common_undo => 'Скасувати';

  @override
  String get messageStatus_sent => 'Надіслано';

  @override
  String get messageStatus_delivered => 'Доставлено';

  @override
  String get messageStatus_pending => 'Надсилання';

  @override
  String get messageStatus_failed => 'Не вдалося надіслати';

  @override
  String get messageStatus_repeated => 'Почуто повторення';

  @override
  String get messageStatus_failedChannel =>
      'Ваше радіо не змогло надіслати це повідомлення.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Ще не почуто через достатню кількість ретрансляторів. Надіслано повторно $resends з $maxResends разів.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Надіслано, але у відповідь почуто лише через $hops з $required ретрансляторів. Можливо, воно дійшло далі, ніж може почути ваше радіо.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Надіслано. Канали не підтверджують доставку, тож це означає лише те, що повідомлення надіслано вашим радіо.';

  @override
  String get messageStatus_sentDirect =>
      'Надіслано. Очікування підтвердження від контакту.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      one: '1',
    );
    return 'Почуто повторів: $_temp0. Найближчі ретранслятори передали повідомлення далі.';
  }

  @override
  String get common_reboot => 'Перезавантажити';

  @override
  String get common_loading => 'Завантаження...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_voltageValue(String volts) {
    return '$volts В';
  }

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Автооновлення';

  @override
  String get common_interval => 'Інтервал';

  @override
  String get common_default => 'За замовчуванням';

  @override
  String get common_clear => 'Очистити';

  @override
  String get common_send => 'Надіслати';

  @override
  String get common_apply => 'Застосувати';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Підключитись через TCP';

  @override
  String get tcpHostLabel => 'IP-адреса';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Порт';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Введіть кінцеву точку та підключіться';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Підключення до $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Необхідно вказати IP-адресу.';

  @override
  String get tcpErrorPortInvalid => 'Порт має бути в межах від 1 до 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Транспорт TCP не підтримується на цій платформі.';

  @override
  String get tcpErrorTimedOut =>
      'З\'єднання TCP завершилось через закінчення часу очікування.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Не вдалось встановити з\'єднання TCP: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Останні підключення';

  @override
  String get tcpBookmarksSetName => 'Задати назву закладки';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Якщо позначено як обране, воно не видаляється з історії підключень';

  @override
  String get usbScreenTitle => 'Підключити через USB';

  @override
  String get usbScreenSubtitle =>
      'Виберіть виявлений USB-пристрій і підключіться безпосередньо до вашого вузла MeshCore.';

  @override
  String get usbScreenStatus => 'Виберіть пристрій USB';

  @override
  String get usbScreenNote =>
      'USB-послідовний інтерфейс активний на підтримуваних пристроях на базі Android та на десктопних платформах.';

  @override
  String get usbScreenEmptyState =>
      'Не знайдено жодних пристроїв USB. Підключіть пристрій і оновіть список.';

  @override
  String get usbErrorPermissionDenied =>
      'Було відмовлено у наданні дозволу на використання USB.';

  @override
  String get usbErrorDeviceMissing =>
      'Вибраний USB-пристрій більше недоступний.';

  @override
  String get usbErrorInvalidPort => 'Виберіть дійсний USB-пристрій.';

  @override
  String get usbErrorBusy =>
      'Ще один запит на підключення через USB вже обробляється.';

  @override
  String get usbErrorNotConnected => 'Немає підключених пристроїв USB.';

  @override
  String get usbErrorOpenFailed => 'Не вдалось відкрити вибраний USB-пристрій.';

  @override
  String get usbErrorConnectFailed =>
      'Не вдалось підключитись до вибраного USB-пристрою.';

  @override
  String get usbErrorUnsupported =>
      'Підтримка USB-послідовного інтерфейсу не реалізована на цій платформі.';

  @override
  String get usbErrorAlreadyActive => 'USB-з\'єднання вже встановлено.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Не було вибрано жодного пристрою USB.';

  @override
  String get usbErrorPortClosed => 'З\'єднання USB не встановлено.';

  @override
  String get usbErrorConnectTimedOut =>
      'З\'єднання не вдалось встановити. Переконайтесь, що пристрій має встановлене програмне забезпечення USB Companion.';

  @override
  String get usbFallbackDeviceName => 'Пристрій Web Serial';

  @override
  String get usbStatus_notConnected => 'Виберіть пристрій USB';

  @override
  String get usbStatus_connecting => 'Підключення до USB-пристрою...';

  @override
  String get usbStatus_searching => 'Пошук пристроїв USB...';

  @override
  String usbConnectionFailed(String error) {
    return 'Не вдалось встановити з\'єднання через USB: $error';
  }

  @override
  String get scanner_scanning => 'Пошук пристроїв...';

  @override
  String get scanner_connecting => 'Підключення...';

  @override
  String get scanner_disconnecting => 'Відключення...';

  @override
  String get scanner_notConnected => 'Не підключено';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Підключено до $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Пошук пристроїв MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Натисніть «Сканувати», щоб знайти пристрої MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Помилка підключення: $error';
  }

  @override
  String get scanner_stop => 'Стоп';

  @override
  String get scanner_scan => 'Сканувати';

  @override
  String get scanner_bluetoothOff => 'Bluetooth вимкнено';

  @override
  String get scanner_bluetoothOffMessage =>
      'Будь ласка, увімкніть Bluetooth, щоб сканувати пристрої.';

  @override
  String get scanner_chromeRequired => 'Потрібен браузер Chrome';

  @override
  String get scanner_chromeRequiredMessage =>
      'Для підтримки Bluetooth у цьому вебзастосунку потрібен Google Chrome або браузер на базі Chromium.';

  @override
  String get scanner_enableBluetooth => 'Увімкніть Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth недоступний у браузері. Підключіться через USB.';

  @override
  String get device_quickSwitch => 'Швидке перемикання';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Налаштування';

  @override
  String get settings_deviceInfo => 'Інформація про пристрій';

  @override
  String get settings_appSettings => 'Налаштування застосунку';

  @override
  String get settings_appSettingsSubtitle =>
      'Сповіщення, повідомлення та налаштування карти';

  @override
  String get settings_nodeSettings => 'Налаштування вузла';

  @override
  String get settings_nodeName => 'Ім\'я вузла';

  @override
  String get settings_nodeNameNotSet => 'Не встановлено';

  @override
  String get settings_nodeNameHint => 'Введіть ім\'я вузла';

  @override
  String get settings_nodeNameUpdated => 'Ім\'я оновлено';

  @override
  String get settings_radioSettings => 'Налаштування радіо';

  @override
  String get settings_radioSettingsSubtitle =>
      'Частота, потужність, коефіцієнт розширення';

  @override
  String get settings_radioSettingsUpdated => 'Налаштування радіо оновлено';

  @override
  String get settings_regionSettings => 'Регіони';

  @override
  String get settings_regionSettingsSubtitle => 'Керування сховищем регіонів';

  @override
  String get settings_regionEmptyExplanation =>
      'Регіони обмежують розсилку повідомлень лише ретрансляторами у визначеній області. Отримайте їх із найближчих ретрансляторів або додайте за назвою.';

  @override
  String get settings_regionFetchFromRepeaters => 'Отримати з ретрансляторів';

  @override
  String get settings_regionDefault => 'Регіон за замовчуванням';

  @override
  String get settings_regionDefaultSubtitle =>
      'Використовується каналами без власного регіону';

  @override
  String get settings_regionDefaultNone => 'Немає';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Типово для радіо ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Без регіону (без обмеження)';

  @override
  String get settings_regionRadioDefault => 'Типовий регіон радіо';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Зберігається на радіо. Його використовують Flood-розсилки без регіону — із цього та будь-якого іншого застосунку, підключеного до радіо.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Типовий регіон радіо оновлено';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Не вдалося оновити типовий регіон радіо';

  @override
  String get settings_regionManagement_screenTitle => 'Керування регіонами';

  @override
  String get settings_regionNameHint => 'Введіть назву регіону';

  @override
  String get settings_regionAddRegion => 'Додати регіон';

  @override
  String get settings_regionFetchRegions => 'Запитати регіони у ретрансляторів';

  @override
  String get settings_regionFetchRegionsFail => 'Регіонів не знайдено';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Цей регіон уже додано';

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
  String get settings_regionName => 'Назва регіону';

  @override
  String get settings_regionDeleted => 'Регіон видалено';

  @override
  String get settings_deleteRegion => 'Видалити регіон';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Видалити \"$region\" зі списку регіонів?';
  }

  @override
  String get settings_location => 'Геопозиція';

  @override
  String get settings_locationSubtitle => 'GPS-координати';

  @override
  String get settings_locationUpdated =>
      'Геопозицію та налаштування GPS оновлено';

  @override
  String get settings_locationBothRequired => 'Введіть широту та довготу.';

  @override
  String get settings_locationInvalid => 'Некоректна широта або довгота.';

  @override
  String get settings_locationGPSEnable => 'Увімкнути GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Вмикає автоматичне оновлення геопозиції через GPS.';

  @override
  String get settings_locationIntervalSec => 'Інтервал для GPS (Секунди)';

  @override
  String get settings_locationIntervalInvalid =>
      'Інтервал має бути не менше 60 секунд і менше 86400 секунд.';

  @override
  String get settings_latitude => 'Широта';

  @override
  String get settings_longitude => 'Довгота';

  @override
  String get settings_contactSettings => 'Налаштування контактів';

  @override
  String get settings_contactSettingsSubtitle =>
      'Налаштування для додавання контактів';

  @override
  String get settings_privacyMode => 'Режим приватності';

  @override
  String get settings_privacyModeSubtitle =>
      'Приховати ім\'я/геопозицію в оголошеннях';

  @override
  String get settings_privacyModeToggle =>
      'Увімкніть режим приватності, щоб приховати своє ім\'я та геопозицію в оголошеннях.';

  @override
  String get settings_privacyModeEnabled => 'Режим приватності увімкнено';

  @override
  String get settings_privacyModeDisabled => 'Режим приватності вимкнено';

  @override
  String get settings_privacy => 'Налаштування приватності';

  @override
  String get settings_privacySubtitle =>
      'Керуйте інформацією, яка буде спільно використовуватись';

  @override
  String get settings_privacySettingsDescription =>
      'Виберіть, яку інформацію ваш пристрій буде передавати іншим.';

  @override
  String get settings_denyAll => 'Відхилити все';

  @override
  String get settings_allowByContact => 'Лише дозволені мною контакти';

  @override
  String get settings_allowAll => 'Дозволити все';

  @override
  String get settings_telemetryBaseMode => 'Режим базової телеметрії';

  @override
  String get settings_telemetryLocationMode => 'Режим місця телеметрії';

  @override
  String get settings_telemetryEnvironmentMode => 'Режим середовища телеметрії';

  @override
  String get settings_telemetryPerContactHint =>
      'Щоб дозволити контакт, відкрийте його чат і виберіть «Налаштування контактів» в меню.';

  @override
  String get settings_advertLocation => 'Геопозиція в оголошенні';

  @override
  String get settings_advertLocationSubtitle =>
      'Включити геопозицію в оголошення';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Авто Zero Hop оголошення при оновленні GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Коли GPS-локація змінюється, надсилати Zero Hop оголошення (потрібна геопозиція в оголошенні).';

  @override
  String get settings_multiAck => 'Багато підтверджень';

  @override
  String get settings_multiAckSubtitle =>
      'Надсилати додаткові ACK для кращої доставки; використовує більше часу в ефірі';

  @override
  String get settings_telemetryModeUpdated => 'Режим телеметрії оновлено';

  @override
  String get settings_actions => 'Дії';

  @override
  String get settings_export => 'Експорт';

  @override
  String get settings_exportSubtitle => 'Експорт контактів і репітерів у GPX';

  @override
  String get settings_deleteAllPaths => 'Видалити всі шляхи';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Очистити всі локальні дані про шляхи в контактах. Шляхи на вузлі залишаться без змін.';

  @override
  String get settings_sendAdvertisement => 'Оголосити себе';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Транслювати присутність зараз';

  @override
  String get settings_advertisementSent => 'Оголошення надіслано';

  @override
  String get settings_syncTime => 'Синхронізація часу';

  @override
  String get settings_syncTimeSubtitle =>
      'Встановити час пристрою відповідно до часу телефону.';

  @override
  String get settings_timeSynchronized => 'Час синхронізовано';

  @override
  String get settings_refreshContacts => 'Оновити контакти';

  @override
  String get settings_refreshContactsSubtitle =>
      'Перезавантажити список контактів з пристрою';

  @override
  String get settings_rebootDevice => 'Перезавантажити пристрій';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Перезавантажити пристрій MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Ви впевнені, що хочете перезавантажити пристрій? Вас буде відключено.';

  @override
  String get settings_debug => 'Налагодження';

  @override
  String get settings_companionDebugLog => 'Журнал налагодження компаньйона';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Команди, відповіді та необроблена інформація для протоколів BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Журнал налагодження застосунку';

  @override
  String get settings_appDebugLogSubtitle =>
      'Повідомлення налагодження застосунку';

  @override
  String get settings_about => 'Про застосунок';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) v$version';
  }

  @override
  String get settings_aboutLegalese => 'Проєкт MeshCore Open Source 2026';

  @override
  String get settings_aboutDescription =>
      'Клієнт Flutter з відкритим вихідним кодом для пристроїв мережі MeshCore LoRa.';

  @override
  String get settings_aboutModDescription =>
      'Модифікація «Advanced» базується на оригінальному meshcore_open і містить зміни, запропоновані до репозиторію оригінального застосунку або специфічні для території використання, а тому не оформлені у вигляді PR.';

  @override
  String get settings_aboutModLink =>
      'Релізи на Github: \nhttps://github.com/HDDen/meshcore-open/releases \nГрупа модифікації в TG: \nhttps://t.me/mcoadvanced \nСайт модифікації: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Дані про висоту LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Ім\'я';

  @override
  String get settings_infoId => 'Ідентифікатор';

  @override
  String get settings_infoDeviceName => 'Найменування плати';

  @override
  String get settings_infoStatus => 'Статус';

  @override
  String get settings_infoBattery => 'Батарея';

  @override
  String get settings_infoPublicKey => 'Відкритий ключ';

  @override
  String get settings_infoContactsCount => 'Кількість контактів';

  @override
  String get settings_infoChannelCount => 'Кількість каналів';

  @override
  String get settings_infoFirmware => 'Версія прошивки';

  @override
  String get settings_presets => 'Попередні налаштування';

  @override
  String get settings_presetCustom => 'Власний';

  @override
  String get settings_radioMatchWarning =>
      'Усі вузли, з якими ви спілкуєтесь, мають використовувати однакові частоту, смугу пропускання та SF. Швидкість кодування (CR) може відрізнятися.';

  @override
  String get settings_frequency => 'Частота (МГц)';

  @override
  String get settings_frequencyHelper => '150.0 – 2500.0';

  @override
  String get settings_frequencyInvalid => 'Некоректна частота (150-2500 МГц)';

  @override
  String get settings_bandwidth => 'Смуга пропускання';

  @override
  String get settings_spreadingFactor => 'Коефіцієнт розширення';

  @override
  String get settings_codingRate => 'Швидкість кодування';

  @override
  String get settings_txPower => 'Потужність TX (дБм)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return 'від $min до $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Некоректна потужність TX (0-22 дБм)';

  @override
  String get settings_clientRepeat => 'Автономна ретрансляція';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Частота $freq МГц для повтору без підключення до мережі';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Дозвольте цьому пристрою повторювати пакети даних для інших пристроїв.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Повтор без підключення до мережі вимагає частоти 433, 869.495 або 918 МГц.';

  @override
  String settings_error(String message) {
    return 'Помилка: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle =>
      'Затримка ручного повторного надсилання';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Також впливає на внутрішній механізм усунення дубльованого показу вихідних повідомлень';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Обмежити вихідний payload для каналів, байти';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'Ліміт враховує текст повідомлення разом з іменем відправника. Було помічено, що коли повідомлення перевищує певну кількість байтів, підтвердження ретрансляції пакетів перестають передаватися. Це особливо помітно для BLE-підключень. Орієнтовний поріг, за якого підтвердження ще працюють, становить 139 байтів. Для TCP/USB цей ліміт становить приблизно 150 байтів.';

  @override
  String get settings_quickAnswersTitle => 'Швидкі відповіді';

  @override
  String get settings_quickAnswersSubtitle =>
      'Список фраз, доступних для вибору як швидкі відповіді. Вони призначаються контактам/каналам у їхніх налаштуваннях.';

  @override
  String get settings_quickAnswersAddText => 'Будь ласка, введіть текст';

  @override
  String get settings_quickAnswersEditText => 'Редагувати відповідь';

  @override
  String get settings_quickAnswersSelect => 'Увімкнути ці відповіді';

  @override
  String get settings_quickAnswersExists => 'Вже існує';

  @override
  String get settings_quickAnswersNotAdded =>
      'Ви ще не додали швидкі відповіді для цього чату!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Надсилати при виборі';

  @override
  String get appSettings_title => 'Налаштування застосунку';

  @override
  String get appSettings_appearance => 'Вигляд';

  @override
  String get appSettings_theme => 'Тема';

  @override
  String get appSettings_themeSystem => 'Системна';

  @override
  String get appSettings_themeLight => 'Світла';

  @override
  String get appSettings_themeDark => 'Темна';

  @override
  String get appSettings_language => 'Мова';

  @override
  String get appSettings_languageSystem => 'Як у системі';

  @override
  String get appSettings_languageEn => 'Англійська';

  @override
  String get appSettings_languageFr => 'Французька';

  @override
  String get appSettings_languageEs => 'Іспанська';

  @override
  String get appSettings_languageDe => 'Німецька';

  @override
  String get appSettings_languagePl => 'Польська';

  @override
  String get appSettings_languageSl => 'Словенська мова';

  @override
  String get appSettings_languagePt => 'Португальська (Бразилія)';

  @override
  String get appSettings_languageIt => 'Італійська';

  @override
  String get appSettings_languageZh => 'Китайська';

  @override
  String get appSettings_languageSv => 'Шведська';

  @override
  String get appSettings_languageNl => 'Нідерландська';

  @override
  String get appSettings_languageSk => 'Словацька';

  @override
  String get appSettings_languageBg => 'Болгарська';

  @override
  String get appSettings_languageRu => 'Російська';

  @override
  String get appSettings_languageUk => 'Українська';

  @override
  String get repeater_pathHashModeOption0 => '1 байт';

  @override
  String get repeater_pathHashModeOption1 => '2 байти';

  @override
  String get repeater_pathHashModeOption2 => '3 байти';

  @override
  String get repeater_pathHashModeOption3 => '4 байти';

  @override
  String get appSettings_enableMessageTracing =>
      'Увімкнути відстеження повідомлень';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Показувати детальні метадані про маршрутизацію та час для повідомлень';

  @override
  String get appSettings_enableTimeSeconds =>
      'Показувати секунди в інформації про повідомлення';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Показувати кнопку приховування клавіатури';

  @override
  String get settings_pathHashModeHelper =>
      'Розмір кожного ідентифікатора вузла, який записується в шлях Flood-пакетів, які надсилає це радіо: 1 байт (256 ідентифікаторів, до 64 переходів), 2 байти (65 тис. ідентифікаторів, до 32 переходів), 3 байти (16 млн ідентифікаторів, до 21 переходу). Більші ідентифікатори зменшують кількість зіткнень, але ретранслятори з прошивкою старішою за v1.14 відкидають пакети з 2- або 3-байтовими ідентифікаторами.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Потрібна прошивка $version або новіша';
  }

  @override
  String get appSettings_channelMinHops =>
      'Повторно надсилати повідомлення каналу, доки вони не пройдуть достатньо далеко';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Якщо ваше повідомлення не почуто у відповідь через достатню кількість ретрансляторів, надішліть його ще раз. Використовує більше часу в ефірі.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Необхідні переходи: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count разів',
      one: '1 разу',
    );
    return 'Повторювати до $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Також враховувати інші найближчі ретранслятори';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Потрібно найближчих ретрансляторів: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count різного найближчого ретранслятора',
      many: '$count різних найближчих ретрансляторів',
      few: '$count різні найближчі ретранслятори',
      one: '$count найближчий ретранслятор',
    );
    return 'Вважати повідомлення надісланим, коли його повторять $_temp0, навіть якщо ви не чуєте, як воно йде далі.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Регіон поруч із кількістю хопів';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Показувати регіон повідомлення каналу в одному рядку з кількістю хопів, а не під ним.';

  @override
  String get appSettings_notifications => 'Сповіщення';

  @override
  String get appSettings_enableNotifications => 'Увімкнути сповіщення';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Отримувати сповіщення про повідомлення та оголошення';

  @override
  String get appSettings_notificationPermissionDenied =>
      'У доступі до сповіщень відмовлено';

  @override
  String get appSettings_notificationsEnabled => 'Сповіщення увімкнено';

  @override
  String get appSettings_notificationsDisabled => 'Сповіщення вимкнено';

  @override
  String get appSettings_messageNotifications => 'Сповіщення про повідомлення';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Показувати сповіщення при отриманні нових повідомлень';

  @override
  String get appSettings_batteryOptimization => 'Робота у фоні';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Встановіть для MeshCore Open значення «Не оптимізувати» в налаштуваннях батареї, щоб повідомлення надходили й у фоні';

  @override
  String get appSettings_channelMessageNotifications => 'Сповіщення каналів';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Показувати сповіщення при отриманні повідомлень каналу';

  @override
  String get appSettings_advertisementNotifications =>
      'Сповіщення про оголошення';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Показувати сповіщення при виявленні нових вузлів';

  @override
  String get appSettings_messaging => 'Обмін повідомленнями';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Очищати шлях після макс. спроб';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Скидати шлях до контакту після 5 невдалих спроб надсилання';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Шляхи будуть очищені після 5 невдалих спроб.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Шляхи не будуть очищатись автоматично.';

  @override
  String get appSettings_autoRouteRotation => 'Авторотація маршруту';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Чергувати найкращі шляхи та режим Flood';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Авторотація маршрутизації увімкнена';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Авторотація маршрутизації вимкнена';

  @override
  String get appSettings_maxRouteWeight => 'Максимальна вага маршруту';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Максимальна вага, яку може накопичити маршрут завдяки успішним доставкам.';

  @override
  String get appSettings_initialRouteWeight => 'Початкова вага маршруту';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Початкова вага для нових відкритих шляхів';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Збільшення ваги успіху';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Вага, додана до маршруту після успішної доставки';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Зменшення ваги помилки';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Вага, яка була знята з маршруту після невдалої доставки';

  @override
  String get appSettings_maxMessageRetries =>
      'Максимальна кількість повторних спроб надсилання повідомлення';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Кількість спроб повторного відправлення повідомлення перед тим, як позначити його як невдале';

  @override
  String get appSettings_battery => 'Батарея';

  @override
  String get appSettings_batteryChemistry => 'Хімія батареї';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Встановити для пристрою ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Підключіть пристрій, щоб вибрати';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0-4.2В)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6-3.65В)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3.0-4.2В)';

  @override
  String get appSettings_mapDisplay => 'Відображення карти';

  @override
  String get appSettings_showRepeaters => 'Показувати ретранслятори';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Відображати вузли-ретранслятори на карті';

  @override
  String get appSettings_showChatNodes => 'Показувати вузли чату';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Відображати вузли чату на карті';

  @override
  String get appSettings_showOtherNodes => 'Показувати інші вузли';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Відображати інші типи вузлів на карті';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Фільтр часу';

  @override
  String get appSettings_timeFilterShowAll => 'Показати всі вузли';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Показати вузли за останні $hours год';
  }

  @override
  String get appSettings_mapTimeFilter => 'Фільтр часу карти';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Показувати вузли, виявлені за:';

  @override
  String get appSettings_allTime => 'Весь час';

  @override
  String get appSettings_lastHour => 'Останню годину';

  @override
  String get appSettings_last6Hours => 'Останні 6 годин';

  @override
  String get appSettings_last24Hours => 'Останні 24 години';

  @override
  String get appSettings_lastWeek => 'Минулий тиждень';

  @override
  String get appSettings_rasterTileSource => 'Джерело растрових тайлів';

  @override
  String get appSettings_stadiaEndpoint => 'Кінцева точка Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Ключ API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Потрібно для використання Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Налаштовано: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Введіть свій ключ API Stadia Maps. Програма використовує його для запитів растрових тайлів.';

  @override
  String get appSettings_offlineMapCache => 'Офлайн-кеш карти';

  @override
  String get appSettings_unitsTitle => 'Одиниці';

  @override
  String get appSettings_unitsMetric => 'Метричні (м / км)';

  @override
  String get appSettings_unitsImperial => 'Імперські (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Область не вибрано';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Вибрана область (зум $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Налагодження';

  @override
  String get appSettings_appDebugLogging =>
      'Журналювання налагодження застосунку';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Записувати повідомлення налагодження застосунку в журнал для усунення несправностей.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Журналювання налагодження застосунку увімкнено';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Журналювання налагодження застосунку вимкнено.';

  @override
  String get contacts_title => 'Контакти';

  @override
  String get contacts_noContacts => 'Контактів не знайдено.';

  @override
  String get contacts_contactsWillAppear =>
      'Контакти з\'являться, коли пристрої надішлють оголошення.';

  @override
  String get contacts_unread => 'Непрочитане';

  @override
  String get contacts_searchContactsNoNumber => 'Пошук контактів...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Пошук $number$str контактів...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Пошук $number$str улюблених...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Пошук $number$str користувачів...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Пошук $number$str ретрансляторів...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Пошук $number$str серверів кімнат...';
  }

  @override
  String get contacts_noUnreadContacts => 'Немає непрочитаних контактів';

  @override
  String get contacts_noContactsFound => 'Контактів або груп не знайдено.';

  @override
  String get contacts_storageFull =>
      'Сховище контактів на вузлі заповнене. Нові вузли неможливо додати, доки контакти не буде видалено.';

  @override
  String get contacts_deleteContact => 'Видалити контакт';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Видалити $contactName з контактів?';
  }

  @override
  String get contacts_removeFromContacts => 'Прибрати з контактів';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName буде переміщено до «Виявлені контакти». Історія чату буде видалена.';
  }

  @override
  String get contacts_keepChatHistory => 'Зберегти історію чату';

  @override
  String get contacts_remove => 'Прибрати';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Виявлені поблизу ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Вузли, які чує ваше радіо, але які ще не додані, наведені в розділі «Виявлені контакти»';

  @override
  String get contacts_manageRepeater => 'Керувати ретранслятором';

  @override
  String get contacts_requestRegions => 'Запитати регіони';

  @override
  String get contacts_manageRoom => 'Керувати сервером кімнати';

  @override
  String get contacts_roomLogin => 'Вхід у кімнату';

  @override
  String get contacts_openChat => 'Відкрити чат';

  @override
  String get contacts_editGroup => 'Редагувати групу';

  @override
  String get contacts_deleteGroup => 'Видалити групу';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Видалити $groupName?';
  }

  @override
  String get contacts_newGroup => 'Нова група';

  @override
  String get contacts_newGroupDescription =>
      'Об\'єднує канали/контакти в папку';

  @override
  String get contacts_moreOptions => 'Більше можливостей';

  @override
  String get contacts_searchOpen => 'Пошук контактів';

  @override
  String get contacts_searchClose => 'Закрити пошук';

  @override
  String get contacts_groupName => 'Назва групи';

  @override
  String get contacts_groupNameRequired => 'Назва групи обов\'язкова.';

  @override
  String get contacts_groupNameReserved => 'Ця назва групи зарезервована';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Група «$name» вже існує.';
  }

  @override
  String get contacts_filterContacts => 'Фільтрувати контакти...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Жоден контакт не відповідає фільтру.';

  @override
  String get contacts_noMembers => 'Немає учасників';

  @override
  String get contacts_lastSeenNow => 'нещодавно';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes хв.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 год.';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours год.';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 дн.';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days дн.';
  }

  @override
  String get contact_info => 'Контактна інформація';

  @override
  String get contact_settings => 'Налаштування контактів';

  @override
  String get contact_telemetry => 'Телеметрія';

  @override
  String get contact_lastSeen => 'Останній раз бачили';

  @override
  String get contact_clearChat => 'Очистити чат';

  @override
  String get contact_clearChatConfirm => 'Видалити повідомлення з чату?';

  @override
  String get contact_teleBase => 'Базова телеметрія';

  @override
  String get contact_teleBaseSubtitle =>
      'Дозволити спільний доступ до рівня заряду батареї та базової телеметрії';

  @override
  String get contact_teleLoc => 'Геопозиція телеметрії';

  @override
  String get contact_teleLocSubtitle =>
      'Дозволити спільне використання даних про місцеположення';

  @override
  String get contact_teleEnv => 'Середовище телеметрії';

  @override
  String get contact_teleEnvSubtitle =>
      'Дозволити спільний доступ до даних датчиків середовища';

  @override
  String get channels_title => 'Канали';

  @override
  String get channels_noChannelsConfigured => 'Канали не налаштовані';

  @override
  String get channels_addPublicChannel => 'Додати публічний канал';

  @override
  String get channels_searchChannels => 'Пошук каналів...';

  @override
  String get channels_noChannelsFound => 'Каналів не знайдено';

  @override
  String channels_channelIndex(int index) {
    return 'Канал $index';
  }

  @override
  String get channels_public => 'Публічний';

  @override
  String channels_via(String path) {
    return 'через $path';
  }

  @override
  String get channels_private => 'Приватний';

  @override
  String get channels_hashtag => 'Хештег';

  @override
  String get channels_addSectionJoin => 'Приєднатися';

  @override
  String get channels_addSectionCreate => 'Створити новий';

  @override
  String get channels_dragToReorder => 'Перетягніть, щоб змінити порядок';

  @override
  String get channels_editChannel => 'Редагувати канал';

  @override
  String get channels_muteChannel => 'Заглушити, крім згадок';

  @override
  String get channels_unmuteChannel => 'Увімкнути сповіщення каналу';

  @override
  String get channels_deleteChannel => 'Видалити канал';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Видалити $name? Це не можна скасувати.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Не вдалось видалити канал \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Канал «$name» видалено';
  }

  @override
  String get channels_addChannel => 'Додати канал';

  @override
  String get channels_channelIndexLabel => 'Індекс каналу';

  @override
  String get channels_channelName => 'Назва каналу';

  @override
  String get channels_usePublicChannel => 'Використовувати публічний канал';

  @override
  String get channels_standardPublicPsk => 'Стандартний публічний PSK';

  @override
  String get channels_pskHex => 'PSK (шістнадцятковий)';

  @override
  String get channels_generateRandomPsk => 'Згенерувати випадковий ключ PSK';

  @override
  String get channels_enterChannelName => 'Будь ласка, введіть назву каналу';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK має складатись з 32 шістнадцяткових символів.';

  @override
  String channels_channelAdded(String name) {
    return 'Канал «$name» додано';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Редагувати канал $index';
  }

  @override
  String get channels_smazCompression => 'Стиснення SMAZ';

  @override
  String get channels_cyr2latCompression => 'Стиснення Cyr2Lat';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Замінює деякі кириличні символи на латиницю при відправці.';

  @override
  String get channels_mcotxtCompression => 'Стиснення MCOtxt';

  @override
  String get channels_cyr2latSettingsHeading => 'Налаштування Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Список замін';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Редагувати JSON-конфігурацію заміни символів';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON-карта замін';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Некоректний JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Канал «$name» оновлено';
  }

  @override
  String get channels_changeWidgetColor => 'Колір віджета';

  @override
  String get channels_changeWidgetTextColor => 'Колір тексту віджета';

  @override
  String get channels_changeGroupEmpty => 'Тут поки порожньо';

  @override
  String get channels_allowOrderingInGroup =>
      'Дозволити впорядкування каналів у групі';

  @override
  String get settings_cyr2latProfileAdd => 'Додати профіль Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Назва профілю';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Назва профілю не може бути порожньою';

  @override
  String get settings_cyr2latProfileAdded => 'Профіль успішно додано';

  @override
  String get settings_cyr2latProfileUpdated => 'Профіль успішно оновлено';

  @override
  String get settings_cyr2latProfileEdit => 'Редагувати профіль Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Видалити профіль Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Профіль успішно видалено';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Ви впевнені, що хочете видалити профіль \"$name\"?';
  }

  @override
  String get settings_mcmpTextLimit => 'Ліміт вставлення тексту MCMP';

  @override
  String get settings_sendingDelayForCancellation =>
      'Затримка надсилання для скасування';

  @override
  String get settings_useSendingDelay => 'Використовувати затримку надсилання';

  @override
  String get chat_cancelSend => 'скасувати надсилання';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Вважати повідомлення в цих каналах безумовно доставленими';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Повідомлення в перелічені канали надсилаються без очікування підтвердження від ноди та без повторів.';

  @override
  String get channels_publicChannelAdded => 'Публічний канал додано';

  @override
  String get channels_sortBy => 'Сортувати за';

  @override
  String get channels_sortManual => 'Вручну';

  @override
  String get channels_sortAZ => 'А-Я';

  @override
  String get channels_sortLatestMessages => 'Останні повідомлення';

  @override
  String get channels_sortUnread => 'Непрочитані';

  @override
  String get channels_createPrivateChannel => 'Створити приватний канал';

  @override
  String get channels_createPrivateChannelDesc => 'Захищено секретним ключем.';

  @override
  String get channels_joinPrivateChannel => 'Приєднатись до приватного каналу';

  @override
  String get channels_joinPrivateChannelDesc => 'Ввести секретний ключ вручну.';

  @override
  String get channels_joinPublicChannel => 'Приєднатись до публічного каналу';

  @override
  String get channels_joinPublicChannelDesc =>
      'Будь-хто може приєднатись до цього каналу.';

  @override
  String get channels_joinHashtagChannel => 'Приєднатись до хештег-каналу';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Будь-хто може приєднатись до хештег-каналів.';

  @override
  String get channels_scanQrCode => 'Сканувати QR-код';

  @override
  String get channels_scanQrCodeComingSoon => 'Скоро буде';

  @override
  String get channels_enterHashtag => 'Введіть хештег';

  @override
  String get channels_hashtagHint => 'напр. #команда';

  @override
  String get channels_hashtagMcoaHint =>
      'Великі літери та «_» підтримуються лише в MCOa';

  @override
  String channels_regionSetTo(String region) {
    return 'Регіон: $region';
  }

  @override
  String get channels_regionNotSet => 'Регіон: відсутній';

  @override
  String get channels_regionSelect_Title => 'Призначити регіон';

  @override
  String get channels_clearRegion => 'Очистити регіональність';

  @override
  String get channels_regionDefaultSuffix => '(за замовчуванням)';

  @override
  String get channels_regionRadioDefaultSuffix => '(типово для радіо)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Це радіо надсилає Flood без регіону у свій типовий регіон: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Повідомлення, що розсилаються в цьому каналі, пересилатимуть лише ретранслятори у вибраному регіоні.';

  @override
  String get channels_regionEmpty => 'Регіонів ще немає.';

  @override
  String get channels_manageRegions => 'Керування регіонами';

  @override
  String get chat_noMessages => 'Поки немає повідомлень.';

  @override
  String get chat_sendMessage => 'Надіслати повідомлення';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Надіслати повідомлення $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Надішліть повідомлення, щоб почати';

  @override
  String get chat_originalMessageNotFound =>
      'Оригінальне повідомлення не знайдено';

  @override
  String chat_replyingTo(String name) {
    return 'Відповідь $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Відповісти $name';
  }

  @override
  String get chat_location => 'Геопозиція';

  @override
  String get chat_typeMessage => 'Введіть повідомлення...';

  @override
  String get chat_futureTimestampWarning =>
      'Час цього повідомлення в майбутньому, тож годинник відправника може бути неточним. Повідомлення показано в порядку отримання.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Повідомлення занадто довге (макс. $maxBytes байт).';
  }

  @override
  String get chat_messageCopied => 'Повідомлення скопійовано';

  @override
  String get chat_messageDeleted => 'Повідомлення видалено';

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
  String get chat_retryingMessage => 'Повторне надсилання повідомлення';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Зачекайте $seconds секунд перед повторним надсиланням';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Повторна спроба $current/$max';
  }

  @override
  String get chat_sendGif => 'Надіслати GIF';

  @override
  String get chat_shareMyLocation => 'Поділитися моєю геопозицією';

  @override
  String get chat_noRadioLocation => 'У вашому радіо не задано геопозицію';

  @override
  String get chat_removeGif => 'Видалити GIF';

  @override
  String get chat_cancelReply => 'Скасувати відповідь';

  @override
  String get chat_receivedGif => 'Отримано GIF';

  @override
  String get chat_reply => 'Відповісти';

  @override
  String get chat_addReaction => 'Додати реакцію';

  @override
  String get chat_me => 'Я';

  @override
  String get emojiCategorySmileys => 'Смайлики';

  @override
  String get emojiCategoryGestures => 'Жести';

  @override
  String get emojiCategoryHearts => 'Серця';

  @override
  String get emojiCategoryObjects => 'Об\'єкти';

  @override
  String get gifPicker_title => 'Вибрати GIF';

  @override
  String get gifPicker_searchHint => 'Пошук GIF...';

  @override
  String get gifPicker_poweredBy => 'На базі GIPHY';

  @override
  String get gifPicker_noGifsFound => 'GIF не знайдено';

  @override
  String get gifPicker_failedLoad => 'Не вдалось завантажити GIF-файли';

  @override
  String get gifPicker_failedSearch => 'Пошук GIF не вдався';

  @override
  String get gifPicker_noInternet => 'Немає інтернет-з\'єднання';

  @override
  String get debugLog_appTitle => 'Журнал налагодження застосунку';

  @override
  String get debugLog_bleTitle => 'Журнал налагодження BLE';

  @override
  String get debugLog_copyLog => 'Копіювати журнал';

  @override
  String get debugLog_clearLog => 'Очистити журнал';

  @override
  String get debugLog_copied => 'Журнал налагодження скопійовано';

  @override
  String get debugLog_bleCopied => 'Журнал BLE скопійовано';

  @override
  String get debugLog_noEntries =>
      'Поки що немає записів журналу налагодження.';

  @override
  String get debugLog_enableInSettings =>
      'Увімкніть налагодження застосунку в налаштуваннях';

  @override
  String get debugLog_frames => 'Кадри';

  @override
  String get debugLog_rawLogRx => 'Необроблений лог - RX';

  @override
  String get debugLog_noBleActivity => 'Поки що немає активності BLE.';

  @override
  String debugFrame_length(int count) {
    return 'Довжина кадру: $count байт';
  }

  @override
  String debugFrame_command(String value) {
    return 'Команда: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Кадр текстового повідомлення:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- PubKey призначення: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Мітка часу: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Прапорці: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Тип тексту: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Звичайний';

  @override
  String debugFrame_text(String text) {
    return '- Текст: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Дамп Hex:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'переходів',
      many: 'переходів',
      few: 'переходи',
      one: 'перехід',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Видалити шлях';

  @override
  String get chat_noPathHistoryYet =>
      'Історія шляхів недоступна.\nНадішліть повідомлення, щоб виявити шляхи.';

  @override
  String get chat_pathCleared =>
      'Шлях очищено. Наступне повідомлення оновить маршрут.';

  @override
  String get chat_fullPath => 'Повний шлях';

  @override
  String get routing_title => 'Маршрутизація';

  @override
  String get routing_modeAuto => 'Авто';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => 'Вручну';

  @override
  String get routing_modeAutoHint =>
      'Автоматично обирає найкращий відомий шлях, а якщо шлях невідомий, надсилає через всю мережу.';

  @override
  String get routing_modeFloodHint =>
      'Передавання через усі ретранслятори. Найбільш надійний спосіб, але займає більше ефірного часу.';

  @override
  String get routing_modeManualHint =>
      'Завжди доставляє точно за вказаним вами маршрутом.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Поточний маршрут';

  @override
  String get routing_directNoHops =>
      'Пряме з\'єднання – без проміжних ретрансляторів';

  @override
  String get routing_noPathYet =>
      'Шляху ще немає. Наступне повідомлення піде через всю мережу, доки не буде знайдено маршрут.';

  @override
  String get routing_floodBroadcast => 'Поширення через усі ретранслятори';

  @override
  String get routing_editPath => 'Редагувати шлях';

  @override
  String get routing_forgetPath => 'Забути шлях';

  @override
  String get routing_knownPaths => 'Відомі маршрути';

  @override
  String get routing_knownPathsHint =>
      'Торкніться шляху, щоб переключитися на нього.';

  @override
  String get routing_inUse => 'Використовується';

  @override
  String get routing_qualityStrong => 'Сильний перший стрибок';

  @override
  String get routing_qualityGood => 'Добрий перший перехід';

  @override
  String get routing_qualityFair => 'Прийнятний перший перехід';

  @override
  String get routing_qualityWorked => 'Доставлено';

  @override
  String get routing_qualityFlood => 'Почуто через всю мережу (flood)';

  @override
  String get routing_qualityUntested => 'Не протестовано';

  @override
  String routing_lastWorked(String when) {
    return 'спрацював $when';
  }

  @override
  String get routing_neverWorked => 'ніколи не підтверджено';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes доставлено, $failures невдалих';
  }

  @override
  String get routing_floodDelivery => 'Доставка через всю мережу';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Створити маршрут';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count з 64 переходів';
  }

  @override
  String get pathEditor_noHops =>
      'Переходів ще немає. Торкніться ретрансляторів нижче, щоб додати їх по порядку, або збережіть без переходів, щоб надсилати напряму.';

  @override
  String get pathEditor_addHops => 'Додавайте переходи по порядку';

  @override
  String get pathEditor_searchRepeaters => 'Пошук ретрансляторів';

  @override
  String get pathEditor_advancedHex =>
      'Розширено: необроблений шлях у шістнадцятковому форматі';

  @override
  String get pathEditor_hexLabel => 'Шістнадцяткові префікси';

  @override
  String get pathEditor_hexHelper =>
      'Два шістнадцяткові символи на перехід, розділені комами';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Неправильно: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Максимум 64 переходи';

  @override
  String get pathEditor_usePath => 'Використовуйте цей шлях';

  @override
  String get pathEditor_removeHop => 'Видалити перехід';

  @override
  String get pathEditor_unknownHop => 'Невідомий ретранслятор';

  @override
  String get chat_pathSavedLocally =>
      'Збережено локально. Підключіться для синхронізації.';

  @override
  String get chat_pathDeviceConfirmed => 'Підтверджено пристроєм.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Ще не підтверджено пристроєм.';

  @override
  String get chat_type => 'Тип';

  @override
  String get chat_path => 'Шлях';

  @override
  String get chat_viewPathOnMap => 'Показати шлях на карті';

  @override
  String get chat_publicKey => 'Відкритий ключ';

  @override
  String get chat_compressOutgoingMessages => 'Стискати вихідні повідомлення';

  @override
  String get chat_floodForced => 'Flood (примусово)';

  @override
  String get chat_directForced => 'Напряму (примусово)';

  @override
  String chat_hopsForced(int count) {
    return '$count переходів (примусово)';
  }

  @override
  String get chat_floodAuto => 'Flood (авто)';

  @override
  String get chat_direct => 'Напряму';

  @override
  String get chat_poiShared => 'Поділилися точкою інтересу';

  @override
  String chat_unread(int count) {
    return 'Непрочитано: $count';
  }

  @override
  String get chat_markAsUnread => 'Позначити як непрочитане';

  @override
  String get chat_newMessages => 'Нові повідомлення';

  @override
  String get chat_today => 'Сьогодні';

  @override
  String get chat_yesterday => 'Вчора';

  @override
  String get chat_openLink => 'Відкрити посилання?';

  @override
  String get chat_openLinkConfirmation =>
      'Ви хочете відкрити це посилання у браузері?';

  @override
  String get chat_open => 'Відкрити';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Не вдалось відкрити посилання: $url';
  }

  @override
  String get chat_invalidLink => 'Невірний формат посилання';

  @override
  String get map_title => 'Карта вузлів';

  @override
  String get map_searchHint => 'Назва або ID вузла';

  @override
  String get map_activity => 'Активність';

  @override
  String get map_online => 'Онлайн';

  @override
  String get map_recent => 'Нещодавні';

  @override
  String get map_stale => 'Застаріло';

  @override
  String get map_visible => 'Видимий';

  @override
  String get map_hidden => 'Прихований';

  @override
  String get map_centerOnNode => 'Центрувати на вузлі';

  @override
  String get map_centerOnMe => 'Центрувати на моїй геопозиції';

  @override
  String get map_details => 'Деталі';

  @override
  String get map_noGps => 'Без GPS';

  @override
  String get map_noResults => 'Не знайдено відповідних вузлів';

  @override
  String get map_lineOfSight => 'Пряма видимість';

  @override
  String get map_losScreenTitle => 'Пряма видимість';

  @override
  String get map_noNodesWithLocation => 'Немає вузлів з даними про геопозицію';

  @override
  String get map_noNodesLocationHint =>
      'Немає вузлів із недавньою геопозицією. Розширте фільтр за часом або встановіть свою геопозицію в налаштуваннях.';

  @override
  String get map_nodesNeedGps =>
      'Вузли мають надавати свої GPS координати,\nщоб з\'явитись на карті.';

  @override
  String map_nodesCount(int count) {
    return 'Вузли: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Мітки: $count';
  }

  @override
  String get map_chat => 'Чат';

  @override
  String get map_repeater => 'Ретранслятор';

  @override
  String get map_room => 'Кімната';

  @override
  String get map_sensor => 'Сенсор';

  @override
  String get map_pinDm => 'Мітка (DM)';

  @override
  String get map_pinPrivate => 'Мітка (Приватна)';

  @override
  String get map_pinPublic => 'Мітка (Публічна)';

  @override
  String get map_lastSeen => 'Останній раз бачили';

  @override
  String get map_disconnectConfirm =>
      'Ви впевнені, що хочете відключитись від цього пристрою?';

  @override
  String get map_from => 'Від';

  @override
  String get map_source => 'Джерело';

  @override
  String get map_flags => 'Прапорці';

  @override
  String get map_type => 'Тип';

  @override
  String get map_path => 'Шлях';

  @override
  String get map_location => 'Геопозиція';

  @override
  String get map_estLocation => 'Орієнтовна геопозиція';

  @override
  String get map_publicKey => 'Публічний ключ';

  @override
  String get map_publicKeyPrefixHint => 'напр. ab12';

  @override
  String get map_shareMarkerHere => 'Поділитись маркером тут';

  @override
  String get map_setAsMyLocation => 'Встановити мою геопозицію';

  @override
  String get map_pinLabel => 'Мітка піна';

  @override
  String get map_label => 'Мітка';

  @override
  String get map_labelUpdateHint =>
      'Якщо використати ту саму мітку, що й раніше, маркер оновиться в одержувачів MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Точка інтересу';

  @override
  String get map_sendToContact => 'Надіслати контакту';

  @override
  String get map_sendToChannel => 'Надіслати в канал';

  @override
  String get map_noChannelsAvailable => 'Немає доступних каналів';

  @override
  String get map_publicLocationShare => 'Публічне поширення геопозиції';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Ви збираєтесь поділитись геопозицією у $channelLabel. Цей канал публічний, і кожен, хто має ключ PSK, може це побачити.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Підключіться до пристрою, щоб поділитись маркерами';

  @override
  String get map_filterNodes => 'Фільтрувати вузли';

  @override
  String get map_nodeTypes => 'Типи вузлів';

  @override
  String get map_chatNodes => 'Вузли чату';

  @override
  String get map_repeaters => 'Ретранслятори';

  @override
  String get map_otherNodes => 'Інші вузли';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Перекриття ключів ретрансляторів';

  @override
  String get map_keyPrefix => 'Префікс ключа';

  @override
  String get map_filterByKeyPrefix => 'Фільтрувати за префіксом ключа';

  @override
  String get map_publicKeyPrefix => 'Префікс відкритого ключа';

  @override
  String get map_markers => 'Маркери';

  @override
  String get map_showSharedMarkers => 'Показувати спільні маркери';

  @override
  String get map_showGuessedLocations =>
      'Показати передбачувані геопозиції вузлів';

  @override
  String get map_clusterNodes => 'Групувати близькі вузли';

  @override
  String get map_groupChip => 'Група';

  @override
  String get map_clusterNodesSubtitle =>
      'Під час віддалення показувати близькі вузли одним колом з номером';

  @override
  String get map_showDiscoveryContacts => 'Показати виявлені контакти';

  @override
  String get map_guessedLocation => 'Передбачена геопозиція';

  @override
  String get map_lastSeenTime => 'Час останньої активності';

  @override
  String get map_sharedPin => 'Спільний пін';

  @override
  String get map_sharedAt => 'Надіслано';

  @override
  String get map_joinRoom => 'Приєднатись до кімнати';

  @override
  String get map_manageRepeater => 'Керувати ретранслятором';

  @override
  String get map_manageServer => 'Керувати сервером';

  @override
  String get map_tapToAdd =>
      'Натискайте на вузли або введіть тут хеш, щоб додати їх до шляху.';

  @override
  String get map_runTrace => 'Виконати трасування шляху';

  @override
  String get map_runTraceWithReturnPath => 'Повернутись назад тим же шляхом';

  @override
  String get map_removeLast => 'Видалити останній';

  @override
  String get map_pathTraceCancelled => 'Трасування шляху скасовано.';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'Маршрут має закінчуватися цільовим ретранслятором.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Старт';

  @override
  String get map_wardriveStop => 'Стоп';

  @override
  String get map_wardriveZeroHopDiscovery => 'Виявлення без хопів';

  @override
  String get map_wardriveDiscoverySent => 'Запит wardrive discovery надіслано.';

  @override
  String get map_wardriveUploadCancelled => 'Вивантаження wardrive скасовано.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive discovery не вдалося: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Запити: $requests  Відповіді: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Останній запит: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated => 'GPS телефона: ще не оновлено';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'GPS телефона: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'GPS телефона: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Відповідей discovery ще немає.';

  @override
  String get map_wardriveDataTooltip => 'Дані wardrive';

  @override
  String get map_wardriveUploadData => 'Вивантажити дані';

  @override
  String get map_wardriveManageUploadSites => 'Керування сайтами вивантаження';

  @override
  String get map_wardriveAutoUpload => 'Автовивантаження';

  @override
  String get map_wardriveReUpload => 'Вивантажити повторно';

  @override
  String get map_wardriveScreenWakelock => 'Не вимикати екран';

  @override
  String get map_wardriveExport => 'Експорт';

  @override
  String get map_wardriveImport => 'Імпорт';

  @override
  String get map_wardriveAutoDiscovery => 'Авто discovery';

  @override
  String get map_wardriveSecondsSuffix => 'с';

  @override
  String get map_wardriveSamplesNoNew => 'Немає нових семплів для вивантаження';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Збережено семплів: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Авто discovery: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Збереження семпла: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Комірок покриття: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Деталізація покриття';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Виберіть розмір блоків покриття (розмір = сторона блока):';

  @override
  String get map_wardriveCoverageRegional => 'Регіональний';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 км (точність 4)';

  @override
  String get map_wardriveCoverageCity => 'На рівні міста';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 км (точність 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Район';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle => '~1,2 км (точність 6)';

  @override
  String get map_wardriveCoverageStreet => 'Рівень вулиці';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 м (точність 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Рівень будівлі';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 м (точність 8)';

  @override
  String get map_wardriveAutoUploadEnabled => 'Автовивантаження увімкнено.';

  @override
  String get map_wardriveAutoUploadDisabled => 'Автовивантаження вимкнено.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Немає wardrive-семплів для вивантаження.';

  @override
  String get map_wardriveUploadingSamples => 'Вивантаження семплів...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Вивантаження на $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Пакет $current з $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Надсилання $sent з $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Ціль: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Очікування з’єднання';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'З’єднання встановлено, вивантаження';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Дані вивантажено, сервер обробляє';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Сервер обробив дані, відповідь $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'Вивантаження перевищило таймаут; позначено як надіслане для цього сайту';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Помилка сервера $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Помилка вивантаження: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Вивантаження wardrive не вдалося: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Вивантаження завершено';

  @override
  String get map_wardriveUploadResults => 'Результати вивантаження';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return 'Вивантажено семплів: $count';
  }

  @override
  String get map_wardriveSelectUploadSites =>
      'Виберіть сайти для вивантаження:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Сайти вивантаження не налаштовано';

  @override
  String get map_wardriveAddSite => 'Додати сайт';

  @override
  String get map_wardriveUploadSitesUpdated => 'Сайти вивантаження оновлено.';

  @override
  String get map_wardriveAddUploadSite => 'Додати сайт вивантаження';

  @override
  String get map_wardriveEditUploadSite => 'Редагувати сайт вивантаження';

  @override
  String get map_wardriveNameLabel => 'Назва';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Розмір пакета вивантаження';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Використовуйте значення від $min до $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess => 'Вважати таймаут успіхом';

  @override
  String get map_wardriveNameRequired => 'Назва обов’язкова';

  @override
  String get map_wardriveNameExists => 'Назва вже існує';

  @override
  String get map_wardriveValidUrlRequired => 'Потрібен коректний URL';

  @override
  String get map_wardriveDeleteSite => 'Видалити сайт';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return 'Видалити «$name»?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Немає wardrive-семплів для експорту.';

  @override
  String get map_wardriveExportShareText => 'wardrive-семпли meshcore-open';

  @override
  String get map_wardriveSamplesExported =>
      'Wardrive-семпли експортовано у JSON-файл.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Експорт wardrive не вдався: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Імпорт wardrive-семплів';

  @override
  String get map_wardriveImportHint =>
      'Вставте експортований wardrive JSON сюди';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Нових wardrive-семплів не імпортовано.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Імпортовано wardrive-семплів: $count.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Імпорт wardrive не вдався: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear =>
      'Немає wardrive-семплів для очищення.';

  @override
  String get map_wardriveClearSamplesTitle => 'Очистити wardrive-семпли?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Це видалить $count збережених семплів з цього пристрою.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive-семпли очищено.';

  @override
  String get map_wardriveRepNoLocation =>
      'Місцезнаходження ретранслятора не надано';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Зачекайте $seconds секунд перед повтором';
  }

  @override
  String get map_wardriveFollowMe => 'Слідувати за мною';

  @override
  String get map_wardriveDeleteBlock => 'Видалити блок';

  @override
  String get map_wardriveInBackground => 'Працювати у фоні';

  @override
  String get map_wardriveContinuousGPS => 'Безперервний GPS-location';

  @override
  String get map_wardriveShowRepeaterCoverage => 'Показати блоки покриття';

  @override
  String get map_wardriveHideRepeaterCoverage => 'Приховати блоки покриття';

  @override
  String get mapCache_title => 'Офлайн-кеш карти';

  @override
  String get mapCache_selectAreaFirst =>
      'Спершу виберіть область для кешування';

  @override
  String get mapCache_noTilesToDownload =>
      'Немає плиток для завантаження в цій області.';

  @override
  String get mapCache_downloadTilesTitle => 'Завантажити плитки';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Завантажити $count плиток для використання офлайн?';
  }

  @override
  String get mapCache_downloadAction => 'Завантажити';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Закешовано $count плиток';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Плитки в кеші ($downloaded) ($failed помилок)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Очистити офлайн-кеш';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Видалити всі закешовані плитки карти?';

  @override
  String get mapCache_offlineCacheCleared => 'Офлайн-кеш очищено.';

  @override
  String get mapCache_noAreaSelected => 'Область не вибрано';

  @override
  String get mapCache_cacheArea => 'Область кешування';

  @override
  String get mapCache_useCurrentView => 'Використати поточний вигляд';

  @override
  String get mapCache_zoomRange => 'Діапазон масштабування';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Оцінка плиток: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Завантажено $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Завантажити плитки';

  @override
  String get mapCache_clearCacheButton => 'Очистити кеш';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Невдалі завантаження: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Закешовані плитки';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Зведення про закешовані плитки';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Масове офлайн-завантаження вимкнено для $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Масове офлайн-завантаження для $source вимкнено в цій конфігурації застосунку.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Джерело: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Закешовано плиток для джерела: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Закешовано у вибраній області/масштабі: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Приблизний розмір кешу: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'Пн $north, Пд $south, Сх $east, Зх $west';
  }

  @override
  String get time_justNow => 'Щойно';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes хв. тому';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours год. тому';
  }

  @override
  String time_daysAgo(int days) {
    return '$days дн. тому';
  }

  @override
  String get time_hour => 'година';

  @override
  String get time_hours => 'годин';

  @override
  String get time_day => 'день';

  @override
  String get time_days => 'днів';

  @override
  String get time_week => 'тиждень';

  @override
  String get time_weeks => 'тижнів';

  @override
  String get time_month => 'місяць';

  @override
  String get time_months => 'місяців';

  @override
  String get time_minutes => 'хвилин';

  @override
  String get time_allTime => 'Весь час';

  @override
  String get dialog_disconnect => 'Відключити';

  @override
  String get dialog_disconnectConfirm =>
      'Ви впевнені, що хочете відключитись від цього пристрою?';

  @override
  String get login_repeaterLogin => 'Вхід у ретранслятор';

  @override
  String get login_roomLogin => 'Вхід у кімнату';

  @override
  String get login_password => 'Пароль';

  @override
  String get login_enterPassword => 'Введіть пароль';

  @override
  String get login_showPassword => 'Показати пароль';

  @override
  String get login_hidePassword => 'Приховати пароль';

  @override
  String get login_savePassword => 'Зберегти пароль';

  @override
  String get login_savePasswordSubtitle =>
      'Пароль буде надійно збережено на цьому пристрої.';

  @override
  String get login_repeaterDescription =>
      'Пароль адміністратора відкриває налаштування та CLI. Гостьовий пароль (або порожнє поле) дозволяє лише переглядати стан.';

  @override
  String get login_roomDescription =>
      'Введіть пароль кімнати для гостьового або адміністративного доступу.';

  @override
  String get login_advanced => 'Просунутий';

  @override
  String get login_routing => 'Маршрутизація';

  @override
  String get login_routingMode => 'Режим маршрутизації';

  @override
  String get login_autoUseSavedPath => 'Авто (збережений шлях)';

  @override
  String get login_forceFloodMode => 'Примусовий режим Flood';

  @override
  String get login_managePaths => 'Керувати шляхами';

  @override
  String get login_login => 'Вхід';

  @override
  String login_attempt(int current, int max) {
    return 'Спроба $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Вхід не вдався: $error';
  }

  @override
  String get login_failedMessage =>
      'Вхід не вдався. Або пароль неправильний, або ретранслятор недосяжний.';

  @override
  String get common_reload => 'Перезавантажити';

  @override
  String get common_clearSearch => 'Очистити пошук';

  @override
  String get path_currentPathLabel => 'Поточний шлях';

  @override
  String get path_noRepeatersFound =>
      'Ретрансляторів або серверів кімнат не знайдено.';

  @override
  String get repeater_management => 'Керування ретранслятором';

  @override
  String get room_management => 'Адміністрування сервера кімнати';

  @override
  String get repeater_guest => 'Інформація про ретранслятор';

  @override
  String get room_guest => 'Інформація про сервер кімнати';

  @override
  String get repeater_managementTools => 'Інструменти керування';

  @override
  String get repeater_guestTools => 'Гостьові інструменти';

  @override
  String get repeater_roleAdmin => 'Адміністратор';

  @override
  String get repeater_roleGuest => 'Гість';

  @override
  String get repeater_status => 'Статус';

  @override
  String get repeater_statusSubtitle =>
      'Показати статус, статистику та сусідів ретранслятора';

  @override
  String get repeater_telemetry => 'Телеметрія';

  @override
  String get repeater_telemetrySubtitle =>
      'Показати телеметрію сенсорів та статистику системи';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Надіслати команди ретранслятору';

  @override
  String get repeater_neighbors => 'Сусіди';

  @override
  String get repeater_neighborsSubtitle =>
      'Показати сусідів, доступних без ретрансляції.';

  @override
  String get repeater_settings => 'Налаштування';

  @override
  String get repeater_settingsSubtitle => 'Налаштувати параметри ретранслятора';

  @override
  String get repeater_clockSyncAfterLogin => 'Синхронізація годин після входу';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Автоматично надсилати \"clock sync\" після успішного входу.';

  @override
  String get repeater_statusTitle => 'Статус ретранслятора';

  @override
  String get repeater_routingMode => 'Режим маршрутизації';

  @override
  String get repeater_refresh => 'Оновити';

  @override
  String get repeater_statusRequestTimeout =>
      'Час очікування запиту статусу вичерпано.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Помилка завантаження статусу: $error';
  }

  @override
  String get repeater_systemInformation => 'Системна інформація';

  @override
  String get repeater_battery => 'Батарея';

  @override
  String get repeater_clockAtLogin => 'Годинник (при вході)';

  @override
  String get repeater_uptime => 'Час роботи';

  @override
  String get repeater_queueLength => 'Довжина черги';

  @override
  String get repeater_debugFlags => 'Прапорці налагодження';

  @override
  String get repeater_radioStatistics => 'Статистика радіо';

  @override
  String get repeater_lastRssi => 'Останній RSSI';

  @override
  String get repeater_lastSnr => 'Останній SNR';

  @override
  String get repeater_noiseFloor => 'Рівень шуму';

  @override
  String get repeater_txAirtime => 'Ефірний час TX';

  @override
  String get repeater_rxAirtime => 'Ефірний час RX';

  @override
  String get repeater_chanUtil => 'Використання каналу';

  @override
  String get repeater_packetStatistics => 'Статистика пакетів';

  @override
  String get repeater_sent => 'Надіслано';

  @override
  String get repeater_received => 'Отримано';

  @override
  String get repeater_duplicates => 'Дублікати';

  @override
  String get repeater_packetErrors => 'Помилки пакетів';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days дн. $hours год $minutes хв $seconds с';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Всього: $total, Flood: $flood, Прямі: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Всього: $total, Flood: $flood, Прямі: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Прямі: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Всього: $total';
  }

  @override
  String get repeater_settingsTitle => 'Налаштування ретранслятора';

  @override
  String get repeater_basicSettings => 'Основні налаштування';

  @override
  String get repeater_repeaterName => 'Ім\'я ретранслятора';

  @override
  String get repeater_repeaterNameHelper =>
      'Відображуване ім\'я цього ретранслятора';

  @override
  String get repeater_adminPassword => 'Пароль адміністратора';

  @override
  String get repeater_adminPasswordHelper => 'Пароль повного доступу';

  @override
  String get repeater_guestPassword => 'Гостьовий пароль';

  @override
  String get repeater_guestPasswordHelper =>
      'Пароль для доступу лише для читання';

  @override
  String get repeater_radioSettings => 'Налаштування радіо';

  @override
  String get repeater_frequencyMhz => 'Частота (МГц)';

  @override
  String get repeater_frequencyHelper => '300-2500 МГц';

  @override
  String get repeater_txPower => 'Потужність TX';

  @override
  String get repeater_txPowerHelper => '1-30 дБм';

  @override
  String get repeater_bandwidth => 'Смуга пропускання';

  @override
  String get repeater_spreadingFactor => 'Коефіцієнт розширення';

  @override
  String get repeater_codingRate => 'Швидкість кодування';

  @override
  String get repeater_locationSettings => 'Налаштування геопозиції';

  @override
  String get repeater_latitude => 'Широта';

  @override
  String get repeater_latitudeHelper =>
      'Десяткові градуси (наприклад, 37.7749)';

  @override
  String get repeater_longitude => 'Довгота';

  @override
  String get repeater_longitudeHelper =>
      'Десяткові градуси (наприклад, -122.4194)';

  @override
  String get repeater_features => 'Функції';

  @override
  String get repeater_packetForwarding => 'Пересилання пакетів';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Дозволити ретранслятору пересилати пакети';

  @override
  String get repeater_guestAccess => 'Гостьовий доступ';

  @override
  String get repeater_guestAccessSubtitle =>
      'Дозволити гостьовий доступ лише для читання';

  @override
  String get repeater_privacyMode => 'Режим приватності';

  @override
  String get repeater_privacyModeSubtitle =>
      'Приховати ім\'я/геопозицію в оголошеннях';

  @override
  String get repeater_advertisementSettings => 'Налаштування оголошень';

  @override
  String get repeater_localAdvertInterval =>
      'Інтервал локальних оголошень (без ретрансляції)';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes хвилин';
  }

  @override
  String get repeater_floodAdvertInterval => 'Інтервал Flood-оголошень';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours годин';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Інтервал зашифрованих оголошень';

  @override
  String get repeater_dangerZone => 'Небезпечна зона';

  @override
  String get repeater_rebootRepeater => 'Перезавантажити ретранслятор';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Перезапустити пристрій ретранслятора';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Ви впевнені, що хочете перезавантажити цей ретранслятор?';

  @override
  String get repeater_regenerateIdentityKey =>
      'Перегенерувати ключ ідентифікації';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Згенерувати нову пару ключів (публічний/приватний)';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Це створить нову ідентифікацію для ретранслятора. Продовжити?';

  @override
  String get repeater_eraseFileSystem => 'Очистити файлову систему';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Відформатувати файлову систему ретранслятора';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'УВАГА: Це видалить всі дані з ретранслятора. Це не можна скасувати!';

  @override
  String get repeater_eraseSerialOnly =>
      'Очищення доступне лише через послідовну консоль.';

  @override
  String repeater_commandSent(String command) {
    return 'Команда надіслана: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Помилка надсилання команди: $error';
  }

  @override
  String get repeater_confirm => 'Підтвердити';

  @override
  String get repeater_settingsSaved => 'Налаштування успішно збережено.';

  @override
  String get repeater_rxGain => 'Підвищене підсилення RX';

  @override
  String get repeater_rxGainHelper =>
      'Вища чутливість, більший струм споживання (тільки для SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Оновити підвищене підсилення RX';

  @override
  String get repeater_multiAcks => 'Багато підтверджень';

  @override
  String get repeater_multiAcksSubtitle =>
      'Підтверджувати повідомлення кількома шляхами для кращої доставки.';

  @override
  String get repeater_refreshMultiAcks => 'Оновити кілька підтверджень';

  @override
  String get repeater_networkHealth => 'Стан мережі';

  @override
  String get repeater_loopDetect => 'Виявлення циклів';

  @override
  String get repeater_loopDetectHelper =>
      'Відкидати Flood-пакети, схожі на петлі маршрутизації';

  @override
  String get repeater_loopDetectOff => 'Вимкнено';

  @override
  String get repeater_loopDetectMinimal => 'Мінімальний';

  @override
  String get repeater_loopDetectModerate => 'Помірний';

  @override
  String get repeater_loopDetectStrict => 'Суворий';

  @override
  String get repeater_dutyCycle => 'Цикл роботи';

  @override
  String get repeater_dutyCycleHelper =>
      'Максимальний відсоток часу, який може бути виділено для трансляції.';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Інформація про оператора';

  @override
  String get repeater_ownerInfoHelper =>
      'Публічні метадані для цього ретранслятора';

  @override
  String get repeater_refreshOwnerInfo => 'Оновити інформацію про оператора';

  @override
  String get repeater_floodMax => 'Максимум переходів flood';

  @override
  String get repeater_floodMaxHelper =>
      'Максимальна кількість переходів, яку може пройти Flood-пакет (0-64)';

  @override
  String get repeater_advancedSettings => 'Просунутий';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Регулювальні ручки для досвідчених операторів';

  @override
  String get repeater_pathHashMode => 'Режим хешування шляху';

  @override
  String get repeater_pathHashModeHelper =>
      'Розмір ідентифікатора цього ретранслятора в маршрутах анонсів, які він надсилає: 1 байт (256 ідентифікаторів, до 64 переходів), 2 байти (65 тисяч ідентифікаторів, до 32 переходів), 3 байти (16 мільйонів ідентифікаторів, до 21 переходу). Не впливає на пересилання: ретранслятори з v1.14 і новішими пересилають усі розміри, але старіші прошивки відкидають пакети з 2- або 3-байтовими ідентифікаторами.';

  @override
  String get repeater_keySettings => 'Зміна ключів вузла';

  @override
  String get repeater_keySettingsSubtitle =>
      'Змінити пару публічного та приватного ключів';

  @override
  String get repeater_prvKey => 'Приватний ключ';

  @override
  String get repeater_prvKeyHelper =>
      'Новий приватний ключ — hex-рядок зі 128 символів.';

  @override
  String get repeater_generatePrvKey => 'Згенерувати випадкову пару ключів';

  @override
  String get repeater_stopGeneratingPrvKey => 'Перервати пошук пари ключів';

  @override
  String get repeater_pubKey => 'Публічний ключ';

  @override
  String get repeater_pubKeyHelper =>
      'Це публічний ключ, що відповідає згенерованому приватному. Задати його напряму не можна.';

  @override
  String get repeater_pubKeyPrefix => 'Бажаний префікс';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Пошук публічного ключа, що починається з цих hex-символів. Очікувана кількість спроб: $tries.';
  }

  @override
  String get repeater_txDelay => 'Затримка TX для Flood';

  @override
  String get repeater_txDelayHelper =>
      'Інтервал повторної передачі для flood-трафіку як множник часу передачі пакета в ефірі (0-2, за замовчуванням 0,5). Чим вище значення, тим менше колізій, але повільніша доставка.';

  @override
  String get repeater_directTxDelay => 'Затримка TX для прямих пакетів';

  @override
  String get repeater_directTxDelayHelper =>
      'Інтервал повторної передачі для прямого (не flood) трафіку як множник часу передачі пакета в ефірі (0-2, за замовчуванням 0,3).';

  @override
  String get repeater_intThresh => 'Порогове значення перешкод';

  @override
  String get repeater_intThreshHelper =>
      'Порогове значення, яке передається калібруванню рівня шуму радіо, щоб воно відкидало перешкоди вище цього рівня. 0 – вимкнено; підвищуйте лише тоді, коли бачите помилки RX у шумному діапазоні.';

  @override
  String get repeater_agcResetInterval => 'Інтервал скидання AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Як часто скидати автоматичне регулювання підсилення радіо, щоб вийти із завислого стану підсилення. Секунди, округлені вниз до кратного 4. 0 вимикає періодичне скидання.';

  @override
  String get repeater_actionsTitle => 'Дії';

  @override
  String get repeater_sendAdvert => 'Надіслати flood-оголошення';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Передати flood-оголошення через мережу';

  @override
  String get repeater_sendAdvertZeroHop => 'Надіслати Zero Hop оголошення';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Передати оголошення на один перехід (без ретрансляторів)';

  @override
  String get repeater_clockSync => 'Синхронізувати годинник зараз';

  @override
  String get repeater_clockSyncSubtitle =>
      'Передайте час вашого телефону на ретранслятор.';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action виконано успішно';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action не вдалося: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Налаштування збережено — перезавантажте ретранслятор для застосування.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Деякі налаштування не вдалося застосувати: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Помилка збереження налаштувань: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Оновити основні налаштування';

  @override
  String get repeater_refreshRadioSettings => 'Оновити налаштування радіо';

  @override
  String get repeater_refreshTxPower => 'Оновити потужність TX';

  @override
  String get repeater_refreshPacketForwarding => 'Оновити пересилання пакетів';

  @override
  String get repeater_refreshGuestAccess => 'Оновити гостьовий доступ';

  @override
  String get repeater_refreshPrivacyMode => 'Оновити режим приватності';

  @override
  String get repeater_refreshAll => 'Оновити все';

  @override
  String get repeater_settingsNotLoaded =>
      'Налаштування ще не завантажено з цього ретранслятора.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Деякі налаштування не вдалося завантажити. Скористайтеся кнопками оновлення, щоб повторити спробу.';

  @override
  String repeater_refreshed(String label) {
    return '$label оновлено';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Помилка оновлення $label';
  }

  @override
  String get repeater_cliTitle => 'CLI ретранслятора';

  @override
  String get repeater_debugNextCommand => 'Налагодити наступну команду';

  @override
  String get repeater_commandHelp => 'Довідка';

  @override
  String get repeater_clearHistory => 'Очистити історію';

  @override
  String get repeater_noCommandsSent => 'Команди ще не надсилалися.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Введіть команду нижче або використовуйте швидкі команди';

  @override
  String get repeater_enterCommandHint => 'Введіть команду...';

  @override
  String get repeater_previousCommand => 'Попередня команда';

  @override
  String get repeater_nextCommand => 'Наступна команда';

  @override
  String get repeater_enterCommandFirst => 'Спершу введіть команду';

  @override
  String get repeater_cliCommandFrameTitle => 'Фрейм команди CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Помилка: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Отримати ім\'я';

  @override
  String get repeater_cliQuickGetRadio => 'Отримати Радіо';

  @override
  String get repeater_cliQuickGetTx => 'Отримати TX';

  @override
  String get repeater_cliQuickNeighbors => 'Сусіди';

  @override
  String get repeater_cliQuickVersion => 'Версія';

  @override
  String get repeater_cliQuickAdvertise => 'Оголосити';

  @override
  String get repeater_cliQuickClock => 'Годинник';

  @override
  String get repeater_cliQuickClockSync => 'Синхронізація годинника';

  @override
  String get repeater_cliQuickDiscovery => 'Виявити сусідів';

  @override
  String get repeater_cliHelpAdvert => 'Надсилає пакет оголошення';

  @override
  String get repeater_cliHelpReboot =>
      'Перезавантажує пристрій. (Зверніть увагу, ви можете отримати «Тайм-аут», що є нормальним)';

  @override
  String get repeater_cliHelpClock =>
      'Відображає поточний час за годинником пристрою.';

  @override
  String get repeater_cliHelpPassword =>
      'Встановлює новий пароль адміністратора для пристрою.';

  @override
  String get repeater_cliHelpVersion =>
      'Відображає версію пристрою та дату збірки прошивки.';

  @override
  String get repeater_cliHelpClearStats =>
      'Скидає різні лічильники статистики до нуля.';

  @override
  String get repeater_cliHelpSetAf => 'Встановлює коефіцієнт ефірного часу.';

  @override
  String get repeater_cliHelpSetTx =>
      'Встановлює потужність передачі LoRa в дБм (для застосування потрібне перезавантаження).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Вмикає або вимикає роль ретранслятора для цього вузла.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Сервер кімнати) Якщо «on», порожній пароль дозволить вхід, але не дозволить публікувати в кімнаті. (тільки читання)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Встановлює максимальну кількість переходів для вхідних пакетів Flood (якщо >= max, пакет не пересилається).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Встановлює поріг інтерференції (в дБ). Значення за замовчуванням — 14. Встановлення на 0 вимикає виявлення інтерференції каналу.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Встановлює інтервал скидання автоматичного контролера посилення (AGC). Встановіть 0 для вимкнення.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Вмикає або вимикає функціональність подвійних ACK.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Встановлює інтервал таймера у хвилинах для надсилання локального пакету оголошення (без ретрансляції). Встановіть 0 для вимкнення.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Встановлює інтервал таймера в годинах для надсилання Flood-оголошень. Встановіть 0 для вимкнення.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Встановлює/оновлює гостьовий пароль. (для ретрансляторів гостьові підключення можуть надсилати запит «Get Stats»)';

  @override
  String get repeater_cliHelpSetName => 'Встановлює ім\'я для оголошення.';

  @override
  String get repeater_cliHelpSetLat =>
      'Встановлює широту для карти оголошень. (десяткові градуси)';

  @override
  String get repeater_cliHelpSetLon =>
      'Встановлює довготу для карти оголошень. (десяткові градуси)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Повністю встановлює нові параметри радіо та зберігає їх у налаштуваннях. Потребує команди «reboot» для застосування.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Встановлює (експериментальну) базу (для ефекту має бути > 1) для застосування невеликої затримки до отриманих пакетів залежно від сили сигналу/оцінки. Встановіть 0 для вимкнення.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Встановлює множник, на який множиться час пакета в ефірі в режимі «через всю мережу» (flood), разом із системою випадкових слотів, щоб затримати його пересилання (для зменшення ймовірності колізій).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Те саме, що й txdelay, але для застосування випадкової затримки при пересиланні пакетів у прямому режимі.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Увімкнути/Вимкнути міст.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Встановити затримку перед пересиланням пакетів.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Виберіть, чи буде міст ретранслювати отримані пакети або передані пакети.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Встановити швидкість послідовного зв\'язку для мостів Rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Встановити секрет мосту для мостів espnow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Встановлює власний множник для коригування повідомлюваної напруги батареї (підтримується лише на деяких платах).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Встановлює тимчасові параметри радіо на задану кількість хвилин, потім повертається до початкових налаштувань. (не зберігає в налаштуваннях).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Змінює ACL (список контролю доступу). Видаляє відповідний запис (за префіксом публічного ключа), якщо «permissions» дорівнює нулю. Додає новий запис, якщо hex публічного ключа повний і його немає в ACL. Оновлює запис на основі префікса публічного ключа. Біти дозволів залежать від ролі прошивки, але нижні 2 біти: 0 (Гість), 1 (Тільки читання), 2 (Читання/Запис), 3 (Адміністратор).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Отримує тип мосту: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Починає запис пакетів у файлову систему.';

  @override
  String get repeater_cliHelpLogStop =>
      'Зупиняє запис пакетів у файлову систему.';

  @override
  String get repeater_cliHelpLogErase =>
      'Видаляє журнали пакетів з файлової системи.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Показує список інших вузлів-ретрансляторів, почутих через оголошення без ретрансляції. Кожен рядок — id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Видаляє перший відповідний запис (за префіксом публічного ключа (hex)) зі списку сусідів.';

  @override
  String get repeater_cliHelpRegion =>
      '(лише послідовний порт) Показує всі визначені регіони та поточні дозволи flood.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'ПРИМІТКА: це спеціальний виклик кількох команд. Кожна наступна команда — це назва регіону (з відступом пробілами для позначення ієрархії батьків, мінімум один пробіл). Завершується надсиланням порожнього рядка/команди.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Шукає регіон із заданим префіксом назви (або «*» для глобальної області). Відповідає: «-> ім\'я-регіону (ім\'я-батька) \'F\'»';

  @override
  String get repeater_cliHelpRegionPut =>
      'Додає або оновлює визначення регіону з заданою назвою.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Видаляє визначення регіону з заданою назвою. (має точно збігатися й не мати дочірніх регіонів)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Встановлює дозвіл «F»lood для заданого регіону. (\'*\' для глобальної/успадкованої області)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Видаляє дозвіл «Flood» для заданого регіону. (ПРИМІТКА: на даному етапі не рекомендується використовувати для глобальної/успадкованої області!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Відповідає поточним «домашнім» регіоном. (Примітка: поки ніде не застосовується, зарезервовано для майбутнього використання)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Встановлює «домашній» регіон.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Зберігає список/карту регіонів у сховищі.';

  @override
  String get repeater_cliHelpGps =>
      'Показує статус GPS. Коли GPS вимкнено, відповідає лише «off», якщо увімкнено — відповідає «on», статус, fix, кількість супутників.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Увімкнути/вимкнути GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Синхронізує час вузла з годинником GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Встановлює позицію вузла за координатами GPS і зберігає в налаштуваннях.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Надає конфігурацію оголошення геопозиції вузла:\n- none : не включати геопозицію в оголошення\n- share : ділитись геопозицією GPS (з SensorManager)\n- prefs : оголошувати геопозицію, збережену в налаштуваннях';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Встановлює конфігурацію оголошення геопозиції.';

  @override
  String get repeater_commandsListTitle => 'Список команд';

  @override
  String get repeater_commandsListNote =>
      'ПРИМІТКА: для різних команд «set ...» також існує команда «get ...».';

  @override
  String get repeater_general => 'Загальні';

  @override
  String get repeater_settingsCategory => 'Налаштування';

  @override
  String get repeater_bridge => 'Міст';

  @override
  String get repeater_logging => 'Журналювання';

  @override
  String get repeater_neighborsRepeaterOnly => 'Сусіди (Тільки ретранслятор)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Керування регіонами (Тільки ретранслятор)';

  @override
  String get repeater_regionNote =>
      'Команди регіонів були введені для керування визначеннями та дозволами регіонів.';

  @override
  String get repeater_gpsManagement => 'Керування GPS';

  @override
  String get repeater_gpsNote =>
      'Команда gps була введена для керування питаннями, пов\'язаними з локацією.';

  @override
  String get repeater_getCategory => 'Отримати значення';

  @override
  String get repeater_powerMgmt => 'Управління енергоспоживанням';

  @override
  String get repeater_sensors => 'Датчики';

  @override
  String get repeater_cliHelpPowerOff =>
      'Вимикає живлення пристрою. (очікується відсутність відповіді)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Скидає годинник до відомої епохи та перезавантажує пристрій.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Надсилає Zero Hop оголошення (лише безпосереднім сусідам).';

  @override
  String get repeater_cliHelpStartOta =>
      'Запускає оновлення прошивки безпосередньо через повітря на сумісних платах.';

  @override
  String get repeater_cliHelpTime =>
      'Встановлює час пристрою відповідно до заданих секунд від початку епохи Unix. Годинник не можна перевести назад.';

  @override
  String get repeater_cliHelpBoard =>
      'Показує виробника/ідентифікатор обладнання.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Відправляє запит на виявлення сусідніх вузлів. (Тільки для ретрансляторів)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Показує, чи увімкнено режим енергозбереження, чи ні.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Увімкне або вимкне режим енергозбереження (якщо підтримується).';

  @override
  String get repeater_cliHelpErase =>
      '(Лише через послідовний порт) Форматує файлову систему пристрою. Видаляє всі налаштування та контакти.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Встановлює максимальний допустимий цикл передавання як відсоток (від 1 до 100). Автоматично коригує коефіцієнт використання часу.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Замінює приватний ключ ідентифікації пристрою. Необхідне перезавантаження для застосування. Генерує новий публічний ключ.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Тільки для SX126x) Увімкнення посиленого рівня RX для покращення чутливості при високому споживанні струму.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Вказує рядок з контактною інформацією власника, який вказано в оголошеннях. Використовуйте \'|\' для переходу на новий рядок.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Встановлює режим хешування шляху: скільки байтів хешу кожного переходу потрапляє у шлях flood-пакетів, які надсилає цей вузол. 0 = 1 байт, 1 = 2 байти, 2 = 3 байти.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Встановлює чутливість виявлення циклів маршрутизації: off, minimal, moderate або strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Лише через послідовний порт) Швидко встановлює лише частоту. Потрібно перезавантажити. Рекомендується використовувати \"set radio\", щоб задати всі параметри радіо.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Тільки для мосту ESPNow) Встановлює канал Wi-Fi (від 1 до 14), який використовується мостом.';

  @override
  String get repeater_cliHelpGetName => 'Показує налаштовану назву вузла.';

  @override
  String get repeater_cliHelpGetRole =>
      'Показує роль прошивки (ретранслятор, сервер кімнати тощо).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Відображає публічний ключ пристрою.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Лише через послідовний порт) Показує приватний ключ пристрою. Розглядайте його як секретну інформацію.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Показує, чи увімкнено пересилання пакетів (роль ретранслятора).';

  @override
  String get repeater_cliHelpGetTx =>
      'Показує поточну потужність передавача в децибелах (dBm).';

  @override
  String get repeater_cliHelpGetFreq =>
      'Показує налаштовану радіочастоту в мегагерцах (MHz).';

  @override
  String get repeater_cliHelpGetRadio =>
      'Показує повні параметри радіосигналу: частоту, смугу пропускання, коефіцієнт розширення, швидкість кодування.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Тільки для SX126x) Показує стан посилення сигналу RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Показує поточний коефіцієнт часу трансляції.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Показує поточний допустимий цикл роботи як відсоток.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Показує поріг перешкод каналу в децибелах.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Показує інтервал скидання AGC у секундах.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Показує, чи увімкнено режим подвійного підтвердження (1) або вимкнено (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Показує, чи дозволено лише читання для гостей.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Показує інтервал локальних оголошень у хвилинах.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Показує інтервал flood-оголошень у годинах.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Відображає налаштований пароль для гостей.';

  @override
  String get repeater_cliHelpGetLat => 'Відображає задану широту.';

  @override
  String get repeater_cliHelpGetLon => 'Відображає задану довготу.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Відображає базове значення rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Показує коефіцієнт txdelay у режимі flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Показує коефіцієнт txdelay у прямому режимі.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Показує максимальну кількість переходів для flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Відображає рядок з контактною інформацією власника.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Відображає режим хешування шляху (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Демонструє чутливість до виявлення циклів.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Лише через послідовний порт) Перераховує записи контролю доступу на ретрансляторі.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Показує, чи увімкнено цей міст.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Показує затримку мосту в мілісекундах.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Показує, чи маршрутизує міст пакети RX або TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Тільки для мосту RS232) Показує швидкість передачі даних на мосту.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Тільки для мосту ESPNow) Показує канал WiFi мосту.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Тільки для мосту ESPNow) Показує секрет, який використовується для зв\'язку.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Тільки для NRF52) Показує версію завантажувача.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Відображає коефіцієнт множення аналого-цифрового перетворювача (масштабування напруги від батареї).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Показує, чи підтримує плата керування живленням.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Показує поточне джерело живлення: зовнішнє або акумуляторне.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Показує останні причини перезавантаження та вимкнення.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Показує напругу акумулятора під час запуску системи в мілівольтах (мВ).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Читає налаштування датчика, вказане за допомогою ключа.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Записує користувацьке налаштування датчика.';

  @override
  String get repeater_cliHelpSensorList =>
      'Перераховує всі налаштування користувацьких датчиків, розділені на сторінки, починаючи з опціонального індексу початку.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Показує поточну область дії регіону за замовчуванням.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Встановлює значення регіону за замовчуванням. Використовуйте \"<null>\", щоб очистити.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Показує регіони, де дозволено flood-трафік.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Показує регіони, де заборонено flood-трафік.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Лише через послідовний порт) Відображає статистику на рівні пакетів.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Лише через послідовний порт) Відображає радіостатистику.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Лише через послідовний порт) Відображає статистику ядра прошивки.';

  @override
  String get telemetry_receivedData => 'Дані телеметрії отримано';

  @override
  String get telemetry_requestTimeout => 'Час запиту телеметрії вичерпано.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Помилка завантаження телеметрії: $error';
  }

  @override
  String get telemetry_noData => 'Дані телеметрії недоступні.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Канал $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Батарея';

  @override
  String get telemetry_voltageLabel => 'Напруга';

  @override
  String get telemetry_mcuTemperatureLabel => 'Температура MCU';

  @override
  String get telemetry_temperatureLabel => 'Температура';

  @override
  String get telemetry_currentLabel => 'Струм';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / $voltsВ';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '$voltsВ';
  }

  @override
  String telemetry_currentValue(String amps) {
    return '$ampsА';
  }

  @override
  String telemetry_temperatureValue(String celsius, String fahrenheit) {
    return '$celsius°C / $fahrenheit°F';
  }

  @override
  String get telemetry_digitalInputLabel => 'Цифровий вхід';

  @override
  String get telemetry_digitalOutputLabel => 'Цифровий вихід';

  @override
  String get telemetry_analogInputLabel => 'Аналоговий вхід';

  @override
  String get telemetry_analogOutputLabel => 'Аналоговий вихід';

  @override
  String get telemetry_genericLabel => 'Загальний датчик';

  @override
  String get telemetry_luminosityLabel => 'Освітленість';

  @override
  String get telemetry_presenceLabel => 'Присутність';

  @override
  String get telemetry_humidityLabel => 'Вологість';

  @override
  String get telemetry_accelerometerLabel => 'Акселерометр';

  @override
  String get telemetry_pressureLabel => 'Тиск';

  @override
  String get telemetry_altitudeLabel => 'Висота';

  @override
  String get telemetry_frequencyLabel => 'Частота';

  @override
  String get telemetry_percentageLabel => 'Відсоток';

  @override
  String get telemetry_concentrationLabel => 'Концентрація';

  @override
  String get telemetry_powerLabel => 'Потужність';

  @override
  String get telemetry_calculatedPowerLabel =>
      'Розрахункова потужність (U × I)';

  @override
  String get telemetry_distanceLabel => 'Відстань';

  @override
  String get telemetry_energyLabel => 'Енергія';

  @override
  String get telemetry_directionLabel => 'Напрямок';

  @override
  String get telemetry_timeLabel => 'Час';

  @override
  String get telemetry_gyrometerLabel => 'Гірометр';

  @override
  String get telemetry_colourLabel => 'Колір';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Перемикач';

  @override
  String get telemetry_polylineLabel => 'Полілінія';

  @override
  String telemetry_altitudeValue(String meters) {
    return '$meters м';
  }

  @override
  String telemetry_frequencyValue(String hertz) {
    return '$hertz Гц';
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
    return '$hpa гПа';
  }

  @override
  String telemetry_luminosityValue(String lux) {
    return '$lux лк';
  }

  @override
  String telemetry_powerValue(String watts) {
    return '$watts Вт';
  }

  @override
  String telemetry_distanceValue(String meters) {
    return '$meters м';
  }

  @override
  String telemetry_energyValue(String kilowattHours) {
    return '$kilowattHours кВт⋅год';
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
  String get telemetry_autoFetchQuantity => 'Кількість запитів';

  @override
  String get telemetry_error => 'Не вдалося отримати дані';

  @override
  String get neighbors_receivedData => 'Дані сусідів отримано';

  @override
  String get neighbors_requestTimedOut => 'Час запиту сусідів вичерпано.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Помилка завантаження сусідів: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Сусіди ретранслятора';

  @override
  String get neighbors_noData => 'Дані про сусідів недоступні.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Невідомий відкритий ключ $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Почуто: $time тому';
  }

  @override
  String get channelPath_title => 'Шлях пакету';

  @override
  String get channelPath_viewMap => 'Показати карту';

  @override
  String get channelPath_otherObservedPaths => 'Інші спостережувані шляхи';

  @override
  String get channelPath_repeaterHops => 'Переходи через ретранслятори';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Збільшений тайм-аут трасування шляху (10 с × хопи)';

  @override
  String get channelPath_noHopDetails =>
      'Для цього пакета немає даних про переходи.';

  @override
  String get channelPath_messageDetails => 'Деталі повідомлення';

  @override
  String get channelPath_senderLabel => 'Відправник';

  @override
  String get channelPath_timeLabel => 'Час отримання/створення';

  @override
  String get channelPath_repeatsLabel => 'Повторення';

  @override
  String channelPath_pathLabel(int index) {
    return 'Шлях $index';
  }

  @override
  String get channelPath_observedLabel => 'Спостережено';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Спостережуваний шлях $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Немає даних про геопозицію';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Невідомий';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Напряму';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 з $total переходів';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed з $total переходів';
  }

  @override
  String get channelPath_mapTitle => 'Карта шляху';

  @override
  String get channelPath_noRepeaterLocations =>
      'Позиції ретрансляторів недоступні для цього шляху.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Шлях $index (Основний)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Шлях';

  @override
  String get channelPath_observedPathHeader => 'Спостережуваний шлях';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Деталі переходів недоступні для цього пакету.';

  @override
  String get channelPath_unknownRepeater => 'Невідомий ретранслятор';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Очікувало передавання через радіо, с';

  @override
  String get community_title => 'Спільнота';

  @override
  String get community_create => 'Створити спільноту';

  @override
  String get community_createDesc =>
      'Створити нову спільноту та поділитись через QR-код.';

  @override
  String get community_join => 'Приєднатись';

  @override
  String get community_joinTitle => 'Приєднатись до спільноти';

  @override
  String community_joinConfirmation(String name) {
    return 'Ви бажаєте приєднатись до спільноти «$name»?';
  }

  @override
  String get community_scanQr => 'Сканувати QR спільноти';

  @override
  String get community_scanInstructions =>
      'Наведіть камеру на QR-код спільноти.';

  @override
  String get community_showQr => 'Показати QR-код';

  @override
  String get community_publicChannel => 'Публічний канал спільноти';

  @override
  String get community_hashtagChannel => 'Хештег спільноти';

  @override
  String get community_name => 'Назва спільноти';

  @override
  String get community_enterName => 'Введіть назву спільноти';

  @override
  String community_created(String name) {
    return 'Спільноту «$name» створено';
  }

  @override
  String community_joined(String name) {
    return 'Приєднався до спільноти «$name»';
  }

  @override
  String get community_qrTitle => 'Поділитись спільнотою';

  @override
  String community_qrInstructions(String name) {
    return 'Відскануйте цей QR-код, щоб приєднатись до $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Хештег-канали спільноти доступні лише членам спільноти';

  @override
  String get community_invalidQrCode => 'Недійсний QR-код спільноти';

  @override
  String get community_alreadyMember => 'Вже учасник';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Ви вже є учасником «$name».';
  }

  @override
  String get community_addPublicChannel => 'Додати публічний канал спільноти';

  @override
  String get community_addPublicChannelHint =>
      'Автоматично додати публічний канал для цієї спільноти';

  @override
  String get community_noCommunities =>
      'Поки не приєднано до жодної спільноти.';

  @override
  String get community_scanOrCreate =>
      'Відскануйте QR-код або створіть спільноту, щоб почати';

  @override
  String get community_manageCommunities => 'Керувати спільнотами';

  @override
  String get community_delete => 'Покинути спільноту';

  @override
  String community_deleteConfirm(String name) {
    return 'Покинути «$name»?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'каналів',
      many: 'каналів',
      few: 'канали',
      one: 'канал',
    );
    return 'Це також видалить $count $_temp0 та їх повідомлення.';
  }

  @override
  String community_deleted(String name) {
    return 'Спільноту «$name» покинуто';
  }

  @override
  String get community_regenerateSecret => 'Перегенерувати секретний ключ';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Перегенерувати секретний ключ для «$name»? Усі учасники матимуть відсканувати новий QR-код, щоб продовжити спілкування.';
  }

  @override
  String get community_regenerate => 'Перегенерувати';

  @override
  String community_secretRegenerated(String name) {
    return 'Секретний ключ для «$name» перегенеровано';
  }

  @override
  String get community_updateSecret => 'Оновити секретний ключ';

  @override
  String community_secretUpdated(String name) {
    return 'Секретний ключ для «$name» оновлено';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Відскануйте новий QR-код, щоб оновити секретний ключ для «$name»';
  }

  @override
  String get community_addHashtagChannel => 'Додати хештег спільноти';

  @override
  String get community_addHashtagChannelDesc =>
      'Додати хештег-канал для цієї спільноти';

  @override
  String get community_selectCommunity => 'Вибрати спільноту';

  @override
  String get community_regularHashtag => 'Звичайний хештег';

  @override
  String get community_regularHashtagDesc =>
      'Публічний хештег (будь-хто може приєднатись)';

  @override
  String get community_communityHashtag => 'Хештег спільноти';

  @override
  String get community_communityHashtagDesc =>
      'Ексклюзивно для членів спільноти';

  @override
  String community_forCommunity(String name) {
    return 'Для $name';
  }

  @override
  String get listFilter_tooltip => 'Фільтр та сортування';

  @override
  String get listFilter_sortBy => 'Сортувати за';

  @override
  String get listFilter_latestMessages => 'Останні повідомлення';

  @override
  String get listFilter_heardRecently => 'Нещодавно почуті';

  @override
  String get listFilter_az => 'А-Я';

  @override
  String get listFilter_filters => 'Фільтри';

  @override
  String get listFilter_all => 'Все';

  @override
  String get listFilter_favorites => 'Улюблені';

  @override
  String get listFilter_addToFavorites => 'Додати до улюблених';

  @override
  String get listFilter_removeFromFavorites => 'Видалити зі списку улюблених';

  @override
  String get listFilter_removeFromWardrive => 'Ігнорувати у Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Враховувати у Wardrive';

  @override
  String get listFilter_users => 'Користувачі';

  @override
  String get listFilter_repeaters => 'Ретранслятори';

  @override
  String get listFilter_roomServers => 'Сервери кімнат';

  @override
  String get listFilter_unreadOnly => 'Тільки непрочитані повідомлення';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Нова група';

  @override
  String get pathTrace_you => 'Ви';

  @override
  String get pathTrace_failed => 'Відстеження шляху не вдалось.';

  @override
  String get pathTrace_notAvailable => 'Трасування шляху недоступне.';

  @override
  String get pathTrace_refreshTooltip => 'Оновити трасування шляху';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Хоп підтверджено, відлуння не почуто напряму';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Один або декілька переходів не мають даних про геопозицію!';

  @override
  String get pathTrace_clearTooltip => 'Очистити шлях';

  @override
  String get losSelectStartEnd =>
      'Виберіть початковий і кінцевий вузли для LOS.';

  @override
  String losRunFailed(String error) {
    return 'Помилка перевірки прямої видимості: $error';
  }

  @override
  String get losClearAllPoints => 'Очистити всі точки';

  @override
  String get losRunToViewElevationProfile =>
      'Запустіть LOS, щоб переглянути профіль висоти';

  @override
  String get losMenuTitle => 'Меню LOS';

  @override
  String get losMenuSubtitle =>
      'Торкніться вузлів або утримуйте карту, щоб отримати власні точки';

  @override
  String get losShowDisplayNodes => 'Показати вузли відображення';

  @override
  String get losCustomPoints => 'Користувацькі точки';

  @override
  String losCustomPointLabel(int index) {
    return 'Власна точка $index';
  }

  @override
  String get losPointA => 'Точка А';

  @override
  String get losPointB => 'Точка Б';

  @override
  String losAntennaA(String value, String unit) {
    return 'Антена A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Антена B: $value $unit';
  }

  @override
  String get losRun => 'Запустіть LOS';

  @override
  String get losNoElevationData => 'Немає даних про висоту';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, чистий LOS, мінімальний зазор $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, заблоковано $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: перевірка...';

  @override
  String get losStatusNoData => 'LOS: немає даних';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total без перешкод, $blocked заблоковано, $unknown невідомо';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Дані про висоту недоступні для одного чи кількох зразків.';

  @override
  String get losErrorInvalidInput =>
      'Недійсні дані про точки/висоту для розрахунку LOS.';

  @override
  String get losRenameCustomPoint => 'Перейменувати власну точку';

  @override
  String get losPointName => 'Назва точки';

  @override
  String get losShowPanelTooltip => 'Показати панель LOS';

  @override
  String get losHidePanelTooltip => 'Приховати панель LOS';

  @override
  String get losElevationAttribution =>
      'Дані про висоту: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Радіогоризонт';

  @override
  String get losLegendLosBeam => 'Лінія прямої видимості';

  @override
  String get losLegendTerrain => 'Рельєф';

  @override
  String get losBlockedSpotsTitle => 'Заблоковані місця';

  @override
  String get losBlockedSpotsHint =>
      'Натисніть на заблоковане місце, щоб виділити його на карті.';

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
  String get losSelectedObstructionTitle => 'Вибраний об\'єкт перешкоди';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Заблоковано перешкодою $obstruction $heightUnit: $distanceFromA від A і $distanceFromB від B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Частота';

  @override
  String get losFrequencyInfoTooltip => 'Переглянути деталі розрахунку';

  @override
  String get losFrequencyDialogTitle => 'Розрахунок радіогоризонту';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Починаючи з k=$baselineK на $baselineFreq МГц, обчислення коригує k-фактор до $kFactor для поточного діапазону $frequencyMHz МГц, який визначає викривлену межу радіогоризонту.';
  }

  @override
  String get contacts_pathTrace => 'Трасування шляхів';

  @override
  String get contacts_ping => 'Пінгувати';

  @override
  String get contacts_repeaterPathTrace => 'Трасування шляху до ретранслятора';

  @override
  String get contacts_repeaterPing => 'Пінгувати ретранслятор';

  @override
  String get contacts_roomPathTrace => 'Трасування шляху до серверу кімнати';

  @override
  String get contacts_roomPing => 'Пінг сервера кімнати';

  @override
  String get contacts_chatTraceRoute => 'Трасування шляху';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Відстежити маршрут до $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Буфер обміну порожній';

  @override
  String get contacts_invalidAdvertFormat => 'Недійсні контактні дані';

  @override
  String get contacts_contactImported => 'Контакт було імпортовано.';

  @override
  String get contacts_contactImportFailed => 'Контакт не вдалось імпортувати';

  @override
  String get discoveredContacts_export => 'Експортувати виявлені контакти';

  @override
  String get discoveredContacts_import => 'Імпортувати виявлені контакти';

  @override
  String discoveredContacts_exported(String path) {
    return 'Виявлені контакти експортовано до $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Не вдалося експортувати виявлені контакти: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Імпортовано $count виявлених контактів.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'У файлі імпорту не знайдено контактів.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Імпортовано: $imported, пропущено вже відомих: $skipped, нечитабельних записів: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Файл не є експортом виявлених контактів.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Файл імпорту завеликий (максимум $maxMb МБ).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Не вдалося імпортувати виявлені контакти: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero Hop оголошення';

  @override
  String get contacts_floodAdvert => 'Оголошення з ретрансляцією';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Копіювати власне посилання «meshcore://»';

  @override
  String get contacts_addContactFromClipboard =>
      'Додати контакт за посиланням «meshcore://» з буфера обміну';

  @override
  String get contacts_scanQrCode => 'Сканувати QR-код';

  @override
  String get contacts_scanQrInstructions =>
      'Спрямуйте камеру на QR-код контакту MeshCore';

  @override
  String get contacts_qrFromGallery => 'Сканувати QR-код із галереї';

  @override
  String get contacts_noQrCodeFound =>
      'QR-код на вибраному зображенні не знайдено.';

  @override
  String get contacts_qrGalleryFailed => 'Не вдалося відкрити галерею.';

  @override
  String get contacts_ShareContact => 'Копіювати контакт у буфер обміну';

  @override
  String get contacts_ShareContactZeroHop =>
      'Поділитись контактом через оголошення';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Контакт надіслано через оголошення.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Не вдалось надіслати контакт.';

  @override
  String get contacts_contactAdvertCopied =>
      'Оголошення скопійовано до буфера обміну.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Копіювання оголошення в буфер обміну завершилось невдало';

  @override
  String get notification_activityTitle => 'Активність MeshCore';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'повідомлень',
      many: 'повідомлень',
      few: 'повідомлення',
      one: 'повідомлення',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'повідомлень каналу',
      many: 'повідомлень каналу',
      few: 'повідомлення каналу',
      one: 'повідомлення каналу',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'нових вузлів',
      many: 'нових вузлів',
      few: 'нові вузли',
      one: 'новий вузол',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Виявлено новий $contactType';
  }

  @override
  String get notification_receivedNewMessage => 'Отримано нове повідомлення';

  @override
  String get notification_sharedLocation => 'Надіслано геопозицію';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Надіслано геопозицію: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Реакція $emoji';
  }

  @override
  String get notification_sentGif => 'Надіслано GIF';

  @override
  String get notification_sentImage => 'Надіслано зображення';

  @override
  String get notification_actionReply => 'Відповісти';

  @override
  String get notification_actionMarkRead => 'Позначити як прочитане';

  @override
  String get notification_actionMuteChannel => 'Вимкнути сповіщення каналу';

  @override
  String get notification_replyHint => 'Повідомлення';

  @override
  String get notification_you => 'Ви';

  @override
  String get notification_replyFailedTitle => 'Відповідь не надіслано';

  @override
  String get notification_replyNotConnected =>
      'Немає з’єднання з радіо. Підключіться знову в MeshCore Open і надішліть відповідь ще раз.';

  @override
  String get notification_replyTooLong =>
      'Ваша відповідь задовга для надсилання з повідомлення. Надішліть її з MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Цей чат більше недоступний на підключеному радіо.';

  @override
  String get notification_replySendFailed =>
      'Можливо, вашу відповідь не було надіслано. Перевірте у MeshCore Open і спробуйте ще раз.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open не запущено. Відкрийте його та надішліть відповідь ще раз.';

  @override
  String get settings_gpxExportRepeaters =>
      'Експорт ретрансляторів і серверів кімнат у GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Експортує ретранслятори та сервери кімнат з геопозицією у файл GPX.';

  @override
  String get settings_gpxExportContacts => 'Експорт компаньйонів у GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Експортує компаньйони з геопозицією у файл GPX.';

  @override
  String get settings_gpxExportAll => 'Експорт усіх контактів у GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Експортує всі контакти з геопозицією у файл GPX.';

  @override
  String get settings_gpxExportSuccess => 'Успішно експортовано файл GPX.';

  @override
  String get settings_gpxExportNoContacts => 'Немає контактів для експорту.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Не підтримується на вашому пристрої/операційній системі';

  @override
  String get settings_gpxExportError => 'Сталась помилка під час експорту.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Геопозиції ретрансляторів та серверів кімнат';

  @override
  String get settings_gpxExportChat => 'Геопозиції компаньйонів';

  @override
  String get settings_gpxExportAllContacts => 'Усі місця контактів';

  @override
  String get settings_gpxExportShareText =>
      'Дані карти експортовані з meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'експорт даних карти meshcore-open у форматі GPX';

  @override
  String get snrIndicator_nearByRepeaters => 'Найближчі ретранслятори';

  @override
  String get snrIndicator_lastSeen => 'Останній раз бачили';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Ретранслятори, почуті вашим радіо безпосередньо, спочатку найновіші.';

  @override
  String get snrIndicator_unknownRepeater => 'Невідомий репітер';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Цього репітера ще немає в контактах. Його ім\'я, координати та дії з\'являться, коли нода отримає його оголошення.';

  @override
  String get contactsSettings_title => 'Налаштування контактів';

  @override
  String get contactsSettings_autoAddTitle => 'Автоматичне виявлення';

  @override
  String get contactsSettings_otherTitle =>
      'Інші налаштування, пов\'язані з контактами';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Автоматично додавати користувачів';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Дозволити пристрою-компаньйону автоматично додавати виявлених користувачів';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Автоматично додавати ретранслятори';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Дозволити пристрою-компаньйону автоматично додавати виявлені ретранслятори';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Автоматично додавати сервери кімнат';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Дозволити пристрою-компаньйону автоматично додавати виявлені сервери кімнат.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Автоматично додавати сенсори';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Дозволити пристрою-компаньйону автоматично додавати виявлені сенсори';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Перезаписати найстаріше';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Коли список контактів заповнений, найстарший контакт без позначки улюбленого буде замінений.';

  @override
  String get discoveredContacts_Title => 'Додати виявлені контакти';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Видаляти виявлені контакти';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Якщо ввімкнено, застосунок видаляє найстаріші виявлені контакти, коли список виявлених контактів досягає ліміту в $limit записів.';
  }

  @override
  String get discoveredContacts_noMatching =>
      'Відповідних контактів не знайдено';

  @override
  String get discoveredContacts_searchHint => 'Знайти виявлені контакти';

  @override
  String get discoveredContacts_contactAdded => 'Контакт додано';

  @override
  String get discoveredContacts_addContact => 'Додати контакт';

  @override
  String get discoveredContacts_copyContact =>
      'Копіювати контакт у буфер обміну';

  @override
  String get discoveredContacts_deleteContact => 'Видалити контакт';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Видалити всі виявлені контакти';

  @override
  String get discoveredContacts_discoverDevices => 'Виявити пристрої';

  @override
  String get discoveredContacts_requestName => 'Запитати ім\'я';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Не вдалося запитати ім\'я ретранслятора';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Не вдалося виявити пристрої: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Ви впевнені, що хочете видалити всі виявлені контакти?';

  @override
  String get discoveredContacts_scan => 'Сканувати найближчі вузли';

  @override
  String get discoveredContacts_scanTitle => 'Найближчі вузли';

  @override
  String get discoveredContacts_scanExplanation =>
      'Просить вузли в зоні прямого радіозв’язку відрекомендуватися. Відповідають ретранслятори та датчики. Сервери кімнат і компаньйони зазвичай не відповідають.';

  @override
  String get discoveredContacts_scanning => 'Сканування…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Знайдено $count вузла',
      many: 'Знайдено $count вузлів',
      few: 'Знайдено $count вузли',
      one: 'Знайдено $count вузол',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Жоден вузол не відповів. Ретранслятори обмежують частоту відповідей, спробуйте за хвилину.';

  @override
  String get discoveredContacts_scanAgain => 'Сканувати знову';

  @override
  String get discoveredContacts_scanFailed =>
      'Не вдалося надіслати запит сканування.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Сигнал $snr дБ · нас почули з $remoteSnr дБ';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Уже в контактах';

  @override
  String get discoveredContacts_scanNameLater =>
      'Ім’я з’явиться після наступного оголошення';

  @override
  String get chat_sendCooldown =>
      'Будь ласка, зачекайте трохи, перш ніж відправляти знову.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Перейти до найстарішого непрочитаного повідомлення';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Під час відкриття чату з непрочитаними повідомленнями прокручувати до першого непрочитаного повідомлення, а не до останнього.';

  @override
  String get appSettings_languageHu => 'Угорська';

  @override
  String get appSettings_languageJa => 'Японська';

  @override
  String get appSettings_languageKo => 'Корейська';

  @override
  String get radioStats_tooltip => 'Статистика радіо та мережі';

  @override
  String get radioStats_screenTitle => 'Статистика радіо';

  @override
  String get radioStats_sectionSignal => 'Сигнал';

  @override
  String get radioStats_sectionAirtime => 'Час в ефірі';

  @override
  String get radioStats_notConnected =>
      'Підключіться до пристрою, щоб переглядати статистику радіо.';

  @override
  String get radioStats_firmwareTooOld =>
      'Статистика радіо вимагає прошивки пристрою-компаньйона версії 8 або новішої.';

  @override
  String get radioStats_waiting => 'Очікування даних…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Рівень шуму: $noiseDbm дБм';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Останній показник RSSI: $rssiDbm дБм';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Останній показник SNR: $snr дБ';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Час в ефірі TX (загальний): $seconds секунд';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Час в ефірі RX (загальний): $seconds секунд';
  }

  @override
  String get radioStats_chartCaption =>
      'Рівень шуму (дБм) на основі останніх вимірювань.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Рівень шуму: $noiseDbm дБм';
  }

  @override
  String get radioStats_stripWaiting => 'Отримання статистики радіо…';

  @override
  String get radioStats_settingsTile => 'Статистика радіо';

  @override
  String get radioStats_settingsSubtitle =>
      'Рівень шуму, RSSI, SNR та час в ефірі.';

  @override
  String get translation_title => 'Переклад';

  @override
  String get translation_enableTitle => 'Увімкнути переклад';

  @override
  String get translation_enableSubtitle =>
      'Перекладати отримані повідомлення та дозволяти попередній переклад перед відправкою.';

  @override
  String get translation_composerTitle => 'Перекладіть перед відправкою';

  @override
  String get translation_composerSubtitle =>
      'Визначає початковий стан значка перекладу в полі введення.';

  @override
  String get translation_autoIncomingTitle =>
      'Автоматично перекладати повідомлення';

  @override
  String get translation_autoIncomingSubtitle =>
      'Автоматично перекладає повідомлення для сповіщень, а також для чатів і каналів.';

  @override
  String get translation_translateMessage => 'Перекласти повідомлення';

  @override
  String get translation_targetLanguage => 'Цільова мова';

  @override
  String get translation_useAppLanguage => 'Використовувати мову застосунку';

  @override
  String get translation_downloadedModelLabel => 'Завантажена модель';

  @override
  String get translation_presetModelLabel =>
      'Попередньо налаштована модель з Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL моделі вручну';

  @override
  String get translation_downloadModel => 'Завантажити модель';

  @override
  String get translation_downloading => 'Завантаження...';

  @override
  String get translation_working => 'Працюю...';

  @override
  String get translation_stop => 'Припинити';

  @override
  String get translation_mergingChunks =>
      'Об\'єднання завантажених фрагментів у кінцевий файл...';

  @override
  String get translation_downloadedModels => 'Завантажені моделі';

  @override
  String get translation_deleteModel => 'Видалити модель';

  @override
  String get translation_modelDownloaded => 'Модель перекладу завантажена.';

  @override
  String get translation_downloadStopped => 'Завантаження призупинено.';

  @override
  String translation_downloadFailed(String error) {
    return 'Не вдалось завантажити: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Спочатку введіть URL моделі.';

  @override
  String get scanner_linuxPairingShowPin => 'Показати PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Приховати PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'PIN‑код спарювання Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Введіть PIN для $deviceName (залиште порожнім, якщо його немає).';
  }

  @override
  String get translation_messageTranslation => 'Переклад повідомлення';

  @override
  String get translation_translateBeforeSending =>
      'Перекладіть перед відправкою';

  @override
  String get translation_composerEnabledHint =>
      'Повідомлення будуть перекладені перед відправленням.';

  @override
  String get translation_composerDisabledHint =>
      'Надсилайте повідомлення мовою, якою їх набрано.';

  @override
  String translation_translateTo(String language) {
    return 'Перекласти на $language';
  }

  @override
  String get translation_translationOptions => 'Варіанти перекладу';

  @override
  String get translation_systemLanguage => 'Мова системи';

  @override
  String get background_serviceTitle => 'MeshCore працює';

  @override
  String get background_serviceText => 'Підтримує з\'єднання з нодою';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Видалено $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Не вдалось видалити: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Не вдалось оновити канал: $error';
  }

  @override
  String get channels_mcmpCompression => 'Стиснення MCMP';

  @override
  String get channels_mcmpCompressionDescription =>
      'Використання моделі mesh-compressor';

  @override
  String get channels_copyPath => 'Скопіювати шлях повідомлення';

  @override
  String get channels_copyPathExtended =>
      'Скопіювати шлях повідомлення (розширено)';

  @override
  String get channels_copiedPath => 'Шлях повідомлення скопійовано';

  @override
  String get channels_copyPathFailed =>
      'Не вдалося скопіювати шлях повідомлення';

  @override
  String get settings_copyMsgPathTitle =>
      'Налаштування копіювання шляху повідомлення';

  @override
  String get settings_copyMsgPathDscr =>
      'Редагувати шаблон складання інформації про шлях повідомлення з каналу';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Редагування шаблону';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Використовуйте підстановочні шаблони:\n%hopInd% - порядок хопа\n%hopKey% - ключ хопа\n%hopName% - імʼя хопа\n%collisionMarker% - позначка колізії ретрансляторів\n%div% - роздільник (пропускається для останнього хопа)\n%hops% - кількість хопів\n\\n - перенесення рядка';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Підсумкове повідомлення';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Доступні шаблони:\n%senderName% - імʼя відправника\n%path% - сформований шлях\n%hops% - кількість хопів\n\\n - перенесення рядка';

  @override
  String get settings_channelsSendAsBinary =>
      'Надсилати розширені формати у двійковому вигляді (канали)';

  @override
  String get settings_dmSendAsBinary =>
      'Надсилати розширені формати у двійковому вигляді (особисті повідомлення)';

  @override
  String get contact_typeChat => 'Чат';

  @override
  String get contact_typeRepeater => 'Ретранслятор';

  @override
  String get contact_typeRoom => 'Кімната';

  @override
  String get contact_typeSensor => 'Сенсор';

  @override
  String get contact_typeUnknown => 'Невідомо';

  @override
  String get map_zoomIn => 'Збільшити масштаб';

  @override
  String get map_zoomOut => 'Зменшити масштаб';

  @override
  String get map_centerMap => 'Центрувати карту';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth вимагає браузера на основі Chromium';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS підтверджено';

  @override
  String get pathTrace_legendInferred => 'Розрахована позиція';

  @override
  String get pathMap_viewSingle => 'Один';

  @override
  String get pathMap_viewCombined => 'Об\'єднаний';

  @override
  String get pathMap_play => 'Відтворити';

  @override
  String get pathMap_pause => 'Призупинити';

  @override
  String get pathMap_replay => 'Повтор';

  @override
  String get pathMap_stepBack => 'Попередній перехід';

  @override
  String get pathMap_stepForward => 'Наступний перехід';

  @override
  String get pathMap_animationOn => 'Відобразити анімацію пакета';

  @override
  String get pathMap_animationOff => 'Приховати анімацію пакета';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Перехід $current з $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Зафіксовані маршрути: $count';
  }

  @override
  String get pathMap_primary => 'Основний';

  @override
  String pathMap_alternate(int index) {
    return 'Альт. $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count переходів',
      many: '$count переходів',
      few: '$count переходи',
      one: '$count перехід',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Спільний сегмент';

  @override
  String get pathMap_legendEstimated => 'Орієнтовний сегмент';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Використовується $count шляхами';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count переходів не мають геопозиції — показаний шлях є частковим',
      many: '$count переходів не мають геопозиції — показаний шлях є частковим',
      few: '$count переходи не мають геопозиції — показаний шлях є частковим',
      one: '$count перехід не має геопозиції — показаний шлях є частковим',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Показати все';

  @override
  String get pathMap_hidePath => 'Приховати шлях';

  @override
  String get pathMap_showPath => 'Показати шлях';

  @override
  String get pathMap_collapsePanel => 'Згорнути панель';

  @override
  String get pathMap_expandPanel => 'Розгорнути панель';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Без геопозиції';

  @override
  String get pathMap_followPacket => 'Прив\'язати вигляд до пакету';

  @override
  String get pathMap_unfollowPacket => 'Відв\'язати вигляд від пакету';

  @override
  String get chat_canvas => 'Полотно MCOimg';

  @override
  String get chat_canvasV4Title => 'Векторне полотно MCOimg v4';

  @override
  String get chat_canvasV4SetupTitle => 'Нове векторне полотно';

  @override
  String get chat_canvasV4Grid => 'Координатна сітка';

  @override
  String get chat_canvasV4GridDescription =>
      'Менша сітка зменшує payload, більша підвищує точність розташування фігур.';

  @override
  String get chat_canvasV4Background => 'Тло';

  @override
  String get chat_canvasV4Transparent => 'Прозорий';

  @override
  String get chat_canvasV4Fill => 'Заливка';

  @override
  String get chat_canvasV4Stroke => 'Контур';

  @override
  String get chat_canvasV4StrokeWidth => 'Товщина контуру';

  @override
  String get chat_canvasV4Closed => 'Замкнути фігуру';

  @override
  String get chat_canvasV4HideFigure => 'Сховати фігуру';

  @override
  String get chat_canvasV4ShowFigure => 'Показати фігуру';

  @override
  String get chat_canvasV4MoveUp => 'Підняти вище';

  @override
  String get chat_canvasV4MoveDown => 'Опустити нижче';

  @override
  String get chat_canvasV4Objects => 'Фігури';

  @override
  String get chat_canvasV4NoObjects => 'На полотні поки немає фігур';

  @override
  String get chat_canvasV4Calculate => 'Розрахувати підсумкове зображення';

  @override
  String get chat_canvasV4Redo => 'Повторити';

  @override
  String get chat_canvasV4CanvasSettings => 'Налаштування полотна';

  @override
  String get chat_canvasV4InvalidSize => 'Від 1 до 256';

  @override
  String get chat_canvasV4LoadReference => 'Завантажити підкладку';

  @override
  String get chat_canvasV4HideReference => 'Сховати підкладку';

  @override
  String get chat_canvasV4ShowReference => 'Показати підкладку';

  @override
  String get chat_canvasV4RemoveReference => 'Видалити підкладку';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'Підкладка не входить у payload';

  @override
  String get chat_canvasV4PaletteFull =>
      'У документі вже використовуються 64 кольори';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes байт';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'Payload перевищує доступний розмір на $bytes байт';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Застосувати стиль';

  @override
  String get chat_canvasV4WaveHint => 'Укажіть початок, кінець і глибину хвилі';

  @override
  String get chat_canvasV4ToolSelect => 'Вибір і переміщення';

  @override
  String get chat_canvasV4ToolDot => 'Точка';

  @override
  String get chat_canvasV4ToolPencil => 'Олівець';

  @override
  String get chat_canvasV4ToolLine => 'Лінія';

  @override
  String get chat_canvasV4ToolPolyline => 'Ламана';

  @override
  String get chat_canvasV4PolylineHint =>
      'Ставте вершини контуру. Натисніть першу вершину або виберіть спосіб завершення.';

  @override
  String get chat_canvasV4FinishOpen => 'Завершити відкритою';

  @override
  String get chat_canvasV4FinishClosed => 'Замкнути';

  @override
  String get chat_canvasV4ToolRect => 'Прямокутник';

  @override
  String get chat_canvasV4ToolEllipse => 'Овал';

  @override
  String get chat_canvasV4ToolCircle => 'Коло';

  @override
  String get chat_canvasV4ToolWave => 'Хвиля';

  @override
  String get chat_canvasCrop => 'Обрізати/розширити';

  @override
  String get chat_canvasResize => 'Стиснути/розтягнути';

  @override
  String get chat_canvasUnlockSize => 'Розблокувати розмір полотна';

  @override
  String get chat_canvasFormatVer => 'Версія кодека';

  @override
  String get chat_canvasPalette => 'Палітра';

  @override
  String get chat_canvasPaletteShow => 'Показати палітру';

  @override
  String get chat_canvasPaletteMode => 'Профіль палітри';

  @override
  String get chat_canvasPaletteDynamic => 'Динамічна';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Базовий набір для динамічної палітри';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Реально використані кольори';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Увага! Використовуйте динамічну палітру з розумом! Насамперед вона призначена для малюнків із градієнтами, щоб будувати меншу палітру та використовувати кольори, які не входять до однієї й тієї ж базової. Для довідки: менша базова палітра дає меншу вартість кодування інформації про використані відтінки, а менша підсумкова кількість кольорів знижує вартість кожного пікселя полотна.';

  @override
  String get chat_canvasPaletteAlpha => 'Колір прозорості';

  @override
  String get chat_canvasChangeSize => 'Змінити розмір полотна';

  @override
  String get chat_canvasTrim => 'Обрізати порожнє';

  @override
  String get chat_canvasWidth => 'Ширина';

  @override
  String get chat_canvasHeight => 'Висота';

  @override
  String get chat_canvasGridShow => 'Показувати сітку';

  @override
  String get chat_canvasRulerShow => 'Показувати лінійку';

  @override
  String get chat_canvasGridColor => 'Колір сітки';

  @override
  String get chat_canvasSave => 'Зберегти у файл';

  @override
  String get chat_canvasLoad => 'Завантажити з файлу';

  @override
  String get chat_formatBold => 'Жирний';

  @override
  String get chat_formatItalic => 'Курсив';

  @override
  String get chat_formatUnderline => 'Підкреслений';

  @override
  String get chat_formatStrikethrough => 'Закреслений';

  @override
  String get chat_formatMono => 'Моноширинний';

  @override
  String get chat_formatColor => 'Колір тексту';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Не вдалося надіслати — payload перевищено на $count байт. Зменште кількість деталей або розмір полотна.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Поточний payload: $payload';
  }

  @override
  String get chat_canvasActive => 'Показувати полотно';

  @override
  String get chat_canvasShowLockBtn => 'Показувати кнопку блокування полотна';

  @override
  String get chat_canvasSendToEdit => 'Надіслати в полотно';

  @override
  String get chat_canvasSendToGallery => 'Зберегти в галерею';

  @override
  String get chat_canvasGalleryShowPNG => 'Показати джерело (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Показати Bin';

  @override
  String get chat_canvasGalleryRemove => 'Видалити';

  @override
  String get chat_canvasGalleryRemoveConfirm =>
      'Видалити зображення з галереї?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'Версія MCOimg: $received, поточний кодек підтримує до $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Зберегти у двійковий файл';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Не вдалося надіслати — payload перевищено на $count байт. Відредагуйте зображення та спробуйте ще раз.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Рівень стиснення';

  @override
  String get chat_canvasCompressionLevelNormal => 'Звичайний';

  @override
  String get chat_canvasCompressionLevelHigh => 'Високий';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Екстремальний';

  @override
  String get chat_showHops => 'Показувати хопи';

  @override
  String get settings_modSettings => 'Налаштування модифікації';

  @override
  String get settings_modSettingsSubtitle =>
      'У розділі зібрані опції, відсутні в оригінальному meshcore_open';

  @override
  String get settings_modSettingsGeneral => 'Загальне';

  @override
  String get settings_modSettingsVisual => 'Візуал';

  @override
  String get settings_modSettingsMessaging => 'Обмін повідомленнями';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Версія';

  @override
  String get settings_mcmp_useSign => 'Перевірка підпису';

  @override
  String get settings_mcmp_signed => 'З перевіркою підпису';

  @override
  String get settings_mcmp_noSign => 'Без перевірки підпису';

  @override
  String get settings_mcmp_senderNameCollision =>
      'Імʼя відправника не унікальне!';

  @override
  String get chat_mcmpSignatureValid => 'Підпис дійсний';

  @override
  String get chat_mcmpSignatureInvalid => 'Недійсний підпис!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'Підпис неможливо перевірити — відправника немає в контактах';

  @override
  String get chat_mcmpSignatureTransport =>
      'Підтверджено шифруванням транспорту';

  @override
  String get chat_mcmpManualRecheckSign => 'Перевірити підпис ще раз';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Перевірка підпису';

  @override
  String get chat_mcmpSigningFailed => 'Не вдалося підписати повідомлення';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3 відповідь на';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP timestamp';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'MCMP timestamp відрізняється від timestamp пакета на $time секунд';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'Підписаний MCMP timestamp суттєво відрізняється від часу отримання, на $time секунд';
  }

  @override
  String get chat_timestampPacket => 'Timestamp пакета';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: показувати бейдж версії формату';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: показувати бейдж алгоритму кодування';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: показувати вагу зображення (байт)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: показувати роздільність';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Показувати оригінали зображень замість LoRa-версій';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Масштабувати оригінали в чатах';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Обмеження розмірів lottie-замін';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Масштабувати як Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Підвищити різкість оригіналів у чатах';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Увага! Вимикає анімацію GIF!';

  @override
  String get settings_modSettingsHideChInd => 'Приховати індекс каналу';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Показувати ім’я відправника в попередньому перегляді каналу';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Приховати статистику радіо в шапці';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'Індикатор SNR: спрацьовувати на всі відповіді ретрансляторів, не лише на advert';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Показувати цитати у вхідних повідомленнях як згадки';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Спрощений стиль згадок у повідомленнях';

  @override
  String get settings_modSettingsSharedMsgHistory =>
      'Спільна історія повідомлень';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Обʼєднання історії повідомлень, отриманої від різних пристроїв; підсумкова історія зберігається лише в застосунку';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Вимкнено';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Лише канали';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Лише контакти';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Усі чати';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Показувати ступінь стиснення';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Під час підрахунку враховувати імʼя ноди';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Приховати на карті панель масштабування';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Показувати регіон повідомлення';

  @override
  String channels_messageRegion(String region) {
    return 'Регіон: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'невідомо';

  @override
  String get channels_messageRegionNotMatchesWithKnown => 'немає збігів';

  @override
  String get channels_messageRegionEmpty => 'відсутній';

  @override
  String get settings_defaultRegionScope => 'Регіон ноди за замовчуванням';

  @override
  String get settings_defaultRegionScopeChanged =>
      'Регіон за замовчуванням змінено';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'Не вдалося змінити регіон';

  @override
  String get settings_defaultRegionScopeEmpty => 'Не задано';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Дочекайтеся завершення синхронізації';

  @override
  String get common_reset => 'Скинути';

  @override
  String get connection_autoconnect => 'Автопідключення';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'Не почуто ретрансляцій за $time с.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Позначати повідомлення як ненадіслані, якщо не почуто ретрансляцій за стільки секунд:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Увага! Через механізм у прошивці ноди повідомлення для каналів вагою понад ~133 байт фізично не можуть отримувати підтвердження, і вони завжди будуть позначені як збійні! Використовуйте цю опцію разом з обмеженням payload у налаштуваннях застосунку!';

  @override
  String get settings_selfTelemetryShow => 'Перегляд датчиків';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Сортування каналів за непрочитаними повідомленнями';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'Утримувати TCP-зʼєднання у фоні';

  @override
  String get settings_modSettingsDPIchange => 'Регулювання DPI';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Застосовувати до іконок';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Монохромні імена відправників';

  @override
  String get chat_MCOimgOpenGallery => 'Відкрити галерею MCOimg';

  @override
  String get chat_additionalActions => 'Меню дій';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Загальне';

  @override
  String get mcogallery_addPack => 'Додати пакет';

  @override
  String get mcogallery_removePack => 'Видалити пакет';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Підтвердьте видалення пакета «$name»';
  }

  @override
  String get mcogallery_addGroup => 'Додати групу';

  @override
  String get mcogallery_removeGroup => 'Видалити групу';

  @override
  String get mcogallery_showLora => 'Показати LoRa-варіант';

  @override
  String get mcogallery_showPacked => 'Показати покращений варіант';

  @override
  String get chat_sendSelfContact => 'Надіслати свій контакт';

  @override
  String get chat_sendContact => 'Поділитися контактом';

  @override
  String get chat_addContact => 'Додати контакт';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact => 'Контакт уже існує, замінити?';

  @override
  String get contacts_addContactByPubkey => 'Додати контакт за ключем';

  @override
  String get contacts_addContactByPubkey_contactType => 'Тип контакту';

  @override
  String get chat_contactIsYou => 'Це ваш власний контакт';

  @override
  String chat_contactType(String contacttype) {
    return 'Тип контакту: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Нода';

  @override
  String get chat_contactTypeRepeater => 'Ретранслятор';

  @override
  String get chat_contactTypeRoom => 'Рум-сервер';

  @override
  String get chat_contactTypeSensor => 'Сенсор';

  @override
  String get chat_myLocation => 'Надіслати моє місцезнаходження';

  @override
  String get chat_locationFromMap => 'Надіслати координати з карти';

  @override
  String get settings_modSettingsRoomServer => 'Room-сервери та контакти';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Показувати сервери з історією на одному екрані з каналами';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Показувати контакти з історією на одному екрані з каналами';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Залишити колишню механіку drag-n-drop: зміна порядку каналів змінює їхній порядок на ноді, і не можна сортувати контакти чи сервери';

  @override
  String get settings_modSettingsMapAndLocation => 'Карта та геопозиція';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Завжди запитувати геопозицію при відкритті карти';

  @override
  String get settings_modSettingsExactQuote =>
      'Використовувати уточнене цитування для звичайних повідомлень';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Ліміт байтів для побудови цитати';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'Ліміт за замовчуванням — 30. Крім ліміту до цитати додається ще 5 байтів як оформлення цитати для клієнтів, які не підтримують цю функцію';

  @override
  String get settings_appSettingsCustomChemistry => 'Власна';

  @override
  String get map_clearDiscoveredContactsCache =>
      'Очистити локальний кеш вузлів';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Ви впевнені, що хочете видалити кеш виявлених контактів? Це не вплине на контакти на самій ноді.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Активність ретрансляторів';

  @override
  String get app_connectionLostReconnect =>
      'Втрачено зʼєднання з нодою, виконується перепідключення...';

  @override
  String get app_connectionLostReconnected => 'Зʼєднання з нодою відновлено';

  @override
  String get app_connectionLostBreaked => 'Зʼєднання з нодою розірвано';

  @override
  String get contacts_batchOperations => 'Масові операції';

  @override
  String get contacts_batchOperations_notSelected =>
      'Ви не вибрали контакти для обробки!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Видалити вибрані контакти з памʼяті ноди?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'Вибрані контакти видалено';

  @override
  String get contacts_batchOperations_removeFail =>
      'Не вдалося видалити контакти — перевірте їхній список ще раз';

  @override
  String get contacts_batchOperations_commonSuccess =>
      'Операція пройшла успішно';

  @override
  String get contacts_batchOperations_commonFail =>
      'Не вдалося завершити операцію';

  @override
  String get contacts_batchOperations_selectFiltered =>
      'Вибрати відфільтровані';

  @override
  String get chat_searchMessages => 'Пошук повідомлень';

  @override
  String get chat_searchMessages_placeholder =>
      'Від 3 символів, без урахування регістру';

  @override
  String get chat_searchMessages_results => 'Результати пошуку';

  @override
  String chat_searchMessages_results_found(int count) {
    return 'Знайдено $count повідомлень';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Канал $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Кімната $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Діалог з $name';
  }

  @override
  String get app_offline => 'Офлайн';

  @override
  String get app_offline_unableToMessage =>
      'Ви не можете надсилати повідомлення або виконувати інші дії в офлайн-режимі';

  @override
  String get app_offline_sharedMode => 'Об\'єднана історія';

  @override
  String get settings_infoHardware => 'Обладнання';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 В)';

  @override
  String get chat_sendImage => 'Надіслати зображення';

  @override
  String get chat_imagePickFailed => 'Не вдалося відкрити це зображення';

  @override
  String get imageMessages_enableTitle =>
      'Увімкнути повідомлення із зображеннями';

  @override
  String get imageMessages_enableSubtitle =>
      'Надсилайте зображення через mesh-мережу. Потрібне одноразове завантаження моделі зображень.';

  @override
  String get imageMessages_modelSectionTitle => 'Модель для зображень';

  @override
  String get imageMessages_downloadModel => 'Завантажити';

  @override
  String get imageMessages_cancelDownload => 'Скасувати';

  @override
  String get imageMessages_removeModel => 'Видалити модель';

  @override
  String get imageMessages_modelReady => 'Готово';

  @override
  String get imageMessages_modelNotPublished =>
      'Ще не опубліковано — ця збірка не може її завантажити.';

  @override
  String get imageMessages_downloadFailed =>
      'Не вдалося завантажити модель зображень.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Автоматично обробляти зображення';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Відтворювати кожне зображення одразу після надходження. Щоразу приблизно на секунду використовує близько 2 ГБ пам\'яті; залиште вимкненим, щоб відтворювати дотиком.';

  @override
  String get imageSend_title => 'Надіслати зображення';

  @override
  String get imageSend_cropNote =>
      'Змінено розмір до 512 × 512 · співвідношення сторін не зберігається';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Стиснуто приблизно до $bytes байтів. Модель на одержувачі відтворить зображення, тому деталі відрізнятимуться.';
  }

  @override
  String get imageSend_viewOriginal => 'Оригінал';

  @override
  String get imageSend_viewReconstruction => 'Що побачать одержувачі';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Цей пристрій не може показати відтворення.';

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
      'Модель зображення ще не завантажена. Завантажте її в налаштуваннях, щоб надсилати зображення.';

  @override
  String get imageSend_originalSize => 'Оригінал';

  @override
  String get imageSend_onAirSize => 'В ефірі';

  @override
  String get imageSend_quality => 'Якість';

  @override
  String get imageSend_qualityStandard => 'Стандарт';

  @override
  String get imageSend_qualityHigh => 'Висока';

  @override
  String get imageSend_packetsLabel => 'Пакети';

  @override
  String get imageSend_airtimeLabel => 'Час в ефірі';

  @override
  String get imageSend_sizeLabel => 'Корисне навантаження';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
      many: 'пакетів',
      few: 'пакети',
      one: 'пакет',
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
  String get imageSend_radioUnknownTitle => 'Налаштування радіо невідомі';

  @override
  String get imageSend_radioUnknownBody =>
      'Підключися до пристрою, щоб можна було розрахувати час в ефірі.';

  @override
  String get imageSend_longSendTitle => 'Довга передача';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Це займе канал приблизно на $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Флудова маршрутизація: кожен ретранслятор у радіусі дії ретранслює кожен пакет, тому канал залишається зайнятим довше.';

  @override
  String get imageSend_parityTitle => 'Додати пакет відновлення';

  @override
  String get imageSend_paritySubtitle =>
      'Один додатковий пакет. Групові повідомлення не підтверджуються, тож це дозволяє отримувачу відновити зображення, якщо один пакет загубиться.';

  @override
  String get imageSend_send => 'Надіслати';

  @override
  String get imageSend_cancel => 'Скасувати';

  @override
  String get imageSend_encodeFailed => 'Це зображення не вдалося закодувати.';

  @override
  String get imageSend_codecDownloading =>
      'Модель зображень ще завантажується.';

  @override
  String get imageSend_codecUnavailable =>
      'Надсилання зображень на цьому пристрої недоступне.';

  @override
  String get imageSend_codecDisabled =>
      'Повідомлення із зображеннями вимкнені в налаштуваннях.';

  @override
  String get imageSend_deviceUnsupported =>
      'Це радіо не може надсилати пакети зображень. Підключи пристрій із companion-прошивкою v1.15.0 або новішою.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Зображення передаються як групові дані, тому їх можна надіслати лише в канал — не в приватному повідомленні.';

  @override
  String get imageSend_tooLarge =>
      'Це зображення закодувалося в більше пакетів, ніж дозволяє формат mesh.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
      many: 'пакетів',
      few: 'пакети',
      one: 'пакет',
    );
    return 'Зображення надіслано як $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Не вдалося надіслати зображення: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Надсилання зображення — пакет $sent з $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Нода $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received з $total пакетів';
  }

  @override
  String get receivedImage_queued => 'Очікування декодування';

  @override
  String get receivedImage_tapToDecode => 'Торкніться для декодування';

  @override
  String get receivedImage_decoding => 'Відтворення… близько 1 с';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Зображення неповне — надійшло $received з $total пакетів';
  }

  @override
  String get receivedImage_corrupt => 'Не вдалося відтворити зображення';

  @override
  String get receivedImage_decoderMissing =>
      'Зображення отримано — декодування зображень вимкнено';

  @override
  String get receivedImage_evicted => 'Зображення більше не зберігається';

  @override
  String get receivedImage_retry => 'Спробуйте ще раз';

  @override
  String get receivedImage_decodeAgain => 'Декодуй ще раз';

  @override
  String get receivedImage_openSettings => 'Налаштувати';

  @override
  String get receivedImage_tapToProcess => 'Торкніться для обробки';

  @override
  String get receivedImage_save => 'Зберегти зображення';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Відтворено ШІ з $bytes байтів; дрібні деталі генеруються, а не передаються.';
  }

  @override
  String get receivedImage_packetInfo => 'Інформація про пакет';

  @override
  String get receivedImage_parityRecovered =>
      'Один пакет відновлено з пакета відновлення.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Відтворено за $ms мс';
  }

  @override
  String get receivedImage_saveFailed => 'Не вдалося зберегти зображення';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'пакета',
      many: 'пакетів',
      few: 'пакети',
      one: 'пакет',
    );
    return '$bytes байтів · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds с';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes хв $seconds с';
  }

  @override
  String get map_copyCoordsFromMap => 'Скопіювати координати точки';

  @override
  String get map_coordsCopied => 'Координати скопійовано';

  @override
  String get appSettings_yandexApiKey => 'Ключ Tiles API Яндекса';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Не задано — показується OpenStreetMap';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Введіть власний ключ із кабінету розробника Яндекса. Безкоштовний тариф Tiles API дозволяє до 30 запитів за секунду. Дані карти © Яндекс.';

  @override
  String get appSettings_yandexSigningSecret => 'Секрет підпису Яндекса';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Не задано — запити надсилаються без підпису';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Необов’язково. Вставте секрет підпису, прив’язаний до вашого ключа в кабінеті Яндекса. За «опціонального» режиму запити без підпису теж проходять.';

  @override
  String get appSettings_yandexTileScale => 'Роздільність тайлів Яндекса';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Зараз: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Більші значення запитують той самий тайл у більшій роздільності — чіткіше на щільних екранах, але більше трафіку та місця в кеші.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Тайли карти: Яндекс Карти. Умови використання: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Показувати позначки від...';

  @override
  String get map_markerStyleTitle => 'Вигляд позначки';

  @override
  String get map_markerStyleColor => 'Колір заливки';

  @override
  String get map_markerStyleIcon => 'Іконка';

  @override
  String get map_removeMarkerForEveryone => 'Прибрати для всіх';

  @override
  String get chat_poiRemoved => 'Видалено точку інтересу';

  @override
  String get chat_blockSender => 'Заблокувати контакт';

  @override
  String get chat_unblockSender => 'Розблокувати контакт';

  @override
  String get chat_senderBlocked => 'відправника заблоковано';

  @override
  String get chat_blockedSenders => 'Заблоковані відправники';

  @override
  String get chat_blockedSendersEmpty => 'Заблокованих відправників немає';

  @override
  String get chat_blockedSendersAllChannels => 'Усі канали';

  @override
  String get chat_blockSenderName => 'Ім\'я відправника';

  @override
  String get chat_hideBlockedSenderMessages => 'Приховувати рядки повідомлень';

  @override
  String get chat_showBlockedSenderMessages => 'Показувати рядки повідомлень';

  @override
  String get imageSend_previewShowAsReceived => 'Як побачать одержувачі';

  @override
  String get imageSend_previewShowOriginal => 'Показати оригінал';

  @override
  String get imageSend_previewAsReceived =>
      'Саме так зображення побачать одержувачі';

  @override
  String get imageSend_previewDecodeFailed =>
      'Не вдалося декодувати попередній перегляд';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Відображати SNR/RSSI останнього хопа в каналах';

  @override
  String get repeater_cliClearNeighbors => 'Очистити список сусідів';

  @override
  String get settings_backgroundPermissions =>
      'Перезапитати дозволи на роботу у фоні';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Перевірити виняток з оптимізації батареї та запитати його знову';

  @override
  String get settings_backgroundPermissionsGranted => 'Дозвіл уже надано';

  @override
  String get chat_selectSendAction => 'Виберіть дію надсилання';

  @override
  String get chat_sendImageLora => 'Надіслати зображення через MeshCore';

  @override
  String get reaction_report => 'Емодзі-реакції';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'Історію повідомлень перенесено частково';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Під час перенесення не вдалося відновити діалогів: $histories, окремих повідомлень: $messages. Решту історії збережено.';
  }

  @override
  String get messageHistoryMigrationManage => 'Керування сховищем';

  @override
  String get settings_modSettingsMessageStorage => 'Сховище повідомлень';

  @override
  String get messageHistoryDatabaseTitle => 'Керування базою даних';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Статистика, відновлення та обслуговування історії повідомлень';

  @override
  String get messageHistoryDatabaseOverview => 'Стан бази даних';

  @override
  String get messageHistoryDatabasePath => 'Шлях до бази даних';

  @override
  String get messageHistoryDatabaseFileSize => 'Розмір файлу';

  @override
  String get messageHistoryDatabaseDirectCount => 'Особисті повідомлення';

  @override
  String get messageHistoryDatabaseChannelCount => 'Повідомлення каналів';

  @override
  String get messageHistoryDatabaseReclaimable => 'Можна звільнити';

  @override
  String get messageHistoryDatabaseQuarantine => 'Карантин перенесення';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Відхилено записів: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty =>
      'Відхилених записів немає';

  @override
  String get messageHistoryDatabaseRetry => 'Повторити відновлення';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Повторно перевірити карантин актуальним парсером і повернути виправлені повідомлення до історії.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Відновлено: $restored, залишилось: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Експортувати діагностику';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Створити звіт без тексту повідомлень і ключів контактів.';

  @override
  String get messageHistoryDatabaseRecovery => 'Експортувати дані відновлення';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Створити файл лише з відхиленими записами. Він може містити особисте листування.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Експорт конфіденційних даних';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'Файл відновлення містить початковий текст відхилених повідомлень та ідентифікатори діалогів. Перевірте його, перш ніж комусь передавати.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Видалити карантин після експорту?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'Файл відновлення вже збережено. Видалити з бази експортовані відхилені дані?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Видалити карантин';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Видалити відхилені дані без можливості відновлення.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Видалити відхилені дані?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'Після видалення повідомлення з карантину не можна буде ні відновити, ні експортувати.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Обслуговування';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Звільнити невикористане місце';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Поступово повернути операційній системі невикористані сторінки SQLite.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Для цієї бази спочатку потрібен повний VACUUM.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (повністю перебудувати БД)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Повністю перебудувати файл бази даних. Операція може зайняти час і потребувати додаткового вільного місця.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Повністю перебудувати базу даних?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Не закривайте застосунок до завершення операції. SQLite може знадобитися додаткове місце розміром із поточну базу даних.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Копіювати шлях';

  @override
  String get messageHistoryDatabasePathCopied => 'Шлях скопійовано';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Файл збережено: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'Файл передано в системне меню надсилання';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Видалено записів: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Операцію завершено';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Операцію не виконано: $error';
  }

  @override
  String get settings_supportDevelopment => 'Підтримати розробку';

  @override
  String get donate_intro =>
      'Дякуємо, що завітали!\nЯкщо вам сподобалася модифікація, ви можете підтримати її розробку донатом.';

  @override
  String get donate_tipLinkLabel => 'Посилання для чайових:';

  @override
  String get donate_upstreamAuthor =>
      'Автор оригінального meshcore_open — zjs81 — приймає донати тут:';

  @override
  String get chat_canvasV4ToolText => 'Текст';

  @override
  String get chat_canvasV4TextAlignLeft => 'Ліворуч';

  @override
  String get chat_canvasV4TextAlignCenter => 'По центру';

  @override
  String get chat_canvasV4TextAlignRight => 'Праворуч';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Ширина області: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Розмір шрифту: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Надсилати звичайне повідомлення, якщо воно компактніше';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Відновлювати ретрансляції довгих пакетів';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Розпізнавати копію нашого повідомлення в каналі з RX-журналу, обрізану лімітом BLE-кадру';

  @override
  String get chat_canvasV4TextSize => 'Розмір тексту';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Отримано пакет невідомого підтипу ($namespace, підтип $subtype версія $version); можливо, потрібно оновити застосунок';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Отримано пакет у форматі, який цей застосунок не вміє читати ($namespace); можливо, потрібно оновити застосунок';
  }

  @override
  String get chat_showWithoutMarkdown => 'Показати без Markdown';

  @override
  String get chat_showWithMarkdown => 'Показати з Markdown';

  @override
  String get channels_scanQrInstructions => 'Наведіть камеру на QR-код каналу';

  @override
  String get channels_invalidQrCode => 'Це не QR-код каналу';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Канал «$name» уже додано';
  }

  @override
  String get channels_shareQrHint => 'Відскануйте QR-код, щоб додати канал.';

  @override
  String get channels_shareSecretKey => 'Секретний ключ';

  @override
  String get channels_shareRegionScope => 'Регіон каналу';

  @override
  String get channels_shareKeyCopied => 'Секретний ключ скопійовано';

  @override
  String get channels_shareLinkCopied => 'Посилання скопійовано';

  @override
  String get channels_shareQrTapToCopy =>
      'Натисніть на QR-код, щоб скопіювати його як зображення.';

  @override
  String get channels_shareQrTapToShare =>
      'Натисніть на QR-код, щоб зберегти його або поділитися ним як зображенням.';

  @override
  String get channels_shareQrImageCopied => 'QR-код скопійовано як зображення';

  @override
  String get channels_shareQrImageFailed =>
      'Не вдалося підготувати зображення з QR-кодом';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Канал $name уже існує. Оновити його властивості?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Отримувати особисті повідомлення, не чекаючи повного проходження маршруту';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Увага! Приватний ключ ноди буде експортовано в пам\'ять застосунку, щоб пакет розшифровував сам застосунок, а не нода.';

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
      'Увімкнути прискорене отримання особистих повідомлень?\nДля цього приватний ключ ноди зчитуватиметься в оперативну пам\'ять застосунку.';

  @override
  String get channelPath_incompletePaths => 'Неповні шляхи';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Неповний шлях $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Скопіювати зворотний маршрут';

  @override
  String get channelPath_invertedPathCopied => 'Зворотний маршрут скопійовано';

  @override
  String get discoveredContacts_alreadyAdded => 'Вузол уже додано до контактів';

  @override
  String get chat_floodRegionNode => 'Регіон ноди';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Регіон ноди: $region';
  }

  @override
  String get chat_floodRegionNone => 'Без регіону';

  @override
  String get chat_stopSending => 'зупинити надсилання';

  @override
  String get urlImage_enable => 'Показувати зображення за URL';

  @override
  String get urlImage_possible =>
      'Можливе зображення за URL; увімкніть це в Налаштуваннях.';

  @override
  String get settings_radioSettingsNotApplied =>
      'Радіомодуль не застосував ці налаштування';

  @override
  String get settings_publicKeyCopied => 'Публічний ключ скопійовано';

  @override
  String get channels_noFreeSlots => 'Немає вільних слотів для каналів';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 МГц';

  @override
  String get repeater_frequencyInvalid => 'Некоректна частота (150-2500 МГц)';

  @override
  String get repeater_txPowerRangeHelper => 'від -9 до 30 dBm';

  @override
  String get repeater_recvErrors => 'Помилки прийому';

  @override
  String get room_postsStored => 'Публікації';

  @override
  String get room_postsPushed => 'Надіслано публікацій';

  @override
  String get repeater_cliRegionLoadActive =>
      'Режим завантаження регіонів: надсилайте по одному імені регіону в рядку, з відступом пробілами під батьківським регіоном (додайте F після імені, щоб дозволити поширення Flood). Рядки не отримують відповіді. Надішліть порожній рядок, щоб завершити, а потім \"region save\", щоб зберегти результат.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Рядок регіону або порожній рядок для завершення';

  @override
  String get repeater_cliRegionLoadEnd => '(кінець завантаження регіонів)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Визначає ланцюжок регіонів однією командою: кожне ім’я додається під попереднім; \"name,parent\" додає ім’я і продовжує під вказаним батьківським регіоном. У відповідь повертає список регіонів.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Встановлює максимальну кількість переходів для пересилання Flood-пакетів без визначеної області регіону (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Встановлює максимальну кількість переходів для пересилання Flood-оголошень (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Показує максимальну кількість переходів для Flood-пакетів без визначеної області.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Показує максимальну кількість переходів для Flood-оголошень.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Перемикає підсилення RX (LNA) вхідного модуля LoRa. Плати без нього відповідають \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Перемикає підсилення TX (PA) вхідного модуля LoRa. Плати без нього відповідають \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Показує, чи увімкнено підсилення RX вхідного модуля LoRa.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Показує, чи увімкнено підсилення TX вхідного модуля LoRa.';

  @override
  String get repeater_bridgeNote =>
      'Доступно лише для прошивки, зібраної з мостом (RS232 або ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Понад 158 байтів: надсилається не більше $count разів';
  }

  @override
  String get contacts_notInNodeMemory => 'Не додано до пам\'яті ноди';

  @override
  String get contacts_addToNodeTitle => 'Додати до пам\'яті ноди?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return '$contactName відомий лише застосунку. Для входу, запитів, надсилання контакту та повідомлень він має бути в пам\'яті ноди.';
  }

  @override
  String get contacts_addToNodeFailed => 'Не вдалося додати до пам\'яті ноди';

  @override
  String get contacts_addToNodeFull => 'Пам\'ять ноди заповнена';

  @override
  String get channels_shareCopyLink => 'Копіювати посилання';

  @override
  String get dataFolder_inUseTitle => 'Тека даних уже зайнята';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Цю теку даних використовує інша запущена копія застосунку:\n$path\n\nЗакрийте ту копію і запустіть застосунок знову.';
  }

  @override
  String get dataFolder_unavailableTitle => 'Теку даних не можна використати';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'Застосунок зберігає дані в цій теці, але не може її створити або записати в неї:\n$path\n\nПеренесіть застосунок у теку, куди є право запису.';
  }

  @override
  String get dataFolder_missingPath =>
      'У параметрі --data-dir не вказано теку. Він пишеться так: --data-dir=<шлях>.';

  @override
  String get dataFolder_otherFolderHint =>
      'Під час запуску копії застосунку можна задати їй власну теку даних: --data-dir=<шлях>. Відносний шлях рахується від теки застосунку.';

  @override
  String dataFolder_details(String error) {
    return 'Подробиці: $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Знайдено дані попереднього встановлення';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Раніше застосунок зберігав дані в системних теках. Їх можна скопіювати в цю теку даних:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Звідки копіювати:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Обсяг: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Обсяг: підрахунок…';

  @override
  String get dataTransfer_offerCopiedBefore => 'Ці дані вже копіювалися:';

  @override
  String get dataTransfer_offerNote =>
      'Вихідні теки залишаться як є. Перед копіюванням закрийте інші запущені копії застосунку.';

  @override
  String get dataTransfer_copy => 'Скопіювати';

  @override
  String get dataTransfer_startEmpty => 'Почати з порожніми даними';

  @override
  String get dataTransfer_progressTitle => 'Копіювання даних';

  @override
  String dataTransfer_progress(String copied, String total) {
    return 'Скопійовано $copied з $total';
  }

  @override
  String get dataTransfer_progressNote =>
      'Якщо закрити вікно, копіювання перерветься, і під час наступного запуску перенесення буде запропоновано знову.';

  @override
  String get dataTransfer_failedTitle => 'Не вдалося скопіювати дані';

  @override
  String get dataTransfer_failedBody =>
      'Вихідні теки не змінилися. Під час наступного запуску перенесення буде запропоновано знову; перед цим закрийте інші копії застосунку.';

  @override
  String get dataCleanup_title => 'Видалити старі дані?';

  @override
  String get dataCleanup_body =>
      'Під час одного з минулих запусків дані скопійовано в цю теку даних. Оригінали залишилися в системних теках, їх можна видалити, якщо тут усе на місці:';

  @override
  String get dataCleanup_note =>
      'Іншим новим копіям застосунку ці дані більше не пропонуватимуться. Зі спільних тимчасової теки та «Документів» видаляються лише файли, скопійовані сюди.';

  @override
  String get dataCleanup_keep => 'Залишити';

  @override
  String get dataCleanup_progress => 'Видалення старих даних…';

  @override
  String dataCleanup_partial(int count) {
    return 'Не вдалося очистити частину старих тек ($count): їхні файли може тримати інша запущена копія застосунку. Під час наступного запуску питання повториться.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Використовувати і для останнього повідомлення';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Якщо вимкнено, відповідь на останнє повідомлення автора містить лише згадку. Якщо увімкнено, коректно обробляється випадок, коли останнє повідомлення у вас та в інших розсинхронізоване і є різними повідомленнями.';

  @override
  String get channelPath_deliveryConfirmedPath =>
      'Доставку підтверджено шляхом';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Для повідомлення поки не отримано підтвердження доставки, або не вдалося отримати маршрут.';

  @override
  String get channelPath_deliveredDirectly =>
      'Доставлено напряму, без ретрансляторів';

  @override
  String get channelPath_incompletePathsNote =>
      'Пакети особистих повідомлень зберігають лише решту переходів, а не повні маршрути: кожен наступний ретранслятор вилучає себе із залишку шляху.';

  @override
  String get discoveredContacts_previouslyHeard => 'раніше почуті ноди';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'Для фонового режиму потрібно: $requirement. Натисніть пункт ще раз, щоб перейти до наступного дозволу.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'Фоновий режим вимкнено, бракує: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications => 'дозвіл на сповіщення';

  @override
  String get map_wardriveRequirementLocationServices =>
      'увімкнена геолокація телефона';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'доступ до геолокації «Завжди»';

  @override
  String get map_wardriveRequirementBattery =>
      'вимкнена оптимізація батареї для застосунку';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'дозволена фонова активність (без обмеження в налаштуваннях батареї)';

  @override
  String get settings_modSettingsSenderNameScale => 'Розмір імен відправників';

  @override
  String get reviewMode_dialogTitle => 'Увійти в режим перевірки?';

  @override
  String get reviewMode_dialogBody =>
      'Режим перевірки підключається до імітованого радіо із прикладами контактів, каналів і повідомлень. Справжнє радіо не потрібне.';

  @override
  String get reviewMode_confirm => 'Увійти';

  @override
  String get reviewMode_cancel => 'Скасувати';

  @override
  String get reviewMode_banner => 'Режим перевірки — імітовані дані';

  @override
  String get reviewMode_sendTest => 'Тестове повідомлення';

  @override
  String get reviewMode_testSent => 'Незабаром надійде тестове повідомлення.';

  @override
  String get reviewMode_exit => 'Вийти';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Не вдалося запустити режим перевірки: $error';
  }

  @override
  String get channels_waitForSync =>
      'Канали ще завантажуються з радіо. Спробуйте після завершення синхронізації.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Ім’я задовге (макс. $maxBytes байт).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: введіть значення';
  }

  @override
  String get losMapDetailTooltip => 'Деталізація карти';

  @override
  String get losUnitsTooltip => 'Одиниці';

  @override
  String get losDistance => 'Відстань';

  @override
  String get losClearance => 'Просвіт';

  @override
  String get losBlockedBy => 'Заблоковано';

  @override
  String get losObstruction => 'Перешкода';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance від A';
  }

  @override
  String get losWorstBadge => 'НАЙГІРША';

  @override
  String losBlockedAmount(Object amount) {
    return 'Перекрито на $amount';
  }

  @override
  String get losFromA => 'Від A';

  @override
  String get losFromB => 'Від B';

  @override
  String get losElevation => 'Висота';

  @override
  String get losCenterOnMap => 'Центрувати на карті';

  @override
  String get losStatusClear => 'Чисто';

  @override
  String get losStatusMarginal => 'На межі';

  @override
  String get losStatusBlocked => 'Заблоковано';

  @override
  String get losStatusCheckingShort => 'Перевірка';

  @override
  String get losStatusNoResult => 'Немає результату';

  @override
  String get losSelectedPill => 'Вибрано';

  @override
  String get gif_tapToLoad => 'Торкніться, щоб завантажити GIF';

  @override
  String get gif_loadFailedRetry =>
      'Не вдається завантажити GIF\nТоркніться, щоб повторити';

  @override
  String get qr_cameraPermissionDenied =>
      'Доступ до камери заборонено.\nУвімкніть доступ до камери в налаштуваннях.';

  @override
  String get qr_cameraUnsupported =>
      'Камера не підтримується на цьому пристрої.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Не вдалося запустити камеру.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'Не вдалося завантажити модель зображень: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Приховати: маркер буде прихований, доки ви не покинете карту.';

  @override
  String get map_markerRemoveHint =>
      'Видалити: маркер залишатиметься прихованим, доки ви не відновите його в меню фільтра.';

  @override
  String get map_markerRemoved => 'Маркер видалено';

  @override
  String get map_restoreRemovedMarkers => 'Відновити видалені маркери';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return 'Видалено: $count';
  }

  @override
  String map_markersRestored(Object count) {
    return 'Відновлено маркерів: $count';
  }

  @override
  String get map_setLocationConfirmTitle => 'Встановити як вашу геопозицію?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Ваш вузол оголошуватиме цю позицію:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Встановити позицію';

  @override
  String get map_locationSetSuccess => 'Позицію вузла оновлено';

  @override
  String get map_locationSetFailed =>
      'Пристрій не підтвердив нову позицію. Спробуйте ще раз.';

  @override
  String map_poiClusterTitle(Object count) {
    return 'Маркерів тут: $count';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return 'Спільних маркерів: $count. Торкніться, щоб відкрити список.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Ви та маркерів: $count';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Спільний маркер: $label';
  }

  @override
  String map_nodeMarkerSemantics(Object name, Object status, Object type) {
    return '$name, $type, $status';
  }

  @override
  String mapCache_zoomLevel(Object zoom) {
    return 'Масштаб $zoom';
  }

  @override
  String mapCache_sizeBytes(Object size) {
    return '$size Б';
  }

  @override
  String mapCache_sizeKilobytes(Object size) {
    return '$size КБ';
  }

  @override
  String mapCache_sizeMegabytes(Object size) {
    return '$size МБ';
  }

  @override
  String mapCache_sizeGigabytes(Object size) {
    return '$size ГБ';
  }

  @override
  String mapCache_downloadCancelled(Object count) {
    return 'Завантаження скасовано. Кешовано тайлів: $count.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Область завелика';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Для цієї області потрібно тайлів: $count, що перевищує ліміт $max. Виберіть меншу область або зменште максимальний масштаб.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Це видалить усі повідомлення цього чату з цього пристрою. Дію не можна скасувати.';

  @override
  String get channels_clearChatConfirm =>
      'Це видалить усі повідомлення цього каналу з цього пристрою, включно з отриманими зображеннями. Дію не можна скасувати.';

  @override
  String get channels_timeNow => 'зараз';

  @override
  String channels_timeMinutes(Object minutes) {
    return '$minutesхв';
  }

  @override
  String channels_timeHours(Object hours) {
    return '$hoursгод';
  }

  @override
  String channels_timeDays(Object days) {
    return '$daysд';
  }

  @override
  String channels_indexChip(Object index) {
    return 'КАН $index';
  }

  @override
  String get reaction_unknownSender => 'Невідомо';

  @override
  String get pathMap_noSelfGpsFix => 'Локальний вузол не має GPS-фіксації';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Не вдалося надіслати трасування шляху: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Для даних про висоти потрібне підключення до інтернету';

  @override
  String get losResultStale => 'Застаріло: висоту антени змінено';

  @override
  String losSnrValue(Object snr) {
    return '$snr дБ';
  }

  @override
  String losFrequencyValue(Object frequency) {
    return '$frequency МГц';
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
  String get units_km => 'км';

  @override
  String get units_mi => 'миль';

  @override
  String get units_m => 'м';

  @override
  String get units_ft => 'фт';

  @override
  String get telemetry_loading => 'Завантаження телеметрії…';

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
    return '$feet фт';
  }

  @override
  String telemetry_distanceValueFeet(Object feet) {
    return '$feet фт';
  }

  @override
  String get settings_notConnectedError =>
      'Немає підключення до радіо. Підключіться й спробуйте ще раз.';

  @override
  String get settings_requiresConnection =>
      'Підключіться до радіо, щоб скористатися цим';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Недопустима потужність TX (від $min до $max дБм)';
  }

  @override
  String get settings_contactSettingsSaved => 'Налаштування контакту збережено';

  @override
  String get settings_batteryToggleHint =>
      'Торкніться, щоб перемкнути між відсотками та напругою';

  @override
  String get settings_publicKeyCopyHint => 'Копіювати публічний ключ';

  @override
  String get settings_locationClearHelper =>
      'Залиште обидва поля порожніми, щоб видалити вашу геопозицію.';

  @override
  String get settings_locationCleared => 'Геопозицію видалено';

  @override
  String get settings_regionFetchDiscovering => 'Пошук ближніх ретрансляторів…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Опитування ретранслятора $current з $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Ретранслятори поки невідомі. Додайте ретранслятор до контактів або дочекайтеся його оголошення, а потім спробуйте ще раз.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Ближні ретранслятори не відповіли. Підійдіть ближче до ретранслятора й спробуйте ще раз.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Маршрутизація';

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
  String get appSettings_imageMessagesSection => 'Повідомлення із зображеннями';

  @override
  String get appSettings_showApiKey => 'Показати API-ключ';

  @override
  String get appSettings_hideApiKey => 'Приховати API-ключ';

  @override
  String get translation_defaultModelName => 'Модель';

  @override
  String translation_downloadProgressBytes(Object current, Object fileName) {
    return '$fileName: $current МБ';
  }

  @override
  String translation_downloadProgressTotal(
    Object current,
    Object fileName,
    Object percent,
    Object total,
  ) {
    return '$fileName: $current / $total МБ ($percent%)';
  }

  @override
  String translation_downloadedModelDetails(Object size, Object source) {
    return '$size МБ • $source';
  }

  @override
  String get repeater_radioDisconnected => 'Радіо відключено';

  @override
  String get repeater_radioDisconnectedHint =>
      'Підключіться до радіо повторно, щоб надсилати команди, оновлювати дані або зберігати зміни.';

  @override
  String get repeater_cliSend => 'Надіслати команду';

  @override
  String get repeater_cliCopyTranscript => 'Копіювати журнал';

  @override
  String get repeater_cliShareTranscript => 'Поділитися журналом';

  @override
  String get repeater_cliTranscriptCopied => 'Журнал скопійовано';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Очистити історію команд? Дію не можна скасувати.';

  @override
  String get repeater_cliSearchCommands => 'Пошук команд';

  @override
  String get repeater_cliNoMatchingCommands => 'Немає відповідних команд';

  @override
  String get debugLog_clearConfirm =>
      'Очистити всі записи журналу? Дію не можна скасувати.';

  @override
  String get repeater_unsavedChangesTitle => 'Незбережені зміни';

  @override
  String get repeater_unsavedChangesMessage =>
      'У вас є зміни, не збережені в ретрансляторі.';

  @override
  String get repeater_discardChanges => 'Відхилити';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: команду надіслано. Ретранслятор не відповідає на цю команду.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: значення $value недопустиме';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'Потужність TX $value поза діапазоном (від $min до $max дБм)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'Приватний ключ має містити рівно $length шістнадцяткових символів';
  }

  @override
  String get contacts_advertFailed => 'Не вдалося надіслати оголошення';

  @override
  String get contacts_manageGroups => 'Керування групами';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Префікс ключа $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Підключено до';

  @override
  String get usbChooseSerialPort => 'Виберіть послідовний порт';

  @override
  String neighbors_durationSeconds(Object seconds) {
    return '$secondsс';
  }

  @override
  String neighbors_durationMinutes(Object minutes, Object seconds) {
    return '$minutesхв $secondsс';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hoursгод $minutesхв';
  }

  @override
  String get channels_dataScopeQuestion =>
      'Видалити дані каналу лише для цієї ноди чи в об\'єднаній історії всіх нод застосунку?';

  @override
  String get channels_dataScopeThisNode => 'Ця нода';

  @override
  String get channels_dataScopeAllNodes => 'Усі ноди';

  @override
  String get chat_historyLinkBanner =>
      'Знайдено історію повідомлень для контакту з таким самим ім\'ям, але іншим ключем.';

  @override
  String get chat_historyLinkAttach => 'Підтягнути';

  @override
  String get chat_historyLinkTitle => 'Підтягнути історію?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'Знайдено історію для контакту з ім\'ям «$name», але іншим ключем ($key). Підтягуйте її в цей діалог, лише якщо впевнені, що це та сама людина, а не тезка. Два ключі стануть одним контактом у застосунку.';
  }

  @override
  String get chat_historyLinked => 'Історію підтягнуто.';

  @override
  String get scanner_getNodeTitle => 'Потрібна нова нода?';

  @override
  String get scanner_getNodeBody =>
      'Розміром з гаманець, працює на MeshCore, дводіапазонний GPS, водонепроникна, батареї вистачає на 5 днів.';

  @override
  String get scanner_getNodeAction => 'Придбати тут';

  @override
  String get scanner_getNodeDisclosure =>
      'Партнерське посилання: кожна покупка підтримує MeshCore Open.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Карта мережі';

  @override
  String get networkMap_uploadTitle => 'Ділитися тим, що чує мій радіомодуль';

  @override
  String get networkMap_uploadExplanation =>
      'Коли це ввімкнено і радіомодуль підключено, застосунок надсилає на карту мережі MeshCore Open короткий підсумок пакетів, які чує ваш радіомодуль, щоб усі могли бачити, які ретранслятори існують і як вони пов\'язані. Надсилаються тип, маршрут, кількість хопів, рівень сигналу та розмір кожного пакета, а також назви ретрансляторів і їхнє приблизне розташування з їхніх власних оголошень. Ніколи не надсилаються текст повідомлень, хто з ким спілкується, назви каналів, ваші контакти та ваше точне розташування: координати округлюються приблизно до 2 км, а застосунок щодня отримує новий випадковий ID.';

  @override
  String get networkMap_whatWeCollect => 'Що ми збираємо';

  @override
  String get networkMap_promptTitle => 'Допомогти побудувати карту мережі?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open може ділитися тим, що чує ваш радіомодуль, з публічною картою мережі на map.meshcoreopen.org, щоб усі могли бачити, які ретранслятори існують і як вони пов\'язані.\n\nНіколи не надсилаються текст повідомлень, хто з ким спілкується, назви каналів, ваші контакти та ваше точне розташування. Координати округлюються приблизно до 2 км.';

  @override
  String get networkMap_promptSettingsHint =>
      'Це можна змінити будь-коли: Налаштування → Налаштування застосунку → Карта мережі.';

  @override
  String get networkMap_promptAccept => 'Ділитися';

  @override
  String get networkMap_promptDecline => 'Ні, дякую';

  @override
  String get networkMap_statusOff => 'Вимкнено. Нічого не надсилається.';

  @override
  String get networkMap_statusWaiting =>
      'Ввімкнено. Очікування підключення радіомодуля.';

  @override
  String get networkMap_statusNothingSent =>
      'Ввімкнено. Поки що нічого не надіслано.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Останнє надсилання: $time. Пакетів сьогодні: $count.';
  }

  @override
  String get networkMap_sourceLocal => 'Локальна';

  @override
  String get networkMap_sourceOnline => 'Онлайн';

  @override
  String get networkMap_sourceBoth => 'Обидві';

  @override
  String get networkMap_sourceLocalHint => 'Ноди, виявлені вашим пристроєм';

  @override
  String get networkMap_sourceOnlineHint => 'Репітери з онлайн-карти мережі';

  @override
  String get networkMap_sourceBothHint =>
      'Ноди вашого пристрою та онлайн-карта мережі';

  @override
  String get networkMap_zoomInHint =>
      'Наблизьте, щоб побачити онлайн-карту мережі';

  @override
  String get networkMap_loadFailed =>
      'Не вдалося завантажити онлайн-карту мережі';

  @override
  String get networkMap_inYourContacts => 'У ваших контактах';

  @override
  String get networkMap_status => 'Статус';

  @override
  String get networkMap_statusActive => 'Активний за останню годину';

  @override
  String get networkMap_statusRecent => 'Чутно за останню добу';

  @override
  String get networkMap_statusStale => 'Давно не чутно';

  @override
  String get networkMap_confirmed => 'Підтверджено';

  @override
  String get networkMap_singleSource => 'Одне джерело, ще не підтверджено';

  @override
  String get networkMap_reports => 'Звіти';

  @override
  String get networkMap_locationEstimated =>
      'Приблизне розташування, оцінене за тими, хто його чув';

  @override
  String get networkMap_locationAdvertised =>
      'Приблизне розташування, з власного оголошення';

  @override
  String get networkMap_heardByRadio => 'Чує ваш радіомодуль';

  @override
  String get networkMap_inYourArea => 'У вашому районі';

  @override
  String get networkMap_farAway => 'Далеко. Керування недоступне.';

  @override
  String get networkMap_addToContacts => 'Додати до контактів';

  @override
  String get networkMap_manage => 'Керувати';

  @override
  String get networkMap_addedToContacts => 'Додано до контактів';

  @override
  String get networkMap_addFailed => 'Не вдалося додати до контактів';

  @override
  String get networkMap_unnamed => 'Ретранслятор без назви';

  @override
  String get channelPath_sendAttemptsLabel => 'Спроб надсилання';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Приховати перемикач сповіщень у каналі';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Пауза перед повтором: $seconds с';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count спроби',
      many: '$count спроб',
      few: '$count спроби',
      one: '$count спробу',
    );
    return 'Не поширилося мережею за $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Відправник';

  @override
  String get channels_senderNameDefault => 'за замовчуванням';

  @override
  String get channels_senderNameTitle => 'Ім\'я відправника';

  @override
  String get channels_senderNameBody =>
      'Ви можете змінити ім\'я для цього каналу.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max байт';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Канал із підписом MCMP надсилає під ім\'ям ноди.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Потрібна прошивка з кодом версії 13 або новіша.';

  @override
  String get channels_senderNamePrivateRegion =>
      'Ключ регіону зберігається на ретрансляторі, ім\'я перевизначити не можна.';

  @override
  String get channels_senderNameResetBySign =>
      'Ім\'я відправника, задане для каналу, буде скинуто.';

  @override
  String get powerSaving_title => 'Енергозбереження';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Розбирати прогрес лише під час надсилання';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Не розбирає радіокадри для прогресу особистої доставки, поки немає відстежуваних надсилань. Приймання повідомлень і підтвердження доставки зберігаються.';

  @override
  String get powerSaving_cacheChannelKeyHashes => 'Кешувати параметри каналів';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Повторно використовує обчислений хеш незмінного ключа каналу під час обробки вхідних пакетів. Перевірка та розшифрування повідомлень зберігаються.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Призупиняти приховані анімації статусу';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Зупиняє крапки надсилання та пульсацію індикаторів поза видимою областю, під іншим екраном і коли застосунок неактивний. На екрані анімація зберігається.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Статичні індикатори статусу';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Замінює анімацію крапок надсилання та плавну пульсацію статичними індикаторами, зокрема на екрані. Статуси, лічильники повторів і обробка надсилання зберігаються.';

  @override
  String get powerSaving_reduceBlePluginLogs => 'Менше службових BLE-логів';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Скорочує службовий вивід Bluetooth на Android, iOS і macOS. Попередження, помилки та журнал кадрів застосунку зберігаються. На Windows, Linux і в браузері не діє.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Відкладати опис кадрів журналу';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Формує текстовий опис, коли він потрібен для показу або копіювання. Дані кадру та час запису зберігаються одразу; склад журналу і захист приватних даних не змінюються.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'Інтервал оновлення інтерфейсу';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Об\'єднує звичайні оновлення під час потоку подій. Більший інтервал робить відображення менш оперативним. Обробка пакетів і підтверджень не затримується; зміни стану підключення зберігають попереднє вікно 50 мс.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds мс';
  }

  @override
  String get powerSaving_profile => 'Профіль';

  @override
  String get powerSaving_disabled => 'Вимкнено';

  @override
  String get powerSaving_balanced => 'Збалансований';

  @override
  String get powerSaving_economical => 'Економний';

  @override
  String get powerSaving_maximum => 'Максимальна економія';

  @override
  String get powerSaving_custom => 'Власні налаштування';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Інтервал радіостатистики на прихованому екрані';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds с';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Діє, коли екран радіостатистики перекрито іншим екраном або застосунок неактивний. На видимому екрані оновлення залишається раз на секунду. Інші функції можуть запитувати частіше оновлення.';

  @override
  String get powerSaving_customDescription =>
      'Мінімальні значення зберігають початкову поведінку. Власні налаштування зберігаються окремо від готових профілів.';

  @override
  String get powerSaving_presetDescription =>
      'Значення готового профілю фіксовані. Щоб змінювати параметри окремо, виберіть «Власні налаштування».';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Призупиняти опитування прихованого радіоіндикатора';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Вимикає опитування для індикатора, коли він прихований, перекритий іншим екраном або застосунок неактивний. Надсилання повідомлень та інші споживачі зберігають потрібні оновлення.';

  @override
  String get powerSaving_batteryInterval => 'Інтервал опитування батареї ноди';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Діє, коли застосунок відкритий і у фоні. Поріг тиші для контролю зв\'язку: $minutes хв; збільшення інтервалу сповільнює виявлення мовчазного з\'єднання. Ручне оновлення залишається доступним.';
  }

  @override
  String get powerSaving_gpsInterval => 'Інтервал оновлення GPS ноди';

  @override
  String get powerSaving_gpsDescription =>
      'Діє, коли застосунок відкритий і у фоні, лише якщо GPS увімкнено на ноді. Більший інтервал знижує актуальність відображених координат ноди. GPS телефона і wardrive налаштовуються окремо.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Призупиняти очищення зображень у простої';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'Очищення виконується лише доки є незавершені зображення або тимчасово збережені дані для захисту від дублікатів. Строк очікування відсутніх пакетів не змінюється.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Призупиняти приховані GIF';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Зупиняє показ кадрів GIF поза видимою областю, під іншим екраном і коли застосунок неактивний. Після повернення показ відновлюється, якщо GIF не було поставлено на паузу вручну.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Пауза перепідключень у фоні';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Лише BLE і TCP, після перших шести пауз 1/2/4/8/16/30 секунд. Діє, коли застосунок неактивний; повернення в застосунок відновлює звичайний розклад. Більша пауза може затримати відновлення зв\'язку. Час підключення додається до паузи.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'Дозволяти сон CPU завжди, коли можливо';

  @override
  String get powerSaving_cpuSleepBle => 'Під час BLE-підключення';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Дозволяти пристрою спати між операціями. Окремі позначки діють у фоні; сон мають дозволяти всі активні сценарії. Загальна позначка діє незалежно від сценарію.';

  @override
  String get powerSaving_cpuSleepProxy => 'Коли працює companion-проксі';

  @override
  String get powerSaving_cpuSleepTcp => 'Під час TCP-підключення';

  @override
  String get powerSaving_cpuSleepTitle => 'Сон CPU (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'Коли працює wardrive';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Завжди, без винятків';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Повністю знімає наші утримання CPU, зокрема під час операцій. Сон пристрою може затримати або перервати їх виконання. Утримання Android та інших компонентів не змінюються.';

  @override
  String get powerSaving_blePriorityTitle => 'Режим BLE-підключення до ноди';

  @override
  String get powerSaving_blePriorityDescription =>
      'Застосовується після перепідключення до ноди. Початковий режим не запитує змін; High віддає пріоритет швидкості, Low power — економії енергії. Фактичні параметри вибирають Android і нода; економний режим може сповільнити обмін.';

  @override
  String get powerSaving_bleOriginal => 'Початковий';

  @override
  String get powerSaving_bleBalanced => 'Збалансований (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Висока швидкість (High)';

  @override
  String get powerSaving_bleLowPower => 'Економія енергії (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock => 'Не утримувати Wi-Fi для TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Дозволяти штатне енергозбереження Wi-Fi під час TCP-підключення до ноди, зокрема через Tailscale. Застосовується одразу, на екрані та у фоні; фонова служба і налаштування сну CPU зберігаються. На деяких пристроях можливі затримки або розриви зв\'язку.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Скорочувати перезапис статистики доставки';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Оновлювати лише змінену частину накопиченої статистики доставки. Вміст і порядок статистики не змінюються, запис додатково не відкладається.';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS: фонове утримання';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Експериментальні параметри вбудованого утримання TCP у фоні. Доступні через «Власні налаштування»; початкові значення зберігають нинішню поведінку. Захист кадрів і GPU залишається увімкненим.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Призупиняти планування UI-кадрів у фоні';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Полегшена обробка native hooks';

  @override
  String get powerSaving_iosImmortalizerMode => 'Режим фонового утримання';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Штатний (hooks і тихе аудіо)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Без аудіо (експеримент)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Без тихого аудіо iOS може призупинити застосунок і доставку повідомлень. Аудіопараметри зберігаються, але в цьому режимі не застосовуються.';

  @override
  String get powerSaving_iosImmortalizerSampleRate => 'Частота файлу тиші';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Початкова: 8 кГц';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'За фактичним аудіовиходом';

  @override
  String get powerSaving_iosImmortalizerBuffer => 'Бажаний аудіобуфер I/O';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Запит до iOS, а не гарантована апаратна тривалість. «Системна» залишає початкове налаштування. Прийняте значення дивіться в діагностиці.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'Системна (початкове налаштування)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Довжина циклу тиші';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Початково 1 секунда. Довгий PCM-цикл займає більше пам\'яті; економію батареї поки не встановлено.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'CLI ноди: $nodeName';
  }

  @override
  String get companionCli_description => 'Службова консоль підключеної ноди';

  @override
  String get companionCli_noNode => 'Ноду не вибрано';

  @override
  String get companionCli_localOnly =>
      'Команди виконуються лише на поточній підключеній ноді';

  @override
  String get companionCli_sharedHistory =>
      'Спільна історія із зазначенням ноди';

  @override
  String get companionCli_empty =>
      'Історія консолі порожня. Спробуйте команду ver.';

  @override
  String get companionCli_command => 'Команда';

  @override
  String get companionCli_send => 'Виконати команду';

  @override
  String get companionCli_emptyReply => 'Отримано порожню відповідь';

  @override
  String get companionCli_unavailable =>
      'Для надсилання потрібна підключена companion-нода з версією протоколу 14 або новішою (MeshCore 1.18+). Історія доступна для перегляду.';

  @override
  String get companionCli_busy => 'Дочекайтеся відповіді на поточну команду.';

  @override
  String get companionCli_invalidCommand =>
      'Введіть одну команду без переведення рядка й нульових байтів, щонайменше два байти UTF-8.';

  @override
  String get companionCli_tooLong =>
      'Команда перевищує допустиму довжину: максимум 172 байти UTF-8; параметри set radio — максимум 131 байт.';

  @override
  String get companionCli_tagExhausted =>
      'Ідентифікатори CLI-запитів вичерпано. Перезапустіть застосунок, щоб почати новий безпечний сеанс.';

  @override
  String get companionCli_timeout =>
      'Відповідь не отримано вчасно. Команда могла виконатися; автоматичного повтору немає. З\'єднання оновлюється.';

  @override
  String get companionCli_protocolError => 'Нода або проксі відхилили запит.';

  @override
  String get companionCli_disconnected =>
      'З\'єднання або нода змінилися. Виконання команди не відновлюється автоматично.';

  @override
  String get companionCli_historyError =>
      'Не вдалося прочитати або зберегти історію консолі.';

  @override
  String get companionCli_sendFailed =>
      'Не вдалося підтвердити надсилання команди. Автоматичного повтору немає.';

  @override
  String get cliHistory_temporary =>
      'У браузері історія CLI зберігається лише до перезавантаження сторінки. У налаштування вона не записується.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Очистити історію цієї консолі для поточної ноди? Історія інших нод збережеться. Команда, що виконується, не буде скасована.';

  @override
  String get companionCli_helpNote =>
      'Команди виконуються на підключеній companion-ноді. Натисніть команду, щоб вставити її, замініть параметри <...> і натисніть надсилання. Доступність залежить від прошивки та плати.';

  @override
  String get companionCli_helpGetTimezone =>
      'Показує налаштоване зміщення відносно UTC у годинах.';

  @override
  String get companionCli_helpSetTimezone =>
      'Задає зміщення відносно UTC від −12 до +14 годин, зокрема дробове.';

  @override
  String get companionCli_helpSetPin =>
      'Задає PIN для BLE. Після set pin введіть свій числовий PIN.';

  @override
  String get companionCli_helpGetCad =>
      'Показує, чи ввімкнено виявлення активності каналу (CAD).';

  @override
  String get companionCli_helpSetCad =>
      'Вмикає або вимикає виявлення активності каналу (CAD).';

  @override
  String get companionCli_helpGetRxGain =>
      'Показує стан підвищеного підсилення приймання радіочипа.';

  @override
  String get companionCli_helpSetRxGain =>
      'Вмикає або вимикає підвищене підсилення приймання. Потрібна підтримка драйвера радіочипа.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Показує режим довжини хешу шляху flood-пакетів: 0 — 1 байт, 1 — 2 байти, 2 — 3 байти на перехід.';

  @override
  String get companionCli_helpSetTx =>
      'Задає потужність передавання LoRa в дБм і одразу застосовує її через драйвер радіочипа.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Ці команди доступні лише у збірках з Wi-Fi-інтерфейсом. Зміни налаштувань потребують перезавантаження.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Показує налаштоване ім\'я мережі Wi-Fi (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Показує збережений пароль Wi-Fi відкритим текстом.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Показує, чи дозволено Wi-Fi у налаштуваннях: 0 або 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Показує, чи нода зараз підключена до Wi-Fi.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Показує IP-адресу ноди у Wi-Fi або відсутність підключення.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Задає ім\'я мережі Wi-Fi. Для застосування потрібне перезавантаження.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Задає пароль Wi-Fi. Для застосування потрібне перезавантаження.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Дозволяє (1) або вимикає (0) Wi-Fi. Для застосування потрібне перезавантаження.';

  @override
  String get companionCli_helpClearWifi =>
      'Видаляє збережені ім\'я мережі та пароль Wi-Fi. Для застосування потрібне перезавантаження.';

  @override
  String get companionCli_helpHardwareTitle => 'Команди конкретних плат';

  @override
  String get companionCli_helpHardwareNote =>
      'Команди підсилення FEM залежать від плати та вхідного модуля. Команди вентилятора доступні на T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Показує режим вентилятора, температуру, стан і час охолодження на T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Задає режим вентилятора T-Beam 1W: увімкнений, вимкнений або автоматичний.';

  @override
  String get companionCli_helpSetFanLow =>
      'Задає нижній температурний поріг вентилятора в °C: 0–100, нижче fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Задає верхній температурний поріг вентилятора в °C: вище fan.lo, не більше 120.';

  @override
  String get updates_automaticCheck => 'Перевіряти оновлення на GitHub';

  @override
  String get updates_check => 'Перевірити оновлення';

  @override
  String get updates_checking => 'Перевіряємо оновлення…';

  @override
  String get updates_available => 'Доступне оновлення! Перейти до нього…';

  @override
  String get updates_found =>
      'Знайдено нову версію! Натисніть, щоб перейти на сторінку релізів.';

  @override
  String get updates_notFound => 'Оновлень не знайдено';

  @override
  String get updates_failed => 'Не вдалося перевірити оновлення';

  @override
  String get updates_commitUnknown => 'не вказано';

  @override
  String get updates_errorMissingCommit =>
      'Ця збірка не містить повного SHA коміту застосунку.';

  @override
  String get updates_errorUnknownCommit =>
      'Коміт установленої збірки недоступний у репозиторії GitHub.';

  @override
  String get updates_errorDiverged =>
      'Історії встановленої збірки та релізу розійшлися; неможливо визначити, що новіше.';

  @override
  String get updates_errorNetwork =>
      'Немає доступу до GitHub. Перевірте з’єднання з інтернетом.';

  @override
  String get updates_errorTimeout => 'GitHub не відповів за відведений час.';

  @override
  String get updates_errorRateLimit =>
      'GitHub тимчасово обмежив кількість запитів. Повторіть перевірку пізніше.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub повернув помилку HTTP $code.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub повернув некоректні дані про реліз або коміт.';

  @override
  String get updates_errorStorage =>
      'Не вдалося зберегти стан перевірки оновлень.';

  @override
  String get updates_errorBrowser =>
      'Не вдалося відкрити сторінку релізів у браузері.';

  @override
  String get notification_lowBatteryTitle => 'Низький заряд батареї';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Заряд батареї ноди «$deviceName»: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Налаштування радіо застосовано, але вузол не підтвердив новий розмір хешу маршруту';

  @override
  String get channels_notificationSettings => 'Налаштування сповіщень';

  @override
  String get channels_notifyAll => 'Усі повідомлення';

  @override
  String get channels_notifyMentionsOnly => 'Лише згадки';

  @override
  String get channels_notifyNone => 'Вимкнено';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Сповіщення: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Цьому префіксу відповідають кілька контактів. Ім\'я вказане приблизно; дії з контактом для цього запису недоступні.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Торкніться інших вузлів, щоб додати хопи, виберіть, як повертається трасування, потім торкніться Запустити трасування шляху.';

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
  String get map_pathTraceModeRoundTrip => 'Туди й назад';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Трасування проходить через ці хопи й повертається тим самим шляхом.';

  @override
  String get map_pathTraceModeAsEntered => 'Як введено';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Трасування точно йде цими хопами. Додайте хопи назад до себе самостійно.';

  @override
  String get map_pathTraceViewLast => 'Переглянути останній результат';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'Радіо не підтвердило видалення. Контакт не видалено.';

  @override
  String get contacts_removeAutoAddNote =>
      'Ваше радіо автоматично додає цей тип контакту, тож він повернеться, коли наступного разу надішле advert. Вимкніть автододавання в налаштуваннях контактів, щоб він залишився видаленим.';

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
      'Приєднайтеся до каналу або спільноти за QR-кодом.';

  @override
  String get channels_joinChannelTitle => 'Приєднатися до каналу';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Додати \"$name\" до вашого радіо?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" уже на вашому радіо';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Оновити геопозицію';

  @override
  String get map_locationUpdated => 'Геопозицію оновлено';

  @override
  String map_locationNotShared(String name) {
    return '$name відповів без геопозиції';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Немає відповіді від $name';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Макс. кількість переходів для advert (Flood)';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Максимальна кількість переходів, які може пройти розісланий advert (0-64, за замовчуванням 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Макс. кількість переходів Flood без регіону';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Максимальна кількість переходів для Flood без області регіону (0-64, за замовчуванням 64). Низьке значення, наприклад 3, залишає трафік без регіону локальним.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Те саме, що Flood max';

  @override
  String get repeater_rxDelay => 'Затримка приймання';

  @override
  String get repeater_rxDelayHelper =>
      'Утримує Flood-пакети, почуті зі слабким сигналом, перед пересиланням, щоб шляхи з сильним сигналом ішли першими і надсилалося менше дублікатів (0-20, 0 вимикає).';

  @override
  String get repeater_cad => 'Виявлення активності каналу';

  @override
  String get repeater_cadHelper =>
      'Прослуховує активність перед передачею і чекає, поки канал зайнятий. Працює разом з пороговим значенням перешкод.';

  @override
  String get repeater_adcMultiplier => 'Калібрування напруги батареї';

  @override
  String get repeater_adcMultiplierHelper =>
      'Множник для вимірювання напруги батареї (0-10). 0 використовує значення плати за замовчуванням.';

  @override
  String get repeater_boardSupportNote =>
      'Не кожна плата це підтримує. Непідтримувані плати відхиляють зміну.';

  @override
  String get repeater_extraSf => 'Додаткові коефіцієнти розширення';

  @override
  String get repeater_extraSfHelper =>
      'До 3 додаткових коефіцієнтів розширення (SF) для одночасного прослуховування, через кому (наприклад 9,10). Залиште порожнім, щоб вимкнути.';

  @override
  String get repeater_lr2021Only =>
      'Лише для ретрансляторів з радіо LR2021. Інші ретранслятори не мають цього налаштування і відхиляють його.';

  @override
  String get chatBackground_choosePicture => 'Обрати картинку';

  @override
  String get chatBackground_fade => 'Затемнення';

  @override
  String get chatBackground_none => 'Немає';

  @override
  String get chatBackground_picture => 'Картинка';

  @override
  String get chatBackground_pictureFailed =>
      'Не вдалося використати цю картинку';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Ваша тема «$name» задає тло в усіх чатах. Вимкніть це в темі, щоб використати це тло.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Лише для цього чату';

  @override
  String get chatBackground_title => 'Тло чату';

  @override
  String get themes_accent => 'Акцент';

  @override
  String get themes_accentHelp =>
      'Кнопки, виділення та ваші повідомлення в чаті';

  @override
  String get themes_background => 'Фон';

  @override
  String get themes_backgroundHelp => 'Темний фон дає темну тему';

  @override
  String get themes_builtIn => 'Вбудовані';

  @override
  String get themes_chatBackground => 'Тло чату';

  @override
  String get themes_chatBackgroundEverywhere => 'Використовувати в усіх чатах';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Також замінює тла, задані в окремих чатах';

  @override
  String get themes_chatBackgroundHelp =>
      'Показується в чатах, які не мають власного тла';

  @override
  String get themes_codeCopied => 'Код теми скопійовано';

  @override
  String get themes_copyCode => 'Скопіювати код теми';

  @override
  String themes_copyName(String name) {
    return 'Копія «$name»';
  }

  @override
  String get themes_create => 'Створити тему';

  @override
  String get themes_customize => 'Змінити копію';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Стандартні кольори, залежать від налаштування «Світла / Темна»';

  @override
  String themes_deleteConfirm(String name) {
    return 'Видалити тему «$name»?';
  }

  @override
  String get themes_editTitle => 'Змінити тему';

  @override
  String get themes_exportAll => 'Експортувати мої теми';

  @override
  String get themes_exportFailed => 'Не вдалося експортувати теми';

  @override
  String get themes_exportFile => 'Експорт у файл';

  @override
  String get themes_hexColor => 'HEX-колір';

  @override
  String get themes_iconChanged => 'Змінено';

  @override
  String get themes_iconPictureFailed => 'Не вдалося використати цю картинку';

  @override
  String get themes_iconRepeater => 'Ретранслятори';

  @override
  String get themes_iconReset => 'Використати значок за замовчуванням';

  @override
  String get themes_iconRoom => 'Кімнати';

  @override
  String get themes_iconSend => 'Кнопка надсилання';

  @override
  String get themes_iconSensor => 'Сенсори';

  @override
  String get themes_iconUsePicture => 'Використати картинку';

  @override
  String get themes_icons => 'Значки';

  @override
  String get themes_iconsHelp =>
      'Натисніть на значок, щоб замінити його іншим значком або власною картинкою';

  @override
  String get themes_import => 'Імпортувати тему';

  @override
  String get themes_importFile => 'Імпорт із файлу';

  @override
  String get themes_importFileNone => 'У цьому файлі немає тем';

  @override
  String themes_importFileResult(int count) {
    return 'Імпортовано тем: $count';
  }

  @override
  String get themes_importHint => 'Вставте код теми';

  @override
  String get themes_importInvalid => 'Це недійсний код теми';

  @override
  String themes_imported(String name) {
    return 'Тему «$name» додано';
  }

  @override
  String get themes_lowContrast => 'Акцентний колір погано видно на цьому тлі';

  @override
  String get themes_mapMarkers => 'Маркери на мапі';

  @override
  String get themes_mapMarkersHelp =>
      'Замініть маркери для вузлів і для себе на мапі';

  @override
  String get themes_myThemes => 'Мої теми';

  @override
  String get themes_myThemesEmpty =>
      'Створіть власну тему: оберіть фон і акцентний колір.';

  @override
  String get themes_name => 'Назва';

  @override
  String get themes_nameRequired => 'Дайте темі назву';

  @override
  String get themes_newTitle => 'Нова тема';

  @override
  String get themes_pasteCode => 'Вставити код теми';

  @override
  String get themes_preview => 'Попередній перегляд';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'Хто-небудь сьогодні на зв\'язку?';

  @override
  String get themes_previewOutgoing => 'Чую вас чудово!';

  @override
  String get themes_previewSwitch => 'Сповіщення';

  @override
  String get themes_saveAndUse => 'Зберегти та застосувати';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Теми';

  @override
  String get appSettings_holidayAnimations => 'Анімації святкових повідомлень';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Кажани, індик, Дід Мороз або феєрверк, коли хтось надсилає святкове привітання';

  @override
  String get themes_holidays => 'Свята';

  @override
  String get themes_holidayAutoSwitch => 'Перемикати автоматично';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Тема кожного свята вмикається за 17 днів до нього і діє до самого свята';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Тему «$holiday» увімкнено автоматично. Ваша тема повернеться після свята.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Увімкнено автоматично';

  @override
  String get holidayGreeting_halloween =>
      'З Гелловіном|З Хелловіном|З Геловіном|Щасливого Гелловіну|Щасливого Хелловіну|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'З Днем подяки|З Днём подяки|Щасливого Дня подяки|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'З Різдвом|З Різдвом Христовим|Веселого Різдва|Щасливого Різдва|Веселих свят|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'З Новим роком|З наступаючим Новим роком|Щасливого Нового року|Happy New Year';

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
  String get appSettings_languagePtPt => 'Португальська (Португалія)';

  @override
  String get receivedImage_syntheticBadge => 'Відновлено ШІ';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Офлайн · $name';
  }

  @override
  String get appBar_offline => 'Офлайн';

  @override
  String get appBar_reconnecting => 'Перепідключення…';

  @override
  String get connectSheet_title => 'Підключити радіо';

  @override
  String connectSheet_reconnect(String name) {
    return 'Перепідключитися до $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Вибрати радіо';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB або TCP';

  @override
  String get connectSheet_stopReconnecting => 'Зупинити перепідключення';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Не вдалося зв\'язатися з $name. Переконайтеся, що воно увімкнене й поруч.';
  }

  @override
  String get chat_composerOffline =>
      'Підключіться до радіо, щоб надсилати повідомлення';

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
  String get chess_menuGames => 'Шахові партії';

  @override
  String chess_menuGamesCount(int count) {
    return 'Шахові партії ($count)';
  }

  @override
  String get chess_sheetTitle => 'Шахи';

  @override
  String get chess_sectionNewGame => 'Нова партія';

  @override
  String get chess_sectionYourGames => 'Ваші партії';

  @override
  String get chess_sectionInvites => 'Відкриті запрошення';

  @override
  String get chess_sectionLive => 'Тривають зараз';

  @override
  String get chess_sectionFinished => 'Завершені';

  @override
  String get chess_newChallenge => 'Кинути виклик';

  @override
  String get chess_newChallengeSubtitle =>
      'Оберіть того, кого нещодавно чутно в цьому каналі';

  @override
  String get chess_newOpenInvite => 'Опублікувати відкрите запрошення';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Прийняти виклик може будь-хто в цьому каналі';

  @override
  String get chess_emptyTitle => 'Партій поки немає';

  @override
  String get chess_emptySubtitle =>
      'Киньте комусь виклик або опублікуйте відкрите запрошення. Спостерігати може будь-хто в каналі.';

  @override
  String chess_vs(String white, String black) {
    return '$white проти $black';
  }

  @override
  String get chess_unknownPlayer => 'Невідомий';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter кидає виклик: $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Ваше відкрите запрошення';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Ви кинули виклик: $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Партія з $name';
  }

  @override
  String get chess_rowStarting => 'Очікування початку партії';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Хід $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name шукає партнера для гри';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name кидає вам виклик';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Час на хід: $deadline';
  }

  @override
  String get chess_accept => 'Прийняти';

  @override
  String get chess_decline => 'Відхилити';

  @override
  String get chess_remove => 'Видалити';

  @override
  String get chess_cancelInvite => 'Скасувати запрошення';

  @override
  String get chess_cancelInviteTitle => 'Скасувати це запрошення?';

  @override
  String get chess_sendFailed =>
      'Не вдалося надіслати. Перевірте підключення до радіо.';

  @override
  String chess_challengeSent(String name) {
    return 'Виклик надіслано: $name';
  }

  @override
  String get chess_inviteSent => 'Відкрите запрошення опубліковано';

  @override
  String get chess_pickOpponent => 'Недавно в цьому каналі ніхто не писав.';

  @override
  String get chess_noRecentSenders => 'Кому кинути виклик';

  @override
  String get chess_deadlineLabel => 'Час на хід';

  @override
  String get chess_deadlineNone => 'Без обмеження';

  @override
  String get chess_deadline15m => '15 хвилин';

  @override
  String get chess_deadline1h => '1 година';

  @override
  String get chess_deadline6h => '6 годин';

  @override
  String get chess_deadline1d => '1 день';

  @override
  String get chess_deadline3d => '3 дні';

  @override
  String get chess_colourLabel => 'Ваш колір';

  @override
  String get chess_colourRandom => 'Випадково';

  @override
  String get chess_colourWhite => 'Білі';

  @override
  String get chess_colourBlack => 'Чорні';

  @override
  String get chess_sendChallenge => 'Надіслати виклик';

  @override
  String get chess_postInvite => 'Опублікувати';

  @override
  String get chess_gameGone => 'Ця партія більше недоступна.';

  @override
  String chess_playerYou(String name) {
    return '$name (ви)';
  }

  @override
  String get chess_toMoveChip => 'Хід';

  @override
  String get chess_statusYourMove => 'Ваш хід';

  @override
  String chess_statusWaiting(String name) {
    return 'Очікування: $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Хід: $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Залишилось на цей хід: $time';
  }

  @override
  String get chess_statusOverdue => 'Час на цей хід вичерпано';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name пропонує нічию';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Дошка з’явиться після наступного ходу.';

  @override
  String get chess_statusUnverified =>
      'Учасників ще не підтверджено. Запросіть оновлення, щоб перевірити їх.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Гравців не підтверджено: цей телефон не чув запрошення.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Ваш хід міг не піти. Натисніть «Запросити оновлення», щоб надіслати його знову.';

  @override
  String get chess_actionResign => 'Здатися';

  @override
  String get chess_actionOfferDraw => 'Запропонувати нічию';

  @override
  String get chess_actionAcceptDraw => 'Прийняти нічию';

  @override
  String get chess_actionClaimTimeout => 'Вимагати перемогу за часом';

  @override
  String get chess_actionNudge => 'Запросити оновлення';

  @override
  String get chess_actionNudgeTooltip =>
      'Попросити гравців повторно надіслати останній хід';

  @override
  String get chess_resignConfirmTitle => 'Здатися в цій партії?';

  @override
  String get chess_resignConfirmBody => 'Переможе ваш суперник.';

  @override
  String get chess_movesTitle => 'Ходи';

  @override
  String get chess_noMovesYet => 'Ходів поки немає';

  @override
  String get chess_movesMissed => '(пропущено)';

  @override
  String get chess_promoteTitle => 'Перетворення на';

  @override
  String get chess_pieceQueen => 'Ферзь';

  @override
  String get chess_pieceRook => 'Тура';

  @override
  String get chess_pieceBishop => 'Слон';

  @override
  String get chess_pieceKnight => 'Кінь';

  @override
  String get chess_pieceKing => 'Король';

  @override
  String get chess_piecePawn => 'Пішак';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, білі';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, чорні';
  }

  @override
  String get chess_resultDraw => 'Нічия';

  @override
  String chess_resultWon(String name) {
    return 'Перемога: $name';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Мат';

  @override
  String get chess_endResignation => 'Здача';

  @override
  String get chess_endTimeout => 'За часом';

  @override
  String get chess_endDrawAgreed => 'Нічия за згодою';

  @override
  String get chess_endStalemate => 'Пат';

  @override
  String get chess_endInsufficient => 'Недостатньо матеріалу для мату';

  @override
  String get chess_endFiftyMoves => 'Правило 50 ходів';

  @override
  String get chess_endRepetition => 'Повторення позиції';

  @override
  String get chess_endCancelled => 'Запрошення скасовано';

  @override
  String get chess_endDeclined => 'Виклик відхилено';

  @override
  String get chess_endExpired => 'Запрошення закінчилося';

  @override
  String get chess_endTaken => 'Інший гравець прийняв раніше';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours год $minutes хв';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days д $hours год';
  }

  @override
  String get chess_notificationSender => 'Шахи';

  @override
  String chess_notifyChallenge(String name) {
    return '$name кидає вам виклик';
  }

  @override
  String chess_notifyAccepted(String name) {
    return 'Вашу партію прийнято: $name';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return 'Вашу партію прийнято: $name. Ви граєте білими, ваш хід.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name відхиляє ваш виклик';
  }

  @override
  String get chess_notifyTaken => 'Інший гравець прийняв цю партію раніше';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Ваша партія почалася. Ви граєте білими, ваш хід.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name: $move. Ваш хід.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Ваша партія з $name завершена';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name здався. Ви перемогли.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name пропонує нічию';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name приймає нічию';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name вимагає перемогу за часом';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name почав партію в шахи з $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name зіграв $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name здався';
  }

  @override
  String get chess_noticeWatch => 'Дивитися';

  @override
  String get appSettings_gameNotices => 'Сповіщення про ігри в каналах';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Показує шахові партії в чаті каналу. Для одного каналу їх можна сховати в його меню. Приховування не зупиняє гру.';

  @override
  String get channels_gameNotices => 'Сповіщення про ігри';

  @override
  String get channels_gameNoticesShown => 'Показані в цьому каналі';

  @override
  String get channels_gameNoticesHidden => 'Сховані в цьому каналі';

  @override
  String get channels_gameNoticesDefault => 'Як у налаштуваннях застосунку';

  @override
  String get chess_moveConfirmTitle => 'Зіграти цей хід?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Ви впевнені, що хочете зіграти $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Зіграти хід';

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
