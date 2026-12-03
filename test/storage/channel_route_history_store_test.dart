import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_send_route.dart';
import 'package:meshcore_open/storage/channel_route_history_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class _HeldPreferences extends InMemorySharedPreferencesStore {
  _HeldPreferences() : super.withData({});
  final started = Completer<void>();
  final release = Completer<void>();

  @override
  Future<bool> setValue(String type, String key, Object value) async {
    if (!started.isCompleted) started.complete();
    await release.future;
    return super.setValue(type, key, value);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    PrefsManager.reset();
    SharedPreferences.setMockInitialValues({});
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  final channel = Channel(index: 1, name: 'Test', psk: Uint8List(16)..[0] = 7);
  final id = channel.storageId!;
  final first = ChannelSendRoute.direct(hashWidth: 2, bytes: [1, 2, 3, 4]);
  final otherWidth = ChannelSendRoute.direct(hashWidth: 1, bytes: [1, 2, 3, 4]);

  test('history follows PSK across names, slots and store instances', () async {
    await ChannelRouteHistoryStore().remember(id, first);
    final renamed = Channel(index: 20, name: 'Renamed', psk: channel.psk);
    expect(ChannelRouteHistoryStore().load(renamed.storageId!).single.route.encode(),
        first.encode());
    final other = Channel(index: 1, name: 'Test', psk: Uint8List(16)..[0] = 8);
    expect(ChannelRouteHistoryStore().load(other.storageId!), isEmpty);
  });

  test('concurrent updates deduplicate exact routes and preserve confirmation', () async {
    final store = ChannelRouteHistoryStore();
    final at = DateTime.utc(2026);
    await Future.wait([
      store.remember(id, first, confirmed: true, now: at),
      store.remember(id, otherWidth),
      store.remember(id, first),
    ]);
    final entries = ChannelRouteHistoryStore().load(id);
    expect(entries, hasLength(2));
    expect(entries.first.route.encode(), first.encode());
    expect(entries.first.confirmedAt, at);
    expect(entries.first.confirmedAt!.isUtc, isTrue);
    expect(entries.first.confirmedAt!.millisecondsSinceEpoch, at.millisecondsSinceEpoch);
    expect(entries.last.route.hashWidth, 1);
    await store.remove(id, first);
    expect(ChannelRouteHistoryStore().load(id).single.route.encode(), otherWidth.encode());
    await store.remove(id, otherWidth);
    expect(store.load(id), isEmpty);
  });

  test('a replaced preferences instance does not inherit blocked writes', () async {
    SharedPreferences.setMockInitialValues({});
    final held = _HeldPreferences();
    SharedPreferencesStorePlatform.instance = held;
    PrefsManager.reset();
    await PrefsManager.initialize();
    final store = ChannelRouteHistoryStore();
    final oldWrite = store.remember(id, first);
    await held.started.future;
    try {
      SharedPreferences.setMockInitialValues({});
      PrefsManager.reset();
      await PrefsManager.initialize();
      await store.remember(id, otherWidth).timeout(const Duration(seconds: 1));
      expect(store.load(id).single.route.encode(), otherWidth.encode());
    } finally {
      held.release.complete();
      await oldWrite;
    }
    expect(store.load(id).single.route.encode(), otherWidth.encode());
  });

  test('zero-hop routes are not candidates and damaged records are isolated', () async {
    final store = ChannelRouteHistoryStore();
    await store.remember(id, ChannelSendRoute.direct(hashWidth: 2, bytes: []));
    expect(store.load(id), isEmpty);
    await PrefsManager.instance.setString('${ChannelRouteHistoryStore.keyPrefix}$id',
        jsonEncode({'v': 1, 'routes': [
          {'route': 'broken'},
          {'route': first.encode(), 'updated': 42, 'confirmed': null},
        ]}));
    expect(store.load(id).single.route.encode(), first.encode());
    await PrefsManager.instance.setString('${ChannelRouteHistoryStore.keyPrefix}$id', '{bad');
    expect(store.load(id), isEmpty);
  });
}
