import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/channel.dart';
import '../models/channel_send_route.dart';
import '../utils/app_logger.dart';
import 'prefs_manager.dart';

/// Small application-wide channel metadata. No node key, slot or name is
/// part of the key: a channel keeps its route on another radio or after a
/// rename. The PSK-derived storage ID is shared with the channel stores.
class ChannelRouteStore {
  static const String keyPrefix = 'channel_send_route_v1_';
  static final ValueNotifier<int> changes = ValueNotifier(0);

  String _key(Channel channel) {
    final id = channel.storageId;
    if (id == null) {
      throw ArgumentError('An empty channel cannot have a send route');
    }
    return '$keyPrefix$id';
  }

  /// Missing or damaged metadata means Flood, the channel's default.
  /// Persist removal asynchronously so synchronous callers can keep sending.
  ChannelSendRoute? load(Channel channel) {
    final value = PrefsManager.instance.get(_key(channel));
    if (value == null) return null;
    try {
      if (value is! String) {
        throw const FormatException('Invalid channel route setting type');
      }
      return ChannelSendRoute.decode(value);
    } on FormatException {
      unawaited(_restoreDefault(channel));
      return null;
    }
  }

  Future<void> _restoreDefault(Channel channel) async {
    try {
      await save(channel, null);
    } catch (error) {
      appLogger.warn('Could not persist the default channel route: $error');
    }
  }

  /// null selects flood. A non-null empty route selects zero-hop direct.
  Future<void> save(Channel channel, ChannelSendRoute? route) async {
    final prefs = PrefsManager.instance;
    final key = _key(channel);
    var changed = false;
    if (route == null) {
      if (prefs.containsKey(key)) {
        if (!await prefs.remove(key)) {
          throw StateError('Could not save channel route');
        }
        changed = true;
      }
    } else if (prefs.get(key) != route.encode()) {
      if (!await prefs.setString(key, route.encode())) {
        throw StateError('Could not save channel route');
      }
      changed = true;
    }
    if (changed) changes.value++;
  }
}
