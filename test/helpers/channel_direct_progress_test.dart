import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/channel_direct_progress.dart';
import 'package:meshcore_open/helpers/channel_packet_routing.dart';
import 'package:meshcore_open/models/channel_send_route.dart';

void main() {
  Uint8List payload(int value) => Uint8List.fromList(
      [7, 8, 9, ...List.filled(16, value)]);
  Uint8List echo(int type, int width, List<int> remaining,
      {int route = 2, int value = 11}) => Uint8List.fromList([
    pushCodeLogRxData, 0, 170, (type << 2) | route,
    if (route == 3) ...[1, 2, 3, 4],
    ((width - 1) << 6) | (remaining.length ~/ width),
    ...remaining, ...payload(value),
  ]);

  for (final type in [payloadTypeGRPTXT, payloadTypeGRPDATA]) {
    for (final width in [1, 2, 3]) {
      test('type=$type width=$width counts suffixes, last repeater gives 100%', () {
        final bytes = List.generate(width * 3, (i) => i + 1);
        final tracker = ChannelDirectProgressTracker(payloadType: type,
            route: ChannelSendRoute.direct(hashWidth: width, bytes: bytes),
            payload: payload(11));
        expect(tracker.observe(ChannelDirectEcho.tryParse(
            echo(type, width, bytes))!), isNull);
        expect(tracker.fraction, 0);
        final first = ChannelDirectEcho.tryParse(
            echo(type, width, bytes.sublist(width)))!;
        expect(tracker.observe(first), 1);
        expect(tracker.observe(first), isNull);
        expect(tracker.fraction, closeTo(1 / 3, 0.0001));
        expect(tracker.observe(ChannelDirectEcho.tryParse(
            echo(type, width, bytes.sublist(width * 2), route: 3))!), 2);
        expect(tracker.observe(first), isNull);
        expect(tracker.observe(ChannelDirectEcho.tryParse(
            echo(type, width, []))!), 3);
        expect(tracker.complete, isTrue);
        expect(tracker.fraction, 1);
      });
    }
  }

  test('wrong payload, type, width or suffix never confirms forwarding', () {
    final tracker = ChannelDirectProgressTracker(payloadType: payloadTypeGRPTXT,
        route: ChannelSendRoute.direct(hashWidth: 2, bytes: [1, 2, 3, 4]),
        payload: payload(11));
    for (final frame in [
      echo(payloadTypeGRPTXT, 2, [], value: 12),
      echo(payloadTypeGRPDATA, 2, []),
      echo(payloadTypeGRPTXT, 1, []),
      echo(payloadTypeGRPTXT, 2, [1, 2]),
    ]) {
      expect(tracker.observe(ChannelDirectEcho.tryParse(frame)!), isNull);
    }
    expect(tracker.completedHops, 0);
  });

  test('zero-hop direct has no repeater confirmation', () {
    final tracker = ChannelDirectProgressTracker(payloadType: payloadTypeGRPTXT,
        route: ChannelSendRoute.direct(hashWidth: 1, bytes: []),
        payload: payload(11));
    expect(tracker.observe(ChannelDirectEcho.tryParse(
        echo(payloadTypeGRPTXT, 1, []))!), isNull);
    expect(tracker.complete, isFalse);
    expect(tracker.fraction, 0);
  });

  test('malformed, truncated, future-version and flood RX frames are rejected', () {
    final valid = echo(payloadTypeGRPTXT, 2, [1, 2]);
    for (var length = 0; length < valid.length; length++) {
      expect(ChannelDirectEcho.tryParse(Uint8List.sublistView(valid, 0, length)),
          isNull);
    }
    final version = Uint8List.fromList(valid)..[3] |= 0x40;
    final width = Uint8List.fromList(valid)..[4] = 0xC0;
    for (final frame in [version, width,
        echo(payloadTypeGRPTXT, 1, [], route: 1),
        echo(payloadTypeGRPTXT, 1, [], route: 0)]) {
      expect(ChannelDirectEcho.tryParse(frame), isNull);
    }
  });

  test('direct suffix is never stored as an already received flood path', () {
    final bytes = Uint8List.fromList([1, 2, 3, 4]);
    expect(ChannelPacketRouting.receivedPath(bytes, isFlood: false), isEmpty);
    expect(identical(ChannelPacketRouting.receivedPath(bytes, isFlood: true),
        bytes), isTrue);
  });
}
