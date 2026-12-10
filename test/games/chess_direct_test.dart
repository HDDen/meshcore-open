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
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';

class _Radio extends MeshCoreConnector {
  _Radio(this.label, this.keyByte);
  final String label;
  final int keyByte;
  late _Radio peer;
  final frames = StreamController<Uint8List>.broadcast(sync: true);
  final sent = <String>[];
  List<Contact>? suppliedContacts;
  Uint8List get key => Uint8List.fromList(List.filled(32, keyByte));
  Contact get contact => Contact(publicKey: key, name: label, type: advTypeChat,
    pathLength: -1, path: Uint8List(0), lastSeen: DateTime.utc(2026));
  @override
  String get storageKeyHex => pubKeyToHex(key);
  @override
  String get selfName => label;
  @override
  bool get isConnected => true;
  @override
  bool get isSessionReady => true;
  @override
  bool get supportsChannelData => false;
  @override
  List<Contact> get contacts => suppliedContacts ?? [peer.contact];
  @override
  Stream<Uint8List> get receivedFrames => frames.stream;
  @override
  Future<bool> sendChessDirect(Contact contact, String text) async {
    sent.add(text);
    peer.frames.add(Uint8List.fromList([
      respCodeContactMsgRecvV3, 0, 0, 0, ...key.take(6),
      0xff, txtTypePlain, 0, 0, 0, 0, ...utf8.encode(text), 0,
    ]));
    return true;
  }
}

Future<void> _drain() async {
  for (var i = 0; i < 10; i++) { await Future<void>.delayed(Duration.zero); }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  test('chs uses standard basE91 and rejects damaged or non-game bodies', () {
    expect(ChessDirect.encode(Uint8List.fromList([0])), 'chs:AA');
    final bytes = ChessDeclinePacket(gameId: 7, declinerName: 'Bob').encode();
    expect(ChessDirect.decode(ChessDirect.encode(bytes)), bytes);
    for (final text in ['chs:', 'chs:AA', 'chs:invalid ', 'plain text', 'chs:${List.filled(208, 'A').join()}']) {
      expect(ChessDirect.decode(text), isNull);
    }
    expect(ChessDirect.address('AABB'), 'contact:aabb');
  });

  test('CLI, signed and ambiguous-prefix packets cannot enter a personal game', () async {
    final a = _Radio('Alice', 0x31);
    final b = _Radio('Bob', 0x42);
    a.peer = b; b.peer = a;
    final link = ConnectorChessLink(a);
    final received = <ChessIncoming>[];
    final subscription = link.incoming.listen(received.add);
    final text = ChessDirect.encode(ChessDeclinePacket(gameId: 7, declinerName: 'Bob').encode());
    Uint8List frame(int type) => Uint8List.fromList([
      respCodeContactMsgRecvV3, 0, 0, 0, ...b.key.take(6),
      0xff, type, 0, 0, 0, 0, ...utf8.encode(text), 0,
    ]);
    try {
      a.frames.add(frame(txtTypeCliData));
      a.frames.add(frame(txtTypeSigned));
      await _drain();
      expect(received, isEmpty);
      final collision = Uint8List.fromList(b.key)..[31] = 0x99;
      a.suppliedContacts = [b.contact, Contact(publicKey: collision, name: 'Other',
        type: advTypeChat, pathLength: -1, path: Uint8List(0), lastSeen: DateTime.utc(2026))];
      a.frames.add(frame(txtTypePlain));
      await _drain();
      expect(received, isEmpty);
      a.suppliedContacts = null;
      a.frames.add(frame(txtTypePlain));
      await _drain();
      expect(received.single.channelId, ChessDirect.address(b.storageKeyHex));
    } finally {
      await subscription.cancel(); link.dispose();
      await a.frames.close(); await b.frames.close(); a.dispose(); b.dispose();
    }
  });

  test('two contact links exchange invite, accept, moves and resignation over chs', () async {
    final a = _Radio('Alice', 0x31);
    final b = _Radio('Bob', 0x42);
    a.peer = b; b.peer = a;
    final la = ConnectorChessLink(a);
    final lb = ConnectorChessLink(b);
    final alice = ChessService(link: la, startHousekeeping: false);
    final bob = ChessService(link: lb, startHousekeeping: false);
    final ab = ChessDirect.address(b.storageKeyHex);
    final ba = ChessDirect.address(a.storageKeyHex);
    try {
      expect(la.canSend, isTrue, reason: 'Personal chess does not require GRP_DATA firmware');
      await alice.createInvite(channelId: ab, colour: ChessColourPreference.white);
      await _drain();
      expect(bob.gamesForChannel(ba), hasLength(1));
      expect(await bob.accept(bob.gamesForChannel(ba).single), isTrue);
      await _drain();
      final ga = alice.gamesForChannel(ab).single;
      final gb = bob.gamesForChannel(ba).single;
      expect(ga.status, ChessGameStatus.active);
      expect(gb.status, ChessGameStatus.active);
      expect(await alice.makeMove(ga, 'e2e4'), isTrue);
      await _drain();
      expect(gb.ply, 1);
      expect(await bob.makeMove(gb, 'e7e5'), isTrue);
      await _drain();
      expect(ga.ply, 2);
      expect(await bob.resign(gb), isTrue);
      await _drain();
      expect(ga.status, ChessGameStatus.finished);
      expect([...a.sent, ...b.sent].every((text) => text.startsWith('chs:') && utf8.encode(text).length <= maxTextPayloadBytes), isTrue);
      expect(alice.gamesForChannel('unrelated-channel'), isEmpty);
      await alice.store.flush(); await bob.store.flush();
    } finally {
      alice.dispose(); bob.dispose(); la.dispose(); lb.dispose();
      await a.frames.close(); await b.frames.close();
      a.dispose(); b.dispose();
    }
  });
}
