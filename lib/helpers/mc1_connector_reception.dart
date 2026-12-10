part of '../connector/meshcore_connector.dart';

extension _Mc1ConnectorReception on MeshCoreConnector {
  void _retryMc1LoadedHistory(Future<void> replay) {
    unawaited(replay.catchError((Object error, StackTrace stack) {
      appLogger.warn('MC1 reaction history update failed: $error\n$stack', tag: 'MessageHistory');
    }));
  }

  Future<void> _replayMc1Channel(int channelIndex, {bool Function()? canApply}) async {
    if (!_mc1Pending.hasScope('c:$channelIndex')) {
      return;
    }
    final messages = _channelMessages[channelIndex];
    if (messages == null) {
      return;
    }
    final node = selfPublicKeyHex;
    final generation = _conversationLoadGeneration;
    final targets = Map<ChannelMessage, String?>.identity();
    await _mc1Pending.replay<ChannelMessage>(
      'c:$channelIndex',
      canApply: () => !_disposed && node == selfPublicKeyHex &&
          generation == _conversationLoadGeneration && canApply?.call() != false &&
          identical(messages, _channelMessages[channelIndex]),
      match: (reaction) => Mc1ReactionMatching.channel(messages, reaction, targets: targets),
      persist: (updated) => _channelMessageStore.saveChannelMessage(
        channelIndex, updated, requireBinding: canApply != null,
      ),
      publish: (changed, reaction) {
        final index = messages.indexWhere((m) => m.messageId == changed.messageId);
        if (index >= 0) {
          messages[index] = changed;
        }
        _processedChannelReactions.putIfAbsent(channelIndex, () => {})
            .add(reaction.identifier());
        notifyListeners();
      },
    );
  }

  Future<void> _replayMc1Contact(String key, {bool Function()? canApply}) async {
    if (!_mc1Pending.hasScope('d:$key')) {
      return;
    }
    final messages = _conversations[key];
    if (messages == null) {
      return;
    }
    final node = selfPublicKeyHex;
    final generation = _conversationLoadGeneration;
    final history = MessageStore()..setPublicKeyHex = node;
    final contact = getContactByPubKeyHex(key);
    final isRoom = contact?.type == advTypeRoom;
    final targets = Map<Message, String?>.identity();
    await _mc1Pending.replay<Message>(
      'd:$key',
      canApply: () => !_disposed && node == selfPublicKeyHex &&
          generation == _conversationLoadGeneration && canApply?.call() != false &&
          identical(messages, _conversations[key]),
      match: (reaction) => Mc1ReactionMatching.contact(
        messages, reaction, isRoom: isRoom, targetOutgoing: true,
        selfKey: node, targets: targets,
        nativeAuthor: (m) => _resolveContactSenderName(m, contact, isRoom),
      ),
      persist: (updated) => history.saveMessage(key, updated),
      publish: (changed, reaction) {
        final index = messages.indexWhere((m) => m.messageId == changed.messageId);
        if (index >= 0) {
          messages[index] = changed;
        }
        _processedContactReactions.putIfAbsent(key, () => {})
            .add(reaction.identifier());
        notifyListeners();
      },
    );
  }
}
