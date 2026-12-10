import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/channel_mention_matcher.dart';
import 'package:meshcore_open/helpers/exact_quote_helper.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';
import 'package:meshcore_open/models/channel_message.dart';

typedef _Post = ({String id, String author, String text, int timestamp});

// Owner validated the pre-integration corpus. Existing contracts below stay
// fixed; the former gap cases now assert their intended receive behavior. All identifiers
// are synthetic; the hash vector is already fixed in reaction_helper_test.dart.
const _posts = <_Post>[
  (id: 'older', author: 'Alice', text: 'Hello world!', timestamp: 1234567890),
  (id: 'other', author: 'Bob', text: 'Hello world!', timestamp: 1234567890),
  (id: 'newer', author: 'Alice', text: 'Something else', timestamp: 1234567891),
];

ResolvedQuote<_Post>? _resolve(String wire, {List<_Post> posts = _posts}) {
  final reply = ChannelMessage.parseReplyMention(wire);
  if (reply == null) {
    return null;
  }
  return ExactQuoteHelper.resolveReplyWith<_Post>(
    body: reply.actualMessage,
    mentionedNode: reply.mentionedNode,
    history: posts,
    authorOf: (post) => post.author,
    textOf: (post) => post.text,
  );
}

void main() {
  group('MC1 receive baseline: preserved contracts', () {
    test('fixed timed hash excludes the separately matched author', () {
      for (final author in <String?>['Alice', 'Bob', null]) {
        expect(
          ReactionHelper.computeReactionHashMC1(
            1234567890, author, 'Hello world!',
          ),
          'tyvbkb33',
        );
      }
      expect(
        ReactionHelper.computeReactionHash(1700000000, 'Bob', 'hello'),
        'e779',
      );
      expect(ReactionHelper.encodeReaction('e779', '00'), 'r:e779:00');
    });

    test('current, legacy and DM reactions preserve their target', () {
      const cases = <String, String>{
        '@[Alice]👍\ntyvbkb33': 'tyvbkb33:Alice',
        '👍@[Alice]\ntyvbkb33': 'tyvbkb33:Alice',
        '@[Alice]👍\nTYVBKB33': 'tyvbkb33:Alice',
        '👍\ntyvbkb33': 'tyvbkb33:',
      };
      for (final entry in cases.entries) {
        final reaction = ReactionHelper.parseReaction(entry.key);
        expect(reaction, isNotNull, reason: entry.key);
        expect(reaction!.targetHash, entry.value);
        expect(reaction.emoji, '👍');
        expect(reaction.hashType, HashType.mc1);
      }
    });

    test('reaction reaches the older matching author, not newest chat row', () {
      final reaction = ReactionHelper.parseReaction('@[Alice]👍\ntyvbkb33')!;
      reaction.senderName = 'Carol';
      String? updatedId;
      Map<String, List<String?>>? updatedReactions;
      final matched = ReactionHelper.applyReaction<_Post>(
        messages: _posts,
        reactionInfo: reaction,
        getTimestampSecs: (post) => post.timestamp,
        getSenderName: (post) => post.author,
        getMessageText: (post) => post.text,
        getReactions: (_) => const {},
        shouldSkip: (_) => false,
        updateMessage: (index, reactions) {
          updatedId = _posts[index].id;
          updatedReactions = reactions;
        },
      );
      expect(matched, isTrue);
      expect(updatedId, 'older');
      expect(updatedReactions, {'👍': ['Carol']});
    });

    test('ordinary two-line messages are not reactions', () {
      for (final wire in [
        'hello\ntyvbkb33',
        '@[Alice]👍 thanks\ntyvbkb33',
        '@[Alice]👍👍\ntyvbkb33',
        '@[Alice]👍\nnot-a-hash',
      ]) {
        expect(ReactionHelper.parseReaction(wire), isNull, reason: wire);
      }
    });

    test('bracket mentions and short untruncated MC1 replies already work', () {
      expect(ChannelMentionMatcher.mentions('Hi @[Alice]', 'alice'), isTrue);
      expect(ChannelMentionMatcher.mentions('Hi @[Alice2]', 'Alice'), isFalse);
      final reply = _resolve('@[Alice]\n>Hello world!\nanswer');
      expect(reply?.quoted?.id, 'older');
      expect(reply?.text, 'answer');
      expect(_resolve('@[Bob]\n>Hello world!\nanswer')?.quoted?.id, 'other');
    });

    test('native three-dot quotes retain the older-message anchor', () {
      final reply = _resolve('@[Alice] >Hello worl...\nanswer');
      expect(reply?.quoted?.id, 'older');
      expect(reply?.fragment, 'Hello worl...');
      expect(reply?.text, 'answer');
      expect(_resolve('@[Missing] >Hello worl...\nanswer')?.quoted, isNull);
    });
  });

  group('MC1 receive integration: former gaps', () {
    test('MC1 ten-character preview with two dots resolves', () {
      final reply = _resolve('@[Alice]\n>Hello worl..\nanswer');
      expect(reply, isNotNull);
      expect(reply!.fragment, 'Hello worl..');
      expect(reply.quoted?.id, 'older');
    });

    test('Crockford alternate spellings are normalized', () {
      final reaction = ReactionHelper.parseReaction('@[Alice]👍\nOIL01234');
      expect(reaction?.targetHash, '01101234:Alice');
    });

    test('ambiguous excerpts currently select newest matching message', () {
      const posts = <_Post>[
        (id: 'first', author: 'Alice', text: 'Hello world! One', timestamp: 1),
        (id: 'second', author: 'Alice', text: 'Hello world! Two', timestamp: 2),
      ];
      final reply = _resolve('@[Alice]\n>Hello worl...\nanswer', posts: posts);
      expect(reply?.quoted?.id, 'second');
      expect(_resolve('@[Alice]\n>Hello worl..\nanswer', posts: posts)?.quoted?.id, 'second');
    });

    test('MC1 preview counts graphemes and leaves short literal dots alone', () {
      const posts = <_Post>[
        (id: 'unicode', author: 'Alice', text: '👨‍👩‍👧‍👦123456789 more', timestamp: 1),
        (id: 'plain', author: 'Alice', text: 'Short sentence', timestamp: 2),
      ];
      expect(_resolve('@[Alice]\n>👨‍👩‍👧‍👦123456789..\nanswer', posts: posts)?.quoted?.id, 'unicode');
      expect(_resolve('@[Alice]\n>Short..\nanswer', posts: posts)?.quoted, isNull);
    });

    test('single non-emoji graphemes are ordinary text even with a hash', () {
      expect(ReactionHelper.parseReaction('中\ntyvbkb33'), isNull);
      expect(ReactionHelper.parseReaction('@[Alice]中\ntyvbkb33'), isNull);
    });
  });
}
