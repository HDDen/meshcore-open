import 'dart:convert';

/// A channel route belongs to the channel, not to the connected radio.
/// null at a call site means flood; a direct route may have zero hops.
class ChannelSendRoute {
  ChannelSendRoute.direct({required this.hashWidth, required List<int> bytes})
      : bytes = List<int>.unmodifiable(bytes) {
    if (hashWidth < 1 || hashWidth > 3 ||
        bytes.length > 64 || bytes.length % hashWidth != 0 ||
        bytes.length ~/ hashWidth > 63 ||
        bytes.any((byte) => byte < 0 || byte > 255)) {
      throw const FormatException('Invalid channel route');
    }
  }

  final int hashWidth;
  final List<int> bytes;
  int get hopCount => bytes.length ~/ hashWidth;
  int get packedPathLength => ((hashWidth - 1) << 6) | hopCount;

  String encode() => jsonEncode({
    'v': 1,
    'width': hashWidth,
    'path': bytes,
  });

  factory ChannelSendRoute.decode(String value) {
    try {
      final data = jsonDecode(value) as Map<String, dynamic>;
      if (data['v'] != 1) {
        throw const FormatException('Unsupported channel route version');
      }
      return ChannelSendRoute.direct(
        hashWidth: data['width'] as int,
        bytes: (data['path'] as List).cast<int>(),
      );
    } on FormatException {
      rethrow;
    } catch (_) {
      throw const FormatException('Invalid stored channel route');
    }
  }
}
