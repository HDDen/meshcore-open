import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mco_image_v4_view.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_EMOJI');
const _script = 'test/tools/export_mcoimg_shell_v4_emoji_test.dart';
const _directory = '../MCOimg-Windows-shell-extension/tests/fixtures/v4-emoji';
const _samples = ['🙂🧪', '👨‍👩‍👧‍👦', '🇫🇷🇯🇵', '👍🏽', '1️⃣❤️', 'Текст 🙂 link'];

MCOImageV4Document _document(int sample, MCOImageV4TextAlign align) => MCOImageV4Document(
  width: 256, height: 128, mode: MCOImageV4Mode.vector,
  paletteProfile: PaletteProfile.values[0], palette: const [0, 1],
  figures: [
    MCOImageV4Text(origin: const MCOImageV4Point(8, 0), fontSize: 32, width: 240,
      align: align, text: _samples[sample], style: const MCOImageV4Style(strokeColor: 1)),
    const MCOImageV4Text(origin: MCOImageV4Point(8, 54), fontSize: 16, width: 240,
      align: MCOImageV4TextAlign.left,
      text: 'https://example.invalid/chat', style: MCOImageV4Style(strokeColor: 1)),
    const MCOImageV4Text(origin: MCOImageV4Point(8, 94), fontSize: 16, width: 240,
      align: MCOImageV4TextAlign.left,
      text: 'Контроль Inter 123', style: MCOImageV4Style(strokeColor: 1)),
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
    if (raw == null || png == null) { throw StateError('Cannot capture emoji reference'); }
    final rgba = Uint8List.fromList(raw.buffer.asUint8List(raw.offsetInBytes, raw.lengthInBytes));
    for (var i = 0; i < rgba.length; i += 4) {
      if (rgba[i + 3] == 0) { rgba[i] = rgba[i + 1] = rgba[i + 2] = 0; }
    }
    return (rgba: rgba, png: Uint8List.fromList(png.buffer.asUint8List(png.offsetInBytes, png.lengthInBytes)));
  } finally { image?.dispose(); picture.dispose(); }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('freeze three-layer emoji scenes from unchanged Dart', () async {
    const sourcePaths = [
      'lib/helpers/mcoimg_v4_codec.dart', 'lib/helpers/mcoimg_v4_model.dart',
      'lib/widgets/mco_image_v4_view.dart', 'assets/fonts/Inter.ttf', _script,
    ];
    final hashes = {for (final path in sourcePaths) path: sha256.convert(File(path).readAsBytesSync()).toString()};
    final destination = Directory(_directory);
    if (destination.existsSync()) {
      final manifest = jsonDecode(File('$_directory/manifest.json').readAsStringSync()) as Map<String, dynamic>;
      expect(manifest['sources'], hashes);
      expect(manifest['cases'], 18);
      expect(sha256.convert(File('$_directory/cases.bin').readAsBytesSync()).toString(), manifest['binarySha256']);
      final previews = manifest['previews'] as Map<String, dynamic>;
      for (final entry in previews.entries) {
        expect(sha256.convert(File('$_directory/${entry.key}').readAsBytesSync()).toString(), entry.value);
      }
      stdout.writeln('Verified immutable emoji reference; no files regenerated.');
      return;
    }
    final loader = FontLoader(MCOImageV4TextRendering.fontFamily)
      ..addFont(rootBundle.load('assets/fonts/Inter.ttf'));
    await loader.load();
    final bytes = BytesBuilder(copy: false);
    void integer(int value, int size) {
      final data = ByteData(size);
      if (size == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      bytes.add(data.buffer.asUint8List());
    }
    bytes.add(ascii.encode('MCOV4C01')); integer(18, 4);
    const codec = MCOImageV4Codec();
    final previews = <String, Uint8List>{};
    for (var sample = 0; sample < _samples.length; sample++) {
      for (final align in MCOImageV4TextAlign.values) {
        final name = 'emoji-$sample-a${align.index}';
        final encoded = codec.encode(_document(sample, align), nonce: 0);
        final decoded = codec.decodeBody(encoded.body).document;
        expect(decoded.figures.length, 3);
        expect((decoded.figures[0] as MCOImageV4Text).text, _samples[sample]);
        expect((decoded.figures[1] as MCOImageV4Text).text, 'https://example.invalid/chat');
        final image = await _render(decoded);
        expect(image.rgba.length, 256 * 128 * 4);
        // A visible link/control must survive even when a host lacks an emoji font.
        expect([for (var p = 54 * 256 * 4 + 3; p < image.rgba.length; p += 4) image.rgba[p]].any((a) => a != 0), isTrue);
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
        previews['$name.png'] = image.png;
      }
    }
    final binary = bytes.takeBytes();
    final stage = Directory('../MCOimg-Windows-shell-extension/tests/fixtures/.staging-v4-emoji-${DateTime.now().microsecondsSinceEpoch}')..createSync();
    File('${stage.path}/cases.bin').writeAsBytesSync(binary, flush: true);
    for (final entry in previews.entries) { File('${stage.path}/${entry.key}').writeAsBytesSync(entry.value, flush: true); }
    File('${stage.path}/manifest.json').writeAsStringSync('${const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': 18, 'sources': hashes,
      'binarySha256': sha256.convert(binary).toString(),
      'previews': previews.map((name, data) => MapEntry(name, sha256.convert(data).toString())),
      'hostOs': Platform.operatingSystem, 'dartRuntime': Platform.version,
      'renderer': 'Unchanged Dart; embedded Inter plus host fallback; no geometry AA/grid',
      'scope': 'Host-dependent emoji reference; existing Inter zero-tolerance corpus remains authoritative',
      'nativeValidated': false,
    })}\n', flush: true);
    if (destination.existsSync()) { throw StateError('Refusing to overwrite emoji reference'); }
    stage.renameSync(destination.path);
    stdout.writeln('Captured 18 three-layer emoji references and PNG previews. Inspect emoji-0-a0.png before native changes.');
  }, skip: !_enabled || !Platform.isWindows, timeout: const Timeout(Duration(minutes: 10)));
}
