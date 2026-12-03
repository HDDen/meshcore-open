import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/aeic_direct_delivery.dart';
import 'package:meshcore_open/helpers/aeic_chunk_resends.dart';
import 'package:meshcore_open/helpers/channel_echo_recovery.dart';
import 'package:meshcore_open/helpers/channel_packet_routing.dart';
import 'package:meshcore_open/helpers/channel_raw_packet.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_send_route.dart';
import 'package:meshcore_open/services/image_chunk_transport.dart' as image;
import 'package:meshcore_open/widgets/image_send_codec_binding.dart';

void main() {
  final channel = Channel(index: 3, name: 'Test',
      psk: Uint8List.fromList(List.generate(16, (i) => i + 1)));
  final at = DateTime.utc(2026);
  final chunks = image.buildImageChunks(payload: Uint8List(400),
      metadata: const image.ImageStreamMetadata(rate: ImageCodecRatePoint.standard),
      senderPrefix: 0x1234, imgId: 7, parity: true);

  for (final width in [1, 2, 3]) {
    test('all data and parity chunks contribute to the fixed total ($width)', () {
      final route = ChannelSendRoute.direct(hashWidth: width,
          bytes: List.generate(width * 2, (i) => i + 1));
      final updates = <AeicDirectProgress>[];
      final resends = AeicChunkResends();
      final packets = [for (final blob in chunks.blobs) resends.track(3, blob)];
      final delivery = AeicDirectDelivery(onUpdate: updates.add,
        onChunkProgress: (channel, blob, total, completed) => resends.directProgress(
            channel, blob, total: total, completed: completed));
      PreparedChannelFrame prepared(Uint8List blob) => PreparedChannelFrame(
          ChannelPacketRouting.prepare(frame: buildSendChannelDataFrame(
            3, image.dataTypeAeicImage, blob), channel: channel,
            route: route, senderName: 'Node', supportsRawPackets: true), () {},
          channel: channel, route: route);
      Uint8List echo(Uint8List blob, List<int> remaining) {
        final payload = ChannelRawPacket.groupTextPayload(psk: channel.psk,
          plaintext: ChannelEchoRecovery.groupDataPlaintext(
            dataType: image.dataTypeAeicImage, payload: blob));
        return Uint8List.fromList([pushCodeLogRxData, 0, 170,
          (payloadTypeGRPDATA << 2) | 2,
          ((width - 1) << 6) | (remaining.length ~/ width), ...remaining, ...payload]);
      }
      delivery.begin(channelIndex: 3, channelId: channel.storageId!,
          route: route, blobs: chunks.blobs, now: at);
      expect(updates.last.totalSteps, chunks.blobs.length * 2);
      expect(updates.last.completedSteps, 0);
      delivery.observe(echo(chunks.blobs.last, []), now: at);
      expect(updates.last.completedSteps, 0); // Not sent yet.
      delivery.register(prepared(chunks.blobs.first), now: at);
      delivery.observe(echo(chunks.blobs.first, route.bytes.sublist(width)), now: at);
      expect(updates.last.completedSteps, 1);
      expect(packets.first.satisfied(minHops: 1, countRepeaters: true,
          minRepeaters: 1), isTrue);
      delivery.observe(echo(chunks.blobs.first, []), now: at);
      expect(updates.last.completedSteps, 2);
      final count = updates.length;
      delivery.register(prepared(chunks.blobs.first), now: at);
      delivery.observe(echo(chunks.blobs.first, []), now: at);
      expect(updates.length, count);
      for (final blob in chunks.blobs.skip(1)) {
        delivery.register(prepared(blob), now: at);
        delivery.observe(echo(blob, []), now: at);
      }
      expect(updates.last.completedSteps, updates.last.totalSteps);
      for (final packet in packets) {
        expect(packet.satisfied(minHops: 8, countRepeaters: true,
            minRepeaters: 8), isTrue);
      }
      resends.cancelAll();
      expect(updates.last.route.encode(), route.encode());
      expect(updates.last.channelId, channel.storageId);
      expect(delivery.progressFor(3, 0x1234, 7, at,
          channelId: channel.storageId, now: at)!.completedSteps,
          chunks.blobs.length * 2);
      expect(delivery.progressFor(3, 0x1234, 7,
          at.subtract(const Duration(seconds: 1)), now: at), isNull);
      expect(delivery.progressFor(3, 0x1234, 7, at,
          channelId: 'other', now: at), isNull);
    });
  }

  test('route changes invalidate aggregate and expired attempts disappear', () {
    final route = ChannelSendRoute.direct(hashWidth: 1, bytes: [1, 2]);
    final updates = <AeicDirectProgress>[];
    final delivery = AeicDirectDelivery(onUpdate: updates.add,
        ttl: const Duration(seconds: 1));
    delivery.begin(channelIndex: 3, channelId: channel.storageId!, route: route,
        blobs: chunks.blobs, now: at);
    final changed = ChannelSendRoute.direct(hashWidth: 2, bytes: [1, 2]);
    final source = buildSendChannelDataFrame(3, image.dataTypeAeicImage,
        chunks.blobs.first);
    delivery.register(PreparedChannelFrame(ChannelPacketRouting.prepare(
      frame: source, channel: channel, route: changed, senderName: 'Node',
      supportsRawPackets: true), () {}, channel: channel, route: changed), now: at);
    expect(updates.last.totalSteps, 0);
    expect(updates.last.completedSteps, 0);
    expect(delivery.progressFor(3, 0x1234, 7, at,
        now: at.add(const Duration(seconds: 2))), isNull);
    expect(delivery.length, 0);
    delivery.begin(channelIndex: 3, channelId: channel.storageId!,
        route: null, blobs: chunks.blobs, now: at);
    expect(delivery.length, 0);
  });
}
