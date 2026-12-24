import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/blocked_senders.dart';
import 'package:meshcore_open/helpers/legacy_sender_blocker.dart';
import 'package:meshcore_open/helpers/mcoimg_codec.dart';
import 'package:meshcore_open/helpers/mcotxt_app_codec.dart';
import 'package:meshcore_open/helpers/channel_app_data_helper.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/app_settings.dart';
import 'package:meshcore_open/storage/channel_store.dart';
import 'package:meshcore_open/models/contact.dart';
import 'package:meshcore_open/models/message_filter.dart';
import 'package:meshcore_open/services/message_filter/message_filter_service.dart';
import 'package:meshcore_open/services/message_filter/ngram_spam_classifier.dart';
import 'package:meshcore_open/storage/channel_identity_store.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/notification_service.dart';
import 'package:meshcore_open/storage/message_history_database.dart';
import 'package:meshcore_open/storage/channel_message_store.dart';
import 'package:meshcore_open/storage/message_history_storage.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/utils/platform_info.dart';
import 'package:shared_preferences/shared_preferences.dart';

// What the connector promises about a message the node hands over and the
// notification it raises, pinned before the notification leaves the path
// that advances the node's queue. CMD_SYNC_NEXT_MESSAGE is destructive, the
// node drops the message it delivered, so the next request may go out only
// once the delivered message is in the history (the iOS sync fix, 806c51fe).
// A live message raises one notification with the contact's or channel's
// name, the text and the payload the tap handler opens, and an MCOimg
// message's notification carries the picture. The real service runs here
// over a mocked plugin channel: in a test defaultTargetPlatform is Android,
// the Android plugin is registered by hand since no registrant runs here,
// and it talks to `dexterous.com/flutter/local_notifications`, which
// answers as a phone with notifications allowed would. The history goes into
// an in-memory database, so the tests are skipped on a host that cannot
// load a native sqlite3. The last group is the change: the notification is
// shown off the receive path, so the next request goes out while the plugin
// still holds the notification, and an MCOimg notification deletes the
// picture files of earlier ones after a day.

const int _timestamp = 1700000000;

Uint8List _key(int first) => Uint8List.fromList(
  List<int>.generate(32, (i) => i == 0 ? first : (i * 7 + first) & 0xFF),
);

Uint8List _psk(int seed) =>
    Uint8List.fromList(List<int>.generate(16, (i) => (i * 7 + seed) & 0xFF));

/// RESP_CODE_SELF_INFO: the node's type, TX power, key, position, flags,
/// radio parameters and name.
Uint8List _selfInfoFrame(Uint8List key, String name) {
  final data = ByteData(58);
  final header = data.buffer.asUint8List();
  header[0] = respCodeSelfInfo;
  header[1] = advTypeChat;
  header[2] = 20; // tx power
  header[3] = 22; // max tx power
  header.setRange(4, 36, key);
  data.setInt32(36, 55700000, Endian.little);
  data.setInt32(40, 37600000, Endian.little);
  data.setUint32(48, 869525000, Endian.little);
  data.setUint32(52, 250000, Endian.little);
  header[56] = 10; // sf
  header[57] = 5; // cr
  return Uint8List.fromList([...header, ...utf8.encode(name), 0]);
}

/// RESP_CODE_CONTACT for a contact with no route.
Uint8List _contactFrame(Uint8List key, String name, {int type = advTypeChat}) {
  final data = ByteData(1 + 32 + 3 + 64 + 32 + 4 + 12);
  final bytes = data.buffer.asUint8List();
  bytes[0] = respCodeContact;
  bytes.setRange(1, 33, key);
  bytes[33] = type;
  bytes[35] = 0xFF; // path unknown
  bytes.setRange(100, 100 + name.length, name.codeUnits);
  data.setUint32(132, _timestamp, Endian.little);
  return bytes;
}

/// CONTACT_MSG_RECV_V3 as the node delivers a direct message it decrypted:
/// the SNR, two reserved bytes, the sender's six-byte prefix, the path byte
/// (0xFF: routed directly), the text type, the packet timestamp, for a room
/// post the author's four-byte prefix, then the text.
Uint8List _contactMessageFrame({
  required Uint8List senderKey,
  required int timestampSeconds,
  required String text,
  Uint8List? roomAuthorPrefix,
}) {
  final timestamp = ByteData(4)..setUint32(0, timestampSeconds, Endian.little);
  return Uint8List.fromList([
    respCodeContactMsgRecvV3,
    32, // snr * 4
    0,
    0,
    ...senderKey.sublist(0, 6),
    0xFF,
    roomAuthorPrefix == null ? txtTypePlain : txtTypeSigned,
    ...timestamp.buffer.asUint8List(),
    ...?roomAuthorPrefix,
    ...utf8.encode(text),
    0,
  ]);
}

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
}) {
  final timestamp = ByteData(4)..setUint32(0, timestampSeconds, Endian.little);
  return Uint8List.fromList([
    respCodeChannelMsgRecvV3,
    32, // snr * 4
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

/// A two-by-two MCOimg as a message text.
String _mcoImageText() {
  final image = MCOImage(
    width: 2,
    height: 2,
    paletteProfile: PaletteProfile.mono,
    pixels: const [0, 0, 0, 0],
  );
  return MCOImageCodec().encode(image, backgroundColor: 0).text;
}

/// Lets a receive path run to the end: it awaits verification, the history
/// write and the plugin's answers, all of which complete on the event queue.
Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 150));

Future<void> _waitFor(FutureOr<bool> Function() condition, String what) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (!await condition()) {
    if (DateTime.now().isAfter(deadline)) fail('timed out waiting for $what');
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

List<File> _notificationPngs(Directory directory) => directory
    .listSync()
    .whereType<File>()
    .where((file) => file.path.contains('mcoimg_notification_'))
    .toList();

Future<String?> _sqliteProblem() async {
  try {
    final database = MessageHistoryDatabase.withExecutor(
      NativeDatabase.memory(),
    );
    await database.customSelect('SELECT 1').get();
    await database.close();
    return null;
  } catch (error) {
    return 'sqlite3 is not available to this test host: $error';
  }
}

/// The notifications plugin as a phone that allows notifications: every call
/// succeeds, and what `show` was given is kept for the test to read.
class _NotificationPlugin {
  static const MethodChannel channel = MethodChannel(
    'dexterous.com/flutter/local_notifications',
  );

  final List<MethodCall> shown = [];
  final List<int> cancelledIds = [];

  /// While set, `show` records its call and completes only with this.
  Completer<void>? hold;

  void install() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          switch (call.method) {
            case 'initialize':
            case 'areNotificationsEnabled':
              return true;
            case 'show':
              shown.add(call);
              final pending = hold;
              if (pending != null) await pending.future;
              return null;
            case 'cancel':
              cancelledIds.add((call.arguments as Map)['id'] as int);
              return null;
            default:
              return null;
          }
        });
  }

  void remove() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  }

  static Map<Object?, Object?> argumentsOf(MethodCall call) =>
      call.arguments as Map<Object?, Object?>;

  static Map<Object?, Object?> androidDetailsOf(MethodCall call) =>
      argumentsOf(call)['platformSpecifics'] as Map<Object?, Object?>;
}

/// A connected connector whose frames go nowhere: the node is played by the
/// test through [handleFrameForTest].
class _QueueConnector extends MeshCoreConnector {
  _QueueConnector({super.messageFilterService});

  bool _closedForTest = false;
  @override
  void dispose() {
    // Some tests deliberately dispose before their registered cleanup.
    if (_closedForTest) {
      return;
    }
    _closedForTest = true;
    super.dispose();
  }

  final List<Uint8List> sent = [];

  /// Read as each CMD_SYNC_NEXT_MESSAGE goes out: how much of the watched
  /// history is stored at that moment.
  int Function()? countStored;
  final List<int> storedAtSyncNext = [];
  Future<void> Function()? beforeQueueRequest;

  @override
  bool get isConnected => true;

  @override
  Future<void> sendFrame(
    Uint8List data, {
    String? channelSendQueueId,
    bool expectsGenericAck = false,
    bool waitForGenericAck = false,
  }) async {
    sent.add(Uint8List.fromList(data));
    if (data.isNotEmpty && data[0] == cmdSyncNextMessage) {
      await beforeQueueRequest?.call();
      storedAtSyncNext.add(countStored?.call() ?? -1);
    }
  }

  int get syncRequests => storedAtSyncNext.length;
}

class _RecordingMessageFilter extends MessageFilterService {
  int evaluations = 0;

  @override
  FilterVerdict? evaluate({
    required String channelId,
    required String sender,
    required String text,
    DateTime? sentAt,
    DateTime? receivedAt,
    String? verifiedSenderKey,
    String? binaryPublicationKey,
    bool isAddressed = false,
  }) {
    evaluations++;
    return super.evaluate(
      channelId: channelId,
      sender: sender,
      text: text,
      sentAt: sentAt,
      receivedAt: receivedAt,
      verifiedSenderKey: verifiedSenderKey,
      binaryPublicationKey: binaryPublicationKey,
      isAddressed: isAddressed,
    );
  }
}

/// A connector past its handshake, with notifications on.
class _Harness {
  _Harness(this.connector, this.settings);

  final _QueueConnector connector;
  final AppSettingsService settings;

  static Future<_Harness> start({
    bool notifications = true,
    MessageFilterService? messageFilterService,
    int nodeSeed = 1,
  }) async {
    final connector = _QueueConnector(
      messageFilterService: messageFilterService,
    );
    addTearDown(connector.dispose);
    final settings = AppSettingsService();
    await settings.updateSettings(
      settings.settings.copyWith(
        notificationsEnabled: notifications,
        notifyOnNewMessage: true,
        notifyOnNewChannelMessage: true,
        notifyOnNewAdvert: false,
      ),
    );
    connector.attachAppSettingsServiceForTest(settings);
    // The handshake as a connection runs it: the request marks the answer
    // as the one that binds the stores to the node.
    await connector.refreshDeviceInfo();
    connector.handleFrameForTest(_selfInfoFrame(_key(nodeSeed), 'Me'));
    await _settle();
    expect(connector.selfPublicKeyHex, isNotEmpty);
    return _Harness(connector, settings);
  }

  Future<Contact> addContact(
    Uint8List key,
    String name, {
    int type = advTypeChat,
  }) async {
    connector.handleFrameForTest(_contactFrame(key, name, type: type));
    final hex = pubKeyToHex(key);
    await _waitFor(
      () => connector.getContactByPubKeyHex(hex) != null,
      'the contact $name',
    );
    return connector.getContactByPubKeyHex(hex)!;
  }

  Future<void> addChannel(int index, String name, Uint8List psk) async {
    connector.handleFrameForTest(_channelInfoFrame(index, name, psk));
    await _waitFor(
      () => connector.channels.any((channel) => channel.index == index),
      'the channel $name',
    );
    // The channel is listed before its history is read from the database,
    // and that read replaces the list in memory; let it finish first.
    await _settle();
  }
}

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final skip = await _sqliteProblem();
  const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
  final tempDir = Directory.systemTemp.createTempSync('mco_queue_notify_');
  final plugin = _NotificationPlugin();
  final aliceKey = _key(2);
  late MessageHistoryDatabase historyDatabase;

  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProvider, (_) async => tempDir.path);
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    plugin.install();
  });

  tearDownAll(() {
    plugin.remove();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProvider, null);
    tempDir.deleteSync(recursive: true);
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = false;
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    await MessageHistoryStorage.instance.resetForTesting();
    await MessageHistoryStorage.instance.initializeAndMigrate(
      databaseFactory: () => historyDatabase =
          MessageHistoryDatabase.withExecutor(NativeDatabase.memory()),
    );
    ChannelIdentities.instance.resetForTesting();
    await ChannelIdentities.instance.load();
    NotificationService().resetForTest();
    plugin.shown.clear();
    plugin.cancelledIds.clear();
    plugin.hold = null;
    for (final file in _notificationPngs(tempDir)) {
      file.deleteSync();
    }
  });

  tearDown(() async {
    ChannelIdentities.instance.resetForTesting();
    await MessageHistoryStorage.instance.resetForTesting();
    PrefsManager.reset();
  });

  for (final scenario in [(true, false), (true, true), (false, false)]) {
    final (enabled, duplicatesOnly) = scenario;
    test('cross-node backlog counts unique unread and summary messages '
        '(dedup=$enabled, duplicatesOnly=$duplicatesOnly)', () async {
      final harness = await _Harness.start();
      addTearDown(harness.settings.dispose);
      final connector = harness.connector;
      await harness.settings.updateSettings(harness.settings.settings.copyWith(
        sharedMessageHistoryMode: SharedMessageHistoryMode.channels,
        channelHistoryDeduplicationEnabled: enabled,
      ));
      final otherNode = pubKeyToHex(_key(93));
      final otherChannel = Channel(index: 7, name: 'Test', psk: _psk(1));
      await (ChannelStore()..setPublicKeyHex = otherNode).saveChannels([otherChannel]);
      final otherHistory = ChannelMessageStore()
        ..setPublicKeyHex = otherNode
        ..registerChannel(otherChannel);
      await otherHistory.saveChannelMessage(7, ChannelMessage(
        messageId: 'existing-other-node', senderName: 'Alice', text: 'Already seen',
        timestamp: DateTime.fromMillisecondsSinceEpoch(_timestamp * 1000),
        receivedAt: DateTime.utc(2026, 1, 1), isOutgoing: false,
        pathBytes: Uint8List.fromList([1]), pathLength: 1, pathHashWidth: 1,
      ));
      await connector.startInitialSyncForTest(maxChannels: 1);
      await connector.handleChannelInfoForTest(_channelInfoFrame(0, 'Test', _psk(1)));
      await _waitFor(() => connector.syncRequests == 1, 'the initial queue request');
      connector.handleFrameForTest(_channelMessageFrame(channelIndex: 0,
        timestampSeconds: _timestamp, senderName: 'Alice', text: 'Already seen'));
      await _waitFor(() => connector.syncRequests == 2, 'the request after the duplicate');
      if (!duplicatesOnly) {
        connector.handleFrameForTest(_channelMessageFrame(channelIndex: 0,
          timestampSeconds: _timestamp + 1, senderName: 'Alice', text: 'New publication'));
        await _waitFor(() => connector.syncRequests == 3, 'the request after the new post');
      }
      connector.handleFrameForTest([respCodeNoMoreMessages]);
      await _waitFor(() => connector.sent.any((frame) => frame.first == cmdGetContacts),
        'contact synchronization after the queue');
      connector.handleFrameForTest([respCodeEndOfContacts]);
      final channel = connector.channels.single;
      final expected = (enabled ? 0 : 1) + (duplicatesOnly ? 0 : 1);
      await _settle();
      expect(connector.getUnreadCountForChannelIndex(0), expected);
      final currentHistory = ChannelMessageStore()
        ..setPublicKeyHex = connector.selfPublicKeyHex
        ..registerChannel(channel);
      expect(await currentHistory.loadChannelMessages(0), hasLength(expected));
      if (expected == 0) {
        expect(plugin.shown, isEmpty, reason: 'duplicates do not produce a summary');
      } else {
        await _waitFor(() => plugin.shown.isNotEmpty, 'the initial-sync summary');
        expect(plugin.shown, hasLength(1));
        final call = plugin.shown.single;
        expect(_NotificationPlugin.androidDetailsOf(call)['channelId'], 'batch_summary');
        expect(_NotificationPlugin.argumentsOf(call)['body'], startsWith('$expected '));
      }
      if (enabled) {
        final canonical = (await otherHistory.loadChannelMessages(7)).single;
        expect(canonical.messageId, 'existing-other-node');
        expect(canonical.pathBytes, orderedEquals([1]));
        final directReadings = canonical.pathObservations.where(
          (observation) => observation.pathBytes.isEmpty,
        );
        expect(directReadings, hasLength(1));
        expect(directReadings.single.snr, 8.0);
        expect(canonical.repeatCount, 0);
      }
    }, skip: skip);
  }

  for (final contacts in [false, true]) {
    testWidgets('dispose cancels ${contacts ? 'contact' : 'queue'} sync timeout', (tester) async {
      final connector = _QueueConnector();
      addTearDown(connector.dispose);
      if (contacts) {
        await connector.getContacts(preserveExisting: true);
        expect(connector.sent.single.first, cmdGetContacts);
      } else {
        await connector.syncQueuedMessages();
        expect(connector.syncRequests, 1);
      }
      final sentBeforeDispose = connector.sent.length;
      connector.dispose();
      // Advance beyond both the queue (5 s) and contact (10 s) idle timeouts.
      await tester.pump(const Duration(seconds: 20));
      expect(connector.sent, hasLength(sentBeforeDispose));
      expect(tester.takeException(), isNull);
    });
  }

  group('the node\'s queue', () {
    Future<void> waitForInboxEmpty(String nodeKey) async {
      final deadline = DateTime.now().add(const Duration(seconds: 5));
      while ((await MessageHistoryStorage.instance.readPendingChannelFrames(nodeKey)).isNotEmpty) {
        if (DateTime.now().isAfter(deadline)) {
          fail('retained channel inbox did not finish');
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    }

    test('a failed inbox commit stops the destructive queue', () async {
      final harness = await _Harness.start(notifications: false);
      final connector = harness.connector;
      addTearDown(connector.dispose);
      await historyDatabase.customStatement(
        "CREATE TRIGGER reject_pending BEFORE INSERT ON pending_channel_frames "
        "BEGIN SELECT RAISE(ABORT, 'synthetic inbox failure'); END",
      );
      await connector.syncQueuedMessages();
      expect(connector.syncRequests, 1);
      connector.handleFrameForTest(_channelMessageFrame(
        channelIndex: 2, timestampSeconds: _timestamp,
        senderName: 'Alice', text: 'cannot retain',
      ));
      await _waitFor(() => !connector.isSyncingQueuedMessages, 'the failed queue to stop');
      expect(connector.syncRequests, 1);
      expect(await MessageHistoryStorage.instance.readPendingChannelFrames(connector.selfPublicKeyHex), isEmpty);
    });

    for (final format in ['legacy text', 'binary MCOtxt']) {
      test('$format is retained and replayed through its original parser', () async {
        final harness = await _Harness.start(notifications: false);
        final connector = harness.connector;
        addTearDown(connector.dispose);
        final Uint8List frame;
        if (format == 'legacy text') {
          final time = ByteData(4)..setUint32(0, _timestamp, Endian.little);
          frame = Uint8List.fromList([
            respCodeChannelMsgRecv, 2, 0xFF, txtTypePlain,
            ...time.buffer.asUint8List(), ...utf8.encode('Alice: retained text'), 0,
          ]);
        } else {
          final body = MCOtxtAppCodec.encodeBody(text: 'retained text', timestamp: _timestamp);
          final payload = ChannelAppDataHelper.encodeEnvelope(
            senderName: 'Alice', subtypeId: MCOtxtAppCodec.subtypeId,
            version: MCOtxtAppCodec.wireVersion, body: body,
          );
          final type = ChannelAppDataHelper.appDataType;
          frame = Uint8List.fromList([
            respCodeChannelDataRecv, 32, 0, 0, 2, 0xFF,
            type & 0xFF, type >> 8, payload.length, ...payload,
          ]);
        }
        await connector.syncQueuedMessages();
        connector.handleFrameForTest(frame);
        await _waitFor(() => connector.syncRequests == 2, 'the next request');
        connector.handleFrameForTest(Uint8List.fromList([respCodeNoMoreMessages]));
        expect(await MessageHistoryStorage.instance.readPendingChannelFrames(connector.selfPublicKeyHex), hasLength(1));
        await harness.addChannel(2, 'Recovered', _psk(1));
        await waitForInboxEmpty(connector.selfPublicKeyHex);
        final channel = connector.channels.singleWhere((channel) => channel.index == 2);
        expect(connector.getLoadedChannelMessages(channel).single.text, 'retained text');
      });
    }

    test('unknown channel is on disk before the next destructive request and replays once', () async {
      final harness = await _Harness.start(notifications: false);
      final connector = harness.connector;
      addTearDown(connector.dispose);
      final scope = connector.selfPublicKeyHex;
      final pendingAtRequest = <int>[];
      connector.beforeQueueRequest = () async {
        pendingAtRequest.add(
          (await MessageHistoryStorage.instance.readPendingChannelFrames(scope)).length,
        );
      };
      await connector.syncQueuedMessages();
      final frame = _channelMessageFrame(
        channelIndex: 2, timestampSeconds: _timestamp,
        senderName: 'Alice', text: 'retained text',
      );
      connector.handleFrameForTest(frame);
      await _waitFor(() => connector.syncRequests == 2, 'the next request after retention');
      expect(pendingAtRequest, [0, 1]);
      final retained = (await MessageHistoryStorage.instance.readPendingChannelFrames(scope)).single;
      expect(retained.frame, orderedEquals(frame));
      expect(connector.sent.where((frame) => frame.first == cmdGetChannel && frame[1] == 2), hasLength(1));
      connector.handleFrameForTest(Uint8List.fromList([respCodeNoMoreMessages]));

      await harness.addChannel(2, 'Recovered', _psk(1));
      await waitForInboxEmpty(scope);
      final channel = connector.channels.singleWhere((channel) => channel.index == 2);
      final loaded = connector.getLoadedChannelMessages(channel);
      expect(loaded.single.text, 'retained text');
      expect(loaded.single.receivedAt.millisecondsSinceEpoch, retained.receivedAt.millisecondsSinceEpoch);
      final history = ChannelMessageStore()..setPublicKeyHex = scope;
      history.registerChannel(channel);
      expect((await history.loadChannelMessages(2)).single.text, 'retained text');

      // Ordinary repeated delivery follows existing deduplication, not a second row.
      connector.handleFrameForTest(frame);
      await _settle();
      expect(await history.loadChannelMessages(2), hasLength(1));
      expect(plugin.shown, isEmpty);
    });

    test('known empty slots consume text and data queue responses without retaining them', () async {
      final harness = await _Harness.start();
      final connector = harness.connector;
      addTearDown(harness.settings.dispose);
      addTearDown(connector.dispose);
      const slot = 2;
      final scope = connector.selfPublicKeyHex;
      await connector.handleChannelInfoForTest(
        _channelInfoFrame(slot, '', Uint8List(16)),
      );

      final body = MCOtxtAppCodec.encodeBody(
        text: 'phantom data', timestamp: _timestamp + 1,
      );
      final payload = ChannelAppDataHelper.encodeEnvelope(
        senderName: 'Alice',
        subtypeId: MCOtxtAppCodec.subtypeId,
        version: MCOtxtAppCodec.wireVersion,
        body: body,
      );
      final type = ChannelAppDataHelper.appDataType;
      await connector.syncQueuedMessages();
      final frames = [
        _channelMessageFrame(
          channelIndex: slot,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'phantom text',
        ),
        Uint8List.fromList([
          respCodeChannelDataRecv, 32, 0, 0, slot, 0xFF,
          type & 0xFF, type >> 8, payload.length, ...payload,
        ]),
      ];
      for (final (i, frame) in frames.indexed) {
        connector.handleFrameForTest(frame);
        await _waitFor(
          () => connector.syncRequests == i + 2, 'the next queue request',
        );
      }
      connector.handleFrameForTest(Uint8List.fromList([respCodeNoMoreMessages]));

      expect(connector.channels, isEmpty);
      expect(connector.getUnreadCountForChannelIndex(slot), 0);
      expect(await MessageHistoryStorage.instance.readPendingChannelFrames(scope), isEmpty);
      expect((await historyDatabase.maintenanceStats()).channelMessages, 0);
      expect(plugin.shown, isEmpty);
      expect(
        connector.sent.where((frame) => frame.first == cmdGetChannel && frame[1] == slot),
        isEmpty,
      );
    });

    for (final suppress in [true, false]) {
      test('confirmed empty slot replay follows the switch (enabled=$suppress)', () async {
        final harness = await _Harness.start();
        final connector = harness.connector;
        addTearDown(harness.settings.dispose);
        addTearDown(connector.dispose);
        await harness.settings.setSuppressPhantomChannels(suppress);
        const slot = 2;
        final scope = connector.selfPublicKeyHex;
        await connector.syncQueuedMessages();
        connector.handleFrameForTest(_channelMessageFrame(
          channelIndex: slot,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'arrived before metadata',
        ));
        await _waitFor(() => connector.syncRequests == 2, 'retention before slot response');
        expect(await MessageHistoryStorage.instance.readPendingChannelFrames(scope), hasLength(1));
        connector.handleFrameForTest(Uint8List.fromList([respCodeNoMoreMessages]));

        final emptySlot = connector.handleChannelInfoForTest(
          _channelInfoFrame(slot, '', Uint8List(16)),
        );
        if (!suppress) {
          await emptySlot;
          expect(
            await MessageHistoryStorage.instance.readPendingChannelFrames(scope),
            hasLength(1),
          );
          expect(plugin.shown, isEmpty);
          return;
        }

        final reusedSlot = connector.handleChannelInfoForTest(
          _channelInfoFrame(slot, 'Named zero key', Uint8List(16)),
        );
        await Future.wait([emptySlot, reusedSlot]);
        expect(
          await MessageHistoryStorage.instance.readPendingChannelFrames(scope),
          isEmpty,
        );
        expect(plugin.shown, isEmpty);
        final channel = connector.channels.single;
        expect(connector.getLoadedChannelMessages(channel), isEmpty);
        connector.handleFrameForTest(_channelMessageFrame(
          channelIndex: slot,
          timestampSeconds: _timestamp + 10,
          senderName: 'Alice',
          text: 'legitimate text',
        ));
        await _waitFor(() => plugin.shown.length == 1, 'the configured channel notification');
        final history = ChannelMessageStore()
          ..setPublicKeyHex = scope
          ..registerChannel(channel);
        expect((await history.loadChannelMessages(slot)).single.text, 'legitimate text');
        expect(connector.getUnreadCountForChannelIndex(slot), 1);
      });
    }

    test('initial backlog retains direct frames before advancing and replays after reconnect', () async {
      final first = await _Harness.start(notifications: false);
      addTearDown(first.settings.dispose);
      final scope = first.connector.selfPublicKeyHex;
      final storage = MessageHistoryStorage.instance;
      final retainedAtRequest = <int>[];
      final directFrame = _contactMessageFrame(
        senderKey: aliceKey,
        timestampSeconds: _timestamp,
        text: 'retained direct message',
      );
      late final DateTime retainedAt;
      try {
        final connector = first.connector;
        connector.beforeQueueRequest = () async {
          retainedAtRequest.add(
            (await storage.readPendingContactFrames(scope)).length,
          );
        };
        await connector.startInitialSyncForTest(maxChannels: 1);
        await connector.handleChannelInfoForTest(
          _channelInfoFrame(0, 'Test', _psk(1)),
        );
        await _waitFor(() => connector.syncRequests == 1, 'initial queue request');
        expect(connector.isShowingQueuedMessageSyncProgress, isTrue);
        expect(connector.sent.any((frame) => frame.first == cmdGetContacts), isFalse);

        connector.handleFrameForTest(directFrame);
        await _waitFor(() => connector.syncRequests == 2, 'request after direct retention');
        expect(retainedAtRequest, [0, 1]);
        final retained = (await storage.readPendingContactFrames(scope)).single;
        expect(retained.frame, orderedEquals(directFrame));
        retainedAt = retained.receivedAt;
        expect(await storage.readPendingChannelFrames(scope), isEmpty);

        connector.handleFrameForTest(_channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'queued channel message',
        ));
        await _waitFor(() => connector.syncRequests == 3, 'request after channel save');
        expect(connector.getLoadedChannelMessages(connector.channels.single).single.text,
          'queued channel message');
        expect(connector.sent.any((frame) => frame.first == cmdGetContacts), isFalse);
      } finally {
        first.connector.dispose();
      }

      final restored = await _Harness.start(notifications: false);
      final connector = restored.connector;
      addTearDown(restored.settings.dispose);
      addTearDown(connector.dispose);
      await connector.startInitialSyncForTest(maxChannels: 1);
      await connector.handleChannelInfoForTest(
        _channelInfoFrame(0, 'Test', _psk(1)),
      );
      await _waitFor(() => connector.syncRequests == 1, 'queue request after reconnect');
      connector.handleFrameForTest([respCodeNoMoreMessages]);
      await _waitFor(() => connector.sent.any((frame) => frame.first == cmdGetContacts),
        'contact sync after the queue');
      expect(connector.isShowingQueuedMessageSyncProgress, isFalse);
      expect(await storage.readPendingContactFrames(scope), hasLength(1));

      final alice = await restored.addContact(aliceKey, 'Alice');
      final conversationLoad = Completer<void>();
      connector.setConversationLoadForTest(alice.publicKeyHex, conversationLoad.future);
      try {
        connector.handleFrameForTest([respCodeEndOfContacts]);
        await _waitFor(() => connector.packetReplayStateForTest.replaying,
          'contact replay after the contact list');
        expect(connector.isShowingQueuedMessageSyncProgress, isFalse);
      } finally {
        conversationLoad.complete();
      }
      await _waitFor(() async => (await storage.readPendingContactFrames(scope)).isEmpty,
        'retained frame committed to history');
      final history = MessageStore()..setPublicKeyHex = scope;
      final message = (await history.loadMessages(alice.publicKeyHex)).single;
      expect(message.text, 'retained direct message');
      expect(message.receivedAt, retainedAt);
      expect(connector.isShowingQueuedMessageSyncProgress, isFalse);
    });

    test('a replacement connector recovers an unresolved channel from the same node', () async {
      final first = await _Harness.start(notifications: false);
      final scope = first.connector.selfPublicKeyHex;
      try {
        await first.connector.syncQueuedMessages();
        first.connector.handleFrameForTest(_channelMessageFrame(
          channelIndex: 2, timestampSeconds: _timestamp,
          senderName: 'Alice', text: 'survives reconnect',
        ));
        await _waitFor(() => first.connector.syncRequests == 2, 'the retained frame');
        first.connector.handleFrameForTest(Uint8List.fromList([respCodeNoMoreMessages]));
        await _settle();
      } finally {
        first.connector.dispose();
      }
      final restored = await _Harness.start(notifications: false);
      addTearDown(restored.connector.dispose);
      expect(await MessageHistoryStorage.instance.readPendingChannelFrames(scope), hasLength(1));
      await restored.addChannel(2, 'Recovered', _psk(1));
      await waitForInboxEmpty(scope);
      final channel = restored.connector.channels.singleWhere((channel) => channel.index == 2);
      expect(restored.connector.getLoadedChannelMessages(channel).single.text, 'survives reconnect');
    });

    test('a queued direct message is in the history before the next request '
        'goes out, and the end of the queue asks for nothing more', () async {
      final harness = await _Harness.start();
      final connector = harness.connector;
      final alice = await harness.addContact(aliceKey, 'Alice');
      connector.countStored = () => connector.getLoadedMessages(alice).length;

      await connector.syncQueuedMessages();
      expect(connector.syncRequests, 1);

      connector.handleFrameForTest(
        _contactMessageFrame(
          senderKey: aliceKey,
          timestampSeconds: _timestamp,
          text: 'hello',
        ),
      );
      await _waitFor(() => connector.syncRequests == 2, 'the next request');

      expect(connector.getLoadedMessages(alice).single.text, 'hello');
      expect(
        connector.storedAtSyncNext,
        [0, 1],
        reason: 'the second request went out with the message stored',
      );
      await _waitFor(() => plugin.shown.length == 1, 'the notification');

      connector.handleFrameForTest(
        Uint8List.fromList([respCodeNoMoreMessages]),
      );
      await _settle();
      expect(connector.syncRequests, 2);

      // A message the node pushes outside a sync advances nothing.
      connector.handleFrameForTest(
        _contactMessageFrame(
          senderKey: aliceKey,
          timestampSeconds: _timestamp + 1,
          text: 'again',
        ),
      );
      await _waitFor(
        () => connector.getLoadedMessages(alice).length == 2,
        'the live message',
      );
      await _settle();
      expect(connector.syncRequests, 2);
    });

    test('a queued channel message is in the history before the next request '
        'goes out', () async {
      final harness = await _Harness.start();
      final connector = harness.connector;
      await harness.addChannel(0, 'Test', _psk(1));
      final channel = connector.channels.single;
      connector.countStored = () =>
          connector.getLoadedChannelMessages(channel).length;

      await connector.syncQueuedMessages();
      expect(connector.syncRequests, 1);

      connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _waitFor(() => connector.syncRequests == 2, 'the next request');

      expect(connector.getLoadedChannelMessages(channel).single.text, 'hello');
      expect(connector.storedAtSyncNext, [0, 1]);
      await _waitFor(() => plugin.shown.length == 1, 'the notification');

      connector.handleFrameForTest(
        Uint8List.fromList([respCodeNoMoreMessages]),
      );
      await _settle();
      expect(connector.syncRequests, 2);
    });

    test(
      'U27 baseline: a blocked post is committed before the next queue request',
      () async {
        final harness = await _Harness.start();
        final connector = harness.connector;
        addTearDown(harness.settings.dispose);
        addTearDown(connector.dispose);
        await harness.addChannel(0, 'Test', _psk(1));

        final history = ChannelMessageStore()
          ..setPublicKeyHex = connector.selfPublicKeyHex
          ..registerChannel(connector.channels.single);
        LegacySenderBlocker.instance.setEnabled(true);
        addTearDown(() => LegacySenderBlocker.instance.setEnabled(false));
        final blocked = BlockedSenders.instance;
        await blocked.blockName('Alice');
        try {
          final blockedAtRequest = <bool?>[];
          connector.beforeQueueRequest = () async {
            final page = await history.loadLatestChannelMessages(0, limit: 1);
            blockedAtRequest.add(page.isEmpty ? null : page.single.wasBlocked);
          };
          await connector.syncQueuedMessages();
          connector.handleFrameForTest(
            _channelMessageFrame(
              channelIndex: 0,
              timestampSeconds: _timestamp,
              senderName: 'Alice',
              text: 'blocked post',
            ),
          );
          await _waitFor(
            () => connector.syncRequests == 2,
            'the request after the blocked post was committed',
          );
          connector.handleFrameForTest(
            Uint8List.fromList([respCodeNoMoreMessages]),
          );
          await _settle();

          expect(blockedAtRequest, [null, true]);
          expect(connector.getUnreadCountForChannelIndex(0), 0);
          expect(plugin.shown, isEmpty);
          await blocked.unblock('Alice');
          final stored = (await history.loadChannelMessages(0)).single;
          expect(stored.text, 'blocked post');
          expect(stored.wasBlocked, isTrue);
        } finally {
          await blocked.unblock('Alice');
        }
      },
    );

    test('U27: a filtered queued post is persisted once without an alert', () async {
      final filter = _RecordingMessageFilter();
      addTearDown(filter.dispose);
      await filter.updateSettings(const MessageFilterSettings(enabled: true));
      await filter.replaceRules(const [
        FilterRule(id: 'ad', pattern: 'bonus', match: FilterRuleMatch.wholeWord),
      ]);
      final harness = await _Harness.start(messageFilterService: filter);
      final connector = harness.connector;
      addTearDown(harness.settings.dispose);
      addTearDown(connector.dispose);
      await harness.addChannel(0, 'Test', _psk(1));

      final history = ChannelMessageStore()
        ..setPublicKeyHex = connector.selfPublicKeyHex
        ..registerChannel(connector.channels.single);
      final filteredAtRequest = <bool?>[];
      connector.beforeQueueRequest = () async {
        final page = await history.loadLatestChannelMessages(0, limit: 1);
        filteredAtRequest.add(page.isEmpty ? null : page.single.isFiltered);
      };
      final frame = _channelMessageFrame(
        channelIndex: 0,
        timestampSeconds: _timestamp,
        senderName: 'Alice',
        text: 'Win a bonus',
      );
      await connector.syncQueuedMessages();
      connector.handleFrameForTest(frame);
      await _waitFor(() => connector.syncRequests == 2, 'the next request');
      connector.handleFrameForTest(Uint8List.fromList([respCodeNoMoreMessages]));
      await _settle();

      expect(filteredAtRequest, [null, true]);
      expect(connector.getUnreadCountForChannelIndex(0), 0);
      expect(plugin.shown, isEmpty);
      expect(filter.evaluations, 1);
      final first = (await history.loadChannelMessages(0)).single;
      expect(first.text, 'Win a bonus');
      expect(first.wasBlocked, isFalse);
      expect(
        first.filterVerdict,
        const FilterVerdict(reason: FilterReason.textRule, detail: 'bonus'),
      );

      await filter.replaceRules(const [
        FilterRule(id: 'new', pattern: 'different rule'),
      ]);
      connector.handleFrameForTest(frame);
      await _settle();
      final replayed = (await history.loadChannelMessages(0)).single;
      expect(replayed.messageId, first.messageId);
      expect(replayed.filterVerdict, first.filterVerdict);
      expect(filter.evaluations, 1);
      expect(connector.getUnreadCountForChannelIndex(0), 0);
      expect(plugin.shown, isEmpty);
    });
  }, skip: skip);

  test('U27d: manual spam feedback can filter a later channel post', () async {
    final filter = MessageFilterService(
      trainer: (_) async => const SpamModel({}, 8),
    );
    addTearDown(filter.dispose);
    await filter.updateSettings(
      const MessageFilterSettings(enabled: true, learning: true),
    );
    final harness = await _Harness.start(messageFilterService: filter);
    final connector = harness.connector;
    addTearDown(harness.settings.dispose);
    addTearDown(connector.dispose);
    await harness.addChannel(0, 'Test', _psk(1));
    final channel = connector.channels.single;
    final history = ChannelMessageStore()
      ..setPublicKeyHex = connector.selfPublicKeyHex
      ..registerChannel(channel);

    const texts = ['buy cheap radios', 'claim a free prize', 'weather is nice'];
    for (final (i, text) in texts.indexed) {
      connector.handleFrameForTest(_channelMessageFrame(
        channelIndex: channel.index,
        timestampSeconds: _timestamp + i * 10,
        senderName: 'Alice',
        text: text,
      ));
      await _waitFor(() => plugin.shown.length == i + 1, 'initial notification');
    }
    filter.flushRecentClean();
    await _waitFor(() async {
      final examples = await historyDatabase.readFilterTrainingExamples();
      return texts.every((text) => examples.any(
        (example) => example.sender == 'alice' &&
            example.text == text && !example.spam,
      ));
    }, 'the three clean examples in SQLite');

    final initial = await history.loadChannelMessages(channel.index);
    for (final text in texts.take(2)) {
      final message = initial.singleWhere((message) => message.text == text);
      expect(
        await connector.setChannelMessageFilterVerdict(
          channel,
          message,
          const FilterVerdict(reason: FilterReason.manual),
        ),
        isTrue,
      );
    }

    await _waitFor(
      () => filter.evaluate(
        channelId: channel.storageId!,
        sender: 'Alice',
        text: 'another spam post',
      )?.reason == FilterReason.learned,
      'the learned model',
    );
    final examples = await historyDatabase.readFilterTrainingExamples();
    for (final (index, text) in texts.indexed) {
      expect(
        examples
            .where((example) => example.sender == 'alice' && example.text == text)
            .map((example) => example.spam),
        [index < 2],
        reason: 'training label for "$text"',
      );
    }
    final unreadBefore = connector.getUnreadCountForChannelIndex(channel.index);
    connector.handleFrameForTest(_channelMessageFrame(
      channelIndex: channel.index,
      timestampSeconds: _timestamp + 30,
      senderName: 'Alice',
      text: 'another spam post',
    ));
    await _settle();

    final saved = await history.loadChannelMessages(channel.index);
    expect(saved, hasLength(4));
    expect(saved.last.filterVerdict?.reason, FilterReason.learned);
    expect(saved.last.text, 'another spam post');
    expect(connector.getUnreadCountForChannelIndex(channel.index), unreadBefore);
    expect(plugin.shown, hasLength(3));
  }, skip: skip);

  test('U27c: a second publication is hidden but a packet copy stays merged', () async {
    final filter = _RecordingMessageFilter();
    addTearDown(filter.dispose);
    await filter.updateSettings(
      const MessageFilterSettings(enabled: true, duplicates: true),
    );
    final harness = await _Harness.start(messageFilterService: filter);
    final connector = harness.connector;
    addTearDown(harness.settings.dispose);
    addTearDown(connector.dispose);
    await harness.addChannel(0, 'Test', _psk(1));
    final channel = connector.channels.single;
    final history = ChannelMessageStore()
      ..setPublicKeyHex = connector.selfPublicKeyHex
      ..registerChannel(channel);
    const text = 'Anyone on the hill repeater?';
    Uint8List publication(int timestampSeconds) => _channelMessageFrame(
      channelIndex: 0,
      timestampSeconds: timestampSeconds,
      senderName: 'Alice',
      text: text,
    );

    connector.handleFrameForTest(publication(_timestamp));
    await _settle();
    connector.handleFrameForTest(publication(_timestamp));
    await _settle();
    expect((await history.loadChannelMessages(0)).single.isFiltered, isFalse);
    expect(filter.evaluations, 1);
    expect(connector.getUnreadCountForChannelIndex(0), 1);
    expect(plugin.shown, hasLength(1));

    connector.handleFrameForTest(publication(_timestamp + 10));
    await _settle();
    final messages = await history.loadChannelMessages(0);
    expect(messages, hasLength(2));
    expect(messages.first.isFiltered, isFalse);
    expect(messages.last.filterVerdict?.reason, FilterReason.duplicate);
    expect(messages.last.text, text);
    expect(filter.evaluations, 2);
    expect(connector.getUnreadCountForChannelIndex(0), 1);
    expect(plugin.shown, hasLength(1));
  }, skip: skip);

  test('U33: a replay from another radio slot is not a new publication',
      () async {
    final filter = MessageFilterService();
    addTearDown(filter.dispose);
    await filter.updateSettings(
      const MessageFilterSettings(enabled: true, duplicates: true),
    );

    const text = 'Anyone on the hill repeater?';
    Future<List<ChannelMessage>> receive(
      int nodeSeed,
      int slot,
      List<int> timestamps,
    ) async {
      final harness = await _Harness.start(
        notifications: false,
        messageFilterService: filter,
        nodeSeed: nodeSeed,
      );
      final connector = harness.connector;
      addTearDown(harness.settings.dispose);
      addTearDown(connector.dispose);
      await harness.addChannel(slot, 'Test', _psk(1));
      final history = ChannelMessageStore()
        ..setPublicKeyHex = connector.selfPublicKeyHex
        ..registerChannel(connector.channels.single);
      for (final timestamp in timestamps) {
        connector.handleFrameForTest(_channelMessageFrame(
          channelIndex: slot,
          timestampSeconds: timestamp,
          senderName: 'Alice',
          text: text,
        ));
        await _settle();
      }
      return history.loadChannelMessages(slot);
    }

    final original = await receive(1, 0, [_timestamp]);
    expect(original.single.filterVerdict, isNull);
    final replayAndResend = await receive(8, 3, [_timestamp, _timestamp + 10]);
    expect(replayAndResend, hasLength(2));
    expect(replayAndResend.first.filterVerdict, isNull);
    expect(replayAndResend.last.filterVerdict?.reason, FilterReason.duplicate);
  }, skip: skip);

  test('U33: replies and plain mentions of our node remain visible', () async {
    final filter = MessageFilterService();
    addTearDown(filter.dispose);
    await filter.updateSettings(
      const MessageFilterSettings(enabled: true, duplicates: true),
    );
    final harness = await _Harness.start(
      notifications: false,
      messageFilterService: filter,
    );
    final connector = harness.connector;
    addTearDown(harness.settings.dispose);
    addTearDown(connector.dispose);
    await harness.addChannel(0, 'Test', _psk(1));
    final history = ChannelMessageStore()
      ..setPublicKeyHex = connector.selfPublicKeyHex
      ..registerChannel(connector.channels.single);

    const text = 'Anyone on the hill repeater?';
    final texts = [
      '@[Me] $text',
      '@[Other] $text',
      '$text @Me',
      '$text @Me',
      text,
      text,
    ];
    for (final (index, body) in texts.indexed) {
      connector.handleFrameForTest(_channelMessageFrame(
        channelIndex: 0,
        timestampSeconds: _timestamp + index * 10,
        senderName: 'Alice',
        text: body,
      ));
      await _settle();
    }

    final saved = await history.loadChannelMessages(0);
    expect(saved, hasLength(texts.length));
    expect(saved.first.replyToSenderName, 'Me');
    expect(saved.take(5).every((message) => !message.isFiltered), isTrue);
    expect(saved.last.filterVerdict?.reason, FilterReason.duplicate);
  }, skip: skip);

  test('deduplicated preview follows reception after persisted history reload', () async {
    final filter = MessageFilterService();
    addTearDown(filter.dispose);
    await filter.updateSettings(
      const MessageFilterSettings(enabled: true, hideFiltered: true),
    );
    final harness = await _Harness.start(messageFilterService: filter);
    addTearDown(harness.settings.dispose);
    final connector = harness.connector;
    await harness.settings.updateSettings(harness.settings.settings.copyWith(
      sharedMessageHistoryMode: SharedMessageHistoryMode.channels,
      channelHistoryDeduplicationEnabled: true,
    ));
    await harness.addChannel(0, 'Test', _psk(1));
    final channel = connector.channels.single;
    final history = ChannelMessageStore()
      ..setPublicKeyHex = connector.selfPublicKeyHex
      ..registerChannel(channel);
    final now = DateTime.utc(2026, 1, 2, 15);
    final older = ChannelMessage(
      channelIndex: 0, messageId: 'old-reception', senderName: 'Alice',
      text: 'Old reception with an ahead sender clock',
      timestamp: now.add(const Duration(days: 1)),
      receivedAt: now.subtract(const Duration(hours: 22)), isOutgoing: false,
    );
    final fresh = ChannelMessage(
      channelIndex: 0, messageId: 'fresh-reception', senderName: 'Bob',
      text: 'Just received', timestamp: now, receivedAt: now, isOutgoing: false,
    );
    for (final reload in [false, true]) {
      final messages = reload
          ? await history.loadChannelMessages(0)
          : [older, fresh];
      connector.setChannelMessagesForTest(0, messages);
      expect(connector.getChannelMessages(channel).last.messageId,
          older.messageId);
      expect(connector.latestChannelPreviewMessage(channel)?.messageId,
          fresh.messageId);
      if (!reload) await history.saveChannelMessages(0, messages);
    }
    connector.setChannelMessagesForTest(0, [
      older, fresh.copyWith(
        filterVerdict: const FilterVerdict(reason: FilterReason.manual),
      ),
    ]);
    expect(connector.latestChannelPreviewMessage(channel)?.messageId,
        older.messageId);
    connector.setChannelMessagesForTest(0, [
      older.copyWith(
        filterVerdict: const FilterVerdict(reason: FilterReason.manual),
      ),
      fresh.copyWith(
        filterVerdict: const FilterVerdict(reason: FilterReason.manual),
      ),
    ]);
    expect(connector.latestChannelPreviewMessage(channel), isNull);
  }, skip: skip);

  test('U27b: hiding a page keeps its SQL cursor and the preview', () async {
    final filter = MessageFilterService();
    addTearDown(filter.dispose);
    await filter.updateSettings(
      const MessageFilterSettings(enabled: true, hideFiltered: true),
    );
    final harness = await _Harness.start(messageFilterService: filter);
    final connector = harness.connector;
    addTearDown(harness.settings.dispose);
    addTearDown(connector.dispose);
    await harness.addChannel(0, 'Test', _psk(1));
    final channel = connector.channels.single;
    final history = ChannelMessageStore()
      ..setPublicKeyHex = connector.selfPublicKeyHex
      ..registerChannel(channel);
    final time = DateTime.utc(2026, 1, 1);
    final older = ChannelMessage(
      channelIndex: channel.index,
      messageId: 'older',
      senderName: 'Alice',
      text: 'normal conversation',
      timestamp: time,
      receivedAt: time,
      isOutgoing: false,
    );
    const verdict = FilterVerdict(reason: FilterReason.manual);
    final newest = ChannelMessage(
      channelIndex: channel.index,
      messageId: 'newest',
      senderName: 'Bob',
      text: 'filtered body',
      timestamp: time.add(const Duration(seconds: 1)),
      receivedAt: time.add(const Duration(seconds: 1)),
      isOutgoing: false,
      filterVerdict: verdict,
    );
    await history.saveChannelMessages(channel.index, [older, newest]);
    connector.setChannelMessagesForTest(channel.index, [newest]);

    expect(connector.getChannelMessageTimeline(channel), isEmpty);
    expect(connector.getChannelMergedMessages(channel).single.messageId, 'newest');
    expect(connector.latestChannelPreviewMessage(channel), isNull);

    final page = await connector.loadOlderChannelMessages(channel.index, count: 1);
    expect(page.single.messageId, 'older');
    expect(connector.getChannelMessageTimeline(channel).single.messageId, 'older');
    expect(connector.latestChannelPreviewMessage(channel)?.messageId, 'older');

    await filter.updateSettings(
      filter.settings.copyWith(excludedChannelIds: {channel.storageId!}),
    );
    expect(connector.getChannelMessageTimeline(channel), hasLength(2));
    expect(connector.latestChannelPreviewMessage(channel)?.messageId, 'newest');
    await filter.updateSettings(
      filter.settings.copyWith(excludedChannelIds: const {}),
    );
    expect(connector.getChannelMessageTimeline(channel), hasLength(1));

    expect(
      await connector.setChannelMessageFilterVerdict(channel, newest, null),
      isTrue,
    );
    expect(connector.getChannelMessageTimeline(channel), hasLength(2));
    expect(
      await connector.setChannelMessageFilterVerdict(channel, newest, verdict),
      isTrue,
    );
    final saved = await history.loadChannelMessages(channel.index);
    expect(saved.map((message) => message.messageId), ['older', 'newest']);
    expect(saved.first.text, older.text);
    expect(saved.last.text, newest.text);
    expect(saved.last.filterVerdict, verdict);
    expect(saved.last.wasBlocked, isFalse);
  }, skip: skip);

  test('U34 baseline: only inactive conversations count new posts as unread', () async {
    final harness = await _Harness.start(notifications: false);
    final connector = harness.connector;
    addTearDown(harness.settings.dispose);
    addTearDown(connector.dispose);
    final contact = await harness.addContact(aliceKey, 'Alice');
    await harness.addChannel(0, 'Test', _psk(1));
    final channel = connector.channels.single;
    await connector.loadUnreadState();

    Future<void> receive(int number) async {
      connector.handleFrameForTest(_contactMessageFrame(
        senderKey: aliceKey,
        timestampSeconds: _timestamp + number,
        text: 'Direct post $number',
      ));
      connector.handleFrameForTest(_channelMessageFrame(
        channelIndex: channel.index,
        timestampSeconds: _timestamp + number,
        senderName: 'Alice',
        text: 'Channel post $number',
      ));
      await _waitFor(() =>
          connector.getLoadedMessages(contact).length == number &&
          connector.getLoadedChannelMessages(channel).length == number,
        'both incoming posts');
    }

    connector.setActiveContact(contact.publicKeyHex);
    connector.setActiveChannel(channel.index);
    await _settle();
    await receive(1);
    expect(connector.getUnreadCountForContact(contact), 0);
    expect(connector.getUnreadCountForChannel(channel), 0);

    connector.setActiveContact(null);
    connector.setActiveChannel(null);
    await receive(2);
    expect(connector.getUnreadCountForContact(contact), 1);
    expect(connector.getUnreadCountForChannel(channel), 1);

    connector.setActiveContact(contact.publicKeyHex);
    connector.setActiveChannel(channel.index);
    expect(connector.getUnreadCountForContact(contact), 0);
    expect(connector.getUnreadCountForChannel(channel), 0);
  }, skip: skip);

  test('U34: covered chat routes count incoming posts until the user returns', () async {
    final harness = await _Harness.start(notifications: false);
    final connector = harness.connector;
    addTearDown(harness.settings.dispose);
    addTearDown(connector.dispose);
    final contact = await harness.addContact(aliceKey, 'Alice');
    await harness.addChannel(0, 'Test', _psk(1));
    final channel = connector.channels.single;
    await connector.loadUnreadState();

    var visible = true;
    addTearDown(connector.trackContactChatRoute(contact.publicKeyHex, () => visible));
    addTearDown(connector.trackChannelChatRoute(channel.index, () => visible));
    connector.setActiveContact(contact.publicKeyHex);
    connector.setActiveChannel(channel.index);
    await _settle();

    visible = false;
    connector.handleFrameForTest(_contactMessageFrame(
      senderKey: aliceKey,
      timestampSeconds: _timestamp,
      text: 'Direct post while covered',
    ));
    connector.handleFrameForTest(_channelMessageFrame(
      channelIndex: channel.index,
      timestampSeconds: _timestamp,
      senderName: 'Alice',
      text: 'Channel post while covered',
    ));
    await _waitFor(() =>
        connector.getLoadedMessages(contact).isNotEmpty &&
        connector.getLoadedChannelMessages(channel).isNotEmpty,
      'both covered conversations');
    expect(connector.getUnreadCountForContact(contact), 1);
    expect(connector.getUnreadCountForChannel(channel), 1);

    visible = true;
    connector.setActiveContact(contact.publicKeyHex);
    connector.setActiveChannel(channel.index);
    expect(connector.getUnreadCountForContact(contact), 0);
    expect(connector.getUnreadCountForChannel(channel), 0);
  }, skip: skip);

  test('U34: bulk delete resolves projected rows and preserves unloaded history', () async {
    final harness = await _Harness.start();
    final connector = harness.connector;
    addTearDown(harness.settings.dispose);
    addTearDown(connector.dispose);
    await harness.addChannel(0, 'Test', _psk(1));
    final channel = connector.channels.single;
    final history = ChannelMessageStore()
      ..setPublicKeyHex = connector.selfPublicKeyHex
      ..registerChannel(channel);
    final other = ChannelMessageStore()
      ..setPublicKeyHex = List.filled(32, 'ee').join()
      ..registerChannel(channel);
    ChannelMessage post(String id, int second) {
      final time = DateTime.utc(2026, 1, 1, 0, 0, second);
      return ChannelMessage(
        channelIndex: channel.index,
        messageId: id,
        senderName: 'Alice',
        text: 'Post $id',
        timestamp: time,
        receivedAt: time,
        isOutgoing: false,
      );
    }

    final older = post('older', 0);
    final first = post('first', 1);
    final second = post('second', 2);
    final shared = post('shared', 3);
    await history.saveChannelMessages(channel.index, [older, first, second]);
    await other.saveChannelMessages(channel.index, [first, shared]);
    connector.setChannelMessagesForTest(channel.index, [first, second]);
    connector.scheduleChannelMessage(
      channel,
      'Delayed post',
      inputText: 'Delayed post',
      delaySeconds: 120,
      region: '',
    );
    final pending = connector.getPendingChannelMessages(channel.index).single;

    final deleted = await connector.deleteSelectedChannelMessages(channel, [
      first,
      second.copyWith(filterVerdict: const FilterVerdict(reason: FilterReason.textRule)),
      shared.copyWith(sharedHistorySourceName: 'Another node'),
      pending,
    ]);
    expect(deleted, isTrue);
    expect(connector.getLoadedChannelMessages(channel), isEmpty);
    expect(connector.getPendingChannelMessages(channel.index), isEmpty);
    expect(connector.pendingChannelSendAt(pending.messageId), isNull);
    expect((await history.loadChannelMessages(channel.index)).single.messageId, 'older');
    expect(
      (await other.loadChannelMessages(channel.index)).map((message) => message.messageId),
      ['first', 'shared'],
    );
  }, skip: skip);

  test('U27e: current rules project immediately and persist after flush', () async {
    final filter = MessageFilterService();
    addTearDown(filter.dispose);
    await filter.updateSettings(
      const MessageFilterSettings(enabled: true, hideFiltered: true),
    );
    final harness = await _Harness.start(messageFilterService: filter);
    final connector = harness.connector;
    addTearDown(harness.settings.dispose);
    addTearDown(connector.dispose);
    await harness.addChannel(0, 'Test', _psk(1));
    final channel = connector.channels.single;
    final history = ChannelMessageStore()
      ..setPublicKeyHex = connector.selfPublicKeyHex
      ..registerChannel(channel);
    final time = DateTime.utc(2026, 1, 1);
    ChannelMessage post(String id, int seconds, {FilterVerdict? verdict}) {
      final at = time.add(Duration(seconds: seconds));
      return ChannelMessage(
        channelIndex: channel.index,
        messageId: id,
        senderName: 'Alice',
        text: 'buy this now',
        timestamp: at,
        receivedAt: at,
        isOutgoing: false,
        filterVerdict: verdict,
      );
    }

    const manual = FilterVerdict(reason: FilterReason.manual);
    final older = post('older', 0);
    final marked = post('manual', 1, verdict: manual);
    final newest = post('newest', 2);
    await history.saveChannelMessages(channel.index, [older, marked, newest]);
    connector.setChannelMessagesForTest(channel.index, [marked, newest]);

    List<String> visibleIds() => connector
        .getChannelMessageTimeline(channel)
        .map((message) => message.messageId)
        .toList();

    expect(visibleIds(), ['newest']);
    expect(
      (await history.loadChannelMessages(channel.index))
          .map((message) => message.filterVerdict),
      [null, manual, null],
    );

    const rules = [FilterRule(id: 'sales', pattern: 'buy this')];
    await filter.replaceRules(rules);
    expect(visibleIds(), isEmpty);
    expect(connector.latestChannelPreviewMessage(channel), isNull);

    final page = await connector.loadOlderChannelMessages(
      channel.index,
      count: 1,
    );
    expect(page.map((message) => message.messageId), [older.messageId]);
    expect(visibleIds(), isEmpty);
    expect(
      connector.getChannelMergedMessages(channel).first.filterVerdict?.reason,
      FilterReason.textRule,
    );

    await connector.flushChannelRuleVerdicts();
    const sales = FilterVerdict(reason: FilterReason.textRule, detail: 'buy this');
    final persisted = await history.loadChannelMessages(channel.index);
    expect(
      persisted.map((message) => message.filterVerdict),
      [sales, manual, sales],
    );
    expect(
      persisted.map((message) => message.text),
      everyElement('buy this now'),
    );
    expect(visibleIds(), isEmpty);

    final reviewed = connector.getLoadedFilteredChannelMessages(channel).first;
    expect(reviewed.messageId, newest.messageId);
    expect(
      await connector.setChannelMessageFilterVerdict(channel, reviewed, null),
      isTrue,
    );
    expect(visibleIds(), ['newest']);
    final restored = await history.loadChannelMessages(channel.index);
    expect(restored.last.filterRestored, isTrue);
    connector.setChannelMessagesForTest(channel.index, restored);
    expect(visibleIds(), ['newest']);
    expect(connector.latestChannelPreviewMessage(channel)?.messageId, 'newest');

    await filter.replaceRules(const []);
    expect(visibleIds(), ['older', 'newest']);
    await connector.flushChannelRuleVerdicts();
    final afterRemoval = await history.loadChannelMessages(channel.index);
    expect(
      afterRemoval.map((message) => message.filterVerdict),
      [null, manual, null],
    );
    expect(afterRemoval.last.filterRestored, isTrue);
    expect(
      connector.getLoadedFilteredChannelMessages(channel).single.filterVerdict,
      manual,
    );
    expect(connector.getUnreadCountForChannelIndex(channel.index), 0);
    expect(plugin.shown, isEmpty);
  }, skip: skip);

  group('U05 baseline: fork channel mute and mentions', () {
    for (final sample in [
      (label: 'unmuted ordinary text', muted: false, text: 'hello', shown: true),
      (label: 'muted ordinary text', muted: true, text: 'hello', shown: false),
      (label: 'muted inline self mention', muted: true, text: 'hello @[Me]', shown: true),
      (label: 'muted mention with spaces and case', muted: true, text: 'hello @[ mE ]', shown: true),
      (label: 'muted different full name', muted: true, text: 'hello @[Member]', shown: false),
      (label: 'muted plain at-name now has the mention exception', muted: true, text: 'hello @Me', shown: true),
    ]) {
      test(sample.label, () async {
        final harness = await _Harness.start();
        addTearDown(harness.connector.dispose);
        addTearDown(harness.settings.dispose);
        await harness.addChannel(0, 'Test', _psk(1));
        if (sample.muted) {
          await harness.settings.muteChannel('Test');
        }
        harness.connector.handleFrameForTest(_channelMessageFrame(
          channelIndex: 0, timestampSeconds: _timestamp,
          senderName: 'Alice', text: sample.text,
        ));
        final channel = harness.connector.channels.singleWhere((c) => c.index == 0);
        await _waitFor(
          () => harness.connector.getLoadedChannelMessages(channel).length == 1,
          'the persisted channel message',
        );
        if (sample.shown) {
          await _waitFor(() => plugin.shown.length == 1, 'the mention notification');
        } else {
          await _settle();
          expect(plugin.shown, isEmpty);
        }
        expect(plugin.shown, hasLength(sample.shown ? 1 : 0));
        // Notification filtering must not discard the received history row.
        expect(harness.connector.getLoadedChannelMessages(channel), hasLength(1));
      });
    }

    for (final text in ['hello', 'hello @[Me]', 'hello @Me']) {
      test('fully muted channel suppresses even mentions: $text', () async {
        final harness = await _Harness.start();
        addTearDown(harness.connector.dispose);
        addTearDown(harness.settings.dispose);
        await harness.addChannel(0, 'Test', _psk(1));
        await harness.settings.setChannelNotificationMode('Test', ChannelNotificationMode.muted);
        harness.connector.handleFrameForTest(_channelMessageFrame(
          channelIndex: 0, timestampSeconds: _timestamp,
          senderName: 'Alice', text: text,
        ));
        final channel = harness.connector.channels.singleWhere((c) => c.index == 0);
        await _waitFor(
          () => harness.connector.getLoadedChannelMessages(channel).length == 1,
          'the silenced channel history row',
        );
        await _settle();
        expect(plugin.shown, isEmpty);
      });
    }

    test('muted channel accepts its configured sender name', () async {
      final harness = await _Harness.start();
      addTearDown(harness.connector.dispose);
      addTearDown(harness.settings.dispose);
      await harness.addChannel(0, 'Test', _psk(1));
      await harness.connector.setChannelSenderName(0, 'Alias');
      await harness.settings.muteChannel('Test');
      harness.connector.handleFrameForTest(_channelMessageFrame(
        channelIndex: 0, timestampSeconds: _timestamp,
        senderName: 'Alice', text: 'hello @[ Alias ]',
      ));
      await _waitFor(() => plugin.shown.length == 1, 'the channel alias mention');
      expect(_NotificationPlugin.argumentsOf(plugin.shown.single)['payload'], 'channel:0');
    });

    test('completed channel sync links a rename and keeps the old name mute', () async {
      final harness = await _Harness.start();
      addTearDown(harness.connector.dispose);
      addTearDown(harness.settings.dispose);
      await harness.addChannel(0, 'Before', _psk(1));
      final before = harness.connector.channels.singleWhere((c) => c.index == 0);
      final beforeIdentity = ChannelIdentity.of(before)!;
      await harness.settings.muteChannel('Before');
      // External renames are reconciled from complete channel lists, not
      // isolated unsolicited slot frames (which may be part of a slot move).
      await harness.connector.getChannels(maxChannels: 1, force: true);
      await harness.addChannel(0, 'After', _psk(1));
      await _waitFor(
        () => !harness.connector.isSyncingChannels,
        'the completed channel sync and identity reconciliation',
      );
      final after = harness.connector.channels.singleWhere((c) => c.index == 0);
      final afterIdentity = ChannelIdentity.of(after)!;
      expect(ChannelIdentities.instance.sameChannel(beforeIdentity, afterIdentity), isTrue);
      expect(ChannelIdentities.instance.namesOf(afterIdentity), contains('Before'));
      harness.connector.handleFrameForTest(_channelMessageFrame(
        channelIndex: 0, timestampSeconds: _timestamp,
        senderName: 'Alice', text: 'ordinary text after rename',
      ));
      final channel = harness.connector.channels.singleWhere((c) => c.index == 0);
      await _waitFor(
        () => harness.connector.getLoadedChannelMessages(channel).length == 1,
        'the renamed channel message',
      );
      await _settle();
      expect(plugin.shown, isEmpty);
    });
  }, skip: skip);

  group('what a notification says', () {
    test('U06c1: a location summary keeps the original channel text in SQL', () async {
      const original = 'm:45.5,-122.6|Camp|poi';
      final harness = await _Harness.start();
      await harness.addChannel(0, 'Test', _psk(1));
      harness.connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: original,
        ),
      );
      await _waitFor(() => plugin.shown.length == 1, 'the location notification');
      final args = _NotificationPlugin.argumentsOf(plugin.shown.single);
      expect(args['body'], 'Alice: Shared a location: Camp');
      expect(args['payload'], 'channel:0');
      final channel = harness.connector.channels.singleWhere((c) => c.index == 0);
      expect(harness.connector.getLoadedChannelMessages(channel).single.text, original);
      final history = ChannelMessageStore()
        ..setPublicKeyHex = harness.connector.selfPublicKeyHex;
      history.registerChannel(channel);
      expect((await history.loadChannelMessages(0)).single.text, original);
    });

    test('a direct message names the contact, quotes the text and opens '
        'the chat', () async {
      final harness = await _Harness.start();
      await harness.addContact(aliceKey, 'Alice');

      harness.connector.handleFrameForTest(
        _contactMessageFrame(
          senderKey: aliceKey,
          timestampSeconds: _timestamp,
          text: 'hello',
        ),
      );
      await _waitFor(() => plugin.shown.length == 1, 'the notification');

      final arguments = _NotificationPlugin.argumentsOf(plugin.shown.single);
      expect(arguments['title'], 'Alice');
      expect(arguments['body'], 'hello');
      expect(arguments['payload'], 'message:${pubKeyToHex(aliceKey)}');
    });

    for (final (scenario, lifecycle, visible, sameChat) in [
      ('visible sender', AppLifecycleState.resumed, true, true),
      ('covered sender', AppLifecycleState.resumed, false, true),
      ('different chat', AppLifecycleState.resumed, true, false),
      ('backgrounded chat', AppLifecycleState.paused, true, true),
    ]) {
      test('Android direct notification with $scenario', () async {
        final binding = TestWidgetsFlutterBinding.ensureInitialized();
        final previous = binding.lifecycleState ?? AppLifecycleState.detached;
        binding.handleAppLifecycleStateChanged(lifecycle);
        addTearDown(() => binding.handleAppLifecycleStateChanged(previous));

        final harness = await _Harness.start();
        final connector = harness.connector;
        addTearDown(harness.settings.dispose);
        addTearDown(connector.dispose);
        final sender = await harness.addContact(aliceKey, 'Alice');
        final openChat = sameChat
            ? sender
            : await harness.addContact(_key(3), 'Bob');
        addTearDown(
          connector.trackContactChatRoute(openChat.publicKeyHex, () => visible),
        );
        connector.setActiveContact(openChat.publicKeyHex);
        await _settle();

        connector.handleFrameForTest(_contactMessageFrame(
          senderKey: aliceKey,
          timestampSeconds: _timestamp,
          text: 'hello',
        ));
        final history = MessageStore()
          ..setPublicKeyHex = connector.selfPublicKeyHex;
        await _waitFor(
          () async => (await history.loadMessages(sender.publicKeyHex))
              .any((message) => message.text == 'hello'),
          'the stored direct message',
        );

        if (sameChat && visible && lifecycle == AppLifecycleState.resumed) {
          await _settle();
          expect(plugin.shown, isEmpty);
        } else {
          await _waitFor(() => plugin.shown.length == 1, 'the notification');
          final arguments = _NotificationPlugin.argumentsOf(plugin.shown.single);
          expect(arguments['payload'], 'message:${sender.publicKeyHex}');
        }
      });
    }

    test('a room post names the room', () async {
      final harness = await _Harness.start();
      final roomKey = _key(3);
      await harness.addContact(roomKey, 'Room', type: advTypeRoom);

      harness.connector.handleFrameForTest(
        _contactMessageFrame(
          senderKey: roomKey,
          timestampSeconds: _timestamp,
          text: 'hello',
          roomAuthorPrefix: Uint8List.fromList([1, 2, 3, 4]),
        ),
      );
      await _waitFor(() => plugin.shown.length == 1, 'the notification');

      final arguments = _NotificationPlugin.argumentsOf(plugin.shown.single);
      expect(arguments['title'], 'Room');
      expect(arguments['body'], 'hello');
      expect(arguments['payload'], 'message:${pubKeyToHex(roomKey)}');
    });

    for (final (scenario, lifecycle, visible, sameChannel, suppress) in [
      ('visible channel', AppLifecycleState.resumed, true, true, true),
      ('visible inactive window', AppLifecycleState.inactive, true, true, true),
      ('covered channel', AppLifecycleState.resumed, false, true, false),
      ('different channel', AppLifecycleState.resumed, true, false, false),
      ('backgrounded channel', AppLifecycleState.paused, true, true, false),
      ('hidden channel', AppLifecycleState.hidden, true, true, false),
    ]) {
      test('channel notification with $scenario', () async {
        final binding = TestWidgetsFlutterBinding.ensureInitialized();
        final previous = binding.lifecycleState ?? AppLifecycleState.detached;
        binding.handleAppLifecycleStateChanged(lifecycle);
        addTearDown(() => binding.handleAppLifecycleStateChanged(previous));
        final harness = await _Harness.start();
        final connector = harness.connector;
        addTearDown(harness.settings.dispose);
        addTearDown(connector.dispose);
        await harness.addChannel(0, 'Test', _psk(1));
        if (!sameChannel) {
          await harness.addChannel(1, 'Other', _psk(2));
        }
        final openIndex = sameChannel ? 0 : 1;
        addTearDown(connector.trackChannelChatRoute(openIndex, () => visible));
        connector.setActiveChannel(openIndex);
        await _settle();

        connector.handleFrameForTest(_channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ));
        final history = ChannelMessageStore()
          ..setPublicKeyHex = connector.selfPublicKeyHex
          ..registerChannel(
            connector.channels.singleWhere((channel) => channel.index == 0),
          );
        await _waitFor(
          () async => (await history.loadChannelMessages(0))
              .any((message) => message.text == 'hello'),
          'the stored channel message',
        );
        if (suppress) {
          await _settle();
          expect(plugin.shown, isEmpty);
        } else {
          await _waitFor(() => plugin.shown.length == 1, 'the notification');
          final arguments = _NotificationPlugin.argumentsOf(plugin.shown.single);
          expect(arguments['payload'], 'channel:0');
        }
      });
    }

    test('dormant legacy rules neither block delivery nor suppress notifications', () async {
      LegacySenderBlocker.instance.setEnabled(false);
      final harness = await _Harness.start();
      final connector = harness.connector;
      addTearDown(harness.settings.dispose);
      addTearDown(connector.dispose);
      await harness.addChannel(0, 'Test', _psk(1));
      final blocked = BlockedSenders.instance;
      await blocked.blockName('Alice');
      try {
        connector.handleFrameForTest(_channelMessageFrame(
          channelIndex: 0, timestampSeconds: _timestamp,
          senderName: 'Alice', text: 'ordinary post',
        ));
        await _waitFor(() => plugin.shown.length == 1, 'notification with legacy off');
        final args = _NotificationPlugin.argumentsOf(plugin.shown.single);
        expect(args['body'], 'Alice: ordinary post');
        final channel = connector.channels.singleWhere((c) => c.index == 0);
        final message = connector.getLoadedChannelMessages(channel).single;
        expect(message.wasBlocked, isFalse);
        expect(connector.getUnreadCountForChannel(channel), 1);
        expect(blocked.rules.containsKey('Alice'), isTrue);
      } finally {
        await blocked.unblock('Alice');
      }
    });

    test('a channel message names the channel and the sender', () async {
      final harness = await _Harness.start();
      await harness.addChannel(0, 'Test', _psk(1));

      harness.connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _waitFor(() => plugin.shown.length == 1, 'the notification');

      final arguments = _NotificationPlugin.argumentsOf(plugin.shown.single);
      expect(arguments['title'], 'Test');
      expect(arguments['body'], 'Alice: hello');
      expect(arguments['payload'], 'channel:0');
    });

    test('U34: reusing a channel slot cancels the former notification', () async {
      final harness = await _Harness.start();
      final connector = harness.connector;
      addTearDown(harness.settings.dispose);
      addTearDown(connector.dispose);
      await harness.addChannel(0, 'Old channel', _psk(1));
      connector.handleFrameForTest(_channelMessageFrame(
        channelIndex: 0,
        timestampSeconds: _timestamp,
        senderName: 'Alice',
        text: 'Old post',
      ));
      await _waitFor(() => plugin.shown.length == 1, 'the old notification');

      await harness.addChannel(0, 'Renamed channel', _psk(1));
      expect(plugin.cancelledIds, isEmpty);
      await harness.addChannel(0, 'Replacement', _psk(2));
      await _waitFor(() => plugin.cancelledIds.isNotEmpty, 'slot notification cancellation');
      expect(plugin.cancelledIds, [0.hashCode]);
      expect(connector.channels.single.name, 'Replacement');
    });

    test('an MCOimg message carries the picture', () async {
      final harness = await _Harness.start();
      await harness.addContact(aliceKey, 'Alice');

      harness.connector.handleFrameForTest(
        _contactMessageFrame(
          senderKey: aliceKey,
          timestampSeconds: _timestamp,
          text: _mcoImageText(),
        ),
      );
      await _waitFor(() => plugin.shown.length == 1, 'the notification');

      final call = plugin.shown.single;
      expect(_NotificationPlugin.argumentsOf(call)['body'], 'MCOimg');
      // Every message notification is a MessagingStyle conversation (Android
      // Auto and the reply actions need it), so the picture rides as the
      // large icon rather than a big picture.
      final details = _NotificationPlugin.androidDetailsOf(call);
      expect(details['style'], AndroidNotificationStyle.messaging.index);
      final style = details['styleInformation'] as Map<Object?, Object?>;
      final messages = style['messages'] as List<Object?>;
      expect(messages, hasLength(1));
      expect((messages.single as Map<Object?, Object?>)['text'], 'MCOimg');
      expect(details['largeIcon'] as Uint8List, isNotEmpty);

      // Apple's attachment and the Windows toast take the picture as a file
      // in the temporary directory; the host writes it as those platforms do.
      if (PlatformInfo.isWindows || PlatformInfo.isMacOS) {
        expect(_notificationPngs(tempDir), hasLength(1));
      }
    });

    test('with notifications off nothing is shown', () async {
      final harness = await _Harness.start(notifications: false);
      final alice = await harness.addContact(aliceKey, 'Alice');

      harness.connector.handleFrameForTest(
        _contactMessageFrame(
          senderKey: aliceKey,
          timestampSeconds: _timestamp,
          text: 'hello',
        ),
      );
      await _waitFor(
        () => harness.connector.getLoadedMessages(alice).length == 1,
        'the message',
      );
      await _settle();

      expect(plugin.shown, isEmpty);
    });
  }, skip: skip);

  group('the notification is shown off the receive path', () {
    test('a queued direct message: the next request goes out while the '
        'plugin still holds the notification', () async {
      final harness = await _Harness.start();
      final connector = harness.connector;
      final alice = await harness.addContact(aliceKey, 'Alice');
      connector.countStored = () => connector.getLoadedMessages(alice).length;
      final hold = plugin.hold = Completer<void>();

      await connector.syncQueuedMessages();
      connector.handleFrameForTest(
        _contactMessageFrame(
          senderKey: aliceKey,
          timestampSeconds: _timestamp,
          text: 'hello',
        ),
      );
      // Nothing completes the hold before this returns, so the request went
      // out with the notification still in the plugin's hands.
      await _waitFor(() => connector.syncRequests == 2, 'the next request');

      expect(connector.storedAtSyncNext, [0, 1]);
      await _waitFor(() => plugin.shown.length == 1, 'the notification');
      final arguments = _NotificationPlugin.argumentsOf(plugin.shown.single);
      expect(arguments['title'], 'Alice');
      hold.complete();
      await _settle();

      connector.handleFrameForTest(
        Uint8List.fromList([respCodeNoMoreMessages]),
      );
      await _settle();
      expect(connector.syncRequests, 2);
    });

    test('a queued channel message: the next request goes out while the '
        'plugin still holds the notification', () async {
      final harness = await _Harness.start();
      final connector = harness.connector;
      await harness.addChannel(0, 'Test', _psk(1));
      final channel = connector.channels.single;
      connector.countStored = () =>
          connector.getLoadedChannelMessages(channel).length;
      final hold = plugin.hold = Completer<void>();

      await connector.syncQueuedMessages();
      connector.handleFrameForTest(
        _channelMessageFrame(
          channelIndex: 0,
          timestampSeconds: _timestamp,
          senderName: 'Alice',
          text: 'hello',
        ),
      );
      await _waitFor(() => connector.syncRequests == 2, 'the next request');

      expect(connector.storedAtSyncNext, [0, 1]);
      await _waitFor(() => plugin.shown.length == 1, 'the notification');
      final arguments = _NotificationPlugin.argumentsOf(plugin.shown.single);
      expect(arguments['title'], 'Test');
      hold.complete();
      await _settle();

      connector.handleFrameForTest(
        Uint8List.fromList([respCodeNoMoreMessages]),
      );
      await _settle();
      expect(connector.syncRequests, 2);
    });

    test(
      'an MCOimg notification deletes the pictures of earlier ones after '
      'a day and keeps the younger ones',
      () async {
        final stale = File('${tempDir.path}/mcoimg_notification_1.png')
          ..writeAsBytesSync(const [1]);
        stale.setLastModifiedSync(
          DateTime.now().subtract(const Duration(hours: 25)),
        );
        final young = File('${tempDir.path}/mcoimg_notification_2.png')
          ..writeAsBytesSync(const [1]);
        young.setLastModifiedSync(
          DateTime.now().subtract(const Duration(hours: 23)),
        );
        final harness = await _Harness.start();
        await harness.addContact(aliceKey, 'Alice');

        harness.connector.handleFrameForTest(
          _contactMessageFrame(
            senderKey: aliceKey,
            timestampSeconds: _timestamp,
            text: _mcoImageText(),
          ),
        );
        await _waitFor(() => plugin.shown.length == 1, 'the notification');
        await _waitFor(() => !stale.existsSync(), 'the stale picture to go');

        expect(young.existsSync(), isTrue);
        expect(_notificationPngs(tempDir), hasLength(2));
      },
      skip: PlatformInfo.isWindows || PlatformInfo.isMacOS
          ? null
          : 'this host writes no picture file',
    );
  }, skip: skip);
}
