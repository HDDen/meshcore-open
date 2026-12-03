import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/models/channel_send_route.dart';
import 'package:meshcore_open/storage/channel_route_store.dart';

import 'package:meshcore_open/helpers/channel_echo_recovery.dart';
import 'package:meshcore_open/helpers/channel_raw_packet.dart';
import 'package:meshcore_open/models/image_codec_support.dart';
import 'package:meshcore_open/services/image_chunk_transport.dart' as image;
import 'package:meshcore_open/services/received_image_store.dart';
import 'package:meshcore_open/widgets/image_send_codec_binding.dart';

import '../support/history_test_environment.dart';

class _Node extends MeshCoreConnector {
  final frames = <List<int>>[];
  _Node() {
    setFrameWriterForTest((frame) async => frames.add(List.of(frame)));
  }
  @override
  bool get isConnected => true;
  @override
  bool get supportsRawPacketSend => true;
  @override
  bool get supportsChannelData => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final environment = HistoryTestEnvironment();
  setUp(environment.setUp);
  tearDown(environment.tearDown);

  Future<(_Node, Channel)> setup() async {
    final node = _Node();
    addTearDown(node.dispose);
    final frame = Uint8List(50)
      ..[0] = respCodeChannelInfo
      ..[1] = 3
      ..[2] = 65
      ..setRange(34, 50, List.generate(16, (i) => i + 1));
    await node.handleChannelInfoForTest(frame);
    node.frames.clear();
    return (node, node.channels.single);
  }

  test('disabling route management forces Flood and preserves the saved route', () async {
    final (node, channel) = await setup();
    final settings = AppSettingsService();
    addTearDown(settings.dispose);
    node.attachAppSettingsServiceForTest(settings);
    final route = ChannelSendRoute.direct(hashWidth: 2, bytes: [1, 2, 3, 4]);
    await ChannelRouteStore().save(channel, route);
    final text = buildSendChannelTextMsgFrame(3, 'hello', timestampSeconds: 42);
    await node.sendFrame(text);
    expect(node.frames.last[0], cmdSendRawPacket);
    final routedBudget = node.maxChannelTextBytes(channel.index);
    await settings.setChannelRoutingEnabled(false);
    await node.sendFrame(text);
    expect(node.frames.last, text);
    expect(node.maxChannelTextBytes(channel.index), greaterThanOrEqualTo(routedBudget));
    for (final type in [0x0100, 0x0120, 0xAE1C, 0xFFF0, 0x1234]) {
      final data = buildSendChannelDataFrame(3, type, Uint8List.fromList([1, 2, 3]));
      await node.sendFrame(data);
      expect(node.frames.last, data);
      expect(node.frames.last[2], 255);
    }
    expect(ChannelRouteStore().load(channel)!.encode(), route.encode());
    await settings.setChannelRoutingEnabled(true);
    await node.sendFrame(text);
    expect(node.frames.last.take(8), [cmdSendRawPacket, 0,
        (payloadTypeGRPTXT << 2) | 2, 0x42, 1, 2, 3, 4]);
  });

  test('physical writer sees direct for every GRP_DATA ID and chunk', () async {
    final (node, channel) = await setup();
    final route = ChannelSendRoute.direct(hashWidth: 2, bytes: [1, 2, 3, 4]);
    await ChannelRouteStore().save(channel, route);
    for (final type in [0x0100, 0x0120, 0xAE1C, 0xFFF0, 0x1234]) {
      for (var chunk = 0; chunk < 3; chunk++) {
        final payload = Uint8List.fromList([chunk, 17, 18]);
        await node.sendFrame(buildSendChannelDataFrame(3, type, payload));
        expect(node.frames.last, [cmdSendChannelData, 3, 0x42,
            1, 2, 3, 4, type & 255, type >> 8, ...payload]);
      }
    }
  });

  test('physical text write is raw direct; clearing route restores native Flood', () async {
    final (node, channel) = await setup();
    final frame = buildSendChannelTextMsgFrame(3, 'hello', timestampSeconds: 42);
    await ChannelRouteStore().save(channel,
        ChannelSendRoute.direct(hashWidth: 3, bytes: [1, 2, 3]));
    await node.sendFrame(frame);
    expect(node.frames.last.take(7).toList(), [cmdSendRawPacket, 0,
        (payloadTypeGRPTXT << 2) | 2, 0x81, 1, 2, 3]);
    await ChannelRouteStore().save(channel, null);
    await node.sendFrame(frame);
    expect(node.frames.last, frame);
  });

  test('AEIC writer and RX update the aggregate after outgoing registration', () async {
    final (node, channel) = await setup();
    final route = ChannelSendRoute.direct(hashWidth: 2, bytes: [1, 2, 3, 4]);
    await ChannelRouteStore().save(channel, route);
    final store = ReceivedImageStore(processAutomatically: false);
    node.bindImageReceiveBackgroundWork(store);
    addTearDown(() { node.bindImageReceiveBackgroundWork(null); store.dispose(); });
    node.setFrameWriterForTest((frame) async {
      node.frames.add(List.of(frame));
      node.handleFrameForTest(frame[0] == cmdGetDefaultFloodScope
          ? [respCodeDefaultFloodScope] : [respCodeOk]);
    });
    final data = Uint8List(400);
    final chunks = image.buildImageChunks(payload: data,
        metadata: const image.ImageStreamMetadata(rate: ImageCodecRatePoint.standard),
        senderPrefix: 0x1234, imgId: 7, parity: true);
    expect(await node.sendImageChunks(chunks.blobs, channelIndex: 3,
        interChunkDelay: Duration.zero), isTrue);
    final sent = node.frames.where((f) => f.first == cmdSendChannelData).toList();
    expect(sent, hasLength(chunks.blobs.length));
    void echo(Uint8List blob) {
      final payload = ChannelRawPacket.groupTextPayload(psk: channel.psk,
          plaintext: ChannelEchoRecovery.groupDataPlaintext(
              dataType: image.dataTypeAeicImage, payload: blob));
      node.handleFrameForTest(Uint8List.fromList([
        pushCodeLogRxData, 0, 170, (payloadTypeGRPDATA << 2) | 2,
        0x40, ...payload,
      ]));
    }
    echo(chunks.blobs.first);
    await Future<void>.delayed(const Duration(milliseconds: 30));
    final entry = await store.registerOutgoing(channelIndex: 3,
        channelId: channel.storageId, senderPrefix: 0x1234, imgId: 7,
        previewPng: Uint8List(1), bitstream: data,
        rate: AeicRatePoint.ft32, chunkCount: chunks.dataChunkCount);
    await node.syncImageDirectProgress(entry);
    var current = store.entryFor(entry.streamId)!;
    expect(current.directTotalSteps, chunks.blobs.length * 2);
    expect(current.directCompletedSteps, 2);
    expect(current.directCompletedSteps, lessThan(current.directTotalSteps));
    for (final blob in chunks.blobs.skip(1)) {
      echo(blob);
    }
    await Future<void>.delayed(const Duration(milliseconds: 100));
    current = store.entryFor(entry.streamId)!;
    expect(current.directCompletedSteps, current.directTotalSteps);
    final restored = ReceivedImageEntry.fromJson(current.toJson());
    expect(restored.directCompletedSteps, chunks.blobs.length * 2);
  });

  test('oversized routed write fails before reaching transport', () async {
    final (node, channel) = await setup();
    await ChannelRouteStore().save(channel,
        ChannelSendRoute.direct(hashWidth: 1, bytes: List.filled(63, 1)));
    await expectLater(node.sendFrame(buildSendChannelDataFrame(
        3, 0xAE1C, Uint8List(165))), throwsArgumentError);
    expect(node.frames, isEmpty);
  });
}
