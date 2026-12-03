import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/channel_send_route.dart';
import '../utils/app_logger.dart';
import 'prefs_manager.dart';

class ChannelRouteHistoryEntry {
  const ChannelRouteHistoryEntry(this.route, this.updatedAt, this.confirmedAt);
  final ChannelSendRoute route;
  final DateTime updatedAt;
  final DateTime? confirmedAt;
}

/// Application-wide route candidates, keyed by the channel PSK identity.
class ChannelRouteHistoryStore {
  static const keyPrefix = 'channel_route_history_v1_';
  static final changes = ValueNotifier<int>(0);
  // Preferences replacement starts a new storage lifetime. In particular,
  // never chain new writes to a Future owned by a disposed test FakeAsync.
  static final _pending = Expando<Future<void>>();

  String _key(String channelId) {
    if (channelId.isEmpty) throw ArgumentError('Empty channel identity');
    return '$keyPrefix$channelId';
  }

  List<ChannelRouteHistoryEntry> load(String channelId) {
    final raw = PrefsManager.instance.get(_key(channelId));
    if (raw is! String) return [];
    final entries = <String, ChannelRouteHistoryEntry>{};
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      if (data['v'] != 1) return [];
      for (final item in data['routes'] as List) {
        try {
          final route = ChannelSendRoute.decode(item['route'] as String);
          if (route.hopCount == 0) continue;
          final updated = DateTime.fromMillisecondsSinceEpoch(item['updated'] as int, isUtc: true);
          final confirmed = item['confirmed'] as int?;
          entries[route.encode()] = ChannelRouteHistoryEntry(route, updated,
              confirmed == null ? null : DateTime.fromMillisecondsSinceEpoch(confirmed, isUtc: true));
        } catch (_) {
          // One damaged record must not hide the remaining routes.
        }
      }
    } catch (_) {
      return [];
    }
    return entries.values.toList()..sort((a, b) {
      if ((a.confirmedAt != null) != (b.confirmedAt != null)) {
        return a.confirmedAt != null ? -1 : 1;
      }
      return (b.confirmedAt ?? b.updatedAt).compareTo(a.confirmedAt ?? a.updatedAt);
    });
  }

  Future<void> _mutate(String channelId,
      void Function(List<ChannelRouteHistoryEntry>) change) {
    final SharedPreferences prefs = PrefsManager.instance;
    final pending = _pending[prefs] ?? Future<void>.value();
    final work = pending.then((_) async {
      if (!identical(prefs, PrefsManager.instance)) {
        throw StateError('Channel route history storage changed');
      }
      final entries = load(channelId);
      change(entries);
      final saved = await prefs.setString(_key(channelId), jsonEncode({
        'v': 1,
        'routes': entries.map((entry) => {
          'route': entry.route.encode(),
          'updated': entry.updatedAt.millisecondsSinceEpoch,
          'confirmed': entry.confirmedAt?.millisecondsSinceEpoch,
        }).toList(),
      }));
      if (!saved) throw StateError('Could not save channel route history');
      changes.value++;
    });
    _pending[prefs] = work.catchError((Object _) {});
    return work;
  }

  Future<void> remember(String channelId, ChannelSendRoute route,
      {bool confirmed = false, DateTime? now}) {
    if (route.hopCount == 0) return Future<void>.value();
    return _mutate(channelId, (entries) {
      final index = entries.indexWhere((e) => e.route.encode() == route.encode());
      final previous = index < 0 ? null : entries.removeAt(index);
      final at = (now ?? DateTime.now()).toUtc();
      entries.add(ChannelRouteHistoryEntry(route, at,
          confirmed ? at : previous?.confirmedAt));
    });
  }

  Future<void> remove(String channelId, ChannelSendRoute route) =>
      _mutate(channelId, (entries) => entries.removeWhere(
          (entry) => entry.route.encode() == route.encode()));

  Future<void> rememberConfirmed(String channelId, ChannelSendRoute route) async {
    try {
      await remember(channelId, route, confirmed: true);
    } catch (error) {
      appLogger.warn('Could not save confirmed channel route: $error');
    }
  }
}
