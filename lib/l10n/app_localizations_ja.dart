// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => '連絡先';

  @override
  String get nav_channels => 'チャンネル';

  @override
  String get nav_map => '地図';

  @override
  String get common_cancel => 'キャンセル';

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
  String get backupRestore_title => 'バックアップと復元';

  @override
  String get backupRestore_subtitle => 'アプリのデータと無線機の設定を保存または復元します';

  @override
  String get backupRestore_import => 'インポート';

  @override
  String get backupRestore_selectImportFile => 'ファイルをインポート';

  @override
  String get backupRestore_password => 'パスワード（任意）';

  @override
  String get backupRestore_items => 'バックアップと復元の項目';

  @override
  String get backupRestore_locationSettings => '位置情報設定';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => '秘密鍵（機密）';

  @override
  String get backupRestore_ipfsKey => 'IPFS APIキー（機密）';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps APIキー（機密）';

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
  String get common_connect => '接続';

  @override
  String get common_unknownDevice => '不明なデバイス';

  @override
  String get common_save => '保存';

  @override
  String get common_delete => '削除';

  @override
  String get common_deleteAll => 'すべて削除';

  @override
  String get common_close => '閉じる';

  @override
  String get common_done => '完了';

  @override
  String get common_edit => '編集';

  @override
  String get common_add => '追加';

  @override
  String get common_settings => '設定';

  @override
  String get common_disconnect => '切断';

  @override
  String get common_connected => '接続済み';

  @override
  String get common_disconnected => '切断済み';

  @override
  String get common_create => '作成';

  @override
  String get common_continue => '続行';

  @override
  String get common_share => '共有';

  @override
  String get common_copy => 'コピー';

  @override
  String get common_retry => '再試行';

  @override
  String get common_hide => '隠す';

  @override
  String get common_remove => '削除';

  @override
  String get common_enable => '有効にする';

  @override
  String get common_disable => '無効にする';

  @override
  String get common_undo => '元に戻す';

  @override
  String get messageStatus_sent => '送信済み';

  @override
  String get messageStatus_delivered => '配信済み';

  @override
  String get messageStatus_pending => '送信中';

  @override
  String get messageStatus_failed => '送信に失敗';

  @override
  String get messageStatus_repeated => '中継を確認';

  @override
  String get messageStatus_failedChannel => 'ラジオはこのメッセージを送信できませんでした。';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'まだ十分に多くのリピータから確認できていません。$maxResends 回中 $resends 回再送信しました。';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return '送信しましたが、$required 個中 $hops 個のリピータからのみ返答を確認できました。ラジオが受信できる範囲より先まで届いている可能性があります。';
  }

  @override
  String get messageStatus_sentChannel =>
      '送信しました。チャンネルは配信を確認しないため、ラジオが送信したのみを意味します。';

  @override
  String get messageStatus_sentDirect => '送信しました。連絡先の確認を待っています。';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回',
      one: '1 回',
    );
    return '$_temp0 聞かれました。近くのリピータが転送しました。';
  }

  @override
  String get common_reboot => '再起動';

  @override
  String get common_loading => '読み込み中...';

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
  String get common_autoRefresh => '自動更新';

  @override
  String get common_interval => '間隔';

  @override
  String get common_default => 'デフォルト';

  @override
  String get common_clear => 'クリア';

  @override
  String get common_send => '送信';

  @override
  String get common_apply => '適用';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'TCP で接続';

  @override
  String get tcpHostLabel => 'IPアドレス';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'ポート';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => '接続先を入力して接続してください';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return '$endpoint への接続中...';
  }

  @override
  String get tcpErrorHostRequired => 'IPアドレスは必須です。';

  @override
  String get tcpErrorPortInvalid => 'ポート番号は1から65535の範囲で指定してください。';

  @override
  String get tcpErrorUnsupported => 'このプラットフォームでは、TCP 転送はサポートされていません。';

  @override
  String get tcpErrorTimedOut => 'TCP 接続がタイムアウトしました。';

  @override
  String tcpConnectionFailed(String error) {
    return 'TCP接続に失敗しました：$error';
  }

  @override
  String get tcpBookmarksLabel => '最近の接続';

  @override
  String get tcpBookmarksSetName => 'ブックマーク名を設定';

  @override
  String get tcpBookmarksFavouritesSubtitle => 'お気に入りに設定すると、接続履歴から削除されません';

  @override
  String get usbScreenTitle => 'USB経由で接続';

  @override
  String get usbScreenSubtitle => '検出されたシリアルデバイスを選択して、MeshCore ノードに直接接続します。';

  @override
  String get usbScreenStatus => 'USB デバイスを選択してください';

  @override
  String get usbScreenNote =>
      'USB シリアルは、対応する Android デバイスとデスクトップ プラットフォームで利用できます。';

  @override
  String get usbScreenEmptyState => 'USB デバイスが見つかりません。接続してから再度更新してください。';

  @override
  String get usbErrorPermissionDenied => 'USBへのアクセス許可が拒否されました。';

  @override
  String get usbErrorDeviceMissing => '選択されたUSBデバイスは、もう利用できません。';

  @override
  String get usbErrorInvalidPort => '有効なUSBデバイスを選択してください。';

  @override
  String get usbErrorBusy => '別の USB 接続要求がすでに進行中です。';

  @override
  String get usbErrorNotConnected => 'USBデバイスは接続されていません。';

  @override
  String get usbErrorOpenFailed => '選択したUSBデバイスを開くことができません。';

  @override
  String get usbErrorConnectFailed => '選択したUSBデバイスへの接続に失敗しました。';

  @override
  String get usbErrorUnsupported => 'このプラットフォームでは、USBシリアル通信はサポートされていません。';

  @override
  String get usbErrorAlreadyActive => 'USB 接続はすでにアクティブです。';

  @override
  String get usbErrorNoDeviceSelected => 'USBデバイスは選択されていません。';

  @override
  String get usbErrorPortClosed => 'USB 接続は開かれていません。';

  @override
  String get usbErrorConnectTimedOut =>
      '接続がタイムアウトしました。デバイスにUSBコンパニオンファームウェアがインストールされていることを確認してください。';

  @override
  String get usbFallbackDeviceName => 'ウェブシリアルデバイス';

  @override
  String get usbStatus_notConnected => 'USB デバイスを選択してください';

  @override
  String get usbStatus_connecting => 'USBデバイスへの接続中...';

  @override
  String get usbStatus_searching => 'USBデバイスを検索中...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB接続に失敗しました：$error';
  }

  @override
  String get scanner_scanning => 'デバイスをスキャン中...';

  @override
  String get scanner_connecting => '接続中...';

  @override
  String get scanner_disconnecting => '切断中...';

  @override
  String get scanner_notConnected => '接続されていない';

  @override
  String scanner_connectedTo(String deviceName) {
    return '$deviceName に接続済み';
  }

  @override
  String get scanner_searchingDevices => 'MeshCore デバイスを検索中...';

  @override
  String get scanner_tapToScan => 'MeshCore デバイスを見つけるには、「スキャン」をタップしてください。';

  @override
  String scanner_connectionFailed(String error) {
    return '接続に失敗しました：$error';
  }

  @override
  String get scanner_stop => '停止';

  @override
  String get scanner_scan => 'スキャン';

  @override
  String get scanner_bluetoothOff => 'Bluetooth はオフです';

  @override
  String get scanner_bluetoothOffMessage => 'Bluetooth を有効にしてデバイスを検索してください。';

  @override
  String get scanner_chromeRequired => 'Chrome ブラウザが必須です';

  @override
  String get scanner_chromeRequiredMessage =>
      'このWebアプリケーションは、Bluetooth機能を利用するために、Google ChromeまたはChromiumベースのブラウザが必要です。';

  @override
  String get scanner_enableBluetooth => 'Bluetooth を有効にする';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'ブラウザでは Bluetooth は利用できません。代わりに USB で接続してください。';

  @override
  String get device_quickSwitch => 'クイックスイッチ';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => '設定';

  @override
  String get settings_deviceInfo => 'デバイス情報';

  @override
  String get settings_appSettings => 'アプリ設定';

  @override
  String get settings_appSettingsSubtitle => '通知、メッセージング、および地図の表示設定';

  @override
  String get settings_nodeSettings => 'ノード設定';

  @override
  String get settings_nodeName => 'ノード名';

  @override
  String get settings_nodeNameNotSet => '設定されていない';

  @override
  String get settings_nodeNameHint => 'ノード名を入力してください';

  @override
  String get settings_nodeNameUpdated => '名前を更新しました';

  @override
  String get settings_radioSettings => 'ラジオ設定';

  @override
  String get settings_radioSettingsSubtitle => '周波数、電力、スプレッドファクター';

  @override
  String get settings_radioSettingsUpdated => 'ラジオの設定が更新されました';

  @override
  String get settings_regionSettings => 'リージョン';

  @override
  String get settings_regionSettingsSubtitle => '保存済みリージョンの管理';

  @override
  String get settings_regionEmptyExplanation =>
      '地域を設定すると、フラッドメッセージはその地域内のリピータだけが転送します。近くのリピータから取得するか、名前を指定して追加してください。';

  @override
  String get settings_regionFetchFromRepeaters => 'リピータから取得';

  @override
  String get settings_regionDefault => '既定の地域';

  @override
  String get settings_regionDefaultSubtitle => '地域が設定されていないチャンネルで使用されます';

  @override
  String get settings_regionDefaultNone => 'なし';

  @override
  String settings_regionUseRadioDefault(String region) {
    return '無線機の既定（$region）';
  }

  @override
  String get settings_regionNoRegion => '地域なし（スコープなし）';

  @override
  String get settings_regionRadioDefault => '無線機の既定の地域';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      '無線機に保存されます。地域を指定せずに送るフラッドは、このアプリや無線機に接続した他のアプリからでも、この地域を使います。';

  @override
  String get settings_regionRadioDefaultUpdated => '無線機の既定の地域を更新しました';

  @override
  String get settings_regionRadioDefaultFailed => '無線機の既定の地域を更新できませんでした';

  @override
  String get settings_regionManagement_screenTitle => 'リージョン管理';

  @override
  String get settings_regionNameHint => 'リージョン名を入力';

  @override
  String get settings_regionAddRegion => 'リージョンを追加';

  @override
  String get settings_regionFetchRegions => 'リピーターからリージョンを取得';

  @override
  String get settings_regionFetchRegionsFail => 'リージョンが見つかりません';

  @override
  String get settings_regionFetchRegionsAlreadyExists => 'このリージョンは既に追加されています';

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
  String get settings_regionName => 'リージョン名';

  @override
  String get settings_regionDeleted => 'リージョンを削除しました';

  @override
  String get settings_deleteRegion => 'リージョンを削除';

  @override
  String settings_deleteRegionConfirm(String region) {
    return '「$region」をリージョン一覧から削除しますか？';
  }

  @override
  String get settings_location => '場所';

  @override
  String get settings_locationSubtitle => 'GPS 座標';

  @override
  String get settings_locationUpdated => '場所とGPS設定が更新されました';

  @override
  String get settings_locationBothRequired => '緯度と経度をそれぞれ入力してください。';

  @override
  String get settings_locationInvalid => '無効な緯度または経度。';

  @override
  String get settings_locationGPSEnable => 'GPS を有効にする';

  @override
  String get settings_locationGPSEnableSubtitle => 'GPS が自動的に位置情報を更新できるようにします。';

  @override
  String get settings_locationIntervalSec => 'GPS 更新間隔（秒）';

  @override
  String get settings_locationIntervalInvalid =>
      '間隔は少なくとも60秒で、86400秒未満でなければなりません。';

  @override
  String get settings_latitude => '緯度';

  @override
  String get settings_longitude => '経度';

  @override
  String get settings_contactSettings => '連絡先設定';

  @override
  String get settings_contactSettingsSubtitle => '連絡先の追加方法に関する設定';

  @override
  String get settings_privacyMode => 'プライバシーモード';

  @override
  String get settings_privacyModeSubtitle => 'アドバートに名前や位置情報を含めない';

  @override
  String get settings_privacyModeToggle =>
      'プライバシーモードを有効にすると、アドバート内の名前と位置を非表示にします。';

  @override
  String get settings_privacyModeEnabled => 'プライバシーモードが有効になっています';

  @override
  String get settings_privacyModeDisabled => 'プライバシーモードは無効です';

  @override
  String get settings_privacy => 'プライバシー設定';

  @override
  String get settings_privacySubtitle => '共有する情報の内容を管理する。';

  @override
  String get settings_privacySettingsDescription =>
      '自分のデバイスが他の人に共有する情報を選択してください。';

  @override
  String get settings_denyAll => 'すべて拒否';

  @override
  String get settings_allowByContact => '自分が許可した連絡先のみ';

  @override
  String get settings_allowAll => 'すべて許可';

  @override
  String get settings_telemetryBaseMode => 'テレメトリ基本モード';

  @override
  String get settings_telemetryLocationMode => 'テレメトリ位置特定モード';

  @override
  String get settings_telemetryEnvironmentMode => 'テレメトリ環境モード';

  @override
  String get settings_telemetryPerContactHint =>
      '連絡先に許可するには、そのチャットを開いてメニューから「連絡先設定」を選択してください。';

  @override
  String get settings_advertLocation => 'アドバートの位置情報';

  @override
  String get settings_advertLocationSubtitle => 'アドバートに位置情報を含めます。';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate => 'GPS更新時にゼロホップアドバートを自動送信';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'GPS位置が変化したときにゼロホップアドバートを送信します（「アドバートの位置情報」が必要）。';

  @override
  String get settings_multiAck => 'マルチ ACK';

  @override
  String get settings_multiAckSubtitle =>
      '配信を確実にするため ACK を追加送信します。無線通信時間が長くなります';

  @override
  String get settings_telemetryModeUpdated => 'テレメトリモードが更新されました';

  @override
  String get settings_actions => '操作';

  @override
  String get settings_export => 'エクスポート';

  @override
  String get settings_exportSubtitle => '連絡先とリピータをGPXでエクスポート';

  @override
  String get settings_deleteAllPaths => 'すべての経路を削除';

  @override
  String get settings_deleteAllPathsSubtitle =>
      '連絡先からローカルの経路データをすべて消去します。ノード上の経路には影響しません。';

  @override
  String get settings_sendAdvertisement => 'アドバートを送信';

  @override
  String get settings_sendAdvertisementSubtitle => '現在の存在を送信します';

  @override
  String get settings_advertisementSent => 'アドバートを送信しました';

  @override
  String get settings_syncTime => '時刻を同期';

  @override
  String get settings_syncTimeSubtitle => 'デバイスの時刻をスマートフォンに合わせます';

  @override
  String get settings_timeSynchronized => '時刻を同期しました';

  @override
  String get settings_refreshContacts => '連絡先を更新';

  @override
  String get settings_refreshContactsSubtitle => 'デバイスから連絡先リストを再読み込みします';

  @override
  String get settings_rebootDevice => 'デバイスを再起動';

  @override
  String get settings_rebootDeviceSubtitle => 'MeshCore デバイスを再起動します';

  @override
  String get settings_rebootDeviceConfirm =>
      '本当にデバイスを再起動したいですか？ その場合、接続が切断されます。';

  @override
  String get settings_debug => 'デバッグ';

  @override
  String get settings_companionDebugLog => 'コンパニオンデバッグログ';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB 関連のコマンド、応答、および生のデータ';

  @override
  String get settings_appDebugLog => 'アプリのデバッグログ';

  @override
  String get settings_appDebugLogSubtitle => 'アプリケーションのデバッグメッセージ';

  @override
  String get settings_about => '概要';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) $version版';
  }

  @override
  String get settings_aboutLegalese => '2026 MeshCore オープンソースプロジェクト';

  @override
  String get settings_aboutDescription =>
      'MeshCore LoRa メッシュネットワークデバイス向けのオープンソース Flutter クライアント。';

  @override
  String get settings_aboutModDescription =>
      '「Advanced」改造版はオリジナルの meshcore_open をベースに、オリジナルアプリのリポジトリに提案された変更や利用地域に固有の変更を取り込んでおり、そのため PR としては提出されていません。';

  @override
  String get settings_aboutModLink =>
      'Github のリリース: \nhttps://github.com/HDDen/meshcore-open/releases \n改造版の Telegram グループ: \nhttps://t.me/mcoadvanced \n改造版のウェブサイト: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS 標高データ：Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => '名前';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'ボード名';

  @override
  String get settings_infoStatus => 'ステータス';

  @override
  String get settings_infoBattery => 'バッテリー';

  @override
  String get settings_infoPublicKey => '公開鍵';

  @override
  String get settings_infoContactsCount => '連絡先数';

  @override
  String get settings_infoChannelCount => 'チャンネル数';

  @override
  String get settings_infoFirmware => 'ファームウェアのバージョン';

  @override
  String get settings_presets => 'プリセット';

  @override
  String get settings_presetCustom => 'カスタム';

  @override
  String get settings_radioMatchWarning =>
      '通信するすべてのノードで、周波数・帯域幅・伝播係数を揃える必要があります。コーディング速度（CR）は異なっていても構いません。';

  @override
  String get settings_frequency => '周波数 (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid => '無効な周波数 (150-2500 MHz)';

  @override
  String get settings_bandwidth => '帯域幅';

  @override
  String get settings_spreadingFactor => 'スプレッドファクター';

  @override
  String get settings_codingRate => '符号化率';

  @override
  String get settings_txPower => 'TX 信号電力 (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min～$max dBm';
  }

  @override
  String get settings_txPowerInvalid => '無効な送信電力 (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'オフグリッド中継';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'オフグリッド中継用に周波数を $freq MHz に設定';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'このデバイスが他のデバイス向けにメッシュパケットを中継できるようにします。';

  @override
  String get settings_clientRepeatFreqWarning =>
      'オフグリッド中継には 433、869.495、または 918 MHz の周波数が必要です。';

  @override
  String settings_error(String message) {
    return 'エラー: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle => '手動再送信の遅延';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      '送信メッセージの重複表示を除去する内部メカニズムにも影響します';

  @override
  String get settings_channelMaxbytesOutgoingTitle => 'チャンネルの送信payload制限、バイト';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'この制限には、メッセージ本文と送信者名が含まれます。メッセージが一定のバイト数を超えると、パケット再送確認が送信されなくなることが確認されています。これはBLE接続で特に目立ちます。確認がまだ機能するおおよそのしきい値は139バイトです。TCP/USBでは、この制限は約150バイトです。';

  @override
  String get settings_quickAnswersTitle => 'クイック返信';

  @override
  String get settings_quickAnswersSubtitle =>
      'クイック返信として選択できるフレーズのリストです。連絡先/チャンネルの設定で割り当てます。';

  @override
  String get settings_quickAnswersAddText => 'テキストを入力してください';

  @override
  String get settings_quickAnswersEditText => '返信を編集';

  @override
  String get settings_quickAnswersSelect => 'これらの返信を有効にする';

  @override
  String get settings_quickAnswersExists => '既に存在します';

  @override
  String get settings_quickAnswersNotAdded => 'このチャットにはまだクイック返信が追加されていません！';

  @override
  String get settings_quickAnswersSendAtSelect => '選択時に送信';

  @override
  String get appSettings_title => 'アプリ設定';

  @override
  String get appSettings_appearance => '外観';

  @override
  String get appSettings_theme => 'テーマ';

  @override
  String get appSettings_themeSystem => 'システム設定';

  @override
  String get appSettings_themeLight => 'ライト';

  @override
  String get appSettings_themeDark => 'ダーク';

  @override
  String get appSettings_language => '言語';

  @override
  String get appSettings_languageSystem => 'システム設定';

  @override
  String get appSettings_languageEn => '英語';

  @override
  String get appSettings_languageFr => 'フランス語';

  @override
  String get appSettings_languageEs => 'スペイン語';

  @override
  String get appSettings_languageDe => 'ドイツ語';

  @override
  String get appSettings_languagePl => 'ポーランド語';

  @override
  String get appSettings_languageSl => 'スロベニア語';

  @override
  String get appSettings_languagePt => 'ポルトガル語（ブラジル）';

  @override
  String get appSettings_languageIt => 'イタリア語';

  @override
  String get appSettings_languageZh => '中国語';

  @override
  String get appSettings_languageSv => 'スウェーデン語';

  @override
  String get appSettings_languageNl => 'オランダ語';

  @override
  String get appSettings_languageSk => 'スロバキア語';

  @override
  String get appSettings_languageBg => 'ブルガリア語';

  @override
  String get appSettings_languageRu => 'ロシア語';

  @override
  String get appSettings_languageUk => 'ウクライナ語';

  @override
  String get repeater_pathHashModeOption0 => '1 バイト';

  @override
  String get repeater_pathHashModeOption1 => '2 バイト';

  @override
  String get repeater_pathHashModeOption2 => '3 バイト';

  @override
  String get repeater_pathHashModeOption3 => '4 バイト';

  @override
  String get appSettings_enableMessageTracing => 'メッセージ追跡を有効にする';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'メッセージの詳細な経路とタイミングのメタデータを表示します';

  @override
  String get appSettings_enableTimeSeconds => 'メッセージ情報に秒を表示';

  @override
  String get appSettings_showKeyboardHidingButton => 'キーボード非表示ボタンを表示';

  @override
  String get settings_pathHashModeHelper =>
      'このラジオが送信するフラッドパケットの経路に記録される各ノード ID のサイズ：1 バイト（256 個の ID、最大 64 ホップ）、2 バイト（65,000 個の ID、最大 32 ホップ）、3 バイト（160 万個の ID、最大 21 ホップ）。ID が大きいほど衝突が減りますが、v1.14 より古いファームウェアのリピータは 2 バイトまたは 3 バイトの ID を含むパケットを破棄します。';

  @override
  String settings_requiresFirmware(Object version) {
    return 'ファームウェア $version 以降が必要です';
  }

  @override
  String get appSettings_channelMinHops => '十分遠くまで届くまでチャンネルメッセージを再送信';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'メッセージが十分な数のリピータから返ってこない場合は、再送信します。無線通信時間が長くなります。';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return '必要なホップ数：$count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回',
      one: '1 回',
    );
    return '$_temp0まで再送信';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters => '近くの別のリピータも数える';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return '必要な近くのリピータ数：$count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '近くの異なるリピータ $count 台',
      one: '近くのリピータ 1 台',
    );
    return '$_temp0が再送したら、それ以上先に届くのが聞こえなくても送信済みとみなします。';
  }

  @override
  String get appSettings_regionOnHopsLine => 'ホップ数の横に地域を表示';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'チャンネルメッセージの地域を、ホップ数の下ではなく同じ行に表示します。';

  @override
  String get appSettings_notifications => '通知';

  @override
  String get appSettings_enableNotifications => '通知を有効にする';

  @override
  String get appSettings_enableNotificationsSubtitle => 'メッセージやアドバートの通知を受け取ります';

  @override
  String get appSettings_notificationPermissionDenied => '通知の許可が拒否されました';

  @override
  String get appSettings_notificationsEnabled => '通知機能が有効になっています';

  @override
  String get appSettings_notificationsDisabled => '通知が無効化されています';

  @override
  String get appSettings_messageNotifications => 'メッセージ通知';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      '新しいメッセージを受信した際に、通知を表示する';

  @override
  String get appSettings_batteryOptimization => 'バックグラウンド動作';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'バッテリー設定で MeshCore Open を「最適化しない」に設定すると、バックグラウンドでもメッセージを受信し続けられます';

  @override
  String get appSettings_channelMessageNotifications => 'チャネルメッセージの通知';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'チャンネルからのメッセージを受信した際に、通知を表示する';

  @override
  String get appSettings_advertisementNotifications => 'アドバート通知';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      '新しいノードが発見された場合に通知を表示する';

  @override
  String get appSettings_messaging => 'メッセージング';

  @override
  String get appSettings_clearPathOnMaxRetry => '最大再試行時に経路を消去';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      '5 回送信に失敗したら連絡先の経路をリセットします';

  @override
  String get appSettings_pathsWillBeCleared => '5 回失敗すると経路を消去します';

  @override
  String get appSettings_pathsWillNotBeCleared => '経路は自動では消去されません';

  @override
  String get appSettings_autoRouteRotation => '自動経路切り替え';

  @override
  String get appSettings_autoRouteRotationSubtitle => '最適な経路とフラッドモードを切り替えます';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled => '自動経路切り替えが有効です';

  @override
  String get appSettings_autoRouteRotationDisabled => '自動経路切り替えは無効です';

  @override
  String get appSettings_maxRouteWeight => '最大経路重み';

  @override
  String get appSettings_maxRouteWeightSubtitle => '成功配送によって経路に蓄積できる最大重み';

  @override
  String get appSettings_initialRouteWeight => '初期経路重み';

  @override
  String get appSettings_initialRouteWeightSubtitle => '新しく発見された経路の初期重み';

  @override
  String get appSettings_routeWeightSuccessIncrement => '成功時の重み増加';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      '成功配送後に経路へ加算する重み';

  @override
  String get appSettings_routeWeightFailureDecrement => '失敗時の重み減少';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      '失敗配送後に経路から差し引く重み';

  @override
  String get appSettings_maxMessageRetries => '最大メッセージ再試行回数';

  @override
  String get appSettings_maxMessageRetriesSubtitle => 'メッセージを失敗として扱うまでの再試行回数';

  @override
  String get appSettings_battery => 'バッテリー';

  @override
  String get appSettings_batteryChemistry => 'バッテリー種別';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'デバイスごとに設定 ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst => '選択するにはデバイスに接続してください';

  @override
  String get appSettings_batteryNmc => '18650型 NMC (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3.0-4.2V)';

  @override
  String get appSettings_mapDisplay => '地図表示';

  @override
  String get appSettings_showRepeaters => 'リピータを表示';

  @override
  String get appSettings_showRepeatersSubtitle => '地図上にリピータノードを表示する';

  @override
  String get appSettings_showChatNodes => 'チャットノードを表示';

  @override
  String get appSettings_showChatNodesSubtitle => '地図上にチャットノードを表示する';

  @override
  String get appSettings_showOtherNodes => 'その他のノードを表示';

  @override
  String get appSettings_showOtherNodesSubtitle => '地図上に、他のノードの種類を表示する';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => '時間フィルター';

  @override
  String get appSettings_timeFilterShowAll => 'すべてのノードを表示';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return '過去 $hours 時間以内に発見されたノードを表示';
  }

  @override
  String get appSettings_mapTimeFilter => '地図の時間フィルター';

  @override
  String get appSettings_showNodesDiscoveredWithin => '次の期間内に発見されたノードを表示:';

  @override
  String get appSettings_allTime => '全期間';

  @override
  String get appSettings_lastHour => '過去1時間';

  @override
  String get appSettings_last6Hours => '過去6時間';

  @override
  String get appSettings_last24Hours => '過去24時間';

  @override
  String get appSettings_lastWeek => '過去1週間';

  @override
  String get appSettings_rasterTileSource => 'ラスタタイルのソース';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia エンドポイント';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API キー';

  @override
  String get appSettings_stadiaApiKeyRequired => 'Stadia Maps の利用に必要です';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return '設定済み: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Stadia Maps の API キーを入力してください。このアプリはラスタタイルの取得に使用します。';

  @override
  String get appSettings_offlineMapCache => 'オフライン地図キャッシュ';

  @override
  String get appSettings_unitsTitle => '単位';

  @override
  String get appSettings_unitsMetric => 'メートル法 (m / km)';

  @override
  String get appSettings_unitsImperial => 'ヤード・ポンド法 (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'エリアが選択されていません';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'エリア選択中（ズーム $minZoom-$maxZoom）';
  }

  @override
  String get appSettings_debugCard => 'デバッグ';

  @override
  String get appSettings_appDebugLogging => 'アプリのデバッグログ';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'トラブルシューティング用にアプリのデバッグメッセージを記録します';

  @override
  String get appSettings_appDebugLoggingEnabled => 'アプリのデバッグログは有効です';

  @override
  String get appSettings_appDebugLoggingDisabled => 'アプリのデバッグログは無効です';

  @override
  String get contacts_title => '連絡先';

  @override
  String get contacts_noContacts => 'まだ連絡先はありません';

  @override
  String get contacts_contactsWillAppear => 'デバイスがアドバートを送信すると連絡先が表示されます';

  @override
  String get contacts_unread => '未読';

  @override
  String get contacts_searchContactsNoNumber => '連絡先を検索...';

  @override
  String contacts_searchContacts(int number, String str) {
    return '連絡先を検索... ($number$str)';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'お気に入りを検索... ($number$str)';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'ユーザーを検索... ($number$str)';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'リピータを検索... ($number$str)';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'ルームサーバーを検索... ($number$str)';
  }

  @override
  String get contacts_noUnreadContacts => '未読の連絡先はありません';

  @override
  String get contacts_noContactsFound => '連絡先またはグループは見つかりませんでした。';

  @override
  String get contacts_storageFull =>
      'ノードの連絡先ストレージが満杯です。連絡先を削除するまで、新しいノードを追加できません。';

  @override
  String get contacts_deleteContact => '連絡先を削除';

  @override
  String contacts_removeConfirm(String contactName) {
    return '$contactName を連絡先から削除しますか？';
  }

  @override
  String get contacts_removeFromContacts => '連絡先から削除';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName は発見された連絡先に移動します。チャット履歴は削除されます。';
  }

  @override
  String get contacts_keepChatHistory => 'チャット履歴を保持';

  @override
  String get contacts_remove => '削除';

  @override
  String contacts_discoveredNearby(int count) {
    return '近くで発見された連絡先（$count）';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'ラジオが受信したものの、まだ追加していないノードは「発見された連絡先」に表示されます';

  @override
  String get contacts_manageRepeater => 'リピータの管理';

  @override
  String get contacts_requestRegions => '地域を要求';

  @override
  String get contacts_manageRoom => 'ルームサーバーを管理';

  @override
  String get contacts_roomLogin => 'ルームサーバーログイン';

  @override
  String get contacts_openChat => 'チャットを開く';

  @override
  String get contacts_editGroup => 'グループを編集';

  @override
  String get contacts_deleteGroup => 'グループを削除';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return '$groupName を削除しますか？';
  }

  @override
  String get contacts_newGroup => '新しいグループ';

  @override
  String get contacts_newGroupDescription => 'チャンネル/連絡先をフォルダーにまとめます';

  @override
  String get contacts_moreOptions => 'さらに多くの選択肢';

  @override
  String get contacts_searchOpen => '連絡先を検索する';

  @override
  String get contacts_searchClose => '検索を終了';

  @override
  String get contacts_groupName => 'グループ名';

  @override
  String get contacts_groupNameRequired => 'グループ名が必須です';

  @override
  String get contacts_groupNameReserved => 'このグループ名は予約済みです';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'グループ「$name」はすでに存在します';
  }

  @override
  String get contacts_filterContacts => '連絡先をフィルタ...';

  @override
  String get contacts_noContactsMatchFilter => '条件に一致する連絡先はありません';

  @override
  String get contacts_noMembers => 'メンバーなし';

  @override
  String get contacts_lastSeenNow => '最近';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '約 $minutes 分前';
  }

  @override
  String get contacts_lastSeenHourAgo => '約 1 時間前';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '約 $hours 時間前';
  }

  @override
  String get contacts_lastSeenDayAgo => '約 1 日前';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '約 $days 日前';
  }

  @override
  String get contact_info => '連絡先情報';

  @override
  String get contact_settings => '連絡先の設定';

  @override
  String get contact_telemetry => 'テレメトリー';

  @override
  String get contact_lastSeen => '最終確認日時';

  @override
  String get contact_clearChat => 'チャットのクリア';

  @override
  String get contact_clearChatConfirm => 'チャットからメッセージを削除しますか？';

  @override
  String get contact_teleBase => '基本テレメトリ';

  @override
  String get contact_teleBaseSubtitle => 'バッテリー残量と基本的なテレメトリーの共有を許可する';

  @override
  String get contact_teleLoc => 'テレメトリの場所';

  @override
  String get contact_teleLocSubtitle => '位置情報共有を許可する';

  @override
  String get contact_teleEnv => 'テレメトリ環境';

  @override
  String get contact_teleEnvSubtitle => '環境センサーのデータを共有することを許可する';

  @override
  String get channels_title => 'チャンネル';

  @override
  String get channels_noChannelsConfigured => '設定されたチャンネルがありません';

  @override
  String get channels_addPublicChannel => '公開チャンネルを追加';

  @override
  String get channels_searchChannels => 'チャンネルを検索...';

  @override
  String get channels_noChannelsFound => 'チャンネルが見つかりませんでした';

  @override
  String channels_channelIndex(int index) {
    return 'チャンネル $index';
  }

  @override
  String get channels_public => '公開';

  @override
  String channels_via(String path) {
    return '経由: $path';
  }

  @override
  String get channels_private => '非公開';

  @override
  String get channels_hashtag => 'ハッシュタグ';

  @override
  String get channels_addSectionJoin => '既存のチャンネルに参加';

  @override
  String get channels_addSectionCreate => '新規作成';

  @override
  String get channels_dragToReorder => 'ドラッグして並べ替え';

  @override
  String get channels_editChannel => 'チャンネルを編集';

  @override
  String get channels_muteChannel => 'メンション以外をミュート';

  @override
  String get channels_unmuteChannel => 'チャンネルのミュートを解除';

  @override
  String get channels_deleteChannel => 'チャンネルを削除';

  @override
  String channels_deleteChannelConfirm(String name) {
    return '$name を削除しますか？ これは取り消すことができません。';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'チャンネル「$name」の削除に失敗しました。';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'チャンネル「$name」が削除されました';
  }

  @override
  String get channels_addChannel => 'チャンネルを追加';

  @override
  String get channels_channelIndexLabel => 'チャンネルインデックス';

  @override
  String get channels_channelName => 'チャンネル名';

  @override
  String get channels_usePublicChannel => 'パブリックチャンネルを使用する';

  @override
  String get channels_standardPublicPsk => '公開用の標準 PSK';

  @override
  String get channels_pskHex => 'PSK（16 進数）';

  @override
  String get channels_generateRandomPsk => 'ランダムな PSK を生成';

  @override
  String get channels_enterChannelName => 'チャンネル名を入力してください';

  @override
  String get channels_pskMustBe32Hex => 'PSKは32桁の16進数で構成されている必要があります。';

  @override
  String channels_channelAdded(String name) {
    return 'チャンネル「$name」を追加しました';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'チャンネル $index の編集';
  }

  @override
  String get channels_smazCompression => 'SMAZ 圧縮';

  @override
  String get channels_cyr2latCompression => 'Cyr2Lat 圧縮';

  @override
  String get channels_cyr2latCompressionDscr => '送信時に一部のキリル文字をラテン文字に置き換えます。';

  @override
  String get channels_mcotxtCompression => 'MCOtxt 圧縮';

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat 設定';

  @override
  String get channels_cyr2latSettingsSubheading => '置換リスト';

  @override
  String get channels_cyr2latSettingsDscr => '文字置換の JSON 設定を編集します';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON 置換マップ';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return '無効な JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'チャンネル「$name」が更新されました';
  }

  @override
  String get channels_changeWidgetColor => 'ウィジェットの色';

  @override
  String get channels_changeWidgetTextColor => 'ウィジェットの文字色';

  @override
  String get channels_changeGroupEmpty => 'ここはまだ空です';

  @override
  String get channels_allowOrderingInGroup => 'グループ内のチャンネルの並び替えを許可';

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat プロファイルを追加';

  @override
  String get settings_cyr2latProfileName => 'プロファイル名';

  @override
  String get settings_cyr2latProfileNameEmpty => 'プロファイル名は空にできません';

  @override
  String get settings_cyr2latProfileAdded => 'プロファイルを追加しました';

  @override
  String get settings_cyr2latProfileUpdated => 'プロファイルを更新しました';

  @override
  String get settings_cyr2latProfileEdit => 'Cyr2Lat プロファイルを編集';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat プロファイルを削除';

  @override
  String get settings_cyr2latProfileDeleted => 'プロファイルを削除しました';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'プロファイル「$name」を削除しますか？';
  }

  @override
  String get settings_mcmpTextLimit => 'MCMPテキスト貼り付け制限';

  @override
  String get settings_sendingDelayForCancellation => 'キャンセル用の送信遅延';

  @override
  String get settings_useSendingDelay => '送信遅延を使用';

  @override
  String get chat_cancelSend => '送信をキャンセル';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'これらのチャンネルのメッセージを確実に配信済みとみなす';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      '指定したチャンネルへのメッセージは、ノードの確認を待たず、再送も行いません。';

  @override
  String get channels_publicChannelAdded => '公開チャンネルを追加しました';

  @override
  String get channels_sortBy => '並び替え';

  @override
  String get channels_sortManual => '手動';

  @override
  String get channels_sortAZ => 'AからZ';

  @override
  String get channels_sortLatestMessages => '最新のメッセージ';

  @override
  String get channels_sortUnread => '未読';

  @override
  String get channels_createPrivateChannel => 'プライベートチャンネルを作成する';

  @override
  String get channels_createPrivateChannelDesc => '秘密鍵で保護されます。';

  @override
  String get channels_joinPrivateChannel => 'プライベートチャンネルに参加する';

  @override
  String get channels_joinPrivateChannelDesc => '秘密鍵を手動で入力します。';

  @override
  String get channels_joinPublicChannel => '公開チャンネルに参加する';

  @override
  String get channels_joinPublicChannelDesc => '誰でもこのチャンネルに参加できます。';

  @override
  String get channels_joinHashtagChannel => 'ハッシュタグチャンネルに参加する';

  @override
  String get channels_joinHashtagChannelDesc => '誰でもハッシュタグチャンネルに参加できます。';

  @override
  String get channels_scanQrCode => 'QRコードをスキャンする';

  @override
  String get channels_scanQrCodeComingSoon => '近日公開';

  @override
  String get channels_enterHashtag => 'ハッシュタグを入力してください';

  @override
  String get channels_hashtagHint => '例：#チーム';

  @override
  String get channels_hashtagMcoaHint => '大文字と「_」は MCOa でのみ使用できます';

  @override
  String channels_regionSetTo(String region) {
    return 'リージョン: $region';
  }

  @override
  String get channels_regionNotSet => 'リージョン: なし';

  @override
  String get channels_regionSelect_Title => 'リージョンを割り当て';

  @override
  String get channels_clearRegion => 'リージョンをクリア';

  @override
  String get channels_regionDefaultSuffix => '（デフォルト）';

  @override
  String get channels_regionRadioDefaultSuffix => '（無線機の既定）';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'この無線機は、地域なしのフラッドを既定の地域で送信します：$region。';
  }

  @override
  String get channels_regionSelectExplanation =>
      'このチャンネルのフラッドメッセージは、選択した地域内のリピータだけが転送します。';

  @override
  String get channels_regionEmpty => 'まだ地域がありません。';

  @override
  String get channels_manageRegions => '地域を管理';

  @override
  String get chat_noMessages => 'まだメッセージは届いていません';

  @override
  String get chat_sendMessage => 'メッセージを送信する';

  @override
  String chat_sendMessageTo(String contactName) {
    return '$contactName へのメッセージを送信する';
  }

  @override
  String get chat_sendMessageToStart => '開始するためにメッセージを送信してください';

  @override
  String get chat_originalMessageNotFound => '元のメッセージが見つかりませんでした';

  @override
  String chat_replyingTo(String name) {
    return '$name への返信';
  }

  @override
  String chat_replyTo(String name) {
    return '$nameへの返信';
  }

  @override
  String get chat_location => '場所';

  @override
  String get chat_typeMessage => 'メッセージを入力してください…';

  @override
  String get chat_futureTimestampWarning =>
      'このメッセージの時刻は未来です。送信者の時計がずれている可能性があります。届いた順に表示しています。';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'メッセージが長すぎます（$maxBytes バイトを超えています）';
  }

  @override
  String get chat_messageCopied => 'メッセージがコピーされました';

  @override
  String get chat_messageDeleted => 'メッセージは削除されました';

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
  String get chat_retryingMessage => 'メッセージを再試行中';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return '再送信する前に$seconds秒待ってください';
  }

  @override
  String chat_retryCount(int current, int max) {
    return '$current/$max 回目';
  }

  @override
  String get chat_sendGif => 'GIF を送信';

  @override
  String get chat_shareMyLocation => '自分の位置情報を共有';

  @override
  String get chat_noRadioLocation => '無線機に位置情報が設定されていません';

  @override
  String get chat_removeGif => 'GIFを削除';

  @override
  String get chat_cancelReply => '返信を取り消す';

  @override
  String get chat_receivedGif => 'GIF を受信しました';

  @override
  String get chat_reply => '返信';

  @override
  String get chat_addReaction => 'リアクションを追加';

  @override
  String get chat_me => '私';

  @override
  String get emojiCategorySmileys => '顔文字';

  @override
  String get emojiCategoryGestures => 'ジェスチャー';

  @override
  String get emojiCategoryHearts => 'ハート';

  @override
  String get emojiCategoryObjects => '物';

  @override
  String get gifPicker_title => 'GIF を選択';

  @override
  String get gifPicker_searchHint => 'GIF を検索...';

  @override
  String get gifPicker_poweredBy => 'GIPHY 提供';

  @override
  String get gifPicker_noGifsFound => 'GIF が見つかりませんでした';

  @override
  String get gifPicker_failedLoad => 'GIF の読み込みに失敗しました';

  @override
  String get gifPicker_failedSearch => 'GIF の検索に失敗しました';

  @override
  String get gifPicker_noInternet => 'インターネット接続がありません';

  @override
  String get debugLog_appTitle => 'アプリのデバッグログ';

  @override
  String get debugLog_bleTitle => 'BLE デバッグログ';

  @override
  String get debugLog_copyLog => 'ログをコピー';

  @override
  String get debugLog_clearLog => 'ログをクリア';

  @override
  String get debugLog_copied => 'デバッグログをコピーしました';

  @override
  String get debugLog_bleCopied => 'BLE ログをコピーしました';

  @override
  String get debugLog_noEntries => 'まだデバッグログはありません';

  @override
  String get debugLog_enableInSettings => '設定でアプリのデバッグログを有効にしてください';

  @override
  String get debugLog_frames => 'フレーム';

  @override
  String get debugLog_rawLogRx => '生の Log-RX';

  @override
  String get debugLog_noBleActivity => 'まだ BLE アクティビティはありません';

  @override
  String debugFrame_length(int count) {
    return 'フレーム長: $count バイト';
  }

  @override
  String debugFrame_command(String value) {
    return 'コマンド: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'テキストメッセージフレーム:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- 宛先公開鍵: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- タイムスタンプ: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- フラグ: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- テキストの種類: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'プレーン';

  @override
  String debugFrame_text(String text) {
    return '- テキスト: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => '16 進ダンプ:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ホップ',
      one: 'ホップ',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => '経路を削除';

  @override
  String get chat_noPathHistoryYet => 'まだ経路履歴はありません。\n経路を見つけるにはメッセージを送信してください。';

  @override
  String get chat_pathCleared => '経路をクリアしました。次のメッセージで再探索します。';

  @override
  String get chat_fullPath => '完全な経路';

  @override
  String get routing_title => '経路設定';

  @override
  String get routing_modeAuto => '自動';

  @override
  String get routing_modeFlood => 'フラッド';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => '手動';

  @override
  String get routing_modeAutoHint => '既知の最良経路を自動で選び、経路がないときはフラッドします。';

  @override
  String get routing_modeFloodHint =>
      'すべてのリピータを通じてブロードキャストします。最も信頼性は高いですが、無線通信時間を多く使います。';

  @override
  String get routing_modeManualHint => '常に、設定した正確な経路を使います。';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => '現在の経路';

  @override
  String get routing_directNoHops => '直接 - 中継ホップなし';

  @override
  String get routing_noPathYet => 'まだ経路はありません。次のメッセージは経路が見つかるまでフラッドされます。';

  @override
  String get routing_floodBroadcast => 'すべてのリピータにブロードキャスト';

  @override
  String get routing_editPath => '経路を編集';

  @override
  String get routing_forgetPath => '経路を忘れる';

  @override
  String get routing_knownPaths => '既知の経路';

  @override
  String get routing_knownPathsHint => '経路をタップして切り替えます。';

  @override
  String get routing_inUse => '使用中';

  @override
  String get routing_qualityStrong => '強い最初のホップ';

  @override
  String get routing_qualityGood => '良好な最初のホップ';

  @override
  String get routing_qualityFair => 'まずまずの最初のホップ';

  @override
  String get routing_qualityWorked => '配信済み';

  @override
  String get routing_qualityFlood => 'フラッドで受信';

  @override
  String get routing_qualityUntested => '未検証';

  @override
  String routing_lastWorked(String when) {
    return '$when に確認';
  }

  @override
  String get routing_neverWorked => '未確認';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes 件配信済み、$failures 件失敗';
  }

  @override
  String get routing_floodDelivery => 'フラッド配送';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => '経路を作成';

  @override
  String pathEditor_hopCounter(int count) {
    return '64 ホップ中 $count';
  }

  @override
  String get pathEditor_noHops =>
      'まだホップはありません。下のリピータをタップして順番に追加するか、ホップなしで保存して直接送信します。';

  @override
  String get pathEditor_addHops => '順番にホップを追加';

  @override
  String get pathEditor_searchRepeaters => 'リピータを検索';

  @override
  String get pathEditor_advancedHex => '詳細: 生の 16 進経路';

  @override
  String get pathEditor_hexLabel => '16 進接頭辞';

  @override
  String get pathEditor_hexHelper => 'ホップごとに 16 進数 2 文字をカンマ区切りで入力します';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return '無効: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => '最大 64 ホップ';

  @override
  String get pathEditor_usePath => 'この経路を使用';

  @override
  String get pathEditor_removeHop => 'ホップを削除';

  @override
  String get pathEditor_unknownHop => '不明なリピータ';

  @override
  String get chat_pathSavedLocally => 'ローカルに保存しました。同期するには接続してください。';

  @override
  String get chat_pathDeviceConfirmed => 'デバイスで確認済み';

  @override
  String get chat_pathDeviceNotConfirmed => 'デバイスではまだ確認されていません';

  @override
  String get chat_type => '種類';

  @override
  String get chat_path => '経路';

  @override
  String get chat_viewPathOnMap => '地図で経路を表示';

  @override
  String get chat_publicKey => '公開鍵';

  @override
  String get chat_compressOutgoingMessages => '送信メッセージを圧縮する';

  @override
  String get chat_floodForced => 'フラッド（強制）';

  @override
  String get chat_directForced => 'ダイレクト（強制）';

  @override
  String chat_hopsForced(int count) {
    return '$count ホップ（強制）';
  }

  @override
  String get chat_floodAuto => 'フラッド (自動)';

  @override
  String get chat_direct => '直接';

  @override
  String get chat_poiShared => '共有された POI';

  @override
  String chat_unread(int count) {
    return '未読: $count';
  }

  @override
  String get chat_markAsUnread => '未読としてマークする';

  @override
  String get chat_newMessages => '新しいメッセージ';

  @override
  String get chat_today => '今日';

  @override
  String get chat_yesterday => '昨日';

  @override
  String get chat_openLink => 'リンクを開きますか？';

  @override
  String get chat_openLinkConfirmation => 'このリンクをブラウザで開きますか？';

  @override
  String get chat_open => '開く';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'リンクを開けませんでした: $url';
  }

  @override
  String get chat_invalidLink => '無効なリンク形式';

  @override
  String get map_title => 'ノードマップ';

  @override
  String get map_searchHint => 'ノード名またはIDで検索';

  @override
  String get map_activity => 'アクティビティ';

  @override
  String get map_online => 'オンライン';

  @override
  String get map_recent => '最近';

  @override
  String get map_stale => '古い';

  @override
  String get map_visible => '表示中';

  @override
  String get map_hidden => '非表示';

  @override
  String get map_centerOnNode => 'ノードを中央に表示';

  @override
  String get map_centerOnMe => '現在地を中心に表示';

  @override
  String get map_details => '詳細';

  @override
  String get map_noGps => 'GPS なし';

  @override
  String get map_noResults => '一致するノードなし';

  @override
  String get map_lineOfSight => '見通し';

  @override
  String get map_losScreenTitle => '見通し';

  @override
  String get map_noNodesWithLocation => '位置情報を持つノードはありません';

  @override
  String get map_noNodesLocationHint =>
      '最近の位置情報を持つノードがありません。時間フィルターを広げるか、設定で現在地を設定してください。';

  @override
  String get map_nodesNeedGps => 'ノードを地図に表示するには GPS 座標の共有が必要です';

  @override
  String map_nodesCount(int count) {
    return 'ノード: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'ピン: $count';
  }

  @override
  String get map_chat => 'チャット';

  @override
  String get map_repeater => 'リピータ';

  @override
  String get map_room => '部屋';

  @override
  String get map_sensor => 'センサー';

  @override
  String get map_pinDm => 'ピン（DM）';

  @override
  String get map_pinPrivate => 'ピン（非公開）';

  @override
  String get map_pinPublic => 'ピン（公開）';

  @override
  String get map_lastSeen => '最後に確認';

  @override
  String get map_disconnectConfirm => '本当にこのデバイスとの接続を解除したいですか？';

  @override
  String get map_from => '送信元';

  @override
  String get map_source => '出典';

  @override
  String get map_flags => 'フラグ';

  @override
  String get map_type => '種類';

  @override
  String get map_path => '経路';

  @override
  String get map_location => '位置';

  @override
  String get map_estLocation => '推定位置';

  @override
  String get map_publicKey => '公開鍵';

  @override
  String get map_publicKeyPrefixHint => '例: ab12';

  @override
  String get map_shareMarkerHere => 'ここにマーカーを共有';

  @override
  String get map_setAsMyLocation => '現在地として設定';

  @override
  String get map_pinLabel => 'ピンラベル';

  @override
  String get map_label => 'ラベル';

  @override
  String get map_labelUpdateHint =>
      '以前と同じラベルを使うと、MeshCore Open の受信者側でマーカーが更新されます。';

  @override
  String get map_pointOfInterest => '興味地点';

  @override
  String get map_sendToContact => '連絡先へ送信';

  @override
  String get map_sendToChannel => 'チャンネルへ送信';

  @override
  String get map_noChannelsAvailable => '利用可能なチャンネルはありません';

  @override
  String get map_publicLocationShare => '公開位置情報の共有';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return '$channelLabel で位置情報を共有しようとしています。このチャンネルは公開されており、PSK を持つ誰でも閲覧できます。';
  }

  @override
  String get map_connectToShareMarkers => 'マーカーを共有するにはデバイスに接続してください';

  @override
  String get map_filterNodes => 'ノードを絞り込む';

  @override
  String get map_nodeTypes => 'ノードの種類';

  @override
  String get map_chatNodes => 'チャットノード';

  @override
  String get map_repeaters => 'リピータ';

  @override
  String get map_otherNodes => 'その他のノード';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'リピータキーの重複';

  @override
  String get map_keyPrefix => 'キー接頭辞';

  @override
  String get map_filterByKeyPrefix => 'キー接頭辞で絞り込む';

  @override
  String get map_publicKeyPrefix => '公開鍵のプレフィックス';

  @override
  String get map_markers => 'マーカー';

  @override
  String get map_showSharedMarkers => '共有のマーカーを表示する';

  @override
  String get map_showGuessedLocations => '推測されたノードの位置を表示する';

  @override
  String get map_clusterNodes => '近くのノードをグループ化';

  @override
  String get map_groupChip => 'グループ';

  @override
  String get map_clusterNodesSubtitle => '縮小表示時に、近くのノードを番号付きの 1 つの円にまとめて表示します';

  @override
  String get map_showDiscoveryContacts => 'Discovery 連絡先を表示';

  @override
  String get map_guessedLocation => '推測された場所';

  @override
  String get map_lastSeenTime => '最後に確認された時間';

  @override
  String get map_sharedPin => '共有ピン';

  @override
  String get map_sharedAt => '共有済み';

  @override
  String get map_joinRoom => '部屋に参加する';

  @override
  String get map_manageRepeater => 'リピータの管理';

  @override
  String get map_manageServer => 'サーバーを管理';

  @override
  String get map_tapToAdd => 'ノードをタップするか、ここにハッシュを入力して経路に追加します。';

  @override
  String get map_runTrace => '経路トレースを実行';

  @override
  String get map_runTraceWithReturnPath => '同じ経路を通って戻る。';

  @override
  String get map_removeLast => '最後を削除';

  @override
  String get map_pathTraceCancelled => '経路トレースはキャンセルされました';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      '経路は対象のリピーターで終わる必要があります。';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => '開始';

  @override
  String get map_wardriveStop => '停止';

  @override
  String get map_wardriveZeroHopDiscovery => 'ゼロホップ探索';

  @override
  String get map_wardriveDiscoverySent => 'Wardrive 探索リクエストを送信しました。';

  @override
  String get map_wardriveUploadCancelled => 'Wardrive アップロードをキャンセルしました。';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive 探索に失敗しました: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'リクエスト: $requests  応答: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return '最終リクエスト: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated => '電話の GPS: まだ更新されていません';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return '電話の GPS: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return '電話の GPS: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => '探索応答はまだありません。';

  @override
  String get map_wardriveDataTooltip => 'Wardrive データ';

  @override
  String get map_wardriveUploadData => 'データをアップロード';

  @override
  String get map_wardriveManageUploadSites => 'アップロード先を管理';

  @override
  String get map_wardriveAutoUpload => '自動アップロード';

  @override
  String get map_wardriveReUpload => '再アップロード';

  @override
  String get map_wardriveScreenWakelock => '画面をスリープさせない';

  @override
  String get map_wardriveExport => 'エクスポート';

  @override
  String get map_wardriveImport => 'インポート';

  @override
  String get map_wardriveAutoDiscovery => '自動探索';

  @override
  String get map_wardriveSecondsSuffix => '秒';

  @override
  String get map_wardriveSamplesNoNew => 'アップロードする新しいサンプルはありません';

  @override
  String map_wardriveSamplesSaved(int count) {
    return '保存済みサンプル: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return '自動探索: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'サンプル保存: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'カバレッジセル: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'カバレッジの詳細度';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'カバレッジブロックのサイズを選択してください（サイズ = ブロックの一辺）:';

  @override
  String get map_wardriveCoverageRegional => '地域レベル';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '約20 km（精度 4）';

  @override
  String get map_wardriveCoverageCity => '都市レベル';

  @override
  String get map_wardriveCoverageCitySubtitle => '約5 km（精度 5）';

  @override
  String get map_wardriveCoverageNeighborhood => '地区';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle => '約1.2 km（精度 6）';

  @override
  String get map_wardriveCoverageStreet => '街路レベル';

  @override
  String get map_wardriveCoverageStreetSubtitle => '約153 m（精度 7）';

  @override
  String get map_wardriveCoverageBuilding => '建物レベル';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '約38 m（精度 8）';

  @override
  String get map_wardriveAutoUploadEnabled => '自動アップロードを有効にしました。';

  @override
  String get map_wardriveAutoUploadDisabled => '自動アップロードを無効にしました。';

  @override
  String get map_wardriveNoSamplesToUpload => 'アップロードする wardrive サンプルはありません。';

  @override
  String get map_wardriveUploadingSamples => 'サンプルをアップロード中...';

  @override
  String map_wardriveUploadingTo(String site) {
    return '$site にアップロード中...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'バッチ $current/$total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return '$sent/$total を送信中';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return '送信先: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => '接続を待機中';

  @override
  String get map_wardriveUploadConnectionEstablished => '接続完了、アップロード中';

  @override
  String get map_wardriveUploadProcessingServer => 'データ送信完了、サーバー処理中';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'サーバー処理完了、応答 $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'アップロードがタイムアウトしました。このサイトでは送信済みとして扱います';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'サーバーエラー $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'アップロードエラー: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Wardrive アップロードに失敗しました: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'アップロード完了';

  @override
  String get map_wardriveUploadResults => 'アップロード結果';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return '$count 件のサンプルをアップロードしました';
  }

  @override
  String get map_wardriveSelectUploadSites => 'アップロード先を選択:';

  @override
  String get map_wardriveNoUploadSitesConfigured => 'アップロード先が設定されていません';

  @override
  String get map_wardriveAddSite => 'サイトを追加';

  @override
  String get map_wardriveUploadSitesUpdated => 'アップロード先を更新しました。';

  @override
  String get map_wardriveAddUploadSite => 'アップロード先を追加';

  @override
  String get map_wardriveEditUploadSite => 'アップロード先を編集';

  @override
  String get map_wardriveNameLabel => '名前';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'アップロードバッチサイズ';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return '$min から $max の値を使用してください';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess => 'タイムアウトを成功として扱う';

  @override
  String get map_wardriveNameRequired => '名前は必須です';

  @override
  String get map_wardriveNameExists => '名前は既に存在します';

  @override
  String get map_wardriveValidUrlRequired => '有効な URL が必要です';

  @override
  String get map_wardriveDeleteSite => 'サイトを削除';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return '「$name」を削除しますか?';
  }

  @override
  String get map_wardriveNoSamplesToExport => 'エクスポートする wardrive サンプルはありません。';

  @override
  String get map_wardriveExportShareText => 'meshcore-open wardrive サンプル';

  @override
  String get map_wardriveSamplesExported =>
      'Wardrive サンプルを JSON ファイルとしてエクスポートしました。';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Wardrive エクスポートに失敗しました: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Wardrive サンプルをインポート';

  @override
  String get map_wardriveImportHint => 'エクスポートした wardrive JSON をここに貼り付け';

  @override
  String get map_wardriveNoNewSamplesImported =>
      '新しい wardrive サンプルはインポートされませんでした。';

  @override
  String map_wardriveSamplesImported(int count) {
    return '$count 件の wardrive サンプルをインポートしました。';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Wardrive インポートに失敗しました: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear => '削除する wardrive サンプルはありません。';

  @override
  String get map_wardriveClearSamplesTitle => 'Wardrive サンプルを削除しますか?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'この端末から保存済みサンプル $count 件を削除します。';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive サンプルを削除しました。';

  @override
  String get map_wardriveRepNoLocation => 'リピーターの位置情報が提供されていません';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return '再試行まで $seconds 秒お待ちください';
  }

  @override
  String get map_wardriveFollowMe => '現在地を追従';

  @override
  String get map_wardriveDeleteBlock => 'ブロックを削除';

  @override
  String get map_wardriveInBackground => 'バックグラウンドで実行';

  @override
  String get map_wardriveContinuousGPS => 'GPS 位置情報を継続取得';

  @override
  String get map_wardriveShowRepeaterCoverage => 'カバレッジブロックを表示';

  @override
  String get map_wardriveHideRepeaterCoverage => 'カバレッジブロックを非表示';

  @override
  String get mapCache_title => 'オフライン用地図キャッシュ';

  @override
  String get mapCache_selectAreaFirst => '最初にキャッシュする領域を選択してください';

  @override
  String get mapCache_noTilesToDownload => 'この地域にはダウンロードできるタイルは存在しません。';

  @override
  String get mapCache_downloadTilesTitle => 'タイルをダウンロードする';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'オフラインでの使用のために、$count個のタイルをダウンロードしますか？';
  }

  @override
  String get mapCache_downloadAction => 'ダウンロード';

  @override
  String mapCache_cachedTiles(int count) {
    return '$count 枚のタイルをキャッシュしました';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '$downloaded 枚をキャッシュ済み（$failed 件失敗）';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'オフラインキャッシュをクリアする';

  @override
  String get mapCache_clearOfflineCachePrompt => 'キャッシュされた地図のタイルをすべて削除しますか？';

  @override
  String get mapCache_offlineCacheCleared => 'オフラインキャッシュをクリアしました';

  @override
  String get mapCache_noAreaSelected => '選択されたエリアはありません';

  @override
  String get mapCache_cacheArea => 'キャッシュエリア';

  @override
  String get mapCache_useCurrentView => '現在の表示範囲を使用';

  @override
  String get mapCache_zoomRange => 'ズーム範囲';

  @override
  String mapCache_estimatedTiles(int count) {
    return '推定されるタイル数: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'ダウンロード済み $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'タイルをダウンロードする';

  @override
  String get mapCache_clearCacheButton => 'キャッシュをクリアする';

  @override
  String mapCache_failedDownloads(int count) {
    return '失敗したダウンロード: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'キャッシュ済みのタイル';

  @override
  String get mapCache_cachedTileSummaryLabel => 'キャッシュ済みタイルの概要';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return '$source ではオフラインの一括ダウンロードは無効です。';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'このアプリ構成では、$source のオフライン一括ダウンロードは無効です。';
  }

  @override
  String mapCache_summarySource(String source) {
    return '出典: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'この出典のキャッシュ済みタイル数: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return '選択した範囲/ズームでのキャッシュ数: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'おおよそのキャッシュサイズ: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return '北 $north, 南 $south, 東 $east, 西 $west';
  }

  @override
  String get time_justNow => 'たった今';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes分前';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours時間前';
  }

  @override
  String time_daysAgo(int days) {
    return '$days日前';
  }

  @override
  String get time_hour => '時間';

  @override
  String get time_hours => '時間';

  @override
  String get time_day => '日';

  @override
  String get time_days => '日';

  @override
  String get time_week => '週間';

  @override
  String get time_weeks => '週';

  @override
  String get time_month => 'か月';

  @override
  String get time_months => 'か月';

  @override
  String get time_minutes => '分';

  @override
  String get time_allTime => '全期間';

  @override
  String get dialog_disconnect => '切断する';

  @override
  String get dialog_disconnectConfirm => '本当にこのデバイスとの接続を解除したいですか？';

  @override
  String get login_repeaterLogin => 'リピータへのログイン';

  @override
  String get login_roomLogin => 'ルームサーバーへのログイン';

  @override
  String get login_password => 'パスワード';

  @override
  String get login_enterPassword => 'パスワードを入力してください';

  @override
  String get login_showPassword => 'パスワードを表示';

  @override
  String get login_hidePassword => 'パスワードを非表示';

  @override
  String get login_savePassword => 'パスワードを保存する';

  @override
  String get login_savePasswordSubtitle => 'パスワードは、このデバイスに安全に保存されます。';

  @override
  String get login_repeaterDescription =>
      '管理者パスワードで設定とCLIにアクセスできます。ゲストパスワード（または空欄）ではステータスの表示のみ可能です。';

  @override
  String get login_roomDescription => 'ゲストまたは管理者としてアクセスするには、部屋のパスワードを入力してください。';

  @override
  String get login_advanced => '高度な';

  @override
  String get login_routing => '経路設定';

  @override
  String get login_routingMode => 'ルーティングモード';

  @override
  String get login_autoUseSavedPath => '自動 (保存されたパスを使用)';

  @override
  String get login_forceFloodMode => 'フラッドモードを強制';

  @override
  String get login_managePaths => 'パスの管理';

  @override
  String get login_login => 'ログイン';

  @override
  String login_attempt(int current, int max) {
    return '試行回数：$current/$max';
  }

  @override
  String login_failed(String error) {
    return 'ログインに失敗しました：$error';
  }

  @override
  String get login_failedMessage =>
      'ログインに失敗しました。パスワードが間違っているか、または接続が確立されていません。';

  @override
  String get common_reload => '再読み込み';

  @override
  String get common_clearSearch => '検索をクリア';

  @override
  String get path_currentPathLabel => '現在の経路';

  @override
  String get path_noRepeatersFound => 'リピータやルームサーバーは見つかりませんでした。';

  @override
  String get repeater_management => 'リピータ管理';

  @override
  String get room_management => 'ルームサーバーの管理';

  @override
  String get repeater_guest => 'リピータに関する情報';

  @override
  String get room_guest => 'ルームサーバーに関する情報';

  @override
  String get repeater_managementTools => '管理ツール';

  @override
  String get repeater_guestTools => 'ゲスト向けツール';

  @override
  String get repeater_roleAdmin => '管理者';

  @override
  String get repeater_roleGuest => 'ゲスト';

  @override
  String get repeater_status => 'ステータス';

  @override
  String get repeater_statusSubtitle => 'リピータの状態、統計情報、および隣接ノードを表示する';

  @override
  String get repeater_telemetry => 'テレメトリー';

  @override
  String get repeater_telemetrySubtitle => 'センサーおよびシステムの状態に関するテレメトリの表示';

  @override
  String get repeater_cli => 'CLI（コマンドラインインターフェース）';

  @override
  String get repeater_cliSubtitle => 'リピータへのコマンドを送信する';

  @override
  String get repeater_neighbors => '隣接ノード';

  @override
  String get repeater_neighborsSubtitle => 'ゼロホップの隣接ノードを表示する。';

  @override
  String get repeater_settings => '設定';

  @override
  String get repeater_settingsSubtitle => 'リピータのパラメータを設定する';

  @override
  String get repeater_clockSyncAfterLogin => 'ログイン後に時刻を同期';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'ログイン成功時に自動で「clock sync」を送信します';

  @override
  String get repeater_statusTitle => 'リピータのステータス';

  @override
  String get repeater_routingMode => 'ルーティングモード';

  @override
  String get repeater_refresh => 'リフレッシュ';

  @override
  String get repeater_statusRequestTimeout => 'ステータス要求がタイムアウトしました。';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'ステータス読み込みエラー: $error';
  }

  @override
  String get repeater_systemInformation => 'システム情報';

  @override
  String get repeater_battery => 'バッテリー';

  @override
  String get repeater_clockAtLogin => 'ログイン時の時刻表示';

  @override
  String get repeater_uptime => '稼働時間';

  @override
  String get repeater_queueLength => '待ち行列の長さ';

  @override
  String get repeater_debugFlags => 'デバッグフラグ';

  @override
  String get repeater_radioStatistics => 'ラジオに関する統計';

  @override
  String get repeater_lastRssi => '最後のRSSI';

  @override
  String get repeater_lastSnr => '最後のSNR';

  @override
  String get repeater_noiseFloor => 'ノイズレベル';

  @override
  String get repeater_txAirtime => 'TX 送信時間';

  @override
  String get repeater_rxAirtime => 'RX 受信時間';

  @override
  String get repeater_chanUtil => 'チャンネルの利用状況';

  @override
  String get repeater_packetStatistics => 'パケット統計';

  @override
  String get repeater_sent => '送信済み';

  @override
  String get repeater_received => '受信済み';

  @override
  String get repeater_duplicates => '重複';

  @override
  String get repeater_packetErrors => 'パケットエラー';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days日 $hours時間 $minutes分 $seconds秒';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return '合計: $total, フラッド: $flood, 直接: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return '合計: $total, フラッド: $flood, 直接: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'フラッド: $flood, 直接: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return '合計: $total';
  }

  @override
  String get repeater_settingsTitle => 'リピータ設定';

  @override
  String get repeater_basicSettings => '基本設定';

  @override
  String get repeater_repeaterName => 'リピータ名';

  @override
  String get repeater_repeaterNameHelper => 'このリピータの名前';

  @override
  String get repeater_adminPassword => '管理者パスワード';

  @override
  String get repeater_adminPasswordHelper => '完全アクセス権のパスワード';

  @override
  String get repeater_guestPassword => 'ゲスト用のパスワード';

  @override
  String get repeater_guestPasswordHelper => '読み取り専用アクセス用のパスワード';

  @override
  String get repeater_radioSettings => 'ラジオ設定';

  @override
  String get repeater_frequencyMhz => '周波数 (MHz)';

  @override
  String get repeater_frequencyHelper => '300～2500 MHz';

  @override
  String get repeater_txPower => 'TXパワー';

  @override
  String get repeater_txPowerHelper => '1～30 dBm';

  @override
  String get repeater_bandwidth => '帯域幅';

  @override
  String get repeater_spreadingFactor => 'スプレッドファクター';

  @override
  String get repeater_codingRate => '符号化率';

  @override
  String get repeater_locationSettings => '場所設定';

  @override
  String get repeater_latitude => '緯度';

  @override
  String get repeater_latitudeHelper => '10進数の度単位（例：37.7749）';

  @override
  String get repeater_longitude => '経度';

  @override
  String get repeater_longitudeHelper => '10進数の度単位（例：-122.4194）';

  @override
  String get repeater_features => '機能';

  @override
  String get repeater_packetForwarding => 'パケット転送';

  @override
  String get repeater_packetForwardingSubtitle => 'リピータがパケットを転送できるように設定する';

  @override
  String get repeater_guestAccess => 'ゲストへのアクセス';

  @override
  String get repeater_guestAccessSubtitle => 'ゲストへの読み取り専用アクセスを許可する';

  @override
  String get repeater_privacyMode => 'プライバシーモード';

  @override
  String get repeater_privacyModeSubtitle => 'アドバートに名前/位置を含めない';

  @override
  String get repeater_advertisementSettings => 'アドバート設定';

  @override
  String get repeater_localAdvertInterval => 'ローカルアドバート間隔';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes 分';
  }

  @override
  String get repeater_floodAdvertInterval => 'フラッドアドバート間隔';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours 時間';
  }

  @override
  String get repeater_encryptedAdvertInterval => '暗号化アドバート間隔';

  @override
  String get repeater_dangerZone => '危険区域';

  @override
  String get repeater_rebootRepeater => 'リピータを再起動する';

  @override
  String get repeater_rebootRepeaterSubtitle => 'リピータデバイスを再起動する';

  @override
  String get repeater_rebootRepeaterConfirm => '本当にこのリピータを再起動したいですか？';

  @override
  String get repeater_regenerateIdentityKey => 'IDキーの再生成';

  @override
  String get repeater_regenerateIdentityKeySubtitle => '新しい公開鍵/秘密鍵のペアを生成する';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'これにより、リピータには新しい識別情報が割り当てられます。続行しますか？';

  @override
  String get repeater_eraseFileSystem => 'ファイルシステムを削除する';

  @override
  String get repeater_eraseFileSystemSubtitle => 'リピータファイルシステムをフォーマットする';

  @override
  String get repeater_eraseFileSystemConfirm =>
      '警告：この操作により、リピータ内のすべてのデータが消去されます。この操作は元に戻すことができません！';

  @override
  String get repeater_eraseSerialOnly => 'Erase機能は、シリアルコンソール経由でのみ利用可能です。';

  @override
  String repeater_commandSent(String command) {
    return '送信されたコマンド: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'コマンド送信エラー：$error';
  }

  @override
  String get repeater_confirm => '確認';

  @override
  String get repeater_settingsSaved => '設定が正常に保存されました';

  @override
  String get repeater_rxGain => 'RX ゲインの向上';

  @override
  String get repeater_rxGainHelper => 'より高い感度、より大きな電流（SX1262/SX1268のみ）';

  @override
  String get repeater_refreshRxGain => 'ブーストRXゲインを更新';

  @override
  String get repeater_multiAcks => '複数のACK（応答）';

  @override
  String get repeater_multiAcksSubtitle =>
      '複数の経路でメッセージの確認応答（ACK）を返し、配信の確実性を高めます。';

  @override
  String get repeater_refreshMultiAcks => '複数のACKをリフレッシュする';

  @override
  String get repeater_networkHealth => 'ネットワークの状態';

  @override
  String get repeater_loopDetect => 'ループ検出';

  @override
  String get repeater_loopDetectHelper => 'ルーティングループと思われるフラッドパケットを破棄します';

  @override
  String get repeater_loopDetectOff => 'オフ';

  @override
  String get repeater_loopDetectMinimal => '最小限';

  @override
  String get repeater_loopDetectModerate => '中程度';

  @override
  String get repeater_loopDetectStrict => '厳格';

  @override
  String get repeater_dutyCycle => 'デューティサイクル';

  @override
  String get repeater_dutyCycleHelper => '最大の使用時間割合';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'オペレーター情報';

  @override
  String get repeater_ownerInfoHelper => 'このリピータに関する公開メタデータ';

  @override
  String get repeater_refreshOwnerInfo => 'オペレーター情報の更新';

  @override
  String get repeater_floodMax => 'フラッドの最大ホップ数';

  @override
  String get repeater_floodMaxHelper => 'フラッドパケットが移動できる最大ホップ数 (0-64)';

  @override
  String get repeater_advancedSettings => '高度な設定';

  @override
  String get repeater_advancedSettingsSubtitle => '経験豊富なオペレーター向けの調整ノブ';

  @override
  String get repeater_pathHashMode => 'パスハッシュモード';

  @override
  String get repeater_pathHashModeHelper =>
      'このリピータが送信するアドバートの経路内で使用するIDのサイズです。1バイト（256個のID、最大64ホップ）、2バイト（約6万5千個のID、最大32ホップ）、3バイト（約1600万個のID、最大21ホップ）。転送には影響しません。v1.14以降のリピータはすべてのサイズを転送しますが、古いファームウェアは2バイトまたは3バイトのIDを持つパケットを破棄します。';

  @override
  String get repeater_keySettings => 'ノードの鍵を変更';

  @override
  String get repeater_keySettingsSubtitle => '公開鍵／秘密鍵のペアを変更';

  @override
  String get repeater_prvKey => '秘密鍵';

  @override
  String get repeater_prvKeyHelper => '新しい秘密鍵。128 文字の 16 進文字列です。';

  @override
  String get repeater_generatePrvKey => 'ランダムな鍵ペアを生成';

  @override
  String get repeater_stopGeneratingPrvKey => '鍵ペアの探索を中断';

  @override
  String get repeater_pubKey => '公開鍵';

  @override
  String get repeater_pubKeyHelper => '生成された秘密鍵に対応する公開鍵です。直接設定することはできません。';

  @override
  String get repeater_pubKeyPrefix => '希望するプレフィックス';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'これらの 16 進文字で始まる公開鍵を探索します。予想試行回数: $tries。';
  }

  @override
  String get repeater_txDelay => 'フラッドTX遅延';

  @override
  String get repeater_txDelayHelper =>
      'フラッドトラフィックの再送信間隔を、パケットの無線通信時間の倍数として設定します（0～2、デフォルト0.5）。値を大きくすると衝突は減りますが、配信は遅くなります。';

  @override
  String get repeater_directTxDelay => '直接TX遅延';

  @override
  String get repeater_directTxDelayHelper =>
      '直接（フラッドではない）トラフィックの再送信間隔を、パケットの無線通信時間の倍数として設定します（0～2、デフォルト0.3）。';

  @override
  String get repeater_intThresh => '干渉閾値';

  @override
  String get repeater_intThreshHelper =>
      'ラジオのノイズフロア較正に渡す閾値で、このレベルを超える干渉を除外します。0 で無効になります。ノイズの多い帯域で RX エラーが見られる場合にのみ上げてください。';

  @override
  String get repeater_agcResetInterval => 'AGCのリセット間隔';

  @override
  String get repeater_agcResetIntervalHelper =>
      'ゲインが固まった状態から回復するために、ラジオの自動ゲイン制御（AGC）をリセットする間隔です。秒単位で、4の倍数に切り捨てられます。0 で定期的なリセットを無効にします。';

  @override
  String get repeater_actionsTitle => '操作';

  @override
  String get repeater_sendAdvert => 'フラッドアドバートを送信';

  @override
  String get repeater_sendAdvertSubtitle => 'ネットワーク全体にフラッドアドバートをブロードキャストします';

  @override
  String get repeater_sendAdvertZeroHop => 'ゼロホップアドバートを送信';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      '1ホップのアドバートをブロードキャストします（中継なし）';

  @override
  String get repeater_clockSync => '時刻を同期';

  @override
  String get repeater_clockSyncSubtitle => 'スマートフォンの時刻をリピータに設定します';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action が成功しました';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action の実行に失敗しました: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      '設定を保存しました — リピータを再起動して適用してください';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return '設定の一部でエラーが発生しました：$failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return '設定の保存に失敗しました：$error';
  }

  @override
  String get repeater_refreshBasicSettings => '基本設定を更新';

  @override
  String get repeater_refreshRadioSettings => 'ラジオ設定を更新';

  @override
  String get repeater_refreshTxPower => 'TX 電力を更新';

  @override
  String get repeater_refreshPacketForwarding => 'パケット転送を更新';

  @override
  String get repeater_refreshGuestAccess => 'ゲストへのアクセスをリフレッシュする';

  @override
  String get repeater_refreshPrivacyMode => 'プライバシーモードを更新';

  @override
  String get repeater_refreshAll => 'すべて更新';

  @override
  String get repeater_settingsNotLoaded => 'このリピータからまだ設定を読み込んでいません。';

  @override
  String get repeater_settingsLoadIncomplete =>
      '一部の設定を読み込めませんでした。更新ボタンから再試行してください。';

  @override
  String repeater_refreshed(String label) {
    return '$label が更新されました';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return '$label の更新に失敗しました';
  }

  @override
  String get repeater_cliTitle => 'リピータ CLI';

  @override
  String get repeater_debugNextCommand => '次のコマンドのデバッグ';

  @override
  String get repeater_commandHelp => 'コマンドヘルプ';

  @override
  String get repeater_clearHistory => '履歴をクリア';

  @override
  String get repeater_noCommandsSent => 'まだコマンドは送信されていません';

  @override
  String get repeater_typeCommandOrUseQuick =>
      '以下のコマンドを入力するか、クイックコマンドを使用してください。';

  @override
  String get repeater_enterCommandHint => 'コマンドを入力してください...';

  @override
  String get repeater_previousCommand => '前のコマンド';

  @override
  String get repeater_nextCommand => '次のコマンド';

  @override
  String get repeater_enterCommandFirst => 'まず、コマンドを入力してください。';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI コマンドフレーム';

  @override
  String repeater_cliCommandError(String error) {
    return 'エラー：$error';
  }

  @override
  String get repeater_cliQuickGetName => '名前を取得する';

  @override
  String get repeater_cliQuickGetRadio => 'ラジオ設定を取得';

  @override
  String get repeater_cliQuickGetTx => 'TX を取得';

  @override
  String get repeater_cliQuickNeighbors => '近隣';

  @override
  String get repeater_cliQuickVersion => 'バージョン';

  @override
  String get repeater_cliQuickAdvertise => 'アドバート送信';

  @override
  String get repeater_cliQuickClock => '時刻';

  @override
  String get repeater_cliQuickClockSync => '時刻同期';

  @override
  String get repeater_cliQuickDiscovery => '近隣を発見する';

  @override
  String get repeater_cliHelpAdvert => 'アドバートパケットを送信します';

  @override
  String get repeater_cliHelpReboot =>
      'デバイスを再起動します。(注：通常は「タイムアウト」が表示されますが、これは正常です)';

  @override
  String get repeater_cliHelpClock => 'デバイスの時計による現在時刻を表示します。';

  @override
  String get repeater_cliHelpPassword => 'デバイス用の新しい管理者パスワードを設定します。';

  @override
  String get repeater_cliHelpVersion => 'デバイスのバージョンとファームウェアのビルド日を表示します。';

  @override
  String get repeater_cliHelpClearStats => 'さまざまな統計カウンターをゼロにリセットする。';

  @override
  String get repeater_cliHelpSetAf => 'エアタイム係数を設定します。';

  @override
  String get repeater_cliHelpSetTx => 'LoRaの送信電力をdBmで設定します。（設定変更後、再起動が必要です）';

  @override
  String get repeater_cliHelpSetRepeat => 'このノードに対するリピータの役割を有効化または無効化します。';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '（ルームサーバー設定）「on」に設定した場合、空白のパスワードでのログインは可能ですが、ルームへの投稿はできません。（閲覧のみ）';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'インバウンドフラッドパケットの最大ホップ数を設定します（最大値以上の場合、パケットは転送されません）。';

  @override
  String get repeater_cliHelpSetIntThresh =>
      '干渉閾値を設定します（dB単位）。デフォルト値は14です。0に設定すると、チャンネルの干渉検出が無効になります。';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'オートゲインコントローラーのリセット間隔を設定します。 0 に設定すると無効化されます。';

  @override
  String get repeater_cliHelpSetMultiAcks => '「ダブルACK」機能の有効化または無効化を可能にします。';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'ローカル（ゼロホップ）アドバートパケットを送信するタイマー間隔を分単位で設定します。0に設定すると無効になります。';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'フラッドアドバートの送信間隔を時間単位で設定します。0に設定すると、送信を停止します。';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'ゲストのパスワードを設定/更新します。（リピータの場合、ゲストとしてログインすると「Get Stats」リクエストを送信できます）';

  @override
  String get repeater_cliHelpSetName => 'アドバートで使用する名前を設定します。';

  @override
  String get repeater_cliHelpSetLat => 'アドバートに含める地図用の緯度を設定します。（10進数の度単位）';

  @override
  String get repeater_cliHelpSetLon => 'アドバートに含める地図用の経度を設定します。（10進数の度単位）';

  @override
  String get repeater_cliHelpSetRadio =>
      '完全に新しいラジオパラメータを設定し、設定として保存します。適用するには、「reboot」コマンドが必要です。';

  @override
  String get repeater_cliHelpSetRxDelay =>
      '（実験的）信号強度/スコアに基づいて受信パケットにわずかな遅延を適用するためのベース値を設定します（効果を得るには 1 より大きい値が必要）。0 に設定すると無効になります。';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'フラッドモードのパケットの無線通信時間に掛ける係数を設定し、ランダムなスロットシステムと組み合わせて転送を遅延させます。（衝突の可能性を減らすため）';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'txdelayと同様ですが、ダイレクトモードのパケット転送にランダムな遅延を適用する場合に使用します。';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'ブリッジを有効化/無効化';

  @override
  String get repeater_cliHelpSetBridgeDelay => 'パケットを再送信する前に、遅延を設定する。';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'ブリッジが受信したパケットを再送信するか、送信したパケットを再送信するかを選択します。';

  @override
  String get repeater_cliHelpSetBridgeBaud => 'RS232 ブリッジのシリアルリンクのボーレートを設定します。';

  @override
  String get repeater_cliHelpSetBridgeSecret => 'ESPNow ブリッジのシークレットを設定します。';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      '特定のボードでのみサポートされている、報告されるバッテリー電圧を調整するためのカスタムファクタを設定できます。';

  @override
  String get repeater_cliHelpTempRadio =>
      '指定された時間（分単位）に対して、一時的にラジオパラメータを設定し、その後元のラジオパラメータに戻します。（設定を保存しません）。';

  @override
  String get repeater_cliHelpSetPerm =>
      'ACL を変更します。「permissions」が 0 の場合、対応するエントリ（pubkey のプレフィックスで識別）を削除します。pubkey-hex が完全な長さで、かつ ACL に現在存在しない場合に、新しいエントリを追加します。pubkey のプレフィックスと一致するエントリを更新します。権限ビットはファームウェアの役割によって異なり、下位 2 ビットは以下のとおりです：0 (ゲスト)、1 (読み取り専用)、2 (読み書き)、3 (管理者)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'ブリッジの種類を取得します: none、rs232、espnow';

  @override
  String get repeater_cliHelpLogStart => 'パケットのログ記録を開始し、ファイルシステムに保存する。';

  @override
  String get repeater_cliHelpLogStop => 'ファイルシステムへのパケットログの記録を停止する。';

  @override
  String get repeater_cliHelpLogErase => 'ファイルシステムからパケットログを削除する。';

  @override
  String get repeater_cliHelpNeighbors =>
      'ゼロホップアドバートを通じて受信した他のリピータノードの一覧を表示します。各行の形式は id-prefix-hex:timestamp:snr×4 です。';

  @override
  String get repeater_cliHelpNeighborRemove =>
      '隣接リストから、最初に一致するエントリ（pubkeyプレフィックス（16進数）で特定）を削除します。';

  @override
  String get repeater_cliHelpRegion =>
      '（シリアルのみ）定義されたすべての地域と、現在のフラッド許可状況を一覧表示します。';

  @override
  String get repeater_cliHelpRegionLoad =>
      '注：これは特殊な複数コマンドの呼び出しです。その後の各コマンドは、地域名であり（スペースを使用して親階層を示し、少なくとも1つのスペースが必要です）、空行/コマンドで終了します。';

  @override
  String get repeater_cliHelpRegionGet =>
      '指定された名前のプレフィックスを持つ地域を検索します（または、グローバルな範囲の場合は「*」）。結果として、「-> region-name (parent-name) \'F\'」と返答します。';

  @override
  String get repeater_cliHelpRegionPut => '指定された名前で、領域の定義を追加または更新します。';

  @override
  String get repeater_cliHelpRegionRemove =>
      '指定された名前を持つ領域の定義を削除します。(正確に一致している必要があり、子領域は存在してはなりません)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      '指定された領域に対して、「フラッド」アクセス許可を設定します。 (グローバル/従来のスコープには「*」を使用)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      '指定された領域における「FLOOD」権限を削除します。（注：現時点では、グローバル/従来の範囲での使用は推奨されません！）';

  @override
  String get repeater_cliHelpRegionHome =>
      '現在の「ホーム」地域を返します。（まだどこにも適用されておらず、将来のために予約されています）';

  @override
  String get repeater_cliHelpRegionHomeSet => '「ホーム」地域を設定します。';

  @override
  String get repeater_cliHelpRegionSave => '領域リスト/マップをストレージに保存する。';

  @override
  String get repeater_cliHelpGps =>
      'GPSの状態を表示します。GPSがオフの場合は「off」のみを返し、オンの場合は「on」、ステータス、測位状態（fix）、衛星数を返します。';

  @override
  String get repeater_cliHelpGpsOnOff => 'GPS の電源状態を切り替えます。';

  @override
  String get repeater_cliHelpGpsSync => 'ノードの時刻をGPSクロックと同期する。';

  @override
  String get repeater_cliHelpGpsSetLoc => 'ノードの位置をGPS座標に設定し、設定を保存する。';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'ノードのアドバートにおける場所情報の設定を表示します:\n- none: アドバートに場所情報を含めない\n- share: GPS位置情報を共有 (SensorManagerから取得)\n- prefs: プリファレンスに保存された場所情報をアドバートに含める';

  @override
  String get repeater_cliHelpGpsAdvertSet => 'アドバートの場所情報の設定を行います。';

  @override
  String get repeater_commandsListTitle => 'コマンド一覧';

  @override
  String get repeater_commandsListNote =>
      '注：さまざまな「set ...」コマンドには、「get ...」コマンドも存在します。';

  @override
  String get repeater_general => '一般';

  @override
  String get repeater_settingsCategory => '設定';

  @override
  String get repeater_bridge => 'ブリッジ';

  @override
  String get repeater_logging => 'ログ記録';

  @override
  String get repeater_neighborsRepeaterOnly => '隣接ノード（リピータのみ）';

  @override
  String get repeater_regionManagementRepeaterOnly => '地域管理（リピータのみ）';

  @override
  String get repeater_regionNote => '地域レベルでの管理のため、地域定義と権限の管理を行うための機能が導入されました。';

  @override
  String get repeater_gpsManagement => 'GPS管理';

  @override
  String get repeater_gpsNote => 'GPSコマンドは、位置情報に関連するタスクを管理するために導入されました。';

  @override
  String get repeater_getCategory => '値を取得';

  @override
  String get repeater_powerMgmt => '電力管理';

  @override
  String get repeater_sensors => 'センサー';

  @override
  String get repeater_cliHelpPowerOff => 'デバイスをシャットダウンします。（応答は期待されていません）';

  @override
  String get repeater_cliHelpClkReboot => '時計を既知の基準時点にリセットし、デバイスを再起動します。';

  @override
  String get repeater_cliHelpAdvertZeroHop => 'ゼロホップアドバートを送信します（直接の近隣のみ）。';

  @override
  String get repeater_cliHelpStartOta =>
      'サポートされているボードに対して、無線でファームウェアのアップデートを開始します。';

  @override
  String get repeater_cliHelpTime =>
      'デバイスのクロックを、指定されたUnixエポックの秒数に設定します。クロックは逆方向に進むことはできません。';

  @override
  String get repeater_cliHelpBoard => '製造元の名前/ハードウェア識別子を表示します。';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      '近隣のノードに対して、ノードの探索リクエストを送信します。（リピータ機能のみ）';

  @override
  String get repeater_cliHelpPowersaving => '省電力モードがオンになっているかどうかを表示します。';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      '省電力モード（対応している場合）を有効または無効にします。';

  @override
  String get repeater_cliHelpErase =>
      '（シリアルモードのみ）デバイスのファイルシステムをフォーマットします。すべての設定と連絡先を消去します。';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      '送信可能な最大デューティサイクルをパーセントで設定します（1〜100）。内部でエアタイム係数を調整します。';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'デバイスの識別用プライベートキーを置き換えます。適用には再起動が必要です。新しいパブリックキーを生成します。';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '（SX126xのみ）ブーストRXゲインを切り替えます。感度が向上しますが、消費電流が増えます。';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'アドバートに含める所有者の連絡先情報の文字列を設定します。改行には\'|\'を使用してください。';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'パスハッシュモードを設定します。このノードが送信するフラッドパケットのパスに、各ホップのハッシュを何バイト入れるかを決めます。0 = 1 バイト、1 = 2 バイト、2 = 3 バイト。';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'ルーティングループ検出の感度を設定します：off、minimal、moderate、または strict。';

  @override
  String get repeater_cliHelpSetFreq =>
      '（シリアルのみ）周波数だけを素早く設定します。再起動が必要です。ラジオの全パラメータを設定するには「set radio」を使用してください。';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '（ESPNowブリッジのみ）ブリッジで使用するWi-Fiチャンネル（1～14）を設定します。';

  @override
  String get repeater_cliHelpGetName => '設定されたノードの名前を表示します。';

  @override
  String get repeater_cliHelpGetRole => 'ファームウェアの役割（リピータ、ルームサーバーなど）を表示します。';

  @override
  String get repeater_cliHelpGetPublicKey => 'デバイスの公開鍵を表示します。';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '（シリアルのみ）デバイスのプライベートキーを表示します。機密情報として扱ってください。';

  @override
  String get repeater_cliHelpGetRepeat => 'パケット転送（リピータ機能）が有効になっているかどうかを表示します。';

  @override
  String get repeater_cliHelpGetTx => '現在のTX（送信）電力のdBm値を表示します。';

  @override
  String get repeater_cliHelpGetFreq => '設定された無線周波数をMHzで表示します。';

  @override
  String get repeater_cliHelpGetRadio =>
      '以下のすべての無線パラメータを表示: 周波数、帯域幅、スプレッドファクター、符号化レート。';

  @override
  String get repeater_cliHelpGetRadioRxGain => '(SX126xのみ) RX の増幅ゲインの状態を表示します。';

  @override
  String get repeater_cliHelpGetAf => '現在のエアタイム係数を表示します。';

  @override
  String get repeater_cliHelpGetDutyCycle => '現在の許可されたデューティサイクルをパーセントで表示します。';

  @override
  String get repeater_cliHelpGetIntThresh => 'チャンネル干渉の閾値をdBで表示します。';

  @override
  String get repeater_cliHelpGetAgcResetInterval => 'AGCのリセット間隔を秒単位で表示します。';

  @override
  String get repeater_cliHelpGetMultiAcks => 'ダブルACKモードが有効 (1) か無効 (0) かを示す。';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'ゲストによる読み取り専用アクセスが許可されているかどうかを示す。';

  @override
  String get repeater_cliHelpGetAdvertInterval => 'ローカルアドバートの間隔を分単位で表示します。';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'フラッドアドバートの間隔を時間単位で表示します。';

  @override
  String get repeater_cliHelpGetGuestPassword => '設定されたゲストパスワードを表示します。';

  @override
  String get repeater_cliHelpGetLat => '設定された緯度を表示します。';

  @override
  String get repeater_cliHelpGetLon => '設定された経度を表示します。';

  @override
  String get repeater_cliHelpGetRxDelay => 'rxdelay の基本値を表示します。';

  @override
  String get repeater_cliHelpGetTxDelay => 'フラッドモードのtxdelay係数を表示します。';

  @override
  String get repeater_cliHelpGetDirectTxDelay => 'ダイレクトモードのtxdelay係数を表示します。';

  @override
  String get repeater_cliHelpGetFloodMax => 'フラッドパケットの最大ホップ数を表示します。';

  @override
  String get repeater_cliHelpGetOwnerInfo => '所有者の連絡先情報を表示します。';

  @override
  String get repeater_cliHelpGetPathHashMode => 'パスハッシュモード（0/1/2）を表示します。';

  @override
  String get repeater_cliHelpGetLoopDetect => 'ループ検出の感度を示す。';

  @override
  String get repeater_cliHelpGetAcl => '（シリアルのみ）リピータ上のアクセス制御設定を一覧表示します。';

  @override
  String get repeater_cliHelpGetBridgeEnabled => 'ブリッジが有効になっているかどうかを表示します。';

  @override
  String get repeater_cliHelpGetBridgeDelay => 'ブリッジの遅延時間をミリ秒（ms）で表示します。';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'RX または TX パケットを橋渡ししているかどうかを示す。';

  @override
  String get repeater_cliHelpGetBridgeBaud => '（RS232 ブリッジのみ）ブリッジのボーレートを表示します。';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '（ESPNowブリッジのみ）ブリッジで使用しているWi-Fiチャンネルを表示します。';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '（ESPNowブリッジのみ）ブリッジで共有されている秘密鍵を表示します。';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '（NRF52のみ）ブートローダーのバージョンを表示します。';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'ADC（アナログ-デジタル変換）のマルチプライヤー（バッテリー電圧のスケーリング）を表示します。';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'ボードが電力管理機能をサポートしているかどうかを報告します。';

  @override
  String get repeater_cliHelpGetPwrMgtSource => '現在の電源（外部電源またはバッテリー）を表示します。';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      '最新のリセットおよびシャットダウンの理由を表示します。';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv => '起動時のバッテリー電圧をmVで表示します。';

  @override
  String get repeater_cliHelpSensorGet => 'キーを使用して、カスタムセンサーの設定を読み取る。';

  @override
  String get repeater_cliHelpSensorSet => 'カスタムセンサーの設定を作成する。';

  @override
  String get repeater_cliHelpSensorList =>
      'カスタムセンサーの設定をすべてリスト表示し、オプションで指定できる開始インデックスからページ分割して表示します。';

  @override
  String get repeater_cliHelpRegionDefault => '現在のデフォルトの地域範囲を表示します。';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'デフォルトの地域範囲を設定します。「<null>」を使用すると、設定をリセットできます。';

  @override
  String get repeater_cliHelpRegionListAllowed => 'フラッドトラフィックを許可する地域を一覧表示します。';

  @override
  String get repeater_cliHelpRegionListDenied => 'フラッドトラフィックを拒否する地域を一覧表示します。';

  @override
  String get repeater_cliHelpStatsPackets => '（シリアルのみ）パケットレベルの統計情報を表示します。';

  @override
  String get repeater_cliHelpStatsRadio => '（シリアルのみ）ラジオの統計情報を表示します。';

  @override
  String get repeater_cliHelpStatsCore => '（シリアルのみ）ファームウェアのコア統計情報を表示します。';

  @override
  String get telemetry_receivedData => '受信したテレメトリーデータ';

  @override
  String get telemetry_requestTimeout => 'テレメトリの要求がタイムアウトしました。';

  @override
  String telemetry_errorLoading(String error) {
    return 'テレメトリの読み込みに失敗しました: $error';
  }

  @override
  String get telemetry_noData => 'テレメトリデータは利用できません。';

  @override
  String telemetry_channelTitle(int channel) {
    return 'チャンネル $channel';
  }

  @override
  String get telemetry_batteryLabel => 'バッテリー';

  @override
  String get telemetry_voltageLabel => '電圧';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU の温度';

  @override
  String get telemetry_temperatureLabel => '温度';

  @override
  String get telemetry_currentLabel => '電流';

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
    return '$celsius℃ / $fahrenheit°F';
  }

  @override
  String get telemetry_digitalInputLabel => 'デジタル入力';

  @override
  String get telemetry_digitalOutputLabel => 'デジタル出力';

  @override
  String get telemetry_analogInputLabel => 'アナログ入力';

  @override
  String get telemetry_analogOutputLabel => 'アナログ出力';

  @override
  String get telemetry_genericLabel => '汎用センサー';

  @override
  String get telemetry_luminosityLabel => '照度';

  @override
  String get telemetry_presenceLabel => '在室';

  @override
  String get telemetry_humidityLabel => '湿度';

  @override
  String get telemetry_accelerometerLabel => '加速度計';

  @override
  String get telemetry_pressureLabel => '気圧';

  @override
  String get telemetry_altitudeLabel => '高度';

  @override
  String get telemetry_frequencyLabel => '周波数';

  @override
  String get telemetry_percentageLabel => 'パーセント';

  @override
  String get telemetry_concentrationLabel => '濃度';

  @override
  String get telemetry_powerLabel => '電力';

  @override
  String get telemetry_calculatedPowerLabel => '計算電力（V × I）';

  @override
  String get telemetry_distanceLabel => '距離';

  @override
  String get telemetry_energyLabel => 'エネルギー';

  @override
  String get telemetry_directionLabel => '方向';

  @override
  String get telemetry_timeLabel => '時刻';

  @override
  String get telemetry_gyrometerLabel => 'ジャイロメーター';

  @override
  String get telemetry_colourLabel => '色';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'スイッチ';

  @override
  String get telemetry_polylineLabel => 'ポリライン';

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
  String get telemetry_autoFetchQuantity => 'リクエスト数';

  @override
  String get telemetry_error => 'データを取得できません';

  @override
  String get neighbors_receivedData => '隣接ノードのデータを受信';

  @override
  String get neighbors_requestTimedOut => '隣接ノードの要求がタイムアウトしました。';

  @override
  String neighbors_errorLoading(String error) {
    return '近隣情報の読み込みに失敗: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'リピータの隣接ノード';

  @override
  String get neighbors_noData => '近隣のデータは利用できません。';

  @override
  String neighbors_unknownContact(String pubkey) {
    return '不明な $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return '受信: $time前';
  }

  @override
  String get channelPath_title => 'パケットパス';

  @override
  String get channelPath_viewMap => '地図を表示する';

  @override
  String get channelPath_otherObservedPaths => '観察されたその他の経路';

  @override
  String get channelPath_repeaterHops => 'リピータホップ';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      '経路トレースのタイムアウトを延長（10秒 × ホップ数）';

  @override
  String get channelPath_noHopDetails => 'このパケットのホップの詳細は提供されていません。';

  @override
  String get channelPath_messageDetails => 'メッセージの詳細';

  @override
  String get channelPath_senderLabel => '送信者';

  @override
  String get channelPath_timeLabel => '受信/作成時刻';

  @override
  String get channelPath_repeatsLabel => 'リピート数';

  @override
  String channelPath_pathLabel(int index) {
    return '$index 番目の経路';
  }

  @override
  String get channelPath_observedLabel => '観察';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return '観察された経路 $index • $hops';
  }

  @override
  String get channelPath_noLocationData => '場所に関するデータはありません';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => '不明';

  @override
  String get channelPath_floodPath => 'フラッド';

  @override
  String get channelPath_directPath => '直接';

  @override
  String channelPath_observedZeroOf(int total) {
    return '$total ホップ中 0';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed/$total ホップ';
  }

  @override
  String get channelPath_mapTitle => '経路図';

  @override
  String get channelPath_noRepeaterLocations => 'この経路にリピータの位置情報はありません。';

  @override
  String channelPath_primaryPath(int index) {
    return '$index番目の経路（主要経路）';
  }

  @override
  String get channelPath_pathLabelTitle => '経路';

  @override
  String get channelPath_observedPathHeader => '観察された経路';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable => 'このパケットのホップの詳細はありません。';

  @override
  String get channelPath_unknownRepeater => '不明なリピータ';

  @override
  String get channelPath_outgoingSentByRadioAt => '無線送信待ち、秒';

  @override
  String get community_title => 'コミュニティ';

  @override
  String get community_create => 'コミュニティを作成';

  @override
  String get community_createDesc => '新しいコミュニティを作成して QR コードで共有します。';

  @override
  String get community_join => '参加';

  @override
  String get community_joinTitle => 'コミュニティに参加';

  @override
  String community_joinConfirmation(String name) {
    return '$name のコミュニティに参加しますか？';
  }

  @override
  String get community_scanQr => 'コミュニティの QR コードをスキャン';

  @override
  String get community_scanInstructions => 'カメラをコミュニティの QR コードに向けてください';

  @override
  String get community_showQr => 'QR コードを表示';

  @override
  String get community_publicChannel => 'コミュニティの公開チャンネル';

  @override
  String get community_hashtagChannel => 'コミュニティ用ハッシュタグ';

  @override
  String get community_name => 'コミュニティ名';

  @override
  String get community_enterName => 'コミュニティ名を入力してください';

  @override
  String community_created(String name) {
    return 'コミュニティ「$name」を作成しました';
  }

  @override
  String community_joined(String name) {
    return '$name のコミュニティに参加しました';
  }

  @override
  String get community_qrTitle => 'コミュニティ共有';

  @override
  String community_qrInstructions(String name) {
    return 'この QR コードをスキャンして $name に参加してください。';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'コミュニティのハッシュタグチャンネルには、コミュニティのメンバーだけが参加できます。';

  @override
  String get community_invalidQrCode => '無効なコミュニティQRコード';

  @override
  String get community_alreadyMember => 'すでにメンバーです';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'あなたはすでに $name のメンバーです。';
  }

  @override
  String get community_addPublicChannel => '公開チャンネルを追加';

  @override
  String get community_addPublicChannelHint => 'このコミュニティの公開チャンネルを自動で追加します';

  @override
  String get community_noCommunities => 'まだコミュニティはありません';

  @override
  String get community_scanOrCreate => 'QR コードをスキャンするか、コミュニティを作成して始めてください。';

  @override
  String get community_manageCommunities => 'コミュニティを管理';

  @override
  String get community_delete => 'コミュニティを離脱';

  @override
  String community_deleteConfirm(String name) {
    return '$name から離脱しますか？';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'これにより、$count のチャンネルとそのメッセージも削除されます。';
  }

  @override
  String community_deleted(String name) {
    return 'コミュニティ「$name」から離脱しました';
  }

  @override
  String get community_regenerateSecret => '秘密鍵を再生成';

  @override
  String community_regenerateSecretConfirm(String name) {
    return '$name の秘密鍵を再生成しますか？ 継続して通信するには、すべてのメンバーが新しい QR コードをスキャンする必要があります。';
  }

  @override
  String get community_regenerate => '再生成';

  @override
  String community_secretRegenerated(String name) {
    return '$name の秘密鍵を再生成しました';
  }

  @override
  String get community_updateSecret => '秘密鍵を更新';

  @override
  String community_secretUpdated(String name) {
    return '$name の秘密設定を更新しました';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return '新しい QR コードをスキャンして $name の秘密設定を更新してください。';
  }

  @override
  String get community_addHashtagChannel => 'ハッシュタグチャンネルを追加';

  @override
  String get community_addHashtagChannelDesc => 'このコミュニティ用のハッシュタグチャンネルを追加します';

  @override
  String get community_selectCommunity => 'コミュニティを選択';

  @override
  String get community_regularHashtag => '通常のハッシュタグ';

  @override
  String get community_regularHashtagDesc => '公開ハッシュタグ（誰でも参加可能）';

  @override
  String get community_communityHashtag => 'コミュニティ用ハッシュタグ';

  @override
  String get community_communityHashtagDesc => 'コミュニティメンバーのみ利用できます';

  @override
  String community_forCommunity(String name) {
    return '$name 向け';
  }

  @override
  String get listFilter_tooltip => 'フィルタリングと並べ替え';

  @override
  String get listFilter_sortBy => '並び替え';

  @override
  String get listFilter_latestMessages => '最新のメッセージ';

  @override
  String get listFilter_heardRecently => '最近受信した順';

  @override
  String get listFilter_az => 'AからZ';

  @override
  String get listFilter_filters => 'フィルター';

  @override
  String get listFilter_all => 'すべて';

  @override
  String get listFilter_favorites => 'お気に入り';

  @override
  String get listFilter_addToFavorites => 'お気に入りに追加';

  @override
  String get listFilter_removeFromFavorites => 'お気に入りから削除';

  @override
  String get listFilter_removeFromWardrive => 'Wardrive で無視';

  @override
  String get listFilter_returnToWardrive => 'Wardrive で考慮';

  @override
  String get listFilter_users => '利用者';

  @override
  String get listFilter_repeaters => 'リピータ';

  @override
  String get listFilter_roomServers => 'ルーム用サーバー';

  @override
  String get listFilter_unreadOnly => '未読のみ';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => '新しいグループ';

  @override
  String get pathTrace_you => 'あなた';

  @override
  String get pathTrace_failed => 'パスの追跡に失敗しました。';

  @override
  String get pathTrace_notAvailable => 'パスの追跡機能は利用できません。';

  @override
  String get pathTrace_refreshTooltip => 'パスの追跡をリフレッシュする。';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'ホップは確認済み、エコーは直接受信していません';

  @override
  String get pathTrace_someHopsNoLocation => 'ホップの1つまたは複数について、場所が特定されていません。';

  @override
  String get pathTrace_clearTooltip => '経路をクリア。';

  @override
  String get losSelectStartEnd => 'LOS の開始ノードと終了ノードを選択してください。';

  @override
  String losRunFailed(String error) {
    return '見通し確認に失敗: $error';
  }

  @override
  String get losClearAllPoints => 'すべてのポイントをクリア';

  @override
  String get losRunToViewElevationProfile => 'LOS を実行して標高プロファイルを表示';

  @override
  String get losMenuTitle => 'LOS メニュー';

  @override
  String get losMenuSubtitle => 'ノードをタップするか、地図を長押ししてカスタムポイントを追加します。';

  @override
  String get losShowDisplayNodes => '表示ノードを表示する';

  @override
  String get losCustomPoints => 'カスタムポイント';

  @override
  String losCustomPointLabel(int index) {
    return 'カスタム $index';
  }

  @override
  String get losPointA => 'ポイントA';

  @override
  String get losPointB => 'ポイントB';

  @override
  String losAntennaA(String value, String unit) {
    return 'アンテナ A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'アンテナ B: $value $unit';
  }

  @override
  String get losRun => 'LOS を実行';

  @override
  String get losNoElevationData => '標高データは含まれていません';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit、見通し良好、最小クリアランス $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit、$obstruction $heightUnit により遮蔽';
  }

  @override
  String get losStatusChecking => 'LOS：確認中…';

  @override
  String get losStatusNoData => 'LOS: データの欠如';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return '見通し: $clear/$total 良好、$blocked 遮蔽、$unknown 不明';
  }

  @override
  String get losErrorElevationUnavailable =>
      'あるサンプルまたは複数のサンプルについて、標高データが利用できません。';

  @override
  String get losErrorInvalidInput => 'LOS 計算に使う点/標高データが無効です。';

  @override
  String get losRenameCustomPoint => 'カスタムポイントの名前を変更する';

  @override
  String get losPointName => 'ポイント名';

  @override
  String get losShowPanelTooltip => 'LOSパネルを表示する';

  @override
  String get losHidePanelTooltip => 'LOSパネルを隠す';

  @override
  String get losElevationAttribution => '標高データ：Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'ラジオ・ホライゾン';

  @override
  String get losLegendLosBeam => 'LOS ビーム';

  @override
  String get losLegendTerrain => '地形';

  @override
  String get losBlockedSpotsTitle => '遮蔽地点';

  @override
  String get losBlockedSpotsHint => '遮蔽地点をタップすると、地図上で強調表示されます。';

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
  String get losSelectedObstructionTitle => '選択した障害物';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return '$obstruction $heightUnit により遮蔽、A から $distanceFromA、B から $distanceFromB ($distanceUnit)。';
  }

  @override
  String get losFrequencyLabel => '周波数';

  @override
  String get losFrequencyInfoTooltip => '計算の詳細を見る';

  @override
  String get losFrequencyDialogTitle => '電波水平線の計算';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'k=$baselineK ( $baselineFreq MHz) から開始し、現在の $frequencyMHz MHz の帯域に対して k の値を $kFactor に調整します。これにより、曲面状の無線通信範囲の限界が定義されます。';
  }

  @override
  String get contacts_pathTrace => '経路追跡';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'リピータまでの経路を追跡する';

  @override
  String get contacts_repeaterPing => 'リピータにPING';

  @override
  String get contacts_roomPathTrace => '部屋のサーバーへの経路を追跡する';

  @override
  String get contacts_roomPing => 'ルームサーバーにPING';

  @override
  String get contacts_chatTraceRoute => '経路の追跡ルート';

  @override
  String contacts_pathTraceTo(String name) {
    return '$name への経路を追跡する';
  }

  @override
  String get contacts_clipboardEmpty => 'クリップボードは空です。';

  @override
  String get contacts_invalidAdvertFormat => '無効な連絡先情報';

  @override
  String get contacts_contactImported => '連絡先が登録されました。';

  @override
  String get contacts_contactImportFailed => '連絡先のインポートに失敗しました。';

  @override
  String get discoveredContacts_export => '発見済みの連絡先をエクスポート';

  @override
  String get discoveredContacts_import => '発見済みの連絡先をインポート';

  @override
  String discoveredContacts_exported(String path) {
    return '発見済みの連絡先を $path にエクスポートしました。';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return '発見済みの連絡先のエクスポートに失敗しました: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count 件の発見済み連絡先をインポートしました。';
  }

  @override
  String get discoveredContacts_importNoContacts => 'インポートファイルに連絡先が見つかりませんでした。';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'インポート: $imported 件、スキップ（既知）: $skipped 件、読み取れないエントリ: $invalid 件。';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'このファイルは発見済み連絡先のエクスポートではありません。';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'インポートファイルが大きすぎます（最大 $maxMb MB）。';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return '発見済みの連絡先のインポートに失敗しました: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'ゼロホップアドバート';

  @override
  String get contacts_floodAdvert => 'フラッドアドバート';

  @override
  String get contacts_copyAdvertToClipboard => '自分の「meshcore://」リンクをコピー';

  @override
  String get contacts_addContactFromClipboard =>
      'クリップボードの「meshcore://」リンクから連絡先を追加';

  @override
  String get contacts_scanQrCode => 'QRコードをスキャン';

  @override
  String get contacts_scanQrInstructions => 'カメラを MeshCore の連絡先 QR コードに向けてください';

  @override
  String get contacts_qrFromGallery => 'ギャラリーからQRをスキャン';

  @override
  String get contacts_noQrCodeFound => '選択した画像にQRコードが見つかりませんでした。';

  @override
  String get contacts_qrGalleryFailed => 'ギャラリーを開けませんでした。';

  @override
  String get contacts_ShareContact => '連絡先をクリップボードにコピー';

  @override
  String get contacts_ShareContactZeroHop => 'アドバートで連絡先を共有';

  @override
  String get contacts_zeroHopContactAdvertSent => 'アドバートで連絡先を送信しました。';

  @override
  String get contacts_zeroHopContactAdvertFailed => '連絡先を送信できませんでした。';

  @override
  String get contacts_contactAdvertCopied => 'アドバートをクリップボードにコピーしました。';

  @override
  String get contacts_contactAdvertCopyFailed => 'アドバートをクリップボードにコピーできませんでした。';

  @override
  String get notification_activityTitle => 'MeshCore のアクティビティ';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '件のメッセージ',
      one: '件のメッセージ',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'チャンネルメッセージ',
      one: 'チャンネルメッセージ',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新しいノード',
      one: '新しいノード',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return '新たに $contactType が発見されました';
  }

  @override
  String get notification_receivedNewMessage => '新しいメッセージを受信';

  @override
  String get notification_sharedLocation => '位置情報を共有しました';

  @override
  String notification_sharedLocationNamed(String label) {
    return '位置情報を共有しました: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return '$emojiでリアクションしました';
  }

  @override
  String get notification_sentGif => 'GIFを送信しました';

  @override
  String get notification_sentImage => '画像を送信しました';

  @override
  String get notification_actionReply => '返信';

  @override
  String get notification_actionMarkRead => '既読にする';

  @override
  String get notification_actionMuteChannel => 'チャンネルをミュート';

  @override
  String get notification_replyHint => 'メッセージ';

  @override
  String get notification_you => '自分';

  @override
  String get notification_replyFailedTitle => '返信を送信できませんでした';

  @override
  String get notification_replyNotConnected =>
      'ラジオに接続されていません。MeshCore Open で再接続してから、もう一度返信を送信してください。';

  @override
  String get notification_replyTooLong =>
      '返信が長すぎて通知から送信できません。MeshCore Open から送信してください。';

  @override
  String get notification_replyUnavailable => 'この会話は接続中のラジオにありません。';

  @override
  String get notification_replySendFailed =>
      '返信が送信されていない可能性があります。MeshCore Open で確認してから再試行してください。';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open が起動していません。起動してから、もう一度返信を送信してください。';

  @override
  String get settings_gpxExportRepeaters => 'リピータ/ルームサーバーを GPX にエクスポート';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      '位置情報を持つリピータ/ルームサーバーを GPX ファイルにエクスポートします。';

  @override
  String get settings_gpxExportContacts => 'コンパニオンを GPX にエクスポート';

  @override
  String get settings_gpxExportContactsSubtitle =>
      '位置情報を持つコンパニオンを GPX ファイルにエクスポートします。';

  @override
  String get settings_gpxExportAll => 'すべての連絡先をGPX形式でエクスポートする';

  @override
  String get settings_gpxExportAllSubtitle =>
      'すべての連絡先を、場所情報付きのGPXファイルにエクスポートする。';

  @override
  String get settings_gpxExportSuccess => 'GPXファイルの正常なエクスポートが完了しました。';

  @override
  String get settings_gpxExportNoContacts => 'エクスポートする連絡先は存在しません。';

  @override
  String get settings_gpxExportNotAvailable => 'このデバイス/OSではサポートされていません';

  @override
  String get settings_gpxExportError => 'エクスポート時にエラーが発生しました。';

  @override
  String get settings_gpxExportRepeatersRoom => 'リピータ/ルームサーバーの位置情報';

  @override
  String get settings_gpxExportChat => 'コンパニオンの位置情報';

  @override
  String get settings_gpxExportAllContacts => 'すべての連絡先場所';

  @override
  String get settings_gpxExportShareText => 'meshcore-openからエクスポートされた地図データ';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open GPX形式の地図データのエクスポート';

  @override
  String get snrIndicator_nearByRepeaters => '近くのリピータ';

  @override
  String get snrIndicator_lastSeen => '最終確認';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'ラジオが直接受信したリピータ（最近受信した順）';

  @override
  String get snrIndicator_unknownRepeater => '不明なリピーター';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'このリピーターはまだ連絡先にありません。無線機が広告を受信すると、名前、位置、操作が表示されます。';

  @override
  String get contactsSettings_title => '連絡先設定';

  @override
  String get contactsSettings_autoAddTitle => '自動検出';

  @override
  String get contactsSettings_otherTitle => 'その他の連絡先関連の設定';

  @override
  String get contactsSettings_autoAddUsersTitle => '自動でユーザーを追加する';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'コンパニオンが発見したユーザーを自動的に追加できるようにする。';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'リピータを自動追加';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      '発見したリピータを、自動的に追加できるようにする。';

  @override
  String get contactsSettings_autoAddRoomServersTitle => '自動でルームサーバーを追加';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'コンパニオンが発見したルームサーバーを自動的に追加できるようにする。';

  @override
  String get contactsSettings_autoAddSensorsTitle => '自動でセンサーを追加';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'コンパニオンが発見したセンサーを自動的に追加できるようにする。';

  @override
  String get contactsSettings_overwriteOldestTitle => '最も古いものを上書きする';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      '連絡先リストが満杯になった場合、お気に入りに登録されていない最も古い連絡先が置き換えられます。';

  @override
  String get discoveredContacts_Title => '発見された連絡先を追加';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle => '検出された連絡先を削除';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return '有効にすると、検出された連絡先のリストが上限の$limit件に達した際に、最も古い検出済み連絡先が削除されます。';
  }

  @override
  String get discoveredContacts_noMatching => '一致する連絡先が見つかりませんでした';

  @override
  String get discoveredContacts_searchHint => '発見された連絡先を検索する';

  @override
  String get discoveredContacts_contactAdded => '連絡先を追加しました';

  @override
  String get discoveredContacts_addContact => '連絡先を追加';

  @override
  String get discoveredContacts_copyContact => '連絡先をクリップボードにコピー';

  @override
  String get discoveredContacts_deleteContact => '発見された連絡先を削除';

  @override
  String get discoveredContacts_deleteContactAll => '発見されたすべての連絡先を削除';

  @override
  String get discoveredContacts_discoverDevices => 'デバイスを検出';

  @override
  String get discoveredContacts_requestName => '名前を要求';

  @override
  String get discoveredContacts_nameRequestFailed => 'リピータの名前を要求できませんでした';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'デバイスを検出できませんでした: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      '本当に、見つけたすべての連絡先を削除してもよろしいですか？';

  @override
  String get discoveredContacts_scan => '近くのノードをスキャン';

  @override
  String get discoveredContacts_scanTitle => '近くのノード';

  @override
  String get discoveredContacts_scanExplanation =>
      '直接電波が届く範囲のノードに応答を求めます。リピータとセンサーが応答します。ルームサーバーやコンパニオンは通常応答しません。';

  @override
  String get discoveredContacts_scanning => 'スキャン中…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のノードが見つかりました',
      one: '1 件のノードが見つかりました',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      '応答したノードはありません。リピータは応答頻度を制限しているため、1 分ほど待ってからもう一度お試しください。';

  @override
  String get discoveredContacts_scanAgain => 'もう一度スキャン';

  @override
  String get discoveredContacts_scanFailed => 'スキャン要求を送信できませんでした。';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return '信号 $snr dB ・ 相手の受信 $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'すでに連絡先にあります';

  @override
  String get discoveredContacts_scanNameLater => '次のアドバートの後に名前が表示されます';

  @override
  String get chat_sendCooldown => '再度送信する前に、しばらくお待ちください。';

  @override
  String get appSettings_jumpToOldestUnread => '最も古い未読のメッセージへ移動';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      '未読メッセージがあるチャットを開くと、最新のメッセージではなく最初の未読メッセージまでスクロールします。';

  @override
  String get appSettings_languageHu => 'ハンガリー語';

  @override
  String get appSettings_languageJa => '日本語';

  @override
  String get appSettings_languageKo => '韓国語';

  @override
  String get radioStats_tooltip => 'ラジオおよびメッシュに関する統計';

  @override
  String get radioStats_screenTitle => 'ラジオの統計';

  @override
  String get radioStats_sectionSignal => '信号';

  @override
  String get radioStats_sectionAirtime => '無線通信時間';

  @override
  String get radioStats_notConnected => 'ラジオの統計情報を表示するために、デバイスに接続してください。';

  @override
  String get radioStats_firmwareTooOld =>
      'ラジオの統計機能を使用するには、v8以降のコンパニオンファームウェアが必要です。';

  @override
  String get radioStats_waiting => 'データ待ち…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'ノイズレベル: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return '最後のRSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return '最終SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'TX 送信時間（合計）：$seconds 秒';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'RX 受信時間（合計）：$seconds 秒';
  }

  @override
  String get radioStats_chartCaption => '最近のサンプルのノイズレベル（dBm）。';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'ノイズレベル: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'ラジオの統計情報を取得中…';

  @override
  String get radioStats_settingsTile => 'ラジオの統計';

  @override
  String get radioStats_settingsSubtitle => 'ノイズレベル、RSSI、SNR、および通信時間';

  @override
  String get translation_title => '翻訳';

  @override
  String get translation_enableTitle => '翻訳機能を有効にする';

  @override
  String get translation_enableSubtitle => '受信メッセージを翻訳し、送信前に翻訳を適用できるようにする。';

  @override
  String get translation_composerTitle => '送信する前に翻訳する';

  @override
  String get translation_composerSubtitle => '入力欄の翻訳アイコンの初期状態を設定します。';

  @override
  String get translation_autoIncomingTitle => '受信メッセージを自動翻訳';

  @override
  String get translation_autoIncomingSubtitle =>
      '通知やチャット、チャンネルのメッセージを自動的に翻訳します。';

  @override
  String get translation_translateMessage => 'メッセージを翻訳';

  @override
  String get translation_targetLanguage => '翻訳対象言語';

  @override
  String get translation_useAppLanguage => 'アプリの言語を使用';

  @override
  String get translation_downloadedModelLabel => 'ダウンロードしたモデル';

  @override
  String get translation_presetModelLabel => 'あらかじめ設定されたHugging Faceモデル';

  @override
  String get translation_manualUrlLabel => 'モデルの URL（手動入力）';

  @override
  String get translation_downloadModel => 'モデルのダウンロード';

  @override
  String get translation_downloading => 'ダウンロード中...';

  @override
  String get translation_working => '処理中…';

  @override
  String get translation_stop => '停止';

  @override
  String get translation_mergingChunks => 'ダウンロードしたファイルを最終ファイルに結合中...';

  @override
  String get translation_downloadedModels => 'ダウンロードされたモデル';

  @override
  String get translation_deleteModel => 'モデルを削除';

  @override
  String get translation_modelDownloaded => '翻訳モデルのダウンロードが完了しました。';

  @override
  String get translation_downloadStopped => 'ダウンロードが中断されました。';

  @override
  String translation_downloadFailed(String error) {
    return 'ダウンロードに失敗しました：$error';
  }

  @override
  String get translation_enterUrlFirst => 'まず、モデルのURLを入力してください。';

  @override
  String get scanner_linuxPairingShowPin => 'PINを表示';

  @override
  String get scanner_linuxPairingHidePin => 'PINを非表示';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth ペアリング PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return '$deviceNameのPINを入力してください（なしの場合は空欄のまま）。';
  }

  @override
  String get translation_messageTranslation => 'メッセージの翻訳';

  @override
  String get translation_translateBeforeSending => '送信する前に翻訳する';

  @override
  String get translation_composerEnabledHint => 'メッセージは送信前に翻訳されます。';

  @override
  String get translation_composerDisabledHint => 'メッセージは入力した元の言語のまま送信されます。';

  @override
  String translation_translateTo(String language) {
    return '$language への翻訳';
  }

  @override
  String get translation_translationOptions => '翻訳の選択肢';

  @override
  String get translation_systemLanguage => 'システム言語';

  @override
  String get background_serviceTitle => 'MeshCore 実行中';

  @override
  String get background_serviceText => 'ノードとの接続を維持しています';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name を削除しました';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return '削除に失敗しました: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'チャンネルの更新に失敗しました: $error';
  }

  @override
  String get channels_mcmpCompression => 'MCMP圧縮';

  @override
  String get channels_mcmpCompressionDescription => 'mesh-compressorモデルを使用';

  @override
  String get channels_copyPath => 'メッセージの経路をコピー';

  @override
  String get channels_copyPathExtended => 'メッセージの経路をコピー（詳細）';

  @override
  String get channels_copiedPath => 'メッセージの経路をコピーしました';

  @override
  String get channels_copyPathFailed => 'メッセージの経路をコピーできませんでした';

  @override
  String get settings_copyMsgPathTitle => 'メッセージ経路のコピー設定';

  @override
  String get settings_copyMsgPathDscr => 'チャンネルのメッセージ経路情報を組み立てるテンプレートを編集します';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'テンプレートの編集';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      '置換テンプレートを使用してください:\n%hopInd% - ホップの順番\n%hopKey% - ホップのプレフィックス\n%hopName% - ホップの名前\n%collisionMarker% - リピーター衝突のマーク\n%div% - 区切り文字（最後のホップでは省略）\n%hops% - ホップ数\n\\n - 改行';

  @override
  String get settings_copyMsgPathEditFinalTitle => '最終メッセージ';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      '利用できるテンプレート:\n%senderName% - 送信者名\n%path% - 組み立てられた経路\n%hops% - ホップ数\n\\n - 改行';

  @override
  String get settings_channelsSendAsBinary => '拡張フォーマットをバイナリで送信（チャンネル）';

  @override
  String get settings_dmSendAsBinary => '拡張フォーマットをバイナリで送信（ダイレクトメッセージ）';

  @override
  String get contact_typeChat => 'チャット';

  @override
  String get contact_typeRepeater => 'リピータ';

  @override
  String get contact_typeRoom => 'ルーム';

  @override
  String get contact_typeSensor => 'センサー';

  @override
  String get contact_typeUnknown => '不明';

  @override
  String get map_zoomIn => 'ズームイン';

  @override
  String get map_zoomOut => 'ズームアウト';

  @override
  String get map_centerMap => '地図を中央に移動';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth には Chromium ベースのブラウザが必要です。';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPSによる確認';

  @override
  String get pathTrace_legendInferred => '推測される位置';

  @override
  String get pathMap_viewSingle => '単独表示';

  @override
  String get pathMap_viewCombined => '統合表示';

  @override
  String get pathMap_play => '再生';

  @override
  String get pathMap_pause => '一時停止';

  @override
  String get pathMap_replay => 'リプレイ';

  @override
  String get pathMap_stepBack => '前のホップ';

  @override
  String get pathMap_stepForward => '次のホップ';

  @override
  String get pathMap_animationOn => 'パケットアニメーションを表示';

  @override
  String get pathMap_animationOff => 'パケットアニメーションを非表示';

  @override
  String pathMap_hopOf(int current, int total) {
    return '$current/$total ホップ目';
  }

  @override
  String pathMap_observedPaths(int count) {
    return '観測された経路: $count';
  }

  @override
  String get pathMap_primary => '主要';

  @override
  String pathMap_alternate(int index) {
    return '代替 $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ホップ',
      one: '1 ホップ',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => '共有セグメント';

  @override
  String get pathMap_legendEstimated => '概算のセグメント';

  @override
  String pathMap_sharedNodeCount(int count) {
    return '$count 経路で使用されています';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count つのホップに位置情報がありません - 表示中の経路は一部です',
      one: '1 つのホップに位置情報がありません - 表示中の経路は一部です',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'すべて表示';

  @override
  String get pathMap_hidePath => '経路を非表示';

  @override
  String get pathMap_showPath => '経路を表示';

  @override
  String get pathMap_collapsePanel => 'パネルを折りたたむ';

  @override
  String get pathMap_expandPanel => 'パネルを展開';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => '位置情報なし';

  @override
  String get pathMap_followPacket => 'パケットを追跡';

  @override
  String get pathMap_unfollowPacket => 'パケットの追跡を解除';

  @override
  String get chat_canvas => 'MCOimg キャンバス';

  @override
  String get chat_canvasV4Title => 'MCOimg v4 ベクターキャンバス';

  @override
  String get chat_canvasV4SetupTitle => '新しいベクターキャンバス';

  @override
  String get chat_canvasV4Grid => '座標グリッド';

  @override
  String get chat_canvasV4GridDescription =>
      'グリッドが小さいほどペイロードが減り、大きいほど図形を正確に配置できます。';

  @override
  String get chat_canvasV4Background => '背景';

  @override
  String get chat_canvasV4Transparent => '透明';

  @override
  String get chat_canvasV4Fill => '塗りつぶし';

  @override
  String get chat_canvasV4Stroke => '輪郭';

  @override
  String get chat_canvasV4StrokeWidth => '輪郭の太さ';

  @override
  String get chat_canvasV4Closed => '図形を閉じる';

  @override
  String get chat_canvasV4HideFigure => '図形を非表示';

  @override
  String get chat_canvasV4ShowFigure => '図形を表示';

  @override
  String get chat_canvasV4MoveUp => '上へ移動';

  @override
  String get chat_canvasV4MoveDown => '下へ移動';

  @override
  String get chat_canvasV4Objects => '図形';

  @override
  String get chat_canvasV4NoObjects => 'キャンバスにはまだ図形がありません';

  @override
  String get chat_canvasV4Calculate => '最終画像を計算';

  @override
  String get chat_canvasV4Redo => 'やり直す';

  @override
  String get chat_canvasV4CanvasSettings => 'キャンバス設定';

  @override
  String get chat_canvasV4InvalidSize => '1 から 256 まで';

  @override
  String get chat_canvasV4LoadReference => '下絵を読み込む';

  @override
  String get chat_canvasV4HideReference => '下絵を非表示';

  @override
  String get chat_canvasV4ShowReference => '下絵を表示';

  @override
  String get chat_canvasV4RemoveReference => '下絵を削除';

  @override
  String get chat_canvasV4ReferenceNotEncoded => '下絵はペイロードに含まれません';

  @override
  String get chat_canvasV4PaletteFull => 'ドキュメントはすでに 64 色を使用しています';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'ペイロード: $bytes バイト';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'ペイロードが利用可能なサイズを $bytes バイト超えています';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'スタイルを適用';

  @override
  String get chat_canvasV4WaveHint => '波の始点・終点・深さを指定してください';

  @override
  String get chat_canvasV4ToolSelect => '選択して移動';

  @override
  String get chat_canvasV4ToolDot => '点';

  @override
  String get chat_canvasV4ToolPencil => '鉛筆';

  @override
  String get chat_canvasV4ToolLine => '直線';

  @override
  String get chat_canvasV4ToolPolyline => '折れ線';

  @override
  String get chat_canvasV4PolylineHint =>
      '輪郭の頂点を配置します。最初の頂点をタップするか、終了方法を選択してください。';

  @override
  String get chat_canvasV4FinishOpen => '開いたまま終了';

  @override
  String get chat_canvasV4FinishClosed => '閉じる';

  @override
  String get chat_canvasV4ToolRect => '長方形';

  @override
  String get chat_canvasV4ToolEllipse => '楕円';

  @override
  String get chat_canvasV4ToolCircle => '円';

  @override
  String get chat_canvasV4ToolWave => '波';

  @override
  String get chat_canvasCrop => '切り抜き／拡張';

  @override
  String get chat_canvasResize => '縮小／拡大';

  @override
  String get chat_canvasUnlockSize => 'キャンバスサイズのロックを解除';

  @override
  String get chat_canvasFormatVer => 'コーデックのバージョン';

  @override
  String get chat_canvasPalette => 'パレット';

  @override
  String get chat_canvasPaletteShow => 'パレットを表示';

  @override
  String get chat_canvasPaletteMode => 'パレットのプロファイル';

  @override
  String get chat_canvasPaletteDynamic => 'ダイナミック';

  @override
  String get chat_canvasPaletteDynamicProfile => 'ダイナミックパレットの基本セット';

  @override
  String get chat_canvasPaletteDynamicUsed => '実際に使用されている色';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'ご注意ください。ダイナミックパレットは慎重に使用してください。主にグラデーションのある画像向けで、より小さなパレットを作り、同じ基本パレットに属さない色を使うためのものです。参考: 基本パレットが小さいほど使用した色調の情報を符号化するコストが下がり、色数の合計が少ないほどキャンバスの各ピクセルのコストが下がります。';

  @override
  String get chat_canvasPaletteAlpha => '透過色';

  @override
  String get chat_canvasChangeSize => 'キャンバスサイズを変更';

  @override
  String get chat_canvasTrim => '余白を切り取る';

  @override
  String get chat_canvasWidth => '幅';

  @override
  String get chat_canvasHeight => '高さ';

  @override
  String get chat_canvasGridShow => 'グリッドを表示';

  @override
  String get chat_canvasRulerShow => 'ルーラーを表示';

  @override
  String get chat_canvasGridColor => 'グリッドの色';

  @override
  String get chat_canvasSave => 'ファイルに保存';

  @override
  String get chat_canvasLoad => 'ファイルから読み込む';

  @override
  String get chat_formatBold => '太字';

  @override
  String get chat_formatItalic => '斜体';

  @override
  String get chat_formatUnderline => '下線';

  @override
  String get chat_formatStrikethrough => '取り消し線';

  @override
  String get chat_formatMono => '等幅';

  @override
  String get chat_formatColor => '文字色';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return '送信できません — ペイロードが $count バイト超過しています。ディテールの数かキャンバスサイズを減らしてください。';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return '現在のペイロード: $payload';
  }

  @override
  String get chat_canvasActive => 'キャンバスを表示';

  @override
  String get chat_canvasShowLockBtn => 'キャンバスのロックボタンを表示';

  @override
  String get chat_canvasSendToEdit => 'キャンバスへ送る';

  @override
  String get chat_canvasSendToGallery => 'ギャラリーに保存';

  @override
  String get chat_canvasGalleryShowPNG => '元画像を表示（PNG）';

  @override
  String get chat_canvasGalleryShowBIN => 'Bin として表示';

  @override
  String get chat_canvasGalleryRemove => '削除';

  @override
  String get chat_canvasGalleryRemoveConfirm => 'ギャラリーから画像を削除しますか？';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'MCOimg のバージョン: $received、現在のコーデックは $current まで対応しています';
  }

  @override
  String get chat_canvasSaveBinary => 'バイナリファイルに保存';

  @override
  String chat_canvasCannotSend(int count) {
    return '送信できません — ペイロードが $count バイト超過しています。画像を編集して再度お試しください。';
  }

  @override
  String get chat_canvasCompressionLevel => '圧縮レベル';

  @override
  String get chat_canvasCompressionLevelNormal => '標準';

  @override
  String get chat_canvasCompressionLevelHigh => '高';

  @override
  String get chat_canvasCompressionLevelExtreme => '最高';

  @override
  String get chat_showHops => 'ホップを表示';

  @override
  String get settings_modSettings => '改造版の設定';

  @override
  String get settings_modSettingsSubtitle =>
      'オリジナルの meshcore_open にはない項目をまとめたセクションです';

  @override
  String get settings_modSettingsGeneral => '一般';

  @override
  String get settings_modSettingsVisual => '表示';

  @override
  String get settings_modSettingsMessaging => 'メッセージ';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'バージョン';

  @override
  String get settings_mcmp_useSign => 'メッセージの署名';

  @override
  String get settings_mcmp_signed => '署名の検証あり';

  @override
  String get settings_mcmp_noSign => '署名なし';

  @override
  String get settings_mcmp_senderNameCollision => '送信者名が一意ではありません！';

  @override
  String get chat_mcmpSignatureValid => '署名は有効です';

  @override
  String get chat_mcmpSignatureInvalid => '署名が無効です！';

  @override
  String get chat_mcmpSignatureUnverifiable => '署名を検証できません — 送信者が連絡先にありません';

  @override
  String get chat_mcmpSignatureTransport => 'トランスポートの暗号化により確認済み';

  @override
  String get chat_mcmpManualRecheckSign => '署名を再検証';

  @override
  String get chat_mcmpSignatureCheckStatus => '署名の検証';

  @override
  String get chat_mcmpSigningFailed => 'メッセージに署名できませんでした';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3 の返信先';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP タイムスタンプ';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'MCMP タイムスタンプがパケットのタイムスタンプと $time 秒ずれています';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return '署名された MCMP タイムスタンプが受信時刻と大きく異なります（$time 秒）';
  }

  @override
  String get chat_timestampPacket => 'パケットのタイムスタンプ';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: フォーマットバージョンのバッジを表示';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: 符号化アルゴリズムのバッジを表示';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: 画像のサイズを表示（バイト）';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution => 'MCOimg: 解像度を表示';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'LoRa 版の代わりに画像の原本を表示';

  @override
  String get settings_modSettingsMCOimg_replacementsScale => 'チャットで原本を拡大縮小';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'lottie 置き換えのサイズ制限';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Nearest Neighbor で拡大縮小';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp => 'チャットで原本をシャープ化';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      '注意！ GIF のアニメーションが無効になります！';

  @override
  String get settings_modSettingsHideChInd => 'チャンネル番号を非表示';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'チャンネルのプレビューに送信者名を表示';

  @override
  String get settings_modSettingsHideRadioStats => 'ヘッダーの無線統計を非表示';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'SNR インジケーター: アドバートだけでなく、リピーターのすべての応答で反応する';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      '受信メッセージの引用をメンションとして表示';

  @override
  String get settings_modSettingsSimplifiedMentions => 'メッセージ内のメンションを簡略表示';

  @override
  String get settings_modSettingsSharedMsgHistory => '共有メッセージ履歴';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      '異なる端末から受信したメッセージ履歴の統合。最終的な履歴はアプリ内にのみ保存されます';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => '無効';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'チャンネルのみ';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => '連絡先のみ';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'すべてのチャット';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio => '圧縮率を表示';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'ノード名も計算に含める';

  @override
  String get settings_modSettingsVisualHideMapZoomControls => '地図のズームパネルを非表示';

  @override
  String get settings_modSettingsVisualShowMsgRegion => 'メッセージのリージョンを表示';

  @override
  String channels_messageRegion(String region) {
    return 'リージョン: $region';
  }

  @override
  String get channels_messageRegionUnknown => '不明';

  @override
  String get channels_messageRegionNotMatchesWithKnown => '一致なし';

  @override
  String get channels_messageRegionEmpty => '未設定';

  @override
  String get settings_defaultRegionScope => 'ノードの既定リージョン';

  @override
  String get settings_defaultRegionScopeChanged => '既定のリージョンを変更しました';

  @override
  String get settings_defaultRegionScopeChangeFailed => 'リージョンを変更できませんでした';

  @override
  String get settings_defaultRegionScopeEmpty => '未設定';

  @override
  String get settings_defaultRegionScopeWaitForSync => '同期が完了するまでお待ちください';

  @override
  String get common_reset => 'リセット';

  @override
  String get connection_autoconnect => '自動接続';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return '$time 秒間、再送信が確認できません。';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'この秒数の間に再送信が確認できない場合、メッセージを未送信として表示する:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      '注意！ ノードのファームウェアの仕組みにより、約133バイトを超えるチャンネルメッセージは物理的に自分のメッセージのリピートを受信できず、常に失敗として表示されます。このオプションはアプリ設定のペイロード制限と併用してください。';

  @override
  String get settings_selfTelemetryShow => 'センサーを表示';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      '未読メッセージでチャンネルを並べ替え';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'バックグラウンドで TCP 接続を維持';

  @override
  String get settings_modSettingsDPIchange => 'DPI の調整';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'アイコンにも適用';

  @override
  String get settings_modSettingsMonochromeSenderNames => '送信者名を単色で表示';

  @override
  String get chat_MCOimgOpenGallery => 'MCOimg ギャラリーを開く';

  @override
  String get chat_additionalActions => 'アクションメニュー';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => '共通';

  @override
  String get mcogallery_addPack => 'パックを追加';

  @override
  String get mcogallery_removePack => 'パックを削除';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'パック「$name」の削除を確認してください';
  }

  @override
  String get mcogallery_addGroup => 'グループを追加';

  @override
  String get mcogallery_removeGroup => 'グループを削除';

  @override
  String get mcogallery_showLora => 'LoRa 版を表示';

  @override
  String get mcogallery_showPacked => '高品質版を表示';

  @override
  String get chat_sendSelfContact => '自分の連絡先を送信';

  @override
  String get chat_sendContact => '連絡先を共有';

  @override
  String get chat_addContact => '連絡先を追加';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact => '連絡先は既に存在します。置き換えますか？';

  @override
  String get contacts_addContactByPubkey => '鍵から連絡先を追加';

  @override
  String get contacts_addContactByPubkey_contactType => '連絡先の種類';

  @override
  String get chat_contactIsYou => 'これはあなた自身の連絡先です';

  @override
  String chat_contactType(String contacttype) {
    return '連絡先の種類: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'ノード';

  @override
  String get chat_contactTypeRepeater => 'リピーター';

  @override
  String get chat_contactTypeRoom => 'ルームサーバー';

  @override
  String get chat_contactTypeSensor => 'センサー';

  @override
  String get chat_myLocation => '現在地を送信';

  @override
  String get chat_locationFromMap => '地図から座標を送信';

  @override
  String get settings_modSettingsRoomServer => 'ルームサーバーと連絡先';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      '履歴のあるサーバーをチャンネルと同じ画面に表示';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      '履歴のある連絡先をチャンネルと同じ画面に表示';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      '従来のドラッグ＆ドロップの動作を維持する: チャンネルの並べ替えはノード上の並び順も変更し、連絡先やサーバーは並べ替えできません';

  @override
  String get settings_modSettingsMapAndLocation => '地図と位置情報';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      '地図を開くときに常に位置情報を取得する';

  @override
  String get settings_modSettingsExactQuote => '通常のメッセージで正確な引用を使用する';

  @override
  String get settings_modSettingsExactQuoteLimit => '引用を作るためのバイト上限';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      '既定の上限は 30 です。上限のほかに、この機能に対応していないクライアント向けの引用表記として 5 バイトが追加されます';

  @override
  String get settings_appSettingsCustomChemistry => 'カスタム';

  @override
  String get map_clearDiscoveredContactsCache => 'ノードのローカルキャッシュを消去';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      '検出された連絡先のキャッシュを消去してもよろしいですか？ ノード本体の連絡先には影響しません。';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'リピーターの活動';

  @override
  String get app_connectionLostReconnect => 'ノードとの接続が切断されました。再接続しています...';

  @override
  String get app_connectionLostReconnected => 'ノードとの接続が復旧しました';

  @override
  String get app_connectionLostBreaked => 'ノードとの接続が切断されました';

  @override
  String get contacts_batchOperations => '一括操作';

  @override
  String get contacts_batchOperations_notSelected => '処理する連絡先が選択されていません！';

  @override
  String get contacts_batchOperations_removeConfirm =>
      '選択した連絡先をノードのメモリーから削除しますか？';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess => '選択した連絡先を削除しました';

  @override
  String get contacts_batchOperations_removeFail =>
      '連絡先を削除できませんでした — 一覧をもう一度確認してください';

  @override
  String get contacts_batchOperations_commonSuccess => '操作は正常に完了しました';

  @override
  String get contacts_batchOperations_commonFail => '操作を完了できませんでした';

  @override
  String get contacts_batchOperations_selectFiltered => '絞り込み結果を選択';

  @override
  String get chat_searchMessages => 'メッセージ検索';

  @override
  String get chat_searchMessages_placeholder => '3文字以上、大文字小文字を区別しません';

  @override
  String get chat_searchMessages_results => '検索結果';

  @override
  String chat_searchMessages_results_found(int count) {
    return '$count 件のメッセージが見つかりました';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'チャンネル $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'ルーム $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return '$name との会話';
  }

  @override
  String get app_offline => 'オフライン';

  @override
  String get app_offline_unableToMessage => 'オフラインモードではメッセージの送信やその他の操作はできません';

  @override
  String get app_offline_sharedMode => '統合履歴';

  @override
  String get settings_infoHardware => 'ハードウェア';

  @override
  String get appSettings_batteryLipoHv => 'リポバッテリー HV（3.0〜4.35V）';

  @override
  String get chat_sendImage => '画像を送信';

  @override
  String get chat_imagePickFailed => 'その画像を開けませんでした';

  @override
  String get imageMessages_enableTitle => '画像メッセージを有効にする';

  @override
  String get imageMessages_enableSubtitle =>
      'メッシュ経由で画像を送信します。画像モデルの一回限りのダウンロードが必要です。';

  @override
  String get imageMessages_modelSectionTitle => '画像モデル';

  @override
  String get imageMessages_downloadModel => 'ダウンロード';

  @override
  String get imageMessages_cancelDownload => 'キャンセル';

  @override
  String get imageMessages_removeModel => 'モデルを削除';

  @override
  String get imageMessages_modelReady => '準備完了';

  @override
  String get imageMessages_modelNotPublished =>
      'まだ公開されていません — このビルドではダウンロードできません。';

  @override
  String get imageMessages_downloadFailed => '画像モデルがダウンロードできませんでした。';

  @override
  String get imageMessages_autoProcessTitle => '画像を自動的に処理する';

  @override
  String get imageMessages_autoProcessSubtitle =>
      '画像が届き次第、すぐに再構築します。毎回約1秒間、約2GBのメモリを使用します。オフのままにすると、タップして再構築します。';

  @override
  String get imageSend_title => '画像を送信';

  @override
  String get imageSend_cropNote => '512 × 512にリサイズされました。アスペクト比は保持されませんでした。';

  @override
  String imageSend_lossyNote(int bytes) {
    return '約 $bytes バイトに圧縮されます。受信側のモデルが復元するため、細部は異なります。';
  }

  @override
  String get imageSend_viewOriginal => 'オリジナル';

  @override
  String get imageSend_viewReconstruction => '受信者の表示';

  @override
  String get imageSend_reconstructionUnavailable => 'このデバイスでは復元結果をプレビューできません。';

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
      '画像モデルがまだダウンロードされていません。設定でダウンロードすると画像を送信できます。';

  @override
  String get imageSend_originalSize => 'オリジナル';

  @override
  String get imageSend_onAirSize => '送信時';

  @override
  String get imageSend_quality => '品質';

  @override
  String get imageSend_qualityStandard => '標準';

  @override
  String get imageSend_qualityHigh => 'ハイ';

  @override
  String get imageSend_packetsLabel => 'パケット';

  @override
  String get imageSend_airtimeLabel => '送信時間';

  @override
  String get imageSend_sizeLabel => 'ペイロード';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'パケット',
      one: 'パケット',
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
  String get imageSend_radioUnknownTitle => 'ラジオの設定が不明です';

  @override
  String get imageSend_radioUnknownBody => '送信時間を計算できるように、デバイスに接続してください。';

  @override
  String get imageSend_longSendTitle => '長時間の送信';

  @override
  String imageSend_longSendBody(String duration) {
    return '送信によりチャンネルが約 $duration 占有されます。';
  }

  @override
  String get imageSend_floodNote =>
      'フラッドルーティング：範囲内の各リピーターが各パケットを再送信するため、チャネルはこれよりも長く占有されたままになります。';

  @override
  String get imageSend_parityTitle => '回復パケットを追加';

  @override
  String get imageSend_paritySubtitle =>
      '追加のパケットが1つあります。グループメッセージは確認されないため、1つのパケットが失われても受信者が画像を再構築できます。';

  @override
  String get imageSend_send => '送る';

  @override
  String get imageSend_cancel => 'キャンセル';

  @override
  String get imageSend_encodeFailed => 'この画像はエンコードできませんでした。';

  @override
  String get imageSend_codecDownloading => '画像モデルはまだダウンロード中です。';

  @override
  String get imageSend_codecUnavailable => 'このデバイスでは画像送信が利用できません。';

  @override
  String get imageSend_codecDisabled => '設定で画像メッセージはオフになっています。';

  @override
  String get imageSend_deviceUnsupported =>
      'このラジオは画像パケットを送信できません。コンパニオン ファームウェア v1.15.0 以降を実行しているデバイスを接続してください。';

  @override
  String get imageSend_directMessagesUnsupported =>
      '画像はグループデータとして送信されるため、チャンネルにのみ送信でき、ダイレクトメッセージでは送信できません。';

  @override
  String get imageSend_tooLarge => 'その画像は、メッシュ形式が許容するよりも多くのパケットにエンコードされています。';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'パケット',
      one: 'パケット',
    );
    return '$count $_temp0として画像を送信しました。';
  }

  @override
  String imageSend_sendFailed(String error) {
    return '画像を送信できませんでした：$error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return '画像送信 — パケット $sent 件、合計 $total 件';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'ノード $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$total パケット中 $received パケット';
  }

  @override
  String get receivedImage_queued => '復号を待っている';

  @override
  String get receivedImage_tapToDecode => 'デコードするにはタップしてください。';

  @override
  String get receivedImage_decoding => '再構築… 約1秒';

  @override
  String receivedImage_incomplete(int received, int total) {
    return '画像が不完全です — $total パケット中 $received パケットが到着しました';
  }

  @override
  String get receivedImage_corrupt => '画像を再構成することはできませんでした';

  @override
  String get receivedImage_decoderMissing => '画像を受信しました — 画像のデコードはオフです';

  @override
  String get receivedImage_evicted => '画像はもう保存されていません';

  @override
  String get receivedImage_retry => 'もう一度試してください';

  @override
  String get receivedImage_decodeAgain => 'もう一度デコードしてください';

  @override
  String get receivedImage_openSettings => '設定する';

  @override
  String get receivedImage_tapToProcess => '処理するにはタップしてください';

  @override
  String get receivedImage_save => '画像を保存';

  @override
  String receivedImage_shareCaption(int bytes) {
    return '$bytes バイトから AI で復元。細部は送信されたものではなく、生成されたものです。';
  }

  @override
  String get receivedImage_packetInfo => 'パケット情報';

  @override
  String get receivedImage_parityRecovered => '1 つのパケットを回復パケットから再構築しました。';

  @override
  String receivedImage_decodeTime(int ms) {
    return '$ms ミリ秒で再構築';
  }

  @override
  String get receivedImage_saveFailed => '画像を保存できませんでした';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'パケット',
      one: 'パケット',
    );
    return '$bytes バイト・$packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds秒';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes分 $seconds秒';
  }

  @override
  String get map_copyCoordsFromMap => '座標をコピー';

  @override
  String get map_coordsCopied => '座標をコピーしました';

  @override
  String get appSettings_yandexApiKey => 'Yandex Tiles API キー';

  @override
  String get appSettings_yandexApiKeyMissing => '未設定 — OpenStreetMap を表示します';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Yandex デベロッパーダッシュボードで取得した自分のキーを入力してください。Tiles API の無料枠は毎秒 30 リクエストまでです。地図データ © Yandex。';

  @override
  String get appSettings_yandexSigningSecret => 'Yandex 署名シークレット';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      '未設定 — リクエストは署名なしで送信されます';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      '任意。Yandex コンソールでキーに紐付けた署名シークレットを貼り付けてください。署名モードが任意の場合、署名なしのリクエストも通ります。';

  @override
  String get appSettings_yandexTileScale => 'Yandex タイル解像度';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return '現在: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      '値を大きくすると同じタイルをより大きなピクセルサイズで取得します。高精細画面で鮮明になりますが、通信量とキャッシュ容量が増えます。';

  @override
  String get settings_aboutYandexMapsTerms =>
      '地図タイル提供: Yandex Maps。利用規約: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'マーカーの表示元…';

  @override
  String get map_markerStyleTitle => 'マーカーの見た目';

  @override
  String get map_markerStyleColor => '塗りつぶしの色';

  @override
  String get map_markerStyleIcon => 'アイコン';

  @override
  String get map_removeMarkerForEveryone => '全員から削除';

  @override
  String get chat_poiRemoved => '地点を削除しました';

  @override
  String get chat_blockSender => '送信者をブロック';

  @override
  String get chat_unblockSender => 'ブロックを解除';

  @override
  String get chat_senderBlocked => '送信者はブロックされています';

  @override
  String get chat_blockedSenders => 'ブロックした送信者';

  @override
  String get chat_blockedSendersEmpty => 'ブロックした送信者はいません';

  @override
  String get chat_blockedSendersAllChannels => 'すべてのチャンネル';

  @override
  String get chat_blockSenderName => '送信者名';

  @override
  String get chat_hideBlockedSenderMessages => 'メッセージ行を非表示にする';

  @override
  String get chat_showBlockedSenderMessages => 'メッセージ行を表示する';

  @override
  String get imageSend_previewShowAsReceived => '受信側の見え方';

  @override
  String get imageSend_previewShowOriginal => '元の画像を表示';

  @override
  String get imageSend_previewAsReceived => '受信者にはこのように表示されます';

  @override
  String get imageSend_previewDecodeFailed => 'プレビューをデコードできませんでした';

  @override
  String get settings_modSettingsLastHopSignal => 'チャンネルで最終ホップの SNR/RSSI を表示';

  @override
  String get repeater_cliClearNeighbors => '近隣リストをクリア';

  @override
  String get settings_backgroundPermissions => 'バックグラウンド動作の許可を再要求';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      '電池の最適化の除外設定を確認し、再度要求します';

  @override
  String get settings_backgroundPermissionsGranted => '許可はすでに付与されています';

  @override
  String get chat_selectSendAction => '送信アクションを選択';

  @override
  String get chat_sendImageLora => 'MeshCore経由で画像を送信';

  @override
  String get reaction_report => '絵文字リアクション';

  @override
  String get messageHistoryMigrationWarningTitle => 'メッセージ履歴は一部のみ移行されました';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return '移行中に $histories 件の会話と $messages 件の個別メッセージを復元できませんでした。残りの履歴は保持されています。';
  }

  @override
  String get messageHistoryMigrationManage => 'ストレージを管理';

  @override
  String get settings_modSettingsMessageStorage => 'メッセージの保存領域';

  @override
  String get messageHistoryDatabaseTitle => 'データベース管理';

  @override
  String get messageHistoryDatabaseSubtitle => 'メッセージ履歴の統計・復旧・メンテナンス';

  @override
  String get messageHistoryDatabaseOverview => 'データベースの状態';

  @override
  String get messageHistoryDatabasePath => 'データベースのパス';

  @override
  String get messageHistoryDatabaseFileSize => 'ファイルサイズ';

  @override
  String get messageHistoryDatabaseDirectCount => 'ダイレクトメッセージ';

  @override
  String get messageHistoryDatabaseChannelCount => 'チャンネルのメッセージ';

  @override
  String get messageHistoryDatabaseReclaimable => '解放可能';

  @override
  String get messageHistoryDatabaseQuarantine => '移行時の隔離領域';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return '拒否された項目: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => '拒否された項目はありません';

  @override
  String get messageHistoryDatabaseRetry => '復旧を再試行';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      '現在のパーサーで隔離領域を再確認し、復旧できたメッセージを履歴に戻します。';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return '復旧: $restored 件、残り: $remaining 件';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => '診断情報を書き出す';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'メッセージ本文と連絡先の鍵を含まないレポートを作成します。';

  @override
  String get messageHistoryDatabaseRecovery => '復旧用データを書き出す';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      '拒否された項目だけを含むファイルを作成します。個人的なやり取りが含まれる場合があります。';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle => '機密データの書き出し';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      '復旧用ファイルには拒否されたメッセージの元の本文と会話の識別子が含まれます。誰かに渡す前に内容を確認してください。';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      '書き出し後に隔離領域を削除しますか？';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      '復旧用ファイルは保存済みです。書き出した拒否データをデータベースから削除しますか？';

  @override
  String get messageHistoryDatabaseClearQuarantine => '隔離領域を削除';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      '拒否されたデータを復旧できない形で削除します。';

  @override
  String get messageHistoryDatabaseClearWarningTitle => '拒否されたデータを削除しますか？';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      '削除すると、隔離領域のメッセージは復旧も書き出しもできなくなります。';

  @override
  String get messageHistoryDatabaseMaintenance => 'メンテナンス';

  @override
  String get messageHistoryDatabaseIncrementalVacuum => '未使用の領域を解放';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      '未使用の SQLite ページを段階的に OS へ返却します。';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'このデータベースには、まず完全な VACUUM が必要です。';

  @override
  String get messageHistoryDatabaseFullVacuum => 'VACUUM（データベースを完全に再構築）';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'データベースファイルを完全に再構築します。時間がかかり、追加の空き容量が必要になる場合があります。';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'データベースを完全に再構築しますか？';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      '処理が終わるまでアプリを終了しないでください。SQLite は現在のデータベースと同程度の追加容量を必要とする場合があります。';

  @override
  String get messageHistoryDatabaseCopyPath => 'パスをコピー';

  @override
  String get messageHistoryDatabasePathCopied => 'パスをコピーしました';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'ファイルを保存しました: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared => 'ファイルをシステムの共有メニューに渡しました';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return '削除した項目: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => '処理が完了しました';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return '処理に失敗しました: $error';
  }

  @override
  String get settings_supportDevelopment => '開発を支援する';

  @override
  String get donate_intro =>
      'お立ち寄りいただきありがとうございます！\nこの改造版を気に入っていただけましたら、寄付で開発を支援できます。';

  @override
  String get donate_tipLinkLabel => '投げ銭リンク:';

  @override
  String get donate_upstreamAuthor =>
      'オリジナルの meshcore_open の作者 zjs81 への寄付はこちらです:';

  @override
  String get chat_canvasV4ToolText => 'テキスト';

  @override
  String get chat_canvasV4TextAlignLeft => '左揃え';

  @override
  String get chat_canvasV4TextAlignCenter => '中央揃え';

  @override
  String get chat_canvasV4TextAlignRight => '右揃え';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return '領域の幅: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return '文字サイズ: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller => '通常のメッセージの方が小さければそれを送信';

  @override
  String get settings_modSettingsRecoverLongEchoes => '長いパケットの再送を復元する';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'BLE フレーム制限で切られた自分のチャンネルメッセージの RX ログのコピーを認識します';

  @override
  String get chat_canvasV4TextSize => '文字サイズ';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return '不明なサブタイプのパケットを受信しました（$namespace、サブタイプ $subtype バージョン $version）。アプリの更新が必要かもしれません';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'このアプリが読めない形式のパケットを受信しました（$namespace）。アプリの更新が必要かもしれません';
  }

  @override
  String get chat_showWithoutMarkdown => 'Markdownなしで表示';

  @override
  String get chat_showWithMarkdown => 'Markdownありで表示';

  @override
  String get channels_scanQrInstructions => 'カメラをチャンネルの QR コードに向けてください';

  @override
  String get channels_invalidQrCode => 'これはチャンネルの QR コードではありません';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'チャンネル「$name」はすでに追加されています';
  }

  @override
  String get channels_shareQrHint => 'QR コードをスキャンしてチャンネルを追加します。';

  @override
  String get channels_shareSecretKey => 'シークレットキー';

  @override
  String get channels_shareRegionScope => 'チャンネルのリージョン';

  @override
  String get channels_shareKeyCopied => 'シークレットキーをコピーしました';

  @override
  String get channels_shareLinkCopied => 'リンクをコピーしました';

  @override
  String get channels_shareQrTapToCopy => 'QR コードをタップすると、画像としてコピーします。';

  @override
  String get channels_shareQrTapToShare => 'QR コードをタップすると、画像として保存または共有できます。';

  @override
  String get channels_shareQrImageCopied => 'QR コードを画像としてコピーしました';

  @override
  String get channels_shareQrImageFailed => 'QR コードの画像を作成できませんでした';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'チャンネル「$name」はすでに存在します。プロパティを更新しますか？';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      '経路の完了を待たずにダイレクトメッセージを受信する';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      '注意！ ノードの秘密鍵がアプリのメモリーにエクスポートされ、ノードではなくアプリ自身がパケットを復号します。';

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
      'ダイレクトメッセージの高速受信を有効にしますか？\nそのため、ノードの秘密鍵がアプリの RAM に読み出されます。';

  @override
  String get channelPath_incompletePaths => '不完全な経路';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return '不完全な経路 $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => '逆方向の経路をコピー';

  @override
  String get channelPath_invertedPathCopied => '逆方向の経路をコピーしました';

  @override
  String get discoveredContacts_alreadyAdded => 'ノードは連絡先に追加済みです';

  @override
  String get chat_floodRegionNode => 'ノードのリージョン';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'ノードのリージョン: $region';
  }

  @override
  String get chat_floodRegionNone => 'リージョンなし';

  @override
  String get chat_stopSending => '送信を停止';

  @override
  String get urlImage_enable => 'URL画像を有効にする';

  @override
  String get urlImage_possible => 'URL画像の可能性があります。設定で有効にしてください。';

  @override
  String get settings_radioSettingsNotApplied => 'ラジオがこれらの設定を適用しませんでした';

  @override
  String get settings_publicKeyCopied => '公開鍵がコピーされました';

  @override
  String get channels_noFreeSlots => 'すべてのチャンネルスロットが使用中です';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => '無効な周波数 (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9～30 dBm';

  @override
  String get repeater_recvErrors => '受信エラー';

  @override
  String get room_postsStored => '投稿';

  @override
  String get room_postsPushed => 'プッシュされた投稿';

  @override
  String get repeater_cliRegionLoadActive =>
      '地域読み込みモード：1行に1つの地域名を送信し、親の下にスペースでインデントします（フラッドを許可する場合は名前の後にFを追加）。各行に返信はありません。空行を送信して終了し、その後「region save」を送信すると結果が保存されます。';

  @override
  String get repeater_cliRegionLoadHint => '地域行、または空欄で終了';

  @override
  String get repeater_cliRegionLoadEnd => '（地域読み込み終了）';

  @override
  String get repeater_cliHelpRegionDef =>
      '1つのコマンドで地域のチェーンを定義します。各名前は直前の名前の下に追加されます。「name,parent」を指定すると、その名前を追加した後、指定した親の下に続けます。地域リストを返信します。';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      '地域スコープを持たないフラッドパケットを転送する際の最大ホップ数を設定します(0-64)。';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'フラッドアドバートを転送する際の最大ホップ数を設定します(0-64)。';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      '地域スコープのないフラッドパケットの最大ホップ数を表示します。';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert => 'フラッドアドバートの最大ホップ数を表示します。';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'LoRaフロントエンドモジュールのRXゲイン（LNA）の有効/無効を切り替えます。対応していない基板は「Error: unsupported」と返信します。';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'LoRaフロントエンドモジュールのTXゲイン（PA）の有効/無効を切り替えます。対応していない基板は「Error: unsupported」と返信します。';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'LoRaフロントエンドモジュールのRXゲインが有効になっているかどうかを表示します。';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'LoRaフロントエンドモジュールのTXゲインが有効になっているかどうかを表示します。';

  @override
  String get repeater_bridgeNote =>
      'RS232またはESP-NOWのブリッジ機能を備えたファームウェアでのみ利用可能です。';

  @override
  String chat_longMessageRetryNote(int count) {
    return '158バイトを超える場合：最大 $count 回まで送信されます';
  }

  @override
  String get contacts_notInNodeMemory => 'ノードのメモリーに未追加';

  @override
  String get contacts_addToNodeTitle => 'ノードのメモリーに追加しますか？';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return '$contactName はアプリだけが把握しています。ログイン、リクエスト、共有、メッセージには、ノードのメモリーに登録されている必要があります。';
  }

  @override
  String get contacts_addToNodeFailed => 'ノードのメモリーに追加できませんでした';

  @override
  String get contacts_addToNodeFull => 'ノードのメモリーがいっぱいです';

  @override
  String get channels_shareCopyLink => 'リンクをコピー';

  @override
  String get dataFolder_inUseTitle => 'データフォルダーは使用中です';

  @override
  String dataFolder_inUseBody(String path) {
    return '実行中の別のアプリのコピーがこのデータフォルダーを使用しています：\n$path\n\nそのコピーを閉じてから、アプリを再度起動してください。';
  }

  @override
  String get dataFolder_unavailableTitle => 'データフォルダーを使用できません';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'アプリはこのフォルダーにデータを保存しますが、フォルダーを作成することも書き込むこともできません：\n$path\n\n書き込み権限のあるフォルダーにアプリを移動してください。';
  }

  @override
  String get dataFolder_missingPath =>
      '--data-dir パラメーターにフォルダーが指定されていません。--data-dir=<パス> のように指定します。';

  @override
  String get dataFolder_otherFolderHint =>
      'アプリのコピーには起動時に専用のデータフォルダーを指定できます：--data-dir=<パス>。相対パスはアプリのフォルダーを基準にします。';

  @override
  String dataFolder_details(String error) {
    return '詳細：$error';
  }

  @override
  String get dataTransfer_offerTitle => '以前のインストールのデータが見つかりました';

  @override
  String dataTransfer_offerBody(String target) {
    return '以前のアプリはシステムフォルダーにデータを保存していました。このデータフォルダーにコピーできます：\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'コピー元：';

  @override
  String dataTransfer_offerSize(String size) {
    return 'サイズ：$size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'サイズ：計算中…';

  @override
  String get dataTransfer_offerCopiedBefore => 'このデータは既にコピーされています：';

  @override
  String get dataTransfer_offerNote =>
      '元のフォルダーはそのまま残ります。コピーする前に、実行中の他のアプリのコピーを閉じてください。';

  @override
  String get dataTransfer_copy => 'コピー';

  @override
  String get dataTransfer_startEmpty => '空のデータで開始';

  @override
  String get dataTransfer_progressTitle => 'データをコピー中';

  @override
  String dataTransfer_progress(String copied, String total) {
    return '$total 中 $copied をコピー済み';
  }

  @override
  String get dataTransfer_progressNote => 'ウィンドウを閉じるとコピーは中断され、次回の起動時に再度提案されます。';

  @override
  String get dataTransfer_failedTitle => 'データをコピーできませんでした';

  @override
  String get dataTransfer_failedBody =>
      '元のフォルダーは変更されていません。次回の起動時にコピーが再度提案されます。その前に他のアプリのコピーを閉じてください。';

  @override
  String get dataCleanup_title => '古いデータを削除しますか？';

  @override
  String get dataCleanup_body =>
      '以前の起動時に、データはこのデータフォルダーにコピーされました。元のデータはシステムフォルダーに残っており、ここにすべて揃っていれば削除できます：';

  @override
  String get dataCleanup_note =>
      '他の新しいアプリのコピーには、このデータは今後提案されません。共有の一時フォルダーと「ドキュメント」からは、ここにコピーされたファイルのみが削除されます。';

  @override
  String get dataCleanup_keep => '残す';

  @override
  String get dataCleanup_progress => '古いデータを削除中…';

  @override
  String dataCleanup_partial(int count) {
    return '一部の古いフォルダーを空にできませんでした（$count）：実行中の別のアプリのコピーがファイルを保持している可能性があります。次回の起動時に再度確認します。';
  }

  @override
  String get settings_modSettingsExactQuoteLatest => '作成者の最新メッセージにも使用する';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'オフの場合、作成者の最新メッセージへの返信にはメンションのみが含まれます。オンの場合、あなたと他の人の最新メッセージが同期しておらず別のメッセージになっている場合も正しく処理されます。';

  @override
  String get channelPath_deliveryConfirmedPath => 'この経路で配信確認済み';

  @override
  String get channelPath_deliveryPathUnknown =>
      'このメッセージの配信確認はまだ受信されていないか、経路を特定できませんでした。';

  @override
  String get channelPath_deliveredDirectly => 'リピータを経由せず直接配信';

  @override
  String get channelPath_incompletePathsNote =>
      'ダイレクトメッセージのパケットには、完全な経路ではなく残りのホップのみが含まれます。各リピータは順に残りの経路から自身を取り除きます。';

  @override
  String get discoveredContacts_previouslyHeard => '以前に受信したノード';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'バックグラウンドモードには $requirement が必要です。次の権限に進むには、もう一度この項目をタップしてください。';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'バックグラウンドモードはオフです。まだ不足しているもの：$requirement。';
  }

  @override
  String get map_wardriveRequirementNotifications => '通知の権限';

  @override
  String get map_wardriveRequirementLocationServices => 'スマートフォンの位置情報サービスのオン';

  @override
  String get map_wardriveRequirementLocationAlways => '位置情報へのアクセス「常に許可」';

  @override
  String get map_wardriveRequirementBattery => 'アプリのバッテリー最適化のオフ';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'バックグラウンドアクティビティの許可（バッテリー設定で制限なし）';

  @override
  String get settings_modSettingsSenderNameScale => '送信者名のサイズ';

  @override
  String get reviewMode_dialogTitle => 'レビューモードに入りますか？';

  @override
  String get reviewMode_dialogBody =>
      'レビューモードでは、サンプルの連絡先、チャンネル、メッセージを備えたシミュレートされたデバイスに接続します。実際のデバイスは不要です。';

  @override
  String get reviewMode_confirm => '開始';

  @override
  String get reviewMode_cancel => 'キャンセル';

  @override
  String get reviewMode_banner => 'レビューモード — シミュレーションデータ';

  @override
  String get reviewMode_sendTest => 'テストメッセージを送信';

  @override
  String get reviewMode_testSent => 'まもなくテストメッセージが届きます。';

  @override
  String get reviewMode_exit => '終了';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'レビューモードを開始できませんでした: $error';
  }

  @override
  String get channels_waitForSync =>
      'チャンネルは無線機からまだ読み込み中です。同期が完了してからもう一度お試しください。';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return '名前が長すぎます（最大 $maxBytes バイト）。';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field：値を入力してください';
  }

  @override
  String get losMapDetailTooltip => '地図の詳細';

  @override
  String get losUnitsTooltip => '単位';

  @override
  String get losDistance => '距離';

  @override
  String get losClearance => 'クリアランス';

  @override
  String get losBlockedBy => '遮蔽物';

  @override
  String get losObstruction => '障害物';

  @override
  String losDistanceFromA(Object distance) {
    return 'A から $distance';
  }

  @override
  String get losWorstBadge => '最悪';

  @override
  String losBlockedAmount(Object amount) {
    return '遮断量 $amount';
  }

  @override
  String get losFromA => 'A から';

  @override
  String get losFromB => 'B から';

  @override
  String get losElevation => '標高';

  @override
  String get losCenterOnMap => '地図の中心に表示';

  @override
  String get losStatusClear => 'クリア';

  @override
  String get losStatusMarginal => '境界';

  @override
  String get losStatusBlocked => '遮断';

  @override
  String get losStatusCheckingShort => '確認中';

  @override
  String get losStatusNoResult => '結果なし';

  @override
  String get losSelectedPill => '選択中';

  @override
  String get gif_tapToLoad => 'タップして GIF を読み込む';

  @override
  String get gif_loadFailedRetry => 'GIF を読み込めません\nタップして再試行';

  @override
  String get qr_cameraPermissionDenied =>
      'カメラの権限が拒否されました。\n設定でカメラへのアクセスを有効にしてください。';

  @override
  String get qr_cameraUnsupported => 'この端末ではカメラがサポートされていません。';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'カメラを起動できませんでした。\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return '画像モデルをダウンロードできませんでした：$error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => '非表示:マップを離れるまで非表示になります。';

  @override
  String get map_markerRemoveHint => '削除:フィルターメニューから復元するまで非表示のままです。';

  @override
  String get map_markerRemoved => 'マーカーを削除しました';

  @override
  String get map_restoreRemovedMarkers => '削除したマーカーを復元';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count件削除済み';
  }

  @override
  String map_markersRestored(Object count) {
    return '$count件のマーカーを復元しました';
  }

  @override
  String get map_setLocationConfirmTitle => 'この位置を自分の位置に設定しますか?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'ノードは次の位置をアドバートします:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => '位置を設定';

  @override
  String get map_locationSetSuccess => 'ノードの位置を更新しました';

  @override
  String get map_locationSetFailed => 'デバイスが新しい位置を確認しませんでした。もう一度お試しください。';

  @override
  String map_poiClusterTitle(Object count) {
    return 'ここに$count件のマーカー';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '共有マーカー$count件。タップして一覧を表示します。';
  }

  @override
  String map_youWithMarkers(Object count) {
    return '自分と$count件のマーカー';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return '共有マーカー: $label';
  }

  @override
  String map_nodeMarkerSemantics(Object name, Object status, Object type) {
    return '$name、$type、$status';
  }

  @override
  String mapCache_zoomLevel(Object zoom) {
    return 'ズーム $zoom';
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
    return 'ダウンロードをキャンセルしました。$count枚のタイルをキャッシュしました。';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'エリアが大きすぎます';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'このエリアには$count枚のタイルが必要で、上限の$max枚を超えています。より小さいエリアを選ぶか、最大ズームを下げてください。';
  }

  @override
  String get chat_clearChatConfirm => 'この会話のすべてのメッセージをこのデバイスから消去します。元に戻せません。';

  @override
  String get channels_clearChatConfirm =>
      'このチャンネルのすべてのメッセージを、受信した画像も含めてこのデバイスから消去します。元に戻せません。';

  @override
  String get channels_timeNow => '今';

  @override
  String channels_timeMinutes(Object minutes) {
    return '$minutes分';
  }

  @override
  String channels_timeHours(Object hours) {
    return '$hours時間';
  }

  @override
  String channels_timeDays(Object days) {
    return '$days日';
  }

  @override
  String channels_indexChip(Object index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => '不明';

  @override
  String get pathMap_noSelfGpsFix => 'ローカルノードにGPS測位がありません';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'パストレースを送信できませんでした: $error';
  }

  @override
  String get losErrorNoInternet => '標高データにはインターネット接続が必要です';

  @override
  String get losResultStale => '古い結果: アンテナ高が変更されました';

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
  String get telemetry_loading => 'テレメトリを読み込み中…';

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
  String get settings_notConnectedError => '無線機に接続されていません。接続してからもう一度お試しください。';

  @override
  String get settings_requiresConnection => '使用するには無線機に接続してください';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'TX出力が無効です($min~$max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => '連絡先設定を保存しました';

  @override
  String get settings_batteryToggleHint => 'タップでパーセントと電圧を切り替え';

  @override
  String get settings_publicKeyCopyHint => '公開鍵をコピー';

  @override
  String get settings_locationClearHelper => '位置情報を削除するには、両方の欄を空にしてください。';

  @override
  String get settings_locationCleared => '位置情報を削除しました';

  @override
  String get settings_regionFetchDiscovering => '近くのリピータを検索中…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'リピータ $current/$total に問い合わせ中…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      '既知のリピータがまだありません。リピータを連絡先に追加するか、アドバートを待ってからもう一度お試しください。';

  @override
  String get settings_regionFetchNoneResponded =>
      '近くのリピータから応答がありませんでした。リピータに近づいてもう一度お試しください。';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'ルーティング';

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
  String get appSettings_imageMessagesSection => '画像メッセージ';

  @override
  String get appSettings_showApiKey => 'APIキーを表示';

  @override
  String get appSettings_hideApiKey => 'APIキーを非表示';

  @override
  String get translation_defaultModelName => 'モデル';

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
    return '$fileName: $current / $total MB($percent%)';
  }

  @override
  String translation_downloadedModelDetails(Object size, Object source) {
    return '$size MB • $source';
  }

  @override
  String get repeater_radioDisconnected => '無線機が切断されました';

  @override
  String get repeater_radioDisconnectedHint =>
      'コマンドの送信、更新、変更の保存を行うには、無線機に再接続してください。';

  @override
  String get repeater_cliSend => 'コマンドを送信';

  @override
  String get repeater_cliCopyTranscript => '履歴をコピー';

  @override
  String get repeater_cliShareTranscript => '履歴を共有';

  @override
  String get repeater_cliTranscriptCopied => '履歴をコピーしました';

  @override
  String get repeater_cliClearHistoryConfirm => 'コマンド履歴を消去しますか?元に戻せません。';

  @override
  String get repeater_cliSearchCommands => 'コマンドを検索';

  @override
  String get repeater_cliNoMatchingCommands => '一致するコマンドがありません';

  @override
  String get debugLog_clearConfirm => 'すべてのログを消去しますか?元に戻せません。';

  @override
  String get repeater_unsavedChangesTitle => '未保存の変更';

  @override
  String get repeater_unsavedChangesMessage => 'リピータに保存されていない変更があります。';

  @override
  String get repeater_discardChanges => '破棄';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: コマンドを送信しました。リピータはこのコマンドに応答しません。';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $valueは無効です';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'TX出力 $value は範囲外です($min~$max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return '秘密鍵は16進数でちょうど$length文字である必要があります';
  }

  @override
  String get contacts_advertFailed => 'アドバートを送信できませんでした';

  @override
  String get contacts_manageGroups => 'グループを管理';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'キーのプレフィックス $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => '接続先';

  @override
  String get usbChooseSerialPort => 'シリアルポートを選択';

  @override
  String neighbors_durationSeconds(Object seconds) {
    return '$seconds秒';
  }

  @override
  String neighbors_durationMinutes(Object minutes, Object seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String get channels_dataScopeQuestion =>
      'チャンネルのデータをこのノードのみで削除しますか、それともアプリ内のすべてのノードの統合履歴で削除しますか？';

  @override
  String get channels_dataScopeThisNode => 'このノード';

  @override
  String get channels_dataScopeAllNodes => 'すべてのノード';

  @override
  String get chat_historyLinkBanner => '同じ名前で別のキーを持つ連絡先のメッセージ履歴があります。';

  @override
  String get chat_historyLinkAttach => '取り込む';

  @override
  String get chat_historyLinkTitle => '履歴を取り込みますか？';

  @override
  String chat_historyLinkBody(String name, String key) {
    return '「$name」という名前で別のキー（$key）を持つ連絡先の履歴が見つかりました。同名の別人ではなく同じ人物であると確信できる場合にのみ、このチャットに取り込んでください。取り込むと、2 つのキーはアプリ内で 1 つの連絡先になります。';
  }

  @override
  String get chat_historyLinked => '履歴を取り込みました。';

  @override
  String get scanner_getNodeTitle => '新しいノードが必要ですか?';

  @override
  String get scanner_getNodeBody =>
      '財布サイズで MeshCore が動作。デュアルバンドGPS、防水、バッテリー5日間。';

  @override
  String get scanner_getNodeAction => 'こちらで入手';

  @override
  String get scanner_getNodeDisclosure =>
      'アフィリエイトリンク: 購入のたびに MeshCore Open を応援できます。';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'ネットワークマップ';

  @override
  String get networkMap_uploadTitle => 'ラジオが受信した情報を共有';

  @override
  String get networkMap_uploadExplanation =>
      'オンにしてラジオが接続されている間、ラジオが受信したパケットの概要をアプリが MeshCore Open のネットワークマップに送信します。これにより、どんなリピータがあり、どうつながっているかを誰でも見られます。送信するのは、各パケットの種類、経路、ホップ数、信号強度、サイズと、リピータ自身のアドバートに含まれる名前とおおよその位置です。メッセージの本文、誰が誰と話しているか、チャンネル名、連絡先、正確な位置は送信しません。位置は約2km単位に丸められ、アプリのIDは毎日ランダムに新しくなります。';

  @override
  String get networkMap_whatWeCollect => '収集する情報';

  @override
  String get networkMap_promptTitle => 'ネットワークマップの作成にご協力いただけますか?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open は、ラジオが受信した情報を map.meshcoreopen.org の公開ネットワークマップと共有できます。これにより、どんなリピータがあり、どうつながっているかを誰でも見られます。\n\nメッセージの本文、誰が誰と話しているか、チャンネル名、連絡先、正確な位置は送信しません。位置は約2km単位に丸められます。';

  @override
  String get networkMap_promptSettingsHint =>
      'この設定はいつでも「設定」→「アプリ設定」→「ネットワークマップ」で変更できます。';

  @override
  String get networkMap_promptAccept => '共有する';

  @override
  String get networkMap_promptDecline => 'いいえ、結構です';

  @override
  String get networkMap_statusOff => 'オフ。何も送信されません。';

  @override
  String get networkMap_statusWaiting => 'オン。ラジオの接続を待っています。';

  @override
  String get networkMap_statusNothingSent => 'オン。まだ何も送信されていません。';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return '最終送信: $time。今日は$countパケット。';
  }

  @override
  String get networkMap_sourceLocal => 'ローカル';

  @override
  String get networkMap_sourceOnline => 'オンライン';

  @override
  String get networkMap_sourceBoth => '両方';

  @override
  String get networkMap_sourceLocalHint => '無線機が受信したノード';

  @override
  String get networkMap_sourceOnlineHint => 'オンラインのネットワーク地図上のリピーター';

  @override
  String get networkMap_sourceBothHint => '無線機のノードとオンラインのネットワーク地図';

  @override
  String get networkMap_zoomInHint => 'ズームインするとオンラインのネットワークマップが表示されます';

  @override
  String get networkMap_loadFailed => 'オンラインのネットワークマップを読み込めませんでした';

  @override
  String get networkMap_inYourContacts => '連絡先にあります';

  @override
  String get networkMap_status => 'ステータス';

  @override
  String get networkMap_statusActive => '直近1時間にアクティブ';

  @override
  String get networkMap_statusRecent => '直近1日以内に受信';

  @override
  String get networkMap_statusStale => '最近受信されていません';

  @override
  String get networkMap_confirmed => '確認済み';

  @override
  String get networkMap_singleSource => '情報源が1つのみで、未確認';

  @override
  String get networkMap_reports => 'レポート';

  @override
  String get networkMap_locationEstimated => 'おおよその位置(受信したノードから推定)';

  @override
  String get networkMap_locationAdvertised => 'おおよその位置(自身のアドバートより)';

  @override
  String get networkMap_heardByRadio => 'ラジオが受信';

  @override
  String get networkMap_inYourArea => 'お近く';

  @override
  String get networkMap_farAway => '遠すぎます。管理はできません。';

  @override
  String get networkMap_addToContacts => '連絡先に追加';

  @override
  String get networkMap_manage => '管理';

  @override
  String get networkMap_addedToContacts => '連絡先に追加しました';

  @override
  String get networkMap_addFailed => '連絡先に追加できませんでした';

  @override
  String get networkMap_unnamed => '名前のないリピータ';

  @override
  String get channelPath_sendAttemptsLabel => '送信試行回数';

  @override
  String get settings_modSettingsHideChannelMute => 'チャンネルのミュートスイッチを非表示';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return '再送前の待機：$seconds 秒';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回の試行',
    );
    return '$_temp0でメッシュに広がりませんでした。';
  }

  @override
  String get channels_senderNameLabel => '送信者';

  @override
  String get channels_senderNameDefault => 'デフォルト';

  @override
  String get channels_senderNameTitle => '送信者名';

  @override
  String get channels_senderNameBody => 'このチャンネル用に名前を変更できます。';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max バイト';
  }

  @override
  String get channels_senderNameLockedBySign => 'MCMP 署名付きのチャンネルはノードの名前で送信します。';

  @override
  String get channels_senderNameNeedsFirmware => 'バージョンコード 13 以降のファームウェアが必要です。';

  @override
  String get channels_senderNamePrivateRegion =>
      'リージョンの鍵はリピータに保存されているため、名前を変更できません。';

  @override
  String get channels_senderNameResetBySign => 'このチャンネルに設定された送信者名はリセットされます。';

  @override
  String get powerSaving_title => '省電力';

  @override
  String get powerSaving_skipIdleDirectProgressParsing => '送信中のみ進捗を解析';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      '追跡中の送信がない間は、ダイレクト配信の進捗のために無線フレームを解析しません。メッセージの受信と配信確認は維持されます。';

  @override
  String get powerSaving_cacheChannelKeyHashes => 'チャンネルのパラメーターをキャッシュ';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      '受信パケットの処理時に、変更されていないチャンネルキーの計算済みハッシュを再利用します。メッセージの検証と復号は維持されます。';

  @override
  String get powerSaving_pauseHiddenStatusAnimations => '非表示のステータスアニメーションを一時停止';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      '表示領域外、別の画面の下、アプリが非アクティブなときに、送信中のドットと点滅するインジケーターを停止します。表示中のインジケーターはアニメーションを続けます。';

  @override
  String get powerSaving_disableContinuousStatusAnimations => '静的なステータスインジケーター';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      '送信中のドットのアニメーションとステータスインジケーターの穏やかな点滅を、画面上も含めて静的なインジケーターに置き換えます。ステータス、リピート数、送信処理は維持されます。';

  @override
  String get powerSaving_reduceBlePluginLogs => 'Bluetooth の診断ログを減らす';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Android、iOS、macOS での Bluetooth の診断出力を減らします。警告、エラー、アプリのフレームログは維持されます。Windows、Linux、ブラウザーでは効果がありません。';

  @override
  String get powerSaving_deferBleLogDescriptions => 'フレームログの説明を後回しにする';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      '表示やコピーに必要になった時点でテキストの説明を作成します。フレームのデータと記録時刻はすぐに保存されます。ログの内容と個人データの保護は変わりません。';

  @override
  String get powerSaving_uiNotificationInterval => '画面の更新間隔';

  @override
  String get powerSaving_uiNotificationDescription =>
      'イベントが連続する間、通常の更新をまとめます。間隔を長くすると表示の即時性が下がります。パケットと確認応答の処理は遅延せず、接続状態の変化は元の 50 ms の枠を維持します。';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'プロファイル';

  @override
  String get powerSaving_disabled => 'オフ';

  @override
  String get powerSaving_balanced => 'バランス';

  @override
  String get powerSaving_economical => '節約';

  @override
  String get powerSaving_maximum => '最大節約';

  @override
  String get powerSaving_custom => 'カスタム設定';

  @override
  String get powerSaving_hiddenRadioStatsInterval => '非表示画面での無線統計の間隔';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      '無線統計の画面が別の画面に覆われているとき、またはアプリが非アクティブなときに適用されます。表示中の画面は引き続き毎秒更新されます。他の機能がより頻繁な更新を要求することがあります。';

  @override
  String get powerSaving_customDescription =>
      '最小値では元の動作が維持されます。カスタム設定は既定のプロファイルとは別に保存されます。';

  @override
  String get powerSaving_presetDescription =>
      '既定のプロファイルの値は固定です。個別に変更するには「カスタム設定」を選択してください。';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      '非表示の無線インジケーターのポーリングを一時停止';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'インジケーターが非表示のとき、別の画面に覆われているとき、またはアプリが非アクティブなときに、インジケーター用のポーリングを停止します。メッセージの送信や他のポーリング利用者には必要な更新が維持されます。';

  @override
  String get powerSaving_batteryInterval => 'ノードのバッテリー取得間隔';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'アプリを開いているときとバックグラウンドで適用されます。接続監視の無通信しきい値は $minutes 分です。間隔を長くすると、応答しない接続の検出が遅れます。手動更新は引き続き使用できます。';
  }

  @override
  String get powerSaving_gpsInterval => 'ノードの GPS 更新間隔';

  @override
  String get powerSaving_gpsDescription =>
      'アプリを開いているときとバックグラウンドで、ノードの GPS がオンの場合にのみ適用されます。間隔を長くすると、表示されるノードの位置の鮮度が下がります。スマートフォンの GPS と wardrive は別に設定します。';

  @override
  String get powerSaving_pauseIdleImageCleanup => 'アイドル時の画像クリーンアップを一時停止';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      '未完成の画像、または重複を識別するために保持している最近完成した画像がある間だけクリーンアップを実行します。不足パケットの待機時間は変わりません。';

  @override
  String get powerSaving_pauseHiddenGifs => '非表示の GIF を一時停止';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      '表示領域外、別の画面の下、アプリが非アクティブなときに GIF のフレームを停止します。戻ると再生が再開されます（GIF を手動で一時停止した場合を除く）。';

  @override
  String get powerSaving_backgroundReconnectInterval => 'バックグラウンドでの再接続の間隔';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'BLE と TCP のみ、最初の 6 回の待機（1/2/4/8/16/30 秒）の後に適用されます。アプリが非アクティブなときに有効で、アプリに戻ると通常のタイミングに戻ります。待機を長くすると接続の回復が遅れることがあります。接続にかかる時間は待機に加算されます。';

  @override
  String get powerSaving_cpuSleepAlways => '可能な場合は常に CPU のスリープを許可';

  @override
  String get powerSaving_cpuSleepBle => 'BLE 接続時';

  @override
  String get powerSaving_cpuSleepDescription =>
      '処理の合間にデバイスのスリープを許可します。個別の選択はバックグラウンドで適用され、すべての有効なシナリオがスリープを許可している必要があります。「常に」はシナリオに関係なく適用されます。';

  @override
  String get powerSaving_cpuSleepProxy => 'companion プロキシの実行中';

  @override
  String get powerSaving_cpuSleepTcp => 'TCP 接続時';

  @override
  String get powerSaving_cpuSleepTitle => 'CPU スリープ（Android）';

  @override
  String get powerSaving_cpuSleepWardrive => 'wardrive の実行中';

  @override
  String get powerSaving_cpuSleepUnconditional => '常に（例外なし）';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      '処理中も含め、アプリの CPU ウェイクロックを完全に解放します。デバイスのスリープにより処理が遅れたり中断されたりすることがあります。Android や他のコンポーネントのウェイクロックは変わりません。';

  @override
  String get powerSaving_blePriorityTitle => 'ノードへの BLE 接続モード';

  @override
  String get powerSaving_blePriorityDescription =>
      'ノードへの再接続後に適用されます。「元の設定」は変更を要求しません。High は速度を、Low power は省電力を優先します。実際のパラメーターは Android とノードが決定し、省電力モードでは通信が遅くなることがあります。';

  @override
  String get powerSaving_bleOriginal => '元の設定';

  @override
  String get powerSaving_bleBalanced => 'バランス（Balanced）';

  @override
  String get powerSaving_bleHigh => '高速（High）';

  @override
  String get powerSaving_bleLowPower => '省電力（Low power）';

  @override
  String get powerSaving_releaseTcpWifiLock => 'TCP 用に Wi-Fi を保持しない';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Tailscale 経由を含め、ノードへの TCP 接続中も Wi-Fi の通常の省電力を許可します。画面表示中もバックグラウンドでも直ちに適用されます。バックグラウンドサービスと CPU スリープの設定は変わりません。一部のデバイスでは遅延や切断が起こることがあります。';

  @override
  String get powerSaving_reduceDeliveryObservationWrites => '配信統計の書き換えを減らす';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      '保存されている配信統計のうち変更された部分のみを更新します。内容と順序は変わらず、保存がさらに遅れることもありません。';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS：バックグラウンド実行';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      '組み込みの TCP バックグラウンド保持の実験的オプションです。「カスタム設定」から利用でき、元の値では現在の動作が維持されます。フレームと GPU の保護は有効なままです。';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'バックグラウンドで UI フレームのスケジュールを一時停止';

  @override
  String get powerSaving_iosImmortalizerHooks => 'ネイティブフックの処理を軽減';

  @override
  String get powerSaving_iosImmortalizerMode => 'バックグラウンド保持モード';

  @override
  String get powerSaving_iosImmortalizerOriginal => '標準（フックと無音オーディオ）';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio => 'オーディオなし（実験的）';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      '無音オーディオがないと、iOS がアプリとメッセージの配信を一時停止することがあります。オーディオ設定は保存されますが、このモードでは適用されません。';

  @override
  String get powerSaving_iosImmortalizerSampleRate => '無音ファイルのサンプリングレート';

  @override
  String get powerSaving_iosImmortalizerEightKhz => '元の設定：8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate => '実際のオーディオ出力に合わせる';

  @override
  String get powerSaving_iosImmortalizerBuffer => '優先するオーディオ I/O バッファー';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'iOS への要求であり、保証されたハードウェアの長さではありません。「システム」では元の設定が変更されません。受け入れられた値は診断で確認してください。';

  @override
  String get powerSaving_iosImmortalizerSystem => 'システム（元の設定）';

  @override
  String get powerSaving_iosImmortalizerLoop => '無音ループの長さ';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      '元の設定は 1 秒です。PCM ループを長くするとメモリーの使用量が増えます。バッテリーの節約効果はまだ確認されていません。';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'ノードの CLI：$nodeName';
  }

  @override
  String get companionCli_description => '接続中のノードのサービスコンソール';

  @override
  String get companionCli_noNode => 'ノードが選択されていません';

  @override
  String get companionCli_localOnly => 'コマンドは現在接続中のノードでのみ実行されます';

  @override
  String get companionCli_sharedHistory => 'ノードを示した共通の履歴';

  @override
  String get companionCli_empty => 'コンソールの履歴は空です。ver コマンドを試してください。';

  @override
  String get companionCli_command => 'コマンド';

  @override
  String get companionCli_send => 'コマンドを実行';

  @override
  String get companionCli_emptyReply => '空の応答を受信しました';

  @override
  String get companionCli_unavailable =>
      '送信するには、プロトコルバージョン 14 以降（MeshCore 1.18+）の companion ノードの接続が必要です。履歴は引き続き閲覧できます。';

  @override
  String get companionCli_busy => '現在のコマンドの応答をお待ちください。';

  @override
  String get companionCli_invalidCommand =>
      '改行やヌルバイトを含まない、UTF-8 で 2 バイト以上のコマンドを 1 つ入力してください。';

  @override
  String get companionCli_tooLong =>
      'コマンドが上限を超えています：最大 172 バイト（UTF-8）、set radio のパラメーターは最大 131 バイトです。';

  @override
  String get companionCli_tagExhausted =>
      'CLI リクエストの識別子を使い切りました。新しい安全なセッションを開始するには、アプリを再起動してください。';

  @override
  String get companionCli_timeout =>
      '時間内に応答がありませんでした。コマンドは実行された可能性があります。自動で再試行はしません。接続を更新しています。';

  @override
  String get companionCli_protocolError => 'ノードまたはプロキシがリクエストを拒否しました。';

  @override
  String get companionCli_disconnected =>
      '接続またはノードが変わりました。コマンドの実行は自動では再開されません。';

  @override
  String get companionCli_historyError => 'コンソールの履歴を読み込めないか、保存できませんでした。';

  @override
  String get companionCli_sendFailed => 'コマンドの送信を確認できませんでした。自動で再試行はしません。';

  @override
  String get cliHistory_temporary =>
      'このブラウザーでは、CLI の履歴はページを再読み込みするまでしか保持されません。設定には保存されません。';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      '現在のノードについて、このコンソールの履歴を消去しますか？他のノードの履歴は保持されます。実行中のコマンドはキャンセルされません。';

  @override
  String get companionCli_helpNote =>
      'コマンドは接続中の companion ノードで実行されます。コマンドをタップして挿入し、<...> のパラメーターを置き換えてから送信をタップしてください。利用できるかどうかはファームウェアとボードによって異なります。';

  @override
  String get companionCli_helpGetTimezone => '設定されている UTC からの時差を時間単位で表示します。';

  @override
  String get companionCli_helpSetTimezone =>
      'UTC からの時差を −12～+14 時間の範囲で設定します。小数も指定できます。';

  @override
  String get companionCli_helpSetPin =>
      'BLE の PIN を設定します。set pin の後に独自の数字の PIN を入力してください。';

  @override
  String get companionCli_helpGetCad => 'チャンネルアクティビティ検出（CAD）がオンかオフかを表示します。';

  @override
  String get companionCli_helpSetCad => 'チャンネルアクティビティ検出（CAD）をオンまたはオフにします。';

  @override
  String get companionCli_helpGetRxGain => '無線チップの受信ゲイン強化が有効かどうかを表示します。';

  @override
  String get companionCli_helpSetRxGain =>
      '受信ゲイン強化をオンまたはオフにします。無線ドライバーの対応が必要です。';

  @override
  String get companionCli_helpGetPathHashMode =>
      'フラッドパケットのパスハッシュ長モードを表示します。0 = 1 ホップあたり 1 バイト、1 = 2 バイト、2 = 3 バイト。';

  @override
  String get companionCli_helpSetTx =>
      'LoRa の送信電力を dBm で設定し、無線ドライバーを通じて直ちに適用します。';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'これらのコマンドは Wi-Fi インターフェース付きでビルドされたファームウェアでのみ使用できます。設定の変更には再起動が必要です。';

  @override
  String get companionCli_helpGetWifiSsid =>
      '設定されている Wi-Fi ネットワーク名（SSID）を表示します。';

  @override
  String get companionCli_helpGetWifiPassword =>
      '保存されている Wi-Fi パスワードを平文で表示します。';

  @override
  String get companionCli_helpGetWifiEnabled =>
      '設定で Wi-Fi が有効かどうかを表示します：0 または 1。';

  @override
  String get companionCli_helpGetWifiStatus =>
      'ノードが現在 Wi-Fi に接続しているかどうかを表示します。';

  @override
  String get companionCli_helpGetWifiIp =>
      'Wi-Fi 上のノードの IP アドレス、または未接続であることを表示します。';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Wi-Fi ネットワーク名を設定します。適用には再起動が必要です。';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Wi-Fi パスワードを設定します。適用には再起動が必要です。';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Wi-Fi を有効（1）または無効（0）にします。適用には再起動が必要です。';

  @override
  String get companionCli_helpClearWifi =>
      '保存されている Wi-Fi ネットワーク名とパスワードを消去します。適用には再起動が必要です。';

  @override
  String get companionCli_helpHardwareTitle => 'ボード固有のコマンド';

  @override
  String get companionCli_helpHardwareNote =>
      'FEM ゲインのコマンドはボードとフロントエンドモジュールによって異なります。ファンのコマンドは T-Beam 1W で使用できます。';

  @override
  String get companionCli_helpGetFan =>
      'T-Beam 1W のファンモード、温度、ファンの状態、クールダウン時間を表示します。';

  @override
  String get companionCli_helpSetFan => 'T-Beam 1W のファンモードを設定します：オン、オフ、自動。';

  @override
  String get companionCli_helpSetFanLow =>
      'ファンの下限温度しきい値を ℃ で設定します：0～100、fan.hi 未満。';

  @override
  String get companionCli_helpSetFanHigh =>
      'ファンの上限温度しきい値を ℃ で設定します：fan.lo より上、最大 120。';

  @override
  String get updates_automaticCheck => 'GitHubで更新を確認';

  @override
  String get updates_check => '更新を確認';

  @override
  String get updates_checking => '更新を確認中…';

  @override
  String get updates_available => '更新があります！リリースページを開く…';

  @override
  String get updates_found => '新しいバージョンが見つかりました！タップしてリリースページを開きます。';

  @override
  String get updates_notFound => '更新は見つかりませんでした';

  @override
  String get updates_failed => '更新を確認できませんでした';

  @override
  String get updates_commitUnknown => '未指定';

  @override
  String get updates_errorMissingCommit => 'このビルドにはアプリのコミットの完全なSHAが含まれていません。';

  @override
  String get updates_errorUnknownCommit =>
      'インストール済みビルドのコミットがGitHubリポジトリに存在しません。';

  @override
  String get updates_errorDiverged =>
      'インストール済みビルドとリリースの履歴が分岐しているため、どちらが新しいか判断できません。';

  @override
  String get updates_errorNetwork => 'GitHubに接続できません。インターネット接続を確認してください。';

  @override
  String get updates_errorTimeout => 'GitHubが時間内に応答しませんでした。';

  @override
  String get updates_errorRateLimit =>
      'GitHubがリクエストを一時的に制限しています。後でもう一度お試しください。';

  @override
  String updates_errorHttp(int code) {
    return 'GitHubがHTTPエラー$codeを返しました。';
  }

  @override
  String get updates_errorResponse => 'GitHubから無効なリリース情報またはコミット情報が返されました。';

  @override
  String get updates_errorStorage => '更新確認の状態を保存できませんでした。';

  @override
  String get updates_errorBrowser => 'ブラウザーでリリースページを開けませんでした。';

  @override
  String get notification_lowBatteryTitle => 'バッテリー残量低下';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceName のバッテリー残量: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      '無線設定は適用されましたが、ノードが新しい経路ハッシュのサイズを確認しませんでした';

  @override
  String get channels_notificationSettings => '通知設定';

  @override
  String get channels_notifyAll => 'すべてのメッセージ';

  @override
  String get channels_notifyMentionsOnly => 'メンションのみ';

  @override
  String get channels_notifyNone => 'ミュート';

  @override
  String channels_notificationModeTooltip(String mode) {
    return '通知: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'このプレフィックスは複数の連絡先に一致します。名前は推測のため、この項目では連絡先の操作を利用できません。';

  @override
  String get map_pathTraceAddMoreHint =>
      'ノードをタップしてホップを追加し、トレースの戻り方を選んでから「経路トレースを実行」をタップします。';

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
  String get map_pathTraceModeRoundTrip => '往復';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'トレースはこれらのホップを経由して送信され、同じ経路で戻ってきます。';

  @override
  String get map_pathTraceModeAsEntered => '入力どおり';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'トレースはこれらのホップをそのとおりにたどります。自分へ戻るホップは自分で追加してください。';

  @override
  String get map_pathTraceViewLast => '前回の結果を表示';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed => 'ラジオが削除を確認しませんでした。連絡先は削除されていません。';

  @override
  String get contacts_removeAutoAddNote =>
      'このタイプの連絡先はラジオが自動追加するため、次回アドバートを送信すると再び追加されます。削除したままにするには、連絡先設定で自動追加をオフにしてください。';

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
  String get channels_scanQrCodeDesc => 'QRコードからチャンネルまたはコミュニティに参加します。';

  @override
  String get channels_joinChannelTitle => 'チャンネルに参加';

  @override
  String channels_joinChannelConfirm(String name) {
    return '「$name」をラジオに追加しますか？';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '「$name」はすでにラジオにあります';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => '位置情報を更新';

  @override
  String get map_locationUpdated => '位置情報を更新しました';

  @override
  String map_locationNotShared(String name) {
    return '$name は位置情報なしで応答しました';
  }

  @override
  String map_locationRequestFailed(String name) {
    return '$name から応答がありません';
  }

  @override
  String get repeater_floodMaxAdvert => 'アドバートのフラッド最大ホップ数';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'フラッドされるアドバートが通過できる最大ホップ数（0-64、デフォルト 8）';

  @override
  String get repeater_floodMaxUnscoped => 'スコープなしのフラッド最大ホップ数';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'リージョンスコープのないフラッドの最大ホップ数（0-64、デフォルト 64）。3 などの低い値にすると、スコープなしのトラフィックをローカルに留められます。';

  @override
  String get repeater_floodMaxUnscopedUnset => 'フラッド最大と同じ';

  @override
  String get repeater_rxDelay => '受信遅延';

  @override
  String get repeater_rxDelayHelper =>
      '弱い信号で受信したフラッドパケットを転送前に保留し、強い信号の経路を優先させて重複送信を減らします（0-20、0 で無効）。';

  @override
  String get repeater_cad => 'チャンネルアクティビティ検出';

  @override
  String get repeater_cadHelper =>
      '送信前に通信の有無を確認し、チャンネルがビジー状態の間は待機します。干渉閾値と併せて機能します。';

  @override
  String get repeater_adcMultiplier => 'バッテリー電圧の補正';

  @override
  String get repeater_adcMultiplierHelper =>
      'バッテリー電圧の読み取り値に掛ける係数（0-10）。0 の場合はボードのデフォルト値を使用します。';

  @override
  String get repeater_boardSupportNote =>
      'すべてのボードが対応しているわけではありません。非対応のボードは変更を拒否します。';

  @override
  String get repeater_extraSf => '追加の伝播係数';

  @override
  String get repeater_extraSfHelper =>
      '同時に受信待ちする追加の伝播係数を最大 3 つまで、カンマ区切りで指定します（例: 9,10）。空欄にすると無効になります。';

  @override
  String get repeater_lr2021Only =>
      'LR2021 無線を搭載したリピータ専用です。他のリピータにはこの設定がなく、変更は拒否されます。';

  @override
  String get chatBackground_choosePicture => '画像を選ぶ';

  @override
  String get chatBackground_fade => '薄さ';

  @override
  String get chatBackground_none => 'なし';

  @override
  String get chatBackground_picture => '画像';

  @override
  String get chatBackground_pictureFailed => 'その画像は使えませんでした';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'テーマ「$name」が、すべてのチャットの背景を指定しています。この背景を使うには、テーマ側でその設定をオフにしてください。';
  }

  @override
  String get chatBackground_thisChatOnly => 'このチャットだけ';

  @override
  String get chatBackground_title => 'チャットの背景';

  @override
  String get themes_accent => 'アクセント';

  @override
  String get themes_accentHelp => 'ボタン、強調表示、自分のチャットの吹き出しに使います';

  @override
  String get themes_background => '背景';

  @override
  String get themes_backgroundHelp => '背景が暗いと、ダークテーマになります';

  @override
  String get themes_builtIn => '標準のテーマ';

  @override
  String get themes_chatBackground => 'チャットの背景';

  @override
  String get themes_chatBackgroundEverywhere => 'すべてのチャットで使う';

  @override
  String get themes_chatBackgroundEverywhereHelp => 'チャットごとに設定した背景も置き換えます';

  @override
  String get themes_chatBackgroundHelp => '個別の背景がないチャットに表示されます';

  @override
  String get themes_codeCopied => 'テーマコードをコピーしました';

  @override
  String get themes_copyCode => 'テーマコードをコピー';

  @override
  String themes_copyName(String name) {
    return '$nameのコピー';
  }

  @override
  String get themes_create => 'テーマを作成';

  @override
  String get themes_customize => 'コピーして編集';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle => '標準の色。ライト/ダークの設定に合わせます';

  @override
  String themes_deleteConfirm(String name) {
    return 'テーマ「$name」を削除しますか?';
  }

  @override
  String get themes_editTitle => 'テーマを編集';

  @override
  String get themes_exportAll => 'マイテーマを書き出す';

  @override
  String get themes_exportFailed => 'テーマを書き出せませんでした';

  @override
  String get themes_exportFile => 'ファイルに書き出す';

  @override
  String get themes_hexColor => '16進数カラー';

  @override
  String get themes_iconChanged => '変更済み';

  @override
  String get themes_iconPictureFailed => 'その画像は使えませんでした';

  @override
  String get themes_iconRepeater => 'リピータ';

  @override
  String get themes_iconReset => '標準のアイコンに戻す';

  @override
  String get themes_iconRoom => 'ルームサーバー';

  @override
  String get themes_iconSend => '送信ボタン';

  @override
  String get themes_iconSensor => 'センサー';

  @override
  String get themes_iconUsePicture => '画像を使う';

  @override
  String get themes_icons => 'アイコン';

  @override
  String get themes_iconsHelp => 'アイコンをタップすると、ほかのアイコンや自分の画像に変更できます';

  @override
  String get themes_import => 'テーマを読み込む';

  @override
  String get themes_importFile => 'ファイルから読み込む';

  @override
  String get themes_importFileNone => 'そのファイルにテーマが見つかりません';

  @override
  String themes_importFileResult(int count) {
    return '$count件のテーマを読み込みました';
  }

  @override
  String get themes_importHint => 'テーマコードを貼り付けてください';

  @override
  String get themes_importInvalid => 'テーマコードが正しくありません';

  @override
  String themes_imported(String name) {
    return 'テーマ「$name」を追加しました';
  }

  @override
  String get themes_lowContrast => 'この背景ではアクセントが見えにくいです';

  @override
  String get themes_mapMarkers => '地図のマーカー';

  @override
  String get themes_mapMarkersHelp => '地図上のノードと自分のマーカーを変更します';

  @override
  String get themes_myThemes => 'マイテーマ';

  @override
  String get themes_myThemesEmpty => '背景とアクセントカラーを選んで、自分だけのテーマを作りましょう。';

  @override
  String get themes_name => '名前';

  @override
  String get themes_nameRequired => 'テーマの名前を入力してください';

  @override
  String get themes_newTitle => '新しいテーマ';

  @override
  String get themes_pasteCode => 'テーマコードを貼り付け';

  @override
  String get themes_preview => 'プレビュー';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => '今夜、メッシュにいる人はいますか?';

  @override
  String get themes_previewOutgoing => 'はっきり聞こえます!';

  @override
  String get themes_previewSwitch => '通知';

  @override
  String get themes_saveAndUse => '保存して使う';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'テーマ';

  @override
  String get appSettings_holidayAnimations => '祝日メッセージのアニメーション';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      '祝日のあいさつが届くと、コウモリ、七面鳥、サンタ、花火が表示されます';

  @override
  String get themes_holidays => '祝日';

  @override
  String get themes_holidayAutoSwitch => '自動で切り替える';

  @override
  String get themes_holidayAutoSwitchSubtitle => '各祝日の17日前から当日まで、その祝日のテーマを使います';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return '$holidayのテーマを自動で使っています。祝日が終わると、元のテーマに戻ります。';
  }

  @override
  String get themes_holidayAutoAppliedTag => '自動で使用中';

  @override
  String get holidayGreeting_halloween =>
      'ハッピーハロウィン|ハッピーハロウィーン|ハッピーハロウィン|ハピハロ|トリックオアトリート|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'ハッピーサンクスギビング|ハッピー・サンクスギビング|感謝祭おめでとう|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'メリークリスマス|メリー・クリスマス|メリクリ|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'あけましておめでとう|明けましておめでとう|あけおめ|アケオメ|ハッピーニューイヤー|ハッピー・ニューイヤー|謹賀新年|Happy New Year';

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
  String get appSettings_languagePtPt => 'ポルトガル語（ポルトガル）';

  @override
  String get receivedImage_syntheticBadge => 'AI再構築';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'オフライン · $name';
  }

  @override
  String get appBar_offline => 'オフライン';

  @override
  String get appBar_reconnecting => '再接続中…';

  @override
  String get connectSheet_title => '無線機に接続';

  @override
  String connectSheet_reconnect(String name) {
    return '$name に再接続';
  }

  @override
  String get connectSheet_chooseRadio => '無線機を選択';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth、USB、またはTCP';

  @override
  String get connectSheet_stopReconnecting => '再接続を停止';

  @override
  String connectSheet_reconnectFailed(String name) {
    return '$name に接続できませんでした。電源が入っていて近くにあることを確認してください。';
  }

  @override
  String get chat_composerOffline => 'メッセージを送信するには無線機に接続してください';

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
  String get chess_menuGames => 'チェスの対局';

  @override
  String chess_menuGamesCount(int count) {
    return 'チェスの対局 ($count)';
  }

  @override
  String get chess_sheetTitle => 'チェス';

  @override
  String get chess_sectionNewGame => '新しい対局';

  @override
  String get chess_sectionYourGames => 'あなたの対局';

  @override
  String get chess_sectionInvites => '募集中の対局';

  @override
  String get chess_sectionLive => '進行中の対局';

  @override
  String get chess_sectionFinished => '終了した対局';

  @override
  String get chess_newChallenge => '誰かに挑戦する';

  @override
  String get chess_newChallengeSubtitle => 'このチャンネルで最近発言した人から選ぶ';

  @override
  String get chess_newOpenInvite => '対戦相手を募集する';

  @override
  String get chess_newOpenInviteSubtitle => 'このチャンネルの誰でも参加できます';

  @override
  String get chess_emptyTitle => '対局はまだありません';

  @override
  String get chess_emptySubtitle => '誰かに挑戦するか、対戦相手を募集しましょう。チャンネルの誰でも観戦できます。';

  @override
  String chess_vs(String white, String black) {
    return '$white 対 $black';
  }

  @override
  String get chess_unknownPlayer => '不明';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter が $target に挑戦しました';
  }

  @override
  String get chess_rowYourOpenInvite => 'あなたの募集';

  @override
  String chess_rowYourChallenge(String name) {
    return '$name に挑戦しました';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return '$name との対局';
  }

  @override
  String get chess_rowStarting => '対局の開始を待っています';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return '$number 手目 · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name が対戦相手を探しています';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name から挑戦されました';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return '1手の持ち時間: $deadline';
  }

  @override
  String get chess_accept => '承諾';

  @override
  String get chess_decline => '辞退';

  @override
  String get chess_remove => '削除';

  @override
  String get chess_cancelInvite => '募集を取り消す';

  @override
  String get chess_cancelInviteTitle => 'この募集を取り消しますか？';

  @override
  String get chess_sendFailed => '送信できませんでした。ラジオの接続を確認してください。';

  @override
  String chess_challengeSent(String name) {
    return '$name に挑戦を送信しました';
  }

  @override
  String get chess_inviteSent => '対戦相手の募集を投稿しました';

  @override
  String get chess_pickOpponent => '挑戦する相手';

  @override
  String get chess_noRecentSenders => 'このチャンネルで最近発言した人はいません。';

  @override
  String get chess_deadlineLabel => '1手の持ち時間';

  @override
  String get chess_deadlineNone => '無制限';

  @override
  String get chess_deadline15m => '15分';

  @override
  String get chess_deadline1h => '1時間';

  @override
  String get chess_deadline6h => '6時間';

  @override
  String get chess_deadline1d => '1日';

  @override
  String get chess_deadline3d => '3日';

  @override
  String get chess_colourLabel => 'あなたの色';

  @override
  String get chess_colourRandom => 'ランダム';

  @override
  String get chess_colourWhite => '白';

  @override
  String get chess_colourBlack => '黒';

  @override
  String get chess_sendChallenge => '挑戦を送る';

  @override
  String get chess_postInvite => '募集を投稿';

  @override
  String get chess_gameGone => 'この対局はもう利用できません。';

  @override
  String chess_playerYou(String name) {
    return '$name (あなた)';
  }

  @override
  String get chess_toMoveChip => '手番';

  @override
  String get chess_statusYourMove => 'あなたの手番です';

  @override
  String chess_statusWaiting(String name) {
    return '$name を待っています';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name の手番';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'この手の残り時間 $time';
  }

  @override
  String get chess_statusOverdue => 'この手の持ち時間が切れました';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name が引き分けを提案しています';
  }

  @override
  String get chess_statusUnknownPosition => '盤面は次の手で表示されます。';

  @override
  String get chess_statusUnverified => '対局者がまだ確認されていません。更新を依頼して確認してください。';

  @override
  String get chess_statusPlayersUnchecked =>
      '対局者の確認ができていません: この端末は募集を受信していません。';

  @override
  String get chess_statusMoveUnconfirmed =>
      'あなたの手が送信されていない可能性があります。「更新を依頼」をタップして再送してください。';

  @override
  String get chess_actionResign => '投了';

  @override
  String get chess_actionOfferDraw => '引き分けを提案';

  @override
  String get chess_actionAcceptDraw => '引き分けを承諾';

  @override
  String get chess_actionClaimTimeout => '時間切れによる勝ちを申請';

  @override
  String get chess_actionNudge => '更新を依頼';

  @override
  String get chess_actionNudgeTooltip => '対局者に最新の手の再送を依頼します';

  @override
  String get chess_resignConfirmTitle => 'この対局を投了しますか？';

  @override
  String get chess_resignConfirmBody => '相手の勝ちになります。';

  @override
  String get chess_movesTitle => '棋譜';

  @override
  String get chess_noMovesYet => 'まだ手がありません';

  @override
  String get chess_movesMissed => '(未受信)';

  @override
  String get chess_promoteTitle => 'プロモーション';

  @override
  String get chess_pieceQueen => 'クイーン';

  @override
  String get chess_pieceRook => 'ルーク';

  @override
  String get chess_pieceBishop => 'ビショップ';

  @override
  String get chess_pieceKnight => 'ナイト';

  @override
  String get chess_pieceKing => 'キング';

  @override
  String get chess_piecePawn => 'ポーン';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: 白の$piece';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: 黒の$piece';
  }

  @override
  String get chess_resultDraw => '引き分け';

  @override
  String chess_resultWon(String name) {
    return '$name の勝ち';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'チェックメイト';

  @override
  String get chess_endResignation => '投了';

  @override
  String get chess_endTimeout => '時間切れ';

  @override
  String get chess_endDrawAgreed => '合意による引き分け';

  @override
  String get chess_endStalemate => 'ステイルメイト';

  @override
  String get chess_endInsufficient => 'チェックメイトに必要な駒が不足';

  @override
  String get chess_endFiftyMoves => '50手ルール';

  @override
  String get chess_endRepetition => '同一局面の繰り返し';

  @override
  String get chess_endCancelled => '募集は取り消されました';

  @override
  String get chess_endDeclined => '挑戦は辞退されました';

  @override
  String get chess_endExpired => '募集の期限が切れました';

  @override
  String get chess_endTaken => '他の人が先に承諾しました';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes 分';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours 時間 $minutes 分';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days 日 $hours 時間';
  }

  @override
  String get chess_notificationSender => 'チェス';

  @override
  String chess_notifyChallenge(String name) {
    return '$name から対局を挑まれました';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name が対局を承諾しました';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name が対局を承諾しました。あなたが白で、先手です。';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name が挑戦を辞退しました';
  }

  @override
  String get chess_notifyTaken => '他の人が先にその対局を承諾しました';

  @override
  String get chess_notifyGameStartedYourMove => '対局が始まりました。あなたが白で、先手です。';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name が $move を指しました。あなたの手番です。';
  }

  @override
  String chess_notifyGameOver(String name) {
    return '$name との対局が終了しました';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name が投了しました。あなたの勝ちです。';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name が引き分けを提案しています';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name が引き分けを承諾しました';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name が時間切れによる勝ちを申請しました';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$nameが$opponentとチェスを始めました';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$nameが$moveを指しました';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$nameが投了しました';
  }

  @override
  String get chess_noticeWatch => '観戦';

  @override
  String get appSettings_gameNotices => 'チャンネルの対局表示';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'チャンネルのチャットにチェスの対局を表示します。チャンネルのメニューから個別に隠せます。隠しても対局は続きます。';

  @override
  String get channels_gameNotices => '対局の表示';

  @override
  String get channels_gameNoticesShown => 'このチャンネルでは表示';

  @override
  String get channels_gameNoticesHidden => 'このチャンネルでは非表示';

  @override
  String get channels_gameNoticesDefault => 'アプリの初期設定に従う';

  @override
  String get chess_moveConfirmTitle => 'この手を指しますか？';

  @override
  String chess_moveConfirmBody(String move) {
    return '$move を指してよろしいですか？';
  }

  @override
  String get chess_moveConfirmPlay => '指す';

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
