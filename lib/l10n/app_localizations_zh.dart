// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => '联系人';

  @override
  String get nav_channels => '频道';

  @override
  String get nav_map => '地图';

  @override
  String get common_cancel => '取消';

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
  String get backupRestore_title => '备份与恢复';

  @override
  String get backupRestore_subtitle => '保存或恢复应用数据和无线电设置';

  @override
  String get backupRestore_import => '导入';

  @override
  String get backupRestore_selectImportFile => '导入文件';

  @override
  String get backupRestore_password => '密码（可选）';

  @override
  String get backupRestore_items => '备份和恢复项目';

  @override
  String get backupRestore_locationSettings => '位置设置';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => '私钥（敏感）';

  @override
  String get backupRestore_ipfsKey => 'IPFS API 密钥（敏感）';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API 密钥（敏感）';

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
  String get common_ok => '确定';

  @override
  String get common_connect => '连接';

  @override
  String get common_unknownDevice => '未知设备';

  @override
  String get common_save => '保存';

  @override
  String get common_delete => '删除';

  @override
  String get common_deleteAll => '删除全部';

  @override
  String get common_close => '关闭';

  @override
  String get common_done => '完成';

  @override
  String get common_edit => '编辑';

  @override
  String get common_add => '添加';

  @override
  String get common_settings => '设置';

  @override
  String get common_disconnect => '断开';

  @override
  String get common_connected => '已连接';

  @override
  String get common_disconnected => '已断开';

  @override
  String get common_create => '创建';

  @override
  String get common_continue => '继续';

  @override
  String get common_share => '分享';

  @override
  String get common_copy => '复制';

  @override
  String get common_retry => '重试';

  @override
  String get common_hide => '隐藏';

  @override
  String get common_remove => '移除';

  @override
  String get common_enable => '启用';

  @override
  String get common_disable => '禁用';

  @override
  String get common_undo => '撤销';

  @override
  String get messageStatus_sent => '已发送';

  @override
  String get messageStatus_delivered => '已送达';

  @override
  String get messageStatus_pending => '发送中';

  @override
  String get messageStatus_failed => '发送失败';

  @override
  String get messageStatus_repeated => '已听到转发';

  @override
  String get messageStatus_failedChannel => '此无线电无法发送这条消息。';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return '还没有从足够多的中继器听到。已重发 $resends 次，共 $maxResends 次。';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return '已发送，但只有 $hops 个中继器（共 $required 个）回传。它可能已经到达你的无线电收不到的范围之外。';
  }

  @override
  String get messageStatus_sentChannel => '已发送。频道不确认送达，因此这只表示你的无线电已发出。';

  @override
  String get messageStatus_sentDirect => '已发送。正在等待联系人确认。';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
      one: '1 次',
    );
    return '重复听到 $_temp0。附近的中继器转发了它。';
  }

  @override
  String get common_reboot => '重启';

  @override
  String get common_loading => '正在加载...';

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
  String get common_autoRefresh => '自动刷新';

  @override
  String get common_interval => '间隔';

  @override
  String get common_default => '默认';

  @override
  String get common_clear => '清除';

  @override
  String get common_send => '发送';

  @override
  String get common_apply => '应用';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => '蓝牙';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => '通过 TCP 连接';

  @override
  String get tcpHostLabel => 'IP 地址';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => '端口';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => '输入目标地址，然后连接';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return '连接到 $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => '需要提供 IP 地址。';

  @override
  String get tcpErrorPortInvalid => '端口号必须在 1 到 65535 之间。';

  @override
  String get tcpErrorUnsupported => '此平台不支持 TCP 传输。';

  @override
  String get tcpErrorTimedOut => 'TCP 连接超时。';

  @override
  String tcpConnectionFailed(String error) {
    return 'TCP 连接失败：$error';
  }

  @override
  String get tcpBookmarksLabel => '最近连接';

  @override
  String get tcpBookmarksSetName => '设置书签名称';

  @override
  String get tcpBookmarksFavouritesSubtitle => '标记为收藏后，不会从连接历史中移除';

  @override
  String get usbScreenTitle => '通过USB连接';

  @override
  String get usbScreenSubtitle => '选择已检测到的串行设备，并直接连接到您的 MeshCore 节点。';

  @override
  String get usbScreenStatus => '选择一个 USB 设备';

  @override
  String get usbScreenNote => 'USB 串行接口在支持的 Android 设备和桌面平台上处于活动状态。';

  @override
  String get usbScreenEmptyState => '未找到任何 USB 设备。请插入一个，然后刷新。';

  @override
  String get usbErrorPermissionDenied => '拒绝了USB权限。';

  @override
  String get usbErrorDeviceMissing => '所选的USB设备已不再可用。';

  @override
  String get usbErrorInvalidPort => '选择一个有效的USB设备。';

  @override
  String get usbErrorBusy => '还有一个 USB 连接请求正在进行中。';

  @override
  String get usbErrorNotConnected => '没有连接任何USB设备。';

  @override
  String get usbErrorOpenFailed => '未能打开所选的USB设备。';

  @override
  String get usbErrorConnectFailed => '未能连接到所选的USB设备。';

  @override
  String get usbErrorUnsupported => '此平台不支持USB串行通信。';

  @override
  String get usbErrorAlreadyActive => 'USB 连接已建立。';

  @override
  String get usbErrorNoDeviceSelected => '未选择任何 USB 设备。';

  @override
  String get usbErrorPortClosed => 'USB 连接未建立。';

  @override
  String get usbErrorConnectTimedOut => '连接超时。请确保设备已安装 USB 伴侣固件。';

  @override
  String get usbFallbackDeviceName => 'Web Serial 设备';

  @override
  String get usbStatus_notConnected => '选择一个 USB 设备';

  @override
  String get usbStatus_connecting => '连接USB设备...';

  @override
  String get usbStatus_searching => '正在搜索 USB 设备...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB 连接失败：$error';
  }

  @override
  String get scanner_scanning => '正在搜索设备...';

  @override
  String get scanner_connecting => '正在连接...';

  @override
  String get scanner_disconnecting => '断开连接...';

  @override
  String get scanner_notConnected => '未连接';

  @override
  String scanner_connectedTo(String deviceName) {
    return '已连接到 $deviceName';
  }

  @override
  String get scanner_searchingDevices => '正在搜索 MeshCore 设备...';

  @override
  String get scanner_tapToScan => '点击“扫描”按钮以查找 MeshCore 设备。';

  @override
  String scanner_connectionFailed(String error) {
    return '连接失败：$error';
  }

  @override
  String get scanner_stop => '停止';

  @override
  String get scanner_scan => '扫描';

  @override
  String get scanner_bluetoothOff => '蓝牙已关闭';

  @override
  String get scanner_bluetoothOffMessage => '请开启蓝牙以搜索设备';

  @override
  String get scanner_chromeRequired => '需要 Chrome 浏览器';

  @override
  String get scanner_chromeRequiredMessage =>
      '此 Web 应用程序需要 Google Chrome 或基于 Chromium 的浏览器以支持蓝牙。';

  @override
  String get scanner_enableBluetooth => '启用蓝牙';

  @override
  String get scanner_bluetoothWebUnsupported => '浏览器不支持蓝牙，请改用 USB 连接。';

  @override
  String get device_quickSwitch => '快速切换';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => '设置';

  @override
  String get settings_deviceInfo => '设备信息';

  @override
  String get settings_appSettings => '应用设置';

  @override
  String get settings_appSettingsSubtitle => '通知、消息和地图偏好';

  @override
  String get settings_nodeSettings => '节点设置';

  @override
  String get settings_nodeName => '节点名称';

  @override
  String get settings_nodeNameNotSet => '未设置';

  @override
  String get settings_nodeNameHint => '请输入节点名称';

  @override
  String get settings_nodeNameUpdated => '节点名称已更新';

  @override
  String get settings_radioSettings => '无线电设置';

  @override
  String get settings_radioSettingsSubtitle => '频率、功率、扩频因子';

  @override
  String get settings_radioSettingsUpdated => '无线电设置已更新';

  @override
  String get settings_regionSettings => '区域';

  @override
  String get settings_regionSettingsSubtitle => '管理已保存的区域';

  @override
  String get settings_regionEmptyExplanation =>
      '地区可将泛洪消息限制在该区域内的中继器。可从附近的中继器获取，或按名称添加。';

  @override
  String get settings_regionFetchFromRepeaters => '从中继器获取';

  @override
  String get settings_regionDefault => '默认地区';

  @override
  String get settings_regionDefaultSubtitle => '用于未设置自己地区的频道';

  @override
  String get settings_regionDefaultNone => '无';

  @override
  String settings_regionUseRadioDefault(String region) {
    return '电台默认（$region）';
  }

  @override
  String get settings_regionNoRegion => '无地区（不限范围）';

  @override
  String get settings_regionRadioDefault => '电台默认地区';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      '保存在电台上。不指定地区发送的泛洪会使用它，本应用和连接此电台的其他应用都一样。';

  @override
  String get settings_regionRadioDefaultUpdated => '电台默认地区已更新';

  @override
  String get settings_regionRadioDefaultFailed => '无法更新电台默认地区';

  @override
  String get settings_regionManagement_screenTitle => '区域管理';

  @override
  String get settings_regionNameHint => '请输入区域名称';

  @override
  String get settings_regionAddRegion => '添加区域';

  @override
  String get settings_regionFetchRegions => '从中继器获取区域';

  @override
  String get settings_regionFetchRegionsFail => '未找到区域';

  @override
  String get settings_regionFetchRegionsAlreadyExists => '该区域已添加';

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
  String get settings_regionName => '区域名称';

  @override
  String get settings_regionDeleted => '区域已删除';

  @override
  String get settings_deleteRegion => '删除区域';

  @override
  String settings_deleteRegionConfirm(String region) {
    return '要从区域列表中删除“$region”吗？';
  }

  @override
  String get settings_location => '位置';

  @override
  String get settings_locationSubtitle => 'GPS 坐标';

  @override
  String get settings_locationUpdated => '位置和 GPS 设置已更新';

  @override
  String get settings_locationBothRequired => '请输入经度和纬度';

  @override
  String get settings_locationInvalid => '无效的经度和纬度';

  @override
  String get settings_locationGPSEnable => '启用 GPS';

  @override
  String get settings_locationGPSEnableSubtitle => '启用 GPS 以自动更新位置。';

  @override
  String get settings_locationIntervalSec => 'GPS 间隔（秒）';

  @override
  String get settings_locationIntervalInvalid => '间隔时间必须至少为 60 秒，但不超过 86400 秒。';

  @override
  String get settings_latitude => '纬度';

  @override
  String get settings_longitude => '经度';

  @override
  String get settings_contactSettings => '联系人设置';

  @override
  String get settings_contactSettingsSubtitle => '添加联系人的设置';

  @override
  String get settings_privacyMode => '隐私模式';

  @override
  String get settings_privacyModeSubtitle => '在广播中隐藏名称/位置';

  @override
  String get settings_privacyModeToggle => '切换隐私模式，在广播中隐藏你的名称和位置。';

  @override
  String get settings_privacyModeEnabled => '隐私模式已启用';

  @override
  String get settings_privacyModeDisabled => '隐私模式已关闭';

  @override
  String get settings_privacy => '隐私设置';

  @override
  String get settings_privacySubtitle => '控制要共享的信息。';

  @override
  String get settings_privacySettingsDescription => '选择您的设备与他人共享的信息。';

  @override
  String get settings_denyAll => '拒绝所有';

  @override
  String get settings_allowByContact => '仅限我允许的联系人';

  @override
  String get settings_allowAll => '允许全部';

  @override
  String get settings_telemetryBaseMode => '遥测基础模式';

  @override
  String get settings_telemetryLocationMode => '遥测位置模式';

  @override
  String get settings_telemetryEnvironmentMode => '遥测环境模式';

  @override
  String get settings_telemetryPerContactHint =>
      '要允许某个联系人，请打开其聊天并从菜单中选择“联系人设置”。';

  @override
  String get settings_advertLocation => '广播中的位置';

  @override
  String get settings_advertLocationSubtitle => '在广播中包含位置。';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate => 'GPS 更新时自动发送零跳广播';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'GPS 位置变化时发送零跳广播（需要开启“广播中的位置”）。';

  @override
  String get settings_multiAck => '多重ACK';

  @override
  String get settings_multiAckSubtitle => '发送额外的 ACK 以提高送达率；会占用更多空中时间';

  @override
  String get settings_telemetryModeUpdated => '遥测模式已更新';

  @override
  String get settings_actions => '操作';

  @override
  String get settings_export => '导出';

  @override
  String get settings_exportSubtitle => '将联系人和中继站导出为 GPX';

  @override
  String get settings_deleteAllPaths => '删除所有路径';

  @override
  String get settings_deleteAllPathsSubtitle => '清除联系人中的所有本地路径数据。节点上的路径不受影响。';

  @override
  String get settings_sendAdvertisement => '发送广播';

  @override
  String get settings_sendAdvertisementSubtitle => '立即发送广播';

  @override
  String get settings_advertisementSent => '已发送广播';

  @override
  String get settings_syncTime => '同步时间';

  @override
  String get settings_syncTimeSubtitle => '将设备时钟设置为与手机时间一致';

  @override
  String get settings_timeSynchronized => '时间已同步';

  @override
  String get settings_refreshContacts => '刷新联系人';

  @override
  String get settings_refreshContactsSubtitle => '从设备重新加载联系人列表';

  @override
  String get settings_rebootDevice => '重启设备';

  @override
  String get settings_rebootDeviceSubtitle => '重启 MeshCore 设备';

  @override
  String get settings_rebootDeviceConfirm => '确定要重启设备吗？这将断开与设备的连接。';

  @override
  String get settings_debug => '调试';

  @override
  String get settings_companionDebugLog => '伴侣设备调试日志';

  @override
  String get settings_companionDebugLogSubtitle => 'BLE/TCP/USB 命令、响应和原始数据';

  @override
  String get settings_appDebugLog => '应用调试日志';

  @override
  String get settings_appDebugLogSubtitle => '应用调试消息';

  @override
  String get settings_about => '关于';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) v$version';
  }

  @override
  String get settings_aboutLegalese => '2026 MeshCore 开源项目';

  @override
  String get settings_aboutDescription =>
      '一个开源的 Flutter 客户端，用于 MeshCore LoRa 无线网络设备。';

  @override
  String get settings_aboutModDescription =>
      '「Advanced」修改版基于原版 meshcore_open，包含在原应用仓库中提出的更改，或针对使用地区的特定更改，因此未以 PR 形式提交。';

  @override
  String get settings_aboutModLink =>
      'Github 上的发布版本：\nhttps://github.com/HDDen/meshcore-open/releases \n修改版的 Telegram 群组：\nhttps://t.me/mcoadvanced \n修改版网站：\nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS 高程数据:Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => '名称';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => '板卡名称';

  @override
  String get settings_infoStatus => '状态';

  @override
  String get settings_infoBattery => '电池';

  @override
  String get settings_infoPublicKey => '公钥';

  @override
  String get settings_infoContactsCount => '联系人数量';

  @override
  String get settings_infoChannelCount => '频道数量';

  @override
  String get settings_infoFirmware => '固件版本';

  @override
  String get settings_presets => '预设';

  @override
  String get settings_presetCustom => '自定义';

  @override
  String get settings_radioMatchWarning =>
      '你通信的所有节点必须使用相同的频率、带宽和扩频因子。编码速率（CR）可以不同。';

  @override
  String get settings_frequency => '频率 (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid => '无效频率范围（150-2500 MHz）';

  @override
  String get settings_bandwidth => '带宽';

  @override
  String get settings_spreadingFactor => '扩频因子';

  @override
  String get settings_codingRate => '编码速率';

  @override
  String get settings_txPower => 'TX 功率 (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min 至 $max dBm';
  }

  @override
  String get settings_txPowerInvalid => '无效的发射功率（0-22 dBm）';

  @override
  String get settings_clientRepeat => '离网转发';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return '为离网重复设置的频率：$freq MHz';
  }

  @override
  String get settings_clientRepeatSubtitle => '允许此设备为其他设备转发网状网络数据包';

  @override
  String get settings_clientRepeatFreqWarning =>
      '离网转发需要使用 433、869.495 或 918 MHz 频率';

  @override
  String settings_error(String message) {
    return '错误：$message';
  }

  @override
  String get settings_channelResendTimeoutTitle => '手动重发延迟';

  @override
  String get settings_channelResendTimeoutSubtitle => '也会影响用于消除外发消息重复显示的内部机制';

  @override
  String get settings_channelMaxbytesOutgoingTitle => '限制频道外发 payload，字节';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      '此限制会同时计算消息文本和发送者名称。观察发现，当消息超过一定字节数后，数据包的转发确认将停止传输。这在 BLE 连接中尤为明显。确认仍能工作的近似阈值为 139 字节。对于 TCP/USB，此限制约为 150 字节。';

  @override
  String get settings_quickAnswersTitle => '快捷回复';

  @override
  String get settings_quickAnswersSubtitle => '可作为快捷回复选择的短语列表。它们会在联系人/频道设置中分配。';

  @override
  String get settings_quickAnswersAddText => '请输入文本';

  @override
  String get settings_quickAnswersEditText => '编辑回复';

  @override
  String get settings_quickAnswersSelect => '启用这些回复';

  @override
  String get settings_quickAnswersExists => '已存在';

  @override
  String get settings_quickAnswersNotAdded => '你还没有为此聊天添加任何快捷回复！';

  @override
  String get settings_quickAnswersSendAtSelect => '选择时发送';

  @override
  String get appSettings_title => '应用设置';

  @override
  String get appSettings_appearance => '外观';

  @override
  String get appSettings_theme => '主题';

  @override
  String get appSettings_themeSystem => '跟随系统';

  @override
  String get appSettings_themeLight => '浅色';

  @override
  String get appSettings_themeDark => '深色';

  @override
  String get appSettings_language => '语言';

  @override
  String get appSettings_languageSystem => '跟随系统';

  @override
  String get appSettings_languageEn => '英语';

  @override
  String get appSettings_languageFr => '法语';

  @override
  String get appSettings_languageEs => '西班牙语';

  @override
  String get appSettings_languageDe => '德语';

  @override
  String get appSettings_languagePl => '波兰语';

  @override
  String get appSettings_languageSl => '斯洛文尼亚语';

  @override
  String get appSettings_languagePt => '葡萄牙语（巴西）';

  @override
  String get appSettings_languageIt => '意大利语';

  @override
  String get appSettings_languageZh => '中文';

  @override
  String get appSettings_languageSv => '瑞典语';

  @override
  String get appSettings_languageNl => '荷兰语';

  @override
  String get appSettings_languageSk => '斯洛伐克语';

  @override
  String get appSettings_languageBg => '保加利亚语';

  @override
  String get appSettings_languageRu => '俄语';

  @override
  String get appSettings_languageUk => '乌克兰语';

  @override
  String get repeater_pathHashModeOption0 => '1 字节';

  @override
  String get repeater_pathHashModeOption1 => '2 字节';

  @override
  String get repeater_pathHashModeOption2 => '3 字节';

  @override
  String get repeater_pathHashModeOption3 => '4 字节';

  @override
  String get appSettings_enableMessageTracing => '启用消息追踪';

  @override
  String get appSettings_enableMessageTracingSubtitle => '显示消息的详细路由和时间元数据';

  @override
  String get appSettings_enableTimeSeconds => '在消息信息中显示秒';

  @override
  String get appSettings_showKeyboardHidingButton => '显示隐藏键盘按钮';

  @override
  String get settings_pathHashModeHelper =>
      '此无线电发送的泛洪数据包在路径中记录的每个节点 ID 的大小：1 字节（256 个 ID，最多 64 跳）、2 字节（6.5 万个 ID，最多 32 跳）、3 字节（1600 万个 ID，最多 21 跳）。ID 越大冲突越少，但固件低于 v1.14 的中继器会丢弃带 2 或 3 字节 ID 的数据包。';

  @override
  String settings_requiresFirmware(Object version) {
    return '需要固件 $version 或更高版本';
  }

  @override
  String get appSettings_channelMinHops => '重发频道消息，直到传得足够远';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      '如果消息没有从足够多的中继器回传，就重新发送。会占用更多空中时间。';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return '所需跳数：$count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
      one: '1 次',
    );
    return '最多重发 $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters => '同时统计附近不同的中继器';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return '所需附近中继器数：$count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '附近 $count 个不同的中继器',
      one: '附近 1 个中继器',
    );
    return '当$_temp0转发该消息时，即使听不到它继续传播，也视为已发送。';
  }

  @override
  String get appSettings_regionOnHopsLine => '在跳数旁显示地区';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      '将频道消息的地区与跳数显示在同一行，而不是在其下方。';

  @override
  String get appSettings_notifications => '通知';

  @override
  String get appSettings_enableNotifications => '启用通知';

  @override
  String get appSettings_enableNotificationsSubtitle => '接收消息和广播的通知';

  @override
  String get appSettings_notificationPermissionDenied => '通知权限被拒绝';

  @override
  String get appSettings_notificationsEnabled => '通知已启用';

  @override
  String get appSettings_notificationsDisabled => '通知已关闭';

  @override
  String get appSettings_messageNotifications => '消息通知';

  @override
  String get appSettings_messageNotificationsSubtitle => '收到新消息时显示通知';

  @override
  String get appSettings_batteryOptimization => '后台活动';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      '在电池设置中将 MeshCore Open 设为“不优化”，这样后台也能继续接收消息';

  @override
  String get appSettings_channelMessageNotifications => '频道消息通知';

  @override
  String get appSettings_channelMessageNotificationsSubtitle => '收到频道消息时显示通知';

  @override
  String get appSettings_advertisementNotifications => '广播通知';

  @override
  String get appSettings_advertisementNotificationsSubtitle => '发现新节点时显示通知';

  @override
  String get appSettings_messaging => '消息';

  @override
  String get appSettings_clearPathOnMaxRetry => '达到最大重试次数时清除路径';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle => '发送失败 5 次后重置联系人路径。';

  @override
  String get appSettings_pathsWillBeCleared => '5 次重试失败后将清除路径';

  @override
  String get appSettings_pathsWillNotBeCleared => '路径不会自动清除';

  @override
  String get appSettings_autoRouteRotation => '自动路径轮换';

  @override
  String get appSettings_autoRouteRotationSubtitle => '在最佳路径和泛洪模式之间切换';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled => '自动路径轮换已启用';

  @override
  String get appSettings_autoRouteRotationDisabled => '自动路径轮换已禁用';

  @override
  String get appSettings_maxRouteWeight => '最大路径权重';

  @override
  String get appSettings_maxRouteWeightSubtitle => '路径通过成功送达可累积的最大权重';

  @override
  String get appSettings_initialRouteWeight => '初始路线权重';

  @override
  String get appSettings_initialRouteWeightSubtitle => '新发现路径的初始权重';

  @override
  String get appSettings_routeWeightSuccessIncrement => '成功权重增加';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle => '成功送达后为路径增加的权重';

  @override
  String get appSettings_routeWeightFailureDecrement => '失败权重降低';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle => '投递失败后从路径扣除的权重';

  @override
  String get appSettings_maxMessageRetries => '最大消息重试次数';

  @override
  String get appSettings_maxMessageRetriesSubtitle => '在将消息标记为失败之前，允许尝试的次数';

  @override
  String get appSettings_battery => '电池';

  @override
  String get appSettings_batteryChemistry => '电池类型';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return '为每个设备设置 ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst => '请先连接设备';

  @override
  String get appSettings_batteryNmc => '18650 NMC 电池 (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => '磷酸铁锂 (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => '锂聚合物电池 (3.0-4.2V)';

  @override
  String get appSettings_mapDisplay => '地图显示';

  @override
  String get appSettings_showRepeaters => '显示转发节点';

  @override
  String get appSettings_showRepeatersSubtitle => '在地图上显示转发节点';

  @override
  String get appSettings_showChatNodes => '显示聊天节点';

  @override
  String get appSettings_showChatNodesSubtitle => '在地图上显示聊天节点';

  @override
  String get appSettings_showOtherNodes => '显示其他节点';

  @override
  String get appSettings_showOtherNodesSubtitle => '在地图上显示其他节点类型';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => '时间过滤器';

  @override
  String get appSettings_timeFilterShowAll => '显示所有节点';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return '显示过去 $hours 小时内的节点';
  }

  @override
  String get appSettings_mapTimeFilter => '地图时间筛选';

  @override
  String get appSettings_showNodesDiscoveredWithin => '显示在此时间段内发现的节点：';

  @override
  String get appSettings_allTime => '所有时间';

  @override
  String get appSettings_lastHour => '过去一小时';

  @override
  String get appSettings_last6Hours => '过去6小时';

  @override
  String get appSettings_last24Hours => '过去24小时';

  @override
  String get appSettings_lastWeek => '过去一周';

  @override
  String get appSettings_rasterTileSource => '栅格瓦片源';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia 端点';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API 密钥';

  @override
  String get appSettings_stadiaApiKeyRequired => '使用 Stadia Maps 时必需';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return '已配置：$maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      '请输入你的 Stadia Maps API 密钥。该应用会使用它来请求栅格瓦片。';

  @override
  String get appSettings_offlineMapCache => '离线地图缓存';

  @override
  String get appSettings_unitsTitle => '单位';

  @override
  String get appSettings_unitsMetric => '公制（米/公里）';

  @override
  String get appSettings_unitsImperial => '英制 (ft / mi)';

  @override
  String get appSettings_noAreaSelected => '未选择任何区域';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return '已选择区域（缩放 $minZoom - $maxZoom）';
  }

  @override
  String get appSettings_debugCard => '调试';

  @override
  String get appSettings_appDebugLogging => '应用调试日志';

  @override
  String get appSettings_appDebugLoggingSubtitle => '记录应用调试消息以进行故障排除。';

  @override
  String get appSettings_appDebugLoggingEnabled => '调试日志已启用';

  @override
  String get appSettings_appDebugLoggingDisabled => '应用调试日志已禁用';

  @override
  String get contacts_title => '联系人';

  @override
  String get contacts_noContacts => '暂无联系人';

  @override
  String get contacts_contactsWillAppear => '当设备发送广播时，联系人将显示。';

  @override
  String get contacts_unread => '未读';

  @override
  String get contacts_searchContactsNoNumber => '搜索联系人...';

  @override
  String contacts_searchContacts(int number, String str) {
    return '搜索 $number$str 个联系人...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return '搜索 $number$str 收藏...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return '搜索 $number$str 位用户...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return '搜索 $number$str 个转发节点...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return '搜索 $number$str 房间服务器...';
  }

  @override
  String get contacts_noUnreadContacts => '没有未读内容';

  @override
  String get contacts_noContactsFound => '未找到任何联系人或分组';

  @override
  String get contacts_storageFull => '节点上的联系人存储已满。在删除联系人之前无法添加新节点。';

  @override
  String get contacts_deleteContact => '删除联系人';

  @override
  String contacts_removeConfirm(String contactName) {
    return '从联系人中移除 $contactName？';
  }

  @override
  String get contacts_removeFromContacts => '从联系人中移除';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName 将移至已发现的联系人。聊天记录将被删除。';
  }

  @override
  String get contacts_keepChatHistory => '保留聊天记录';

  @override
  String get contacts_remove => '移除';

  @override
  String contacts_discoveredNearby(int count) {
    return '附近发现的（$count）';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      '你的无线电能听到但尚未添加的节点会列在“已发现的联系人”中';

  @override
  String get contacts_manageRepeater => '管理转发节点';

  @override
  String get contacts_requestRegions => '请求区域';

  @override
  String get contacts_manageRoom => '管理房间服务器';

  @override
  String get contacts_roomLogin => '房间服务器登录';

  @override
  String get contacts_openChat => '打开聊天';

  @override
  String get contacts_editGroup => '编辑分组';

  @override
  String get contacts_deleteGroup => '删除分组';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return '删除分组 \"$groupName\"？';
  }

  @override
  String get contacts_newGroup => '新建分组';

  @override
  String get contacts_newGroupDescription => '将频道/联系人合并到文件夹中';

  @override
  String get contacts_moreOptions => '更多选择';

  @override
  String get contacts_searchOpen => '搜索联系人';

  @override
  String get contacts_searchClose => '关闭搜索';

  @override
  String get contacts_groupName => '分组名称';

  @override
  String get contacts_groupNameRequired => '请输入分组名称';

  @override
  String get contacts_groupNameReserved => '该分组名称已被保留';

  @override
  String contacts_groupAlreadyExists(String name) {
    return '名为 \"$name\" 的分组已存在';
  }

  @override
  String get contacts_filterContacts => '筛选联系人...';

  @override
  String get contacts_noContactsMatchFilter => '没有符合条件的联系人';

  @override
  String get contacts_noMembers => '暂无成员';

  @override
  String get contacts_lastSeenNow => '刚刚';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes 分钟前';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 小时前';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours 小时前';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 天前';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days 天前';
  }

  @override
  String get contact_info => '联系信息';

  @override
  String get contact_settings => '联系人设置';

  @override
  String get contact_telemetry => '遥测数据';

  @override
  String get contact_lastSeen => '最近出现';

  @override
  String get contact_clearChat => '清除聊天记录';

  @override
  String get contact_clearChatConfirm => '要删除聊天中的消息吗？';

  @override
  String get contact_teleBase => '基础遥测';

  @override
  String get contact_teleBaseSubtitle => '允许共享电池电量和基本遥测数据';

  @override
  String get contact_teleLoc => '遥测位置';

  @override
  String get contact_teleLocSubtitle => '允许共享位置数据';

  @override
  String get contact_teleEnv => '遥测环境';

  @override
  String get contact_teleEnvSubtitle => '允许共享环境传感器数据';

  @override
  String get channels_title => '频道';

  @override
  String get channels_noChannelsConfigured => '未配置任何频道';

  @override
  String get channels_addPublicChannel => '添加公共频道';

  @override
  String get channels_searchChannels => '搜索频道...';

  @override
  String get channels_noChannelsFound => '未找到任何频道';

  @override
  String channels_channelIndex(int index) {
    return '频道 $index';
  }

  @override
  String get channels_public => '公共';

  @override
  String channels_via(String path) {
    return '经由 $path';
  }

  @override
  String get channels_private => '私有';

  @override
  String get channels_hashtag => '标签';

  @override
  String get channels_addSectionJoin => '加入现有频道';

  @override
  String get channels_addSectionCreate => '创建新频道';

  @override
  String get channels_dragToReorder => '拖动以重新排序';

  @override
  String get channels_editChannel => '编辑频道';

  @override
  String get channels_muteChannel => '静音，提及除外';

  @override
  String get channels_unmuteChannel => '取消静音频道';

  @override
  String get channels_deleteChannel => '删除频道';

  @override
  String channels_deleteChannelConfirm(String name) {
    return '删除频道 \"$name\"？此操作不可撤销。';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return '无法删除频道 \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return '已删除频道 \"$name\"';
  }

  @override
  String get channels_addChannel => '添加频道';

  @override
  String get channels_channelIndexLabel => '频道索引';

  @override
  String get channels_channelName => '频道名称';

  @override
  String get channels_usePublicChannel => '使用公共频道';

  @override
  String get channels_standardPublicPsk => '标准公共 PSK';

  @override
  String get channels_pskHex => 'PSK (十六进制)';

  @override
  String get channels_generateRandomPsk => '生成随机 PSK';

  @override
  String get channels_enterChannelName => '请输入频道名称';

  @override
  String get channels_pskMustBe32Hex => 'PSK 必须为 32 个十六进制字符';

  @override
  String channels_channelAdded(String name) {
    return '已添加频道 \"$name\"';
  }

  @override
  String channels_editChannelTitle(int index) {
    return '编辑频道 $index';
  }

  @override
  String get channels_smazCompression => 'SMAZ 压缩';

  @override
  String get channels_cyr2latCompression => 'Cyr2Lat 压缩';

  @override
  String get channels_cyr2latCompressionDscr => '发送时将一些西里尔字符替换为拉丁字符。';

  @override
  String get channels_mcotxtCompression => 'MCOtxt 压缩';

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat 设置';

  @override
  String get channels_cyr2latSettingsSubheading => '替换列表';

  @override
  String get channels_cyr2latSettingsDscr => '编辑字符替换的 JSON 配置';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON 替换映射表';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'JSON 格式错误：$error';
  }

  @override
  String channels_channelUpdated(String name) {
    return '频道 \"$name\" 已更新';
  }

  @override
  String get channels_changeWidgetColor => '小组件颜色';

  @override
  String get channels_changeWidgetTextColor => '小组件文字颜色';

  @override
  String get channels_changeGroupEmpty => '这里暂时为空';

  @override
  String get channels_allowOrderingInGroup => '允许在组内排序频道';

  @override
  String get settings_cyr2latProfileAdd => '添加 Cyr2Lat 配置文件';

  @override
  String get settings_cyr2latProfileName => '配置文件名称';

  @override
  String get settings_cyr2latProfileNameEmpty => '配置文件名称不能为空';

  @override
  String get settings_cyr2latProfileAdded => '配置文件已成功添加';

  @override
  String get settings_cyr2latProfileUpdated => '配置文件已成功更新';

  @override
  String get settings_cyr2latProfileEdit => '编辑 Cyr2Lat 配置文件';

  @override
  String get settings_cyr2latProfileDelete => '删除 Cyr2Lat 配置文件';

  @override
  String get settings_cyr2latProfileDeleted => '配置文件已成功删除';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return '确定要删除配置文件 \"$name\" 吗？';
  }

  @override
  String get settings_mcmpTextLimit => 'MCMP 文本粘贴限制';

  @override
  String get settings_sendingDelayForCancellation => '用于取消的发送延迟';

  @override
  String get settings_useSendingDelay => '使用发送延迟';

  @override
  String get chat_cancelSend => '取消发送';

  @override
  String get settings_doNotFilterMessagesOnChannels => '将这些频道中的消息视为已确定送达';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      '发送到所列频道的消息不等待节点确认，也不重试。';

  @override
  String get channels_publicChannelAdded => '已添加公共频道';

  @override
  String get channels_sortBy => '排序方式';

  @override
  String get channels_sortManual => '手动';

  @override
  String get channels_sortAZ => 'A到Z';

  @override
  String get channels_sortLatestMessages => '最新消息';

  @override
  String get channels_sortUnread => '未读';

  @override
  String get channels_createPrivateChannel => '创建私有频道';

  @override
  String get channels_createPrivateChannelDesc => '使用密钥保护。';

  @override
  String get channels_joinPrivateChannel => '加入私有频道';

  @override
  String get channels_joinPrivateChannelDesc => '手动输入密钥。';

  @override
  String get channels_joinPublicChannel => '加入公共频道';

  @override
  String get channels_joinPublicChannelDesc => '任何人都可以加入。';

  @override
  String get channels_joinHashtagChannel => '加入标签频道';

  @override
  String get channels_joinHashtagChannelDesc => '任何人都可以加入标签频道。';

  @override
  String get channels_scanQrCode => '扫描二维码';

  @override
  String get channels_scanQrCodeComingSoon => '即将推出';

  @override
  String get channels_enterHashtag => '输入标签';

  @override
  String get channels_hashtagHint => '例如：#团队';

  @override
  String get channels_hashtagMcoaHint => '大写字母和“_”仅在 MCOa 中受支持';

  @override
  String channels_regionSetTo(String region) {
    return '区域：$region';
  }

  @override
  String get channels_regionNotSet => '区域：无';

  @override
  String get channels_regionSelect_Title => '分配区域';

  @override
  String get channels_clearRegion => '清除区域';

  @override
  String get channels_regionDefaultSuffix => '（默认）';

  @override
  String get channels_regionRadioDefaultSuffix => '（电台默认）';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return '此电台会用默认地区发送未指定地区的泛洪：$region。';
  }

  @override
  String get channels_regionSelectExplanation => '此频道的泛洪消息只会由所选地区内的中继器转发。';

  @override
  String get channels_regionEmpty => '还没有地区。';

  @override
  String get channels_manageRegions => '管理地区';

  @override
  String get chat_noMessages => '暂无消息';

  @override
  String get chat_sendMessage => '发送消息';

  @override
  String chat_sendMessageTo(String contactName) {
    return '发送消息给 $contactName';
  }

  @override
  String get chat_sendMessageToStart => '发送消息开始对话';

  @override
  String get chat_originalMessageNotFound => '找不到原始消息';

  @override
  String chat_replyingTo(String name) {
    return '正在回复 $name';
  }

  @override
  String chat_replyTo(String name) {
    return '回复 $name';
  }

  @override
  String get chat_location => '位置';

  @override
  String get chat_typeMessage => '输入消息...';

  @override
  String get chat_futureTimestampWarning => '此消息的时间在未来，发送方的时钟可能有误。已按到达顺序显示。';

  @override
  String chat_messageTooLong(int maxBytes) {
    return '消息过长（最多 $maxBytes 字节）';
  }

  @override
  String get chat_messageCopied => '消息已复制';

  @override
  String get chat_messageDeleted => '消息已删除';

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
  String get chat_retryingMessage => '正在重试消息';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return '请等待 $seconds 秒后再重新发送';
  }

  @override
  String chat_retryCount(int current, int max) {
    return '重试 $current/$max';
  }

  @override
  String get chat_sendGif => '发送 GIF';

  @override
  String get chat_shareMyLocation => '分享我的位置';

  @override
  String get chat_noRadioLocation => '您的电台未设置位置';

  @override
  String get chat_removeGif => '移除 GIF';

  @override
  String get chat_cancelReply => '取消回复';

  @override
  String get chat_receivedGif => '收到了 GIF';

  @override
  String get chat_reply => '回复';

  @override
  String get chat_addReaction => '添加表情';

  @override
  String get chat_me => '我';

  @override
  String get emojiCategorySmileys => '表情';

  @override
  String get emojiCategoryGestures => '手势';

  @override
  String get emojiCategoryHearts => '爱心';

  @override
  String get emojiCategoryObjects => '物品';

  @override
  String get gifPicker_title => '选择 GIF';

  @override
  String get gifPicker_searchHint => '搜索 GIF...';

  @override
  String get gifPicker_poweredBy => '由 GIPHY 提供';

  @override
  String get gifPicker_noGifsFound => '未找到 GIF';

  @override
  String get gifPicker_failedLoad => '加载 GIF 失败';

  @override
  String get gifPicker_failedSearch => '搜索 GIF 失败';

  @override
  String get gifPicker_noInternet => '无网络连接';

  @override
  String get debugLog_appTitle => '应用调试日志';

  @override
  String get debugLog_bleTitle => 'BLE 调试日志';

  @override
  String get debugLog_copyLog => '复制日志';

  @override
  String get debugLog_clearLog => '清除日志';

  @override
  String get debugLog_copied => '调试日志已复制';

  @override
  String get debugLog_bleCopied => 'BLE 日志已复制';

  @override
  String get debugLog_noEntries => '暂无调试日志';

  @override
  String get debugLog_enableInSettings => '请在设置中启用应用调试日志。';

  @override
  String get debugLog_frames => '帧';

  @override
  String get debugLog_rawLogRx => '原始日志 RX';

  @override
  String get debugLog_noBleActivity => '暂无 BLE 活动';

  @override
  String debugFrame_length(int count) {
    return '帧长度：$count 字节';
  }

  @override
  String debugFrame_command(String value) {
    return '命令：0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => '文本消息：';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- 目标公钥：$pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- 时间戳：$timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- 标志：0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- 文本类型：$type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => '命令行';

  @override
  String get debugFrame_textTypePlain => '纯文本';

  @override
  String debugFrame_text(String text) {
    return '- 文本：“$text”';
  }

  @override
  String get debugFrame_hexDump => '十六进制数据：';

  @override
  String chat_hopsCount(int count) {
    return '$count 跳';
  }

  @override
  String get chat_removePath => '移除路径';

  @override
  String get chat_noPathHistoryYet => '暂无路径历史。\n发送消息以探索路径。';

  @override
  String get chat_pathCleared => '路径已清除。下一条消息将重新路由。';

  @override
  String get chat_fullPath => '完整路径';

  @override
  String get routing_title => '路由';

  @override
  String get routing_modeAuto => '自动';

  @override
  String get routing_modeFlood => '泛洪';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => '手动';

  @override
  String get routing_modeAutoHint => '自动选择已知的最佳路径，没有已知路径时使用泛洪。';

  @override
  String get routing_modeFloodHint => '通过所有中继站进行广播。这种方式最可靠，但会占用更多空中时间。';

  @override
  String get routing_modeManualHint => '始终沿您设置的确切路径发送。';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => '当前路线';

  @override
  String get routing_directNoHops => '直接连接— 无中继跳';

  @override
  String get routing_noPathYet => '暂无路径。在发现路由之前，下一条消息将以泛洪方式发送。';

  @override
  String get routing_floodBroadcast => '通过所有中继器进行广播';

  @override
  String get routing_editPath => '编辑路径';

  @override
  String get routing_forgetPath => '忘记路径';

  @override
  String get routing_knownPaths => '已知的路径';

  @override
  String get routing_knownPathsHint => '点击该路径以切换到它。';

  @override
  String get routing_inUse => '使用中';

  @override
  String get routing_qualityStrong => '首跳信号强';

  @override
  String get routing_qualityGood => '首跳信号良好';

  @override
  String get routing_qualityFair => '首跳信号一般';

  @override
  String get routing_qualityWorked => '曾成功送达';

  @override
  String get routing_qualityFlood => '通过泛洪听到';

  @override
  String get routing_qualityUntested => '未经测试';

  @override
  String routing_lastWorked(String when) {
    return '上次成功：$when';
  }

  @override
  String get routing_neverWorked => '从未得到证实';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes 已送达，$failures 失败';
  }

  @override
  String get routing_floodDelivery => '泛洪投递';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => '构建路径';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count / 64 跳';
  }

  @override
  String get pathEditor_noHops => '还没有添加跳。点击下方的中继按顺序添加，或不添加跳直接保存以直接发送。';

  @override
  String get pathEditor_addHops => '按顺序添加跳';

  @override
  String get pathEditor_searchRepeaters => '搜索中继';

  @override
  String get pathEditor_advancedHex => '高级：原始十六进制路径';

  @override
  String get pathEditor_hexLabel => '十六进制前缀';

  @override
  String get pathEditor_hexHelper => '每跳两个十六进制字符，用逗号分隔';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return '无效：$tokens';
  }

  @override
  String get pathEditor_tooManyHops => '最多 64 跳';

  @override
  String get pathEditor_usePath => '请使用此路径';

  @override
  String get pathEditor_removeHop => '移除跳';

  @override
  String get pathEditor_unknownHop => '未知中继';

  @override
  String get chat_pathSavedLocally => '已本地保存，连接设备后可同步。';

  @override
  String get chat_pathDeviceConfirmed => '设备已确认。';

  @override
  String get chat_pathDeviceNotConfirmed => '设备尚未确认。';

  @override
  String get chat_type => '类型';

  @override
  String get chat_path => '路径';

  @override
  String get chat_viewPathOnMap => '在地图上查看路径';

  @override
  String get chat_publicKey => '公钥';

  @override
  String get chat_compressOutgoingMessages => '压缩发送的消息';

  @override
  String get chat_floodForced => '泛洪（强制）';

  @override
  String get chat_directForced => '直连（强制）';

  @override
  String chat_hopsForced(int count) {
    return '$count 跳（强制）';
  }

  @override
  String get chat_floodAuto => '自动泛洪';

  @override
  String get chat_direct => '直连';

  @override
  String get chat_poiShared => '共享位置';

  @override
  String chat_unread(int count) {
    return '未读：$count';
  }

  @override
  String get chat_markAsUnread => '标记为未读';

  @override
  String get chat_newMessages => '新的消息';

  @override
  String get chat_today => '今天';

  @override
  String get chat_yesterday => '昨天';

  @override
  String get chat_openLink => '打开链接？';

  @override
  String get chat_openLinkConfirmation => '是否使用浏览器打开此链接？';

  @override
  String get chat_open => '打开';

  @override
  String chat_couldNotOpenLink(String url) {
    return '无法打开链接：$url';
  }

  @override
  String get chat_invalidLink => '无效的链接格式';

  @override
  String get map_title => '节点地图';

  @override
  String get map_searchHint => '搜索节点名称或ID';

  @override
  String get map_activity => '活动';

  @override
  String get map_online => '在线';

  @override
  String get map_recent => '最近';

  @override
  String get map_stale => '过时';

  @override
  String get map_visible => '可见';

  @override
  String get map_hidden => '已隐藏';

  @override
  String get map_centerOnNode => '以节点为中心';

  @override
  String get map_centerOnMe => '以我的位置为中心';

  @override
  String get map_details => '详细信息';

  @override
  String get map_noGps => '无 GPS';

  @override
  String get map_noResults => '未找到匹配的节点';

  @override
  String get map_lineOfSight => '视线';

  @override
  String get map_losScreenTitle => '视线';

  @override
  String get map_noNodesWithLocation => '没有包含位置信息的节点';

  @override
  String get map_noNodesLocationHint => '没有最近位置的节点。请放宽时间筛选，或在设置中设置自己的位置。';

  @override
  String get map_nodesNeedGps => '节点需要共享 GPS 坐标才能在地图上显示';

  @override
  String map_nodesCount(int count) {
    return '节点：$count';
  }

  @override
  String map_pinsCount(int count) {
    return '标记：$count';
  }

  @override
  String get map_chat => '聊天';

  @override
  String get map_repeater => '转发节点';

  @override
  String get map_room => '房间';

  @override
  String get map_sensor => '传感器';

  @override
  String get map_pinDm => '标记（私信）';

  @override
  String get map_pinPrivate => '标记（私有）';

  @override
  String get map_pinPublic => '标记（公共）';

  @override
  String get map_lastSeen => '最后在线';

  @override
  String get map_disconnectConfirm => '确定要断开与此设备的连接吗？';

  @override
  String get map_from => '来自';

  @override
  String get map_source => '来源';

  @override
  String get map_flags => '标志';

  @override
  String get map_type => '类型';

  @override
  String get map_path => '路径';

  @override
  String get map_location => '位置';

  @override
  String get map_estLocation => '估计位置';

  @override
  String get map_publicKey => '公钥';

  @override
  String get map_publicKeyPrefixHint => '例如 ab12';

  @override
  String get map_shareMarkerHere => '在此分享标记';

  @override
  String get map_setAsMyLocation => '设置为我的位置';

  @override
  String get map_pinLabel => '标签';

  @override
  String get map_label => '标签';

  @override
  String get map_labelUpdateHint => '使用与之前相同的标签，将为 MeshCore Open 接收者更新该标记。';

  @override
  String get map_pointOfInterest => '兴趣点';

  @override
  String get map_sendToContact => '发送给联系人';

  @override
  String get map_sendToChannel => '发送到频道';

  @override
  String get map_noChannelsAvailable => '没有可用的频道';

  @override
  String get map_publicLocationShare => '公共位置共享';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return '您即将在 $channelLabel 上分享一个位置。此频道是公开的，任何拥有 PSK 的人都可以看到。';
  }

  @override
  String get map_connectToShareMarkers => '连接设备以共享标记';

  @override
  String get map_filterNodes => '过滤节点';

  @override
  String get map_nodeTypes => '节点类型';

  @override
  String get map_chatNodes => '聊天节点';

  @override
  String get map_repeaters => '转发节点';

  @override
  String get map_otherNodes => '其他节点';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => '中继密钥重叠';

  @override
  String get map_keyPrefix => '密钥前缀';

  @override
  String get map_filterByKeyPrefix => '按密钥前缀筛选';

  @override
  String get map_publicKeyPrefix => '公钥前缀';

  @override
  String get map_markers => '标记';

  @override
  String get map_showSharedMarkers => '显示共享标记';

  @override
  String get map_showGuessedLocations => '显示猜测的节点位置';

  @override
  String get map_clusterNodes => '将附近节点分组';

  @override
  String get map_groupChip => '分组';

  @override
  String get map_clusterNodesSubtitle => '缩小地图时，将附近节点显示为一个带编号的圆圈';

  @override
  String get map_showDiscoveryContacts => '显示发现联系人';

  @override
  String get map_guessedLocation => '猜测的位置';

  @override
  String get map_lastSeenTime => '最后在线时间';

  @override
  String get map_sharedPin => '共享标记';

  @override
  String get map_sharedAt => '已分享';

  @override
  String get map_joinRoom => '加入房间';

  @override
  String get map_manageRepeater => '管理转发节点';

  @override
  String get map_manageServer => '管理服务器';

  @override
  String get map_tapToAdd => '点击节点或在此输入哈希值，将其添加到路径。';

  @override
  String get map_runTrace => '运行路径追踪';

  @override
  String get map_runTraceWithReturnPath => '沿着相同的路径返回';

  @override
  String get map_removeLast => '移除最后一个';

  @override
  String get map_pathTraceCancelled => '路径追踪已取消';

  @override
  String get map_regionRequestPathMustEndWithTarget => '路由必须以目标转发节点结束。';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => '开始';

  @override
  String get map_wardriveStop => '停止';

  @override
  String get map_wardriveZeroHopDiscovery => '零跳发现';

  @override
  String get map_wardriveDiscoverySent => '已发送 Wardrive 发现请求。';

  @override
  String get map_wardriveUploadCancelled => 'Wardrive 上传已取消。';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive 发现失败：$error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return '请求：$requests  响应：$responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return '上次请求：$time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated => '手机 GPS：尚未更新';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return '手机 GPS：$error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return '手机 GPS：$latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => '还没有发现响应。';

  @override
  String get map_wardriveDataTooltip => 'Wardrive 数据';

  @override
  String get map_wardriveUploadData => '上传数据';

  @override
  String get map_wardriveManageUploadSites => '管理上传站点';

  @override
  String get map_wardriveAutoUpload => '自动上传';

  @override
  String get map_wardriveReUpload => '重新上传';

  @override
  String get map_wardriveScreenWakelock => '屏幕保持唤醒';

  @override
  String get map_wardriveExport => '导出';

  @override
  String get map_wardriveImport => '导入';

  @override
  String get map_wardriveAutoDiscovery => '自动发现';

  @override
  String get map_wardriveSecondsSuffix => '秒';

  @override
  String get map_wardriveSamplesNoNew => '没有新的样本可上传';

  @override
  String map_wardriveSamplesSaved(int count) {
    return '已保存样本：$count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return '自动发现：$error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return '样本保存：$error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return '覆盖网格：$count';
  }

  @override
  String get map_wardriveCoverageResolution => '覆盖精细度';

  @override
  String get map_wardriveCoverageResolutionPrompt => '请选择覆盖区块的大小（大小 = 区块边长）：';

  @override
  String get map_wardriveCoverageRegional => '区域级';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '约 20 公里（精度 4）';

  @override
  String get map_wardriveCoverageCity => '城市级';

  @override
  String get map_wardriveCoverageCitySubtitle => '约 5 公里（精度 5）';

  @override
  String get map_wardriveCoverageNeighborhood => '街区';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle => '约 1.2 公里（精度 6）';

  @override
  String get map_wardriveCoverageStreet => '街道级';

  @override
  String get map_wardriveCoverageStreetSubtitle => '约 153 米（精度 7）';

  @override
  String get map_wardriveCoverageBuilding => '建筑级';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '约 38 米（精度 8）';

  @override
  String get map_wardriveAutoUploadEnabled => '自动上传已启用。';

  @override
  String get map_wardriveAutoUploadDisabled => '自动上传已禁用。';

  @override
  String get map_wardriveNoSamplesToUpload => '没有可上传的 wardrive 样本。';

  @override
  String get map_wardriveUploadingSamples => '正在上传样本...';

  @override
  String map_wardriveUploadingTo(String site) {
    return '正在上传到 $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return '批次 $current/$total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return '正在发送 $sent/$total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return '目标：$site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => '等待连接';

  @override
  String get map_wardriveUploadConnectionEstablished => '连接已建立，正在上传';

  @override
  String get map_wardriveUploadProcessingServer => '数据已上传，服务器处理中';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return '服务器已处理数据，响应 $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess => '上传超时；此站点已标记为已发送';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return '服务器错误 $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return '上传错误：$error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Wardrive 上传失败：$error';
  }

  @override
  String get map_wardriveUploadComplete => '上传完成';

  @override
  String get map_wardriveUploadResults => '上传结果';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return '已上传 $count 个样本';
  }

  @override
  String get map_wardriveSelectUploadSites => '选择要上传到的站点：';

  @override
  String get map_wardriveNoUploadSitesConfigured => '未配置上传站点';

  @override
  String get map_wardriveAddSite => '添加站点';

  @override
  String get map_wardriveUploadSitesUpdated => '上传站点已更新。';

  @override
  String get map_wardriveAddUploadSite => '添加上传站点';

  @override
  String get map_wardriveEditUploadSite => '编辑上传站点';

  @override
  String get map_wardriveNameLabel => '名称';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => '上传批次大小';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return '请输入 $min 到 $max 之间的值';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess => '将超时视为成功';

  @override
  String get map_wardriveNameRequired => '名称为必填项';

  @override
  String get map_wardriveNameExists => '名称已存在';

  @override
  String get map_wardriveValidUrlRequired => '需要有效的 URL';

  @override
  String get map_wardriveDeleteSite => '删除站点';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return '删除“$name”？';
  }

  @override
  String get map_wardriveNoSamplesToExport => '没有可导出的 wardrive 样本。';

  @override
  String get map_wardriveExportShareText => 'meshcore-open wardrive 样本';

  @override
  String get map_wardriveSamplesExported => 'Wardrive 样本已导出为 JSON 文件。';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Wardrive 导出失败：$error';
  }

  @override
  String get map_wardriveImportSamples => '导入 wardrive 样本';

  @override
  String get map_wardriveImportHint => '在此粘贴导出的 wardrive JSON';

  @override
  String get map_wardriveNoNewSamplesImported => '没有导入新的 wardrive 样本。';

  @override
  String map_wardriveSamplesImported(int count) {
    return '已导入 $count 个 wardrive 样本。';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Wardrive 导入失败：$error';
  }

  @override
  String get map_wardriveNoSamplesToClear => '没有可清除的 wardrive 样本。';

  @override
  String get map_wardriveClearSamplesTitle => '清除 wardrive 样本？';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return '这将从此设备删除 $count 个已保存样本。';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive 样本已清除。';

  @override
  String get map_wardriveRepNoLocation => '中继器未提供位置信息';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return '请等待 $seconds 秒后再重试';
  }

  @override
  String get map_wardriveFollowMe => '跟随我的位置';

  @override
  String get map_wardriveDeleteBlock => '删除区块';

  @override
  String get map_wardriveInBackground => '在后台运行';

  @override
  String get map_wardriveContinuousGPS => '持续获取 GPS 位置';

  @override
  String get map_wardriveShowRepeaterCoverage => '显示覆盖区块';

  @override
  String get map_wardriveHideRepeaterCoverage => '隐藏覆盖区块';

  @override
  String get mapCache_title => '离线地图缓存';

  @override
  String get mapCache_selectAreaFirst => '请先选择要缓存的区域';

  @override
  String get mapCache_noTilesToDownload => '此区域没有可下载的瓦片';

  @override
  String get mapCache_downloadTilesTitle => '下载瓦片';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return '下载 $count 个瓦片以供离线使用？';
  }

  @override
  String get mapCache_downloadAction => '下载';

  @override
  String mapCache_cachedTiles(int count) {
    return '已缓存 $count 个瓦片';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '已缓存 $downloaded 个瓦片（$failed 个失败）';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => '清除离线缓存';

  @override
  String get mapCache_clearOfflineCachePrompt => '要清除所有缓存的地图瓦片吗？';

  @override
  String get mapCache_offlineCacheCleared => '离线缓存已清除';

  @override
  String get mapCache_noAreaSelected => '未选择区域';

  @override
  String get mapCache_cacheArea => '缓存区域';

  @override
  String get mapCache_useCurrentView => '使用当前视图';

  @override
  String get mapCache_zoomRange => '缩放范围';

  @override
  String mapCache_estimatedTiles(int count) {
    return '估计瓦片数：$count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return '已下载 $completed/$total';
  }

  @override
  String get mapCache_downloadTilesButton => '下载瓦片';

  @override
  String get mapCache_clearCacheButton => '清除缓存';

  @override
  String mapCache_failedDownloads(int count) {
    return '下载失败：$count';
  }

  @override
  String get mapCache_cachedTilesLabel => '已缓存的瓦片';

  @override
  String get mapCache_cachedTileSummaryLabel => '已缓存瓦片概况';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return '$source 已禁用离线批量下载。';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return '在此应用配置中，$source 的离线批量下载已禁用。';
  }

  @override
  String mapCache_summarySource(String source) {
    return '来源：$source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return '该来源的已缓存瓦片：$count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return '所选区域/缩放级别中已缓存：$count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return '缓存大小约为：$size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return '北 $north, 南 $south, 东 $east, 西 $west';
  }

  @override
  String get time_justNow => '刚才';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes分钟前';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours小时前';
  }

  @override
  String time_daysAgo(int days) {
    return '$days天前';
  }

  @override
  String get time_hour => '小时';

  @override
  String get time_hours => '小时';

  @override
  String get time_day => '天';

  @override
  String get time_days => '天';

  @override
  String get time_week => '周';

  @override
  String get time_weeks => '周';

  @override
  String get time_month => '月';

  @override
  String get time_months => '月';

  @override
  String get time_minutes => '分钟';

  @override
  String get time_allTime => '所有时间';

  @override
  String get dialog_disconnect => '断开';

  @override
  String get dialog_disconnectConfirm => '确定要断开与此设备的连接吗？';

  @override
  String get login_repeaterLogin => '转发节点登录';

  @override
  String get login_roomLogin => '房间服务器登录';

  @override
  String get login_password => '密码';

  @override
  String get login_enterPassword => '请输入密码';

  @override
  String get login_showPassword => '显示密码';

  @override
  String get login_hidePassword => '隐藏密码';

  @override
  String get login_savePassword => '保存密码';

  @override
  String get login_savePasswordSubtitle => '密码将安全地存储在此设备上';

  @override
  String get login_repeaterDescription => '管理员密码可解锁设置和 CLI。访客密码（或留空）仅允许查看状态。';

  @override
  String get login_roomDescription => '输入房间密码以获得访客或管理员访问权限。';

  @override
  String get login_advanced => '高级';

  @override
  String get login_routing => '路由';

  @override
  String get login_routingMode => '路由模式';

  @override
  String get login_autoUseSavedPath => '自动（使用保存的路径）';

  @override
  String get login_forceFloodMode => '强制泛洪模式';

  @override
  String get login_managePaths => '管理路径';

  @override
  String get login_login => '登录';

  @override
  String login_attempt(int current, int max) {
    return '尝试 $current/$max';
  }

  @override
  String login_failed(String error) {
    return '登录失败：$error';
  }

  @override
  String get login_failedMessage => '登录失败。可能是密码错误，或无法连接到转发节点。';

  @override
  String get common_reload => '重新加载';

  @override
  String get common_clearSearch => '清除搜索';

  @override
  String get path_currentPathLabel => '当前路径';

  @override
  String get path_noRepeatersFound => '未找到任何转发节点或房间服务器。';

  @override
  String get repeater_management => '转发节点管理';

  @override
  String get room_management => '房间服务器管理';

  @override
  String get repeater_guest => '转发节点信息';

  @override
  String get room_guest => '服务器信息';

  @override
  String get repeater_managementTools => '管理工具';

  @override
  String get repeater_guestTools => '访客工具';

  @override
  String get repeater_roleAdmin => '管理员';

  @override
  String get repeater_roleGuest => '访客';

  @override
  String get repeater_status => '状态';

  @override
  String get repeater_statusSubtitle => '查看转发节点状态、统计和邻居';

  @override
  String get repeater_telemetry => '遥测';

  @override
  String get repeater_telemetrySubtitle => '查看传感器和系统状态数据';

  @override
  String get repeater_cli => '命令行';

  @override
  String get repeater_cliSubtitle => '向转发节点发送命令';

  @override
  String get repeater_neighbors => '邻居';

  @override
  String get repeater_neighborsSubtitle => '查看邻居节点（零跳）';

  @override
  String get repeater_settings => '设置';

  @override
  String get repeater_settingsSubtitle => '配置转发节点参数';

  @override
  String get repeater_clockSyncAfterLogin => '登录后，自动同步时钟';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      '成功登录后自动发送 \"clock sync\" 命令。';

  @override
  String get repeater_statusTitle => '转发节点状态';

  @override
  String get repeater_routingMode => '路由模式';

  @override
  String get repeater_refresh => '刷新';

  @override
  String get repeater_statusRequestTimeout => '状态请求超时';

  @override
  String repeater_errorLoadingStatus(String error) {
    return '加载状态时出错：$error';
  }

  @override
  String get repeater_systemInformation => '系统信息';

  @override
  String get repeater_battery => '电池';

  @override
  String get repeater_clockAtLogin => '登录时的时钟';

  @override
  String get repeater_uptime => '运行时间';

  @override
  String get repeater_queueLength => '队列长度';

  @override
  String get repeater_debugFlags => '调试标志';

  @override
  String get repeater_radioStatistics => '无线电统计';

  @override
  String get repeater_lastRssi => '上次 RSSI';

  @override
  String get repeater_lastSnr => '上次 SNR';

  @override
  String get repeater_noiseFloor => '底噪';

  @override
  String get repeater_txAirtime => '发送空中时间';

  @override
  String get repeater_rxAirtime => '接收空中时间';

  @override
  String get repeater_chanUtil => '信道利用率';

  @override
  String get repeater_packetStatistics => '数据包统计';

  @override
  String get repeater_sent => '发送';

  @override
  String get repeater_received => '接收';

  @override
  String get repeater_duplicates => '重复';

  @override
  String get repeater_packetErrors => '数据包错误';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days天 $hours小时 $minutes分 $seconds秒';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return '总计：$total，泛洪：$flood，直连：$direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return '总计：$total，泛洪：$flood，直连：$direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return '泛洪：$flood，直连：$direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return '总计：$total';
  }

  @override
  String get repeater_settingsTitle => '转发节点设置';

  @override
  String get repeater_basicSettings => '基本设置';

  @override
  String get repeater_repeaterName => '转发节点名称';

  @override
  String get repeater_repeaterNameHelper => '此转发节点的显示名称';

  @override
  String get repeater_adminPassword => '管理员密码';

  @override
  String get repeater_adminPasswordHelper => '完整访问密码';

  @override
  String get repeater_guestPassword => '访客密码';

  @override
  String get repeater_guestPasswordHelper => '只读访问密码';

  @override
  String get repeater_radioSettings => '无线电设置';

  @override
  String get repeater_frequencyMhz => '频率 (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 兆赫';

  @override
  String get repeater_txPower => 'TX 功率';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => '带宽';

  @override
  String get repeater_spreadingFactor => '扩频因子';

  @override
  String get repeater_codingRate => '编码速率';

  @override
  String get repeater_locationSettings => '位置设置';

  @override
  String get repeater_latitude => '纬度';

  @override
  String get repeater_latitudeHelper => '十进制，例如 37.7749';

  @override
  String get repeater_longitude => '经度';

  @override
  String get repeater_longitudeHelper => '十进制，例如 -122.4194';

  @override
  String get repeater_features => '功能';

  @override
  String get repeater_packetForwarding => '数据包转发';

  @override
  String get repeater_packetForwardingSubtitle => '启用转发节点转发数据包';

  @override
  String get repeater_guestAccess => '访客访问';

  @override
  String get repeater_guestAccessSubtitle => '允许访客只读权限';

  @override
  String get repeater_privacyMode => '隐私模式';

  @override
  String get repeater_privacyModeSubtitle => '在广播中隐藏姓名/位置';

  @override
  String get repeater_advertisementSettings => '广播设置';

  @override
  String get repeater_localAdvertInterval => '本地广播间隔';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get repeater_floodAdvertInterval => '泛洪广播间隔';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours 小时';
  }

  @override
  String get repeater_encryptedAdvertInterval => '加密广播间隔';

  @override
  String get repeater_dangerZone => '危险设置';

  @override
  String get repeater_rebootRepeater => '重启转发节点';

  @override
  String get repeater_rebootRepeaterSubtitle => '重启转发节点设备';

  @override
  String get repeater_rebootRepeaterConfirm => '确定要重启此转发节点吗？';

  @override
  String get repeater_regenerateIdentityKey => '重新生成身份密钥';

  @override
  String get repeater_regenerateIdentityKeySubtitle => '生成新的公钥/私钥对';

  @override
  String get repeater_regenerateIdentityKeyConfirm => '这将为转发节点生成新身份，继续吗？';

  @override
  String get repeater_eraseFileSystem => '擦除文件系统';

  @override
  String get repeater_eraseFileSystemSubtitle => '格式化转发节点文件系统';

  @override
  String get repeater_eraseFileSystemConfirm => '警告：此操作将清除转发节点上的所有数据，且无法恢复！';

  @override
  String get repeater_eraseSerialOnly => '擦除功能仅可通过串行控制台使用。';

  @override
  String repeater_commandSent(String command) {
    return '命令已发送：$command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return '发送命令时出错：$error';
  }

  @override
  String get repeater_confirm => '确认';

  @override
  String get repeater_settingsSaved => '设置保存成功';

  @override
  String get repeater_rxGain => '增强的 RX 增益';

  @override
  String get repeater_rxGainHelper => '更高的灵敏度，更大的电流消耗（仅适用于 SX1262/SX1268）';

  @override
  String get repeater_refreshRxGain => '刷新增强 RX 增益';

  @override
  String get repeater_multiAcks => '多重确认';

  @override
  String get repeater_multiAcksSubtitle => '通过多个路径确认消息，以提高传递效率。';

  @override
  String get repeater_refreshMultiAcks => '刷新多重确认';

  @override
  String get repeater_networkHealth => '网络健康';

  @override
  String get repeater_loopDetect => '循环检测';

  @override
  String get repeater_loopDetectHelper => '丢弃看起来像路由环路的泛洪数据包';

  @override
  String get repeater_loopDetectOff => '关闭';

  @override
  String get repeater_loopDetectMinimal => '最少';

  @override
  String get repeater_loopDetectModerate => '适度的';

  @override
  String get repeater_loopDetectStrict => '严格';

  @override
  String get repeater_dutyCycle => '工作周期';

  @override
  String get repeater_dutyCycleHelper => '最大空中时间占比';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => '操作员信息';

  @override
  String get repeater_ownerInfoHelper => '此转发节点的公开元数据';

  @override
  String get repeater_refreshOwnerInfo => '刷新操作员信息';

  @override
  String get repeater_floodMax => '泛洪最大跳数';

  @override
  String get repeater_floodMaxHelper => '泛洪数据包可经过的最大跳数 (0-64)';

  @override
  String get repeater_advancedSettings => '高级';

  @override
  String get repeater_advancedSettingsSubtitle => '高级操作员使用的调节旋钮';

  @override
  String get repeater_pathHashMode => '路径哈希模式';

  @override
  String get repeater_pathHashModeHelper =>
      '此中继器发送的通告在路径中使用的 ID 大小：1 字节（256 个 ID，最多 64 跳）、2 字节（约 6.5 万个 ID，最多 32 跳）、3 字节（约 1600 万个 ID，最多 21 跳）。不影响转发：v1.14 及更新版本的中继器转发所有大小，但旧版固件会丢弃带有 2 或 3 字节 ID 的数据包。';

  @override
  String get repeater_keySettings => '更改节点密钥';

  @override
  String get repeater_keySettingsSubtitle => '更改公钥/私钥对';

  @override
  String get repeater_prvKey => '私钥';

  @override
  String get repeater_prvKeyHelper => '新私钥——128 个字符的十六进制字符串。';

  @override
  String get repeater_generatePrvKey => '生成随机密钥对';

  @override
  String get repeater_stopGeneratingPrvKey => '中断密钥对搜索';

  @override
  String get repeater_pubKey => '公钥';

  @override
  String get repeater_pubKeyHelper => '这是与生成的私钥对应的公钥，无法直接设置。';

  @override
  String get repeater_pubKeyPrefix => '期望的前缀';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return '搜索以这些十六进制字符开头的公钥。预计尝试次数：$tries。';
  }

  @override
  String get repeater_txDelay => '泛洪发送延迟';

  @override
  String get repeater_txDelayHelper =>
      '泛洪流量的重传间隔，以数据包空中时间的倍数表示（0-2，默认 0.5）。值越高冲突越少，但投递越慢。';

  @override
  String get repeater_directTxDelay => '直接的 TX 延迟';

  @override
  String get repeater_directTxDelayHelper =>
      '直连（非泛洪）流量的重传间隔，以数据包空中时间的倍数表示（0-2，默认 0.3）。';

  @override
  String get repeater_intThresh => '干扰阈值';

  @override
  String get repeater_intThreshHelper =>
      '将阈值传递给射频信号的噪声水平校准，使其能够拒绝高于该水平的干扰。 0 表示禁用——只有在您在嘈杂频段中看到 RX 错误时才启用。';

  @override
  String get repeater_agcResetInterval => 'AGC 重置间隔';

  @override
  String get repeater_agcResetIntervalHelper =>
      '定期重置无线电的自动增益控制，以便从卡死的增益状态中恢复。单位为秒，向下取整为 4 的倍数。0 表示禁用定期重置。';

  @override
  String get repeater_actionsTitle => '操作';

  @override
  String get repeater_sendAdvert => '发送泛洪广播';

  @override
  String get repeater_sendAdvertSubtitle => '通过网络发送泛洪广播';

  @override
  String get repeater_sendAdvertZeroHop => '发送零跳广播';

  @override
  String get repeater_sendAdvertZeroHopSubtitle => '发送单跳广播（不经中继）';

  @override
  String get repeater_clockSync => '现在同步时钟';

  @override
  String get repeater_clockSyncSubtitle => '将手机时间推送到中继器';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action 成功';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action 失败：$error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded => '设置已保存 — 重启中继器以应用';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return '部分设置失败：$failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return '保存设置时出错：$error';
  }

  @override
  String get repeater_refreshBasicSettings => '刷新基本设置';

  @override
  String get repeater_refreshRadioSettings => '刷新无线电设置';

  @override
  String get repeater_refreshTxPower => '刷新 TX 功率';

  @override
  String get repeater_refreshPacketForwarding => '刷新包转发';

  @override
  String get repeater_refreshGuestAccess => '刷新访客权限';

  @override
  String get repeater_refreshPrivacyMode => '刷新隐私模式';

  @override
  String get repeater_refreshAll => '全部刷新';

  @override
  String get repeater_settingsNotLoaded => '尚未从此中继器加载设置。';

  @override
  String get repeater_settingsLoadIncomplete => '部分设置无法加载。请使用刷新按钮重试。';

  @override
  String repeater_refreshed(String label) {
    return '$label 已刷新';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return '刷新 $label 时出错';
  }

  @override
  String get repeater_cliTitle => '转发节点命令行';

  @override
  String get repeater_debugNextCommand => '调试下一条命令';

  @override
  String get repeater_commandHelp => '命令帮助';

  @override
  String get repeater_clearHistory => '清除历史';

  @override
  String get repeater_noCommandsSent => '尚未发送命令';

  @override
  String get repeater_typeCommandOrUseQuick => '输入命令或使用快捷命令';

  @override
  String get repeater_enterCommandHint => '输入命令...';

  @override
  String get repeater_previousCommand => '上一条命令';

  @override
  String get repeater_nextCommand => '下一条命令';

  @override
  String get repeater_enterCommandFirst => '请先输入命令';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI 命令帧';

  @override
  String repeater_cliCommandError(String error) {
    return '错误：$error';
  }

  @override
  String get repeater_cliQuickGetName => '获取名称';

  @override
  String get repeater_cliQuickGetRadio => '获取无线电设置';

  @override
  String get repeater_cliQuickGetTx => '获取 TX';

  @override
  String get repeater_cliQuickNeighbors => '邻居';

  @override
  String get repeater_cliQuickVersion => '版本';

  @override
  String get repeater_cliQuickAdvertise => '发送广播';

  @override
  String get repeater_cliQuickClock => '时钟';

  @override
  String get repeater_cliQuickClockSync => '同步时钟';

  @override
  String get repeater_cliQuickDiscovery => '发现邻居';

  @override
  String get repeater_cliHelpAdvert => '发送广播包';

  @override
  String get repeater_cliHelpReboot => '重启设备。（注意：可能会收到超时错误，属于正常现象）';

  @override
  String get repeater_cliHelpClock => '显示设备当前时间';

  @override
  String get repeater_cliHelpPassword => '设置新的管理员密码';

  @override
  String get repeater_cliHelpVersion => '显示设备版本和固件构建日期';

  @override
  String get repeater_cliHelpClearStats => '重置各种统计数据';

  @override
  String get repeater_cliHelpSetAf => '设置空中时间因子（air-time-factor）。';

  @override
  String get repeater_cliHelpSetTx => '设置 LoRa 发射功率 (dBm)（重启生效）';

  @override
  String get repeater_cliHelpSetRepeat => '启用或禁用此节点的转发功能';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '（房间服务器）设为 \'on\' 时允许空密码登录，但不能在房间中发帖（仅只读）。';

  @override
  String get repeater_cliHelpSetFloodMax => '设置传入泛洪数据包的最大跳数（≥ 该值则不转发）';

  @override
  String get repeater_cliHelpSetIntThresh =>
      '设置干扰阈值（dB）。默认值为 14。设为 0 可禁用信道干扰检测。';

  @override
  String get repeater_cliHelpSetAgcResetInterval => '设置 AGC 重置间隔（秒），设为0禁用';

  @override
  String get repeater_cliHelpSetMultiAcks => '启用或禁用“多重确认”功能';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      '设置发送本地（零跳）广播包的定时间隔（分钟）。设为 0 可禁用。';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval => '设置泛洪广播间隔（小时），设为0禁用';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      '设置/更新访客密码。（对于转发节点，访客登录后可以发送 \"Get Stats\" 请求）';

  @override
  String get repeater_cliHelpSetName => '设置广播名称';

  @override
  String get repeater_cliHelpSetLat => '设置广播纬度（十进制）';

  @override
  String get repeater_cliHelpSetLon => '设置广播经度（十进制）';

  @override
  String get repeater_cliHelpSetRadio =>
      '设置全新的无线电参数并保存到首选项。需要执行 \"reboot\" 命令才能生效。';

  @override
  String get repeater_cliHelpSetRxDelay =>
      '（实验性）设置接收延迟的基数（须 > 1 才生效），根据信号强度/评分对接收到的数据包施加轻微延迟。设为 0 可禁用。';

  @override
  String get repeater_cliHelpSetTxDelay =>
      '设置一个因子，与泛洪模式数据包的空中时间相乘，并结合随机时隙机制来延迟其转发。（以降低冲突的可能性）';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      '与 txdelay 相同，但用于对直连模式数据包的转发施加随机延迟。';

  @override
  String get repeater_cliHelpSetBridgeEnabled => '启用/禁用桥接';

  @override
  String get repeater_cliHelpSetBridgeDelay => '设置桥接转发延迟';

  @override
  String get repeater_cliHelpSetBridgeSource => '选择桥接器转发接收或发送的数据包';

  @override
  String get repeater_cliHelpSetBridgeBaud => '设置 RS232 桥接串口波特率';

  @override
  String get repeater_cliHelpSetBridgeSecret => '设置 ESPNOW 桥接密钥';

  @override
  String get repeater_cliHelpSetAdcMultiplier => '设置电池电压校正系数（特定板支持）';

  @override
  String get repeater_cliHelpTempRadio => '临时设置无线电参数指定分钟，之后恢复（不保存）';

  @override
  String get repeater_cliHelpSetPerm =>
      '修改 ACL。如果 \"permissions\" 为零，则删除匹配的条目（按公钥前缀）。如果 pubkey-hex 为完整长度且当前不在 ACL 中，则添加新条目。按匹配的公钥前缀更新条目。权限位因固件角色而异，但低 2 位为：0（访客）、1（只读）、2（读写）、3（管理员）';

  @override
  String get repeater_cliHelpGetBridgeType => '获取桥接类型：none、rs232、espnow';

  @override
  String get repeater_cliHelpLogStart => '开始记录数据包到文件系统';

  @override
  String get repeater_cliHelpLogStop => '停止记录数据包';

  @override
  String get repeater_cliHelpLogErase => '删除所有记录的数据包';

  @override
  String get repeater_cliHelpNeighbors =>
      '显示通过零跳广播收到的其他转发节点列表。每行格式为 id-prefix-hex:timestamp:snr×4';

  @override
  String get repeater_cliHelpNeighborRemove => '从邻居列表删除第一个匹配项（通过公钥前缀）';

  @override
  String get repeater_cliHelpRegion => '（仅串口）列出所有定义区域及当前泛洪权限';

  @override
  String get repeater_cliHelpRegionLoad =>
      '注意：这是一个特殊的多命令调用。随后的每条命令都是一个区域名称（用空格缩进表示父级层次，至少一个空格）。发送空行/空命令即结束。';

  @override
  String get repeater_cliHelpRegionGet =>
      '搜索具有给定名称前缀的区域（或用 \"*\" 表示全局范围）。回复格式为 \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut => '添加或更新区域定义';

  @override
  String get repeater_cliHelpRegionRemove =>
      '删除具有给定名称的区域定义。（名称必须完全匹配，且该区域不能有子区域）';

  @override
  String get repeater_cliHelpRegionAllowf =>
      '为指定区域设置泛洪（\'F\'lood）权限。（\'*\' 表示全局/旧版范围）';

  @override
  String get repeater_cliHelpRegionDenyf =>
      '移除指定区域的泛洪（\'F\'lood）权限。（注意：目前不建议对全局/旧版范围使用此命令！）';

  @override
  String get repeater_cliHelpRegionHome => '回复当前的“主”区域。（尚未在任何地方应用，保留供将来使用）';

  @override
  String get repeater_cliHelpRegionHomeSet => '设置“主”区域';

  @override
  String get repeater_cliHelpRegionSave => '保存区域列表到存储';

  @override
  String get repeater_cliHelpGps =>
      '显示 GPS 状态。GPS 关闭时仅回复 off；开启时回复 on、status、fix 和卫星数量';

  @override
  String get repeater_cliHelpGpsOnOff => '切换 GPS 电源';

  @override
  String get repeater_cliHelpGpsSync => '将节点时间与 GPS 同步';

  @override
  String get repeater_cliHelpGpsSetLoc => '将节点坐标设为 GPS 坐标并保存';

  @override
  String get repeater_cliHelpGpsAdvert =>
      '显示节点广播中的位置配置：\n- none：不在广播中包含位置\n- share：共享 GPS 位置（来自 SensorManager）\n- prefs：广播首选项中保存的位置';

  @override
  String get repeater_cliHelpGpsAdvertSet => '设置广播位置配置';

  @override
  String get repeater_commandsListTitle => '命令列表';

  @override
  String get repeater_commandsListNote => '注意：多数 set 命令也有对应的 get 命令';

  @override
  String get repeater_general => '通用';

  @override
  String get repeater_settingsCategory => '设置';

  @override
  String get repeater_bridge => '桥接';

  @override
  String get repeater_logging => '日志';

  @override
  String get repeater_neighborsRepeaterOnly => '邻居（仅转发节点）';

  @override
  String get repeater_regionManagementRepeaterOnly => '区域管理（仅转发节点）';

  @override
  String get repeater_regionNote => '区域命令用于管理区域定义和权限';

  @override
  String get repeater_gpsManagement => 'GPS 管理';

  @override
  String get repeater_gpsNote => 'gps 命令用于管理与位置相关的内容。';

  @override
  String get repeater_getCategory => '获取值';

  @override
  String get repeater_powerMgmt => '电源管理';

  @override
  String get repeater_sensors => '传感器';

  @override
  String get repeater_cliHelpPowerOff => '关闭设备。（不应有任何响应）';

  @override
  String get repeater_cliHelpClkReboot => '将时钟重置为已知的时间点，并重启设备。';

  @override
  String get repeater_cliHelpAdvertZeroHop => '发送零跳广播（仅限直接邻居）。';

  @override
  String get repeater_cliHelpStartOta => '在支持的板上启动通过空中进行固件更新。';

  @override
  String get repeater_cliHelpTime => '将设备时钟设置为给定的 Unix 纪元秒。时钟不能倒退。';

  @override
  String get repeater_cliHelpBoard => '显示制造商/硬件标识。';

  @override
  String get repeater_cliHelpDiscoverNeighbors => '向附近的邻居发送节点发现请求。（仅限中继器）';

  @override
  String get repeater_cliHelpPowersaving => '显示节能模式是否已开启或已关闭。';

  @override
  String get repeater_cliHelpPowersavingOnOff => '启用或禁用节能模式（如果支持）。';

  @override
  String get repeater_cliHelpErase => '（仅限串口）格式化设备的文件系统。清除所有设置和联系人。';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      '设置允许的最大发射占空比百分比（1-100）。内部会相应调整空中时间因子。';

  @override
  String get repeater_cliHelpSetPrvKey => '替换设备身份私钥。需要重启才能应用。会生成新的公钥。';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '（仅适用于 SX126x 芯片） 启用增强型 RX 增益，以在较高电流下提高灵敏度。';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      '设置广播中包含的所有者联系信息字符串。使用 \'|\' 作为换行符。';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      '设置路径哈希模式：本节点发送的泛洪数据包路径中，每一跳的哈希占多少字节。0 = 1 字节，1 = 2 字节，2 = 3 字节。';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      '设置路由环路检测的灵敏度：off、minimal、moderate 或 strict。';

  @override
  String get repeater_cliHelpSetFreq =>
      '（仅限串口）仅快速设置频率。需要重启。设置完整无线电参数时建议使用 \"set radio\"。';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '（仅适用于 ESPNow 桥）设置桥使用的 WiFi 频道（1-14）。';

  @override
  String get repeater_cliHelpGetName => '显示配置的节点名称。';

  @override
  String get repeater_cliHelpGetRole => '显示固件的功能（如：中继器、房间服务器等）。';

  @override
  String get repeater_cliHelpGetPublicKey => '显示设备的公钥。';

  @override
  String get repeater_cliHelpGetPrvKey => '（仅限串口）显示设备的私钥。请将其视为机密信息。';

  @override
  String get repeater_cliHelpGetRepeat => '显示数据包转发（作为中继器）是否已启用或已禁用。';

  @override
  String get repeater_cliHelpGetTx => '显示当前的发射功率（以dBm为单位）。';

  @override
  String get repeater_cliHelpGetFreq => '显示配置的射频频率（以兆赫兹为单位）。';

  @override
  String get repeater_cliHelpGetRadio => '显示完整的无线电参数：频率、带宽、扩频因子、编码速率。';

  @override
  String get repeater_cliHelpGetRadioRxGain => '（仅适用于 SX126x 模块）显示 RX 放大器的状态。';

  @override
  String get repeater_cliHelpGetAf => '显示当前的空中时间因子。';

  @override
  String get repeater_cliHelpGetDutyCycle => '显示当前允许的占空比（以百分比表示）。';

  @override
  String get repeater_cliHelpGetIntThresh => '显示信道干扰阈值（以dB为单位）。';

  @override
  String get repeater_cliHelpGetAgcResetInterval => '显示 AGC 重置的间隔时间（以秒为单位）。';

  @override
  String get repeater_cliHelpGetMultiAcks => '显示双重确认模式是否已启用（1）或已禁用（0）。';

  @override
  String get repeater_cliHelpGetAllowReadOnly => '显示是否允许访客仅限查看权限。';

  @override
  String get repeater_cliHelpGetAdvertInterval => '显示本地广播的时间间隔，单位为分钟。';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval => '显示泛洪广播的时间间隔，单位为小时。';

  @override
  String get repeater_cliHelpGetGuestPassword => '显示已配置的访客密码。';

  @override
  String get repeater_cliHelpGetLat => '显示已配置的纬度。';

  @override
  String get repeater_cliHelpGetLon => '显示已配置的经度。';

  @override
  String get repeater_cliHelpGetRxDelay => '显示 rxdelay 的基本值。';

  @override
  String get repeater_cliHelpGetTxDelay => '显示泛洪模式下的 txdelay 系数。';

  @override
  String get repeater_cliHelpGetDirectTxDelay => '显示直连模式下的 txdelay 系数。';

  @override
  String get repeater_cliHelpGetFloodMax => '显示泛洪的最大跳数。';

  @override
  String get repeater_cliHelpGetOwnerInfo => '显示所有者的联系信息。';

  @override
  String get repeater_cliHelpGetPathHashMode => '显示路径哈希模式（0/1/2）。';

  @override
  String get repeater_cliHelpGetLoopDetect => '显示循环检测的灵敏度。';

  @override
  String get repeater_cliHelpGetAcl => '（仅限串口）列出中继器上的访问控制条目。';

  @override
  String get repeater_cliHelpGetBridgeEnabled => '显示桥是否已启用。';

  @override
  String get repeater_cliHelpGetBridgeDelay => '显示桥接延迟，单位为毫秒。';

  @override
  String get repeater_cliHelpGetBridgeSource => '显示桥接记录的是 RX 还是 TX 数据包。';

  @override
  String get repeater_cliHelpGetBridgeBaud => '（仅限 RS232 桥）显示桥的波特率。';

  @override
  String get repeater_cliHelpGetBridgeChannel => '（仅适用于 ESPNow 桥）显示桥的 WiFi 通道。';

  @override
  String get repeater_cliHelpGetBridgeSecret => '（仅适用于 ESPNow 桥）显示桥的共享密钥。';

  @override
  String get repeater_cliHelpGetBootloaderVer => '（仅适用于NRF52）显示引导程序版本。';

  @override
  String get repeater_cliHelpGetAdcMultiplier => '显示 ADC 乘数（电池电压缩放）。';

  @override
  String get repeater_cliHelpGetPwrMgtSupport => '报告该板是否支持电源管理功能。';

  @override
  String get repeater_cliHelpGetPwrMgtSource => '显示当前的电源：外部电源或电池。';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason => '显示最近的重置和关闭原因。';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv => '显示启动时的电池电压，单位为毫伏 (mV)。';

  @override
  String get repeater_cliHelpSensorGet => '根据键名读取自定义传感器设置。';

  @override
  String get repeater_cliHelpSensorSet => '写入自定义传感器设置。';

  @override
  String get repeater_cliHelpSensorList => '列出所有自定义传感器设置，并按可选的起始索引进行分页显示。';

  @override
  String get repeater_cliHelpRegionDefault => '显示当前默认的区域范围。';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      '设置默认的区域范围。使用 \"<null>\" 可以清除。';

  @override
  String get repeater_cliHelpRegionListAllowed => '列出允许泛洪流量的区域。';

  @override
  String get repeater_cliHelpRegionListDenied => '列出禁止泛洪流量的区域。';

  @override
  String get repeater_cliHelpStatsPackets => '（仅限串口）显示数据包级别的统计信息。';

  @override
  String get repeater_cliHelpStatsRadio => '（仅限串口）显示无线电统计信息。';

  @override
  String get repeater_cliHelpStatsCore => '（仅限串口）显示核心固件统计信息。';

  @override
  String get telemetry_receivedData => '接收到的遥测数据';

  @override
  String get telemetry_requestTimeout => '遥测请求超时';

  @override
  String telemetry_errorLoading(String error) {
    return '加载遥测数据时出错：$error';
  }

  @override
  String get telemetry_noData => '暂无遥测数据';

  @override
  String telemetry_channelTitle(int channel) {
    return '通道 $channel';
  }

  @override
  String get telemetry_batteryLabel => '电池';

  @override
  String get telemetry_voltageLabel => '电压';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU 温度';

  @override
  String get telemetry_temperatureLabel => '温度';

  @override
  String get telemetry_currentLabel => '电流';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / ${volts}V';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '$volts伏';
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
  String get telemetry_digitalInputLabel => '数字输入';

  @override
  String get telemetry_digitalOutputLabel => '数字输出';

  @override
  String get telemetry_analogInputLabel => '模拟输入';

  @override
  String get telemetry_analogOutputLabel => '模拟输出';

  @override
  String get telemetry_genericLabel => '通用传感器';

  @override
  String get telemetry_luminosityLabel => '照度';

  @override
  String get telemetry_presenceLabel => '存在检测';

  @override
  String get telemetry_humidityLabel => '湿度';

  @override
  String get telemetry_accelerometerLabel => '加速度计';

  @override
  String get telemetry_pressureLabel => '气压';

  @override
  String get telemetry_altitudeLabel => '高度';

  @override
  String get telemetry_frequencyLabel => '频率';

  @override
  String get telemetry_percentageLabel => '百分比';

  @override
  String get telemetry_concentrationLabel => '浓度';

  @override
  String get telemetry_powerLabel => '功率';

  @override
  String get telemetry_calculatedPowerLabel => '计算功率（V × I）';

  @override
  String get telemetry_distanceLabel => '距离';

  @override
  String get telemetry_energyLabel => '能量';

  @override
  String get telemetry_directionLabel => '方向';

  @override
  String get telemetry_timeLabel => '时间';

  @override
  String get telemetry_gyrometerLabel => '陀螺仪';

  @override
  String get telemetry_colourLabel => '颜色';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => '开关';

  @override
  String get telemetry_polylineLabel => '折线';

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
  String get telemetry_autoFetchQuantity => '请求次数';

  @override
  String get telemetry_error => '无法获取数据';

  @override
  String get neighbors_receivedData => '已接收邻居信息';

  @override
  String get neighbors_requestTimedOut => '邻居请求超时';

  @override
  String neighbors_errorLoading(String error) {
    return '加载邻居时出错：$error';
  }

  @override
  String get neighbors_repeatersNeighbors => '转发节点的邻居';

  @override
  String get neighbors_noData => '暂无邻居信息';

  @override
  String neighbors_unknownContact(String pubkey) {
    return '未知 $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return '听到：$time前';
  }

  @override
  String get channelPath_title => '数据包路径';

  @override
  String get channelPath_viewMap => '查看地图';

  @override
  String get channelPath_otherObservedPaths => '其他观察到的路径';

  @override
  String get channelPath_repeaterHops => '中继跳';

  @override
  String get channelPath_repeaterHopsHighTimeout => '延长路径追踪超时（10 秒 × 跳数）';

  @override
  String get channelPath_noHopDetails => '此数据包未提供跳的详细信息';

  @override
  String get channelPath_messageDetails => '消息详情';

  @override
  String get channelPath_senderLabel => '发送者';

  @override
  String get channelPath_timeLabel => '接收/创建时间';

  @override
  String get channelPath_repeatsLabel => '转发次数';

  @override
  String channelPath_pathLabel(int index) {
    return '路径 $index';
  }

  @override
  String get channelPath_observedLabel => '观察到的';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return '观察到的路径 $index • $hops';
  }

  @override
  String get channelPath_noLocationData => '无位置信息';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => '未知';

  @override
  String get channelPath_floodPath => '泛洪';

  @override
  String get channelPath_directPath => '直连';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 / $total 跳';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed / $total 跳';
  }

  @override
  String get channelPath_mapTitle => '路径地图';

  @override
  String get channelPath_noRepeaterLocations => '此路径上没有可用的转发节点位置信息';

  @override
  String channelPath_primaryPath(int index) {
    return '路径 $index（主要）';
  }

  @override
  String get channelPath_pathLabelTitle => '路径';

  @override
  String get channelPath_observedPathHeader => '观察到的路径';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable => '此数据包暂无跳的详细信息';

  @override
  String get channelPath_unknownRepeater => '未知转发节点';

  @override
  String get channelPath_outgoingSentByRadioAt => '等待通过无线电发送，秒';

  @override
  String get community_title => '社区';

  @override
  String get community_create => '创建社区';

  @override
  String get community_createDesc => '创建新社区并通过二维码分享。';

  @override
  String get community_join => '加入';

  @override
  String get community_joinTitle => '加入社区';

  @override
  String community_joinConfirmation(String name) {
    return '是否加入社区 \"$name\"？';
  }

  @override
  String get community_scanQr => '扫描社区二维码';

  @override
  String get community_scanInstructions => '将摄像头对准社区的二维码';

  @override
  String get community_showQr => '显示二维码';

  @override
  String get community_publicChannel => '社区公共频道';

  @override
  String get community_hashtagChannel => '社区标签频道';

  @override
  String get community_name => '社区名称';

  @override
  String get community_enterName => '请输入社区名称';

  @override
  String community_created(String name) {
    return '社区 \"$name\" 已创建';
  }

  @override
  String community_joined(String name) {
    return '已加入社区 \"$name\"';
  }

  @override
  String get community_qrTitle => '分享社区';

  @override
  String community_qrInstructions(String name) {
    return '扫描此二维码加入 \"$name\"';
  }

  @override
  String get community_hashtagPrivacyHint => '仅社区成员可加入社区标签频道。';

  @override
  String get community_invalidQrCode => '无效的社区二维码';

  @override
  String get community_alreadyMember => '已是成员';

  @override
  String community_alreadyMemberMessage(String name) {
    return '您已是 \"$name\" 的成员。';
  }

  @override
  String get community_addPublicChannel => '添加社区公共频道';

  @override
  String get community_addPublicChannelHint => '自动添加此社区的公共频道';

  @override
  String get community_noCommunities => '尚未加入任何社区。';

  @override
  String get community_scanOrCreate => '扫描二维码或创建社区以开始。';

  @override
  String get community_manageCommunities => '管理社区';

  @override
  String get community_delete => '退出社区';

  @override
  String community_deleteConfirm(String name) {
    return '是否退出 \"$name\"？';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return '这将同时删除 $count 个频道及其所有消息。';
  }

  @override
  String community_deleted(String name) {
    return '已退出社区 \"$name\"';
  }

  @override
  String get community_regenerateSecret => '重新生成密钥';

  @override
  String community_regenerateSecretConfirm(String name) {
    return '是否为 \"$name\" 重新生成密钥？所有成员需扫描新的二维码才能继续通信。';
  }

  @override
  String get community_regenerate => '重新生成';

  @override
  String community_secretRegenerated(String name) {
    return '已为 \"$name\" 重新生成密钥';
  }

  @override
  String get community_updateSecret => '更新密钥';

  @override
  String community_secretUpdated(String name) {
    return '“$name”的密钥已更新';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return '扫描新二维码以更新 \"$name\" 的密钥';
  }

  @override
  String get community_addHashtagChannel => '添加社区标签频道';

  @override
  String get community_addHashtagChannelDesc => '为此社区创建标签频道';

  @override
  String get community_selectCommunity => '选择社区';

  @override
  String get community_regularHashtag => '普通标签';

  @override
  String get community_regularHashtagDesc => '公共标签频道（任何人都可参与）';

  @override
  String get community_communityHashtag => '社区标签';

  @override
  String get community_communityHashtagDesc => '仅限社区成员';

  @override
  String community_forCommunity(String name) {
    return '为 $name';
  }

  @override
  String get listFilter_tooltip => '筛选与排序';

  @override
  String get listFilter_sortBy => '排序方式';

  @override
  String get listFilter_latestMessages => '最新消息';

  @override
  String get listFilter_heardRecently => '最近听到';

  @override
  String get listFilter_az => 'A到Z';

  @override
  String get listFilter_filters => '筛选';

  @override
  String get listFilter_all => '全部';

  @override
  String get listFilter_favorites => '收藏';

  @override
  String get listFilter_addToFavorites => '添加到收藏';

  @override
  String get listFilter_removeFromFavorites => '从收藏中移除';

  @override
  String get listFilter_removeFromWardrive => '在 Wardrive 中忽略';

  @override
  String get listFilter_returnToWardrive => '在 Wardrive 中计入';

  @override
  String get listFilter_users => '用户';

  @override
  String get listFilter_repeaters => '转发节点';

  @override
  String get listFilter_roomServers => '房间服务器';

  @override
  String get listFilter_unreadOnly => '仅显示未读';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => '新建分组';

  @override
  String get pathTrace_you => '我自己';

  @override
  String get pathTrace_failed => '路径追踪失败。';

  @override
  String get pathTrace_notAvailable => '无法获取路径信息。';

  @override
  String get pathTrace_refreshTooltip => '刷新路径追踪';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip => '该跳已确认，但未直接收到回声';

  @override
  String get pathTrace_someHopsNoLocation => '某些跳缺少位置信息！';

  @override
  String get pathTrace_clearTooltip => '清除路径';

  @override
  String get losSelectStartEnd => '选择 LOS 的起始节点和结束节点。';

  @override
  String losRunFailed(String error) {
    return '视线检查失败：$error';
  }

  @override
  String get losClearAllPoints => '清除所有点';

  @override
  String get losRunToViewElevationProfile => '运行 LOS 查看高程剖面';

  @override
  String get losMenuTitle => 'LOS 菜单';

  @override
  String get losMenuSubtitle => '点击节点或长按地图以获取自定义点';

  @override
  String get losShowDisplayNodes => '显示显示节点';

  @override
  String get losCustomPoints => '自定义点';

  @override
  String losCustomPointLabel(int index) {
    return '自定义 $index';
  }

  @override
  String get losPointA => 'A点';

  @override
  String get losPointB => 'B点';

  @override
  String losAntennaA(String value, String unit) {
    return '天线 A： $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return '天线 B：$value $unit';
  }

  @override
  String get losRun => '运行视距';

  @override
  String get losNoElevationData => '无海拔数据';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit，视距畅通，最小净空 $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit，被 $obstruction $heightUnit 阻止';
  }

  @override
  String get losStatusChecking => 'LOS：正在检查...';

  @override
  String get losStatusNoData => 'LOS：无数据';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS：$clear/$total 畅通，$blocked 受阻，$unknown 未知';
  }

  @override
  String get losErrorElevationUnavailable => '一个或多个样本的海拔数据不可用。';

  @override
  String get losErrorInvalidInput => '用于 LOS 计算的点/高程数据无效。';

  @override
  String get losRenameCustomPoint => '重命名自定义点';

  @override
  String get losPointName => '点名称';

  @override
  String get losShowPanelTooltip => '显示 LOS 面板';

  @override
  String get losHidePanelTooltip => '隐藏 LOS 面板';

  @override
  String get losElevationAttribution => '高程数据：Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => '无线电地平线';

  @override
  String get losLegendLosBeam => '视距波束';

  @override
  String get losLegendTerrain => '地形';

  @override
  String get losBlockedSpotsTitle => '受阻点';

  @override
  String get losBlockedSpotsHint => '点击受阻点，在地图上突出显示它。';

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
  String get losSelectedObstructionTitle => '所选障碍物';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return '被 $obstruction $heightUnit 遮挡，距 A $distanceFromA，距 B $distanceFromB（$distanceUnit）。';
  }

  @override
  String get losFrequencyLabel => '频率';

  @override
  String get losFrequencyInfoTooltip => '查看计算详情';

  @override
  String get losFrequencyDialogTitle => '无线电地平线计算';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return '从 $baselineFreq MHz 处的 k=$baselineK 开始，计算将当前 $frequencyMHz MHz 频段的 k 因子调整为 $kFactor，该因子定义了弯曲的无线电范围上限。';
  }

  @override
  String get contacts_pathTrace => '路径追踪';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => '追踪到转发节点的路径';

  @override
  String get contacts_repeaterPing => 'Ping 转发节点';

  @override
  String get contacts_roomPathTrace => '追踪到房间服务器的路径';

  @override
  String get contacts_roomPing => 'Ping 房间服务器';

  @override
  String get contacts_chatTraceRoute => '路由追踪';

  @override
  String contacts_pathTraceTo(String name) {
    return '追踪至 $name 的路径';
  }

  @override
  String get contacts_clipboardEmpty => '剪贴板为空';

  @override
  String get contacts_invalidAdvertFormat => '无效的联系人信息格式';

  @override
  String get contacts_contactImported => '联系人已导入';

  @override
  String get contacts_contactImportFailed => '导入联系人失败。';

  @override
  String get discoveredContacts_export => '导出已发现的联系人';

  @override
  String get discoveredContacts_import => '导入已发现的联系人';

  @override
  String discoveredContacts_exported(String path) {
    return '已将已发现的联系人导出到$path。';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return '导出已发现的联系人失败：$error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '已导入$count个已发现的联系人。';
  }

  @override
  String get discoveredContacts_importNoContacts => '在导入文件中未找到联系人。';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return '已导入：$imported，已跳过（已存在）：$skipped，无法读取的条目：$invalid。';
  }

  @override
  String get discoveredContacts_importInvalidFile => '该文件不是已发现联系人的导出文件。';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return '导入文件过大（最大 $maxMb MB）。';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return '导入已发现的联系人失败：$error';
  }

  @override
  String get contacts_zeroHopAdvert => '发送零跳广播';

  @override
  String get contacts_floodAdvert => '发送泛洪广播';

  @override
  String get contacts_copyAdvertToClipboard => '复制本节点的 meshcore:// 链接';

  @override
  String get contacts_addContactFromClipboard =>
      '通过剪贴板中的 «meshcore://» 链接添加联系人';

  @override
  String get contacts_scanQrCode => '扫描二维码';

  @override
  String get contacts_scanQrInstructions => '将摄像头对准 MeshCore 联系人二维码';

  @override
  String get contacts_qrFromGallery => '从相册扫描二维码';

  @override
  String get contacts_noQrCodeFound => '所选图片中未找到二维码。';

  @override
  String get contacts_qrGalleryFailed => '无法打开相册。';

  @override
  String get contacts_ShareContact => '复制联系人信息到剪贴板';

  @override
  String get contacts_ShareContactZeroHop => '通过广播分享联系人';

  @override
  String get contacts_zeroHopContactAdvertSent => '已通过广播发送联系人。';

  @override
  String get contacts_zeroHopContactAdvertFailed => '发送联系人广播失败。';

  @override
  String get contacts_contactAdvertCopied => '广播已复制到剪贴板。';

  @override
  String get contacts_contactAdvertCopyFailed => '复制广播到剪贴板失败。';

  @override
  String get notification_activityTitle => 'MeshCore 活动';

  @override
  String notification_messagesCount(int count) {
    return '$count 条消息';
  }

  @override
  String notification_channelMessagesCount(int count) {
    return '$count 条频道消息';
  }

  @override
  String notification_newNodesCount(int count) {
    return '$count 个新节点';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return '发现新 $contactType';
  }

  @override
  String get notification_receivedNewMessage => '收到新消息';

  @override
  String get notification_sharedLocation => '分享了位置';

  @override
  String notification_sharedLocationNamed(String label) {
    return '分享了位置：$label';
  }

  @override
  String notification_reacted(String emoji) {
    return '回应了 $emoji';
  }

  @override
  String get notification_sentGif => '发送了 GIF';

  @override
  String get notification_sentImage => '发送了图片';

  @override
  String get notification_actionReply => '回复';

  @override
  String get notification_actionMarkRead => '标为已读';

  @override
  String get notification_actionMuteChannel => '静音频道';

  @override
  String get notification_replyHint => '消息';

  @override
  String get notification_you => '我';

  @override
  String get notification_replyFailedTitle => '回复未发送';

  @override
  String get notification_replyNotConnected =>
      '未连接到无线电。请在 MeshCore Open 中重新连接后再次发送回复。';

  @override
  String get notification_replyTooLong =>
      '回复太长，无法从通知中发送。请改为在 MeshCore Open 中发送。';

  @override
  String get notification_replyUnavailable => '此对话已不在所连接的无线电上。';

  @override
  String get notification_replySendFailed => '回复可能未发送。请在 MeshCore Open 中检查后重试。';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open 未在运行。请打开它并再次发送回复。';

  @override
  String get settings_gpxExportRepeaters => '导出转发节点/房间服务器到 GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle => '导出带位置的转发节点/房间服务器到 GPX 文件';

  @override
  String get settings_gpxExportContacts => '导出伙伴到 GPX';

  @override
  String get settings_gpxExportContactsSubtitle => '导出带位置的伙伴到 GPX 文件';

  @override
  String get settings_gpxExportAll => '导出所有联系人到 GPX';

  @override
  String get settings_gpxExportAllSubtitle => '导出所有带位置的联系人到 GPX 文件';

  @override
  String get settings_gpxExportSuccess => 'GPX 文件导出成功';

  @override
  String get settings_gpxExportNoContacts => '没有可导出的联系人';

  @override
  String get settings_gpxExportNotAvailable => '您的设备/操作系统不支持';

  @override
  String get settings_gpxExportError => '导出时出错';

  @override
  String get settings_gpxExportRepeatersRoom => '转发节点与房间服务器位置';

  @override
  String get settings_gpxExportChat => '伙伴位置';

  @override
  String get settings_gpxExportAllContacts => '所有联系人位置';

  @override
  String get settings_gpxExportShareText =>
      '来自 MeshCore Open (Advanced mod) 的地图数据导出';

  @override
  String get settings_gpxExportShareSubject =>
      'MeshCore Open (Advanced mod) GPX 地图数据导出';

  @override
  String get snrIndicator_nearByRepeaters => '附近的转发节点';

  @override
  String get snrIndicator_lastSeen => '最后在线';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      '你的无线电直接听到的中继器，最近听到的排在前面。';

  @override
  String get snrIndicator_unknownRepeater => '未知中继器';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      '此中继器尚未加入联系人。无线电收到其广播通告后，将显示名称、位置和操作选项。';

  @override
  String get contactsSettings_title => '联系人设置';

  @override
  String get contactsSettings_autoAddTitle => '自动发现';

  @override
  String get contactsSettings_otherTitle => '其他联系人相关设置';

  @override
  String get contactsSettings_autoAddUsersTitle => '自动添加用户';

  @override
  String get contactsSettings_autoAddUsersSubtitle => '允许伴侣自动添加发现的用户';

  @override
  String get contactsSettings_autoAddRepeatersTitle => '自动添加转发节点';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle => '允许伴侣自动添加发现的转发节点';

  @override
  String get contactsSettings_autoAddRoomServersTitle => '自动添加房间服务器';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle => '允许伴侣自动添加发现的房间服务器';

  @override
  String get contactsSettings_autoAddSensorsTitle => '自动添加传感器';

  @override
  String get contactsSettings_autoAddSensorsSubtitle => '允许伴侣自动添加发现的传感器';

  @override
  String get contactsSettings_overwriteOldestTitle => '覆盖最旧的';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      '当联系人列表已满时，将替换最老的非收藏联系人。';

  @override
  String get discoveredContacts_Title => '添加已发现的联系人';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle => '清除已发现的联系人';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return '启用后，当已发现联系人列表达到 $limit 条的上限时，应用会移除最旧的已发现联系人。';
  }

  @override
  String get discoveredContacts_noMatching => '没有匹配的联系人';

  @override
  String get discoveredContacts_searchHint => '搜索已发现的联系人';

  @override
  String get discoveredContacts_contactAdded => '联系人已添加';

  @override
  String get discoveredContacts_addContact => '添加联系人';

  @override
  String get discoveredContacts_copyContact => '复制联系人到剪贴板';

  @override
  String get discoveredContacts_deleteContact => '删除联系人';

  @override
  String get discoveredContacts_deleteContactAll => '删除所有发现的联系人';

  @override
  String get discoveredContacts_discoverDevices => '发现设备';

  @override
  String get discoveredContacts_requestName => '请求名称';

  @override
  String get discoveredContacts_nameRequestFailed => '无法请求转发节点的名称';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return '发现设备失败：$error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent => '您确定要删除所有发现的联系人吗？';

  @override
  String get discoveredContacts_scan => '扫描附近节点';

  @override
  String get discoveredContacts_scanTitle => '附近节点';

  @override
  String get discoveredContacts_scanExplanation =>
      '请求直接无线电范围内的节点自报身份。中继器和传感器会响应，房间服务器和伴侣设备通常不会。';

  @override
  String get discoveredContacts_scanning => '正在扫描…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '发现 $count 个节点',
      one: '发现 1 个节点',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults => '没有节点响应。中继器会限制回复频率，请一分钟后重试。';

  @override
  String get discoveredContacts_scanAgain => '重新扫描';

  @override
  String get discoveredContacts_scanFailed => '无法发送扫描请求。';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return '信号 $snr dB · 对方收到我们为 $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => '已在联系人中';

  @override
  String get discoveredContacts_scanNameLater => '下次广播后将显示名称';

  @override
  String get chat_sendCooldown => '请稍等片刻后再尝试发送。';

  @override
  String get appSettings_jumpToOldestUnread => '跳转到最早的未读消息';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      '打开包含未读消息的聊天时，滚动到第一条未读消息，而不是最新消息。';

  @override
  String get appSettings_languageHu => '匈牙利语';

  @override
  String get appSettings_languageJa => '日语';

  @override
  String get appSettings_languageKo => '韩语';

  @override
  String get radioStats_tooltip => '无线电和网状结构统计数据';

  @override
  String get radioStats_screenTitle => '无线电统计';

  @override
  String get radioStats_sectionSignal => '信号';

  @override
  String get radioStats_sectionAirtime => '空中时间';

  @override
  String get radioStats_notConnected => '连接到设备以查看无线电统计信息。';

  @override
  String get radioStats_firmwareTooOld => '使用无线电统计功能需要配合使用 v8 或更高版本的固件。';

  @override
  String get radioStats_waiting => '正在等待数据…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return '噪声水平：$noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return '上次 RSSI 值：$rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return '上次 SNR：$snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'TX 空中时间（总计）：$seconds 秒';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'RX 空中时间（总计）：$seconds 秒';
  }

  @override
  String get radioStats_chartCaption => '近期的噪声水平（dBm）。';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return '噪声水平：$noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => '正在获取无线电统计…';

  @override
  String get radioStats_settingsTile => '无线电统计';

  @override
  String get radioStats_settingsSubtitle => '噪声水平、RSSI、信噪比和空中时间';

  @override
  String get translation_title => '翻译';

  @override
  String get translation_enableTitle => '启用翻译功能';

  @override
  String get translation_enableSubtitle => '翻译收到的消息，并允许在发送前进行翻译。';

  @override
  String get translation_composerTitle => '在发送之前进行翻译';

  @override
  String get translation_composerSubtitle => '控制输入框翻译图标的默认状态。';

  @override
  String get translation_autoIncomingTitle => '自动翻译消息';

  @override
  String get translation_autoIncomingSubtitle => '自动为通知以及聊天或频道翻译消息。';

  @override
  String get translation_translateMessage => '翻译消息';

  @override
  String get translation_targetLanguage => '目标语言';

  @override
  String get translation_useAppLanguage => '使用应用程序语言';

  @override
  String get translation_downloadedModelLabel => '下载的模型';

  @override
  String get translation_presetModelLabel => '预设的 Hugging Face 模型';

  @override
  String get translation_manualUrlLabel => '手动模型网址';

  @override
  String get translation_downloadModel => '下载模型';

  @override
  String get translation_downloading => '正在下载...';

  @override
  String get translation_working => '工作中...';

  @override
  String get translation_stop => '停止';

  @override
  String get translation_mergingChunks => '将下载的片段合并成最终文件...';

  @override
  String get translation_downloadedModels => '下载的模型';

  @override
  String get translation_deleteModel => '删除模型';

  @override
  String get translation_modelDownloaded => '翻译模型已下载。';

  @override
  String get translation_downloadStopped => '下载已停止。';

  @override
  String translation_downloadFailed(String error) {
    return '下载失败：$error';
  }

  @override
  String get translation_enterUrlFirst => '首先，请输入模型的 URL。';

  @override
  String get scanner_linuxPairingShowPin => '显示PIN码';

  @override
  String get scanner_linuxPairingHidePin => '隐藏 PIN';

  @override
  String get scanner_linuxPairingPinTitle => '蓝牙配对 PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return '输入 $deviceName 的 PIN 码（若无则留空）。';
  }

  @override
  String get translation_messageTranslation => '消息翻译';

  @override
  String get translation_translateBeforeSending => '在发送前进行翻译';

  @override
  String get translation_composerEnabledHint => '消息将在发送前进行翻译。';

  @override
  String get translation_composerDisabledHint => '以原始输入的语言发送消息。';

  @override
  String translation_translateTo(String language) {
    return '翻译成 $language';
  }

  @override
  String get translation_translationOptions => '翻译选项';

  @override
  String get translation_systemLanguage => '系统语言';

  @override
  String get background_serviceTitle => 'MeshCore 正在运行';

  @override
  String get background_serviceText => '正在保持与节点的连接';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '已删除 $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return '删除失败：$error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return '更新频道失败：$error';
  }

  @override
  String get channels_mcmpCompression => 'MCMP 压缩';

  @override
  String get channels_mcmpCompressionDescription => '使用 mesh-compressor 模型';

  @override
  String get channels_copyPath => '复制消息路径';

  @override
  String get channels_copyPathExtended => '复制消息路径（扩展）';

  @override
  String get channels_copiedPath => '消息路径已复制';

  @override
  String get channels_copyPathFailed => '复制消息路径失败';

  @override
  String get settings_copyMsgPathTitle => '配置消息路径的复制';

  @override
  String get settings_copyMsgPathDscr => '编辑用于生成频道消息路径信息的模板';

  @override
  String get settings_copyMsgPathEditTemplateTitle => '编辑模板';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      '请使用占位模板：\n%hopInd% - 跳的序号\n%hopKey% - 跳的前缀\n%hopName% - 跳的名称\n%collisionMarker% - 中继器冲突标记\n%div% - 分隔符（最后一跳会省略）\n%hops% - 跳数\n\\n - 换行';

  @override
  String get settings_copyMsgPathEditFinalTitle => '最终消息';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      '可用模板：\n%senderName% - 发送者名称\n%path% - 已生成的路径\n%hops% - 跳数\n\\n - 换行';

  @override
  String get settings_channelsSendAsBinary => '以二进制发送扩展格式（频道）';

  @override
  String get settings_dmSendAsBinary => '以二进制发送扩展格式（私聊消息）';

  @override
  String get contact_typeChat => '聊天';

  @override
  String get contact_typeRepeater => '转发节点';

  @override
  String get contact_typeRoom => '房间';

  @override
  String get contact_typeSensor => '传感器';

  @override
  String get contact_typeUnknown => '未知';

  @override
  String get map_zoomIn => '放大';

  @override
  String get map_zoomOut => '缩小';

  @override
  String get map_centerMap => '地图居中';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth 需要 Chromium 浏览器';

  @override
  String channels_communityShortId(String id) {
    return 'ID：$id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => '通过GPS确认';

  @override
  String get pathTrace_legendInferred => '推测的位置';

  @override
  String get pathMap_viewSingle => '单条';

  @override
  String get pathMap_viewCombined => '综合';

  @override
  String get pathMap_play => '播放';

  @override
  String get pathMap_pause => '暂停';

  @override
  String get pathMap_replay => '重播';

  @override
  String get pathMap_stepBack => '上一跳';

  @override
  String get pathMap_stepForward => '下一跳';

  @override
  String get pathMap_animationOn => '显示数据包动画';

  @override
  String get pathMap_animationOff => '隐藏数据包动画';

  @override
  String pathMap_hopOf(int current, int total) {
    return '第 $current 跳，共 $total 跳';
  }

  @override
  String pathMap_observedPaths(int count) {
    return '观测到的路径：$count';
  }

  @override
  String get pathMap_primary => '主路径';

  @override
  String pathMap_alternate(int index) {
    return '备用 $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 跳',
      one: '1 跳',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => '共享路段';

  @override
  String get pathMap_legendEstimated => '估算路段';

  @override
  String pathMap_sharedNodeCount(int count) {
    return '已被 $count 条路径使用';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 跳无位置信息 — 显示的路径不完整',
      one: '1 跳无位置信息 — 显示的路径不完整',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => '显示全部';

  @override
  String get pathMap_hidePath => '隐藏路径';

  @override
  String get pathMap_showPath => '显示路径';

  @override
  String get pathMap_collapsePanel => '收起面板';

  @override
  String get pathMap_expandPanel => '展开面板';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => '无位置';

  @override
  String get pathMap_followPacket => '锁定视图跟随数据包';

  @override
  String get pathMap_unfollowPacket => '解锁视图跟随';

  @override
  String get chat_canvas => 'MCOimg 画布';

  @override
  String get chat_canvasV4Title => 'MCOimg v4 矢量画布';

  @override
  String get chat_canvasV4SetupTitle => '新建矢量画布';

  @override
  String get chat_canvasV4Grid => '坐标网格';

  @override
  String get chat_canvasV4GridDescription => '网格越小负载越小，网格越大图形摆放越精确。';

  @override
  String get chat_canvasV4Background => '背景';

  @override
  String get chat_canvasV4Transparent => '透明';

  @override
  String get chat_canvasV4Fill => '填充';

  @override
  String get chat_canvasV4Stroke => '轮廓';

  @override
  String get chat_canvasV4StrokeWidth => '轮廓粗细';

  @override
  String get chat_canvasV4Closed => '闭合图形';

  @override
  String get chat_canvasV4HideFigure => '隐藏图形';

  @override
  String get chat_canvasV4ShowFigure => '显示图形';

  @override
  String get chat_canvasV4MoveUp => '上移';

  @override
  String get chat_canvasV4MoveDown => '下移';

  @override
  String get chat_canvasV4Objects => '图形';

  @override
  String get chat_canvasV4NoObjects => '画布上还没有图形';

  @override
  String get chat_canvasV4Calculate => '计算最终图像';

  @override
  String get chat_canvasV4Redo => '重做';

  @override
  String get chat_canvasV4CanvasSettings => '画布设置';

  @override
  String get chat_canvasV4InvalidSize => '从 1 到 256';

  @override
  String get chat_canvasV4LoadReference => '载入参考图';

  @override
  String get chat_canvasV4HideReference => '隐藏参考图';

  @override
  String get chat_canvasV4ShowReference => '显示参考图';

  @override
  String get chat_canvasV4RemoveReference => '移除参考图';

  @override
  String get chat_canvasV4ReferenceNotEncoded => '参考图不计入负载';

  @override
  String get chat_canvasV4PaletteFull => '文档已使用 64 种颜色';

  @override
  String chat_canvasV4Payload(int bytes) {
    return '负载：$bytes 字节';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return '负载超出可用大小 $bytes 字节';
  }

  @override
  String get chat_canvasV4ApplyStyle => '应用样式';

  @override
  String get chat_canvasV4WaveHint => '指定波浪的起点、终点和深度';

  @override
  String get chat_canvasV4ToolSelect => '选择并移动';

  @override
  String get chat_canvasV4ToolDot => '点';

  @override
  String get chat_canvasV4ToolPencil => '铅笔';

  @override
  String get chat_canvasV4ToolLine => '直线';

  @override
  String get chat_canvasV4ToolPolyline => '折线';

  @override
  String get chat_canvasV4PolylineHint => '放置轮廓顶点。点按第一个顶点或选择结束方式。';

  @override
  String get chat_canvasV4FinishOpen => '以开放形状结束';

  @override
  String get chat_canvasV4FinishClosed => '闭合';

  @override
  String get chat_canvasV4ToolRect => '矩形';

  @override
  String get chat_canvasV4ToolEllipse => '椭圆';

  @override
  String get chat_canvasV4ToolCircle => '圆';

  @override
  String get chat_canvasV4ToolWave => '波浪';

  @override
  String get chat_canvasCrop => '裁剪/扩展';

  @override
  String get chat_canvasResize => '压缩/拉伸';

  @override
  String get chat_canvasUnlockSize => '解锁画布尺寸';

  @override
  String get chat_canvasFormatVer => '编解码器版本';

  @override
  String get chat_canvasPalette => '调色板';

  @override
  String get chat_canvasPaletteShow => '显示调色板';

  @override
  String get chat_canvasPaletteMode => '调色板配置';

  @override
  String get chat_canvasPaletteDynamic => '动态';

  @override
  String get chat_canvasPaletteDynamicProfile => '动态调色板的基础色集';

  @override
  String get chat_canvasPaletteDynamicUsed => '实际使用的颜色';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      '请注意！请谨慎使用动态调色板！它主要用于带渐变的图像，以便构建更小的调色板并使用不属于同一基础调色板的颜色。供参考：基础调色板越小，编码所用色调信息的开销就越低；颜色总数越少，画布上每个像素的开销就越低。';

  @override
  String get chat_canvasPaletteAlpha => '透明色';

  @override
  String get chat_canvasChangeSize => '更改画布尺寸';

  @override
  String get chat_canvasTrim => '裁掉空白';

  @override
  String get chat_canvasWidth => '宽度';

  @override
  String get chat_canvasHeight => '高度';

  @override
  String get chat_canvasGridShow => '显示网格';

  @override
  String get chat_canvasRulerShow => '显示标尺';

  @override
  String get chat_canvasGridColor => '网格颜色';

  @override
  String get chat_canvasSave => '保存到文件';

  @override
  String get chat_canvasLoad => '从文件加载';

  @override
  String get chat_formatBold => '加粗';

  @override
  String get chat_formatItalic => '斜体';

  @override
  String get chat_formatUnderline => '下划线';

  @override
  String get chat_formatStrikethrough => '删除线';

  @override
  String get chat_formatMono => '等宽';

  @override
  String get chat_formatColor => '文字颜色';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return '发送失败——负载超出 $count 字节。请减少细节数量或画布尺寸。';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return '当前负载：$payload';
  }

  @override
  String get chat_canvasActive => '显示画布';

  @override
  String get chat_canvasShowLockBtn => '显示画布锁定按钮';

  @override
  String get chat_canvasSendToEdit => '发送到画布';

  @override
  String get chat_canvasSendToGallery => '保存到图库';

  @override
  String get chat_canvasGalleryShowPNG => '显示原图（PNG）';

  @override
  String get chat_canvasGalleryShowBIN => '以 Bin 显示';

  @override
  String get chat_canvasGalleryRemove => '删除';

  @override
  String get chat_canvasGalleryRemoveConfirm => '要从图库中删除该图片吗？';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'MCOimg 版本：$received，当前编解码器最高支持 $current';
  }

  @override
  String get chat_canvasSaveBinary => '保存为二进制文件';

  @override
  String chat_canvasCannotSend(int count) {
    return '发送失败——负载超出 $count 字节。请编辑图片后重试。';
  }

  @override
  String get chat_canvasCompressionLevel => '压缩级别';

  @override
  String get chat_canvasCompressionLevelNormal => '普通';

  @override
  String get chat_canvasCompressionLevelHigh => '高';

  @override
  String get chat_canvasCompressionLevelExtreme => '极限';

  @override
  String get chat_showHops => '显示跳数';

  @override
  String get settings_modSettings => '修改版设置';

  @override
  String get settings_modSettingsSubtitle => '本节汇集了原版 meshcore_open 中没有的选项';

  @override
  String get settings_modSettingsGeneral => '常规';

  @override
  String get settings_modSettingsVisual => '外观';

  @override
  String get settings_modSettingsMessaging => '消息';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => '版本';

  @override
  String get settings_mcmp_useSign => '签名校验';

  @override
  String get settings_mcmp_signed => '启用签名校验';

  @override
  String get settings_mcmp_noSign => '不校验签名';

  @override
  String get settings_mcmp_senderNameCollision => '发送者名称不唯一！';

  @override
  String get chat_mcmpSignatureValid => '签名有效';

  @override
  String get chat_mcmpSignatureInvalid => '签名无效！';

  @override
  String get chat_mcmpSignatureUnverifiable => '无法校验签名——发送者不在联系人中';

  @override
  String get chat_mcmpSignatureTransport => '已由传输层加密确认';

  @override
  String get chat_mcmpManualRecheckSign => '重新校验签名';

  @override
  String get chat_mcmpSignatureCheckStatus => '签名校验';

  @override
  String get chat_mcmpSigningFailed => '无法为消息签名';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3 回复对象';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP 时间戳';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'MCMP 时间戳与数据包时间戳相差 $time 秒';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return '已签名的 MCMP 时间戳与接收时间相差较大，达 $time 秒';
  }

  @override
  String get chat_timestampPacket => '数据包时间戳';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat => 'MCOimg：显示格式版本标记';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo => 'MCOimg：显示编码算法标记';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes => 'MCOimg：显示图片体积（字节）';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution => 'MCOimg：显示分辨率';

  @override
  String get settings_modSettingsMCOimg_showReplacements => '显示图片原图，而非 LoRa 版本';

  @override
  String get settings_modSettingsMCOimg_replacementsScale => '在聊天中缩放原图';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'lottie 替换图的尺寸限制';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      '使用 Nearest Neighbor 缩放';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp => '在聊天中锐化原图';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      '注意！会关闭 GIF 动画！';

  @override
  String get settings_modSettingsHideChInd => '隐藏频道序号';

  @override
  String get settings_modSettingsShowChannelPreviewSender => '在频道预览中显示发送者名称';

  @override
  String get settings_modSettingsHideRadioStats => '隐藏顶栏的无线电统计';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'SNR 指示器：对中继器的所有响应都触发，而不只是广播';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions => '将收到消息中的引用显示为提及';

  @override
  String get settings_modSettingsSimplifiedMentions => '消息中提及的简化样式';

  @override
  String get settings_modSettingsSharedMsgHistory => '共享消息历史';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      '合并从不同设备接收到的消息历史；最终的历史仅保存在应用中';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => '已关闭';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => '仅频道';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => '仅联系人';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => '所有聊天';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio => '显示压缩率';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      '计算时也计入节点名称';

  @override
  String get settings_modSettingsVisualHideMapZoomControls => '隐藏地图上的缩放面板';

  @override
  String get settings_modSettingsVisualShowMsgRegion => '显示消息的区域';

  @override
  String channels_messageRegion(String region) {
    return '区域：$region';
  }

  @override
  String get channels_messageRegionUnknown => '未知';

  @override
  String get channels_messageRegionNotMatchesWithKnown => '无匹配';

  @override
  String get channels_messageRegionEmpty => '未设置';

  @override
  String get settings_defaultRegionScope => '节点的默认区域';

  @override
  String get settings_defaultRegionScopeChanged => '默认区域已更改';

  @override
  String get settings_defaultRegionScopeChangeFailed => '无法更改区域';

  @override
  String get settings_defaultRegionScopeEmpty => '未设置';

  @override
  String get settings_defaultRegionScopeWaitForSync => '请等待同步完成';

  @override
  String get common_reset => '重置';

  @override
  String get connection_autoconnect => '自动连接';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return '已有 $time 秒未听到转发。';
  }

  @override
  String get settings_modSettingsNoRetraHeading => '若在这么多秒内未听到转发，则将消息标记为未发送：';

  @override
  String get settings_modSettingsNoRetraDscr =>
      '注意！由于节点固件的机制，大于约 133 字节的频道消息在物理上无法收到确认，将始终被标记为失败！请与应用设置中的负载限制一起使用此选项！';

  @override
  String get settings_selfTelemetryShow => '查看传感器';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting => '按未读消息排序频道';

  @override
  String get settings_modSettingsMessagingBackgroundTCP => '在后台保持 TCP 连接';

  @override
  String get settings_modSettingsDPIchange => 'DPI 调整';

  @override
  String get settings_modSettingsDPIchangeToIcons => '同时应用于图标';

  @override
  String get settings_modSettingsMonochromeSenderNames => '单色发送者名称';

  @override
  String get chat_MCOimgOpenGallery => '打开 MCOimg 图库';

  @override
  String get chat_additionalActions => '操作菜单';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => '通用';

  @override
  String get mcogallery_addPack => '添加图包';

  @override
  String get mcogallery_removePack => '删除图包';

  @override
  String mcogallery_removePackConfirm(String name) {
    return '请确认删除图包“$name”';
  }

  @override
  String get mcogallery_addGroup => '添加分组';

  @override
  String get mcogallery_removeGroup => '删除分组';

  @override
  String get mcogallery_showLora => '显示 LoRa 版本';

  @override
  String get mcogallery_showPacked => '显示增强版本';

  @override
  String get chat_sendSelfContact => '发送我的联系人';

  @override
  String get chat_sendContact => '分享联系人';

  @override
  String get chat_addContact => '添加联系人';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact => '联系人已存在，要替换吗？';

  @override
  String get contacts_addContactByPubkey => '通过密钥添加联系人';

  @override
  String get contacts_addContactByPubkey_contactType => '联系人类型';

  @override
  String get chat_contactIsYou => '这是你自己的联系人';

  @override
  String chat_contactType(String contacttype) {
    return '联系人类型：$contacttype';
  }

  @override
  String get chat_contactTypeNode => '节点';

  @override
  String get chat_contactTypeRepeater => '中继器';

  @override
  String get chat_contactTypeRoom => '房间服务器';

  @override
  String get chat_contactTypeSensor => '传感器';

  @override
  String get chat_myLocation => '发送我的位置';

  @override
  String get chat_locationFromMap => '从地图发送坐标';

  @override
  String get settings_modSettingsRoomServer => '房间服务器与联系人';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      '将有历史记录的服务器与频道显示在同一屏幕';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      '将有历史记录的联系人与频道显示在同一屏幕';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      '保留原有的拖放机制：更改频道顺序会同时更改其在节点上的顺序，并且无法排序联系人或服务器';

  @override
  String get settings_modSettingsMapAndLocation => '地图与位置';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation => '打开地图时始终请求位置';

  @override
  String get settings_modSettingsExactQuote => '对普通消息使用精确引用';

  @override
  String get settings_modSettingsExactQuoteLimit => '构建引用的字节上限';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      '默认上限为 30。除上限之外，还会附加 5 个字节，用于为不支持该功能的客户端标记引用';

  @override
  String get settings_appSettingsCustomChemistry => '自定义';

  @override
  String get map_clearDiscoveredContactsCache => '清除节点本地缓存';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      '确定要清除已发现联系人的缓存吗？这不会影响节点上的联系人。';

  @override
  String get snrIndicator_v2_nearByRepeaters => '中继器活动';

  @override
  String get app_connectionLostReconnect => '与节点的连接已断开，正在重新连接……';

  @override
  String get app_connectionLostReconnected => '与节点的连接已恢复';

  @override
  String get app_connectionLostBreaked => '与节点的连接已中断';

  @override
  String get contacts_batchOperations => '批量操作';

  @override
  String get contacts_batchOperations_notSelected => '你还没有选择要处理的联系人！';

  @override
  String get contacts_batchOperations_removeConfirm => '要从节点内存中删除选中的联系人吗？';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess => '选中的联系人已删除';

  @override
  String get contacts_batchOperations_removeFail => '删除联系人失败——请再次检查列表';

  @override
  String get contacts_batchOperations_commonSuccess => '操作已成功完成';

  @override
  String get contacts_batchOperations_commonFail => '操作未能完成';

  @override
  String get contacts_batchOperations_selectFiltered => '选择筛选结果';

  @override
  String get chat_searchMessages => '搜索消息';

  @override
  String get chat_searchMessages_placeholder => '从 3 个字符起，不区分大小写';

  @override
  String get chat_searchMessages_results => '搜索结果';

  @override
  String chat_searchMessages_results_found(int count) {
    return '找到 $count 条消息';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return '频道 $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return '房间 $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return '与 $name 的对话';
  }

  @override
  String get app_offline => '离线';

  @override
  String get app_offline_unableToMessage => '离线模式下无法发送消息或执行其他操作';

  @override
  String get app_offline_sharedMode => '合并历史';

  @override
  String get settings_infoHardware => '硬件';

  @override
  String get appSettings_batteryLipoHv => '高压锂聚合物电池 (3.0-4.35V)';

  @override
  String get chat_sendImage => '发送图片';

  @override
  String get chat_imagePickFailed => '无法打开该图片';

  @override
  String get imageMessages_enableTitle => '启用图片消息';

  @override
  String get imageMessages_enableSubtitle => '通过网状网络发送图像。需要一次性下载图像模型。';

  @override
  String get imageMessages_modelSectionTitle => '图像模型';

  @override
  String get imageMessages_downloadModel => '下载';

  @override
  String get imageMessages_cancelDownload => '取消';

  @override
  String get imageMessages_removeModel => '移除模型';

  @override
  String get imageMessages_modelReady => '准备就绪';

  @override
  String get imageMessages_modelNotPublished => '尚未发布——此版本无法下载该内容。';

  @override
  String get imageMessages_downloadFailed => '图像模型无法下载。';

  @override
  String get imageMessages_autoProcessTitle => '自动处理图像';

  @override
  String get imageMessages_autoProcessSubtitle =>
      '每张图像到达后立即重建。每次约占用 2 GB 内存、持续约一秒；关闭此项则改为点击后再重建。';

  @override
  String get imageSend_title => '发送图片';

  @override
  String get imageSend_cropNote => '调整大小至512 × 512 · 宽高比未保留';

  @override
  String imageSend_lossyNote(int bytes) {
    return '压缩到约 $bytes 字节。接收方的模型会重建它，因此细节会有所不同。';
  }

  @override
  String get imageSend_viewOriginal => '原图';

  @override
  String get imageSend_viewReconstruction => '收件人看到的';

  @override
  String get imageSend_reconstructionUnavailable => '此设备无法预览重建结果。';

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
  String get imageSend_modelNotDownloaded => '图像模型尚未下载。在设置中下载后才能发送图像。';

  @override
  String get imageSend_originalSize => '原图';

  @override
  String get imageSend_onAirSize => '空中传输';

  @override
  String get imageSend_quality => '质量';

  @override
  String get imageSend_qualityStandard => '标准';

  @override
  String get imageSend_qualityHigh => '高';

  @override
  String get imageSend_packetsLabel => '数据包';

  @override
  String get imageSend_airtimeLabel => '空中时间';

  @override
  String get imageSend_sizeLabel => '有效载荷';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '个数据包',
      one: '个数据包',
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
  String get imageSend_radioUnknownTitle => '无线电设置未知';

  @override
  String get imageSend_radioUnknownBody => '连接设备以计算空中时间。';

  @override
  String get imageSend_longSendTitle => '传输时间较长';

  @override
  String imageSend_longSendBody(String duration) {
    return '这将占用信道约 $duration。';
  }

  @override
  String get imageSend_floodNote => '泛洪路由：范围内的每个中继都会转发每个数据包，因此信道的繁忙时间会比这更长。';

  @override
  String get imageSend_parityTitle => '恢复包';

  @override
  String get imageSend_paritySubtitle =>
      '多一个数据包。群发消息不被确认，因此如果某个数据包丢失，接收方可以重新构建图像。';

  @override
  String get imageSend_send => '发送';

  @override
  String get imageSend_cancel => '取消';

  @override
  String get imageSend_encodeFailed => '此图像无法编码。';

  @override
  String get imageSend_codecDownloading => '图像模型仍在下载中。';

  @override
  String get imageSend_codecUnavailable => '此设备无法发送图片。';

  @override
  String get imageSend_codecDisabled => '图片消息在设置中已关闭。';

  @override
  String get imageSend_deviceUnsupported =>
      '此无线电无法发送图像数据包。请连接运行伴侣固件 v1.15.0 或更高版本的设备。';

  @override
  String get imageSend_directMessagesUnsupported =>
      '图片作为群组数据传输，因此只能发送到频道，而不能直接发送给个人。';

  @override
  String get imageSend_tooLarge => '该图像编码后的数据包数量超过了网状网络格式所允许的上限。';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '个数据包',
      one: '个数据包',
    );
    return '图像已作为 $count $_temp0 发送。';
  }

  @override
  String imageSend_sendFailed(String error) {
    return '无法发送图片：$error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return '正在发送图像 — 第 $sent / $total 个数据包';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return '节点 $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '已收到 $received / $total 个数据包';
  }

  @override
  String get receivedImage_queued => '等待解码';

  @override
  String get receivedImage_tapToDecode => '点击解码';

  @override
  String get receivedImage_decoding => '重建……大约1秒';

  @override
  String receivedImage_incomplete(int received, int total) {
    return '图片不完整 — 已收到 $received / $total 个数据包';
  }

  @override
  String get receivedImage_corrupt => '图像无法重建';

  @override
  String get receivedImage_decoderMissing => '收到图片 — 图像解码已关闭';

  @override
  String get receivedImage_evicted => '图片已不再存储';

  @override
  String get receivedImage_retry => '再试一次';

  @override
  String get receivedImage_decodeAgain => '重新解码';

  @override
  String get receivedImage_openSettings => '设置';

  @override
  String get receivedImage_tapToProcess => '点击处理';

  @override
  String get receivedImage_save => '保存图片';

  @override
  String receivedImage_shareCaption(int bytes) {
    return '由 $bytes 字节经 AI 重建；细节为生成内容，并非传输而来。';
  }

  @override
  String get receivedImage_packetInfo => '数据包信息';

  @override
  String get receivedImage_parityRecovered => '已从恢复包重建了一个数据包。';

  @override
  String receivedImage_decodeTime(int ms) {
    return '在 $ms 毫秒内重建';
  }

  @override
  String get receivedImage_saveFailed => '无法保存图片';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '个数据包',
      one: '个数据包',
    );
    return '$bytes 字节 · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds 秒';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes 分 $seconds 秒';
  }

  @override
  String get map_copyCoordsFromMap => '复制坐标';

  @override
  String get map_coordsCopied => '已复制坐标';

  @override
  String get appSettings_yandexApiKey => 'Yandex Tiles API 密钥';

  @override
  String get appSettings_yandexApiKeyMissing => '未设置 — 将显示 OpenStreetMap';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      '请输入您在 Yandex 开发者控制台申请的密钥。Tiles API 免费额度为每秒最多 30 次请求。地图数据 © Yandex。';

  @override
  String get appSettings_yandexSigningSecret => 'Yandex 签名密钥';

  @override
  String get appSettings_yandexSigningSecretMissing => '未设置 — 请求将不带签名发送';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      '可选。请粘贴在 Yandex 控制台中与您的密钥绑定的签名密钥。当签名模式为可选时，未签名的请求同样可用。';

  @override
  String get appSettings_yandexTileScale => 'Yandex 瓦片分辨率';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return '当前：$scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      '数值越大，同一瓦片的像素尺寸越大——在高密度屏幕上更清晰，但流量和缓存占用也更多。';

  @override
  String get settings_aboutYandexMapsTerms =>
      '地图瓦片由 Yandex Maps 提供。使用条款： \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => '显示来自以下频道的标记…';

  @override
  String get map_markerStyleTitle => '标记样式';

  @override
  String get map_markerStyleColor => '填充颜色';

  @override
  String get map_markerStyleIcon => '图标';

  @override
  String get map_removeMarkerForEveryone => '为所有人移除';

  @override
  String get chat_poiRemoved => '已删除兴趣点';

  @override
  String get chat_blockSender => '屏蔽发送者';

  @override
  String get chat_unblockSender => '解除屏蔽';

  @override
  String get chat_senderBlocked => '发送者已屏蔽';

  @override
  String get chat_blockedSenders => '已屏蔽的发送者';

  @override
  String get chat_blockedSendersEmpty => '没有已屏蔽的发送者';

  @override
  String get chat_blockedSendersAllChannels => '所有频道';

  @override
  String get chat_blockSenderName => '发送者名称';

  @override
  String get chat_hideBlockedSenderMessages => '隐藏消息行';

  @override
  String get chat_showBlockedSenderMessages => '显示消息行';

  @override
  String get imageSend_previewShowAsReceived => '查看接收方效果';

  @override
  String get imageSend_previewShowOriginal => '显示原图';

  @override
  String get imageSend_previewAsReceived => '接收方将看到这样的图像';

  @override
  String get imageSend_previewDecodeFailed => '无法解码预览';

  @override
  String get settings_modSettingsLastHopSignal => '在频道中显示最后一跳的 SNR/RSSI';

  @override
  String get repeater_cliClearNeighbors => '清空邻居列表';

  @override
  String get settings_backgroundPermissions => '重新申请后台运行权限';

  @override
  String get settings_backgroundPermissionsSubtitle => '检查电池优化豁免并重新申请';

  @override
  String get settings_backgroundPermissionsGranted => '权限已授予';

  @override
  String get chat_selectSendAction => '选择发送操作';

  @override
  String get chat_sendImageLora => '通过 MeshCore 发送图片';

  @override
  String get reaction_report => '表情回应';

  @override
  String get messageHistoryMigrationWarningTitle => '消息历史仅部分迁移';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return '迁移过程中有 $histories 个会话和 $messages 条单独消息无法恢复。其余历史已保留。';
  }

  @override
  String get messageHistoryMigrationManage => '管理存储';

  @override
  String get settings_modSettingsMessageStorage => '消息存储';

  @override
  String get messageHistoryDatabaseTitle => '数据库管理';

  @override
  String get messageHistoryDatabaseSubtitle => '消息历史的统计、恢复与维护';

  @override
  String get messageHistoryDatabaseOverview => '数据库状态';

  @override
  String get messageHistoryDatabasePath => '数据库路径';

  @override
  String get messageHistoryDatabaseFileSize => '文件大小';

  @override
  String get messageHistoryDatabaseDirectCount => '私聊消息';

  @override
  String get messageHistoryDatabaseChannelCount => '频道消息';

  @override
  String get messageHistoryDatabaseReclaimable => '可释放空间';

  @override
  String get messageHistoryDatabaseQuarantine => '迁移隔离区';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return '被拒记录：$count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => '没有被拒记录';

  @override
  String get messageHistoryDatabaseRetry => '重新尝试恢复';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      '用当前解析器重新检查隔离区，并把修复成功的消息放回历史。';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return '已恢复 $restored 条，剩余 $remaining 条';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => '导出诊断信息';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      '生成不含消息正文和联系人密钥的报告。';

  @override
  String get messageHistoryDatabaseRecovery => '导出恢复数据';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      '生成仅包含被拒记录的文件。其中可能含有私人对话。';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle => '导出机密数据';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      '恢复文件包含被拒消息的原始内容和会话标识符。在提供给他人之前请先检查其内容。';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle => '导出后删除隔离区？';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      '恢复文件已保存。是否从数据库中删除已导出的被拒数据？';

  @override
  String get messageHistoryDatabaseClearQuarantine => '删除隔离区';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      '删除被拒数据，且无法恢复。';

  @override
  String get messageHistoryDatabaseClearWarningTitle => '删除被拒数据？';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      '删除后，隔离区中的消息将无法再恢复或导出。';

  @override
  String get messageHistoryDatabaseMaintenance => '维护';

  @override
  String get messageHistoryDatabaseIncrementalVacuum => '释放未使用的空间';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      '逐步将未使用的 SQLite 页面归还给操作系统。';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      '此数据库需要先执行完整的 VACUUM。';

  @override
  String get messageHistoryDatabaseFullVacuum => 'VACUUM（完全重建数据库）';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      '完全重建数据库文件。该操作可能耗时，并需要额外的可用空间。';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle => '完全重建数据库？';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      '操作完成前请勿关闭应用。SQLite 可能需要与当前数据库大小相当的额外空间。';

  @override
  String get messageHistoryDatabaseCopyPath => '复制路径';

  @override
  String get messageHistoryDatabasePathCopied => '已复制路径';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return '文件已保存：$path';
  }

  @override
  String get messageHistoryDatabaseExportShared => '文件已传递到系统分享菜单';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return '已删除记录：$count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => '操作已完成';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return '操作失败：$error';
  }

  @override
  String get settings_supportDevelopment => '支持开发';

  @override
  String get donate_intro => '感谢您的光临！\n如果您喜欢这个修改版，可以通过捐赠支持它的开发。';

  @override
  String get donate_tipLinkLabel => '打赏链接：';

  @override
  String get donate_upstreamAuthor => '原版 meshcore_open 的作者 zjs81 在这里接受捐赠：';

  @override
  String get chat_canvasV4ToolText => '文本';

  @override
  String get chat_canvasV4TextAlignLeft => '左对齐';

  @override
  String get chat_canvasV4TextAlignCenter => '居中';

  @override
  String get chat_canvasV4TextAlignRight => '右对齐';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return '区域宽度：$cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return '字号：$size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller => '普通消息更小时改为发送普通消息';

  @override
  String get settings_modSettingsRecoverLongEchoes => '恢复长数据包的转发副本';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      '识别被 BLE 帧长度限制截断的本机频道消息 RX 日志副本';

  @override
  String get chat_canvasV4TextSize => '文字大小';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return '收到未知子类型的数据包（$namespace，子类型 $subtype 版本 $version），可能需要更新应用';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return '收到此应用无法读取格式的数据包（$namespace），可能需要更新应用';
  }

  @override
  String get chat_showWithoutMarkdown => '不使用 Markdown 显示';

  @override
  String get chat_showWithMarkdown => '使用 Markdown 显示';

  @override
  String get channels_scanQrInstructions => '将摄像头对准频道的二维码';

  @override
  String get channels_invalidQrCode => '这不是频道二维码';

  @override
  String channels_qrAlreadyAdded(String name) {
    return '频道 \"$name\" 已添加';
  }

  @override
  String get channels_shareQrHint => '扫描二维码即可添加频道。';

  @override
  String get channels_shareSecretKey => '密钥';

  @override
  String get channels_shareRegionScope => '频道区域';

  @override
  String get channels_shareKeyCopied => '已复制密钥';

  @override
  String get channels_shareLinkCopied => '已复制链接';

  @override
  String get channels_shareQrTapToCopy => '点击二维码即可将其复制为图片。';

  @override
  String get channels_shareQrTapToShare => '点击二维码即可将其保存或分享为图片。';

  @override
  String get channels_shareQrImageCopied => '已将二维码复制为图片';

  @override
  String get channels_shareQrImageFailed => '无法生成二维码图片';

  @override
  String channels_qrUpdateExisting(String name) {
    return '频道 $name 已存在。要更新它的属性吗？';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery => '无需等待路线走完即可接收私聊消息';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      '注意！节点的私钥将被导出到应用内存中，由应用自己而不是节点来解密数据包。';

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
      '要启用私聊消息加速接收吗？\n为此，节点的私钥将被读取到应用的内存（RAM）中。';

  @override
  String get channelPath_incompletePaths => '不完整路径';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return '不完整路径 $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => '复制反向路线';

  @override
  String get channelPath_invertedPathCopied => '反向路线已复制';

  @override
  String get discoveredContacts_alreadyAdded => '节点已在联系人中';

  @override
  String get chat_floodRegionNode => '节点区域';

  @override
  String chat_floodRegionNodeWith(String region) {
    return '节点区域：$region';
  }

  @override
  String get chat_floodRegionNone => '无区域';

  @override
  String get chat_stopSending => '停止发送';

  @override
  String get urlImage_enable => '启用URL图片';

  @override
  String get urlImage_possible => '可能是URL图片，请在设置中启用。';

  @override
  String get settings_radioSettingsNotApplied => '无线电模块未应用这些设置';

  @override
  String get settings_publicKeyCopied => '公钥已复制';

  @override
  String get channels_noFreeSlots => '所有频道插槽都已被占用';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => '无效频率（150-2500 MHz）';

  @override
  String get repeater_txPowerRangeHelper => '-9 至 30 dBm';

  @override
  String get repeater_recvErrors => '接收错误';

  @override
  String get room_postsStored => '帖子';

  @override
  String get room_postsPushed => '已推送的帖子';

  @override
  String get repeater_cliRegionLoadActive =>
      '区域加载模式：每行发送一个区域名称，并用空格缩进表示其位于父级之下（在名称后添加 F 可允许泛洪）。每行不会有回复。发送空行以结束，然后发送“region save”以保存结果。';

  @override
  String get repeater_cliRegionLoadHint => '区域行，或留空以结束';

  @override
  String get repeater_cliRegionLoadEnd => '（区域加载结束）';

  @override
  String get repeater_cliHelpRegionDef =>
      '在一条命令中定义一条区域链：每个名称都添加在上一个名称之下；“name,parent”会添加该名称，然后在指定的父级下继续。回复区域列表。';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      '设置转发无区域范围的泛洪数据包时的最大跳数(0-64)。';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert => '设置转发泛洪广播包时的最大跳数(0-64)。';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped => '显示无区域范围的泛洪数据包的最大跳数。';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert => '显示泛洪广播包的最大跳数。';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      '切换 LoRa 前端模块的 RX 增益（LNA）。不支持此功能的板卡会回复“Error: unsupported”。';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      '切换 LoRa 前端模块的 TX 增益（PA）。不支持此功能的板卡会回复“Error: unsupported”。';

  @override
  String get repeater_cliHelpGetRadioFemRxGain => '显示 LoRa 前端模块的 RX 增益是否已开启。';

  @override
  String get repeater_cliHelpGetRadioFemTxGain => '显示 LoRa 前端模块的 TX 增益是否已开启。';

  @override
  String get repeater_bridgeNote => '仅支持带有桥接功能（RS232 或 ESP-NOW）的固件。';

  @override
  String chat_longMessageRetryNote(int count) {
    return '超过158字节：最多发送 $count 次';
  }

  @override
  String get contacts_notInNodeMemory => '未添加到节点内存';

  @override
  String get contacts_addToNodeTitle => '要添加到节点内存吗？';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return '只有应用知道 $contactName。登录、请求、分享和消息都需要它位于节点内存中。';
  }

  @override
  String get contacts_addToNodeFailed => '无法添加到节点内存';

  @override
  String get contacts_addToNodeFull => '节点内存已满';

  @override
  String get channels_shareCopyLink => '复制链接';

  @override
  String get dataFolder_inUseTitle => '数据文件夹已被占用';

  @override
  String dataFolder_inUseBody(String path) {
    return '另一个正在运行的应用副本正在使用此数据文件夹：\n$path\n\n请关闭那个副本，然后重新启动应用。';
  }

  @override
  String get dataFolder_unavailableTitle => '无法使用数据文件夹';

  @override
  String dataFolder_unavailableBody(String path) {
    return '应用将数据保存在此文件夹中，但无法创建该文件夹或向其中写入：\n$path\n\n请将应用移动到有写入权限的文件夹。';
  }

  @override
  String get dataFolder_missingPath =>
      '--data-dir 参数未指定文件夹。写法为：--data-dir=<路径>。';

  @override
  String get dataFolder_otherFolderHint =>
      '启动应用副本时可以为其指定单独的数据文件夹：--data-dir=<路径>。相对路径从应用所在文件夹算起。';

  @override
  String dataFolder_details(String error) {
    return '详细信息：$error';
  }

  @override
  String get dataTransfer_offerTitle => '发现以前安装的数据';

  @override
  String dataTransfer_offerBody(String target) {
    return '以前应用将数据保存在系统文件夹中。可以将其复制到此数据文件夹：\n$target';
  }

  @override
  String get dataTransfer_offerSources => '复制来源：';

  @override
  String dataTransfer_offerSize(String size) {
    return '大小：$size';
  }

  @override
  String get dataTransfer_offerSizeCounting => '大小：正在计算…';

  @override
  String get dataTransfer_offerCopiedBefore => '这些数据已复制过：';

  @override
  String get dataTransfer_offerNote => '原文件夹将保持不变。复制前请关闭其他正在运行的应用副本。';

  @override
  String get dataTransfer_copy => '复制';

  @override
  String get dataTransfer_startEmpty => '以空数据开始';

  @override
  String get dataTransfer_progressTitle => '正在复制数据';

  @override
  String dataTransfer_progress(String copied, String total) {
    return '已复制 $copied / $total';
  }

  @override
  String get dataTransfer_progressNote => '关闭窗口会中断复制，下次启动时会再次提示。';

  @override
  String get dataTransfer_failedTitle => '无法复制数据';

  @override
  String get dataTransfer_failedBody => '原文件夹未被更改。下次启动时会再次提示复制；在此之前请关闭其他应用副本。';

  @override
  String get dataCleanup_title => '删除旧数据？';

  @override
  String get dataCleanup_body =>
      '在之前的某次启动中，数据已复制到此数据文件夹。原始数据仍在系统文件夹中，如果这里的数据完整，可以将其删除：';

  @override
  String get dataCleanup_note =>
      '其他新的应用副本将不再收到这些数据的提示。在共享的临时文件夹和“文档”中，只会删除复制到这里的文件。';

  @override
  String get dataCleanup_keep => '保留';

  @override
  String get dataCleanup_progress => '正在删除旧数据…';

  @override
  String dataCleanup_partial(int count) {
    return '部分旧文件夹未能清空（$count）：其中的文件可能被另一个正在运行的应用副本占用。下次启动时会再次询问。';
  }

  @override
  String get settings_modSettingsExactQuoteLatest => '也用于作者的最新消息';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      '关闭时，对作者最新消息的回复只包含提及。开启时，可正确处理你与其他人的最新消息不同步、实际是不同消息的情况。';

  @override
  String get channelPath_deliveryConfirmedPath => '已通过此路径确认送达';

  @override
  String get channelPath_deliveryPathUnknown => '尚未收到此消息的送达确认，或无法确定路线。';

  @override
  String get channelPath_deliveredDirectly => '已直接送达，未经过中继器';

  @override
  String get channelPath_incompletePathsNote =>
      '私聊消息的数据包只携带剩余的跳，而不是完整路线：每个中继器依次将自身从剩余路径中移除。';

  @override
  String get discoveredContacts_previouslyHeard => '以前收到的节点';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return '后台模式需要：$requirement。再次点按此选项以进入下一项权限。';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return '后台模式已关闭，仍缺少：$requirement。';
  }

  @override
  String get map_wardriveRequirementNotifications => '通知权限';

  @override
  String get map_wardriveRequirementLocationServices => '开启手机定位服务';

  @override
  String get map_wardriveRequirementLocationAlways => '位置信息访问“始终允许”';

  @override
  String get map_wardriveRequirementBattery => '关闭应用的电池优化';

  @override
  String get map_wardriveRequirementBackgroundActivity => '允许后台活动（电池设置中不受限制）';

  @override
  String get settings_modSettingsSenderNameScale => '发送者名称大小';

  @override
  String get reviewMode_dialogTitle => '进入审核模式？';

  @override
  String get reviewMode_dialogBody => '审核模式会连接到模拟设备，其中包含示例联系人、频道和消息。无需真实设备。';

  @override
  String get reviewMode_confirm => '进入';

  @override
  String get reviewMode_cancel => '取消';

  @override
  String get reviewMode_banner => '审核模式 — 模拟数据';

  @override
  String get reviewMode_sendTest => '发送测试消息';

  @override
  String get reviewMode_testSent => '测试消息即将送达。';

  @override
  String get reviewMode_exit => '退出';

  @override
  String reviewMode_connectFailed(Object error) {
    return '无法启动审核模式：$error';
  }

  @override
  String get channels_waitForSync => '频道仍在从电台加载。请在同步完成后重试。';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return '名称过长（最多 $maxBytes 字节）。';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field：请输入值';
  }

  @override
  String get losMapDetailTooltip => '地图细节';

  @override
  String get losUnitsTooltip => '单位';

  @override
  String get losDistance => '距离';

  @override
  String get losClearance => '净空';

  @override
  String get losBlockedBy => '阻挡物';

  @override
  String get losObstruction => '障碍物';

  @override
  String losDistanceFromA(Object distance) {
    return '距 A $distance';
  }

  @override
  String get losWorstBadge => '最严重';

  @override
  String losBlockedAmount(Object amount) {
    return '阻挡 $amount';
  }

  @override
  String get losFromA => '自 A';

  @override
  String get losFromB => '自 B';

  @override
  String get losElevation => '海拔';

  @override
  String get losCenterOnMap => '居中显示';

  @override
  String get losStatusClear => '畅通';

  @override
  String get losStatusMarginal => '临界';

  @override
  String get losStatusBlocked => '受阻';

  @override
  String get losStatusCheckingShort => '检查中';

  @override
  String get losStatusNoResult => '无结果';

  @override
  String get losSelectedPill => '已选';

  @override
  String get gif_tapToLoad => '点按加载 GIF';

  @override
  String get gif_loadFailedRetry => '无法加载 GIF\n点按重试';

  @override
  String get qr_cameraPermissionDenied => '相机权限被拒绝。\n请在设置中启用相机访问。';

  @override
  String get qr_cameraUnsupported => '此设备不支持相机。';

  @override
  String qr_cameraStartFailed(Object details) {
    return '无法启动相机。\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return '无法下载图像模型：$error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => '隐藏:离开地图前保持隐藏。';

  @override
  String get map_markerRemoveHint => '移除:在从筛选菜单中恢复之前保持隐藏。';

  @override
  String get map_markerRemoved => '标记已移除';

  @override
  String get map_restoreRemovedMarkers => '恢复已移除的标记';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '已移除 $count 个';
  }

  @override
  String map_markersRestored(Object count) {
    return '已恢复 $count 个标记';
  }

  @override
  String get map_setLocationConfirmTitle => '设为你的位置?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return '你的节点将广播此位置:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => '设置位置';

  @override
  String get map_locationSetSuccess => '节点位置已更新';

  @override
  String get map_locationSetFailed => '设备未确认新位置。请重试。';

  @override
  String map_poiClusterTitle(Object count) {
    return '此处有 $count 个标记';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '$count 个共享标记。点按以查看列表。';
  }

  @override
  String map_youWithMarkers(Object count) {
    return '你和 $count 个标记';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return '共享标记:$label';
  }

  @override
  String map_nodeMarkerSemantics(Object name, Object status, Object type) {
    return '$name,$type,$status';
  }

  @override
  String mapCache_zoomLevel(Object zoom) {
    return '缩放 $zoom';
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
    return '下载已取消。已缓存 $count 个图块。';
  }

  @override
  String get mapCache_tooManyTilesTitle => '区域过大';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return '此区域需要 $count 个图块,超过 $max 的上限。请选择更小的区域或降低最大缩放级别。';
  }

  @override
  String get chat_clearChatConfirm => '这将从此设备上清除此对话中的所有消息,且无法撤销。';

  @override
  String get channels_clearChatConfirm => '这将从此设备上清除此频道中的所有消息(包括已接收的图片),且无法撤销。';

  @override
  String get channels_timeNow => '刚刚';

  @override
  String channels_timeMinutes(Object minutes) {
    return '$minutes分钟';
  }

  @override
  String channels_timeHours(Object hours) {
    return '$hours小时';
  }

  @override
  String channels_timeDays(Object days) {
    return '$days天';
  }

  @override
  String channels_indexChip(Object index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => '未知';

  @override
  String get pathMap_noSelfGpsFix => '本地节点没有 GPS 定位';

  @override
  String pathTrace_sendFailed(Object error) {
    return '无法发送路径追踪:$error';
  }

  @override
  String get losErrorNoInternet => '海拔数据需要网络连接';

  @override
  String get losResultStale => '结果已过期:天线高度已更改';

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
  String get telemetry_loading => '正在加载遥测数据…';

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
  String get settings_notConnectedError => '未连接到电台。请连接后重试。';

  @override
  String get settings_requiresConnection => '请连接电台后使用';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'TX 功率无效($min 至 $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => '联系人设置已保存';

  @override
  String get settings_batteryToggleHint => '点按可在百分比和电压之间切换';

  @override
  String get settings_publicKeyCopyHint => '复制公钥';

  @override
  String get settings_locationClearHelper => '将两个字段都留空即可移除你的位置。';

  @override
  String get settings_locationCleared => '位置已移除';

  @override
  String get settings_regionFetchDiscovering => '正在查找附近的中继器…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return '正在询问第 $current/$total 个中继器…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      '目前还没有已知的中继器。请将中继器添加为联系人,或等待其广播后重试。';

  @override
  String get settings_regionFetchNoneResponded => '附近没有中继器响应。请靠近中继器后重试。';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => '路由';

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
  String get appSettings_imageMessagesSection => '图片消息';

  @override
  String get appSettings_showApiKey => '显示 API 密钥';

  @override
  String get appSettings_hideApiKey => '隐藏 API 密钥';

  @override
  String get translation_defaultModelName => '模型';

  @override
  String translation_downloadProgressBytes(Object current, Object fileName) {
    return '$fileName:$current MB';
  }

  @override
  String translation_downloadProgressTotal(
    Object current,
    Object fileName,
    Object percent,
    Object total,
  ) {
    return '$fileName:$current / $total MB($percent%)';
  }

  @override
  String translation_downloadedModelDetails(Object size, Object source) {
    return '$size MB • $source';
  }

  @override
  String get repeater_radioDisconnected => '电台已断开连接';

  @override
  String get repeater_radioDisconnectedHint => '请重新连接电台以发送命令、刷新或保存更改。';

  @override
  String get repeater_cliSend => '发送命令';

  @override
  String get repeater_cliCopyTranscript => '复制记录';

  @override
  String get repeater_cliShareTranscript => '分享记录';

  @override
  String get repeater_cliTranscriptCopied => '记录已复制';

  @override
  String get repeater_cliClearHistoryConfirm => '清除命令历史?此操作无法撤销。';

  @override
  String get repeater_cliSearchCommands => '搜索命令';

  @override
  String get repeater_cliNoMatchingCommands => '没有匹配的命令';

  @override
  String get debugLog_clearConfirm => '清除所有日志条目?此操作无法撤销。';

  @override
  String get repeater_unsavedChangesTitle => '未保存的更改';

  @override
  String get repeater_unsavedChangesMessage => '你有尚未保存到中继器的更改。';

  @override
  String get repeater_discardChanges => '放弃';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action:命令已发送。中继器不会回复此命令。';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting:$value 无效';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'TX 功率 $value 超出范围($min 至 $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return '私钥必须恰好为 $length 个十六进制字符';
  }

  @override
  String get contacts_advertFailed => '无法发送广播';

  @override
  String get contacts_manageGroups => '管理分组';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return '密钥前缀 $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID:$id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => '已连接到';

  @override
  String get usbChooseSerialPort => '选择串口';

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
    return '$hours小时$minutes分';
  }

  @override
  String get channels_dataScopeQuestion => '仅为此节点删除频道数据，还是在应用中所有节点的合并历史中删除？';

  @override
  String get channels_dataScopeThisNode => '此节点';

  @override
  String get channels_dataScopeAllNodes => '所有节点';

  @override
  String get chat_historyLinkBanner => '找到了同名但密钥不同的联系人的消息历史。';

  @override
  String get chat_historyLinkAttach => '合并';

  @override
  String get chat_historyLinkTitle => '合并历史？';

  @override
  String chat_historyLinkBody(String name, String key) {
    return '找到了名为“$name”但密钥不同（$key）的联系人的历史。只有在确定是同一个人而不是同名者时，才将其合并到此对话中。之后这两个密钥将在应用中成为同一个联系人。';
  }

  @override
  String get chat_historyLinked => '历史已合并。';

  @override
  String get scanner_getNodeTitle => '需要新节点吗？';

  @override
  String get scanner_getNodeBody => '钱包大小，运行 MeshCore，双频 GPS，防水，续航 5 天。';

  @override
  String get scanner_getNodeAction => '点此获取';

  @override
  String get scanner_getNodeDisclosure => '推广链接：每次购买都会支持 MeshCore Open。';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => '网络地图';

  @override
  String get networkMap_uploadTitle => '分享我的电台收到的信息';

  @override
  String get networkMap_uploadExplanation =>
      '开启后，当您的电台已连接时，应用会把电台收到的数据包的简要信息发送到 MeshCore Open 网络地图，让大家看到有哪些转发节点以及它们如何相连。发送内容包括每个数据包的类型、路由、跳数、信号强度和大小，以及转发节点自身广播中的名称和大致位置。绝不会发送消息内容、谁在和谁通信、频道名称、您的联系人或您的精确位置：位置会取整到约 2 公里，且应用每天都会使用新的随机 ID。';

  @override
  String get networkMap_whatWeCollect => '我们收集的内容';

  @override
  String get networkMap_promptTitle => '要帮助建设网络地图吗？';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open 可以把您的电台收到的信息分享到公开的网络地图 map.meshcoreopen.org，让大家看到有哪些转发节点以及它们如何相连。\n\n绝不会发送消息内容、谁在和谁通信、频道名称、您的联系人或您的精确位置。位置会取整到约 2 公里。';

  @override
  String get networkMap_promptSettingsHint => '您可以随时在 设置 → 应用设置 → 网络地图 中更改。';

  @override
  String get networkMap_promptAccept => '分享';

  @override
  String get networkMap_promptDecline => '不用了';

  @override
  String get networkMap_statusOff => '已关闭。不会发送任何内容。';

  @override
  String get networkMap_statusWaiting => '已开启。正在等待电台连接。';

  @override
  String get networkMap_statusNothingSent => '已开启。尚未发送任何内容。';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return '上次发送 $time。今天 $count 个数据包。';
  }

  @override
  String get networkMap_sourceLocal => '本地';

  @override
  String get networkMap_sourceOnline => '在线';

  @override
  String get networkMap_sourceBoth => '两者';

  @override
  String get networkMap_sourceLocalHint => '无线电设备接收过的节点';

  @override
  String get networkMap_sourceOnlineHint => '在线网络地图中的中继器';

  @override
  String get networkMap_sourceBothHint => '设备接收的节点与在线网络地图';

  @override
  String get networkMap_zoomInHint => '放大以查看在线网络地图';

  @override
  String get networkMap_loadFailed => '无法加载在线网络地图';

  @override
  String get networkMap_inYourContacts => '在您的联系人中';

  @override
  String get networkMap_status => '状态';

  @override
  String get networkMap_statusActive => '最近一小时内活跃';

  @override
  String get networkMap_statusRecent => '最近一天内收到过';

  @override
  String get networkMap_statusStale => '近期未收到';

  @override
  String get networkMap_confirmed => '已确认';

  @override
  String get networkMap_singleSource => '单一来源，尚未确认';

  @override
  String get networkMap_reports => '报告';

  @override
  String get networkMap_locationEstimated => '大致位置，根据接收到它的节点估算';

  @override
  String get networkMap_locationAdvertised => '大致位置，来自其自身广播';

  @override
  String get networkMap_heardByRadio => '您的电台收到过';

  @override
  String get networkMap_inYourArea => '在您所在区域';

  @override
  String get networkMap_farAway => '距离太远，无法管理。';

  @override
  String get networkMap_addToContacts => '添加到联系人';

  @override
  String get networkMap_manage => '管理';

  @override
  String get networkMap_addedToContacts => '已添加到联系人';

  @override
  String get networkMap_addFailed => '无法添加到联系人';

  @override
  String get networkMap_unnamed => '未命名转发节点';

  @override
  String get channelPath_sendAttemptsLabel => '发送尝试次数';

  @override
  String get settings_modSettingsHideChannelMute => '隐藏频道静音开关';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return '重发前等待：$seconds 秒';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次尝试',
    );
    return '经过 $_temp0仍未在网络中传播。';
  }

  @override
  String get channels_senderNameLabel => '发送者';

  @override
  String get channels_senderNameDefault => '默认';

  @override
  String get channels_senderNameTitle => '发送者名称';

  @override
  String get channels_senderNameBody => '你可以为此频道更改名称。';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max 字节';
  }

  @override
  String get channels_senderNameLockedBySign => '启用 MCMP 签名的频道以节点名称发送。';

  @override
  String get channels_senderNameNeedsFirmware => '需要版本代码 13 或更新的固件。';

  @override
  String get channels_senderNamePrivateRegion => '区域密钥保存在中继器上，因此无法更改名称。';

  @override
  String get channels_senderNameResetBySign => '为此频道设置的发送者名称将被重置。';

  @override
  String get powerSaving_title => '节能';

  @override
  String get powerSaving_skipIdleDirectProgressParsing => '仅在发送时解析进度';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      '没有被跟踪的发送时，不为私聊送达进度解析无线电帧。消息接收和送达确认保持不变。';

  @override
  String get powerSaving_cacheChannelKeyHashes => '缓存频道参数';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      '处理传入数据包时，重复使用未更改频道密钥的已计算哈希。消息校验和解密保持不变。';

  @override
  String get powerSaving_pauseHiddenStatusAnimations => '暂停隐藏的状态动画';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      '在可见区域之外、被其他屏幕覆盖以及应用不活动时，停止发送圆点和脉动指示器。屏幕上可见的指示器继续播放动画。';

  @override
  String get powerSaving_disableContinuousStatusAnimations => '静态状态指示器';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      '将发送圆点动画和状态指示器的柔和脉动替换为静态指示器，包括屏幕上。状态、重复计数和发送处理保持不变。';

  @override
  String get powerSaving_reduceBlePluginLogs => '减少蓝牙诊断日志';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      '减少 Android、iOS 和 macOS 上的蓝牙诊断输出。警告、错误和应用的帧日志保持不变。在 Windows、Linux 和浏览器中无效。';

  @override
  String get powerSaving_deferBleLogDescriptions => '延迟生成帧日志描述';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      '在需要显示或复制时才生成文字描述。帧数据和记录时间会立即保存；日志内容和隐私数据保护不变。';

  @override
  String get powerSaving_uiNotificationInterval => '界面更新间隔';

  @override
  String get powerSaving_uiNotificationDescription =>
      '在事件连续到来时合并普通更新。间隔越长，显示越不及时。数据包和确认的处理不会延迟；连接状态的变化保持原有的 50 毫秒窗口。';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds 毫秒';
  }

  @override
  String get powerSaving_profile => '配置文件';

  @override
  String get powerSaving_disabled => '关闭';

  @override
  String get powerSaving_balanced => '均衡';

  @override
  String get powerSaving_economical => '节约';

  @override
  String get powerSaving_maximum => '最大节能';

  @override
  String get powerSaving_custom => '自定义设置';

  @override
  String get powerSaving_hiddenRadioStatsInterval => '隐藏屏幕上的无线电统计间隔';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      '在无线电统计屏幕被其他屏幕覆盖或应用不活动时生效。可见屏幕仍每秒更新一次。其他功能可能请求更频繁的更新。';

  @override
  String get powerSaving_customDescription => '最小值保持原有行为。自定义设置与预设配置文件分开保存。';

  @override
  String get powerSaving_presetDescription => '预设配置文件的值是固定的。如需单独调整，请选择“自定义设置”。';

  @override
  String get powerSaving_pauseHiddenRadioIndicator => '暂停隐藏的无线电指示器的轮询';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      '当指示器被隐藏、被其他屏幕覆盖或应用不活动时，停止为其轮询。消息发送和其他轮询使用者仍保留所需的更新。';

  @override
  String get powerSaving_batteryInterval => '节点电池查询间隔';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return '在应用打开时和后台均生效。连接监控的静默阈值为 $minutes 分钟；间隔越长，发现无响应连接越慢。手动刷新仍可使用。';
  }

  @override
  String get powerSaving_gpsInterval => '节点 GPS 更新间隔';

  @override
  String get powerSaving_gpsDescription =>
      '在应用打开时和后台均生效，仅当节点上开启了 GPS 时适用。间隔越长，显示的节点位置越不及时。手机 GPS 和 wardrive 单独设置。';

  @override
  String get powerSaving_pauseIdleImageCleanup => '空闲时暂停图像清理';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      '仅在存在未完成的图像或为识别重复而保留的最近完成图像时执行清理。缺失数据包的等待时间不变。';

  @override
  String get powerSaving_pauseHiddenGifs => '暂停隐藏的 GIF';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      '在可见区域之外、被其他屏幕覆盖以及应用不活动时，停止 GIF 帧。返回时继续播放，除非你手动暂停了该 GIF。';

  @override
  String get powerSaving_backgroundReconnectInterval => '后台重新连接的间隔';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      '仅限 BLE 和 TCP，在前六次 1/2/4/8/16/30 秒的等待之后生效。应用不活动时适用；返回应用后恢复正常节奏。等待越长，连接恢复可能越慢。连接所用的时间会计入等待。';

  @override
  String get powerSaving_cpuSleepAlways => '尽可能始终允许 CPU 休眠';

  @override
  String get powerSaving_cpuSleepBle => 'BLE 连接时';

  @override
  String get powerSaving_cpuSleepDescription =>
      '允许设备在操作之间休眠。单独的选项在后台生效；所有活动场景都必须允许休眠。“始终”选项不受场景限制。';

  @override
  String get powerSaving_cpuSleepProxy => 'companion 代理运行时';

  @override
  String get powerSaving_cpuSleepTcp => 'TCP 连接时';

  @override
  String get powerSaving_cpuSleepTitle => 'CPU 休眠（Android）';

  @override
  String get powerSaving_cpuSleepWardrive => 'wardrive 运行时';

  @override
  String get powerSaving_cpuSleepUnconditional => '始终，无例外';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      '完全释放本应用的 CPU 唤醒锁，包括操作进行期间。设备休眠可能延迟或中断这些操作。Android 和其他组件的唤醒锁不变。';

  @override
  String get powerSaving_blePriorityTitle => '与节点的 BLE 连接模式';

  @override
  String get powerSaving_blePriorityDescription =>
      '重新连接到节点后生效。“原始”不请求任何更改；High 优先考虑速度，Low power 优先考虑节能。实际参数由 Android 和节点决定；节能模式可能使数据交换变慢。';

  @override
  String get powerSaving_bleOriginal => '原始';

  @override
  String get powerSaving_bleBalanced => '均衡（Balanced）';

  @override
  String get powerSaving_bleHigh => '高速（High）';

  @override
  String get powerSaving_bleLowPower => '节能（Low power）';

  @override
  String get powerSaving_releaseTcpWifiLock => '不为 TCP 保持 Wi-Fi';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      '通过 TCP 连接节点时（包括经由 Tailscale）允许 Wi-Fi 正常节能。立即生效，屏幕上和后台均适用；后台服务和 CPU 休眠设置不变。部分设备上可能出现延迟或连接中断。';

  @override
  String get powerSaving_reduceDeliveryObservationWrites => '减少送达统计的重写';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      '仅更新已保存送达统计中发生变化的部分。内容和顺序不变，保存也不会额外延迟。';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS：后台保持';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      '内置 TCP 后台保持的实验性选项。可通过“自定义设置”使用；原始值保持当前行为。帧和 GPU 保护保持开启。';

  @override
  String get powerSaving_iosImmortalizerFrames => '在后台暂停 UI 帧调度';

  @override
  String get powerSaving_iosImmortalizerHooks => '简化原生钩子处理';

  @override
  String get powerSaving_iosImmortalizerMode => '后台保持模式';

  @override
  String get powerSaving_iosImmortalizerOriginal => '标准（钩子和静音音频）';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio => '无音频（实验性）';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      '没有静音音频时，iOS 可能暂停应用和消息送达。音频设置会保留，但在此模式下不生效。';

  @override
  String get powerSaving_iosImmortalizerSampleRate => '静音文件采样率';

  @override
  String get powerSaving_iosImmortalizerEightKhz => '原始：8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate => '按实际音频输出';

  @override
  String get powerSaving_iosImmortalizerBuffer => '首选音频 I/O 缓冲区';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      '这是对 iOS 的请求，而不是保证的硬件时长。“系统”保持原有偏好不变。已接受的值请在诊断中查看。';

  @override
  String get powerSaving_iosImmortalizerSystem => '系统（原有偏好）';

  @override
  String get powerSaving_iosImmortalizerLoop => '静音循环长度';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      '原始为 1 秒。更长的 PCM 循环占用更多内存；尚未证实能节省电量。';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return '节点 CLI：$nodeName';
  }

  @override
  String get companionCli_description => '已连接节点的服务控制台';

  @override
  String get companionCli_noNode => '未选择节点';

  @override
  String get companionCli_localOnly => '命令仅在当前连接的节点上执行';

  @override
  String get companionCli_sharedHistory => '标明节点的共享历史';

  @override
  String get companionCli_empty => '控制台历史为空。试试 ver 命令。';

  @override
  String get companionCli_command => '命令';

  @override
  String get companionCli_send => '执行命令';

  @override
  String get companionCli_emptyReply => '收到空回复';

  @override
  String get companionCli_unavailable =>
      '发送需要连接协议版本 14 或更新（MeshCore 1.18+）的 companion 节点。历史仍可查看。';

  @override
  String get companionCli_busy => '请等待当前命令完成。';

  @override
  String get companionCli_invalidCommand => '请输入一条不含换行和空字节、至少两个 UTF-8 字节的命令。';

  @override
  String get companionCli_tooLong =>
      '命令超出限制：最多 172 个 UTF-8 字节；set radio 参数最多 131 字节。';

  @override
  String get companionCli_tagExhausted => 'CLI 请求标识符已用尽。请重新启动应用以开始新的安全会话。';

  @override
  String get companionCli_timeout => '未能及时收到回复。命令可能已执行；不会自动重试。正在更新连接。';

  @override
  String get companionCli_protocolError => '节点或代理拒绝了请求。';

  @override
  String get companionCli_disconnected => '连接或节点已更改。命令不会自动恢复执行。';

  @override
  String get companionCli_historyError => '无法读取或保存控制台历史。';

  @override
  String get companionCli_sendFailed => '无法确认命令已发送。不会自动重试。';

  @override
  String get cliHistory_temporary => '在此浏览器中，CLI 历史仅保留到页面重新加载前，不会保存到设置中。';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      '清除当前节点的此控制台历史？其他节点的历史将保留。正在执行的命令不会被取消。';

  @override
  String get companionCli_helpNote =>
      '命令在已连接的 companion 节点上执行。点按命令即可插入，替换 <...> 参数后点按发送。可用性取决于固件和板子。';

  @override
  String get companionCli_helpGetTimezone => '显示已设置的 UTC 偏移（小时）。';

  @override
  String get companionCli_helpSetTimezone =>
      '设置 UTC 偏移，范围为 −12 至 +14 小时，可包含小数。';

  @override
  String get companionCli_helpSetPin => '设置 BLE PIN。在 set pin 后输入你自己的数字 PIN。';

  @override
  String get companionCli_helpGetCad => '显示信道活动检测（CAD）是否开启。';

  @override
  String get companionCli_helpSetCad => '开启或关闭信道活动检测（CAD）。';

  @override
  String get companionCli_helpGetRxGain => '显示无线电芯片的增强接收增益是否开启。';

  @override
  String get companionCli_helpSetRxGain => '开启或关闭增强接收增益。需要无线电驱动支持。';

  @override
  String get companionCli_helpGetPathHashMode =>
      '显示泛洪数据包的路径哈希长度模式：每跳 0 = 1 字节，1 = 2 字节，2 = 3 字节。';

  @override
  String get companionCli_helpSetTx => '以 dBm 为单位设置 LoRa 发射功率，并通过无线电驱动立即生效。';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote => '只有带 Wi-Fi 接口编译的固件才支持这些命令。更改配置后需要重启。';

  @override
  String get companionCli_helpGetWifiSsid => '显示已设置的 Wi-Fi 网络名称（SSID）。';

  @override
  String get companionCli_helpGetWifiPassword => '以明文显示已保存的 Wi-Fi 密码。';

  @override
  String get companionCli_helpGetWifiEnabled => '显示设置中是否启用 Wi-Fi：0 或 1。';

  @override
  String get companionCli_helpGetWifiStatus => '显示节点当前是否已连接 Wi-Fi。';

  @override
  String get companionCli_helpGetWifiIp => '显示节点在 Wi-Fi 中的 IP 地址，或提示未连接。';

  @override
  String get companionCli_helpSetWifiSsid => '设置 Wi-Fi 网络名称。重启后生效。';

  @override
  String get companionCli_helpSetWifiPassword => '设置 Wi-Fi 密码。重启后生效。';

  @override
  String get companionCli_helpSetWifiEnabled => '启用（1）或禁用（0）Wi-Fi。重启后生效。';

  @override
  String get companionCli_helpClearWifi => '清除已保存的 Wi-Fi 网络名称和密码。重启后生效。';

  @override
  String get companionCli_helpHardwareTitle => '特定板子的命令';

  @override
  String get companionCli_helpHardwareNote =>
      'FEM 增益命令取决于板子和前端模块。风扇命令适用于 T-Beam 1W。';

  @override
  String get companionCli_helpGetFan => '显示 T-Beam 1W 的风扇模式、温度、风扇状态和冷却时间。';

  @override
  String get companionCli_helpSetFan => '设置 T-Beam 1W 的风扇模式：开、关或自动。';

  @override
  String get companionCli_helpSetFanLow =>
      '以 °C 为单位设置风扇的温度下限阈值：0–100，低于 fan.hi。';

  @override
  String get companionCli_helpSetFanHigh =>
      '以 °C 为单位设置风扇的温度上限阈值：高于 fan.lo，最高 120。';

  @override
  String get updates_automaticCheck => '检查 GitHub 更新';

  @override
  String get updates_check => '检查更新';

  @override
  String get updates_checking => '正在检查更新…';

  @override
  String get updates_available => '有可用更新！查看发布页面…';

  @override
  String get updates_found => '发现新版本！点击前往发布页面。';

  @override
  String get updates_notFound => '未发现更新';

  @override
  String get updates_failed => '无法检查更新';

  @override
  String get updates_commitUnknown => '未提供';

  @override
  String get updates_errorMissingCommit => '此构建未包含应用提交的完整 SHA。';

  @override
  String get updates_errorUnknownCommit => '已安装构建的提交在 GitHub 仓库中不可用。';

  @override
  String get updates_errorDiverged => '已安装构建与发布版本的历史已分叉，无法判断哪个更新。';

  @override
  String get updates_errorNetwork => '无法访问 GitHub。请检查网络连接。';

  @override
  String get updates_errorTimeout => 'GitHub 未在规定时间内响应。';

  @override
  String get updates_errorRateLimit => 'GitHub 暂时限制了请求次数，请稍后重试。';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub 返回 HTTP 错误 $code。';
  }

  @override
  String get updates_errorResponse => 'GitHub 返回了无效的发布版本或提交信息。';

  @override
  String get updates_errorStorage => '无法保存更新检查状态。';

  @override
  String get updates_errorBrowser => '无法在浏览器中打开发布页面。';

  @override
  String get notification_lowBatteryTitle => '电量不足';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceName 的电池电量为 $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied => '无线电设置已应用，但节点未确认新的路径哈希大小';

  @override
  String get channels_notificationSettings => '通知设置';

  @override
  String get channels_notifyAll => '所有消息';

  @override
  String get channels_notifyMentionsOnly => '仅提及';

  @override
  String get channels_notifyNone => '静音';

  @override
  String channels_notificationModeTooltip(String mode) {
    return '通知: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      '多个联系人具有此前缀。名称仅为推测，此条目无法使用联系人操作。';

  @override
  String get map_pathTraceAddMoreHint => '点击更多节点以添加跳数，选择追踪的返回方式，然后点击“运行路径追踪”。';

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
  String get map_pathTraceModeRoundTrip => '往返';

  @override
  String get map_pathTraceModeRoundTripHint => '追踪经由这些跳发出，并沿原路返回。';

  @override
  String get map_pathTraceModeAsEntered => '按输入顺序';

  @override
  String get map_pathTraceModeAsEnteredHint => '追踪严格按这些跳进行。请自行添加返回你的跳。';

  @override
  String get map_pathTraceViewLast => '查看上次结果';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed => '无线电未确认移除。该联系人未被移除。';

  @override
  String get contacts_removeAutoAddNote =>
      '你的无线电会自动添加此类联系人，因此它下次发送广播时会重新出现。如需保持移除，请在联系人设置中关闭自动添加。';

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
  String get channels_scanQrCodeDesc => '通过二维码加入频道或社区。';

  @override
  String get channels_joinChannelTitle => '加入频道';

  @override
  String channels_joinChannelConfirm(String name) {
    return '将 \"$name\" 添加到你的无线电？';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" 已在你的无线电上';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => '更新位置';

  @override
  String get map_locationUpdated => '位置已更新';

  @override
  String map_locationNotShared(String name) {
    return '$name 回复中未包含位置';
  }

  @override
  String map_locationRequestFailed(String name) {
    return '$name 没有回复';
  }

  @override
  String get repeater_floodMaxAdvert => '广播泛洪最大跳数';

  @override
  String get repeater_floodMaxAdvertHelper =>
      '广播（advert）泛洪可传输的最大跳数 (0-64，默认 8)';

  @override
  String get repeater_floodMaxUnscoped => '无区域泛洪最大跳数';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      '未指定区域的泛洪最大跳数 (0-64，默认 64)。较低的值（如 3）可将无区域流量限制在本地。';

  @override
  String get repeater_floodMaxUnscopedUnset => '与泛洪最大跳数相同';

  @override
  String get repeater_rxDelay => '接收延迟';

  @override
  String get repeater_rxDelayHelper =>
      '转发前先暂缓处理以弱信号收到的泛洪包，让强信号路径优先，从而减少重复发送 (0-20，0 为关闭)。';

  @override
  String get repeater_cad => '信道活动检测';

  @override
  String get repeater_cadHelper => '发射前先监听是否有活动，信道繁忙时等待。与干扰阈值配合使用。';

  @override
  String get repeater_adcMultiplier => '电池电压校准';

  @override
  String get repeater_adcMultiplierHelper => '电池电压读数的倍数 (0-10)。0 表示使用开发板默认值。';

  @override
  String get repeater_boardSupportNote => '并非所有开发板都支持此功能。不支持的开发板会拒绝该更改。';

  @override
  String get repeater_extraSf => '额外扩频因子';

  @override
  String get repeater_extraSfHelper =>
      '同时监听最多 3 个额外的扩频因子（SF），用逗号分隔（例如 9,10）。留空则关闭。';

  @override
  String get repeater_lr2021Only =>
      '仅适用于配备 LR2021 无线电的转发节点。其他转发节点没有此设置，会拒绝该更改。';

  @override
  String get chatBackground_choosePicture => '选择图片';

  @override
  String get chatBackground_fade => '淡化';

  @override
  String get chatBackground_none => '无';

  @override
  String get chatBackground_picture => '图片';

  @override
  String get chatBackground_pictureFailed => '无法使用该图片';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return '你的主题“$name”为所有聊天设置了背景。请在该主题中关闭此项，才能使用这里的背景。';
  }

  @override
  String get chatBackground_thisChatOnly => '仅用于此聊天';

  @override
  String get chatBackground_title => '聊天背景';

  @override
  String get themes_accent => '强调色';

  @override
  String get themes_accentHelp => '按钮、高亮和你的聊天气泡';

  @override
  String get themes_background => '背景';

  @override
  String get themes_backgroundHelp => '深色背景会生成深色主题';

  @override
  String get themes_builtIn => '内置';

  @override
  String get themes_chatBackground => '聊天背景';

  @override
  String get themes_chatBackgroundEverywhere => '用于所有聊天';

  @override
  String get themes_chatBackgroundEverywhereHelp => '同时会替换单个聊天中设置的背景';

  @override
  String get themes_chatBackgroundHelp => '显示在没有自己背景的聊天中';

  @override
  String get themes_codeCopied => '主题代码已复制';

  @override
  String get themes_copyCode => '复制主题代码';

  @override
  String themes_copyName(String name) {
    return '$name 副本';
  }

  @override
  String get themes_create => '创建主题';

  @override
  String get themes_customize => '自定义副本';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle => '标准颜色，跟随浅色/深色设置';

  @override
  String themes_deleteConfirm(String name) {
    return '删除主题“$name”？';
  }

  @override
  String get themes_editTitle => '编辑主题';

  @override
  String get themes_exportAll => '导出我的主题';

  @override
  String get themes_exportFailed => '无法导出主题';

  @override
  String get themes_exportFile => '导出到文件';

  @override
  String get themes_hexColor => '十六进制颜色';

  @override
  String get themes_iconChanged => '已更改';

  @override
  String get themes_iconPictureFailed => '无法使用该图片';

  @override
  String get themes_iconRepeater => '中继器';

  @override
  String get themes_iconReset => '使用默认图标';

  @override
  String get themes_iconRoom => '房间';

  @override
  String get themes_iconSend => '发送按钮';

  @override
  String get themes_iconSensor => '传感器';

  @override
  String get themes_iconUsePicture => '使用图片';

  @override
  String get themes_icons => '图标';

  @override
  String get themes_iconsHelp => '点按图标，可换成其他图标或你自己的图片';

  @override
  String get themes_import => '导入主题';

  @override
  String get themes_importFile => '从文件导入';

  @override
  String get themes_importFileNone => '该文件中没有找到主题';

  @override
  String themes_importFileResult(int count) {
    return '已导入 $count 个主题';
  }

  @override
  String get themes_importHint => '粘贴主题代码';

  @override
  String get themes_importInvalid => '这不是有效的主题代码';

  @override
  String themes_imported(String name) {
    return '已添加主题“$name”';
  }

  @override
  String get themes_lowContrast => '在此背景上很难看清强调色';

  @override
  String get themes_mapMarkers => '地图标记';

  @override
  String get themes_mapMarkersHelp => '更换地图上节点和你自己的标记';

  @override
  String get themes_myThemes => '我的主题';

  @override
  String get themes_myThemesEmpty => '选择背景和强调色，制作你自己的主题。';

  @override
  String get themes_name => '名称';

  @override
  String get themes_nameRequired => '请为主题起个名字';

  @override
  String get themes_newTitle => '新主题';

  @override
  String get themes_pasteCode => '粘贴主题代码';

  @override
  String get themes_preview => '预览';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => '今晚网络里有人吗？';

  @override
  String get themes_previewOutgoing => '收到，信号很清楚！';

  @override
  String get themes_previewSwitch => '通知';

  @override
  String get themes_saveAndUse => '保存并使用';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => '主题';

  @override
  String get appSettings_holidayAnimations => '节日消息动画';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      '有人发送节日祝福时，显示蝙蝠、火鸡、圣诞老人或烟花';

  @override
  String get themes_holidays => '节日';

  @override
  String get themes_holidayAutoSwitch => '自动切换';

  @override
  String get themes_holidayAutoSwitchSubtitle => '每个节日的主题从节日前 17 天使用到节日当天';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return '已自动启用$holiday主题。节日过后会恢复你自己的主题。';
  }

  @override
  String get themes_holidayAutoAppliedTag => '已自动启用';

  @override
  String get holidayGreeting_halloween =>
      '万圣节快乐|萬聖節快樂|万圣夜快乐|萬聖夜快樂|不给糖就捣蛋|不給糖就搗蛋';

  @override
  String get holidayGreeting_thanksgiving => '感恩节快乐|感恩節快樂|感恩节愉快|感恩節愉快';

  @override
  String get holidayGreeting_christmas =>
      '圣诞快乐|聖誕快樂|圣诞节快乐|聖誕節快樂|圣诞节愉快|聖誕節愉快|圣诞愉快|聖誕愉快';

  @override
  String get holidayGreeting_newYear => '新年快乐|新年快樂|元旦快乐|元旦快樂|新年好|新年愉快';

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
  String get appSettings_languagePtPt => '葡萄牙语（葡萄牙）';

  @override
  String get receivedImage_syntheticBadge => 'AI 重建';

  @override
  String appBar_offlineSubtitle(String name) {
    return '离线 · $name';
  }

  @override
  String get appBar_offline => '离线';

  @override
  String get appBar_reconnecting => '正在重新连接…';

  @override
  String get connectSheet_title => '连接无线电';

  @override
  String connectSheet_reconnect(String name) {
    return '重新连接到 $name';
  }

  @override
  String get connectSheet_chooseRadio => '选择无线电';

  @override
  String get connectSheet_chooseRadioSubtitle => '蓝牙、USB 或 TCP';

  @override
  String get connectSheet_stopReconnecting => '停止重新连接';

  @override
  String connectSheet_reconnectFailed(String name) {
    return '无法连接到 $name。请确保其已开机且在附近。';
  }

  @override
  String get chat_composerOffline => '连接到无线电后才能发送消息';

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
  String get chess_menuGames => '国际象棋对局';

  @override
  String chess_menuGamesCount(int count) {
    return '国际象棋对局 ($count)';
  }

  @override
  String get chess_sheetTitle => '国际象棋';

  @override
  String get chess_sectionNewGame => '新对局';

  @override
  String get chess_sectionYourGames => '我的对局';

  @override
  String get chess_sectionInvites => '公开邀请';

  @override
  String get chess_sectionLive => '进行中的对局';

  @override
  String get chess_sectionFinished => '已结束';

  @override
  String get chess_newChallenge => '挑战某人';

  @override
  String get chess_newChallengeSubtitle => '从此频道最近发言的人中选择';

  @override
  String get chess_newOpenInvite => '发布公开邀请';

  @override
  String get chess_newOpenInviteSubtitle => '此频道中的任何人都可以接受';

  @override
  String get chess_emptyTitle => '还没有对局';

  @override
  String get chess_emptySubtitle => '挑战某人或发布公开邀请。频道中的任何人都可以观战。';

  @override
  String chess_vs(String white, String black) {
    return '$white 对 $black';
  }

  @override
  String get chess_unknownPlayer => '未知';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter 向 $target 发起了挑战';
  }

  @override
  String get chess_rowYourOpenInvite => '你的公开邀请';

  @override
  String chess_rowYourChallenge(String name) {
    return '你向 $name 发起了挑战';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return '与 $name 的对局';
  }

  @override
  String get chess_rowStarting => '等待对局开始';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return '第 $number 步 · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name 正在寻找对手';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name 向你发起了挑战';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return '每步用时: $deadline';
  }

  @override
  String get chess_accept => '接受';

  @override
  String get chess_decline => '拒绝';

  @override
  String get chess_remove => '移除';

  @override
  String get chess_cancelInvite => '取消邀请';

  @override
  String get chess_cancelInviteTitle => '取消此邀请？';

  @override
  String get chess_sendFailed => '无法发送。请检查无线电连接。';

  @override
  String chess_challengeSent(String name) {
    return '已向 $name 发送挑战';
  }

  @override
  String get chess_inviteSent => '公开邀请已发布';

  @override
  String get chess_pickOpponent => '选择挑战对象';

  @override
  String get chess_noRecentSenders => '此频道最近没有人发言。';

  @override
  String get chess_deadlineLabel => '每步用时';

  @override
  String get chess_deadlineNone => '不限时';

  @override
  String get chess_deadline15m => '15 分钟';

  @override
  String get chess_deadline1h => '1 小时';

  @override
  String get chess_deadline6h => '6 小时';

  @override
  String get chess_deadline1d => '1 天';

  @override
  String get chess_deadline3d => '3 天';

  @override
  String get chess_colourLabel => '你的颜色';

  @override
  String get chess_colourRandom => '随机';

  @override
  String get chess_colourWhite => '白方';

  @override
  String get chess_colourBlack => '黑方';

  @override
  String get chess_sendChallenge => '发送挑战';

  @override
  String get chess_postInvite => '发布邀请';

  @override
  String get chess_gameGone => '此对局已不可用。';

  @override
  String chess_playerYou(String name) {
    return '$name (你)';
  }

  @override
  String get chess_toMoveChip => '该走棋';

  @override
  String get chess_statusYourMove => '轮到你了';

  @override
  String chess_statusWaiting(String name) {
    return '等待 $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '轮到 $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '本步剩余 $time';
  }

  @override
  String get chess_statusOverdue => '本步用时已到';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name 提议和棋';
  }

  @override
  String get chess_statusUnknownPosition => '下一步走棋后将显示棋盘。';

  @override
  String get chess_statusUnverified => '尚未确认对局双方。请求更新以进行确认。';

  @override
  String get chess_statusPlayersUnchecked => '对局双方未确认：这部手机没有收到邀请。';

  @override
  String get chess_statusMoveUnconfirmed => '你的这一步可能没有发出。请点按“请求更新”重新发送。';

  @override
  String get chess_actionResign => '认输';

  @override
  String get chess_actionOfferDraw => '提议和棋';

  @override
  String get chess_actionAcceptDraw => '接受和棋';

  @override
  String get chess_actionClaimTimeout => '超时判胜';

  @override
  String get chess_actionNudge => '请求更新';

  @override
  String get chess_actionNudgeTooltip => '请对局双方重新发送最新一步';

  @override
  String get chess_resignConfirmTitle => '认输并结束此对局？';

  @override
  String get chess_resignConfirmBody => '对手将获胜。';

  @override
  String get chess_movesTitle => '棋谱';

  @override
  String get chess_noMovesYet => '还没有走棋';

  @override
  String get chess_movesMissed => '(缺失)';

  @override
  String get chess_promoteTitle => '升变为';

  @override
  String get chess_pieceQueen => '后';

  @override
  String get chess_pieceRook => '车';

  @override
  String get chess_pieceBishop => '象';

  @override
  String get chess_pieceKnight => '马';

  @override
  String get chess_pieceKing => '王';

  @override
  String get chess_piecePawn => '兵';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square：白$piece';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square：黑$piece';
  }

  @override
  String get chess_resultDraw => '和棋';

  @override
  String chess_resultWon(String name) {
    return '$name 获胜';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => '将死';

  @override
  String get chess_endResignation => '认输';

  @override
  String get chess_endTimeout => '超时';

  @override
  String get chess_endDrawAgreed => '协议和棋';

  @override
  String get chess_endStalemate => '逼和';

  @override
  String get chess_endInsufficient => '子力不足无法将死';

  @override
  String get chess_endFiftyMoves => '五十步规则';

  @override
  String get chess_endRepetition => '重复局面';

  @override
  String get chess_endCancelled => '邀请已取消';

  @override
  String get chess_endDeclined => '挑战已被拒绝';

  @override
  String get chess_endExpired => '邀请已过期';

  @override
  String get chess_endTaken => '已被其他人抢先接受';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours 小时 $minutes 分钟';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days 天 $hours 小时';
  }

  @override
  String get chess_notificationSender => '国际象棋';

  @override
  String chess_notifyChallenge(String name) {
    return '$name 向你发起了对局挑战';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name 接受了你的对局';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name 接受了你的对局。你执白，轮到你走棋。';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name 拒绝了你的挑战';
  }

  @override
  String get chess_notifyTaken => '其他人已抢先接受该对局';

  @override
  String get chess_notifyGameStartedYourMove => '对局已开始。你执白，轮到你走棋。';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name 走了 $move。轮到你了。';
  }

  @override
  String chess_notifyGameOver(String name) {
    return '你与 $name 的对局已结束';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name 认输了。你获胜。';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name 提议和棋';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name 接受了和棋';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name 申请超时判胜';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name 与 $opponent 开始了一盘国际象棋';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name 走了 $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name 认输了';
  }

  @override
  String get chess_noticeWatch => '观战';

  @override
  String get appSettings_gameNotices => '频道中的对局提示';

  @override
  String get appSettings_gameNoticesSubtitle =>
      '在频道聊天中显示国际象棋对局。可以在某个频道的菜单里单独隐藏。隐藏不会中断对局。';

  @override
  String get channels_gameNotices => '对局提示';

  @override
  String get channels_gameNoticesShown => '在此频道显示';

  @override
  String get channels_gameNoticesHidden => '在此频道隐藏';

  @override
  String get channels_gameNoticesDefault => '使用应用默认设置';

  @override
  String get chess_moveConfirmTitle => '走这一步？';

  @override
  String chess_moveConfirmBody(String move) {
    return '确定要走 $move 吗？';
  }

  @override
  String get chess_moveConfirmPlay => '走棋';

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
