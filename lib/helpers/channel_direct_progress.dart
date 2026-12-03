import 'dart:typed_data';

import '../connector/meshcore_protocol.dart';
import '../models/channel_send_route.dart';

/// The route in a direct RX packet is the remaining suffix, not its history.
class ChannelDirectEcho {
  const ChannelDirectEcho({required this.payloadType, required this.hashWidth,
      required this.remainingPath, required this.payload});
  final int payloadType;
  final int hashWidth;
  final Uint8List remainingPath;
  final Uint8List payload;

  static ChannelDirectEcho? tryParse(Uint8List frame) {
    if (frame.length < 5 || frame[0] != pushCodeLogRxData) return null;
    final header = frame[3];
    final route = header & 3;
    final type = (header >> 2) & 15;
    if (header >> 6 != 0 || (route != 2 && route != 3) ||
        (type != payloadTypeGRPTXT && type != payloadTypeGRPDATA)) {
      return null;
    }
    final pathOffset = route == 3 ? 8 : 4;
    if (frame.length <= pathOffset) return null;
    final packed = frame[pathOffset];
    final width = (packed >> 6) + 1;
    final length = (packed & 63) * width;
    final start = pathOffset + 1;
    final payloadOffset = start + length;
    if (width > 3 || length > 64 || payloadOffset + 19 > frame.length ||
        (frame.length - payloadOffset - 3) % 16 != 0) {
      return null;
    }
    return ChannelDirectEcho(payloadType: type, hashWidth: width,
        remainingPath: Uint8List.fromList(frame.sublist(start, payloadOffset)),
        payload: Uint8List.fromList(frame.sublist(payloadOffset)));
  }
}

/// Bound at the actual send to the exact authenticated channel payload and
/// the selected route. It never binds to an arbitrary first heard packet.
class ChannelDirectProgressTracker {
  ChannelDirectProgressTracker({required this.payloadType,
      required this.route, required Uint8List payload})
      : _payload = Uint8List.fromList(payload) {
    if (payloadType != payloadTypeGRPTXT && payloadType != payloadTypeGRPDATA) {
      throw ArgumentError.value(payloadType, 'payloadType');
    }
  }
  final int payloadType;
  final ChannelSendRoute route;
  final Uint8List _payload;
  int _completedHops = 0;
  int get totalHops => route.hopCount;
  int get completedHops => _completedHops;
  bool get complete => totalHops > 0 && _completedHops == totalHops;
  double get fraction => totalHops == 0 ? 0 : _completedHops / totalHops;

  /// Returns a new observed stage, or null for a different packet, wrong
  /// suffix/width, original unrelayed packet, duplicate or older stage.
  int? observe(ChannelDirectEcho echo) {
    if (totalHops == 0 || echo.payloadType != payloadType ||
        echo.hashWidth != route.hashWidth || !_equal(echo.payload, _payload) ||
        echo.remainingPath.length % route.hashWidth != 0 ||
        echo.remainingPath.length >= route.bytes.length) {
      return null;
    }
    final remaining = echo.remainingPath.length ~/ route.hashWidth;
    final completed = totalHops - remaining;
    if (completed <= _completedHops || !_equal(echo.remainingPath,
        route.bytes.sublist(completed * route.hashWidth))) {
      return null;
    }
    _completedHops = completed;
    return completed;
  }

  static bool _equal(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
