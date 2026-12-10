import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v3_codec.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_PALETTES');

void main() {
  test('all Shell palette wires match the unchanged Dart v3 decoder', () {
    final directory = Directory('../MCOimg-Windows-shell-extension/tests/fixtures/palettes');
    final manifest = jsonDecode(File('${directory.path}/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    expect(manifest['schema'], 1);
    final sources = manifest['sources'] as Map<String, dynamic>;
    for (final entry in sources.entries) {
      expect(sha256.convert(File(entry.key).readAsBytesSync()).toString(), entry.value,
          reason: 'Canonical source changed: ${entry.key}');
    }
    final fixtures = manifest['fixtures'] as List;
    expect(fixtures.length, PaletteProfile.values.length);
    final seen = <int>{};
    for (final value in fixtures) {
      final row = Map<String, dynamic>.from(value as Map);
      final profileId = row['profile'] as int;
      expect(seen.add(profileId), isTrue);
      final profile = PaletteProfile.values[profileId];
      expect(row['name'], profile.name);
      final wire = File('${directory.path}/${row['input']}').readAsBytesSync();
      final expected = File('${directory.path}/${row['rgba']}').readAsBytesSync();
      expect(sha256.convert(wire).toString(), row['inputSha256']);
      expect(sha256.convert(expected).toString(), row['rgbaSha256']);
      final image = MCOImageV3Codec().decodeAppPayloadWithoutSender(wire);
      expect(image.width, row['width']);
      expect(image.height, row['height']);
      expect(image.paletteProfile, profile);
      expect(image.transparentColor, isNull);
      final indices = profile.isDynamic ? MCOImageDynamicPalette.indicesFor(profile) :
          List<int>.generate(MCOImagePalette.colorsFor(profile).length, (i) => i);
      expect(image.pixels, indices, reason: 'Profile-to-global mapping: ${profile.name}');
      final colors = profile.isDynamic ? MCOImageDynamicPalette.global512 : MCOImagePalette.colorsFor(profile);
      final rgba = <int>[];
      for (final pixel in image.pixels) {
        final argb = colors[pixel].toARGB32();
        rgba.addAll([(argb >> 16) & 255, (argb >> 8) & 255, argb & 255, (argb >> 24) & 255]);
      }
      expect(rgba, expected, reason: 'Exact canonical colors: ${profile.name}');
    }
  }, skip: !_enabled);
}
