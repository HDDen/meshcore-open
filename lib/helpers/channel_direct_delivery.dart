import 'dart:convert';
import 'dart:typed_data';

import '../connector/meshcore_protocol.dart';
import '../models/channel_message.dart';
import 'channel_direct_progress.dart';
import 'channel_echo_recovery.dart';
import 'channel_packet_routing.dart';
import 'channel_raw_packet.dart';

/// Live observations only. Stored message counters outlive this bounded registry.
class ChannelDirectDelivery {
  ChannelDirectDelivery({required this.onUpdate,
    this.maxEntries = 300, this.ttl = const Duration(minutes: 10)});
  final void Function(int channelIndex, String messageId, int total, int completed,
      List<int> observedPath, int hashWidth)
      onUpdate;
  final int maxEntries;
  final Duration ttl;
  final _entries = <String, _Delivery>{};

  void clear() => _entries.clear();
  int get length => _entries.length;

  void register(PreparedChannelFrame prepared, {
    required List<ChannelMessage> messages,
    required String Function(int, int, Uint8List) dataHash,
    String? messageId,
    DateTime? now,
  }) {
    final at = now ?? DateTime.now();
    _prune(at);
    final channel = prepared.channel;
    final route = prepared.route;
    if (channel == null) return;
    if (route == null || route.hopCount == 0) {
      if (messageId != null) {
        _entries.remove('${channel.index}:$messageId');
        if (messages.any((m) => m.messageId == messageId && m.directTotalHops > 0)) {
          onUpdate(channel.index, messageId, 0, 0, const [], 1);
        }
      }
      return;
    }
    final frame = prepared.bytes;
    late final int type;
    late final Uint8List payload;
    String? hash;
    if (frame[0] == cmdSendChannelData) {
      type = payloadTypeGRPDATA;
      final offset = 3 + route.bytes.length;
      final dataType = frame[offset] | (frame[offset + 1] << 8);
      final body = Uint8List.sublistView(frame, offset + 2);
      hash = dataHash(channel.index, dataType, body);
      payload = ChannelRawPacket.groupTextPayload(psk: channel.psk,
        plaintext: ChannelEchoRecovery.groupDataPlaintext(
          dataType: dataType, payload: body));
    } else if (frame[0] == cmdSendRawPacket) {
      type = (frame[2] >> 2) & 15;
      payload = Uint8List.sublistView(frame, 4 + route.bytes.length);
    } else {
      return;
    }
    ChannelMessage? matched;
    for (final message in messages.reversed) {
      if (!message.isOutgoing) continue;
      if (messageId != null && message.messageId != messageId) continue;
      if (type == payloadTypeGRPDATA) {
        if (hash == null || message.packetHash != hash) continue;
      } else {
        final rawText = message.rawText;
        if (rawText == null) continue;
        final expected = ChannelRawPacket.groupTextPayload(psk: channel.psk,
          plaintext: ChannelEchoRecovery.groupTextPlaintext(
            timestampSeconds: message.timestamp.millisecondsSinceEpoch ~/ 1000,
            senderName: message.senderName,
            textBytes: Uint8List.fromList(utf8.encode(rawText))));
        if (!_equal(expected, payload)) continue;
      }
      matched = message;
      break;
    }
    if (matched == null) return;
    final key = '${channel.index}:${matched.messageId}';
    final existing = _entries[key];
    if (existing != null && existing.route == route.encode() &&
        _equal(existing.payload, payload)) {
      existing.at = at;
      return;
    }
    final tracker = ChannelDirectProgressTracker(payloadType: type,
        route: route, payload: payload);
    _entries.remove(key);
    _entries[key] = _Delivery(channel.index, matched.messageId,
        route.encode(), Uint8List.fromList(payload), tracker, at);
    while (_entries.length > maxEntries) {
      _entries.remove(_entries.keys.first);
    }
    onUpdate(channel.index, matched.messageId, tracker.totalHops, 0,
        const [], route.hashWidth);
  }

  void observe(Uint8List frame, {DateTime? now}) {
    _prune(now ?? DateTime.now());
    if (_entries.isEmpty) return;
    final echo = ChannelDirectEcho.tryParse(frame);
    if (echo == null) return;
    for (final entry in _entries.values.toList(growable: false)) {
      final stage = entry.tracker.observe(echo);
      if (stage != null) {
        onUpdate(entry.channelIndex, entry.messageId,
            entry.tracker.totalHops, stage,
            List<int>.unmodifiable(entry.tracker.route.bytes
                .take(stage * entry.tracker.route.hashWidth)),
            entry.tracker.route.hashWidth);
      }
    }
  }

  void _prune(DateTime at) => _entries.removeWhere(
      (_, entry) => at.difference(entry.at) > ttl);

  static bool _equal(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

class _Delivery {
  _Delivery(this.channelIndex, this.messageId, this.route, this.payload,
      this.tracker, this.at);
  final int channelIndex;
  final String messageId;
  final String route;
  final Uint8List payload;
  final ChannelDirectProgressTracker tracker;
  DateTime at;
}
