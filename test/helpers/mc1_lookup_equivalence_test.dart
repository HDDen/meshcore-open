import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mc1_reception.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/message.dart';

import '../support/mc1_lookup_corpus.dart';
import '../support/mc1_matching_reference.dart';

void main() {
  test('optimized batch matches frozen receiver on same fixed corpus', () {
    final messages = mc1LookupMessages();
    final reactions = mc1LookupReactions();
    final reference = mc1LookupBatch(messages, reactions,
        (m, r, _) => Mc1MatchingReference.channel(m, r));
    final optimized = mc1LookupBatch(messages, reactions,
        (m, r, cache) => Mc1ReactionMatching.channel(m, r, targets: cache));
    expect(mc1LookupSnapshot(optimized), mc1LookupSnapshot(reference));
    expect(messages.every((m) => m.reactions.isEmpty), isTrue);
  });

  test('cache is optional; replaced message objects use their new timestamp', () {
    final original = ChannelMessage(
      senderName: 'Node2', text: 'Hello world!',
      timestamp: DateTime.fromMillisecondsSinceEpoch(1234567890000),
      isOutgoing: false,
    );
    final reaction = mc1LookupReactions()[2];
    final targets = Map<ChannelMessage, String?>.identity();
    expect(Mc1ReactionMatching.channel([original], reaction, targets: targets), isNotNull);
    expect(Mc1ReactionMatching.channel([original], reaction), isNotNull);
    final replaced = original.copyWith(timestamp: original.timestamp.add(const Duration(seconds: 1)));
    expect(Mc1ReactionMatching.channel([replaced], reaction, targets: targets), isNull);
    expect(Mc1MatchingReference.channel([replaced], reaction), isNull);
  });

  test('room prefilter and replay-local cache preserve target and reactions', () {
    final messages = [
      for (var i = 0; i < 8; i++)
        Message(
          senderKey: Uint8List(32), text: 'Hello world!', messageId: 'room-$i',
          timestamp: DateTime.fromMillisecondsSinceEpoch(1234567890000),
          isOutgoing: false, isCli: false, status: MessageStatus.delivered,
          pathBytes: Uint8List(0), fourByteRoomContactKey: Uint8List.fromList([1, 2, 3, i]),
        ),
    ];
    final targets = Map<Message, String?>.identity();
    final hash = mc1LookupUntimedHash(utf8.encode('Hello world!'));
    for (final prefix in ['01020307', '01020301', 'FFFFFFFF']) {
      final reaction = ReactionInfo(targetHash: '$hash:$prefix',
          emoji: '👍', hashType: HashType.mc1, senderName: 'Reactor');
      final expected = Mc1MatchingReference.contact(messages, reaction,
          isRoom: true, targetOutgoing: true, selfKey: null, nativeAuthor: (_) => null);
      final actual = Mc1ReactionMatching.contact(messages, reaction,
          isRoom: true, targetOutgoing: true, selfKey: null,
          nativeAuthor: (_) => null, targets: targets);
      expect(actual?.messageId, expected?.messageId);
      expect(actual?.reactions, expected?.reactions);
      expect(actual != null, prefix != 'FFFFFFFF');
    }
  });

  test('cached reply regex keeps the original mention grammar', () {
    final reference = RegExp(r'^@\[([^\]]+)\]\s+(.+)$', dotAll: true);
    for (final text in [
      'ordinary message', '@Alice hello', '@[] hello', '@[Alice]',
      '@[Alice] hello', '@[Alice]\n>Hello worl..\nanswer',
      '@[Alice]\t\ntext\nnext line', '@[Alice]👍\ntyvbkb33',
    ]) {
      final before = reference.firstMatch(text);
      final after = ChannelMessage.parseReplyMention(text);
      expect(after?.mentionedNode, before?.group(1), reason: text);
      expect(after?.actualMessage, before?.group(2), reason: text);
    }
  });
}
