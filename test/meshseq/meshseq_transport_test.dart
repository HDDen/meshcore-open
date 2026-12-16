import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/channel_binary_data_helper.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_message.dart';

const sample = 'sq1:#fKAyc7W0pXd1Em&+"uJPY"';

class _CompressedConnector extends MeshCoreConnector {
  @override
  bool isContactMcmpEnabled(String contactKeyHex) => true;
  @override
  int contactMcmpVersion(String contactKeyHex) => 3;
  @override
  bool isChannelMcmpEnabled(int channelIndex) => true;
  @override
  int channelMcmpVersion(int channelIndex) => 3;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late bool enabled, sendEnabled;
  setUp(() { enabled = ChannelBinaryDataHelper.enabled; sendEnabled = ChannelBinaryDataHelper.sendEnabled; ChannelBinaryDataHelper.enabled = true; });
  tearDown(() { ChannelBinaryDataHelper.enabled = enabled; ChannelBinaryDataHelper.sendEnabled = sendEnabled; });
  test('binary setting and firmware gate control only channel conversion', () {
    ChannelBinaryDataHelper.sendEnabled = true;
    final outgoing = ChannelBinaryDataHelper.tryEncodeOutbound(text: sample, senderName: 'Тест',
      timestamp: 1700000000, mcmpEnabled: true, mcotxtEnabled: true);
    expect(outgoing?.dataType, 0x0180);
    expect(outgoing?.kind, ChannelBinaryDataKind.meshseq);
    final decoded = ChannelBinaryDataHelper.tryDecodeInbound(dataType: outgoing!.dataType, payload: outgoing.payload)!;
    expect(decoded.senderName, 'Тест'); expect(decoded.text, sample);
    expect(decoded.wasMcmpCompressed, isFalse);
    expect(decoded.timestamp.millisecondsSinceEpoch, 1700000000000);
    expect(ChannelBinaryDataHelper.tryEncodeOutbound(text: sample, senderName: 'Alice', mcmpEnabled: true, meshseqEnabled: false), isNull);
    ChannelBinaryDataHelper.sendEnabled = false;
    expect(ChannelBinaryDataHelper.tryEncodeOutbound(text: sample, senderName: 'Alice', mcmpEnabled: true), isNull);
    // Receiving is independent of the outgoing preference.
    expect(ChannelBinaryDataHelper.tryDecodeInbound(dataType: 0x0180, payload: outgoing.payload)?.text, sample);
  });
  test('prose and multiple tokens stay text; no melody bytes are discarded', () {
    ChannelBinaryDataHelper.sendEnabled = true;
    for (final text in ['before $sample after', '$sample\n$sample']) {
      expect(MeshseqCodec.contains(text), isTrue);
      expect(ChannelBinaryDataHelper.tryEncodeOutbound(text: text, senderName: 'Alice', mcmpEnabled: true), isNull);
      final connector = MeshCoreConnector();
      try { expect(connector.prepareChannelOutboundText(0, text), text); } finally { connector.dispose(); }
    }
  });
  test('size counts AES padding, full packet header, scope and route', () {
    final size = MeshseqPacketSize.channel(sample, 'Alice', binaryPayloadBytes: 27, hops: 3, hashWidth: 2, scoped: true);
    expect(size.bytes, 5 + 4 + 6 + 32);
    expect(size.estimated, isFalse);
    final unknown = MeshseqPacketSize.channel(sample, 'Alice', binaryPayloadBytes: 27);
    expect(unknown.bytes, 5 + 32); expect(unknown.estimated, isTrue);
    final direct = MeshseqPacketSize.direct('hello', hops: 2);
    expect(direct.bytes, 6 + 2 + 16);
    expect(direct.estimated, isTrue);
  });
  test('contact and room preparation preserves exact sequence with compression enabled', () async {
    final connector = _CompressedConnector();
    try {
      for (final type in [advTypeChat, advTypeRoom]) {
        final peer = Contact(publicKey: Uint8List.fromList(List.generate(32, (i) => i + type)),
          name: 'Synthetic peer', type: type, pathLength: -1, path: Uint8List(0), lastSeen: DateTime.utc(2026));
        expect(connector.prepareContactOutboundText(peer, sample), sample);
        expect(await connector.prepareContactOutboundTextAsync(peer, sample), sample);
      }
      expect(connector.prepareChannelOutboundText(0, sample), sample);
    } finally { connector.dispose(); }
  });
}
