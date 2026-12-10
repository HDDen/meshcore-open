import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';

void main() {
  test('v4 empty document retains Dart transport semantics for Shell port', () {
    // Literal nonce + vector/mono/1x1/default-white/END, all canonical bits zero.
    // No encoder or generated fixture directory is required by this test.
    final body = Uint8List.fromList([0, 0, 0, 0]);
    const codec = MCOImageV4Codec();
    final cases = <({List<int> tail, String? name, int? timestamp})>[
      (tail: [], name: null, timestamp: null),
      (tail: [0], name: null, timestamp: null),
      (tail: [2, 0x78, 0x56, 0x34, 0x12], name: null, timestamp: 0x12345678),
      (tail: [3, 1, 65, 255, 255, 255, 255], name: 'A', timestamp: 0xffffffff),
      (tail: [1, 6, 0xd0, 0xaf, 0xf0, 0x9f, 0x98, 0x80], name: 'Я😀', timestamp: null),
      (tail: [1, 3, 32, 65, 32], name: ' A ', timestamp: null),
      (tail: [1, 3, 65, 0, 66], name: 'A\u0000B', timestamp: null),
      (tail: [1, 4, 0xef, 0xbb, 0xbf, 65], name: 'A', timestamp: null),
      (tail: [1, 3, 0xef, 0xbb, 0xbf], name: '', timestamp: null),
    ];
    for (final sample in cases) {
      final decoded = codec.decodeBody(Uint8List.fromList([...body, ...sample.tail]));
      expect(decoded.targetName, sample.name, reason: '${sample.tail}');
      expect(decoded.replyTimestamp, sample.timestamp);
      expect(decoded.document.width, 1);
      expect(decoded.document.height, 1);
      expect(decoded.document.figures, isEmpty);
    }
    for (final tail in <List<int>>[
      [4], [0, 0], [1, 0], [1, 0x81, 0, 65], [1, 0x80], [1, 2, 65], [2, 0, 0, 0],
      [1, 1, 65, 0], [1, 1, 0x80], [1, 2, 0xc0, 0x80], [1, 3, 0xed, 0xa0, 0x80],
      [1, 4, 0xf4, 0x90, 0x80, 0x80], [1, 3, 0xf0, 0x9f, 0x98],
      [1, 0xff, 0xff, 0xff, 0xff, 0x7f],
    ]) {
      expect(() => codec.decodeBody(Uint8List.fromList([...body, ...tail])),
          throwsA(isA<MCOImageInvalidPayloadException>()), reason: '$tail');
    }
  });
}
