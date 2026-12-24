// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => '연락처';

  @override
  String get nav_channels => '채널';

  @override
  String get nav_map => '지도';

  @override
  String get common_cancel => '취소';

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
  String get backupRestore_title => '백업 및 복원';

  @override
  String get backupRestore_subtitle => '앱 데이터와 무전기 설정을 저장하거나 복원합니다';

  @override
  String get backupRestore_import => '가져오기';

  @override
  String get backupRestore_selectImportFile => '파일 가져오기';

  @override
  String get backupRestore_password => '비밀번호(선택)';

  @override
  String get backupRestore_items => '백업 및 복원 항목';

  @override
  String get backupRestore_locationSettings => '위치 설정';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => '개인 키(민감)';

  @override
  String get backupRestore_ipfsKey => 'IPFS API 키(민감)';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API 키(민감)';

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
  String get common_ok => '확인';

  @override
  String get common_connect => '연결하기';

  @override
  String get common_unknownDevice => '알 수 없는 장치';

  @override
  String get common_save => '저장';

  @override
  String get common_delete => '삭제';

  @override
  String get common_deleteAll => '모두 삭제';

  @override
  String get common_close => '닫기';

  @override
  String get common_done => '완료';

  @override
  String get common_edit => '수정';

  @override
  String get common_add => '추가';

  @override
  String get common_settings => '설정';

  @override
  String get common_disconnect => '연결 해제';

  @override
  String get common_connected => '연결됨';

  @override
  String get common_disconnected => '연결 해제됨';

  @override
  String get common_create => '만들기';

  @override
  String get common_continue => '계속';

  @override
  String get common_share => '공유';

  @override
  String get common_copy => '복사';

  @override
  String get common_retry => '다시 시도';

  @override
  String get common_hide => '숨기기';

  @override
  String get common_remove => '제거';

  @override
  String get common_enable => '사용';

  @override
  String get common_disable => '사용 안 함';

  @override
  String get common_undo => '되돌리기';

  @override
  String get messageStatus_sent => '전송됨';

  @override
  String get messageStatus_delivered => '전달됨';

  @override
  String get messageStatus_pending => '전송 중';

  @override
  String get messageStatus_failed => '전송 실패';

  @override
  String get messageStatus_repeated => '반복 수신됨';

  @override
  String get messageStatus_failedChannel => '이 라디오로 메시지를 보낼 수 없습니다.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return '아직 충분한 리피터에서 들리지 않았습니다. $maxResends회 중 $resends회 재전송했습니다.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return '전송했지만, $required개 중 $hops개의 리피터에서만 되돌아왔습니다. 이 라디오가 수신할 수 있는 범위보다 더 멀리 갔을 수도 있습니다.';
  }

  @override
  String get messageStatus_sentChannel =>
      '전송됨. 채널은 전달을 확인하지 않으므로, 이 라디오가 보냈다는 의미만 있습니다.';

  @override
  String get messageStatus_sentDirect => '전송됨. 연락처의 확인을 기다리는 중입니다.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
      one: '1회',
    );
    return '$_temp0 들림. 가까운 리피터가 전달했습니다.';
  }

  @override
  String get common_reboot => '재부팅';

  @override
  String get common_loading => '불러오는 중...';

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
  String get common_autoRefresh => '자동 새로고침';

  @override
  String get common_interval => '간격';

  @override
  String get common_default => '기본값';

  @override
  String get common_clear => '지우기';

  @override
  String get common_send => '보내기';

  @override
  String get common_apply => '적용';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => '블루투스';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'TCP를 통해 연결';

  @override
  String get tcpHostLabel => 'IP 주소';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => '포트';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => '엔드포인트를 입력한 뒤 연결하세요.';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return '$endpoint에 연결 중...';
  }

  @override
  String get tcpErrorHostRequired => 'IP 주소가 필요합니다.';

  @override
  String get tcpErrorPortInvalid => '포트 번호는 1에서 65535 사이여야 합니다.';

  @override
  String get tcpErrorUnsupported => '이 플랫폼에서는 TCP 트랜스포트를 지원하지 않습니다.';

  @override
  String get tcpErrorTimedOut => 'TCP 연결이 시간 초과되었습니다.';

  @override
  String tcpConnectionFailed(String error) {
    return 'TCP 연결 실패: $error';
  }

  @override
  String get tcpBookmarksLabel => '최근 연결';

  @override
  String get tcpBookmarksSetName => '북마크 이름 설정';

  @override
  String get tcpBookmarksFavouritesSubtitle => '즐겨찾기로 표시하면 연결 기록에서 제거되지 않습니다';

  @override
  String get usbScreenTitle => 'USB를 통해 연결';

  @override
  String get usbScreenSubtitle => '감지된 시리얼 장치를 선택하고 MeshCore 노드에 직접 연결하십시오.';

  @override
  String get usbScreenStatus => 'USB 장치를 선택하세요.';

  @override
  String get usbScreenNote =>
      'USB 직렬 통신은 지원되는 Android 기기 및 데스크톱 플랫폼에서 사용할 수 있습니다.';

  @override
  String get usbScreenEmptyState => 'USB 장치가 없습니다. 하나 연결한 뒤 새로고침하세요.';

  @override
  String get usbErrorPermissionDenied => 'USB 접근 권한이 거부되었습니다.';

  @override
  String get usbErrorDeviceMissing => '선택한 USB 장치를 더 이상 사용할 수 없습니다.';

  @override
  String get usbErrorInvalidPort => '유효한 USB 장치를 선택하세요.';

  @override
  String get usbErrorBusy => '다른 USB 연결 요청이 이미 진행 중입니다.';

  @override
  String get usbErrorNotConnected => 'USB 장치가 연결되지 않았습니다.';

  @override
  String get usbErrorOpenFailed => '선택한 USB 장치를 열 수 없습니다.';

  @override
  String get usbErrorConnectFailed => '선택한 USB 장치에 연결하지 못했습니다.';

  @override
  String get usbErrorUnsupported => '이 플랫폼에서는 USB 직렬 통신을 지원하지 않습니다.';

  @override
  String get usbErrorAlreadyActive => 'USB 연결이 이미 활성 상태입니다.';

  @override
  String get usbErrorNoDeviceSelected => 'USB 장치가 선택되지 않았습니다.';

  @override
  String get usbErrorPortClosed => 'USB 연결이 열려 있지 않습니다.';

  @override
  String get usbErrorConnectTimedOut =>
      '연결 시간이 초과되었습니다. 장치에 USB Companion 펌웨어가 있는지 확인하세요.';

  @override
  String get usbFallbackDeviceName => '웹 시리얼 장치';

  @override
  String get usbStatus_notConnected => 'USB 장치를 선택하세요.';

  @override
  String get usbStatus_connecting => 'USB 장치에 연결 중...';

  @override
  String get usbStatus_searching => 'USB 장치 검색 중...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB 연결 실패: $error';
  }

  @override
  String get scanner_scanning => '장치 검색 중...';

  @override
  String get scanner_connecting => '연결 중...';

  @override
  String get scanner_disconnecting => '연결 해제 중...';

  @override
  String get scanner_notConnected => '연결되지 않음';

  @override
  String scanner_connectedTo(String deviceName) {
    return '$deviceName에 연결됨';
  }

  @override
  String get scanner_searchingDevices => 'MeshCore 장치를 검색 중...';

  @override
  String get scanner_tapToScan => 'MeshCore 장치를 찾기 위해 스캔 버튼을 누르세요.';

  @override
  String scanner_connectionFailed(String error) {
    return '연결 실패: $error';
  }

  @override
  String get scanner_stop => '중지';

  @override
  String get scanner_scan => '스캔';

  @override
  String get scanner_bluetoothOff => '블루투스가 꺼져 있습니다.';

  @override
  String get scanner_bluetoothOffMessage => '기기를 검색하려면 블루투스를 켜세요.';

  @override
  String get scanner_chromeRequired => 'Chrome 브라우저 필요';

  @override
  String get scanner_chromeRequiredMessage =>
      '이 웹 앱은 블루투스 지원을 위해 Google Chrome 또는 Chromium 기반 브라우저가 필요합니다.';

  @override
  String get scanner_enableBluetooth => '블루투스 켜기';

  @override
  String get scanner_bluetoothWebUnsupported =>
      '브라우저에서는 블루투스를 사용할 수 없습니다. 대신 USB로 연결하세요.';

  @override
  String get device_quickSwitch => '빠른 전환';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => '설정';

  @override
  String get settings_deviceInfo => '장치 정보';

  @override
  String get settings_appSettings => '앱 설정';

  @override
  String get settings_appSettingsSubtitle => '알림, 메시징, 지도 설정';

  @override
  String get settings_nodeSettings => '노드 설정';

  @override
  String get settings_nodeName => '노드 이름';

  @override
  String get settings_nodeNameNotSet => '설정되지 않음';

  @override
  String get settings_nodeNameHint => '노드 이름을 입력하세요';

  @override
  String get settings_nodeNameUpdated => '이름이 변경되었습니다.';

  @override
  String get settings_radioSettings => '라디오 설정';

  @override
  String get settings_radioSettingsSubtitle => '주파수, 전력, 확산 계수';

  @override
  String get settings_radioSettingsUpdated => '라디오 설정이 업데이트되었습니다.';

  @override
  String get settings_regionSettings => '리전';

  @override
  String get settings_regionSettingsSubtitle => '저장된 리전 관리';

  @override
  String get settings_regionEmptyExplanation =>
      '지역을 설정하면 플러딩 메시지는 그 지역 안의 리피터만 전달합니다. 가까운 리피터에서 가져오거나 이름으로 추가하세요.';

  @override
  String get settings_regionFetchFromRepeaters => '리피터에서 가져오기';

  @override
  String get settings_regionDefault => '기본 지역';

  @override
  String get settings_regionDefaultSubtitle => '지역이 설정되지 않은 채널에 사용됩니다';

  @override
  String get settings_regionDefaultNone => '없음';

  @override
  String settings_regionUseRadioDefault(String region) {
    return '무전기 기본값 ($region)';
  }

  @override
  String get settings_regionNoRegion => '지역 없음 (범위 미지정)';

  @override
  String get settings_regionRadioDefault => '무전기 기본 지역';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      '무전기에 저장됩니다. 지역 없이 보내는 플러딩은 이 앱과 무전기에 연결된 다른 앱 모두 이 지역을 사용합니다.';

  @override
  String get settings_regionRadioDefaultUpdated => '무전기 기본 지역을 업데이트했습니다';

  @override
  String get settings_regionRadioDefaultFailed => '무전기 기본 지역을 업데이트하지 못했습니다';

  @override
  String get settings_regionManagement_screenTitle => '리전 관리';

  @override
  String get settings_regionNameHint => '리전 이름 입력';

  @override
  String get settings_regionAddRegion => '리전 추가';

  @override
  String get settings_regionFetchRegions => '리피터에서 리전 가져오기';

  @override
  String get settings_regionFetchRegionsFail => '리전을 찾을 수 없습니다';

  @override
  String get settings_regionFetchRegionsAlreadyExists => '이 리전은 이미 추가되었습니다';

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
  String get settings_regionName => '리전 이름';

  @override
  String get settings_regionDeleted => '리전이 삭제되었습니다';

  @override
  String get settings_deleteRegion => '리전 삭제';

  @override
  String settings_deleteRegionConfirm(String region) {
    return '리전 목록에서 \"$region\"을(를) 삭제할까요?';
  }

  @override
  String get settings_location => '위치';

  @override
  String get settings_locationSubtitle => 'GPS 좌표';

  @override
  String get settings_locationUpdated => '위치 및 GPS 설정이 업데이트되었습니다.';

  @override
  String get settings_locationBothRequired => '위도와 경도를 모두 입력하세요.';

  @override
  String get settings_locationInvalid => '유효하지 않은 위도 또는 경도.';

  @override
  String get settings_locationGPSEnable => 'GPS 활성화';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'GPS를 사용하여 위치 정보를 자동으로 업데이트할 수 있도록 합니다.';

  @override
  String get settings_locationIntervalSec => 'GPS 간격 (초)';

  @override
  String get settings_locationIntervalInvalid =>
      '간격은 최소 60초 이상, 86400초 미만이어야 합니다.';

  @override
  String get settings_latitude => '위도';

  @override
  String get settings_longitude => '경도';

  @override
  String get settings_contactSettings => '연락처 설정';

  @override
  String get settings_contactSettingsSubtitle => '연락처 추가 방식 설정';

  @override
  String get settings_privacyMode => '개인 정보 보호 모드';

  @override
  String get settings_privacyModeSubtitle => '애드버트에서 이름/위치 정보 숨기기';

  @override
  String get settings_privacyModeToggle =>
      '애드버트에서 자신의 이름과 위치를 숨기기 위해 개인 정보 보호 모드를 켜거나 끄십시오.';

  @override
  String get settings_privacyModeEnabled => '개인 정보 보호 모드가 활성화되었습니다.';

  @override
  String get settings_privacyModeDisabled => '개인 정보 보호 모드가 비활성화되었습니다.';

  @override
  String get settings_privacy => '개인 정보 설정';

  @override
  String get settings_privacySubtitle => '어떤 정보를 공유할지 통제하세요.';

  @override
  String get settings_privacySettingsDescription =>
      '어떤 정보를 기기가 다른 사람들과 공유할지 선택하세요.';

  @override
  String get settings_denyAll => '모두 거부';

  @override
  String get settings_allowByContact => '내가 허용한 연락처만';

  @override
  String get settings_allowAll => '모든 것을 허용';

  @override
  String get settings_telemetryBaseMode => '텔레메트리 기본 모드';

  @override
  String get settings_telemetryLocationMode => '텔레메트리 위치 모드';

  @override
  String get settings_telemetryEnvironmentMode => '텔레메트리 환경 모드';

  @override
  String get settings_telemetryPerContactHint =>
      '연락처에 허용하려면 해당 채팅을 열고 메뉴에서 연락처 설정을 선택하세요.';

  @override
  String get settings_advertLocation => '애드버트 위치';

  @override
  String get settings_advertLocationSubtitle => '애드버트에 위치 정보를 포함하세요.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'GPS 업데이트 시 제로 홉 애드버트 자동 전송';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'GPS 위치가 변경되면 제로 홉 애드버트를 전송합니다(애드버트에 위치 포함 필요).';

  @override
  String get settings_multiAck => '다중 ACK';

  @override
  String get settings_multiAckSubtitle =>
      '전달을 개선하기 위해 ACK를 추가로 전송합니다. 무선 전송 시간이 더 필요합니다';

  @override
  String get settings_telemetryModeUpdated => '텔레메트리 모드 업데이트 완료';

  @override
  String get settings_actions => '작업';

  @override
  String get settings_export => '내보내기';

  @override
  String get settings_exportSubtitle => '연락처와 중계기를 GPX로 내보내기';

  @override
  String get settings_deleteAllPaths => '모든 경로 삭제';

  @override
  String get settings_deleteAllPathsSubtitle =>
      '연락처의 모든 로컬 경로 데이터를 지웁니다. 노드에 저장된 경로에는 영향을 주지 않습니다.';

  @override
  String get settings_sendAdvertisement => '애드버트 전송';

  @override
  String get settings_sendAdvertisementSubtitle => '지금 내 존재를 알립니다.';

  @override
  String get settings_advertisementSent => '애드버트가 전송되었습니다.';

  @override
  String get settings_syncTime => '시간 동기화';

  @override
  String get settings_syncTimeSubtitle => '장치 시계를 휴대폰 시간으로 설정';

  @override
  String get settings_timeSynchronized => '시간이 동기화되었습니다.';

  @override
  String get settings_refreshContacts => '연락처 새로고침';

  @override
  String get settings_refreshContactsSubtitle => '장치에서 연락처 목록을 다시 불러오기';

  @override
  String get settings_rebootDevice => '장치 재부팅';

  @override
  String get settings_rebootDeviceSubtitle => 'MeshCore 장치를 재부팅합니다.';

  @override
  String get settings_rebootDeviceConfirm => '정말 장치를 재부팅하시겠습니까? 연결이 끊어집니다.';

  @override
  String get settings_debug => '디버그';

  @override
  String get settings_companionDebugLog => '컴패니언 디버그 로그';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB 명령어, 응답 및 원시 데이터';

  @override
  String get settings_appDebugLog => '앱 디버그 로그';

  @override
  String get settings_appDebugLogSubtitle => '애플리케이션 디버그 메시지';

  @override
  String get settings_about => '정보';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) v$version';
  }

  @override
  String get settings_aboutLegalese => '2026 MeshCore 오픈 소스 프로젝트';

  @override
  String get settings_aboutDescription =>
      'MeshCore LoRa 메시 네트워크 장치를 위한 오픈소스 Flutter 클라이언트.';

  @override
  String get settings_aboutModDescription =>
      '「Advanced」 수정판은 원본 meshcore_open을 기반으로 하며, 원본 앱 저장소에 제안된 변경 사항이나 사용 지역에 특화된 변경 사항을 포함하고 있어 PR로 제출되지 않았습니다.';

  @override
  String get settings_aboutModLink =>
      'Github 릴리스: \nhttps://github.com/HDDen/meshcore-open/releases \n수정판 텔레그램 그룹: \nhttps://t.me/mcoadvanced \n수정판 웹사이트: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS 고도 데이터: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => '이름';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => '보드 이름';

  @override
  String get settings_infoStatus => '상태';

  @override
  String get settings_infoBattery => '배터리';

  @override
  String get settings_infoPublicKey => '공개 키';

  @override
  String get settings_infoContactsCount => '연락처 수';

  @override
  String get settings_infoChannelCount => '채널 수';

  @override
  String get settings_infoFirmware => '펌웨어 버전';

  @override
  String get settings_presets => '프리셋';

  @override
  String get settings_presetCustom => '사용자 지정';

  @override
  String get settings_radioMatchWarning =>
      '통신하는 모든 노드가 동일한 주파수, 대역폭, 확산 계수를 사용해야 합니다. 코딩 속도(CR)는 달라도 됩니다.';

  @override
  String get settings_frequency => '주파수 (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid => '유효하지 않은 주파수 (150-2500 MHz)';

  @override
  String get settings_bandwidth => '대역폭';

  @override
  String get settings_spreadingFactor => '확산 계수';

  @override
  String get settings_codingRate => '코딩 레이트';

  @override
  String get settings_txPower => '송신 전력 (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min~$max dBm';
  }

  @override
  String get settings_txPowerInvalid => '유효하지 않은 송신 전력 (0-22 dBm)';

  @override
  String get settings_clientRepeat => '오프그리드 중계';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return '오프그리드 반복용으로 주파수를 $freq MHz로 설정';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      '이 장치가 다른 장치의 메시 패킷을 중계하도록 허용합니다.';

  @override
  String get settings_clientRepeatFreqWarning =>
      '오프그리드 중계에는 433MHz, 869.495MHz 또는 918MHz 주파수가 필요합니다.';

  @override
  String settings_error(String message) {
    return '오류: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle => '수동 재전송 지연';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      '보낸 메시지가 중복 표시되는 것을 제거하는 내부 메커니즘에도 영향을 줍니다';

  @override
  String get settings_channelMaxbytesOutgoingTitle => '채널의 발신 payload 제한, 바이트';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      '이 제한은 메시지 텍스트와 보낸 사람 이름을 함께 계산합니다. 메시지가 특정 바이트 수를 초과하면 패킷 반복 확인이 더 이상 전송되지 않는 것으로 관찰되었습니다. BLE 연결에서 특히 두드러집니다. 확인이 계속 작동하는 대략적인 임계값은 139바이트입니다. TCP/USB의 경우 이 제한은 약 150바이트입니다.';

  @override
  String get settings_quickAnswersTitle => '빠른 답장';

  @override
  String get settings_quickAnswersSubtitle =>
      '빠른 답장으로 선택할 수 있는 문구 목록입니다. 연락처/채널 설정에서 할당합니다.';

  @override
  String get settings_quickAnswersAddText => '텍스트를 입력하세요';

  @override
  String get settings_quickAnswersEditText => '답장 편집';

  @override
  String get settings_quickAnswersSelect => '이 답장 활성화';

  @override
  String get settings_quickAnswersExists => '이미 존재합니다';

  @override
  String get settings_quickAnswersNotAdded => '이 채팅에 빠른 답장을 아직 추가하지 않았습니다!';

  @override
  String get settings_quickAnswersSendAtSelect => '선택 시 전송';

  @override
  String get appSettings_title => '앱 설정';

  @override
  String get appSettings_appearance => '모양';

  @override
  String get appSettings_theme => '테마';

  @override
  String get appSettings_themeSystem => '시스템 기본값';

  @override
  String get appSettings_themeLight => '밝음';

  @override
  String get appSettings_themeDark => '어두움';

  @override
  String get appSettings_language => '언어';

  @override
  String get appSettings_languageSystem => '시스템 기본값';

  @override
  String get appSettings_languageEn => '영어';

  @override
  String get appSettings_languageFr => '프랑스어';

  @override
  String get appSettings_languageEs => '스페인어';

  @override
  String get appSettings_languageDe => '독일어';

  @override
  String get appSettings_languagePl => '폴란드어';

  @override
  String get appSettings_languageSl => '슬로베니아어';

  @override
  String get appSettings_languagePt => '포르투갈어(브라질)';

  @override
  String get appSettings_languageIt => '이탈리아어';

  @override
  String get appSettings_languageZh => '중국어';

  @override
  String get appSettings_languageSv => '스웨덴어';

  @override
  String get appSettings_languageNl => '네덜란드어';

  @override
  String get appSettings_languageSk => '슬로바키아어';

  @override
  String get appSettings_languageBg => '불가리아어';

  @override
  String get appSettings_languageRu => '러시아어';

  @override
  String get appSettings_languageUk => '우크라이나어';

  @override
  String get repeater_pathHashModeOption0 => '1바이트';

  @override
  String get repeater_pathHashModeOption1 => '2바이트';

  @override
  String get repeater_pathHashModeOption2 => '3바이트';

  @override
  String get repeater_pathHashModeOption3 => '4바이트';

  @override
  String get appSettings_enableMessageTracing => '메시지 추적 기능 활성화';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      '메시지에 대한 상세한 경로 및 시간 정보를 표시';

  @override
  String get appSettings_enableTimeSeconds => '메시지 정보에 초 표시';

  @override
  String get appSettings_showKeyboardHidingButton => '키보드 숨기기 버튼 표시';

  @override
  String get settings_pathHashModeHelper =>
      '이 라디오가 보내는 플러딩 패킷의 경로에 기록되는 각 노드 ID의 크기: 1바이트(256개 ID, 최대 64홉), 2바이트(65,000개 ID, 최대 32홉), 3바이트(160만 개 ID, 최대 21홉). ID가 클수록 충돌이 줄어들지만, v1.14보다 오래된 펌웨어의 리피터는 2바이트 또는 3바이트 ID가 든 패킷을 버립니다.';

  @override
  String settings_requiresFirmware(Object version) {
    return '펌웨어 $version 이상이 필요합니다';
  }

  @override
  String get appSettings_channelMinHops => '충분히 멀리 전달될 때까지 채널 메시지 재전송';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      '메시지가 충분한 리피터에서 되돌아와 들리지 않으면 다시 전송합니다. 무선 전송 시간이 더 필요합니다.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return '필요한 홉 수: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
      one: '1회',
    );
    return '$_temp0까지 재전송';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters => '근처의 다른 리피터도 포함';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return '필요한 근처 리피터 수: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '근처의 서로 다른 리피터 $count대',
      one: '근처 리피터 1대',
    );
    return '$_temp0가 다시 전송하면, 그 너머로 전달되는 것이 들리지 않아도 전송된 것으로 처리합니다.';
  }

  @override
  String get appSettings_regionOnHopsLine => '홉 수 옆에 지역 표시';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      '채널 메시지의 지역을 홉 수 아래가 아닌 같은 줄에 표시합니다.';

  @override
  String get appSettings_notifications => '알림';

  @override
  String get appSettings_enableNotifications => '알림 활성화';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      '메시지와 애드버트에 대한 알림을 받으세요.';

  @override
  String get appSettings_notificationPermissionDenied => '알림 권한이 거부되었습니다.';

  @override
  String get appSettings_notificationsEnabled => '알림이 활성화되었습니다.';

  @override
  String get appSettings_notificationsDisabled => '알림이 비활성화되었습니다.';

  @override
  String get appSettings_messageNotifications => '메시지 알림';

  @override
  String get appSettings_messageNotificationsSubtitle => '새로운 메시지를 받을 때 알림 표시';

  @override
  String get appSettings_batteryOptimization => '백그라운드 작업';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      '배터리 설정에서 MeshCore Open을 \"최적화 안 함\"으로 지정하면 백그라운드에서도 메시지가 계속 수신됩니다';

  @override
  String get appSettings_channelMessageNotifications => '채널 메시지 알림';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      '채널 메시지를 수신할 때 알림 표시';

  @override
  String get appSettings_advertisementNotifications => '애드버트 알림';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      '새 노드가 발견되었을 때 알림 표시';

  @override
  String get appSettings_messaging => '메시징';

  @override
  String get appSettings_clearPathOnMaxRetry => '최대 재시도 시 경로 지우기';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      '전송 시도가 5번 실패하면 연락 경로를 재설정합니다.';

  @override
  String get appSettings_pathsWillBeCleared => '5번 실패하면 해당 경로를 지웁니다.';

  @override
  String get appSettings_pathsWillNotBeCleared => '경로를 자동으로 지우지 않습니다.';

  @override
  String get appSettings_autoRouteRotation => '자동 경로 순환';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      '최적 경로와 플러드 모드 사이를 전환합니다.';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled => '자동 경로 순환이 활성화되었습니다.';

  @override
  String get appSettings_autoRouteRotationDisabled => '자동 경로 순환이 비활성화되었습니다.';

  @override
  String get appSettings_maxRouteWeight => '최대 경로 가중치';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      '한 경로가 성공적인 전송을 통해 누적할 수 있는 최대 가중치';

  @override
  String get appSettings_initialRouteWeight => '초기 경로 가중치';

  @override
  String get appSettings_initialRouteWeightSubtitle => '새로 발견된 경로의 초기 가중치';

  @override
  String get appSettings_routeWeightSuccessIncrement => '성공 시 증가';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      '성공적으로 전송된 경로에 추가되는 가중치';

  @override
  String get appSettings_routeWeightFailureDecrement => '실패 시 감소';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      '전송 실패 후 경로에서 제거되는 가중치';

  @override
  String get appSettings_maxMessageRetries => '최대 메시지 재시도 횟수';

  @override
  String get appSettings_maxMessageRetriesSubtitle => '메시지를 실패로 처리하기 전 시도 횟수';

  @override
  String get appSettings_battery => '배터리';

  @override
  String get appSettings_batteryChemistry => '배터리 종류';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return '장치별 설정 ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      '배터리 종류를 선택하려면 먼저 장치를 연결하세요.';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => '리튬 폴리머 (3.0-4.2V)';

  @override
  String get appSettings_mapDisplay => '지도 표시';

  @override
  String get appSettings_showRepeaters => '리피터 표시';

  @override
  String get appSettings_showRepeatersSubtitle => '지도에 리피터 노드를 표시';

  @override
  String get appSettings_showChatNodes => '채팅 노드 표시';

  @override
  String get appSettings_showChatNodesSubtitle => '지도에 채팅 노드를 표시';

  @override
  String get appSettings_showOtherNodes => '다른 노드 표시';

  @override
  String get appSettings_showOtherNodesSubtitle => '지도에 다른 노드 유형을 표시';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => '시간 필터';

  @override
  String get appSettings_timeFilterShowAll => '모든 노드 표시';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return '최근 $hours시간 동안의 노드 표시';
  }

  @override
  String get appSettings_mapTimeFilter => '지도 시간 필터';

  @override
  String get appSettings_showNodesDiscoveredWithin => '다음 기간 내에 발견된 노드 표시:';

  @override
  String get appSettings_allTime => '전체 기간';

  @override
  String get appSettings_lastHour => '지난 1시간';

  @override
  String get appSettings_last6Hours => '지난 6시간';

  @override
  String get appSettings_last24Hours => '지난 24시간';

  @override
  String get appSettings_lastWeek => '지난 주';

  @override
  String get appSettings_rasterTileSource => '래스터 타일 소스';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia 엔드포인트';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API 키';

  @override
  String get appSettings_stadiaApiKeyRequired => 'Stadia Maps를 사용하려면 필요합니다';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return '설정됨: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Stadia Maps API 키를 입력하세요. 이 앱은 래스터 타일 요청에 이 키를 사용합니다.';

  @override
  String get appSettings_offlineMapCache => '오프라인 지도 캐시';

  @override
  String get appSettings_unitsTitle => '단위';

  @override
  String get appSettings_unitsMetric => '미터법 (m / km)';

  @override
  String get appSettings_unitsImperial => '영국식 (ft / mi)';

  @override
  String get appSettings_noAreaSelected => '선택된 영역 없음';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return '선택된 영역 (줌 레벨: $minZoom - $maxZoom)';
  }

  @override
  String get appSettings_debugCard => '디버그';

  @override
  String get appSettings_appDebugLogging => '앱 디버그 로깅';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      '문제 해결을 위한 앱 디버그 메시지를 기록합니다.';

  @override
  String get appSettings_appDebugLoggingEnabled => '앱 디버그 로깅이 활성화되었습니다.';

  @override
  String get appSettings_appDebugLoggingDisabled => '앱 디버그 로깅이 비활성화되었습니다.';

  @override
  String get contacts_title => '연락처';

  @override
  String get contacts_noContacts => '아직 연락처는 없습니다.';

  @override
  String get contacts_contactsWillAppear => '장치가 애드버트를 보내면 연락처가 표시됩니다.';

  @override
  String get contacts_unread => '읽지 않음';

  @override
  String get contacts_searchContactsNoNumber => '연락처 검색...';

  @override
  String contacts_searchContacts(int number, String str) {
    return '$number$str 연락처 검색...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return '$number$str 즐겨찾기 검색...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return '$number$str 사용자 검색...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return '$number$str 리피터 검색...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return '$number$str 방 서버 검색...';
  }

  @override
  String get contacts_noUnreadContacts => '읽지 않은 연락처가 없습니다.';

  @override
  String get contacts_noContactsFound => '연락처 또는 그룹이 검색되지 않았습니다.';

  @override
  String get contacts_storageFull =>
      '노드의 연락처 저장 공간이 가득 찼습니다. 연락처를 삭제하기 전까지 새 노드를 추가할 수 없습니다.';

  @override
  String get contacts_deleteContact => '연락처 삭제';

  @override
  String contacts_removeConfirm(String contactName) {
    return '$contactName를 연락처 목록에서 제거하시겠습니까?';
  }

  @override
  String get contacts_removeFromContacts => '연락처에서 제거';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName은(는) 발견된 연락처로 이동합니다. 채팅 기록은 삭제됩니다.';
  }

  @override
  String get contacts_keepChatHistory => '채팅 기록 유지';

  @override
  String get contacts_remove => '제거';

  @override
  String contacts_discoveredNearby(int count) {
    return '주변에서 발견됨($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      '이 라디오가 들리지만 아직 추가하지 않은 노드는 발견된 연락처에 표시됩니다';

  @override
  String get contacts_manageRepeater => '리피터 관리';

  @override
  String get contacts_requestRegions => '지역 요청';

  @override
  String get contacts_manageRoom => '방 서버 관리';

  @override
  String get contacts_roomLogin => '방 서버 로그인';

  @override
  String get contacts_openChat => '채팅 열기';

  @override
  String get contacts_editGroup => '그룹 편집';

  @override
  String get contacts_deleteGroup => '그룹 삭제';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return '$groupName 삭제?';
  }

  @override
  String get contacts_newGroup => '새로운 그룹';

  @override
  String get contacts_newGroupDescription => '채널/연락처를 폴더로 묶습니다';

  @override
  String get contacts_moreOptions => '더 많은 옵션';

  @override
  String get contacts_searchOpen => '연락처 검색';

  @override
  String get contacts_searchClose => '검색 닫기';

  @override
  String get contacts_groupName => '그룹 이름';

  @override
  String get contacts_groupNameRequired => '그룹 이름이 필요합니다';

  @override
  String get contacts_groupNameReserved => '이 그룹 이름은 예약되어 있어 사용할 수 없습니다.';

  @override
  String contacts_groupAlreadyExists(String name) {
    return '그룹 \"$name\"은 이미 존재합니다.';
  }

  @override
  String get contacts_filterContacts => '연락처 필터링...';

  @override
  String get contacts_noContactsMatchFilter => '입력하신 검색 조건과 일치하는 연락처가 없습니다.';

  @override
  String get contacts_noMembers => '회원 없음';

  @override
  String get contacts_lastSeenNow => '최근';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes분';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1시간';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours시간';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1일';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days일';
  }

  @override
  String get contact_info => '연락처 정보';

  @override
  String get contact_settings => '연락처 설정';

  @override
  String get contact_telemetry => '텔레메트리';

  @override
  String get contact_lastSeen => '마지막 확인';

  @override
  String get contact_clearChat => '채팅 지우기';

  @override
  String get contact_clearChatConfirm => '채팅에서 메시지를 삭제할까요?';

  @override
  String get contact_teleBase => '기본 텔레메트리';

  @override
  String get contact_teleBaseSubtitle => '배터리 잔량 및 기본 텔레메트리 공유 허용';

  @override
  String get contact_teleLoc => '텔레메트리 위치';

  @override
  String get contact_teleLocSubtitle => '위치 정보 공유 허용';

  @override
  String get contact_teleEnv => '텔레메트리 환경';

  @override
  String get contact_teleEnvSubtitle => '환경 센서 데이터를 공유하도록 허용';

  @override
  String get channels_title => '채널';

  @override
  String get channels_noChannelsConfigured => '구성된 채널이 없습니다.';

  @override
  String get channels_addPublicChannel => '공개 채널 추가';

  @override
  String get channels_searchChannels => '채널 검색...';

  @override
  String get channels_noChannelsFound => '채널을 찾을 수 없습니다.';

  @override
  String channels_channelIndex(int index) {
    return '채널 $index';
  }

  @override
  String get channels_public => '공개';

  @override
  String channels_via(String path) {
    return '$path 경유';
  }

  @override
  String get channels_private => '비공개';

  @override
  String get channels_hashtag => '해시태그';

  @override
  String get channels_addSectionJoin => '기존 채널 참여';

  @override
  String get channels_addSectionCreate => '새로 만들기';

  @override
  String get channels_dragToReorder => '끌어서 순서 변경';

  @override
  String get channels_editChannel => '채널 편집';

  @override
  String get channels_muteChannel => '멘션을 제외하고 음소거';

  @override
  String get channels_unmuteChannel => '채널 음소거 해제';

  @override
  String get channels_deleteChannel => '채널 삭제';

  @override
  String channels_deleteChannelConfirm(String name) {
    return '$name 삭제하시겠습니까? 이 작업은 취소할 수 없습니다.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return '채널 \"$name\" 삭제에 실패했습니다.';
  }

  @override
  String channels_channelDeleted(String name) {
    return '채널 \"$name\"이(가) 삭제되었습니다.';
  }

  @override
  String get channels_addChannel => '채널 추가';

  @override
  String get channels_channelIndexLabel => '채널 인덱스';

  @override
  String get channels_channelName => '채널 이름';

  @override
  String get channels_usePublicChannel => '공개 채널 사용';

  @override
  String get channels_standardPublicPsk => '표준 공개 PSK';

  @override
  String get channels_pskHex => 'PSK (헥스)';

  @override
  String get channels_generateRandomPsk => '임의의 PSK 생성';

  @override
  String get channels_enterChannelName => '채널 이름을 입력해 주세요.';

  @override
  String get channels_pskMustBe32Hex => 'PSK는 32자리 16진수 문자여야 합니다.';

  @override
  String channels_channelAdded(String name) {
    return '채널 \"$name\"이(가) 추가되었습니다.';
  }

  @override
  String channels_editChannelTitle(int index) {
    return '채널 $index 편집';
  }

  @override
  String get channels_smazCompression => 'SMAZ 압축';

  @override
  String get channels_cyr2latCompression => 'Cyr2Lat 압축';

  @override
  String get channels_cyr2latCompressionDscr => '보낼 때 일부 키릴 문자를 라틴 문자로 바꿉니다.';

  @override
  String get channels_mcotxtCompression => 'MCOtxt 압축';

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat 설정';

  @override
  String get channels_cyr2latSettingsSubheading => '변환 목록';

  @override
  String get channels_cyr2latSettingsDscr => '문자 변환 JSON 구성 편집';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON 변환 맵';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return '잘못된 JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return '채널 \"$name\"이 업데이트되었습니다.';
  }

  @override
  String get channels_changeWidgetColor => '위젯 색상';

  @override
  String get channels_changeWidgetTextColor => '위젯 텍스트 색상';

  @override
  String get channels_changeGroupEmpty => '아직 여기는 비어 있습니다';

  @override
  String get channels_allowOrderingInGroup => '그룹 내 채널 정렬 허용';

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat 프로필 추가';

  @override
  String get settings_cyr2latProfileName => '프로필 이름';

  @override
  String get settings_cyr2latProfileNameEmpty => '프로필 이름은 비워둘 수 없습니다';

  @override
  String get settings_cyr2latProfileAdded => '프로필이 성공적으로 추가되었습니다';

  @override
  String get settings_cyr2latProfileUpdated => '프로필이 성공적으로 업데이트되었습니다';

  @override
  String get settings_cyr2latProfileEdit => 'Cyr2Lat 프로필 편집';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat 프로필 삭제';

  @override
  String get settings_cyr2latProfileDeleted => '프로필이 성공적으로 삭제되었습니다';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return '\"$name\" 프로필을 삭제하시겠습니까?';
  }

  @override
  String get settings_mcmpTextLimit => 'MCMP 텍스트 붙여넣기 제한';

  @override
  String get settings_sendingDelayForCancellation => '취소를 위한 전송 지연';

  @override
  String get settings_useSendingDelay => '전송 지연 사용';

  @override
  String get chat_cancelSend => '전송 취소';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      '이 채널의 메시지를 확실히 전달된 것으로 간주';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      '지정한 채널로 보내는 메시지는 노드의 확인을 기다리지 않고 재전송도 하지 않습니다.';

  @override
  String get channels_publicChannelAdded => '공개 채널이 추가되었습니다.';

  @override
  String get channels_sortBy => '정렬 기준 선택';

  @override
  String get channels_sortManual => '수동';

  @override
  String get channels_sortAZ => 'A부터 Z까지';

  @override
  String get channels_sortLatestMessages => '최신 메시지';

  @override
  String get channels_sortUnread => '읽지 않음';

  @override
  String get channels_createPrivateChannel => '개인 채널 만들기';

  @override
  String get channels_createPrivateChannelDesc => '비밀 키로 암호화되어 있습니다.';

  @override
  String get channels_joinPrivateChannel => '개인 채널에 참여하기';

  @override
  String get channels_joinPrivateChannelDesc => '비밀 키를 수동으로 입력합니다.';

  @override
  String get channels_joinPublicChannel => '공개 채널에 참여하세요';

  @override
  String get channels_joinPublicChannelDesc => '누구나 이 채널에 참여할 수 있습니다.';

  @override
  String get channels_joinHashtagChannel => '해시태그 채널에 참여하세요';

  @override
  String get channels_joinHashtagChannelDesc => '누구나 해시태그 채널에 참여할 수 있습니다.';

  @override
  String get channels_scanQrCode => 'QR 코드를 스캔';

  @override
  String get channels_scanQrCodeComingSoon => '곧 출시';

  @override
  String get channels_enterHashtag => '해시태그 입력';

  @override
  String get channels_hashtagHint => '예: #팀';

  @override
  String get channels_hashtagMcoaHint => '대문자와 “_”는 MCOa에서만 지원됩니다';

  @override
  String channels_regionSetTo(String region) {
    return '리전: $region';
  }

  @override
  String get channels_regionNotSet => '리전: 없음';

  @override
  String get channels_regionSelect_Title => '리전 지정';

  @override
  String get channels_clearRegion => '리전 지우기';

  @override
  String get channels_regionDefaultSuffix => '(기본값)';

  @override
  String get channels_regionRadioDefaultSuffix => '(무전기 기본값)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return '이 무전기는 지역 없는 플러딩을 기본 지역으로 보냅니다: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      '이 채널의 플러딩 메시지는 선택한 지역 안의 리피터만 전달합니다.';

  @override
  String get channels_regionEmpty => '아직 지역이 없습니다.';

  @override
  String get channels_manageRegions => '지역 관리';

  @override
  String get chat_noMessages => '아직 메시지가 없습니다.';

  @override
  String get chat_sendMessage => '메시지를 보내기';

  @override
  String chat_sendMessageTo(String contactName) {
    return '$contactName에게 메시지 보내기';
  }

  @override
  String get chat_sendMessageToStart => '시작하려면 메시지를 보내세요.';

  @override
  String get chat_originalMessageNotFound => '원래 메시지를 찾을 수 없음';

  @override
  String chat_replyingTo(String name) {
    return '$name에게 답변';
  }

  @override
  String chat_replyTo(String name) {
    return '$name님께 회신';
  }

  @override
  String get chat_location => '위치';

  @override
  String get chat_typeMessage => '메시지를 입력하세요...';

  @override
  String get chat_futureTimestampWarning =>
      '이 메시지의 시간이 미래입니다. 보낸 사람의 시계가 잘못되었을 수 있습니다. 도착한 순서대로 표시됩니다.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return '메시지가 너무 깁니다 (최대 $maxBytes 바이트).';
  }

  @override
  String get chat_messageCopied => '메시지가 복사되었습니다';

  @override
  String get chat_messageDeleted => '메시지가 삭제되었습니다.';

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
  String get chat_retryingMessage => '메시지 재시도 중';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return '다시 보내기 전에 $seconds초 기다리세요';
  }

  @override
  String chat_retryCount(int current, int max) {
    return '$current/$max 시도';
  }

  @override
  String get chat_sendGif => 'GIF 보내기';

  @override
  String get chat_shareMyLocation => '내 위치 공유';

  @override
  String get chat_noRadioLocation => '무전기에 위치가 설정되어 있지 않습니다';

  @override
  String get chat_removeGif => 'GIF 제거';

  @override
  String get chat_cancelReply => '답장 취소';

  @override
  String get chat_receivedGif => 'GIF를 받았습니다';

  @override
  String get chat_reply => '답변';

  @override
  String get chat_addReaction => '반응 추가';

  @override
  String get chat_me => '나';

  @override
  String get emojiCategorySmileys => '이모티콘';

  @override
  String get emojiCategoryGestures => '제스처';

  @override
  String get emojiCategoryHearts => '하트';

  @override
  String get emojiCategoryObjects => '사물';

  @override
  String get gifPicker_title => 'GIF 선택';

  @override
  String get gifPicker_searchHint => 'GIF 검색...';

  @override
  String get gifPicker_poweredBy => 'GIPHY에서 제공';

  @override
  String get gifPicker_noGifsFound => 'GIF 파일이 없습니다.';

  @override
  String get gifPicker_failedLoad => 'GIF 파일 로딩 실패';

  @override
  String get gifPicker_failedSearch => 'GIF 검색에 실패했습니다.';

  @override
  String get gifPicker_noInternet => '인터넷 연결 없음';

  @override
  String get debugLog_appTitle => '앱 디버깅 로그';

  @override
  String get debugLog_bleTitle => 'BLE 디버그 로그';

  @override
  String get debugLog_copyLog => '로그 복사';

  @override
  String get debugLog_clearLog => '로그 지우기';

  @override
  String get debugLog_copied => '디버그 로그가 복사되었습니다.';

  @override
  String get debugLog_bleCopied => 'BLE 로그가 복사되었습니다.';

  @override
  String get debugLog_noEntries => '현재 디버깅 로그는 생성되지 않았습니다.';

  @override
  String get debugLog_enableInSettings => '설정에서 앱 디버그 로깅을 활성화하세요.';

  @override
  String get debugLog_frames => '프레임';

  @override
  String get debugLog_rawLogRx => '원시 로그-RX';

  @override
  String get debugLog_noBleActivity => '현재 BLE 관련 활동은 없습니다.';

  @override
  String debugFrame_length(int count) {
    return '프레임 길이: $count 바이트';
  }

  @override
  String debugFrame_command(String value) {
    return '명령: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => '텍스트 메시지 프레임:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- 목적지 공개 키: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- 시간: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- 플래그: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- 텍스트 유형: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => '명령줄 인터페이스 (CLI)';

  @override
  String get debugFrame_textTypePlain => '일반 텍스트';

  @override
  String debugFrame_text(String text) {
    return '- 텍스트: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => '헥스 덤프:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '홉',
      one: '홉',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => '경로 제거';

  @override
  String get chat_noPathHistoryYet => '아직 경로 기록이 없습니다.\n경로를 찾기 위해 메시지를 보내세요.';

  @override
  String get chat_pathCleared => '경로가 초기화되었습니다. 다음 메시지는 경로를 다시 찾을 것입니다.';

  @override
  String get chat_fullPath => '전체 경로';

  @override
  String get routing_title => '라우팅';

  @override
  String get routing_modeAuto => '자동';

  @override
  String get routing_modeFlood => '플러드';

  @override
  String get routing_modeDirect => 'Direct';

  @override
  String get routing_modeManual => '수동';

  @override
  String get routing_modeAutoHint =>
      '알려진 경로 중 최적의 경로를 자동으로 선택하고, 알려진 경로가 없으면 플러드로 전환합니다.';

  @override
  String get routing_modeFloodHint =>
      '모든 중계기를 통해 방송합니다. 가장 안정적이지만 송신 시간을 더 많이 사용합니다.';

  @override
  String get routing_modeManualHint => '항상 지정한 정확한 경로를 따릅니다.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => '현재 경로';

  @override
  String get routing_directNoHops => '직접 연결 - 중계 없음';

  @override
  String get routing_noPathYet =>
      '아직 경로가 없습니다. 경로가 발견될 때까지 다음 메시지는 플러드로 전송됩니다.';

  @override
  String get routing_floodBroadcast => '모든 중계기를 통해 방송';

  @override
  String get routing_editPath => '경로 편집';

  @override
  String get routing_forgetPath => '경로 지우기';

  @override
  String get routing_knownPaths => '알려진 경로';

  @override
  String get routing_knownPathsHint => '전환할 경로를 선택하세요.';

  @override
  String get routing_inUse => '사용 중';

  @override
  String get routing_qualityStrong => '강한 첫 홉';

  @override
  String get routing_qualityGood => '좋은 첫 홉';

  @override
  String get routing_qualityFair => '보통 수준의 첫 홉';

  @override
  String get routing_qualityWorked => '작동함';

  @override
  String get routing_qualityFlood => '플러드로 수신됨';

  @override
  String get routing_qualityUntested => '미검증';

  @override
  String routing_lastWorked(String when) {
    return '$when에 작동';
  }

  @override
  String get routing_neverWorked => '아직 작동한 적 없음';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes건 성공, $failures건 실패';
  }

  @override
  String get routing_floodDelivery => '플러드 전송';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => '경로 만들기';

  @override
  String pathEditor_hopCounter(int count) {
    return '64개 중 $count 홉';
  }

  @override
  String get pathEditor_noHops =>
      '아직 홉이 없습니다. 아래 리피터를 탭하여 순서대로 추가하거나, 직접 보내려면 홉 없이 저장하세요.';

  @override
  String get pathEditor_addHops => '홉을 순서대로 추가하세요.';

  @override
  String get pathEditor_searchRepeaters => '리피터 검색';

  @override
  String get pathEditor_advancedHex => '고급: 원시 HEX 경로';

  @override
  String get pathEditor_hexLabel => 'HEX 접두사';

  @override
  String get pathEditor_hexHelper => '홉마다 16진수 문자 2개, 쉼표로 구분';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return '유효하지 않음: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => '최대 64개의 홉';

  @override
  String get pathEditor_usePath => '이 경로 사용';

  @override
  String get pathEditor_removeHop => '홉 제거';

  @override
  String get pathEditor_unknownHop => '알 수 없는 중계기';

  @override
  String get chat_pathSavedLocally => '로컬에 저장되었습니다. 동기화할 장치에 연결하세요.';

  @override
  String get chat_pathDeviceConfirmed => '장치가 확인되었습니다.';

  @override
  String get chat_pathDeviceNotConfirmed => '기기가 아직 확인되지 않았습니다.';

  @override
  String get chat_type => '유형';

  @override
  String get chat_path => '경로';

  @override
  String get chat_viewPathOnMap => '지도에서 경로 보기';

  @override
  String get chat_publicKey => '공개 키';

  @override
  String get chat_compressOutgoingMessages => '전송되는 메시지 압축';

  @override
  String get chat_floodForced => '플러드 (강제)';

  @override
  String get chat_directForced => '직접 (강제)';

  @override
  String chat_hopsForced(int count) {
    return '$count홉 (강제)';
  }

  @override
  String get chat_floodAuto => '플러드 (자동)';

  @override
  String get chat_direct => '직접';

  @override
  String get chat_poiShared => '공유된 POI';

  @override
  String chat_unread(int count) {
    return '읽지 않음: $count';
  }

  @override
  String get chat_markAsUnread => '읽지 않음으로 표시';

  @override
  String get chat_newMessages => '새로운 메시지';

  @override
  String get chat_today => '오늘';

  @override
  String get chat_yesterday => '어제';

  @override
  String get chat_openLink => '링크를 여시겠습니까?';

  @override
  String get chat_openLinkConfirmation => '이 링크를 브라우저에서 열고 싶으신가요?';

  @override
  String get chat_open => '열기';

  @override
  String chat_couldNotOpenLink(String url) {
    return '링크를 열 수 없습니다: $url';
  }

  @override
  String get chat_invalidLink => '유효하지 않은 링크 형식';

  @override
  String get map_title => '노드 지도';

  @override
  String get map_searchHint => '노드 이름 또는 ID 검색';

  @override
  String get map_activity => '활동';

  @override
  String get map_online => '온라인';

  @override
  String get map_recent => '최근';

  @override
  String get map_stale => '오래됨';

  @override
  String get map_visible => '보임';

  @override
  String get map_hidden => '숨김';

  @override
  String get map_centerOnNode => '노드 중심으로 보기';

  @override
  String get map_centerOnMe => '내 위치 중심으로 보기';

  @override
  String get map_details => '세부 정보';

  @override
  String get map_noGps => 'GPS 없음';

  @override
  String get map_noResults => '일치하는 노드가 없습니다.';

  @override
  String get map_lineOfSight => '가시선';

  @override
  String get map_losScreenTitle => '가시선';

  @override
  String get map_noNodesWithLocation => '위치 정보가 있는 노드가 없습니다.';

  @override
  String get map_noNodesLocationHint =>
      '최근 위치 정보가 있는 노드가 없습니다. 시간 필터를 넓히거나 설정에서 내 위치를 설정하세요.';

  @override
  String get map_nodesNeedGps => '노드는 지도에 표시되려면 GPS 좌표를 공유해야 합니다.';

  @override
  String map_nodesCount(int count) {
    return '노드: $count';
  }

  @override
  String map_pinsCount(int count) {
    return '핀: $count';
  }

  @override
  String get map_chat => '채팅';

  @override
  String get map_repeater => '리피터';

  @override
  String get map_room => '방';

  @override
  String get map_sensor => '센서';

  @override
  String get map_pinDm => '핀 (DM)';

  @override
  String get map_pinPrivate => '핀 (비공개)';

  @override
  String get map_pinPublic => '핀 (공개)';

  @override
  String get map_lastSeen => '마지막 확인';

  @override
  String get map_disconnectConfirm => '이 장치와의 연결을 해제하시겠습니까?';

  @override
  String get map_from => '보낸 사람';

  @override
  String get map_source => '출처';

  @override
  String get map_flags => '플래그';

  @override
  String get map_type => '유형';

  @override
  String get map_path => '경로';

  @override
  String get map_location => '위치';

  @override
  String get map_estLocation => '추정 위치';

  @override
  String get map_publicKey => '공개 키';

  @override
  String get map_publicKeyPrefixHint => '예: ab12';

  @override
  String get map_shareMarkerHere => '여기에서 마커 공유';

  @override
  String get map_setAsMyLocation => '내 위치로 설정';

  @override
  String get map_pinLabel => '핀 라벨';

  @override
  String get map_label => '레이블';

  @override
  String get map_labelUpdateHint =>
      '이전과 같은 레이블을 사용하면 MeshCore Open 수신자에게 표시된 마커가 업데이트됩니다.';

  @override
  String get map_pointOfInterest => '관심 지점';

  @override
  String get map_sendToContact => '연락처로 보내기';

  @override
  String get map_sendToChannel => '채널로 전송';

  @override
  String get map_noChannelsAvailable => '사용 가능한 채널이 없습니다.';

  @override
  String get map_publicLocationShare => '공개 장소 공유';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return '현재 $channelLabel 채널에서 위치 정보를 공유하려고 합니다. 이 채널은 공개되어 있으며, PSK를 가진 모든 사용자가 이 위치 정보를 볼 수 있습니다.';
  }

  @override
  String get map_connectToShareMarkers => '장치를 연결하여 마커를 공유';

  @override
  String get map_filterNodes => '노드 필터';

  @override
  String get map_nodeTypes => '노드 유형';

  @override
  String get map_chatNodes => '채팅 노드';

  @override
  String get map_repeaters => '리피터';

  @override
  String get map_otherNodes => '다른 노드';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => '리피터 키 중복';

  @override
  String get map_keyPrefix => '키 접두사';

  @override
  String get map_filterByKeyPrefix => '키 접두사로 필터링';

  @override
  String get map_publicKeyPrefix => '공개 키 접두사';

  @override
  String get map_markers => '마커';

  @override
  String get map_showSharedMarkers => '공유된 마커 표시';

  @override
  String get map_showGuessedLocations => '추정된 노드 위치 표시';

  @override
  String get map_clusterNodes => '주변 노드 묶기';

  @override
  String get map_groupChip => '그룹';

  @override
  String get map_clusterNodesSubtitle => '축소할 때 주변 노드를 번호가 있는 하나의 원으로 표시합니다';

  @override
  String get map_showDiscoveryContacts => '발견된 연락처 표시';

  @override
  String get map_guessedLocation => '추측된 위치';

  @override
  String get map_lastSeenTime => '마지막으로 확인된 시간';

  @override
  String get map_sharedPin => '공유된 핀';

  @override
  String get map_sharedAt => '공유됨';

  @override
  String get map_joinRoom => '방에 참여';

  @override
  String get map_manageRepeater => '리피터 관리';

  @override
  String get map_manageServer => '서버 관리';

  @override
  String get map_tapToAdd => '노드를 탭하거나 여기에 해시를 입력해 경로에 추가하세요.';

  @override
  String get map_runTrace => '경로 추적';

  @override
  String get map_runTraceWithReturnPath => '같은 경로로 되돌아옵니다.';

  @override
  String get map_removeLast => '마지막 항목 삭제';

  @override
  String get map_pathTraceCancelled => '경로 추적 기능이 취소되었습니다.';

  @override
  String get map_regionRequestPathMustEndWithTarget => '경로는 대상 중계기로 끝나야 합니다.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => '시작';

  @override
  String get map_wardriveStop => '중지';

  @override
  String get map_wardriveZeroHopDiscovery => '제로 홉 탐색';

  @override
  String get map_wardriveDiscoverySent => 'Wardrive 탐색 요청을 보냈습니다.';

  @override
  String get map_wardriveUploadCancelled => 'Wardrive 업로드가 취소되었습니다.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive 탐색 실패: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return '요청: $requests  응답: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return '마지막 요청: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated => '휴대폰 GPS: 아직 업데이트되지 않음';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return '휴대폰 GPS: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return '휴대폰 GPS: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => '아직 탐색 응답이 없습니다.';

  @override
  String get map_wardriveDataTooltip => 'Wardrive 데이터';

  @override
  String get map_wardriveUploadData => '데이터 업로드';

  @override
  String get map_wardriveManageUploadSites => '업로드 사이트 관리';

  @override
  String get map_wardriveAutoUpload => '자동 업로드';

  @override
  String get map_wardriveReUpload => '다시 업로드';

  @override
  String get map_wardriveScreenWakelock => '화면 꺼짐 방지';

  @override
  String get map_wardriveExport => '내보내기';

  @override
  String get map_wardriveImport => '가져오기';

  @override
  String get map_wardriveAutoDiscovery => '자동 탐색';

  @override
  String get map_wardriveSecondsSuffix => '초';

  @override
  String get map_wardriveSamplesNoNew => '업로드할 새 샘플이 없습니다';

  @override
  String map_wardriveSamplesSaved(int count) {
    return '저장된 샘플: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return '자동 탐색: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return '샘플 저장: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return '커버리지 셀: $count';
  }

  @override
  String get map_wardriveCoverageResolution => '커버리지 상세도';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      '커버리지 블록 크기를 선택하세요(크기 = 블록 한 변):';

  @override
  String get map_wardriveCoverageRegional => '광역';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '약 20 km (정밀도 4)';

  @override
  String get map_wardriveCoverageCity => '도시 수준';

  @override
  String get map_wardriveCoverageCitySubtitle => '약 5 km (정밀도 5)';

  @override
  String get map_wardriveCoverageNeighborhood => '동네';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle => '약 1.2 km (정밀도 6)';

  @override
  String get map_wardriveCoverageStreet => '거리 수준';

  @override
  String get map_wardriveCoverageStreetSubtitle => '약 153 m (정밀도 7)';

  @override
  String get map_wardriveCoverageBuilding => '건물 수준';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '약 38 m (정밀도 8)';

  @override
  String get map_wardriveAutoUploadEnabled => '자동 업로드가 활성화되었습니다.';

  @override
  String get map_wardriveAutoUploadDisabled => '자동 업로드가 비활성화되었습니다.';

  @override
  String get map_wardriveNoSamplesToUpload => '업로드할 wardrive 샘플이 없습니다.';

  @override
  String get map_wardriveUploadingSamples => '샘플 업로드 중...';

  @override
  String map_wardriveUploadingTo(String site) {
    return '$site에 업로드 중...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return '배치 $current/$total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return '$sent/$total 전송 중';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return '대상: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => '연결 대기 중';

  @override
  String get map_wardriveUploadConnectionEstablished => '연결됨, 업로드 중';

  @override
  String get map_wardriveUploadProcessingServer => '데이터 업로드 완료, 서버 처리 중';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return '서버 처리 완료, 응답 $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      '업로드 시간이 초과되었습니다. 이 사이트에서는 전송됨으로 표시합니다';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return '서버 오류 $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return '업로드 오류: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Wardrive 업로드 실패: $error';
  }

  @override
  String get map_wardriveUploadComplete => '업로드 완료';

  @override
  String get map_wardriveUploadResults => '업로드 결과';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return '$count개 샘플 업로드됨';
  }

  @override
  String get map_wardriveSelectUploadSites => '업로드할 사이트 선택:';

  @override
  String get map_wardriveNoUploadSitesConfigured => '설정된 업로드 사이트가 없습니다';

  @override
  String get map_wardriveAddSite => '사이트 추가';

  @override
  String get map_wardriveUploadSitesUpdated => '업로드 사이트가 업데이트되었습니다.';

  @override
  String get map_wardriveAddUploadSite => '업로드 사이트 추가';

  @override
  String get map_wardriveEditUploadSite => '업로드 사이트 편집';

  @override
  String get map_wardriveNameLabel => '이름';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => '업로드 배치 크기';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return '$min부터 $max까지의 값을 사용하세요';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess => '시간 초과를 성공으로 처리';

  @override
  String get map_wardriveNameRequired => '이름은 필수입니다';

  @override
  String get map_wardriveNameExists => '이름이 이미 있습니다';

  @override
  String get map_wardriveValidUrlRequired => '유효한 URL이 필요합니다';

  @override
  String get map_wardriveDeleteSite => '사이트 삭제';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return '「$name」을 삭제할까요?';
  }

  @override
  String get map_wardriveNoSamplesToExport => '내보낼 wardrive 샘플이 없습니다.';

  @override
  String get map_wardriveExportShareText => 'meshcore-open wardrive 샘플';

  @override
  String get map_wardriveSamplesExported => 'Wardrive 샘플을 JSON 파일로 내보냈습니다.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Wardrive 내보내기 실패: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Wardrive 샘플 가져오기';

  @override
  String get map_wardriveImportHint => '내보낸 wardrive JSON을 여기에 붙여넣으세요';

  @override
  String get map_wardriveNoNewSamplesImported => '새 wardrive 샘플을 가져오지 않았습니다.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Wardrive 샘플 $count개를 가져왔습니다.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Wardrive 가져오기 실패: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear => '지울 wardrive 샘플이 없습니다.';

  @override
  String get map_wardriveClearSamplesTitle => 'Wardrive 샘플을 지울까요?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return '이 기기에서 저장된 샘플 $count개가 삭제됩니다.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive 샘플이 지워졌습니다.';

  @override
  String get map_wardriveRepNoLocation => '리피터의 위치가 제공되지 않았습니다';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return '다시 시도하기 전에 $seconds초 기다리세요';
  }

  @override
  String get map_wardriveFollowMe => '내 위치 따라가기';

  @override
  String get map_wardriveDeleteBlock => '블록 삭제';

  @override
  String get map_wardriveInBackground => '백그라운드에서 실행';

  @override
  String get map_wardriveContinuousGPS => 'GPS 위치 연속 수신';

  @override
  String get map_wardriveShowRepeaterCoverage => '커버리지 블록 표시';

  @override
  String get map_wardriveHideRepeaterCoverage => '커버리지 블록 숨기기';

  @override
  String get mapCache_title => '오프라인 지도 캐시';

  @override
  String get mapCache_selectAreaFirst => '캐시할 영역을 먼저 선택하세요';

  @override
  String get mapCache_noTilesToDownload => '이 지역에 다운로드할 타일이 없습니다.';

  @override
  String get mapCache_downloadTilesTitle => '타일 다운로드';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return '$count개의 타일을 오프라인 사용을 위해 다운로드하시겠습니까?';
  }

  @override
  String get mapCache_downloadAction => '다운로드';

  @override
  String mapCache_cachedTiles(int count) {
    return '타일 $count개를 캐시했습니다.';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return '캐시된 타일 $downloaded개 ($failed개 실패)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => '오프라인 캐시 삭제';

  @override
  String get mapCache_clearOfflineCachePrompt => '모든 캐시된 지도 타일을 삭제하시겠습니까?';

  @override
  String get mapCache_offlineCacheCleared => '오프라인 캐시가 삭제되었습니다.';

  @override
  String get mapCache_noAreaSelected => '선택된 영역 없음';

  @override
  String get mapCache_cacheArea => '캐시 영역';

  @override
  String get mapCache_useCurrentView => '현재 화면 사용';

  @override
  String get mapCache_zoomRange => '줌 기능 범위';

  @override
  String mapCache_estimatedTiles(int count) {
    return '예상되는 타일 개수: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return '다운로드됨 $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => '타일 다운로드';

  @override
  String get mapCache_clearCacheButton => '캐시 삭제';

  @override
  String mapCache_failedDownloads(int count) {
    return '실패한 다운로드: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => '캐시된 타일';

  @override
  String get mapCache_cachedTileSummaryLabel => '캐시된 타일 요약';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return '$source에서는 오프라인 일괄 다운로드가 비활성화되어 있습니다.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return '이 앱 구성에서는 $source의 오프라인 일괄 다운로드가 비활성화되어 있습니다.';
  }

  @override
  String mapCache_summarySource(String source) {
    return '출처: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return '이 출처의 캐시된 타일: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return '선택한 영역/확대 수준에 캐시됨: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return '대략적인 캐시 크기: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return '북 $north, 남 $south, 동 $east, 서 $west';
  }

  @override
  String get time_justNow => '방금';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes분 전';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours시간 전';
  }

  @override
  String time_daysAgo(int days) {
    return '$days일 전';
  }

  @override
  String get time_hour => '시간';

  @override
  String get time_hours => '시간';

  @override
  String get time_day => '일';

  @override
  String get time_days => '일';

  @override
  String get time_week => '주';

  @override
  String get time_weeks => '주';

  @override
  String get time_month => '달';

  @override
  String get time_months => '개월';

  @override
  String get time_minutes => '분';

  @override
  String get time_allTime => '전체 기간';

  @override
  String get dialog_disconnect => '연결 해제';

  @override
  String get dialog_disconnectConfirm => '이 장치와의 연결을 해제하시겠습니까?';

  @override
  String get login_repeaterLogin => '리피터 로그인';

  @override
  String get login_roomLogin => '방 서버 로그인';

  @override
  String get login_password => '비밀번호';

  @override
  String get login_enterPassword => '비밀번호를 입력하세요';

  @override
  String get login_showPassword => '비밀번호 표시';

  @override
  String get login_hidePassword => '비밀번호 숨기기';

  @override
  String get login_savePassword => '비밀번호 저장';

  @override
  String get login_savePasswordSubtitle => '비밀번호는 이 장치에 안전하게 저장됩니다.';

  @override
  String get login_repeaterDescription =>
      '관리자 비밀번호로 설정과 CLI에 접근할 수 있습니다. 게스트 비밀번호를 입력하거나 비워 두면 상태만 볼 수 있습니다.';

  @override
  String get login_roomDescription => '게스트 또는 관리자 권한으로 접속하려면 방 비밀번호를 입력하세요.';

  @override
  String get login_advanced => '고급';

  @override
  String get login_routing => '라우팅';

  @override
  String get login_routingMode => '라우팅 모드';

  @override
  String get login_autoUseSavedPath => '자동 (저장된 경로 사용)';

  @override
  String get login_forceFloodMode => '플러드 모드 강제 사용';

  @override
  String get login_managePaths => '경로 관리';

  @override
  String get login_login => '로그인';

  @override
  String login_attempt(int current, int max) {
    return '시도 $current/$max';
  }

  @override
  String login_failed(String error) {
    return '로그인 실패: $error';
  }

  @override
  String get login_failedMessage =>
      '로그인에 실패했습니다. 비밀번호가 잘못되었거나, 연결이 되지 않는 것 같습니다.';

  @override
  String get common_reload => '다시 불러오기';

  @override
  String get common_clearSearch => '검색어 지우기';

  @override
  String get path_currentPathLabel => '현재 경로';

  @override
  String get path_noRepeatersFound => '리피터 또는 방 서버를 찾을 수 없습니다.';

  @override
  String get repeater_management => '리피터 관리';

  @override
  String get room_management => '방 서버 관리';

  @override
  String get repeater_guest => '리피터 정보';

  @override
  String get room_guest => '서버 정보';

  @override
  String get repeater_managementTools => '관리 도구';

  @override
  String get repeater_guestTools => '손님용 도구';

  @override
  String get repeater_roleAdmin => '관리자';

  @override
  String get repeater_roleGuest => '게스트';

  @override
  String get repeater_status => '상태';

  @override
  String get repeater_statusSubtitle => '리피터의 상태, 통계 및 이웃 목록 보기';

  @override
  String get repeater_telemetry => '텔레메트리';

  @override
  String get repeater_telemetrySubtitle => '센서 텔레메트리와 시스템 통계를 확인';

  @override
  String get repeater_cli => '명령줄 인터페이스 (CLI)';

  @override
  String get repeater_cliSubtitle => '리피터에 명령을 전송';

  @override
  String get repeater_neighbors => '이웃';

  @override
  String get repeater_neighborsSubtitle => '0홉 이웃 노드를 확인합니다.';

  @override
  String get repeater_settings => '설정';

  @override
  String get repeater_settingsSubtitle => '리피터 파라미터 설정';

  @override
  String get repeater_clockSyncAfterLogin => '로그인 후 시계 동기화';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      '로그인에 성공하면 자동으로 \"clock sync\"를 전송합니다.';

  @override
  String get repeater_statusTitle => '리피터 상태';

  @override
  String get repeater_routingMode => '라우팅 방식';

  @override
  String get repeater_refresh => '새로고침';

  @override
  String get repeater_statusRequestTimeout => '상태 확인 요청이 시간 초과되었습니다.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return '상태 로딩 오류: $error';
  }

  @override
  String get repeater_systemInformation => '시스템 정보';

  @override
  String get repeater_battery => '배터리';

  @override
  String get repeater_clockAtLogin => '시계 (로그인 시)';

  @override
  String get repeater_uptime => '가동 시간';

  @override
  String get repeater_queueLength => '대기열 길이';

  @override
  String get repeater_debugFlags => '디버깅 플래그';

  @override
  String get repeater_radioStatistics => '라디오 통계';

  @override
  String get repeater_lastRssi => '마지막 RSSI 값';

  @override
  String get repeater_lastSnr => '마지막 SNR';

  @override
  String get repeater_noiseFloor => '잡음 수준';

  @override
  String get repeater_txAirtime => 'TX 에어타임';

  @override
  String get repeater_rxAirtime => 'RX 에어타임';

  @override
  String get repeater_chanUtil => '채널 활용도';

  @override
  String get repeater_packetStatistics => '패킷 통계';

  @override
  String get repeater_sent => '발송';

  @override
  String get repeater_received => '수신';

  @override
  String get repeater_duplicates => '중복';

  @override
  String get repeater_packetErrors => '패킷 오류';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days일 $hours시간 $minutes분 $seconds초';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return '총: $total, 플러드: $flood, 직접: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return '총: $total, 플러드: $flood, 직접: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return '플러드: $flood, 직접: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return '총: $total';
  }

  @override
  String get repeater_settingsTitle => '리피터 설정';

  @override
  String get repeater_basicSettings => '기본 설정';

  @override
  String get repeater_repeaterName => '리피터 이름';

  @override
  String get repeater_repeaterNameHelper => '이 리피터의 표시 이름';

  @override
  String get repeater_adminPassword => '관리자 비밀번호';

  @override
  String get repeater_adminPasswordHelper => '전체 접근 권한 비밀번호';

  @override
  String get repeater_guestPassword => '게스트 비밀번호';

  @override
  String get repeater_guestPasswordHelper => '읽기 전용 접근 비밀번호';

  @override
  String get repeater_radioSettings => '라디오 설정';

  @override
  String get repeater_frequencyMhz => '주파수 (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX 파워';

  @override
  String get repeater_txPowerHelper => '1~30 dBm';

  @override
  String get repeater_bandwidth => '대역폭';

  @override
  String get repeater_spreadingFactor => '확산 계수';

  @override
  String get repeater_codingRate => '코딩 레이트';

  @override
  String get repeater_locationSettings => '위치 설정';

  @override
  String get repeater_latitude => '위도';

  @override
  String get repeater_latitudeHelper => '십진법 위도 (예: 37.7749)';

  @override
  String get repeater_longitude => '경도';

  @override
  String get repeater_longitudeHelper => '십진법 경도 (예: -122.4194)';

  @override
  String get repeater_features => '기능';

  @override
  String get repeater_packetForwarding => '패킷 전달';

  @override
  String get repeater_packetForwardingSubtitle => '리피터가 패킷을 전달하도록 설정';

  @override
  String get repeater_guestAccess => '게스트 접근';

  @override
  String get repeater_guestAccessSubtitle => '게스트의 읽기 전용 접근 권한 허용';

  @override
  String get repeater_privacyMode => '개인 정보 보호 모드';

  @override
  String get repeater_privacyModeSubtitle => '애드버트에서 이름/위치 정보 숨기기';

  @override
  String get repeater_advertisementSettings => '애드버트 설정';

  @override
  String get repeater_localAdvertInterval => '로컬 애드버트 간격';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes 분';
  }

  @override
  String get repeater_floodAdvertInterval => '플러드 애드버트 간격';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours 시간';
  }

  @override
  String get repeater_encryptedAdvertInterval => '암호화된 애드버트 간격';

  @override
  String get repeater_dangerZone => '위험 구역';

  @override
  String get repeater_rebootRepeater => '리피터 재부팅';

  @override
  String get repeater_rebootRepeaterSubtitle => '리피터 장치를 재시작하세요.';

  @override
  String get repeater_rebootRepeaterConfirm => '이 리피터를 재부팅하시겠습니까?';

  @override
  String get repeater_regenerateIdentityKey => 'ID 키 재생성';

  @override
  String get repeater_regenerateIdentityKeySubtitle => '새로운 공개/개인 키 쌍 생성';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      '이를 통해 리피터에 새로운 식별자를 할당합니다. 계속 진행하시겠습니까?';

  @override
  String get repeater_eraseFileSystem => '파일 시스템 삭제';

  @override
  String get repeater_eraseFileSystemSubtitle => '리피터 파일 시스템을 포맷합니다.';

  @override
  String get repeater_eraseFileSystemConfirm =>
      '경고: 이 작업은 리피터에 있는 모든 데이터를 삭제합니다. 이 작업을 되돌릴 수 없습니다!';

  @override
  String get repeater_eraseSerialOnly =>
      '\'Erase\' 기능은 시리얼 콘솔을 통해서만 사용할 수 있습니다.';

  @override
  String repeater_commandSent(String command) {
    return '명령 전송: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return '명령 전송 오류: $error';
  }

  @override
  String get repeater_confirm => '확인';

  @override
  String get repeater_settingsSaved => '설정이 성공적으로 저장되었습니다.';

  @override
  String get repeater_rxGain => 'RX 게인 부스트';

  @override
  String get repeater_rxGainHelper =>
      '더 높은 감도, 더 많은 전류 소모 (SX1262/SX1268에만 해당)';

  @override
  String get repeater_refreshRxGain => 'RX 게인 부스트 새로고침';

  @override
  String get repeater_multiAcks => '다중 ACK';

  @override
  String get repeater_multiAcksSubtitle => '다양한 경로를 통해 메시지를 확인하여 전달 효율성을 높입니다.';

  @override
  String get repeater_refreshMultiAcks => '다중 ACK 재확인';

  @override
  String get repeater_networkHealth => '네트워크 상태';

  @override
  String get repeater_loopDetect => '루프 감지';

  @override
  String get repeater_loopDetectHelper => '라우팅 루프처럼 보이는 플러드 패킷을 버립니다';

  @override
  String get repeater_loopDetectOff => '끔';

  @override
  String get repeater_loopDetectMinimal => '최소';

  @override
  String get repeater_loopDetectModerate => '보통';

  @override
  String get repeater_loopDetectStrict => '엄격';

  @override
  String get repeater_dutyCycle => '듀티 사이클';

  @override
  String get repeater_dutyCycleHelper => '허용되는 최대 무선 전송 시간 비율';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => '운영자 정보';

  @override
  String get repeater_ownerInfoHelper => '이 리피터에 대한 공개 메타데이터';

  @override
  String get repeater_refreshOwnerInfo => '운영자 정보 업데이트';

  @override
  String get repeater_floodMax => '플러드 최대 홉 수';

  @override
  String get repeater_floodMaxHelper => '플러드 패킷이 이동할 수 있는 최대 홉 수 (0-64)';

  @override
  String get repeater_advancedSettings => '고급';

  @override
  String get repeater_advancedSettingsSubtitle => '숙련된 운영자를 위한 조절 노브';

  @override
  String get repeater_pathHashMode => '패스 해시 모드';

  @override
  String get repeater_pathHashModeHelper =>
      '이 리피터가 보내는 애드버트의 경로에 사용되는 ID 크기입니다. 1바이트(256개 ID, 최대 64홉), 2바이트(약 6만 5천 개 ID, 최대 32홉), 3바이트(약 1,600만 개 ID, 최대 21홉). 전달에는 영향을 주지 않습니다. v1.14 이상의 리피터는 모든 크기를 전달하지만, 이전 펌웨어는 2바이트 또는 3바이트 ID가 있는 패킷을 폐기합니다.';

  @override
  String get repeater_keySettings => '노드 키 변경';

  @override
  String get repeater_keySettingsSubtitle => '공개 키/개인 키 쌍 변경';

  @override
  String get repeater_prvKey => '개인 키';

  @override
  String get repeater_prvKeyHelper => '새 개인 키 — 128자 16진 문자열입니다.';

  @override
  String get repeater_generatePrvKey => '무작위 키 쌍 생성';

  @override
  String get repeater_stopGeneratingPrvKey => '키 쌍 검색 중단';

  @override
  String get repeater_pubKey => '공개 키';

  @override
  String get repeater_pubKeyHelper => '생성된 개인 키에 대응하는 공개 키입니다. 직접 설정할 수 없습니다.';

  @override
  String get repeater_pubKeyPrefix => '원하는 접두사';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return '이 16진 문자로 시작하는 공개 키를 검색합니다. 예상 시도 횟수: $tries.';
  }

  @override
  String get repeater_txDelay => '플러드 TX 지연';

  @override
  String get repeater_txDelayHelper =>
      '플러드 트래픽의 재전송 간격을 패킷 전송 시간의 배수로 설정합니다 (0-2, 기본값 0.5). 값이 클수록 충돌이 줄어들지만 전송 속도가 느려집니다.';

  @override
  String get repeater_directTxDelay => '직접적인 TX 지연';

  @override
  String get repeater_directTxDelayHelper =>
      '직접(플러드가 아닌) 트래픽의 재전송 간격을 패킷 전송 시간의 배수로 설정합니다 (0-2, 기본값 0.3).';

  @override
  String get repeater_intThresh => '간섭 허용치';

  @override
  String get repeater_intThreshHelper =>
      '신호의 잡음 수준을 기준으로 작동하며, 이 수준 이상의 간섭은 차단합니다. 0은 비활성화 상태를 의미하며, 잡음이 심한 대역에서 RX 오류가 발생할 경우에만 활성화해야 합니다.';

  @override
  String get repeater_agcResetInterval => 'AGC 재설정 간격';

  @override
  String get repeater_agcResetIntervalHelper =>
      '게인이 고착된 상태에서 복구하기 위해 라디오의 자동 게인 제어(AGC)를 재설정하는 주기입니다. 초 단위이며 4의 배수로 내림됩니다. 0이면 주기적인 재설정을 하지 않습니다.';

  @override
  String get repeater_actionsTitle => '작업';

  @override
  String get repeater_sendAdvert => '플러드 애드버트 전송';

  @override
  String get repeater_sendAdvertSubtitle => '네트워크를 통해 플러드 애드버트를 방송';

  @override
  String get repeater_sendAdvertZeroHop => '제로 홉 애드버트 전송';

  @override
  String get repeater_sendAdvertZeroHopSubtitle => '1홉 애드버트 송출 (중계 없음)';

  @override
  String get repeater_clockSync => '현재 시계 동기화';

  @override
  String get repeater_clockSyncSubtitle => '스마트폰의 시간을 리피터로 설정';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action이 성공적으로 완료되었습니다.';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action 실패: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      '설정이 저장되었습니다. 적용하려면 리피터를 재부팅하세요.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return '다음 설정에 실패했습니다: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return '설정 저장 오류: $error';
  }

  @override
  String get repeater_refreshBasicSettings => '기본 설정 새로고침';

  @override
  String get repeater_refreshRadioSettings => '라디오 설정 새로고침';

  @override
  String get repeater_refreshTxPower => 'TX 파워 새로고침';

  @override
  String get repeater_refreshPacketForwarding => '패킷 전달 새로고침';

  @override
  String get repeater_refreshGuestAccess => '게스트 접근 권한 갱신';

  @override
  String get repeater_refreshPrivacyMode => '개인 정보 보호 모드 새로고침';

  @override
  String get repeater_refreshAll => '모두 새로고침';

  @override
  String get repeater_settingsNotLoaded => '이 리피터에서 아직 설정을 불러오지 않았습니다.';

  @override
  String get repeater_settingsLoadIncomplete =>
      '일부 설정을 불러오지 못했습니다. 새로고침 버튼을 사용해 다시 시도하세요.';

  @override
  String repeater_refreshed(String label) {
    return '$label가 갱신됨';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return '$label를 새로 고침 중 오류 발생';
  }

  @override
  String get repeater_cliTitle => '리피터 CLI';

  @override
  String get repeater_debugNextCommand => '다음 명령 디버깅';

  @override
  String get repeater_commandHelp => '명령 도움';

  @override
  String get repeater_clearHistory => '기록 지우기';

  @override
  String get repeater_noCommandsSent => '아직 명령이 전송되지 않았습니다.';

  @override
  String get repeater_typeCommandOrUseQuick => '아래에 명령어를 입력하거나, 빠른 명령어를 사용하세요.';

  @override
  String get repeater_enterCommandHint => '명령어를 입력하세요...';

  @override
  String get repeater_previousCommand => '이전 명령어';

  @override
  String get repeater_nextCommand => '다음 명령어';

  @override
  String get repeater_enterCommandFirst => '먼저 명령어를 입력하세요';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI 명령어 프레임';

  @override
  String repeater_cliCommandError(String error) {
    return '오류: $error';
  }

  @override
  String get repeater_cliQuickGetName => '이름 가져오기';

  @override
  String get repeater_cliQuickGetRadio => '라디오 정보 가져오기';

  @override
  String get repeater_cliQuickGetTx => 'TX 가져오기';

  @override
  String get repeater_cliQuickNeighbors => '이웃';

  @override
  String get repeater_cliQuickVersion => '버전';

  @override
  String get repeater_cliQuickAdvertise => '애드버트 전송';

  @override
  String get repeater_cliQuickClock => '시계';

  @override
  String get repeater_cliQuickClockSync => '시계 동기화';

  @override
  String get repeater_cliQuickDiscovery => '이웃 발견하기';

  @override
  String get repeater_cliHelpAdvert => '애드버트 패킷을 발송';

  @override
  String get repeater_cliHelpReboot =>
      '장치를 재부팅합니다. (참고: \'시간 초과\' 오류가 발생할 수 있으며, 이는 정상적인 현상입니다)';

  @override
  String get repeater_cliHelpClock => '장치 시계 기준의 현재 시간을 표시합니다.';

  @override
  String get repeater_cliHelpPassword => '장치에 새로운 관리자 비밀번호를 설정합니다.';

  @override
  String get repeater_cliHelpVersion => '장치 버전 및 펌웨어 빌드 날짜를 표시합니다.';

  @override
  String get repeater_cliHelpClearStats => '다양한 통계 지표를 0으로 초기화합니다.';

  @override
  String get repeater_cliHelpSetAf => '에어타임 계수를 설정합니다.';

  @override
  String get repeater_cliHelpSetTx =>
      'LoRa 전송 전력을 dBm 단위로 설정합니다. (설정을 적용하려면 재부팅 필요)';

  @override
  String get repeater_cliHelpSetRepeat => '이 노드에 대한 리피터 역할을 활성화하거나 비활성화합니다.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(방 서버) \'on\'인 경우, 빈 비밀번호로 로그인할 수 있지만, 방에 게시할 수는 없습니다 (단, 읽기만 가능).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      '들어오는 플러드 패킷의 최대 홉 수를 설정합니다 (최대 홉 수보다 크거나 같으면 패킷은 전달되지 않습니다).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      '간섭 임계값을 설정합니다 (dB 단위). 기본값은 14입니다. 0으로 설정하면 채널 간섭 감지 기능을 비활성화합니다.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      '자동 게인 제어기를 재설정하는 간격을 설정합니다. 0으로 설정하면 비활성화됩니다.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      '\'더블 ACK\' 기능을 활성화하거나 비활성화할 수 있습니다.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      '로컬 (제로 홉) 애드버트 패킷을 전송하는 간격 (분 단위)을 설정합니다. 0으로 설정하면 비활성화됩니다.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      '플러드 애드버트 패킷을 전송하는 간격 (시간 단위)을 설정합니다. 0으로 설정하면 비활성화됩니다.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      '게스트 비밀번호를 설정하거나 업데이트합니다. (리피터의 경우 게스트 로그인으로 \"Get Stats\" 요청을 보낼 수 있음)';

  @override
  String get repeater_cliHelpSetName => '애드버트 이름을 설정합니다.';

  @override
  String get repeater_cliHelpSetLat => '애드버트의 지도 위도를 설정합니다. (십진도)';

  @override
  String get repeater_cliHelpSetLon => '애드버트의 지도 경도를 설정합니다. (십진도)';

  @override
  String get repeater_cliHelpSetRadio =>
      '완전히 새로운 라디오 파라미터를 설정하고, 설정에 저장합니다. 적용하려면 \"reboot\" 명령이 필요합니다.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      '(실험적) 신호 강도/점수에 따라 수신된 패킷에 약간의 지연을 적용하기 위한 기준값을 설정합니다 (효과를 보려면 1보다 커야 함). 0으로 설정하면 비활성화됩니다.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      '플러드 모드 패킷의 전송 시간(time-on-air)에 곱하는 계수를 설정하며, 무작위 슬롯 방식과 함께 전달을 지연시킵니다. (충돌 가능성을 줄이기 위해)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'txdelay와 같지만, 직접 모드 패킷의 전달에 무작위 지연을 적용합니다.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => '브리지 활성화/비활성화';

  @override
  String get repeater_cliHelpSetBridgeDelay => '패킷 재전송 전에 지연 시간을 설정합니다.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      '브리지가 수신된 패킷을 다시 전송할지, 아니면 전송된 패킷을 다시 전송할지 선택하십시오.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'rs232 브리지에 대한 직렬 통신 속도(baud rate)를 설정합니다.';

  @override
  String get repeater_cliHelpSetBridgeSecret => 'ESP-NOW 브리지의 비밀 키를 설정합니다.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      '보고되는 배터리 전압을 보정하는 사용자 정의 계수를 설정합니다 (일부 보드에서만 지원).';

  @override
  String get repeater_cliHelpTempRadio =>
      '주어진 시간(분) 동안 임시 라디오 파라미터를 설정하고, 이후 원래 라디오 파라미터로 되돌립니다. (설정을 저장하지 않습니다).';

  @override
  String get repeater_cliHelpSetPerm =>
      'ACL을 수정합니다. \"permissions\" 값이 0인 경우, 일치하는 항목(pubkey 접두사)을 제거합니다. pubkey-hex 길이가 완전하고 현재 ACL에 없는 경우 새로운 항목을 추가합니다. pubkey 접두사를 기준으로 항목을 업데이트합니다. 권한 비트는 펌웨어 역할에 따라 다르지만, 하위 2비트는 다음과 같습니다: 0 (게스트), 1 (읽기 전용), 2 (읽기/쓰기), 3 (관리자)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      '브리지 유형을 가져옵니다: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart => '패킷 로깅을 파일 시스템으로 시작합니다.';

  @override
  String get repeater_cliHelpLogStop => '패킷 로깅을 파일 시스템으로 저장하는 것을 중단합니다.';

  @override
  String get repeater_cliHelpLogErase => '파일 시스템에서 패킷 로그를 삭제합니다.';

  @override
  String get repeater_cliHelpNeighbors =>
      '제로 홉 애드버트를 통해 수신된 다른 리피터 노드 목록을 보여줍니다. 각 줄은 id-prefix-hex:timestamp:snr-times-4 형식입니다.';

  @override
  String get repeater_cliHelpNeighborRemove =>
      '이 함수는 지정된 pubkey 접두사(16진수)와 일치하는 첫 번째 항목을 이웃 목록에서 제거합니다.';

  @override
  String get repeater_cliHelpRegion => '(시리얼 전용) 정의된 모든 지역과 현재 플러드 권한을 나열합니다.';

  @override
  String get repeater_cliHelpRegionLoad =>
      '참고: 이는 여러 명령을 한 번에 실행하는 특별한 방식입니다. 각 후속 명령은 영역 이름이며 (부모 계층 구조를 나타내기 위해 공백으로 들여쓰기하며, 최소 1개의 공백을 사용) 빈 줄 또는 빈 명령을 보내면 종료됩니다.';

  @override
  String get repeater_cliHelpRegionGet =>
      '주어진 이름 접두사(전역 범위는 \"*\")로 지역을 검색합니다. 결과를 \"-> 지역 이름 (상위 지역 이름) \'F\'\" 형태로 반환합니다.';

  @override
  String get repeater_cliHelpRegionPut => '주어진 이름으로 지역 정의를 추가하거나 업데이트합니다.';

  @override
  String get repeater_cliHelpRegionRemove =>
      '지정된 이름으로 특정 영역 정의를 제거합니다. (정확히 일치해야 하며, 하위 영역은 존재하지 않아야 합니다)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      '지정된 영역에 대해 \'F\'lood(플러드) 권한을 설정합니다. (\'*\'는 전역/기존 범위에 해당)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      '지정된 영역에 대해 \'F\'lood(플러드) 권한을 제거합니다. (참고: 현재 단계에서는 전역/기존 범위에서 이 기능을 사용하지 않는 것이 좋습니다!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      '현재 \'홈\' 지역으로 응답합니다. (아직 적용되지 않았으며, 향후 사용을 위해 예약됨)';

  @override
  String get repeater_cliHelpRegionHomeSet => '\'홈\' 지역을 설정합니다.';

  @override
  String get repeater_cliHelpRegionSave => '지역 목록/맵을 저장소에 저장합니다.';

  @override
  String get repeater_cliHelpGps =>
      'GPS 상태를 표시합니다. GPS가 꺼져 있으면 \"off\"만 응답하고, 켜져 있으면 on, 상태, fix, 위성 수로 응답합니다.';

  @override
  String get repeater_cliHelpGpsOnOff => 'GPS 전원 상태를 켜고 끄는 기능.';

  @override
  String get repeater_cliHelpGpsSync => '노드 시간을 GPS 시계와 동기화합니다.';

  @override
  String get repeater_cliHelpGpsSetLoc => '노드의 위치를 GPS 좌표로 설정하고, 설정을 저장합니다.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      '노드의 위치 애드버트 설정:\n- none: 애드버트에 위치 정보를 포함하지 않음\n- share: GPS 위치 정보를 공유 (SensorManager에서 가져옴)\n- prefs: 설정에 저장된 위치를 애드버트에 포함';

  @override
  String get repeater_cliHelpGpsAdvertSet => '위치 애드버트 설정을 지정합니다.';

  @override
  String get repeater_commandsListTitle => '명령 목록';

  @override
  String get repeater_commandsListNote =>
      '참고: 다양한 \"set...\" 명령과 함께 \"get...\" 명령도 존재합니다.';

  @override
  String get repeater_general => '일반';

  @override
  String get repeater_settingsCategory => '설정';

  @override
  String get repeater_bridge => '브리지';

  @override
  String get repeater_logging => '로깅';

  @override
  String get repeater_neighborsRepeaterOnly => '이웃 (리피터 전용)';

  @override
  String get repeater_regionManagementRepeaterOnly => '지역 관리 (리피터 전용)';

  @override
  String get repeater_regionNote =>
      '지역별 관리 기능을 도입하여 지역 정의 및 권한 관리를 수행할 수 있습니다.';

  @override
  String get repeater_gpsManagement => 'GPS 관리';

  @override
  String get repeater_gpsNote => 'GPS 명령이 위치 관련 주제를 관리하기 위해 도입되었습니다.';

  @override
  String get repeater_getCategory => '값 가져오기';

  @override
  String get repeater_powerMgmt => '전력 관리';

  @override
  String get repeater_sensors => '센서';

  @override
  String get repeater_cliHelpPowerOff => '장치를 끄는 기능 (응답이 없을 것으로 예상)';

  @override
  String get repeater_cliHelpClkReboot => '시계를 알려진 시점으로 재설정하고 장치를 재부팅합니다.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      '제로 홉 애드버트를 전송합니다 (바로 인접한 이웃에게만).';

  @override
  String get repeater_cliHelpStartOta => '지원되는 보드에서 무선으로 펌웨어 업데이트를 시작합니다.';

  @override
  String get repeater_cliHelpTime =>
      '장치 시계를 주어진 유닉스 에포크 초로 설정합니다. 시계는 과거로 되돌릴 수 없습니다.';

  @override
  String get repeater_cliHelpBoard => '제조사/하드웨어 식별 정보를 표시합니다.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      '인접한 노드에 대한 탐색 요청을 보냅니다. (리피터만 해당)';

  @override
  String get repeater_cliHelpPowersaving => '절전 모드가 켜져 있는지 확인하는 표시';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      '절전 모드를 활성화하거나 비활성화할 수 있습니다 (지원되는 경우).';

  @override
  String get repeater_cliHelpErase =>
      '(시리얼 전용) 장치 파일 시스템을 포맷합니다. 모든 설정 및 연락처를 삭제합니다.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      '최대 허용 전송 듀티 사이클을 백분율(1-100)로 설정합니다. 내부적으로 에어타임 계수를 조정합니다.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '장치 식별용 개인 키를 대체합니다. 적용하려면 재부팅이 필요합니다. 새로운 공개 키를 생성합니다.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(SX126x 전용) 더 높은 전류 소모를 감수하고 감도를 높이기 위해 RX 게인 부스트를 켜거나 끕니다.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      '애드버트에 포함되는 소유자 연락처 정보를 지정합니다. 줄 바꿈을 위해 \'|\' 문자를 사용합니다.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      '경로 해시 모드를 설정합니다. 이 노드가 보내는 플러드 패킷의 경로에 각 홉의 해시를 몇 바이트씩 넣을지 정합니다. 0 = 1바이트, 1 = 2바이트, 2 = 3바이트.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      '라우팅 루프 감지 감도를 설정합니다: off, minimal, moderate 또는 strict';

  @override
  String get repeater_cliHelpSetFreq =>
      '(시리얼 전용) 주파수만 빠르게 설정합니다. 재부팅이 필요합니다. 전체 라디오 파라미터는 \"set radio\"를 사용하는 것이 좋습니다.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(ESPNow 브리지만 해당) 브리지에서 사용되는 WiFi 채널(1~14)을 설정합니다.';

  @override
  String get repeater_cliHelpGetName => '구성된 노드의 이름을 표시합니다.';

  @override
  String get repeater_cliHelpGetRole => '펌웨어 역할(리피터, 룸 서버 등)을 보여줍니다.';

  @override
  String get repeater_cliHelpGetPublicKey => '장치의 공개 키를 표시합니다.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(시리얼 전용) 장치의 개인 키를 표시합니다. 비밀 정보로 취급합니다.';

  @override
  String get repeater_cliHelpGetRepeat => '패킷 전달(리피터 기능)이 활성화되어 있는지 여부를 표시합니다.';

  @override
  String get repeater_cliHelpGetTx => '현재 TX 전력(dBm)을 표시합니다.';

  @override
  String get repeater_cliHelpGetFreq => '구성된 무선 주파수를 MHz 단위로 표시합니다.';

  @override
  String get repeater_cliHelpGetRadio =>
      '전체 무선 파라미터 표시: 주파수, 대역폭, 확산 계수, 코딩 레이트';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(SX126x 전용) RX의 증폭 이득 상태를 표시합니다.';

  @override
  String get repeater_cliHelpGetAf => '현재 에어타임 계수를 보여줍니다.';

  @override
  String get repeater_cliHelpGetDutyCycle => '현재 허용되는 듀티 사이클을 백분율로 표시합니다.';

  @override
  String get repeater_cliHelpGetIntThresh => '채널 간섭 임계값을 dB 단위로 표시합니다.';

  @override
  String get repeater_cliHelpGetAgcResetInterval => 'AGC 재설정 간격을 초 단위로 표시합니다.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      '더블 ACK 모드가 활성화되어 있는지 (1) 또는 비활성화되어 있는지 (0)를 표시합니다.';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      '게스트의 읽기 전용 액세스가 허용되는지 여부를 표시합니다.';

  @override
  String get repeater_cliHelpGetAdvertInterval => '로컬 애드버트 간격을 분 단위로 표시합니다.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      '플러드 애드버트 간격을 시간 단위로 표시합니다.';

  @override
  String get repeater_cliHelpGetGuestPassword => '구성된 게스트 비밀번호를 표시합니다.';

  @override
  String get repeater_cliHelpGetLat => '설정된 위도를 보여줍니다.';

  @override
  String get repeater_cliHelpGetLon => '설정된 경도를 보여줍니다.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Rxdelay 기본 값을 표시합니다.';

  @override
  String get repeater_cliHelpGetTxDelay => '플러드 모드에서의 전송 지연 계수를 보여줍니다.';

  @override
  String get repeater_cliHelpGetDirectTxDelay => '직접 모드의 txdelay 계수를 보여줍니다.';

  @override
  String get repeater_cliHelpGetFloodMax => '플러드 최대 홉 수를 보여줍니다.';

  @override
  String get repeater_cliHelpGetOwnerInfo => '소유주 연락처 정보를 표시합니다.';

  @override
  String get repeater_cliHelpGetPathHashMode => '경로 해시 모드 (0/1/2)를 표시합니다.';

  @override
  String get repeater_cliHelpGetLoopDetect => '루프 탐지 감도를 보여줍니다.';

  @override
  String get repeater_cliHelpGetAcl => '(시리얼 전용) 리피터에 설정된 접근 제어 항목 목록을 보여줍니다.';

  @override
  String get repeater_cliHelpGetBridgeEnabled => '브리지가 활성화되어 있는지 여부를 표시합니다.';

  @override
  String get repeater_cliHelpGetBridgeDelay => '브리지 지연 시간(ms)을 표시합니다.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      '브리지 로그가 RX 또는 TX 패킷을 기록하는지 여부를 보여줍니다.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(RS232 브리지 기능만) 브리지의 보드 속도를 표시합니다.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(ESPNow 브리지만 해당) 브리지의 Wi-Fi 채널을 표시합니다.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(ESPNow 브리지만 해당) 브리지에서 공유된 비밀을 표시합니다.';

  @override
  String get repeater_cliHelpGetBootloaderVer => '(NRF52만 해당) 부팅 로더 버전을 표시합니다.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      '배터리 전압을 스케일링하는 ADC 멀티플라이어를 보여줍니다.';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      '이 보드가 전력 관리 기능을 지원하는지 여부를 나타냅니다.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      '현재 전원 공급 장치 (외부 전원 또는 배터리)를 표시합니다.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason => '가장 최근 재설정 및 종료 이유를 보여줍니다.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv => '부팅 시 배터리 전압을 mV 단위로 표시합니다.';

  @override
  String get repeater_cliHelpSensorGet => '키를 사용하여 사용자 정의 센서 설정을 읽습니다.';

  @override
  String get repeater_cliHelpSensorSet => '사용자 정의 센서 설정을 작성합니다.';

  @override
  String get repeater_cliHelpSensorList =>
      '사용자 정의 센서 설정 목록을, 선택적으로 지정된 시작 인덱스부터 페이지 나누어 표시합니다.';

  @override
  String get repeater_cliHelpRegionDefault => '현재 기본 지역 범위를 보여줍니다.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      '기본 지역 범위를 설정합니다. \"<null>\"을 사용하여 초기화합니다.';

  @override
  String get repeater_cliHelpRegionListAllowed => '플러드 트래픽을 허용하는 지역을 나열합니다.';

  @override
  String get repeater_cliHelpRegionListDenied => '플러드 트래픽을 거부하는 지역을 나열합니다.';

  @override
  String get repeater_cliHelpStatsPackets => '(시리얼 전용) 패킷 수준의 통계 정보를 보여줍니다.';

  @override
  String get repeater_cliHelpStatsRadio => '(시리얼 전용) 라디오 통계 정보를 표시합니다.';

  @override
  String get repeater_cliHelpStatsCore => '(시리얼 전용) 핵심 펌웨어 통계 정보를 보여줍니다.';

  @override
  String get telemetry_receivedData => '수신된 텔레메트리 데이터';

  @override
  String get telemetry_requestTimeout => '원격 모니터링 요청이 시간 초과되었습니다.';

  @override
  String telemetry_errorLoading(String error) {
    return '텔레메트리 로드 오류: $error';
  }

  @override
  String get telemetry_noData => '텔레메트리 데이터는 제공되지 않습니다.';

  @override
  String telemetry_channelTitle(int channel) {
    return '채널 $channel';
  }

  @override
  String get telemetry_batteryLabel => '배터리';

  @override
  String get telemetry_voltageLabel => '전압';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU의 온도';

  @override
  String get telemetry_temperatureLabel => '온도';

  @override
  String get telemetry_currentLabel => '전류';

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
  String get telemetry_digitalInputLabel => '디지털 입력';

  @override
  String get telemetry_digitalOutputLabel => '디지털 출력';

  @override
  String get telemetry_analogInputLabel => '아날로그 입력';

  @override
  String get telemetry_analogOutputLabel => '아날로그 출력';

  @override
  String get telemetry_genericLabel => '일반 센서';

  @override
  String get telemetry_luminosityLabel => '조도';

  @override
  String get telemetry_presenceLabel => '존재 감지';

  @override
  String get telemetry_humidityLabel => '습도';

  @override
  String get telemetry_accelerometerLabel => '가속도계';

  @override
  String get telemetry_pressureLabel => '압력';

  @override
  String get telemetry_altitudeLabel => '고도';

  @override
  String get telemetry_frequencyLabel => '주파수';

  @override
  String get telemetry_percentageLabel => '백분율';

  @override
  String get telemetry_concentrationLabel => '농도';

  @override
  String get telemetry_powerLabel => '전력';

  @override
  String get telemetry_calculatedPowerLabel => '계산된 전력 (V × I)';

  @override
  String get telemetry_distanceLabel => '거리';

  @override
  String get telemetry_energyLabel => '에너지';

  @override
  String get telemetry_directionLabel => '방향';

  @override
  String get telemetry_timeLabel => '시간';

  @override
  String get telemetry_gyrometerLabel => '자이로미터';

  @override
  String get telemetry_colourLabel => '색상';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => '스위치';

  @override
  String get telemetry_polylineLabel => '폴리라인';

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
  String get telemetry_autoFetchQuantity => '요청 수';

  @override
  String get telemetry_error => '데이터를 가져올 수 없습니다';

  @override
  String get neighbors_receivedData => '수신된 이웃 데이터';

  @override
  String get neighbors_requestTimedOut => '이웃 요청 시간이 초과되었습니다.';

  @override
  String neighbors_errorLoading(String error) {
    return '이웃 정보 로딩 중 오류: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => '리피터의 이웃 노드';

  @override
  String get neighbors_noData => '이웃 정보는 없습니다.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return '알 수 없는 $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return '수신: $time 전';
  }

  @override
  String get channelPath_title => '패킷 경로';

  @override
  String get channelPath_viewMap => '지도 보기';

  @override
  String get channelPath_otherObservedPaths => '관찰된 다른 경로';

  @override
  String get channelPath_repeaterHops => '리피터 홉';

  @override
  String get channelPath_repeaterHopsHighTimeout => '경로 추적 시간 제한 연장(10초 × 홉)';

  @override
  String get channelPath_noHopDetails => '이 패킷에 대한 홉 세부 정보가 제공되지 않습니다.';

  @override
  String get channelPath_messageDetails => '메시지 세부 정보';

  @override
  String get channelPath_senderLabel => '발신자';

  @override
  String get channelPath_timeLabel => '수신/생성 시각';

  @override
  String get channelPath_repeatsLabel => '반복';

  @override
  String channelPath_pathLabel(int index) {
    return '경로 $index';
  }

  @override
  String get channelPath_observedLabel => '관찰';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return '관찰된 경로 $index • $hops';
  }

  @override
  String get channelPath_noLocationData => '위치 정보 없음';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => '알 수 없음';

  @override
  String get channelPath_floodPath => '플러드';

  @override
  String get channelPath_directPath => '직접';

  @override
  String channelPath_observedZeroOf(int total) {
    return '$total홉 중 0홉';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed/$total 홉 관찰됨';
  }

  @override
  String get channelPath_mapTitle => '경로 지도';

  @override
  String get channelPath_noRepeaterLocations => '이 경로에 대한 중계기 설치 위치는 없습니다.';

  @override
  String channelPath_primaryPath(int index) {
    return '경로 $index (주 경로)';
  }

  @override
  String get channelPath_pathLabelTitle => '경로';

  @override
  String get channelPath_observedPathHeader => '관찰된 경로';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable => '이 패킷에 대한 이동 정보는 제공되지 않습니다.';

  @override
  String get channelPath_unknownRepeater => '알 수 없는 중계기';

  @override
  String get channelPath_outgoingSentByRadioAt => '무선 전송 대기, 초';

  @override
  String get community_title => '커뮤니티';

  @override
  String get community_create => '커뮤니티 만들기';

  @override
  String get community_createDesc => '새로운 커뮤니티를 만들고 QR 코드를 통해 공유하세요.';

  @override
  String get community_join => '참여하기';

  @override
  String get community_joinTitle => '커뮤니티에 참여하기';

  @override
  String community_joinConfirmation(String name) {
    return '\"$name\" 커뮤니티에 참여하시겠습니까?';
  }

  @override
  String get community_scanQr => '커뮤니티 QR 스캔';

  @override
  String get community_scanInstructions => '카메라를 커뮤니티 QR 코드 방향으로 향하게 하세요.';

  @override
  String get community_showQr => 'QR 코드 표시';

  @override
  String get community_publicChannel => '커뮤니티 공개 채널';

  @override
  String get community_hashtagChannel => '커뮤니티 해시태그';

  @override
  String get community_name => '커뮤니티 이름';

  @override
  String get community_enterName => '커뮤니티 이름을 입력하세요';

  @override
  String community_created(String name) {
    return '커뮤니티 \"$name\"이 생성되었습니다.';
  }

  @override
  String community_joined(String name) {
    return '\"$name\" 커뮤니티에 가입했습니다.';
  }

  @override
  String get community_qrTitle => '커뮤니티 공유';

  @override
  String community_qrInstructions(String name) {
    return '이 QR 코드를 스캔하여 \"$name\"에 가입하세요.';
  }

  @override
  String get community_hashtagPrivacyHint =>
      '커뮤니티 해시태그 채널은 커뮤니티 구성원만 가입할 수 있습니다.';

  @override
  String get community_invalidQrCode => '유효하지 않은 커뮤니티 QR 코드';

  @override
  String get community_alreadyMember => '이미 회원입니다';

  @override
  String community_alreadyMemberMessage(String name) {
    return '이미 $name의 회원입니다.';
  }

  @override
  String get community_addPublicChannel => '커뮤니티 공개 채널 추가';

  @override
  String get community_addPublicChannelHint => '이 커뮤니티에 공개 채널을 자동으로 추가합니다.';

  @override
  String get community_noCommunities => '아직 어느 커뮤니티도 가입하지 않았습니다.';

  @override
  String get community_scanOrCreate => 'QR 코드를 스캔하거나 커뮤니티를 만들어 시작하세요.';

  @override
  String get community_manageCommunities => '커뮤니티 관리';

  @override
  String get community_delete => '커뮤니티 떠나기';

  @override
  String community_deleteConfirm(String name) {
    return '\"$name\" 커뮤니티에서 나가시겠습니까?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return '또한, 이 기능은 $count개의 채널과 그에 해당하는 메시지를 삭제합니다.';
  }

  @override
  String community_deleted(String name) {
    return '\"$name\" 커뮤니티에서 나갔습니다.';
  }

  @override
  String get community_regenerateSecret => '비밀 키 재생성';

  @override
  String community_regenerateSecretConfirm(String name) {
    return '$name의 비밀 키를 재생성하시겠습니까? 모든 회원은 계속 통신을 위해 새로운 QR 코드를 스캔해야 합니다.';
  }

  @override
  String get community_regenerate => '재생성';

  @override
  String community_secretRegenerated(String name) {
    return '\"$name\"의 비밀 키가 재생성되었습니다.';
  }

  @override
  String get community_updateSecret => '비밀 업데이트';

  @override
  String community_secretUpdated(String name) {
    return '\"$name\"의 비밀 키가 업데이트되었습니다.';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return '새로운 QR 코드를 스캔하여 $name의 비밀 키를 업데이트하세요.';
  }

  @override
  String get community_addHashtagChannel => '커뮤니티 해시태그 추가';

  @override
  String get community_addHashtagChannelDesc => '이 커뮤니티를 위한 해시태그 채널을 추가하세요.';

  @override
  String get community_selectCommunity => '커뮤니티 선택';

  @override
  String get community_regularHashtag => '일반 해시태그';

  @override
  String get community_regularHashtagDesc => '공개 해시태그 (누구나 참여 가능)';

  @override
  String get community_communityHashtag => '커뮤니티 해시태그';

  @override
  String get community_communityHashtagDesc => '커뮤니티 회원 전용';

  @override
  String community_forCommunity(String name) {
    return '$name용';
  }

  @override
  String get listFilter_tooltip => '필터링 및 정렬';

  @override
  String get listFilter_sortBy => '정렬 기준 선택';

  @override
  String get listFilter_latestMessages => '최신 메시지';

  @override
  String get listFilter_heardRecently => '최근 수신순';

  @override
  String get listFilter_az => 'A부터 Z까지';

  @override
  String get listFilter_filters => '필터';

  @override
  String get listFilter_all => '전체';

  @override
  String get listFilter_favorites => '즐겨찾기';

  @override
  String get listFilter_addToFavorites => '즐겨찾기에 추가';

  @override
  String get listFilter_removeFromFavorites => '즐겨찾기에서 제거';

  @override
  String get listFilter_removeFromWardrive => 'Wardrive에서 무시';

  @override
  String get listFilter_returnToWardrive => 'Wardrive에 포함';

  @override
  String get listFilter_users => '사용자';

  @override
  String get listFilter_repeaters => '리피터';

  @override
  String get listFilter_roomServers => '방 서버';

  @override
  String get listFilter_unreadOnly => '읽지 않은 항목만';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => '새로운 그룹';

  @override
  String get pathTrace_you => '당신';

  @override
  String get pathTrace_failed => '경로 추적 실패.';

  @override
  String get pathTrace_notAvailable => '경로 추적 기능은 제공되지 않습니다.';

  @override
  String get pathTrace_refreshTooltip => '경로 추적 재시작';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      '홉은 확인됨, 에코는 직접 수신되지 않음';

  @override
  String get pathTrace_someHopsNoLocation => '홉 중 하나 또는 여러 개에 위치 정보가 누락되었습니다!';

  @override
  String get pathTrace_clearTooltip => '경로 지우기';

  @override
  String get losSelectStartEnd => 'LOS(가시선)의 시작 및 종료 노드를 선택하세요.';

  @override
  String losRunFailed(String error) {
    return '가시선 확인 실패: $error';
  }

  @override
  String get losClearAllPoints => '모든 지점 지우기';

  @override
  String get losRunToViewElevationProfile =>
      'LOS(Line of Sight)를 사용하여 고도 프로필을 확인합니다.';

  @override
  String get losMenuTitle => 'LOS 메뉴';

  @override
  String get losMenuSubtitle => '사용자 지정 지점을 추가하려면, 노드를 탭하거나 맵을 길게 눌러 주세요.';

  @override
  String get losShowDisplayNodes => '노드 표시';

  @override
  String get losCustomPoints => '사용자 지정 포인트';

  @override
  String losCustomPointLabel(int index) {
    return '맞춤형 $index';
  }

  @override
  String get losPointA => 'A 지점';

  @override
  String get losPointB => '점 B';

  @override
  String losAntennaA(String value, String unit) {
    return '안테나 A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return '안테나 B: $value $unit';
  }

  @override
  String get losRun => 'LOS 실행';

  @override
  String get losNoElevationData => '고도 정보 없음';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, LOS 확보, 최소 여유 $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, $obstruction $heightUnit에 의해 차단됨';
  }

  @override
  String get losStatusChecking => 'LOS: 확인 중...';

  @override
  String get losStatusNoData => 'LOS: 데이터 없음';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total 확보, $blocked 차단, $unknown 알 수 없음';
  }

  @override
  String get losErrorElevationUnavailable => '샘플 중 하나 이상에 대한 고도 데이터가 없습니다.';

  @override
  String get losErrorInvalidInput => 'LOS 계산에 사용되는 부정확한 지점/고도 데이터.';

  @override
  String get losRenameCustomPoint => '사용자 지정된 지점의 이름을 변경';

  @override
  String get losPointName => '지점 이름';

  @override
  String get losShowPanelTooltip => 'LOS 패널 표시';

  @override
  String get losHidePanelTooltip => 'LOS 패널 숨기기';

  @override
  String get losElevationAttribution => '고도 데이터: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => '라디오 호라이즌';

  @override
  String get losLegendLosBeam => 'LOS 빔';

  @override
  String get losLegendTerrain => '지형';

  @override
  String get losBlockedSpotsTitle => '차단된 공간';

  @override
  String get losBlockedSpotsHint => '차단된 지점을 탭하면 지도에서 강조 표시됩니다.';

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
  String get losSelectedObstructionTitle => '선택된 장애물';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return '$obstruction $heightUnit에 의해 차단됨, A에서 $distanceFromA, B에서 $distanceFromB ($distanceUnit)';
  }

  @override
  String get losFrequencyLabel => '주파수';

  @override
  String get losFrequencyInfoTooltip => '계산 내역 보기';

  @override
  String get losFrequencyDialogTitle => '라디오 수신 가능 범위 계산';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return '$baselineFreq MHz에서 k=$baselineK으로 시작하여, 현재 $frequencyMHz MHz 대역에 맞춰 k-값을 $kFactor(으)로 조정합니다. 이 값이 곡선형 무선 지평선 상한을 정의합니다.';
  }

  @override
  String get contacts_pathTrace => '경로 추적';

  @override
  String get contacts_ping => '핑';

  @override
  String get contacts_repeaterPathTrace => '리피터까지 경로 추적';

  @override
  String get contacts_repeaterPing => '리피터 핑';

  @override
  String get contacts_roomPathTrace => '방 서버로의 경로 추적';

  @override
  String get contacts_roomPing => '방 서버 핑';

  @override
  String get contacts_chatTraceRoute => '경로 추적 경로';

  @override
  String contacts_pathTraceTo(String name) {
    return '$name까지의 경로 추적';
  }

  @override
  String get contacts_clipboardEmpty => '클립보드가 비어 있습니다.';

  @override
  String get contacts_invalidAdvertFormat => '유효하지 않은 연락 정보';

  @override
  String get contacts_contactImported => '연락처를 가져왔습니다.';

  @override
  String get contacts_contactImportFailed => '연락처를 가져오지 못했습니다.';

  @override
  String get discoveredContacts_export => '발견된 연락처 내보내기';

  @override
  String get discoveredContacts_import => '발견된 연락처 가져오기';

  @override
  String discoveredContacts_exported(String path) {
    return '발견된 연락처를 $path(으)로 내보냈습니다.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return '발견된 연락처 내보내기에 실패했습니다: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '발견된 연락처 $count개를 가져왔습니다.';
  }

  @override
  String get discoveredContacts_importNoContacts => '가져오기 파일에서 연락처를 찾을 수 없습니다.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return '가져옴: $imported개, 건너뜀(이미 등록됨): $skipped개, 읽을 수 없는 항목: $invalid개.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      '이 파일은 발견된 연락처 내보내기 파일이 아닙니다.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return '가져오기 파일이 너무 큽니다(최대 ${maxMb}MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return '발견된 연락처 가져오기에 실패했습니다: $error';
  }

  @override
  String get contacts_zeroHopAdvert => '제로 홉 애드버트';

  @override
  String get contacts_floodAdvert => '플러드 애드버트';

  @override
  String get contacts_copyAdvertToClipboard => '내 링크 «meshcore://» 복사';

  @override
  String get contacts_addContactFromClipboard =>
      '클립보드의 «meshcore://» 링크로 연락처 추가';

  @override
  String get contacts_scanQrCode => 'QR 코드 스캔';

  @override
  String get contacts_scanQrInstructions => '카메라를 MeshCore 연락처 QR 코드에 비추세요';

  @override
  String get contacts_qrFromGallery => '갤러리에서 QR 스캔';

  @override
  String get contacts_noQrCodeFound => '선택한 이미지에서 QR 코드를 찾을 수 없습니다.';

  @override
  String get contacts_qrGalleryFailed => '갤러리를 열 수 없습니다.';

  @override
  String get contacts_ShareContact => '연락처를 클립보드에 복사';

  @override
  String get contacts_ShareContactZeroHop => '애드버트로 연락처 공유';

  @override
  String get contacts_zeroHopContactAdvertSent => '애드버트로 연락처를 보냈습니다.';

  @override
  String get contacts_zeroHopContactAdvertFailed => '연락처 전송에 실패했습니다.';

  @override
  String get contacts_contactAdvertCopied => '애드버트가 클립보드에 복사되었습니다.';

  @override
  String get contacts_contactAdvertCopyFailed => '애드버트를 클립보드에 복사하는 데 실패했습니다.';

  @override
  String get notification_activityTitle => 'MeshCore 활동';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지',
      one: '메시지',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '채널 메시지',
      one: '채널 메시지',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 노드',
      one: '새 노드',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return '새로운 $contactType 발견';
  }

  @override
  String get notification_receivedNewMessage => '새로운 메시지를 받았습니다';

  @override
  String get notification_sharedLocation => '위치를 공유했습니다';

  @override
  String notification_sharedLocationNamed(String label) {
    return '위치를 공유했습니다: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return '$emoji로 반응했습니다';
  }

  @override
  String get notification_sentGif => 'GIF를 보냈습니다';

  @override
  String get notification_sentImage => '이미지를 보냈습니다';

  @override
  String get notification_actionReply => '답장';

  @override
  String get notification_actionMarkRead => '읽음으로 표시';

  @override
  String get notification_actionMuteChannel => '채널 음소거';

  @override
  String get notification_replyHint => '메시지';

  @override
  String get notification_you => '나';

  @override
  String get notification_replyFailedTitle => '답장 전송 안 됨';

  @override
  String get notification_replyNotConnected =>
      '라디오에 연결되어 있지 않습니다. MeshCore Open에서 다시 연결한 뒤 답장을 다시 보내세요.';

  @override
  String get notification_replyTooLong =>
      '답장이 너무 길어 알림으로 전송할 수 없습니다. 대신 MeshCore Open에서 보내세요.';

  @override
  String get notification_replyUnavailable => '이 대화는 연결된 라디오에 더 이상 없습니다.';

  @override
  String get notification_replySendFailed =>
      '답장이 전송되지 않았을 수 있습니다. MeshCore Open에서 확인한 뒤 다시 시도하세요.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open이 실행 중이 아닙니다. 앱을 연 뒤 답장을 다시 보내세요.';

  @override
  String get settings_gpxExportRepeaters => '리피터/방 서버를 GPX로 내보내기';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      '위치 정보가 있는 리피터/방 서버를 GPX 파일로 내보냅니다.';

  @override
  String get settings_gpxExportContacts => '컴패니언을 GPX로 내보내기';

  @override
  String get settings_gpxExportContactsSubtitle =>
      '위치 정보가 있는 컴패니언을 GPX 파일로 내보냅니다.';

  @override
  String get settings_gpxExportAll => '모든 연락처를 GPX 형식으로 내보내기';

  @override
  String get settings_gpxExportAllSubtitle =>
      '위치 정보가 있는 모든 연락처를 GPX 파일로 내보냅니다.';

  @override
  String get settings_gpxExportSuccess => 'GPX 파일이 성공적으로 내보내졌습니다.';

  @override
  String get settings_gpxExportNoContacts => '내보낼 연락처가 없습니다.';

  @override
  String get settings_gpxExportNotAvailable => '귀하의 장치/운영체제에서는 지원되지 않습니다.';

  @override
  String get settings_gpxExportError => '데이터 내보내기 과정에서 오류가 발생했습니다.';

  @override
  String get settings_gpxExportRepeatersRoom => '리피터 및 방 서버 위치';

  @override
  String get settings_gpxExportChat => '컴패니언 위치';

  @override
  String get settings_gpxExportAllContacts => '모든 연락처 위치';

  @override
  String get settings_gpxExportShareText => 'meshcore-open에서 추출한 지도 데이터';

  @override
  String get settings_gpxExportShareSubject => 'meshcore-open GPX 지도 데이터 내보내기';

  @override
  String get snrIndicator_nearByRepeaters => '주변의 중계기';

  @override
  String get snrIndicator_lastSeen => '마지막 확인';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      '이 라디오가 직접 들은 리피터입니다. 가장 최근에 들은 순으로 표시됩니다.';

  @override
  String get snrIndicator_unknownRepeater => '알 수 없는 리피터';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      '이 리피터는 아직 연락처에 없습니다. 무전기가 알림 패킷을 수신하면 이름, 위치 및 옵션이 표시됩니다.';

  @override
  String get contactsSettings_title => '연락처 설정';

  @override
  String get contactsSettings_autoAddTitle => '자동 검색';

  @override
  String get contactsSettings_otherTitle => '다른 연락 관련 설정';

  @override
  String get contactsSettings_autoAddUsersTitle => '자동으로 사용자 추가';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      '컴패니언이 발견된 사용자를 자동으로 추가하도록 허용합니다.';

  @override
  String get contactsSettings_autoAddRepeatersTitle => '자동으로 중계기 추가';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      '컴패니언이 발견된 리피터를 자동으로 추가하도록 허용합니다.';

  @override
  String get contactsSettings_autoAddRoomServersTitle => '자동으로 방 서버 추가';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      '컴패니언이 발견된 방 서버를 자동으로 추가하도록 허용합니다.';

  @override
  String get contactsSettings_autoAddSensorsTitle => '자동으로 센서 추가';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      '컴패니언이 발견된 센서를 자동으로 추가하도록 허용합니다.';

  @override
  String get contactsSettings_overwriteOldestTitle => '가장 오래된 것을 덮어쓰기';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      '연락처 목록이 가득 차면 즐겨찾기에 없는 가장 오래된 연락처가 대체됩니다.';

  @override
  String get discoveredContacts_Title => '발견된 연락처 추가';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle => '발견된 연락처 삭제';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return '활성화하면 발견된 연락처 목록이 $limit개의 한도에 도달했을 때 가장 오래된 발견된 연락처를 삭제합니다.';
  }

  @override
  String get discoveredContacts_noMatching => '일치하는 연락처가 없습니다.';

  @override
  String get discoveredContacts_searchHint => '발견된 연락처 검색';

  @override
  String get discoveredContacts_contactAdded => '연락처가 추가되었습니다';

  @override
  String get discoveredContacts_addContact => '연락처 추가';

  @override
  String get discoveredContacts_copyContact => '연락처를 클립보드에 복사';

  @override
  String get discoveredContacts_deleteContact => '발견된 연락처 삭제';

  @override
  String get discoveredContacts_deleteContactAll => '발견된 모든 연락처 삭제';

  @override
  String get discoveredContacts_discoverDevices => '장치 검색';

  @override
  String get discoveredContacts_requestName => '이름 요청';

  @override
  String get discoveredContacts_nameRequestFailed => '리피터 이름을 요청하지 못했습니다';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return '장치를 검색하지 못했습니다: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      '정말로 모든 검색된 연락처를 삭제하시겠습니까?';

  @override
  String get discoveredContacts_scan => '근처 노드 스캔';

  @override
  String get discoveredContacts_scanTitle => '근처 노드';

  @override
  String get discoveredContacts_scanExplanation =>
      '직접 전파가 닿는 범위의 노드에게 응답을 요청합니다. 리피터와 센서가 응답합니다. 룸 서버와 컴패니언은 보통 응답하지 않습니다.';

  @override
  String get discoveredContacts_scanning => '스캔 중…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '노드 $count개 발견',
      one: '노드 1개 발견',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      '응답한 노드가 없습니다. 리피터는 응답 횟수를 제한하므로 1분 후에 다시 시도하세요.';

  @override
  String get discoveredContacts_scanAgain => '다시 스캔';

  @override
  String get discoveredContacts_scanFailed => '스캔 요청을 보내지 못했습니다.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return '신호 $snr dB · 상대방 수신 $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => '이미 연락처에 있음';

  @override
  String get discoveredContacts_scanNameLater => '다음 어드버트 후에 이름이 표시됩니다';

  @override
  String get chat_sendCooldown => '다시 보내기 전에 잠시 기다려 주시기 바랍니다.';

  @override
  String get appSettings_jumpToOldestUnread => '가장 오래된, 아직 읽지 않은 항목으로 이동';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      '읽지 않은 메시지가 있는 채팅을 열 때, 최신 메시지가 아닌 첫 번째 읽지 않은 메시지로 스크롤합니다.';

  @override
  String get appSettings_languageHu => '헝가리어';

  @override
  String get appSettings_languageJa => '일본어';

  @override
  String get appSettings_languageKo => '한국어';

  @override
  String get radioStats_tooltip => '라디오 및 메시 통계';

  @override
  String get radioStats_screenTitle => '라디오 통계';

  @override
  String get radioStats_sectionSignal => '신호';

  @override
  String get radioStats_sectionAirtime => '무선 전송 시간';

  @override
  String get radioStats_notConnected => '라디오 통계를 보려면 장치에 연결하세요.';

  @override
  String get radioStats_firmwareTooOld =>
      '무선 통계 기능을 사용하려면 컴패니언 펌웨어 v8 이상이 필요합니다.';

  @override
  String get radioStats_waiting => '데이터를 기다리는 중…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return '잡음 수준: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return '마지막 RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return '마지막 SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'TX 무선 전송 시간 (총): $seconds 초';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'RX 사용 시간 (총): $seconds 초';
  }

  @override
  String get radioStats_chartCaption => '최근 샘플의 잡음 수준 (dBm)';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return '잡음 수준: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => '라디오 통계 가져오기…';

  @override
  String get radioStats_settingsTile => '라디오 통계';

  @override
  String get radioStats_settingsSubtitle => '잡음 수준, RSSI, 신호 대 잡음비, 통신 시간';

  @override
  String get translation_title => '번역';

  @override
  String get translation_enableTitle => '번역 기능 활성화';

  @override
  String get translation_enableSubtitle => '수신 메시지를 번역하고, 보내기 전 번역을 허용합니다.';

  @override
  String get translation_composerTitle => '보내기 전에 번역';

  @override
  String get translation_composerSubtitle => '컴포저 번역 아이콘의 기본 상태를 제어합니다.';

  @override
  String get translation_autoIncomingTitle => '메시지 자동 번역';

  @override
  String get translation_autoIncomingSubtitle =>
      '알림과 채팅 또는 채널의 메시지를 자동으로 번역합니다.';

  @override
  String get translation_translateMessage => '메시지 번역';

  @override
  String get translation_targetLanguage => '목표 언어';

  @override
  String get translation_useAppLanguage => '앱 언어 사용';

  @override
  String get translation_downloadedModelLabel => '다운로드한 모델';

  @override
  String get translation_presetModelLabel => '사전에 설정된 Hugging Face 모델';

  @override
  String get translation_manualUrlLabel => '수동 모델 URL';

  @override
  String get translation_downloadModel => '모델 다운로드';

  @override
  String get translation_downloading => '다운로드 중...';

  @override
  String get translation_working => '처리 중...';

  @override
  String get translation_stop => '중지';

  @override
  String get translation_mergingChunks => '다운로드한 파일 조각들을 최종 파일로 병합 중...';

  @override
  String get translation_downloadedModels => '다운로드한 모델';

  @override
  String get translation_deleteModel => '모델 삭제';

  @override
  String get translation_modelDownloaded => '번역 모델이 다운로드되었습니다.';

  @override
  String get translation_downloadStopped => '다운로드 중단됨.';

  @override
  String translation_downloadFailed(String error) {
    return '다운로드 실패: $error';
  }

  @override
  String get translation_enterUrlFirst => '먼저 모델 URL을 입력하세요.';

  @override
  String get scanner_linuxPairingShowPin => 'PIN 보기';

  @override
  String get scanner_linuxPairingHidePin => 'PIN 숨기기';

  @override
  String get scanner_linuxPairingPinTitle => '블루투스 페어링 PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return '$deviceName의 PIN을 입력하세요 (해당하는 경우에만 입력).';
  }

  @override
  String get translation_messageTranslation => '메시지 번역';

  @override
  String get translation_translateBeforeSending => '보내기 전에 번역';

  @override
  String get translation_composerEnabledHint => '메시지는 전송하기 전에 번역될 것입니다.';

  @override
  String get translation_composerDisabledHint => '원래 작성된 언어로 메시지를 보내세요.';

  @override
  String translation_translateTo(String language) {
    return '$language(으)로 번역';
  }

  @override
  String get translation_translationOptions => '번역 옵션';

  @override
  String get translation_systemLanguage => '시스템 언어';

  @override
  String get background_serviceTitle => 'MeshCore 실행 중';

  @override
  String get background_serviceText => '노드 연결 유지 중';

  @override
  String appSettings_translationModelDeleted(String name) {
    return '$name 삭제됨';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return '삭제 실패: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return '채널 업데이트 실패: $error';
  }

  @override
  String get channels_mcmpCompression => 'MCMP 압축';

  @override
  String get channels_mcmpCompressionDescription => 'mesh-compressor 모델 사용';

  @override
  String get channels_copyPath => '메시지 경로 복사';

  @override
  String get channels_copyPathExtended => '메시지 경로 복사(확장)';

  @override
  String get channels_copiedPath => '메시지 경로를 복사했습니다';

  @override
  String get channels_copyPathFailed => '메시지 경로를 복사하지 못했습니다';

  @override
  String get settings_copyMsgPathTitle => '메시지 경로 복사 설정';

  @override
  String get settings_copyMsgPathDscr => '채널 메시지의 경로 정보를 구성하는 템플릿 편집';

  @override
  String get settings_copyMsgPathEditTemplateTitle => '템플릿 편집';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      '치환 템플릿을 사용하세요:\n%hopInd% - 홉 순서\n%hopKey% - 홉 키\n%hopName% - 홉 이름\n%collisionMarker% - 리피터 충돌 표시\n%div% - 구분자(마지막 홉에서는 생략)\n%hops% - 홉 수\n\\n - 줄바꿈';

  @override
  String get settings_copyMsgPathEditFinalTitle => '최종 메시지';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      '사용 가능한 템플릿:\n%senderName% - 보낸 사람 이름\n%path% - 구성된 경로\n%hops% - 홉 수\n\\n - 줄바꿈';

  @override
  String get settings_channelsSendAsBinary => '확장 형식을 바이너리로 전송(채널)';

  @override
  String get settings_dmSendAsBinary => '확장 형식을 바이너리로 전송(개인 메시지)';

  @override
  String get contact_typeChat => '채팅';

  @override
  String get contact_typeRepeater => '리피터';

  @override
  String get contact_typeRoom => '룸';

  @override
  String get contact_typeSensor => '센서';

  @override
  String get contact_typeUnknown => '알 수 없음';

  @override
  String get map_zoomIn => '확대';

  @override
  String get map_zoomOut => '축소';

  @override
  String get map_centerMap => '지도 중앙 맞추기';

  @override
  String get chrome_bluetoothRequiresChromium =>
      '웹 블루투스는 Chromium 기반 브라우저가 필요합니다.';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS로 확인됨';

  @override
  String get pathTrace_legendInferred => '추정된 위치';

  @override
  String get pathMap_viewSingle => '단일';

  @override
  String get pathMap_viewCombined => '결합';

  @override
  String get pathMap_play => '재생';

  @override
  String get pathMap_pause => '일시 정지';

  @override
  String get pathMap_replay => '다시 재생';

  @override
  String get pathMap_stepBack => '이전 홉';

  @override
  String get pathMap_stepForward => '다음 홉';

  @override
  String get pathMap_animationOn => '패킷 애니메이션 표시';

  @override
  String get pathMap_animationOff => '패킷 애니메이션 숨기기';

  @override
  String pathMap_hopOf(int current, int total) {
    return '$current/$total 홉';
  }

  @override
  String pathMap_observedPaths(int count) {
    return '관찰된 경로: $count';
  }

  @override
  String get pathMap_primary => '주 경로';

  @override
  String pathMap_alternate(int index) {
    return '대체 $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 홉',
      one: '1 홉',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => '공유 구간';

  @override
  String get pathMap_legendEstimated => '추정 구간';

  @override
  String pathMap_sharedNodeCount(int count) {
    return '$count개의 경로에서 사용됨';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 홉은 위치가 없어 표시된 경로가 일부입니다',
      one: '1 홉은 위치가 없어 표시된 경로가 일부입니다',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => '모두 보기';

  @override
  String get pathMap_hidePath => '경로 숨기기';

  @override
  String get pathMap_showPath => '경로 표시';

  @override
  String get pathMap_collapsePanel => '패널 접기';

  @override
  String get pathMap_expandPanel => '패널 펼치기';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => '위치 없음';

  @override
  String get pathMap_followPacket => '패킷 고정';

  @override
  String get pathMap_unfollowPacket => '패킷 고정 해제';

  @override
  String get chat_canvas => 'MCOimg 캔버스';

  @override
  String get chat_canvasV4Title => 'MCOimg v4 벡터 캔버스';

  @override
  String get chat_canvasV4SetupTitle => '새 벡터 캔버스';

  @override
  String get chat_canvasV4Grid => '좌표 격자';

  @override
  String get chat_canvasV4GridDescription =>
      '격자가 작을수록 페이로드가 줄고, 클수록 도형 배치가 정밀해집니다.';

  @override
  String get chat_canvasV4Background => '배경';

  @override
  String get chat_canvasV4Transparent => '투명';

  @override
  String get chat_canvasV4Fill => '채우기';

  @override
  String get chat_canvasV4Stroke => '윤곽선';

  @override
  String get chat_canvasV4StrokeWidth => '윤곽선 두께';

  @override
  String get chat_canvasV4Closed => '도형 닫기';

  @override
  String get chat_canvasV4HideFigure => '도형 숨기기';

  @override
  String get chat_canvasV4ShowFigure => '도형 표시';

  @override
  String get chat_canvasV4MoveUp => '위로 이동';

  @override
  String get chat_canvasV4MoveDown => '아래로 이동';

  @override
  String get chat_canvasV4Objects => '도형';

  @override
  String get chat_canvasV4NoObjects => '캔버스에 아직 도형이 없습니다';

  @override
  String get chat_canvasV4Calculate => '최종 이미지 계산';

  @override
  String get chat_canvasV4Redo => '다시 실행';

  @override
  String get chat_canvasV4CanvasSettings => '캔버스 설정';

  @override
  String get chat_canvasV4InvalidSize => '1부터 256까지';

  @override
  String get chat_canvasV4LoadReference => '참조 이미지 불러오기';

  @override
  String get chat_canvasV4HideReference => '참조 이미지 숨기기';

  @override
  String get chat_canvasV4ShowReference => '참조 이미지 표시';

  @override
  String get chat_canvasV4RemoveReference => '참조 이미지 삭제';

  @override
  String get chat_canvasV4ReferenceNotEncoded => '참조 이미지는 페이로드에 포함되지 않습니다';

  @override
  String get chat_canvasV4PaletteFull => '문서에서 이미 64색을 사용하고 있습니다';

  @override
  String chat_canvasV4Payload(int bytes) {
    return '페이로드: $bytes바이트';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return '페이로드가 사용 가능한 크기를 $bytes바이트 초과합니다';
  }

  @override
  String get chat_canvasV4ApplyStyle => '스타일 적용';

  @override
  String get chat_canvasV4WaveHint => '물결의 시작, 끝, 깊이를 지정하세요';

  @override
  String get chat_canvasV4ToolSelect => '선택 및 이동';

  @override
  String get chat_canvasV4ToolDot => '점';

  @override
  String get chat_canvasV4ToolPencil => '연필';

  @override
  String get chat_canvasV4ToolLine => '선';

  @override
  String get chat_canvasV4ToolPolyline => '다중선';

  @override
  String get chat_canvasV4PolylineHint =>
      '윤곽선의 꼭짓점을 찍으세요. 첫 꼭짓점을 누르거나 마무리 방법을 선택하세요.';

  @override
  String get chat_canvasV4FinishOpen => '열린 채로 끝내기';

  @override
  String get chat_canvasV4FinishClosed => '닫기';

  @override
  String get chat_canvasV4ToolRect => '직사각형';

  @override
  String get chat_canvasV4ToolEllipse => '타원';

  @override
  String get chat_canvasV4ToolCircle => '원';

  @override
  String get chat_canvasV4ToolWave => '물결';

  @override
  String get chat_canvasCrop => '자르기/확장';

  @override
  String get chat_canvasResize => '축소/늘이기';

  @override
  String get chat_canvasUnlockSize => '캔버스 크기 잠금 해제';

  @override
  String get chat_canvasFormatVer => '코덱 버전';

  @override
  String get chat_canvasPalette => '팔레트';

  @override
  String get chat_canvasPaletteShow => '팔레트 표시';

  @override
  String get chat_canvasPaletteMode => '팔레트 프로필';

  @override
  String get chat_canvasPaletteDynamic => '동적';

  @override
  String get chat_canvasPaletteDynamicProfile => '동적 팔레트의 기본 세트';

  @override
  String get chat_canvasPaletteDynamicUsed => '실제로 사용된 색상';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      '주의! 동적 팔레트는 신중하게 사용하세요! 주로 그러데이션이 있는 이미지를 위한 것으로, 더 작은 팔레트를 구성하고 같은 기본 팔레트에 속하지 않는 색상을 사용하기 위한 기능입니다. 참고: 기본 팔레트가 작을수록 사용된 색조 정보를 부호화하는 비용이 줄고, 전체 색상 수가 적을수록 캔버스의 각 픽셀 비용이 줄어듭니다.';

  @override
  String get chat_canvasPaletteAlpha => '투명 색상';

  @override
  String get chat_canvasChangeSize => '캔버스 크기 변경';

  @override
  String get chat_canvasTrim => '빈 공간 잘라내기';

  @override
  String get chat_canvasWidth => '너비';

  @override
  String get chat_canvasHeight => '높이';

  @override
  String get chat_canvasGridShow => '격자 표시';

  @override
  String get chat_canvasRulerShow => '눈금자 표시';

  @override
  String get chat_canvasGridColor => '격자 색상';

  @override
  String get chat_canvasSave => '파일로 저장';

  @override
  String get chat_canvasLoad => '파일에서 불러오기';

  @override
  String get chat_formatBold => '굵게';

  @override
  String get chat_formatItalic => '기울임';

  @override
  String get chat_formatUnderline => '밑줄';

  @override
  String get chat_formatStrikethrough => '취소선';

  @override
  String get chat_formatMono => '고정폭';

  @override
  String get chat_formatColor => '글자 색';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return '전송하지 못했습니다 — 페이로드가 $count바이트 초과되었습니다. 디테일 수나 캔버스 크기를 줄이세요.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return '현재 페이로드: $payload';
  }

  @override
  String get chat_canvasActive => '캔버스 표시';

  @override
  String get chat_canvasShowLockBtn => '캔버스 잠금 버튼 표시';

  @override
  String get chat_canvasSendToEdit => '캔버스로 보내기';

  @override
  String get chat_canvasSendToGallery => '갤러리에 저장';

  @override
  String get chat_canvasGalleryShowPNG => '원본 표시(PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Bin으로 표시';

  @override
  String get chat_canvasGalleryRemove => '삭제';

  @override
  String get chat_canvasGalleryRemoveConfirm => '갤러리에서 이미지를 삭제할까요?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'MCOimg 버전: $received, 현재 코덱은 $current까지 지원합니다';
  }

  @override
  String get chat_canvasSaveBinary => '바이너리 파일로 저장';

  @override
  String chat_canvasCannotSend(int count) {
    return '전송하지 못했습니다 — 페이로드가 $count바이트 초과되었습니다. 이미지를 편집한 후 다시 시도하세요.';
  }

  @override
  String get chat_canvasCompressionLevel => '압축 수준';

  @override
  String get chat_canvasCompressionLevelNormal => '보통';

  @override
  String get chat_canvasCompressionLevelHigh => '높음';

  @override
  String get chat_canvasCompressionLevelExtreme => '최대';

  @override
  String get chat_showHops => '홉 표시';

  @override
  String get settings_modSettings => '수정판 설정';

  @override
  String get settings_modSettingsSubtitle =>
      '원본 meshcore_open에 없는 옵션을 모아 놓은 섹션입니다';

  @override
  String get settings_modSettingsGeneral => '일반';

  @override
  String get settings_modSettingsVisual => '표시';

  @override
  String get settings_modSettingsMessaging => '메시지';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => '버전';

  @override
  String get settings_mcmp_useSign => '서명 검증';

  @override
  String get settings_mcmp_signed => '서명 검증 사용';

  @override
  String get settings_mcmp_noSign => '서명 검증 없음';

  @override
  String get settings_mcmp_senderNameCollision => '보낸 사람 이름이 고유하지 않습니다!';

  @override
  String get chat_mcmpSignatureValid => '서명이 유효합니다';

  @override
  String get chat_mcmpSignatureInvalid => '유효하지 않은 서명입니다!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      '서명을 검증할 수 없습니다 — 보낸 사람이 연락처에 없습니다';

  @override
  String get chat_mcmpSignatureTransport => '전송 계층 암호화로 확인됨';

  @override
  String get chat_mcmpManualRecheckSign => '서명 다시 검증';

  @override
  String get chat_mcmpSignatureCheckStatus => '서명 검증';

  @override
  String get chat_mcmpSigningFailed => '메시지에 서명하지 못했습니다';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3 회신 대상';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP 타임스탬프';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'MCMP 타임스탬프가 패킷 타임스탬프와 $time초 차이가 납니다';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return '서명된 MCMP 타임스탬프가 수신 시각과 크게 다릅니다($time초)';
  }

  @override
  String get chat_timestampPacket => '패킷 타임스탬프';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: 형식 버전 배지 표시';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: 부호화 알고리즘 배지 표시';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: 이미지 크기 표시(바이트)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution => 'MCOimg: 해상도 표시';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'LoRa 버전 대신 이미지 원본 표시';

  @override
  String get settings_modSettingsMCOimg_replacementsScale => '채팅에서 원본 크기 조정';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'lottie 대체 이미지 크기 제한';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Nearest Neighbor로 크기 조정';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp => '채팅에서 원본 선명하게';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      '주의! GIF 애니메이션이 비활성화됩니다!';

  @override
  String get settings_modSettingsHideChInd => '채널 번호 숨기기';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      '채널 미리보기에 발신자 이름 표시';

  @override
  String get settings_modSettingsHideRadioStats => '헤더의 무선 통계 숨기기';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'SNR 표시기: 애드버트뿐 아니라 리피터의 모든 응답에 반응';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      '수신 메시지의 인용을 멘션으로 표시';

  @override
  String get settings_modSettingsSimplifiedMentions => '메시지의 멘션을 단순한 형태로 표시';

  @override
  String get settings_modSettingsSharedMsgHistory => '공유 메시지 기록';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      '여러 기기에서 받은 메시지 기록의 통합. 최종 기록은 앱에만 저장됩니다';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => '사용 안 함';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => '채널만';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => '연락처만';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => '모든 채팅';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio => '압축률 표시';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      '노드 이름도 함께 계산';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      '지도의 확대/축소 패널 숨기기';

  @override
  String get settings_modSettingsVisualShowMsgRegion => '메시지의 리전 표시';

  @override
  String channels_messageRegion(String region) {
    return '리전: $region';
  }

  @override
  String get channels_messageRegionUnknown => '알 수 없음';

  @override
  String get channels_messageRegionNotMatchesWithKnown => '일치 없음';

  @override
  String get channels_messageRegionEmpty => '설정되지 않음';

  @override
  String get settings_defaultRegionScope => '노드의 기본 리전';

  @override
  String get settings_defaultRegionScopeChanged => '기본 리전이 변경되었습니다';

  @override
  String get settings_defaultRegionScopeChangeFailed => '리전을 변경하지 못했습니다';

  @override
  String get settings_defaultRegionScopeEmpty => '설정되지 않음';

  @override
  String get settings_defaultRegionScopeWaitForSync => '동기화가 끝날 때까지 기다리세요';

  @override
  String get common_reset => '초기화';

  @override
  String get connection_autoconnect => '자동 연결';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return '$time초 동안 재전송이 확인되지 않았습니다.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      '이 초 안에 재전송이 확인되지 않으면 메시지를 미전송으로 표시:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      '주의! 노드 펌웨어의 구조상 약 133바이트를 넘는 채널 메시지는 물리적으로 확인 응답을 받을 수 없어 항상 실패로 표시됩니다! 이 옵션은 앱 설정의 페이로드 제한과 함께 사용하세요!';

  @override
  String get settings_selfTelemetryShow => '센서 보기';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      '읽지 않은 메시지 기준으로 채널 정렬';

  @override
  String get settings_modSettingsMessagingBackgroundTCP => '백그라운드에서 TCP 연결 유지';

  @override
  String get settings_modSettingsDPIchange => 'DPI 조정';

  @override
  String get settings_modSettingsDPIchangeToIcons => '아이콘에도 적용';

  @override
  String get settings_modSettingsMonochromeSenderNames => '단색 보낸 사람 이름';

  @override
  String get chat_MCOimgOpenGallery => 'MCOimg 갤러리 열기';

  @override
  String get chat_additionalActions => '작업 메뉴';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => '일반';

  @override
  String get mcogallery_addPack => '팩 추가';

  @override
  String get mcogallery_removePack => '팩 삭제';

  @override
  String mcogallery_removePackConfirm(String name) {
    return '「$name」 팩 삭제를 확인하세요';
  }

  @override
  String get mcogallery_addGroup => '그룹 추가';

  @override
  String get mcogallery_removeGroup => '그룹 삭제';

  @override
  String get mcogallery_showLora => 'LoRa 버전 표시';

  @override
  String get mcogallery_showPacked => '개선된 버전 표시';

  @override
  String get chat_sendSelfContact => '내 연락처 보내기';

  @override
  String get chat_sendContact => '연락처 공유';

  @override
  String get chat_addContact => '연락처 추가';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact => '연락처가 이미 있습니다. 바꿀까요?';

  @override
  String get contacts_addContactByPubkey => '키로 연락처 추가';

  @override
  String get contacts_addContactByPubkey_contactType => '연락처 유형';

  @override
  String get chat_contactIsYou => '본인의 연락처입니다';

  @override
  String chat_contactType(String contacttype) {
    return '연락처 유형: $contacttype';
  }

  @override
  String get chat_contactTypeNode => '노드';

  @override
  String get chat_contactTypeRepeater => '리피터';

  @override
  String get chat_contactTypeRoom => '룸 서버';

  @override
  String get chat_contactTypeSensor => '센서';

  @override
  String get chat_myLocation => '내 위치 보내기';

  @override
  String get chat_locationFromMap => '지도에서 좌표 보내기';

  @override
  String get settings_modSettingsRoomServer => '룸 서버 및 연락처';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      '기록이 있는 서버를 채널과 같은 화면에 표시';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      '기록이 있는 연락처를 채널과 같은 화면에 표시';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      '기존 드래그 앤 드롭 동작 유지: 채널 순서를 바꾸면 노드의 순서도 바뀌며, 연락처나 서버는 정렬할 수 없습니다';

  @override
  String get settings_modSettingsMapAndLocation => '지도 및 위치';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation => '지도를 열 때 항상 위치 요청';

  @override
  String get settings_modSettingsExactQuote => '일반 메시지에 정확한 인용 사용';

  @override
  String get settings_modSettingsExactQuoteLimit => '인용을 만들기 위한 바이트 한도';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      '기본 한도는 30입니다. 한도 외에, 이 기능을 지원하지 않는 클라이언트를 위한 인용 표기로 5바이트가 더 추가됩니다';

  @override
  String get settings_appSettingsCustomChemistry => '사용자 지정';

  @override
  String get map_clearDiscoveredContactsCache => '노드 로컬 캐시 지우기';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      '발견된 연락처 캐시를 지우시겠습니까? 노드 자체의 연락처에는 영향을 주지 않습니다.';

  @override
  String get snrIndicator_v2_nearByRepeaters => '리피터 활동';

  @override
  String get app_connectionLostReconnect => '노드와의 연결이 끊어졌습니다. 다시 연결하는 중...';

  @override
  String get app_connectionLostReconnected => '노드와의 연결이 복구되었습니다';

  @override
  String get app_connectionLostBreaked => '노드와의 연결이 끊어졌습니다';

  @override
  String get contacts_batchOperations => '일괄 작업';

  @override
  String get contacts_batchOperations_notSelected => '처리할 연락처를 선택하지 않았습니다!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      '선택한 연락처를 노드 메모리에서 삭제할까요?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess => '선택한 연락처를 삭제했습니다';

  @override
  String get contacts_batchOperations_removeFail =>
      '연락처를 삭제하지 못했습니다 — 목록을 다시 확인하세요';

  @override
  String get contacts_batchOperations_commonSuccess => '작업이 완료되었습니다';

  @override
  String get contacts_batchOperations_commonFail => '작업을 완료하지 못했습니다';

  @override
  String get contacts_batchOperations_selectFiltered => '필터된 항목 선택';

  @override
  String get chat_searchMessages => '메시지 검색';

  @override
  String get chat_searchMessages_placeholder => '3자 이상, 대소문자 구분 없음';

  @override
  String get chat_searchMessages_results => '검색 결과';

  @override
  String chat_searchMessages_results_found(int count) {
    return '$count개의 메시지를 찾았습니다';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return '채널 $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return '룸 $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return '$name와의 대화';
  }

  @override
  String get app_offline => '오프라인';

  @override
  String get app_offline_unableToMessage =>
      '오프라인 모드에서는 메시지를 보내거나 다른 작업을 할 수 없습니다';

  @override
  String get app_offline_sharedMode => '통합 기록';

  @override
  String get settings_infoHardware => '하드웨어';

  @override
  String get appSettings_batteryLipoHv => '리포 HV (3.0-4.35V)';

  @override
  String get chat_sendImage => '이미지 보내기';

  @override
  String get chat_imagePickFailed => '그 이미지를 열 수 없었어요.';

  @override
  String get imageMessages_enableTitle => '이미지 메시지 활성화';

  @override
  String get imageMessages_enableSubtitle =>
      '메시를 통해 이미지를 전송하세요. 일회성 이미지 모델 다운로드가 필요합니다.';

  @override
  String get imageMessages_modelSectionTitle => '이미지 모델';

  @override
  String get imageMessages_downloadModel => '다운로드';

  @override
  String get imageMessages_cancelDownload => '취소';

  @override
  String get imageMessages_removeModel => '모델 제거';

  @override
  String get imageMessages_modelReady => '준비 완료';

  @override
  String get imageMessages_modelNotPublished =>
      '아직 공개되지 않았습니다 — 이 빌드로는 다운로드할 수 없습니다.';

  @override
  String get imageMessages_downloadFailed => '이미지 모델을 다운로드할 수 없었습니다.';

  @override
  String get imageMessages_autoProcessTitle => '이미지 자동 처리';

  @override
  String get imageMessages_autoProcessSubtitle =>
      '이미지가 도착하는 즉시 재구성합니다. 매번 약 1초 동안 약 2GB의 메모리를 사용합니다. 끄면 탭하여 재구성합니다.';

  @override
  String get imageSend_title => '이미지 보내기';

  @override
  String get imageSend_cropNote => '512 × 512로 크기가 조정되었으며, 종횡비는 유지되지 않았습니다.';

  @override
  String imageSend_lossyNote(int bytes) {
    return '약 $bytes바이트로 압축됩니다. 수신 측 모델이 복원하므로 세부 내용이 달라집니다.';
  }

  @override
  String get imageSend_viewOriginal => '원본';

  @override
  String get imageSend_viewReconstruction => '수신자가 보는 화면';

  @override
  String get imageSend_reconstructionUnavailable =>
      '이 장치에서는 복원 결과를 미리 볼 수 없습니다.';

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
      '이미지 모델이 아직 다운로드되지 않았습니다. 설정에서 다운로드하면 이미지를 보낼 수 있습니다.';

  @override
  String get imageSend_originalSize => '원본';

  @override
  String get imageSend_onAirSize => '전송량';

  @override
  String get imageSend_quality => '품질';

  @override
  String get imageSend_qualityStandard => '표준';

  @override
  String get imageSend_qualityHigh => '높음';

  @override
  String get imageSend_packetsLabel => '패킷';

  @override
  String get imageSend_airtimeLabel => '전송 시간';

  @override
  String get imageSend_sizeLabel => '페이로드';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '패킷',
      one: '패킷',
    );
    return '$count $_temp0';
  }

  @override
  String imageSend_range(String min, String max) {
    return '$min~$max';
  }

  @override
  String get imageSend_unknownValue => '—';

  @override
  String get imageSend_radioUnknownTitle => '라디오 설정 정보 없음';

  @override
  String get imageSend_radioUnknownBody => '전송 시간을 계산할 수 있도록 기기에 연결하세요.';

  @override
  String get imageSend_longSendTitle => '긴 전송';

  @override
  String imageSend_longSendBody(String duration) {
    return '약 $duration 동안 채널을 점유합니다.';
  }

  @override
  String get imageSend_floodNote =>
      '플러딩 라우팅: 범위 내의 모든 리피터가 각 패킷을 재전송하므로, 채널이 이보다 더 오래 점유 상태를 유지합니다.';

  @override
  String get imageSend_parityTitle => '복구 패킷 추가';

  @override
  String get imageSend_paritySubtitle =>
      '추가 한 개의 패킷입니다. 그룹 메시지는 확인되지 않으므로, 하나의 패킷이 손실되었을 경우 수신자가 이미지를 다시 구성할 수 있습니다.';

  @override
  String get imageSend_send => '보내기';

  @override
  String get imageSend_cancel => '취소';

  @override
  String get imageSend_encodeFailed => '이 이미지는 인코딩할 수 없습니다.';

  @override
  String get imageSend_codecDownloading => '이미지 모델이 아직 다운로드 중입니다.';

  @override
  String get imageSend_codecUnavailable => '이 기기에서는 이미지 전송이 불가능합니다.';

  @override
  String get imageSend_codecDisabled => '설정에서 이미지 메시지가 꺼져 있습니다.';

  @override
  String get imageSend_deviceUnsupported =>
      '이 라디오는 이미지 패킷을 전송할 수 없습니다. 컴패니언 펌웨어 v1.15.0 이상을 실행하는 장치를 연결해 주세요.';

  @override
  String get imageSend_directMessagesUnsupported =>
      '이미지는 그룹 데이터로 전송되므로, 직접 메시지가 아닌 채널로만 보낼 수 있습니다.';

  @override
  String get imageSend_tooLarge => '그 이미지는 메시 형식이 허용하는 것보다 더 많은 패킷으로 인코딩되었습니다.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '패킷',
      one: '패킷',
    );
    return '이미지가 $count $_temp0로 전송되었습니다.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return '이미지를 보낼 수 없습니다: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return '이미지 전송 — 패킷 $sent/$total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return '노드 $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$total개 패킷 중 $received개';
  }

  @override
  String get receivedImage_queued => '해독을 기다리는 중입니다.';

  @override
  String get receivedImage_tapToDecode => '해독하려면 탭을 누르세요.';

  @override
  String get receivedImage_decoding => '재구성 중… 약 1초';

  @override
  String receivedImage_incomplete(int received, int total) {
    return '이미지 불완전 — $total개 중 $received개 패킷 수신됨';
  }

  @override
  String get receivedImage_corrupt => '이미지는 재구성될 수 없습니다.';

  @override
  String get receivedImage_decoderMissing => '이미지 수신됨 — 이미지 디코딩이 꺼져 있습니다';

  @override
  String get receivedImage_evicted => '이미지가 더 이상 저장되어 있지 않습니다.';

  @override
  String get receivedImage_retry => '다시 시도해 보세요';

  @override
  String get receivedImage_decodeAgain => '다시 디코딩';

  @override
  String get receivedImage_openSettings => '설정';

  @override
  String get receivedImage_tapToProcess => '처리하려면 탭을 누르세요.';

  @override
  String get receivedImage_save => '이미지 저장';

  @override
  String receivedImage_shareCaption(int bytes) {
    return '$bytes바이트에서 AI로 복원함. 세부 디테일은 전송된 것이 아니라 생성된 것입니다.';
  }

  @override
  String get receivedImage_packetInfo => '패킷 정보';

  @override
  String get receivedImage_parityRecovered => '패킷 1개를 복구 패킷에서 재구성했습니다.';

  @override
  String receivedImage_decodeTime(int ms) {
    return '$ms밀리초에 재구성됨';
  }

  @override
  String get receivedImage_saveFailed => '이미지를 저장할 수 없습니다';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: '패킷',
      one: '패킷',
    );
    return '$bytes 바이트 · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds 초';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String get map_copyCoordsFromMap => '좌표 복사';

  @override
  String get map_coordsCopied => '좌표가 복사되었습니다';

  @override
  String get appSettings_yandexApiKey => 'Yandex Tiles API 키';

  @override
  String get appSettings_yandexApiKeyMissing =>
      '설정되지 않음 — OpenStreetMap이 표시됩니다';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Yandex 개발자 대시보드에서 발급받은 본인의 키를 입력하세요. Tiles API 무료 등급은 초당 최대 30회 요청을 허용합니다. 지도 데이터 © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Yandex 서명 시크릿';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      '설정되지 않음 — 요청이 서명 없이 전송됩니다';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      '선택 사항입니다. Yandex 콘솔에서 키에 연결한 서명 시크릿을 붙여넣으세요. 서명 모드가 선택 사항이면 서명 없는 요청도 통과합니다.';

  @override
  String get appSettings_yandexTileScale => 'Yandex 타일 해상도';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return '현재: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      '값이 클수록 같은 타일을 더 큰 픽셀 크기로 요청합니다. 고밀도 화면에서 선명하지만 트래픽과 캐시 용량이 늘어납니다.';

  @override
  String get settings_aboutYandexMapsTerms =>
      '지도 타일 제공: Yandex Maps. 이용 약관: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => '마커 표시 대상...';

  @override
  String get map_markerStyleTitle => '마커 스타일';

  @override
  String get map_markerStyleColor => '채우기 색상';

  @override
  String get map_markerStyleIcon => '아이콘';

  @override
  String get map_removeMarkerForEveryone => '모두에게서 제거';

  @override
  String get chat_poiRemoved => '관심 지점 삭제됨';

  @override
  String get chat_blockSender => '발신자 차단';

  @override
  String get chat_unblockSender => '차단 해제';

  @override
  String get chat_senderBlocked => '발신자가 차단됨';

  @override
  String get chat_blockedSenders => '차단된 발신자';

  @override
  String get chat_blockedSendersEmpty => '차단된 발신자가 없습니다';

  @override
  String get chat_blockedSendersAllChannels => '모든 채널';

  @override
  String get chat_blockSenderName => '발신자 이름';

  @override
  String get chat_hideBlockedSenderMessages => '메시지 행 숨기기';

  @override
  String get chat_showBlockedSenderMessages => '메시지 행 표시';

  @override
  String get imageSend_previewShowAsReceived => '수신자 화면으로 보기';

  @override
  String get imageSend_previewShowOriginal => '원본 보기';

  @override
  String get imageSend_previewAsReceived => '수신자에게는 이렇게 보입니다';

  @override
  String get imageSend_previewDecodeFailed => '미리 보기를 디코딩하지 못했습니다';

  @override
  String get settings_modSettingsLastHopSignal => '채널에서 마지막 홉의 SNR/RSSI 표시';

  @override
  String get repeater_cliClearNeighbors => '이웃 목록 지우기';

  @override
  String get settings_backgroundPermissions => '백그라운드 실행 권한 다시 요청';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      '배터리 최적화 예외를 확인하고 다시 요청합니다';

  @override
  String get settings_backgroundPermissionsGranted => '권한이 이미 허용되어 있습니다';

  @override
  String get chat_selectSendAction => '전송 작업 선택';

  @override
  String get chat_sendImageLora => 'MeshCore를 통해 이미지 보내기';

  @override
  String get reaction_report => '이모지 리액션';

  @override
  String get messageHistoryMigrationWarningTitle => '메시지 기록이 일부만 이전되었습니다';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return '이전 중에 대화 $histories개와 개별 메시지 $messages개를 복원하지 못했습니다. 나머지 기록은 유지되었습니다.';
  }

  @override
  String get messageHistoryMigrationManage => '저장소 관리';

  @override
  String get settings_modSettingsMessageStorage => '메시지 저장소';

  @override
  String get messageHistoryDatabaseTitle => '데이터베이스 관리';

  @override
  String get messageHistoryDatabaseSubtitle => '메시지 기록의 통계, 복구 및 유지 관리';

  @override
  String get messageHistoryDatabaseOverview => '데이터베이스 상태';

  @override
  String get messageHistoryDatabasePath => '데이터베이스 경로';

  @override
  String get messageHistoryDatabaseFileSize => '파일 크기';

  @override
  String get messageHistoryDatabaseDirectCount => '직접 메시지';

  @override
  String get messageHistoryDatabaseChannelCount => '채널 메시지';

  @override
  String get messageHistoryDatabaseReclaimable => '확보 가능';

  @override
  String get messageHistoryDatabaseQuarantine => '이전 격리 영역';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return '거부된 항목: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => '거부된 항목이 없습니다';

  @override
  String get messageHistoryDatabaseRetry => '복구 다시 시도';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      '현재 파서로 격리 영역을 다시 검사하고 복구된 메시지를 기록으로 되돌립니다.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return '복구됨: $restored개, 남음: $remaining개';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => '진단 정보 내보내기';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      '메시지 본문과 연락처 키가 없는 보고서를 만듭니다.';

  @override
  String get messageHistoryDatabaseRecovery => '복구 데이터 내보내기';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      '거부된 항목만 담은 파일을 만듭니다. 개인적인 대화가 포함될 수 있습니다.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle => '민감한 데이터 내보내기';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      '복구 파일에는 거부된 메시지의 원본 내용과 대화 식별자가 들어 있습니다. 누군가에게 전달하기 전에 내용을 확인하세요.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      '내보낸 뒤 격리 영역을 삭제할까요?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      '복구 파일이 저장되었습니다. 내보낸 거부 데이터를 데이터베이스에서 삭제할까요?';

  @override
  String get messageHistoryDatabaseClearQuarantine => '격리 영역 삭제';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      '거부된 데이터를 복구할 수 없는 방식으로 삭제합니다.';

  @override
  String get messageHistoryDatabaseClearWarningTitle => '거부된 데이터를 삭제할까요?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      '삭제한 뒤에는 격리된 메시지를 복구하거나 내보낼 수 없습니다.';

  @override
  String get messageHistoryDatabaseMaintenance => '유지 관리';

  @override
  String get messageHistoryDatabaseIncrementalVacuum => '사용하지 않는 공간 확보';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      '사용하지 않는 SQLite 페이지를 운영체제에 점진적으로 반환합니다.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      '이 데이터베이스에는 먼저 전체 VACUUM이 필요합니다.';

  @override
  String get messageHistoryDatabaseFullVacuum => 'VACUUM (데이터베이스 완전 재구성)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      '데이터베이스 파일을 완전히 재구성합니다. 시간이 걸리고 추가 여유 공간이 필요할 수 있습니다.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      '데이터베이스를 완전히 재구성할까요?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      '작업이 끝날 때까지 앱을 닫지 마세요. SQLite에는 현재 데이터베이스 크기만큼의 추가 공간이 필요할 수 있습니다.';

  @override
  String get messageHistoryDatabaseCopyPath => '경로 복사';

  @override
  String get messageHistoryDatabasePathCopied => '경로를 복사했습니다';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return '파일을 저장했습니다: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared => '파일을 시스템 공유 메뉴로 전달했습니다';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return '삭제된 항목: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => '작업이 완료되었습니다';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return '작업에 실패했습니다: $error';
  }

  @override
  String get settings_supportDevelopment => '개발 후원하기';

  @override
  String get donate_intro =>
      '방문해 주셔서 감사합니다!\n이 모드가 마음에 드셨다면 후원으로 개발을 지원하실 수 있습니다.';

  @override
  String get donate_tipLinkLabel => '후원 링크:';

  @override
  String get donate_upstreamAuthor =>
      '원본 meshcore_open의 제작자 zjs81의 후원 링크는 여기입니다:';

  @override
  String get chat_canvasV4ToolText => '텍스트';

  @override
  String get chat_canvasV4TextAlignLeft => '왼쪽';

  @override
  String get chat_canvasV4TextAlignCenter => '가운데';

  @override
  String get chat_canvasV4TextAlignRight => '오른쪽';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return '영역 너비: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return '글자 크기: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller => '일반 메시지가 더 작으면 일반 메시지로 전송';

  @override
  String get settings_modSettingsRecoverLongEchoes => '긴 패킷의 반복 복구';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'BLE 프레임 한계로 잘린 우리 채널 메시지의 RX 로그 사본을 인식합니다';

  @override
  String get chat_canvasV4TextSize => '텍스트 크기';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return '알 수 없는 하위 유형의 패킷을 받았습니다($namespace, 하위 유형 $subtype 버전 $version). 앱 업데이트가 필요할 수 있습니다';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return '이 앱이 읽을 수 없는 형식의 패킷을 받았습니다($namespace). 앱 업데이트가 필요할 수 있습니다';
  }

  @override
  String get chat_showWithoutMarkdown => 'Markdown 없이 표시';

  @override
  String get chat_showWithMarkdown => 'Markdown 적용해 표시';

  @override
  String get channels_scanQrInstructions => '카메라를 채널 QR 코드 쪽으로 향하게 하세요';

  @override
  String get channels_invalidQrCode => '채널 QR 코드가 아닙니다';

  @override
  String channels_qrAlreadyAdded(String name) {
    return '채널 \"$name\"은(는) 이미 추가되어 있습니다';
  }

  @override
  String get channels_shareQrHint => 'QR 코드를 스캔하여 채널을 추가하세요.';

  @override
  String get channels_shareSecretKey => '비밀 키';

  @override
  String get channels_shareRegionScope => '채널 지역';

  @override
  String get channels_shareKeyCopied => '비밀 키를 복사했습니다';

  @override
  String get channels_shareLinkCopied => '링크를 복사했습니다';

  @override
  String get channels_shareQrTapToCopy => 'QR 코드를 탭하면 이미지로 복사됩니다.';

  @override
  String get channels_shareQrTapToShare => 'QR 코드를 탭하면 이미지로 저장하거나 공유할 수 있습니다.';

  @override
  String get channels_shareQrImageCopied => 'QR 코드를 이미지로 복사했습니다';

  @override
  String get channels_shareQrImageFailed => 'QR 코드 이미지를 준비하지 못했습니다';

  @override
  String channels_qrUpdateExisting(String name) {
    return '채널 $name이(가) 이미 있습니다. 속성을 업데이트할까요?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery => '경로가 끝나기 전에 개인 메시지 수신';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      '주의! 노드의 개인 키가 앱 메모리로 내보내지며, 노드 대신 앱이 직접 패킷을 복호화합니다.';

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
      '개인 메시지를 더 빨리 받도록 할까요?\n이를 위해 노드의 개인 키를 앱의 RAM으로 가져옵니다.';

  @override
  String get channelPath_incompletePaths => '불완전한 경로';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return '불완전한 경로 $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => '역방향 경로 복사';

  @override
  String get channelPath_invertedPathCopied => '역방향 경로가 복사되었습니다';

  @override
  String get discoveredContacts_alreadyAdded => '노드가 이미 연락처에 추가되어 있습니다';

  @override
  String get chat_floodRegionNode => '노드 리전';

  @override
  String chat_floodRegionNodeWith(String region) {
    return '노드 리전: $region';
  }

  @override
  String get chat_floodRegionNone => '리전 없음';

  @override
  String get chat_stopSending => '전송 중지';

  @override
  String get urlImage_enable => 'URL 이미지 활성화';

  @override
  String get urlImage_possible => 'URL 이미지일 수 있습니다. 설정에서 활성화하세요.';

  @override
  String get settings_radioSettingsNotApplied => '라디오가 이 설정을 적용하지 않았습니다';

  @override
  String get settings_publicKeyCopied => '공개 키가 복사되었습니다';

  @override
  String get channels_noFreeSlots => '모든 채널 슬롯이 사용 중입니다';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => '유효하지 않은 주파수 (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9~30 dBm';

  @override
  String get repeater_recvErrors => '수신 오류';

  @override
  String get room_postsStored => '게시물';

  @override
  String get room_postsPushed => '푸시된 게시물';

  @override
  String get repeater_cliRegionLoadActive =>
      '지역 로드 모드: 한 줄에 지역 이름 하나씩 보내고, 상위 지역 아래에 공백으로 들여씁니다 (플러딩을 허용하려면 이름 뒤에 F를 추가). 각 줄에는 응답이 없습니다. 빈 줄을 보내 완료한 뒤 \"region save\"를 보내면 결과가 저장됩니다.';

  @override
  String get repeater_cliRegionLoadHint => '지역 줄, 또는 완료하려면 비워 두기';

  @override
  String get repeater_cliRegionLoadEnd => '(지역 로드 종료)';

  @override
  String get repeater_cliHelpRegionDef =>
      '하나의 명령으로 지역 체인을 정의합니다. 각 이름은 이전 이름 아래에 추가됩니다. \"name,parent\"를 사용하면 해당 이름을 추가한 뒤 지정한 상위 지역 아래로 이어집니다. 지역 목록으로 응답합니다.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      '지역 범위가 없는 플러딩 패킷을 전달할 때의 최대 홉 수를 설정합니다(0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      '플러드 애드버트를 전달할 때의 최대 홉 수를 설정합니다(0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      '지역 범위가 없는 플러딩 패킷의 최대 홉 수를 표시합니다.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert => '플러드 애드버트의 최대 홉 수를 표시합니다.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'LoRa 프런트엔드 모듈의 RX 게인(LNA)을 전환합니다. 이 기능이 없는 보드는 \"Error: unsupported\"로 응답합니다.';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'LoRa 프런트엔드 모듈의 TX 게인(PA)을 전환합니다. 이 기능이 없는 보드는 \"Error: unsupported\"로 응답합니다.';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'LoRa 프런트엔드 모듈의 RX 게인이 켜져 있는지 표시합니다.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'LoRa 프런트엔드 모듈의 TX 게인이 켜져 있는지 표시합니다.';

  @override
  String get repeater_bridgeNote =>
      'RS232 또는 ESP-NOW 브리지 기능이 포함된 펌웨어에서만 사용할 수 있습니다.';

  @override
  String chat_longMessageRetryNote(int count) {
    return '158바이트 초과 시: 최대 $count회 전송됩니다';
  }

  @override
  String get contacts_notInNodeMemory => '노드 메모리에 추가되지 않음';

  @override
  String get contacts_addToNodeTitle => '노드 메모리에 추가할까요?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return '$contactName은(는) 앱에만 알려져 있습니다. 로그인, 요청, 공유, 메시지를 사용하려면 노드 메모리에 있어야 합니다.';
  }

  @override
  String get contacts_addToNodeFailed => '노드 메모리에 추가하지 못했습니다';

  @override
  String get contacts_addToNodeFull => '노드 메모리가 가득 찼습니다';

  @override
  String get channels_shareCopyLink => '링크 복사';

  @override
  String get dataFolder_inUseTitle => '데이터 폴더가 이미 사용 중입니다';

  @override
  String dataFolder_inUseBody(String path) {
    return '실행 중인 다른 앱 사본이 이 데이터 폴더를 사용하고 있습니다:\n$path\n\n그 사본을 닫은 다음 앱을 다시 시작하세요.';
  }

  @override
  String get dataFolder_unavailableTitle => '데이터 폴더를 사용할 수 없습니다';

  @override
  String dataFolder_unavailableBody(String path) {
    return '앱은 이 폴더에 데이터를 저장하지만 폴더를 만들거나 쓸 수 없습니다:\n$path\n\n쓰기 권한이 있는 폴더로 앱을 옮기세요.';
  }

  @override
  String get dataFolder_missingPath =>
      '--data-dir 매개변수에 폴더가 지정되지 않았습니다. --data-dir=<경로> 형식으로 씁니다.';

  @override
  String get dataFolder_otherFolderHint =>
      '앱 사본을 시작할 때 전용 데이터 폴더를 지정할 수 있습니다: --data-dir=<경로>. 상대 경로는 앱 폴더를 기준으로 합니다.';

  @override
  String dataFolder_details(String error) {
    return '자세한 정보: $error';
  }

  @override
  String get dataTransfer_offerTitle => '이전 설치의 데이터를 찾았습니다';

  @override
  String dataTransfer_offerBody(String target) {
    return '이전에는 앱이 시스템 폴더에 데이터를 저장했습니다. 이 데이터 폴더로 복사할 수 있습니다:\n$target';
  }

  @override
  String get dataTransfer_offerSources => '복사할 위치:';

  @override
  String dataTransfer_offerSize(String size) {
    return '크기: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => '크기: 계산 중…';

  @override
  String get dataTransfer_offerCopiedBefore => '이 데이터는 이미 복사되었습니다:';

  @override
  String get dataTransfer_offerNote =>
      '원래 폴더는 그대로 유지됩니다. 복사하기 전에 실행 중인 다른 앱 사본을 닫으세요.';

  @override
  String get dataTransfer_copy => '복사';

  @override
  String get dataTransfer_startEmpty => '빈 데이터로 시작';

  @override
  String get dataTransfer_progressTitle => '데이터 복사 중';

  @override
  String dataTransfer_progress(String copied, String total) {
    return '$total 중 $copied 복사됨';
  }

  @override
  String get dataTransfer_progressNote => '창을 닫으면 복사가 중단되며, 다음 시작 시 다시 제안됩니다.';

  @override
  String get dataTransfer_failedTitle => '데이터를 복사하지 못했습니다';

  @override
  String get dataTransfer_failedBody =>
      '원래 폴더는 변경되지 않았습니다. 다음 시작 시 복사가 다시 제안됩니다. 그 전에 다른 앱 사본을 닫으세요.';

  @override
  String get dataCleanup_title => '이전 데이터를 삭제할까요?';

  @override
  String get dataCleanup_body =>
      '이전 시작 시 데이터가 이 데이터 폴더로 복사되었습니다. 원본은 아직 시스템 폴더에 있으며, 여기에 모두 있다면 삭제해도 됩니다:';

  @override
  String get dataCleanup_note =>
      '다른 새 앱 사본에는 이 데이터가 더 이상 제안되지 않습니다. 공유 임시 폴더와 \'문서\'에서는 여기로 복사된 파일만 삭제됩니다.';

  @override
  String get dataCleanup_keep => '유지';

  @override
  String get dataCleanup_progress => '이전 데이터 삭제 중…';

  @override
  String dataCleanup_partial(int count) {
    return '일부 이전 폴더를 비우지 못했습니다($count): 실행 중인 다른 앱 사본이 파일을 사용하고 있을 수 있습니다. 다음 시작 시 다시 묻습니다.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest => '작성자의 최신 메시지에도 사용';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      '끄면 작성자의 최신 메시지에 대한 답장에는 멘션만 포함됩니다. 켜면 나와 다른 사람의 최신 메시지가 동기화되지 않아 서로 다른 메시지인 경우도 올바르게 처리됩니다.';

  @override
  String get channelPath_deliveryConfirmedPath => '이 경로로 전달 확인됨';

  @override
  String get channelPath_deliveryPathUnknown =>
      '이 메시지에 대한 전달 확인을 아직 받지 못했거나 경로를 확인하지 못했습니다.';

  @override
  String get channelPath_deliveredDirectly => '리피터 없이 직접 전달됨';

  @override
  String get channelPath_incompletePathsNote =>
      '개인 메시지 패킷에는 전체 경로가 아니라 남은 홉만 들어 있습니다. 각 리피터가 차례로 남은 경로에서 자신을 제거하기 때문입니다.';

  @override
  String get discoveredContacts_previouslyHeard => '이전에 수신된 노드';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return '백그라운드 모드에는 $requirement이(가) 필요합니다. 다음 권한으로 넘어가려면 이 항목을 다시 누르세요.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return '백그라운드 모드가 꺼져 있습니다. 아직 필요한 항목: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications => '알림 권한';

  @override
  String get map_wardriveRequirementLocationServices => '휴대폰 위치 서비스 켜기';

  @override
  String get map_wardriveRequirementLocationAlways => '위치 접근 \'항상 허용\'';

  @override
  String get map_wardriveRequirementBattery => '앱의 배터리 최적화 끄기';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      '백그라운드 활동 허용(배터리 설정에서 제한 없음)';

  @override
  String get settings_modSettingsSenderNameScale => '보낸 사람 이름 크기';

  @override
  String get reviewMode_dialogTitle => '검토 모드로 들어갈까요?';

  @override
  String get reviewMode_dialogBody =>
      '검토 모드는 샘플 연락처, 채널, 메시지가 있는 시뮬레이션 기기에 연결합니다. 실제 기기는 필요하지 않습니다.';

  @override
  String get reviewMode_confirm => '들어가기';

  @override
  String get reviewMode_cancel => '취소';

  @override
  String get reviewMode_banner => '검토 모드 — 시뮬레이션 데이터';

  @override
  String get reviewMode_sendTest => '테스트 메시지 보내기';

  @override
  String get reviewMode_testSent => '잠시 후 테스트 메시지가 도착합니다.';

  @override
  String get reviewMode_exit => '나가기';

  @override
  String reviewMode_connectFailed(Object error) {
    return '검토 모드를 시작할 수 없습니다: $error';
  }

  @override
  String get channels_waitForSync =>
      '채널을 무전기에서 아직 불러오는 중입니다. 동기화가 끝난 후 다시 시도하세요.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return '이름이 너무 깁니다 (최대 $maxBytes바이트).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: 값을 입력하세요';
  }

  @override
  String get losMapDetailTooltip => '지도 상세';

  @override
  String get losUnitsTooltip => '단위';

  @override
  String get losDistance => '거리';

  @override
  String get losClearance => '여유 공간';

  @override
  String get losBlockedBy => '가로막는 대상';

  @override
  String get losObstruction => '장애물';

  @override
  String losDistanceFromA(Object distance) {
    return 'A에서 $distance';
  }

  @override
  String get losWorstBadge => '최악';

  @override
  String losBlockedAmount(Object amount) {
    return '$amount 차단됨';
  }

  @override
  String get losFromA => 'A 기준';

  @override
  String get losFromB => 'B 기준';

  @override
  String get losElevation => '고도';

  @override
  String get losCenterOnMap => '지도 중앙으로';

  @override
  String get losStatusClear => '양호';

  @override
  String get losStatusMarginal => '경계';

  @override
  String get losStatusBlocked => '차단됨';

  @override
  String get losStatusCheckingShort => '확인 중';

  @override
  String get losStatusNoResult => '결과 없음';

  @override
  String get losSelectedPill => '선택됨';

  @override
  String get gif_tapToLoad => '탭하여 GIF 불러오기';

  @override
  String get gif_loadFailedRetry => 'GIF를 불러올 수 없습니다\n탭하여 다시 시도';

  @override
  String get qr_cameraPermissionDenied =>
      '카메라 권한이 거부되었습니다.\n설정에서 카메라 접근을 허용해 주세요.';

  @override
  String get qr_cameraUnsupported => '이 기기는 카메라를 지원하지 않습니다.';

  @override
  String qr_cameraStartFailed(Object details) {
    return '카메라를 시작하지 못했습니다.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return '이미지 모델을 다운로드하지 못했습니다: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => '숨기기: 지도를 벗어날 때까지 숨겨집니다.';

  @override
  String get map_markerRemoveHint => '삭제: 필터 메뉴에서 복원하기 전까지 숨겨진 상태로 유지됩니다.';

  @override
  String get map_markerRemoved => '마커를 삭제했습니다';

  @override
  String get map_restoreRemovedMarkers => '삭제한 마커 복원';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count개 삭제됨';
  }

  @override
  String map_markersRestored(Object count) {
    return '마커 $count개를 복원했습니다';
  }

  @override
  String get map_setLocationConfirmTitle => '내 위치로 설정할까요?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return '노드가 다음 위치를 어드버트합니다:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => '위치 설정';

  @override
  String get map_locationSetSuccess => '노드 위치를 업데이트했습니다';

  @override
  String get map_locationSetFailed => '장치가 새 위치를 확인하지 않았습니다. 다시 시도하세요.';

  @override
  String map_poiClusterTitle(Object count) {
    return '여기에 마커 $count개';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '공유 마커 $count개. 탭하여 목록을 확인하세요.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return '나와 마커 $count개';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return '공유 마커: $label';
  }

  @override
  String map_nodeMarkerSemantics(Object name, Object status, Object type) {
    return '$name, $type, $status';
  }

  @override
  String mapCache_zoomLevel(Object zoom) {
    return '줌 $zoom';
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
    return '다운로드가 취소되었습니다. 타일 $count개를 캐시했습니다.';
  }

  @override
  String get mapCache_tooManyTilesTitle => '영역이 너무 큽니다';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return '이 영역에는 타일 $count개가 필요하며 제한인 $max개를 초과합니다. 더 작은 영역을 선택하거나 최대 줌을 낮추세요.';
  }

  @override
  String get chat_clearChatConfirm => '이 대화의 모든 메시지를 이 기기에서 삭제합니다. 되돌릴 수 없습니다.';

  @override
  String get channels_clearChatConfirm =>
      '받은 이미지를 포함해 이 채널의 모든 메시지를 이 기기에서 삭제합니다. 되돌릴 수 없습니다.';

  @override
  String get channels_timeNow => '지금';

  @override
  String channels_timeMinutes(Object minutes) {
    return '$minutes분';
  }

  @override
  String channels_timeHours(Object hours) {
    return '$hours시간';
  }

  @override
  String channels_timeDays(Object days) {
    return '$days일';
  }

  @override
  String channels_indexChip(Object index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => '알 수 없음';

  @override
  String get pathMap_noSelfGpsFix => '로컬 노드에 GPS 위치가 없습니다';

  @override
  String pathTrace_sendFailed(Object error) {
    return '경로 추적을 보낼 수 없습니다: $error';
  }

  @override
  String get losErrorNoInternet => '고도 데이터에는 인터넷 연결이 필요합니다';

  @override
  String get losResultStale => '오래된 결과: 안테나 높이가 변경되었습니다';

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
  String get telemetry_loading => '텔레메트리 불러오는 중…';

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
  String get settings_notConnectedError => '무전기에 연결되어 있지 않습니다. 연결한 후 다시 시도하세요.';

  @override
  String get settings_requiresConnection => '사용하려면 무전기에 연결하세요';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return '잘못된 TX 출력입니다($min~$max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => '연락처 설정을 저장했습니다';

  @override
  String get settings_batteryToggleHint => '탭하여 퍼센트와 전압 전환';

  @override
  String get settings_publicKeyCopyHint => '공개 키 복사';

  @override
  String get settings_locationClearHelper => '위치를 삭제하려면 두 입력란을 모두 비워 두세요.';

  @override
  String get settings_locationCleared => '위치를 삭제했습니다';

  @override
  String get settings_regionFetchDiscovering => '주변 리피터를 찾는 중…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return '리피터 $current/$total에 요청하는 중…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      '알려진 리피터가 아직 없습니다. 리피터를 연락처로 추가하거나 어드버트를 기다린 후 다시 시도하세요.';

  @override
  String get settings_regionFetchNoneResponded =>
      '응답한 주변 리피터가 없습니다. 리피터에 더 가까이 이동한 후 다시 시도하세요.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => '라우팅';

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
  String get appSettings_imageMessagesSection => '이미지 메시지';

  @override
  String get appSettings_showApiKey => 'API 키 표시';

  @override
  String get appSettings_hideApiKey => 'API 키 숨기기';

  @override
  String get translation_defaultModelName => '모델';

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
  String get repeater_radioDisconnected => '무전기 연결 끊김';

  @override
  String get repeater_radioDisconnectedHint =>
      '명령을 보내거나 새로고침 또는 변경 사항을 저장하려면 무전기에 다시 연결하세요.';

  @override
  String get repeater_cliSend => '명령 보내기';

  @override
  String get repeater_cliCopyTranscript => '기록 복사';

  @override
  String get repeater_cliShareTranscript => '기록 공유';

  @override
  String get repeater_cliTranscriptCopied => '기록을 복사했습니다';

  @override
  String get repeater_cliClearHistoryConfirm => '명령 기록을 지울까요? 되돌릴 수 없습니다.';

  @override
  String get repeater_cliSearchCommands => '명령 검색';

  @override
  String get repeater_cliNoMatchingCommands => '일치하는 명령이 없습니다';

  @override
  String get debugLog_clearConfirm => '모든 로그 항목을 지울까요? 되돌릴 수 없습니다.';

  @override
  String get repeater_unsavedChangesTitle => '저장하지 않은 변경 사항';

  @override
  String get repeater_unsavedChangesMessage => '리피터에 저장되지 않은 변경 사항이 있습니다.';

  @override
  String get repeater_discardChanges => '취소';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: 명령을 보냈습니다. 리피터는 이 명령에 응답하지 않습니다.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $value은(는) 올바르지 않습니다';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'TX 출력 $value이(가) 범위를 벗어났습니다($min~$max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return '개인 키는 정확히 16진수 $length자여야 합니다';
  }

  @override
  String get contacts_advertFailed => '어드버트를 보낼 수 없습니다';

  @override
  String get contacts_manageGroups => '그룹 관리';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return '키 접두사 $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => '연결 대상';

  @override
  String get usbChooseSerialPort => '시리얼 포트 선택';

  @override
  String neighbors_durationSeconds(Object seconds) {
    return '$seconds초';
  }

  @override
  String neighbors_durationMinutes(Object minutes, Object seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String get channels_dataScopeQuestion =>
      '채널 데이터를 이 노드에서만 삭제할까요, 아니면 앱의 모든 노드 통합 기록에서 삭제할까요?';

  @override
  String get channels_dataScopeThisNode => '이 노드';

  @override
  String get channels_dataScopeAllNodes => '모든 노드';

  @override
  String get chat_historyLinkBanner => '같은 이름이지만 다른 키를 가진 연락처의 메시지 기록이 있습니다.';

  @override
  String get chat_historyLinkAttach => '가져오기';

  @override
  String get chat_historyLinkTitle => '기록을 가져올까요?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return '이름이 \"$name\"이고 키가 다른($key) 연락처의 기록을 찾았습니다. 동명이인이 아니라 같은 사람이라고 확신할 때만 이 대화로 가져오세요. 그러면 두 키가 앱에서 하나의 연락처가 됩니다.';
  }

  @override
  String get chat_historyLinked => '기록을 가져왔습니다.';

  @override
  String get scanner_getNodeTitle => '새 노드가 필요하신가요?';

  @override
  String get scanner_getNodeBody =>
      '지갑 크기에 MeshCore 구동, 듀얼 밴드 GPS, 방수, 5일 배터리.';

  @override
  String get scanner_getNodeAction => '여기서 구하기';

  @override
  String get scanner_getNodeDisclosure =>
      '제휴 링크: 구매할 때마다 MeshCore Open을 후원하게 됩니다.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => '네트워크 지도';

  @override
  String get networkMap_uploadTitle => '내 라디오가 수신한 정보 공유';

  @override
  String get networkMap_uploadExplanation =>
      '이 기능을 켜고 라디오가 연결되어 있으면, 앱이 라디오가 수신한 패킷의 요약 정보를 MeshCore Open 네트워크 지도로 보내 어떤 리피터가 있고 서로 어떻게 연결되는지 모두가 볼 수 있게 합니다. 각 패킷의 종류, 경로, 홉 수, 신호 세기, 크기와 함께 리피터 자체 어드버트에 담긴 이름과 대략적인 위치를 보냅니다. 메시지 내용, 누가 누구와 대화하는지, 채널 이름, 연락처, 정확한 위치는 절대 보내지 않습니다. 위치는 약 2km 단위로 반올림되며, 앱 ID는 매일 새로운 무작위 값으로 바뀝니다.';

  @override
  String get networkMap_whatWeCollect => '수집하는 정보';

  @override
  String get networkMap_promptTitle => '네트워크 지도 만들기에 참여하시겠어요?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open은 라디오가 수신한 정보를 map.meshcoreopen.org의 공개 네트워크 지도와 공유하여, 어떤 리피터가 있고 서로 어떻게 연결되는지 모두가 볼 수 있게 할 수 있습니다.\n\n메시지 내용, 누가 누구와 대화하는지, 채널 이름, 연락처, 정확한 위치는 절대 보내지 않습니다. 위치는 약 2km 단위로 반올림됩니다.';

  @override
  String get networkMap_promptSettingsHint =>
      '설정 → 앱 설정 → 네트워크 지도에서 언제든지 변경할 수 있습니다.';

  @override
  String get networkMap_promptAccept => '공유';

  @override
  String get networkMap_promptDecline => '괜찮아요';

  @override
  String get networkMap_statusOff => '꺼짐. 아무것도 전송되지 않습니다.';

  @override
  String get networkMap_statusWaiting => '켜짐. 라디오 연결을 기다리는 중입니다.';

  @override
  String get networkMap_statusNothingSent => '켜짐. 아직 전송한 내용이 없습니다.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return '마지막 전송 $time. 오늘 패킷 $count개.';
  }

  @override
  String get networkMap_sourceLocal => '로컬';

  @override
  String get networkMap_sourceOnline => '온라인';

  @override
  String get networkMap_sourceBoth => '모두';

  @override
  String get networkMap_sourceLocalHint => '무전기가 수신한 노드';

  @override
  String get networkMap_sourceOnlineHint => '온라인 네트워크 지도의 중계기';

  @override
  String get networkMap_sourceBothHint => '무전기의 노드와 온라인 네트워크 지도';

  @override
  String get networkMap_zoomInHint => '온라인 네트워크 지도를 보려면 확대하세요';

  @override
  String get networkMap_loadFailed => '온라인 네트워크 지도를 불러오지 못했습니다';

  @override
  String get networkMap_inYourContacts => '내 연락처에 있음';

  @override
  String get networkMap_status => '상태';

  @override
  String get networkMap_statusActive => '최근 1시간 이내 활동';

  @override
  String get networkMap_statusRecent => '최근 하루 이내 수신';

  @override
  String get networkMap_statusStale => '최근 수신 없음';

  @override
  String get networkMap_confirmed => '확인됨';

  @override
  String get networkMap_singleSource => '단일 출처, 아직 확인되지 않음';

  @override
  String get networkMap_reports => '보고';

  @override
  String get networkMap_locationEstimated => '대략적인 위치, 수신한 노드를 기준으로 추정';

  @override
  String get networkMap_locationAdvertised => '대략적인 위치, 자체 어드버트 기준';

  @override
  String get networkMap_heardByRadio => '내 라디오가 수신함';

  @override
  String get networkMap_inYourArea => '내 주변 지역';

  @override
  String get networkMap_farAway => '멀리 떨어져 있어 관리할 수 없습니다.';

  @override
  String get networkMap_addToContacts => '연락처에 추가';

  @override
  String get networkMap_manage => '관리';

  @override
  String get networkMap_addedToContacts => '연락처에 추가됨';

  @override
  String get networkMap_addFailed => '연락처에 추가하지 못했습니다';

  @override
  String get networkMap_unnamed => '이름 없는 리피터';

  @override
  String get channelPath_sendAttemptsLabel => '전송 시도 횟수';

  @override
  String get settings_modSettingsHideChannelMute => '채널 음소거 스위치 숨기기';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return '재전송 전 대기: $seconds초';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번 시도',
    );
    return '$_temp0 동안 메시에 퍼지지 않았습니다.';
  }

  @override
  String get channels_senderNameLabel => '보낸 사람';

  @override
  String get channels_senderNameDefault => '기본값';

  @override
  String get channels_senderNameTitle => '보낸 사람 이름';

  @override
  String get channels_senderNameBody => '이 채널에서 사용할 이름을 바꿀 수 있습니다.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max바이트';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'MCMP 서명을 사용하는 채널은 노드 이름으로 보냅니다.';

  @override
  String get channels_senderNameNeedsFirmware => '버전 코드 13 이상의 펌웨어가 필요합니다.';

  @override
  String get channels_senderNamePrivateRegion =>
      '리전 키가 리피터에 저장되어 있어 이름을 바꿀 수 없습니다.';

  @override
  String get channels_senderNameResetBySign => '이 채널에 설정한 보낸 사람 이름이 초기화됩니다.';

  @override
  String get powerSaving_title => '절전';

  @override
  String get powerSaving_skipIdleDirectProgressParsing => '전송 중에만 진행 상황 분석';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      '추적 중인 전송이 없을 때는 개인 메시지 전달 진행 상황을 위해 무선 프레임을 분석하지 않습니다. 메시지 수신과 전달 확인은 유지됩니다.';

  @override
  String get powerSaving_cacheChannelKeyHashes => '채널 매개변수 캐시';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      '수신 패킷을 처리할 때 변경되지 않은 채널 키의 계산된 해시를 재사용합니다. 메시지 확인과 복호화는 유지됩니다.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations => '숨겨진 상태 애니메이션 일시 중지';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      '보이는 영역 밖, 다른 화면 아래, 앱이 비활성 상태일 때 전송 점과 깜박이는 표시기를 멈춥니다. 화면에 보이는 표시기는 계속 움직입니다.';

  @override
  String get powerSaving_disableContinuousStatusAnimations => '정적 상태 표시기';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      '전송 점 애니메이션과 상태 표시기의 부드러운 깜박임을 화면에서도 정적 표시기로 바꿉니다. 상태, 반복 횟수, 전송 처리는 유지됩니다.';

  @override
  String get powerSaving_reduceBlePluginLogs => 'Bluetooth 진단 로그 줄이기';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Android, iOS, macOS에서 Bluetooth 진단 출력을 줄입니다. 경고, 오류, 앱의 프레임 로그는 유지됩니다. Windows, Linux, 브라우저에서는 효과가 없습니다.';

  @override
  String get powerSaving_deferBleLogDescriptions => '프레임 로그 설명을 나중에 생성';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      '표시하거나 복사할 때 필요해지면 텍스트 설명을 만듭니다. 프레임 데이터와 기록 시각은 즉시 저장되며, 로그 내용과 개인 데이터 보호는 바뀌지 않습니다.';

  @override
  String get powerSaving_uiNotificationInterval => '화면 업데이트 간격';

  @override
  String get powerSaving_uiNotificationDescription =>
      '이벤트가 연속될 때 일반 업데이트를 묶어서 처리합니다. 간격이 길수록 표시가 덜 즉각적입니다. 패킷과 확인 응답 처리는 지연되지 않으며, 연결 상태 변경은 원래의 50 ms 창을 유지합니다.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => '프로필';

  @override
  String get powerSaving_disabled => '끔';

  @override
  String get powerSaving_balanced => '균형';

  @override
  String get powerSaving_economical => '절약';

  @override
  String get powerSaving_maximum => '최대 절약';

  @override
  String get powerSaving_custom => '사용자 설정';

  @override
  String get powerSaving_hiddenRadioStatsInterval => '숨겨진 화면의 무선 통계 간격';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds초';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      '무선 통계 화면이 다른 화면에 가려졌거나 앱이 비활성 상태일 때 적용됩니다. 보이는 화면은 계속 1초마다 업데이트됩니다. 다른 기능이 더 잦은 업데이트를 요청할 수 있습니다.';

  @override
  String get powerSaving_customDescription =>
      '최솟값은 원래 동작을 유지합니다. 사용자 설정은 기본 프로필과 별도로 저장됩니다.';

  @override
  String get powerSaving_presetDescription =>
      '기본 프로필의 값은 고정되어 있습니다. 개별적으로 바꾸려면 \'사용자 설정\'을 선택하세요.';

  @override
  String get powerSaving_pauseHiddenRadioIndicator => '숨겨진 무선 표시기 폴링 일시 중지';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      '표시기가 숨겨졌거나 다른 화면에 가려졌거나 앱이 비활성 상태이면 표시기를 위한 폴링을 멈춥니다. 메시지 전송과 다른 폴링 사용처는 필요한 업데이트를 유지합니다.';

  @override
  String get powerSaving_batteryInterval => '노드 배터리 조회 간격';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return '앱이 열려 있을 때와 백그라운드에서 적용됩니다. 연결 감시의 무응답 임계값은 $minutes분이며, 간격이 길수록 응답 없는 연결을 늦게 감지합니다. 수동 새로 고침은 계속 사용할 수 있습니다.';
  }

  @override
  String get powerSaving_gpsInterval => '노드 GPS 업데이트 간격';

  @override
  String get powerSaving_gpsDescription =>
      '앱이 열려 있을 때와 백그라운드에서, 노드의 GPS가 켜져 있을 때만 적용됩니다. 간격이 길수록 표시되는 노드 위치가 덜 최신입니다. 휴대폰 GPS와 wardrive는 따로 설정합니다.';

  @override
  String get powerSaving_pauseIdleImageCleanup => '유휴 상태의 이미지 정리 일시 중지';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      '미완성 이미지나 중복을 식별하려고 보관 중인 최근 완성 이미지가 있을 때만 정리를 실행합니다. 누락된 패킷의 대기 시간은 바뀌지 않습니다.';

  @override
  String get powerSaving_pauseHiddenGifs => '숨겨진 GIF 일시 중지';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      '보이는 영역 밖, 다른 화면 아래, 앱이 비활성 상태일 때 GIF 프레임을 멈춥니다. 돌아오면 재생이 다시 시작됩니다(GIF를 직접 일시 중지한 경우 제외).';

  @override
  String get powerSaving_backgroundReconnectInterval => '백그라운드 재연결 간격';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'BLE와 TCP만 해당하며, 처음 6번의 대기(1/2/4/8/16/30초) 이후에 적용됩니다. 앱이 비활성 상태일 때 적용되고, 앱으로 돌아오면 일반 일정으로 돌아갑니다. 대기가 길수록 연결 복구가 늦어질 수 있습니다. 연결에 걸리는 시간은 대기에 더해집니다.';

  @override
  String get powerSaving_cpuSleepAlways => '가능하면 항상 CPU 절전 허용';

  @override
  String get powerSaving_cpuSleepBle => 'BLE 연결 시';

  @override
  String get powerSaving_cpuSleepDescription =>
      '작업 사이에 기기가 절전하도록 허용합니다. 개별 선택은 백그라운드에서 적용되며, 활성화된 모든 시나리오가 절전을 허용해야 합니다. \'항상\' 옵션은 시나리오와 관계없이 적용됩니다.';

  @override
  String get powerSaving_cpuSleepProxy => 'companion 프록시 실행 중';

  @override
  String get powerSaving_cpuSleepTcp => 'TCP 연결 시';

  @override
  String get powerSaving_cpuSleepTitle => 'CPU 절전 (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'wardrive 실행 중';

  @override
  String get powerSaving_cpuSleepUnconditional => '항상, 예외 없이';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      '작업 중에도 앱의 CPU 웨이크 록을 완전히 해제합니다. 기기 절전으로 작업이 지연되거나 중단될 수 있습니다. Android와 다른 구성 요소의 웨이크 록은 바뀌지 않습니다.';

  @override
  String get powerSaving_blePriorityTitle => '노드와의 BLE 연결 모드';

  @override
  String get powerSaving_blePriorityDescription =>
      '노드에 다시 연결한 후 적용됩니다. \'원래 설정\'은 변경을 요청하지 않으며, High는 속도를, Low power는 절전을 우선합니다. 실제 매개변수는 Android와 노드가 결정하며, 절전 모드에서는 통신이 느려질 수 있습니다.';

  @override
  String get powerSaving_bleOriginal => '원래 설정';

  @override
  String get powerSaving_bleBalanced => '균형 (Balanced)';

  @override
  String get powerSaving_bleHigh => '고속 (High)';

  @override
  String get powerSaving_bleLowPower => '절전 (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock => 'TCP용 Wi-Fi 유지 해제';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Tailscale을 포함해 노드와 TCP로 연결된 동안에도 Wi-Fi의 일반 절전을 허용합니다. 화면과 백그라운드에서 즉시 적용되며, 백그라운드 서비스와 CPU 절전 설정은 바뀌지 않습니다. 일부 기기에서는 지연이나 연결 끊김이 생길 수 있습니다.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites => '전달 통계 재작성 줄이기';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      '저장된 전달 통계 중 바뀐 부분만 업데이트합니다. 내용과 순서는 그대로이며, 저장이 추가로 지연되지 않습니다.';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS: 백그라운드 실행';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      '내장된 TCP 백그라운드 유지를 위한 실험적 옵션입니다. \'사용자 설정\'에서 사용할 수 있으며, 원래 값은 현재 동작을 유지합니다. 프레임 및 GPU 보호는 계속 켜져 있습니다.';

  @override
  String get powerSaving_iosImmortalizerFrames => '백그라운드에서 UI 프레임 예약 일시 중지';

  @override
  String get powerSaving_iosImmortalizerHooks => '네이티브 훅 처리 간소화';

  @override
  String get powerSaving_iosImmortalizerMode => '백그라운드 유지 모드';

  @override
  String get powerSaving_iosImmortalizerOriginal => '표준 (훅 및 무음 오디오)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio => '오디오 없음 (실험적)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      '무음 오디오가 없으면 iOS가 앱과 메시지 전달을 일시 중지할 수 있습니다. 오디오 설정은 저장되지만 이 모드에서는 적용되지 않습니다.';

  @override
  String get powerSaving_iosImmortalizerSampleRate => '무음 파일 샘플링 속도';

  @override
  String get powerSaving_iosImmortalizerEightKhz => '원래 설정: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate => '실제 오디오 출력에 맞춤';

  @override
  String get powerSaving_iosImmortalizerBuffer => '선호 오디오 I/O 버퍼';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'iOS에 보내는 요청이며 보장된 하드웨어 길이가 아닙니다. \'시스템\'은 원래 설정을 바꾸지 않습니다. 적용된 값은 진단에서 확인하세요.';

  @override
  String get powerSaving_iosImmortalizerSystem => '시스템 (원래 설정)';

  @override
  String get powerSaving_iosImmortalizerLoop => '무음 루프 길이';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      '원래 설정은 1초입니다. PCM 루프가 길수록 메모리를 더 사용하며, 배터리 절약 효과는 아직 확인되지 않았습니다.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return '노드 CLI: $nodeName';
  }

  @override
  String get companionCli_description => '연결된 노드의 서비스 콘솔';

  @override
  String get companionCli_noNode => '선택된 노드 없음';

  @override
  String get companionCli_localOnly => '명령은 현재 연결된 노드에서만 실행됩니다';

  @override
  String get companionCli_sharedHistory => '노드가 표시된 공통 기록';

  @override
  String get companionCli_empty => '콘솔 기록이 비어 있습니다. ver 명령을 실행해 보세요.';

  @override
  String get companionCli_command => '명령';

  @override
  String get companionCli_send => '명령 실행';

  @override
  String get companionCli_emptyReply => '빈 응답을 받았습니다';

  @override
  String get companionCli_unavailable =>
      '전송하려면 프로토콜 버전 14 이상(MeshCore 1.18+)의 companion 노드가 연결되어 있어야 합니다. 기록은 계속 볼 수 있습니다.';

  @override
  String get companionCli_busy => '현재 명령의 응답을 기다려 주세요.';

  @override
  String get companionCli_invalidCommand =>
      '줄바꿈과 널 바이트가 없는 명령 하나를 UTF-8 기준 2바이트 이상으로 입력하세요.';

  @override
  String get companionCli_tooLong =>
      '명령이 제한을 초과했습니다: UTF-8 기준 최대 172바이트, set radio 매개변수는 최대 131바이트입니다.';

  @override
  String get companionCli_tagExhausted =>
      'CLI 요청 식별자를 모두 사용했습니다. 새로운 안전한 세션을 시작하려면 앱을 다시 시작하세요.';

  @override
  String get companionCli_timeout =>
      '제때 응답이 오지 않았습니다. 명령이 실행되었을 수 있으며, 자동으로 다시 시도하지 않습니다. 연결을 갱신하는 중입니다.';

  @override
  String get companionCli_protocolError => '노드 또는 프록시가 요청을 거부했습니다.';

  @override
  String get companionCli_disconnected =>
      '연결 또는 노드가 바뀌었습니다. 명령 실행은 자동으로 재개되지 않습니다.';

  @override
  String get companionCli_historyError => '콘솔 기록을 읽거나 저장하지 못했습니다.';

  @override
  String get companionCli_sendFailed => '명령 전송을 확인하지 못했습니다. 자동으로 다시 시도하지 않습니다.';

  @override
  String get cliHistory_temporary =>
      '이 브라우저에서는 CLI 기록이 페이지를 새로 고칠 때까지만 유지됩니다. 설정에는 저장되지 않습니다.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      '현재 노드에 대한 이 콘솔의 기록을 지울까요? 다른 노드의 기록은 유지됩니다. 실행 중인 명령은 취소되지 않습니다.';

  @override
  String get companionCli_helpNote =>
      '명령은 연결된 companion 노드에서 실행됩니다. 명령을 눌러 삽입하고 <...> 매개변수를 바꾼 다음 전송을 누르세요. 사용 가능 여부는 펌웨어와 보드에 따라 다릅니다.';

  @override
  String get companionCli_helpGetTimezone => '설정된 UTC 기준 시차를 시간 단위로 표시합니다.';

  @override
  String get companionCli_helpSetTimezone =>
      'UTC 기준 시차를 −12~+14시간 범위에서 설정합니다. 소수 값도 가능합니다.';

  @override
  String get companionCli_helpSetPin =>
      'BLE PIN을 설정합니다. set pin 뒤에 직접 정한 숫자 PIN을 입력하세요.';

  @override
  String get companionCli_helpGetCad => '채널 활동 감지(CAD)가 켜져 있는지 표시합니다.';

  @override
  String get companionCli_helpSetCad => '채널 활동 감지(CAD)를 켜거나 끕니다.';

  @override
  String get companionCli_helpGetRxGain => '무선 칩의 강화된 수신 이득이 켜져 있는지 표시합니다.';

  @override
  String get companionCli_helpSetRxGain =>
      '강화된 수신 이득을 켜거나 끕니다. 무선 드라이버의 지원이 필요합니다.';

  @override
  String get companionCli_helpGetPathHashMode =>
      '플러드 패킷의 경로 해시 길이 모드를 표시합니다: 홉당 0 = 1바이트, 1 = 2바이트, 2 = 3바이트.';

  @override
  String get companionCli_helpSetTx =>
      'LoRa 송신 전력을 dBm 단위로 설정하고 무선 드라이버를 통해 즉시 적용합니다.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      '이 명령은 Wi-Fi 인터페이스를 포함해 빌드한 펌웨어에서만 사용할 수 있습니다. 설정 변경은 재부팅해야 적용됩니다.';

  @override
  String get companionCli_helpGetWifiSsid => '설정된 Wi-Fi 네트워크 이름(SSID)을 표시합니다.';

  @override
  String get companionCli_helpGetWifiPassword =>
      '저장된 Wi-Fi 비밀번호를 일반 텍스트로 표시합니다.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      '설정에서 Wi-Fi가 허용되어 있는지 표시합니다: 0 또는 1.';

  @override
  String get companionCli_helpGetWifiStatus => '노드가 지금 Wi-Fi에 연결되어 있는지 표시합니다.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Wi-Fi에서의 노드 IP 주소 또는 연결되지 않았음을 표시합니다.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Wi-Fi 네트워크 이름을 설정합니다. 재부팅해야 적용됩니다.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Wi-Fi 비밀번호를 설정합니다. 재부팅해야 적용됩니다.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Wi-Fi를 허용(1)하거나 끕니다(0). 재부팅해야 적용됩니다.';

  @override
  String get companionCli_helpClearWifi =>
      '저장된 Wi-Fi 네트워크 이름과 비밀번호를 삭제합니다. 재부팅해야 적용됩니다.';

  @override
  String get companionCli_helpHardwareTitle => '보드별 명령';

  @override
  String get companionCli_helpHardwareNote =>
      'FEM 이득 명령은 보드와 프런트엔드 모듈에 따라 다릅니다. 팬 명령은 T-Beam 1W에서 사용할 수 있습니다.';

  @override
  String get companionCli_helpGetFan =>
      'T-Beam 1W의 팬 모드, 온도, 팬 상태, 냉각 시간을 표시합니다.';

  @override
  String get companionCli_helpSetFan => 'T-Beam 1W의 팬 모드를 설정합니다: 켜짐, 꺼짐 또는 자동.';

  @override
  String get companionCli_helpSetFanLow =>
      '팬의 하한 온도 임계값을 °C 단위로 설정합니다: 0–100, fan.hi보다 낮게.';

  @override
  String get companionCli_helpSetFanHigh =>
      '팬의 상한 온도 임계값을 °C 단위로 설정합니다: fan.lo보다 높게, 최대 120.';

  @override
  String get updates_automaticCheck => 'GitHub에서 업데이트 확인';

  @override
  String get updates_check => '업데이트 확인';

  @override
  String get updates_checking => '업데이트 확인 중…';

  @override
  String get updates_available => '업데이트가 있습니다! 릴리스 페이지 열기…';

  @override
  String get updates_found => '새 버전이 있습니다! 눌러서 릴리스 페이지를 여세요.';

  @override
  String get updates_notFound => '업데이트가 없습니다';

  @override
  String get updates_failed => '업데이트를 확인하지 못했습니다';

  @override
  String get updates_commitUnknown => '지정되지 않음';

  @override
  String get updates_errorMissingCommit => '이 빌드에는 앱 커밋의 전체 SHA가 포함되어 있지 않습니다.';

  @override
  String get updates_errorUnknownCommit => '설치된 빌드의 커밋이 GitHub 저장소에 없습니다.';

  @override
  String get updates_errorDiverged =>
      '설치된 빌드와 릴리스의 이력이 갈라져 어느 쪽이 최신인지 확인할 수 없습니다.';

  @override
  String get updates_errorNetwork => 'GitHub에 연결할 수 없습니다. 인터넷 연결을 확인하세요.';

  @override
  String get updates_errorTimeout => 'GitHub가 제한 시간 내에 응답하지 않았습니다.';

  @override
  String get updates_errorRateLimit =>
      'GitHub가 일시적으로 요청을 제한했습니다. 나중에 다시 시도하세요.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub가 HTTP 오류 $code을(를) 반환했습니다.';
  }

  @override
  String get updates_errorResponse => 'GitHub가 유효하지 않은 릴리스 또는 커밋 정보를 반환했습니다.';

  @override
  String get updates_errorStorage => '업데이트 확인 상태를 저장하지 못했습니다.';

  @override
  String get updates_errorBrowser => '브라우저에서 릴리스 페이지를 열지 못했습니다.';

  @override
  String get notification_lowBatteryTitle => '배터리 부족';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceName 배터리 잔량: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      '무선 설정은 적용되었지만 노드가 새 경로 해시 크기를 확인하지 않았습니다';

  @override
  String get channels_notificationSettings => '알림 설정';

  @override
  String get channels_notifyAll => '모든 메시지';

  @override
  String get channels_notifyMentionsOnly => '언급만';

  @override
  String get channels_notifyNone => '음소거';

  @override
  String channels_notificationModeTooltip(String mode) {
    return '알림: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      '여러 연락처가 이 접두사를 공유합니다. 이름은 추정일 뿐이므로 이 항목에서는 연락처 작업을 사용할 수 없습니다.';

  @override
  String get map_pathTraceAddMoreHint =>
      '노드를 더 탭해 홉을 추가하고, 추적이 돌아오는 방식을 선택한 뒤 경로 추적 실행을 탭하세요.';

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
  String get map_pathTraceModeRoundTrip => '왕복';

  @override
  String get map_pathTraceModeRoundTripHint =>
      '추적이 이 홉들을 거쳐 나갔다가 같은 경로로 돌아옵니다.';

  @override
  String get map_pathTraceModeAsEntered => '입력한 대로';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      '추적이 이 홉들을 그대로 따라갑니다. 나에게 돌아오는 홉은 직접 추가하세요.';

  @override
  String get map_pathTraceViewLast => '마지막 결과 보기';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed => '라디오가 삭제를 확인하지 않았습니다. 연락처가 삭제되지 않았습니다.';

  @override
  String get contacts_removeAutoAddNote =>
      '라디오가 이 연락처 유형을 자동으로 추가하므로 다음에 어드버트를 보내면 다시 추가됩니다. 삭제된 상태로 두려면 연락처 설정에서 자동 추가를 끄세요.';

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
  String get channels_scanQrCodeDesc => 'QR 코드로 채널이나 커뮤니티에 참여합니다.';

  @override
  String get channels_joinChannelTitle => '채널 참여';

  @override
  String channels_joinChannelConfirm(String name) {
    return '\"$name\" 채널을 라디오에 추가할까요?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\"은(는) 이미 라디오에 있습니다';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => '위치 업데이트';

  @override
  String get map_locationUpdated => '위치가 업데이트되었습니다';

  @override
  String map_locationNotShared(String name) {
    return '$name이(가) 위치 없이 응답했습니다';
  }

  @override
  String map_locationRequestFailed(String name) {
    return '$name의 응답이 없습니다';
  }

  @override
  String get repeater_floodMaxAdvert => '광고 플러드 최대 홉 수';

  @override
  String get repeater_floodMaxAdvertHelper =>
      '플러드되는 광고(advert)가 거칠 수 있는 최대 홉 수 (0-64, 기본값 8)';

  @override
  String get repeater_floodMaxUnscoped => '범위 미지정 플러드 최대 홉 수';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      '지역 범위가 없는 플러드의 최대 홉 수 (0-64, 기본값 64). 3과 같은 낮은 값을 지정하면 범위 미지정 트래픽을 로컬에 머물게 합니다.';

  @override
  String get repeater_floodMaxUnscopedUnset => '플러드 최대와 동일';

  @override
  String get repeater_rxDelay => '수신 지연';

  @override
  String get repeater_rxDelayHelper =>
      '약한 신호로 수신한 플러드 패킷을 전달하기 전에 잠시 보류하여, 강한 신호 경로가 먼저 전달되고 중복 전송이 줄어듭니다 (0-20, 0이면 꺼짐).';

  @override
  String get repeater_cad => '채널 활동 감지';

  @override
  String get repeater_cadHelper =>
      '전송 전에 활동을 확인하고 채널이 사용 중이면 대기합니다. 간섭 허용치와 함께 동작합니다.';

  @override
  String get repeater_adcMultiplier => '배터리 전압 보정';

  @override
  String get repeater_adcMultiplierHelper =>
      '배터리 전압 측정값에 곱하는 배수 (0-10). 0이면 보드의 기본값을 사용합니다.';

  @override
  String get repeater_boardSupportNote =>
      '모든 보드가 이 기능을 지원하는 것은 아닙니다. 지원하지 않는 보드는 변경을 거부합니다.';

  @override
  String get repeater_extraSf => '추가 확산 계수';

  @override
  String get repeater_extraSfHelper =>
      '동시에 수신 대기할 확산 계수를 최대 3개까지 쉼표로 구분하여 추가합니다 (예: 9,10). 비워 두면 꺼집니다.';

  @override
  String get repeater_lr2021Only =>
      'LR2021 무전기를 탑재한 리피터 전용입니다. 다른 리피터에는 이 설정이 없으며 변경을 거부합니다.';

  @override
  String get chatBackground_choosePicture => '사진 선택';

  @override
  String get chatBackground_fade => '흐리게';

  @override
  String get chatBackground_none => '없음';

  @override
  String get chatBackground_picture => '사진';

  @override
  String get chatBackground_pictureFailed => '그 사진을 사용할 수 없습니다';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return '내 테마 \"$name\"이(가) 모든 채팅의 배경을 정하고 있습니다. 이 배경을 쓰려면 테마에서 그 설정을 끄세요.';
  }

  @override
  String get chatBackground_thisChatOnly => '이 채팅에만 적용';

  @override
  String get chatBackground_title => '채팅 배경';

  @override
  String get themes_accent => '강조 색';

  @override
  String get themes_accentHelp => '버튼, 강조 표시, 내 말풍선에 쓰입니다';

  @override
  String get themes_background => '배경';

  @override
  String get themes_backgroundHelp => '어두운 배경을 고르면 어두운 테마가 됩니다';

  @override
  String get themes_builtIn => '기본 제공';

  @override
  String get themes_chatBackground => '채팅 배경';

  @override
  String get themes_chatBackgroundEverywhere => '모든 채팅에 사용';

  @override
  String get themes_chatBackgroundEverywhereHelp => '개별 채팅에 정한 배경도 바뀝니다';

  @override
  String get themes_chatBackgroundHelp => '따로 배경이 없는 채팅에 표시됩니다';

  @override
  String get themes_codeCopied => '테마 코드를 복사했습니다';

  @override
  String get themes_copyCode => '테마 코드 복사';

  @override
  String themes_copyName(String name) {
    return '$name 복사본';
  }

  @override
  String get themes_create => '테마 만들기';

  @override
  String get themes_customize => '복사본 꾸미기';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle => '기본 색상, 밝음/어두움 설정을 따릅니다';

  @override
  String themes_deleteConfirm(String name) {
    return '테마 \"$name\"을(를) 삭제할까요?';
  }

  @override
  String get themes_editTitle => '테마 편집';

  @override
  String get themes_exportAll => '내 테마 내보내기';

  @override
  String get themes_exportFailed => '테마를 내보내지 못했습니다';

  @override
  String get themes_exportFile => '파일로 내보내기';

  @override
  String get themes_hexColor => '16진수 색상';

  @override
  String get themes_iconChanged => '변경됨';

  @override
  String get themes_iconPictureFailed => '그 사진을 사용할 수 없습니다';

  @override
  String get themes_iconRepeater => '리피터';

  @override
  String get themes_iconReset => '기본 아이콘 사용';

  @override
  String get themes_iconRoom => '룸';

  @override
  String get themes_iconSend => '보내기 버튼';

  @override
  String get themes_iconSensor => '센서';

  @override
  String get themes_iconUsePicture => '사진 사용';

  @override
  String get themes_icons => '아이콘';

  @override
  String get themes_iconsHelp => '아이콘을 눌러 다른 아이콘이나 내 사진으로 바꾸세요';

  @override
  String get themes_import => '테마 가져오기';

  @override
  String get themes_importFile => '파일에서 가져오기';

  @override
  String get themes_importFileNone => '그 파일에서 테마를 찾지 못했습니다';

  @override
  String themes_importFileResult(int count) {
    return '테마 $count개를 가져왔습니다';
  }

  @override
  String get themes_importHint => '테마 코드를 붙여넣으세요';

  @override
  String get themes_importInvalid => '올바른 테마 코드가 아닙니다';

  @override
  String themes_imported(String name) {
    return '테마 \"$name\"을(를) 추가했습니다';
  }

  @override
  String get themes_lowContrast => '이 배경에서는 강조 색이 잘 보이지 않습니다';

  @override
  String get themes_mapMarkers => '지도 마커';

  @override
  String get themes_mapMarkersHelp => '지도에서 노드와 내 위치 마커를 바꿉니다';

  @override
  String get themes_myThemes => '내 테마';

  @override
  String get themes_myThemesEmpty => '배경과 강조 색을 골라 나만의 테마를 만들어 보세요.';

  @override
  String get themes_name => '이름';

  @override
  String get themes_nameRequired => '테마 이름을 입력하세요';

  @override
  String get themes_newTitle => '새 테마';

  @override
  String get themes_pasteCode => '테마 코드 붙여넣기';

  @override
  String get themes_preview => '미리보기';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => '오늘 밤 메시에 계신 분 있나요?';

  @override
  String get themes_previewOutgoing => '잘 들립니다!';

  @override
  String get themes_previewSwitch => '알림';

  @override
  String get themes_saveAndUse => '저장하고 사용';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => '테마';

  @override
  String get appSettings_holidayAnimations => '명절 메시지 애니메이션';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      '누군가 명절 인사를 보내면 박쥐, 칠면조, 산타, 불꽃놀이가 나타납니다';

  @override
  String get themes_holidays => '명절';

  @override
  String get themes_holidayAutoSwitch => '자동으로 바꾸기';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      '명절 17일 전부터 당일까지 그 명절 테마를 사용합니다';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return '$holiday 테마가 자동으로 켜져 있습니다. 명절이 끝나면 내 테마로 돌아갑니다.';
  }

  @override
  String get themes_holidayAutoAppliedTag => '자동 적용 중';

  @override
  String get holidayGreeting_halloween =>
      '해피 할로윈|즐거운 할로윈|행복한 할로윈|할로윈 축하해|할로윈 잘 보내세요|트릭 오어 트릿|해피 할로윈데이';

  @override
  String get holidayGreeting_thanksgiving =>
      '해피 땡스기빙|즐거운 추수감사절|행복한 추수감사절|추수감사절 잘 보내세요|추수감사절 축하해요|해피 땡스기빙데이';

  @override
  String get holidayGreeting_christmas =>
      '메리 크리스마스|즐거운 성탄절|즐거운 크리스마스|행복한 성탄절|성탄 축하드립니다|메리 크리스마스 되세요|해피 크리스마스|메리 크리스마스 이브';

  @override
  String get holidayGreeting_newYear =>
      '새해 복 많이 받으세요|새해 복 많이 받아|새해 복 많이 받으십시오|새해 복 많이 받아요|해피 뉴 이어|해피 뉴이어|즐거운 새해|행복한 새해';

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
  String get appSettings_languagePtPt => '포르투갈어(포르투갈)';

  @override
  String get receivedImage_syntheticBadge => 'AI 재구성';

  @override
  String appBar_offlineSubtitle(String name) {
    return '오프라인 · $name';
  }

  @override
  String get appBar_offline => '오프라인';

  @override
  String get appBar_reconnecting => '다시 연결 중…';

  @override
  String get connectSheet_title => '무전기 연결';

  @override
  String connectSheet_reconnect(String name) {
    return '$name에 다시 연결';
  }

  @override
  String get connectSheet_chooseRadio => '무전기 선택';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB 또는 TCP';

  @override
  String get connectSheet_stopReconnecting => '재연결 중지';

  @override
  String connectSheet_reconnectFailed(String name) {
    return '$name에 연결할 수 없습니다. 전원이 켜져 있고 가까이 있는지 확인하세요.';
  }

  @override
  String get chat_composerOffline => '메시지를 보내려면 무전기에 연결하세요';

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
  String get chess_menuGames => '체스 게임';

  @override
  String chess_menuGamesCount(int count) {
    return '체스 게임 ($count)';
  }

  @override
  String get chess_sheetTitle => '체스';

  @override
  String get chess_sectionNewGame => '새 게임';

  @override
  String get chess_sectionYourGames => '내 게임';

  @override
  String get chess_sectionInvites => '열린 초대';

  @override
  String get chess_sectionLive => '진행 중인 게임';

  @override
  String get chess_sectionFinished => '종료된 게임';

  @override
  String get chess_newChallenge => '누군가에게 도전';

  @override
  String get chess_newChallengeSubtitle => '이 채널에서 최근 메시지를 보낸 사람 중에서 선택';

  @override
  String get chess_newOpenInvite => '공개 초대 올리기';

  @override
  String get chess_newOpenInviteSubtitle => '이 채널의 누구나 수락할 수 있습니다';

  @override
  String get chess_emptyTitle => '아직 게임이 없습니다';

  @override
  String get chess_emptySubtitle =>
      '누군가에게 도전하거나 공개 초대를 올려 보세요. 채널의 누구나 관전할 수 있습니다.';

  @override
  String chess_vs(String white, String black) {
    return '$white 대 $black';
  }

  @override
  String get chess_unknownPlayer => '알 수 없음';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter님이 $target님에게 도전했습니다';
  }

  @override
  String get chess_rowYourOpenInvite => '내 공개 초대';

  @override
  String chess_rowYourChallenge(String name) {
    return '$name님에게 도전했습니다';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return '$name님과의 게임';
  }

  @override
  String get chess_rowStarting => '게임 시작을 기다리는 중';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return '$number수 · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name님이 게임 상대를 찾고 있습니다';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name님이 도전했습니다';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return '수당 제한 시간: $deadline';
  }

  @override
  String get chess_accept => '수락';

  @override
  String get chess_decline => '거절';

  @override
  String get chess_remove => '제거';

  @override
  String get chess_cancelInvite => '초대 취소';

  @override
  String get chess_cancelInviteTitle => '이 초대를 취소하시겠습니까?';

  @override
  String get chess_sendFailed => '전송하지 못했습니다. 라디오 연결을 확인하세요.';

  @override
  String chess_challengeSent(String name) {
    return '$name님에게 도전을 보냈습니다';
  }

  @override
  String get chess_inviteSent => '공개 초대를 올렸습니다';

  @override
  String get chess_pickOpponent => '도전할 상대';

  @override
  String get chess_noRecentSenders => '이 채널에 최근 메시지를 보낸 사람이 없습니다.';

  @override
  String get chess_deadlineLabel => '수당 제한 시간';

  @override
  String get chess_deadlineNone => '제한 없음';

  @override
  String get chess_deadline15m => '15분';

  @override
  String get chess_deadline1h => '1시간';

  @override
  String get chess_deadline6h => '6시간';

  @override
  String get chess_deadline1d => '1일';

  @override
  String get chess_deadline3d => '3일';

  @override
  String get chess_colourLabel => '내 색';

  @override
  String get chess_colourRandom => '무작위';

  @override
  String get chess_colourWhite => '백';

  @override
  String get chess_colourBlack => '흑';

  @override
  String get chess_sendChallenge => '도전 보내기';

  @override
  String get chess_postInvite => '초대 올리기';

  @override
  String get chess_gameGone => '이 게임은 더 이상 사용할 수 없습니다.';

  @override
  String chess_playerYou(String name) {
    return '$name (나)';
  }

  @override
  String get chess_toMoveChip => '차례';

  @override
  String get chess_statusYourMove => '내 차례';

  @override
  String chess_statusWaiting(String name) {
    return '$name님을 기다리는 중';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name님의 차례';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '이 수의 남은 시간 $time';
  }

  @override
  String get chess_statusOverdue => '이 수의 제한 시간이 끝났습니다';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name님이 무승부를 제안했습니다';
  }

  @override
  String get chess_statusUnknownPosition => '다음 수가 오면 판이 표시됩니다.';

  @override
  String get chess_statusUnverified => '플레이어가 아직 확인되지 않았습니다. 업데이트를 요청해 확인하세요.';

  @override
  String get chess_statusPlayersUnchecked => '플레이어 미확인: 이 휴대폰이 초대를 수신하지 못했습니다.';

  @override
  String get chess_statusMoveUnconfirmed =>
      '내 수가 전송되지 않았을 수 있습니다. \"업데이트 요청\"을 눌러 다시 보내세요.';

  @override
  String get chess_actionResign => '기권';

  @override
  String get chess_actionOfferDraw => '무승부 제안';

  @override
  String get chess_actionAcceptDraw => '무승부 수락';

  @override
  String get chess_actionClaimTimeout => '시간 초과 승리 요청';

  @override
  String get chess_actionNudge => '업데이트 요청';

  @override
  String get chess_actionNudgeTooltip => '플레이어에게 최신 수를 다시 보내 달라고 요청합니다';

  @override
  String get chess_resignConfirmTitle => '이 게임을 기권하시겠습니까?';

  @override
  String get chess_resignConfirmBody => '상대가 승리합니다.';

  @override
  String get chess_movesTitle => '기보';

  @override
  String get chess_noMovesYet => '아직 수가 없습니다';

  @override
  String get chess_movesMissed => '(누락)';

  @override
  String get chess_promoteTitle => '승급할 기물';

  @override
  String get chess_pieceQueen => '퀸';

  @override
  String get chess_pieceRook => '룩';

  @override
  String get chess_pieceBishop => '비숍';

  @override
  String get chess_pieceKnight => '나이트';

  @override
  String get chess_pieceKing => '킹';

  @override
  String get chess_piecePawn => '폰';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: 백 $piece';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: 흑 $piece';
  }

  @override
  String get chess_resultDraw => '무승부';

  @override
  String chess_resultWon(String name) {
    return '$name님 승리';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => '체크메이트';

  @override
  String get chess_endResignation => '기권';

  @override
  String get chess_endTimeout => '시간 초과';

  @override
  String get chess_endDrawAgreed => '합의 무승부';

  @override
  String get chess_endStalemate => '스테일메이트';

  @override
  String get chess_endInsufficient => '체크메이트에 필요한 기물 부족';

  @override
  String get chess_endFiftyMoves => '50수 규칙';

  @override
  String get chess_endRepetition => '동일 국면 반복';

  @override
  String get chess_endCancelled => '초대가 취소되었습니다';

  @override
  String get chess_endDeclined => '도전이 거절되었습니다';

  @override
  String get chess_endExpired => '초대가 만료되었습니다';

  @override
  String get chess_endTaken => '다른 사람이 먼저 수락했습니다';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days일 $hours시간';
  }

  @override
  String get chess_notificationSender => '체스';

  @override
  String chess_notifyChallenge(String name) {
    return '$name님이 게임을 도전했습니다';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name님이 게임을 수락했습니다';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name님이 게임을 수락했습니다. 백이며 내 차례입니다.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name님이 도전을 거절했습니다';
  }

  @override
  String get chess_notifyTaken => '다른 사람이 그 게임을 먼저 수락했습니다';

  @override
  String get chess_notifyGameStartedYourMove => '게임이 시작되었습니다. 백이며 내 차례입니다.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name님이 $move을(를) 두었습니다. 내 차례입니다.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return '$name님과의 게임이 종료되었습니다';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name님이 기권했습니다. 승리했습니다.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name님이 무승부를 제안했습니다';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name님이 무승부를 수락했습니다';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name님이 시간 초과 승리를 요청했습니다';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name님이 $opponent님과 체스 게임을 시작했습니다';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name님이 $move를 뒀습니다';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name님이 기권했습니다';
  }

  @override
  String get chess_noticeWatch => '관전';

  @override
  String get appSettings_gameNotices => '채널의 게임 알림';

  @override
  String get appSettings_gameNoticesSubtitle =>
      '채널 대화에 체스 게임을 표시합니다. 채널 메뉴에서 한 채널만 숨길 수 있습니다. 숨겨도 게임은 계속됩니다.';

  @override
  String get channels_gameNotices => '게임 알림';

  @override
  String get channels_gameNoticesShown => '이 채널에 표시';

  @override
  String get channels_gameNoticesHidden => '이 채널에서 숨김';

  @override
  String get channels_gameNoticesDefault => '앱 기본값 사용';

  @override
  String get chess_moveConfirmTitle => '이 수를 둘까요?';

  @override
  String chess_moveConfirmBody(String move) {
    return '$move를 두시겠습니까?';
  }

  @override
  String get chess_moveConfirmPlay => '두기';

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
