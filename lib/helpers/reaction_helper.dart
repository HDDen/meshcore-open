import 'dart:typed_data';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:base32/base32.dart';
import 'package:base32/encodings.dart';
import '../widgets/emoji_picker.dart';
import 'mc1_emoji.dart';

enum HashType { ours, mc1 }

class ReactionInfo {
  final String targetHash;
  final String emoji;
  HashType hashType;
  String? senderName; // Who sent the reaction

  ReactionInfo({
    required this.targetHash,
    required this.emoji,
    required this.hashType,
    this.senderName,
  });

  String identifier() {
    return '$targetHash:$emoji:$hashType:${senderName ?? ""}';
  }
}

class ReactionHelper {
  static final RegExp _reactionPattern = RegExp(
    r'^r:([0-9a-f]{4}):([0-9a-f]{2})$',
  );
  static final RegExp _mc1Pattern = RegExp(
    r'^(?:@\[([^\]]+)])?(.+?)\n([a-tv-zA-TV-Z0-9]{8})$',
  );
  static final RegExp _mc1LegacyPattern = RegExp(
    r'^(.+?)(?:@\[(.*)])?\n([a-tv-zA-TV-Z0-9]{8})$',
  );

  /// Apply a reaction to a list of messages by matching the reaction hash.
  ///
  /// [messages] - the message list to search
  /// [reactionInfo] - the parsed reaction
  /// [getTimestampSecs] - extract timestamp seconds from a message
  /// [getSenderName] - extract sender name for hash (null for 1:1 implicit)
  /// [getMessageText] - extract message text
  /// [getReactions] - extract current reactions map
  /// [getMc1Target] - optional transport-specific MC1 hash and author key
  /// [shouldSkip] - filter function to skip messages (e.g., skip outgoing for incoming reactions)
  /// [updateMessage] - callback to update the message at index with new reactions
  ///
  /// Returns whether a match was found.
  static bool applyReaction<T>({
    required List<T> messages,
    required ReactionInfo reactionInfo,
    required int Function(T) getTimestampSecs,
    required String? Function(T) getSenderName,
    required String Function(T) getMessageText,
    required Map<String, List<String?>> Function(T) getReactions,
    required bool Function(T) shouldSkip,
    String? Function(T)? getMc1Target,
    required void Function(
      int index,
      Map<String, List<String?>> newReactions,
    )
    updateMessage,
  }) {
    final targetHash = reactionInfo.targetHash;
    final hashFunc = switch (reactionInfo.hashType) {
      HashType.ours => computeReactionHash,
      HashType.mc1 => ((ts, senderName, text) => _concatenateHashAndSender(
        computeReactionHashMC1(ts, senderName, text),
        senderName,
      )),
    };
    for (int i = messages.length - 1; i >= 0; i--) {
      final msg = messages[i];
      if (shouldSkip(msg)) continue;

      final msgHash = reactionInfo.hashType == HashType.mc1 && getMc1Target != null
          ? getMc1Target(msg)
          : hashFunc(
        getTimestampSecs(msg),
        getSenderName(msg),
        getMessageText(msg),
      );
      if (msgHash == targetHash) {
        final currentReactions = getReactions(msg).map(
          (emoji, senders) => MapEntry(emoji, List<String?>.from(senders)),
        );
        final senders = currentReactions[reactionInfo.emoji] ??= [];
        if (reactionInfo.hashType != HashType.mc1 ||
            !senders.contains(reactionInfo.senderName)) {
          senders.add(reactionInfo.senderName);
        }
        updateMessage(i, currentReactions);
        return true;
      }
    }
    return false;
  }

  static List<String>? _cachedEmojis;

  /// Combined list of all reaction emojis in fixed order.
  /// Order must stay stable for index compatibility.
  static List<String> get reactionEmojis {
    return _cachedEmojis ??= [
      ...EmojiPicker.quickEmojis,
      ...EmojiPicker.smileys,
      ...EmojiPicker.gestures,
      ...EmojiPicker.hearts,
      ...EmojiPicker.objects,
    ];
  }

  /// Convert emoji to 2-char hex index. Returns null if emoji not in list.
  static String? emojiToIndex(String emoji) {
    final idx = reactionEmojis.indexOf(emoji);
    if (idx < 0) return null;
    return idx.toRadixString(16).padLeft(2, '0');
  }

  /// Convert 2-char hex index to emoji. Returns null if invalid index.
  static String? indexToEmoji(String hexIndex) {
    final idx = int.tryParse(hexIndex, radix: 16);
    if (idx == null || idx < 0 || idx >= reactionEmojis.length) return null;
    return reactionEmojis[idx];
  }

  /// Compute a 4-char hex hash for a message reaction.
  /// Hash input: timestampSeconds + [senderName] + first 5 chars of text
  /// For 1:1 chats, senderName can be null (sender is implicit).
  static String computeReactionHash(
    int timestampSeconds,
    String? senderName,
    String text,
  ) {
    final first5 = text.length >= 5 ? text.substring(0, 5) : text;
    final input = senderName != null
        ? '$timestampSeconds$senderName$first5'
        : '$timestampSeconds$first5';
    // Take the lower 16 bits of the string hash, format as 4 hex chars
    final hash = stableStringHash(input) & 0xFFFF;
    return hash.toRadixString(16).padLeft(4, '0');
  }

  /// Platform-independent reimplementation of the Dart VM's
  /// `String.hashCode` (one-at-a-time hash over UTF-16 code units, finalized
  /// to 30 bits). Reaction hashes were originally computed with
  /// `String.hashCode`, which differs on the web (dart2js), so this keeps
  /// the wire format identical to existing native clients while giving web
  /// builds the same result.
  static int stableStringHash(String input) {
    const mask32 = 0xFFFFFFFF;
    var hash = 0;
    for (final unit in input.codeUnits) {
      hash = (hash + unit) & mask32;
      hash = (hash + ((hash << 10) & mask32)) & mask32;
      hash ^= hash >> 6;
    }
    hash = (hash + ((hash << 3) & mask32)) & mask32;
    hash ^= hash >> 11;
    hash = (hash + ((hash << 15) & mask32)) & mask32;
    hash &= 0x3FFFFFFF;
    return hash == 0 ? 1 : hash;
  }

  // Compute the type of reaction hash used by MeshCoreOne.
  static String computeReactionHashMC1(
    int timestampSeconds,
    String? senderName,
    String messageText,
  ) {
    // raw hash is first 5 bytes of SHA-256(UTF-8 text + uint32-LE sender timestamp)
    Uint8List messageBytes = utf8.encode(messageText);
    ByteData timestampBytes = ByteData(4)
      ..setUint32(0, timestampSeconds, Endian.little);
    final hash = sha256
        .convert(messageBytes + timestampBytes.buffer.asUint8List())
        .bytes
        .sublist(0, 5);

    // encode as 8 chars of Crockford base32
    return base32
        .encode(Uint8List.fromList(hash), encoding: Encoding.crockford)
        .toLowerCase();
  }

  // MeshCoreOne-style reaction hashes don't depend on the sender name,
  // and we're expected to check the hash and sender name separately.
  // Our own reaction hashes include it. Rather than store the sender
  // Name in ReactionInfo and complicate the logic in applyReaction(),
  // we just tack the senderName onto the end of the "hash".
  static String _concatenateHashAndSender(String hash, String? senderName) {
    return "$hash:${senderName ?? ''}";
  }

  static ReactionInfo? parseReaction(String text) {
    final ours = parseReactionOurs(text);
    if (ours != null) return ours;
    // Both MeshCore One forms end in a newline and an 8-character hash, which
    // spares ordinary messages the two regular expressions.
    if (text.length < 10 || text.codeUnitAt(text.length - 9) != 0x0A) {
      return null;
    }
    return parseReactionMC1(text) ?? parseReactionMC1Legacy(text);
  }

  static ReactionInfo? parseReactionMC1(String text) {
    // See https://github.com/Avi0n/MeshCoreOne/blob/main/docs/Reactions.md
    // This regex matches both the channel format, which includes the sender name,
    // and the chat (DM) format, which omits it.
    final match = _mc1Pattern.firstMatch(text);
    if (match == null) return null;

    final senderName = match.group(1);
    final emoji = match.group(2)!;
    final hash = match.group(3)?.toLowerCase().replaceAll('o', '0').replaceAll('i', '1').replaceAll('l', '1');
    if (!isMc1ReactionEmoji(emoji)) return null;

    return ReactionInfo(
      targetHash: _concatenateHashAndSender(hash!, senderName),
      emoji: emoji,
      hashType: HashType.mc1,
    );
  }

  static ReactionInfo? parseReactionMC1Legacy(String text) {
    // See https://github.com/Avi0n/MeshCoreOne/blob/main/docs/Reactions.md
    // This regex matches both the channel format, which includes the sender name,
    // and the chat (DM) format, which omits it.
    final match = _mc1LegacyPattern.firstMatch(text);
    if (match == null) return null;

    final hash = match.group(3)?.toLowerCase().replaceAll('o', '0').replaceAll('i', '1').replaceAll('l', '1');
    final senderName = match.group(2);
    final emoji = match.group(1)!;
    if (!isMc1ReactionEmoji(emoji)) return null;

    return ReactionInfo(
      targetHash: _concatenateHashAndSender(hash!, senderName),
      emoji: emoji,
      hashType: HashType.mc1,
    );
  }

  /// Parse reaction format: r:HASH:INDEX (where INDEX is 2-char hex emoji index)
  /// Returns null if text is not a valid reaction format
  static ReactionInfo? parseReactionOurs(String text) {
    if (!text.startsWith('r:')) return null;
    final match = _reactionPattern.firstMatch(text);
    if (match == null) return null;

    final emoji = indexToEmoji(match.group(2)!);
    if (emoji == null) return null;
    return ReactionInfo(
      targetHash: match.group(1)!,
      emoji: emoji,
      hashType: HashType.ours,
    );
  }

  /// Encode a reaction message that parseReaction() can parse.
  static String encodeReaction(String hash, String emojiIndex) {
    return 'r:$hash:$emojiIndex';
  }
}
