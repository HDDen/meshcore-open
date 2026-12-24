import 'dart:convert';

import '../models/channel_message.dart';
import '../utils/app_logger.dart';
import 'channel_identity_store.dart';
import 'channel_message_store.dart';
import 'channel_name_keyed_store.dart';
import 'message_history_storage.dart';

/// Local history metadata, independent of the node's current channel slots.
Map<String, dynamic> bindChannelHistoryRow(
  Map<String, dynamic> row, ChannelIdentity? identity,
) => identity == null ? row : {
  ...row,
  'historyChannelPskId': identity.pskId,
  'historyChannelName': identity.name,
};

bool channelHistoryRowMatches(Map<String, dynamic> row, ChannelIdentity identity) {
  final pskId = row['historyChannelPskId'];
  final name = row['historyChannelName'];
  return pskId is String && name is String &&
      ChannelIdentities.instance.sameChannel(identity, ChannelIdentity(pskId, name));
}

List<String> channelHistoryKeysForScope(
  String scope, {
  required Iterable<ChannelIdentity> identities,
}) {
  final stored = MessageHistoryStorage.instance.getKeys(MessageHistoryKind.channel);
  return {
    for (final identity in identities)
      for (final name in ChannelIdentities.instance.namesOf(identity))
        ChannelNameKeyedStore.nameStorageKey('channel_messages_$scope', name),
  }.where(stored.contains).toList();
}

Future<List<Map<String, dynamic>>> readChannelHistoryRows(String key) async {
  final encoded = await MessageHistoryStorage.instance.getString(
    MessageHistoryKind.channel, key,
  );
  if (encoded == null) return [];
  try {
    final rows = jsonDecode(encoded) as List;
    return [for (final row in rows) if (row is Map<String, dynamic>) row];
  } on FormatException {
    appLogger.warn('Unreadable stored channel history', tag: 'MessageHistory');
    return [];
  } on TypeError {
    appLogger.warn('Invalid stored channel history shape', tag: 'MessageHistory');
    return [];
  }
}

ChannelMessage? decodeBoundChannelHistoryRow(Map<String, dynamic> row) {
  try {
    return ChannelMessageStore.decodeStoredMessage(row);
  } catch (error) {
    if (error is OutOfMemoryError || error is StackOverflowError) rethrow;
    appLogger.warn('Skipping invalid stored channel row: ${error.runtimeType}',
        tag: 'MessageHistory');
    return null;
  }
}

/// Patch/delete only this logical channel, preserving other bindings in a
/// name-keyed bucket and the original metadata on surviving rows.
Future<bool> rewriteBoundChannelHistory({
  required String scope,
  required ChannelIdentity identity,
  required List<ChannelMessage> Function(List<ChannelMessage>) rewrite,
}) async {
  return MessageHistoryStorage.instance.rewriteChannelHistoryRows(
    channelHistoryKeysForScope(scope, identities: [identity]),
    (row) {
      if (!channelHistoryRowMatches(row, identity)) return row;
      final message = decodeBoundChannelHistoryRow(row);
      if (message == null) return row;
      final rewritten = rewrite([message]);
      if (rewritten.isEmpty) return null;
      if (identical(rewritten.single, message)) return row;
      return {...row, ...ChannelMessageStore.encodeStoredMessage(rewritten.single)};
    },
  );
}
