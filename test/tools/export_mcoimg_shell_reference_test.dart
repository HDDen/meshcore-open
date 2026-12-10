import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v3_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mco_image_v4_view.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_EXPORT');

Uint8List _rasterRgba(MCOImage image) {
  final colors = image.paletteProfile.isDynamic
      ? MCOImageDynamicPalette.global512
      : MCOImagePalette.colorsFor(image.paletteProfile);
  final output = Uint8List(image.width * image.height * 4);
  for (var i = 0; i < image.pixels.length; i++) {
    final pixel = image.pixels[i];
    if (pixel == image.transparentColor) continue;
    final argb = colors[pixel].toARGB32();
    output[i * 4] = (argb >> 16) & 255;
    output[i * 4 + 1] = (argb >> 8) & 255;
    output[i * 4 + 2] = argb & 255;
    output[i * 4 + 3] = (argb >> 24) & 255;
  }
  return output;
}

Future<Uint8List> _vectorRgba(MCOImageV4Document document) async {
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  MCOImageV4Painter(document, antiAlias: false).paint(
    canvas, ui.Size(document.width.toDouble(), document.height.toDouble()),
  );
  final picture = recorder.endRecording();
  final image = await picture.toImage(document.width, document.height);
  try {
    final data = await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    if (data == null) throw StateError('Reference renderer returned no RGBA');
    final bytes = Uint8List.fromList(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
    // Hidden RGB is not observable; canonicalize transparent pixels.
    for (var i = 0; i < bytes.length; i += 4) {
      if (bytes[i + 3] == 0) {
        bytes[i] = bytes[i + 1] = bytes[i + 2] = 0;
      }
    }
    return bytes;
  } finally {
    image.dispose();
    picture.dispose();
  }
}

List<MCOImageV4Document> _documents() {
  final documents = <MCOImageV4Document>[];
  for (final profile in PaletteProfile.values) {
    final palette = profile.isDynamic
        ? MCOImageDynamicPalette.indicesFor(profile).take(2).toList()
        : [0, 1];
    // Vector styles/background use local palette slots. Raster pixels below
    // instead use profile colors (global512 indices for dynamic profiles).
    const style = MCOImageV4Style(fillColor: 0, strokeColor: 1);
    final figures = <MCOImageV4Figure>[
      MCOImageV4Dot(point: const MCOImageV4Point(2, 2), style: style),
      MCOImageV4Line(start: const MCOImageV4Point(1, 4), end: const MCOImageV4Point(24, 6), style: style),
      MCOImageV4Rect(first: const MCOImageV4Point(3, 8), second: const MCOImageV4Point(16, 8),
          third: const MCOImageV4Point(3, 16), style: style),
      MCOImageV4Ellipse(first: const MCOImageV4Point(17, 8), second: const MCOImageV4Point(29, 8),
          third: const MCOImageV4Point(17, 14), style: style),
      MCOImageV4Path(points: const [MCOImageV4Point(2, 20), MCOImageV4Point(8, 17),
          MCOImageV4Point(13, 21)], closed: true, style: style),
      MCOImageV4Wave(start: const MCOImageV4Point(16, 19), end: const MCOImageV4Point(28, 19),
          depth: 3, closed: false, style: style),
      MCOImageV4Group(figures: [
        MCOImageV4Dot(point: const MCOImageV4Point(30, 2), style: style),
        MCOImageV4Dot(point: const MCOImageV4Point(30, 4), style: style),
      ]),
    ];
    documents.add(MCOImageV4Document(width: 32, height: 24, paletteProfile: profile,
        palette: palette, figures: figures));
    documents.add(MCOImageV4Document(mode: MCOImageV4Mode.mixed,
        width: 32, height: 24, paletteProfile: profile, palette: palette,
        backgroundColor: 0, figures: [
          ...figures,
          MCOImageV4RasterLayer(x: 10, y: 10, width: 2, height: 2,
              pixels: [palette[0], palette[1], palette[1], palette[0]], transparentColor: palette[0]),
        ]));
  }
  documents.add(MCOImageV4Document(width: 32, height: 24, paletteProfile: PaletteProfile.mono,
      palette: [0, 1], figures: const [
        MCOImageV4Text(origin: MCOImageV4Point(1, 1), fontSize: 6,
            align: MCOImageV4TextAlign.left, text: 'MCOimg 4\nПривет',
            style: MCOImageV4Style(fillColor: 1)),
      ]));
  for (final size in [1, 256]) {
    documents.add(MCOImageV4Document(width: size, height: size,
        paletteProfile: PaletteProfile.mono, palette: [0, 1],
        backgroundColor: 0, figures: const []));
  }
  return documents;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('Shell v4 seed documents encode with local vector palette references', () {
    const codec = MCOImageV4Codec();
    int? profileColor(MCOImageV4Document document, int? localIndex) =>
        localIndex == null ? null : document.palette[localIndex];
    List<List<int?>> figureColors(MCOImageV4Document document) {
      final colors = <List<int?>>[];
      void visit(Iterable<MCOImageV4Figure> figures) {
        for (final figure in figures) {
          if (!figure.visible) continue;
          if (figure is MCOImageV4Group) {
            visit(figure.figures);
          } else if (figure is! MCOImageV4RasterLayer) {
            colors.add([
              profileColor(document, figure.style.fillColor),
              profileColor(document, figure.style.strokeColor),
              figure.style.strokeWidth,
            ]);
          }
        }
      }
      visit(document.figures);
      return colors;
    }
    final documents = _documents();
    for (final mode in [MCOImageV4Mode.vector, MCOImageV4Mode.mixed]) {
      expect(
        documents.where((document) => document.mode == mode)
            .map((document) => document.paletteProfile).toSet(),
        containsAll(PaletteProfile.values),
      );
    }
    for (final document in documents) {
      final encoded = codec.encode(document, nonce: 0);
      final decoded = codec.decodeBody(encoded.body).document;
      expect(decoded.width, document.width, reason: document.paletteProfile.name);
      expect(decoded.height, document.height);
      expect(decoded.paletteProfile, document.paletteProfile);
      // The decoder interns profile colors in encounter order and inserts
      // default white/black. Local slots and unused entries are not preserved.
      expect(
        profileColor(decoded, decoded.backgroundColor),
        profileColor(document, document.backgroundColor),
      );
      expect(figureColors(decoded), figureColors(document),
          reason: '${document.paletteProfile.name}/${document.mode.name}');
      if (document.mode == MCOImageV4Mode.mixed) {
        final raster = decoded.figures.whereType<MCOImageV4RasterLayer>().single;
        expect(raster.pixels, [document.palette[0], document.palette[1],
          document.palette[1], document.palette[0]]);
        expect(raster.transparentColor, document.palette[0]);
      }
    }
  });
  test('capture immutable MCOimg Shell seed reference from existing Dart codecs', () async {
    final output = Directory('../MCOimg-Windows-shell-extension/tests/fixtures/reference');
    if (output.existsSync()) {
      throw StateError('Approved reference directory already exists; refusing to overwrite it');
    }
    final parent = Directory('../MCOimg-Windows-shell-extension/tests/fixtures')..createSync(recursive: true);
    final staging = Directory('${parent.path}/.staging-${DateTime.now().microsecondsSinceEpoch}')..createSync();
    final records = <Map<String, Object?>>[];
    void add(String name, int version, int width, int height, Uint8List input, Uint8List rgba,
        {Map<String, Object?> metadata = const {}}) {
      expect(rgba.length, width * height * 4);
      final id = '${records.length.toString().padLeft(4, '0')}-${name.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_')}';
      File('${staging.path}/$id.bin').writeAsBytesSync(input, flush: true);
      File('${staging.path}/$id.rgba').writeAsBytesSync(rgba, flush: true);
      records.add({
        'name': name, 'version': version, 'width': width, 'height': height,
        'input': '$id.bin', 'rgba': '$id.rgba',
        'inputSha256': sha256.convert(input).toString(),
        'rgbaSha256': sha256.convert(rgba).toString(), ...metadata,
      });
    }
    final fixtureFile = File('docs/mcoimg-js/tests/v3-js-decoder-fixtures.json');
    final fixtureData = jsonDecode(fixtureFile.readAsStringSync()) as Map<String, dynamic>;
    final codec3 = MCOImageV3Codec();
    for (final value in fixtureData['fixtures'] as List) {
      final row = Map<String, dynamic>.from(value as Map);
      final input = base64Decode(row['appPayloadBase64'] as String);
      final decoded = codec3.decodeAppPayloadWithoutSender(input);
      expect(decoded.width, row['width']);
      expect(decoded.height, row['height']);
      expect(decoded.pixels, row['pixels'], reason: row['name'] as String);
      expect(decoded.transparentColor, row['transparentColor']);
      add('v3-${row['name']}', 3, decoded.width, decoded.height, input, _rasterRgba(decoded),
          metadata: {'container': row['container'], 'algorithm': row['algorithm'],
            'paletteProfile': decoded.paletteProfile.name});
    }
    final loader = FontLoader(MCOImageV4TextRendering.fontFamily)
      ..addFont(rootBundle.load('assets/fonts/Inter.ttf'));
    await loader.load();
    const codec4 = MCOImageV4Codec();
    for (final document in _documents()) {
      final encoded = codec4.encode(document, nonce: 0);
      final decoded = codec4.decodeBody(encoded.body).document;
      add('v4-${document.paletteProfile.name}-${document.mode.name}-${records.length}',
          4, decoded.width, decoded.height,
          Uint8List.fromList([0x14, ...encoded.body]), await _vectorRgba(decoded),
          metadata: {'paletteProfile': decoded.paletteProfile.name,
            'mode': decoded.mode.name, 'nonNormativeTextGlyphs':
              decoded.figures.any((figure) => figure is MCOImageV4Text)});
    }
    final paths = [
      'lib/helpers/mcoimg_v3_codec.dart', 'lib/helpers/mcoimg_v4_codec.dart',
      'lib/helpers/mcoimg_v4_model.dart', 'lib/helpers/mcoimg_palette.dart',
      'lib/helpers/mcotxt_app_codec.dart', 'lib/helpers/channel_app_data_helper.dart',
      'lib/helpers/mcoimg_dynamic_palettes.dart', 'lib/helpers/mcoimg_types.dart',
      'lib/widgets/mco_image_v4_view.dart', 'assets/fonts/Inter.ttf',
      fixtureFile.path, 'test/tools/export_mcoimg_shell_reference_test.dart',
      ...Directory('lib/MCOtxt').listSync(recursive: true).whereType<File>()
          .where((file) => file.path.endsWith('.dart')).map((file) => file.path),
    ]..sort();
    final hashes = <String, String>{
      for (final path in paths)
        path.replaceAll('\\', '/'): sha256.convert(File(path).readAsBytesSync()).toString(),
    };
    File('${staging.path}/manifest.json').writeAsStringSync(
      const JsonEncoder.withIndent('  ').convert({
        'schema': 1, 'coverageComplete': false,
        'renderer': 'Dart reference, canvas pixels, no AA/grid, Inter, straight RGBA; alpha=0 RGB=0',
        'remainingCoverage': ['all alternate wire command forms', 'all malformed-input branches',
          'coverage audit of v3 container/algorithm/palette/scan combinations'],
        'sources': hashes, 'fixtures': records,
      }), flush: true,
    );
    staging.renameSync(output.path);
    // ignore: avoid_print
    print('Captured ${records.length} reference fixtures in ${output.path}; no existing baseline overwritten.');
  }, skip: !_enabled, timeout: const Timeout(Duration(minutes: 10)));
}
