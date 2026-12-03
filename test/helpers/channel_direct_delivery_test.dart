import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/channel_direct_delivery.dart';
import 'package:meshcore_open/helpers/channel_packet_routing.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/channel_send_route.dart';
import 'package:meshcore_open/storage/channel_message_store.dart';

void main() {
  final channel = Channel(index: 3, name: 'Test',
      psk: Uint8List.fromList(List.generate(16, (i) => i + 1)));
  final route = ChannelSendRoute.direct(hashWidth: 2, bytes: [1, 2, 3, 4]);
  final message = ChannelMessage.outgoing('hello', 'Node', 3,
      timestamp: DateTime.fromMillisecondsSinceEpoch(42000), rawText: 'hello');
  PreparedChannelFrame prepared() => PreparedChannelFrame(
    ChannelPacketRouting.prepare(frame: buildSendChannelTextMsgFrame(
      3, 'hello', timestampSeconds: 42), channel: channel,
      route: route, senderName: 'Node', supportsRawPackets: true), () {},
      channel: channel, route: route);
  String dataHash(int channel, int type, Uint8List body) => '$channel:$type:$body';
  Uint8List echo(PreparedChannelFrame frame, List<int> remaining) =>
      Uint8List.fromList([pushCodeLogRxData, 0, 170, (payloadTypeGRPTXT << 2) | 2,
        0x40 | (remaining.length ~/ 2), ...remaining,
        ...frame.bytes.sublist(4 + route.bytes.length)]);

  test('send creates zero progress; only matching RX advances and persists', () {
    var current = message;
    final delivery = ChannelDirectDelivery(onUpdate: (_, id, total, completed, path, width) {
      expect(id, current.messageId);
      current = current.copyWith(directTotalHops: total,
          directCompletedHops: completed,
          directObservedPath: path, directPathHashWidth: width);
    });
    final frame = prepared();
    delivery.register(frame, messages: [current], dataHash: dataHash);
    expect(current.directTotalHops, 2);
    expect(current.directCompletedHops, 0);
    delivery.observe(echo(frame, [3, 4]));
    expect(current.directCompletedHops, 1);
    expect(current.directObservedPath, [1, 2]);
    delivery.register(frame, messages: [current], dataHash: dataHash);
    expect(current.directCompletedHops, 1); // Same-packet retry keeps evidence.
    delivery.observe(echo(frame, []));
    expect(current.directCompletedHops, 2);
    final restored = ChannelMessageStore.decodeStoredMessage(
        ChannelMessageStore.encodeStoredMessage(current));
    expect(restored.directTotalHops, 2);
    expect(restored.directCompletedHops, 2);
    expect(restored.directObservedPath, [1, 2, 3, 4]);
    expect(restored.directPathHashWidth, 2);
    expect(restored.pathBytes, isEmpty);
    final legacy = ChannelMessageStore.encodeStoredMessage(message);
    expect(legacy.containsKey('directTotalHops'), isFalse);
    expect(legacy.containsKey('directObservedPath'), isFalse);
    expect(ChannelMessageStore.decodeStoredMessage(legacy).directTotalHops, 0);
  });

  test('terminal echo infers skipped prefix without creating a flood path', () {
    var current = message;
    final delivery = ChannelDirectDelivery(
      onUpdate: (_, id, total, completed, path, width) {
        current = current.copyWith(directTotalHops: total,
          directCompletedHops: completed, directObservedPath: path,
          directPathHashWidth: width);
      });
    final frame = prepared();
    delivery.register(frame, messages: [current], dataHash: dataHash);
    expect(current.directObservedPath, isEmpty);
    delivery.observe(echo(frame, []));
    expect(current.directObservedPath, [1, 2, 3, 4]);
    delivery.observe(echo(frame, [3, 4]));
    expect(current.directObservedPath, [1, 2, 3, 4]);
    expect(current.pathBytes, isEmpty);
    expect(current.pathVariants, isEmpty);
    delivery.register(frame, messages: [current], dataHash: dataHash);
    expect(current.directObservedPath, [1, 2, 3, 4]);
  });

  test('unknown, incoming and expired attempts cannot acquire confirmation', () {
    var updates = 0;
    final delivery = ChannelDirectDelivery(ttl: const Duration(seconds: 1),
        onUpdate: (_, id, total, completed, path, width) { updates++; });
    final frame = prepared();
    final at = DateTime.utc(2026);
    delivery.register(frame, messages: [message.copyWith(isOutgoing: false)],
        dataHash: dataHash, now: at);
    delivery.observe(echo(frame, []), now: at);
    expect(updates, 0);
    delivery.register(frame, messages: [message], dataHash: dataHash, now: at);
    expect(updates, 1);
    delivery.observe(echo(frame, []), now: at.add(const Duration(seconds: 2)));
    expect(updates, 1);
    expect(delivery.length, 0);
  });
}
