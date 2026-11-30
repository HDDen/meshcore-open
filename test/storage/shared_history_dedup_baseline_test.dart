import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/storage/channel_message_store.dart';
import 'package:meshcore_open/storage/channel_store.dart';
import 'package:meshcore_open/storage/contact_identity_store.dart';
import 'package:meshcore_open/storage/message_history_storage.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/shared_message_history_helper.dart';

import '../support/history_test_environment.dart';

// Original owner-validated OFF-mode snapshot, before cross-node deduplication.
// Keep it intact as the baseline. The expectation below explicitly allows the
// requested correction of its hour-wide display collision; other fields stay
// byte-for-byte unchanged.
const _expected = '{"channelScopes":[["a1","a2"],["b1","b2"]],'
    '"sharedChannelView":[["b1",1,3],["b2",2,4]],'
    '"sameHourView":["original"],'
    '"exactDuplicateMetadata":[["original",[1],-90]],'
    '"roomUnion":[["ra1",1,1],["ra2",2,2],["rb1",1,3],["rb2",2,4]],'
    '"directScopes":[["da1"],["db1"]]}';

ChannelMessage _post(String id, int day, int receivedDay, {int path = 1, int rssi = -90}) =>
    ChannelMessage(
      messageId: id,
      senderName: 'Synthetic author',
      text: 'Post $day',
      timestamp: DateTime.utc(2026, 1, day, 12),
      receivedAt: DateTime.utc(2026, 1, receivedDay, 12),
      isOutgoing: false,
      status: ChannelMessageStatus.sent,
      pathBytes: Uint8List.fromList([path]),
      pathLength: 1,
      pathHashWidth: 1,
      rssi: rssi,
    );

Message _roomPost(String id, int day, int receivedDay, {bool room = true}) => Message(
  messageId: id,
  senderKey: Uint8List.fromList(List.filled(32, 0x30)),
  text: 'Synthetic author: Post $day',
  timestamp: DateTime.utc(2026, 1, day, 12),
  receivedAt: DateTime.utc(2026, 1, receivedDay, 12),
  isOutgoing: false,
  status: MessageStatus.delivered,
  fourByteRoomContactKey: room ? Uint8List.fromList([0x41, 0x42, 0x43, 0x44]) : Uint8List(0),
);

Future<ChannelMessageStore> _channelStore(String node, int slot) async {
  final channel = Channel(index: slot, name: 'Baseline channel',
      psk: Uint8List.fromList(List.filled(16, 7)));
  await (ChannelStore()..setPublicKeyHex = node).saveChannels([channel]);
  final store = ChannelMessageStore()..setPublicKeyHex = node;
  store.registerChannel(channel);
  return store;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final environment = HistoryTestEnvironment();
  setUp(() async {
    await environment.setUp();
    ContactIdentities.instance.resetForTesting();
    await ContactIdentities.instance.load();
  });
  tearDown(() async {
    ContactIdentities.instance.resetForTesting();
    await environment.tearDown();
  });

  test('cross-node history OFF-mode baseline golden', () async {
    final nodeA = List.filled(32, '10').join();
    final nodeB = List.filled(32, '20').join();
    final roomKey = List.filled(32, '30').join();
    final directKey = List.filled(32, '40').join();
    final a = await _channelStore(nodeA, 2);
    final b = await _channelStore(nodeB, 7);
    await a.saveChannelMessages(2, [_post('a1', 1, 1), _post('a2', 2, 2)]);
    await b.saveChannelMessages(7, [_post('b1', 1, 3, path: 2), _post('b2', 2, 4, path: 2)]);
    final primary = await b.loadChannelMessages(7);
    final secondary = await SharedMessageHistoryHelper().loadSecondaryChannelMessages(
      currentPublicKeyHex: nodeB,
      channel: Channel(index: 7, name: 'Baseline channel',
          psk: Uint8List.fromList(List.filled(16, 7))),
    );
    final shared = MeshCoreConnector.mergeChannelMessagesPreservingPrimaryOrder(primary, secondary);
    final original = _post('original', 1, 1);
    final repeatedWithinHour = _post('within-hour', 1, 3, path: 2).copyWith(
      timestamp: DateTime.utc(2026, 1, 1, 12, 1),
    );
    final sameHour = MeshCoreConnector.mergeChannelMessagesPreservingPrimaryOrder(
        [original], [repeatedWithinHour]);
    final exactDuplicate = MeshCoreConnector.mergeChannelMessagesPreservingPrimaryOrder(
        [original], [_post('duplicate', 1, 3, path: 2, rssi: -70)]);
    final dmA = MessageStore()..setPublicKeyHex = nodeA;
    final dmB = MessageStore()..setPublicKeyHex = nodeB;
    await dmA.saveMessages(roomKey, [_roomPost('ra1', 1, 1), _roomPost('ra2', 2, 2)]);
    await dmB.saveMessages(roomKey, [_roomPost('rb1', 1, 3), _roomPost('rb2', 2, 4)]);
    final unionJson = await MessageHistoryStorage.instance.getStringForKeys(
      MessageHistoryKind.direct, ['${dmA.keyFor}$roomKey', '${dmB.keyFor}$roomKey'],
    );
    final union = jsonDecode(unionJson!) as List<dynamic>;
    await dmA.saveMessages(directKey, [_roomPost('da1', 1, 1, room: false)]);
    await dmB.saveMessages(directKey, [_roomPost('db1', 1, 3, room: false)]);
    final snapshot = {
      'channelScopes': [
        [for (final message in await a.loadChannelMessages(2)) message.messageId],
        [for (final message in primary) message.messageId],
      ],
      'sharedChannelView': [for (final m in shared) [m.messageId, m.timestamp.day, m.receivedAt.day]],
      'sameHourView': [for (final m in sameHour) m.messageId],
      'exactDuplicateMetadata': [for (final m in exactDuplicate) [m.messageId, m.pathBytes.toList(), m.rssi]],
      'roomUnion': [for (final raw in union) [
        raw['messageId'],
        DateTime.fromMillisecondsSinceEpoch(raw['timestamp'] as int, isUtc: true).day,
        DateTime.fromMillisecondsSinceEpoch(raw['receivedAt'] as int, isUtc: true).day,
      ]],
      'directScopes': [
        [for (final m in await dmA.loadMessages(directKey)) m.messageId],
        [for (final m in await dmB.loadMessages(directKey)) m.messageId],
      ],
    };
    final encoded = jsonEncode(snapshot);
    if (const bool.fromEnvironment('MCO_SHARED_HISTORY_BASELINE_DUMP')) {
      debugPrint('SHARED_HISTORY_BASELINE=$encoded', wrapWidth: 1000000);
    }
    // Intentional behavior change: publications with different exact times
    // remain visible even when the persistence deduplication option is OFF.
    final correctedExpected = _expected.replaceFirst(
      '"sameHourView":["original"]',
      '"sameHourView":["original","within-hour"]',
    );
    expect(utf8.encode(encoded), orderedEquals(utf8.encode(correctedExpected)));
  });
}
