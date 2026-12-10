import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mc1_reception.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';
import 'package:meshcore_open/models/channel_message.dart';

import '../support/mc1_lookup_corpus.dart';
import '../support/mc1_matching_reference.dart';

// Owner runs explicitly; no radio, SQL, widgets, timers or energy claims.
const _enabled = bool.fromEnvironment('MC1_RUN_BENCHMARK');

void main() {
  test('empty-chat queue check before/after on the same corpus', () {
    final now = DateTime(2026);
    final queue = Mc1PendingReactions(now: () => now);
    final oldEntries = <(String, String), (DateTime, ReactionInfo, bool Function()?)>{};
    for (var i = 0; i < 512; i++) {
      final reaction = ReactionInfo(targetHash: '$i:Alice', emoji: '👍', hashType: HashType.mc1);
      queue.remember('busy', reaction);
      oldEntries[('busy', reaction.identifier())] = (now, reaction, null);
    }
    // Frozen old presence check: expire globally, allocate the scoped list.
    bool before(String scope) {
      final cutoff = now.subtract(const Duration(hours: 24));
      oldEntries.removeWhere((_, value) => value.$1.isBefore(cutoff) || value.$3?.call() == false);
      return [for (final entry in oldEntries.entries)
        if (entry.key.$1 == scope) entry.value.$2].isNotEmpty;
    }
    final probes = [for (var i = 0; i < 1000; i++) 'empty-$i'];
    final implementations = <String, bool Function(String)>{'before': before, 'after': queue.hasScope};
    expect(before('busy'), queue.hasScope('busy'));
    for (final scope in probes) {
      expect(before(scope), queue.hasScope(scope));
    }
    for (var round = 1; round <= 3; round++) {
      for (final entry in implementations.entries) {
        var checksum = 0;
        final watch = Stopwatch()..start();
        for (final scope in probes) {
          if (entry.value(scope)) {
            checksum++;
          }
        }
        watch.stop();
        // ignore: avoid_print
        print('Queue ${entry.key}: round=$round elapsedUs=${watch.elapsedMicroseconds} '
            'pending=512 probes=1000 checksum=$checksum outputs=equal');
      }
    }
  }, skip: !_enabled);

  test('MC1 lookup before/after on the same corpus', () {
    final messages = mc1LookupMessages();
    final reactions = mc1LookupReactions();
    final implementations = <String, Mc1Lookup>{
      'before': (m, r, _) => Mc1MatchingReference.channel(m, r),
      'after': (m, r, cache) => Mc1ReactionMatching.channel(m, r, targets: cache),
    };
    final before = mc1LookupSnapshot(mc1LookupBatch(messages, reactions, implementations['before']!));
    final after = mc1LookupSnapshot(mc1LookupBatch(messages, reactions, implementations['after']!));
    expect(after, before);
    for (final implementation in implementations.values) {
      mc1LookupBatch(messages, reactions, implementation);
    }
    for (var round = 1; round <= 3; round++) {
      for (final entry in implementations.entries) {
        var checksum = 0;
        final watch = Stopwatch()..start();
        for (var i = 0; i < 10; i++) {
          final result = mc1LookupBatch(messages, reactions, entry.value);
          for (final message in result) {
            for (final senders in message.reactions.values) {
              checksum += senders.length;
            }
          }
        }
        watch.stop();
        // ignore: avoid_print
        print('MC1 ${entry.key}: round=$round elapsedUs=${watch.elapsedMicroseconds} '
            'messages=96 reactions=32 batches=10 checksum=$checksum outputs=equal');
      }
    }
  }, skip: !_enabled);

  test('reply detection before/after on the same corpus', () {
    final corpus = [
      for (var i = 0; i < 96; i++) 'Ordinary message $i',
      '@[Alice]\n>Hello worl..\nanswer', '@[Alice] >Hello...\nanswer',
      '@[Alice]\ttext\nnext line', '@[] hello', '@[Alice]',
    ];
    int before(String text) {
      final match = RegExp(r'^@\[([^\]]+)\]\s+(.+)$', dotAll: true).firstMatch(text);
      return match == null ? 0 : match.group(1)!.length + match.group(2)!.length;
    }
    int after(String text) {
      final result = ChannelMessage.parseReplyMention(text);
      return result == null ? 0 : result.mentionedNode.length + result.actualMessage.length;
    }
    for (final text in corpus) {
      expect(after(text), before(text));
    }
    final implementations = <String, int Function(String)>{'before': before, 'after': after};
    for (var round = 1; round <= 3; round++) {
      for (final entry in implementations.entries) {
        var checksum = 0;
        final watch = Stopwatch()..start();
        for (var i = 0; i < 1000; i++) {
          for (final text in corpus) {
            checksum += entry.value(text);
          }
        }
        watch.stop();
        // ignore: avoid_print
        print('Reply ${entry.key}: round=$round elapsedUs=${watch.elapsedMicroseconds} '
            'messages=${corpus.length} batches=1000 checksum=$checksum outputs=equal');
      }
    }
  }, skip: !_enabled);
}
