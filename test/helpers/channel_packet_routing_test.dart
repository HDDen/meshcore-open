import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/channel_echo_recovery.dart';
import 'package:meshcore_open/helpers/channel_packet_routing.dart';
import 'package:meshcore_open/helpers/channel_raw_packet.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_send_route.dart';

void main() {
  final channel = Channel(index: 3, name: 'Test',
      psk: Uint8List.fromList(List.generate(16, (i) => i + 1)));
  Uint8List text() => buildSendChannelTextMsgFrame(3, 'hello', timestampSeconds: 42);
  Uint8List prepare(Uint8List frame, ChannelSendRoute? route,
      {bool raw = true}) => ChannelPacketRouting.prepare(
    frame: frame, channel: channel, route: route, senderName: 'Node',
    supportsRawPackets: raw,
  );

  test('text budget accounts for route bytes and AES block boundaries', () {
    for (final hops in [0, 1, 9, 10, 32, 63]) {
      final route = ChannelSendRoute.direct(hashWidth: 1,
          bytes: List.filled(hops, 1));
      final budget = ChannelPacketRouting.textBudget(route, 'Node');
      Uint8List frame(int count) => buildSendChannelTextMsgFrame(
          3, 'x' * count, timestampSeconds: 42);
      expect(prepare(frame(budget), route).length, lessThanOrEqualTo(maxFrameSize));
      expect(() => prepare(frame(budget + 1), route), throwsArgumentError);
    }
  });

  test('Flood preserves the existing command bytes and identity', () {
    for (final frame in [text(), buildSendChannelDataFrame(
        3, 0xAE1C, Uint8List.fromList([1, 2, 3]))]) {
      expect(identical(prepare(frame, null), frame), isTrue);
    }
  });

  test('text becomes direct with the unchanged authenticated payload', () {
    final expected = ChannelRawPacket.groupTextPayload(
      psk: channel.psk,
      plaintext: ChannelEchoRecovery.groupTextPlaintext(
        timestampSeconds: 42, senderName: 'Node',
        textBytes: Uint8List.fromList(utf8.encode('hello')),
      ),
    );
    for (final width in [1, 2, 3]) {
      for (final count in [0, 1, 3]) {
        final route = ChannelSendRoute.direct(hashWidth: width,
            bytes: List.generate(width * count, (i) => i + 1));
        final frame = prepare(text(), route);
        expect(frame.take(4).toList(), [cmdSendRawPacket, 0,
            (payloadTypeGRPTXT << 2) | 2, route.packedPathLength]);
        expect(frame.sublist(4, 4 + route.bytes.length), route.bytes);
        expect(frame.sublist(4 + route.bytes.length), expected);
      }
    }
  });

  test('all data IDs and chunks get the packed route without changing data', () {
    for (final type in [0x0100, 0x0120, 0xAE1C, 0xFFF0, 0xFFF1, 0x1234]) {
      for (final width in [1, 2, 3]) {
        for (final chunk in [0, 1, 2]) {
          final data = Uint8List.fromList([chunk, 0, 255, 17]);
          final route = ChannelSendRoute.direct(hashWidth: width,
              bytes: List.filled(width * 2, 0xAB));
          final result = prepare(buildSendChannelDataFrame(3, type, data), route,
              raw: false);
          expect(result, [cmdSendChannelData, 3, route.packedPathLength,
              ...route.bytes, type & 255, type >> 8, ...data]);
        }
      }
    }
    final zero = prepare(buildSendChannelDataFrame(3, 0x0120, Uint8List(0)),
        ChannelSendRoute.direct(hashWidth: 2, bytes: []));
    expect(zero[2], 0x40); // Empty direct, never the flood sentinel 0xFF.
  });

  test('raw aliases and wrappers preserve payload, discard flood scope and path', () {
    final route = ChannelSendRoute.direct(hashWidth: 3, bytes: [1, 2, 3]);
    for (final type in [payloadTypeGRPTXT, payloadTypeGRPDATA]) {
      final plaintext = type == payloadTypeGRPTXT
          ? ChannelEchoRecovery.groupTextPlaintext(timestampSeconds: 42,
              senderName: 'Alias', textBytes: Uint8List.fromList([65]))
          : ChannelEchoRecovery.groupDataPlaintext(dataType: 0xAE1C,
              payload: Uint8List.fromList([1, 2, 3]));
      final payload = ChannelRawPacket.groupTextPayload(
          psk: channel.psk, plaintext: plaintext);
      final source = ChannelRawPacket.sendFrame(ChannelRawPacket.floodPacket(
          payloadType: type, payload: payload, pathHashWidth: 2,
          transportCode: 0x1234));
      final result = prepare(source, route);
      expect(result, [cmdSendRawPacket, 0, (type << 2) | 2, 0x81,
          1, 2, 3, ...payload]);
      source[source.length - 1] ^= 1;
      expect(() => prepare(source, route), throwsFormatException);
    }
  });

  test('oversized routes/data and unsupported raw do not fall back to Flood', () {
    final route = ChannelSendRoute.direct(hashWidth: 1, bytes: List.filled(63, 1));
    expect(() => prepare(text(), route, raw: false), throwsUnsupportedError);
    final data = buildSendChannelDataFrame(3, 0xAE1C, Uint8List(165));
    expect(() => prepare(data, route), throwsArgumentError);
    final longText = buildSendChannelTextMsgFrame(3, 'x' * 140,
        timestampSeconds: 42);
    expect(() => prepare(longText, route), throwsArgumentError);
    final wrongSlot = buildSendChannelDataFrame(4, 0xAE1C, Uint8List(1));
    expect(() => prepare(wrongSlot, route), throwsFormatException);
  });

  test('final guard cancels changes after queue admission including Flood', () {
    final routing = ChannelPacketRouting();
    ChannelSendRoute? route;
    Channel? live = channel;
    PreparedChannelFrame prepareNow() => routing.prepareOutgoing(
      frame: text(), findChannel: (_) => live, routeFor: (_) => route,
      senderName: 'Node', supportsRawPackets: true,
    );
    final flood = prepareNow();
    route = ChannelSendRoute.direct(hashWidth: 1, bytes: [1]);
    expect(flood.checkCurrent, throwsStateError);
    final direct = prepareNow();
    direct.checkCurrent();
    route = ChannelSendRoute.direct(hashWidth: 2, bytes: [1, 2]);
    expect(direct.checkCurrent, throwsStateError);
    final changedSlot = prepareNow();
    live = Channel(index: 3, name: 'Other', psk: Uint8List(16)..[0] = 77);
    expect(changedSlot.checkCurrent, throwsStateError);
  });

  test('untagged raw transit is untouched; tagged channel raw is routed', () {
    final routing = ChannelPacketRouting();
    final source = ChannelRawPacket.groupTextFrame(psk: channel.psk,
        timestampSeconds: 42, senderName: 'Alias', textBytes: Uint8List(0),
        pathHashWidth: 1);
    var reads = 0;
    PreparedChannelFrame prepareNow() => routing.prepareOutgoing(frame: source,
      findChannel: (_) => channel, routeFor: (_) {
        reads++;
        return ChannelSendRoute.direct(hashWidth: 1, bytes: [1]);
      }, senderName: 'Node', supportsRawPackets: true);
    expect(identical(prepareNow().bytes, source), isTrue);
    expect(reads, 0);
    routing.tag(source, channel);
    final result = prepareNow();
    expect(result.bytes[2] & 3, 2);
    result.checkCurrent();
  });
}
