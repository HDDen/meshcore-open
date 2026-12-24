// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Contacts';

  @override
  String get nav_channels => 'Channels';

  @override
  String get nav_map => 'Map';

  @override
  String get common_cancel => 'Cancel';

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
  String get backupRestore_title => 'Backup & Restore';

  @override
  String get backupRestore_subtitle =>
      'Save and restore app data and radio settings';

  @override
  String get backupRestore_import => 'Import';

  @override
  String get backupRestore_selectImportFile => 'Import file';

  @override
  String get backupRestore_password => 'Password (optional)';

  @override
  String get backupRestore_items => 'Backup and restore items';

  @override
  String get backupRestore_locationSettings => 'Location settings';

  @override
  String get backupRestore_autoAddMaxHops => 'Maximum hops for adding contacts';

  @override
  String get backupRestore_privateKey => 'Node private key';

  @override
  String get backupRestore_ipfsKey => 'IPFS API key';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API key';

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
  String get common_connect => 'Connect';

  @override
  String get common_unknownDevice => 'Unknown Device';

  @override
  String get common_save => 'Save';

  @override
  String get common_delete => 'Delete';

  @override
  String get common_deleteAll => 'Delete All';

  @override
  String get common_close => 'Close';

  @override
  String get common_done => 'Done';

  @override
  String get common_edit => 'Edit';

  @override
  String get common_add => 'Add';

  @override
  String get common_settings => 'Settings';

  @override
  String get common_disconnect => 'Disconnect';

  @override
  String get common_connected => 'Connected';

  @override
  String get common_disconnected => 'Disconnected';

  @override
  String get common_create => 'Create';

  @override
  String get common_continue => 'Continue';

  @override
  String get common_share => 'Share';

  @override
  String get common_copy => 'Copy';

  @override
  String get common_retry => 'Retry';

  @override
  String get common_hide => 'Hide';

  @override
  String get common_remove => 'Remove';

  @override
  String get common_enable => 'Enable';

  @override
  String get common_disable => 'Disable';

  @override
  String get common_undo => 'Undo';

  @override
  String get messageStatus_sent => 'Sent';

  @override
  String get messageStatus_delivered =>
      'Delivered. The contact confirmed they got it.';

  @override
  String get messageStatus_pending => 'Sending';

  @override
  String get messageStatus_failed => 'Failed to send';

  @override
  String get messageStatus_repeated => 'Heard repeated';

  @override
  String get messageStatus_failedChannel =>
      'Your radio couldn\'t send this message.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Not heard through enough repeaters yet. Resent $resends of $maxResends times.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Sent, but only heard back through $hops of $required repeaters. It may still have gone further than your radio can hear.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Sent. Channels don\'t confirm delivery, so this only means your radio sent it.';

  @override
  String get messageStatus_sentDirect =>
      'Sent. Waiting for the contact to confirm.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: 'once',
    );
    return 'Heard repeated $_temp0. Nearby repeaters passed it on.';
  }

  @override
  String get common_reboot => 'Reboot';

  @override
  String get common_loading => 'Loading...';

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
  String get common_autoRefresh => 'Autorefresh';

  @override
  String get common_interval => 'Interval';

  @override
  String get common_default => 'Default';

  @override
  String get common_clear => 'Clear';

  @override
  String get common_send => 'Send';

  @override
  String get common_apply => 'Apply';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Connect over TCP';

  @override
  String get tcpHostLabel => 'Endpoint';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Enter endpoint and connect';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Connecting to $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Host is required.';

  @override
  String get tcpErrorPortInvalid => 'Port must be between 1 and 65535.';

  @override
  String get tcpErrorUnsupported =>
      'TCP transport is not supported on this platform.';

  @override
  String get tcpErrorTimedOut => 'TCP connection timed out.';

  @override
  String tcpConnectionFailed(String error) {
    return 'TCP connection failed: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Last connections';

  @override
  String get tcpBookmarksSetName => 'Set name to bookmark';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'When marked as a favourite, it is not removed from the connection history';

  @override
  String get usbScreenTitle => 'Connect over USB';

  @override
  String get usbScreenSubtitle =>
      'Choose a detected serial device and connect directly to your MeshCore node.';

  @override
  String get usbScreenStatus => 'Select a USB device';

  @override
  String get usbScreenNote =>
      'USB serial is active on supported Android devices and desktop platforms.';

  @override
  String get usbScreenEmptyState =>
      'No USB devices found. Plug one in and refresh.';

  @override
  String get usbErrorPermissionDenied => 'USB permission was denied.';

  @override
  String get usbErrorDeviceMissing =>
      'The selected USB device is no longer available.';

  @override
  String get usbErrorInvalidPort => 'Select a valid USB device.';

  @override
  String get usbErrorBusy =>
      'Another USB connection request is already in progress.';

  @override
  String get usbErrorNotConnected => 'No USB device is connected.';

  @override
  String get usbErrorOpenFailed => 'Failed to open the selected USB device.';

  @override
  String get usbErrorConnectFailed =>
      'Failed to connect to the selected USB device.';

  @override
  String get usbErrorUnsupported =>
      'USB serial is not supported on this platform.';

  @override
  String get usbErrorAlreadyActive => 'A USB connection is already active.';

  @override
  String get usbErrorNoDeviceSelected => 'No USB device was selected.';

  @override
  String get usbErrorPortClosed => 'The USB connection is not open.';

  @override
  String get usbErrorConnectTimedOut =>
      'Connection timed out. Make sure the device has USB Companion firmware.';

  @override
  String get usbFallbackDeviceName => 'Web Serial Device';

  @override
  String get usbStatus_notConnected => 'Select a USB device';

  @override
  String get usbStatus_connecting => 'Connecting to USB device...';

  @override
  String get usbStatus_searching => 'Searching for USB devices...';

  @override
  String usbConnectionFailed(String error) {
    return 'USB connection failed: $error';
  }

  @override
  String get scanner_scanning => 'Scanning for devices...';

  @override
  String get scanner_connecting => 'Connecting...';

  @override
  String get scanner_disconnecting => 'Disconnecting...';

  @override
  String get scanner_notConnected => 'Not connected';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Connected to $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Searching for MeshCore devices...';

  @override
  String get scanner_tapToScan => 'Tap Scan to find MeshCore devices';

  @override
  String scanner_connectionFailed(String error) {
    return 'Connection failed: $error';
  }

  @override
  String get scanner_stop => 'Stop';

  @override
  String get scanner_scan => 'Scan';

  @override
  String get scanner_bluetoothOff => 'Bluetooth is off';

  @override
  String get scanner_bluetoothOffMessage =>
      'Please turn on Bluetooth to scan for devices';

  @override
  String get scanner_chromeRequired => 'Chrome Browser Required';

  @override
  String get scanner_chromeRequiredMessage =>
      'This web application requires Google Chrome or a Chromium-based browser for Bluetooth support.';

  @override
  String get scanner_enableBluetooth => 'Enable Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth isn\'t available in the browser. Connect over USB instead.';

  @override
  String get device_quickSwitch => 'Quick switch';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Settings';

  @override
  String get settings_deviceInfo => 'Device Info';

  @override
  String get settings_appSettings => 'App Settings';

  @override
  String get settings_appSettingsSubtitle =>
      'Notifications, messaging, and map preferences';

  @override
  String get settings_nodeSettings => 'Node Settings';

  @override
  String get settings_nodeName => 'Node Name';

  @override
  String get settings_nodeNameNotSet => 'Not set';

  @override
  String get settings_nodeNameHint => 'Enter node name';

  @override
  String get settings_nodeNameUpdated => 'Name updated';

  @override
  String get settings_radioSettings => 'Radio Settings';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frequency, power, spreading factor';

  @override
  String get settings_radioSettingsUpdated => 'Radio settings updated';

  @override
  String get settings_regionSettings => 'Regions';

  @override
  String get settings_regionSettingsSubtitle =>
      'Limit channel floods to an area';

  @override
  String get settings_regionEmptyExplanation =>
      'Regions limit flood messages to repeaters in an area. Fetch them from nearby repeaters or add one by name.';

  @override
  String get settings_regionFetchFromRepeaters => 'Fetch from repeaters';

  @override
  String get settings_regionDefault => 'Default region';

  @override
  String get settings_regionDefaultSubtitle =>
      'Used by channels without their own region';

  @override
  String get settings_regionDefaultNone => 'None';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Radio default ($region)';
  }

  @override
  String get settings_regionNoRegion => 'No region (unscoped)';

  @override
  String get settings_regionRadioDefault => 'Radio default region';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Saved on the radio. Floods sent without a region use it, from this app and any other app connected to the radio.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Radio default region updated';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Could not update the radio default region';

  @override
  String get settings_regionManagement_screenTitle => 'Region Management';

  @override
  String get settings_regionNameHint => 'Enter region name';

  @override
  String get settings_regionAddRegion => 'Add region';

  @override
  String get settings_regionFetchRegions => 'Fetch regions from repeaters';

  @override
  String get settings_regionFetchRegionsFail => 'No regions were found';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'This region has already been added';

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
  String get settings_regionName => 'Region Name';

  @override
  String get settings_regionDeleted => 'Region deleted';

  @override
  String get settings_deleteRegion => 'Delete Region';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Remove \"$region\" from region list?';
  }

  @override
  String get settings_location => 'Location';

  @override
  String get settings_locationSubtitle => 'GPS coordinates';

  @override
  String get settings_locationUpdated => 'Location and GPS settings updated';

  @override
  String get settings_locationBothRequired =>
      'Enter both latitude and longitude.';

  @override
  String get settings_locationInvalid => 'Invalid latitude or longitude.';

  @override
  String get settings_locationGPSEnable => 'GPS Enable';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Enables GPS to automatically update location.';

  @override
  String get settings_locationIntervalSec => 'Interval for GPS (Seconds)';

  @override
  String get settings_locationIntervalInvalid =>
      'Interval must be at least 60 seconds, and less than 86400 seconds.';

  @override
  String get settings_latitude => 'Latitude';

  @override
  String get settings_longitude => 'Longitude';

  @override
  String get settings_contactSettings => 'Contact Settings';

  @override
  String get settings_contactSettingsSubtitle =>
      'Settings for how contacts are added.';

  @override
  String get settings_privacyMode => 'Privacy Mode';

  @override
  String get settings_privacyModeSubtitle =>
      'Hide name/location in advertisements';

  @override
  String get settings_privacyModeToggle =>
      'Toggle privacy mode to hide your name and location in advertisements.';

  @override
  String get settings_privacyModeEnabled => 'Privacy mode enabled';

  @override
  String get settings_privacyModeDisabled => 'Privacy mode disabled';

  @override
  String get settings_privacy => 'Privacy Settings';

  @override
  String get settings_privacySubtitle => 'Control what information is shared.';

  @override
  String get settings_privacySettingsDescription =>
      'Choose what information your device shares with others.';

  @override
  String get settings_denyAll => 'Deny all';

  @override
  String get settings_allowByContact => 'Only contacts I allow';

  @override
  String get settings_allowAll => 'Allow all';

  @override
  String get settings_telemetryBaseMode => 'Who can request battery and status';

  @override
  String get settings_telemetryLocationMode => 'Who can request my location';

  @override
  String get settings_telemetryEnvironmentMode => 'Who can request sensor data';

  @override
  String get settings_telemetryPerContactHint =>
      'To allow a contact, open their chat and choose Contact Settings from the menu.';

  @override
  String get settings_advertLocation => 'Advert Location';

  @override
  String get settings_advertLocationSubtitle => 'Include location in advert.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Auto Zero-Hop Advert On GPS Update';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'App setting: when your GPS position changes, automatically advertise your new location to nearby nodes only (requires Advert Location).';

  @override
  String get settings_multiAck => 'Multi-ACKs';

  @override
  String get settings_multiAckSubtitle =>
      'Send extra ACKs for better delivery; uses more airtime';

  @override
  String get settings_telemetryModeUpdated => 'Telemetry mode updated';

  @override
  String get settings_actions => 'Actions';

  @override
  String get settings_export => 'Export';

  @override
  String get settings_exportSubtitle => 'Export contacts and repeaters as GPX';

  @override
  String get settings_deleteAllPaths => 'Delete All Paths';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Clear all local route data from contacts. Routes on the node will not be affected.';

  @override
  String get settings_sendAdvertisement => 'Send Advertisement';

  @override
  String get settings_sendAdvertisementSubtitle => 'Broadcast presence now';

  @override
  String get settings_advertisementSent => 'Advertisement sent';

  @override
  String get settings_syncTime => 'Sync Time';

  @override
  String get settings_syncTimeSubtitle => 'Set device clock to phone time';

  @override
  String get settings_timeSynchronized => 'Time synchronized';

  @override
  String get settings_refreshContacts => 'Refresh Contacts';

  @override
  String get settings_refreshContactsSubtitle =>
      'Reload contact list from device';

  @override
  String get settings_rebootDevice => 'Reboot Device';

  @override
  String get settings_rebootDeviceSubtitle => 'Restart the MeshCore device';

  @override
  String get settings_rebootDeviceConfirm =>
      'Are you sure you want to reboot the device? You will be disconnected.';

  @override
  String get settings_debug => 'Debug';

  @override
  String get settings_companionDebugLog => 'Companion Debug Log';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB commands, responses, and raw data';

  @override
  String get settings_appDebugLog => 'App Debug Log';

  @override
  String get settings_appDebugLogSubtitle => 'Application debug messages';

  @override
  String get settings_about => 'About';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) v$version';
  }

  @override
  String get settings_aboutLegalese => '2026 MeshCore Open Source Project';

  @override
  String get settings_aboutDescription =>
      'An open-source Flutter client for MeshCore LoRa mesh networking devices.';

  @override
  String get settings_aboutModDescription =>
      'The «Advanced» modification is based on the original meshcore_open and incorporates changes proposed in the original application\'s repository or specific to the area of use, and therefore not submitted as pull requests.';

  @override
  String get settings_aboutModLink =>
      'Releases on Github: \nhttps://github.com/HDDen/meshcore-open/releases \nMod group on Telegram: \nhttps://t.me/mcoadvanced \nMod website: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS elevation data: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Name';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'Board name';

  @override
  String get settings_infoStatus => 'Status';

  @override
  String get settings_infoBattery => 'Battery';

  @override
  String get settings_infoPublicKey => 'Public Key';

  @override
  String get settings_infoContactsCount => 'Contacts Count';

  @override
  String get settings_infoChannelCount => 'Channel Count';

  @override
  String get settings_infoFirmware => 'Firmware version';

  @override
  String get settings_presets => 'Presets';

  @override
  String get settings_presetCustom => 'Custom';

  @override
  String get settings_radioMatchWarning =>
      'All nodes you talk to must use the same frequency, bandwidth and SF. The coding rate (CR) can differ.';

  @override
  String get settings_frequency => 'Frequency (MHz)';

  @override
  String get settings_frequencyHelper => '150.0 - 2500.0';

  @override
  String get settings_frequencyInvalid => 'Invalid frequency (150-2500 MHz)';

  @override
  String get settings_bandwidth => 'Bandwidth';

  @override
  String get settings_spreadingFactor => 'Spreading Factor';

  @override
  String get settings_codingRate => 'Coding Rate';

  @override
  String get settings_txPower => 'TX Power (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min to $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Invalid TX power';

  @override
  String get settings_clientRepeat => 'Off-Grid Repeat';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Frequency set to $freq MHz for off-grid repeat';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Allow this device to repeat mesh packets for others';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Off-grid repeat requires 433, 869.495, or 918 MHz frequency';

  @override
  String settings_error(String message) {
    return 'Error: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle => 'Manual resending delay';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'It also affects the internal mechanism for eliminating duplicate renderings of outgoing messages';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Limit the outgoing payload for channels, bytes';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'The limit takes into account the message text plus the sender’s name. It has been observed that once a message exceeds a certain number of bytes, packet repeat acknowledgements cease to be transmitted. This is particularly noticeable with BLE connections. The approximate threshold at which acknowledgements still work is 139 bytes. For TCP/USB, this limit is ~150 bytes.';

  @override
  String get settings_quickAnswersTitle => 'Quick replies';

  @override
  String get settings_quickAnswersSubtitle =>
      'A list of phrases available to select as quick replies. These are assigned to contacts/channels in their settings.';

  @override
  String get settings_quickAnswersAddText => 'Please, enter your text';

  @override
  String get settings_quickAnswersEditText => 'Edit reply';

  @override
  String get settings_quickAnswersSelect => 'Enable this replies';

  @override
  String get settings_quickAnswersExists => 'Already exists';

  @override
  String get settings_quickAnswersNotAdded =>
      'You haven\'t added any quick replies for this chat yet!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Send on selection';

  @override
  String get appSettings_title => 'App Settings';

  @override
  String get appSettings_appearance => 'Appearance';

  @override
  String get appSettings_theme => 'Theme';

  @override
  String get appSettings_themeSystem => 'System default';

  @override
  String get appSettings_themeLight => 'Light';

  @override
  String get appSettings_themeDark => 'Dark';

  @override
  String get appSettings_language => 'Language';

  @override
  String get appSettings_languageSystem => 'System default';

  @override
  String get appSettings_languageEn => 'English';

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
  String get repeater_pathHashModeOption0 => '1 byte';

  @override
  String get repeater_pathHashModeOption1 => '2 bytes';

  @override
  String get repeater_pathHashModeOption2 => '3 bytes';

  @override
  String get repeater_pathHashModeOption3 => '4 bytes';

  @override
  String get appSettings_enableMessageTracing => 'Enable Message Tracing';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Show detailed routing and timing metadata for messages';

  @override
  String get appSettings_enableTimeSeconds => 'Show seconds in message info';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Show keyboard hiding button';

  @override
  String get settings_pathHashModeHelper =>
      'Size of each node ID recorded in the path of flood packets this radio sends: 1 byte (256 IDs, up to 64 hops), 2 bytes (65K IDs, up to 32 hops), 3 bytes (16M IDs, up to 21 hops). Larger IDs reduce collisions, but repeaters on firmware older than v1.14 drop packets with 2- or 3-byte IDs.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Requires firmware $version or newer';
  }

  @override
  String get appSettings_channelMinHops =>
      'Resend channel messages until they travel far enough';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'If your message isn\'t heard coming back through enough repeaters, send it again. Uses more airtime.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Required hops: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: '1 time',
    );
    return 'Resend up to $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Retry personal messages in automatic Flood';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Also count different nearby repeaters';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Required nearby repeaters: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count different nearby repeaters',
      one: '1 nearby repeater',
    );
    return 'Treat the message as sent when $_temp0 repeat it, even if you can\'t hear it travel further.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Region next to hop count';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Show a channel message\'s region on the same line as its hop count instead of below it.';

  @override
  String get appSettings_notifications => 'Notifications';

  @override
  String get appSettings_enableNotifications => 'Enable Notifications';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Receive notifications for messages and adverts';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Notification permission denied';

  @override
  String get appSettings_notificationsEnabled => 'Notifications enabled';

  @override
  String get appSettings_notificationsDisabled => 'Notifications disabled';

  @override
  String get appSettings_messageNotifications => 'Message Notifications';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Show notification when receiving new messages';

  @override
  String get appSettings_batteryOptimization => 'Background Activity';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Set MeshCore Open to \"Don\'t optimize\" in battery settings so messages keep arriving in the background';

  @override
  String get appSettings_channelMessageNotifications =>
      'Channel Message Notifications';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Show notification when receiving channel messages';

  @override
  String get appSettings_advertisementNotifications =>
      'Advertisement Notifications';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Show notification when new nodes are discovered';

  @override
  String get appSettings_messaging => 'Messaging';

  @override
  String get appSettings_clearPathOnMaxRetry => 'Clear Path on Max Retry';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Reset contact path after 5 failed send attempts';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Paths will be cleared after 5 failed retries';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Paths will not be auto-cleared';

  @override
  String get appSettings_autoRouteRotation => 'Auto Route Rotation';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Cycle between best paths and flood mode';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Experimental route selection';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'Use recent deliveries and nearby radio activity to choose a path for retries.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Auto route rotation enabled';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Auto route rotation disabled';

  @override
  String get appSettings_maxRouteWeight => 'Max Route Weight';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Maximum weight a path can accumulate from successful deliveries';

  @override
  String get appSettings_initialRouteWeight => 'Initial Route Weight';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Starting weight for newly discovered paths';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Success Weight Increment';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Weight added to a path after successful delivery';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Failure Weight Decrement';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Weight removed from a path after failed delivery';

  @override
  String get appSettings_maxMessageRetries => 'Max Message Retries';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Number of retry attempts before marking a message as failed';

  @override
  String get appSettings_battery => 'Battery';

  @override
  String get appSettings_batteryChemistry => 'Battery Chemistry';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Set per device ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Connect to a device to choose';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0-4.2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6-3.65V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3.0-4.2V)';

  @override
  String get appSettings_mapDisplay => 'Map Display';

  @override
  String get appSettings_showRepeaters => 'Show Repeaters';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Display repeater nodes on the map';

  @override
  String get appSettings_showChatNodes => 'Show Chat Nodes';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Display chat nodes on the map';

  @override
  String get appSettings_showOtherNodes => 'Show Other Nodes';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Display other node types on the map';

  @override
  String get appSettings_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Display connection lines between nodes from the online map';

  @override
  String get appSettings_timeFilter => 'Time Filter';

  @override
  String get appSettings_timeFilterShowAll => 'Show all nodes';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Show nodes from last $hours hours';
  }

  @override
  String get appSettings_mapTimeFilter => 'Map Time Filter';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Show nodes discovered within:';

  @override
  String get appSettings_allTime => 'All time';

  @override
  String get appSettings_lastHour => 'Last hour';

  @override
  String get appSettings_last6Hours => 'Last 6 hours';

  @override
  String get appSettings_last24Hours => 'Last 24 hours';

  @override
  String get appSettings_lastWeek => 'Last week';

  @override
  String get appSettings_rasterTileSource => 'Raster Tile Source';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia Endpoint';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API Key';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Required for Stadia Maps usage';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Configured: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Enter your Stadia Maps API key. This app uses it for raster tile requests.';

  @override
  String get appSettings_offlineMapCache => 'Offline Map Cache';

  @override
  String get appSettings_unitsTitle => 'Units';

  @override
  String get appSettings_unitsMetric => 'Metric (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperial (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'No area selected';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Area selected (zoom $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Debug';

  @override
  String get appSettings_appDebugLogging => 'App Debug Logging';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Log app debug messages for troubleshooting';

  @override
  String get appSettings_appDebugLoggingEnabled => 'App debug logging enabled';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'App debug logging disabled';

  @override
  String get contacts_title => 'Contacts';

  @override
  String get contacts_noContacts => 'No contacts yet';

  @override
  String get contacts_contactsWillAppear =>
      'Contacts will appear when devices advertise';

  @override
  String get contacts_unread => 'Unread';

  @override
  String get contacts_searchContactsNoNumber => 'Search Contacts...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Search $number$str Contacts...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Search $number$str Favorites...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Search $number$str Users...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Search $number$str Repeaters...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Search $number$str Room servers...';
  }

  @override
  String get contacts_noUnreadContacts => 'No unread contacts';

  @override
  String get contacts_noContactsFound => 'No contacts or groups found';

  @override
  String get contacts_storageFull =>
      'Contact storage on the node is full. New nodes cannot be added until contacts are removed.';

  @override
  String get contacts_deleteContact => 'Delete Contact';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Remove $contactName from contacts?';
  }

  @override
  String get contacts_removeFromContacts => 'Remove from contacts';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName will move to Discovered contacts. Chat history will be deleted.';
  }

  @override
  String get contacts_keepChatHistory => 'Keep chat history';

  @override
  String get contacts_remove => 'Remove';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Discovered nearby ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Nodes your radio hears but hasn\'t added yet are listed in Discovered contacts';

  @override
  String get contacts_manageRepeater => 'Manage Repeater';

  @override
  String get contacts_requestRegions => 'Request regions';

  @override
  String get contacts_manageRoom => 'Manage Room Server';

  @override
  String get contacts_roomLogin => 'Room Server Login';

  @override
  String get contacts_openChat => 'Open Chat';

  @override
  String get contacts_editGroup => 'Edit Group';

  @override
  String get contacts_deleteGroup => 'Delete Group';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Remove \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'New Group';

  @override
  String get contacts_newGroupDescription =>
      'Combines channels/contacts into a folder';

  @override
  String get contacts_moreOptions => 'More options';

  @override
  String get contacts_searchOpen => 'Search contacts';

  @override
  String get contacts_searchClose => 'Close search';

  @override
  String get contacts_groupName => 'Group name';

  @override
  String get contacts_groupNameRequired => 'Group name is required';

  @override
  String get contacts_groupNameReserved => 'This group name is reserved';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Group \"$name\" already exists';
  }

  @override
  String get contacts_filterContacts => 'Filter contacts...';

  @override
  String get contacts_noContactsMatchFilter => 'No contacts match your filter';

  @override
  String get contacts_noMembers => 'No members';

  @override
  String get contacts_lastSeenNow => 'recently';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 hour';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours hours';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 day';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days days';
  }

  @override
  String get contact_info => 'Contact Info';

  @override
  String get contact_settings => 'Contact Settings';

  @override
  String get contact_telemetry => 'Telemetry';

  @override
  String get contact_lastSeen => 'Last seen';

  @override
  String get contact_clearChat => 'Clear Chat';

  @override
  String get contact_clearChatConfirm => 'Confirm chat clear';

  @override
  String get contact_teleBase => 'Telemetry Base';

  @override
  String get contact_teleBaseSubtitle =>
      'Allow sharing battery level and basic telemetry';

  @override
  String get contact_teleLoc => 'Telemetry Location';

  @override
  String get contact_teleLocSubtitle => 'Allow sharing location data';

  @override
  String get contact_teleEnv => 'Telemetry Environment';

  @override
  String get contact_teleEnvSubtitle => 'Allow sharing environment sensor data';

  @override
  String get channels_title => 'Channels';

  @override
  String get channels_noChannelsConfigured => 'No channels configured';

  @override
  String get channels_addPublicChannel => 'Add Public Channel';

  @override
  String get channels_searchChannels => 'Search channels...';

  @override
  String get channels_noChannelsFound => 'No channels found';

  @override
  String channels_channelIndex(int index) {
    return 'Channel $index';
  }

  @override
  String get channels_public => 'Public';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Private';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Join existing';

  @override
  String get channels_addSectionCreate => 'Create new';

  @override
  String get channels_dragToReorder => 'Drag to reorder';

  @override
  String get channels_editChannel => 'Edit channel';

  @override
  String get channels_muteChannel => 'Mute except mentions';

  @override
  String get channels_unmuteChannel => 'Unmute channel';

  @override
  String get channels_deleteChannel => 'Delete channel';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Delete \"$name\"? This cannot be undone.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Failed to delete channel \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Channel \"$name\" deleted';
  }

  @override
  String get channels_addChannel => 'Add Channel';

  @override
  String get channels_channelIndexLabel => 'Channel Index';

  @override
  String get channels_channelName => 'Channel Name';

  @override
  String get channels_usePublicChannel => 'Use Public Channel';

  @override
  String get channels_standardPublicPsk => 'Standard public PSK';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Generate random PSK';

  @override
  String get channels_enterChannelName => 'Please enter a channel name';

  @override
  String get channels_pskMustBe32Hex => 'PSK must be 32 hex characters';

  @override
  String channels_channelAdded(String name) {
    return 'Channel \"$name\" added';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Edit Channel $index';
  }

  @override
  String get channels_smazCompression => 'SMAZ compression';

  @override
  String get channels_cyr2latCompression => 'Cyr2Lat compression';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Replaces some Cyrillic characters with Latin characters when sending.';

  @override
  String get channels_mcotxtCompression => 'MCOtxt compression';

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat Setup';

  @override
  String get channels_cyr2latSettingsSubheading => 'List of replacements';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Edit the JSON configuration of character replacement';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON replacement map';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Invalid JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Channel \"$name\" updated';
  }

  @override
  String get channels_changeWidgetColor => 'Widget\'s color';

  @override
  String get channels_changeWidgetTextColor => 'Widget\'s text color';

  @override
  String get channels_changeGroupEmpty => 'It\'s empty here for now';

  @override
  String get channels_allowOrderingInGroup =>
      'Allow channels ordering inside of group';

  @override
  String get settings_cyr2latProfileAdd => 'Add Cyr2Lat Profile';

  @override
  String get settings_cyr2latProfileName => 'Profile Name';

  @override
  String get settings_cyr2latProfileNameEmpty => 'Profile name cannot be empty';

  @override
  String get settings_cyr2latProfileAdded => 'Profile added successfully';

  @override
  String get settings_cyr2latProfileUpdated => 'Profile updated successfully';

  @override
  String get settings_cyr2latProfileEdit => 'Edit Cyr2Lat Profile';

  @override
  String get settings_cyr2latProfileDelete => 'Delete Cyr2Lat Profile';

  @override
  String get settings_cyr2latProfileDeleted => 'Profile deleted successfully';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Are you sure you want to delete the profile \"$name\"?';
  }

  @override
  String get settings_mcmpTextLimit => 'MCMP text paste limit';

  @override
  String get settings_sendingDelayForCancellation =>
      'Sending delay for cancellation';

  @override
  String get settings_useSendingDelay => 'Use sending delay';

  @override
  String get chat_cancelSend => 'cancel sending';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Consider messages on these channels definitely delivered';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Messages sent to the listed channels skip the node\'s acknowledgement and the retries.';

  @override
  String get channels_publicChannelAdded => 'Public channel added';

  @override
  String get channels_sortBy => 'Sort by';

  @override
  String get channels_sortManual => 'Manual';

  @override
  String get channels_sortAZ => 'A-Z';

  @override
  String get channels_sortLatestMessages => 'Latest messages';

  @override
  String get channels_sortUnread => 'Unread';

  @override
  String get channels_createPrivateChannel => 'Create a Private Channel';

  @override
  String get channels_createPrivateChannelDesc => 'Secured with a secret key.';

  @override
  String get channels_joinPrivateChannel => 'Join a Private Channel';

  @override
  String get channels_joinPrivateChannelDesc => 'Manually enter a secret key.';

  @override
  String get channels_joinPublicChannel => 'Join the Public Channel';

  @override
  String get channels_joinPublicChannelDesc => 'Anyone can join this channel.';

  @override
  String get channels_joinHashtagChannel => 'Join a Hashtag Channel';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Anyone can join hashtag channels.';

  @override
  String get channels_scanQrCode => 'Scan a QR Code';

  @override
  String get channels_scanQrCodeComingSoon => 'Coming soon';

  @override
  String get channels_enterHashtag => 'Enter hashtag';

  @override
  String get channels_hashtagHint => 'e.g. #team';

  @override
  String get channels_hashtagMcoaHint =>
      'Uppercase letters and “_” are supported only in MCOa';

  @override
  String channels_regionSetTo(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_regionNotSet => 'Region: none';

  @override
  String get channels_regionSelect_Title => 'Select a region';

  @override
  String get channels_clearRegion => 'Clear region';

  @override
  String get channels_regionDefaultSuffix => '(default)';

  @override
  String get channels_regionRadioDefaultSuffix => '(radio default)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'This radio sends floods without a region in its default region: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Flood messages on this channel will only be forwarded by repeaters in the selected region.';

  @override
  String get channels_regionEmpty => 'No regions yet.';

  @override
  String get channels_manageRegions => 'Manage regions';

  @override
  String get chat_noMessages => 'No messages yet';

  @override
  String get chat_sendMessage => 'Send message';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Send a message to $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Send a message to get started';

  @override
  String get chat_originalMessageNotFound => 'Original message not found';

  @override
  String chat_replyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Reply to $name';
  }

  @override
  String get chat_location => 'Location';

  @override
  String get chat_typeMessage => 'Type a message...';

  @override
  String get chat_futureTimestampWarning =>
      'This message\'s time is in the future, so the sender\'s clock may be wrong. It is shown in the order it arrived.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Message too long (max $maxBytes bytes).';
  }

  @override
  String get chat_messageCopied => 'Message copied';

  @override
  String get chat_messageDeleted => 'Message deleted';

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
  String get chat_retryingMessage => 'Retrying message';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Please wait $seconds seconds before resend';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Retry $current/$max';
  }

  @override
  String get chat_sendGif => 'Send GIF';

  @override
  String get chat_shareMyLocation => 'Share my location';

  @override
  String get chat_noRadioLocation => 'Your radio has no location set';

  @override
  String get chat_removeGif => 'Remove GIF';

  @override
  String get chat_cancelReply => 'Cancel reply';

  @override
  String get chat_receivedGif => 'Received a GIF';

  @override
  String get chat_reply => 'Reply';

  @override
  String get chat_addReaction => 'Add Reaction';

  @override
  String get chat_me => 'Me';

  @override
  String get emojiCategorySmileys => 'Smileys';

  @override
  String get emojiCategoryGestures => 'Gestures';

  @override
  String get emojiCategoryHearts => 'Hearts';

  @override
  String get emojiCategoryObjects => 'Objects';

  @override
  String get gifPicker_title => 'Choose a GIF';

  @override
  String get gifPicker_searchHint => 'Search GIFs...';

  @override
  String get gifPicker_poweredBy => 'Powered by GIPHY';

  @override
  String get gifPicker_noGifsFound => 'No GIFs found';

  @override
  String get gifPicker_failedLoad => 'Failed to load GIFs';

  @override
  String get gifPicker_failedSearch => 'Failed to search GIFs';

  @override
  String get gifPicker_noInternet => 'No internet connection';

  @override
  String get debugLog_appTitle => 'App Debug Log';

  @override
  String get debugLog_bleTitle => 'BLE Debug Log';

  @override
  String get debugLog_copyLog => 'Copy log';

  @override
  String get debugLog_clearLog => 'Clear log';

  @override
  String get debugLog_copied => 'Debug log copied';

  @override
  String get debugLog_bleCopied => 'BLE log copied';

  @override
  String get debugLog_noEntries => 'No debug logs yet';

  @override
  String get debugLog_enableInSettings =>
      'Enable app debug logging in settings';

  @override
  String get debugLog_frames => 'Frames';

  @override
  String get debugLog_rawLogRx => 'Raw Log-RX';

  @override
  String get debugLog_noBleActivity => 'No BLE activity yet';

  @override
  String debugFrame_length(int count) {
    return 'Frame Length: $count bytes';
  }

  @override
  String debugFrame_command(String value) {
    return 'Command: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Text Message Frame:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Destination PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Timestamp: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flags: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Text Type: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Plain';

  @override
  String debugFrame_text(String text) {
    return '- Text: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hex Dump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hops',
      one: 'hop',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Remove path';

  @override
  String get chat_noPathHistoryYet =>
      'No path history yet.\nSend a message to discover paths.';

  @override
  String get chat_pathCleared =>
      'Path cleared. Next message will rediscover route.';

  @override
  String get chat_fullPath => 'Full Path';

  @override
  String get routing_title => 'Routing';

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
      'Picks the best known path automatically, flooding when none is known.';

  @override
  String get routing_modeFloodHint =>
      'Broadcasts through every repeater. Most reliable, but uses more airtime.';

  @override
  String get routing_modeManualHint =>
      'Always sends along the exact path you set.';

  @override
  String get routing_modeDirectHint =>
      'Sends directly, without repeaters. Use this when the contact is in direct radio range.';

  @override
  String get routing_currentRoute => 'Current route';

  @override
  String get routing_directNoHops => 'Direct — no repeater hops';

  @override
  String get routing_noPathYet =>
      'No path yet. The next message floods until a route is discovered.';

  @override
  String get routing_floodBroadcast => 'Broadcast through every repeater';

  @override
  String get routing_editPath => 'Edit path';

  @override
  String get routing_forgetPath => 'Forget path';

  @override
  String get routing_knownPaths => 'Known paths';

  @override
  String get routing_knownPathsHint => 'Tap a path to switch to it.';

  @override
  String get routing_inUse => 'In use';

  @override
  String get routing_qualityStrong => 'Strong first hop';

  @override
  String get routing_qualityGood => 'Good first hop';

  @override
  String get routing_qualityFair => 'Fair first hop';

  @override
  String get routing_qualityWorked => 'Has delivered';

  @override
  String get routing_qualityFlood => 'Heard via flood';

  @override
  String get routing_qualityUntested => 'Untested';

  @override
  String routing_lastWorked(String when) {
    return 'worked $when';
  }

  @override
  String get routing_neverWorked => 'never confirmed';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes delivered, $failures failed';
  }

  @override
  String get routing_floodDelivery => 'Flood delivery';

  @override
  String get pathEditor_pickOnMap => 'Choose on map';

  @override
  String get pathEditor_title => 'Build Path';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count of 64 hops';
  }

  @override
  String get pathEditor_noHops =>
      'No hops yet. Tap repeaters below to add them in order, or save with no hops to send direct.';

  @override
  String get pathEditor_addHops => 'Add hops in order';

  @override
  String get pathEditor_searchRepeaters => 'Search repeaters';

  @override
  String get pathEditor_advancedHex => 'Advanced: raw hex path';

  @override
  String get pathEditor_hexLabel => 'Hex prefixes';

  @override
  String get pathEditor_hexHelper =>
      'Two hex characters per hop, separated by commas';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Invalid: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximum 64 hops';

  @override
  String get pathEditor_usePath => 'Use this path';

  @override
  String get pathEditor_removeHop => 'Remove hop';

  @override
  String get pathEditor_unknownHop => 'Unknown repeater';

  @override
  String get chat_pathSavedLocally => 'Saved locally. Connect to sync.';

  @override
  String get chat_pathDeviceConfirmed => 'Device confirmed.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Device not confirmed yet.';

  @override
  String get chat_type => 'Type';

  @override
  String get chat_path => 'Path';

  @override
  String get chat_viewPathOnMap => 'View path on map';

  @override
  String get chat_publicKey => 'Public Key';

  @override
  String get chat_compressOutgoingMessages => 'Compress outgoing messages';

  @override
  String get chat_floodForced => 'Flood (forced)';

  @override
  String get chat_directForced => 'Direct (forced)';

  @override
  String chat_hopsForced(int count) {
    return '$count hops (forced)';
  }

  @override
  String get chat_floodAuto => 'Flood (auto)';

  @override
  String get chat_direct => 'Direct';

  @override
  String get chat_poiShared => 'POI Shared';

  @override
  String chat_unread(int count) {
    return 'Unread: $count';
  }

  @override
  String get chat_markAsUnread => 'Mark as Unread';

  @override
  String get chat_newMessages => 'New messages';

  @override
  String get chat_today => 'Today';

  @override
  String get chat_yesterday => 'Yesterday';

  @override
  String get chat_openLink => 'Open Link?';

  @override
  String get chat_openLinkConfirmation =>
      'Do you want to open this link in your browser?';

  @override
  String get chat_open => 'Open';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Could not open link: $url';
  }

  @override
  String get chat_invalidLink => 'Invalid link format';

  @override
  String get map_title => 'Node Map';

  @override
  String get map_searchHint => 'Search node name or ID';

  @override
  String get map_activity => 'Activity';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Recent';

  @override
  String get map_stale => 'Stale';

  @override
  String get map_visible => 'Visible';

  @override
  String get map_hidden => 'Hidden';

  @override
  String get map_centerOnNode => 'Center on node';

  @override
  String get map_centerOnMe => 'Center on my location';

  @override
  String get map_details => 'Details';

  @override
  String get map_noGps => 'No GPS';

  @override
  String get map_noResults => 'No matching nodes';

  @override
  String get map_lineOfSight => 'Line of Sight';

  @override
  String get map_losScreenTitle => 'Line of Sight';

  @override
  String get map_noNodesWithLocation => 'No nodes with location data';

  @override
  String get map_noNodesLocationHint =>
      'No nodes with a recent location. Widen the time filter, or set your own location in Settings.';

  @override
  String get map_nodesNeedGps =>
      'Nodes need to share their GPS coordinates\nto appear on the map';

  @override
  String map_nodesCount(int count) {
    return 'Nodes: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pins: $count';
  }

  @override
  String get map_chat => 'Chat';

  @override
  String get map_repeater => 'Repeater';

  @override
  String get map_room => 'Room';

  @override
  String get map_sensor => 'Sensor';

  @override
  String get map_pinDm => 'Pin (DM)';

  @override
  String get map_pinPrivate => 'Pin (Private)';

  @override
  String get map_pinPublic => 'Pin (Public)';

  @override
  String get map_lastSeen => 'Last Seen';

  @override
  String get map_disconnectConfirm =>
      'Are you sure you want to disconnect from this device?';

  @override
  String get map_from => 'From';

  @override
  String get map_source => 'Source';

  @override
  String get map_flags => 'Flags';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Path';

  @override
  String get map_location => 'Location';

  @override
  String get map_estLocation => 'Est. Location';

  @override
  String get map_publicKey => 'Public Key';

  @override
  String get map_publicKeyPrefixHint => 'e.g. ab12';

  @override
  String get map_shareMarkerHere => 'Share marker here';

  @override
  String get map_setAsMyLocation => 'Set as my location';

  @override
  String get map_pinLabel => 'Pin label';

  @override
  String get map_label => 'Label';

  @override
  String get map_labelUpdateHint =>
      'Using the same label as before will update the marker for MeshCore Open recipients.';

  @override
  String get map_pointOfInterest => 'Point of interest';

  @override
  String get map_sendToContact => 'Send to contact';

  @override
  String get map_sendToChannel => 'Send to channel';

  @override
  String get map_noChannelsAvailable => 'No channels available';

  @override
  String get map_publicLocationShare => 'Public location share';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'You are about to share a location in $channelLabel. This channel is public and anyone with the PSK can see it.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Connect to a device to share markers';

  @override
  String get map_filterNodes => 'Filter Nodes';

  @override
  String get map_nodeTypes => 'Node Types';

  @override
  String get map_chatNodes => 'Chat Nodes';

  @override
  String get map_repeaters => 'Repeaters';

  @override
  String get map_otherNodes => 'Other Nodes';

  @override
  String get map_showOnlineLinks => 'Show Online Map Connections';

  @override
  String get map_showOverlaps => 'Repeater Key Overlaps';

  @override
  String get map_keyPrefix => 'Key Prefix';

  @override
  String get map_filterByKeyPrefix => 'Filter by key prefix';

  @override
  String get map_publicKeyPrefix => 'Public key prefix';

  @override
  String get map_markers => 'Markers';

  @override
  String get map_showSharedMarkers => 'Show shared markers';

  @override
  String get map_showGuessedLocations => 'Show guessed node locations';

  @override
  String get map_clusterNodes => 'Group nearby nodes';

  @override
  String get map_groupChip => 'Group';

  @override
  String get map_clusterNodesSubtitle =>
      'When zoomed out, show nearby nodes as one numbered circle';

  @override
  String get map_showDiscoveryContacts => 'Show Discovery Contacts';

  @override
  String get map_guessedLocation => 'Guessed location';

  @override
  String get map_lastSeenTime => 'Last Seen Time';

  @override
  String get map_sharedPin => 'Shared pin';

  @override
  String get map_sharedAt => 'Shared';

  @override
  String get map_joinRoom => 'Join Room';

  @override
  String get map_manageRepeater => 'Manage Repeater';

  @override
  String get map_manageServer => 'Manage Server';

  @override
  String get map_tapToAdd =>
      'Tap nodes or enter a hash here to add them to the path.';

  @override
  String get map_runTrace => 'Trace';

  @override
  String get map_runTraceWithReturnPath => 'Return back on the same path.';

  @override
  String get map_removeLast => 'Remove Last';

  @override
  String get map_pathTraceCancelled => 'Path trace cancelled.';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'The route must end with the target repeater.';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Start';

  @override
  String get map_wardriveStop => 'Stop';

  @override
  String get map_wardriveZeroHopDiscovery => 'Zero-hop discovery';

  @override
  String get map_wardriveDiscoverySent => 'Wardrive discovery request sent.';

  @override
  String get map_wardriveUploadCancelled => 'Wardrive upload cancelled.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive discovery failed: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Requests: $requests  Responses: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Last request: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated => 'Phone GPS: not updated yet';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'Phone GPS: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'Phone GPS: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'No discovery responses yet.';

  @override
  String get map_wardriveDataTooltip => 'Wardrive data';

  @override
  String get map_wardriveUploadData => 'Upload Data';

  @override
  String get map_wardriveManageUploadSites => 'Manage Upload Sites';

  @override
  String get map_wardriveAutoUpload => 'Autoupload';

  @override
  String get map_wardriveReUpload => 'Reupload';

  @override
  String get map_wardriveScreenWakelock => 'Screen wakelock';

  @override
  String get map_wardriveExport => 'Export';

  @override
  String get map_wardriveImport => 'Import';

  @override
  String get map_wardriveAutoDiscovery => 'Auto discovery';

  @override
  String get map_wardriveSecondsSuffix => 's';

  @override
  String get map_wardriveSamplesNoNew => 'No new samples to upload';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Samples saved: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Auto discovery: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Sample save: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Coverage cells: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Coverage Resolution';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Choose the size of coverage squares (size = block side length):';

  @override
  String get map_wardriveCoverageRegional => 'Regional';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20km (precision 4)';

  @override
  String get map_wardriveCoverageCity => 'City-level';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5km (precision 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Neighborhood';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle => '~1.2km (precision 6)';

  @override
  String get map_wardriveCoverageStreet => 'Street-level';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153m (precision 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Building-level';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38m (precision 8)';

  @override
  String get map_wardriveAutoUploadEnabled => 'Autoupload enabled.';

  @override
  String get map_wardriveAutoUploadDisabled => 'Autoupload disabled.';

  @override
  String get map_wardriveNoSamplesToUpload => 'No wardrive samples to upload.';

  @override
  String get map_wardriveUploadingSamples => 'Uploading samples...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Uploading to $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Batch $current of $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Sending $sent of $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Target: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Waiting for connection';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Connection established, uploading';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Data uploaded, processing by server';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Server processed data, response $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'Upload timed out; marked as sent for this site';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Server error $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Upload error: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Wardrive upload failed: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Upload Complete';

  @override
  String get map_wardriveUploadResults => 'Upload Results';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return '$count samples uploaded';
  }

  @override
  String get map_wardriveSelectUploadSites =>
      'Select which sites to upload to:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'No upload sites configured';

  @override
  String get map_wardriveAddSite => 'Add Site';

  @override
  String get map_wardriveUploadSitesUpdated => 'Upload sites updated.';

  @override
  String get map_wardriveAddUploadSite => 'Add Upload Site';

  @override
  String get map_wardriveEditUploadSite => 'Edit Upload Site';

  @override
  String get map_wardriveNameLabel => 'Name';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Upload batch size';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Use a value from $min to $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess => 'Treat timeout as success';

  @override
  String get map_wardriveNameRequired => 'Name is required';

  @override
  String get map_wardriveNameExists => 'Name already exists';

  @override
  String get map_wardriveValidUrlRequired => 'Valid URL is required';

  @override
  String get map_wardriveDeleteSite => 'Delete Site';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get map_wardriveNoSamplesToExport => 'No wardrive samples to export.';

  @override
  String get map_wardriveExportShareText => 'meshcore-open wardrive samples';

  @override
  String get map_wardriveSamplesExported =>
      'Wardrive samples exported as JSON file.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Wardrive export failed: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Import wardrive samples';

  @override
  String get map_wardriveImportHint => 'Paste exported wardrive JSON here';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'No new wardrive samples imported.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Imported $count wardrive samples.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Wardrive import failed: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear => 'No wardrive samples to clear.';

  @override
  String get map_wardriveClearSamplesTitle => 'Clear wardrive samples?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'This will delete $count saved samples from this device.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive samples cleared.';

  @override
  String get map_wardriveRepNoLocation => 'Repeater location not provided';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Please wait $seconds seconds before retrying discovery';
  }

  @override
  String get map_wardriveFollowMe => 'Follow my location';

  @override
  String get map_wardriveDeleteBlock => 'Delete block';

  @override
  String get map_wardriveInBackground => 'Run in background';

  @override
  String get map_wardriveContinuousGPS => 'Continuous GPS location';

  @override
  String get map_wardriveShowRepeaterCoverage =>
      'Show wardrive\'s coverage blocks';

  @override
  String get map_wardriveHideRepeaterCoverage =>
      'Hide wardrive\'s coverage blocks';

  @override
  String get mapCache_title => 'Offline Map Cache';

  @override
  String get mapCache_selectAreaFirst => 'Select an area to cache first';

  @override
  String get mapCache_noTilesToDownload => 'No tiles to download for this area';

  @override
  String get mapCache_downloadTilesTitle => 'Download tiles';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Download $count tiles for offline use?';
  }

  @override
  String get mapCache_downloadAction => 'Download';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Cached $count tiles';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Cached $downloaded tiles ($failed failed)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Clear offline cache';

  @override
  String get mapCache_clearOfflineCachePrompt => 'Remove all cached map tiles?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline cache cleared';

  @override
  String get mapCache_noAreaSelected => 'No area selected';

  @override
  String get mapCache_cacheArea => 'Cache Area';

  @override
  String get mapCache_useCurrentView => 'Use Current View';

  @override
  String get mapCache_zoomRange => 'Zoom Range';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Estimated tiles: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Downloaded $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Download Tiles';

  @override
  String get mapCache_clearCacheButton => 'Clear Cache';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Failed downloads: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Cached tiles';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Cached tile summary';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Offline bulk downloads are disabled for $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Offline bulk downloads are disabled for $source in this app configuration.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Source: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Cached tiles for source: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Cached in selected area/zoom: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Approx cache size: $size';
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
  String get time_justNow => 'Just now';

  @override
  String time_minutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String time_daysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String get time_hour => 'hour';

  @override
  String get time_hours => 'hours';

  @override
  String get time_day => 'day';

  @override
  String get time_days => 'days';

  @override
  String get time_week => 'week';

  @override
  String get time_weeks => 'weeks';

  @override
  String get time_month => 'month';

  @override
  String get time_months => 'months';

  @override
  String get time_minutes => 'minutes';

  @override
  String get time_allTime => 'All Time';

  @override
  String get dialog_disconnect => 'Disconnect';

  @override
  String get dialog_disconnectConfirm =>
      'Are you sure you want to disconnect from this device?';

  @override
  String get login_repeaterLogin => 'Repeater Login';

  @override
  String get login_roomLogin => 'Room Server Login';

  @override
  String get login_password => 'Password';

  @override
  String get login_enterPassword => 'Enter password';

  @override
  String get login_showPassword => 'Show password';

  @override
  String get login_hidePassword => 'Hide password';

  @override
  String get login_savePassword => 'Save password';

  @override
  String get login_savePasswordSubtitle =>
      'Password will be stored securely on this device';

  @override
  String get login_repeaterDescription =>
      'The admin password unlocks settings and the CLI. A guest password (or blank) shows status only.';

  @override
  String get login_roomDescription =>
      'Enter the room password for guest or admin access.';

  @override
  String get login_advanced => 'Advanced';

  @override
  String get login_routing => 'Routing';

  @override
  String get login_routingMode => 'Routing mode';

  @override
  String get login_autoUseSavedPath => 'Auto (use saved path)';

  @override
  String get login_forceFloodMode => 'Force Flood Mode';

  @override
  String get login_managePaths => 'Manage Paths';

  @override
  String get login_login => 'Login';

  @override
  String login_attempt(int current, int max) {
    return 'Attempt $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Login failed: $error';
  }

  @override
  String get login_failedMessage =>
      'Login failed. Either the password is incorrect or the repeater is unreachable.';

  @override
  String get common_reload => 'Reload';

  @override
  String get common_clearSearch => 'Clear search';

  @override
  String get path_currentPathLabel => 'Current path';

  @override
  String get path_noRepeatersFound => 'No repeaters or room servers found.';

  @override
  String get repeater_management => 'Repeater Management';

  @override
  String get room_management => 'Room Server Management';

  @override
  String get repeater_guest => 'Repeater Information';

  @override
  String get room_guest => 'Room Server Information';

  @override
  String get repeater_managementTools => 'Management Tools';

  @override
  String get repeater_guestTools => 'Guest Tools';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GUEST';

  @override
  String get repeater_status => 'Status';

  @override
  String get repeater_statusSubtitle =>
      'View repeater status, stats, and neighbors';

  @override
  String get repeater_telemetry => 'Telemetry';

  @override
  String get repeater_telemetrySubtitle =>
      'View telemetry of sensors and system stats';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Send commands to the repeater';

  @override
  String get repeater_neighbors => 'Neighbors';

  @override
  String get repeater_neighborsSubtitle => 'View zero hop neighbors.';

  @override
  String get repeater_settings => 'Settings';

  @override
  String get repeater_settingsSubtitle => 'Configure repeater parameters';

  @override
  String get repeater_clockSyncAfterLogin => 'Clock sync after login';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Automatically send \"clock sync\" after a successful login';

  @override
  String get repeater_statusTitle => 'Repeater Status';

  @override
  String get repeater_routingMode => 'Routing mode';

  @override
  String get repeater_refresh => 'Refresh';

  @override
  String get repeater_statusRequestTimeout => 'Status request timed out.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Error loading status: $error';
  }

  @override
  String get repeater_systemInformation => 'System Information';

  @override
  String get repeater_battery => 'Battery';

  @override
  String get repeater_clockAtLogin => 'Clock (at login)';

  @override
  String get repeater_uptime => 'Uptime';

  @override
  String get repeater_queueLength => 'Queue Length';

  @override
  String get repeater_debugFlags => 'Debug Flags';

  @override
  String get repeater_radioStatistics => 'Radio Statistics';

  @override
  String get repeater_lastRssi => 'Last RSSI';

  @override
  String get repeater_lastSnr => 'Last SNR';

  @override
  String get repeater_noiseFloor => 'Noise Floor';

  @override
  String get repeater_txAirtime => 'TX Airtime';

  @override
  String get repeater_rxAirtime => 'RX Airtime';

  @override
  String get repeater_chanUtil => 'Channel Utilization';

  @override
  String get repeater_packetStatistics => 'Packet Statistics';

  @override
  String get repeater_sent => 'Sent';

  @override
  String get repeater_received => 'Received';

  @override
  String get repeater_duplicates => 'Duplicates';

  @override
  String get repeater_packetErrors => 'Packet Errors';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days days ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Total: $total, Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Direct: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Total: $total';
  }

  @override
  String get repeater_settingsTitle => 'Repeater Settings';

  @override
  String get repeater_basicSettings => 'Basic Settings';

  @override
  String get repeater_repeaterName => 'Repeater Name';

  @override
  String get repeater_repeaterNameHelper => 'Display name for this repeater';

  @override
  String get repeater_adminPassword => 'Admin Password';

  @override
  String get repeater_adminPasswordHelper => 'Full access password';

  @override
  String get repeater_guestPassword => 'Guest Password';

  @override
  String get repeater_guestPasswordHelper => 'Read-only access password';

  @override
  String get repeater_radioSettings => 'Radio Settings';

  @override
  String get repeater_frequencyMhz => 'Frequency (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX Power';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Bandwidth';

  @override
  String get repeater_spreadingFactor => 'Spreading Factor';

  @override
  String get repeater_codingRate => 'Coding Rate';

  @override
  String get repeater_locationSettings => 'Location Settings';

  @override
  String get repeater_latitude => 'Latitude';

  @override
  String get repeater_latitudeHelper => 'Decimal degrees (e.g., 37.7749)';

  @override
  String get repeater_longitude => 'Longitude';

  @override
  String get repeater_longitudeHelper => 'Decimal degrees (e.g., -122.4194)';

  @override
  String get repeater_features => 'Features';

  @override
  String get repeater_packetForwarding => 'Packet Forwarding';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Enable repeater to forward packets';

  @override
  String get repeater_guestAccess => 'Guest Access';

  @override
  String get repeater_guestAccessSubtitle => 'Allow read-only guest access';

  @override
  String get repeater_privacyMode => 'Privacy Mode';

  @override
  String get repeater_privacyModeSubtitle =>
      'Hide name/location in advertisements';

  @override
  String get repeater_advertisementSettings => 'Advertisement Settings';

  @override
  String get repeater_localAdvertInterval => 'Local Advertisement Interval';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get repeater_floodAdvertInterval => 'Flood Advertisement Interval';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours hours';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Encrypted Advertisement Interval';

  @override
  String get repeater_dangerZone => 'Danger Zone';

  @override
  String get repeater_rebootRepeater => 'Reboot Repeater';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Restart the repeater device';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Are you sure you want to reboot this repeater?';

  @override
  String get repeater_regenerateIdentityKey => 'Regenerate Identity Key';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Generate new public/private key pair';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'This will generate a new identity for the repeater. Continue?';

  @override
  String get repeater_eraseFileSystem => 'Erase File System';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Format the repeater file system';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'WARNING: This will erase all data on the repeater. This cannot be undone!';

  @override
  String get repeater_eraseSerialOnly =>
      'Erase is only available over serial console.';

  @override
  String repeater_commandSent(String command) {
    return 'Command sent: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Error sending command: $error';
  }

  @override
  String get repeater_confirm => 'Confirm';

  @override
  String get repeater_settingsSaved => 'Settings saved successfully';

  @override
  String get repeater_rxGain => 'Boosted RX gain';

  @override
  String get repeater_rxGainHelper =>
      'Higher sensitivity, more current draw (SX1262/SX1268 only)';

  @override
  String get repeater_refreshRxGain => 'Refresh boosted RX gain';

  @override
  String get repeater_multiAcks => 'Multi-ACKs';

  @override
  String get repeater_multiAcksSubtitle =>
      'Acknowledge messages over multiple paths for better delivery';

  @override
  String get repeater_refreshMultiAcks => 'Refresh multi-ACKs';

  @override
  String get repeater_networkHealth => 'Network health';

  @override
  String get repeater_loopDetect => 'Loop detection';

  @override
  String get repeater_loopDetectHelper =>
      'Drop flood packets that look like routing loops';

  @override
  String get repeater_loopDetectOff => 'Off';

  @override
  String get repeater_loopDetectMinimal => 'Minimal';

  @override
  String get repeater_loopDetectModerate => 'Moderate';

  @override
  String get repeater_loopDetectStrict => 'Strict';

  @override
  String get repeater_dutyCycle => 'Duty cycle';

  @override
  String get repeater_dutyCycleHelper => 'Maximum percentage of airtime';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Operator info';

  @override
  String get repeater_ownerInfoHelper => 'Public metadata for this repeater';

  @override
  String get repeater_refreshOwnerInfo => 'Refresh operator info';

  @override
  String get repeater_floodMax => 'Flood max hops';

  @override
  String get repeater_floodMaxHelper =>
      'Maximum hops a flood packet may travel (0-64)';

  @override
  String get repeater_advancedSettings => 'Advanced';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Tuning knobs for experienced operators';

  @override
  String get repeater_pathHashMode => 'Node ID size in paths';

  @override
  String get repeater_pathHashModeHelper =>
      'Size of this repeater\'s ID in the paths of adverts it sends: 1 byte (256 IDs, up to 64 hops), 2 bytes (65K IDs, up to 32 hops), 3 bytes (16M IDs, up to 21 hops). Does not affect forwarding; v1.14+ repeaters forward all sizes, but older firmware drops packets with 2- or 3-byte IDs.';

  @override
  String get repeater_keySettings => 'Change Identity Keys';

  @override
  String get repeater_keySettingsSubtitle =>
      'Change the public/private keypair';

  @override
  String get repeater_prvKey => 'Private key';

  @override
  String get repeater_prvKeyHelper =>
      'A new private key, a 128-character hex string.';

  @override
  String get repeater_generatePrvKey => 'Generate a random keypair';

  @override
  String get repeater_stopGeneratingPrvKey => 'Interrupt search for keypair';

  @override
  String get repeater_pubKey => 'Public key';

  @override
  String get repeater_pubKeyHelper =>
      'This is the public key that goes with the generated private key. You can\'t set this directly.';

  @override
  String get repeater_pubKeyPrefix => 'Desired prefix';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Find a public key that starts with these hex digits. Expected tries needed: $tries.';
  }

  @override
  String get repeater_txDelay => 'Flood TX delay';

  @override
  String get repeater_txDelayHelper =>
      'Retransmit spacing for flood traffic, as a multiplier of the packet\'s airtime (0-2, default 0.5). Higher = fewer collisions but slower delivery.';

  @override
  String get repeater_directTxDelay => 'Direct TX delay';

  @override
  String get repeater_directTxDelayHelper =>
      'Retransmit spacing for direct (non-flood) traffic, as a multiplier of the packet\'s airtime (0-2, default 0.3).';

  @override
  String get repeater_intThresh => 'Interference threshold';

  @override
  String get repeater_intThreshHelper =>
      'Threshold passed to the radio\'s noise-floor calibration so it rejects interference above this level. 0 disables — only raise if you see RX errors in a noisy band.';

  @override
  String get repeater_agcResetInterval => 'AGC reset interval';

  @override
  String get repeater_agcResetIntervalHelper =>
      'How often to reset the radio\'s automatic gain control to recover from a stuck gain state. Seconds, snapped down to a multiple of 4. 0 disables periodic resets.';

  @override
  String get repeater_actionsTitle => 'Actions';

  @override
  String get repeater_sendAdvert => 'Send flood advert';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Broadcast a flood advert through the network';

  @override
  String get repeater_sendAdvertZeroHop => 'Send zero-hop advert';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Broadcast a one-hop advert (no relays)';

  @override
  String get repeater_clockSync => 'Sync clock now';

  @override
  String get repeater_clockSyncSubtitle =>
      'Push your phone\'s time to the repeater';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action succeeded';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action failed: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Settings saved — reboot the repeater to apply';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Some settings failed: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Error saving settings: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Refresh Basic Settings';

  @override
  String get repeater_refreshRadioSettings => 'Refresh Radio Settings';

  @override
  String get repeater_refreshTxPower => 'Refresh TX power';

  @override
  String get repeater_refreshPacketForwarding => 'Refresh Packet Forwarding';

  @override
  String get repeater_refreshGuestAccess => 'Refresh Guest Access';

  @override
  String get repeater_refreshPrivacyMode => 'Refresh Privacy Mode';

  @override
  String get repeater_refreshAll => 'Refresh all';

  @override
  String get repeater_settingsNotLoaded =>
      'Settings haven\'t been loaded from this repeater yet.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Some settings could not be loaded. Use the refresh buttons to retry.';

  @override
  String repeater_refreshed(String label) {
    return '$label refreshed';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Error refreshing $label';
  }

  @override
  String get repeater_cliTitle => 'Repeater CLI';

  @override
  String get repeater_debugNextCommand => 'Debug Next Command';

  @override
  String get repeater_commandHelp => 'Command Help';

  @override
  String get repeater_clearHistory => 'Clear History';

  @override
  String get repeater_noCommandsSent => 'No commands sent yet';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Type a command below or use quick commands';

  @override
  String get repeater_enterCommandHint => 'Enter command...';

  @override
  String get repeater_previousCommand => 'Previous command';

  @override
  String get repeater_nextCommand => 'Next command';

  @override
  String get repeater_enterCommandFirst => 'Enter a command first';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI Command Frame';

  @override
  String repeater_cliCommandError(String error) {
    return 'Error: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Get Name';

  @override
  String get repeater_cliQuickGetRadio => 'Get Radio';

  @override
  String get repeater_cliQuickGetTx => 'Get TX';

  @override
  String get repeater_cliQuickNeighbors => 'Neighbors';

  @override
  String get repeater_cliQuickVersion => 'Version';

  @override
  String get repeater_cliQuickAdvertise => 'Advertise';

  @override
  String get repeater_cliQuickClock => 'Clock';

  @override
  String get repeater_cliQuickClockSync => 'Clock Sync';

  @override
  String get repeater_cliQuickDiscovery => 'Discover Neighbors';

  @override
  String get repeater_cliHelpAdvert => 'Sends an advertisement packet';

  @override
  String get repeater_cliHelpReboot =>
      'Reboots the device. (note, you\'ll prob get \'Timeout\' which is normal)';

  @override
  String get repeater_cliHelpClock =>
      'Displays current time per device\'s clock.';

  @override
  String get repeater_cliHelpPassword =>
      'Sets a new admin password for the device.';

  @override
  String get repeater_cliHelpVersion =>
      'Shows the device version and firmware build date.';

  @override
  String get repeater_cliHelpClearStats =>
      'Resets various stats counters to zero.';

  @override
  String get repeater_cliHelpSetAf => 'Sets the air-time-factor.';

  @override
  String get repeater_cliHelpSetTx =>
      'Sets LoRa transmit power in dBm. (reboot to apply)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Enables or disables the repeater role for this node.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Room server) If \'on\', then login in blank password will be allowed, but cannot Post to room. (just read only)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Sets the maximum number of hops of inbound flood packet (if >= max, packet is not forwarded)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Sets the Interference Threshold (in DB). Default is 14. Set to 0 to disable channel interference detection.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Sets the interval to reset the Auto Gain Controller. Set to 0 to disable.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Enables or disables the \'double ACKs\' feature.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Sets the timer interval in minutes to send a local (zero-hop) advertisement packet. Set to 0 to disable.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Sets the timer interval in hours to send a flood advertisement packet. Set to 0 to disable.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Sets/updates the guest password. (for repeaters, guest logins can send the \"Get Stats\" request)';

  @override
  String get repeater_cliHelpSetName => 'Sets the advertisement name.';

  @override
  String get repeater_cliHelpSetLat =>
      'Sets the advertisement map latitude. (decimal degrees)';

  @override
  String get repeater_cliHelpSetLon =>
      'Sets the advertisement map longitude. (decimal degrees)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Sets completely new radio params, and saves to preferences. Requires a \"reboot\" command to apply.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Sets (experimental) base (must be > 1 for effect) for applying slight delay to received packets, based on signal strength/score. Set to 0 to disable.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Sets a factor multiplied with time-on-air for a flood-mode packet and with a randomized slot system, to delay its forwarding. (to decrease likelihood of collisions)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Same as txdelay, but for applying a random delay to the forwarding of direct-mode packets.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Enable/Disable bridge.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Set delay before retransmitting packets.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Choose wether the bridge will retransmit received packets or transmitted packets.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Set serial link baudrate for rs232 bridges.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Set bridge secret for espnow bridges.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Sets custom factor to adjust reported battery voltage (only supported on select boards).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Sets temporary radio params for the given number of minutes, reverting to original radio params afterward. (does NOT save to preferences).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modifies the ACL. Removes matching entry (by pubkey prefix) if \"permissions\" is zero. Adds new entry if pubkey-hex is full length and is not currently in ACL. Updates entry by matching pubkey prefix. Permission bits vary per firmware role, but low 2 bits are: 0 (Guest), 1 (Read only), 2 (Read write), 3 (Admin)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Gets bridge type none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Starts packet logging to file system.';

  @override
  String get repeater_cliHelpLogStop => 'Stops packet logging to file system.';

  @override
  String get repeater_cliHelpLogErase =>
      'Erases the packet logs from file system.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Shows a list of other repeater nodes heard via zero-hop adverts. Each line is id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Removes first matching entry (by pubkey prefix (hex)), from neighbors list.';

  @override
  String get repeater_cliHelpRegion =>
      '(serial only) Lists all defined regions and current flood permissions.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'NOTE: this is a special multi-command invocation. Each subsequent command is a region name (indented with spaces to indicate parent hierarchy, with one space at minimum). Terminated by sending a blank line/command.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Searches for region with given name prefix (or \"*\" for the global scope). Replies with \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Adds or updates a region definition with given name.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Removes a region definition with given name. (must match exactly, and have no child regions)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Sets the \'F\'lood permission for the given region. (\'*\' for the global/legacy scope)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Removes the \'F\'lood permission for the given region. (NOTE: at this stage NOT advised to use this on the global/legacy scope!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Replies with the current \'home\' region. (Note applied anywhere yet, reserved for future)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Sets the \'home\' region.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Persists the region list/map to storage.';

  @override
  String get repeater_cliHelpGps =>
      'Gives status of gps. When gps is off, it replies only off, if on it replies with on, status, fix, sat count';

  @override
  String get repeater_cliHelpGpsOnOff => 'Toggles gps power state.';

  @override
  String get repeater_cliHelpGpsSync => 'Syncs node time with gps clock.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Sets node\'s position to gps coordinates and save preferences.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Gives location advert configuration of the node:\n- none: don\'t include location in adverts\n- share: share gps location (from SensorManager)\n- prefs: advert the location stored in preferences';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Sets location advert configuration.';

  @override
  String get repeater_commandsListTitle => 'Commands List';

  @override
  String get repeater_commandsListNote =>
      'NOTE: for the various \"set ...\" commands, there is also a \"get ...\" command.';

  @override
  String get repeater_general => 'General';

  @override
  String get repeater_settingsCategory => 'Settings';

  @override
  String get repeater_bridge => 'Bridge';

  @override
  String get repeater_logging => 'Logging';

  @override
  String get repeater_neighborsRepeaterOnly => 'Neighbors (Repeater only)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Region Management (Repeater only)';

  @override
  String get repeater_regionNote =>
      'Region commands have been introduced to manage region definitions and permissions.';

  @override
  String get repeater_gpsManagement => 'GPS Management';

  @override
  String get repeater_gpsNote =>
      'gps command has been introduced to manage location related topics.';

  @override
  String get repeater_getCategory => 'Get Values';

  @override
  String get repeater_powerMgmt => 'Power Management';

  @override
  String get repeater_sensors => 'Sensors';

  @override
  String get repeater_cliHelpPowerOff =>
      'Powers the device off. (no response expected)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Resets the clock to a known epoch and reboots the device.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Sends a zero-hop advertisement (immediate neighbors only).';

  @override
  String get repeater_cliHelpStartOta =>
      'Starts an over-the-air firmware update on supported boards.';

  @override
  String get repeater_cliHelpTime =>
      'Sets the device clock to the given Unix epoch seconds. Clock cannot move backwards.';

  @override
  String get repeater_cliHelpBoard =>
      'Shows the board manufacturer / hardware identifier.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Sends a node-discovery request to nearby neighbors. (Repeater only)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Shows whether powersaving mode is on or off.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Enables or disables powersaving mode (where supported).';

  @override
  String get repeater_cliHelpErase =>
      '(Serial only) Formats the device file system. Wipes all settings and contacts.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Sets the maximum allowed transmit duty cycle as a percentage (1-100). Internally adjusts the airtime factor.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Replaces the device identity private key. Reboot required to apply. Generates a new public key.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(SX126x only) Toggles boosted RX gain for improved sensitivity at higher current draw.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Sets the owner contact info string included in adverts. Use \'|\' for newlines.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Sets the path-hash mode: how many bytes of each hop\'s hash go into the path of floods this node sends. 0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Sets the routing loop-detection sensitivity: off, minimal, moderate, or strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Serial only) Quickly sets just the frequency. Reboot required. Prefer \"set radio\" for full radio params.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(ESPNow bridge only) Sets the WiFi channel (1-14) used by the bridge.';

  @override
  String get repeater_cliHelpGetName => 'Shows the configured node name.';

  @override
  String get repeater_cliHelpGetRole =>
      'Shows the firmware role (Repeater, Room Server, etc.).';

  @override
  String get repeater_cliHelpGetPublicKey => 'Shows the device public key.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Serial only) Shows the device private key. Treat as a secret.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Shows whether packet forwarding (repeater role) is on or off.';

  @override
  String get repeater_cliHelpGetTx => 'Shows the current TX power in dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Shows the configured radio frequency in MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Shows full radio params: freq, bandwidth, spreading factor, coding rate.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(SX126x only) Shows the RX boosted gain state.';

  @override
  String get repeater_cliHelpGetAf => 'Shows the current airtime factor.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Shows the current allowed duty cycle as a percentage.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Shows the channel interference threshold in dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Shows the AGC reset interval in seconds.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Shows whether double-ACK mode is on (1) or off (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Shows whether guest read-only access is allowed.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Shows the local advertisement interval in minutes.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Shows the flood advertisement interval in hours.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Shows the configured guest password.';

  @override
  String get repeater_cliHelpGetLat => 'Shows the configured latitude.';

  @override
  String get repeater_cliHelpGetLon => 'Shows the configured longitude.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Shows the rxdelay base value.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Shows the flood-mode txdelay factor.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Shows the direct-mode txdelay factor.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Shows the maximum flood hop count.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Shows the owner contact info string.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Shows the node ID size mode used in adverts (0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Shows the loop-detection sensitivity.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Serial only) Lists the access-control entries on a repeater.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Shows whether the bridge is enabled.';

  @override
  String get repeater_cliHelpGetBridgeDelay => 'Shows the bridge delay in ms.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Shows whether the bridge logs RX or TX packets.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(RS232 bridge only) Shows the bridge baud rate.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(ESPNow bridge only) Shows the bridge WiFi channel.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(ESPNow bridge only) Shows the bridge shared secret.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(NRF52 only) Shows the bootloader version.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Shows the ADC multiplier (battery-voltage scaling).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Reports whether the board has power-management support.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Shows the current power source: external or battery.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Shows the most recent reset and shutdown reasons.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Shows the boot-time battery voltage in mV.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Reads a custom sensor setting by key.';

  @override
  String get repeater_cliHelpSensorSet => 'Writes a custom sensor setting.';

  @override
  String get repeater_cliHelpSensorList =>
      'Lists all custom sensor settings, paginated from optional start index.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Shows the current default region scope.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Sets the default region scope. Use \"<null>\" to clear.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Lists regions that allow flood traffic.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Lists regions that deny flood traffic.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Serial only) Shows packet-level statistics.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Serial only) Shows radio statistics.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Serial only) Shows core firmware statistics.';

  @override
  String get telemetry_receivedData => 'Received Telemetry Data';

  @override
  String get telemetry_requestTimeout => 'Telemetry request timed out.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Error loading telemetry: $error';
  }

  @override
  String get telemetry_noData => 'No telemetry data available.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Channel $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Battery';

  @override
  String get telemetry_voltageLabel => 'Voltage';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU Temperature';

  @override
  String get telemetry_temperatureLabel => 'Temperature';

  @override
  String get telemetry_currentLabel => 'Current';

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
  String get telemetry_digitalInputLabel => 'Digital Input';

  @override
  String get telemetry_digitalOutputLabel => 'Digital Output';

  @override
  String get telemetry_analogInputLabel => 'Analog Input';

  @override
  String get telemetry_analogOutputLabel => 'Analog Output';

  @override
  String get telemetry_genericLabel => 'Generic Sensor';

  @override
  String get telemetry_luminosityLabel => 'Luminosity';

  @override
  String get telemetry_presenceLabel => 'Presence';

  @override
  String get telemetry_humidityLabel => 'Humidity';

  @override
  String get telemetry_accelerometerLabel => 'Accelerometer';

  @override
  String get telemetry_pressureLabel => 'Pressure';

  @override
  String get telemetry_altitudeLabel => 'Altitude';

  @override
  String get telemetry_frequencyLabel => 'Frequency';

  @override
  String get telemetry_percentageLabel => 'Percentage';

  @override
  String get telemetry_concentrationLabel => 'Concentration';

  @override
  String get telemetry_powerLabel => 'Power';

  @override
  String get telemetry_calculatedPowerLabel => 'Calculated power (V × I)';

  @override
  String get telemetry_distanceLabel => 'Distance';

  @override
  String get telemetry_energyLabel => 'Energy';

  @override
  String get telemetry_directionLabel => 'Direction';

  @override
  String get telemetry_timeLabel => 'Time';

  @override
  String get telemetry_gyrometerLabel => 'Gyrometer';

  @override
  String get telemetry_colourLabel => 'Colour';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Switch';

  @override
  String get telemetry_polylineLabel => 'Polyline';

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
  String get telemetry_autoFetchQuantity => 'Requests quantity';

  @override
  String get telemetry_error => 'Unable to retrieve data';

  @override
  String get neighbors_receivedData => 'Received Neighbors Data';

  @override
  String get neighbors_requestTimedOut => 'Neighbors request timed out.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Error loading neighbors: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Repeaters Neighbors';

  @override
  String get neighbors_noData => 'No neighbors data available.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Unknown $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Heard: $time ago';
  }

  @override
  String get channelPath_title => 'Packet Path';

  @override
  String get channelPath_viewMap => 'View map';

  @override
  String get channelPath_otherObservedPaths => 'Other Observed Paths';

  @override
  String get channelPath_repeaterHops => 'Repeater Hops';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Increased path trace timeout (10s*hops)';

  @override
  String get channelPath_noHopDetails =>
      'Hop details are not provided for this packet.';

  @override
  String get channelPath_messageDetails => 'Message Details';

  @override
  String get channelPath_senderLabel => 'Sender';

  @override
  String get channelPath_timeLabel => 'Time (received at)';

  @override
  String get channelPath_repeatsLabel => 'Repeats';

  @override
  String channelPath_pathLabel(int index) {
    return 'Path $index';
  }

  @override
  String get channelPath_observedLabel => 'Observed';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Observed path $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'No location data';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Unknown';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Direct';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 of $total hops';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed of $total hops';
  }

  @override
  String get channelPath_mapTitle => 'Path Map';

  @override
  String get channelPath_noRepeaterLocations =>
      'No repeater locations available for this path.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Path $index (Primary)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Path';

  @override
  String get channelPath_observedPathHeader => 'Observed Path';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'No hop details available for this packet.';

  @override
  String get channelPath_unknownRepeater => 'Unknown Repeater';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Waiting for transmission via radio, sec';

  @override
  String get community_title => 'Community';

  @override
  String get community_create => 'Create Community';

  @override
  String get community_createDesc =>
      'Create a new community and share via QR code.';

  @override
  String get community_join => 'Join';

  @override
  String get community_joinTitle => 'Join Community';

  @override
  String community_joinConfirmation(String name) {
    return 'Do you want to join the community \"$name\"?';
  }

  @override
  String get community_scanQr => 'Scan Community QR';

  @override
  String get community_scanInstructions =>
      'Point the camera at a community QR code';

  @override
  String get community_showQr => 'Show QR Code';

  @override
  String get community_publicChannel => 'Community Public';

  @override
  String get community_hashtagChannel => 'Community Hashtag';

  @override
  String get community_name => 'Community Name';

  @override
  String get community_enterName => 'Enter community name';

  @override
  String community_created(String name) {
    return 'Community \"$name\" created';
  }

  @override
  String community_joined(String name) {
    return 'Joined community \"$name\"';
  }

  @override
  String get community_qrTitle => 'Share Community';

  @override
  String community_qrInstructions(String name) {
    return 'Scan this QR code to join \"$name\"';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Community hashtag channels are only joinable by members of the community';

  @override
  String get community_invalidQrCode => 'Invalid community QR code';

  @override
  String get community_alreadyMember => 'Already a Member';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'You are already a member of \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Add Community Public Channel';

  @override
  String get community_addPublicChannelHint =>
      'Automatically add the public channel for this community';

  @override
  String get community_noCommunities => 'No communities joined yet';

  @override
  String get community_scanOrCreate =>
      'Scan a QR code or create a community to get started';

  @override
  String get community_manageCommunities => 'Manage Communities';

  @override
  String get community_delete => 'Leave Community';

  @override
  String community_deleteConfirm(String name) {
    return 'Leave \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'This will also delete $count channel(s) and their messages.';
  }

  @override
  String community_deleted(String name) {
    return 'Left community \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Regenerate Secret';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Regenerate the secret key for \"$name\"? All members will need to scan the new QR code to continue communicating.';
  }

  @override
  String get community_regenerate => 'Regenerate';

  @override
  String community_secretRegenerated(String name) {
    return 'Secret regenerated for \"$name\"';
  }

  @override
  String get community_updateSecret => 'Update Secret';

  @override
  String community_secretUpdated(String name) {
    return 'Secret updated for \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Scan the new QR code to update the secret for \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Add Community Hashtag';

  @override
  String get community_addHashtagChannelDesc =>
      'Add a hashtag channel for this community';

  @override
  String get community_selectCommunity => 'Select Community';

  @override
  String get community_regularHashtag => 'Regular Hashtag';

  @override
  String get community_regularHashtagDesc => 'Public hashtag (anyone can join)';

  @override
  String get community_communityHashtag => 'Community Hashtag';

  @override
  String get community_communityHashtagDesc => 'Private to community members';

  @override
  String community_forCommunity(String name) {
    return 'For $name';
  }

  @override
  String get listFilter_tooltip => 'Filter and sort';

  @override
  String get listFilter_sortBy => 'Sort by';

  @override
  String get listFilter_latestMessages => 'Latest messages';

  @override
  String get listFilter_heardRecently => 'Heard recently';

  @override
  String get listFilter_az => 'A-Z';

  @override
  String get listFilter_filters => 'Filters';

  @override
  String get listFilter_all => 'All';

  @override
  String get listFilter_favorites => 'Favorites';

  @override
  String get listFilter_addToFavorites => 'Add to favorites';

  @override
  String get listFilter_removeFromFavorites => 'Remove from favorites';

  @override
  String get listFilter_removeFromWardrive => 'Ignore in Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Return to Wardrive';

  @override
  String get listFilter_users => 'Users';

  @override
  String get listFilter_repeaters => 'Repeaters';

  @override
  String get listFilter_roomServers => 'Room servers';

  @override
  String get listFilter_unreadOnly => 'Unread only';

  @override
  String get listFilter_nodeContactsOnly => 'Node contacts only';

  @override
  String get listFilter_newGroup => 'New group';

  @override
  String get pathTrace_you => 'You';

  @override
  String get pathTrace_failed => 'Path trace failed.';

  @override
  String get pathTrace_notAvailable => 'Path trace not available.';

  @override
  String get pathTrace_refreshTooltip => 'Refresh Path Trace.';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Hop confirmed; echo not heard directly';

  @override
  String get pathTrace_someHopsNoLocation =>
      'One or more of the hops is missing a location!';

  @override
  String get pathTrace_clearTooltip => 'Clear path.';

  @override
  String get losSelectStartEnd => 'Select start and end nodes for LOS.';

  @override
  String losRunFailed(String error) {
    return 'Line-of-sight check failed: $error';
  }

  @override
  String get losClearAllPoints => 'Clear all points';

  @override
  String get losRunToViewElevationProfile =>
      'Run LOS to view elevation profile';

  @override
  String get losMenuTitle => 'LOS Menu';

  @override
  String get losMenuSubtitle => 'Tap nodes or long-press map for custom points';

  @override
  String get losShowDisplayNodes => 'Show display nodes';

  @override
  String get losCustomPoints => 'Custom points';

  @override
  String losCustomPointLabel(int index) {
    return 'Custom $index';
  }

  @override
  String get losPointA => 'Point A';

  @override
  String get losPointB => 'Point B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antenna A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antenna B: $value $unit';
  }

  @override
  String get losRun => 'Run LOS';

  @override
  String get losNoElevationData => 'No elevation data';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, clear LOS, min clearance $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, blocked by $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: checking...';

  @override
  String get losStatusNoData => 'LOS: no data';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total clear, $blocked blocked, $unknown unknown';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Elevation data unavailable for one or more samples.';

  @override
  String get losErrorInvalidInput =>
      'Invalid points/elevation data for LOS calculation.';

  @override
  String get losRenameCustomPoint => 'Rename custom point';

  @override
  String get losPointName => 'Point name';

  @override
  String get losShowPanelTooltip => 'Show LOS panel';

  @override
  String get losHidePanelTooltip => 'Hide LOS panel';

  @override
  String get losElevationAttribution =>
      'Elevation data: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Radio horizon';

  @override
  String get losLegendLosBeam => 'LOS beam';

  @override
  String get losLegendTerrain => 'Terrain';

  @override
  String get losBlockedSpotsTitle => 'Blocked spots';

  @override
  String get losBlockedSpotsHint =>
      'Tap a blocked spot to highlight it on the map.';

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
  String get losSelectedObstructionTitle => 'Selected obstruction';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Blocked by $obstruction $heightUnit, $distanceFromA from A and $distanceFromB from B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frequency';

  @override
  String get losFrequencyInfoTooltip => 'View calculation details';

  @override
  String get losFrequencyDialogTitle => 'Radio horizon calculation';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Starting from k=$baselineK at $baselineFreq MHz, the calculation adjusts the k-factor to $kFactor for the current $frequencyMHz MHz band, which defines the curved radio horizon cap.';
  }

  @override
  String get contacts_pathTrace => 'Path Trace';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_repeaterPathTrace => 'Path trace to repeater';

  @override
  String get contacts_repeaterPing => 'Ping repeater';

  @override
  String get contacts_roomPathTrace => 'Path trace to room server';

  @override
  String get contacts_roomPing => 'Ping room server';

  @override
  String get contacts_chatTraceRoute => 'Path trace route';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Trace route to $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Clipboard is empty.';

  @override
  String get contacts_invalidAdvertFormat => 'Invalid contact data';

  @override
  String get contacts_contactImported => 'Contact has been imported.';

  @override
  String get contacts_contactImportFailed => 'Failed to import contact.';

  @override
  String get discoveredContacts_export => 'Export discovered contacts';

  @override
  String get discoveredContacts_import => 'Import discovered contacts';

  @override
  String discoveredContacts_exported(String path) {
    return 'Exported discovered contacts to $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Failed to export discovered contacts: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Imported $count discovered contacts.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'No contacts found in import file.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Imported $imported discovered contacts. Skipped $skipped already known and $invalid unreadable entries.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'The file is not a discovered contacts export.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'The import file is too large (maximum $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Failed to import discovered contacts: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero Hop Advert';

  @override
  String get contacts_floodAdvert => 'Flood Advert';

  @override
  String get contacts_copyAdvertToClipboard => 'Copy self-link «meshcore://»';

  @override
  String get contacts_addContactFromClipboard =>
      'Add Contact by «meshcore://» link from clipboard';

  @override
  String get contacts_scanQrCode => 'Scan QR Code';

  @override
  String get contacts_scanQrInstructions =>
      'Point the camera at a MeshCore contact QR code';

  @override
  String get contacts_qrFromGallery => 'Scan QR from Gallery';

  @override
  String get contacts_noQrCodeFound =>
      'No QR code found in the selected image.';

  @override
  String get contacts_qrGalleryFailed => 'Could not open the gallery.';

  @override
  String get contacts_ShareContact => 'Copy contact to Clipboard';

  @override
  String get contacts_ShareContactZeroHop => 'Share contact by advert';

  @override
  String get contacts_zeroHopContactAdvertSent => 'Sent contact by advert.';

  @override
  String get contacts_zeroHopContactAdvertFailed => 'Failed to send contact.';

  @override
  String get contacts_contactAdvertCopied => 'Advert copied to Clipboard.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Copying advert to Clipboard failed.';

  @override
  String get notification_activityTitle => 'MeshCore Activity';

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
      other: 'channel messages',
      one: 'channel message',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'new nodes',
      one: 'new node',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'New $contactType discovered';
  }

  @override
  String get notification_receivedNewMessage => 'Received new message';

  @override
  String get notification_sharedLocation => 'Shared a location';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Shared a location: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reacted $emoji';
  }

  @override
  String get notification_sentGif => 'Sent a GIF';

  @override
  String get notification_sentImage => 'Sent an image';

  @override
  String get notification_actionReply => 'Reply';

  @override
  String get notification_actionMarkRead => 'Mark as read';

  @override
  String get notification_actionMuteChannel => 'Mute channel';

  @override
  String get notification_replyHint => 'Message';

  @override
  String get notification_you => 'You';

  @override
  String get notification_replyFailedTitle => 'Reply not sent';

  @override
  String get notification_replyNotConnected =>
      'Not connected to a radio. Reconnect in MeshCore Open and send your reply again.';

  @override
  String get notification_replyTooLong =>
      'Your reply is too long to send from a notification. Send it from MeshCore Open instead.';

  @override
  String get notification_replyUnavailable =>
      'This conversation is no longer on the connected radio.';

  @override
  String get notification_replySendFailed =>
      'Your reply may not have been sent. Check in MeshCore Open and try again.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open isn\'t running. Open it and send your reply again.';

  @override
  String get settings_gpxExportRepeaters =>
      'Export repeaters / room server to GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exports repeaters / roomserver with a location to GPX file.';

  @override
  String get settings_gpxExportContacts => 'Export companions to GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Exports companions with a location to GPX file.';

  @override
  String get settings_gpxExportAll => 'Export all contacts to GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Exports all contacts with a location to GPX file.';

  @override
  String get settings_gpxExportSuccess => 'Successfully exported GPX file.';

  @override
  String get settings_gpxExportNoContacts => 'No contacts to export.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Not supported on your device/OS';

  @override
  String get settings_gpxExportError => 'There was an error when exporting.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Repeater & room server locations';

  @override
  String get settings_gpxExportChat => 'Companion locations';

  @override
  String get settings_gpxExportAllContacts => 'All contacts locations';

  @override
  String get settings_gpxExportShareText =>
      'Map data exported from meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open GPX map data export';

  @override
  String get snrIndicator_nearByRepeaters => 'Nearby Repeaters';

  @override
  String get snrIndicator_lastSeen => 'Last seen';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Repeaters your radio heard directly, most recently heard first.';

  @override
  String get snrIndicator_unknownRepeater => 'Unknown repeater';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'This repeater isn\'t in your contacts yet. Its name, location and options appear once your radio receives its advert.';

  @override
  String get contactsSettings_title => 'Contacts settings';

  @override
  String get contactsSettings_autoAddTitle => 'Automatic Discovery';

  @override
  String get contactsSettings_otherTitle => 'Other contact related settings';

  @override
  String get contactsSettings_autoAddUsersTitle => 'Auto-add users';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Allow the companion to automatically add discovered users.';

  @override
  String get contactsSettings_autoAddRepeatersTitle => 'Auto-add repeaters';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Allow the companion to automatically add discovered repeaters.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Auto-add room servers';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Allow the companion to automatically add discovered room servers.';

  @override
  String get contactsSettings_autoAddSensorsTitle => 'Auto-add sensors';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Allow the companion to automatically add discovered sensors.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Overwrite Oldest';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'When the contact list is full, the oldest non-favorited contact will be replaced.';

  @override
  String get discoveredContacts_Title => 'Add discovered contacts';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Evict discovered contacts';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'When enabled, the app removes the oldest discovered contacts once the discovery list reaches its limit of $limit entries.';
  }

  @override
  String get discoveredContacts_noMatching => 'No matching contacts';

  @override
  String get discoveredContacts_searchHint => 'Search discovered contacts';

  @override
  String get discoveredContacts_contactAdded => 'Contact added';

  @override
  String get discoveredContacts_addContact => 'Add Contact';

  @override
  String get discoveredContacts_copyContact => 'Copy Contact to clipboard';

  @override
  String get discoveredContacts_deleteContact => 'Delete Discovered Contact';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Delete All Discovered Contacts';

  @override
  String get discoveredContacts_discoverDevices => 'Discover devices';

  @override
  String get discoveredContacts_requestName => 'Request name';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Failed to request the repeater name';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Failed to discover devices: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Are you sure you want to delete all discovered contacts?';

  @override
  String get discoveredContacts_scan => 'Scan for nearby nodes';

  @override
  String get discoveredContacts_scanTitle => 'Nearby nodes';

  @override
  String get discoveredContacts_scanExplanation =>
      'Asks nodes within direct radio range to identify themselves. Repeaters and sensors answer. Room servers and companions usually don\'t.';

  @override
  String get discoveredContacts_scanning => 'Scanning…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes found',
      one: '1 node found',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'No nodes answered. Repeaters limit how often they reply, so try again in a minute.';

  @override
  String get discoveredContacts_scanAgain => 'Scan again';

  @override
  String get discoveredContacts_scanFailed =>
      'Could not send the scan request.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Signal $snr dB · they heard us at $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Already in contacts';

  @override
  String get discoveredContacts_scanNameLater =>
      'Name appears after its next advert';

  @override
  String get chat_sendCooldown => 'Please wait a moment before sending again.';

  @override
  String get appSettings_jumpToOldestUnread => 'Jump to oldest unread';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'When opening a chat with unread messages, scroll to the first unread instead of the latest.';

  @override
  String get appSettings_languageHu => 'Hungarian';

  @override
  String get appSettings_languageJa => 'Japanese';

  @override
  String get appSettings_languageKo => 'Korean';

  @override
  String get radioStats_tooltip => 'Radio & mesh stats';

  @override
  String get radioStats_screenTitle => 'Radio stats';

  @override
  String get radioStats_sectionSignal => 'Signal';

  @override
  String get radioStats_sectionAirtime => 'Airtime';

  @override
  String get radioStats_notConnected =>
      'Connect to a device to view radio statistics.';

  @override
  String get radioStats_firmwareTooOld =>
      'Radio statistics require companion firmware v8 or newer.';

  @override
  String get radioStats_waiting => 'Waiting for data…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Noise floor: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Last RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Last SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'TX airtime (total): $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'RX airtime (total): $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Noise floor (dBm) over recent samples.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Noise floor: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Fetching radio stats…';

  @override
  String get radioStats_settingsTile => 'Radio stats';

  @override
  String get radioStats_settingsSubtitle =>
      'Noise floor, RSSI, SNR, and airtime';

  @override
  String get translation_title => 'Translation';

  @override
  String get translation_enableTitle => 'Enable translation';

  @override
  String get translation_enableSubtitle =>
      'Translate incoming messages and allow pre-send translation.';

  @override
  String get translation_composerTitle => 'Translate before sending';

  @override
  String get translation_composerSubtitle =>
      'Controls the default state of the composer translation icon.';

  @override
  String get translation_autoIncomingTitle =>
      'Auto-translate incoming messages';

  @override
  String get translation_autoIncomingSubtitle =>
      'Translates Messages for notification and for chat or channel automatically.';

  @override
  String get translation_translateMessage => 'Translate message';

  @override
  String get translation_targetLanguage => 'Target language';

  @override
  String get translation_useAppLanguage => 'Use app language';

  @override
  String get translation_downloadedModelLabel => 'Downloaded model';

  @override
  String get translation_presetModelLabel => 'Preset Hugging Face model';

  @override
  String get translation_manualUrlLabel => 'Manual model URL';

  @override
  String get translation_downloadModel => 'Download model';

  @override
  String get translation_downloading => 'Downloading...';

  @override
  String get translation_working => 'Working...';

  @override
  String get translation_stop => 'Stop';

  @override
  String get translation_mergingChunks =>
      'Merging downloaded chunks into final file...';

  @override
  String get translation_downloadedModels => 'Downloaded models';

  @override
  String get translation_deleteModel => 'Delete model';

  @override
  String get translation_modelDownloaded => 'Translation model downloaded.';

  @override
  String get translation_downloadStopped => 'Download stopped.';

  @override
  String translation_downloadFailed(String error) {
    return 'Download failed: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Enter a model URL first.';

  @override
  String get scanner_linuxPairingShowPin => 'Show PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Hide PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth Pairing PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Enter PIN for $deviceName (leave blank if none).';
  }

  @override
  String get translation_messageTranslation => 'Message translation';

  @override
  String get translation_translateBeforeSending => 'Translate before sending';

  @override
  String get translation_composerEnabledHint =>
      'Messages will be translated before send.';

  @override
  String get translation_composerDisabledHint =>
      'Send messages in the original typed language.';

  @override
  String translation_translateTo(String language) {
    return 'Translate to $language';
  }

  @override
  String get translation_translationOptions => 'Translation options';

  @override
  String get translation_systemLanguage => 'System language';

  @override
  String get background_serviceTitle => 'MeshCore running';

  @override
  String get background_serviceText => 'Keeping node connected';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Deleted $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Failed to delete: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Failed to update channel: $error';
  }

  @override
  String get channels_mcmpCompression => 'MCMP compression';

  @override
  String get channels_mcmpCompressionDescription =>
      'Using mesh-compressor model';

  @override
  String get channels_copyPath => 'Copy message path';

  @override
  String get channels_copyPathExtended => 'Copy message path (extended)';

  @override
  String get channels_copiedPath => 'Message path copied';

  @override
  String get channels_copyPathFailed => 'Copying message path failed';

  @override
  String get settings_copyMsgPathTitle => 'Configure message path copying';

  @override
  String get settings_copyMsgPathDscr =>
      'Edit the template for generating message path information from the channel';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Edit template';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Use placeholder templates:\n%hopInd% - hop index\n%hopKey% - hop prefix\n%hopName% - hop name\n%collisionMarker% - repeater collision marker\n%div% - divider (skips for last hop)\n%hops% - hops quantity\n\\n - line break';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Final message';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Placeholders:\n%senderName% - visible sender name\n%path% - final formed path\n%hops% - hops quantity\n\\n - line break';

  @override
  String get settings_channelsSendAsBinary =>
      'Send extended data as binary (channels)';

  @override
  String get settings_dmSendAsBinary =>
      'Send extended data as binary (direct messages)';

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Repeater';

  @override
  String get contact_typeRoom => 'Room';

  @override
  String get contact_typeSensor => 'Sensor';

  @override
  String get contact_typeUnknown => 'Unknown';

  @override
  String get map_zoomIn => 'Zoom in';

  @override
  String get map_zoomOut => 'Zoom out';

  @override
  String get map_centerMap => 'Center map';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth requires a Chromium browser';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS confirmed';

  @override
  String get pathTrace_legendInferred => 'Inferred position';

  @override
  String get pathMap_viewSingle => 'Single';

  @override
  String get pathMap_viewCombined => 'Combined';

  @override
  String get pathMap_play => 'Play';

  @override
  String get pathMap_pause => 'Pause';

  @override
  String get pathMap_replay => 'Replay';

  @override
  String get pathMap_stepBack => 'Previous hop';

  @override
  String get pathMap_stepForward => 'Next hop';

  @override
  String get pathMap_animationOn => 'Show packet animation';

  @override
  String get pathMap_animationOff => 'Hide packet animation';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Hop $current of $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Observed paths: $count';
  }

  @override
  String get pathMap_primary => 'Primary';

  @override
  String pathMap_alternate(int index) {
    return 'Alt $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops',
      one: '1 hop',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Shared segment';

  @override
  String get pathMap_legendEstimated => 'Estimated segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Used by $count paths';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hops have no location — the shown path is partial',
      one: '1 hop has no location — the shown path is partial',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Show all';

  @override
  String get pathMap_hidePath => 'Hide path';

  @override
  String get pathMap_showPath => 'Show path';

  @override
  String get pathMap_collapsePanel => 'Collapse panel';

  @override
  String get pathMap_expandPanel => 'Expand panel';

  @override
  String get pathMap_expandHopList => 'Expand hop list';

  @override
  String get pathMap_showMap => 'Show map';

  @override
  String get pathMap_noLocation => 'No location';

  @override
  String get pathMap_followPacket => 'Lock view to packet';

  @override
  String get pathMap_unfollowPacket => 'Unlock view from packet';

  @override
  String get chat_canvas => 'MCOimg canvas';

  @override
  String get chat_canvasV4Title => 'MCOimg v4 vector canvas';

  @override
  String get chat_canvasV4SetupTitle => 'New vector canvas';

  @override
  String get chat_canvasV4Grid => 'Coordinate grid';

  @override
  String get chat_canvasV4GridDescription =>
      'A smaller grid reduces payload size; a larger grid improves figure placement precision.';

  @override
  String get chat_canvasV4Background => 'Background';

  @override
  String get chat_canvasV4Transparent => 'Transparent';

  @override
  String get chat_canvasV4Fill => 'Fill';

  @override
  String get chat_canvasV4Stroke => 'Stroke';

  @override
  String get chat_canvasV4StrokeWidth => 'Stroke width';

  @override
  String get chat_canvasV4Closed => 'Close figure';

  @override
  String get chat_canvasV4HideFigure => 'Hide figure';

  @override
  String get chat_canvasV4ShowFigure => 'Show figure';

  @override
  String get chat_canvasV4MoveUp => 'Move up';

  @override
  String get chat_canvasV4MoveDown => 'Move down';

  @override
  String get chat_canvasV4Objects => 'Figures';

  @override
  String get chat_canvasV4NoObjects => 'There are no figures on the canvas yet';

  @override
  String get chat_canvasV4Calculate => 'Calculate final image';

  @override
  String get chat_canvasV4Redo => 'Redo';

  @override
  String get chat_canvasV4CanvasSettings => 'Canvas settings';

  @override
  String get chat_canvasV4InvalidSize => 'From 1 to 256';

  @override
  String get chat_canvasV4LoadReference => 'Load reference image';

  @override
  String get chat_canvasV4HideReference => 'Hide reference image';

  @override
  String get chat_canvasV4ShowReference => 'Show reference image';

  @override
  String get chat_canvasV4RemoveReference => 'Remove reference image';

  @override
  String get chat_canvasV4ReferenceNotEncoded =>
      'Reference image is not included in payload';

  @override
  String get chat_canvasV4PaletteFull => 'The document already uses 64 colors';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes bytes';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'Payload exceeds the available size by $bytes bytes';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Apply style';

  @override
  String get chat_canvasV4WaveHint => 'Select the wave start, end, and depth';

  @override
  String get chat_canvasV4ToolSelect => 'Select and move';

  @override
  String get chat_canvasV4ToolDot => 'Dot';

  @override
  String get chat_canvasV4ToolPencil => 'Pencil';

  @override
  String get chat_canvasV4ToolLine => 'Line';

  @override
  String get chat_canvasV4ToolPolyline => 'Polyline';

  @override
  String get chat_canvasV4PolylineHint =>
      'Place contour vertices. Tap the first vertex or choose how to finish.';

  @override
  String get chat_canvasV4FinishOpen => 'Finish open';

  @override
  String get chat_canvasV4FinishClosed => 'Close shape';

  @override
  String get chat_canvasV4ToolRect => 'Rectangle';

  @override
  String get chat_canvasV4ToolEllipse => 'Ellipse';

  @override
  String get chat_canvasV4ToolCircle => 'Circle';

  @override
  String get chat_canvasV4ToolWave => 'Wave';

  @override
  String get chat_canvasCrop => 'Crop/expand';

  @override
  String get chat_canvasResize => 'Scale';

  @override
  String get chat_canvasUnlockSize => 'Unlock canvas size';

  @override
  String get chat_canvasFormatVer => 'Codec version';

  @override
  String get chat_canvasPalette => 'Palette';

  @override
  String get chat_canvasPaletteShow => 'Show palette';

  @override
  String get chat_canvasPaletteMode => 'Palette preset';

  @override
  String get chat_canvasPaletteDynamic => 'Dynamic';

  @override
  String get chat_canvasPaletteDynamicProfile => 'Base set for dynamic palette';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Colours actually used';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Please note! Use the dynamic palette wisely! It is primarily intended for images with gradients, to create a smaller palette and use colours that do not belong to the same base palette. For reference: a smaller base palette reduces the cost of encoding information about the shades used, and a smaller total number of colours reduces the cost of each pixel on the canvas.';

  @override
  String get chat_canvasPaletteAlpha => 'Transparency color';

  @override
  String get chat_canvasChangeSize => 'Change canvas size';

  @override
  String get chat_canvasTrim => 'Trim empty';

  @override
  String get chat_canvasWidth => 'Width';

  @override
  String get chat_canvasHeight => 'Height';

  @override
  String get chat_canvasGridShow => 'Show grid';

  @override
  String get chat_canvasRulerShow => 'Show ruler';

  @override
  String get chat_canvasGridColor => 'Grid color';

  @override
  String get chat_canvasSave => 'Save to file';

  @override
  String get chat_canvasLoad => 'Load from file';

  @override
  String get chat_formatBold => 'Bold';

  @override
  String get chat_formatItalic => 'Italic';

  @override
  String get chat_formatUnderline => 'Underline';

  @override
  String get chat_formatStrikethrough => 'Strikethrough';

  @override
  String get chat_formatMono => 'Monospace';

  @override
  String get chat_formatColor => 'Text colour';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Failed to send – payload exceeded by $count bytes. Please reduce the number of details or the canvas size.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Current payload: $payload';
  }

  @override
  String get chat_canvasActive => 'Show canvas';

  @override
  String get chat_canvasShowLockBtn => 'Show canvas block button';

  @override
  String get chat_canvasSendToEdit => 'Send to canvas';

  @override
  String get chat_canvasSendToGallery => 'Save to gallery';

  @override
  String get chat_canvasGalleryShowPNG => 'Show source (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Show as Bin';

  @override
  String get chat_canvasGalleryRemove => 'Remove';

  @override
  String get chat_canvasGalleryRemoveConfirm => 'Remove image from gallery?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'MCOimg format version: $received, current codec supports up to $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Save to binary file';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Failed to send – payload exceeded by $count bytes. Please edit the image and try again.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Compression level';

  @override
  String get chat_canvasCompressionLevelNormal => 'Normal';

  @override
  String get chat_canvasCompressionLevelHigh => 'High';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Extreme';

  @override
  String get chat_showHops => 'Show hops';

  @override
  String get settings_modSettings => 'Modification Settings';

  @override
  String get settings_modSettingsSubtitle =>
      'This section contains options added by MCOa that are not part of the original meshcore_open';

  @override
  String get settings_modSettingsGeneral => 'General';

  @override
  String get settings_modSettingsVisual => 'Visual';

  @override
  String get settings_modSettingsMessaging => 'Messaging';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Version';

  @override
  String get settings_mcmp_useSign => 'Message signing';

  @override
  String get settings_mcmp_signed => 'Using signature verification';

  @override
  String get settings_mcmp_noSign => 'No signature';

  @override
  String get settings_mcmp_senderNameCollision => 'Sender isn\'t unique!';

  @override
  String get chat_mcmpSignatureValid => 'Signature is valid';

  @override
  String get chat_mcmpSignatureInvalid => 'Invalid signature!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'Signature can\'t be verified — sender is not in contacts';

  @override
  String get chat_mcmpSignatureTransport =>
      'Authenticated by encrypted transport';

  @override
  String get chat_mcmpManualRecheckSign => 'Manually recheck signature';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Signature checking';

  @override
  String get chat_mcmpSigningFailed => 'Failed to sign the message';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3 answer to';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP timestamp';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'MCMP-timestamp differs from packet timestamp by $time seconds';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'Signed MCMP-timestamp significantly differs from receiving time by $time seconds';
  }

  @override
  String get chat_timestampPacket => 'Packet timestamp';

  @override
  String get settings_modSettingsMCOimgSettings => 'MCOimg settings';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: show format version badge';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: show coding algorithm badge';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: show image weight (bytes)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: show resolution';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Display original images instead of LoRa versions';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Scale original images in chats';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Limiting of lottie-replacements size';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Scale as Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Sharp original images in chats';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Attention! Disables GIF animation!';

  @override
  String get settings_modSettingsHideChInd => 'Hide channel index';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Show sender name in channel preview';

  @override
  String get settings_modSettingsHideRadioStats => 'Hide header radio stats';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'SNR indicator: trigger on all repeater responses, not just adverts';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Show quotes in incoming messages as mentions';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Simplified style of mentions in messages visual';

  @override
  String get settings_modSettingsSharedMsgHistory => 'Shared messages history';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Combining the history of messages received from different devices; the final history is stored only in the application';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Disabled';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Only channels';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Only contacts';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'All chats';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Show compression ratio';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'Also take into account senderName';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Hide map zoom panel';

  @override
  String get settings_modSettingsVisualShowMsgRegion => 'Show message region';

  @override
  String channels_messageRegion(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'unknown';

  @override
  String get channels_messageRegionNotMatchesWithKnown => 'no matches';

  @override
  String get channels_messageRegionEmpty => 'unset';

  @override
  String get settings_defaultRegionScope => 'Default region scope';

  @override
  String get settings_defaultRegionScopeChanged =>
      'Default region scope changed';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'Change default region scope failed';

  @override
  String get settings_defaultRegionScopeEmpty => 'Currently unset';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Please wait until synchronization complete';

  @override
  String get common_reset => 'Reset';

  @override
  String get connection_autoconnect => 'Autoconnect';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'No retranslations heard for $time seconds.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Display messages as unsent if no retranslations heard within seconds:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Attention! Due to a mechanism in a node\'s firmware, messages for channels larger than ~133 bytes cannot physically receive self-repeats and will always be marked as failed! Please, use this option in conjunction with the payload limit in the app settings!';

  @override
  String get settings_selfTelemetryShow => 'Check sensors';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Channels sorting by unread messages';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'Keep TCP-connection alive in background';

  @override
  String get settings_modSettingsDPIchange => 'DPI change';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Apply to icons';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Monochrome sender names';

  @override
  String get chat_MCOimgOpenGallery => 'Open MCOimg gallery';

  @override
  String get chat_additionalActions => 'Chat actions menu';

  @override
  String get mcogallery_buildStickerPack => 'Build your own sticker pack';

  @override
  String get mcogallery_common => 'Common';

  @override
  String get mcogallery_addPack => 'Add package';

  @override
  String get mcogallery_removePack => 'Remove package';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Confirm removal of the «$name» pack?';
  }

  @override
  String get mcogallery_addGroup => 'Add group';

  @override
  String get mcogallery_removeGroup => 'Remove group';

  @override
  String get mcogallery_showLora => 'Show LoRa-variant';

  @override
  String get mcogallery_showPacked => 'Show improved variant';

  @override
  String get chat_sendSelfContact => 'Send self contact';

  @override
  String get chat_sendContact => 'Share contact';

  @override
  String get chat_addContact => 'Add contact';

  @override
  String get chat_updateSharedContact => 'Update contact';

  @override
  String get chat_sureToReplaceContact =>
      'Contact is already exists, replace it?';

  @override
  String get contacts_addContactByPubkey => 'Add contact by pubkey';

  @override
  String get contacts_addContactByPubkey_contactType => 'Contact type';

  @override
  String get chat_contactIsYou => 'It is you';

  @override
  String chat_contactType(String contacttype) {
    return 'Contact type: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Node';

  @override
  String get chat_contactTypeRepeater => 'Repeater';

  @override
  String get chat_contactTypeRoom => 'Room-server';

  @override
  String get chat_contactTypeSensor => 'Sensor';

  @override
  String get chat_myLocation => 'Share my location';

  @override
  String get chat_locationFromMap => 'Share location from map';

  @override
  String get settings_modSettingsRoomServer => 'Room-servers and contacts';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Show room-servers with messages history against channels in single screen';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Show contacts with messages history against channels in single screen';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Keep the existing drag-and-drop functionality: changing the order of channels changes their order on the node, and you cannot sort contacts or servers';

  @override
  String get settings_modSettingsMapAndLocation => 'Map and location';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Always request location when opening maps';

  @override
  String get settings_modSettingsExactQuote =>
      'Use precise quotes for regular messages';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Bytes limit for precise quote';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'Default limit is 30. In addition to limit, 5 bytes will be added to format quote for clients that do not support this feature';

  @override
  String get settings_appSettingsCustomChemistry => 'Custom';

  @override
  String get map_clearDiscoveredContactsCache => 'Clear nodes local cache';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Are you sure you want to clear the cache of discovered contacts? This will not affect the contacts on the node itself.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Repeater\'s activity';

  @override
  String get app_connectionLostReconnect =>
      'Connection to node is lost; reconnecting...';

  @override
  String get app_connectionLostReconnected => 'Reconnected to node';

  @override
  String get app_connectionLostBreaked => 'Connection to node was broken';

  @override
  String get contacts_batchOperations => 'Batch operations';

  @override
  String get contacts_batchOperations_notSelected =>
      'You have not selected any contacts for processing!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Remove selected contacts from node?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Remove the selected contacts? Contacts not stored on the node will be removed from the local cache.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'Selected contacts have been removed';

  @override
  String get contacts_batchOperations_removeFail =>
      'Failed to remove contacts – please check the contact list again';

  @override
  String get contacts_batchOperations_commonSuccess =>
      'Operation completed successfully';

  @override
  String get contacts_batchOperations_commonFail => 'Operation failed';

  @override
  String get contacts_batchOperations_selectFiltered => 'Select filtered';

  @override
  String get chat_searchMessages => 'Search messages';

  @override
  String get chat_searchMessages_placeholder =>
      'From 3 characters, case-insensitive';

  @override
  String get chat_searchMessages_results => 'Search results';

  @override
  String chat_searchMessages_results_found(int count) {
    return '$count messages found';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Channel $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Room $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Chat with $name';
  }

  @override
  String get app_offline => 'Offline';

  @override
  String get app_offline_unableToMessage =>
      'You cannot send messages or perform other actions while offline';

  @override
  String get app_offline_sharedMode => 'Combined history';

  @override
  String get settings_infoHardware => 'Hardware';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3.0-4.35V)';

  @override
  String get chat_sendImage => 'Send image';

  @override
  String get chat_imagePickFailed => 'Couldn\'t open that image';

  @override
  String get imageMessages_enableTitle => 'Enable image messages';

  @override
  String get imageMessages_enableSubtitle =>
      'Send images over the mesh. Requires a one-time image model download.';

  @override
  String get imageMessages_modelSectionTitle => 'Image model';

  @override
  String get imageMessages_downloadModel => 'Download';

  @override
  String get imageMessages_cancelDownload => 'Cancel';

  @override
  String get imageMessages_removeModel => 'Remove model';

  @override
  String get imageMessages_modelReady => 'Ready';

  @override
  String get imageMessages_modelNotPublished =>
      'Not published yet — this build cannot download it.';

  @override
  String get imageMessages_downloadFailed =>
      'The image model could not be downloaded.';

  @override
  String get imageMessages_autoProcessTitle => 'Process images automatically';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Reconstruct every image as soon as it arrives. Uses about 2 GB of memory for a second each time; leave off to reconstruct with a tap instead.';

  @override
  String get imageSend_title => 'Send image';

  @override
  String get imageSend_cropNote =>
      'Resized to 512 × 512 · aspect ratio not preserved';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Compressed to about $bytes bytes. The receiver\'s model reconstructs it, so details will differ.';
  }

  @override
  String get imageSend_viewOriginal => 'Original';

  @override
  String get imageSend_viewReconstruction => 'What recipients see';

  @override
  String get imageSend_reconstructionUnavailable =>
      'This device can\'t preview the reconstruction.';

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
      'The image model isn\'t downloaded yet. Download it in Settings to send images.';

  @override
  String get imageSend_originalSize => 'Original';

  @override
  String get imageSend_onAirSize => 'On air';

  @override
  String get imageSend_quality => 'Quality';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'High';

  @override
  String get imageSend_packetsLabel => 'Packets';

  @override
  String get imageSend_airtimeLabel => 'Time on air';

  @override
  String get imageSend_sizeLabel => 'Payload';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'packets',
      one: 'packet',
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
  String get imageSend_radioUnknownTitle => 'Radio settings unknown';

  @override
  String get imageSend_radioUnknownBody =>
      'Connect to a device so the time on air can be calculated.';

  @override
  String get imageSend_longSendTitle => 'Long transmission';

  @override
  String imageSend_longSendBody(String duration) {
    return 'This will hold the channel for about $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood routing: every repeater in range retransmits each packet, so the channel stays busy longer than this.';

  @override
  String get imageSend_parityTitle => 'Add recovery packet';

  @override
  String get imageSend_paritySubtitle =>
      'One extra packet. Group messages are not acknowledged, so this lets the receiver rebuild the image if a single packet is lost.';

  @override
  String get imageSend_send => 'Send';

  @override
  String get imageSend_cancel => 'Cancel';

  @override
  String get imageSend_encodeFailed => 'This image could not be encoded.';

  @override
  String get imageSend_codecDownloading =>
      'The image model is still downloading.';

  @override
  String get imageSend_codecUnavailable =>
      'Image sending is not available on this device.';

  @override
  String get imageSend_codecDisabled =>
      'Image messages are turned off in settings.';

  @override
  String get imageSend_deviceUnsupported =>
      'This radio cannot send image packets. Connect a device running companion firmware v1.15.0 or newer.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Images travel as group data, so they can only be sent to a channel — not in a direct message.';

  @override
  String get imageSend_tooLarge =>
      'That image encoded to more packets than the mesh format allows.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'packets',
      one: 'packet',
    );
    return 'Image sent as $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'The image could not be sent: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Sending image — packet $sent of $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Node $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received of $total packets';
  }

  @override
  String get receivedImage_queued => 'Waiting to decode';

  @override
  String get receivedImage_tapToDecode => 'Tap to decode';

  @override
  String get receivedImage_decoding => 'Reconstructing… about 1 s';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Image incomplete — $received of $total packets arrived';
  }

  @override
  String get receivedImage_corrupt => 'Image could not be reconstructed';

  @override
  String get receivedImage_decoderMissing =>
      'Image received — image decoding is off';

  @override
  String get receivedImage_evicted => 'Image no longer stored';

  @override
  String get receivedImage_retry => 'Try again';

  @override
  String get receivedImage_decodeAgain => 'Decode again';

  @override
  String get receivedImage_openSettings => 'Set up';

  @override
  String get receivedImage_tapToProcess => 'Tap to process';

  @override
  String get receivedImage_save => 'Save image';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'AI-reconstructed from $bytes bytes; fine detail is generated, not transmitted.';
  }

  @override
  String get receivedImage_packetInfo => 'Packet info';

  @override
  String get receivedImage_parityRecovered =>
      'One packet was rebuilt from the recovery packet.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Reconstructed in $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Couldn\'t save the image';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'packets',
      one: 'packet',
    );
    return '$bytes bytes · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds s';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes m $seconds s';
  }

  @override
  String get map_copyCoordsFromMap => 'Copy coordinates';

  @override
  String get map_coordsCopied => 'Coordinates copied';

  @override
  String get appSettings_yandexApiKey => 'Yandex Tiles API key';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Not set — OpenStreetMap is shown instead';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Enter your own key from the Yandex developer dashboard. The free Tiles API tier allows up to 30 requests per second. Map data © Yandex.';

  @override
  String get appSettings_yandexSigningSecret => 'Yandex signing secret';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Not set — requests go out unsigned';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Optional. Paste the signing secret bound to your key in the Yandex console. With the signature mode set to optional, unsigned requests still work.';

  @override
  String get appSettings_yandexTileScale => 'Yandex tile resolution';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Current: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Higher values request the same tile at a larger pixel size — sharper on dense screens, but more traffic and cache space.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Map tiles by Yandex Maps. Terms of use: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Show markers from...';

  @override
  String get map_markerStyleTitle => 'Marker style';

  @override
  String get map_markerStyleColor => 'Fill colour';

  @override
  String get map_markerStyleIcon => 'Icon';

  @override
  String get map_removeMarkerForEveryone => 'Remove for everyone';

  @override
  String get chat_poiRemoved => 'POI removed';

  @override
  String get chat_blockSender => 'Block sender';

  @override
  String get chat_unblockSender => 'Unblock sender';

  @override
  String get chat_senderBlocked => 'sender blocked';

  @override
  String get chat_blockedSenders => 'Blocked senders';

  @override
  String get chat_blockedSendersEmpty => 'No blocked senders';

  @override
  String get chat_blockedSendersAllChannels => 'All channels';

  @override
  String get chat_blockSenderName => 'Sender name';

  @override
  String get chat_hideBlockedSenderMessages => 'Hide message rows';

  @override
  String get chat_showBlockedSenderMessages => 'Show message rows';

  @override
  String get imageSend_previewShowAsReceived => 'Show as received';

  @override
  String get imageSend_previewShowOriginal => 'Show original';

  @override
  String get imageSend_previewAsReceived => 'This is what receivers will see';

  @override
  String get imageSend_previewDecodeFailed => 'Could not decode the preview';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Show last hop SNR/RSSI in channels';

  @override
  String get repeater_cliClearNeighbors => 'Clear Neighbours list';

  @override
  String get settings_backgroundPermissions =>
      'Re-request background permissions';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Check the battery optimisation exemption and ask for it again';

  @override
  String get settings_backgroundPermissionsGranted =>
      'Permission is already granted';

  @override
  String get chat_selectSendAction => 'Select send action';

  @override
  String get chat_sendImageLora => 'Send image via meshcore';

  @override
  String get reaction_report => 'Emoji Reactions';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'Message history was partially migrated';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'Some history could not be restored during migration: $histories conversations and $messages individual messages. The remaining history was preserved.';
  }

  @override
  String get messageHistoryMigrationManage => 'Manage storage';

  @override
  String get settings_modSettingsMessageStorage => 'Message storage';

  @override
  String get messageHistoryDatabaseTitle => 'Database management';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Message history statistics, recovery and maintenance';

  @override
  String get messageHistoryDatabaseOverview => 'Database status';

  @override
  String get messageHistoryDatabasePath => 'Database path';

  @override
  String get messageHistoryDatabaseFileSize => 'File size';

  @override
  String get messageHistoryDatabaseDirectCount => 'Direct messages';

  @override
  String get messageHistoryDatabaseChannelCount => 'Channel messages';

  @override
  String get messageHistoryDatabaseReclaimable => 'Reclaimable';

  @override
  String get messageHistoryDatabaseQuarantine => 'Migration quarantine';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Rejected entries: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => 'No rejected entries';

  @override
  String get messageHistoryDatabaseRetry => 'Retry recovery';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Check quarantine with the current parser and return repaired messages to history.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Restored: $restored, remaining: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Export diagnostics';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Create a report without message text or contact keys.';

  @override
  String get messageHistoryDatabaseRecovery => 'Export recovery data';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Create a file containing rejected entries only. It may contain private conversations.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Export private data';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'The recovery file contains original rejected message text and conversation identifiers. Review it before sharing it with anyone.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Delete quarantine after export?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'The recovery file has been saved. Delete the exported rejected data from the database?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Delete quarantine';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Delete rejected data without the possibility of recovery.';

  @override
  String get messageHistoryDatabaseClearWarningTitle => 'Delete rejected data?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'After deletion, quarantined messages can no longer be retried or exported.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Maintenance';

  @override
  String get messageHistoryDatabaseIncrementalVacuum => 'Release unused space';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Gradually return unused SQLite pages to the operating system.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'This database requires a full VACUUM first.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (Fully rebuild database)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Fully rebuild the database file. This can take time and require additional free space.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Fully rebuild the database?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Do not close the application until the operation finishes. SQLite may need additional space comparable to the current database size.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Copy path';

  @override
  String get messageHistoryDatabasePathCopied => 'Path copied';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'File saved: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'File passed to the system share menu';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Deleted entries: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Operation completed';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Operation failed: $error';
  }

  @override
  String get settings_supportDevelopment => 'Support development';

  @override
  String get donate_intro =>
      'Thanks for stopping by!\nIf you like this mod, you can support its development with a donation.';

  @override
  String get donate_tipLinkLabel => 'Tip link:';

  @override
  String get donate_upstreamAuthor =>
      'The author of the original meshcore_open — zjs81 — accepts donations here:';

  @override
  String get chat_canvasV4ToolText => 'Text';

  @override
  String get chat_canvasV4TextAlignLeft => 'Left';

  @override
  String get chat_canvasV4TextAlignCenter => 'Center';

  @override
  String get chat_canvasV4TextAlignRight => 'Right';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Area width: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Font size: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Send a plain message when it is smaller';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Recover repeats of long packets';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Recognise an RX-log copy of our own channel message that the BLE frame limit cut short';

  @override
  String get chat_canvasV4TextSize => 'Text size';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Received a packet of an unknown subtype ($namespace, subtype $subtype version $version); the app may need an update';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Received a packet in a format this app cannot read ($namespace); the app may need an update';
  }

  @override
  String get chat_showWithoutMarkdown => 'Show without Markdown';

  @override
  String get chat_showWithMarkdown => 'Show with Markdown';

  @override
  String get channels_scanQrInstructions =>
      'Point the camera at a channel QR code';

  @override
  String get channels_invalidQrCode => 'This is not a channel QR code';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Channel \"$name\" is already added';
  }

  @override
  String get channels_shareQrHint => 'Scan the QR code to add the channel.';

  @override
  String get channels_shareSecretKey => 'Secret key';

  @override
  String get channels_shareRegionScope => 'Region scope';

  @override
  String get channels_shareKeyCopied => 'Secret key copied';

  @override
  String get channels_shareLinkCopied => 'Link copied';

  @override
  String get channels_shareQrTapToCopy =>
      'Tap the QR code to copy it as an image.';

  @override
  String get channels_shareQrTapToShare =>
      'Tap the QR code to save or share it as an image.';

  @override
  String get channels_shareQrImageCopied => 'QR code copied as an image';

  @override
  String get channels_shareQrImageFailed =>
      'Could not prepare the QR code image';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Channel $name already exists. Update its properties?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Receive direct messages before the route completes';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Warning! The node\'s private key will be exported into the app\'s memory, so the app decrypts the packet itself instead of the node.';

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
      'Enable faster direct message receiving?\nTo do this, the node\'s private key will be extracted into the app\'s RAM.';

  @override
  String get channelPath_incompletePaths => 'Incomplete paths';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Incomplete path $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Copy inverted route';

  @override
  String get channelPath_invertedPathCopied => 'Inverted route copied';

  @override
  String get discoveredContacts_alreadyAdded => 'Node already in contacts';

  @override
  String get chat_floodRegionNode => 'Node region';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Node region: $region';
  }

  @override
  String get chat_floodRegionNone => 'No region';

  @override
  String get chat_stopSending => 'stop sending';

  @override
  String get urlImage_enable => 'Enable URL images';

  @override
  String get urlImage_possible => 'Possible URL image; enable it in Settings.';

  @override
  String get settings_radioSettingsNotApplied =>
      'The radio did not apply these settings';

  @override
  String get settings_publicKeyCopied => 'Public key copied';

  @override
  String get channels_noFreeSlots => 'All channel slots are in use';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid => 'Invalid frequency (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 to 30 dBm';

  @override
  String get repeater_recvErrors => 'Receive Errors';

  @override
  String get room_postsStored => 'Posts';

  @override
  String get room_postsPushed => 'Posts Pushed';

  @override
  String get repeater_cliRegionLoadActive =>
      'Region load mode: send one region name per line, indented with spaces under its parent (add F after the name to allow flood). Lines get no reply. Send an empty line to finish, then \"region save\" to keep the result.';

  @override
  String get repeater_cliRegionLoadHint => 'Region line, or empty to finish';

  @override
  String get repeater_cliRegionLoadEnd => '(end of region load)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Defines a chain of regions in one command: each name is added under the previous one; \"name,parent\" adds the name, then continues under the given parent. Replies with the region list.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Sets the maximum hop count for forwarding flood packets that have no region scope (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Sets the maximum hop count for forwarding flood adverts (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Shows the maximum hop count for unscoped flood packets.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Shows the maximum hop count for flood adverts.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Toggles the LoRa front-end module\'s RX gain (LNA). Boards without one reply \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Toggles the LoRa front-end module\'s TX gain (PA). Boards without one reply \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Shows whether the LoRa front-end module\'s RX gain is on.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Shows whether the LoRa front-end module\'s TX gain is on.';

  @override
  String get repeater_bridgeNote =>
      'Only available on firmware built with a bridge (RS232 or ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Over 158 bytes: sent at most $count times';
  }

  @override
  String get contacts_notInNodeMemory => 'Not added to node memory';

  @override
  String get contacts_addToNodeTitle => 'Add to node memory?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return '$contactName is known only to the app. Logging in, requests, sharing and messages need it in the node\'s memory.';
  }

  @override
  String get contacts_addToNodeFailed => 'Could not add it to the node memory';

  @override
  String get contacts_addToNodeFull => 'The node memory is full';

  @override
  String get channels_shareCopyLink => 'Copy link';

  @override
  String get dataFolder_inUseTitle => 'The data folder is already in use';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Another running copy of the app is using this data folder:\n$path\n\nClose that copy, then start the app again.';
  }

  @override
  String get dataFolder_unavailableTitle => 'The data folder cannot be used';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'The app keeps its data in this folder, but cannot create it or write to it:\n$path\n\nMove the app to a folder you can write to.';
  }

  @override
  String get dataFolder_missingPath =>
      'The --data-dir parameter names no folder. It is written as --data-dir=<path>.';

  @override
  String get dataFolder_otherFolderHint =>
      'A copy of the app can be given a data folder of its own at start: --data-dir=<path>. A relative path counts from the app\'s folder.';

  @override
  String dataFolder_details(String error) {
    return 'Details: $error';
  }

  @override
  String get dataTransfer_offerTitle => 'Data of an earlier installation found';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Earlier the app kept its data in the system folders. They can be copied into this data folder:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Copied from:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Size: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Size: counting…';

  @override
  String get dataTransfer_offerCopiedBefore =>
      'These data have already been copied:';

  @override
  String get dataTransfer_offerNote =>
      'The original folders stay as they are. Close other running copies of the app before copying.';

  @override
  String get dataTransfer_copy => 'Copy';

  @override
  String get dataTransfer_startEmpty => 'Start with empty data';

  @override
  String get dataTransfer_progressTitle => 'Copying data';

  @override
  String dataTransfer_progress(String copied, String total) {
    return 'Copied $copied of $total';
  }

  @override
  String get dataTransfer_progressNote =>
      'Closing the window stops the copy; the next start offers it again.';

  @override
  String get dataTransfer_failedTitle => 'The data could not be copied';

  @override
  String get dataTransfer_failedBody =>
      'The original folders were not changed. The next start offers the copy again; close other copies of the app first.';

  @override
  String get dataCleanup_title => 'Delete the old data?';

  @override
  String get dataCleanup_body =>
      'At an earlier start the data were copied into this data folder. The originals are still in the system folders and can go once everything here is in place:';

  @override
  String get dataCleanup_note =>
      'Other new copies of the app will no longer be offered these data. From the shared temporary and documents folders only the files copied here are deleted.';

  @override
  String get dataCleanup_keep => 'Keep';

  @override
  String get dataCleanup_progress => 'Deleting the old data…';

  @override
  String dataCleanup_partial(int count) {
    return 'Some old folders could not be emptied ($count): another running copy of the app may hold their files. The next start asks again.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Use for the author\'s latest message too';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Off, the reply to the author’s latest message will only include a mention. On, the system will handle correctly situations where your latest message and those of others are out of sync and are different messages.';

  @override
  String get channelPath_deliveryConfirmedPath => 'Delivery confirmed via path';

  @override
  String get channelPath_deliveryPathUnknown =>
      'No delivery confirmation has been received for this message yet, or the route could not be determined.';

  @override
  String get channelPath_deliveredDirectly =>
      'Delivered directly, without repeaters';

  @override
  String get channelPath_incompletePathsNote =>
      'Direct message packets carry only the remaining hops, not the full route: each repeater in turn removes itself from the remaining path.';

  @override
  String get discoveredContacts_previouslyHeard => 'previously heard nodes';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'Background mode needs $requirement. Tap the option again for the next permission.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'Background mode is off, still needed: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications =>
      'the notification permission';

  @override
  String get map_wardriveRequirementLocationServices =>
      'location services turned on';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'location access “All the time”';

  @override
  String get map_wardriveRequirementBattery =>
      'battery optimization turned off for the app';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'background activity allowed (not restricted in the battery settings)';

  @override
  String get settings_modSettingsSenderNameScale => 'Sender name size';

  @override
  String get reviewMode_dialogTitle => 'Enter review mode?';

  @override
  String get reviewMode_dialogBody =>
      'Review mode connects to a simulated radio with sample contacts, channels and messages. No real radio is needed.';

  @override
  String get reviewMode_confirm => 'Enter';

  @override
  String get reviewMode_cancel => 'Cancel';

  @override
  String get reviewMode_banner => 'Review mode — simulated data';

  @override
  String get reviewMode_sendTest => 'Send test message';

  @override
  String get reviewMode_testSent => 'A test message will arrive shortly.';

  @override
  String get reviewMode_exit => 'Exit';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Could not start review mode: $error';
  }

  @override
  String get channels_waitForSync =>
      'Channels are still loading from the radio. Try again when the sync finishes.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Name is too long (max $maxBytes bytes).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: enter a value';
  }

  @override
  String get losMapDetailTooltip => 'Map detail';

  @override
  String get losUnitsTooltip => 'Units';

  @override
  String get losDistance => 'Distance';

  @override
  String get losClearance => 'Clearance';

  @override
  String get losBlockedBy => 'Blocked by';

  @override
  String get losObstruction => 'Obstruction';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance from A';
  }

  @override
  String get losWorstBadge => 'WORST';

  @override
  String losBlockedAmount(Object amount) {
    return 'Blocked $amount';
  }

  @override
  String get losFromA => 'From A';

  @override
  String get losFromB => 'From B';

  @override
  String get losElevation => 'Elevation';

  @override
  String get losCenterOnMap => 'Center on map';

  @override
  String get losStatusClear => 'Clear';

  @override
  String get losStatusMarginal => 'Marginal';

  @override
  String get losStatusBlocked => 'Blocked';

  @override
  String get losStatusCheckingShort => 'Checking';

  @override
  String get losStatusNoResult => 'No result';

  @override
  String get losSelectedPill => 'Selected';

  @override
  String get gif_tapToLoad => 'Tap to load GIF';

  @override
  String get gif_loadFailedRetry => 'Can\'t load GIF\nTap to retry';

  @override
  String get qr_cameraPermissionDenied =>
      'Camera permission denied.\nPlease enable camera access in settings.';

  @override
  String get qr_cameraUnsupported => 'Camera not supported on this device.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Failed to start camera.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'The image model could not be downloaded: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => 'Hide: hidden until you leave the map.';

  @override
  String get map_markerRemoveHint =>
      'Remove: stays hidden until you restore it from the filter menu.';

  @override
  String get map_markerRemoved => 'Marker removed';

  @override
  String get map_restoreRemovedMarkers => 'Restore removed markers';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return '$count removed';
  }

  @override
  String map_markersRestored(Object count) {
    return 'Restored $count markers';
  }

  @override
  String get map_setLocationConfirmTitle => 'Set as your location?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Your node will advertise this position:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Set location';

  @override
  String get map_locationSetSuccess => 'Node location updated';

  @override
  String get map_locationSetFailed =>
      'The device did not confirm the new location. Try again.';

  @override
  String map_poiClusterTitle(Object count) {
    return '$count markers here';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return '$count shared markers. Tap to list them.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'You and $count markers';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Shared marker: $label';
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
    return 'Download cancelled. Cached $count tiles.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Area too large';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'This area needs $count tiles, more than the limit of $max. Pick a smaller area or lower the maximum zoom.';
  }

  @override
  String get chat_clearChatConfirm =>
      'This erases every message in this conversation from this device. It cannot be undone.';

  @override
  String get channels_clearChatConfirm =>
      'This erases every message in this channel from this device, including received images. It cannot be undone.';

  @override
  String get channels_timeNow => 'now';

  @override
  String channels_timeMinutes(Object minutes) {
    return '${minutes}m';
  }

  @override
  String channels_timeHours(Object hours) {
    return '${hours}h';
  }

  @override
  String channels_timeDays(Object days) {
    return '${days}d';
  }

  @override
  String channels_indexChip(Object index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Unknown';

  @override
  String get pathMap_noSelfGpsFix => 'Local node has no GPS fix';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Could not send the path trace: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Elevation data needs an internet connection';

  @override
  String get losResultStale => 'Out of date: antenna height changed';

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
  String get telemetry_loading => 'Loading telemetry…';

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
      'Not connected to a radio. Connect and try again.';

  @override
  String get settings_requiresConnection => 'Connect to a radio to use this';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Invalid TX power ($min to $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Contact settings saved';

  @override
  String get settings_batteryToggleHint =>
      'Tap to switch between percent and voltage';

  @override
  String get settings_publicKeyCopyHint => 'Copy public key';

  @override
  String get settings_locationClearHelper =>
      'Leave both fields empty to remove your location.';

  @override
  String get settings_locationCleared => 'Location removed';

  @override
  String get settings_regionFetchDiscovering => 'Looking for nearby repeaters…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Asking repeater $current of $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'No repeaters are known yet. Add a repeater as a contact or wait for one to advertise, then try again.';

  @override
  String get settings_regionFetchNoneResponded =>
      'No nearby repeaters answered. Move closer to a repeater and try again.';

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
  String get appSettings_imageMessagesSection => 'Image messages';

  @override
  String get appSettings_showApiKey => 'Show API key';

  @override
  String get appSettings_hideApiKey => 'Hide API key';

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
  String get repeater_radioDisconnected => 'Radio disconnected';

  @override
  String get repeater_radioDisconnectedHint =>
      'Reconnect to your radio to send commands, refresh or save changes.';

  @override
  String get repeater_cliSend => 'Send command';

  @override
  String get repeater_cliCopyTranscript => 'Copy transcript';

  @override
  String get repeater_cliShareTranscript => 'Share transcript';

  @override
  String get repeater_cliTranscriptCopied => 'Transcript copied';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Clear the command history? This cannot be undone.';

  @override
  String get repeater_cliSearchCommands => 'Search commands';

  @override
  String get repeater_cliNoMatchingCommands => 'No matching commands';

  @override
  String get debugLog_clearConfirm =>
      'Clear all log entries? This cannot be undone.';

  @override
  String get repeater_unsavedChangesTitle => 'Unsaved changes';

  @override
  String get repeater_unsavedChangesMessage =>
      'You have changes that haven\'t been saved to the repeater.';

  @override
  String get repeater_discardChanges => 'Discard';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: command sent. The repeater does not reply to this command.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: $value is not valid';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'TX power $value is out of range ($min to $max dBm)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'Private key must be exactly $length hex characters';
  }

  @override
  String get contacts_advertFailed => 'Couldn\'t send advertisement';

  @override
  String get contacts_manageGroups => 'Manage groups';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Key prefix $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Connected to';

  @override
  String get usbChooseSerialPort => 'Choose serial port';

  @override
  String neighbors_durationSeconds(Object seconds) {
    return '${seconds}s';
  }

  @override
  String neighbors_durationMinutes(Object minutes, Object seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get channels_dataScopeQuestion =>
      'Remove the channel\'s data on this node only, or in the merged history of every node in the app?';

  @override
  String get channels_dataScopeThisNode => 'This node';

  @override
  String get channels_dataScopeAllNodes => 'All nodes';

  @override
  String get chat_historyLinkBanner =>
      'A message history exists for a contact with this name under another key.';

  @override
  String get chat_historyLinkAttach => 'Attach';

  @override
  String get chat_historyLinkTitle => 'Attach the history?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'A history was found for a contact named \"$name\" with another key ($key). Attach it to this chat only if you are sure it is the same person and not a namesake. The two keys then become one contact in the app.';
  }

  @override
  String get chat_historyLinked => 'The history has been attached.';

  @override
  String get scanner_getNodeTitle => 'Need a new node?';

  @override
  String get scanner_getNodeBody =>
      'nRF, backlit 2.9″–4.28″ e-ink display, joystick + on-screen keyboard, visual chat interface, MCOimg, MCOtxt and Cyr2Lat support, standalone operation without a smartphone, battery from 2000 mAh lasting about 5 days, pocket-sized.';

  @override
  String get scanner_getNodeAction => 'Learn more';

  @override
  String get scanner_getNodeDisclosure =>
      'Affiliate link: each purchase supports development.';

  @override
  String get scanner_getNodeHide => 'Don\'t show again';

  @override
  String get networkMap_settingsSection => 'Network map';

  @override
  String get networkMap_uploadTitle => 'Share what my radio hears';

  @override
  String get networkMap_uploadExplanation =>
      'When this is on and your radio is connected, the app sends a short summary of the packets your radio hears to the MeshCore Open network map, so everyone can see which repeaters exist and how they link up. It sends each packet\'s type, route, hops, signal strength and size, plus repeater names and rough locations from their own adverts. It never sends message text, who is talking to whom, channel names, your contacts or your exact position: locations are rounded to about 2 km, and your app gets a new random ID every day.';

  @override
  String get networkMap_whatWeCollect => 'What we collect';

  @override
  String get networkMap_promptTitle => 'Help build the network map?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open can share what your radio hears with the public network map at map.meshcoreopen.org, so everyone can see which repeaters exist and how they link up.\n\nIt never sends message text, who is talking to whom, channel names, your contacts or your exact position. Locations are rounded to about 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'You can change this any time in Settings → App settings → Network map.';

  @override
  String get networkMap_promptAccept => 'Share';

  @override
  String get networkMap_promptDecline => 'No thanks';

  @override
  String get networkMap_statusOff => 'Off. Nothing is sent.';

  @override
  String get networkMap_statusWaiting => 'On. Waiting for a radio connection.';

  @override
  String get networkMap_statusNothingSent => 'On. Nothing sent yet.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Last sent $time. $count packets today.';
  }

  @override
  String get networkMap_sourceLocal => 'Local';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Both';

  @override
  String get networkMap_sourceLocalHint => 'Nodes your radio has heard';

  @override
  String get networkMap_sourceOnlineHint =>
      'Repeaters from the online network map';

  @override
  String get networkMap_sourceBothHint =>
      'Your radio\'s nodes plus the online network map';

  @override
  String get networkMap_zoomInHint => 'Zoom in to see the online network map';

  @override
  String get networkMap_loadFailed => 'Couldn\'t load the online network map';

  @override
  String get networkMap_inYourContacts => 'In your contacts';

  @override
  String get networkMap_status => 'Status';

  @override
  String get networkMap_statusActive => 'Active in the last hour';

  @override
  String get networkMap_statusRecent => 'Heard in the last day';

  @override
  String get networkMap_statusStale => 'Not heard lately';

  @override
  String get networkMap_confirmed => 'Confirmed';

  @override
  String get networkMap_singleSource => 'Single source, not yet confirmed';

  @override
  String get networkMap_reports => 'Reports';

  @override
  String get networkMap_locationEstimated =>
      'Rough location, estimated from who heard it';

  @override
  String get networkMap_locationAdvertised =>
      'Rough location, from its own advert';

  @override
  String get networkMap_heardByRadio => 'Heard by your radio';

  @override
  String get networkMap_inYourArea => 'In your area';

  @override
  String get networkMap_farAway => 'Far away. Management won\'t reach it.';

  @override
  String get networkMap_addToContacts => 'Add to contacts';

  @override
  String get networkMap_manage => 'Manage';

  @override
  String get networkMap_addedToContacts => 'Added to contacts';

  @override
  String get networkMap_addFailed => 'Couldn\'t add to contacts';

  @override
  String get networkMap_unnamed => 'Unnamed repeater';

  @override
  String get channelPath_sendAttemptsLabel => 'Send attempts';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Hide the channel mute switch';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Wait before resending: $seconds s';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attempts',
      one: '$count attempt',
    );
    return 'Not spread over the mesh in $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Sender';

  @override
  String get channels_senderNameDefault => 'default';

  @override
  String get channels_senderNameTitle => 'Sender name';

  @override
  String get channels_senderNameBody =>
      'You can change the name for this channel.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max bytes';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'A channel with signed MCMP sends under the node\'s name.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Needs firmware with version code 13 or newer.';

  @override
  String get channels_senderNamePrivateRegion =>
      'The region\'s key is on the repeater, so the name cannot be changed.';

  @override
  String get channels_senderNameResetBySign =>
      'The sender name set for this channel will be reset.';

  @override
  String get powerSaving_title => 'Power saving';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Parse progress only while sending';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Skips parsing radio frames for direct delivery progress when no sends are being tracked. Message reception and delivery acknowledgements are preserved.';

  @override
  String get powerSaving_cacheChannelKeyHashes => 'Cache channel parameters';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Reuses the computed hash of an unchanged channel key when processing incoming packets. Message verification and decryption are preserved.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Pause hidden status animations';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Stops sending dots and pulsing indicators outside the visible area, under another screen and while the app is inactive. Visible indicators keep animating.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Static status indicators';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Keeps sending dots and softly pulsing status indicators static, including on screen. Statuses, repeat counts and send processing are preserved.';

  @override
  String get powerSaving_reduceBlePluginLogs =>
      'Reduce Bluetooth diagnostic logs';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Reduces Bluetooth diagnostic output on Android, iOS and macOS. Warnings, errors and the app frame journal are preserved. Has no effect on Windows, Linux or in a browser.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Defer frame log descriptions';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Builds the text description when needed for display or copying. Frame data and timestamps are saved immediately; log contents and private data protection stay the same.';

  @override
  String get powerSaving_uiNotificationInterval => 'Interface update interval';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Combines ordinary updates during a stream of events. Longer intervals make displayed data less immediate. Packet and acknowledgement processing is not delayed; connection state changes keep the original 50 ms window.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get powerSaving_profile => 'Profile';

  @override
  String get powerSaving_disabled => 'Off';

  @override
  String get powerSaving_balanced => 'Balanced';

  @override
  String get powerSaving_economical => 'Economical';

  @override
  String get powerSaving_maximum => 'Maximum saving';

  @override
  String get powerSaving_custom => 'Custom settings';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Radio statistics interval on a hidden screen';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Applies when the radio statistics screen is covered or the app is inactive. The visible screen still refreshes every second. Other features may request more frequent updates.';

  @override
  String get powerSaving_customDescription =>
      'Minimum values keep the original behavior. Your custom values are saved separately from presets.';

  @override
  String get powerSaving_presetDescription =>
      'Preset values are fixed. Select Custom settings to adjust them individually.';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Pause polling for a hidden radio indicator';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Stops polling for the indicator when it is hidden, covered or the app is inactive. Message sends and other polling consumers retain the updates they need.';

  @override
  String get powerSaving_batteryInterval => 'Radio battery polling interval';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Applies while the app is open and in the background. The connection silence threshold is $minutes minutes; longer polling intervals delay detection of an unresponsive connection. Manual refresh remains available.';
  }

  @override
  String get powerSaving_gpsInterval => 'Radio GPS update interval';

  @override
  String get powerSaving_gpsDescription =>
      'Applies while the app is open and in the background, only when GPS is enabled on the radio. Longer intervals make the radio\'s displayed position less current. Phone GPS and wardrive are configured separately.';

  @override
  String get powerSaving_pauseIdleImageCleanup => 'Pause idle image cleanup';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'Runs cleanup only while there are incomplete images or recently completed images retained to recognize duplicates. The timeout for missing packets stays the same.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Pause hidden GIFs';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Stops GIF frames outside the viewport, under another screen and while the app is inactive. Playback resumes on return unless you paused the GIF manually.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Background reconnection pause';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'BLE and TCP only, after the first six pauses of 1/2/4/8/16/30 seconds. Applies while the app is inactive; returning to the app restores normal timing. A longer pause can delay reconnection. Connection time is added to the pause.';

  @override
  String get powerSaving_cpuSleepAlways => 'Allow CPU sleep whenever possible';

  @override
  String get powerSaving_cpuSleepBle => 'With a BLE connection';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Allow the device to sleep between operations. Individual choices apply in the background; all active scenarios must allow sleep. Always mode applies regardless of the scenario.';

  @override
  String get powerSaving_cpuSleepProxy =>
      'While the companion proxy is running';

  @override
  String get powerSaving_cpuSleepTcp => 'With a TCP connection';

  @override
  String get powerSaving_cpuSleepTitle => 'CPU sleep (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'While wardrive is running';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Always, without exceptions';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Releases our CPU wake locks, including during operations. Device sleep may delay or interrupt them. Wake locks held by Android and other components are unchanged.';

  @override
  String get powerSaving_blePriorityTitle => 'BLE connection mode to the node';

  @override
  String get powerSaving_blePriorityDescription =>
      'Applies after reconnecting to the node. Original makes no request; High prioritizes speed, Low power prioritizes energy saving. Android and the node select the actual parameters; low power may slow transfers.';

  @override
  String get powerSaving_bleOriginal => 'Original';

  @override
  String get powerSaving_bleBalanced => 'Balanced';

  @override
  String get powerSaving_bleHigh => 'High speed (High)';

  @override
  String get powerSaving_bleLowPower => 'Energy saving (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock => 'Release Wi-Fi lock for TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Allow normal Wi-Fi power saving when connected to a node over TCP, including Tailscale. Applies immediately, on screen and in the background; the background service and CPU sleep setting stay unchanged. Some devices may experience delays or disconnections.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Reduce delivery statistics rewrites';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Update only the changed part of stored delivery statistics. Keeps the same contents and order without delaying saves further.';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS: background execution';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Experimental options for the embedded TCP background hold. Available through Custom settings; original values keep the current behavior. Frame and GPU protection remain enabled.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Pause UI frame scheduling in the background';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Reduce native hook processing';

  @override
  String get powerSaving_iosImmortalizerMode => 'Background hold mode';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Original (hooks and silent audio)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Without audio (experimental)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Without silent audio, iOS may suspend the app and message delivery. Audio settings are retained but not applied in this mode.';

  @override
  String get powerSaving_iosImmortalizerSampleRate =>
      'Silent audio file sample rate';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Original: 8 kHz';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'Match the actual audio output';

  @override
  String get powerSaving_iosImmortalizerBuffer => 'Preferred audio I/O buffer';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'A request to iOS, not a guaranteed hardware duration. System leaves the original preference unchanged. Check the accepted duration in diagnostics.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'System (original preference)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Silent audio loop length';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Original: 1 second. A longer PCM loop uses more memory; battery savings have not been established.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'Node CLI: $nodeName';
  }

  @override
  String get companionCli_description =>
      'Service console for the connected node';

  @override
  String get companionCli_noNode => 'No node selected';

  @override
  String get companionCli_localOnly =>
      'Commands run only on the currently connected node';

  @override
  String get companionCli_sharedHistory => 'Shared history with source nodes';

  @override
  String get companionCli_empty =>
      'Console history is empty. Try the ver command.';

  @override
  String get companionCli_command => 'Command';

  @override
  String get companionCli_send => 'Run command';

  @override
  String get companionCli_emptyReply => 'An empty reply was received';

  @override
  String get companionCli_unavailable =>
      'Sending requires a connected companion with protocol version 14 or newer (MeshCore 1.18+). History remains available.';

  @override
  String get companionCli_busy => 'Wait for the current command to finish.';

  @override
  String get companionCli_invalidCommand =>
      'Enter one command with at least two UTF-8 bytes and no line breaks or null bytes.';

  @override
  String get companionCli_tooLong =>
      'The command exceeds the limit: 172 UTF-8 bytes; set radio parameters must fit 131 bytes.';

  @override
  String get companionCli_tagExhausted =>
      'CLI request identifiers are exhausted. Restart the app to begin a new safe session.';

  @override
  String get companionCli_timeout =>
      'No reply arrived in time. The command may have run; it will not be retried automatically. The connection is being renewed.';

  @override
  String get companionCli_protocolError =>
      'The node or proxy rejected the request.';

  @override
  String get companionCli_disconnected =>
      'The connection or node changed. The command will not resume automatically.';

  @override
  String get companionCli_historyError =>
      'Console history could not be read or saved.';

  @override
  String get companionCli_sendFailed =>
      'Sending could not be confirmed. The command will not be retried automatically.';

  @override
  String get cliHistory_temporary =>
      'This browser keeps CLI history only until the page is reloaded. It is not saved in preferences.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Clear this console\'s history for the current node? Other nodes\' history will remain. A running command will not be cancelled.';

  @override
  String get companionCli_helpNote =>
      'Commands run on the connected companion node. Tap a command to insert it, replace <...> parameters, then press Send. Availability depends on the firmware and board.';

  @override
  String get companionCli_helpGetTimezone =>
      'Shows the configured UTC offset in hours.';

  @override
  String get companionCli_helpSetTimezone =>
      'Sets the UTC offset from -12 to +14 hours, including fractional values.';

  @override
  String get companionCli_helpSetPin =>
      'Sets the BLE PIN. Enter your own numeric PIN after set pin.';

  @override
  String get companionCli_helpGetCad =>
      'Shows whether channel activity detection (CAD) is on or off.';

  @override
  String get companionCli_helpSetCad =>
      'Turns channel activity detection (CAD) on or off.';

  @override
  String get companionCli_helpGetRxGain =>
      'Shows whether boosted radio RX gain is enabled.';

  @override
  String get companionCli_helpSetRxGain =>
      'Turns boosted RX gain on or off. Radio-driver support is required.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Shows the flood path hash width mode: 0 = 1 byte, 1 = 2 bytes, 2 = 3 bytes per hop.';

  @override
  String get companionCli_helpSetTx =>
      'Sets LoRa transmit power in dBm and applies it immediately through the radio driver.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Only firmware built with the Wi-Fi interface supports these commands. Configuration changes require a reboot.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Shows the configured Wi-Fi network name (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Shows the saved Wi-Fi password as plain text.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Shows whether Wi-Fi is enabled in settings: 0 or 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Shows whether the node is currently connected to Wi-Fi.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Shows the node IP address on Wi-Fi, or reports no connection.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Sets the Wi-Fi network name. Reboot to apply.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Sets the Wi-Fi password. Reboot to apply.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Enables (1) or disables (0) Wi-Fi. Reboot to apply.';

  @override
  String get companionCli_helpClearWifi =>
      'Clears the saved Wi-Fi network name and password. Reboot to apply.';

  @override
  String get companionCli_helpHardwareTitle => 'Board-specific commands';

  @override
  String get companionCli_helpHardwareNote =>
      'FEM gain commands depend on the board and front-end module. Fan commands are available on T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Shows the fan mode, temperature, fan state and cooldown on T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Sets the T-Beam 1W fan mode: on, off or automatic.';

  @override
  String get companionCli_helpSetFanLow =>
      'Sets the lower fan temperature threshold in degrees Celsius: 0-100, below fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Sets the upper fan temperature threshold in degrees Celsius: above fan.lo, at most 120.';

  @override
  String get updates_automaticCheck => 'Check for updates on GitHub';

  @override
  String get updates_check => 'Check for updates';

  @override
  String get updates_checking => 'Checking for updates…';

  @override
  String get updates_available => 'Update available! Open releases…';

  @override
  String get updates_found =>
      'A new version is available! Tap to open the releases page.';

  @override
  String get updates_notFound => 'No updates found';

  @override
  String get updates_failed => 'Could not check for updates';

  @override
  String get updates_commitUnknown => 'not supplied';

  @override
  String get updates_errorMissingCommit =>
      'This build does not contain the full application commit SHA.';

  @override
  String get updates_errorUnknownCommit =>
      'The installed build commit is not available in the GitHub repository.';

  @override
  String get updates_errorDiverged =>
      'The installed build and release histories have diverged; their order cannot be determined.';

  @override
  String get updates_errorNetwork =>
      'GitHub is unreachable. Check your internet connection.';

  @override
  String get updates_errorTimeout => 'GitHub did not respond in time.';

  @override
  String get updates_errorRateLimit =>
      'GitHub has temporarily limited requests. Try again later.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub returned HTTP error $code.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub returned invalid release or commit data.';

  @override
  String get updates_errorStorage => 'Could not save the update check state.';

  @override
  String get updates_errorBrowser =>
      'Could not open the releases page in your browser.';

  @override
  String get notification_lowBatteryTitle => 'Low battery';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceName battery is at $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Radio settings were applied, but the radio did not confirm the new path hash size';

  @override
  String get channels_notificationSettings => 'Notification settings';

  @override
  String get channels_notifyAll => 'All messages';

  @override
  String get channels_notifyMentionsOnly => 'Mentions only';

  @override
  String get channels_notifyNone => 'Fully muted';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Notifications: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Several contacts share this prefix. The name is only a guess; contact actions are unavailable for this entry.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Tap more nodes to add hops, choose how the trace returns, then tap Run path trace.';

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
  String get map_pathTraceModeRoundTrip => 'Round trip';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'The trace goes out through these hops and comes back the same way.';

  @override
  String get map_pathTraceModeAsEntered => 'As entered';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'The trace follows these hops exactly. Add the hops back to you yourself.';

  @override
  String get map_pathTraceViewLast => 'View last result';

  @override
  String get settings_modSettingsBattery => 'Battery';

  @override
  String get settings_lowBatteryAlerts => 'Notify on low battery';

  @override
  String get contacts_removeFailed =>
      'The radio did not confirm the removal. The contact was not removed.';

  @override
  String get contacts_removeAutoAddNote =>
      'Your radio auto-adds this contact type, so it will come back the next time it advertises. Turn off auto-add in Contacts settings to keep it removed.';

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
      'Join a channel or community from its QR code.';

  @override
  String get channels_joinChannelTitle => 'Join Channel';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Add \"$name\" to your radio?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" is already on your radio';
  }

  @override
  String get channels_qrImportChanged =>
      'Connection or channels changed. Start the import again.';

  @override
  String get map_requestLocation => 'Update location';

  @override
  String get map_locationUpdated => 'Location updated';

  @override
  String map_locationNotShared(String name) {
    return '$name replied without a location';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'No reply from $name';
  }

  @override
  String get repeater_floodMaxAdvert => 'Advert flood max hops';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maximum hops a flooded advert may travel (0-64, default 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Unscoped flood max hops';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maximum hops for floods without a region scope (0-64, default 64). A low value such as 3 keeps unscoped traffic local.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Same as flood max';

  @override
  String get repeater_rxDelay => 'Receive delay';

  @override
  String get repeater_rxDelayHelper =>
      'Holds flood packets heard with a weak signal before forwarding, so strong-signal paths go first and fewer duplicates are sent (0-20, 0 turns it off).';

  @override
  String get repeater_cad => 'Channel activity detection';

  @override
  String get repeater_cadHelper =>
      'Listen for activity before transmitting and wait while the channel is busy. Works alongside the interference threshold.';

  @override
  String get repeater_adcMultiplier => 'Battery voltage calibration';

  @override
  String get repeater_adcMultiplierHelper =>
      'Multiplier for the battery voltage reading (0-10). 0 uses the board\'s default.';

  @override
  String get repeater_boardSupportNote =>
      'Not every board supports this. Unsupported boards reject the change.';

  @override
  String get repeater_extraSf => 'Extra spreading factors';

  @override
  String get repeater_extraSfHelper =>
      'Up to 3 more spreading factors to listen on at the same time, separated by commas (for example 9,10). Leave empty to turn off.';

  @override
  String get repeater_lr2021Only =>
      'Only for repeaters with an LR2021 radio. Other repeaters don\'t have this setting and reject it.';

  @override
  String get chatBackground_choosePicture => 'Choose a picture';

  @override
  String get chatBackground_fade => 'Fade';

  @override
  String get chatBackground_none => 'None';

  @override
  String get chatBackground_picture => 'Picture';

  @override
  String get chatBackground_pictureFailed => 'Could not use that picture';

  @override
  String get chatBackground_saveFailed => 'Could not save the chat background';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Your theme \"$name\" sets the background in every chat. Turn that off in the theme to use this one.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Only for this chat';

  @override
  String get chatBackground_title => 'Chat background';

  @override
  String get themes_accent => 'Accent';

  @override
  String get themes_accentHelp => 'Buttons, highlights and your chat bubbles';

  @override
  String get themes_background => 'Background';

  @override
  String get themes_backgroundHelp => 'A dark background makes a dark theme';

  @override
  String get themes_builtIn => 'Built-in';

  @override
  String get themes_chatBackground => 'Chat background';

  @override
  String get themes_chatBackgroundEverywhere => 'Use in every chat';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Also replaces backgrounds set on individual chats';

  @override
  String get themes_chatBackgroundHelp =>
      'Shown in chats that do not have their own background';

  @override
  String get themes_codeCopied => 'Theme code copied';

  @override
  String get themes_copyCode => 'Copy theme code';

  @override
  String themes_copyName(String name) {
    return '$name copy';
  }

  @override
  String get themes_create => 'Create theme';

  @override
  String get themes_customize => 'Customize a copy';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standard colors, follows the Light / Dark setting';

  @override
  String themes_deleteConfirm(String name) {
    return 'Delete theme \"$name\"?';
  }

  @override
  String get themes_editTitle => 'Edit theme';

  @override
  String get themes_exportAll => 'Export my themes';

  @override
  String get themes_exportFailed => 'Could not export themes';

  @override
  String get themes_exportFile => 'Export to file';

  @override
  String get themes_hexColor => 'Hex color';

  @override
  String get themes_iconChanged => 'Changed';

  @override
  String get themes_iconPictureFailed => 'Could not use that picture';

  @override
  String get themes_iconRepeater => 'Repeaters';

  @override
  String get themes_iconReset => 'Use the default icon';

  @override
  String get themes_iconRoom => 'Rooms';

  @override
  String get themes_iconSend => 'Send button';

  @override
  String get themes_iconSensor => 'Sensors';

  @override
  String get themes_iconUsePicture => 'Use a picture';

  @override
  String get themes_icons => 'Icons';

  @override
  String get themes_iconsHelp =>
      'Tap an icon to swap it for another icon or your own picture';

  @override
  String get themes_import => 'Import theme';

  @override
  String get themes_importFile => 'Import from file';

  @override
  String get themes_importFileNone => 'No themes found in that file';

  @override
  String themes_importFileResult(int count) {
    return 'Imported $count themes';
  }

  @override
  String get themes_importHint => 'Paste a theme code';

  @override
  String get themes_importInvalid => 'That is not a valid theme code';

  @override
  String themes_imported(String name) {
    return 'Added theme \"$name\"';
  }

  @override
  String get themes_lowContrast =>
      'The accent is hard to see on this background';

  @override
  String get themes_mapMarkers => 'Map markers';

  @override
  String get themes_mapMarkersHelp =>
      'Swap the markers for nodes and for you on the map';

  @override
  String get themes_myThemes => 'My themes';

  @override
  String get themes_myThemesEmpty =>
      'Make your own theme by picking a background and an accent color.';

  @override
  String get themes_name => 'Name';

  @override
  String get themes_nameRequired => 'Give your theme a name';

  @override
  String get themes_newTitle => 'New theme';

  @override
  String get themes_pasteCode => 'Paste theme code';

  @override
  String get themes_preview => 'Preview';

  @override
  String get themes_previewChannelChat => 'Channel chat';

  @override
  String get themes_previewDirectChat => 'Direct chat';

  @override
  String get themes_previewIncoming => 'Anyone on the mesh tonight?';

  @override
  String get themes_previewOutgoing => 'Loud and clear!';

  @override
  String get themes_previewSwitch => 'Notifications';

  @override
  String get themes_saveAndUse => 'Save and use';

  @override
  String get themes_saveFailed => 'Could not save the theme';

  @override
  String get themes_title => 'Themes';

  @override
  String get appSettings_holidayAnimations => 'Holiday message animations';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Bats, a turkey, Santa or fireworks when someone sends a holiday greeting';

  @override
  String get themes_holidays => 'Holidays';

  @override
  String get themes_holidayAutoSwitch => 'Switch automatically';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Uses each holiday\'s theme from 17 days before until the day itself';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return '$holiday theme is on automatically. Your own theme comes back after the holiday.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'On automatically';

  @override
  String get holidayGreeting_halloween => 'Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving => 'Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Merry Christmas|Merry Xmas|Happy Christmas';

  @override
  String get holidayGreeting_newYear => 'Happy New Year|Happy New Year\'s';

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
  String get receivedImage_syntheticBadge => 'AI-reconstructed';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Reconnecting…';

  @override
  String get connectSheet_title => 'Connect a radio';

  @override
  String connectSheet_reconnect(String name) {
    return 'Reconnect to $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Choose a radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB or TCP';

  @override
  String get connectSheet_stopReconnecting => 'Stop reconnecting';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Couldn\'t reach $name. Make sure it is on and nearby.';
  }

  @override
  String get chat_composerOffline => 'Connect to a radio to send messages';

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
  String get chess_menuGames => 'Chess games';

  @override
  String chess_menuGamesCount(int count) {
    return 'Chess games ($count)';
  }

  @override
  String get chess_sheetTitle => 'Chess';

  @override
  String get chess_sectionNewGame => 'New game';

  @override
  String get chess_sectionYourGames => 'Your games';

  @override
  String get chess_sectionInvites => 'Open invites';

  @override
  String get chess_sectionLive => 'Live games';

  @override
  String get chess_sectionFinished => 'Finished';

  @override
  String get chess_newChallenge => 'Challenge someone';

  @override
  String get chess_newChallengeSubtitle =>
      'Pick someone recently heard on this channel';

  @override
  String get chess_newOpenInvite => 'Post an open invite';

  @override
  String get chess_newOpenInviteSubtitle => 'Anyone on this channel can accept';

  @override
  String get chess_emptyTitle => 'No games yet';

  @override
  String get chess_emptySubtitle =>
      'Challenge someone or post an open invite. Anyone on the channel can watch.';

  @override
  String chess_vs(String white, String black) {
    return '$white vs $black';
  }

  @override
  String get chess_unknownPlayer => 'Unknown';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter challenged $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Your open invite';

  @override
  String chess_rowYourChallenge(String name) {
    return 'You challenged $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Game with $name';
  }

  @override
  String get chess_rowStarting => 'Waiting for the game to start';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Move $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name is looking for a game';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name challenged you';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Time per move: $deadline';
  }

  @override
  String get chess_accept => 'Accept';

  @override
  String get chess_decline => 'Decline';

  @override
  String get chess_remove => 'Remove';

  @override
  String get chess_cancelInvite => 'Cancel invite';

  @override
  String get chess_cancelInviteTitle => 'Cancel this invite?';

  @override
  String get chess_sendFailed => 'Couldn\'t send. Check the radio connection.';

  @override
  String chess_challengeSent(String name) {
    return 'Challenge sent to $name';
  }

  @override
  String get chess_inviteSent => 'Open invite posted';

  @override
  String get chess_pickOpponent => 'Who to challenge';

  @override
  String get chess_noRecentSenders =>
      'Nobody has posted on this channel recently.';

  @override
  String get chess_deadlineLabel => 'Time per move';

  @override
  String get chess_deadlineNone => 'No limit';

  @override
  String get chess_deadline15m => '15 minutes';

  @override
  String get chess_deadline1h => '1 hour';

  @override
  String get chess_deadline6h => '6 hours';

  @override
  String get chess_deadline1d => '1 day';

  @override
  String get chess_deadline3d => '3 days';

  @override
  String get chess_colourLabel => 'Your colour';

  @override
  String get chess_colourRandom => 'Random';

  @override
  String get chess_colourWhite => 'White';

  @override
  String get chess_colourBlack => 'Black';

  @override
  String get chess_sendChallenge => 'Send challenge';

  @override
  String get chess_postInvite => 'Post invite';

  @override
  String get chess_gameGone => 'This game is no longer available.';

  @override
  String chess_playerYou(String name) {
    return '$name (you)';
  }

  @override
  String get chess_toMoveChip => 'To move';

  @override
  String get chess_statusYourMove => 'Your move';

  @override
  String chess_statusWaiting(String name) {
    return 'Waiting for $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name to move';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return '$time left for this move';
  }

  @override
  String get chess_statusOverdue => 'Time for this move is up';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name offers a draw';
  }

  @override
  String get chess_statusUnknownPosition =>
      'The board appears with the next move.';

  @override
  String get chess_statusUnverified =>
      'Players not confirmed yet. Ask for an update to check them.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Players not confirmed: this phone didn\'t hear the invite.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Your move may not have gone out. Tap Ask for update to send it again.';

  @override
  String get chess_actionResign => 'Resign';

  @override
  String get chess_actionOfferDraw => 'Offer draw';

  @override
  String get chess_actionAcceptDraw => 'Accept draw';

  @override
  String get chess_actionClaimTimeout => 'Claim win on time';

  @override
  String get chess_actionNudge => 'Ask for update';

  @override
  String get chess_actionNudgeTooltip =>
      'Ask the players to resend the latest move';

  @override
  String get chess_resignConfirmTitle => 'Resign this game?';

  @override
  String get chess_resignConfirmBody => 'Your opponent wins.';

  @override
  String get chess_movesTitle => 'Moves';

  @override
  String get chess_noMovesYet => 'No moves yet';

  @override
  String get chess_movesMissed => '(missed)';

  @override
  String get chess_promoteTitle => 'Promote to';

  @override
  String get chess_pieceQueen => 'Queen';

  @override
  String get chess_pieceRook => 'Rook';

  @override
  String get chess_pieceBishop => 'Bishop';

  @override
  String get chess_pieceKnight => 'Knight';

  @override
  String get chess_pieceKing => 'King';

  @override
  String get chess_piecePawn => 'Pawn';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, white';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, black';
  }

  @override
  String get chess_resultDraw => 'Draw';

  @override
  String chess_resultWon(String name) {
    return '$name won';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Checkmate';

  @override
  String get chess_endResignation => 'Resignation';

  @override
  String get chess_endTimeout => 'On time';

  @override
  String get chess_endDrawAgreed => 'Draw agreed';

  @override
  String get chess_endStalemate => 'Stalemate';

  @override
  String get chess_endInsufficient => 'Not enough pieces to mate';

  @override
  String get chess_endFiftyMoves => '50-move rule';

  @override
  String get chess_endRepetition => 'Repetition';

  @override
  String get chess_endCancelled => 'Invite cancelled';

  @override
  String get chess_endDeclined => 'Challenge declined';

  @override
  String get chess_endExpired => 'Invite expired';

  @override
  String get chess_endTaken => 'Someone else accepted first';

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
  String get chess_notificationSender => 'Chess';

  @override
  String chess_notifyChallenge(String name) {
    return '$name challenged you to a game';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name accepted your game';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name accepted your game. You play white, your move.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name declined your challenge';
  }

  @override
  String get chess_notifyTaken => 'Someone else accepted that game first';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Your game started. You play white, your move.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name played $move. Your move.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Your game with $name is over';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name resigned. You win.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name offers a draw';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name accepted the draw';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name claimed a win on time';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name started a chess game with $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name played $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name resigned';
  }

  @override
  String get chess_noticeWatch => 'Watch';

  @override
  String get appSettings_gameNotices => 'Game notices in channels';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Show chess games in the channel chat. Hide them for one channel from its menu. Hiding them does not stop the game.';

  @override
  String get channels_gameNotices => 'Game notices';

  @override
  String get channels_gameNoticesShown => 'Shown in this channel';

  @override
  String get channels_gameNoticesHidden => 'Hidden in this channel';

  @override
  String get channels_gameNoticesDefault => 'Using the app default';

  @override
  String get chess_moveConfirmTitle => 'Play this move?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Are you sure you want to play $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Play move';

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
