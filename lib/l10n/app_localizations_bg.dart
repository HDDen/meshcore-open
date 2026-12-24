// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Контакти';

  @override
  String get nav_channels => 'Канали';

  @override
  String get nav_map => 'Карта';

  @override
  String get common_cancel => 'Отказ';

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
  String get backupRestore_title => 'Резервно копие';

  @override
  String get backupRestore_subtitle =>
      'Запазване или възстановяване на данните на приложението и настройките на радиото';

  @override
  String get backupRestore_import => 'Импорт';

  @override
  String get backupRestore_selectImportFile => 'Импорт на файл';

  @override
  String get backupRestore_password => 'Парола (по избор)';

  @override
  String get backupRestore_items =>
      'Елементи за резервно копие и възстановяване';

  @override
  String get backupRestore_locationSettings => 'Настройки за местоположение';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Частен ключ (чувствителен)';

  @override
  String get backupRestore_ipfsKey => 'API ключ за IPFS (чувствителен)';

  @override
  String get backupRestore_stadiaMapKey =>
      'API ключ за Stadia Maps (чувствителен)';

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
  String get common_ok => 'Добре';

  @override
  String get common_connect => 'Свържи се';

  @override
  String get common_unknownDevice => 'Неизвестно устройство';

  @override
  String get common_save => 'Запази';

  @override
  String get common_delete => 'Изтрий';

  @override
  String get common_deleteAll => 'Изтрий всичко';

  @override
  String get common_close => 'Затвори';

  @override
  String get common_done => 'Готово';

  @override
  String get common_edit => 'Редактирай';

  @override
  String get common_add => 'Добави';

  @override
  String get common_settings => 'Настройки';

  @override
  String get common_disconnect => 'Прекъсни';

  @override
  String get common_connected => 'Свързано';

  @override
  String get common_disconnected => 'Прекъснато';

  @override
  String get common_create => 'Създай';

  @override
  String get common_continue => 'Продължи';

  @override
  String get common_share => 'Сподели';

  @override
  String get common_copy => 'Копирай';

  @override
  String get common_retry => 'Опитай отново';

  @override
  String get common_hide => 'Скрий';

  @override
  String get common_remove => 'Изтрий';

  @override
  String get common_enable => 'Активирай';

  @override
  String get common_disable => 'Деактивирай';

  @override
  String get common_undo => 'Отмени';

  @override
  String get messageStatus_sent => 'Изпратено';

  @override
  String get messageStatus_delivered => 'Доставено';

  @override
  String get messageStatus_pending => 'Изпраща се';

  @override
  String get messageStatus_failed => 'Неуспешно изпращане';

  @override
  String get messageStatus_repeated => 'Повторно чуто';

  @override
  String get messageStatus_failedChannel =>
      'Вашето радио не успя да изпрати съобщението.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Още не е чуто през достатъчно повторители. Изпратено повторно $resends от $maxResends пъти.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Изпратено, но чуто обратно само през $hops от $required повторители. Възможно е съобщението да е стигнало по-нататък, отколкото вашето радио може да чуе.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Изпратено. Каналите не потвърждават доставката, затова това означава само че съобщението е изпратено от вашето радио.';

  @override
  String get messageStatus_sentDirect =>
      'Изпратено. Изчакване на потвърждение от контакта.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пъти',
      one: '1 път',
    );
    return 'Чуто повторно: $_temp0. Близките повторители предадоха съобщението нататък.';
  }

  @override
  String get common_reboot => 'Рестартирай';

  @override
  String get common_loading => 'Зареждане...';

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
  String get common_autoRefresh => 'Автоматично обновяване';

  @override
  String get common_interval => 'Интервал';

  @override
  String get common_default => 'По подразбиране';

  @override
  String get common_clear => 'Изчисти';

  @override
  String get common_send => 'Изпрати';

  @override
  String get common_apply => 'Приложи';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Свържете се чрез TCP';

  @override
  String get tcpHostLabel => 'IP адрес';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Порт';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Въведете крайната точка и се свържете.';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Свързване към $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Необходим е IP адрес.';

  @override
  String get tcpErrorPortInvalid => 'Портът трябва да бъде между 1 и 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Транспортът чрез TCP не се поддържа на тази платформа.';

  @override
  String get tcpErrorTimedOut => 'Времето за изчакване на TCP връзката изтече.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Неуспешно установяване на TCP връзка: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Последни връзки';

  @override
  String get tcpBookmarksSetName => 'Задайте име за отметката';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Когато е отбелязана като любима, връзката не се премахва от историята';

  @override
  String get usbScreenTitle => 'Свържете се чрез USB';

  @override
  String get usbScreenSubtitle =>
      'Изберете открито серийно устройство и се свържете директно с вашия MeshCore възел.';

  @override
  String get usbScreenStatus => 'Изберете USB устройство';

  @override
  String get usbScreenNote =>
      'USB серийната връзка е активна на поддържаните Android устройства и настолни платформи.';

  @override
  String get usbScreenEmptyState =>
      'Няма открити USB устройства. Включете едно и опитайте отново.';

  @override
  String get usbErrorPermissionDenied => 'Достъпът до USB беше отказан.';

  @override
  String get usbErrorDeviceMissing =>
      'Избраното USB устройство вече не е налично.';

  @override
  String get usbErrorInvalidPort => 'Изберете валидно USB устройство.';

  @override
  String get usbErrorBusy =>
      'Друга заявка за свързване през USB вече се изпълнява.';

  @override
  String get usbErrorNotConnected => 'Няма свързано USB устройство.';

  @override
  String get usbErrorOpenFailed =>
      'Не успях да отворя избраното USB устройство.';

  @override
  String get usbErrorConnectFailed =>
      'Не успях да се свържа с избраното USB устройство.';

  @override
  String get usbErrorUnsupported =>
      'USB серийната комуникация не се поддържа на тази платформа.';

  @override
  String get usbErrorAlreadyActive => 'USB връзката вече е активирана.';

  @override
  String get usbErrorNoDeviceSelected => 'Не е избрано USB устройство.';

  @override
  String get usbErrorPortClosed => 'USB връзката не е активна.';

  @override
  String get usbErrorConnectTimedOut =>
      'Времето за изчакване на връзката изтече. Уверете се, че устройството е с фърмуер USB Companion.';

  @override
  String get usbFallbackDeviceName => 'Устройство Web Serial';

  @override
  String get usbStatus_notConnected => 'Изберете USB устройство';

  @override
  String get usbStatus_connecting => 'Свързване към USB устройство...';

  @override
  String get usbStatus_searching => 'Търсене на USB устройства...';

  @override
  String usbConnectionFailed(String error) {
    return 'Неуспешно свързване през USB: $error';
  }

  @override
  String get scanner_scanning => 'Сканиране за устройства...';

  @override
  String get scanner_connecting => 'Свързвам се...';

  @override
  String get scanner_disconnecting => 'Изключване...';

  @override
  String get scanner_notConnected => 'Не е свързан';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Свързано с $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Търсене на устройства MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Докоснете „Сканирай“, за да намерите устройства MeshCore.';

  @override
  String scanner_connectionFailed(String error) {
    return 'Връзката не успя: $error';
  }

  @override
  String get scanner_stop => 'Спрете';

  @override
  String get scanner_scan => 'Сканирай';

  @override
  String get scanner_bluetoothOff => 'Bluetooth е изключен.';

  @override
  String get scanner_bluetoothOffMessage =>
      'Моля, активирайте Bluetooth, за да сканирате за устройства.';

  @override
  String get scanner_chromeRequired => 'Изисква се браузър Chrome';

  @override
  String get scanner_chromeRequiredMessage =>
      'Това уеб приложение изисква Google Chrome или браузър, базиран на Chromium, за поддръжка на Bluetooth.';

  @override
  String get scanner_enableBluetooth => 'Активирайте Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Функцията Bluetooth не е налична в браузъра. Моля, свържете се чрез USB вместо това.';

  @override
  String get device_quickSwitch => 'Бързо превключване';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Настройки';

  @override
  String get settings_deviceInfo => 'Информация за устройството';

  @override
  String get settings_appSettings => 'Настройки на приложението';

  @override
  String get settings_appSettingsSubtitle =>
      'Уведомления, съобщения и предпочитания за карта';

  @override
  String get settings_nodeSettings => 'Настройки на възела';

  @override
  String get settings_nodeName => 'Име на възела';

  @override
  String get settings_nodeNameNotSet => 'Не е зададено';

  @override
  String get settings_nodeNameHint => 'Въведете име на възел';

  @override
  String get settings_nodeNameUpdated => 'Името е актуализирано';

  @override
  String get settings_radioSettings => 'Настройки на радиопредавателя';

  @override
  String get settings_radioSettingsSubtitle =>
      'Честота, мощност, разпространяващ фактор';

  @override
  String get settings_radioSettingsUpdated =>
      'Радио настройките са актуализирани';

  @override
  String get settings_regionSettings => 'Региони';

  @override
  String get settings_regionSettingsSubtitle =>
      'Управление на запазените региони';

  @override
  String get settings_regionEmptyExplanation =>
      'Регионите ограничават разпространяването на съобщения само от повторители в определена област. Вземете ги от близките повторители или добавете по име.';

  @override
  String get settings_regionFetchFromRepeaters => 'Вземи от повторителите';

  @override
  String get settings_regionDefault => 'Регион по подразбиране';

  @override
  String get settings_regionDefaultSubtitle =>
      'Използва се от канали без собствен регион';

  @override
  String get settings_regionDefaultNone => 'Няма';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'По подразбиране на радиото ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Без регион (без ограничение)';

  @override
  String get settings_regionRadioDefault => 'Регион на радиото по подразбиране';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Запазва се на радиото. Използва се от flood съобщения без регион — от това и от всяко друго приложение, свързано с радиото.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Регионът на радиото по подразбиране е обновен';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Регионът на радиото по подразбиране не можа да се обнови';

  @override
  String get settings_regionManagement_screenTitle => 'Управление на регионите';

  @override
  String get settings_regionNameHint => 'Въведете име на региона';

  @override
  String get settings_regionAddRegion => 'Добавяне на регион';

  @override
  String get settings_regionFetchRegions =>
      'Заявяване на региони от ретранслаторите';

  @override
  String get settings_regionFetchRegionsFail => 'Не са намерени региони';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Този регион вече е добавен';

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
  String get settings_regionName => 'Име на региона';

  @override
  String get settings_regionDeleted => 'Регионът е изтрит';

  @override
  String get settings_deleteRegion => 'Изтриване на региона';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Да се премахне ли \"$region\" от списъка с региони?';
  }

  @override
  String get settings_location => 'Местоположение';

  @override
  String get settings_locationSubtitle => 'GPS координати';

  @override
  String get settings_locationUpdated =>
      'Местоположението и настройките на GPS са актуализирани';

  @override
  String get settings_locationBothRequired =>
      'Въведете както географска ширина, така и географска дължина.';

  @override
  String get settings_locationInvalid => 'Невалидна ширина или дължина.';

  @override
  String get settings_locationGPSEnable => 'Активиране на GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Активирайте автоматичното актуализиране на местоположението чрез GPS.';

  @override
  String get settings_locationIntervalSec => 'Интервал за GPS (Секунди)';

  @override
  String get settings_locationIntervalInvalid =>
      'Интервалът трябва да бъде поне 60 секунди и по-малко от 86400 секунди.';

  @override
  String get settings_latitude => 'Ширина';

  @override
  String get settings_longitude => 'Дължина';

  @override
  String get settings_contactSettings => 'Настройки за контакти';

  @override
  String get settings_contactSettingsSubtitle =>
      'Настройки за добавяне на контакти.';

  @override
  String get settings_privacyMode => 'Режим на поверителност';

  @override
  String get settings_privacyModeSubtitle =>
      'Скриване на име/местоположение в advert пакетите';

  @override
  String get settings_privacyModeToggle =>
      'Включете режима на поверителност, за да скриете името и местоположението си в advert пакетите.';

  @override
  String get settings_privacyModeEnabled =>
      'Режимът на поверителност е активиран';

  @override
  String get settings_privacyModeDisabled =>
      'Режимът на поверителност е деактивиран';

  @override
  String get settings_privacy => 'Настройки на поверителността';

  @override
  String get settings_privacySubtitle =>
      'Контролирайте каква информация се споделя.';

  @override
  String get settings_privacySettingsDescription =>
      'Изберете каква информация устройството ви споделя с другите.';

  @override
  String get settings_denyAll => 'Откажи всичко';

  @override
  String get settings_allowByContact => 'Само контактите, които разреша';

  @override
  String get settings_allowAll => 'Позволи всичко';

  @override
  String get settings_telemetryBaseMode => 'Базов режим на телеметрия';

  @override
  String get settings_telemetryLocationMode =>
      'Режим на местоположение на телеметрията';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Режим на средата на телеметрията';

  @override
  String get settings_telemetryPerContactHint =>
      'За да разрешите даден контакт, отворете чата му и изберете „Настройки за контакти“ от менюто.';

  @override
  String get settings_advertLocation => 'Местоположение в advert';

  @override
  String get settings_advertLocationSubtitle =>
      'Включване на местоположението в advert.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Автоматичен zero-hop advert при обновяване на GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'При промяна на GPS местоположението се изпраща zero-hop advert (изисква „Местоположение в advert“).';

  @override
  String get settings_multiAck => 'Множество ACK';

  @override
  String get settings_multiAckSubtitle =>
      'Изпраща допълнителни ACK за по-надеждна доставка; използва повече време на излъчване';

  @override
  String get settings_telemetryModeUpdated =>
      'Режимът на телеметрията е обновен';

  @override
  String get settings_actions => 'Действия';

  @override
  String get settings_export => 'Експорт';

  @override
  String get settings_exportSubtitle =>
      'Експорт на контакти и повторители като GPX';

  @override
  String get settings_deleteAllPaths => 'Изтрий всички пътища';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Изчисти всички локални данни за пътищата от контактите. Пътищата на възела няма да бъдат засегнати.';

  @override
  String get settings_sendAdvertisement => 'Изпрати advert';

  @override
  String get settings_sendAdvertisementSubtitle => 'Излъчи присъствието сега';

  @override
  String get settings_advertisementSent => 'Advert пакетът е изпратен';

  @override
  String get settings_syncTime => 'Синхронизиране на часа';

  @override
  String get settings_syncTimeSubtitle =>
      'Задайте часовника на устройството да отговаря на времето на телефона.';

  @override
  String get settings_timeSynchronized => 'Часът е синхронизиран';

  @override
  String get settings_refreshContacts => 'Презареди контакти';

  @override
  String get settings_refreshContactsSubtitle =>
      'Презареди списъка с контакти от устройството';

  @override
  String get settings_rebootDevice => 'Рестартирай устройството';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Рестартирай устройството MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Сигурни ли сте, че искате да рестартирате устройството? Ще бъдете прекъснати.';

  @override
  String get settings_debug => 'Отстраняване на грешки';

  @override
  String get settings_companionDebugLog =>
      'Дневник за отстраняване на грешки на companion устройството';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Команди, отговори и сурови данни за протоколите BLE/TCP/USB';

  @override
  String get settings_appDebugLog =>
      'Лог на отстраняване на грешки на приложението';

  @override
  String get settings_appDebugLogSubtitle =>
      'Съобщения за отстраняване на грешки на приложението';

  @override
  String get settings_about => 'Относно';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod), версия $version';
  }

  @override
  String get settings_aboutLegalese => 'Проект MeshCore с отворен код 2026 г.';

  @override
  String get settings_aboutDescription =>
      'Отворен Flutter клиент за MeshCore LoRa мрежови устройства.';

  @override
  String get settings_aboutModDescription =>
      'Модификацията «Advanced» се основава на оригиналния meshcore_open и включва промени, предложени в хранилището на оригиналното приложение или специфични за областта на използване, и затова неоформени като pull request.';

  @override
  String get settings_aboutModLink =>
      'Издания в Github: \nhttps://github.com/HDDen/meshcore-open/releases \nГрупа на модификацията в Telegram: \nhttps://t.me/mcoadvanced \nСайт на модификацията: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Данни за надморска височина на LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Име';

  @override
  String get settings_infoId => 'ИД';

  @override
  String get settings_infoDeviceName => 'Наименование на платката';

  @override
  String get settings_infoStatus => 'Статус';

  @override
  String get settings_infoBattery => 'Батерия';

  @override
  String get settings_infoPublicKey => 'Публичен ключ';

  @override
  String get settings_infoContactsCount => 'Брой контакти';

  @override
  String get settings_infoChannelCount => 'Брой канали';

  @override
  String get settings_infoFirmware => 'Версия на фърмуера';

  @override
  String get settings_presets => 'Предварителни настройки';

  @override
  String get settings_presetCustom => 'Персонализиран';

  @override
  String get settings_radioMatchWarning =>
      'Всички възли, с които комуникирате, трябва да използват еднакви честота, честотна лента и SF. Скоростта на кодиране (CR) може да се различава.';

  @override
  String get settings_frequency => 'Честота (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 – 2500.0';

  @override
  String get settings_frequencyInvalid => 'Невалидна честота (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Ширина на честотната лента';

  @override
  String get settings_spreadingFactor => 'Фактор на разпространение';

  @override
  String get settings_codingRate => 'Скорост на кодиране';

  @override
  String get settings_txPower => 'TX мощност (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return 'от $min до $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Невалидна мощност на TX (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Повторение извън мрежата';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Честота $freq MHz за повторение извън мрежата';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Позволете на това устройство да препредава пакети в мрежата за други устройства.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'За повторение извън мрежата са необходими честоти от 433, 869.495 или 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Грешка: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle =>
      'Забавяне при ръчно повторно изпращане';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Влияе и на вътрешния механизъм за премахване на дублирано показване на изходящи съобщения';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Ограничение на изходящия payload за канали, байтове';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'Ограничението отчита текста на съобщението плюс името на подателя. Наблюдавано е, че след като съобщението надхвърли определен брой байтове, потвържденията за повторение на пакета спират да се предават. Това е особено забележимо при BLE връзки. Приблизителният праг, при който потвържденията все още работят, е 139 байта. За TCP/USB този лимит е около 150 байта.';

  @override
  String get settings_quickAnswersTitle => 'Бързи отговори';

  @override
  String get settings_quickAnswersSubtitle =>
      'Списък с фрази, достъпни за избор като бързи отговори. Те се задават към контакти/канали в техните настройки.';

  @override
  String get settings_quickAnswersAddText => 'Моля, въведете текст';

  @override
  String get settings_quickAnswersEditText => 'Редактиране на отговор';

  @override
  String get settings_quickAnswersSelect => 'Активиране на тези отговори';

  @override
  String get settings_quickAnswersExists => 'Вече съществува';

  @override
  String get settings_quickAnswersNotAdded =>
      'Все още не сте добавили бързи отговори за този чат!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Изпращане при избор';

  @override
  String get appSettings_title => 'Настройки на приложението';

  @override
  String get appSettings_appearance => 'Външен вид';

  @override
  String get appSettings_theme => 'Тема';

  @override
  String get appSettings_themeSystem => 'Система по подразбиране';

  @override
  String get appSettings_themeLight => 'Светла';

  @override
  String get appSettings_themeDark => 'Тъмна';

  @override
  String get appSettings_language => 'Език';

  @override
  String get appSettings_languageSystem => 'Система по подразбиране';

  @override
  String get appSettings_languageEn => 'Английски';

  @override
  String get appSettings_languageFr => 'Френски';

  @override
  String get appSettings_languageEs => 'Испански';

  @override
  String get appSettings_languageDe => 'Немски';

  @override
  String get appSettings_languagePl => 'Полски';

  @override
  String get appSettings_languageSl => 'Словенски';

  @override
  String get appSettings_languagePt => 'Португалски (Бразилия)';

  @override
  String get appSettings_languageIt => 'Италиански';

  @override
  String get appSettings_languageZh => 'Китайски';

  @override
  String get appSettings_languageSv => 'Шведски';

  @override
  String get appSettings_languageNl => 'Нидерландски';

  @override
  String get appSettings_languageSk => 'Словашки';

  @override
  String get appSettings_languageBg => 'Български';

  @override
  String get appSettings_languageRu => 'Руски';

  @override
  String get appSettings_languageUk => 'Украински';

  @override
  String get repeater_pathHashModeOption0 => '1 байт';

  @override
  String get repeater_pathHashModeOption1 => '2 байта';

  @override
  String get repeater_pathHashModeOption2 => '3 байта';

  @override
  String get repeater_pathHashModeOption3 => '4 байта';

  @override
  String get appSettings_enableMessageTracing =>
      'Разрешаване на проследяване на съобщения';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Показване на подробни метаданни за маршрутизацията и времената на съобщенията';

  @override
  String get appSettings_enableTimeSeconds =>
      'Показване на секундите в информацията за съобщението';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Показване на бутон за скриване на клавиатурата';

  @override
  String get settings_pathHashModeHelper =>
      'Размер на всеки идентификатор на възел, записван в пътя на flood пакетите, изпращани от това радио: 1 байт (256 идентификатора, до 64 скока), 2 байта (65 хил. идентификатора, до 32 скока), 3 байта (16 млн идентификатора, до 21 скок). По-големите идентификатори намаляват количествата съвпадения, но повторителите с прошивка по-стара от v1.14 отхвърлят пакети с 2- или 3-байтови идентификатори.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Изисква се прошивка $version или по-нова';
  }

  @override
  String get appSettings_channelMinHops =>
      'Повторно изпращане на съобщенията в канала, докато не достигнат достатъчно далеч';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Ако вашето съобщение не се чуе обратно през достатъчно повторители, изпратете го отново. Използва повече време на излъчване.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Необходим брой скокове: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пъти',
      one: '1 път',
    );
    return 'Повторно изпращане до $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Отчитай и други близки повторители';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Необходими близки повторители: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count различни близки повторители',
      one: '1 близък повторител',
    );
    return 'Смятай съобщението за изпратено, когато го повторят $_temp0, дори да не чуваш как продължава нататък.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Регион до броя хопове';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Показвай региона на съобщението в канала на същия ред като броя хопове, а не под него.';

  @override
  String get appSettings_notifications => 'Уведомления';

  @override
  String get appSettings_enableNotifications => 'Включи известията';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Получавайте известия за съобщения и advert пакети';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Разрешението за известия е отказано';

  @override
  String get appSettings_notificationsEnabled => 'Известията са включени';

  @override
  String get appSettings_notificationsDisabled => 'Известията са изключени';

  @override
  String get appSettings_messageNotifications => 'Известия за съобщения';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Показвай известие при получаване на нови съобщения';

  @override
  String get appSettings_batteryOptimization => 'Дейност във фона';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Задайтете за MeshCore Open стойност „Не оптимизирай“ в настройките на батерията, за да продължават да пристигат съобщения във фона';

  @override
  String get appSettings_channelMessageNotifications =>
      'Известия за канални съобщения';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Показвай известие при получаване на съобщения от канали';

  @override
  String get appSettings_advertisementNotifications =>
      'Известия за advert пакети';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Покажи известие, когато бъдат открити нови възли.';

  @override
  String get appSettings_messaging => 'Съобщения';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Изчисти пътя при максимален брой опити';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Нулирай пътя към контакта след 5 неуспешни опита за изпращане';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Пътищата ще бъдат почистени след 5 неуспешни опита.';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Пътищата няма да бъдат автоматично изчистени.';

  @override
  String get appSettings_autoRouteRotation =>
      'Автоматична ротация на маршрутите';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Циклично превключване между най-добрите пътища и режим flood';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Автоматичната ротация на маршрутите е включена';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Автоматичната ротация на маршрутите е изключена';

  @override
  String get appSettings_maxRouteWeight =>
      'Максимално допустимо тегло на маршрута';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Максималното тегло, което един маршрут може да събере от успешни доставки.';

  @override
  String get appSettings_initialRouteWeight =>
      'Първоначална тежест на маршрута';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Начално тегло за новооткрити маршрути';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Увеличение на теглото за успех';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Тегло, добавено към път след успешно доставяне.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Намаляване на теглото, свързано с неуспех';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Тегло, което е било премахнато от пътя след неуспешен опит за доставка.';

  @override
  String get appSettings_maxMessageRetries =>
      'Максимален брой опити за изпращане на съобщение';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Брой опити за повторно изпращане, преди съобщението да бъде маркирано като неуспешно.';

  @override
  String get appSettings_battery => 'Батерия';

  @override
  String get appSettings_batteryChemistry => 'Химия на батерията';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Зададено за устройство ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Свържете се с устройство, за да изберете.';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => 'Литиев полимер (3.0-4.2V)';

  @override
  String get appSettings_mapDisplay => 'Показване на картата';

  @override
  String get appSettings_showRepeaters => 'Показване на повторители';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Показване на повторителите на картата';

  @override
  String get appSettings_showChatNodes => 'Покажи Възли на Чат';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Показване на чат възли на картата';

  @override
  String get appSettings_showOtherNodes => 'Покажи други възли';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Покажи други типове възли на картата';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Филтриране по време';

  @override
  String get appSettings_timeFilterShowAll => 'Покажи всички възли';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Покажи възли от последните $hours часа';
  }

  @override
  String get appSettings_mapTimeFilter => 'Филтри за време на картата';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Покажи възлите, открити в:';

  @override
  String get appSettings_allTime => 'За цялото време';

  @override
  String get appSettings_lastHour => 'Последния час';

  @override
  String get appSettings_last6Hours => 'Последни 6 часа';

  @override
  String get appSettings_last24Hours => 'Последните 24 часа';

  @override
  String get appSettings_lastWeek => 'Последната седмица';

  @override
  String get appSettings_rasterTileSource => 'Източник на растерни плочки';

  @override
  String get appSettings_stadiaEndpoint => 'Крайна точка на Stadia';

  @override
  String get appSettings_stadiaApiKey => 'API ключ за Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Задължително за използване на Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Конфигурирано: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Въведете своя API ключ за Stadia Maps. Приложението го използва за заявки за растерни плочки.';

  @override
  String get appSettings_offlineMapCache => 'Кеш на офлайн карти';

  @override
  String get appSettings_unitsTitle => 'Единици';

  @override
  String get appSettings_unitsMetric => 'Метрична (m / km)';

  @override
  String get appSettings_unitsImperial => 'Имперска (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Няма избрана област';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Избрана е област (мащаб $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Отстраняване на грешки';

  @override
  String get appSettings_appDebugLogging =>
      'Дневник за отстраняване на грешки на приложението';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Записвай съобщенията за отстраняване на грешки на приложението.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Дневникът за отстраняване на грешки на приложението е включен.';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Дневникът за отстраняване на грешки на приложението е изключен.';

  @override
  String get contacts_title => 'Контакти';

  @override
  String get contacts_noContacts => 'Няма контакти към момента.';

  @override
  String get contacts_contactsWillAppear =>
      'Контактите ще се появят, когато устройствата изпратят advert';

  @override
  String get contacts_unread => 'Непрочетено';

  @override
  String get contacts_searchContactsNoNumber => 'Търси контакти...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Търсене на $number$str контакти...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Търсене на $number$str любими...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Търсене на $number$str потребители...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Търсене на $number$str повторители...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Търсене на $number$str сървъри за стаи...';
  }

  @override
  String get contacts_noUnreadContacts => 'Няма непрочетени контакти';

  @override
  String get contacts_noContactsFound => 'Няма намерени контакти или групи.';

  @override
  String get contacts_storageFull =>
      'Паметта за контакти на възела е запълнена. Нови възли не могат да се добавят, докато контактите не бъдат премахнати.';

  @override
  String get contacts_deleteContact => 'Изтрий Контакт';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Изтрий $contactName от контактите?';
  }

  @override
  String get contacts_removeFromContacts => 'Премахни от контактите';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName ще бъде преместен в „Открити контакти“. Историята на чата ще бъде изтрита.';
  }

  @override
  String get contacts_keepChatHistory => 'Запази историята на чата';

  @override
  String get contacts_remove => 'Премахни';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Открити наблизо ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Възлите, които вашето радио чува, но които още не са добавени, се показват в раздел „Открити контакти“';

  @override
  String get contacts_manageRepeater => 'Управление на повторителя';

  @override
  String get contacts_requestRegions => 'Заяви регионите';

  @override
  String get contacts_manageRoom => 'Управление на сървър за стая';

  @override
  String get contacts_roomLogin => 'Вход в сървъра за стая';

  @override
  String get contacts_openChat => 'Отвори чат';

  @override
  String get contacts_editGroup => 'Редактирай Група';

  @override
  String get contacts_deleteGroup => 'Изтрий група';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Премахнете \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Нова група';

  @override
  String get contacts_newGroupDescription =>
      'Обединява канали/контакти в папка';

  @override
  String get contacts_moreOptions => 'Повече възможности';

  @override
  String get contacts_searchOpen => 'Търсене на контакти';

  @override
  String get contacts_searchClose => 'Затвори търсене';

  @override
  String get contacts_groupName => 'Име на групата';

  @override
  String get contacts_groupNameRequired => 'Името на групата е задължително.';

  @override
  String get contacts_groupNameReserved => 'Това име на група е запазено';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Групата \"$name\" вече съществува.';
  }

  @override
  String get contacts_filterContacts => 'Филтрирай контактите...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Няма съвпадения с вашия филтър.';

  @override
  String get contacts_noMembers => 'Няма членове';

  @override
  String get contacts_lastSeenNow => 'наскоро';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes мин.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 ч.';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours ч.';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 дн.';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days дн.';
  }

  @override
  String get contact_info => 'Контактна информация';

  @override
  String get contact_settings => 'Настройки за контакти';

  @override
  String get contact_telemetry => 'Телеметрия';

  @override
  String get contact_lastSeen => 'Последно видян';

  @override
  String get contact_clearChat => 'Изчисти чата';

  @override
  String get contact_clearChatConfirm =>
      'Да се изтрият ли съобщенията от чата?';

  @override
  String get contact_teleBase => 'Базова телеметрия';

  @override
  String get contact_teleBaseSubtitle =>
      'Позволи споделяне на ниво на батерията и основна телеметрия';

  @override
  String get contact_teleLoc => 'Местоположение на телеметрията';

  @override
  String get contact_teleLocSubtitle =>
      'Позволи споделяне на данни за местоположение';

  @override
  String get contact_teleEnv => 'Среда на телеметрия';

  @override
  String get contact_teleEnvSubtitle =>
      'Позволи споделяне на данни от датчиците за околната среда';

  @override
  String get channels_title => 'Канали';

  @override
  String get channels_noChannelsConfigured => 'Няма конфигурирани канали';

  @override
  String get channels_addPublicChannel => 'Добави публичен канал';

  @override
  String get channels_searchChannels => 'Търсене на канали...';

  @override
  String get channels_noChannelsFound => 'Няма намерени канали';

  @override
  String channels_channelIndex(int index) {
    return 'Канал $index';
  }

  @override
  String get channels_public => 'Публично';

  @override
  String channels_via(String path) {
    return 'чрез $path';
  }

  @override
  String get channels_private => 'Частен';

  @override
  String get channels_hashtag => 'Хаштаг';

  @override
  String get channels_addSectionJoin => 'Присъедини се';

  @override
  String get channels_addSectionCreate => 'Създай нов';

  @override
  String get channels_dragToReorder => 'Плъзнете, за да промените реда';

  @override
  String get channels_editChannel => 'Редактирай канал';

  @override
  String get channels_muteChannel => 'Заглуши, освен споменавания';

  @override
  String get channels_unmuteChannel => 'Включи известията на канала';

  @override
  String get channels_deleteChannel => 'Изтрий канала';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Изтрий \"$name\"? Това не може да бъде отменено.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Неуспешно изтриване на канала \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Каналът \"$name\" е изтрит';
  }

  @override
  String get channels_addChannel => 'Добави Канал';

  @override
  String get channels_channelIndexLabel => 'Индекс на канал';

  @override
  String get channels_channelName => 'Име на канала';

  @override
  String get channels_usePublicChannel => 'Използвай публичен канал';

  @override
  String get channels_standardPublicPsk => 'Стандартен публичен PSK';

  @override
  String get channels_pskHex => 'PSK (шестнадесетичен код)';

  @override
  String get channels_generateRandomPsk => 'Генерирай случайна PSK';

  @override
  String get channels_enterChannelName => 'Моля, въведете име на канал.';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK трябва да бъде 32 шестнадесетични знака.';

  @override
  String channels_channelAdded(String name) {
    return 'Каналът \"$name\" е добавен';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Редактирай Канал $index';
  }

  @override
  String get channels_smazCompression => 'Компресия SMAZ';

  @override
  String get channels_cyr2latCompression => 'Компресия Cyr2Lat';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Заменя някои кирилични символи с латиница при изпращане.';

  @override
  String get channels_mcotxtCompression => 'Компресия MCOtxt';

  @override
  String get channels_cyr2latSettingsHeading => 'Настройки на Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Списък със замествания';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Редактиране на JSON конфигурацията за заместване на символи';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON карта за замествания';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Неправилен JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Каналът \"$name\" е актуализиран';
  }

  @override
  String get channels_changeWidgetColor => 'Цвят на виджета';

  @override
  String get channels_changeWidgetTextColor => 'Цвят на текста на виджета';

  @override
  String get channels_changeGroupEmpty => 'Тук засега е празно';

  @override
  String get channels_allowOrderingInGroup =>
      'Разрешаване на подреждането на каналите в групата';

  @override
  String get settings_cyr2latProfileAdd => 'Добавяне на профил Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Име на профила';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Името на профила не може да бъде празно';

  @override
  String get settings_cyr2latProfileAdded => 'Профилът е добавен успешно';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Профилът е актуализиран успешно';

  @override
  String get settings_cyr2latProfileEdit => 'Редактиране на Cyr2Lat профил';

  @override
  String get settings_cyr2latProfileDelete => 'Изтриване на профил Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Профилът беше изтрит успешно';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Сигурни ли сте, че искате да изтриете профила \"$name\"?';
  }

  @override
  String get settings_mcmpTextLimit => 'Лимит за поставяне на MCMP текст';

  @override
  String get settings_sendingDelayForCancellation =>
      'Забавяне на изпращането за отмяна';

  @override
  String get settings_useSendingDelay => 'Използване на забавяне при изпращане';

  @override
  String get chat_cancelSend => 'отмяна на изпращането';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Считай съобщенията в тези канали за сигурно доставени';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Съобщенията към изброените канали се изпращат без изчакване на потвърждение от възела и без повторения.';

  @override
  String get channels_publicChannelAdded => 'Публичният канал е добавен';

  @override
  String get channels_sortBy => 'Сортирай по';

  @override
  String get channels_sortManual => 'Ръчно';

  @override
  String get channels_sortAZ => 'От А до Я';

  @override
  String get channels_sortLatestMessages => 'Последни съобщения';

  @override
  String get channels_sortUnread => 'Непрочетено';

  @override
  String get channels_createPrivateChannel => 'Създай Частен Канал';

  @override
  String get channels_createPrivateChannelDesc => 'Защитено с таен ключ.';

  @override
  String get channels_joinPrivateChannel => 'Присъедини се към Частен Канал';

  @override
  String get channels_joinPrivateChannelDesc => 'Ръчно въведете таен ключ.';

  @override
  String get channels_joinPublicChannel =>
      'Присъединете се към Публичния канал';

  @override
  String get channels_joinPublicChannelDesc =>
      'Всеки може да се присъедини към този канал.';

  @override
  String get channels_joinHashtagChannel => 'Присъедини се към Хаштаг Канал';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Всеки може да се присъедини към хаштаговите канали.';

  @override
  String get channels_scanQrCode => 'Сканирайте QR код';

  @override
  String get channels_scanQrCodeComingSoon => 'Ще излезе скоро';

  @override
  String get channels_enterHashtag => 'Въведете хаштаг';

  @override
  String get channels_hashtagHint => 'напр. #отбор';

  @override
  String get channels_hashtagMcoaHint =>
      'Главни букви и „_“ се поддържат само в MCOa';

  @override
  String channels_regionSetTo(String region) {
    return 'Регион: $region';
  }

  @override
  String get channels_regionNotSet => 'Регион: няма';

  @override
  String get channels_regionSelect_Title => 'Задаване на регион';

  @override
  String get channels_clearRegion => 'Изчистване на региона';

  @override
  String get channels_regionDefaultSuffix => '(по подразбиране)';

  @override
  String get channels_regionRadioDefaultSuffix =>
      '(по подразбиране на радиото)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Това радио изпраща flood без регион в своя регион по подразбиране: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Разпространяваните в този канал съобщения ще се препращат само от повторители в избрания регион.';

  @override
  String get channels_regionEmpty => 'Още няма региони.';

  @override
  String get channels_manageRegions => 'Управление на региони';

  @override
  String get chat_noMessages => 'Няма съобщения.';

  @override
  String get chat_sendMessage => 'Изпратете съобщение';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Изпрати съобщение на $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Изпрати съобщение, за да започнеш.';

  @override
  String get chat_originalMessageNotFound =>
      'Оригиналното съобщение не е намерено';

  @override
  String chat_replyingTo(String name) {
    return 'Отговарям на $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Отговори на $name';
  }

  @override
  String get chat_location => 'Местоположение';

  @override
  String get chat_typeMessage => 'Въведете съобщение...';

  @override
  String get chat_futureTimestampWarning =>
      'Часът на това съобщение е в бъдещето, така че часовникът на подателя може да е грешен. Показано е по реда на получаване.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Съобщението е твърде дълго (макс $maxBytes байта).';
  }

  @override
  String get chat_messageCopied => 'Съобщението е копирано';

  @override
  String get chat_messageDeleted => 'Съобщението е изтрито';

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
  String get chat_retryingMessage => 'Опитваме се отново.';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Моля, изчакайте $seconds секунди преди повторно изпращане';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Опит $current/$max';
  }

  @override
  String get chat_sendGif => 'Изпрати GIF';

  @override
  String get chat_shareMyLocation => 'Споделяне на моето местоположение';

  @override
  String get chat_noRadioLocation => 'Радиото ви няма зададено местоположение';

  @override
  String get chat_removeGif => 'Премахни GIF';

  @override
  String get chat_cancelReply => 'Отмени отговора';

  @override
  String get chat_receivedGif => 'Получен е GIF';

  @override
  String get chat_reply => 'Отговори';

  @override
  String get chat_addReaction => 'Добави Реакция';

  @override
  String get chat_me => 'Аз';

  @override
  String get emojiCategorySmileys => 'Емотикони';

  @override
  String get emojiCategoryGestures => 'Жестове';

  @override
  String get emojiCategoryHearts => 'Сърца';

  @override
  String get emojiCategoryObjects => 'Обекти';

  @override
  String get gifPicker_title => 'Изберете GIF';

  @override
  String get gifPicker_searchHint => 'Търсене на GIF-ове...';

  @override
  String get gifPicker_poweredBy => 'Задвижвано от GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Няма намерени GIF файлове.';

  @override
  String get gifPicker_failedLoad => 'Неуспешно зареждане на GIF файловете';

  @override
  String get gifPicker_failedSearch => 'Неуспешно търсене на GIF-ове';

  @override
  String get gifPicker_noInternet => 'Няма интернет връзка';

  @override
  String get debugLog_appTitle =>
      'Лог на отстраняване на грешки на приложението';

  @override
  String get debugLog_bleTitle => 'Лог за отстраняване на грешки на BLE';

  @override
  String get debugLog_copyLog => 'Копирай лог';

  @override
  String get debugLog_clearLog => 'Изчисти логовете';

  @override
  String get debugLog_copied => 'Логът за отстраняване на грешки е копиран';

  @override
  String get debugLog_bleCopied => 'Копиран лог от BLE';

  @override
  String get debugLog_noEntries => 'Все още няма дебъг логове.';

  @override
  String get debugLog_enableInSettings =>
      'Активирайте отстраняване на грешки в настройките на приложението';

  @override
  String get debugLog_frames => 'Кадри';

  @override
  String get debugLog_rawLogRx => 'Необработен лог-RX';

  @override
  String get debugLog_noBleActivity => 'Няма BLE активност към момента.';

  @override
  String debugFrame_length(int count) {
    return 'Дължина на кадъра: $count байта';
  }

  @override
  String debugFrame_command(String value) {
    return 'Команда: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Кадър на текстово съобщение:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Публичен ключ на получателя: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Време: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Флагове: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Тип текст: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Команден ред (CLI)';

  @override
  String get debugFrame_textTypePlain => 'Обикновен';

  @override
  String debugFrame_text(String text) {
    return '- Текст: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Шестнадесетичен дъмп:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'скока',
      one: 'скок',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Премахни пътя';

  @override
  String get chat_noPathHistoryYet =>
      'Няма история на пътищата още.\nИзпратете съобщение, за да откриете пътища.';

  @override
  String get chat_pathCleared =>
      'Пътят е почистен. Следващото съобщение ще открие маршрута отново.';

  @override
  String get chat_fullPath => 'Пълен път';

  @override
  String get routing_title => 'Маршрутизиране';

  @override
  String get routing_modeAuto => 'Авто';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => 'Ръчно';

  @override
  String get routing_modeAutoHint =>
      'Автоматично избира най-добрия известен път, а когато няма известен път, използва flood.';

  @override
  String get routing_modeFloodHint =>
      'Излъчва през всички повторители. Най-надеждният начин, но изисква повече време в ефира.';

  @override
  String get routing_modeManualHint =>
      'Винаги следва точно пътя, който сте определили.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Текущ маршрут';

  @override
  String get routing_directNoHops => 'Директно - без скокове';

  @override
  String get routing_noPathYet =>
      'Все още няма път. Следващото съобщение ще бъде изпратено чрез flood, докато не бъде открит маршрут.';

  @override
  String get routing_floodBroadcast => 'Предаване през всички повторители';

  @override
  String get routing_editPath => 'Редактирай пътя';

  @override
  String get routing_forgetPath => 'Забрави пътя';

  @override
  String get routing_knownPaths => 'Известни пътища';

  @override
  String get routing_knownPathsHint =>
      'Докоснете път, за да превключите към него.';

  @override
  String get routing_inUse => 'В употреба';

  @override
  String get routing_qualityStrong => 'Силен първи скок';

  @override
  String get routing_qualityGood => 'Добър първи скок';

  @override
  String get routing_qualityFair => 'Приемлив първи скок';

  @override
  String get routing_qualityWorked => 'Работил';

  @override
  String get routing_qualityFlood => 'Чут чрез flood';

  @override
  String get routing_qualityUntested => 'Нетестирано';

  @override
  String routing_lastWorked(String when) {
    return 'последно работил $when';
  }

  @override
  String get routing_neverWorked => 'Никога не е потвърдено';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes доставени, $failures неуспешни';
  }

  @override
  String get routing_floodDelivery => 'Доставка чрез flood';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Създаване на път';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count от 64 скока';
  }

  @override
  String get pathEditor_noHops =>
      'Все още няма добавени скокове. Докоснете повторителите по-долу, за да ги добавите по ред, или запазете без скокове за директно изпращане.';

  @override
  String get pathEditor_addHops => 'Добавете скоковете в посочения ред.';

  @override
  String get pathEditor_searchRepeaters => 'Търсене на повторители';

  @override
  String get pathEditor_advancedHex => 'Разширено: суров шестнадесетичен път';

  @override
  String get pathEditor_hexLabel => 'Шестнадесетични префикси';

  @override
  String get pathEditor_hexHelper =>
      'Два шестнадесетични знака на скок, разделени със запетаи';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Невалидни: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Максимум 64 скока';

  @override
  String get pathEditor_usePath => 'Използвай този маршрут.';

  @override
  String get pathEditor_removeHop => 'Премахни скока';

  @override
  String get pathEditor_unknownHop => 'Неизвестен повторител';

  @override
  String get chat_pathSavedLocally =>
      'Запазено локално. Свържете се за синхронизиране.';

  @override
  String get chat_pathDeviceConfirmed => 'Потвърдено от устройството.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'Все още не е потвърдено от устройството.';

  @override
  String get chat_type => 'Тип';

  @override
  String get chat_path => 'Път';

  @override
  String get chat_viewPathOnMap => 'Покажи пътя на картата';

  @override
  String get chat_publicKey => 'Публичен ключ';

  @override
  String get chat_compressOutgoingMessages =>
      'Компресиране на изходящи съобщения';

  @override
  String get chat_floodForced => 'Flood (принудително)';

  @override
  String get chat_directForced => 'Директно (принудително)';

  @override
  String chat_hopsForced(int count) {
    return '$count скока (принудително)';
  }

  @override
  String get chat_floodAuto => 'Flood (автоматично)';

  @override
  String get chat_direct => 'Директно';

  @override
  String get chat_poiShared => 'Споделена точка на интерес';

  @override
  String chat_unread(int count) {
    return 'Непрочетени: $count';
  }

  @override
  String get chat_markAsUnread => 'Отбелязване като непрочетено';

  @override
  String get chat_newMessages => 'Нови съобщения';

  @override
  String get chat_today => 'Днес';

  @override
  String get chat_yesterday => 'Вчера';

  @override
  String get chat_openLink => 'Отворете връзката?';

  @override
  String get chat_openLinkConfirmation =>
      'Искате ли да отворите тази връзка в браузъра си?';

  @override
  String get chat_open => 'Отвори';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Не можа да се отвори връзката: $url';
  }

  @override
  String get chat_invalidLink => 'Невалиден формат на връзката';

  @override
  String get map_title => 'Карта на възлите';

  @override
  String get map_searchHint => 'Търсене по име или идентификатор на възел';

  @override
  String get map_activity => 'Дейност';

  @override
  String get map_online => 'Онлайн';

  @override
  String get map_recent => 'Скорошни';

  @override
  String get map_stale => 'Остарял';

  @override
  String get map_visible => 'Видими';

  @override
  String get map_hidden => 'Скрит';

  @override
  String get map_centerOnNode => 'Центрирай върху възела';

  @override
  String get map_centerOnMe => 'Центрирай върху моята позиция';

  @override
  String get map_details => 'Подробности';

  @override
  String get map_noGps => 'Без GPS';

  @override
  String get map_noResults => 'Няма съвпадащи възли';

  @override
  String get map_lineOfSight => 'Линия на видимост';

  @override
  String get map_losScreenTitle => 'Линия на видимост';

  @override
  String get map_noNodesWithLocation => 'Няма възли с данни за местоположение.';

  @override
  String get map_noNodesLocationHint =>
      'Няма възли със скорошно местоположение. Разширете филтъра по време или задайте своето местоположение в настройките.';

  @override
  String get map_nodesNeedGps =>
      'Възлите трябва да споделят GPS координатите си,\nза да се появят на картата.';

  @override
  String map_nodesCount(int count) {
    return 'Възли: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Пинове: $count';
  }

  @override
  String get map_chat => 'Чат';

  @override
  String get map_repeater => 'Повторител';

  @override
  String get map_room => 'Стая';

  @override
  String get map_sensor => 'Сензор';

  @override
  String get map_pinDm => 'Пин (DM)';

  @override
  String get map_pinPrivate => 'Пин (личен)';

  @override
  String get map_pinPublic => 'Публичен пин';

  @override
  String get map_lastSeen => 'Последно видян';

  @override
  String get map_disconnectConfirm =>
      'Сигурни ли сте, че искате да прекъснете връзката с това устройство?';

  @override
  String get map_from => 'От';

  @override
  String get map_source => 'Източник';

  @override
  String get map_flags => 'Флагове';

  @override
  String get map_type => 'Тип';

  @override
  String get map_path => 'Път';

  @override
  String get map_location => 'Местоположение';

  @override
  String get map_estLocation => 'Прибл. местоположение';

  @override
  String get map_publicKey => 'Публичен ключ';

  @override
  String get map_publicKeyPrefixHint => 'напр. ab12';

  @override
  String get map_shareMarkerHere => 'Споделете маркер тук';

  @override
  String get map_setAsMyLocation => 'Задай като мое местоположение';

  @override
  String get map_pinLabel => 'Етикет на пина';

  @override
  String get map_label => 'Етикет';

  @override
  String get map_labelUpdateHint =>
      'Ако използвате същия етикет като преди, маркерът ще се обнови за получателите с MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Точка на интерес';

  @override
  String get map_sendToContact => 'Изпрати на контакт';

  @override
  String get map_sendToChannel => 'Изпрати в канала';

  @override
  String get map_noChannelsAvailable => 'Няма налични канали';

  @override
  String get map_publicLocationShare => 'Споделяне на публично местоположение';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Ще споделите местоположение в $channelLabel. Този канал е публичен и всеки с PSK може да го види.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Свържете се с устройство, за да споделяте маркери.';

  @override
  String get map_filterNodes => 'Филтрирай възлите';

  @override
  String get map_nodeTypes => 'Типове възли';

  @override
  String get map_chatNodes => 'Възли на чата';

  @override
  String get map_repeaters => 'Повторители';

  @override
  String get map_otherNodes => 'Други възли';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Припокриване на ключовете на повторителите';

  @override
  String get map_keyPrefix => 'Префикс на ключа';

  @override
  String get map_filterByKeyPrefix => 'Филтрирайте по префикс на ключ';

  @override
  String get map_publicKeyPrefix => 'Префикс на публичния ключ';

  @override
  String get map_markers => 'Маркери';

  @override
  String get map_showSharedMarkers => 'Показвай споделените маркери';

  @override
  String get map_showGuessedLocations =>
      'Показване на предполагаемите местоположения на възлите';

  @override
  String get map_clusterNodes => 'Групирай близките възли';

  @override
  String get map_groupChip => 'Група';

  @override
  String get map_clusterNodesSubtitle =>
      'При отдалечаване близките възли се показват като един кръг с номер';

  @override
  String get map_showDiscoveryContacts => 'Покажи откритите контакти';

  @override
  String get map_guessedLocation => 'Предполагано местоположение';

  @override
  String get map_lastSeenTime => 'Последно видян';

  @override
  String get map_sharedPin => 'Споделен пин';

  @override
  String get map_sharedAt => 'Споделено';

  @override
  String get map_joinRoom => 'Присъедини се към стаята';

  @override
  String get map_manageRepeater => 'Управление на повторителя';

  @override
  String get map_manageServer => 'Управление на сървъра';

  @override
  String get map_tapToAdd =>
      'Докоснете възлите или въведете хеш тук, за да ги добавите към маршрута.';

  @override
  String get map_runTrace => 'Стартирай проследяването на пътя';

  @override
  String get map_runTraceWithReturnPath => 'Върни се по същия път.';

  @override
  String get map_removeLast => 'Премахни последното';

  @override
  String get map_pathTraceCancelled => 'Проследяването на пътя е отменено.';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'Маршрутът трябва да завършва с целевия ретранслатор.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Старт';

  @override
  String get map_wardriveStop => 'Стоп';

  @override
  String get map_wardriveZeroHopDiscovery => 'Откриване без хопове';

  @override
  String get map_wardriveDiscoverySent =>
      'Заявката за wardrive discovery е изпратена.';

  @override
  String get map_wardriveUploadCancelled => 'Качването на wardrive е отменено.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive discovery неуспешно: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Заявки: $requests  Отговори: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Последна заявка: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'GPS на телефона: още не е обновен';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'GPS на телефона: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'GPS на телефона: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Все още няма discovery отговори.';

  @override
  String get map_wardriveDataTooltip => 'Данни на wardrive';

  @override
  String get map_wardriveUploadData => 'Качване на данни';

  @override
  String get map_wardriveManageUploadSites =>
      'Управление на сайтове за качване';

  @override
  String get map_wardriveAutoUpload => 'Автокачване';

  @override
  String get map_wardriveReUpload => 'Качване отново';

  @override
  String get map_wardriveScreenWakelock => 'Задържане на екрана включен';

  @override
  String get map_wardriveExport => 'Експорт';

  @override
  String get map_wardriveImport => 'Импорт';

  @override
  String get map_wardriveAutoDiscovery => 'Авто discovery';

  @override
  String get map_wardriveSecondsSuffix => 's';

  @override
  String get map_wardriveSamplesNoNew => 'Няма нови проби за качване';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Запазени семпли: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Авто discovery: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Запазване на семпъл: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Клетки на покритие: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Детайлност на покритието';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Изберете размера на блоковете за покритие (размер = страна на блока):';

  @override
  String get map_wardriveCoverageRegional => 'Регионално';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 км (точност 4)';

  @override
  String get map_wardriveCoverageCity => 'На ниво град';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 км (точност 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Квартал';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle => '~1,2 км (точност 6)';

  @override
  String get map_wardriveCoverageStreet => 'Ниво улица';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 м (точност 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Ниво сграда';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 м (точност 8)';

  @override
  String get map_wardriveAutoUploadEnabled => 'Автокачването е включено.';

  @override
  String get map_wardriveAutoUploadDisabled => 'Автокачването е изключено.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Няма wardrive семпли за качване.';

  @override
  String get map_wardriveUploadingSamples => 'Качване на семпли...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Качване към $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Пакет $current от $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Изпращане $sent от $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Цел: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Изчакване на връзка';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Връзката е установена, качване';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Данните са качени, сървърът обработва';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Сървърът обработи данните, отговор $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'Времето за качване изтече; маркирано като изпратено за този сайт';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Грешка на сървъра $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Грешка при качване: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Качването на wardrive е неуспешно: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Качването завърши';

  @override
  String get map_wardriveUploadResults => 'Резултати от качването';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return 'Качени семпли: $count';
  }

  @override
  String get map_wardriveSelectUploadSites => 'Изберете сайтове за качване:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Няма настроени сайтове за качване';

  @override
  String get map_wardriveAddSite => 'Добавяне на сайт';

  @override
  String get map_wardriveUploadSitesUpdated =>
      'Сайтовете за качване са обновени.';

  @override
  String get map_wardriveAddUploadSite => 'Добавяне на сайт за качване';

  @override
  String get map_wardriveEditUploadSite => 'Редактиране на сайт за качване';

  @override
  String get map_wardriveNameLabel => 'Име';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Размер на пакет за качване';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Използвайте стойност от $min до $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess =>
      'Третирай таймаута като успех';

  @override
  String get map_wardriveNameRequired => 'Името е задължително';

  @override
  String get map_wardriveNameExists => 'Името вече съществува';

  @override
  String get map_wardriveValidUrlRequired => 'Необходим е валиден URL';

  @override
  String get map_wardriveDeleteSite => 'Изтриване на сайт';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return 'Да се изтрие ли „$name“?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Няма wardrive семпли за експорт.';

  @override
  String get map_wardriveExportShareText => 'wardrive семпли от meshcore-open';

  @override
  String get map_wardriveSamplesExported =>
      'Wardrive семплите са експортирани като JSON файл.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Експортът на wardrive е неуспешен: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Импорт на wardrive семпли';

  @override
  String get map_wardriveImportHint =>
      'Поставете експортирания wardrive JSON тук';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Няма импортирани нови wardrive семпли.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Импортирани wardrive семпли: $count.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Импортът на wardrive е неуспешен: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear =>
      'Няма wardrive семпли за изчистване.';

  @override
  String get map_wardriveClearSamplesTitle =>
      'Да се изчистят ли wardrive семплите?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Това ще изтрие $count запазени семпли от устройството.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive семплите са изчистени.';

  @override
  String get map_wardriveRepNoLocation =>
      'Местоположението на ретранслатора не е предоставено';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Изчакайте $seconds секунди преди нов опит';
  }

  @override
  String get map_wardriveFollowMe => 'Следвай ме';

  @override
  String get map_wardriveDeleteBlock => 'Изтриване на блока';

  @override
  String get map_wardriveInBackground => 'Работа във фонов режим';

  @override
  String get map_wardriveContinuousGPS => 'Непрекъснато GPS местоположение';

  @override
  String get map_wardriveShowRepeaterCoverage =>
      'Показване на блоковете за покритие';

  @override
  String get map_wardriveHideRepeaterCoverage =>
      'Скриване на блоковете за покритие';

  @override
  String get mapCache_title => 'Кеш на офлайн карти';

  @override
  String get mapCache_selectAreaFirst => 'Първо изберете област за кеширане';

  @override
  String get mapCache_noTilesToDownload =>
      'Няма плочки за изтегляне за тази област.';

  @override
  String get mapCache_downloadTilesTitle => 'Изтегли плочки';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Изтегли $count плочки за офлайн употреба?';
  }

  @override
  String get mapCache_downloadAction => 'Изтегли';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Кеширани $count плочки';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Запазени $downloaded плочки ($failed неуспешни)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Изчисти офлайн кеша';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Премахнете всички кеширани плочки на картата?';

  @override
  String get mapCache_offlineCacheCleared => 'Офлайн кешът е изчистен.';

  @override
  String get mapCache_noAreaSelected => 'Няма избрана област';

  @override
  String get mapCache_cacheArea => 'Област с кеш';

  @override
  String get mapCache_useCurrentView => 'Използвайте текущия изглед';

  @override
  String get mapCache_zoomRange => 'Обхват на увеличението';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Очаквани плочки: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Изтеглено $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Изтегли плочките';

  @override
  String get mapCache_clearCacheButton => 'Изчисти кеша';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Неуспешни изтегляния: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Кеширани плочки';

  @override
  String get mapCache_cachedTileSummaryLabel =>
      'Обобщение за кешираните плочки';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Масовото офлайн изтегляне е изключено за $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Масовото офлайн изтегляне за $source е изключено в конфигурацията на приложението.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Източник: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Кеширани плочки за източника: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Кеширани в избраната област/мащаб: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Приблизителен размер на кеша: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'Север $north, Юг $south, Изток $east, Запад $west';
  }

  @override
  String get time_justNow => 'Току-що';

  @override
  String time_minutesAgo(int minutes) {
    return 'Преди $minutes минути';
  }

  @override
  String time_hoursAgo(int hours) {
    return 'Преди $hours часа';
  }

  @override
  String time_daysAgo(int days) {
    return 'Преди $days дни';
  }

  @override
  String get time_hour => 'час';

  @override
  String get time_hours => 'часа';

  @override
  String get time_day => 'ден';

  @override
  String get time_days => 'дни';

  @override
  String get time_week => 'седмица';

  @override
  String get time_weeks => 'седмици';

  @override
  String get time_month => 'месец';

  @override
  String get time_months => 'месеца';

  @override
  String get time_minutes => 'минути';

  @override
  String get time_allTime => 'За цялото време';

  @override
  String get dialog_disconnect => 'Прекъсни';

  @override
  String get dialog_disconnectConfirm =>
      'Сигурни ли сте, че искате да прекъснете връзката с това устройство?';

  @override
  String get login_repeaterLogin => 'Вход за повторител';

  @override
  String get login_roomLogin => 'Вход в сървъра за стая';

  @override
  String get login_password => 'Парола';

  @override
  String get login_enterPassword => 'Въведете парола';

  @override
  String get login_showPassword => 'Покажи паролата';

  @override
  String get login_hidePassword => 'Скрий паролата';

  @override
  String get login_savePassword => 'Запази паролата';

  @override
  String get login_savePasswordSubtitle =>
      'Паролата ще бъде съхранена сигурно на това устройство.';

  @override
  String get login_repeaterDescription =>
      'Администраторската парола дава достъп до настройките и CLI. Парола за гост (или празно поле) позволява само преглед на състоянието.';

  @override
  String get login_roomDescription =>
      'Въведете паролата на стаята за достъп като гост или администратор.';

  @override
  String get login_advanced => 'Разширени';

  @override
  String get login_routing => 'Маршрутизиране';

  @override
  String get login_routingMode => 'Режим на маршрутизиране';

  @override
  String get login_autoUseSavedPath => 'Автоматично (използвай запазения път)';

  @override
  String get login_forceFloodMode => 'Принудителен режим flood';

  @override
  String get login_managePaths => 'Управление на пътищата';

  @override
  String get login_login => 'Вход';

  @override
  String login_attempt(int current, int max) {
    return 'Опит $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Входът не беше успешен: $error';
  }

  @override
  String get login_failedMessage =>
      'Входът не беше успешен. Или паролата е грешна, или повторителят е недостъпен.';

  @override
  String get common_reload => 'Презареди';

  @override
  String get common_clearSearch => 'Изчисти търсенето';

  @override
  String get path_currentPathLabel => 'Текущ път';

  @override
  String get path_noRepeatersFound =>
      'Няма намерени повторители или сървъри за стаи.';

  @override
  String get repeater_management => 'Управление на повторители';

  @override
  String get room_management => 'Управление на сървъра за стая';

  @override
  String get repeater_guest => 'Информация за повторителя';

  @override
  String get room_guest => 'Информация за сървъра на стаята';

  @override
  String get repeater_managementTools => 'Инструменти за управление';

  @override
  String get repeater_guestTools => 'Инструменти за гости';

  @override
  String get repeater_roleAdmin => 'Администратор';

  @override
  String get repeater_roleGuest => 'Гост';

  @override
  String get repeater_status => 'Статус';

  @override
  String get repeater_statusSubtitle =>
      'Прегледайте статуса, статистиката и съседните устройства.';

  @override
  String get repeater_telemetry => 'Телеметрия';

  @override
  String get repeater_telemetrySubtitle =>
      'Прегледайте телеметрията на сензорите и системните статистики';

  @override
  String get repeater_cli => 'Команден ред (CLI)';

  @override
  String get repeater_cliSubtitle => 'Изпрати команди към ретранслатора';

  @override
  String get repeater_neighbors => 'Съседи';

  @override
  String get repeater_neighborsSubtitle =>
      'Преглед на съседни възли с нулев скок.';

  @override
  String get repeater_settings => 'Настройки';

  @override
  String get repeater_settingsSubtitle =>
      'Конфигурирайте параметрите на повторителя';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Синхронизиране на часовника след влизане';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Автоматично изпращане на \"clock sync\" след успешно влизане';

  @override
  String get repeater_statusTitle => 'Статус на повторителя';

  @override
  String get repeater_routingMode => 'Режим на маршрутизиране';

  @override
  String get repeater_refresh => 'Презареди';

  @override
  String get repeater_statusRequestTimeout =>
      'Времето за изчакване на заявката за статус изтече.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Грешка при зареждане на статуса: $error';
  }

  @override
  String get repeater_systemInformation => 'Информация за системата';

  @override
  String get repeater_battery => 'Батерия';

  @override
  String get repeater_clockAtLogin => 'Часовник (при влизане)';

  @override
  String get repeater_uptime => 'Време на работа';

  @override
  String get repeater_queueLength => 'Дължина на опашката';

  @override
  String get repeater_debugFlags => 'Флагове за отстраняване на грешки';

  @override
  String get repeater_radioStatistics => 'Статистика на радиостанциите';

  @override
  String get repeater_lastRssi => 'Последна RSSI';

  @override
  String get repeater_lastSnr => 'Последна SNR';

  @override
  String get repeater_noiseFloor => 'Ниво на шум';

  @override
  String get repeater_txAirtime => 'TX време в ефир';

  @override
  String get repeater_rxAirtime => 'RX време в ефир';

  @override
  String get repeater_chanUtil => 'Използване на канала';

  @override
  String get repeater_packetStatistics => 'Статистика на пакетите';

  @override
  String get repeater_sent => 'Изпратено';

  @override
  String get repeater_received => 'Получено';

  @override
  String get repeater_duplicates => 'Дубликати';

  @override
  String get repeater_packetErrors => 'Грешки в пакетите';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days дни $hoursч $minutesм $secondsс';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Общо: $total, Flood: $flood, Директни: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Общо: $total, Flood: $flood, Директни: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Директни: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Общо: $total';
  }

  @override
  String get repeater_settingsTitle => 'Настройки на повторителя';

  @override
  String get repeater_basicSettings => 'Основни настройки';

  @override
  String get repeater_repeaterName => 'Име на повторителя';

  @override
  String get repeater_repeaterNameHelper => 'Показвано име на този повторител';

  @override
  String get repeater_adminPassword => 'Парола на администратора';

  @override
  String get repeater_adminPasswordHelper => 'Парола за пълен достъп';

  @override
  String get repeater_guestPassword => 'Парола на гост';

  @override
  String get repeater_guestPasswordHelper => 'Парола за достъп само за четене';

  @override
  String get repeater_radioSettings => 'Настройки на радиостанцията';

  @override
  String get repeater_frequencyMhz => 'Честота (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX мощност';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Ширина на честотния спектър';

  @override
  String get repeater_spreadingFactor => 'Фактор на разпространение';

  @override
  String get repeater_codingRate => 'Скорост на кодиране';

  @override
  String get repeater_locationSettings => 'Настройки на местоположението';

  @override
  String get repeater_latitude => 'Ширина';

  @override
  String get repeater_latitudeHelper => 'Десетични градуси (напр. 37.7749)';

  @override
  String get repeater_longitude => 'Дължина';

  @override
  String get repeater_longitudeHelper =>
      'Градуси с десетични знаци (напр. -122.4194)';

  @override
  String get repeater_features => 'Характеристики';

  @override
  String get repeater_packetForwarding => 'Пренасочване на пакети';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Активирайте повторителя, за да препраща пакети.';

  @override
  String get repeater_guestAccess => 'Достъп за гости';

  @override
  String get repeater_guestAccessSubtitle => 'Разрешете само четене за гости';

  @override
  String get repeater_privacyMode => 'Режим на поверителност';

  @override
  String get repeater_privacyModeSubtitle =>
      'Скриване на име/местоположение в advert пакетите';

  @override
  String get repeater_advertisementSettings => 'Настройки за advert';

  @override
  String get repeater_localAdvertInterval =>
      'Интервал за изпращане на локален advert';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes минути';
  }

  @override
  String get repeater_floodAdvertInterval =>
      'Интервал за изпращане на flood advert';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours часа';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Интервал за изпращане на криптиран advert';

  @override
  String get repeater_dangerZone => 'Опасна зона';

  @override
  String get repeater_rebootRepeater => 'Рестартирай повторителя';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Рестартира повторителя.';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Сигурни ли сте, че искате да рестартирате този повторител?';

  @override
  String get repeater_regenerateIdentityKey =>
      'Генерирай нов идентификационен ключ';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Генерирай нова двойка публичен/частен ключ';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Това ще генерира нова идентичност за повторителя. Продължете?';

  @override
  String get repeater_eraseFileSystem => 'Изтрий файловата система';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Форматирай файловата система на повторителя';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'ВНИМАНИЕ: Това ще изтрие всички данни от повторителя. Това не може да бъде отменено!';

  @override
  String get repeater_eraseSerialOnly =>
      'Изтриването е достъпно само през серийния терминал.';

  @override
  String repeater_commandSent(String command) {
    return 'Командата е изпратена: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Грешка при изпращане на командата: $error';
  }

  @override
  String get repeater_confirm => 'Потвърди';

  @override
  String get repeater_settingsSaved => 'Настройките са запазени успешно.';

  @override
  String get repeater_rxGain => 'Увеличено RX усилване';

  @override
  String get repeater_rxGainHelper =>
      'По-висока чувствителност, по-голям ток (само за SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Обнови RX усилването';

  @override
  String get repeater_multiAcks => 'Множество потвърждения';

  @override
  String get repeater_multiAcksSubtitle =>
      'Потвърждавай съобщенията по няколко пътя за по-добра доставка.';

  @override
  String get repeater_refreshMultiAcks => 'Обнови множествените ACK';

  @override
  String get repeater_networkHealth => 'Състояние на мрежата';

  @override
  String get repeater_loopDetect => 'Откриване на цикли';

  @override
  String get repeater_loopDetectHelper =>
      'Отхвърляне на flood пакети, които изглеждат като цикли в маршрутизацията';

  @override
  String get repeater_loopDetectOff => 'Изключено';

  @override
  String get repeater_loopDetectMinimal => 'Минимален';

  @override
  String get repeater_loopDetectModerate => 'Умерен';

  @override
  String get repeater_loopDetectStrict => 'Строг';

  @override
  String get repeater_dutyCycle => 'Работен цикъл';

  @override
  String get repeater_dutyCycleHelper =>
      'Максимален процент на използване на времето в ефир';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Информация за оператора';

  @override
  String get repeater_ownerInfoHelper =>
      'Публични метаданни за този повторител';

  @override
  String get repeater_refreshOwnerInfo => 'Обновете информацията за оператора';

  @override
  String get repeater_floodMax => 'Максимален брой хопове при flood';

  @override
  String get repeater_floodMaxHelper =>
      'Максимален брой хопове, които един flood пакет може да измине (0-64)';

  @override
  String get repeater_advancedSettings => 'Разширени настройки';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Фини настройки за опитни оператори';

  @override
  String get repeater_pathHashMode => 'Режим за хеширане на пътища';

  @override
  String get repeater_pathHashModeHelper =>
      'Размер на идентификатора на този повторител в маршрутите на анонсите, които изпраща: 1 байт (256 идентификатора, до 64 скока), 2 байта (65 хиляди идентификатора, до 32 скока), 3 байта (16 милиона идентификатора, до 21 скока). Не влияе на препредаването: повторителите с v1.14 или по-нова препредават всички размери, но по-старият фърмуер отхвърля пакети с 2- или 3-байтови идентификатори.';

  @override
  String get repeater_keySettings => 'Смяна на ключовете на възела';

  @override
  String get repeater_keySettingsSubtitle =>
      'Смяна на двойката публичен/частен ключ';

  @override
  String get repeater_prvKey => 'Частен ключ';

  @override
  String get repeater_prvKeyHelper =>
      'Нов частен ключ — шестнадесетичен низ от 128 знака.';

  @override
  String get repeater_generatePrvKey => 'Генериране на случайна двойка ключове';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Прекъсване на търсенето на двойка ключове';

  @override
  String get repeater_pubKey => 'Публичен ключ';

  @override
  String get repeater_pubKeyHelper =>
      'Това е публичният ключ, който съответства на генерирания частен ключ. Той не може да се зададе директно.';

  @override
  String get repeater_pubKeyPrefix => 'Желан префикс';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Търсене на публичен ключ, който започва с тези шестнадесетични знаци. Очакван брой опити: $tries.';
  }

  @override
  String get repeater_txDelay => 'Забавяне на Flood TX';

  @override
  String get repeater_txDelayHelper =>
      'Интервал между препредаванията при flood трафик като множител на времето в ефир на пакета (0-2, по подразбиране 0.5). По-висока стойност означава по-малко сблъсъци, но по-бавна доставка.';

  @override
  String get repeater_directTxDelay => 'Забавяне на директното предаване';

  @override
  String get repeater_directTxDelayHelper =>
      'Интервал между препредаванията при директен (не flood) трафик като множител на времето в ефир на пакета (0-2, по подразбиране 0.3).';

  @override
  String get repeater_intThresh => 'Праг на смущенията';

  @override
  String get repeater_intThreshHelper =>
      'Праг, подаван към калибрирането на нивото на шума на радиото, така че то да отхвърля смущения над това ниво. 0 – изключва; увеличавайте само ако забележите грешки при приемане (RX) в шумна честотна лента.';

  @override
  String get repeater_agcResetInterval => 'Интервал за нулиране на AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Колко често да се нулира автоматичното регулиране на усилването на радиото, за да се възстанови от блокирано състояние на усилването. В секунди, закръглено надолу до кратно на 4. 0 изключва периодичното нулиране.';

  @override
  String get repeater_actionsTitle => 'Действия';

  @override
  String get repeater_sendAdvert => 'Изпрати flood advert';

  @override
  String get repeater_sendAdvertSubtitle => 'Излъчи flood advert през мрежата';

  @override
  String get repeater_sendAdvertZeroHop => 'Изпрати zero-hop advert';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Излъчи advert само на един хоп (без препредаване)';

  @override
  String get repeater_clockSync => 'Синхронизирай часовника сега';

  @override
  String get repeater_clockSyncSubtitle =>
      'Изпрати времето на телефона към повторителя';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action успешно';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action не успя: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Настройките са запазени - рестартирайте повторителя, за да ги приложите.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Някои настройки не успяха: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Грешка при запазване на настройките: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Обнови основните настройки';

  @override
  String get repeater_refreshRadioSettings => 'Обнови настройките на радиото';

  @override
  String get repeater_refreshTxPower => 'Обнови TX мощността';

  @override
  String get repeater_refreshPacketForwarding =>
      'Обнови препращането на пакети';

  @override
  String get repeater_refreshGuestAccess => 'Обнови достъпа за гости';

  @override
  String get repeater_refreshPrivacyMode => 'Обнови режима на поверителност';

  @override
  String get repeater_refreshAll => 'Обнови всички';

  @override
  String get repeater_settingsNotLoaded =>
      'Настройките още не са заредени от този повторител.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Някои настройки не можаха да бъдат заредени. Използвайте бутоните за опресняване, за да опитате отново.';

  @override
  String repeater_refreshed(String label) {
    return '$label е обновено';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Грешка при обновяване на $label';
  }

  @override
  String get repeater_cliTitle => 'CLI на повторителя';

  @override
  String get repeater_debugNextCommand =>
      'Отстраняване на грешки при следващата команда';

  @override
  String get repeater_commandHelp => 'Помощ';

  @override
  String get repeater_clearHistory => 'Изчисти историята';

  @override
  String get repeater_noCommandsSent => 'Няма изпратени команди засега.';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Въведете команда по-долу или използвайте бързи команди';

  @override
  String get repeater_enterCommandHint => 'Въведете команда...';

  @override
  String get repeater_previousCommand => 'Предишна команда';

  @override
  String get repeater_nextCommand => 'Следваща команда';

  @override
  String get repeater_enterCommandFirst => 'Въведете първо команда.';

  @override
  String get repeater_cliCommandFrameTitle => 'Кадър на CLI команда';

  @override
  String repeater_cliCommandError(String error) {
    return 'Грешка: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Вземи име';

  @override
  String get repeater_cliQuickGetRadio => 'Вземи радио';

  @override
  String get repeater_cliQuickGetTx => 'Вземи TX';

  @override
  String get repeater_cliQuickNeighbors => 'Съседи';

  @override
  String get repeater_cliQuickVersion => 'Версия';

  @override
  String get repeater_cliQuickAdvertise => 'Изпрати advert';

  @override
  String get repeater_cliQuickClock => 'Часовник';

  @override
  String get repeater_cliQuickClockSync => 'Синхронизация на часовника';

  @override
  String get repeater_cliQuickDiscovery => 'Открий Съседи';

  @override
  String get repeater_cliHelpAdvert => 'Изпраща advert пакет';

  @override
  String get repeater_cliHelpReboot =>
      'Рестартира устройството. (Забележка, може да получите \'Timeout\', което е нормално)';

  @override
  String get repeater_cliHelpClock =>
      'Показва текущото време според часовника на устройството.';

  @override
  String get repeater_cliHelpPassword =>
      'Задава се нова администраторска парола за устройството.';

  @override
  String get repeater_cliHelpVersion =>
      'Показва версията на устройството и датата на компилация на фърмуера.';

  @override
  String get repeater_cliHelpClearStats =>
      'Нулира различни броячи на статистиката.';

  @override
  String get repeater_cliHelpSetAf => 'Задава коефициента на времето в ефир.';

  @override
  String get repeater_cliHelpSetTx =>
      'Задава мощността на предаване на LoRa в dBm (изисква рестарт).';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Активира или деактивира ролята на репитера за този възел.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Сървър за стая) Ако е \'on\', влизането с празна парола ще бъде разрешено, но няма да може да се публикува в стаята (само четене).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Задава максималния брой хопове на входящ flood пакет (ако >= max, пакетът не се препредава)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Задава праг на интерференцията (в dB). По подразбиране е 14. Задайте на 0, за да деактивирате откриването на интерференция на каналите.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Задава интервала за рестартиране на Автоматичния контролер за усилване. Задайте на 0, за да го деактивирате.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Активира или деактивира функцията \'двойни ACKs\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Задава интервала на таймера в минути за изпращане на локален (zero-hop) advert пакет. Задайте 0, за да го изключите.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Задава интервала на таймера в часове за изпращане на flood advert пакет. Задайте 0, за да го изключите.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Задава/обновява паролата на гост. (за повторители, гостите могат да изпращат заявката \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName =>
      'Задава името, което се изпраща в advert.';

  @override
  String get repeater_cliHelpSetLat =>
      'Задава географската ширина, изпращана в advert за картата (десетични градуси).';

  @override
  String get repeater_cliHelpSetLon =>
      'Задава географската дължина, изпращана в advert за картата (десетични градуси).';

  @override
  String get repeater_cliHelpSetRadio =>
      'Задава напълно нови радио параметри и ги запазва в предпочитанията. Изисква команда \"reboot\", за да бъдат приложени.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Задава (експериментална) основа (трябва да е > 1, за да има ефект) за прилагане на леко забавяне на получените пакети въз основа на силата на сигнала/оценката. Задайте 0, за да го изключите.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Задава коефициент, който се умножава по времето в ефир на пакет в режим flood и се използва със система от случайни слотове, за да се забави препредаването му (за да се намали вероятността от сблъсъци).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Същото като txdelay, но за прилагане на случайно забавяне при препращането на пакети в директен режим.';

  @override
  String get repeater_cliHelpSetBridgeEnabled =>
      'Активиране/Деактивиране на мост.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Задайте забавяне преди преизпращане на пакети.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Изберете дали мостът ще препредава получените или изпратените пакети.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Задайте скоростта на предаване за RS232 мостовете.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Задайте тайна за мостовете на EspNow.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Задава персонализиран коефициент за коригиране на отчетеното напрежение на батерията (поддържа се само на някои платки).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Задава временни радио параметри за посочения брой минути, връщайки се към оригиналните радио параметри след това. (не се запазва в предпочитанията).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Променя ACL. Премахва съответстващия запис (по префикс на pubkey), ако \"permissions\" е нула. Добавя нов запис, ако pubkey-hex е с пълна дължина и не е в ACL. Актуализира запис, съответстващ на префикса на pubkey. Битовете за разрешения варират според ролята на фърмуера, но долните 2 бита са: 0 (Гост), 1 (Само четене), 2 (Четене и писане), 3 (Администратор).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Получава типа на моста: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Започва записване на пакети във файловата система.';

  @override
  String get repeater_cliHelpLogStop =>
      'Спира записването на пакети във файловата система.';

  @override
  String get repeater_cliHelpLogErase =>
      'Изтрива логовете на пакетите от файловата система.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Показва списък с други повторители, чути чрез zero-hop advert пакети. Всеки ред е id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Премахва първия съвпадащ запис (по префикс на pubkey (hex)) от списъка със съседи.';

  @override
  String get repeater_cliHelpRegion =>
      '(само през серийния порт) Изброява всички дефинирани региони и текущите разрешения за flood.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'Забележка: това е специално многокомандно извикване. Всяка следваща команда е име на регион (отстъпен с интервали, за да се покаже йерархията, с минимум един интервал). Завършва се чрез изпращане на празен ред/команда.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Търси регион с даден префикс на име (или \"*\" за глобалния обхват). Отговаря с \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Добавя или актуализира дефиниция на регион с дадено име.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Премахва дефиниция на регион с дадено име. (трябва да съвпада точно и да няма подрегиони)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Задава разрешение \'Flood\' за посочената област. (\'*\' за глобалния/стария обхват)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Премахва разрешението \"F\" за посочената област. (ЗАБЕЛЕЖКА: в момента не се препоръчва да се използва на глобално/старо ниво!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Отговаря с текущия \'home\' регион. (Все още не се прилага никъде, запазено за бъдещето.)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Задава \'home\' региона.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Запазва списъка/картата с региони в съхранение.';

  @override
  String get repeater_cliHelpGps =>
      'Показва статуса на GPS. Когато GPS е изключен, отговаря само с \"off\", ако е включен отговаря с \"on\", статус, fix, брой на сателити.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Включва/Изключва GPS захранването.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Синхронизира времето на възела с GPS часовника.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Задава позицията на възела по GPS координатите и запазва предпочитанията.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Показва настройката за местоположение в advert на възела:\n- none: местоположението не се включва в advert пакетите\n- share: споделя се GPS местоположението (от SensorManager)\n- prefs: в advert се изпраща местоположението, записано в настройките';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Задава настройката за местоположение в advert.';

  @override
  String get repeater_commandsListTitle => 'Списък с команди';

  @override
  String get repeater_commandsListNote =>
      'ЗАБЕЛЕЖКА: за различните команди \"set ...\", също така съществува команда \"get ...\".';

  @override
  String get repeater_general => 'Общи';

  @override
  String get repeater_settingsCategory => 'Настройки';

  @override
  String get repeater_bridge => 'Мост';

  @override
  String get repeater_logging => 'Логване';

  @override
  String get repeater_neighborsRepeaterOnly => 'Съседи (само за повторители)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Управление на региони (само за повторители)';

  @override
  String get repeater_regionNote =>
      'Регионните команди са въведени, за да управляват дефинициите и разрешенията на регионите.';

  @override
  String get repeater_gpsManagement => 'Управление на GPS';

  @override
  String get repeater_gpsNote =>
      'GPS командата е въведена, за да управлява теми, свързани с местоположението.';

  @override
  String get repeater_getCategory => 'Получете стойности';

  @override
  String get repeater_powerMgmt => 'Управление на енергията';

  @override
  String get repeater_sensors => 'Датчици';

  @override
  String get repeater_cliHelpPowerOff =>
      'Изключва устройството. (не се очаква отговор)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Нулира часовника до известна епоха и рестартира устройството.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Изпраща zero-hop advert (само до непосредствените съседи).';

  @override
  String get repeater_cliHelpStartOta =>
      'Стартира актуализация на фърмуера по въздуха на поддържаните платки.';

  @override
  String get repeater_cliHelpTime =>
      'Задава времето на устройството към зададените секунди от началото на Unix ерата. Времето не може да се върне назад.';

  @override
  String get repeater_cliHelpBoard =>
      'Показва производителя на платката / идентификатора на хардуера.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Изпраща заявка за откриване на съседни възли. (Само за устройства тип репитер)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Показва дали режимът за пестене на енергия е активиран или деактивиран.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Активира или деактивира режима за пестене на енергия (ако е поддържан).';

  @override
  String get repeater_cliHelpErase =>
      '(Само през серийния порт) Форматира файловата система на устройството. Изтрива всички настройки и контакти.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Задава максимално допустимия процент на използване на времето за предаване (от 1 до 100 процента). Вътрешно коригира фактора за времето на предаване.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Заменя частния ключ за идентичност на устройството. За прилагане е необходим рестарт. Генерира нов публичен ключ.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Само за SX126x) Превключва увеличеното усилване при приемане (RX gain) за по-добра чувствителност при по-висока консумация на ток.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Задава низа с данни за връзка със собственика, който се включва в advert пакетите. Използвайте \'|\' за нов ред.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Задава режима на хеширане на пътя: колко байта от хеша на всеки скок влизат в пътя на flood пакетите, които изпраща този възел. 0 = 1 байт, 1 = 2 байта, 2 = 3 байта.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Задава чувствителността за откриване на цикли в маршрутизацията: off, minimal, moderate или strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Само през серийния порт) Бързо задава само честотата. Необходим е рестарт. За пълните радио параметри е за предпочитане \"set radio\".';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Само за моста ESPNow) Определя WiFi канала (от 1 до 14), използван от моста.';

  @override
  String get repeater_cliHelpGetName => 'Показва зададеното име на възела.';

  @override
  String get repeater_cliHelpGetRole =>
      'Показва ролята на фърмуера (например повторител, сървър на стая и т.н.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Показва публичния ключ на устройството.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Само през серийния порт) Показва частния ключ на устройството. Трябва да се третира като тайна.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Показва дали функцията за пренасочване на пакети (ролята на повторителя) е активирана или деактивирана.';

  @override
  String get repeater_cliHelpGetTx => 'Показва текущата мощност на TX в dBm.';

  @override
  String get repeater_cliHelpGetFreq => 'Показва зададената честота в MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Показва пълните радио параметри: честота, ширина на честотния обхват, фактор на разпространение, скорост на кодиране.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Само за SX126x) Показва състоянието на увеличеното RX усилване.';

  @override
  String get repeater_cliHelpGetAf =>
      'Показва текущия коефициент на времето в ефир.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Показва текущия допустим цикъл на работа като процент.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Показва прага на интерференцията на канала в децибели (dB).';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Показва интервала за рестартиране на AGC в секунди.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Показва дали режимът \"двоен ACK\" е активиран (1) или деактивиран (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Показва дали е разрешено само четене за гостите.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Показва интервала за изпращане на локален advert в минути.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Показва интервала за изпращане на flood advert в часове.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Показва зададената парола за гост.';

  @override
  String get repeater_cliHelpGetLat => 'Показва зададената географска ширина.';

  @override
  String get repeater_cliHelpGetLon => 'Показва зададената географска дължина.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Показва базовата стойност на rxdelay.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Показва коефициента txdelay в режим flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Показва коефициента txdelay в директен режим.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Показва максималния брой хопове при flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Показва информацията за контакт на собственика.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Показва режима на хеширане на пътя (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Показва чувствителността към откриване на цикли.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Само през серийния порт) Изброява записите за контрол на достъпа в повторителя.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Показва дали мостът е активиран.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Показва забавянето на моста в милисекунди.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Показва дали мостът записва RX или TX пакети.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Само за мост RS232) Показва скоростта на предаване на данните на моста.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Само за моста ESPNow) Показва канала на WiFi на моста.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Само за моста ESPNow) Показва споделения секрет на моста.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Само за NRF52) Показва версията на зареждащия софтуер.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Показва множителя на аналогово-цифровия преобразувател (мащабиране на напрежението от батерията).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Съобщава дали платката поддържа управление на захранването.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Показва текущия източник на захранване: външен или батерия.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Показва най-скорошните причини за рестартиране и изключване.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Показва напрежението на батерията при стартиране, измерено в миливолта (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Чете персонализирана настройка на сензор по ключ.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Създава персонализирана настройка за сензор.';

  @override
  String get repeater_cliHelpSensorList =>
      'Показва всички настройки на потребителските сензори, разделени на страници, започвайки от опционален индекс.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Показва текущия обхват на региона по подразбиране.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Задава обхвата на региона по подразбиране. Използвайте \"<null>\", за да го изчистите.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Изброява регионите, в които е разрешен flood трафик.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Изброява регионите, в които е забранен flood трафик.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Само през серийния порт) Показва статистически данни на ниво пакет.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Само през серийния порт) Показва радиостатистика.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Само през серийния порт) Показва статистиката на ядрото на фърмуера.';

  @override
  String get telemetry_receivedData => 'Получени телеметрични данни';

  @override
  String get telemetry_requestTimeout =>
      'Времето за изчакване на заявката за телеметрия изтече.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Грешка при зареждане на телеметрията: $error';
  }

  @override
  String get telemetry_noData => 'Няма налични данни за телеметрията.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Канал $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Батерия';

  @override
  String get telemetry_voltageLabel => 'Напрежение';

  @override
  String get telemetry_mcuTemperatureLabel => 'Температура на MCU';

  @override
  String get telemetry_temperatureLabel => 'Температура';

  @override
  String get telemetry_currentLabel => 'Ток';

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
  String get telemetry_digitalInputLabel => 'Цифров вход';

  @override
  String get telemetry_digitalOutputLabel => 'Цифров изход';

  @override
  String get telemetry_analogInputLabel => 'Аналогов вход';

  @override
  String get telemetry_analogOutputLabel => 'Аналогов изход';

  @override
  String get telemetry_genericLabel => 'Общ сензор';

  @override
  String get telemetry_luminosityLabel => 'Осветеност';

  @override
  String get telemetry_presenceLabel => 'Присъствие';

  @override
  String get telemetry_humidityLabel => 'Влажност';

  @override
  String get telemetry_accelerometerLabel => 'Акселерометър';

  @override
  String get telemetry_pressureLabel => 'Налягане';

  @override
  String get telemetry_altitudeLabel => 'Надморска височина';

  @override
  String get telemetry_frequencyLabel => 'Честота';

  @override
  String get telemetry_percentageLabel => 'Процент';

  @override
  String get telemetry_concentrationLabel => 'Концентрация';

  @override
  String get telemetry_powerLabel => 'Мощност';

  @override
  String get telemetry_calculatedPowerLabel => 'Изчислена мощност (U × I)';

  @override
  String get telemetry_distanceLabel => 'Разстояние';

  @override
  String get telemetry_energyLabel => 'Енергия';

  @override
  String get telemetry_directionLabel => 'Посока';

  @override
  String get telemetry_timeLabel => 'Време';

  @override
  String get telemetry_gyrometerLabel => 'Жироскоп';

  @override
  String get telemetry_colourLabel => 'Цвят';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Превключвател';

  @override
  String get telemetry_polylineLabel => 'Полилиния';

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
  String get telemetry_autoFetchQuantity => 'Брой заявки';

  @override
  String get telemetry_error => 'Неуспешно получаване на данни';

  @override
  String get neighbors_receivedData => 'Получени данни за съседи';

  @override
  String get neighbors_requestTimedOut =>
      'Времето за изчакване на заявката за съседи изтече.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Грешка при зареждане на съседи: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Съседи на повторителя';

  @override
  String get neighbors_noData => 'Няма налични данни за съседи.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Неизвестна $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Чут преди $time';
  }

  @override
  String get channelPath_title => 'Път на пакета';

  @override
  String get channelPath_viewMap => 'Преглед на картата';

  @override
  String get channelPath_otherObservedPaths => 'Други Наблюдавани Пътища';

  @override
  String get channelPath_repeaterHops => 'Скокове през повторители';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Увеличен таймаут за проследяване на маршрута (10 с × хопове)';

  @override
  String get channelPath_noHopDetails =>
      'За този пакет няма данни за скоковете.';

  @override
  String get channelPath_messageDetails => 'Подробности на съобщението';

  @override
  String get channelPath_senderLabel => 'Изпращач';

  @override
  String get channelPath_timeLabel => 'Време на получаване/създаване';

  @override
  String get channelPath_repeatsLabel => 'Повторения';

  @override
  String channelPath_pathLabel(int index) {
    return 'Път $index';
  }

  @override
  String get channelPath_observedLabel => 'Наблюдавано';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Наблюдаван път $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Няма данни за местоположение.';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Неизвестно';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Директно';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 от $total скока';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed от $total скока';
  }

  @override
  String get channelPath_mapTitle => 'Карта на пътя';

  @override
  String get channelPath_noRepeaterLocations =>
      'Няма налични местоположения на повторителите за този път.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Път $index (Основен)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Път';

  @override
  String get channelPath_observedPathHeader => 'Наблюдаван път';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Няма налични данни за скоковете на този пакет.';

  @override
  String get channelPath_unknownRepeater => 'Неизвестен повторител';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Изчакване за предаване по радио, сек';

  @override
  String get community_title => 'Общност';

  @override
  String get community_create => 'Създай общност';

  @override
  String get community_createDesc =>
      'Създайте нова общност и я споделете чрез QR код.';

  @override
  String get community_join => 'Присъедини се';

  @override
  String get community_joinTitle => 'Присъедини се към общността';

  @override
  String community_joinConfirmation(String name) {
    return 'Искате ли да се присъедините към общността \"$name\"?';
  }

  @override
  String get community_scanQr => 'Сканирайте QR кода на общността';

  @override
  String get community_scanInstructions =>
      'Насочете камерата към QR код на общността';

  @override
  String get community_showQr => 'Покажи QR код';

  @override
  String get community_publicChannel => 'Публичен канал на общността';

  @override
  String get community_hashtagChannel => 'Хаштаг на общността';

  @override
  String get community_name => 'Име на общността';

  @override
  String get community_enterName => 'Въведете име на общността';

  @override
  String community_created(String name) {
    return 'Общността \"$name\" е създадена';
  }

  @override
  String community_joined(String name) {
    return 'Присъединихте се към общността \"$name\"';
  }

  @override
  String get community_qrTitle => 'Споделяне на общността';

  @override
  String community_qrInstructions(String name) {
    return 'Сканирайте този QR код, за да се присъедините към $name.';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Хаштаг каналите на общността са достъпни само за членове на общността';

  @override
  String get community_invalidQrCode => 'Невалиден QR код на общността';

  @override
  String get community_alreadyMember => 'Вече сте член';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Вие вече сте член на \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Добави публичен общностен канал';

  @override
  String get community_addPublicChannelHint =>
      'Автоматично добавете публичния канал за тази общност.';

  @override
  String get community_noCommunities => 'Няма присъединени общности още.';

  @override
  String get community_scanOrCreate =>
      'Сканирайте QR код или създайте общност, за да започнете.';

  @override
  String get community_manageCommunities => 'Управление на общности';

  @override
  String get community_delete => 'Напусни общността';

  @override
  String community_deleteConfirm(String name) {
    return 'Напускате \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Това ще изтрие също $count канал(а) и техните съобщения.';
  }

  @override
  String community_deleted(String name) {
    return 'Напуснахте общността \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Генерирай нов секрет';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Регенерация на секретния ключ за \"$name\"? Всички членове ще трябва да сканират новия QR код, за да продължат комуникацията.';
  }

  @override
  String get community_regenerate => 'Регенерация';

  @override
  String community_secretRegenerated(String name) {
    return 'Секретът за \"$name\" е генериран наново';
  }

  @override
  String get community_updateSecret => 'Актуализирай тайна';

  @override
  String community_secretUpdated(String name) {
    return 'Секретът за \"$name\" е обновен';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Сканирайте новия QR код, за да актуализирате секрета за \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Добави общностен хаштаг';

  @override
  String get community_addHashtagChannelDesc =>
      'Добавете хаштаг канал за тази общност';

  @override
  String get community_selectCommunity => 'Изберете общност';

  @override
  String get community_regularHashtag => 'Обикновен хаштаг';

  @override
  String get community_regularHashtagDesc =>
      'Общ хаштаг (всеки може да се присъедини)';

  @override
  String get community_communityHashtag => 'Общностен хаштаг';

  @override
  String get community_communityHashtagDesc => 'Само за членове на общността';

  @override
  String community_forCommunity(String name) {
    return 'За $name';
  }

  @override
  String get listFilter_tooltip => 'Филтрирайте и сортирайте';

  @override
  String get listFilter_sortBy => 'Сортирай по';

  @override
  String get listFilter_latestMessages => 'Последни съобщения';

  @override
  String get listFilter_heardRecently => 'Чути наскоро';

  @override
  String get listFilter_az => 'А-Я';

  @override
  String get listFilter_filters => 'Филтри';

  @override
  String get listFilter_all => 'Всички';

  @override
  String get listFilter_favorites => 'Любими';

  @override
  String get listFilter_addToFavorites => 'Добави към любими';

  @override
  String get listFilter_removeFromFavorites => 'Премахване от списъка с любими';

  @override
  String get listFilter_removeFromWardrive => 'Игнориране в Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Отчитане в Wardrive';

  @override
  String get listFilter_users => 'Потребители';

  @override
  String get listFilter_repeaters => 'Повторители';

  @override
  String get listFilter_roomServers => 'Сървъри на стая';

  @override
  String get listFilter_unreadOnly => 'Само непрочетените';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'Нова група';

  @override
  String get pathTrace_you => 'Вие';

  @override
  String get pathTrace_failed => 'Проследяването на пътя не успя.';

  @override
  String get pathTrace_notAvailable => 'Проследяването на пътя не е достъпно.';

  @override
  String get pathTrace_refreshTooltip => 'Обнови проследяването на пътя.';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Хопът е потвърден, ехото не е чуто директно';

  @override
  String get pathTrace_someHopsNoLocation =>
      'На един или повече скока липсва местоположение!';

  @override
  String get pathTrace_clearTooltip => 'Изчисти пътя';

  @override
  String get losSelectStartEnd => 'Изберете начални и крайни възли за LOS.';

  @override
  String losRunFailed(String error) {
    return 'Проверката на пряката видимост е неуспешна: $error';
  }

  @override
  String get losClearAllPoints => 'Изчистете всички точки';

  @override
  String get losRunToViewElevationProfile =>
      'Стартирайте LOS, за да видите профила на надморската височина';

  @override
  String get losMenuTitle => 'LOS меню';

  @override
  String get losMenuSubtitle =>
      'Докоснете възли или натиснете продължително карта за персонализирани точки';

  @override
  String get losShowDisplayNodes => 'Показване на възли на дисплея';

  @override
  String get losCustomPoints => 'Персонализирани точки';

  @override
  String losCustomPointLabel(int index) {
    return 'Персонализирано $index';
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
  String get losRun => 'Стартирайте LOS';

  @override
  String get losNoElevationData => 'Няма данни за надморска височина';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, чист LOS, минимално разстояние $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, блокиран от $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: проверка...';

  @override
  String get losStatusNoData => 'LOS: няма данни';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total свободно, $blocked блокирано, $unknown неизвестно';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Няма налични данни за надморска височина за една или повече проби.';

  @override
  String get losErrorInvalidInput =>
      'Невалидни данни за точки/надморска височина за изчисляване на LOS.';

  @override
  String get losRenameCustomPoint => 'Преименувайте персонализирана точка';

  @override
  String get losPointName => 'Име на точката';

  @override
  String get losShowPanelTooltip => 'Показване на LOS панел';

  @override
  String get losHidePanelTooltip => 'Скриване на LOS панела';

  @override
  String get losElevationAttribution =>
      'Данни за надморска височина: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Радиохоризонт';

  @override
  String get losLegendLosBeam => 'Линия на видимост';

  @override
  String get losLegendTerrain => 'Терен';

  @override
  String get losBlockedSpotsTitle => 'Блокирани места';

  @override
  String get losBlockedSpotsHint =>
      'Кликнете върху блокираната точка, за да я отбележите на картата.';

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
  String get losSelectedObstructionTitle => 'Избрано препятствие';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Блокирано от $obstruction $heightUnit, $distanceFromA от A и $distanceFromB от B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Честота';

  @override
  String get losFrequencyInfoTooltip => 'Преглед на детайли за изчислението';

  @override
  String get losFrequencyDialogTitle => 'Изчисляване на радиохоризонта';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Започвайки от k=$baselineK при $baselineFreq MHz, изчислението коригира k-фактора до $kFactor за текущата $frequencyMHz MHz лента, която определя границата на извития радиохоризонт.';
  }

  @override
  String get contacts_pathTrace => 'Проследяване на пътя';

  @override
  String get contacts_ping => 'Пинг';

  @override
  String get contacts_repeaterPathTrace =>
      'Проследяване на пътя до повторителя';

  @override
  String get contacts_repeaterPing => 'Пингване на повторителя';

  @override
  String get contacts_roomPathTrace =>
      'Проследяване на пътя до сървъра за стая';

  @override
  String get contacts_roomPing => 'Ping на сървъра на стаята';

  @override
  String get contacts_chatTraceRoute => 'Трасиране на път';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Проследи маршрут към $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Клипбордът е празен.';

  @override
  String get contacts_invalidAdvertFormat => 'Невалидни данни за контакт';

  @override
  String get contacts_contactImported => 'Контактът е импортиран.';

  @override
  String get contacts_contactImportFailed =>
      'Контактът не е успешно импортиран.';

  @override
  String get discoveredContacts_export => 'Експортирай откритите контакти';

  @override
  String get discoveredContacts_import => 'Импортирай откритите контакти';

  @override
  String discoveredContacts_exported(String path) {
    return 'Откритите контакти са експортирани в $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Неуспешно експортиране на откритите контакти: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Импортирани са $count открити контакта.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Във файла за импортиране не са намерени контакти.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Импортирани: $imported, пропуснати вече известни: $skipped, нечетими записи: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Файлът не е експорт на открити контакти.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Файлът за импортиране е твърде голям (максимум $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Неуспешно импортиране на откритите контакти: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero-hop advert';

  @override
  String get contacts_floodAdvert => 'Flood advert';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Копирай собствената връзка «meshcore://»';

  @override
  String get contacts_addContactFromClipboard =>
      'Добави контакт чрез връзка «meshcore://» от клипборда';

  @override
  String get contacts_scanQrCode => 'Сканиране на QR код';

  @override
  String get contacts_scanQrInstructions =>
      'Насочете камерата към QR код на контакт в MeshCore';

  @override
  String get contacts_qrFromGallery => 'Сканиране на QR код от галерията';

  @override
  String get contacts_noQrCodeFound =>
      'QR код не е намерен в избраното изображение.';

  @override
  String get contacts_qrGalleryFailed => 'Неуспешно отваряне на галерията.';

  @override
  String get contacts_ShareContact => 'Копирай контакт в клипборда';

  @override
  String get contacts_ShareContactZeroHop => 'Сподели контакт чрез advert';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Контактът е изпратен чрез advert.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Неуспешно изпращане на контакт.';

  @override
  String get contacts_contactAdvertCopied =>
      'Advert пакетът е копиран в клипборда.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Копирането на advert пакета в клипборда не успя.';

  @override
  String get notification_activityTitle => 'Активност на MeshCore';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'съобщения',
      one: 'съобщение',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'съобщения в канали',
      one: 'съобщение в канал',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'нови възли',
      one: 'нов възел',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Открит нов $contactType';
  }

  @override
  String get notification_receivedNewMessage => 'Получено ново съобщение';

  @override
  String get notification_sharedLocation => 'Споделено местоположение';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Споделено местоположение: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Реакция $emoji';
  }

  @override
  String get notification_sentGif => 'Изпратен GIF';

  @override
  String get notification_sentImage => 'Изпратено изображение';

  @override
  String get notification_actionReply => 'Отговори';

  @override
  String get notification_actionMarkRead => 'Отбележи като прочетено';

  @override
  String get notification_actionMuteChannel => 'Заглуши канала';

  @override
  String get notification_replyHint => 'Съобщение';

  @override
  String get notification_you => 'Вие';

  @override
  String get notification_replyFailedTitle => 'Отговорът не е изпратен';

  @override
  String get notification_replyNotConnected =>
      'Няма връзка с радиото. Свържете се отново в MeshCore Open и изпратете отговора си повторно.';

  @override
  String get notification_replyTooLong =>
      'Отговорът ви е твърде дълъг, за да бъде изпратен от известие. Изпратете го от MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Този разговор вече не е налични в свързаното радио.';

  @override
  String get notification_replySendFailed =>
      'Възможно отговорът ви да не е изпратен. Проверете в MeshCore Open и опитайте отново.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open не работи. Отворете го и изпратете отговора си повторно.';

  @override
  String get settings_gpxExportRepeaters =>
      'Експортиране на повторители / сървър за стая в GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Експортира повторители / сървъри за стаи с местоположение в GPX файл.';

  @override
  String get settings_gpxExportContacts =>
      'Експортирай companion устройства в GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Експортира companion устройства с местоположение в GPX файл.';

  @override
  String get settings_gpxExportAll => 'Експортирай всички контакти в GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Експортира всички контакти с местоположение в файл GPX.';

  @override
  String get settings_gpxExportSuccess => 'GPX файлът е експортиран успешно.';

  @override
  String get settings_gpxExportNoContacts => 'Няма контакти за експортиране.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Не е поддържан на вашето устройство/ОС';

  @override
  String get settings_gpxExportError => 'Възникна грешка при изнасяне.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Местоположения на повторител и сървър на стаята';

  @override
  String get settings_gpxExportChat => 'Местоположения на companion устройства';

  @override
  String get settings_gpxExportAllContacts =>
      'Местоположения на всички контакти';

  @override
  String get settings_gpxExportShareText =>
      'Данни от картата, експортирани от meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open експорт на данни от картата във формат GPX';

  @override
  String get snrIndicator_nearByRepeaters => 'Близки повторители';

  @override
  String get snrIndicator_lastSeen => 'Последно видян';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Повторители, чути от вашето радио пряко, първо най-скорошните.';

  @override
  String get snrIndicator_unknownRepeater => 'Неизвестен ретранслатор';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Този ретранслатор още не е в контактите ви. Името, местоположението и действията му ще се появят, когато радиото получи обявата му.';

  @override
  String get contactsSettings_title => 'Настройки на контактите';

  @override
  String get contactsSettings_autoAddTitle => 'Автоматично откриване';

  @override
  String get contactsSettings_otherTitle =>
      'Други настройки свързани с контакти';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Автоматично добавяне на потребители';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Позволи на спътника да добавя автоматично откритите потребители.';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Автоматично добавяне на повторители';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Позволи на спътника да добавя автоматично откритите повторители.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Автоматично добавяне на сървъри на стаите';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Позволи на спътника да добавя автоматично откритите сървъри на стаите.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Автоматично добавяне на датчици';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Позволи на спътника да добавя автоматично откритите датчици.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Премахни най-старото';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Когато списъкът с контакти е пълен, ще бъде заменен най-старият контакт, който не е в любими.';

  @override
  String get discoveredContacts_Title => 'Добавяне на открити контакти';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Премахване на открити контакти';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Когато е включено, приложението премахва най-старите открити контакти, щом списъкът с открити контакти достигне лимита си от $limit записа.';
  }

  @override
  String get discoveredContacts_noMatching => 'Няма съвпадащи контакти';

  @override
  String get discoveredContacts_searchHint => 'Търсене на открити контакти';

  @override
  String get discoveredContacts_contactAdded => 'Контактът е добавен';

  @override
  String get discoveredContacts_addContact => 'Добави контакт';

  @override
  String get discoveredContacts_copyContact => 'Копирай контакт в клипборда';

  @override
  String get discoveredContacts_deleteContact => 'Изтрий открития контакт';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Изтриване на Всички Открити Контакти';

  @override
  String get discoveredContacts_discoverDevices => 'Открий устройства';

  @override
  String get discoveredContacts_requestName => 'Заяви име';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Неуспешна заявка за името на повторителя';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Неуспешно откриване на устройства: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Сигурни ли сте, че искате да изтриете всички открити контакти?';

  @override
  String get discoveredContacts_scan => 'Сканиране за близки възли';

  @override
  String get discoveredContacts_scanTitle => 'Близки възли';

  @override
  String get discoveredContacts_scanExplanation =>
      'Моли възлите в обхват на директна радиовръзка да се обявят. Отговарят повторители и сензори. Сървърите за стаи и компаньоните обикновено не отговарят.';

  @override
  String get discoveredContacts_scanning => 'Сканиране…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Намерени $count възела',
      one: 'Намерен 1 възел',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Нито един възел не отговори. Повторителите ограничават честотата на отговорите, опитайте след минута.';

  @override
  String get discoveredContacts_scanAgain => 'Сканирай отново';

  @override
  String get discoveredContacts_scanFailed =>
      'Заявката за сканиране не можа да се изпрати.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Сигнал $snr dB · чуха ни с $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Вече в контактите';

  @override
  String get discoveredContacts_scanNameLater =>
      'Името се появява след следващата обява';

  @override
  String get chat_sendCooldown =>
      'Моля, изчакайте малко, преди да изпратите отново.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Преход към най-старото непрочетено съобщение';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'При отваряне на чат с непрочетени съобщения той се превърта до първото непрочетено, а не до най-новото.';

  @override
  String get appSettings_languageHu => 'Унгарски';

  @override
  String get appSettings_languageJa => 'Японски';

  @override
  String get appSettings_languageKo => 'Корейски';

  @override
  String get radioStats_tooltip => 'Статистика за радио и мрежа';

  @override
  String get radioStats_screenTitle => 'Радиостатистика';

  @override
  String get radioStats_sectionSignal => 'Сигнал';

  @override
  String get radioStats_sectionAirtime => 'Време на излъчване';

  @override
  String get radioStats_notConnected =>
      'Свържете се с устройство, за да видите радиостатистиката.';

  @override
  String get radioStats_firmwareTooOld =>
      'Радиостатистиката изисква companion фърмуер v8 или по-нов.';

  @override
  String get radioStats_waiting => 'Изчакване на данни…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Ниво на шума: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Последен RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Последна стойност на SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'TX време в ефир (общо): $seconds с';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Общо време на използване на RX (в секунди): $seconds с';
  }

  @override
  String get radioStats_chartCaption =>
      'Ниво на шума (dBm) за последните измервания.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Ниво на шума: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Извличане на данни за радиото…';

  @override
  String get radioStats_settingsTile => 'Статистически данни за радиостанции';

  @override
  String get radioStats_settingsSubtitle =>
      'Ниво на шума, RSSI, SNR и време в ефир';

  @override
  String get translation_title => 'Превод';

  @override
  String get translation_enableTitle => 'Активирайте превода';

  @override
  String get translation_enableSubtitle =>
      'Превеждайте входящите съобщения и позволявайте предварително превеждане преди изпращане.';

  @override
  String get translation_composerTitle => 'Преведете преди да изпратите';

  @override
  String get translation_composerSubtitle =>
      'Задава началното състояние на иконата за превод в полето за съобщение.';

  @override
  String get translation_autoIncomingTitle => 'Автоматичен превод на съобщения';

  @override
  String get translation_autoIncomingSubtitle =>
      'Превежда автоматично съобщенията за известия, както и за чатове или канали.';

  @override
  String get translation_translateMessage => 'Преведи съобщението';

  @override
  String get translation_targetLanguage => 'Целеви език';

  @override
  String get translation_useAppLanguage => 'Използвайте езика на приложението';

  @override
  String get translation_downloadedModelLabel => 'Изтеглен модел';

  @override
  String get translation_presetModelLabel =>
      'Предварително конфигуриран модел от Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL на модела (ръчно)';

  @override
  String get translation_downloadModel => 'Изтеглете модела';

  @override
  String get translation_downloading => 'Изтегляне...';

  @override
  String get translation_working => 'Работа...';

  @override
  String get translation_stop => 'Спрете';

  @override
  String get translation_mergingChunks =>
      'Съединяване на изтеглените части в един файл...';

  @override
  String get translation_downloadedModels => 'Изтеглени модели';

  @override
  String get translation_deleteModel => 'Изтриване на модела';

  @override
  String get translation_modelDownloaded => 'Моделът за превод е изтеглен.';

  @override
  String get translation_downloadStopped => 'Изтеглянето беше прекъснато.';

  @override
  String translation_downloadFailed(String error) {
    return 'Не успях да изтегля: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Въведете първо URL адрес на модела.';

  @override
  String get scanner_linuxPairingShowPin => 'Покажи PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Скриване на PIN кода';

  @override
  String get scanner_linuxPairingPinTitle => 'PIN за сдвояване чрез Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Въведете PIN кода за $deviceName (оставете празно, ако няма такъв).';
  }

  @override
  String get translation_messageTranslation => 'Превод на съобщението';

  @override
  String get translation_translateBeforeSending =>
      'Преведете преди да изпратите';

  @override
  String get translation_composerEnabledHint =>
      'Съобщенията ще бъдат преведени, преди да бъдат изпратени.';

  @override
  String get translation_composerDisabledHint =>
      'Изпращайте съобщения на оригиналния въведен език.';

  @override
  String translation_translateTo(String language) {
    return 'Превеждане на $language';
  }

  @override
  String get translation_translationOptions => 'Опции за превод';

  @override
  String get translation_systemLanguage => 'Език на системата';

  @override
  String get background_serviceTitle => 'MeshCore работи';

  @override
  String get background_serviceText => 'Поддържане на връзката с възела';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Изтрит $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Неуспешно изтриване: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Неуспешно обновяване на канала: $error';
  }

  @override
  String get channels_mcmpCompression => 'MCMP компресия';

  @override
  String get channels_mcmpCompressionDescription =>
      'Използване на модел mesh-compressor';

  @override
  String get channels_copyPath => 'Копиране на маршрута на съобщението';

  @override
  String get channels_copyPathExtended =>
      'Копиране на маршрута на съобщението (разширено)';

  @override
  String get channels_copiedPath => 'Маршрутът на съобщението е копиран';

  @override
  String get channels_copyPathFailed =>
      'Копирането на маршрута на съобщението е неуспешно';

  @override
  String get settings_copyMsgPathTitle =>
      'Настройка на копирането на маршрута на съобщението';

  @override
  String get settings_copyMsgPathDscr =>
      'Редактиране на шаблона за съставяне на информацията за маршрута на съобщение от канал';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Редактиране на шаблона';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Използвайте заместващите шаблони:\n%hopInd% - ред на хопа\n%hopKey% - ключ на хопа\n%hopName% - име на хопа\n%collisionMarker% - маркер за колизия на ретранслатори\n%div% - разделител (пропуска се за последния хоп)\n%hops% - брой хопове\n\\n - нов ред';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Крайно съобщение';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Достъпни шаблони:\n%senderName% - име на подателя\n%path% - съставен маршрут\n%hops% - брой хопове\n\\n - нов ред';

  @override
  String get settings_channelsSendAsBinary =>
      'Изпращане на разширените формати двоично (канали)';

  @override
  String get settings_dmSendAsBinary =>
      'Изпращане на разширените формати двоично (лични съобщения)';

  @override
  String get contact_typeChat => 'Чат';

  @override
  String get contact_typeRepeater => 'Повторител';

  @override
  String get contact_typeRoom => 'Стая';

  @override
  String get contact_typeSensor => 'Сензор';

  @override
  String get contact_typeUnknown => 'Неизвестен';

  @override
  String get map_zoomIn => 'Увеличи';

  @override
  String get map_zoomOut => 'Намали мащаба';

  @override
  String get map_centerMap => 'Центрирай картата';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth изисква браузър, базиран на Chromium.';

  @override
  String channels_communityShortId(String id) {
    return 'Идентификационен номер: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS потвърдено';

  @override
  String get pathTrace_legendInferred => 'Предполагаема позиция';

  @override
  String get pathMap_viewSingle => 'Самостоятелен';

  @override
  String get pathMap_viewCombined => 'Комбиниран';

  @override
  String get pathMap_play => 'Пусни';

  @override
  String get pathMap_pause => 'Пауза';

  @override
  String get pathMap_replay => 'Повторение';

  @override
  String get pathMap_stepBack => 'Предишна стъпка';

  @override
  String get pathMap_stepForward => 'Следваща стъпка';

  @override
  String get pathMap_animationOn => 'Показвай анимацията на пакета';

  @override
  String get pathMap_animationOff => 'Скрий анимацията на пакета';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Стъпка $current от $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Наблюдавани пътища: $count';
  }

  @override
  String get pathMap_primary => 'Основен';

  @override
  String pathMap_alternate(int index) {
    return 'Алтернативен $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скока',
      one: '1 скок',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Споделена секция';

  @override
  String get pathMap_legendEstimated => 'Приблизителен сегмент';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Използва се от $count пътя';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count скока нямат определено местоположение — показаният път е непълен',
      one: '1 скок няма определено местоположение — показаният път е непълен',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Покажи всички пътища';

  @override
  String get pathMap_hidePath => 'Скрий пътя';

  @override
  String get pathMap_showPath => 'Покажи пътя';

  @override
  String get pathMap_collapsePanel => 'Сгъни панела';

  @override
  String get pathMap_expandPanel => 'Разгъни панела';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'Без посочено местоположение';

  @override
  String get pathMap_followPacket => 'Проследи пакета';

  @override
  String get pathMap_unfollowPacket => 'Спри проследяването на пакета';

  @override
  String get chat_canvas => 'Платно MCOimg';

  @override
  String get chat_canvasV4Title => 'Векторно платно MCOimg v4';

  @override
  String get chat_canvasV4SetupTitle => 'Ново векторно платно';

  @override
  String get chat_canvasV4Grid => 'Координатна мрежа';

  @override
  String get chat_canvasV4GridDescription =>
      'По-малката мрежа намалява payload, по-голямата повишава точността при разполагането на фигурите.';

  @override
  String get chat_canvasV4Background => 'Фон';

  @override
  String get chat_canvasV4Transparent => 'Прозрачен';

  @override
  String get chat_canvasV4Fill => 'Запълване';

  @override
  String get chat_canvasV4Stroke => 'Контур';

  @override
  String get chat_canvasV4StrokeWidth => 'Дебелина на контура';

  @override
  String get chat_canvasV4Closed => 'Затвори фигурата';

  @override
  String get chat_canvasV4HideFigure => 'Скрий фигурата';

  @override
  String get chat_canvasV4ShowFigure => 'Покажи фигурата';

  @override
  String get chat_canvasV4MoveUp => 'Премести нагоре';

  @override
  String get chat_canvasV4MoveDown => 'Премести надолу';

  @override
  String get chat_canvasV4Objects => 'Фигури';

  @override
  String get chat_canvasV4NoObjects => 'На платното още няма фигури';

  @override
  String get chat_canvasV4Calculate => 'Изчисли крайното изображение';

  @override
  String get chat_canvasV4Redo => 'Повтори';

  @override
  String get chat_canvasV4CanvasSettings => 'Настройки на платното';

  @override
  String get chat_canvasV4InvalidSize => 'От 1 до 256';

  @override
  String get chat_canvasV4LoadReference => 'Зареди референтно изображение';

  @override
  String get chat_canvasV4HideReference => 'Скрий референтното изображение';

  @override
  String get chat_canvasV4ShowReference => 'Покажи референтното изображение';

  @override
  String get chat_canvasV4RemoveReference =>
      'Премахни референтното изображение';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'Референтното изображение не влиза в payload';

  @override
  String get chat_canvasV4PaletteFull => 'Документът вече използва 64 цвята';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes байта';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'Payload превишава наличния размер с $bytes байта';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Приложи стила';

  @override
  String get chat_canvasV4WaveHint =>
      'Посочете началото, края и дълбочината на вълната';

  @override
  String get chat_canvasV4ToolSelect => 'Избор и преместване';

  @override
  String get chat_canvasV4ToolDot => 'Точка';

  @override
  String get chat_canvasV4ToolPencil => 'Молив';

  @override
  String get chat_canvasV4ToolLine => 'Линия';

  @override
  String get chat_canvasV4ToolPolyline => 'Начупена линия';

  @override
  String get chat_canvasV4PolylineHint =>
      'Поставяйте върховете на контура. Докоснете първия връх или изберете начин на завършване.';

  @override
  String get chat_canvasV4FinishOpen => 'Завърши отворена';

  @override
  String get chat_canvasV4FinishClosed => 'Затвори';

  @override
  String get chat_canvasV4ToolRect => 'Правоъгълник';

  @override
  String get chat_canvasV4ToolEllipse => 'Елипса';

  @override
  String get chat_canvasV4ToolCircle => 'Кръг';

  @override
  String get chat_canvasV4ToolWave => 'Вълна';

  @override
  String get chat_canvasCrop => 'Изрязване/разширяване';

  @override
  String get chat_canvasResize => 'Свиване/разтягане';

  @override
  String get chat_canvasUnlockSize => 'Отключване на размера на платното';

  @override
  String get chat_canvasFormatVer => 'Версия на кодека';

  @override
  String get chat_canvasPalette => 'Палитра';

  @override
  String get chat_canvasPaletteShow => 'Показване на палитрата';

  @override
  String get chat_canvasPaletteMode => 'Профил на палитрата';

  @override
  String get chat_canvasPaletteDynamic => 'Динамична';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Базов набор за динамичната палитра';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Реално използвани цветове';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Внимание! Използвайте динамичната палитра разумно! Тя е предназначена преди всичко за изображения с градиенти, за да се изгради по-малка палитра и да се използват цветове, които не принадлежат към една и съща базова палитра. За справка: по-малката базова палитра намалява цената на кодирането на информацията за използваните нюанси, а по-малкият общ брой цветове намалява цената на всеки пиксел от платното.';

  @override
  String get chat_canvasPaletteAlpha => 'Цвят на прозрачността';

  @override
  String get chat_canvasChangeSize => 'Промяна на размера на платното';

  @override
  String get chat_canvasTrim => 'Изрязване на празното';

  @override
  String get chat_canvasWidth => 'Ширина';

  @override
  String get chat_canvasHeight => 'Височина';

  @override
  String get chat_canvasGridShow => 'Показване на мрежата';

  @override
  String get chat_canvasRulerShow => 'Показване на линийката';

  @override
  String get chat_canvasGridColor => 'Цвят на мрежата';

  @override
  String get chat_canvasSave => 'Запазване във файл';

  @override
  String get chat_canvasLoad => 'Зареждане от файл';

  @override
  String get chat_formatBold => 'Удебелен';

  @override
  String get chat_formatItalic => 'Курсив';

  @override
  String get chat_formatUnderline => 'Подчертан';

  @override
  String get chat_formatStrikethrough => 'Зачертан';

  @override
  String get chat_formatMono => 'Равноширок';

  @override
  String get chat_formatColor => 'Цвят на текста';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Изпращането е неуспешно — payload е превишен с $count байта. Намалете броя на детайлите или размера на платното.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Текущ payload: $payload';
  }

  @override
  String get chat_canvasActive => 'Показване на платното';

  @override
  String get chat_canvasShowLockBtn =>
      'Показване на бутона за заключване на платното';

  @override
  String get chat_canvasSendToEdit => 'Изпращане към платното';

  @override
  String get chat_canvasSendToGallery => 'Запазване в галерията';

  @override
  String get chat_canvasGalleryShowPNG => 'Показване на оригинала (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Показване като Bin';

  @override
  String get chat_canvasGalleryRemove => 'Премахване';

  @override
  String get chat_canvasGalleryRemoveConfirm =>
      'Да се премахне ли изображението от галерията?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'Версия на MCOimg: $received, текущият кодек поддържа до $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Запазване в двоичен файл';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Изпращането е неуспешно — payload е превишен с $count байта. Редактирайте изображението и опитайте отново.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Ниво на компресия';

  @override
  String get chat_canvasCompressionLevelNormal => 'Обикновено';

  @override
  String get chat_canvasCompressionLevelHigh => 'Високо';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Екстремно';

  @override
  String get chat_showHops => 'Показване на хоповете';

  @override
  String get settings_modSettings => 'Настройки на модификацията';

  @override
  String get settings_modSettingsSubtitle =>
      'В този раздел са събрани опции, които липсват в оригиналния meshcore_open';

  @override
  String get settings_modSettingsGeneral => 'Общи';

  @override
  String get settings_modSettingsVisual => 'Външен вид';

  @override
  String get settings_modSettingsMessaging => 'Съобщения';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Версия';

  @override
  String get settings_mcmp_useSign => 'Подписване на съобщенията';

  @override
  String get settings_mcmp_signed => 'С проверка на подписа';

  @override
  String get settings_mcmp_noSign => 'Без подпис';

  @override
  String get settings_mcmp_senderNameCollision =>
      'Името на подателя не е уникално!';

  @override
  String get chat_mcmpSignatureValid => 'Подписът е валиден';

  @override
  String get chat_mcmpSignatureInvalid => 'Невалиден подпис!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'Подписът не може да бъде проверен — подателят не е в контактите';

  @override
  String get chat_mcmpSignatureTransport =>
      'Потвърдено чрез криптирането на транспорта';

  @override
  String get chat_mcmpManualRecheckSign => 'Повторна проверка на подписа';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Проверка на подписа';

  @override
  String get chat_mcmpSigningFailed => 'Съобщението не можа да бъде подписано';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3 отговор на';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP timestamp';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'MCMP timestamp се различава от timestamp на пакета с $time секунди';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'Подписаният MCMP timestamp се различава значително от времето на получаване, с $time секунди';
  }

  @override
  String get chat_timestampPacket => 'Timestamp на пакета';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: показване на баджа за версия на формата';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: показване на баджа за алгоритъм на кодиране';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: показване на размера на изображението (байтове)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: показване на разделителната способност';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Показване на оригиналите на изображенията вместо LoRa версиите';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Мащабиране на оригиналите в чатовете';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Ограничаване на размера на lottie-замените';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Мащабиране като Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Повишаване на резкостта на оригиналите в чатовете';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Внимание! Изключва анимацията на GIF!';

  @override
  String get settings_modSettingsHideChInd => 'Скриване на индекса на канала';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Показване на името на подателя в прегледа на канала';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Скриване на радиостатистиката в заглавната лента';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'SNR индикатор: задействане при всички отговори на ретранслаторите, не само при advert';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Показване на цитатите във входящите съобщения като споменавания';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Опростен стил на споменаванията в съобщенията';

  @override
  String get settings_modSettingsSharedMsgHistory =>
      'Обща история на съобщенията';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Обединяване на историята на съобщенията, получена от различни устройства; крайната история се съхранява само в приложението';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Изключено';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Само канали';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Само контакти';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Всички чатове';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Показване на степента на компресия';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Отчитане и на името на възела';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Скриване на панела за мащабиране в картата';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Показване на региона на съобщението';

  @override
  String channels_messageRegion(String region) {
    return 'Регион: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'неизвестен';

  @override
  String get channels_messageRegionNotMatchesWithKnown => 'няма съвпадение';

  @override
  String get channels_messageRegionEmpty => 'незададен';

  @override
  String get settings_defaultRegionScope => 'Регион на възела по подразбиране';

  @override
  String get settings_defaultRegionScopeChanged =>
      'Регионът по подразбиране е променен';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'Регионът не можа да бъде променен';

  @override
  String get settings_defaultRegionScopeEmpty => 'Незададен';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Изчакайте края на синхронизацията';

  @override
  String get common_reset => 'Нулиране';

  @override
  String get connection_autoconnect => 'Автоматично свързване';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'Няма чути ретранслации от $time с.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Отбелязвай съобщенията като неизпратени, ако не се чуят ретранслации в рамките на толкова секунди:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Внимание! Заради механизъм във фърмуера на възела съобщенията за канали с размер над ~133 байта физически не могат да получават потвърждения и винаги ще бъдат отбелязвани като неуспешни! Използвайте тази опция заедно с ограничението на payload в настройките на приложението!';

  @override
  String get settings_selfTelemetryShow => 'Преглед на сензорите';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Подреждане на каналите по непрочетени съобщения';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'Поддържане на TCP връзката във фонов режим';

  @override
  String get settings_modSettingsDPIchange => 'Регулиране на DPI';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Прилагане към иконите';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Едноцветни имена на подателите';

  @override
  String get chat_MCOimgOpenGallery => 'Отваряне на галерията MCOimg';

  @override
  String get chat_additionalActions => 'Меню с действия';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Общи';

  @override
  String get mcogallery_addPack => 'Добавяне на пакет';

  @override
  String get mcogallery_removePack => 'Премахване на пакет';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Потвърдете премахването на пакета «$name»';
  }

  @override
  String get mcogallery_addGroup => 'Добавяне на група';

  @override
  String get mcogallery_removeGroup => 'Премахване на група';

  @override
  String get mcogallery_showLora => 'Показване на LoRa варианта';

  @override
  String get mcogallery_showPacked => 'Показване на подобрения вариант';

  @override
  String get chat_sendSelfContact => 'Изпращане на собствения контакт';

  @override
  String get chat_sendContact => 'Споделяне на контакт';

  @override
  String get chat_addContact => 'Добавяне на контакт';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact =>
      'Контактът вече съществува, да се замени ли?';

  @override
  String get contacts_addContactByPubkey => 'Добавяне на контакт по ключ';

  @override
  String get contacts_addContactByPubkey_contactType => 'Тип на контакта';

  @override
  String get chat_contactIsYou => 'Това е вашият собствен контакт';

  @override
  String chat_contactType(String contacttype) {
    return 'Тип на контакта: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Възел';

  @override
  String get chat_contactTypeRepeater => 'Ретранслатор';

  @override
  String get chat_contactTypeRoom => 'Room сървър';

  @override
  String get chat_contactTypeSensor => 'Сензор';

  @override
  String get chat_myLocation => 'Изпращане на моето местоположение';

  @override
  String get chat_locationFromMap => 'Изпращане на координати от картата';

  @override
  String get settings_modSettingsRoomServer => 'Room сървъри и контакти';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Показване на сървърите с история на един екран с каналите';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Показване на контактите с история на един екран с каналите';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Запазване на досегашната механика на плъзгане: промяната на реда на каналите променя реда им на възела, а контактите и сървърите не могат да се подреждат';

  @override
  String get settings_modSettingsMapAndLocation => 'Карта и местоположение';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Винаги да се иска местоположение при отваряне на картата';

  @override
  String get settings_modSettingsExactQuote =>
      'Използване на точно цитиране за обикновени съобщения';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Лимит на байтове за построяване на цитата';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'Лимитът по подразбиране е 30. Освен лимита към цитата се добавят още 5 байта като оформление на цитата за клиенти, които не поддържат тази функция';

  @override
  String get settings_appSettingsCustomChemistry => 'Собствена';

  @override
  String get map_clearDiscoveredContactsCache =>
      'Изчистване на локалния кеш на възлите';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Сигурни ли сте, че искате да изчистите кеша с откритите контакти? Това няма да засегне контактите на самия възел.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Активност на ретранслаторите';

  @override
  String get app_connectionLostReconnect =>
      'Връзката с възела е загубена, извършва се повторно свързване...';

  @override
  String get app_connectionLostReconnected =>
      'Връзката с възела е възстановена';

  @override
  String get app_connectionLostBreaked => 'Връзката с възела е прекъсната';

  @override
  String get contacts_batchOperations => 'Масови операции';

  @override
  String get contacts_batchOperations_notSelected =>
      'Не сте избрали контакти за обработка!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Да се премахнат ли избраните контакти от паметта на възела?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'Избраните контакти са премахнати';

  @override
  String get contacts_batchOperations_removeFail =>
      'Контактите не можаха да бъдат премахнати — проверете списъка отново';

  @override
  String get contacts_batchOperations_commonSuccess => 'Операцията е успешна';

  @override
  String get contacts_batchOperations_commonFail =>
      'Операцията не можа да бъде завършена';

  @override
  String get contacts_batchOperations_selectFiltered => 'Избор на филтрираните';

  @override
  String get chat_searchMessages => 'Търсене на съобщения';

  @override
  String get chat_searchMessages_placeholder =>
      'От 3 символа, без значение на регистъра';

  @override
  String get chat_searchMessages_results => 'Резултати от търсенето';

  @override
  String chat_searchMessages_results_found(int count) {
    return 'Намерени са $count съобщения';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Канал $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Стая $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Разговор с $name';
  }

  @override
  String get app_offline => 'Офлайн';

  @override
  String get app_offline_unableToMessage =>
      'Не можете да изпращате съобщения или да извършвате други действия в офлайн режим';

  @override
  String get app_offline_sharedMode => 'Обединена история';

  @override
  String get settings_infoHardware => 'Оборудование';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3.0-4.35V)';

  @override
  String get chat_sendImage => 'Изпращане на изображение';

  @override
  String get chat_imagePickFailed => 'Изображението не можа да бъде отворено';

  @override
  String get imageMessages_enableTitle =>
      'Включване на съобщения с изображения';

  @override
  String get imageMessages_enableSubtitle =>
      'Изпращане на изображения през мрежата. Изисква еднократно изтегляне на модела за изображения.';

  @override
  String get imageMessages_modelSectionTitle => 'Модел за изображения';

  @override
  String get imageMessages_downloadModel => 'Изтегляне';

  @override
  String get imageMessages_cancelDownload => 'Отказ';

  @override
  String get imageMessages_removeModel => 'Премахване на модела';

  @override
  String get imageMessages_modelReady => 'Готов';

  @override
  String get imageMessages_modelNotPublished =>
      'Все още не е публикуван — тази версия не може да го изтегли.';

  @override
  String get imageMessages_downloadFailed =>
      'Моделът за изображения не можа да бъде изтеглен.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Автоматична обработка на изображенията';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Всяко изображение се възстановява веднага щом пристигне. Всеки път за около секунда се използват около 2 GB памет; оставете изключено, за да възстановявате с докосване.';

  @override
  String get imageSend_title => 'Изпращане на изображение';

  @override
  String get imageSend_cropNote =>
      'Преоразмерено до 512 × 512 · съотношението на страните не се запазва';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Компресирано до около $bytes байта. Моделът на получателя възстановява изображението, затова детайлите ще се различават.';
  }

  @override
  String get imageSend_viewOriginal => 'Оригинал';

  @override
  String get imageSend_viewReconstruction => 'Какво виждат получателите';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Това устройство не може да покаже реконструкцията.';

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
      'Моделът за изображения още не е изтеглен. Изтеглете го в настройките, за да изпращате изображения.';

  @override
  String get imageSend_originalSize => 'Оригинал';

  @override
  String get imageSend_onAirSize => 'В ефир';

  @override
  String get imageSend_quality => 'Качество';

  @override
  String get imageSend_qualityStandard => 'Стандарт';

  @override
  String get imageSend_qualityHigh => 'Високо';

  @override
  String get imageSend_packetsLabel => 'Пакети';

  @override
  String get imageSend_airtimeLabel => 'Време в ефир';

  @override
  String get imageSend_sizeLabel => 'Полезен товар';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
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
  String get imageSend_radioUnknownTitle =>
      'Настройките на радиото са неизвестни';

  @override
  String get imageSend_radioUnknownBody =>
      'Свържи се с устройство, за да може да се изчисли времето в ефир.';

  @override
  String get imageSend_longSendTitle => 'Дълго предаване';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Това ще заеме канала за около $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood маршрутизация: всеки повторител в обхвата препредава всеки пакет, така че каналът остава зает по-дълго от това.';

  @override
  String get imageSend_parityTitle => 'Добавяне на възстановяващ пакет';

  @override
  String get imageSend_paritySubtitle =>
      'Един допълнителен пакет. Груповите съобщения не се потвърждават, така че това позволява на получателя да възстанови изображението, ако един пакет се загуби.';

  @override
  String get imageSend_send => 'Изпрати';

  @override
  String get imageSend_cancel => 'Отказ';

  @override
  String get imageSend_encodeFailed =>
      'Това изображение не можа да бъде кодирано.';

  @override
  String get imageSend_codecDownloading =>
      'Моделът за изображения все още се изтегля.';

  @override
  String get imageSend_codecUnavailable =>
      'Изпращането на изображения не е достъпно на това устройство.';

  @override
  String get imageSend_codecDisabled =>
      'Съобщенията с изображения са изключени в настройките.';

  @override
  String get imageSend_deviceUnsupported =>
      'Това радио не може да изпраща пакети с изображения. Свържи устройство с companion фърмуер v1.15.0 или по-нов.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Изображенията пътуват като групови данни, затова могат да се изпращат само в канал — не в лично съобщение.';

  @override
  String get imageSend_tooLarge =>
      'Това изображение се кодира в повече пакети, отколкото форматът mesh позволява.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
      one: 'пакет',
    );
    return 'Изображението е изпратено като $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Изображението не можа да бъде изпратено: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Изпращане на изображение — пакет $sent от $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Възел $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received от $total пакета';
  }

  @override
  String get receivedImage_queued => 'Изчакване за декодиране';

  @override
  String get receivedImage_tapToDecode => 'Докоснете за декодиране';

  @override
  String get receivedImage_decoding => 'Възстановяване… около 1 секунда';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Изображението е непълно — пристигнаха $received от $total пакета';
  }

  @override
  String get receivedImage_corrupt =>
      'Изображението не можа да бъде възстановено';

  @override
  String get receivedImage_decoderMissing =>
      'Получено изображение — декодирането на изображения е изключено';

  @override
  String get receivedImage_evicted => 'Изображението вече не се съхранява';

  @override
  String get receivedImage_retry => 'Повтори';

  @override
  String get receivedImage_decodeAgain => 'Декодирай отново';

  @override
  String get receivedImage_openSettings => 'Настройте';

  @override
  String get receivedImage_tapToProcess => 'Докоснете за обработка';

  @override
  String get receivedImage_save => 'Запази изображението';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Възстановено от ИИ от $bytes байта; фините детайли се генерират, а не се предават.';
  }

  @override
  String get receivedImage_packetInfo => 'Информация за пакета';

  @override
  String get receivedImage_parityRecovered =>
      'Един пакет е възстановен от възстановителния пакет.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Възстановено за $ms мс';
  }

  @override
  String get receivedImage_saveFailed =>
      'Изображението не можа да бъде запазено';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'пакета',
      one: 'пакет',
    );
    return '$bytes байта · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds секунди';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes мин $seconds сек';
  }

  @override
  String get map_copyCoordsFromMap => 'Копиране на координатите';

  @override
  String get map_coordsCopied => 'Координатите са копирани';

  @override
  String get appSettings_yandexApiKey => 'Ключ за Yandex Tiles API';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Не е зададен — показва се OpenStreetMap';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Въведете собствен ключ от кабинета за разработчици на Yandex. Безплатният план на Tiles API позволява до 30 заявки в секунда. Данни за картата © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Тайна за подпис на Yandex';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Не е зададена — заявките се изпращат без подпис';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'По избор. Поставете тайната за подпис, свързана с вашия ключ в конзолата на Yandex. При опционален режим на подпис заявките без подпис също работят.';

  @override
  String get appSettings_yandexTileScale => 'Резолюция на плочките на Yandex';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Сега: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'По-високите стойности заявяват същата плочка с повече пиксели — по-ясно на плътни екрани, но повече трафик и място в кеша.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Плочки на картата от Yandex Maps. Условия за ползване: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Показване на маркери от...';

  @override
  String get map_markerStyleTitle => 'Стил на маркера';

  @override
  String get map_markerStyleColor => 'Цвят на запълване';

  @override
  String get map_markerStyleIcon => 'Икона';

  @override
  String get map_removeMarkerForEveryone => 'Премахване за всички';

  @override
  String get chat_poiRemoved => 'Точката е премахната';

  @override
  String get chat_blockSender => 'Блокирай подателя';

  @override
  String get chat_unblockSender => 'Отблокирай подателя';

  @override
  String get chat_senderBlocked => 'подателят е блокиран';

  @override
  String get chat_blockedSenders => 'Блокирани податели';

  @override
  String get chat_blockedSendersEmpty => 'Няма блокирани податели';

  @override
  String get chat_blockedSendersAllChannels => 'Всички канали';

  @override
  String get chat_blockSenderName => 'Име на подателя';

  @override
  String get chat_hideBlockedSenderMessages =>
      'Скриване на редовете със съобщения';

  @override
  String get chat_showBlockedSenderMessages =>
      'Показване на редовете със съобщения';

  @override
  String get imageSend_previewShowAsReceived =>
      'Както ще го видят получателите';

  @override
  String get imageSend_previewShowOriginal => 'Покажи оригинала';

  @override
  String get imageSend_previewAsReceived =>
      'Така ще изглежда изображението за получателите';

  @override
  String get imageSend_previewDecodeFailed =>
      'Неуспешно декодиране на визуализацията';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Показване на SNR/RSSI на последния хоп в каналите';

  @override
  String get repeater_cliClearNeighbors => 'Изчисти списъка със съседи';

  @override
  String get settings_backgroundPermissions =>
      'Заяви отново разрешения за работа във фонов режим';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Провери изключението от оптимизацията на батерията и го заяви отново';

  @override
  String get settings_backgroundPermissionsGranted =>
      'Разрешението вече е дадено';

  @override
  String get chat_selectSendAction => 'Изберете действие за изпращане';

  @override
  String get chat_sendImageLora => 'Изпращане на изображение чрез MeshCore';

  @override
  String get reaction_report => 'Емоджи реакции';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'Историята на съобщенията е пренесена частично';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'При преноса не бяха възстановени разговори: $histories и отделни съобщения: $messages. Останалата история е запазена.';
  }

  @override
  String get messageHistoryMigrationManage => 'Управление на хранилището';

  @override
  String get settings_modSettingsMessageStorage => 'Хранилище на съобщенията';

  @override
  String get messageHistoryDatabaseTitle => 'Управление на базата данни';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Статистика, възстановяване и поддръжка на историята на съобщенията';

  @override
  String get messageHistoryDatabaseOverview => 'Състояние на базата данни';

  @override
  String get messageHistoryDatabasePath => 'Път до базата данни';

  @override
  String get messageHistoryDatabaseFileSize => 'Размер на файла';

  @override
  String get messageHistoryDatabaseDirectCount => 'Лични съобщения';

  @override
  String get messageHistoryDatabaseChannelCount => 'Съобщения от канали';

  @override
  String get messageHistoryDatabaseReclaimable => 'Може да се освободи';

  @override
  String get messageHistoryDatabaseQuarantine => 'Карантина на преноса';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Отхвърлени записи: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => 'Няма отхвърлени записи';

  @override
  String get messageHistoryDatabaseRetry => 'Повтори възстановяването';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Повторно да се провери карантината с текущия анализатор и поправените съобщения да се върнат в историята.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Възстановени: $restored, остават: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Експортиране на диагностика';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Създаване на отчет без текста на съобщенията и без ключовете на контактите.';

  @override
  String get messageHistoryDatabaseRecovery =>
      'Експортиране на данни за възстановяване';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Създаване на файл само с отхвърлените записи. Той може да съдържа лична кореспонденция.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Експорт на поверителни данни';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'Файлът за възстановяване съдържа оригиналния текст на отхвърлените съобщения и идентификаторите на разговорите. Прегледайте го, преди да го предоставите на някого.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Да се изтрие ли карантината след експорта?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'Файлът за възстановяване вече е записан. Да се изтрият ли от базата експортираните отхвърлени данни?';

  @override
  String get messageHistoryDatabaseClearQuarantine =>
      'Изтриване на карантината';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Изтриване на отхвърлените данни без възможност за възстановяване.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Да се изтрият ли отхвърлените данни?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'След изтриването съобщенията от карантината няма да могат да бъдат нито възстановени, нито експортирани.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Поддръжка';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Освобождаване на неизползваното място';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Постепенно връщане на неизползваните страници на SQLite към операционната система.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'За тази база първо е необходим пълен VACUUM.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (пълно преизграждане на базата)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Пълно преизграждане на файла с базата данни. Операцията може да отнеме време и да изисква допълнително свободно място.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Пълно преизграждане на базата данни?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Не затваряйте приложението до края на операцията. На SQLite може да е необходимо допълнително място, колкото е текущата база данни.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Копирай пътя';

  @override
  String get messageHistoryDatabasePathCopied => 'Пътят е копиран';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Файлът е записан: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'Файлът е предаден в системното меню за споделяне';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Изтрити записи: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete =>
      'Операцията е завършена';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Операцията не бе изпълнена: $error';
  }

  @override
  String get settings_supportDevelopment => 'Подкрепете разработката';

  @override
  String get donate_intro =>
      'Благодарим, че наминахте!\nАко харесвате модификацията, можете да подкрепите разработката ѝ с дарение.';

  @override
  String get donate_tipLinkLabel => 'Връзка за бакшиш:';

  @override
  String get donate_upstreamAuthor =>
      'Авторът на оригиналния meshcore_open — zjs81 — приема дарения тук:';

  @override
  String get chat_canvasV4ToolText => 'Текст';

  @override
  String get chat_canvasV4TextAlignLeft => 'Отляво';

  @override
  String get chat_canvasV4TextAlignCenter => 'Центрирано';

  @override
  String get chat_canvasV4TextAlignRight => 'Отдясно';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Ширина на областта: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Размер на шрифта: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Изпращане на обикновено съобщение, ако е по-компактно';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Възстановявай повторенията на дълги пакети';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Разпознаване на копие от RX-дневника на наше съобщение в канал, отрязано от лимита на BLE кадъра';

  @override
  String get chat_canvasV4TextSize => 'Размер на текста';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Получен е пакет с неизвестен подтип ($namespace, подтип $subtype версия $version); може да е нужно да обновите приложението';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Получен е пакет във формат, който това приложение не може да прочете ($namespace); може да е нужно да обновите приложението';
  }

  @override
  String get chat_showWithoutMarkdown => 'Показване без Markdown';

  @override
  String get chat_showWithMarkdown => 'Показване с Markdown';

  @override
  String get channels_scanQrInstructions =>
      'Насочете камерата към QR код на канал';

  @override
  String get channels_invalidQrCode => 'Това не е QR код на канал';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Каналът \"$name\" вече е добавен';
  }

  @override
  String get channels_shareQrHint =>
      'Сканирайте QR кода, за да добавите канала.';

  @override
  String get channels_shareSecretKey => 'Таен ключ';

  @override
  String get channels_shareRegionScope => 'Регион на канала';

  @override
  String get channels_shareKeyCopied => 'Тайният ключ е копиран';

  @override
  String get channels_shareLinkCopied => 'Връзката е копирана';

  @override
  String get channels_shareQrTapToCopy =>
      'Докоснете QR кода, за да го копирате като изображение.';

  @override
  String get channels_shareQrTapToShare =>
      'Докоснете QR кода, за да го запазите или споделите като изображение.';

  @override
  String get channels_shareQrImageCopied =>
      'QR кодът е копиран като изображение';

  @override
  String get channels_shareQrImageFailed =>
      'Изображението с QR кода не можа да бъде подготвено';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Каналът $name вече съществува. Да се обновят ли свойствата му?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Получавай лични съобщения, без да чакаш пълното преминаване на маршрута';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Внимание! Частният ключ на възела ще бъде експортиран в паметта на приложението, за да може пакетът да се дешифрира от самото приложение, а не от възела.';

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
      'Да се включи ли ускореното получаване на лични съобщения?\nЗа целта частният ключ на възела ще се извлича в оперативната памет на приложението.';

  @override
  String get channelPath_incompletePaths => 'Непълни пътища';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Непълен път $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Копирай обратния маршрут';

  @override
  String get channelPath_invertedPathCopied => 'Обратният маршрут е копиран';

  @override
  String get discoveredContacts_alreadyAdded =>
      'Възелът вече е добавен в контактите';

  @override
  String get chat_floodRegionNode => 'Регион на възела';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Регион на възела: $region';
  }

  @override
  String get chat_floodRegionNone => 'Без регион';

  @override
  String get chat_stopSending => 'спиране на изпращането';

  @override
  String get urlImage_enable => 'Активиране на URL изображения';

  @override
  String get urlImage_possible =>
      'Възможно изображение от URL; активирайте го в Настройки.';

  @override
  String get settings_radioSettingsNotApplied =>
      'Радиото не приложи тези настройки';

  @override
  String get settings_publicKeyCopied => 'Публичният ключ е копиран';

  @override
  String get channels_noFreeSlots => 'Няма свободни канални места';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Невалидна честота (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => 'от -9 до 30 dBm';

  @override
  String get repeater_recvErrors => 'Грешки при приемане';

  @override
  String get room_postsStored => 'Публикации';

  @override
  String get room_postsPushed => 'Изпратени публикации';

  @override
  String get repeater_cliRegionLoadActive =>
      'Режим на зареждане на региони: изпращайте по едно име на регион на ред, с отстъп от интервали под съответния родител (добавете F след името, за да разрешите flood). Редовете не получават отговор. Изпратете празен ред, за да завършите, след което изпратете „region save“, за да запазите резултата.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Ред за регион или празно за завършване';

  @override
  String get repeater_cliRegionLoadEnd => '(край на зареждането на региони)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Задава верига от региони с една команда: всяко име се добавя под предишното; „name,parent“ добавя името и продължава под указания родител. Връща списъка с региони.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Задава максималния брой скокове за препращане на flood пакети без определена регионална област (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Задава максималния брой скокове за препращане на flood advert пакети (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Показва максималния брой скокове за flood пакети без определена област.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Показва максималния брой скокове за flood advert пакети.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Превключва RX усилването (LNA) на LoRa предния модул. Платки без такъв отговарят с „Error: unsupported“.';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Превключва TX усилването (PA) на LoRa предния модул. Платки без такъв отговарят с „Error: unsupported“.';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Показва дали RX усилването на LoRa предния модул е включено.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Показва дали TX усилването на LoRa предния модул е включено.';

  @override
  String get repeater_bridgeNote =>
      'Налично само при фърмуер, компилиран с мост (RS232 или ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Над 158 байта: изпраща се най-много $count пъти';
  }

  @override
  String get contacts_notInNodeMemory => 'Не е добавен в паметта на възела';

  @override
  String get contacts_addToNodeTitle => 'Да се добави ли в паметта на възела?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return 'Само приложението знае за $contactName. За вход, заявки, споделяне на контакта и съобщения контактът трябва да е в паметта на възела.';
  }

  @override
  String get contacts_addToNodeFailed =>
      'Неуспешно добавяне в паметта на възела';

  @override
  String get contacts_addToNodeFull => 'Паметта на възела е пълна';

  @override
  String get channels_shareCopyLink => 'Копирай връзката';

  @override
  String get dataFolder_inUseTitle => 'Папката с данни вече се използва';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Тази папка с данни се използва от друго работещо копие на приложението:\n$path\n\nЗатворете онова копие и стартирайте приложението отново.';
  }

  @override
  String get dataFolder_unavailableTitle =>
      'Папката с данни не може да се използва';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'Приложението пази данните си в тази папка, но не може да я създаде или да записва в нея:\n$path\n\nПреместете приложението в папка с право на запис.';
  }

  @override
  String get dataFolder_missingPath =>
      'Параметърът --data-dir не посочва папка. Записва се така: --data-dir=<път>.';

  @override
  String get dataFolder_otherFolderHint =>
      'При стартиране на копие на приложението може да му се зададе собствена папка с данни: --data-dir=<път>. Относителният път се брои от папката на приложението.';

  @override
  String dataFolder_details(String error) {
    return 'Подробности: $error';
  }

  @override
  String get dataTransfer_offerTitle =>
      'Открити са данни от предишна инсталация';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Преди приложението пазеше данните си в системните папки. Те могат да бъдат копирани в тази папка с данни:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Откъде да се копира:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Размер: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Размер: изчислява се…';

  @override
  String get dataTransfer_offerCopiedBefore => 'Тези данни вече са копирани:';

  @override
  String get dataTransfer_offerNote =>
      'Изходните папки остават непроменени. Преди копирането затворете другите работещи копия на приложението.';

  @override
  String get dataTransfer_copy => 'Копирай';

  @override
  String get dataTransfer_startEmpty => 'Започни с празни данни';

  @override
  String get dataTransfer_progressTitle => 'Копиране на данните';

  @override
  String dataTransfer_progress(String copied, String total) {
    return 'Копирани $copied от $total';
  }

  @override
  String get dataTransfer_progressNote =>
      'Ако затворите прозореца, копирането ще прекъсне и при следващото стартиране ще бъде предложено отново.';

  @override
  String get dataTransfer_failedTitle => 'Данните не можаха да бъдат копирани';

  @override
  String get dataTransfer_failedBody =>
      'Изходните папки не са променени. При следващото стартиране копирането ще бъде предложено отново; преди това затворете другите копия на приложението.';

  @override
  String get dataCleanup_title => 'Да се изтрият ли старите данни?';

  @override
  String get dataCleanup_body =>
      'При едно от предишните стартирания данните бяха копирани в тази папка с данни. Оригиналите още са в системните папки и могат да бъдат изтрити, ако тук всичко е на мястото си:';

  @override
  String get dataCleanup_note =>
      'На другите нови копия на приложението тези данни повече няма да се предлагат. От общите папки за временни файлове и документи се изтриват само файловете, копирани тук.';

  @override
  String get dataCleanup_keep => 'Запази';

  @override
  String get dataCleanup_progress => 'Изтриване на старите данни…';

  @override
  String dataCleanup_partial(int count) {
    return 'Някои стари папки не можаха да бъдат изчистени ($count): файловете им може да се държат от друго работещо копие на приложението. При следващото стартиране въпросът ще се повтори.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Използване и за последното съобщение на автора';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Изключено: отговорът на последното съобщение на автора съдържа само споменаване. Включено: правилно се обработва случаят, когато последното съобщение при вас и при останалите не съвпада и това са различни съобщения.';

  @override
  String get channelPath_deliveryConfirmedPath =>
      'Доставката е потвърдена по пътя';

  @override
  String get channelPath_deliveryPathUnknown =>
      'За това съобщение още не е получено потвърждение за доставка или маршрутът не можа да бъде определен.';

  @override
  String get channelPath_deliveredDirectly =>
      'Доставено директно, без повторители';

  @override
  String get channelPath_incompletePathsNote =>
      'Пакетите на личните съобщения носят само оставащите скокове, а не пълния маршрут: всеки следващ повторител премахва себе си от оставащия път.';

  @override
  String get discoveredContacts_previouslyHeard => 'по-рано чути възли';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'За фоновия режим е нужно: $requirement. Докоснете опцията отново, за да преминете към следващото разрешение.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'Фоновият режим е изключен, още липсва: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications => 'разрешение за известия';

  @override
  String get map_wardriveRequirementLocationServices =>
      'включено местоположение на телефона';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'достъп до местоположението „Винаги“';

  @override
  String get map_wardriveRequirementBattery =>
      'изключена оптимизация на батерията за приложението';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'разрешена фонова активност (без ограничение в настройките на батерията)';

  @override
  String get settings_modSettingsSenderNameScale =>
      'Размер на имената на подателите';

  @override
  String get reviewMode_dialogTitle => 'Вход в режим за преглед?';

  @override
  String get reviewMode_dialogBody =>
      'Режимът за преглед се свързва със симулирано радио с примерни контакти, канали и съобщения. Не е нужно реално радио.';

  @override
  String get reviewMode_confirm => 'Вход';

  @override
  String get reviewMode_cancel => 'Отказ';

  @override
  String get reviewMode_banner => 'Режим за преглед — симулирани данни';

  @override
  String get reviewMode_sendTest => 'Тестово съобщение';

  @override
  String get reviewMode_testSent => 'Скоро ще пристигне тестово съобщение.';

  @override
  String get reviewMode_exit => 'Изход';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Режимът за преглед не можа да се стартира: $error';
  }

  @override
  String get channels_waitForSync =>
      'Каналите все още се зареждат от радиото. Опитайте отново, когато синхронизацията приключи.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Името е твърде дълго (макс. $maxBytes байта).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: въведете стойност';
  }

  @override
  String get losMapDetailTooltip => 'Детайл на картата';

  @override
  String get losUnitsTooltip => 'Единици';

  @override
  String get losDistance => 'Разстояние';

  @override
  String get losClearance => 'Просвет';

  @override
  String get losBlockedBy => 'Блокирано от';

  @override
  String get losObstruction => 'Препятствие';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance от A';
  }

  @override
  String get losWorstBadge => 'НАЙ-ЛОШО';

  @override
  String losBlockedAmount(Object amount) {
    return 'Блокирано $amount';
  }

  @override
  String get losFromA => 'От A';

  @override
  String get losFromB => 'От B';

  @override
  String get losElevation => 'Височина';

  @override
  String get losCenterOnMap => 'Центрирай на картата';

  @override
  String get losStatusClear => 'Ясно';

  @override
  String get losStatusMarginal => 'Гранично';

  @override
  String get losStatusBlocked => 'Блокирано';

  @override
  String get losStatusCheckingShort => 'Проверка';

  @override
  String get losStatusNoResult => 'Няма резултат';

  @override
  String get losSelectedPill => 'Избрано';

  @override
  String get gif_tapToLoad => 'Докоснете, за да заредите GIF';

  @override
  String get gif_loadFailedRetry =>
      'GIF не може да се зареди\nДокоснете за повторен опит';

  @override
  String get qr_cameraPermissionDenied =>
      'Достъпът до камерата е отказан.\nМоля, разрешете достъп до камерата в настройките.';

  @override
  String get qr_cameraUnsupported =>
      'Камерата не се поддържа на това устройство.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Камерата не можа да се стартира.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'Моделът за изображения не можа да се изтегли: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Скриване: скрит, докато не напуснете картата.';

  @override
  String get map_markerRemoveHint =>
      'Премахване: остава скрит, докато не го възстановите от менюто за филтър.';

  @override
  String get map_markerRemoved => 'Маркерът е премахнат';

  @override
  String get map_restoreRemovedMarkers =>
      'Възстановяване на премахнатите маркери';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count премахнати';
  }

  @override
  String map_markersRestored(Object count) {
    return 'Възстановени маркери: $count';
  }

  @override
  String get map_setLocationConfirmTitle => 'Задаване като ваша локация?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Вашият възел ще обявява тази позиция:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Задай локация';

  @override
  String get map_locationSetSuccess => 'Локацията на възела е обновена';

  @override
  String get map_locationSetFailed =>
      'Устройството не потвърди новата локация. Опитайте отново.';

  @override
  String map_poiClusterTitle(Object count) {
    return '$count маркера тук';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '$count споделени маркера. Докоснете, за да ги видите.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Вие и $count маркера';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Споделен маркер: $label';
  }

  @override
  String map_nodeMarkerSemantics(Object name, Object status, Object type) {
    return '$name, $type, $status';
  }

  @override
  String mapCache_zoomLevel(Object zoom) {
    return 'Мащаб $zoom';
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
    return 'Изтеглянето е отменено. Кеширани плочки: $count.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Районът е твърде голям';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Този район изисква $count плочки, повече от лимита от $max. Изберете по-малък район или по-малък максимален мащаб.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Това изтрива всяко съобщение в този разговор от това устройство. Действието не може да бъде отменено.';

  @override
  String get channels_clearChatConfirm =>
      'Това изтрива всяко съобщение в този канал от това устройство, включително получените изображения. Действието не може да бъде отменено.';

  @override
  String get channels_timeNow => 'сега';

  @override
  String channels_timeMinutes(Object minutes) {
    return '$minutesм';
  }

  @override
  String channels_timeHours(Object hours) {
    return '$hoursч';
  }

  @override
  String channels_timeDays(Object days) {
    return '$daysд';
  }

  @override
  String channels_indexChip(Object index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Неизвестен';

  @override
  String get pathMap_noSelfGpsFix => 'Локалният възел няма GPS фиксиране';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Пътната трасировка не можа да бъде изпратена: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Данните за надморска височина изискват интернет връзка';

  @override
  String get losResultStale =>
      'Остарял резултат: височината на антената е променена';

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
  String get telemetry_loading => 'Зареждане на телеметрия…';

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
      'Няма връзка с радио. Свържете се и опитайте отново.';

  @override
  String get settings_requiresConnection =>
      'Свържете се с радио, за да използвате това';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Невалидна TX мощност (от $min до $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved =>
      'Настройките на контакта са запазени';

  @override
  String get settings_batteryToggleHint =>
      'Докоснете, за да превключите между процент и напрежение';

  @override
  String get settings_publicKeyCopyHint => 'Копиране на публичния ключ';

  @override
  String get settings_locationClearHelper =>
      'Оставете и двете полета празни, за да премахнете локацията си.';

  @override
  String get settings_locationCleared => 'Локацията е премахната';

  @override
  String get settings_regionFetchDiscovering =>
      'Търсене на близки ретранслатори…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Запитване към ретранслатор $current от $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Все още няма известни ретранслатори. Добавете ретранслатор като контакт или изчакайте някой да обяви присъствие, после опитайте отново.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Нито един близък ретранслатор не отговори. Приближете се до ретранслатор и опитайте отново.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Маршрутизиране';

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
  String get appSettings_imageMessagesSection => 'Съобщения с изображения';

  @override
  String get appSettings_showApiKey => 'Показване на API ключа';

  @override
  String get appSettings_hideApiKey => 'Скриване на API ключа';

  @override
  String get translation_defaultModelName => 'Модел';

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
  String get repeater_radioDisconnected => 'Радиото е изключено';

  @override
  String get repeater_radioDisconnectedHint =>
      'Свържете се отново с радиото, за да изпращате команди, да опреснявате или да запазвате промени.';

  @override
  String get repeater_cliSend => 'Изпрати команда';

  @override
  String get repeater_cliCopyTranscript => 'Копирай транскрипта';

  @override
  String get repeater_cliShareTranscript => 'Сподели транскрипта';

  @override
  String get repeater_cliTranscriptCopied => 'Транскриптът е копиран';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Да се изчисти ли историята на командите? Действието не може да бъде отменено.';

  @override
  String get repeater_cliSearchCommands => 'Търсене на команди';

  @override
  String get repeater_cliNoMatchingCommands => 'Няма съвпадащи команди';

  @override
  String get debugLog_clearConfirm =>
      'Да се изчистят ли всички записи в дневника? Действието не може да бъде отменено.';

  @override
  String get repeater_unsavedChangesTitle => 'Незапазени промени';

  @override
  String get repeater_unsavedChangesMessage =>
      'Имате промени, които не са запазени в ретранслатора.';

  @override
  String get repeater_discardChanges => 'Отхвърли';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: командата е изпратена. Ретранслаторът не отговаря на тази команда.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $value не е валидна стойност';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'TX мощността $value е извън диапазона (от $min до $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'Частният ключ трябва да е точно $length шестнадесетични знака';
  }

  @override
  String get contacts_advertFailed => 'Рекламата не можа да бъде изпратена';

  @override
  String get contacts_manageGroups => 'Управление на групи';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Префикс на ключа $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Свързан с';

  @override
  String get usbChooseSerialPort => 'Изберете сериен порт';

  @override
  String neighbors_durationSeconds(Object seconds) {
    return '$secondsс';
  }

  @override
  String neighbors_durationMinutes(Object minutes, Object seconds) {
    return '$minutesм $secondsс';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hoursч $minutesм';
  }

  @override
  String get channels_dataScopeQuestion =>
      'Да се изтрият ли данните на канала само за този възел или в обединената история на всички възли в приложението?';

  @override
  String get channels_dataScopeThisNode => 'Този възел';

  @override
  String get channels_dataScopeAllNodes => 'Всички възли';

  @override
  String get chat_historyLinkBanner =>
      'Открита е история на съобщенията за контакт със същото име, но с друг ключ.';

  @override
  String get chat_historyLinkAttach => 'Свържи';

  @override
  String get chat_historyLinkTitle => 'Да се свърже ли историята?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'Открита е история за контакт с име „$name“, но с друг ключ ($key). Свържете я с този разговор само ако сте сигурни, че това е същият човек, а не съименник. Тогава двата ключа ще станат един контакт в приложението.';
  }

  @override
  String get chat_historyLinked => 'Историята е свързана.';

  @override
  String get scanner_getNodeTitle => 'Нуждаете се от нов възел?';

  @override
  String get scanner_getNodeBody =>
      'Колкото портфейл, работи с MeshCore, двулентов GPS, водоустойчив, батерия за 5 дни.';

  @override
  String get scanner_getNodeAction => 'Вземете го тук';

  @override
  String get scanner_getNodeDisclosure =>
      'Партньорска връзка: всяка покупка подкрепя MeshCore Open.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Мрежова карта';

  @override
  String get networkMap_uploadTitle =>
      'Споделяне на това, което чува моето радио';

  @override
  String get networkMap_uploadExplanation =>
      'Когато това е включено и радиото е свързано, приложението изпраща към мрежовата карта на MeshCore Open кратко обобщение на пакетите, които радиото ви чува, за да може всеки да вижда кои повторители съществуват и как са свързани. Изпращат се типът, маршрутът, броят хопове, силата на сигнала и размерът на всеки пакет, както и имената на повторителите и приблизителното им местоположение от техните собствени обяви. Никога не се изпращат текст на съобщения, кой с кого говори, имена на канали, вашите контакти или точното ви местоположение: координатите се закръглят до около 2 км, а приложението получава нов случаен ID всеки ден.';

  @override
  String get networkMap_whatWeCollect => 'Какво събираме';

  @override
  String get networkMap_promptTitle => 'Ще помогнете ли за мрежовата карта?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open може да споделя това, което радиото ви чува, с публичната мрежова карта на map.meshcoreopen.org, за да може всеки да вижда кои повторители съществуват и как са свързани.\n\nНикога не се изпращат текст на съобщения, кой с кого говори, имена на канали, вашите контакти или точното ви местоположение. Координатите се закръглят до около 2 км.';

  @override
  String get networkMap_promptSettingsHint =>
      'Можете да промените това по всяко време в Настройки → Настройки на приложението → Мрежова карта.';

  @override
  String get networkMap_promptAccept => 'Споделям';

  @override
  String get networkMap_promptDecline => 'Не, благодаря';

  @override
  String get networkMap_statusOff => 'Изключено. Нищо не се изпраща.';

  @override
  String get networkMap_statusWaiting =>
      'Включено. Изчакване на връзка с радио.';

  @override
  String get networkMap_statusNothingSent =>
      'Включено. Още нищо не е изпратено.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Последно изпращане: $time. Пакети днес: $count.';
  }

  @override
  String get networkMap_sourceLocal => 'Локална';

  @override
  String get networkMap_sourceOnline => 'Онлайн';

  @override
  String get networkMap_sourceBoth => 'И двете';

  @override
  String get networkMap_sourceLocalHint => 'Възли, чути от вашето радио';

  @override
  String get networkMap_sourceOnlineHint =>
      'Ретранслатори от онлайн картата на мрежата';

  @override
  String get networkMap_sourceBothHint =>
      'Възлите на радиото и онлайн картата на мрежата';

  @override
  String get networkMap_zoomInHint =>
      'Увеличете, за да видите онлайн мрежовата карта';

  @override
  String get networkMap_loadFailed =>
      'Онлайн мрежовата карта не можа да се зареди';

  @override
  String get networkMap_inYourContacts => 'В контактите ви';

  @override
  String get networkMap_status => 'Статус';

  @override
  String get networkMap_statusActive => 'Активен през последния час';

  @override
  String get networkMap_statusRecent => 'Чут през последното денонощие';

  @override
  String get networkMap_statusStale => 'Отдавна не е чут';

  @override
  String get networkMap_confirmed => 'Потвърден';

  @override
  String get networkMap_singleSource => 'Един източник, още непотвърден';

  @override
  String get networkMap_reports => 'Доклади';

  @override
  String get networkMap_locationEstimated =>
      'Приблизително местоположение, изчислено по тези, които са го чули';

  @override
  String get networkMap_locationAdvertised =>
      'Приблизително местоположение, от собствената му обява';

  @override
  String get networkMap_heardByRadio => 'Чут от вашето радио';

  @override
  String get networkMap_inYourArea => 'Във вашия район';

  @override
  String get networkMap_farAway =>
      'Далече. Управлението няма да стигне до него.';

  @override
  String get networkMap_addToContacts => 'Добави към контактите';

  @override
  String get networkMap_manage => 'Управление';

  @override
  String get networkMap_addedToContacts => 'Добавено към контактите';

  @override
  String get networkMap_addFailed => 'Неуспешно добавяне към контактите';

  @override
  String get networkMap_unnamed => 'Неназован повторител';

  @override
  String get channelPath_sendAttemptsLabel => 'Опити за изпращане';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Скриване на превключвателя за заглушаване на канала';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Пауза преди повторно изпращане: $seconds с';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count опита',
      one: '$count опит',
    );
    return 'Не се разпространи в мрежата за $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Подател';

  @override
  String get channels_senderNameDefault => 'по подразбиране';

  @override
  String get channels_senderNameTitle => 'Име на подателя';

  @override
  String get channels_senderNameBody =>
      'Можете да смените името за този канал.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max байта';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Канал с подпис MCMP изпраща под името на възела.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Нужен е фърмуер с код на версията 13 или по-нов.';

  @override
  String get channels_senderNamePrivateRegion =>
      'Ключът на региона се пази на повторителя, затова името не може да бъде сменено.';

  @override
  String get channels_senderNameResetBySign =>
      'Името на подателя, зададено за канала, ще бъде нулирано.';

  @override
  String get powerSaving_title => 'Пестене на енергия';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Анализиране на напредъка само при изпращане';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Не анализира радиокадрите за напредъка на личната доставка, докато няма следени изпращания. Приемането на съобщения и потвържденията за доставка се запазват.';

  @override
  String get powerSaving_cacheChannelKeyHashes =>
      'Кеширане на параметрите на каналите';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Използва повторно изчисления хеш на непроменен ключ на канал при обработката на входящи пакети. Проверката и дешифрирането на съобщенията се запазват.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Спиране на скритите анимации на статуса';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Спира точките на изпращане и пулсирането на индикаторите извън видимата област, под друг екран и при неактивно приложение. На екрана анимацията се запазва.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Статични индикатори на статуса';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Заменя анимацията на точките на изпращане и плавното пулсиране със статични индикатори, включително на екрана. Статусите, броячите на повторенията и обработката на изпращането се запазват.';

  @override
  String get powerSaving_reduceBlePluginLogs => 'По-малко служебни BLE журнали';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Намалява служебния изход на Bluetooth на Android, iOS и macOS. Предупрежденията, грешките и журналът на кадрите на приложението се запазват. На Windows, Linux и в браузъра няма ефект.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Отлагане на описанието на кадрите в журнала';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Създава текстовото описание, когато е нужно за показване или копиране. Данните на кадъра и времето на записа се запазват веднага; съставът на журнала и защитата на личните данни не се променят.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'Интервал на обновяване на интерфейса';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Обединява обичайните обновявания при поток от събития. По-големият интервал прави показването по-малко оперативно. Обработката на пакетите и потвържденията не се забавя; промените в състоянието на връзката запазват предишния прозорец от 50 мс.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds мс';
  }

  @override
  String get powerSaving_profile => 'Профил';

  @override
  String get powerSaving_disabled => 'Изключено';

  @override
  String get powerSaving_balanced => 'Балансиран';

  @override
  String get powerSaving_economical => 'Икономичен';

  @override
  String get powerSaving_maximum => 'Максимална икономия';

  @override
  String get powerSaving_custom => 'Собствени настройки';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Интервал на радиостатистиката при скрит екран';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds с';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Действа, когато екранът с радиостатистиката е закрит от друг екран или приложението е неактивно. На видимия екран обновяването остава веднъж в секунда. Други функции могат да изискват по-често обновяване.';

  @override
  String get powerSaving_customDescription =>
      'Минималните стойности запазват първоначалното поведение. Собствените настройки се пазят отделно от готовите профили.';

  @override
  String get powerSaving_presetDescription =>
      'Стойностите на готовия профил са фиксирани. За да променяте параметрите поотделно, изберете „Собствени настройки“.';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Спиране на запитванията за скрития радиоиндикатор';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Изключва запитванията за индикатора, когато е скрит, закрит от друг екран или приложението е неактивно. Изпращането на съобщения и другите потребители на запитванията запазват нужните обновявания.';

  @override
  String get powerSaving_batteryInterval =>
      'Интервал на запитване на батерията на възела';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Действа при отворено приложение и във фонов режим. Прагът на тишина за контрол на връзката: $minutes мин; по-големият интервал забавя откриването на мълчаща връзка. Ръчното обновяване остава достъпно.';
  }

  @override
  String get powerSaving_gpsInterval =>
      'Интервал на обновяване на GPS на възела';

  @override
  String get powerSaving_gpsDescription =>
      'Действа при отворено приложение и във фонов режим, само ако GPS е включен на възела. По-големият интервал намалява актуалността на показаните координати на възела. GPS на телефона и wardrive се настройват отделно.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Спиране на почистването на изображения в покой';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'Почистването се изпълнява само докато има незавършени изображения или временно запазени данни за защита от дубликати. Срокът за изчакване на липсващите пакети не се променя.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Спиране на скритите GIF';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Спира показването на кадрите на GIF извън видимата област, под друг екран и при неактивно приложение. При връщане показването се възобновява, ако GIF не е бил поставен на пауза ръчно.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Пауза между повторните свързвания във фонов режим';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Само BLE и TCP, след първите шест паузи от 1/2/4/8/16/30 секунди. Действа при неактивно приложение; връщането в приложението възстановява обичайния график. По-дългата пауза може да забави възстановяването на връзката. Времето за свързване се добавя към паузата.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'Разрешаване на заспиване на CPU винаги, когато е възможно';

  @override
  String get powerSaving_cpuSleepBle => 'При BLE връзка';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Разрешава на устройството да заспива между операциите. Отделните отметки действат във фонов режим; заспиването трябва да се разрешава от всички активни сценарии. Общата отметка действа независимо от сценария.';

  @override
  String get powerSaving_cpuSleepProxy => 'При работещо companion-прокси';

  @override
  String get powerSaving_cpuSleepTcp => 'При TCP връзка';

  @override
  String get powerSaving_cpuSleepTitle => 'Заспиване на CPU (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'При работещ wardrive';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Винаги, без изключения';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Напълно освобождава нашите задържания на CPU, включително по време на операции. Заспиването на устройството може да ги забави или прекъсне. Задържанията на Android и други компоненти не се променят.';

  @override
  String get powerSaving_blePriorityTitle => 'Режим на BLE връзката с възела';

  @override
  String get powerSaving_blePriorityDescription =>
      'Прилага се след повторно свързване с възела. Първоначалният режим не изисква промени; High дава приоритет на скоростта, Low power на пестенето на енергия. Действителните параметри избират Android и възелът; икономичният режим може да забави обмена.';

  @override
  String get powerSaving_bleOriginal => 'Първоначален';

  @override
  String get powerSaving_bleBalanced => 'Балансиран (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Висока скорост (High)';

  @override
  String get powerSaving_bleLowPower => 'Пестене на енергия (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock => 'Без задържане на Wi-Fi за TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Разрешава обичайното пестене на енергия на Wi-Fi при TCP връзка с възела, включително през Tailscale. Прилага се веднага, на екрана и във фонов режим; фоновата услуга и настройката за заспиване на CPU се запазват. На някои устройства са възможни забавяния или прекъсвания на връзката.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Ограничаване на презаписа на статистиката за доставка';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Обновява само променената част от натрупаната статистика за доставка. Съдържанието и редът не се променят, записът не се отлага допълнително.';

  @override
  String get powerSaving_iosImmortalizerTitle =>
      'iOS: задържане във фонов режим';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Експериментални параметри на вграденото задържане на TCP във фонов режим. Достъпни са чрез „Собствени настройки“; първоначалните стойности запазват сегашното поведение. Защитата на кадрите и GPU остава включена.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Спиране на планирането на UI кадри във фонов режим';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Облекчена обработка на native hooks';

  @override
  String get powerSaving_iosImmortalizerMode =>
      'Режим на задържане във фонов режим';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Стандартен (hooks и тихо аудио)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Без аудио (експеримент)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Без тихо аудио iOS може да спре приложението и доставката на съобщения. Аудиопараметрите се запазват, но в този режим не се прилагат.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'Честота на файла с тишина';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Първоначална: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'Според действителния аудиоизход';

  @override
  String get powerSaving_iosImmortalizerBuffer => 'Предпочитан аудиобуфер I/O';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Заявка към iOS, а не гарантирана хардуерна продължителност. „Системна“ оставя първоначалното предпочитание. Приетата стойност вижте в диагностиката.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'Системна (първоначално предпочитание)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Дължина на цикъла с тишина';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Първоначално 1 секунда. По-дългият PCM цикъл заема повече памет; икономия на батерия засега не е установена.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'CLI на възела: $nodeName';
  }

  @override
  String get companionCli_description => 'Служебна конзола на свързания възел';

  @override
  String get companionCli_noNode => 'Няма избран възел';

  @override
  String get companionCli_localOnly =>
      'Командите се изпълняват само на текущия свързан възел';

  @override
  String get companionCli_sharedHistory => 'Обща история с посочване на възела';

  @override
  String get companionCli_empty =>
      'Историята на конзолата е празна. Опитайте командата ver.';

  @override
  String get companionCli_command => 'Команда';

  @override
  String get companionCli_send => 'Изпълни командата';

  @override
  String get companionCli_emptyReply => 'Получен е празен отговор';

  @override
  String get companionCli_unavailable =>
      'За изпращане е нужен свързан companion възел с версия на протокола 14 или по-нова (MeshCore 1.18+). Историята остава достъпна за преглед.';

  @override
  String get companionCli_busy => 'Изчакайте отговора на текущата команда.';

  @override
  String get companionCli_invalidCommand =>
      'Въведете една команда без нов ред и нулеви байтове, поне два байта UTF-8.';

  @override
  String get companionCli_tooLong =>
      'Командата надвишава допустимата дължина: максимум 172 байта UTF-8; параметрите на set radio са максимум 131 байта.';

  @override
  String get companionCli_tagExhausted =>
      'Идентификаторите на CLI заявките са изчерпани. Рестартирайте приложението, за да започнете нова безопасна сесия.';

  @override
  String get companionCli_timeout =>
      'Отговорът не беше получен навреме. Командата може да е изпълнена; автоматично повторение няма. Връзката се обновява.';

  @override
  String get companionCli_protocolError =>
      'Възелът или проксито отхвърлиха заявката.';

  @override
  String get companionCli_disconnected =>
      'Връзката или възелът се промениха. Изпълнението на командата не се възобновява автоматично.';

  @override
  String get companionCli_historyError =>
      'Историята на конзолата не можа да бъде прочетена или запазена.';

  @override
  String get companionCli_sendFailed =>
      'Изпращането на командата не можа да бъде потвърдено. Автоматично повторение няма.';

  @override
  String get cliHistory_temporary =>
      'В браузъра историята на CLI се пази само до презареждане на страницата. Тя не се записва в настройките.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Да се изчисти ли историята на тази конзола за текущия възел? Историята на другите възли ще се запази. Изпълняваната команда няма да бъде отменена.';

  @override
  String get companionCli_helpNote =>
      'Командите се изпълняват на свързания companion възел. Докоснете команда, за да я вмъкнете, заменете параметрите <...> и докоснете изпращане. Наличността зависи от фърмуера и платката.';

  @override
  String get companionCli_helpGetTimezone =>
      'Показва настроеното отместване спрямо UTC в часове.';

  @override
  String get companionCli_helpSetTimezone =>
      'Задава отместването спрямо UTC от −12 до +14 часа, включително дробно.';

  @override
  String get companionCli_helpSetPin =>
      'Задава PIN за BLE. След set pin въведете собствен цифров PIN.';

  @override
  String get companionCli_helpGetCad =>
      'Показва дали откриването на активност в канала (CAD) е включено.';

  @override
  String get companionCli_helpSetCad =>
      'Включва или изключва откриването на активност в канала (CAD).';

  @override
  String get companionCli_helpGetRxGain =>
      'Показва състоянието на повишеното усилване при приемане на радиочипа.';

  @override
  String get companionCli_helpSetRxGain =>
      'Включва или изключва повишеното усилване при приемане. Изисква поддръжка от драйвера на радиочипа.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Показва режима на дължината на хеша на пътя на flood пакетите: 0 — 1 байт, 1 — 2 байта, 2 — 3 байта на скок.';

  @override
  String get companionCli_helpSetTx =>
      'Задава мощността на предаване на LoRa в dBm и веднага я прилага чрез драйвера на радиочипа.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Тези команди са налични само в компилации с Wi-Fi интерфейс. Промените в настройките изискват рестартиране.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Показва настроеното име на Wi-Fi мрежата (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Показва запазената парола за Wi-Fi като явен текст.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Показва дали Wi-Fi е разрешен в настройките: 0 или 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Показва дали възелът в момента е свързан с Wi-Fi.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Показва IP адреса на възела в Wi-Fi мрежата или липсата на връзка.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Задава името на Wi-Fi мрежата. За прилагане е нужно рестартиране.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Задава паролата за Wi-Fi. За прилагане е нужно рестартиране.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Разрешава (1) или забранява (0) Wi-Fi. За прилагане е нужно рестартиране.';

  @override
  String get companionCli_helpClearWifi =>
      'Изтрива запазените име на мрежата и парола за Wi-Fi. За прилагане е нужно рестартиране.';

  @override
  String get companionCli_helpHardwareTitle => 'Команди за конкретни платки';

  @override
  String get companionCli_helpHardwareNote =>
      'Командите за усилване на FEM зависят от платката и входния модул. Командите за вентилатора са налични на T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Показва режима на вентилатора, температурата, състоянието и времето за охлаждане на T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Задава режима на вентилатора на T-Beam 1W: включен, изключен или автоматичен.';

  @override
  String get companionCli_helpSetFanLow =>
      'Задава долния температурен праг на вентилатора в °C: 0–100, под fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Задава горния температурен праг на вентилатора в °C: над fan.lo, не повече от 120.';

  @override
  String get updates_automaticCheck => 'Проверка за обновления в GitHub';

  @override
  String get updates_check => 'Проверка за обновления';

  @override
  String get updates_checking => 'Проверка за обновления…';

  @override
  String get updates_available => 'Има обновление! Отворете изданията…';

  @override
  String get updates_found =>
      'Налична е нова версия! Натиснете, за да отворите страницата с изданията.';

  @override
  String get updates_notFound => 'Не са намерени обновления';

  @override
  String get updates_failed => 'Неуспешна проверка за обновления';

  @override
  String get updates_commitUnknown => 'не е посочен';

  @override
  String get updates_errorMissingCommit =>
      'Компилацията не съдържа пълния SHA на комита на приложението.';

  @override
  String get updates_errorUnknownCommit =>
      'Комитът на инсталираната компилация не е достъпен в хранилището на GitHub.';

  @override
  String get updates_errorDiverged =>
      'Историите на инсталираната компилация и изданието са се разклонили; не може да се определи коя е по-нова.';

  @override
  String get updates_errorNetwork =>
      'GitHub е недостъпен. Проверете интернет връзката.';

  @override
  String get updates_errorTimeout => 'GitHub не отговори навреме.';

  @override
  String get updates_errorRateLimit =>
      'GitHub временно ограничи заявките. Опитайте отново по-късно.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub върна HTTP грешка $code.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub върна невалидни данни за изданието или комита.';

  @override
  String get updates_errorStorage =>
      'Състоянието на проверката за обновления не можа да бъде запазено.';

  @override
  String get updates_errorBrowser =>
      'Страницата с изданията не можа да бъде отворена в браузъра.';

  @override
  String get notification_lowBatteryTitle => 'Нисък заряд на батерията';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Зарядът на батерията на $deviceName е $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Радионастройките са приложени, но устройството не потвърди новия размер на хеша на маршрута';

  @override
  String get channels_notificationSettings => 'Настройки за известия';

  @override
  String get channels_notifyAll => 'Всички съобщения';

  @override
  String get channels_notifyMentionsOnly => 'Само споменавания';

  @override
  String get channels_notifyNone => 'Заглушено';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Известия: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Няколко контакта имат този префикс. Името е само предположение; действията с контакт не са достъпни за този запис.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Докоснете още възли, за да добавите хопове, изберете как се връща трасето, след което докоснете Пусни трасиране на пътя.';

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
  String get map_pathTraceModeRoundTrip => 'Отиване и връщане';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Трасето минава през тези хопове и се връща по същия път.';

  @override
  String get map_pathTraceModeAsEntered => 'Както е въведено';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Трасето следва точно тези хопове. Добавете сами хоповете обратно към вас.';

  @override
  String get map_pathTraceViewLast => 'Преглед на последния резултат';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'Радиото не потвърди премахването. Контактът не беше премахнат.';

  @override
  String get contacts_removeAutoAddNote =>
      'Радиото ви автоматично добавя този тип контакт, така че той ще се върне при следващия му advert. Изключете автоматичното добавяне в настройките на контактите, за да остане премахнат.';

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
      'Присъединете се към канал или общност чрез QR код.';

  @override
  String get channels_joinChannelTitle => 'Присъединяване към канал';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Да се добави ли \"$name\" към радиото ви?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" вече е на радиото ви';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Обнови местоположението';

  @override
  String get map_locationUpdated => 'Местоположението е обновено';

  @override
  String map_locationNotShared(String name) {
    return '$name отговори без местоположение';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Няма отговор от $name';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Максимален брой скокове при Flood за Advert';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Максимален брой скокове, които може да премине разпространен Advert (0-64, по подразбиране 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Максимален брой скокове при Flood без обхват';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Максимален брой скокове за Flood без регионален обхват (0-64, по подразбиране 64). Ниска стойност, например 3, запазва трафика без обхват локален.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Като максимума при Flood';

  @override
  String get repeater_rxDelay => 'Забавяне на приемането';

  @override
  String get repeater_rxDelayHelper =>
      'Задържа Flood пакети, чути със слаб сигнал, преди препращане, така че пътищата със силен сигнал да са първи и да се изпращат по-малко дубликати (0-20, 0 го изключва).';

  @override
  String get repeater_cad => 'Откриване на активност в канала';

  @override
  String get repeater_cadHelper =>
      'Слуша за активност преди предаване и изчаква, докато каналът е зает. Работи заедно с прага на смущенията.';

  @override
  String get repeater_adcMultiplier =>
      'Калибриране на напрежението на батерията';

  @override
  String get repeater_adcMultiplierHelper =>
      'Множител за отчитането на напрежението на батерията (0-10). 0 използва стойността по подразбиране на платката.';

  @override
  String get repeater_boardSupportNote =>
      'Не всяка платка поддържа това. Неподдържаните платки отхвърлят промяната.';

  @override
  String get repeater_extraSf => 'Допълнителни фактори на разпространение (SF)';

  @override
  String get repeater_extraSfHelper =>
      'До 3 допълнителни фактора на разпространение (SF), които да се слушат едновременно, разделени със запетаи (например 9,10). Оставете празно, за да изключите.';

  @override
  String get repeater_lr2021Only =>
      'Само за репийтъри с радио LR2021. Другите репийтъри нямат тази настройка и я отхвърлят.';

  @override
  String get chatBackground_choosePicture => 'Избери снимка';

  @override
  String get chatBackground_fade => 'Избледняване';

  @override
  String get chatBackground_none => 'Няма';

  @override
  String get chatBackground_picture => 'Снимка';

  @override
  String get chatBackground_pictureFailed =>
      'Тази снимка не може да се използва';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Вашата тема „$name“ задава фона във всички чатове. Изключете това в темата, за да използвате този фон.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Само за този чат';

  @override
  String get chatBackground_title => 'Фон на чата';

  @override
  String get themes_accent => 'Акцент';

  @override
  String get themes_accentHelp =>
      'Бутони, подчертавания и вашите балончета със съобщения';

  @override
  String get themes_background => 'Фон';

  @override
  String get themes_backgroundHelp => 'Тъмният фон прави тъмна тема';

  @override
  String get themes_builtIn => 'Вградени';

  @override
  String get themes_chatBackground => 'Фон на чата';

  @override
  String get themes_chatBackgroundEverywhere => 'Използвай във всички чатове';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Заменя и фоновете, зададени на отделни чатове';

  @override
  String get themes_chatBackgroundHelp =>
      'Показва се в чатове, които нямат свой фон';

  @override
  String get themes_codeCopied => 'Кодът на темата е копиран';

  @override
  String get themes_copyCode => 'Копирай кода на темата';

  @override
  String themes_copyName(String name) {
    return '$name (копие)';
  }

  @override
  String get themes_create => 'Създай тема';

  @override
  String get themes_customize => 'Персонализирай копие';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Стандартни цветове, следва настройката Светла / Тъмна';

  @override
  String themes_deleteConfirm(String name) {
    return 'Да изтрия ли темата „$name“?';
  }

  @override
  String get themes_editTitle => 'Редактиране на тема';

  @override
  String get themes_exportAll => 'Експортирай моите теми';

  @override
  String get themes_exportFailed => 'Темите не можаха да се експортират';

  @override
  String get themes_exportFile => 'Експортирай във файл';

  @override
  String get themes_hexColor => 'Шестнадесетичен цвят';

  @override
  String get themes_iconChanged => 'Променена';

  @override
  String get themes_iconPictureFailed => 'Тази снимка не може да се използва';

  @override
  String get themes_iconRepeater => 'Повторители';

  @override
  String get themes_iconReset => 'Използвай иконата по подразбиране';

  @override
  String get themes_iconRoom => 'Стаи';

  @override
  String get themes_iconSend => 'Бутон за изпращане';

  @override
  String get themes_iconSensor => 'Сензори';

  @override
  String get themes_iconUsePicture => 'Използвай снимка';

  @override
  String get themes_icons => 'Икони';

  @override
  String get themes_iconsHelp =>
      'Докоснете икона, за да я смените с друга икона или със своя снимка';

  @override
  String get themes_import => 'Импортирай тема';

  @override
  String get themes_importFile => 'Импортирай от файл';

  @override
  String get themes_importFileNone => 'Във файла не са намерени теми';

  @override
  String themes_importFileResult(int count) {
    return 'Импортирани теми: $count';
  }

  @override
  String get themes_importHint => 'Поставете код на тема';

  @override
  String get themes_importInvalid => 'Това не е валиден код на тема';

  @override
  String themes_imported(String name) {
    return 'Добавена тема „$name“';
  }

  @override
  String get themes_lowContrast => 'Акцентът трудно се вижда на този фон';

  @override
  String get themes_mapMarkers => 'Маркери на картата';

  @override
  String get themes_mapMarkersHelp =>
      'Сменете маркерите за възлите и за вас на картата';

  @override
  String get themes_myThemes => 'Моите теми';

  @override
  String get themes_myThemesEmpty =>
      'Направете своя тема, като изберете фон и акцентен цвят.';

  @override
  String get themes_name => 'Име';

  @override
  String get themes_nameRequired => 'Дайте име на темата си';

  @override
  String get themes_newTitle => 'Нова тема';

  @override
  String get themes_pasteCode => 'Поставете код на тема';

  @override
  String get themes_preview => 'Преглед';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'Има ли някой в мрежата тази вечер?';

  @override
  String get themes_previewOutgoing => 'Чувам ви ясно и силно!';

  @override
  String get themes_previewSwitch => 'Известия';

  @override
  String get themes_saveAndUse => 'Запази и използвай';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Теми';

  @override
  String get appSettings_holidayAnimations =>
      'Анимации за празници в съобщенията';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Прилепи, пуйка, Дядо Коледа или фойерверки, когато някой изпрати празнично пожелание';

  @override
  String get themes_holidays => 'Празници';

  @override
  String get themes_holidayAutoSwitch => 'Превключвай автоматично';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Използва темата на всеки празник от 17 дни преди него до самия ден';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Темата „$holiday“ е включена автоматично. Вашата тема се връща след празника.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Включена автоматично';

  @override
  String get holidayGreeting_halloween =>
      'Честит Хелоуин|Весел Хелоуин|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Честит Ден на благодарността|Честит Thanksgiving|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Весела Коледа|Честито Рождество|Честита Коледа|Весели празници|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Честита Нова година|Щастлива Нова година|Happy New Year';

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
  String get appSettings_languagePtPt => 'Португалски (Португалия)';

  @override
  String get receivedImage_syntheticBadge => 'Реконструирано от ИИ';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Офлайн · $name';
  }

  @override
  String get appBar_offline => 'Офлайн';

  @override
  String get appBar_reconnecting => 'Повторно свързване…';

  @override
  String get connectSheet_title => 'Свържи радио';

  @override
  String connectSheet_reconnect(String name) {
    return 'Свържи отново с $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Избери радио';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB или TCP';

  @override
  String get connectSheet_stopReconnecting => 'Спри повторното свързване';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Няма връзка с $name. Уверете се, че е включено и наблизо.';
  }

  @override
  String get chat_composerOffline =>
      'Свържете се с радио, за да изпращате съобщения';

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
  String get chess_menuGames => 'Игри на шах';

  @override
  String chess_menuGamesCount(int count) {
    return 'Игри на шах ($count)';
  }

  @override
  String get chess_sheetTitle => 'Шах';

  @override
  String get chess_sectionNewGame => 'Нова игра';

  @override
  String get chess_sectionYourGames => 'Вашите игри';

  @override
  String get chess_sectionInvites => 'Отворени покани';

  @override
  String get chess_sectionLive => 'Текущи игри';

  @override
  String get chess_sectionFinished => 'Приключили';

  @override
  String get chess_newChallenge => 'Предизвикай някого';

  @override
  String get chess_newChallengeSubtitle =>
      'Изберете някого, чут наскоро в този канал';

  @override
  String get chess_newOpenInvite => 'Публикувай отворена покана';

  @override
  String get chess_newOpenInviteSubtitle => 'Всеки в този канал може да приеме';

  @override
  String get chess_emptyTitle => 'Все още няма игри';

  @override
  String get chess_emptySubtitle =>
      'Предизвикайте някого или публикувайте отворена покана. Всеки в канала може да наблюдава.';

  @override
  String chess_vs(String white, String black) {
    return '$white срещу $black';
  }

  @override
  String get chess_unknownPlayer => 'Неизвестен';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter предизвиква $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Вашата отворена покана';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Предизвикахте $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Игра с $name';
  }

  @override
  String get chess_rowStarting => 'Изчакване играта да започне';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Ход $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name търси игра';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name ви предизвиква';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Време за ход: $deadline';
  }

  @override
  String get chess_accept => 'Приеми';

  @override
  String get chess_decline => 'Откажи';

  @override
  String get chess_remove => 'Премахни';

  @override
  String get chess_cancelInvite => 'Отмени поканата';

  @override
  String get chess_cancelInviteTitle => 'Да се отмени ли тази покана?';

  @override
  String get chess_sendFailed =>
      'Неуспешно изпращане. Проверете връзката с радиото.';

  @override
  String chess_challengeSent(String name) {
    return 'Предизвикателството е изпратено до $name';
  }

  @override
  String get chess_inviteSent => 'Отворената покана е публикувана';

  @override
  String get chess_pickOpponent => 'Скоро никой не е писал в този канал.';

  @override
  String get chess_noRecentSenders => 'Кого да предизвикате';

  @override
  String get chess_deadlineLabel => 'Време за ход';

  @override
  String get chess_deadlineNone => 'Без ограничение';

  @override
  String get chess_deadline15m => '15 минути';

  @override
  String get chess_deadline1h => '1 час';

  @override
  String get chess_deadline6h => '6 часа';

  @override
  String get chess_deadline1d => '1 ден';

  @override
  String get chess_deadline3d => '3 дни';

  @override
  String get chess_colourLabel => 'Вашият цвят';

  @override
  String get chess_colourRandom => 'Случаен';

  @override
  String get chess_colourWhite => 'Бели';

  @override
  String get chess_colourBlack => 'Черни';

  @override
  String get chess_sendChallenge => 'Изпрати предизвикателство';

  @override
  String get chess_postInvite => 'Публикувай поканата';

  @override
  String get chess_gameGone => 'Тази игра вече не е налична.';

  @override
  String chess_playerYou(String name) {
    return '$name (вие)';
  }

  @override
  String get chess_toMoveChip => 'На ход';

  @override
  String get chess_statusYourMove => 'Вашият ход';

  @override
  String chess_statusWaiting(String name) {
    return 'Изчакване на $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name е на ход';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Остава $time за този ход';
  }

  @override
  String get chess_statusOverdue => 'Времето за този ход изтече';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name предлага реми';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Дъската ще се появи със следващия ход.';

  @override
  String get chess_statusUnverified =>
      'Играчите още не са потвърдени. Поискайте обновяване, за да ги проверите.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Играчите не са потвърдени: този телефон не е чул поканата.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Ходът ви може да не е изпратен. Докоснете „Поискай обновяване“, за да го изпратите отново.';

  @override
  String get chess_actionResign => 'Предай се';

  @override
  String get chess_actionOfferDraw => 'Предложи реми';

  @override
  String get chess_actionAcceptDraw => 'Приеми реми';

  @override
  String get chess_actionClaimTimeout => 'Поискай победа по време';

  @override
  String get chess_actionNudge => 'Поискай обновяване';

  @override
  String get chess_actionNudgeTooltip =>
      'Помолете играчите да изпратят отново последния ход';

  @override
  String get chess_resignConfirmTitle => 'Да се предадете ли в тази игра?';

  @override
  String get chess_resignConfirmBody => 'Противникът ви печели.';

  @override
  String get chess_movesTitle => 'Ходове';

  @override
  String get chess_noMovesYet => 'Още няма ходове';

  @override
  String get chess_movesMissed => '(пропуснат)';

  @override
  String get chess_promoteTitle => 'Промоция в';

  @override
  String get chess_pieceQueen => 'Дама';

  @override
  String get chess_pieceRook => 'Топ';

  @override
  String get chess_pieceBishop => 'Офицер';

  @override
  String get chess_pieceKnight => 'Кон';

  @override
  String get chess_pieceKing => 'Цар';

  @override
  String get chess_piecePawn => 'Пешка';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, бели';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, черни';
  }

  @override
  String get chess_resultDraw => 'Реми';

  @override
  String chess_resultWon(String name) {
    return '$name печели';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Мат';

  @override
  String get chess_endResignation => 'Предаване';

  @override
  String get chess_endTimeout => 'По време';

  @override
  String get chess_endDrawAgreed => 'Реми по споразумение';

  @override
  String get chess_endStalemate => 'Пат';

  @override
  String get chess_endInsufficient => 'Недостатъчно материал за мат';

  @override
  String get chess_endFiftyMoves => 'Правило за 50 хода';

  @override
  String get chess_endRepetition => 'Повторение';

  @override
  String get chess_endCancelled => 'Поканата е отменена';

  @override
  String get chess_endDeclined => 'Предизвикателството е отхвърлено';

  @override
  String get chess_endExpired => 'Поканата е изтекла';

  @override
  String get chess_endTaken => 'Някой друг прие първи';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days д $hours ч';
  }

  @override
  String get chess_notificationSender => 'Шах';

  @override
  String chess_notifyChallenge(String name) {
    return '$name ви предизвиква на игра';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name прие играта ви';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name прие играта ви. Играете с белите, ваш ред е.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name отхвърли предизвикателството ви';
  }

  @override
  String get chess_notifyTaken => 'Някой друг прие тази игра първи';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Играта ви започна. Играете с белите, ваш ред е.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name изигра $move. Ваш ред е.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Играта ви с $name приключи';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name се предаде. Вие печелите.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name предлага реми';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name прие реми';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name поиска победа по време';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name започна партия шах с $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name изигра $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name се предаде';
  }

  @override
  String get chess_noticeWatch => 'Гледай';

  @override
  String get appSettings_gameNotices => 'Известия за игри в каналите';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Показва партиите шах в чата на канала. За един канал можете да ги скриете от менюто му. Скриването не спира играта.';

  @override
  String get channels_gameNotices => 'Известия за игри';

  @override
  String get channels_gameNoticesShown => 'Показани в този канал';

  @override
  String get channels_gameNoticesHidden => 'Скрити в този канал';

  @override
  String get channels_gameNoticesDefault => 'По настройката на приложението';

  @override
  String get chess_moveConfirmTitle => 'Да изиграете ли този ход?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Сигурни ли сте, че искате да изиграете $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Изиграй хода';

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
