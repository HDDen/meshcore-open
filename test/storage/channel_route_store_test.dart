import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/channel_send_route.dart';
import 'package:meshcore_open/storage/channel_route_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    PrefsManager.reset();
    SharedPreferences.setMockInitialValues({});
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  Channel channel(int slot, String name, int key) => Channel(
    index: slot, name: name, psk: Uint8List(16)..[0] = key,
  );

  test('route follows the channel key across stores, slots and names', () async {
    final first = channel(1, 'One', 7);
    final route = ChannelSendRoute.direct(hashWidth: 2, bytes: [1, 2, 3, 4]);
    await ChannelRouteStore().save(first, route);
    expect(ChannelRouteStore().load(channel(12, 'Renamed', 7))!.encode(),
        route.encode());
    expect(ChannelRouteStore().load(channel(1, 'One', 8)), isNull);
    expect(ChannelRouteStore().load(channel(2, 'Other', 9)), isNull);
  });

  test('flood and zero-hop direct remain distinct after reload', () async {
    final store = ChannelRouteStore();
    final target = channel(1, 'One', 7);
    expect(store.load(target), isNull);
    await store.save(target, ChannelSendRoute.direct(hashWidth: 3, bytes: []));
    expect(ChannelRouteStore().load(target)!.hopCount, 0);
    expect(ChannelRouteStore().load(target)!.hashWidth, 3);
    await store.save(target, null);
    expect(ChannelRouteStore().load(target), isNull);
  });

  test('damaged settings reset to Flood and remove the saved record', () async {
    final target = channel(1, 'One', 7);
    final key = '${ChannelRouteStore.keyPrefix}${target.storageId}';
    for (final damaged in ['{bad', '{}',
        '{"v":1,"width":2,"path":[1]}',
        '{"v":1,"width":4,"path":[]}',
        '{"v":1,"width":1,"path":[256]}']) {
      await PrefsManager.instance.setString(key, damaged);
      expect(ChannelRouteStore().load(target), isNull);
      await Future<void>.delayed(Duration.zero);
      expect(PrefsManager.instance.containsKey(key), isFalse);
      expect(ChannelRouteStore().load(target), isNull);
    }
    await PrefsManager.instance.setInt(key, 123);
    expect(ChannelRouteStore().load(target), isNull);
    await Future<void>.delayed(Duration.zero);
    expect(PrefsManager.instance.containsKey(key), isFalse);
  });

  test('empty slots cannot share a route setting', () async {
    expect(() => ChannelRouteStore().load(Channel.empty(0)), throwsArgumentError);
    await expectLater(ChannelRouteStore().save(Channel.empty(1), null),
        throwsArgumentError);
  });
}
