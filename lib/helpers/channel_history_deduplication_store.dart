import '../models/channel.dart';
import '../models/channel_message.dart';
import '../storage/channel_identity_store.dart';
import '../storage/channel_message_store.dart';
import '../storage/channel_store.dart';
import '../storage/message_history_storage.dart';
import '../storage/shared_message_history_helper.dart';
import 'channel_history_deduplication.dart';

/// Reads channel identities from other nodes, then performs an indexed message
/// lookup and metadata update. Never inserts a row under the receiving node.
Future<bool> mergeOtherNodeChannelHistory({
  required String currentNode,
  required Channel channel,
  required ChannelMessage incoming,
  bool Function()? canApply,
}) async {
  final scope = SharedMessageHistoryHelper.scopeFor(currentNode);
  final identity = ChannelIdentity.of(channel);
  if (scope.isEmpty || incoming.isOutgoing || identity == null) return false;
  final keys = <String>{};
  for (final other in SharedMessageHistoryHelper.knownScopes()) {
    if (other == scope) continue;
    if (canApply?.call() == false) {
      throw StateError('Channel receive context changed');
    }
    final channels = await (ChannelStore()..setPublicKeyHex = other).loadChannels();
    final slot = ChannelIdentities.instance.findInGroup(channels, identity)?.index;
    if (slot == null) continue;
    final store = ChannelMessageStore()..setPublicKeyHex = other;
    store.replaceChannels(channels);
    keys.addAll(store.channelStorageKeys(store.keyFor, slot));
  }
  if (canApply?.call() == false) {
    throw StateError('Channel receive context changed');
  }
  if (keys.isEmpty) return false;
  final publication = channelPublicationKey(incoming);
  return MessageHistoryStorage.instance.mergeChannelHistoryDuplicate(
    storageKeys: keys.toList(),
    timestampMs: incoming.timestamp.millisecondsSinceEpoch,
    senderName: incoming.senderName,
    canApply: canApply,
    matches: (raw) =>
        channelPublicationKey(ChannelMessageStore.decodeStoredMessage(raw)) ==
        publication,
    merge: (raw) => ChannelMessageStore.encodeStoredMessage(
      mergeChannelHistoryMetadata(
        ChannelMessageStore.decodeStoredMessage(raw),
        incoming,
      ),
    ),
  );
}
