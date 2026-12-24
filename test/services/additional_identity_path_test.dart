import 'dart:typed_data';

import 'package:convert/convert.dart';
import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/additional_identity_text_packet.dart';
import 'package:meshcore_open/helpers/channel_echo_recovery.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/models/path_selection.dart';
import 'package:meshcore_open/services/additional_identity_inbox.dart';
import 'package:meshcore_open/services/additional_identity_vault.dart';
import 'package:pointycastle/export.dart' show AESEngine, ECBBlockCipher, KeyParameter;

import '../support/history_test_environment.dart';

// Reproducible, synthetic identities. No user keys or node captures are used.
Future<AdditionalIdentityEntry> _identity(int number) async {
  for (var attempt = 0; attempt < 32; attempt++) {
    final seed = [for (var index = 0; index < 32; index++)
      (number * 37 + attempt * 11 + index) & 255];
    final expanded = Uint8List.fromList(crypto.sha512.convert(seed).bytes);
    expanded[0] &= 248;
    expanded[31] = (expanded[31] & 63) | 64;
    try {
      return await AdditionalIdentityEntry.parse('Fixture $number', hex.encode(expanded));
    } on FormatException catch (error) {
      if (error.message != 'Reserved MeshCore public key prefix') rethrow;
    } finally {
      expanded.fillRange(0, expanded.length, 0);
    }
  }
  throw StateError('No usable synthetic fixture identity');
}

Contact _contact(AdditionalIdentityEntry entry) => Contact(
  publicKey: entry.identity.publicKey, name: entry.name, type: advTypeChat,
  pathLength: -1, path: Uint8List(0), lastSeen: DateTime.utc(2026),
);

Uint8List _packet(AdditionalIdentityEntry recipient, AdditionalIdentityEntry sender,
    List<int> plaintext) {
  final secret = sender.identity.sharedSecret(recipient.identity.publicKey);
  try {
    return Uint8List.fromList([
      recipient.identity.publicKey.first, sender.identity.publicKey.first,
      ...ChannelEchoRecovery.encryptedPayloadFor(secret, Uint8List.fromList(plaintext)),
    ]);
  } finally {
    secret.fillRange(0, secret.length, 0);
  }
}

Uint8List? _decrypt(Uint8List secret, Uint8List encrypted) {
  if (encrypted.length < 18 || (encrypted.length - 2) % 16 != 0) return null;
  final ciphertext = Uint8List.sublistView(encrypted, 2);
  final mac = crypto.Hmac(crypto.sha256, secret).convert(ciphertext).bytes;
  if (mac[0] != encrypted[0] || mac[1] != encrypted[1]) return null;
  final cipher = ECBBlockCipher(AESEngine())
    ..init(false, KeyParameter(Uint8List.sublistView(secret, 0, 16)));
  final plain = Uint8List(ciphertext.length);
  for (var offset = 0; offset < ciphertext.length; offset += 16) {
    cipher.processBlock(ciphertext, offset, plain, offset);
  }
  return plain;
}

const _plainPath = [0x42, 0x11, 0x12, 0x21, 0x22, 0xff, 9, 8, 7, 6];
const _primary = '3131313131313131313131313131313131313131313131313131313131313131';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final environment = HistoryTestEnvironment();
  late AdditionalIdentityEntry recipient;
  late AdditionalIdentityEntry sender;
  late AdditionalIdentityInbox inbox;
  late Contact peer;

  setUpAll(() async {
    recipient = await _identity(1);
    sender = await _identity(2);
    peer = _contact(sender);
  });
  setUp(() async {
    await environment.setUp();
    inbox = AdditionalIdentityInbox()..unlock([recipient]);
  });
  tearDown(() async {
    inbox.dispose();
    await Future<void>.delayed(Duration.zero);
    await environment.tearDown();
  });

  ({Contact peer, Uint8List path, int width})? accept(Uint8List packet, {
    List<Contact>? contacts, String primary = _primary,
    bool Function()? current,
    Uint8List? Function(Uint8List, Uint8List)? decrypt,
  }) => inbox.acceptPath(
    packet, decrypt ?? _decrypt, primaryKey: primary,
    contacts: () => contacts ?? [peer], isCurrent: current ?? () => true,
  );

  test('standalone PATH learns a verified route with no pending message', () async {
    final packet = _packet(recipient, sender, _plainPath);
    final route = accept(packet);
    expect(route?.peer.publicKeyHex, peer.publicKeyHex);
    expect(route?.path, [0x11, 0x12, 0x21, 0x22]);
    expect(route?.width, 2);
    expect(await inbox.messages(recipient.identity.publicKeyHex, peer.publicKeyHex), isEmpty);
    expect(packet, _packet(recipient, sender, _plainPath));
  });

  test('zero-hop and three-byte paths are supported', () {
    for (final (plaintext, path, width) in [
      ([0, 0xff, 9, 8, 7, 6], <int>[], 1),
      ([0x81, 0x11, 0x12, 0x13, 0xff, 9, 8, 7, 6], [0x11, 0x12, 0x13], 3),
    ]) {
      final route = accept(_packet(recipient, sender, plaintext));
      expect(route?.path, path);
      expect(route?.width, width);
    }
  });

  test('unknown peers, the primary identity and a locked inbox are ignored', () {
    final packet = _packet(recipient, sender, _plainPath);
    expect(accept(packet, contacts: []), isNull);
    expect(accept(packet, primary: recipient.identity.publicKeyHex), isNull);
    inbox.unlock([]);
    expect(accept(packet), isNull);
  });

  test('failed verification and ambiguous recipient matches cannot change routes', () {
    final packet = _packet(recipient, sender, _plainPath);
    expect(accept(packet, decrypt: (_, _) => null), isNull);
    final corrupted = Uint8List.fromList(packet)..[2] ^= 1;
    expect(accept(corrupted), isNull);
    inbox.unlock([recipient, recipient]);
    expect(accept(packet), isNull);
  });

  test('a radio-session change during decoding discards the result', () {
    var current = true;
    final packet = _packet(recipient, sender, _plainPath);
    expect(accept(packet, current: () => current, decrypt: (secret, encrypted) {
      final result = _decrypt(secret, encrypted);
      current = false;
      return result;
    }), isNull);
  });

  test('relocking identities during decoding discards the result', () {
    final packet = _packet(recipient, sender, _plainPath);
    expect(accept(packet, decrypt: (secret, encrypted) {
      final result = _decrypt(secret, encrypted);
      inbox.unlock([]);
      return result;
    }), isNull);
  });

  test('invalid PATH layouts and other extras are not standalone route returns', () {
    for (final plaintext in [
      <int>[],
      [0xc1, 0, 0, 0, 0, 0xff, 9, 8, 7, 6],
      [0xbf, ...List.filled(189, 0), 0xff, 9, 8, 7, 6],
      [0x42, 0x11],
      [0, 0xff, 9, 8, 7],
      [0, 3, 0x78, 0x56, 0x34, 0x12],
      [0, 1, 9, 8, 7, 6],
    ]) {
      expect(AdditionalIdentityTextPacket.standalonePath(
        Uint8List.fromList(plaintext),
      ), isNull);
    }
  });

  test('standalone PATH does not deliver a pending send; PATH with its ACK still does', () async {
    final hash = await inbox.send(
      identityKey: recipient.identity.publicKeyHex, peer: peer, text: 'Synthetic message',
      requestedAt: DateTime.utc(2026, 1, 1),
      route: const PathSelection(pathBytes: [], hopCount: -1, useFlood: true),
      pathHashWidth: 2, region: '', encode: (_, _) => 'Synthetic message',
      cyr2Lat: false, estimateAirtime: (_) => null, isCurrent: () => true,
      write: (_, _) async {},
    );
    expect(accept(_packet(recipient, sender, _plainPath)), isNotNull);
    expect((await inbox.messages(recipient.identity.publicKeyHex, peer.publicKeyHex))
        .single.status, MessageStatus.sent);
    final ack = ByteData(4)..setUint32(0, hash, Endian.little);
    final returned = accept(_packet(recipient, sender, [
      0x42, 0x11, 0x12, 0x21, 0x22, payloadTypeACK, ...ack.buffer.asUint8List(),
    ]));
    expect(returned?.path, [0x11, 0x12, 0x21, 0x22]);
    for (var attempt = 0; attempt < 20; attempt++) {
      final rows = await inbox.messages(recipient.identity.publicKeyHex, peer.publicKeyHex);
      if (rows.single.status == MessageStatus.delivered) break;
      await Future<void>.delayed(Duration.zero);
    }
    expect((await inbox.messages(recipient.identity.publicKeyHex, peer.publicKeyHex))
        .single.status, MessageStatus.delivered);
  });
}
