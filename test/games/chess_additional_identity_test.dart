import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/games/chess/chess_direct.dart';
import 'package:meshcore_open/games/chess/chess_game.dart';
import 'package:meshcore_open/games/chess/chess_link.dart';
import 'package:meshcore_open/games/chess/chess_packets.dart';
import 'package:meshcore_open/games/chess/chess_service.dart';
import 'package:meshcore_open/games/chess/chess_store.dart';
import 'package:meshcore_open/helpers/direct_echo_recovery.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/services/additional_identity_inbox.dart';
import 'package:meshcore_open/services/additional_identity_vault.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/utils/keys.dart';

class _Inbox extends AdditionalIdentityInbox {
  final events = StreamController<AdditionalIdentityReceipt>.broadcast();
  @override
  Stream<AdditionalIdentityReceipt> get receipts => events.stream;
  @override
  void dispose() { unawaited(events.close()); super.dispose(); }
}

class _Radio extends MeshCoreConnector {
  _Radio(this.label, this.keyByte, this.inbox) : super(additionalIdentityInbox: inbox);
  final String label;
  int keyByte;
  final _Inbox inbox;
  late _Radio peer;
  String? recipientIdentity;
  void changed() => notifyListeners();
  final frames = StreamController<Uint8List>.broadcast(sync: true);
  final usedKeys = <String>[];
  Uint8List get key => Uint8List.fromList(List.filled(32, keyByte));
  Contact contact(Uint8List key, String name) => Contact(publicKey: key, name: name,
    type: advTypeChat, pathLength: -1, path: Uint8List(0), lastSeen: DateTime.utc(2026));
  @override
  String get storageKeyHex => pubKeyToHex(key);
  @override
  String get selfName => label;
  @override
  bool get isConnected => true;
  @override
  bool get isSessionReady => true;
  @override
  bool get supportsRawPacketSend => true;
  @override
  List<Contact> get contacts => [
    contact(peer.key, peer.label),
    for (final entry in peer.inbox.entries) contact(entry.identity.publicKey, entry.name),
  ];
  @override
  Stream<Uint8List> get receivedFrames => frames.stream;
  @override
  Future<int> sendAdditionalIdentityMessage(String identityKey, Contact peerContact,
      String text, {bool preserveChessText = false}) async {
    expect(preserveChessText, isTrue);
    final entry = inbox.entryFor(identityKey);
    if (entry == null) throw StateError('Locked identity');
    usedKeys.add(identityKey);
    peer.frames.add(Uint8List.fromList([
      respCodeContactMsgRecvV3, 0, 0, 0, ...entry.identity.publicKey.take(6),
      255, txtTypePlain, 0, 0, 0, 0, ...utf8.encode(text), 0,
    ]));
    return 1;
  }
  @override
  Future<bool> sendChessDirect(Contact peerContact, String text) async {
    final target = recipientIdentity!;
    final bytes = Uint8List.fromList([1, 0, 0, 0, 0, ...utf8.encode(text)]);
    peer.inbox.events.add((
      contact: contact(key, label), recipientKey: target,
      plaintext: DirectEchoPlaintext(bytes: bytes, timestamp: 1, flags: 0,
        textLength: bytes.length - 5),
      isCurrent: () => peer.inbox.entryFor(target) != null,
      roomRecipientKey: null,
    ));
    return true;
  }
}

Future<void> _drain() async {
  for (var i = 0; i < 12; i++) { await Future<void>.delayed(Duration.zero); }
}

// The generic Ed25519 generator also produces keys reserved by MeshCore.
Future<MCKeyPair> _usableKeyPair({Future<MCKeyPair> Function()? generate}) async {
  final next = generate ?? generateKeyPair;
  for (var attempt = 0; attempt < 64; attempt++) {
    final pair = await next();
    if (pair.public.first != 0 && pair.public.first != 0xff) {
      return pair;
    }
  }
  throw StateError('Could not generate a non-reserved test identity');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset(); await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  test('test identities reject reserved prefixes before import', () async {
    final prefixes = [0, 0xff, 0x31].iterator;
    var attempts = 0;
    final pair = await _usableKeyPair(generate: () async {
      attempts++;
      expect(prefixes.moveNext(), isTrue);
      return MCKeyPair(Uint8List(32)..[0] = prefixes.current, Uint8List(64));
    });
    expect(pair.public.first, 0x31);
    expect(attempts, 3);
  });

  test('reserved-only fixture generation fails instead of hanging', () async {
    var attempts = 0;
    await expectLater(_usableKeyPair(generate: () async {
      attempts++;
      return MCKeyPair(Uint8List(32), Uint8List(64));
    }), throwsStateError);
    expect(attempts, 64);
  });

  test('identity games use their own sender, receive route and persistent scope', () async {
    final pair = await _usableKeyPair();
    final otherPair = await _usableKeyPair();
    final entry = await AdditionalIdentityEntry.parse('Extra Alice', pubKeyToHex(pair.private));
    final other = await AdditionalIdentityEntry.parse('Other Alice', pubKeyToHex(otherPair.private));
    final ia = _Inbox()..unlock([entry, other]);
    final ib = _Inbox();
    final a = _Radio('Main Alice', 0x31, ia);
    final b = _Radio('Bob', 0x42, ib);
    a.peer = b; b.peer = a;
    b.recipientIdentity = entry.identity.publicKeyHex;
    final la = ConnectorChessLink(a);
    final lb = ConnectorChessLink(b);
    final root = ChessService(link: la, startHousekeeping: false);
    final bob = ChessService(link: lb, startHousekeeping: false);
    final alice = root.identityService(entry.identity.publicKeyHex)!;
    final second = root.identityService(other.identity.publicKeyHex)!;
    final ab = ChessDirect.address(b.storageKeyHex);
    final ba = ChessDirect.address(entry.identity.publicKeyHex);
    try {
      expect(alice.selfName, 'Extra Alice');
      expect(alice.link.storageScope, 'identity:${entry.identity.publicKeyHex}');
      await alice.createInvite(channelId: ab, colour: ChessColourPreference.white);
      await _drain();
      expect(await bob.accept(bob.gamesForChannel(ba).single), isTrue);
      await _drain();
      final game = alice.gamesForChannel(ab).single;
      expect(game.status, ChessGameStatus.active);
      expect(await alice.makeMove(game, 'e2e4'), isTrue);
      await _drain();
      expect(bob.gamesForChannel(ba).single.ply, 1);
      expect(await bob.makeMove(bob.gamesForChannel(ba).single, 'e7e5'), isTrue);
      await _drain();
      expect(game.ply, 2);
      expect(a.usedKeys.toSet(), {entry.identity.publicKeyHex});
      expect(root.gamesForChannel(ab), isEmpty);
      expect(second.gamesForChannel(ab), isEmpty);
      await alice.store.flush();
      expect(ChessStore().load('identity:${entry.identity.publicKeyHex}').single.ply, 2);
      expect(ChessStore().load('identity:${other.identity.publicKeyHex}'), isEmpty);
      a.keyByte = 0x52; a.changed();
      await _drain();
      expect(alice.gamesForChannel(ab).single.ply, 2,
        reason: 'Changing the relay does not change the playing identity');
      ia.unlock([]);
      await _drain();
      expect(root.identityService(entry.identity.publicKeyHex), isNull);
      expect(alice.canSend, isFalse);
      final count = a.usedKeys.length;
      expect(await alice.makeMove(game, 'g1f3'), isFalse);
      expect(a.usedKeys.length, count);
      ia.unlock([entry, other]);
      await _drain();
      expect(root.identityService(entry.identity.publicKeyHex), same(alice));
      expect(alice.canSend, isTrue);
    } finally {
      await alice.store.flush(); await bob.store.flush();
      root.dispose(); bob.dispose(); la.dispose(); lb.dispose();
      await a.frames.close(); await b.frames.close();
      // Each connector owns and disposes its inbox.
      a.dispose(); b.dispose();
    }
  });
}
