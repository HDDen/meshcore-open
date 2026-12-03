import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show AndroidFlutterLocalNotificationsPlugin;
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/channel_echo_recovery.dart';
import 'package:meshcore_open/helpers/channel_key_hash_cache.dart';
import 'package:meshcore_open/helpers/reaction_helper.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/power_saving_settings.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/channel_message_store.dart';

import 'package:meshcore_open/services/image_chunk_transport.dart' as image;
import 'package:meshcore_open/widgets/image_send_codec_binding.dart'
    show ImageCodecRatePoint;
import 'package:meshcore_open/services/message_retry_service.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';

import 'package:meshcore_open/models/channel_send_route.dart';
import 'package:meshcore_open/storage/channel_route_store.dart';
import 'package:meshcore_open/storage/channel_route_history_store.dart';

import '../support/history_test_environment.dart';

// What the connector promises about the copies of one channel packet, pinned
// before the copies stop going through the whole receive path. The firmware
// logs every packet its radio hears before it processes it, so a packet the
// node delivers as a frame reaches the app twice, as the RX-log copy and as
// the frame, and every repeater's retransmission adds one more RX-log copy.
// One packet must stay one message whichever copy comes first, a relayed
// copy must add its route and count a repeat, a copy must never count as
// unread, a reaction must apply once, and what only looks alike (another
// packet timestamp, another channel) must stay apart.

const int _groupTextPayloadType = 0x05;
const int _routeFlood = 0x01;
const int _timestamp = 1700000000;

Uint8List _psk(int seed) =>
    Uint8List.fromList(List<int>.generate(16, (i) => (i * 7 + seed) & 0xFF));

/// The one-byte channel hash the packet carries in front of the ciphertext.
int _channelHash(Uint8List psk) => crypto.sha256.convert(psk).bytes[0];

/// RESP_CODE_CHANNEL_INFO: the index, a 32-byte name, a 16-byte PSK.
Uint8List _channelInfoFrame(int index, String name, Uint8List psk) {
  final frame = Uint8List(50);
  frame[0] = respCodeChannelInfo;
  frame[1] = index;
  frame.setRange(2, 2 + name.length, name.codeUnits);
  frame.setRange(34, 50, psk);
  return frame;
}

/// CHANNEL_MSG_RECV_V3 as the node delivers a packet it decrypted itself:
/// the SNR, the flags, a reserved byte, the channel, the packed path byte
/// with no hops, TXT_TYPE_PLAIN, the packet timestamp and `Name: text`.
Uint8List _channelMessageFrame({
  required int channelIndex,
  required int timestampSeconds,
  required String senderName,
  required String text,
  double snr = 8,
}) {
  final timestamp = ByteData(4)..setUint32(0, timestampSeconds, Endian.little);
  return Uint8List.fromList([
    respCodeChannelMsgRecvV3,
    (snr * 4).round(),
    0, // flags: no path bytes follow
    0, // reserved
    channelIndex,
    0, // no hops
    txtTypePlain,
    ...timestamp.buffer.asUint8List(),
    ...utf8.encode('$senderName: $text'),
    0,
  ]);
}

/// PUSH_CODE_LOG_RX_DATA carrying a GRP_TXT packet as the radio heard it: the
/// reading, the packet header (flood route), the packed path byte and the
/// hops, then the channel hash and the encrypted `timestamp + type + Name:
/// text`, which every copy of one packet carries byte for byte.
Uint8List _rxLogTextFrame({
  required Uint8List psk,
  required int timestampSeconds,
  required String senderName,
  required String text,
  List<List<int>> hops = const [],
  int hashWidth = 1,
  double snr = 8,
  int rssi = -70,
}) {
  final plaintext = ChannelEchoRecovery.groupTextPlaintext(
    timestampSeconds: timestampSeconds,
    senderName: senderName,
    textBytes: Uint8List.fromList(utf8.encode(text)),
  );
  final pathLenRaw = hops.isEmpty
      ? 0
      : (((hashWidth - 1) << 6) | hops.length);
  return Uint8List.fromList([
    pushCodeLogRxData,
    (snr * 4).round(),
    rssi & 0xFF,
    (_groupTextPayloadType << 2) | _routeFlood,
    pathLenRaw,
    for (final hop in hops) ...hop,
    _channelHash(psk),
    ...ChannelEchoRecovery.encryptedPayloadFor(psk, plaintext),
  ]);
}

Uint8List _key(int first) => Uint8List.fromList(
  List<int>.generate(32, (i) => i == 0 ? first : (i * 7 + first) & 0xFF),
);

/// RESP_CODE_CONTACT for a chat contact with no route.
Uint8List _contactFrame(Uint8List key, String name) {
  final data = ByteData(1 + 32 + 3 + 64 + 32 + 4 + 12);
  final bytes = data.buffer.asUint8List();
  bytes[0] = respCodeContact;
  bytes.setRange(1, 33, key);
  bytes[33] = advTypeChat;
  bytes[35] = 0xFF; // path unknown
  bytes.setRange(100, 100 + name.length, name.codeUnits);
  data.setUint32(132, 1700000000, Endian.little);
  return bytes;
}

/// Lets the receive paths run to the end: they await verification and the
/// history write, both of which complete on the event queue here.
Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 150));

// The synthetic handshake and explicit send tests report a live transport.
// Other packet-copy tests run disconnected.
class _Connector extends MeshCoreConnector {
  bool handshaking = true;
  bool readyToSend = false;

  @override
  bool get isConnected => handshaking || readyToSend;

  @override
  bool get isSessionReady => readyToSend || super.isSessionReady;
}

class _RoutedConnector extends _Connector {
  @override
  bool get supportsRawPacketSend => true;
}

Uint8List _selfInfoFrame() {
  final data = ByteData(58);
  final frame = data.buffer.asUint8List();
  frame[0] = respCodeSelfInfo;
  frame[1] = advTypeChat;
  frame[2] = 20;
  frame[3] = 22;
  frame.setRange(4, 36, _key(0x71));
  data.setUint32(48, 869525000, Endian.little);
  data.setUint32(52, 250000, Endian.little);
  frame[56] = 10;
  frame[57] = 5;
  return Uint8List.fromList([...frame, ...utf8.encode('Copy test'), 0]);
}

/// A connector with [channels] installed the way a channel sync installs
/// them, each as (index, name, PSK).
Future<_Connector> _connectorWithChannels(
  List<(int, String, Uint8List)> channels, {bool rawSupport = false}
) async {
  final connector = rawSupport ? _RoutedConnector() : _Connector();
  addTearDown(connector.dispose);
  connector.setFrameWriterForTest((_) async {});
  // Incoming companion messages require a bound node and a durable history.
  // Run the actual SELF_INFO binding before installing the synthetic slots.
  await connector.refreshDeviceInfo();
  connector.handleFrameForTest(_selfInfoFrame());
  connector.handshaking = false;
  await _settle();
  expect(connector.selfPublicKeyHex, hasLength(64));
  for (final (index, name, psk) in channels) {
    await connector.handleChannelInfoForTest(_channelInfoFrame(index, name, psk));
  }
  expect(
    connector.channels.map((channel) => channel.index).toList(),
    channels.map((channel) => channel.$1).toList(),
  );
  return connector;
}

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  const notifications = MethodChannel('dexterous.com/flutter/local_notifications');
  setUpAll(() {
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(notifications, (call) async {
          if (call.method == 'initialize' || call.method == 'areNotificationsEnabled') {
            return true;
          }
          return null;
        });
  });
  tearDownAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(notifications, null);
  });
  final psk = _psk(1);
  final environment = HistoryTestEnvironment();
  setUp(environment.setUp);
  tearDown(environment.tearDown);

  for (final width in [1, 2, 3]) {
    test('direct channel text decrypts early without storing its remaining path '
        '(width=$width)', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);
      Uint8List direct(List<List<int>> hops) {
        final frame = _rxLogTextFrame(psk: psk,
          timestampSeconds: _timestamp, senderName: 'Alice', text: 'hello',
          hashWidth: width, hops: hops);
        frame[3] = (_groupTextPayloadType << 2) | 2;
        frame[4] = ((width - 1) << 6) | hops.length;
        return frame;
      }
      connector.handleFrameForTest(direct([
        List.filled(width, 0x22), List.filled(width, 0x33),
      ]));
      await _settle();
      var messages = connector.getLoadedChannelMessages(connector.channels.single);
      expect(messages, hasLength(1));
      expect(messages.single.text, 'hello');
      expect(messages.single.pathLength, 0);
      expect(messages.single.pathBytes, isEmpty);
      expect(messages.single.pathVariants, isEmpty);

      connector.handleFrameForTest(direct([]));
      await _settle();
      connector.handleFrameForTest(_channelMessageFrame(channelIndex: 0,
        timestampSeconds: _timestamp, senderName: 'Alice', text: 'hello'));
      await _settle();
      messages = connector.getLoadedChannelMessages(connector.channels.single);
      expect(messages, hasLength(1));
      expect(messages.single.pathBytes, isEmpty);
      expect(messages.single.pathVariants, isEmpty);
      expect(connector.channels.single.unreadCount, 1);
    });
  }

  test('early direct AEIC assembles once before the companion queue copy', () async {
    final connector = await _connectorWithChannels([(0, 'Test', psk)]);
    final settings = AppSettingsService();
    await settings.setImageMessagesEnabled(true);
    final retry = MessageRetryService();
    final paths = PathHistoryService(StorageService());
    addTearDown(settings.dispose);
    addTearDown(retry.dispose);
    addTearDown(paths.dispose);
    final outcomes = <image.ImageChunkOutcome>[];
    final transport = image.ImageChunkTransport(send: (_, channel) async {},
        reassembler: image.ImageReassembler(selfPrefix: 0xFFFF),
        senderPrefix: 0xFFFF);
    connector.initialize(retryService: retry, pathHistoryService: paths,
        appSettingsService: settings, imageTransport: transport,
        onImageChunk: outcomes.add);
    final data = Uint8List.fromList(List.generate(32, (i) => i));
    final chunks = image.buildImageChunks(payload: data,
        metadata: const image.ImageStreamMetadata(rate: ImageCodecRatePoint.standard),
        senderPrefix: 0x1234, imgId: 7, parity: false);
    for (final blob in chunks.blobs) {
      final plain = ChannelEchoRecovery.groupDataPlaintext(
          dataType: image.dataTypeAeicImage, payload: blob);
      connector.handleFrameForTest(Uint8List.fromList([
        pushCodeLogRxData, 16, 170, (payloadTypeGRPDATA << 2) | 2,
        0x41, 0x22, 0x33, _channelHash(psk),
        ...ChannelEchoRecovery.encryptedPayloadFor(psk, plain),
      ]));
      await _settle();
    }
    expect(outcomes.where((o) => o.status == image.ImageChunkStatus.completed),
        hasLength(1));
    expect(outcomes.firstWhere((o) => o.status == image.ImageChunkStatus.completed)
        .result!.data, data);
    for (final blob in chunks.blobs) {
      connector.handleFrameForTest(Uint8List.fromList([
        respCodeChannelDataRecv, 16, 0, 0, 0, 255,
        image.dataTypeAeicImage & 255, image.dataTypeAeicImage >> 8,
        blob.length, ...blob,
      ]));
      await _settle();
    }
    expect(outcomes.where((o) => o.status == image.ImageChunkStatus.completed),
        hasLength(1));
    expect(connector.getLoadedChannelMessages(connector.channels.single), isEmpty);
  });

  test('actual routed text send advances only on RX and retains one outgoing row', () async {
    final connector = await _connectorWithChannels([(0, 'Test', psk)], rawSupport: true);
    final channel = connector.channels.single;
    await ChannelRouteStore().save(channel,
        ChannelSendRoute.direct(hashWidth: 2, bytes: [0x22, 0x23, 0x33, 0x34]));
    final settings = AppSettingsService();
    connector.attachAppSettingsServiceForTest(settings);
    addTearDown(settings.dispose);
    await settings.updateSettings(settings.settings.copyWith(
      channelMinHopsEnabled: true, channelMinHops: 8,
      channelMinHopsRetries: 3, channelMinHopsDelaySeconds: 2,
      channelMinHopsCountRepeaters: true, channelMinHopsRepeaterCount: 8,
      noRetransmissionWarningSeconds: 1,
    ));
    Uint8List? transmitted;
    var transmissions = 0;
    connector.setFrameWriterForTest((frame) async {
      if (frame[0] == cmdSendRawPacket) {
        transmitted = Uint8List.fromList(frame);
        transmissions++;
      }
      connector.handleFrameForTest(frame[0] == cmdGetDefaultFloodScope
          ? [respCodeDefaultFloodScope] : [respCodeOk]);
    });
    connector.readyToSend = true;
    await connector.sendChannelMessage(channel, 'hello');
    expect(transmitted, isNotNull);
    var message = connector.getLoadedChannelMessages(channel).single;
    expect(message.directTotalHops, 2);
    expect(message.directCompletedHops, 0);
    void echo(List<int> remaining) {
      connector.handleFrameForTest(Uint8List.fromList([
        pushCodeLogRxData, 16, 170, (payloadTypeGRPTXT << 2) | 2,
        0x40 | (remaining.length ~/ 2), ...remaining,
        ...transmitted!.sublist(8),
      ]));
    }
    echo([0x33, 0x34]);
    await _settle();
    message = connector.getLoadedChannelMessages(channel).single;
    expect(message.directCompletedHops, 1);
    expect(connector.canStopChannelSending(message.messageId), isFalse);
    expect(connector.channelResendProgress(message.messageId), isNull);
    expect(connector.channelHopShortfall(message.messageId), isNull);
    expect(message.directObservedPath, [0x22, 0x23]);
    expect(ChannelRouteHistoryStore().load(channel.storageId!), isEmpty);
    expect(message.directPathHashWidth, 2);
    echo([]);
    await _settle();
    final messages = connector.getLoadedChannelMessages(channel);
    expect(messages, hasLength(1));
    expect(messages.single.isOutgoing, isTrue);
    expect(messages.single.directCompletedHops, 2);
    expect(connector.canStopChannelSending(message.messageId), isFalse);
    expect(connector.channelResendProgress(message.messageId), isNull);
    expect(connector.channelHopShortfall(message.messageId), isNull);
    expect(messages.single.status, ChannelMessageStatus.sent);
    await Future<void>.delayed(const Duration(milliseconds: 2200));
    expect(connector.getLoadedChannelMessages(channel).single.noRetransmissionWarningSeconds, isNull);

    expect(messages.single.directObservedPath, [0x22, 0x23, 0x33, 0x34]);
    final stored = await connector.loadLatestPersistedChannelMessages(0, limit: 10);
    expect(stored.single.directObservedPath, [0x22, 0x23, 0x33, 0x34]);
    expect(transmissions, 1);
    final history = ChannelRouteHistoryStore().load(channel.storageId!).single;
    expect(history.confirmedAt, isNotNull);
    expect(history.route.bytes, [0x22, 0x23, 0x33, 0x34]);
    expect(history.route.hashWidth, 2);
    expect(messages.single.pathVariants, isEmpty);
  });

  group('one packet, one message', () {
    for (final cached in [false, true]) {
      test('colliding channel hashes still require the correct channel key (cache=$cached)', () async {
        // 257 различных синтетических PSK гарантируют коллизию одного байта.
        final seen = <int, Uint8List>{};
        (Uint8List, Uint8List)? collision;
        for (var i = 0; i < 257; i++) {
          final key = Uint8List(16)
            ..[0] = i & 255
            ..[1] = i >> 8
            ..[15] = 0x5a;
          final hash = _channelHash(key);
          final previous = seen[hash];
          if (previous != null) {
            collision = (previous, key);
            break;
          }
          seen[hash] = key;
        }
        expect(collision, isNotNull);
        final (firstKey, secondKey) = collision!;
        expect(_channelHash(firstKey), _channelHash(secondKey));
        final connector = await _connectorWithChannels([
          (0, 'First', firstKey), (1, 'Second', secondKey),
        ]);
        if (cached) {
          final settings = AppSettingsService();
          await settings.loadSettings();
          await settings.setPowerSavingProfile(PowerSavingProfile.balanced);
          connector.attachAppSettingsServiceForTest(settings);
          addTearDown(settings.dispose);
        }
        Uint8List? frame;
        // У фикстуры первый ключ должен однозначно провалить двухбайтовый MAC.
        for (var attempt = 0; attempt < 16; attempt++) {
          final candidate = _rxLogTextFrame(
            psk: secondKey, timestampSeconds: _timestamp + attempt,
            senderName: 'Alice', text: 'hash collision',
          );
          final firstKey32 = Uint8List(32)..setRange(0, firstKey.length, firstKey);
          final wrongMac = crypto.Hmac(crypto.sha256, firstKey32)
              .convert(candidate.sublist(8)).bytes;
          if (wrongMac[0] != candidate[6] || wrongMac[1] != candidate[7]) {
            frame = candidate;
            break;
          }
        }
        expect(frame, isNotNull);
        connector.handleFrameForTest(frame!);
        await _settle();
        final first = connector.channels.firstWhere((channel) => channel.index == 0);
        final second = connector.channels.firstWhere((channel) => channel.index == 1);
        expect(connector.getLoadedChannelMessages(first), isEmpty);
        final messages = connector.getLoadedChannelMessages(second);
        expect(messages, hasLength(1));
        expect(messages.single.text, 'hash collision');
        expect(messages.single.senderName, 'Alice');
      });
    }

    test('RX and proxy share the opt-in hash cache; Off and disconnect discard it', () async {
      final settings = AppSettingsService();
      await settings.loadSettings();
      addTearDown(settings.dispose);
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);
      var calculations = 0;
      final cache = ChannelKeyHashCache(compute: (key) {
        calculations++;
        return _channelHash(key);
      });
      connector.attachAppSettingsServiceForTest(settings);
      connector.attachChannelKeyHashCacheForTest(cache);
      await settings.setCacheChannelKeyHashes(true);

      Future<void> receive(int sequence) async {
        final frame = _rxLogTextFrame(
          psk: psk, timestampSeconds: _timestamp + sequence,
          senderName: 'Alice', text: 'cache $sequence',
        );
        expect(connector.mcoX4(frame), isFalse);
        connector.handleFrameForTest(frame);
        await _settle();
      }

      await receive(1); // Исходный профиль: оба пути считают SHA заново.
      expect(calculations, 2);
      await settings.setPowerSavingProfile(PowerSavingProfile.custom);
      await receive(2);
      expect(calculations, 3);
      await settings.setPauseHiddenGifs(true);
      await receive(3); // Посторонние изменения не вымывают кэш.
      expect(calculations, 3);
      await settings.setCacheChannelKeyHashes(false);
      await receive(4);
      expect(calculations, 5);
      await settings.setCacheChannelKeyHashes(true);
      await receive(5);
      expect(calculations, 6);
      await settings.setPowerSavingProfile(PowerSavingProfile.disabled);
      await receive(6);
      expect(calculations, 8);
      await settings.setPowerSavingProfile(PowerSavingProfile.balanced);
      await receive(7);
      expect(calculations, 9);
      final channel = connector.channels.single;
      expect(connector.getLoadedChannelMessages(channel), hasLength(7));
      final retainedKey = channel.psk;
      expect(cache.hash(retainedKey), _channelHash(retainedKey));
      expect(calculations, 9);
      await connector.disconnect(manual: true).timeout(const Duration(seconds: 3));
      // Та же identity после teardown: очистку нельзя объяснить заменой ключа.
      expect(cache.hash(retainedKey), _channelHash(retainedKey));
      expect(calculations, 10);
    });

    test('the RX-log copy and the node\'s frame of one reception make one '
        'message with one repeat', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);

      // Back to back, as the radio logs the packet and the node delivers it.
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();

      final messages = connector.getLoadedChannelMessages(
        connector.channels.single,
      );
      expect(messages, hasLength(1));
      expect(messages.single.senderName, 'Alice');
      expect(messages.single.text, 'hello');
      expect(messages.single.isOutgoing, isFalse);
      expect(messages.single.repeatCount, 1);
    });

    test('the frame first and the RX-log copy after it make the same message',
        () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);

      connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();

      final messages = connector.getLoadedChannelMessages(
        connector.channels.single,
      );
      expect(messages, hasLength(1));
      expect(messages.single.repeatCount, 1);
    });

    test('a relayed copy adds its route with its reading and counts a repeat',
        () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);

      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
          snr: 8,
          rssi: -70,
        ),
      );
      await _settle();
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
          hops: const [
            [0x22],
          ],
          snr: 2.5,
          rssi: -101,
        ),
      );
      await _settle();

      final message = connector
          .getLoadedChannelMessages(connector.channels.single)
          .single;
      expect(message.repeatCount, 1);
      expect(message.pathBytes, [0x22]);
      expect(message.pathObservations, hasLength(2));
      final direct = message.pathObservations.firstWhere(
        (observation) => observation.pathBytes.isEmpty,
      );
      expect(direct.snr, 8);
      expect(direct.rssi, -70);
      final relayed = message.pathObservations.firstWhere(
        (observation) => observation.pathBytes.isNotEmpty,
      );
      expect(relayed.pathBytes, [0x22]);
      expect(relayed.snr, 2.5);
      expect(relayed.rssi, -101);
    });

    test('a second relayed copy over another route counts again', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);

      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      for (final hop in const [0x22, 0x33]) {
        connector.handleFrameForTest(
          _rxLogTextFrame(
            psk: psk,
            timestampSeconds: _timestamp,
            senderName: 'Alice',
            text: 'hello',
            hops: [
              [hop],
            ],
          ),
        );
        await _settle();
      }

      final message = connector
          .getLoadedChannelMessages(connector.channels.single)
          .single;
      expect(message.repeatCount, 2);
      expect(message.pathObservations, hasLength(3));
    });

    test('a relayed copy brings its hash width to a message that had no '
        'route', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);

      // The node's frame with a zero path byte: no hops, one-byte hashes.
      connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      expect(
        connector.getLoadedChannelMessages(connector.channels.single).single
            .pathHashWidth,
        1,
      );

      // The relay heard under two-byte hashes.
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
          hops: [
            [0x22, 0x33],
          ],
          hashWidth: 2,
        ),
      );
      await _settle();

      final message = connector
          .getLoadedChannelMessages(connector.channels.single)
          .single;
      expect(message.repeatCount, 1);
      expect(message.pathBytes, [0x22, 0x33]);
      expect(message.pathHashWidth, 2);
      expect(message.pathLength, 1);
    });

    test('a copy never counts as unread', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);

      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      expect(connector.channels.single.unreadCount, 1);

      connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
          hops: const [
            [0x22],
          ],
        ),
      );
      await _settle();

      expect(connector.channels.single.unreadCount, 1);
      expect(
        connector.getLoadedChannelMessages(connector.channels.single),
        hasLength(1),
      );
    });
  });

  group('what only looks like a copy', () {
    test('the same text under a packet timestamp outside the window is a '
        'message of its own', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);

      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp + 31,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();

      final messages = connector.getLoadedChannelMessages(
        connector.channels.single,
      );
      expect(messages, hasLength(2));
      expect(messages.map((message) => message.repeatCount), [0, 0]);
    });

    test('the same text a few seconds later is a message of its own: a bot '
        'answering twice', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);
      for (final seconds in [_timestamp, _timestamp + 5]) {
        connector.handleFrameForTest(
          _channelMessageFrame(
            channelIndex: 0,
            timestampSeconds: seconds,
            senderName: 'PingBot',
            text: 'pong 12 dB',
          ),
        );
        await _settle();
      }
      final messages = connector.getLoadedChannelMessages(
        connector.channels.single,
      );
      expect(messages, hasLength(2));
      expect(messages.map((message) => message.repeatCount), [0, 0]);
    });

    test('the same packet text in two channels stays two messages', () async {
      final other = _psk(2);
      expect(_channelHash(other), isNot(_channelHash(psk)));
      final connector = await _connectorWithChannels([
        (0, 'One', psk),
        (1, 'Two', other),
      ]);

      for (final key in [psk, other]) {
        connector.handleFrameForTest(
          _rxLogTextFrame(
            psk: key,
            timestampSeconds: _timestamp,
            senderName: 'Alice',
            text: 'hello',
          ),
        );
      }
      await _settle();

      final channels = connector.channels;
      for (final channel in channels) {
        final messages = connector.getLoadedChannelMessages(channel);
        expect(messages, hasLength(1), reason: 'channel ${channel.index}');
        expect(messages.single.repeatCount, 0);
        expect(messages.single.channelIndex, channel.index);
      }
    });
  });

  group('reactions', () {
    test('an alias reaction writes one raw frame and its echoes add no reaction', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);
      final channel = connector.channels.single;
      const alias = 'Channel alias';
      connector.handleFrameForTest([respCodeDeviceInfo, 13, 0, 0]);
      await connector.setChannelSenderName(channel.index, alias);
      expect(connector.selfName, 'Copy test');
      expect(connector.channelSendName(channel.index), alias);

      final original = ChannelMessage(
        channelIndex: channel.index,
        senderName: 'Alice',
        text: 'hello',
        timestamp: DateTime.fromMillisecondsSinceEpoch(_timestamp * 1000),
        receivedAt: DateTime.now(),
        isOutgoing: false,
        status: ChannelMessageStatus.sent,
      );
      connector.setChannelMessagesForTest(channel.index, [original]);
      final emoji = ReactionHelper.reactionEmojis.first;
      final reaction = ReactionHelper.encodeReaction(
        original.computeReactionHash(),
        ReactionHelper.emojiToIndex(emoji)!,
      );

      final writes = <Uint8List>[];
      connector.setFrameWriterForTest((frame) async {
        writes.add(Uint8List.fromList(frame));
        connector.handleFrameForTest([respCodeOk]);
      });
      connector.readyToSend = true;
      await connector.sendChannelMessage(channel, reaction);
      final optimistic = connector.getLoadedChannelMessages(channel).single;
      expect(writes.map((frame) => frame.first), [
        cmdSetFloodScope,
        cmdSendRawPacket,
        cmdSetFloodScope,
      ]);

      final sent = writes[1];
      expect(sent[2], (_groupTextPayloadType << 2) | _routeFlood);
      expect(sent[3] & 0x3f, 0);
      // Feed the exact outgoing payload back through the radio RX-log parser
      // with two different relay paths, as it would arrive from the mesh.
      for (final hop in [0x22, 0x33]) {
        connector.handleFrameForTest([
          pushCodeLogRxData,
          32,
          -70 & 0xff,
          sent[2],
          sent[3] | 1,
          hop,
          ...sent.skip(4),
        ]);
      }
      await _settle();

      expect(connector.heardChannelReactionCopiesDropped, 1);
      expect(optimistic.reactions[emoji], [alias]);
      expect(
        connector.getLoadedChannelMessages(channel).single.reactions[emoji],
        [alias],
      );
      final history = ChannelMessageStore()
        ..setPublicKeyHex = connector.selfPublicKeyHex
        ..registerChannel(channel);
      final stored = (await history.loadChannelMessages(channel.index)).single;
      expect(stored.reactions[emoji], [alias]);
      expect(writes, hasLength(3));
    });

    test('a reaction applies once however many copies arrive, and is never '
        'a message', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();

      final emoji = ReactionHelper.reactionEmojis.first;
      final reaction = ReactionHelper.encodeReaction(
        ReactionHelper.computeReactionHash(_timestamp, 'Alice', 'hello'),
        ReactionHelper.emojiToIndex(emoji)!,
      );
      // Spaced as relays space them: the receive path marks a reaction as
      // processed only after its history write, so copies inside that write
      // are a race of their own, outside what this pins.
      for (final hops in const <List<List<int>>>[
        [],
        [
          [0x22],
        ],
        [
          [0x33],
        ],
      ]) {
        connector.handleFrameForTest(
          _rxLogTextFrame(
            psk: psk,
            timestampSeconds: _timestamp + 20,
            senderName: 'Bob',
            text: reaction,
            hops: hops,
          ),
        );
        await _settle();
      }

      final messages = connector.getLoadedChannelMessages(
        connector.channels.single,
      );
      expect(messages, hasLength(1));
      expect(messages.single.text, 'hello');
      expect(messages.single.reactions[emoji], hasLength(1));
      expect(connector.channels.single.unreadCount, 1);
    });
  });

  // The short path: a copy of a packet heard before is folded into its
  // message by the heard map, before decoding, verification and the rest of
  // the receive path. Observable through the connector's counters, the
  // contact's last-message time and what a copy of a reply keeps.
  group('the short path', () {
    test('the second and every later copy of a packet fold in without the '
        'receive path', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      expect(connector.heardChannelCopiesMerged, 0);

      connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      expect(connector.heardChannelCopiesMerged, 1);

      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
          hops: const [
            [0x22],
          ],
          snr: 2.5,
          rssi: -101,
        ),
      );
      await _settle();
      expect(connector.heardChannelCopiesMerged, 2);

      final message = connector
          .getLoadedChannelMessages(connector.channels.single)
          .single;
      expect(message.repeatCount, 2);
      expect(message.pathBytes, [0x22]);
      expect(message.pathObservations, hasLength(2));
      expect(message.snr, 2.5);
      expect(message.rssi, -101);
    });

    test('a copy heard while the first copy is still being processed waits '
        'for it and folds in', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);

      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();

      final messages = connector.getLoadedChannelMessages(
        connector.channels.single,
      );
      expect(messages, hasLength(1));
      expect(messages.single.repeatCount, 1);
      expect(connector.heardChannelCopiesMerged, 1);
    });

    test('a copy of a reply keeps the text and the target the first copy '
        'resolved', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Bob',
          text: 'hello world',
        ),
      );
      await _settle();
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp + 5,
          senderName: 'Alice',
          text: '@[Bob] >hello\nnice',
        ),
      );
      await _settle();
      final channel = connector.channels.single;
      final reply = connector
          .getLoadedChannelMessages(channel)
          .firstWhere((message) => message.senderName == 'Alice');
      expect(reply.replyToSenderName, 'Bob');
      final textBefore = reply.text;

      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp + 5,
          senderName: 'Alice',
          text: '@[Bob] >hello\nnice',
          hops: const [
            [0x22],
          ],
        ),
      );
      await _settle();

      final messages = connector.getLoadedChannelMessages(channel);
      expect(messages, hasLength(2));
      final replyAfter = messages.firstWhere(
        (message) => message.senderName == 'Alice',
      );
      expect(replyAfter.text, textBefore);
      expect(replyAfter.replyToSenderName, 'Bob');
      expect(replyAfter.repeatCount, 1);
      expect(connector.heardChannelCopiesMerged, 1);
    });

    test('copies of an applied reaction are dropped before the receive path',
        () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      final emoji = ReactionHelper.reactionEmojis.first;
      final reaction = ReactionHelper.encodeReaction(
        ReactionHelper.computeReactionHash(_timestamp, 'Alice', 'hello'),
        ReactionHelper.emojiToIndex(emoji)!,
      );

      // Back to back: the copies wait for the first copy's outcome.
      for (final hops in const <List<List<int>>>[
        [],
        [
          [0x22],
        ],
        [
          [0x33],
        ],
      ]) {
        connector.handleFrameForTest(
          _rxLogTextFrame(
            psk: psk,
            timestampSeconds: _timestamp + 20,
            senderName: 'Bob',
            text: reaction,
            hops: hops,
          ),
        );
      }
      await _settle();

      final messages = connector.getLoadedChannelMessages(
        connector.channels.single,
      );
      expect(messages, hasLength(1));
      expect(messages.single.reactions[emoji], hasLength(1));
      expect(connector.heardChannelReactionCopiesDropped, 2);
      expect(connector.heardChannelCopiesMerged, 0);
    });

    test('a contact\'s last message time is the first copy\'s', () async {
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);
      connector.handleFrameForTest(_contactFrame(_key(0x33), 'Alice'));
      await _settle();
      expect(connector.contacts.map((contact) => contact.name).toList(), [
        'Alice',
      ]);

      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      final first = connector.contacts.single.lastMessageAt;

      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
          hops: const [
            [0x22],
          ],
        ),
      );
      await _settle();
      connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();

      expect(connector.contacts.single.lastMessageAt, first);
      expect(connector.heardChannelCopiesMerged, 2);
    });

    test('a channel the do-not-filter setting lists keeps the whole path',
        () async {
      final settings = AppSettingsService();
      await settings.updateSettings(
        settings.settings.copyWith(
          notificationsEnabled: false,
          notifyOnNewChannelMessage: false,
          doNotFilterMessagesOnChannels: 'Test',
        ),
      );
      final connector = await _connectorWithChannels([(0, 'Test', psk)]);
      connector.attachAppSettingsServiceForTest(settings);

      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _settle();
      connector.handleFrameForTest(
        _rxLogTextFrame(
          psk: psk,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
          hops: const [
            [0x22],
          ],
        ),
      );
      await _settle();

      final messages = connector.getLoadedChannelMessages(
        connector.channels.single,
      );
      expect(messages, hasLength(1));
      expect(messages.single.repeatCount, 2);
      expect(connector.heardChannelCopiesMerged, 0);
    });
  });
}
