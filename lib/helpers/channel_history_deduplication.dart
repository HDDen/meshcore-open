import 'dart:convert';
import 'dart:typed_data';

import '../models/channel_message.dart';
import 'channel_path_signal_helper.dart';
import 'message_text_codec.dart';

typedef ChannelPublicationKey = ({int timestamp, String sender, String text});

ChannelPublicationKey channelPublicationKey(ChannelMessage message) => (
  timestamp: message.timestamp.millisecondsSinceEpoch,
  sender: message.senderName,
  text: channelPublicationText(message),
);

// Compare the original decoded publication, before reply UI strips its mention.
String channelPublicationText(ChannelMessage message) {
  final raw = message.rawText;
  if (raw == null) return message.text;
  return MessageTextCodec.tryDecodeKnownCompression(
    raw,
    inheritedTimestamp: message.timestamp.millisecondsSinceEpoch ~/ 1000,
  ) ?? raw;
}

int compareChannelPublicationTime(ChannelMessage a, ChannelMessage b) {
  final at = a.timestamp.compareTo(b.timestamp);
  if (at != 0) return at;
  final received = a.receivedAt.compareTo(b.receivedAt);
  return received != 0 ? received : a.messageId.compareTo(b.messageId);
}

bool _hasResolvedHistoryRegion(ChannelMessage message) =>
    !message.packetRegionNotMatched &&
    (message.packetRegionInfoAvailable ||
        (message.packetRegion?.trim().isNotEmpty ?? false));

/// Preserve canonical IDs, read/filter/signature state and first reception.
/// Fill unknown region information only until the first resolved observation.
/// Cross-node receptions are not counted as fresh on-air repeat observations.
ChannelMessage mergeChannelHistoryMetadata(
  ChannelMessage original,
  ChannelMessage incoming,
) {
  final withRegion = !_hasResolvedHistoryRegion(original) &&
          _hasResolvedHistoryRegion(incoming)
      ? original.copyWith(
          packetRegion: incoming.packetRegion,
          packetRegionInfoAvailable: true,
          packetRegionNotMatched: false,
        )
      : original;
  // Region resolution is independent of route width. Variants/observations
  // currently share the primary route's hash width.
  if ((original.pathHashWidth ?? 1) != (incoming.pathHashWidth ?? 1)) {
    return withRegion;
  }
  final variants = <String, Uint8List>{};
  for (final path in [
    ...original.pathVariants,
    ...incoming.pathVariants,
    original.pathBytes,
    incoming.pathBytes,
  ]) {
    variants.putIfAbsent(base64Encode(path), () => path);
  }
  return withRegion.copyWith(
    pathVariants: variants.values.toList(),
    pathObservations: ChannelPathSignalHelper.merge(
      original.pathObservations,
      incoming.pathObservations,
    ),
  );
}

List<ChannelMessage> mergeDeduplicatedChannelHistory(
  List<ChannelMessage> primary,
  List<ChannelMessage> secondary,
) {
  final messages = <ChannelPublicationKey, ChannelMessage>{};
  for (final message in [...secondary, ...primary]) {
    final key = channelPublicationKey(message);
    final previous = messages[key];
    if (previous == null) {
      messages[key] = message;
    } else {
      final previousFirst = previous.receivedAt.isBefore(message.receivedAt);
      messages[key] = mergeChannelHistoryMetadata(
        previousFirst ? previous : message,
        previousFirst ? message : previous,
      );
    }
  }
  return messages.values.toList()..sort(compareChannelPublicationTime);
}
