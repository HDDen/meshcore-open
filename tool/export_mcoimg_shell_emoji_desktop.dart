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

const _samples = ['🙂🧪', '👨‍👩‍👧‍👦', '🇫🇷🇯🇵', '👍🏽', '1️⃣❤️', 'Текст 🙂 link'];
const _sources = [
  'tool/export_mcoimg_shell_emoji_desktop.dart', 'lib/helpers/mcoimg_v4_codec.dart',
  'lib/helpers/mcoimg_v4_model.dart', 'lib/widgets/mco_image_v4_view.dart', 'assets/fonts/Inter.ttf',
];

MCOImageV4Document _scene(String text, MCOImageV4TextAlign align) => MCOImageV4Document(
  width: 256, height: 128, mode: MCOImageV4Mode.vector,
  paletteProfile: PaletteProfile.values[0], palette: const [0, 1],
  figures: [
    MCOImageV4Text(origin: const MCOImageV4Point(8, 0), fontSize: 32, width: 240,
      align: align, text: text, style: const MCOImageV4Style(strokeColor: 1)),
    const MCOImageV4Text(origin: MCOImageV4Point(8, 54), fontSize: 16, width: 240,
      align: MCOImageV4TextAlign.left, text: 'https://example.invalid/chat', style: MCOImageV4Style(strokeColor: 1)),
    const MCOImageV4Text(origin: MCOImageV4Point(8, 94), fontSize: 16, width: 240,
      align: MCOImageV4TextAlign.left, text: 'Контроль Inter 123', style: MCOImageV4Style(strokeColor: 1)),
  ],
);

Future<({Uint8List rgba, Uint8List png})> _render(MCOImageV4Document document) async {
  final recorder = ui.PictureRecorder();
  MCOImageV4Painter(document, antiAlias: false, showGrid: false)
      .paint(ui.Canvas(recorder), const ui.Size(256, 128));
  final picture = recorder.endRecording();
  ui.Image? image;
  try {
    image = await picture.toImage(256, 128);
    final raw = await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    if (raw == null || png == null) { throw StateError('Cannot capture reference'); }
    final rgba = Uint8List.fromList(raw.buffer.asUint8List(raw.offsetInBytes, raw.lengthInBytes));
    for (var p = 0; p < rgba.length; p += 4) {
      if (rgba[p + 3] == 0) { rgba[p] = rgba[p + 1] = rgba[p + 2] = 0; }
    }
    return (rgba: rgba, png: Uint8List.fromList(png.buffer.asUint8List(png.offsetInBytes, png.lengthInBytes)));
  } finally { image?.dispose(); picture.dispose(); }
}

Future<void> _capture() async {
  if (!Platform.isWindows) { throw StateError('Windows desktop engine required'); }
  const root = String.fromEnvironment('MCOIMG_SHELL_ROOT');
  if (root.isEmpty) { throw StateError('Pass --dart-define=MCOIMG_SHELL_ROOT=<repository root>'); }
  File file(String path) => File('$root/$path');
  final hashes = {for (final path in _sources) path: sha256.convert(file(path).readAsBytesSync()).toString()};
  final destination = Directory('$root/../MCOimg-Windows-shell-extension/tests/fixtures/v4-emoji-desktop');
  if (destination.existsSync()) {
    final manifest = jsonDecode(File('${destination.path}/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    if (jsonEncode(manifest['sources']) != jsonEncode(hashes)) { throw StateError('Frozen desktop sources differ'); }
    final expected = manifest['files'] as Map<String, dynamic>;
    for (final entry in expected.entries) {
      if (sha256.convert(File('${destination.path}/${entry.key}').readAsBytesSync()).toString() != entry.value) {
        throw StateError('Frozen desktop reference differs: ${entry.key}');
      }
    }
    stdout.writeln('Verified existing desktop reference; nothing regenerated.');
    return;
  }
  final loader = FontLoader(MCOImageV4TextRendering.fontFamily)
    ..addFont(rootBundle.load('assets/fonts/Inter.ttf'));
  await loader.load();
  const codec = MCOImageV4Codec();
  final bytes = BytesBuilder(copy: false);
  void integer(int value, int size) {
    final data = ByteData(size);
    if (size == 2) { data.setUint16(0, value, Endian.little); }
    else { data.setUint32(0, value, Endian.little); }
    bytes.add(data.buffer.asUint8List());
  }
  final files = <String, Uint8List>{};
  bytes.add(ascii.encode('MCOV4C01')); integer(18, 4);
  for (var sample = 0; sample < _samples.length; sample++) {
    for (final align in MCOImageV4TextAlign.values) {
      final name = 'emoji-$sample-a${align.index}';
      final encoded = codec.encode(_scene(_samples[sample], align), nonce: 0);
      final document = codec.decodeBody(encoded.body).document;
      if (document.figures.length != 3 || (document.figures[0] as MCOImageV4Text).text != _samples[sample]) {
        throw StateError('Emoji scene roundtrip changed');
      }
      final image = await _render(document);
      if (sample == 0) {
        var colored = 0;
        for (var p = 0; p < 54 * 256 * 4; p += 4) {
          if (image.rgba[p + 3] != 0 && (image.rgba[p] != image.rgba[p + 1] || image.rgba[p + 1] != image.rgba[p + 2])) { colored++; }
        }
        if (colored == 0) { throw StateError('No color emoji rendered; refusing a missing-font reference'); }
      }
      final input = Uint8List.fromList([0x14, ...encoded.body]);
      final label = utf8.encode(name);
      integer(label.length, 2); bytes.add(label);
      integer(input.length, 4); bytes.add(input);
      integer(256, 2); integer(128, 2);
      for (var y = 0; y < 128; y++) {
        int pixel(int x) { final p = (y * 256 + x) * 4;
          return image.rgba[p] | (image.rgba[p + 1] << 8) | (image.rgba[p + 2] << 16) | (image.rgba[p + 3] << 24);
        }
        final runs = <(int, int)>[];
        for (var x = 0; x < 256;) {
          final start = x, rgba = pixel(x++);
          while (x < 256 && pixel(x) == rgba) { x++; }
          runs.add((x - start, rgba));
        }
        integer(runs.length, 2);
        for (final (length, rgba) in runs) { integer(length, 2); integer(rgba, 4); }
      }
      files['$name.png'] = image.png;
    }
  }
  files['cases.bin'] = bytes.takeBytes();
  final stage = Directory('${destination.parent.path}/.staging-emoji-desktop-${DateTime.now().microsecondsSinceEpoch}')..createSync();
  for (final entry in files.entries) { File('${stage.path}/${entry.key}').writeAsBytesSync(entry.value, flush: true); }
  File('${stage.path}/manifest.json').writeAsStringSync('${const JsonEncoder.withIndent('  ').convert({
    'schema': 1, 'cases': 18, 'sources': hashes,
    'files': files.map((name, data) => MapEntry(name, sha256.convert(data).toString())),
    'renderer': 'Ordinary Windows Flutter engine; unchanged MCOimg painter, Inter and host emoji fallback',
    'dartRuntime': Platform.version, 'nativeValidated': false,
  })}\n', flush: true);
  if (destination.existsSync()) { throw StateError('Refusing to overwrite desktop reference'); }
  stage.renameSync(destination.path);
  stdout.writeln('Captured 18 desktop emoji references in ../MCOimg-Windows-shell-extension/tests/fixtures/v4-emoji-desktop.');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Directionality(textDirection: TextDirection.ltr,
    child: Center(child: Text('Capturing MCOimg emoji references...'))));
  try { await _capture(); exit(0); }
  catch (error, stack) { stderr.writeln('Emoji capture failed: $error\n$stack'); exit(1); }
}
