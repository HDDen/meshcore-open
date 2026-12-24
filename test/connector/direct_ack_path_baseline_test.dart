import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/helpers/additional_identity_text_packet.dart';
import 'package:meshcore_open/helpers/direct_echo_recovery.dart';
import 'package:meshcore_open/models/path_selection.dart';
import 'package:meshcore_open/services/additional_identity_inbox.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Fixed synthetic wire corpus, written independently of the app builders.
// ACK=3, PATH=8, MULTIPART=10; route=2 direct, 1 flood, 0 scoped flood.
const _ack4 = [0x78, 0x56, 0x34, 0x12];
const _ack6 = [..._ack4, 4, 0xa5];
const _route = [0x11, 0x12, 0x21, 0x22];
const _directAck = [0x0e, 0x42, ..._route, ..._ack6];
const _floodAck = [0x0d, 0x40, ..._ack6];
const _scopedAck = [0x0c, 0x34, 0x12, 0, 0, 0x40, ..._ack6];
const _multipartAck = [0x2a, 0x42, ..._route, 0x13, ..._ack6];
const _pathWithAck = [0x42, ..._route, 3, ..._ack6, 0, 0, 0, 0];
const _pathWithoutAck = [0x42, ..._route, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];

class _AckInbox extends AdditionalIdentityInbox {
  final acks = <int>[];

  @override
  void acceptAck(int hash) => acks.add(hash);
}

Future<void> _receive(MeshCoreConnector connector, List<int> packet) async {
  // PUSH_CODE_LOG_RX_DATA, SNR x4, RSSI, complete radio packet.
  await connector.handleFrameForTest(Uint8List.fromList([0x88, 12, 0x9c, ...packet]));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  group('unchanged ACK wire baseline', () {
    test('direct, flood and scoped builders retain exact bytes', () {
      final ack = Uint8List.fromList(_ack6);
      expect(DirectEchoRecovery.buildAckPacket(
        ack: ack,
        route: const PathSelection(pathBytes: _route, hopCount: 2, useFlood: false),
        pathHashWidth: 2,
      ), _directAck);
      const flood = PathSelection(pathBytes: [], hopCount: -1, useFlood: true);
      expect(DirectEchoRecovery.buildAckPacket(
        ack: ack, route: flood, pathHashWidth: 2,
      ), _floodAck);
      expect(DirectEchoRecovery.buildAckPacket(
        ack: ack, route: flood, pathHashWidth: 2, transportCode: 0x1234,
      ), _scopedAck);
      expect(DirectEchoRecovery.buildSendRawPacketFrame(
        Uint8List.fromList(_directAck),
      ), [0x41, 0, ..._directAck]);
    });

    for (final (label, packet) in [
      ('four-byte direct ACK', [0x0e, 0, ..._ack4]),
      ('six-byte direct ACK', _directAck),
      ('flood ACK', _floodAck),
      ('scoped flood ACK', _scopedAck),
    ]) {
      test('$label reaches the identity inbox with its original hash', () async {
        final inbox = _AckInbox();
        final connector = MeshCoreConnector(additionalIdentityInbox: inbox);
        addTearDown(connector.dispose);
        await _receive(connector, packet);
        expect(inbox.acks, [0x12345678]);
      });
    }

    test('MULTIPART ACK reaches the identity inbox with its original hash', () async {
      final inbox = _AckInbox();
      final connector = MeshCoreConnector(additionalIdentityInbox: inbox);
      addTearDown(connector.dispose);
      await _receive(connector, _multipartAck);
      expect(inbox.acks, [0x12345678]);
    });

    test('scoped MULTIPART ACK reaches the same RX handler', () async {
      final inbox = _AckInbox();
      final connector = MeshCoreConnector(additionalIdentityInbox: inbox);
      addTearDown(connector.dispose);
      await _receive(connector, [0x28, 0x34, 0x12, 0, 0, 0x40, 0x13, ..._ack6]);
      expect(inbox.acks, [0x12345678]);
    });

    test('truncated and unsupported-version ACKs do not confirm a send', () async {
      final inbox = _AckInbox();
      final connector = MeshCoreConnector(additionalIdentityInbox: inbox);
      addTearDown(connector.dispose);
      await _receive(connector, [0x0e, 0, 0x78, 0x56, 0x34]);
      await _receive(connector, [0x4e, 0, ..._ack6]);
      await _receive(connector, [0x2a, 0, 0x13, 0x78, 0x56, 0x34]);
      await _receive(connector, [0x2a, 0, 0x12, ..._ack6]);
      await _receive(connector, [0x6a, 0, 0x13, ..._ack6]);
      expect(inbox.acks, isEmpty);
    });
  });

  group('unchanged PATH and text parsing baseline', () {
    test('PATH with ACK retains its hash for zero, two and three-byte paths', () {
      for (final plaintext in [
        [0, 3, ..._ack4],
        _pathWithAck,
        [0x81, 0x11, 0x12, 0x13, 3, ..._ack6, 0, 0, 0, 0, 0],
      ]) {
        expect(AdditionalIdentityTextPacket.pathAckHash(
          Uint8List.fromList(plaintext),
        ), 0x12345678);
      }
    });

    test('standalone PATH has no ACK; invalid paths cannot produce one', () {
      for (final plaintext in [
        _pathWithoutAck,
        <int>[],
        [0xc1, 0, 0, 0, 0, 3, ..._ack4],
        [0x42, 0x11, 0x12],
        [0, 3, 0x78, 0x56, 0x34],
      ]) {
        expect(AdditionalIdentityTextPacket.pathAckHash(
          Uint8List.fromList(plaintext),
        ), isNull);
      }
    });

    test('no pending send means current PATH handler does not try decryption', () {
      final inbox = AdditionalIdentityInbox();
      addTearDown(inbox.dispose);
      var decryptions = 0;
      final result = inbox.acceptPathAck(Uint8List(20), (secret, encrypted) {
        decryptions++;
        return Uint8List.fromList(_pathWithoutAck);
      });
      expect(result, isNull);
      expect(decryptions, 0);
    });

    test('text and trailing-byte acceptance stay unchanged by this task', () {
      final plain = DirectEchoRecovery.parsePlaintext(
        Uint8List.fromList([1, 0, 0, 0, 0, 0x41, 0, 0x7f, 0x55]),
      );
      expect(plain?.textBytes, [0x41]);
      expect(plain?.timestamp, 1);
    });
  });
}
