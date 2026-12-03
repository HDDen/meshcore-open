import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/channel_send_route.dart';

void main() {
  test('packed width and hop count round trip independently of a node', () {
    for (final width in [1, 2, 3]) {
      final route = ChannelSendRoute.direct(
        hashWidth: width, bytes: List.generate(width * 3, (i) => i),
      );
      expect(route.hopCount, 3);
      expect(route.packedPathLength, ((width - 1) << 6) | 3);
      final restored = ChannelSendRoute.decode(route.encode());
      expect(restored.bytes, route.bytes);
      expect(restored.hashWidth, width);
    }
  });

  test('route owns its bytes and enforces 63/32/21 hops', () {
    final bytes = [1, 2];
    final route = ChannelSendRoute.direct(hashWidth: 2, bytes: bytes);
    bytes[0] = 9;
    expect(route.bytes, [1, 2]);
    expect(() => route.bytes[0] = 7, throwsUnsupportedError);
    for (final width in [1, 2, 3]) {
      final max = width == 1 ? 63 : 64 ~/ width;
      expect(ChannelSendRoute.direct(hashWidth: width,
          bytes: List.filled(max * width, 0)).hopCount, max);
      expect(() => ChannelSendRoute.direct(hashWidth: width,
          bytes: List.filled((max + 1) * width, 0)), throwsFormatException);
    }
  });

  test('invalid widths, partial hops, bytes and saved formats are rejected', () {
    for (final width in [0, 4]) {
      expect(() => ChannelSendRoute.direct(hashWidth: width, bytes: []),
          throwsFormatException);
    }
    expect(() => ChannelSendRoute.direct(hashWidth: 2, bytes: [1]),
        throwsFormatException);
    for (final byte in [-1, 256]) {
      expect(() => ChannelSendRoute.direct(hashWidth: 1, bytes: [byte]),
          throwsFormatException);
    }
    for (final value in ['{}', 'null', '[]', '{"v":2,"width":1,"path":[]}',
        '{"v":1,"width":1,"path":[1.5]}']) {
      expect(() => ChannelSendRoute.decode(value), throwsFormatException);
    }
  });
}
