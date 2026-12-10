import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v3_codec.dart';

void main() {
  // Independent, checked-in wire examples. Never regenerate these from the
  // implementation being verified or from the future native decoder.
  final corpus = jsonDecode(
    File('docs/mcoimg-js/tests/v3-js-decoder-fixtures.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  final fixtures = (corpus['fixtures'] as List)
      .map((row) => Map<String, dynamic>.from(row as Map))
      .toList(growable: false);

  test('fixed v3 corpus retains all algorithm and container families', () {
    expect(corpus['schema'], 1);
    expect(
      fixtures.map((row) => row['algorithm']).toSet(),
      containsAll(MCOImageV3BlockAlgorithm.values.map((value) => value.name)),
    );
    expect(
      fixtures.map((row) => row['container']).toSet(),
      containsAll(MCOImageV3Container.values.map((value) => value.name)),
    );
  });

  for (final row in fixtures) {
    test('fixed v3 wire example: ${row['name']}', () {
      final codec = MCOImageV3Codec();
      final body = base64Decode(row['bodyBase64'] as String);
      final payload = base64Decode(row['appPayloadBase64'] as String);
      final expectedProfile = PaletteProfile.values.byName(row['paletteProfile'] as String);
      for (final decoded in [
        codec.decodeBody(body),
        codec.decodeAppPayloadWithoutSender(payload),
      ]) {
        expect(decoded.width, row['width']);
        expect(decoded.height, row['height']);
        expect(decoded.paletteProfile, expectedProfile);
        expect(decoded.transparentColor, row['transparentColor']);
        expect(decoded.encodingVersion, MCOImageEncodingVersion.v3);
        expect(decoded.pixels, row['pixels']);
      }
      // These regressions must exercise the intended wire algorithm even when
      // a current encoder would choose a different, smaller representation.
      const labels = {
        'bitplanes': 'Bitplanes',
        'adaptiveBitplanes': 'Adaptive bitplanes',
        'compactRowDelta': 'Compact row delta',
      };
      final label = labels[row['algorithm']];
      if (label != null) {
        expect(MCOImageV3Codec.inspectBody(body).algorithm, label);
      }
    });
  }
}
