// Frozen receive matcher before performance changes. Keep unchanged for
// equivalence checks and before/after benchmarks on the same corpus.
import 'dart:convert';
import 'dart:typed_data';

import 'package:base32/base32.dart';
import 'package:base32/encodings.dart';
import 'package:crypto/crypto.dart';

import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/helpers/channel_app_data_helper.dart';
import 'package:meshcore_open/helpers/channel_binary_data_helper.dart';
import 'package:meshcore_open/helpers/message_text_codec.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';

class Mc1MatchingReference {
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
    List<ChannelMessage> messages, ReactionInfo reaction,
  ) {
    ChannelMessage? changed;
    ReactionHelper.applyReaction<ChannelMessage>(
      messages: messages,
      reactionInfo: reaction,
      getTimestampSecs: (m) => m.timestamp.millisecondsSinceEpoch ~/ 1000,
      getSenderName: (m) => m.senderName,
      getMessageText: (m) => m.text,
      getReactions: (m) => m.reactions,
      shouldSkip: (m) => reaction.hashType == HashType.mc1 && m.wasBlocked,
      getMc1Target: (m) {
        if (m.wasBinaryTransport) {
          final data = m.rawPayload;
          return data == null ? null : _untimedBytes(data, m.senderName);
        }
        final timestamp = (m.isOutgoing ? m.sentByRadioAt ?? m.timestamp : m.timestamp)
            .millisecondsSinceEpoch ~/ 1000;
        return _timed(_text(m.text, m.rawText, timestamp), timestamp, m.senderName);
      },
      updateMessage: (index, reactions) {
        changed = messages[index].copyWith(reactions: reactions);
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
  }) {
    Message? changed;
    ReactionHelper.applyReaction<Message>(
      messages: messages,
      reactionInfo: reaction,
      getTimestampSecs: (m) => m.timestamp.millisecondsSinceEpoch ~/ 1000,
      getSenderName: nativeAuthor,
      getMessageText: (m) => m.text,
      getReactions: (m) => m.reactions,
      shouldSkip: (m) => (reaction.hashType == HashType.mc1 && (m.isCli || m.wasBlocked)) ||
          (reaction.hashType != HashType.mc1 && !isRoom && m.isOutgoing != targetOutgoing),
      getMc1Target: (m) {
        final timestamp = (m.isOutgoing ? m.sentByRadioAt ?? m.timestamp : m.timestamp)
            .millisecondsSinceEpoch ~/ 1000;
        final text = _text(m.text, m.rawText, timestamp);
        if (!isRoom) {
          return _timed(text, timestamp, null);
        }
        final prefix = m.isOutgoing
            ? (selfKey != null && selfKey.length >= 8 ? selfKey.substring(0, 8) : null)
            : (m.fourByteRoomContactKey.length == 4
                ? m.fourByteRoomContactKey.map((b) => b.toRadixString(16).padLeft(2, '0')).join()
                : null);
        return prefix == null ? null : _untimed(text, prefix.toUpperCase());
      },
      updateMessage: (index, reactions) {
        changed = messages[index].copyWith(reactions: reactions);
      },
    );
    return changed;
  }
}
