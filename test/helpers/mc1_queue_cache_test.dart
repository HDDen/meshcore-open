import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mc1_reception.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/message.dart';

import '../support/mc1_lookup_corpus.dart';

class _Targets<T> extends MapBase<T, String?> {
  final _values = Map<T, String?>.identity();
  int calculations = 0;
  @override
  String? operator [](Object? key) => _values[key];
  @override
  void operator []=(T key, String? value) { _values[key] = value; }
  @override
  Iterable<T> get keys => _values.keys;
  @override
  void clear() => _values.clear();
  @override
  String? remove(Object? key) => _values.remove(key);
  @override
  String? putIfAbsent(T key, String? Function() ifAbsent) =>
      _values.putIfAbsent(key, () { calculations++; return ifAbsent(); });
}

ReactionInfo _reaction(String hash, {String emoji = '👍'}) => ReactionInfo(
  targetHash: hash, emoji: emoji, hashType: HashType.mc1, senderName: 'Reactor',
);

void main() {
  test('scope counts survive duplicates, removals, eviction and clearing', () {
    final queue = Mc1PendingReactions(capacity: 2);
    final first = _reaction('00000001:Alice');
    final second = _reaction('00000002:Alice');
    final third = _reaction('00000003:Alice');
    queue.remember('a', first);
    queue.remember('a', first);
    queue.remember('b', second);
    expect(queue.hasScope('a'), isTrue);
    expect(queue.hasScope('missing'), isFalse);
    queue.remember('b', third); // Evicts the one entry in a, despite its duplicate.
    expect(queue.hasScope('a'), isFalse);
    queue.remove('b', second);
    queue.remove('b', second); // Removing an absent entry cannot decrement twice.
    expect(queue.hasScope('b'), isTrue);
    queue.remove('b', third);
    expect(queue.hasScope('b'), isFalse);
    queue.remember('a', first);
    queue.remember('b', second);
    queue.clearScope('a');
    expect(queue.hasScope('a'), isFalse);
    expect(queue.hasScope('b'), isTrue);
    queue.clear();
    expect(queue.hasScope('b'), isFalse);
    queue.remember('a', first);
    expect(queue.hasScope('a'), isTrue);
  });

  test('empty-chat fast path does not walk unrelated pending entries', () {
    var checks = 0;
    var allowed = true;
    var now = DateTime(2026);
    final queue = Mc1PendingReactions(now: () => now, maxAge: const Duration(minutes: 5));
    queue.remember('a', _reaction('00000001:Alice'), allowed: () { checks++; return allowed; });
    for (var i = 0; i < 100; i++) {
      expect(queue.hasScope('empty-$i'), isFalse);
    }
    expect(checks, 0);
    allowed = false;
    expect(queue.hasScope('a'), isFalse);
    allowed = true;
    queue.remember('a', _reaction('00000002:Alice'));
    now = now.add(const Duration(minutes: 6));
    expect(queue.hasScope('a'), isFalse);
    expect(queue.forScope('a'), isEmpty);
  });

  for (final binary in [false, true]) {
    test('reaction-only channel updates reuse the hash (binary=$binary)', () {
      var message = ChannelMessage(
        senderName: 'Alice', text: 'Hello world!', isOutgoing: false,
        timestamp: DateTime.fromMillisecondsSinceEpoch(1234567890000),
        wasBinaryTransport: binary,
        rawPayload: binary ? Uint8List.fromList(mc1LookupData) : null,
      );
      final hash = binary ? mc1LookupUntimedHash(mc1LookupData) : 'tyvbkb33';
      final cache = _Targets<ChannelMessage>();
      for (final emoji in ['👍', '❤️', '🔥']) {
        message = Mc1ReactionMatching.channel(
          [message], _reaction('$hash:Alice', emoji: emoji), targets: cache,
        )!;
      }
      expect(message.reactions.keys, ['👍', '❤️', '🔥']);
      expect(cache.calculations, 1);
      if (!binary) {
        final edited = message.copyWith(timestamp: message.timestamp.add(const Duration(seconds: 1)));
        expect(Mc1ReactionMatching.channel([edited], _reaction('$hash:Alice'), targets: cache), isNull);
        expect(cache.calculations, 2);
      }
    });
  }

  test('reaction-only room updates reuse the hash and preserve all emoji', () {
    var message = Message(
      senderKey: Uint8List(32), text: 'Hello world!',
      timestamp: DateTime.fromMillisecondsSinceEpoch(1234567890000),
      isOutgoing: false, isCli: false, status: MessageStatus.delivered,
      pathBytes: Uint8List(0), fourByteRoomContactKey: Uint8List.fromList([1, 2, 3, 4]),
    );
    final hash = mc1LookupUntimedHash(utf8.encode(message.text));
    final cache = _Targets<Message>();
    for (final emoji in ['👍', '❤️']) {
      message = Mc1ReactionMatching.contact(
        [message], _reaction('$hash:01020304', emoji: emoji),
        isRoom: true, targetOutgoing: true, selfKey: null,
        nativeAuthor: (_) => null, targets: cache,
      )!;
    }
    expect(message.reactions.keys, ['👍', '❤️']);
    expect(cache.calculations, 1);
  });
}
