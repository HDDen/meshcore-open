import 'dart:typed_data';

import 'package:convert/convert.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/background_work_tracker.dart';
import 'package:meshcore_open/helpers/composer_draft_cache.dart';
import 'package:meshcore_open/helpers/mcmp_app_codec.dart';
import 'package:meshcore_open/helpers/mcoa_theme_options.dart';
import 'package:meshcore_open/theme/mcoa_theme_style.dart';
import 'package:meshcore_open/helpers/contact_share_helper.dart';
import 'package:meshcore_open/helpers/mcotxt_app_codec.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/additional_identity_message.dart';
import 'package:meshcore_open/models/app_settings.dart'
    show QuickAnswer, SharedMessageHistoryMode, SharedMessageHistoryModeValue;
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message.dart';
import 'package:meshcore_open/screens/additional_identity_chat_screen.dart';
import 'package:meshcore_open/screens/channel_chat_screen.dart';
import 'package:meshcore_open/screens/chat_screen.dart';
import 'package:meshcore_open/services/additional_identity_inbox.dart';
import 'package:meshcore_open/services/additional_identity_vault.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/chat_text_scale_service.dart';
import 'package:meshcore_open/services/chat_background_service.dart';
import 'package:meshcore_open/widgets/chat_background.dart';
import 'package:meshcore_open/widgets/contact_chat_menu.dart';
import 'package:meshcore_open/services/path_history_service.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/services/ui_view_state_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/region_store.dart';
import 'package:meshcore_open/widgets/byte_count_input.dart';
import 'package:meshcore_open/widgets/chat_additional_actions_menu.dart';
import 'package:meshcore_open/widgets/contact_chat_composer.dart';
import 'package:meshcore_open/widgets/contact_chat_title.dart';
import 'package:meshcore_open/widgets/message_search_sheet.dart';
import 'package:meshcore_open/widgets/message_resend_badge.dart';
import 'package:meshcore_open/widgets/swipe_reply_bubble.dart';
import 'package:meshcore_open/widgets/tx_power_boost_badge.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _time = DateTime.utc(2026, 1, 1, 12);
final _contact = Contact(
  publicKey: Uint8List(32)..[0] = 42,
  name: 'Alice',
  type: advTypeChat,
  pathLength: -1,
  path: Uint8List(0),
  lastSeen: _time,
);

AdditionalIdentityMessage _identityRow(String key, int id, String text) => (
  recipientKey: key,
  senderKey: _contact.publicKeyHex,
  senderName: _contact.name,
  peerType: advTypeChat,
  roomAuthorHex: null,
  timestampSeconds: _time.millisecondsSinceEpoch ~/ 1000 + id,
  receivedAtMs: _time.millisecondsSinceEpoch + id * 1000,
  wireText: text,
  text: text,
  isUnread: false,
  isOutgoing: false,
  status: MessageStatus.delivered,
  rowId: id,
  sentByFlood: null,
  region: null,
  path: null,
  dispatchedAtMs: null,
  tripTimeMs: null,
  airtimeMs: null,
  usedCyr2Lat: false,
);

final _channel = Channel.fromHex(0, 'Test channel', Channel.publicChannelPsk);
const _olderText = 'Result from an older page';
const _olderId = 'older';

Message _directPost(String id, String text, int seconds) => Message(
  messageId: id,
  senderKey: _contact.publicKey,
  text: text,
  timestamp: _time.add(Duration(seconds: seconds)),
  receivedAt: _time.add(Duration(seconds: seconds)),
  isOutgoing: false,
  status: MessageStatus.delivered,
);

ChannelMessage _channelPost(String id, String text, int seconds) =>
    ChannelMessage(
      messageId: id,
      channelIndex: _channel.index,
      senderName: _contact.name,
      text: text,
      timestamp: _time.add(Duration(seconds: seconds)),
      receivedAt: _time.add(Duration(seconds: seconds)),
      isOutgoing: false,
      status: ChannelMessageStatus.sent,
    );

class _PagedNode extends MeshCoreConnector {
  _PagedNode({super.additionalIdentityInbox}) {
    setChannelMessagesForTest(_channel.index, _recentChannel);
  }

  final _recentDirect = [
    for (var i = 1; i <= 16; i++) _directPost('direct-$i', 'Recent post $i', i),
  ];
  final _recentChannel = [
    for (var i = 1; i <= 16; i++) _channelPost('channel-$i', 'Recent post $i', i),
  ];
  bool pageAvailable = false;
  int olderPagesLoaded = 0;
  Object? loadedScope;
  bool Function()? routeIsCurrent;
  int activations = 0;

  @override
  bool get isConnected => true;

  @override
  List<Message> getMessages(Contact contact) => _recentDirect;

  @override
  void setActiveContact(String? contactKeyHex) {
    if (contactKeyHex != null) activations++;
  }

  @override
  void setActiveChannel(int? channelIndex) {
    if (channelIndex != null) activations++;
  }

  @override
  VoidCallback trackContactChatRoute(String contactKeyHex, bool Function() isCurrent) {
    routeIsCurrent = isCurrent;
    return super.trackContactChatRoute(contactKeyHex, isCurrent);
  }

  @override
  VoidCallback trackChannelChatRoute(int channelIndex, bool Function() isCurrent) {
    routeIsCurrent = isCurrent;
    return super.trackChannelChatRoute(channelIndex, isCurrent);
  }

  @override
  Future<List<Message>> loadOlderMessages(String contactKeyHex, {
    int count = 50,
  }) async {
    if (!pageAvailable) return [];
    loadedScope = contactKeyHex;
    pageAvailable = false;
    olderPagesLoaded++;
    final older = _directPost(_olderId, _olderText, 0);
    _recentDirect.insert(0, older);
    notifyListeners();
    return [older];
  }

  @override
  Future<List<ChannelMessage>> loadOlderChannelMessages(int channelIndex, {
    int count = 50,
  }) async {
    if (!pageAvailable) return [];
    loadedScope = channelIndex;
    pageAvailable = false;
    olderPagesLoaded++;
    final older = _channelPost(_olderId, _olderText, 0);
    _recentChannel.insert(0, older);
    setChannelMessagesForTest(channelIndex, _recentChannel);
    notifyListeners();
    return [older];
  }
}

class _ContactShareNode extends _PagedNode {
  _ContactShareNode(AdditionalIdentityInbox inbox)
    : super(additionalIdentityInbox: inbox);

  List<Contact> contactList = [_contact];

  @override
  List<Contact> get contacts => contactList;

  @override
  bool get hasLoadedContacts => true;
}

class _SenderPickerInbox extends AdditionalIdentityInbox {
  final selections = <String, String>{};
  final clearedThreads = <(String, String?)>[];

  @override
  Future<void> clearMessages(String senderKey, {String? recipientKey}) async {
    clearedThreads.add((senderKey, recipientKey));
    rows = const [];
    notifyListeners();
  }
  List<AdditionalIdentityMessage> rows = const [];

  @override
  Future<List<AdditionalIdentityMessage>> messages(
    String recipientKey,
    String senderKey, {
    (int, int)? before,
  }) async => rows.where((row) =>
      row.recipientKey == recipientKey && row.senderKey == senderKey &&
      (before == null || row.receivedAtMs < before.$1 ||
          (row.receivedAtMs == before.$1 && row.rowId < before.$2)))
      .take(100).toList();

  @override
  Future<String?> preferredSender(String peerKey) async => selections[peerKey];

  @override
  Future<void> setPreferredSender(String peerKey, String? identityKey) async {
    if (identityKey == null) {
      selections.remove(peerKey);
    } else {
      selections[peerKey] = identityKey;
    }
  }

  @override
  Future<void> markRead(String recipientKey, String senderKey) async {}
}

class _SenderPickerNode extends _PagedNode {
  _SenderPickerNode(_SenderPickerInbox inbox)
    : super(additionalIdentityInbox: inbox);

  final sent = <(String, String, String)>[];

  @override
  String? get selfName => 'Radio node';

  @override
  List<Message> getMessages(Contact contact) => [
    _directPost('radio', 'History of the radio node', 1),
  ];

  @override
  List<Message> getMessagesForAdditionalSender(Contact contact, String key) => [
    _directPost('identity:$key:1', 'History of the additional key', 2),
  ];

  @override
  int additionalIdentityMaxTextBytes(Contact peer) => 100;

  @override
  Future<int> sendAdditionalIdentityMessage(
    String identityKey,
    Contact peer,
    String text, {
    bool preserveChessText = false,
  }) async {
    sent.add((identityKey, peer.publicKeyHex, text));
    return 0x12345678; // Synthetic ACK hash; this fake performs no radio send.
  }
}

class _ComposerNode extends _SenderPickerNode {
  _ComposerNode(super.inbox);

  @override
  String prepareAdditionalIdentityOutboundText(
    Contact peer,
    String identityKey,
    String text,
  ) => text == 'Проверка связи' ? 'wire' : text;

  @override
  Future<List<String>> loadContactQuickAnswerIds(String contactKeyHex) async =>
      ['reply'];
}


class _SharedIdentityNode extends _ComposerNode {
  _SharedIdentityNode(this.inbox) : super(inbox);

  final _SenderPickerInbox inbox;
  String radioText = 'History of the radio node';

  @override
  List<Message> getMessages(Contact contact) => [
    _directPost('radio', radioText, 1),
  ];

  @override
  List<Message> getMessagesForAdditionalSender(Contact contact, String key) => [
    ...getMessages(contact),
    for (final row in inbox.rows)
      if (row.senderKey == contact.publicKeyHex)
        row.toChatMessage(
          identityName: inbox.entryFor(row.recipientKey)?.name,
          sharedHistory: true,
        ),
  ]..sort((a, b) => a.timestamp.compareTo(b.timestamp));
}

class _IdentityRoutingNode extends _SenderPickerNode {
  _IdentityRoutingNode(super.inbox);

  Contact? contact;
  final telemetryWrites = <(String, bool?)>[];
  final _regions = <String, String>{};

  @override
  Future<void> setContactFlags(
    Contact contact, {
    bool? isFavorite,
    bool? teleBase,
    bool? teleLoc,
    bool? teleEnv,
  }) async {
    telemetryWrites.add((contact.publicKeyHex, teleBase));
  }

  @override
  List<Contact> get contacts => [?contact];

  @override
  Contact? getContactByPubKeyHex(String contactPubKeyHex) =>
      contact?.publicKeyHex == contactPubKeyHex ? contact : null;

  @override
  Future<bool> importDiscoveredContact(Contact contact) async {
    this.contact = contact;
    notifyListeners();
    return true;
  }

  @override
  Future<void> setPathOverride(
    Contact contact, {
    int? pathLen,
    Uint8List? pathBytes,
  }) async {
    this.contact = contact.copyWith(
      pathOverride: pathLen,
      pathOverrideBytes: pathBytes,
      clearPathOverride: pathLen == null,
    );
    notifyListeners();
  }

  @override
  Future<bool> verifyContactPathOnDevice(
    Contact contact,
    Uint8List expectedPath, {
    Duration timeout = const Duration(seconds: 3),
  }) async => true;

  @override
  String getContactRegion(String contactKeyHex) => _regions[contactKeyHex] ?? '';

  @override
  Future<void> setContactRegion(String contactKeyHex, String region) async {
    _regions[contactKeyHex] = region;
    notifyListeners();
  }
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  for (final outgoing in [false, true]) {
    for (final wire in ['mcoapp-unknown:0x0100', 'mcoimg-unsupported:255']) {
      testWidgets('unsupported channel packet uses message ink ($wire, outgoing=$outgoing)',
          (tester) async {
        final node = _PagedNode();
        final settings = AppSettingsService();
        final scale = ChatTextScaleService();
        addTearDown(node.dispose);
        addTearDown(settings.dispose);
        addTearDown(scale.dispose);
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump(const Duration(seconds: 2));
        });
        node.setChannelMessagesForTest(_channel.index, [
          _channelPost('unsupported-theme', wire, 1).copyWith(isOutgoing: outgoing),
        ]);
        const incomingInk = Color(0xFF123456);
        const outgoingInk = Color(0xFF654321);
        await tester.pumpWidget(MultiProvider(
          providers: [
            ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
            ChangeNotifierProvider<AppSettingsService>.value(value: settings),
            ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
          ],
          child: MaterialApp(
            theme: ThemeData.dark().copyWith(extensions: const [
              McoaThemeStyle(McoaThemeOptions(colors: {
                'incoming_text': incomingInk,
                'outgoing_text': outgoingInk,
                'incoming_background': Color(0xFFE0E0E0),
                'outgoing_background': Color(0xFFE0E0E0),
              })),
            ]),
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ChannelChatScreen(channel: _channel),
          ),
        ));
        await tester.pumpAndSettle();
        final placeholder = find.byWidgetPredicate((widget) =>
            widget is Text && widget.style?.fontStyle == FontStyle.italic);
        expect(placeholder, findsOneWidget);
        final text = tester.widget<Text>(placeholder);
        expect(text.style?.color, outgoing ? outgoingInk : incomingInk);
        expect(text.data, isNot(wire));
        expect(text.data, contains(wire.startsWith('mcoapp') ? '0x0100' : '255'));
      });
    }
  }

  for (final inChannel in [false, true]) {
    final scope = inChannel ? 'channel' : 'contact';
    for (final outgoing in [false, true]) {
      for (final room in inChannel ? [false] : [false, true]) {
        testWidgets('POI uses message ink and MCMP respects direction in $scope (outgoing=$outgoing, room=$room)', (tester) async {
          final node = _PagedNode();
          final settings = AppSettingsService();
          final scale = ChatTextScaleService();
          addTearDown(node.dispose);
          addTearDown(settings.dispose);
          addTearDown(scale.dispose);
          addTearDown(() async {
            await tester.pumpWidget(const SizedBox.shrink());
            await tester.pump(const Duration(seconds: 2));
          });
          const wire = 'm:45.0,39.0|Theme POI|';
          final stamp = _time.millisecondsSinceEpoch ~/ 1000 + 1;
          if (inChannel) {
            node.setChannelMessagesForTest(_channel.index, [
              _channelPost('poi-theme', wire, 1).copyWith(
                isOutgoing: outgoing, containerTimestamp: stamp,
                mcmpSignatureStatus: McmpSignatureStatus.unsigned,
              ),
            ]);
          } else {
            node._recentDirect
              ..clear()
              ..add(_directPost('poi-theme', wire, 1).copyWith(
                isOutgoing: outgoing, containerTimestamp: stamp,
                mcmpSignatureStatus: McmpSignatureStatus.unsigned,
              ));
          }
          const incomingInk = Color(0xFF123456);
          const outgoingInk = Color(0xFF654321);
          final expected = outgoing ? outgoingInk : incomingInk;
          await tester.pumpWidget(MultiProvider(
            providers: [
              ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
              ChangeNotifierProvider<AppSettingsService>.value(value: settings),
              ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
            ],
            child: MaterialApp(
              theme: ThemeData(extensions: const [McoaThemeStyle(McoaThemeOptions(colors: {
                'incoming_text': incomingInk, 'outgoing_text': outgoingInk,
                'incoming_badges': Colors.pink, 'outgoing_badges': Colors.orange,
              }))]),
              locale: const Locale('en'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: inChannel
                  ? ChannelChatScreen(channel: _channel)
                  : ChatScreen(contact: room ? _contact.copyWith(type: advTypeRoom) : _contact),
            ),
          ));
          await tester.pumpAndSettle();
          final signature = find.byIcon(Icons.no_encryption_outlined);
          if (inChannel || room) {
            expect(signature, findsOneWidget);
            expect(tester.widget<Icon>(signature).color,
                outgoing ? Colors.orange : expected);
          } else {
            expect(signature, findsNothing);
          }
          expect(tester.widget<Icon>(find.byIcon(Icons.location_on_outlined)).color, expected);
          expect(tester.widget<Text>(find.text('Theme POI')).style?.color, expected);
        });
      }
    }

    testWidgets('TX power boost appears after send details in the $scope bubble',
        (tester) async {
      final node = _PagedNode();
      final settings = AppSettingsService();
      final scale = ChatTextScaleService();
      addTearDown(node.dispose);
      addTearDown(settings.dispose);
      addTearDown(scale.dispose);

      // Unmount consumers before their externally owned notifiers are disposed,
      // even when an expectation fails before the normal cleanup below.
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 2));
      });

      const boostedText = 'Outgoing message sent with a power boost';
      const regularText = 'Outgoing message sent with normal power';
      const lnaText = 'Outgoing message sent with a power boost and LNA';
      if (inChannel) {
        node.setChannelMessagesForTest(_channel.index, [
          _channelPost('normal', regularText, 1).copyWith(isOutgoing: true),
          _channelPost('boosted', boostedText, 2).copyWith(
            isOutgoing: true,
            resendCount: 2,
            sentWithTxPowerBoost: true,
          ),
          _channelPost('lna', lnaText, 3).copyWith(
            isOutgoing: true,
            resendCount: 2,
            sentWithTxPowerBoost: true,
            sentWithAdaptiveLna: true,
          ),
        ]);
      } else {
        node._recentDirect
          ..clear()
          ..addAll([
            _directPost('normal', regularText, 1).copyWith(isOutgoing: true),
            _directPost('boosted', boostedText, 2).copyWith(
              isOutgoing: true,
              tripTimeMs: 1200,
              airtimeMs: 90,
              sentWithTxPowerBoost: true,
            ),
            _directPost('lna', lnaText, 3).copyWith(
              isOutgoing: true,
              tripTimeMs: 1200,
              sentWithTxPowerBoost: true,
              sentWithAdaptiveLna: true,
            ),
            _directPost('active-boost', 'Boosted retry awaiting ACK', 4).copyWith(
              isOutgoing: true,
              status: MessageStatus.sent,
              retryCount: 2,
              sendAttemptLimit: 4,
              activeTxBoostWithLna: false,
            ),
          ]);
      }

      await settings.updateSettings(
        settings.settings.copyWith(enableMessageTracing: true),
      );
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: inChannel
              ? ChannelChatScreen(channel: _channel)
              : ChatScreen(contact: _contact),
        ),
      ));
      await tester.pumpAndSettle();

      final badges = find.byType(TxPowerBoostBadge);
      expect(badges, findsNWidgets(inChannel ? 2 : 3));
      final deliveredBubble = find.ancestor(
        of: find.text(boostedText),
        matching: find.byType(ContactMessageBubble),
      );
      final normalBoostTooltip = find.byTooltip('Sent with boosted TX power');
      final badge = find.ancestor(
        of: inChannel
            ? normalBoostTooltip
            : find.descendant(of: deliveredBubble, matching: normalBoostTooltip),
        matching: badges,
      );
      final lnaBadge = find.byTooltip('Sent with boosted TX power and LNA enabled by the app');
      expect(badge, findsOneWidget);
      expect(lnaBadge, findsOneWidget);
      Color? iconColor(Finder root) => tester.widget<Icon>(find.descendant(
        of: root, matching: find.byIcon(Icons.bolt),
      )).color;
      expect(iconColor(lnaBadge), Colors.red);
      expect(iconColor(badge), tester.widget<TxPowerBoostBadge>(badge).color);
      final List<Widget> details;
      if (inChannel) {
        final resend = find.ancestor(of: badge, matching: find.byType(MessageResendBadge));
        expect(resend, findsOneWidget);
        final retry = tester.widget<MessageResendBadge>(resend);
        expect(retry.resends, 2);
        expect(retry.showAttempts, isTrue);
        expect(retry.boosted, isTrue);
        details = tester.element(badge).findAncestorWidgetOfExactType<Row>()!.children;
      } else {
        details = tester.element(badge).findAncestorWidgetOfExactType<Wrap>()!.children;
      }
      final previous = details.indexWhere(
        (widget) => widget is Text && widget.data == (inChannel ? '3' : '1.2s'),
      );
      expect(previous, isNonNegative);
      final boostIndex = details.indexWhere((widget) => widget is TxPowerBoostBadge);
      expect(boostIndex, inChannel ? greaterThan(previous) : previous + 1);
      if (!inChannel) {
        final activeBubble = find.ancestor(
          of: find.text('Boosted retry awaiting ACK'),
          matching: find.byType(ContactMessageBubble),
        );
        final activeBadge = find.descendant(of: activeBubble, matching: badges);
        expect(activeBadge, findsOneWidget);
        final retryRow = tester.element(activeBadge).findAncestorWidgetOfExactType<Wrap>()!;
        expect(retryRow.children.first, isA<Text>().having(
          (text) => text.data, 'label', 'Retry 3/4',
        ));
        expect(retryRow.children[1], isA<TxPowerBoostBadge>());
      }

      await settings.updateSettings(
        settings.settings.copyWith(enableMessageTracing: false),
      );
      await tester.pumpAndSettle();
      expect(badges, findsNWidgets(inChannel ? 2 : 3));
      expect(iconColor(lnaBadge), Colors.red);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 2));
    });
    testWidgets('U34 baseline: search opens and pages to an old $scope message', (
      tester,
    ) async {
      final node = _PagedNode();
      final settings = AppSettingsService();
      final scale = ChatTextScaleService();
      addTearDown(node.dispose);
      addTearDown(settings.dispose);
      addTearDown(scale.dispose);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
            ChangeNotifierProvider<AppSettingsService>.value(value: settings),
            ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
          ],
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: inChannel
                ? ChannelChatScreen(channel: _channel)
                : ChatScreen(contact: _contact),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(node.routeIsCurrent?.call(), isTrue);

      final appBar = find.byType(AppBar);
      final l10n = AppLocalizations.of(tester.element(appBar));
      await tester.tap(find.descendant(
        of: appBar,
        matching: find.byType(PopupMenuButton<String>),
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.chat_searchMessages));
      await tester.pumpAndSettle();
      final sheetFinder = find.byType(MessageSearchSheet);
      final sheet = tester.widget<MessageSearchSheet>(sheetFinder);
      if (!inChannel) expect(find.byType(ContactChatMenu), findsOneWidget);
      expect(node.routeIsCurrent?.call(), isFalse);
      final beforeReturn = node.activations;
      expect(sheet.channelFilter, inChannel ? same(_channel) : isNull);
      expect(sheet.contactFilter, inChannel ? isNull : same(_contact));
      final older = find.text(_olderText, findRichText: true).hitTestable();
      expect(older, findsNothing);

      // Exercise the sheet's real result callback with a synthetic search hit.
      // Storage and search-worker tests cover how the hit is produced.
      node.pageAvailable = true;
      var completed = false;
      final opened = sheet.onOpenResult(MessageSearchResult(
        type: inChannel ? MessageSearchEntryType.channel : MessageSearchEntryType.contact,
        channel: inChannel ? _channel : null,
        contact: inChannel ? null : _contact,
        messageId: _olderId,
        timestamp: _time,
        senderName: _contact.name,
        text: _olderText,
        dedupeKey: _olderId,
        sourceId: scope,
      )).then((_) => completed = true);
      for (var i = 0; i < 30 && !completed; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(completed, isTrue);
      await opened;
      await tester.pumpAndSettle();
      expect(node.olderPagesLoaded, 1);
      expect(node.loadedScope, inChannel ? _channel.index : _contact.publicKeyHex);
      expect(sheetFinder, findsNothing);
      expect(older, findsOneWidget);
      expect(node.routeIsCurrent?.call(), isTrue);
      expect(node.activations, greaterThan(beforeReturn));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 2));
    });
  }

  testWidgets('quick actions respect channel and contact header settings', (
    tester,
  ) async {
    final inbox = _SenderPickerInbox();
    final node = _PagedNode(additionalIdentityInbox: inbox);
    final settings = AppSettingsService();
    final scale = ChatTextScaleService();
    addTearDown(node.dispose);
    addTearDown(settings.dispose);
    addTearDown(scale.dispose);

    Future<void> showChat(Widget chat) async {
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: chat,
        ),
      ));
      await tester.pumpAndSettle();
    }

    final launch = find.descendant(
      of: find.byType(AppBar),
      matching: find.byTooltip('Quick actions'),
    );
    await showChat(ChannelChatScreen(channel: _channel));
    expect(launch.hitTestable(), findsOneWidget);

    await settings.updateSettings(settings.settings.copyWith(
      showQuickActionsInMainHeader: false,
      showQuickActionsInChannelHeader: false,
    ));
    await tester.pumpAndSettle();
    expect(launch, findsNothing);

    final contactChats = [
      ChatScreen(contact: _contact),
      AdditionalIdentityChatScreen(
        inbox: inbox,
        connector: node,
        peer: _contact,
        recipientKey: 'af' * 32,
        recipientName: 'Extra key',
        senderKey: _contact.publicKeyHex,
        senderName: _contact.name,
      ),
    ];
    for (final chat in contactChats) {
      await settings.updateSettings(settings.settings.copyWith(
        showQuickActionsInContactHeader: true,
      ));
      await tester.pumpWidget(const SizedBox.shrink());
      await showChat(chat);
      expect(launch.hitTestable(), findsOneWidget);
      await tester.tap(launch);
      await tester.pumpAndSettle();
      final dialog = find.byType(AlertDialog);
      expect(find.descendant(of: dialog, matching: find.text('Configure')),
          findsOneWidget);
      Navigator.of(tester.element(dialog)).pop();
      await tester.pumpAndSettle();
      await settings.updateSettings(settings.settings.copyWith(
        showQuickActionsInContactHeader: false,
      ));
      await tester.pumpAndSettle();
      expect(launch, findsNothing);
    }
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('channel contact picker shares additional keys before node contacts', (
    tester,
  ) async {
    final entry = (await tester.runAsync(() async {
      final seed = hex.decode(
        '9d61b19deffd5a60ba844af492ec2cc44449c5697b326919703bac031cae7f60',
      );
      final expanded = Uint8List.fromList((await Sha512().hash(seed)).bytes);
      expanded[0] &= 248;
      expanded[31] = (expanded[31] & 63) | 64;
      return AdditionalIdentityEntry.parse('Additional key', hex.encode(expanded));
    }))!;
    final inbox = AdditionalIdentityInbox()..unlock([entry]);
    final node = _ContactShareNode(inbox);
    final settings = AppSettingsService();
    final scale = ChatTextScaleService();
    final view = UiViewStateService();
    addTearDown(node.dispose);
    addTearDown(settings.dispose);
    addTearDown(scale.dispose);
    addTearDown(view.dispose);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
          ChangeNotifierProvider<UiViewStateService>.value(value: view),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ChannelChatScreen(channel: _channel),
        ),
      ),
    );
    await tester.pumpAndSettle();

    var notificationWorkStarted = false;
    void observeBackgroundWork() {
      if (node.backgroundWorkSnapshot.countFor(BackgroundWorkKind.notification) >
          0) {
        notificationWorkStarted = true;
      }
    }

    node.addBackgroundWorkListener(observeBackgroundWork);
    addTearDown(() => node.removeBackgroundWorkListener(observeBackgroundWork));

    Future<void> openPicker() async {
      await tester.tap(find.byTooltip('Chat actions menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Share contact'));
      await tester.pumpAndSettle();
      expect(notificationWorkStarted, isFalse);
    }

    final composer = find.descendant(
      of: find.byType(ByteCountedTextField),
      matching: find.byType(TextField),
    );
    final keyCard = find.text(entry.name);
    final contact = find.text(_contact.name);
    final publicKey = entry.identity.publicKeyHex;

    await openPicker();
    expect(keyCard, findsOneWidget);
    expect(contact, findsOneWidget);
    expect(tester.getTopLeft(keyCard).dy, lessThan(tester.getTopLeft(contact).dy));
    await tester.tap(keyCard);
    await tester.pumpAndSettle();

    final draft = tester.widget<TextField>(composer).controller!;
    expect(draft.text, '<$publicKey:$advTypeChat:${entry.name}>');

    draft.clear();
    await openPicker();
    await tester.tap(contact);
    await tester.pumpAndSettle();
    expect(draft.text, formatContactShareTextForContact(_contact));

    draft.clear();
    node.contactList = const [];
    await openPicker();
    expect(keyCard, findsOneWidget);
    expect(contact, findsNothing);
    await tester.tap(keyCard);
    await tester.pumpAndSettle();
    expect(draft.text, '<$publicKey:$advTypeChat:${entry.name}>');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 2));
  });


  for (final locale in ['en', 'ru']) {
    testWidgets('additional key follows contact Shared History and keeps its sender ($locale)', (tester) async {
      final entry = (await tester.runAsync(() async {
        const seed = '9d61b19deffd5a60ba844af492ec2cc44449c5697b326919703bac031cae7f60';
        final expanded = Uint8List.fromList((await Sha512().hash(hex.decode(seed))).bytes);
        expanded[0] &= 248;
        expanded[31] = (expanded[31] & 63) | 64;
        return AdditionalIdentityEntry.parse('Extra key', hex.encode(expanded));
      }))!;
      final key = entry.identity.publicKeyHex;
      final inbox = _SenderPickerInbox()
        ..unlock([entry])
        ..rows = [_identityRow(key, 2, 'History of the selected key')];
      final node = _SharedIdentityNode(inbox);
      final settings = AppSettingsService();
      final scale = ChatTextScaleService();
      addTearDown(node.dispose);
      addTearDown(settings.dispose);
      addTearDown(scale.dispose);
      final draftKey = ComposerDraftCache.additionalIdentityKey(key, _contact.publicKeyHex);
      addTearDown(() => ComposerDraftCache.clear(draftKey));
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
        ],
        child: MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: AdditionalIdentityChatScreen(
            inbox: inbox, connector: node, peer: _contact,
            recipientKey: key, recipientName: entry.name,
            senderKey: _contact.publicKeyHex, senderName: _contact.name,
          ),
        ),
      ));
      await tester.pumpAndSettle();
      final input = find.descendant(
        of: find.byType(ContactChatComposer),
        matching: find.byType(TextField),
      );
      await tester.enterText(input, 'Draft from extra key');
      for (final mode in [
        SharedMessageHistoryMode.contacts,
        SharedMessageHistoryMode.all,
        SharedMessageHistoryMode.channels,
        SharedMessageHistoryMode.disabled,
        SharedMessageHistoryMode.contacts,
      ]) {
        await settings.updateSettings(settings.settings.copyWith(sharedMessageHistoryMode: mode));
        await tester.pumpAndSettle();
        final shared = mode.includesContacts;
        expect(find.byType(ChatScreen), shared ? findsOneWidget : findsNothing);
        expect(find.text('History of the radio node', findRichText: true),
            shared ? findsOneWidget : findsNothing);
        expect(find.text('History of the selected key', findRichText: true), findsOneWidget);
        expect(find.text('sync Radio node'), shared ? findsOneWidget : findsNothing);
        expect(find.text('sync Extra key'), findsNothing);
        expect(tester.widget<ContactChatTitle>(find.byType(ContactChatTitle)).senderName, entry.name);
        expect(tester.widget<ContactChatTitle>(find.byType(ContactChatTitle)).onPickSender, isNull);
        expect(tester.widget<TextField>(input).controller!.text, 'Draft from extra key');
        expect(inbox.selections, isEmpty);
      }
      expect(node.routeIsCurrent?.call(), isTrue);
      expect(node.activations, greaterThan(0));
      node.radioText = 'New message for the radio node';
      node.notifyListeners();
      await tester.pumpAndSettle();
      expect(find.text(node.radioText, findRichText: true), findsOneWidget);
      final l10n = AppLocalizations.of(tester.element(find.byType(AppBar)));
      await tester.tap(find.byTooltip(l10n.chat_sendMessage));
      await tester.pumpAndSettle();
      expect(node.sent, [(key, _contact.publicKeyHex, 'Draft from extra key')]);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('additional identity uses the common composer and its wire byte limit', (
    tester,
  ) async {
    final inbox = _SenderPickerInbox();
    final node = _ComposerNode(inbox);
    final settings = AppSettingsService();
    final scale = ChatTextScaleService();
    const replyText = 'Quick reply';
    await settings.updateSettings(settings.settings.copyWith(
      quickAnswers: const [
        QuickAnswer(id: 'reply', text: replyText, sendAtSelect: true),
      ],
    ));
    addTearDown(node.dispose);
    addTearDown(settings.dispose);
    addTearDown(scale.dispose);

    final key = 'bc' * 32;
    final draftKey = ComposerDraftCache.additionalIdentityKey(
      key,
      _contact.publicKeyHex,
    );
    addTearDown(() => ComposerDraftCache.clear(draftKey));

    Future<void> openChat() async {
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: AdditionalIdentityChatScreen(
            inbox: inbox,
            connector: node,
            peer: _contact,
            recipientKey: key,
            recipientName: 'Extra key',
            senderKey: _contact.publicKeyHex,
            senderName: _contact.name,
          ),
        ),
      ));
      await tester.pumpAndSettle();
    }

    await openChat();
    final composer = find.byType(ContactChatComposer);
    final input = find.descendant(
      of: composer,
      matching: find.byType(TextField),
    );
    final send = find.byTooltip('Send message');
    expect(find.byType(ChatComposerSendButton), findsOneWidget);
    expect(find.byTooltip('Chat actions menu'), findsOneWidget);

    const text = 'Проверка связи';
    await tester.enterText(input, text);
    await tester.pump(ByteCountedTextField.counterDelay);
    expect(find.text('4 / 100'), findsOneWidget);

    await tester.longPress(send);
    await tester.pumpAndSettle();
    await tester.tap(find.text(replyText));
    await tester.pumpAndSettle();
    expect(node.sent, [(key, _contact.publicKeyHex, replyText)]);
    expect(tester.widget<TextField>(input).controller!.text, text);

    await tester.pumpWidget(const SizedBox.shrink());
    await openChat();
    expect(tester.widget<TextField>(input).controller!.text, text);
    await tester.tap(send);
    await tester.pumpAndSettle();
    expect(node.sent.last, (key, _contact.publicKeyHex, text));
    expect(node.sent, hasLength(2));
    expect(tester.widget<TextField>(input).controller!.text, isEmpty);
    expect(ComposerDraftCache.read(draftKey), isNull);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('additional identity chat shows the regular message indicators', (
    tester,
  ) async {
    final inbox = _SenderPickerInbox();
    final node = _SenderPickerNode(inbox);
    final settings = AppSettingsService();
    final scale = ChatTextScaleService();
    addTearDown(node.dispose);
    addTearDown(settings.dispose);
    addTearDown(scale.dispose);
    final identityKey = 'af' * 32;
    final timestamp = _time.millisecondsSinceEpoch ~/ 1000;
    const text = 'A message sent from the additional key';
    inbox.rows = [
      (
        recipientKey: identityKey,
        senderKey: _contact.publicKeyHex,
        senderName: _contact.name,
        peerType: advTypeChat,
        roomAuthorHex: null,
        timestampSeconds: timestamp,
        receivedAtMs: _time.millisecondsSinceEpoch,
        wireText: MCOtxtAppCodec.encodeTextTransport(
          text: text,
          timestamp: timestamp,
        ),
        text: text,
        isUnread: false,
        isOutgoing: true,
        status: MessageStatus.delivered,
        rowId: 1,
        sentByFlood: true,
        region: 'bots',
        path: Uint8List(0),
        dispatchedAtMs: _time.millisecondsSinceEpoch + 2000,
        tripTimeMs: 1800,
        airtimeMs: 90,
        usedCyr2Lat: false,
      ),
    ];
    await settings.updateSettings(
      settings.settings.copyWith(
        enableMessageTracing: true,
        showCompressionRatio: true,
        showMessageRegion: true,
      ),
    );
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: AdditionalIdentityChatScreen(
            inbox: inbox,
            connector: node,
            peer: _contact,
            recipientKey: identityKey,
            recipientName: 'Extra key',
            senderKey: _contact.publicKeyHex,
            senderName: _contact.name,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final bubble = find.byType(ContactMessageBubble);
    expect(bubble, findsOneWidget);
    expect(find.descendant(of: bubble, matching: find.byIcon(Icons.check)), findsOneWidget);
    expect(find.descendant(of: bubble, matching: find.byIcon(Icons.speed)), findsOneWidget);
    expect(find.text('(2)'), findsOneWidget);
    expect(find.text('1.8s'), findsOneWidget);
    expect(find.byTooltip('Send attempts'), findsOneWidget);
    expect(find.byTooltip('Time on air'), findsOneWidget);
    expect(find.text('90 ms'), findsOneWidget);
    expect(find.textContaining('% MCOtxt'), findsOneWidget);
    expect(find.textContaining('bots'), findsOneWidget);
    expect(find.byType(TxPowerBoostBadge), findsNothing);

    await settings.updateSettings(
      settings.settings.copyWith(enableMessageTracing: false),
    );
    await tester.pumpAndSettle();
    expect(find.text('1.8s'), findsNothing);
    expect(find.byTooltip('Time on air'), findsNothing);
    expect(find.textContaining('% MCOtxt'), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });


  for (final locale in ['en', 'ru']) {
    testWidgets('additional key shares header actions and clears only its history ($locale)', (tester) async {
      final inbox = _SenderPickerInbox();
      final node = _IdentityRoutingNode(inbox);
      final settings = AppSettingsService();
      final scale = ChatTextScaleService();
      final backgrounds = ChatBackgroundService(settings);
      addTearDown(node.dispose);
      addTearDown(backgrounds.dispose);
      addTearDown(settings.dispose);
      addTearDown(scale.dispose);
      final recipient = 'af' * 32;
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
          ChangeNotifierProvider<ChatBackgroundService>.value(value: backgrounds),
        ],
        child: MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: AdditionalIdentityChatScreen(
            inbox: inbox, connector: node, peer: _contact,
            recipientKey: recipient, recipientName: 'Extra key',
            senderKey: _contact.publicKeyHex, senderName: _contact.name,
          ),
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.byType(ContactChatMenu), findsOneWidget);
      expect(tester.widget<ChatBackdrop>(find.byType(ChatBackdrop)).chatKey,
          ChatBackgroundService.contactKey(_contact));
      final l10n = AppLocalizations.of(tester.element(find.byType(AppBar)));
      Future<void> openMenu() async {
        await tester.tap(find.byType(PopupMenuButton<String>));
        await tester.pumpAndSettle();
      }
      await openMenu();
      for (final label in [
        l10n.chat_searchMessages, l10n.contact_info, l10n.contact_telemetry,
        l10n.contact_settings, l10n.chatBackground_title, l10n.contact_clearChat,
      ]) {
        expect(find.text(label), findsOneWidget);
      }
      await tester.tap(find.text(l10n.contact_info));
      await tester.pumpAndSettle();
      expect(find.text(_contact.publicKeyHex), findsOneWidget);
      await tester.tap(find.text(l10n.common_close));
      await tester.pumpAndSettle();
      await openMenu();
      await tester.tap(find.text(l10n.chatBackground_title));
      await tester.pumpAndSettle();
      expect(find.text(l10n.chatBackground_thisChatOnly), findsOneWidget);
      Navigator.of(tester.element(find.text(l10n.chatBackground_thisChatOnly))).pop();
      await tester.pumpAndSettle();
      await openMenu();
      await tester.tap(find.text(l10n.chat_searchMessages));
      await tester.pumpAndSettle();
      final search = tester.widget<MessageSearchSheet>(find.byType(MessageSearchSheet));
      expect(search.additionalIdentityInbox, same(inbox));
      expect(search.additionalRecipientKey, recipient);
      expect(search.contactFilter?.publicKeyHex, _contact.publicKeyHex);
      Navigator.of(tester.element(find.byType(MessageSearchSheet))).pop();
      await tester.pumpAndSettle();
      await openMenu();
      await tester.tap(find.text(l10n.contact_clearChat));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.common_cancel));
      await tester.pumpAndSettle();
      expect(inbox.clearedThreads, isEmpty);
      await openMenu();
      await tester.tap(find.text(l10n.contact_clearChat));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.common_clear));
      await tester.pumpAndSettle();
      expect(inbox.clearedThreads, [(_contact.publicKeyHex, recipient)]);
      expect(node.getMessages(_contact), isNotEmpty);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }


  testWidgets('additional key search finds and opens an older SQLite page', (tester) async {
    final key = 'af' * 32;
    final inbox = _SenderPickerInbox()..rows = [
      _identityRow('bc' * 32, 999, 'Foreign needle'),
      for (var id = 101; id >= 1; id--)
        _identityRow(key, id, id == 1 ? 'Older needle' : 'Recent post $id'),
    ];
    final node = _IdentityRoutingNode(inbox);
    final settings = AppSettingsService();
    final scale = ChatTextScaleService();
    addTearDown(node.dispose);
    addTearDown(settings.dispose);
    addTearDown(scale.dispose);
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
        ChangeNotifierProvider<AppSettingsService>.value(value: settings),
        ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
      ],
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: AdditionalIdentityChatScreen(
          inbox: inbox, connector: node, peer: _contact,
          recipientKey: key, recipientName: 'Extra key',
          senderKey: _contact.publicKeyHex, senderName: _contact.name,
        ),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Older needle', findRichText: true), findsNothing);
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Search messages'));
    await tester.pumpAndSettle();
    await tester.enterText(find.descendant(
      of: find.byType(MessageSearchSheet),
      matching: find.byType(TextField),
    ), 'needle');
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pump();
    final result = find.descendant(
      of: find.byType(MessageSearchSheet),
      matching: find.textContaining('Older needle'),
    );
    // Compute workers need real time; UI debounce/publication timers use fake time.
    for (var i = 0; i < 40 && result.evaluate().isEmpty; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(result, findsOneWidget);
    expect(find.textContaining('Foreign needle'), findsNothing);
    await tester.tap(result);
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byType(MessageSearchSheet).evaluate().isEmpty &&
          find.text('Older needle', findRichText: true).hitTestable().evaluate().isNotEmpty) {
        break;
      }
    }
    expect(find.byType(MessageSearchSheet), findsNothing);
    expect(find.text('Older needle', findRichText: true).hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('additional identity chat opens the shared contact settings', (
    tester,
  ) async {
    final inbox = _SenderPickerInbox();
    final node = _IdentityRoutingNode(inbox)
      ..bindContactSettingsToNodeForTest('ab' * 32);
    final settings = AppSettingsService();
    final scale = ChatTextScaleService();
    addTearDown(node.dispose);
    addTearDown(settings.dispose);
    addTearDown(scale.dispose);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
        ],
        child: MaterialApp(
          locale: const Locale('ru'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: AdditionalIdentityChatScreen(
            inbox: inbox,
            connector: node,
            peer: _contact,
            recipientKey: 'af' * 32,
            recipientName: 'Extra key',
            senderKey: _contact.publicKeyHex,
            senderName: _contact.name,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final bar = find.byType(AppBar);
    final l10n = AppLocalizations.of(tester.element(bar));
    final menu = find.descendant(
      of: bar,
      matching: find.byType(PopupMenuButton<String>),
    );
    final dialog = find.byType(AlertDialog);
    final smaz = find.widgetWithText(
      SwitchListTile,
      l10n.channels_smazCompression,
    );
    final telemetry = find.widgetWithText(SwitchListTile, l10n.contact_teleBase);

    Future<void> openSettings() async {
      await tester.tap(menu);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.contact_settings));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: dialog, matching: find.text(l10n.contact_settings)),
        findsOneWidget,
      );
    }

    await openSettings();
    expect(find.text(l10n.contacts_notInNodeMemory), findsOneWidget);
    expect(tester.widget<SwitchListTile>(telemetry).onChanged, isNull);
    await tester.ensureVisible(smaz);
    await tester.tap(smaz);
    await tester.pumpAndSettle();
    expect(node.isContactSmazEnabled(_contact.publicKeyHex), isTrue);

    await tester.tap(find.text(l10n.common_close));
    await tester.pumpAndSettle();
    expect(node.telemetryWrites, isEmpty);
    expect(node.contact, isNull);

    node.contact = _contact.copyWith(flags: contactFlagTeleBase);
    await openSettings();
    expect(find.text(l10n.contacts_notInNodeMemory), findsNothing);
    expect(tester.widget<SwitchListTile>(smaz).value, isTrue);
    expect(tester.widget<SwitchListTile>(telemetry).value, isTrue);
    await tester.ensureVisible(telemetry);
    await tester.tap(telemetry);
    await tester.pumpAndSettle();
    expect(node.telemetryWrites, [(_contact.publicKeyHex, false)]);

    await tester.tap(find.text(l10n.common_close));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('additional identity chat edits the contact route and Flood region', (
    tester,
  ) async {
    final inbox = _SenderPickerInbox();
    final node = _IdentityRoutingNode(inbox);
    final settings = AppSettingsService();
    final scale = ChatTextScaleService();
    final history = PathHistoryService(StorageService());
    addTearDown(node.dispose);
    addTearDown(settings.dispose);
    addTearDown(scale.dispose);
    addTearDown(history.dispose);
    RegionStore().saveRegions(['bots']);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
          ChangeNotifierProvider<PathHistoryService>.value(value: history),
        ],
        child: MaterialApp(
          locale: const Locale('ru'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(2)),
            child: child!,
          ),
          home: AdditionalIdentityChatScreen(
            inbox: inbox,
            connector: node,
            peer: _contact,
            recipientKey: 'af' * 32,
            recipientName: 'Extra key',
            senderKey: _contact.publicKeyHex,
            senderName: _contact.name,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final bar = find.byType(AppBar);
    final l10n = AppLocalizations.of(tester.element(bar));
    final sender = find.text(
      '${l10n.channels_senderNameLabel}: Extra key',
      findRichText: true,
    );
    expect(sender.hitTestable(), findsOneWidget);
    await tester.tap(sender);
    await tester.pumpAndSettle();
    expect(find.byType(SimpleDialog), findsNothing);
    expect(find.text(l10n.chat_floodAuto), findsOneWidget);

    await tester.tap(find.text(l10n.chat_floodRegionNode));
    await tester.pumpAndSettle();
    await tester.tap(find.text('bots'));
    await tester.pumpAndSettle();
    expect(node.getContactRegion(_contact.publicKeyHex), 'bots');
    expect(find.text(l10n.channels_messageRegion('bots')), findsOneWidget);

    final routing = find.byTooltip(l10n.repeater_routingMode);
    await tester.tap(routing);
    await tester.pumpAndSettle();
    expect(find.text(l10n.routing_title), findsOneWidget);
    expect(node.contact, isNull);
    final direct = find.text(l10n.routing_modeDirect);
    await tester.ensureVisible(direct);
    await tester.pumpAndSettle();
    await tester.tap(direct);
    await tester.pumpAndSettle();
    expect(find.text(l10n.contacts_addToNodeTitle), findsOneWidget);
    await tester.tap(find.text(l10n.common_cancel));
    await tester.pumpAndSettle();
    expect(node.contact, isNull);

    await tester.tap(direct);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.common_add));
    await tester.pumpAndSettle();
    expect(node.contact?.pathOverride, 0);
    Navigator.of(tester.element(direct)).pop();
    await tester.pumpAndSettle();
    expect(find.text(l10n.chat_directForced), findsOneWidget);
    expect(find.text(l10n.channels_messageRegion('bots')), findsNothing);
    expect(sender.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('sender selection keeps the chat and draft tied to the chosen key', (
    tester,
  ) async {
    final entry = (await tester.runAsync(() async {
      const seed = '9d61b19deffd5a60ba844af492ec2cc44449c5697b326919703bac031cae7f60';
      final expanded = Uint8List.fromList((await Sha512().hash(hex.decode(seed))).bytes);
      expanded[0] &= 248;
      expanded[31] = (expanded[31] & 63) | 64;
      return AdditionalIdentityEntry.parse('Additional sender', hex.encode(expanded));
    }))!;
    final key = entry.identity.publicKeyHex;
    final inbox = _SenderPickerInbox()..unlock([entry]);
    final node = _SenderPickerNode(inbox);
    final settings = AppSettingsService();
    final scale = ChatTextScaleService();
    addTearDown(node.dispose);
    addTearDown(settings.dispose);
    addTearDown(scale.dispose);

    Future<void> openChat({
      bool showRadioHistoryInitially = false,
      String? roomLoginSenderKey,
    }) async {
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider<MeshCoreConnector>.value(value: node),
          ChangeNotifierProvider<AppSettingsService>.value(value: settings),
          ChangeNotifierProvider<ChatTextScaleService>.value(value: scale),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ChatScreen(
            contact: roomLoginSenderKey == null
                ? _contact
                : _contact.copyWith(type: advTypeRoom),
            showRadioHistoryInitially: showRadioHistoryInitially,
            roomLoginSenderKey: roomLoginSenderKey,
          ),
        ),
      ));
      await tester.pumpAndSettle();
    }

    Finder sender(String name) => find.descendant(
      of: find.byType(AppBar),
      matching: find.text('Sender: $name', findRichText: true),
    );
    final composer = find.descendant(
      of: find.byType(ByteCountedTextField),
      matching: find.byType(TextField),
    );
    final send = find.byTooltip('Send message');
    final radioHistory = find.text('History of the radio node', findRichText: true);
    final keyHistory = find.text('History of the additional key', findRichText: true);
    try {
      await openChat();
      expect(radioHistory, findsOneWidget);
      expect(keyHistory, findsNothing);
      expect(node.routeIsCurrent?.call(), isTrue);
      final radioActivations = node.activations;
      await tester.tap(sender('Radio node'));
      await tester.pumpAndSettle();
      final option = find.widgetWithText(ListTile, entry.name);
      expect(find.descendant(of: option, matching: find.text(key)), findsOneWidget);
      await tester.tap(option);
      await tester.pumpAndSettle();

      expect(sender(entry.name), findsOneWidget);
      expect(radioHistory, findsNothing);
      expect(keyHistory, findsOneWidget);
      expect(node.routeIsCurrent?.call(), isFalse);
      expect(node.activations, radioActivations);
      expect(inbox.selections, {_contact.publicKeyHex: key});
      await tester.enterText(composer, 'From the selected key');
      await tester.tap(send);
      await tester.pumpAndSettle();
      expect(node.sent, [(key, _contact.publicKeyHex, 'From the selected key')]);
      expect(tester.widget<TextField>(composer).controller!.text, isEmpty);

      await tester.pumpWidget(const SizedBox.shrink());
      await openChat(roomLoginSenderKey: '');
      expect(sender('Radio node'), findsOneWidget);
      expect(radioHistory, findsOneWidget);
      expect(inbox.selections, {_contact.publicKeyHex: key});

      await tester.pumpWidget(const SizedBox.shrink());
      inbox.selections.clear();
      await openChat(roomLoginSenderKey: key);
      expect(sender(entry.name), findsOneWidget);
      expect(keyHistory, findsOneWidget);
      expect(inbox.selections, isEmpty);

      await tester.pumpWidget(const SizedBox.shrink());
      inbox.selections[_contact.publicKeyHex] = key;
      await openChat(showRadioHistoryInitially: true);
      expect(sender('Radio node'), findsOneWidget);
      expect(radioHistory, findsOneWidget);
      expect(node.routeIsCurrent?.call(), isTrue);
      expect(inbox.selections, {_contact.publicKeyHex: key});

      // Default clears the persisted override even when this visit already
      // displays radio history (for example, after opening a notification).
      await tester.tap(sender('Radio node'));
      await tester.pumpAndSettle();
      final defaultOption = find.widgetWithText(ListTile, 'Default');
      expect(tester.widget<ListTile>(defaultOption).selected, isTrue);
      await tester.tap(defaultOption);
      await tester.pumpAndSettle();
      expect(inbox.selections, isEmpty);
      expect(sender('Radio node'), findsOneWidget);
      expect(radioHistory, findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await openChat();
      expect(sender('Radio node'), findsOneWidget);
      expect(keyHistory, findsNothing);
      expect(inbox.selections, isEmpty);
      inbox.selections[_contact.publicKeyHex] = key;

      await tester.pumpWidget(const SizedBox.shrink());
      final activationsBeforeReopening = node.activations;
      await openChat();
      expect(sender(entry.name), findsOneWidget);
      expect(node.routeIsCurrent?.call(), isFalse);
      expect(node.activations, activationsBeforeReopening);
      inbox.unlock([]);
      await tester.pumpAndSettle();
      expect(sender('Key unavailable'), findsOneWidget);
      await tester.enterText(composer, 'Keep this draft');
      await tester.tap(send);
      await tester.pumpAndSettle();
      expect(node.sent, hasLength(1));
      expect(tester.widget<TextField>(composer).controller!.text, 'Keep this draft');
      expect(tester.takeException(), isNull);

      await tester.tap(sender('Key unavailable'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ListTile, 'Default'));
      await tester.pumpAndSettle();
      // With every additional key locked, returning to the radio hides the picker.
      expect(sender('Radio node'), findsNothing);
      expect(sender('Key unavailable'), findsNothing);
      expect(radioHistory, findsOneWidget);
      expect(node.routeIsCurrent?.call(), isTrue);
      expect(inbox.selections, isEmpty);
      expect(tester.widget<TextField>(composer).controller!.text, 'Keep this draft');
      await tester.enterText(composer, '');
    } finally {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 2));
    }
  });

  testWidgets('U34 baseline: a deliberate left swipe replies once', (tester) async {
    var replies = 0;
    const target = ValueKey('message');
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Center(child: SwipeReplyBubble(
        onReply: () => replies++,
        child: const ColoredBox(
          key: target,
          color: Colors.blue,
          child: SizedBox(width: 240, height: 60),
        ),
      ))),
    ));
    final start = tester.getCenter(find.byKey(target));
    final short = await tester.startGesture(start);
    await short.moveBy(const Offset(-30, 0));
    await short.up();
    await tester.pumpAndSettle();
    expect(replies, 0);

    final cancelled = await tester.startGesture(start);
    await cancelled.moveBy(const Offset(-80, 0));
    await cancelled.cancel();
    await tester.pumpAndSettle();
    expect(replies, 0);

    final swipe = await tester.startGesture(start);
    await swipe.moveBy(const Offset(-80, 0));
    await swipe.up();
    await tester.pumpAndSettle();
    expect(replies, 1);
  });

  testWidgets('U34: vertical scrolling and late vertical drift do not reply', (tester) async {
    var replies = 0;
    final scroll = ScrollController();
    addTearDown(scroll.dispose);
    const target = ValueKey('message');
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: ListView(
        controller: scroll,
        children: [
          const SizedBox(height: 100),
          SwipeReplyBubble(
            onReply: () => replies++,
            child: const ColoredBox(
              key: target,
              color: Colors.blue,
              child: SizedBox(height: 64),
            ),
          ),
          const SizedBox(height: 1400),
        ],
      )),
    ));

    final scrollThenDrift = await tester.startGesture(tester.getCenter(find.byKey(target)));
    await scrollThenDrift.moveBy(const Offset(0, -35));
    await scrollThenDrift.moveBy(const Offset(-85, -50));
    await scrollThenDrift.up();
    await tester.pumpAndSettle();
    expect(scroll.offset, greaterThan(0));
    expect(replies, 0);

    scroll.jumpTo(0);
    await tester.pumpAndSettle();
    final swipeThenScroll = await tester.startGesture(tester.getCenter(find.byKey(target)));
    await swipeThenScroll.moveBy(const Offset(-80, 0));
    await swipeThenScroll.moveBy(const Offset(0, -110));
    await swipeThenScroll.up();
    await tester.pumpAndSettle();
    expect(replies, 0);
  });
}
