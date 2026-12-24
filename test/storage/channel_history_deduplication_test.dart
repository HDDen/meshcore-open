import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/channel_history_deduplication.dart';
import 'package:meshcore_open/helpers/channel_history_deduplication_store.dart';
import 'package:meshcore_open/helpers/channel_message_timeline_helper.dart';
import 'package:meshcore_open/helpers/portable_app_settings.dart';
import 'package:meshcore_open/helpers/smaz.dart';
import 'package:meshcore_open/storage/shared_message_history_helper.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/message_filter.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/channel_identity_store.dart';
import 'package:meshcore_open/storage/channel_message_store.dart';
import 'package:meshcore_open/storage/channel_store.dart';
import 'package:meshcore_open/storage/message_history_storage.dart';

import '../support/history_test_environment.dart';

final _nodeA = List.filled(32, '61').join();
final _nodeB = List.filled(32, '62').join();

Channel _channel(int slot, {String name = 'Synthetic channel', int key = 73}) =>
    Channel(index: slot, name: name, psk: Uint8List.fromList(List.filled(16, key)));

ChannelMessage _post(String id, {int minute = 5, int receivedDay = 1,
  String sender = 'Synthetic sender', String text = 'Test publication',
  String? rawText, int path = 1, int width = 1}) => ChannelMessage(
    messageId: id, senderName: sender, text: text, rawText: rawText,
    timestamp: DateTime.utc(2026, 1, 1, 12, minute),
    receivedAt: DateTime.utc(2026, 1, receivedDay), isOutgoing: false,
    pathBytes: Uint8List.fromList([path]), pathLength: 1,
    pathHashWidth: width, rssi: -90 + path,
  );

Future<ChannelMessageStore> _store(String node, Channel channel) async {
  await (ChannelStore()..setPublicKeyHex = node).saveChannels([channel]);
  return ChannelMessageStore()
    ..setPublicKeyHex = node
    ..registerChannel(channel);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final environment = HistoryTestEnvironment();
  setUp(environment.setUp);
  tearDown(environment.tearDown);

  test('default is OFF; channel sharing is required and disabling it resets the option', () async {
    expect(AppSettings().channelHistoryDeduplicationEnabled, isFalse);
    final settings = AppSettingsService();
    addTearDown(settings.dispose);
    await settings.updateSettings(AppSettings(
      sharedMessageHistoryMode: SharedMessageHistoryMode.channels,
      channelHistoryDeduplicationEnabled: true,
    ));
    final restored = AppSettingsService();
    addTearDown(restored.dispose);
    await restored.loadSettings();
    expect(restored.settings.channelHistoryDeduplicationEnabled, isTrue);
    final portable = PortableAppSettings.capture(
      PortableAppSettings.extension, settings.settings,
    );
    final imported = portable.mergeInto(AppSettings());
    expect(imported.channelHistoryDeduplicationEnabled, isTrue);
    expect(imported.sharedMessageHistoryMode.includesChannels, isTrue);
    final sharedOnly = PortableAppSettings.capture(
      PortableAppSettings.shared, settings.settings,
    ).mergeInto(AppSettings());
    expect(sharedOnly.channelHistoryDeduplicationEnabled, isFalse);
    expect(sharedOnly.sharedMessageHistoryMode, SharedMessageHistoryMode.disabled);
    for (final mode in [SharedMessageHistoryMode.contacts, SharedMessageHistoryMode.disabled]) {
      await settings.updateSettings(AppSettings(
        sharedMessageHistoryMode: mode, channelHistoryDeduplicationEnabled: true,
      ));
      expect(settings.settings.channelHistoryDeduplicationEnabled, isFalse);
    }
    final enabled = AppSettings(sharedMessageHistoryMode: SharedMessageHistoryMode.all,
      channelHistoryDeduplicationEnabled: true);
    expect(enabled.copyWith(sharedMessageHistoryMode: SharedMessageHistoryMode.disabled)
      .channelHistoryDeduplicationEnabled, isFalse);
  });

  test('exact publication time and case matter; timeline orders by sender time', () {
    final original = _post('original');
    final later = _post('later', minute: 50, receivedDay: 2);
    final same = _post('copy', receivedDay: 3, path: 2);
    final differentCase = _post('case', sender: 'synthetic sender');
    final differentText = _post('text', text: 'Different text');
    final merged = mergeDeduplicatedChannelHistory(
      [same, later, differentCase, differentText], [original]);
    expect(merged.map((m) => m.messageId).toSet(),
      {'original', 'later', 'case', 'text'});
    expect(merged.last.messageId, 'later');
    final canonical = merged.singleWhere((m) => m.messageId == 'original');
    expect(canonical.receivedAt, original.receivedAt);
    expect(canonical.pathVariants.map((p) => p.single).toSet(), {1, 2});
    expect(canonical.repeatCount, original.repeatCount);
    expect(canonical.pathObservations, hasLength(2));
  });

  test('plain and compressed copies compare by their decoded text', () async {
    const text = 'This is the same synthetic publication. This is the same synthetic publication.';
    final compressed = Smaz.encodeIfSmaller(text);
    expect(compressed, isNot(text));
    final a = await _store(_nodeA, _channel(2));
    await a.saveChannelMessage(2, _post('canonical', text: text, rawText: compressed));
    expect(await mergeOtherNodeChannelHistory(currentNode: _nodeB,
      channel: _channel(7), incoming: _post('copy', text: text)), isTrue);
  });

  test('metadata does not change canonical filter, transmission or route-width state', () {
    final original = _post('canonical').copyWith(
      filterVerdict: const FilterVerdict(reason: FilterReason.textRule),
      repeatCount: 4, resendCount: 2, sentWithTxPowerBoost: true,
    );
    final merged = mergeChannelHistoryMetadata(original, _post('copy', path: 2));
    expect(merged.messageId, 'canonical');
    expect(merged.filterVerdict, original.filterVerdict);
    expect(merged.repeatCount, 4);
    expect(merged.resendCount, 2);
    expect(merged.sentWithTxPowerBoost, isTrue);
    expect(merged.pathBytes, original.pathBytes);
    expect(merged.rssi, original.rssi);
    expect(identical(mergeChannelHistoryMetadata(original,
      _post('another width', path: 2, width: 2)), original), isTrue);
  });

  test('the first resolved history region survives unknown and conflicting copies', () {
    final unknown = _post('canonical').copyWith(
      packetRegionInfoAvailable: true, packetRegionNotMatched: true,
    );
    final stillUnknown = mergeChannelHistoryMetadata(unknown, _post('unknown copy'));
    expect(stillUnknown.packetRegion, isNull);
    expect(stillUnknown.packetRegionNotMatched, isTrue);
    final known = mergeChannelHistoryMetadata(stillUnknown,
      _post('resolved copy').copyWith(packetRegion: 'synthetic-region-a',
        packetRegionInfoAvailable: true));
    expect(known.packetRegion, 'synthetic-region-a');
    expect(known.packetRegionInfoAvailable, isTrue);
    expect(known.packetRegionNotMatched, isFalse);
    final conflict = mergeChannelHistoryMetadata(known,
      _post('conflicting copy').copyWith(packetRegion: 'synthetic-region-b',
        packetRegionInfoAvailable: true));
    expect(conflict.packetRegion, 'synthetic-region-a');
    expect(conflict.messageId, 'canonical');
    expect(conflict.receivedAt, unknown.receivedAt);
    expect(mergeChannelHistoryMetadata(conflict, unknown).packetRegion,
      'synthetic-region-a');
  });

  test('unresolved regions are skipped; a stored recognized name remains authoritative', () {
    final original = _post('canonical');
    final unresolved = _post('unresolved').copyWith(
      packetRegion: 'unresolved-region', packetRegionInfoAvailable: true,
      packetRegionNotMatched: true,
    );
    expect(mergeChannelHistoryMetadata(original, unresolved).packetRegion, isNull);
    // Older stored rows can have a recognized name without the availability flag.
    final legacyKnown = original.copyWith(packetRegion: 'synthetic-region-a');
    expect(mergeChannelHistoryMetadata(legacyKnown,
      _post('copy').copyWith(packetRegion: 'synthetic-region-b',
        packetRegionInfoAvailable: true)).packetRegion, 'synthetic-region-a');
  });

  test('explicitly unscoped is resolved and cannot be overwritten by a named region', () {
    final unscoped = mergeChannelHistoryMetadata(_post('canonical'),
      _post('unscoped').copyWith(packetRegionInfoAvailable: true));
    expect(unscoped.packetRegion, isNull);
    expect(unscoped.packetRegionInfoAvailable, isTrue);
    expect(unscoped.packetRegionNotMatched, isFalse);
    final merged = mergeChannelHistoryMetadata(unscoped,
      _post('named').copyWith(packetRegion: 'synthetic-region-a',
        packetRegionInfoAvailable: true));
    expect(merged.packetRegion, isNull);
    expect(merged.packetRegionInfoAvailable, isTrue);
  });

  test('region metadata merges across different route hash widths', () {
    final original = _post('canonical');
    final merged = mergeChannelHistoryMetadata(original,
      _post('copy', path: 2, width: 2).copyWith(
        packetRegion: 'synthetic-region-a', packetRegionInfoAvailable: true));
    expect(merged.packetRegion, 'synthetic-region-a');
    expect(merged.packetRegionInfoAvailable, isTrue);
    expect(merged.pathHashWidth, original.pathHashWidth);
    expect(merged.pathBytes, original.pathBytes);
    expect(merged.pathVariants.map((path) => path.toList()), [[1]]);
    expect(merged.pathObservations, hasLength(original.pathObservations.length));
    expect(merged.pathObservations.single.pathBytes, orderedEquals(original.pathBytes));
    expect(merged.pathObservations.single.snr, original.snr);
    expect(merged.pathObservations.single.rssi, original.rssi);
  });

  test('display merge keeps the first known region after selecting an earlier unknown row', () {
    final original = _post('canonical', receivedDay: 1);
    final firstKnown = _post('first known', receivedDay: 2).copyWith(
      packetRegion: 'synthetic-region-a', packetRegionInfoAvailable: true);
    final laterKnown = _post('later known', receivedDay: 3).copyWith(
      packetRegion: 'synthetic-region-b', packetRegionInfoAvailable: true);
    final merged = mergeDeduplicatedChannelHistory([original], [laterKnown, firstKnown]);
    expect(merged.single.messageId, 'canonical');
    expect(merged.single.packetRegion, 'synthetic-region-a');
  });

  test('dedup persists the first resolved region without storing copies in the receiving node', () async {
    final a = await _store(_nodeA, _channel(2));
    final b = await _store(_nodeB, _channel(7));
    final original = _post('canonical');
    await a.saveChannelMessage(2, original);
    final copies = [
      _post('unresolved').copyWith(packetRegionInfoAvailable: true,
        packetRegionNotMatched: true),
      _post('first known', width: 2).copyWith(packetRegion: 'synthetic-region-a',
        packetRegionInfoAvailable: true),
      _post('conflict').copyWith(packetRegion: 'synthetic-region-b',
        packetRegionInfoAvailable: true),
    ];
    for (final copy in copies) {
      expect(await mergeOtherNodeChannelHistory(currentNode: _nodeB,
        channel: _channel(7), incoming: copy), isTrue);
    }
    final stored = (await a.loadChannelMessages(2)).single;
    expect(stored.messageId, 'canonical');
    expect(stored.packetRegion, 'synthetic-region-a');
    expect(stored.packetRegionInfoAvailable, isTrue);
    expect(stored.packetRegionNotMatched, isFalse);
    expect(stored.receivedAt.millisecondsSinceEpoch,
      original.receivedAt.millisecondsSinceEpoch);
    expect(await b.loadChannelMessages(7), isEmpty);
  });

  test('other node row is patched without creating a row in the receiving scope', () async {
    final a = await _store(_nodeA, _channel(2));
    final b = await _store(_nodeB, _channel(7));
    final original = _post('canonical');
    await a.saveChannelMessage(2, original);
    expect(await mergeOtherNodeChannelHistory(currentNode: _nodeB,
      channel: _channel(7), incoming: _post('copy', path: 2)), isTrue);
    expect(await b.loadChannelMessages(7), isEmpty);
    final stored = (await a.loadChannelMessages(2)).single;
    expect(stored.messageId, original.messageId);
    expect(stored.receivedAt.millisecondsSinceEpoch,
      original.receivedAt.millisecondsSinceEpoch);
    expect(stored.timestamp.millisecondsSinceEpoch,
      original.timestamp.millisecondsSinceEpoch);
    expect(stored.pathVariants.map((p) => p.single).toSet(), {1, 2});
    expect(stored.pathObservations, hasLength(2));
    expect(await mergeOtherNodeChannelHistory(currentNode: _nodeB,
      channel: _channel(7), incoming: _post('unique', minute: 6)), isFalse);
  });

  test('same-name channels with unrelated keys stay separate; explicitly linked aliases match', () async {
    final a = await _store(_nodeA, _channel(2));
    await a.saveChannelMessage(2, _post('canonical'));
    expect(await mergeOtherNodeChannelHistory(currentNode: _nodeB,
      channel: _channel(7, key: 74), incoming: _post('copy')), isFalse);
    expect(await SharedMessageHistoryHelper().loadSecondaryChannelMessages(
      currentPublicKeyHex: _nodeB, channel: _channel(7, key: 74),
      requireLinkedIdentity: true), isEmpty);
    final renamed = _channel(7, name: 'Renamed synthetic channel');
    await ChannelIdentities.instance.link(ChannelIdentity.of(_channel(2))!,
      ChannelIdentity.of(renamed)!);
    expect(await mergeOtherNodeChannelHistory(currentNode: _nodeB,
      channel: renamed, incoming: _post('copy')), isTrue);
  });

  test('the current node is excluded, preserving normal local repeat handling', () async {
    final a = await _store(_nodeA, _channel(2));
    await a.saveChannelMessage(2, _post('canonical'));
    expect(await mergeOtherNodeChannelHistory(currentNode: _nodeA,
      channel: _channel(2), incoming: _post('copy')), isFalse);
  });

  test('concurrent copies retain every route without inflating repeat counters', () async {
    final a = await _store(_nodeA, _channel(2));
    await a.saveChannelMessage(2, _post('canonical'));
    final results = await Future.wait([
      for (final path in [2, 3, 4]) mergeOtherNodeChannelHistory(
        currentNode: _nodeB, channel: _channel(7),
        incoming: _post('copy $path', path: path)),
    ]);
    expect(results, everyElement(isTrue));
    final stored = (await a.loadChannelMessages(2)).single;
    expect(stored.pathVariants.map((p) => p.single).toSet(), {1, 2, 3, 4});
    expect(stored.pathObservations, hasLength(4));
    expect(stored.repeatCount, 0);
  });

  test('context cancellation during the write rolls the metadata transaction back', () async {
    final a = await _store(_nodeA, _channel(2));
    await a.saveChannelMessage(2, _post('canonical'));
    var checks = 0;
    await expectLater(MessageHistoryStorage.instance.mergeChannelHistoryDuplicate(
      storageKeys: a.channelStorageKeys(a.keyFor, 2),
      timestampMs: _post('copy').timestamp.millisecondsSinceEpoch,
      senderName: 'Synthetic sender', matches: (_) => true,
      merge: (raw) => ChannelMessageStore.encodeStoredMessage(
        mergeChannelHistoryMetadata(ChannelMessageStore.decodeStoredMessage(raw),
          _post('copy', path: 2))),
      canApply: () => ++checks < 2), throwsStateError);
    final stored = (await a.loadChannelMessages(2)).single;
    expect(stored.pathObservations, hasLength(1));
    expect(stored.pathVariants.any((p) => p.contains(2)), isFalse);
  });

  test('reply display metadata does not hide different original reply texts', () async {
    final a = await _store(_nodeA, _channel(2));
    await a.saveChannelMessage(2, _post('canonical', text: 'Answer',
      rawText: '@[Synthetic sender] Answer'));
    expect(await mergeOtherNodeChannelHistory(currentNode: _nodeB,
      channel: _channel(7), incoming: _post('copy', text: '@[Synthetic sender] Answer')),
      isTrue);
    expect(await mergeOtherNodeChannelHistory(currentNode: _nodeB,
      channel: _channel(7), incoming: _post('different', text: '@[Other sender] Answer')),
      isFalse);
  });

  test('timeline cache respects option toggles with unchanged source lists', () {
    final cache = ChannelMessageTimelineCache();
    final primary = [_post('later', minute: 50), _post('earlier', receivedDay: 2)];
    List<ChannelMessage> resolve(bool enabled) => cache.resolve(
      channelIndex: 0, primary: primary, secondary: const [], pending: const [],
      filterRevision: 0, filterKey: '', orderBySenderTimestamp: enabled,
      merge: mergeDeduplicatedChannelHistory, include: (_) => true,
    );
    expect(resolve(false).map((m) => m.messageId), ['later', 'earlier']);
    expect(resolve(true).map((m) => m.messageId), ['earlier', 'later']);
    expect(resolve(false).map((m) => m.messageId), ['later', 'earlier']);
  });

  test('safety baseline: distinct publications survive storage, duplicate reception and paging', () async {
    final channelA = _channel(2);
    final channelB = _channel(7);
    final a = await _store(_nodeA, channelA);
    final b = await _store(_nodeB, channelB);
    final time = DateTime.utc(2026, 1, 1, 12);
    // Fixed corpus: sender time runs opposite to physical reception order.
    final corpus = [
      for (var index = 0; index < 64; index++)
        ChannelMessage(
          messageId: 'safety-$index', senderName: 'Sender ${index % 4}',
          text: 'Publication $index',
          timestamp: time.add(Duration(milliseconds: (64 - index) * 1000)),
          receivedAt: time.add(Duration(seconds: index)), isOutgoing: false,
          pathBytes: Uint8List.fromList([1]), pathLength: 1, pathHashWidth: 1,
        ),
    ];
    await a.saveChannelMessages(2, corpus.take(32).toList());
    for (final (index, message) in corpus.indexed) {
      final duplicate = await mergeOtherNodeChannelHistory(
        currentNode: _nodeB, channel: channelB, incoming: message,
      );
      expect(duplicate, index < 32, reason: message.messageId);
      if (!duplicate) await b.saveChannelMessage(7, message);
    }
    // New store instances read the database rather than a connector cache.
    final reloadedA = ChannelMessageStore()
      ..setPublicKeyHex = _nodeA
      ..registerChannel(channelA);
    final reloadedB = ChannelMessageStore()
      ..setPublicKeyHex = _nodeB
      ..registerChannel(channelB);
    expect(await reloadedA.loadChannelMessages(2), hasLength(32));
    final pageRows = (await reloadedB.loadLatestChannelMessages(7, limit: 7)).toList();
    for (var page = 0; page < 10; page++) {
      final older = await reloadedB.loadChannelMessagesBefore(
        7, before: pageRows.first, limit: 7,
      );
      if (older.isEmpty) break;
      pageRows.insertAll(0, older);
    }
    expect(pageRows, hasLength(32));
    expect(pageRows.map((m) => m.messageId).toSet(),
        {for (var index = 32; index < 64; index++) 'safety-$index'});
    final secondary = await SharedMessageHistoryHelper().loadSecondaryChannelMessages(
      currentPublicKeyHex: _nodeB, channel: channelB, requireLinkedIdentity: true,
    );
    final merged = mergeDeduplicatedChannelHistory(pageRows, secondary);
    expect(merged, hasLength(64));
    expect(merged.map((m) => m.messageId).toList(),
        [for (var index = 63; index >= 0; index--) 'safety-$index']);
    expect(merged.map((m) => m.text).toSet(),
        {for (var index = 0; index < 64; index++) 'Publication $index'});
    // Display merging itself must not rewrite or remove database rows.
    expect(await reloadedA.loadChannelMessages(2), hasLength(32));
    expect(await reloadedB.loadChannelMessages(7), hasLength(32));
  });

  test('safety baseline: exact text, sender and millisecond differences are not duplicates', () async {
    final a = await _store(_nodeA, _channel(2));
    final original = _post('canonical');
    await a.saveChannelMessage(2, original);
    final variants = [
      _post('different-case', text: 'test publication'),
      _post('trailing-space', text: 'Test publication '),
      _post('different-author', sender: 'synthetic sender'),
      ChannelMessage(
        messageId: 'one-millisecond', senderName: original.senderName,
        text: original.text,
        timestamp: original.timestamp.add(const Duration(milliseconds: 1)),
        receivedAt: original.receivedAt, isOutgoing: false,
      ),
    ];
    for (final variant in variants) {
      expect(await mergeOtherNodeChannelHistory(
        currentNode: _nodeB, channel: _channel(7), incoming: variant,
      ), isFalse, reason: variant.messageId);
    }
    expect(mergeDeduplicatedChannelHistory(variants, [original]), hasLength(5));
    expect((await a.loadChannelMessages(2)).single.messageId, 'canonical');
  });

  test('removing the source channel preserves access to its sole copy', () async {
    final a = await _store(_nodeA, _channel(2));
    final b = await _store(_nodeB, _channel(7));
    await a.saveChannelMessage(2, _post('sole-copy'));
    expect(await mergeOtherNodeChannelHistory(
      currentNode: _nodeB, channel: _channel(7), incoming: _post('received-copy'),
    ), isTrue);
    expect(await b.loadChannelMessages(7), isEmpty);
    Future<List<ChannelMessage>> shared() =>
        SharedMessageHistoryHelper().loadSecondaryChannelMessages(
          currentPublicKeyHex: _nodeB, channel: _channel(7),
          requireLinkedIdentity: true,
        );
    expect((await shared()).single.messageId, 'sole-copy');
    final sourceChannels = ChannelStore()..setPublicKeyHex = _nodeA;
    await sourceChannels.loadChannels();
    await sourceChannels.saveChannels([]);
    expect((await shared()).single.messageId, 'sole-copy');
    expect((await SharedMessageHistoryHelper().loadSecondaryChannelMessages(
      currentPublicKeyHex: _nodeB, channel: _channel(7),
    )).single.messageId, 'sole-copy');
    expect((await a.loadChannelMessages(2)).single.messageId, 'sole-copy');
    // Future receptions still find the archived original and retain binding
    // metadata through their route update.
    expect(await mergeOtherNodeChannelHistory(
      currentNode: _nodeB, channel: _channel(7),
      incoming: _post('another-reception', path: 3),
    ), isTrue);
    expect((await shared()).single.messageId, 'sole-copy');
    // Restoring the binding makes the existing row reachable again.
    await sourceChannels.saveChannels([_channel(2)]);
    expect((await shared()).single.messageId, 'sole-copy');
  });

  test('reusing a source slot and name with an unrelated key keeps histories separate', () async {
    final oldChannel = _channel(2);
    final a = await _store(_nodeA, oldChannel);
    await a.saveChannelMessage(2, _post('old-channel'));
    final channelStore = ChannelStore()..setPublicKeyHex = _nodeA;
    await channelStore.loadChannels();
    final replacement = _channel(2, key: 74);
    await channelStore.saveChannels([replacement]);
    final replacementHistory = ChannelMessageStore()
      ..setPublicKeyHex = _nodeA
      ..registerChannel(replacement);
    await replacementHistory.saveChannelMessage(2,
      _post('new-channel', text: 'Replacement publication'));
    Future<List<ChannelMessage>> shared(Channel channel) =>
        SharedMessageHistoryHelper().loadSecondaryChannelMessages(
          currentPublicKeyHex: _nodeB, channel: channel,
          requireLinkedIdentity: true,
        );
    expect((await shared(_channel(7))).single.messageId, 'old-channel');
    expect((await shared(_channel(7, key: 74))).single.messageId, 'new-channel');
    expect(await mergeOtherNodeChannelHistory(
      currentNode: _nodeB, channel: _channel(7, key: 74),
      incoming: _post('wrong-channel-copy'),
    ), isFalse);
    expect(await mergeOtherNodeChannelHistory(
      currentNode: _nodeB, channel: _channel(7), incoming: _post('right-copy'),
    ), isTrue);
    // Deleting an archived publication must not delete its unrelated neighbour
    // or let the archived row reappear after loading shared history again.
    expect(await SharedMessageHistoryHelper().deleteSecondaryChannelMessage(
      currentPublicKeyHex: _nodeB, channel: _channel(7), messageId: 'old-channel',
    ), isTrue);
    expect(await shared(_channel(7)), isEmpty);
    expect((await shared(_channel(7, key: 74))).single.messageId, 'new-channel');
  });

  test('legacy rows are bound before the source channel is removed', () async {
    final a = await _store(_nodeA, _channel(2));
    final key = a.channelStorageKey(a.keyFor, 2)!;
    // Historical encoder deliberately has no new per-row identity metadata.
    await MessageHistoryStorage.instance.setString(
      MessageHistoryKind.channel, key,
      jsonEncode([ChannelMessageStore.encodeStoredMessage(_post('legacy-row'))]),
    );
    final channels = ChannelStore()..setPublicKeyHex = _nodeA;
    await channels.loadChannels();
    await channels.saveChannels([]);
    final shared = await SharedMessageHistoryHelper().loadSecondaryChannelMessages(
      currentPublicKeyHex: _nodeB, channel: _channel(7), requireLinkedIdentity: true,
    );
    expect(shared.single.messageId, 'legacy-row');
    expect(await mergeOtherNodeChannelHistory(
      currentNode: _nodeB, channel: _channel(7), incoming: _post('legacy-copy'),
    ), isTrue);
  });

  test('unbound orphan rows are not guessed from a matching name', () async {
    final a = await _store(_nodeA, _channel(2));
    final channels = ChannelStore()..setPublicKeyHex = _nodeA;
    await channels.loadChannels();
    await channels.saveChannels([]);
    await MessageHistoryStorage.instance.setString(
      MessageHistoryKind.channel, a.channelStorageKey(a.keyFor, 2)!,
      jsonEncode([ChannelMessageStore.encodeStoredMessage(_post('unknown-key'))]),
    );
    expect(await SharedMessageHistoryHelper().loadSecondaryChannelMessages(
      currentPublicKeyHex: _nodeB, channel: _channel(7), requireLinkedIdentity: true,
    ), isEmpty);
    expect(await mergeOtherNodeChannelHistory(
      currentNode: _nodeB, channel: _channel(7), incoming: _post('not-a-proven-copy'),
    ), isFalse);
    expect((await a.loadChannelMessages(2)).single.messageId, 'unknown-key');
  });

  test('patching an archived row preserves a concurrent fresh arrival', () async {
    final a = await _store(_nodeA, _channel(2));
    await a.saveChannelMessage(2, _post('archived'));
    final channels = ChannelStore()..setPublicKeyHex = _nodeA;
    await channels.loadChannels();
    await channels.saveChannels([]);
    await Future.wait<void>([
      SharedMessageHistoryHelper().markSecondaryChannelMessageBlocked(
        currentPublicKeyHex: _nodeB, channel: _channel(7), messageId: 'archived',
      ).then<void>((_) {}),
      a.saveChannelMessage(2, _post('fresh', minute: 6)),
    ]);
    final saved = await a.loadChannelMessages(2);
    expect(saved.map((message) => message.messageId).toSet(), {'archived', 'fresh'});
    expect(saved.singleWhere((message) => message.messageId == 'archived').wasBlocked,
        isTrue);
    expect(saved.singleWhere((message) => message.messageId == 'fresh').wasBlocked,
        isFalse);
  });
}
