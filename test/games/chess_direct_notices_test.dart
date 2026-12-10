import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meshcore_open/games/chess/chess_channel_notices.dart';
import 'package:meshcore_open/games/chess/chess_direct.dart';
import 'package:meshcore_open/games/chess/chess_link.dart';
import 'package:meshcore_open/games/chess/chess_service.dart';
import 'package:meshcore_open/games/chess/ui/chess_text.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/games/chess/ui/chess_games_sheet.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/direct_chess_timeline.dart';

class _Link extends ChangeNotifier implements ChessLink {
  final events = StreamController<ChessIncoming>.broadcast(sync: true);
  @override
  Stream<ChessIncoming> get incoming => events.stream;
  @override
  String get selfName => 'Alice';
  @override
  String get storageScope => 'direct-notices';
  @override
  bool get canSend => true;
  @override
  AppLocalizations get l10n => lookupAppLocalizations(const Locale('ru'));
  @override
  Future<bool> send(String channelId, Uint8List payload) async => true;
  @override
  void notify(String channelId, String text) {}
  @override
  void dispose() { unawaited(events.close()); super.dispose(); }
}

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);
  testWidgets('personal invitations appear without any messages or channel settings', (tester) async {
    final link = _Link();
    final service = ChessService(link: link, startHousekeeping: false);
    addTearDown(link.dispose);
    addTearDown(service.dispose);
    final peer = Contact(publicKey: Uint8List(32), name: 'Peer', type: 1,
        pathLength: 0, path: Uint8List(0), lastSeen: DateTime(2026));
    final game = await service.createInvite(channelId: ChessDirect.address(peer.publicKeyHex));
    await service.createInvite(channelId: ChessDirect.address('other-peer'));
    expect(game, isNotNull);
    await tester.pumpWidget(ChangeNotifierProvider<ChessService>.value(
      value: service,
      child: MaterialApp(locale: const Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DirectChessTimeline(
        messages: const [], contactKey: peer.publicKeyHex, identityKey: null,
        builder: (slots, chess) {
          expect(slots, hasLength(1));
          expect(slots.single.notice!.kind, ChessChannelNoticeKind.invite);
          final notice = slots.single.notice!;
          return Text(link.l10n.chessNoticeSentence(
              chess!.game(notice.channelId, notice.gameId)!, notice.kind));
        },
      )),
    ));
    expect(find.text('Вы отправили запрос игры в шахматы'), findsOneWidget);
    final context = tester.element(find.byType(DirectChessTimeline));
    expect(chessMenuLabel(context, null, contact: peer), 'Шахматные партии (1)');
    expect(chessMenuLabel(context, null, contact: peer, identityKey: 'locked'),
        'Шахматные партии');
    game!.iAmInviter = false;
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
