import 'dart:convert';
import 'dart:typed_data';

import 'package:base32/base32.dart';
import 'package:base32/encodings.dart';
import 'package:crypto/crypto.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';
import 'package:meshcore_open/models/channel_message.dart';

/// Same synthetic inputs for equivalence tests and both benchmark paths.
List<ChannelMessage> mc1LookupMessages() => [
  for (var i = 0; i < 96; i++)
    ChannelMessage(
      senderName: i % 3 == 0 ? 'Alice' : 'Node${i % 8}', text: 'Hello world!',
      timestamp: DateTime.fromMillisecondsSinceEpoch(1234567890000),
      messageId: 'message-$i', isOutgoing: false,
      wasBinaryTransport: i % 3 == 0,
      rawPayload: i % 3 == 0 ? Uint8List.fromList(mc1LookupData) : null,
    ),
];

const mc1LookupData = <int>[5, 65, 108, 105, 99, 101, 0x14, 0, 0x42, 0x10];

List<ReactionInfo> mc1LookupReactions() {
  final binaryHash = mc1LookupUntimedHash(mc1LookupData);
  return [
    for (var i = 0; i < 32; i++)
      ReactionInfo(
        targetHash: '${i % 4 == 0 ? '00000000' : i % 4 == 1 ? binaryHash : 'tyvbkb33'}:${i % 4 == 1 ? 'Alice' : 'Node${i % 8}'}',
        emoji: i.isEven ? '👍' : '❤️', hashType: HashType.mc1,
        senderName: 'Reactor$i',
      ),
  ];
}

String mc1LookupUntimedHash(List<int> data) => base32.encode(
  Uint8List.fromList(sha256.convert([1, ...data]).bytes.take(5).toList()),
  encoding: Encoding.crockford,
).toLowerCase();

typedef Mc1Lookup = ChannelMessage? Function(
  List<ChannelMessage>, ReactionInfo, Map<ChannelMessage, String?>,
);

List<ChannelMessage> mc1LookupBatch(
  List<ChannelMessage> corpus, List<ReactionInfo> reactions, Mc1Lookup lookup,
) {
  final messages = List<ChannelMessage>.of(corpus);
  final positions = <String, int>{
    for (var i = 0; i < messages.length; i++) messages[i].messageId: i,
  };
  final targets = Map<ChannelMessage, String?>.identity();
  for (final reaction in reactions) {
    final changed = lookup(messages, reaction, targets);
    if (changed != null) {
      messages[positions[changed.messageId]!] = changed;
    }
  }
  return messages;
}

String mc1LookupSnapshot(List<ChannelMessage> messages) => jsonEncode([
  for (final message in messages) [message.messageId, message.reactions],
]);
