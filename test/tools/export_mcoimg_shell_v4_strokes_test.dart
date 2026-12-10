import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mco_image_v4_view.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_STROKES');

class _Bits {
  final _bytes = <int>[];
  var _used = 0;
  void put(int value, int bits) {
    if (bits < 0 || bits > 32 || value < 0 || value >= (1 << bits)) { throw StateError('Invalid stroke fixture field'); }
    for (var shift = 0; shift < bits; shift++) {
      if (_used == 0) { _bytes.add(0); }
      _bytes[_bytes.length - 1] |= ((value >> shift) & 1) << _used;
      _used = (_used + 1) % 8;
    }
  }
  void point(int x, int y) { put(x + 16, 9); put(y + 16, 9); }
  Uint8List finish() => Uint8List.fromList(_bytes);
}
class _Shape {
  final String name;
  final List<(int, int)> points;
  const _Shape(this.name, this.points);
}
const _shapes = [
  _Shape('dot-center', [(128, 128)]), _Shape('dot-origin', [(0, 0)]),
  _Shape('dot-min-overscan', [(-16, -16)]), _Shape('dot-max-overscan', [(271, 271)]),
  _Shape('horizontal', [(64, 128), (192, 128)]), _Shape('horizontal-reverse', [(192, 128), (64, 128)]),
  _Shape('vertical', [(128, 64), (128, 192)]), _Shape('vertical-reverse', [(128, 192), (128, 64)]),
  _Shape('diagonal', [(64, 64), (192, 192)]), _Shape('diagonal-reverse', [(192, 192), (64, 64)]),
  _Shape('diagonal-negative', [(64, 192), (192, 64)]), _Shape('diagonal-negative-reverse', [(192, 64), (64, 192)]),
  _Shape('zero-length', [(128, 128), (128, 128)]),
  _Shape('slope-half', [(64, 96), (192, 160)]), _Shape('slope-half-reverse', [(192, 160), (64, 96)]),
];

Uint8List _wire(_Shape shape, int width) {
  final b = _Bits();
  b.put(0, 2); b.put(0, 4); // vector, mono
  b.put(3, 2); b.put(0, 1); b.put(255, 8); // canonical 256x256
  b.put(1, 1); b.put(0, 1); // transparent background
  b.put(3, 4); b.put(width - 1, 8);
  b.put(shape.points.length == 1 ? 4 : 5, 4);
  for (final p in shape.points) { b.point(p.$1, p.$2); }
  b.put(0, 4);
  return Uint8List.fromList([0x14, 0, ...b.finish()]);
}

Future<Uint8List> _rgba(MCOImageV4Document document) async {
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  MCOImageV4Painter(document, antiAlias: false, showGrid: false).paint(canvas, const ui.Size(256, 256));
  final picture = recorder.endRecording();
  ui.Image? image;
  try {
    image = await picture.toImage(256, 256);
    final data = await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    if (data == null) { throw StateError('No Dart stroke pixels'); }
    return Uint8List.fromList(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
  } finally { image?.dispose(); picture.dispose(); }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('capture exact Dart aliased dot and square-cap line coverage', () async {
    const root = '../MCOimg-Windows-shell-extension/tests/fixtures';
    final seed = jsonDecode(File('$root/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final sources = ['lib/helpers/mcoimg_v4_codec.dart', 'lib/helpers/mcoimg_v4_model.dart',
      'lib/helpers/mcoimg_palette.dart', 'lib/helpers/mcoimg_dynamic_palettes.dart', 'lib/helpers/mcoimg_types.dart',
      'lib/widgets/mco_image_v4_view.dart'];
    final digests = {for (final path in sources) path: sha256.convert(File(path).readAsBytesSync()).toString()};
    for (final entry in digests.entries) {
      expect(entry.value, (seed['sources'] as Map)[entry.key], reason: 'Source differs from frozen seed: ${entry.key}');
    }
    final records = BytesBuilder(copy: false);
    void integer(int value, int bytes) {
      final data = ByteData(bytes);
      if (bytes == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      records.add(data.buffer.asUint8List());
    }
    var count = 0;
    const codec = MCOImageV4Codec();
    expect(_shapes.length, 15);
    for (final shape in _shapes) {
      for (var width = 1; width <= 256; width++) {
        final name = '${shape.name}-w$width';
        final input = _wire(shape, width);
        final document = codec.decodeBody(Uint8List.sublistView(input, 1)).document;
        expect(document.width, 256); expect(document.height, 256);
        expect(document.backgroundColor, isNull); expect(document.figures.length, 1);
        final figure = document.figures.single;
        expect(figure.style.strokeWidth, width);
        expect(figure.style.fillColor, isNull);
        expect(document.palette[figure.style.strokeColor!], 1); // canonical mono black
        final actual = figure is MCOImageV4Dot ? [figure.point]
          : figure is MCOImageV4Line ? [figure.start, figure.end]
          : throw StateError('Unexpected stroke fixture figure');
        expect(actual.map((p) => (p.x, p.y)).toList(), shape.points);
        final pixels = await _rgba(document);
        expect(pixels.length, 256 * 256 * 4);
        final label = utf8.encode(name);
        integer(label.length, 2); records.add(label); integer(input.length, 4); records.add(input);
        integer(256, 2); integer(256, 2);
        // A convex aliased primitive has one solid interval per row. Store it
        // losslessly, avoiding ~1 GiB of duplicate RGBA across the matrix.
        for (var y = 0; y < 256; y++) {
          var left = 256, right = 0;
          for (var x = 0; x < 256; x++) {
            final offset = (y * 256 + x) * 4;
            final alpha = pixels[offset + 3];
            if (alpha != 0 && alpha != 255) { throw StateError('$name has fractional alpha at $x,$y'); }
            if (alpha != 0) {
              if (pixels[offset] != 0 || pixels[offset + 1] != 0 || pixels[offset + 2] != 0) {
                throw StateError('$name has nonblack coverage at $x,$y');
              }
              if (left == 256) { left = x; }
              right = x + 1;
            }
          }
          if (left == 256) { left = 0; }
          for (var x = left; x < right; x++) {
            if (pixels[(y * 256 + x) * 4 + 3] != 255) { throw StateError('$name has a coverage hole at $x,$y'); }
          }
          integer(left, 2); integer(right, 2);
        }
        count++;
      }
    }
    expect(count, 3840);
    final output = BytesBuilder(copy: false)..add(ascii.encode('MCOV4L01'));
    final size = ByteData(4)..setUint32(0, count, Endian.little);
    output.add(size.buffer.asUint8List()); output.add(records.takeBytes());
    final bytes = output.takeBytes();
    const script = 'test/tools/export_mcoimg_shell_v4_strokes_test.dart';
    final manifest = const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': count, 'binarySha256': sha256.convert(bytes).toString(),
      'sources': {...digests, script: sha256.convert(File(script).readAsBytesSync()).toString()},
      'renderer': 'Dart 256x256, no AA/grid/selection, mono black over transparent',
      'record': 'name/input lengths and bytes, u16 width/height, u16 left/right-exclusive per row; empty row 0/0',
      'coverageComplete': false, 'scope': 'stroke widths 1..256, four dot anchors, axis/diagonal/half-slope lines and reversals, zero-length line',
      'remaining': ['other line slopes/coordinates', 'paths/joins/areas/curves', 'text glyphs', 'native pixel implementation'],
    });
    final destination = Directory('$root/v4-strokes');
    if (destination.existsSync()) {
      expect(File('${destination.path}/cases.bin').readAsBytesSync(), bytes, reason: 'Existing stroke corpus is immutable');
      expect(File('${destination.path}/manifest.json').readAsStringSync(), manifest);
    } else {
      final stage = Directory('$root/.staging-v4-strokes-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(bytes, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
      stage.renameSync(destination.path);
    }
    // ignore: avoid_print
    print('Captured $count exact dot/line coverage cases; native primitives still require implementation.');
  }, skip: !_enabled, timeout: const Timeout(Duration(minutes: 10)));
}

