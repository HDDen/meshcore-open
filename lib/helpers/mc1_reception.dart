import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:base32/base32.dart';
import 'package:base32/encodings.dart';
import 'package:crypto/crypto.dart';

import '../models/channel_message.dart';
import '../models/message.dart';
import 'channel_app_data_helper.dart';
import 'channel_binary_data_helper.dart';
import 'message_text_codec.dart';
import 'reaction_helper.dart';

/// Session-local, bounded waiting room; applied reactions live in message storage.
/// No timers: expiration is checked when another message reaches the receiver.
class Mc1PendingReactions {
  Mc1PendingReactions({
    this.capacity = 512,
    this.maxAge = const Duration(hours: 24),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final int capacity;
  final Duration maxAge;
  final DateTime Function() _now;
  final _entries = <(String, String), (DateTime, ReactionInfo, bool Function()?)>{};
  final _running = <String, Future<void>>{};
  final _scopeCounts = <String, int>{};
  int _revision = 0;

  void remember(String scope, ReactionInfo reaction, {bool Function()? allowed}) {
    if (reaction.hashType != HashType.mc1 || capacity <= 0) {
      return;
    }
    _expire();
    _entries.putIfAbsent(
      (scope, reaction.identifier()),
      () {
        _scopeCounts.update(scope, (count) => count + 1, ifAbsent: () => 1);
        return (_now(), reaction, allowed);
      },
    );
    while (_entries.length > capacity) {
      _forget(_entries.keys.first);
    }
  }

  bool hasScope(String scope) {
    if (!_scopeCounts.containsKey(scope)) {
      return false;
    }
    _expire();
    return _scopeCounts.containsKey(scope);
  }

  List<ReactionInfo> forScope(String scope) {
    if (!_scopeCounts.containsKey(scope)) {
      return const [];
    }
    _expire();
    return [
      for (final entry in _entries.entries)
        if (entry.key.$1 == scope) entry.value.$2,
    ];
  }

  void remove(String scope, ReactionInfo reaction) =>
      _forget((scope, reaction.identifier()));

  void _forget((String, String) key) {
    if (_entries.remove(key) != null) {
      _decrement(key.$1);
    }
  }

  void _decrement(String scope) {
    final count = _scopeCounts[scope]!;
    if (count == 1) {
      _scopeCounts.remove(scope);
    } else {
      _scopeCounts[scope] = count - 1;
    }
  }

  void clearScope(String scope) {
    _revision++;
    _entries.removeWhere((key, _) => key.$1 == scope);
    _scopeCounts.remove(scope);
  }

  void clear() {
    _revision++;
    _entries.clear();
    _scopeCounts.clear();
  }

  /// Never consume a reaction until its target update is durable. Serializing
  /// per conversation prevents two early reactions from overwriting each other.
  Future<void> replay<T>(
    String scope, {
    required T? Function(ReactionInfo) match,
    required Future<void> Function(T) persist,
    required void Function(T, ReactionInfo) publish,
    required bool Function() canApply,
  }) async {
    final previous = _running[scope];
    final done = Completer<void>();
    _running[scope] = done.future;
    final revision = _revision;
    try {
      if (previous != null) {
        await previous;
      }
      for (final reaction in forScope(scope)) {
        if (revision != _revision || !canApply()) {
          return;
        }
        final updated = match(reaction);
        if (updated == null) {
          continue;
        }
        await persist(updated);
        if (revision != _revision || !canApply()) {
          return;
        }
        publish(updated, reaction);
        remove(scope, reaction);
      }
    } finally {
      done.complete();
      if (identical(_running[scope], done.future)) {
        _running.remove(scope);
      }
    }
  }

  void _expire() {
    final cutoff = _now().subtract(maxAge);
    _entries.removeWhere((key, value) {
      final expired = value.$1.isBefore(cutoff) || value.$3?.call() == false;
      if (expired) {
        _decrement(key.$1);
      }
      return expired;
    });
  }
}

/// Match against the original decoded body, before reply presentation removed
/// its mention/quote. Native reaction hashing retains its existing text input.
class Mc1ReactionMatching {
  static ReactionInfo? channelReaction(String text, String sender) {
    final reaction = ReactionHelper.parseReaction(text);
    if (reaction == null ||
        (reaction.hashType == HashType.mc1 && reaction.targetHash.endsWith(':'))) {
      return null;
    }
    reaction.senderName = sender;
    return reaction;
  }

  static final _roomTarget = RegExp(r'^[0-9a-f]{8}$', caseSensitive: false);

  static ReactionInfo? contactReaction(String text, {required bool isRoom}) {
    final reaction = ReactionHelper.parseReaction(text);
    if (reaction == null || reaction.hashType != HashType.mc1) {
      return reaction;
    }
    final author = reaction.targetHash.substring(9);
    if (!isRoom) {
      return author.isEmpty ? reaction : null;
    }
    // Room posts use only mention-first and the target author's key prefix.
    if (!text.startsWith('@[') || !_roomTarget.hasMatch(author)) {
      return null;
    }
    return ReactionInfo(
      targetHash: '${reaction.targetHash.substring(0, 9)}${author.toUpperCase()}',
      emoji: reaction.emoji, hashType: reaction.hashType,
    );
  }

  /// Preserve MeshSeq's sender and exact datagram for reactions without
  /// decoding or executing its musical event stream.
  static UnknownChannelAppData? describeDatagram(int dataType, Uint8List payload) {
    if (!ChannelBinaryDataHelper.enabled || dataType != 0x0180) {
      return null;
    }
    final envelope = ChannelAppDataHelper.tryDecodeEnvelope(payload);
    if (envelope == null || envelope.subtypeId != 4 || envelope.body.length <= 4 ||
        utf8.encode(envelope.senderName).length > 64 ||
        envelope.version != (envelope.body[4] >> 4)) {
      return null;
    }
    return UnknownChannelAppData(dataType: dataType, senderName: envelope.senderName);
  }

  static String _text(String text, String? raw, int timestamp) => raw == null
      ? text
      : MessageTextCodec.tryDecodeKnownCompression(
          raw, inheritedTimestamp: timestamp,
        ) ?? raw;

  static String _timed(String text, int timestamp, String? author) =>
      '${ReactionHelper.computeReactionHashMC1(timestamp, null, text)}:${author ?? ''}';

  static String _untimed(String text, String author) {
    return _untimedBytes(utf8.encode(text), author);
  }

  static String _untimedBytes(List<int> data, String author) {
    final digest = sha256.convert([1, ...data]).bytes;
    final hash = base32.encode(
      Uint8List.fromList(digest.sublist(0, 5)), encoding: Encoding.crockford,
    ).toLowerCase();
    return '$hash:$author';
  }

  static ChannelMessage? channel(
    List<ChannelMessage> messages, ReactionInfo reaction, {
    Map<ChannelMessage, String?>? targets,
  }) {
    ChannelMessage? changed;
    final isMc1 = reaction.hashType == HashType.mc1;
    final author = isMc1 && reaction.targetHash.length >= 9
        ? reaction.targetHash.substring(9) : null;
    String? targetOf(ChannelMessage m) {
      if (m.wasBinaryTransport) {
        final data = m.rawPayload;
        return data == null ? null : _untimedBytes(data, m.senderName);
      }
      final timestamp = (m.isOutgoing ? m.sentByRadioAt ?? m.timestamp : m.timestamp)
          .millisecondsSinceEpoch ~/ 1000;
      return _timed(_text(m.text, m.rawText, timestamp), timestamp, m.senderName);
    }
    ReactionHelper.applyReaction<ChannelMessage>(
      messages: messages,
      reactionInfo: reaction,
      getTimestampSecs: (m) => m.timestamp.millisecondsSinceEpoch ~/ 1000,
      getSenderName: (m) => m.senderName,
      getMessageText: (m) => m.text,
      getReactions: (m) => m.reactions,
      shouldSkip: (m) => isMc1 && (m.wasBlocked || m.senderName != author),
      getMc1Target: (m) => targets == null
          ? targetOf(m) : targets.putIfAbsent(m, () => targetOf(m)),
      updateMessage: (index, reactions) {
        final original = messages[index];
        final updated = original.copyWith(reactions: reactions);
        // Only reaction metadata changed; all hash inputs are identical.
        if (targets != null && targets.containsKey(original)) {
          targets[updated] = targets[original];
        }
        changed = updated;
      },
    );
    return changed;
  }

  static Message? contact(
    List<Message> messages, ReactionInfo reaction, {
    required bool isRoom,
    required bool targetOutgoing,
    required String? selfKey,
    required String? Function(Message) nativeAuthor,
    Map<Message, String?>? targets,
  }) {
    Message? changed;
    final isMc1 = reaction.hashType == HashType.mc1;
    final author = isMc1 && reaction.targetHash.length >= 9
        ? reaction.targetHash.substring(9) : null;
    String? prefixOf(Message m) => m.isOutgoing
        ? (selfKey != null && selfKey.length >= 8 ? selfKey.substring(0, 8).toUpperCase() : null)
        : (m.fourByteRoomContactKey.length == 4
            ? m.fourByteRoomContactKey.map((b) => b.toRadixString(16).padLeft(2, '0')).join().toUpperCase()
            : null);
    String? targetOf(Message m) {
      final prefix = isRoom ? prefixOf(m) : null;
      if (isRoom && prefix == null) {
        return null;
      }
      final timestamp = (m.isOutgoing ? m.sentByRadioAt ?? m.timestamp : m.timestamp)
          .millisecondsSinceEpoch ~/ 1000;
      final text = _text(m.text, m.rawText, timestamp);
      return isRoom ? _untimed(text, prefix!) : _timed(text, timestamp, null);
    }
    ReactionHelper.applyReaction<Message>(
      messages: messages,
      reactionInfo: reaction,
      getTimestampSecs: (m) => m.timestamp.millisecondsSinceEpoch ~/ 1000,
      getSenderName: nativeAuthor,
      getMessageText: (m) => m.text,
      getReactions: (m) => m.reactions,
      shouldSkip: (m) => (isMc1 && (m.isCli || m.wasBlocked ||
          (isRoom && prefixOf(m) != author))) ||
          (!isMc1 && !isRoom && m.isOutgoing != targetOutgoing),
      getMc1Target: (m) => targets == null
          ? targetOf(m) : targets.putIfAbsent(m, () => targetOf(m)),
      updateMessage: (index, reactions) {
        final original = messages[index];
        final updated = original.copyWith(reactions: reactions);
        // Only reaction metadata changed; all hash inputs are identical.
        if (targets != null && targets.containsKey(original)) {
          targets[updated] = targets[original];
        }
        changed = updated;
      },
    );
    return changed;
  }
}
