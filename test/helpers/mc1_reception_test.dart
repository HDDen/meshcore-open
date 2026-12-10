import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mc1_reception.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/message.dart';

final _time = DateTime.fromMillisecondsSinceEpoch(1234567890000);

ChannelMessage _channel({
  String text = 'Hello world!', String? raw, String sender = 'Alice',
  String id = 'target', DateTime? timestamp,
}) =>
    ChannelMessage(
      senderName: sender, text: text, rawText: raw,
      timestamp: timestamp ?? _time, isOutgoing: false,
      status: ChannelMessageStatus.sent, messageId: id,
    );

Message _direct({
  bool outgoing = true, String? raw, Uint8List? roomAuthor, DateTime? timestamp,
}) =>
    Message(
      senderKey: Uint8List(32), text: 'Hello world!', rawText: raw,
      timestamp: timestamp ?? _time, isOutgoing: outgoing, isCli: false,
      status: MessageStatus.delivered, messageId: 'target',
      pathBytes: Uint8List(0), fourByteRoomContactKey: roomAuthor,
    );

ReactionInfo _reaction(String wire, [String author = 'Carol']) =>
    ReactionHelper.parseReaction(wire)!..senderName = author;

// Independent reference framing/encoding for new (not baseline) vectors.
String _referenceHash(List<int> bytes) {
  const alphabet = '0123456789abcdefghjkmnpqrstvwxyz';
  final first = sha256.convert(bytes).bytes.take(5);
  var bits = BigInt.zero;
  for (final byte in first) {
    bits = (bits << 8) | BigInt.from(byte);
  }
  return [
    for (var shift = 35; shift >= 0; shift -= 5)
      alphabet[((bits >> shift) & BigInt.from(31)).toInt()],
  ].join();
}

void main() {
  test('channel matcher uses original body after quote presentation', () {
    const raw = '@[Bob]\n>Earlier te..\nHello world!';
    final stamp = ByteData(4)..setUint32(0, 1234567890, Endian.little);
    final hash = _referenceHash([...utf8.encode(raw), ...stamp.buffer.asUint8List()]);
    final original = _channel(raw: raw);
    final reaction = _reaction('@[Alice]👍\n$hash');
    final changed = Mc1ReactionMatching.channel([original], reaction);
    expect(changed?.reactions, {'👍': ['Carol']});
    expect(original.reactions, isEmpty, reason: 'publish only after persistence');
  });

  test('MC1 DM matcher finds either direction without contact display names', () {
    final reaction = _reaction('👍\ntyvbkb33');
    Message? match(List<Message> messages) => Mc1ReactionMatching.contact(
      messages, reaction, isRoom: false, targetOutgoing: true,
      selfKey: null, nativeAuthor: (_) => 'Different name',
    );
    expect(match([_direct()])?.reactions, {'👍': ['Carol']});
    expect(match([_direct(outgoing: false)])?.reactions, {'👍': ['Carol']});
  });

  test('room reactions match author prefix without sender timestamp', () {
    final original = _direct(outgoing: false, roomAuthor: Uint8List.fromList([0x12, 0x34, 0x56, 0x78]));
    final hash = _referenceHash([1, ...utf8.encode('Hello world!')]);
    final reaction = _reaction('@[12345678]👍\n$hash', '87654321');
    Message? match(Message message) => Mc1ReactionMatching.contact(
      [message], reaction, isRoom: true, targetOutgoing: true,
      selfKey: '12345678${'00' * 28}', nativeAuthor: (_) => 'Unrelated contact name',
    );
    expect(match(original)?.reactions, {'👍': ['87654321']});
    expect(
      match(_direct(outgoing: false, roomAuthor: original.fourByteRoomContactKey,
          timestamp: _time.add(const Duration(days: 3))))?.reactions,
      {'👍': ['87654321']},
    );
    expect(match(_direct())?.reactions, {'👍': ['87654321']});
    expect(match(original.copyWith(fourByteRoomContactKey: Uint8List.fromList([8, 7, 6, 5]))), isNull);
  });

  test('persisted MC1 reactions do not double count after dedup cache reset', () {
    final reaction = _reaction('@[Alice]👍\ntyvbkb33');
    final first = Mc1ReactionMatching.channel([_channel()], reaction)!;
    final second = Mc1ReactionMatching.channel([first], reaction)!;
    expect(second.reactions, {'👍': ['Carol']});
  });

  group('MC1 binary datagrams', () {
    // Synthetic complete data fields: varuint name, UTF-8 name, app payload.
    final image = Uint8List.fromList([5, 65, 108, 105, 99, 101, 0x14, 0, 0x42, 0x10]);
    final sequence = Uint8List.fromList([
      5, 65, 108, 105, 99, 101, 0x44, 1, 2, 3, 4, 0x40, 0,
    ]);

    test('hash covers whole data field, excludes packet clock and routing', () {
      for (final payload in [image, sequence]) {
        final hash = _referenceHash([1, ...payload]);
        final original = _channel(text: 'rendered content').copyWith(
          wasBinaryTransport: true, rawPayload: payload,
        );
        for (final wire in ['@[Alice]👍\n$hash', '👍@[Alice]\n$hash']) {
          final reaction = _reaction(wire);
          final first = Mc1ReactionMatching.channel([original], reaction);
          expect(first?.reactions, {'👍': ['Carol']});
          final relayed = original.copyWith(
            timestamp: _time.add(const Duration(days: 3)),
            pathLength: 2, pathBytes: Uint8List.fromList([0x12, 0x34]),
          );
          expect(Mc1ReactionMatching.channel([relayed], reaction)?.reactions, first?.reactions);
        }
        final bodyOnlyHash = _referenceHash([1, ...payload.skip(6)]);
        expect(Mc1ReactionMatching.channel([original], _reaction('@[Alice]👍\n$bodyOnlyHash')), isNull);
        expect(Mc1ReactionMatching.channel([_channel(text: 'rendered content', sender: 'Bob').copyWith(
          wasBinaryTransport: true, rawPayload: payload,
        )], _reaction('@[Alice]👍\n$hash')), isNull);
      }
    });

    test('missing raw bytes never fall back to a timestamped text hash', () {
      final missing = _channel().copyWith(wasBinaryTransport: true);
      expect(Mc1ReactionMatching.channel([missing], _reaction('@[Alice]👍\ntyvbkb33')), isNull);
    });

    test('native reactions keep their existing hash even on binary cards', () {
      final original = _channel(text: 'hello', sender: 'Bob',
          timestamp: DateTime.fromMillisecondsSinceEpoch(1700000000000)).copyWith(
        wasBinaryTransport: true, rawPayload: image,
      );
      expect(Mc1ReactionMatching.channel([original], _reaction('r:e779:00'))?.reactions,
          {'👍': ['Carol']});
    });

    test('MeshSeq placeholder preserves author; malformed envelopes stay inert', () {
      final described = Mc1ReactionMatching.describeDatagram(0x0180, sequence);
      expect(described?.senderName, 'Alice');
      expect(described?.dataType, 0x0180);
      expect(described?.sentinelText, 'mcoapp-unknown:0x0180');
      expect(Mc1ReactionMatching.describeDatagram(0x9999, sequence), isNull);
      expect(Mc1ReactionMatching.describeDatagram(0x0180, Uint8List.fromList([5, 65])), isNull);
      final wrongRevision = Uint8List.fromList(sequence)..[6] = 0x43;
      expect(Mc1ReactionMatching.describeDatagram(0x0180, wrongRevision), isNull);
    });

    test('early binary reaction attaches to first arriving copy only', () async {
      final queue = Mc1PendingReactions();
      final hash = _referenceHash([1, ...image]);
      queue.remember('c:1', _reaction('@[Alice]👍\n$hash'));
      final first = _channel(text: 'picture').copyWith(wasBinaryTransport: true, rawPayload: image);
      var messages = <ChannelMessage>[first];
      var writes = 0;
      Future<void> replay() => queue.replay<ChannelMessage>(
        'c:1', canApply: () => true,
        match: (r) => Mc1ReactionMatching.channel(messages, r),
        persist: (_) async { writes++; },
        publish: (m, _) { messages[0] = m; },
      );
      await replay();
      messages.add(_channel(text: 'picture', id: 'later-copy').copyWith(
        wasBinaryTransport: true, rawPayload: image,
      ));
      await replay();
      expect(writes, 1);
      expect(messages.first.reactions, {'👍': ['Carol']});
      expect(messages.last.reactions, isEmpty);
    });
  });

  test('all MC1 wire forms are parsed in their proper conversation', () {
    for (final emoji in ['👍🏽', '🇫🇷', '👨‍👩‍👧‍👦', '1️⃣', '❤️', '🏽', '©️']) {
      for (final wire in ['@[Alice]$emoji\nTYVBKB33', '$emoji@[Alice]\ntyvbkb33']) {
        expect(Mc1ReactionMatching.channelReaction(wire, 'Carol')?.emoji, emoji);
      }
      expect(Mc1ReactionMatching.contactReaction('$emoji\ntyvbkb33', isRoom: false)?.emoji, emoji);
      expect(Mc1ReactionMatching.contactReaction('@[a1b2c3d4]$emoji\ntyvbkb33', isRoom: true)?.targetHash, 'tyvbkb33:A1B2C3D4');
    }
    expect(Mc1ReactionMatching.channelReaction('👍\ntyvbkb33', 'Carol'), isNull);
    expect(Mc1ReactionMatching.contactReaction('@[Alice]👍\ntyvbkb33', isRoom: false), isNull);
    expect(Mc1ReactionMatching.contactReaction('@[Alice]👍\ntyvbkb33', isRoom: true), isNull);
    expect(Mc1ReactionMatching.contactReaction('👍@[A1B2C3D4]\ntyvbkb33', isRoom: true), isNull);
    expect(Mc1ReactionMatching.channelReaction('@[Alice]👍 prose\ntyvbkb33', 'Carol'), isNull);
    expect(Mc1ReactionMatching.channelReaction('@[]👍\ntyvbkb33', 'Carol'), isNull);
    expect(Mc1ReactionMatching.channelReaction('@[Alice]1\ntyvbkb33', 'Carol'), isNull);
    expect(Mc1ReactionMatching.contactReaction('r:e779:00', isRoom: true)?.hashType, HashType.ours);
  });

  test('lowercase room target prefix reaches the same author key', () {
    final hash = _referenceHash([1, ...utf8.encode('Hello world!')]);
    final reaction = Mc1ReactionMatching.contactReaction(
      '@[a1b2c3d4]👍\n$hash', isRoom: true,
    )!..senderName = '12345678';
    final original = _direct(outgoing: false,
        roomAuthor: Uint8List.fromList([0xA1, 0xB2, 0xC3, 0xD4]));
    expect(Mc1ReactionMatching.contact(
      [original], reaction, isRoom: true, targetOutgoing: true,
      selfKey: null, nativeAuthor: (_) => null,
    )?.reactions, {'👍': ['12345678']});
  });

  test('native direct reactions retain their outgoing-target restriction', () {
    final hash = ReactionHelper.computeReactionHash(1234567890, null, 'Hello world!');
    final reaction = _reaction('r:$hash:00');
    Message? match(Message message) => Mc1ReactionMatching.contact(
      [message], reaction, isRoom: false, targetOutgoing: true,
      selfKey: null, nativeAuthor: (_) => null,
    );
    expect(match(_direct())?.reactions, {'👍': ['Carol']});
    expect(match(_direct(outgoing: false)), isNull);
  });

  test('newest matching copy wins, blocked targets remain inert', () {
    final first = _channel(id: 'first');
    final second = _channel(id: 'second');
    final reaction = _reaction('@[Alice]👍\ntyvbkb33');
    expect(Mc1ReactionMatching.channel([first, second], reaction)?.messageId, 'second');
    expect(Mc1ReactionMatching.channel([second.copyWith(wasBlocked: true)], reaction), isNull);
  });

  test('early reactions stay scoped, wait for durable write and are consumed once', () async {
    final queue = Mc1PendingReactions();
    final reaction = _reaction('@[Alice]👍\ntyvbkb33');
    queue.remember('channel-a', reaction);
    queue.remember('channel-a', reaction);
    expect(queue.forScope('channel-a'), hasLength(1));
    expect(queue.forScope('channel-b'), isEmpty);
    var messages = <ChannelMessage>[];
    final durable = Completer<void>();
    var writes = 0;
    Future<void> replay() => queue.replay<ChannelMessage>(
      'channel-a', canApply: () => true,
      match: (r) => Mc1ReactionMatching.channel(messages, r),
      persist: (_) async { writes++; await durable.future; },
      publish: (m, _) { messages = [m]; },
    );
    await replay();
    expect(writes, 0);
    messages = [_channel()];
    final applying = replay();
    await Future<void>.delayed(Duration.zero);
    expect(writes, 1);
    expect(messages.single.reactions, isEmpty);
    expect(queue.forScope('channel-a'), hasLength(1));
    durable.complete();
    await applying;
    expect(messages.single.reactions, {'👍': ['Carol']});
    expect(queue.forScope('channel-a'), isEmpty);
    await replay();
    expect(writes, 1);
  });

  test('failed persistence retains pending reaction for retry', () async {
    final queue = Mc1PendingReactions();
    queue.remember('a', _reaction('@[Alice]👍\ntyvbkb33'));
    var published = false;
    await expectLater(queue.replay<ChannelMessage>(
      'a', canApply: () => true,
      match: (r) => Mc1ReactionMatching.channel([_channel()], r),
      persist: (_) async => throw StateError('synthetic write failure'),
      publish: (_, _) { published = true; },
    ), throwsStateError);
    expect(published, isFalse);
    expect(queue.forScope('a'), hasLength(1));
  });

  test('session change during write prevents publication into another node', () async {
    final queue = Mc1PendingReactions();
    queue.remember('a', _reaction('@[Alice]👍\ntyvbkb33'));
    var published = false;
    await queue.replay<ChannelMessage>(
      'a', canApply: () => true,
      match: (r) => Mc1ReactionMatching.channel([_channel()], r),
      persist: (_) async { queue.clear(); },
      publish: (_, _) { published = true; },
    );
    expect(published, isFalse);
    expect(queue.forScope('a'), isEmpty);
  });

  test('waiting room is bounded, expires, and clears one chat independently', () {
    var now = DateTime(2026);
    final queue = Mc1PendingReactions(capacity: 2, maxAge: const Duration(minutes: 5), now: () => now);
    queue.remember('a', _reaction('👍\n00000001'));
    queue.remember('b', _reaction('👍\n00000002'));
    queue.remember('b', _reaction('👍\n00000003'));
    expect(queue.forScope('a'), isEmpty);
    expect(queue.forScope('b'), hasLength(2));
    queue.clearScope('a');
    expect(queue.forScope('b'), hasLength(2));
    now = now.add(const Duration(minutes: 6));
    expect(queue.forScope('b'), isEmpty);
  });

  test('queued reaction from a newly blocked sender is discarded', () {
    var allowed = true;
    final queue = Mc1PendingReactions();
    queue.remember('a', _reaction('👍\ntyvbkb33'), allowed: () => allowed);
    allowed = false;
    expect(queue.forScope('a'), isEmpty);
    allowed = true;
    expect(queue.forScope('a'), isEmpty);
  });

  test('concurrent replay serializes target writes and combines reactions', () async {
    final queue = Mc1PendingReactions();
    queue.remember('a', _reaction('@[Alice]👍\ntyvbkb33'));
    queue.remember('a', _reaction('@[Alice]❤️\ntyvbkb33', 'Dave'));
    var target = _channel();
    var activeWrites = 0;
    var writes = 0;
    Future<void> replay() => queue.replay<ChannelMessage>(
      'a', canApply: () => true,
      match: (r) => Mc1ReactionMatching.channel([target], r),
      persist: (_) async {
        activeWrites++;
        expect(activeWrites, 1);
        writes++;
        await Future<void>.delayed(Duration.zero);
        activeWrites--;
      },
      publish: (m, _) { target = m; },
    );
    await Future.wait([replay(), replay()]);
    expect(writes, 2);
    expect(target.reactions, {'👍': ['Carol'], '❤️': ['Dave']});
    expect(queue.forScope('a'), isEmpty);
  });
}
