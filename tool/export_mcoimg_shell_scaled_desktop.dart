import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mco_image_v4_view.dart';

const _sources = [
  'tool/export_mcoimg_shell_scaled_desktop.dart', 'lib/helpers/mcoimg_v4_codec.dart',
  'lib/helpers/mcoimg_v4_model.dart', 'lib/widgets/mco_image_v4_view.dart', 'assets/fonts/Inter.ttf',
];

List<({String name, MCOImageV4Document document})> _scenes() {
  MCOImageV4RasterLayer raster({bool small = false}) => MCOImageV4RasterLayer(
    x: small ? 6 : 0, y: small ? 4 : 0, width: small ? 12 : 32, height: small ? 12 : 24,
    transparentColor: small ? 0 : null,
    pixels: List.generate((small ? 12 : 32) * (small ? 12 : 24),
      (i) => small ? (i % 3 == 0 ? 0 : 4) : ((i % 32 ~/ 2 + i ~/ 32 ~/ 2).isEven ? 2 : 4)));
  const vectors = <MCOImageV4Figure>[
    MCOImageV4Dot(point: MCOImageV4Point(5, 5), style: MCOImageV4Style(strokeColor: 1, strokeWidth: 3)),
    MCOImageV4Line(start: MCOImageV4Point(1, 2), end: MCOImageV4Point(29, 21), style: MCOImageV4Style(strokeColor: 1)),
    MCOImageV4Ellipse(first: MCOImageV4Point(15, 2), second: MCOImageV4Point(29, 14),
      third: MCOImageV4Point(24, 0), style: MCOImageV4Style(strokeColor: 3)),
    MCOImageV4Rect(first: MCOImageV4Point(18, 15), second: MCOImageV4Point(30, 22),
      third: MCOImageV4Point(30, 15), style: MCOImageV4Style(fillColor: 5, strokeColor: 1)),
    MCOImageV4Wave(start: MCOImageV4Point(2, 20), end: MCOImageV4Point(15, 20), depth: -3,
      closed: false, style: MCOImageV4Style(strokeColor: 1)),
  ];
  const letters = <MCOImageV4Figure>[
    MCOImageV4Text(origin: MCOImageV4Point(0, 0), fontSize: 3, width: 32,
      align: MCOImageV4TextAlign.left, text: 'Inter Й 123', style: MCOImageV4Style(strokeColor: 1)),
    MCOImageV4Text(origin: MCOImageV4Point(0, 7), fontSize: 2, width: 32,
      align: MCOImageV4TextAlign.left, text: 'https://example.invalid', style: MCOImageV4Style(strokeColor: 1)),
    MCOImageV4Text(origin: MCOImageV4Point(0, 15), fontSize: 3, width: 32,
      align: MCOImageV4TextAlign.center, text: 'Масштаб', style: MCOImageV4Style(strokeColor: 1)),
  ];
  const emoji = <MCOImageV4Figure>[
    MCOImageV4Text(origin: MCOImageV4Point(1, 0), fontSize: 6, width: 30,
      align: MCOImageV4TextAlign.center, text: '🤔', style: MCOImageV4Style(strokeColor: 1)),
    MCOImageV4Text(origin: MCOImageV4Point(0, 10), fontSize: 2, width: 32,
      align: MCOImageV4TextAlign.left, text: 'https://example.invalid', style: MCOImageV4Style(strokeColor: 1)),
    MCOImageV4Text(origin: MCOImageV4Point(0, 16), fontSize: 2, width: 32,
      align: MCOImageV4TextAlign.center, text: 'Inter 123', style: MCOImageV4Style(strokeColor: 1)),
  ];
  final scenes = <({String name, bool mixed, List<MCOImageV4Figure> figures})>[
    (name: 'raster', mixed: true, figures: [raster()]),
    (name: 'vectors', mixed: false, figures: vectors),
    (name: 'text', mixed: false, figures: letters),
    (name: 'emoji', mixed: false, figures: emoji),
    (name: 'raster-below', mixed: true, figures: [raster(), ...vectors, ...letters]),
    (name: 'raster-between', mixed: true, figures: [...letters, raster(small: true), ...vectors, ...emoji]),
    (name: 'groups', mixed: true, figures: [raster(), MCOImageV4Group(figures: [
      ...vectors, MCOImageV4Group(figures: letters),
    ])]),
  ];
  return [for (final scene in scenes) (name: scene.name, document: MCOImageV4Document(
    width: 32, height: 24, mode: scene.mixed ? MCOImageV4Mode.mixed : MCOImageV4Mode.vector,
    paletteProfile: PaletteProfile.values[2], palette: List.generate(8, (i) => i),
    backgroundColor: 0, figures: scene.figures))];
}

Future<({Uint8List rgba, Uint8List png})> _render(MCOImageV4Document document) async {
  final recorder = ui.PictureRecorder();
  MCOImageV4Painter(document, antiAlias: false, showGrid: false)
      .paint(ui.Canvas(recorder), const ui.Size(512, 384));
  final picture = recorder.endRecording();
  ui.Image? image;
  try {
    image = await picture.toImage(512, 384);
    final raw = await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    if (raw == null || png == null) { throw StateError('Cannot capture scaled reference'); }
    return (rgba: Uint8List.fromList(raw.buffer.asUint8List(raw.offsetInBytes, raw.lengthInBytes)),
      png: Uint8List.fromList(png.buffer.asUint8List(png.offsetInBytes, png.lengthInBytes)));
  } finally { image?.dispose(); picture.dispose(); }
}

Future<void> _capture() async {
  if (!Platform.isWindows) { throw StateError('Windows desktop engine required'); }
  const root = String.fromEnvironment('MCOIMG_SHELL_ROOT');
  if (root.isEmpty) { throw StateError('Pass --dart-define=MCOIMG_SHELL_ROOT=<repository root>'); }
  final hashes = {for (final path in _sources) path: sha256.convert(File('$root/$path').readAsBytesSync()).toString()};
  final destination = Directory('$root/../MCOimg-Windows-shell-extension/tests/fixtures/v4-scaled-desktop');
  if (destination.existsSync()) {
    final manifest = jsonDecode(File('${destination.path}/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    if (jsonEncode(manifest['sources']) != jsonEncode(hashes)) { throw StateError('Frozen scaling sources differ'); }
    for (final entry in (manifest['files'] as Map<String, dynamic>).entries) {
      if (sha256.convert(File('${destination.path}/${entry.key}').readAsBytesSync()).toString() != entry.value) {
        throw StateError('Frozen scaling reference differs: ${entry.key}');
      }
    }
    stdout.writeln('Verified existing scaled reference; nothing regenerated.');
    return;
  }
  final loader = FontLoader(MCOImageV4TextRendering.fontFamily)..addFont(rootBundle.load('assets/fonts/Inter.ttf'));
  await loader.load();
  const codec = MCOImageV4Codec();
  final bytes = BytesBuilder(copy: false), files = <String, Uint8List>{};
  void integer(int value, int size) {
    final data = ByteData(size);
    if (size == 2) { data.setUint16(0, value, Endian.little); }
    else { data.setUint32(0, value, Endian.little); }
    bytes.add(data.buffer.asUint8List());
  }
  bytes.add(ascii.encode('MCOSCL01')); integer(21, 4);
  for (final scene in _scenes()) {
    final encoded = codec.encode(scene.document, nonce: 0);
    final document = codec.decodeBody(encoded.body).document;
    if (document.width != 32 || document.height != 24 || document.figures.length != scene.document.figures.length) {
      throw StateError('Scaled scene roundtrip changed');
    }
    final image = await _render(document);
    if (scene.name == 'emoji') {
      var colored = false;
      for (var p = 0; p < image.rgba.length; p += 4) {
        colored |= image.rgba[p] != image.rgba[p + 1] || image.rgba[p + 1] != image.rgba[p + 2];
      }
      if (!colored) { throw StateError('No color emoji rendered; refusing missing-font reference'); }
    }
    files['${scene.name}-512.png'] = image.png;
    final input = Uint8List.fromList([0x14, ...encoded.body]);
    for (final (width, height) in [(512, 384), (128, 96), (211, 158)]) {
      final name = utf8.encode('${scene.name}-${width}x$height');
      integer(name.length, 2); bytes.add(name);
      integer(input.length, 4); bytes.add(input);
      integer(width, 2); integer(height, 2);
      for (var y = 0; y < height; y++) {
        int pixel(int x) { final p = (((y * 384 ~/ height) * 512) + x * 512 ~/ width) * 4;
          return image.rgba[p] | (image.rgba[p + 1] << 8) | (image.rgba[p + 2] << 16) | (image.rgba[p + 3] << 24);
        }
        final runs = <(int, int)>[];
        for (var x = 0; x < width;) {
          final start = x, rgba = pixel(x++);
          while (x < width && pixel(x) == rgba) { x++; }
          runs.add((x - start, rgba));
        }
        integer(runs.length, 2);
        for (final (length, rgba) in runs) { integer(length, 2); integer(rgba, 4); }
      }
    }
  }
  files['cases.bin'] = bytes.takeBytes();
  final stage = Directory('${destination.parent.path}/.staging-scaled-desktop-${DateTime.now().microsecondsSinceEpoch}')..createSync();
  for (final entry in files.entries) { File('${stage.path}/${entry.key}').writeAsBytesSync(entry.value, flush: true); }
  File('${stage.path}/manifest.json').writeAsStringSync('${const JsonEncoder.withIndent('  ').convert({
    'schema': 1, 'cases': 21, 'sources': hashes,
    'files': files.map((name, data) => MapEntry(name, sha256.convert(data).toString())),
    'renderer': 'Unchanged desktop Dart painter; 32x24 logical canvas -> 512x384; nearest reduction to 128x96 and 211x158',
    'scenes': 'Raster, vectors, tiny Inter text, emoji, interleaved layers and groups',
    'record': 'MCOSCL01/u32 count; u16 name/name, u32 input/input, u16 output width/height; per row u16 runs; u16 length/u32 RGBA',
    'dartRuntime': Platform.version, 'nativeValidated': false,
  })}\n', flush: true);
  if (destination.existsSync()) { throw StateError('Refusing to overwrite scaled reference'); }
  stage.renameSync(destination.path);
  stdout.writeln('Captured 21 scaled references and 7 PNGs in ../MCOimg-Windows-shell-extension/tests/fixtures/v4-scaled-desktop.');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Directionality(textDirection: TextDirection.ltr,
    child: Center(child: Text('Capturing MCOimg scaled references...'))));
  try { await _capture(); exit(0); }
  catch (error, stack) { stderr.writeln('Scaled capture failed: $error\n$stack'); exit(1); }
}
