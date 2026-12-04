import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/signed_advert_fixture.dart';

// Invariants of what the RX log feeds into the two repeater lists behind the
// SNR indicators and the routing sheet, and of what an overheard advert does
// to a stored contact. Pinned before the notifications around them change:
// the data must keep arriving whichever signal carries it to the widgets.

Uint8List _key(int first) => Uint8List.fromList(
  List<int>.generate(32, (i) => i == 0 ? first : (i * 7 + first) & 0xFF),
);

Uint8List _contactFrame(
  int code,
  Uint8List key,
  String name, {
  int type = advTypeChat,
}) {
  final data = ByteData(1 + 32 + 3 + 64 + 32 + 4 + 12);
  final bytes = data.buffer.asUint8List();
  bytes[0] = code;
  bytes.setRange(1, 33, key);
  bytes[33] = type;
  bytes[35] = 0xFF; // path unknown
  bytes.setRange(100, 100 + name.length, name.codeUnits);
  data.setUint32(132, 1700000000, Endian.little);
  return bytes;
}

/// `PUSH_CODE_LOG_RX_DATA` as the companion writes it: the SNR and RSSI
/// bytes, the packet header (route type in the low two bits, payload type
/// above it), the packed path byte (hash width in the top two bits, hop count
/// below), the hops and the payload. A flood route carries no transport bytes.
Uint8List _rxLogFrame({
  required int payloadType,
  required List<List<int>> hops,
  required List<int> payload,
  int hashWidth = 1,
  double snr = 10,
}) {
  final pathLenRaw = hops.isEmpty ? 0 : (((hashWidth - 1) << 6) | hops.length);
  return Uint8List.fromList([
    pushCodeLogRxData,
    (snr * 4).round(),
    (-60) & 0xFF,
    (payloadType << 2) | 0x01,
    pathLenRaw,
    for (final hop in hops) ...hop,
    ...payload,
  ]);
}

Future<Uint8List> _advert(
  SimpleKeyPair keys, {
  required int timestamp,
  int type = advTypeRepeater,
  required String name,
}) async {
  final key = await keys.extractPublicKey();
  return signAdvertFixture(
    Uint8List.fromList([
      ...key.bytes,
      timestamp & 0xFF,
      (timestamp >> 8) & 0xFF,
      (timestamp >> 16) & 0xFF,
      (timestamp >> 24) & 0xFF,
      ...List<int>.filled(64, 0),
      type | 0x80,
      ...name.codeUnits,
      0,
    ]),
    keys,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
  final tempDir = Directory.systemTemp.createTempSync('mco_repeater_activity_');

  late SimpleKeyPair repeaterKeys;
  late SimpleKeyPair chatKeys;
  late Uint8List repeaterKey;
  setUpAll(() async {
    final ed25519 = Ed25519();
    repeaterKeys = await ed25519.newKeyPairFromSeed(_key(0x22));
    chatKeys = await ed25519.newKeyPairFromSeed(_key(0x33));
    repeaterKey = Uint8List.fromList((await repeaterKeys.extractPublicKey()).bytes);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProvider, (_) async => tempDir.path);
  });

  tearDownAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProvider, null);
    tempDir.deleteSync(recursive: true);
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });

  tearDown(PrefsManager.reset);

  void relayedAck(
    MeshCoreConnector connector,
    List<List<int>> hops, {
    int hashWidth = 1,
    double snr = 10,
  }) {
    connector.handleFrameForTest(
      _rxLogFrame(
        payloadType: payloadTypeACK,
        hops: hops,
        hashWidth: hashWidth,
        snr: snr,
        payload: const [1, 2, 3, 4, 5, 6],
      ),
    );
  }

  group('repeater activity from the RX log', () {
    test('a directly heard packet records no repeater', () {
      final connector = MeshCoreConnector();
      relayedAck(connector, const []);
      expect(connector.activeRepeaters, isEmpty);
    });

    test('a relayed packet records its last hop with the reading', () {
      final connector = MeshCoreConnector();
      relayedAck(connector, const [
        [0x11],
        [0x22],
      ], snr: 7.5);

      final entry = connector.activeRepeaters.single;
      expect(entry.pubkeyPrefix, [0x22]);
      expect(entry.pathHashWidth, 1);
      expect(entry.snr, 7.5);
      expect(entry.contactKeyHex, isNull);
    });

    test('the same hop again updates the entry in place', () {
      final connector = MeshCoreConnector();
      relayedAck(connector, const [
        [0x22],
      ], snr: 7.5);
      relayedAck(connector, const [
        [0x11],
        [0x22],
      ], snr: 3);

      final entry = connector.activeRepeaters.single;
      expect(entry.pubkeyPrefix, [0x22]);
      expect(entry.snr, 3);
    });

    test('two-byte hashes keep the last two bytes as the hop', () {
      final connector = MeshCoreConnector();
      relayedAck(connector, const [
        [0x11, 0x12],
        [0x22, 0x23],
      ], hashWidth: 2);

      final entry = connector.activeRepeaters.single;
      expect(entry.pubkeyPrefix, [0x22, 0x23]);
      expect(entry.pathHashWidth, 2);
    });

    test('the hop is attributed to the one repeater contact sharing its prefix',
        () {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(
        _contactFrame(respCodeContact, _key(0x22), 'Rep', type: advTypeRepeater),
      );
      connector.handleFrameForTest(
        _contactFrame(respCodeContact, _key(0x33), 'Bob'),
      );
      connector.handleFrameForTest(
        _contactFrame(respCodeContact, _key(0x44), 'RepA', type: advTypeRepeater),
      );
      connector.handleFrameForTest(
        _contactFrame(
          respCodeContact,
          Uint8List.fromList([0x44, ..._key(0x45).sublist(1)]),
          'RepB',
          type: advTypeRepeater,
        ),
      );
      final rep = connector.contacts.firstWhere((c) => c.name == 'Rep');

      relayedAck(connector, const [
        [0x22],
      ]);
      relayedAck(connector, const [
        [0x33],
      ]);
      relayedAck(connector, const [
        [0x44],
      ]);

      final byPrefix = {
        for (final r in connector.activeRepeaters) r.pubkeyPrefix.first: r,
      };
      expect(byPrefix[0x22]?.contactKeyHex, rep.publicKeyHex);
      // A chat contact is never a relay, and two repeaters sharing the prefix
      // leave it unattributed.
      expect(byPrefix[0x33]?.contactKeyHex, isNull);
      expect(byPrefix[0x44]?.contactKeyHex, isNull);
    });

    test('activity is capped at ten repeaters', () {
      final connector = MeshCoreConnector();
      for (var hop = 1; hop <= 11; hop++) {
        relayedAck(connector, [
          [hop],
        ]);
      }
      expect(connector.activeRepeaters.length, 10);
      expect(
        connector.activeRepeaters.map((r) => r.pubkeyPrefix.first),
        contains(11),
      );
    });

    test('relayed packets leave the contact lists alone', () {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(
        _contactFrame(respCodeContact, _key(0x22), 'Rep', type: advTypeRepeater),
      );
      connector.handleFrameForTest(
        _contactFrame(pushCodeNewAdvert, _key(0x33), 'Bob'),
      );
      final contactsBefore = connector.contactsRevision;
      final discoveredBefore = connector.discoveredRevision;
      // The discovered list mirrors the node's contacts as active entries, so
      // it holds Rep as well as Bob here; only its shape matters below.
      final discoveredNames = connector.discoveredContacts
          .map((c) => c.name)
          .toList();
      expect(discoveredNames, contains('Bob'));

      relayedAck(connector, const [
        [0x22],
      ]);
      relayedAck(connector, const [
        [0x33],
      ]);
      relayedAck(connector, const [
        [0x22],
      ], snr: 1);

      expect(connector.contactsRevision, contactsBefore);
      expect(connector.discoveredRevision, discoveredBefore);
      expect(connector.contacts.single.name, 'Rep');
      expect(
        connector.discoveredContacts.map((c) => c.name).toList(),
        discoveredNames,
      );
    });
  });

  group('direct repeaters from adverts', () {
    const later = 1700001000;

    test('a stored repeater heard directly enters the direct repeaters and '
        'refreshes the contact', () async {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(
        _contactFrame(respCodeContact, repeaterKey, 'Rep', type: advTypeRepeater),
      );
      final rep = connector.contacts.single;

      await connector.handleFrameForTest(
        _rxLogFrame(
          payloadType: payloadTypeADVERT,
          hops: const [],
          snr: 6,
          payload: await _advert(repeaterKeys, timestamp: later, name: 'Rep'),
        ),
      );

      final direct = connector.directRepeaters.single;
      expect(direct.pubkeyPrefix, [repeaterKey.first]);
      expect(direct.contactKeyHex, rep.publicKeyHex);
      expect(direct.snr, 6);
      expect(
        connector.contacts.single.lastSeen,
        DateTime.fromMillisecondsSinceEpoch(later * 1000),
      );
    });

    test('an advert with a new name updates the stored contact and bumps the '
        'revision', () async {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(
        _contactFrame(respCodeContact, repeaterKey, 'Rep', type: advTypeRepeater),
      );
      final before = connector.contactsRevision;

      await connector.handleFrameForTest(
        _rxLogFrame(
          payloadType: payloadTypeADVERT,
          hops: const [],
          payload: await _advert(repeaterKeys, timestamp: later, name: 'Rep2'),
        ),
      );

      expect(connector.contacts.single.name, 'Rep2');
      expect(connector.contactsRevision, isNot(before));
    });

    test('a chat advert heard directly adds nothing to the direct repeaters',
        () async {
      final connector = MeshCoreConnector();
      await connector.handleFrameForTest(
        _rxLogFrame(
          payloadType: payloadTypeADVERT,
          hops: const [],
          payload: await _advert(
            chatKeys,
            timestamp: later,
            type: advTypeChat,
            name: 'Bob',
          ),
        ),
      );

      expect(connector.directRepeaters, isEmpty);
      expect(connector.discoveredContacts.map((c) => c.name), contains('Bob'));
    });

    test('a relayed advert of an unknown node records the relaying hop', () async {
      final connector = MeshCoreConnector();
      await connector.handleFrameForTest(
        _rxLogFrame(
          payloadType: payloadTypeADVERT,
          hops: const [
            [0x55],
          ],
          payload: await _advert(
            chatKeys,
            timestamp: later,
            type: advTypeChat,
            name: 'Bob',
          ),
        ),
      );

      expect(connector.directRepeaters.single.pubkeyPrefix, [0x55]);
      expect(connector.activeRepeaters.single.pubkeyPrefix, [0x55]);
    });

    test('a fresh advert of a stored contact reaches the connector listeners',
        () async {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(
        _contactFrame(respCodeContact, repeaterKey, 'Rep', type: advTypeRepeater),
      );
      await Future<void>.delayed(const Duration(milliseconds: 120));
      final before = connector.uiRevision;

      await connector.handleFrameForTest(
        _rxLogFrame(
          payloadType: payloadTypeADVERT,
          hops: const [],
          payload: await _advert(repeaterKeys, timestamp: later, name: 'Rep'),
        ),
      );
      // Notifications are coalesced into a 50 ms window.
      await Future<void>.delayed(const Duration(milliseconds: 120));

      expect(connector.uiRevision, greaterThan(before));
    });
  });

  group('contact types from signed adverts', () {
    const stamp = 1700000000;

    for (final type in [advTypeRepeater, advTypeRoom, advTypeSensor]) {
      test('same-key advert changes chat type to $type even without other changes', () async {
        final connector = MeshCoreConnector();
        addTearDown(connector.dispose);
        final frame = _contactFrame(respCodeContact, repeaterKey, 'Node');
        frame[34] = contactFlagFavorite;
        frame[35] = 0x42; // Two hops, two bytes per hash.
        frame.setRange(36, 40, [0x11, 0x22, 0x33, 0x44]);
        connector.handleFrameForTest(frame);
        final before = connector.contacts.single;
        final revision = connector.contactsRevision;
        final received = _rxLogFrame(
          payloadType: payloadTypeADVERT,
          hops: const [],
          payload: await _advert(repeaterKeys, timestamp: stamp, type: type, name: 'Node'),
        );
        await connector.handleFrameForTest(received);
        final updated = connector.contacts.single;
        expect(updated.type, type);
        expect(updated.name, before.name);
        expect(updated.publicKeyHex, before.publicKeyHex);
        expect(updated.path, before.path);
        expect(updated.pathLength, before.pathLength);
        expect(updated.pathHashWidth, before.pathHashWidth);
        expect(updated.flags, before.flags);
        expect(connector.contactsRevision, greaterThan(revision));
        expect(connector.discoveredContacts.single.type, type);
        if (type == advTypeRepeater) {
          expect(connector.directRepeaters.single.contactKeyHex, updated.publicKeyHex);
        }
        final appliedRevision = connector.contactsRevision;
        await connector.handleFrameForTest(received);
        expect(connector.contactsRevision, appliedRevision);
      });
    }

    test('a renamed repeater updates both name and type of the same key', () async {
      final connector = MeshCoreConnector();
      addTearDown(connector.dispose);
      connector.handleFrameForTest(_contactFrame(respCodeContact, repeaterKey, 'Companion'));
      await connector.handleFrameForTest(_rxLogFrame(
        payloadType: payloadTypeADVERT,
        hops: const [],
        payload: await _advert(repeaterKeys, timestamp: stamp + 1, name: 'Repeater'),
      ));
      expect(connector.contacts.single.name, 'Repeater');
      expect(connector.contacts.single.type, advTypeRepeater);
    });

    test('old advert copies cannot restore a previous type or move its clock back', () async {
      final connector = MeshCoreConnector();
      addTearDown(connector.dispose);
      connector.handleFrameForTest(_contactFrame(respCodeContact, repeaterKey, 'Node'));
      await connector.handleFrameForTest(_rxLogFrame(
        payloadType: payloadTypeADVERT,
        hops: const [],
        payload: await _advert(repeaterKeys, timestamp: stamp + 10, name: 'Node'),
      ));
      final revision = connector.contactsRevision;
      final seen = connector.contacts.single.lastSeen;
      for (var i = 0; i < 2; i++) {
        await connector.handleFrameForTest(_rxLogFrame(
          payloadType: payloadTypeADVERT,
          hops: const [],
          payload: await _advert(repeaterKeys, timestamp: stamp + 1, type: advTypeChat, name: 'Node'),
        ));
        expect(connector.contacts.single.type, advTypeRepeater);
        expect(connector.contacts.single.lastSeen, seen);
        expect(connector.contactsRevision, revision);
      }
    });

    test('distinct full keys sharing a two-byte prefix remain distinct contacts', () async {
      final connector = MeshCoreConnector();
      addTearDown(connector.dispose);
      final chatKey = Uint8List.fromList(repeaterKey);
      chatKey[2] ^= 0xff;
      connector.handleFrameForTest(_contactFrame(respCodeContact, chatKey, 'Companion'));
      final companion = connector.contacts.single;
      await connector.handleFrameForTest(_rxLogFrame(
        payloadType: payloadTypeADVERT,
        hops: const [],
        payload: await _advert(repeaterKeys, timestamp: stamp + 1, name: 'Repeater'),
      ));
      expect(connector.contacts.single.publicKeyHex, companion.publicKeyHex);
      expect(connector.contacts.single.name, 'Companion');
      expect(connector.contacts.single.type, advTypeChat);
      final found = connector.discoveredContacts.singleWhere((c) => c.publicKeyHex != companion.publicKeyHex);
      expect(found.type, advTypeRepeater);
      expect(found.publicKeyPrefixHex(2), companion.publicKeyPrefixHex(2));
      connector.handleFrameForTest(_contactFrame(respCodeContact, repeaterKey, 'Repeater', type: advTypeRepeater));
      expect(connector.contacts, hasLength(2));
      expect(connector.contacts.singleWhere((c) => c.publicKeyHex == companion.publicKeyHex).type, advTypeChat);
    });

    test('an invalid signature cannot change a stored contact type', () async {
      final connector = MeshCoreConnector();
      addTearDown(connector.dispose);
      connector.handleFrameForTest(_contactFrame(respCodeContact, repeaterKey, 'Node'));
      final payload = await _advert(repeaterKeys, timestamp: stamp + 1, name: 'Node');
      payload[36] ^= 1;
      await connector.handleFrameForTest(_rxLogFrame(payloadType: payloadTypeADVERT, hops: const [], payload: payload));
      expect(connector.contacts.single.type, advTypeChat);
    });
  });

  group('what a relay no longer does', () {
    const later = 1700001000;

    test('a relayed packet bumps the repeater notifier, not the connector',
        () async {
      final connector = MeshCoreConnector();
      await Future<void>.delayed(const Duration(milliseconds: 120));
      final revisionBefore = connector.uiRevision;
      final activityBefore = connector.repeaterActivity.value;

      relayedAck(connector, const [
        [0x22],
      ]);
      await Future<void>.delayed(const Duration(milliseconds: 120));

      expect(connector.repeaterActivity.value, greaterThan(activityBefore));
      expect(connector.uiRevision, revisionBefore);
      expect(connector.activeRepeaters.single.pubkeyPrefix, [0x22]);
    });

    test('a copy of an advert already applied leaves the contact, its '
        'revision and the listeners alone', () async {
      final connector = MeshCoreConnector();
      connector.handleFrameForTest(
        _contactFrame(respCodeContact, repeaterKey, 'Rep', type: advTypeRepeater),
      );
      final advert = _rxLogFrame(
        payloadType: payloadTypeADVERT,
        hops: const [],
        snr: 6,
        payload: await _advert(repeaterKeys, timestamp: later, name: 'Rep'),
      );
      await connector.handleFrameForTest(advert);
      await Future<void>.delayed(const Duration(milliseconds: 120));
      final contactsBefore = connector.contactsRevision;
      final revisionBefore = connector.uiRevision;
      final activityBefore = connector.repeaterActivity.value;
      final contactBefore = connector.contacts.single;

      await connector.handleFrameForTest(advert);
      await Future<void>.delayed(const Duration(milliseconds: 120));

      expect(connector.contactsRevision, contactsBefore);
      expect(identical(connector.contacts.single, contactBefore), isTrue);
      expect(connector.uiRevision, revisionBefore);
      // The reading itself still lands in the direct repeaters.
      expect(connector.repeaterActivity.value, greaterThan(activityBefore));
      expect(connector.directRepeaters.single.snr, 6);
    });

    test('a chat advert heard directly touches no repeater list', () async {
      final connector = MeshCoreConnector();
      final activityBefore = connector.repeaterActivity.value;

      await connector.handleFrameForTest(
        _rxLogFrame(
          payloadType: payloadTypeADVERT,
          hops: const [],
          payload: await _advert(
            chatKeys,
            timestamp: later,
            type: advTypeChat,
            name: 'Bob',
          ),
        ),
      );

      expect(connector.repeaterActivity.value, activityBefore);
      expect(connector.directRepeaters, isEmpty);
      expect(connector.activeRepeaters, isEmpty);
    });
  });
}
