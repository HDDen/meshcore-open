import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mco_image_v4_view.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_RECTANGLES');
const _widths = [1, 2, 3, 7, 16, 63, 128, 255, 256];

class _Shape {
  final String name;
  final List<(int, int)> points;
  final bool allWidths;
  const _Shape(this.name, this.points, {this.allWidths = false});
}
const _shapes = [
  // Wire order is first corner, opposite corner, adjacent corner.
  _Shape('axis', [(64, 64), (192, 192), (192, 64)], allWidths: true),
  _Shape('axis-reversed', [(192, 192), (64, 64), (192, 64)]),
  _Shape('diamond', [(128, 32), (128, 224), (224, 128)], allWidths: true),
  _Shape('diamond-reversed', [(128, 224), (128, 32), (224, 128)]),
  _Shape('skew', [(48, 64), (192, 192), (208, 80)]),
  _Shape('skew-reversed', [(192, 192), (48, 64), (208, 80)]),
  _Shape('thin-horizontal', [(64, 128), (192, 129), (192, 128)]),
  _Shape('thin-vertical', [(128, 64), (129, 192), (129, 64)]),
  _Shape('min-overscan', [(-16, -16), (64, 64), (64, -16)]),
  _Shape('max-overscan', [(192, 192), (271, 271), (271, 192)]),
  _Shape('derived-corner-outside', [(0, 0), (271, 271), (-16, 0)]),
  _Shape('collinear', [(64, 128), (192, 128), (128, 128)]),
];
class _Style {
  final String name;
  final int? fill, stroke;
  const _Style(this.name, this.fill, this.stroke);
}
const _styles = [
  _Style('fill', 0, null), _Style('stroke', null, 1),
  _Style('fill-stroke', 0, 1), _Style('none', null, null),
];

class _Bits {
  final _bytes = <int>[];
  var _used = 0;
  void put(int value, int bits) {
    if (bits < 0 || bits > 32 || value < 0 || value >= (1 << bits)) { throw StateError('Invalid rectangle fixture field'); }
    for (var shift = 0; shift < bits; shift++) {
      if (_used == 0) { _bytes.add(0); }
      _bytes[_bytes.length - 1] |= ((value >> shift) & 1) << _used;
      _used = (_used + 1) % 8;
    }
  }
  Uint8List finish() => Uint8List.fromList(_bytes);
}
Uint8List _wire(_Shape shape, _Style style, int width, int? background) {
  final bits = _Bits();
  bits.put(0, 2); bits.put(0, 4); // vector, mono
  bits.put(3, 2); bits.put(0, 1); bits.put(255, 8); // canonical 256x256
  bits.put(1, 1); bits.put(background == null ? 0 : 1, 1);
  if (background != null) { bits.put(background, 1); }
  bits.put(1, 4); bits.put(style.fill == null ? 0 : 1, 1);
  if (style.fill != null) { bits.put(style.fill!, 1); }
  bits.put(2, 4); bits.put(style.stroke == null ? 0 : 1, 1);
  if (style.stroke != null) { bits.put(style.stroke!, 1); }
  bits.put(3, 4); bits.put(width - 1, 8);
  bits.put(6, 4);
  for (final (x, y) in shape.points) { bits.put(x + 16, 9); bits.put(y + 16, 9); }
  bits.put(0, 4);
  return Uint8List.fromList([0x14, 0, ...bits.finish()]);
}
Future<Uint8List> _rgba(MCOImageV4Document document) async {
  final recorder = ui.PictureRecorder();
  MCOImageV4Painter(document, antiAlias: false, showGrid: false).paint(ui.Canvas(recorder), const ui.Size(256, 256));
  final picture = recorder.endRecording();
  ui.Image? image;
  try {
    image = await picture.toImage(256, 256);
    final data = await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    if (data == null) { throw StateError('No Dart rectangle pixels'); }
    return Uint8List.fromList(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
  } finally { image?.dispose(); picture.dispose(); }
}
int _tag(Uint8List pixels, int x, int y) {
  final offset = (y * 256 + x) * 4;
  final alpha = pixels[offset + 3];
  if (alpha == 0) { return 0; } // Hidden RGB is normalized to zero in the corpus.
  if (alpha != 255) { throw StateError('Fractional rectangle coverage at $x,$y'); }
  final red = pixels[offset];
  if ((red != 0 && red != 255) || pixels[offset + 1] != red || pixels[offset + 2] != red) {
    throw StateError('Unexpected rectangle color at $x,$y');
  }
  return red == 255 ? 1 : 2;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('freeze rectangle fill, closed miter stroke and clipped coverage before native port', () async {
    const root = '../MCOimg-Windows-shell-extension/tests/fixtures';
    const script = 'test/tools/export_mcoimg_shell_v4_rectangles_test.dart';
    final seed = jsonDecode(File('$root/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final sources = ['lib/helpers/mcoimg_v4_codec.dart', 'lib/helpers/mcoimg_v4_model.dart',
      'lib/helpers/mcoimg_palette.dart', 'lib/helpers/mcoimg_dynamic_palettes.dart',
      'lib/helpers/mcoimg_types.dart', 'lib/widgets/mco_image_v4_view.dart'];
    final hashes = {for (final path in sources) path: sha256.convert(File(path).readAsBytesSync()).toString()};
    for (final entry in hashes.entries) {
      expect(entry.value, (seed['sources'] as Map)[entry.key], reason: 'Source differs from frozen seed: ${entry.key}');
    }
    final records = BytesBuilder(copy: false);
    void integer(int value, int bytes) {
      final data = ByteData(bytes);
      if (bytes == 1) { data.setUint8(0, value); }
      else if (bytes == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      records.add(data.buffer.asUint8List());
    }
    const codec = MCOImageV4Codec();
    var count = 0;
    Future<void> capture(_Shape shape, _Style style, int width, int? background) async {
      final name = '${shape.name}-${style.name}-w$width-bg${background ?? 'clear'}';
      final input = _wire(shape, style, width, background);
      final document = codec.decodeBody(Uint8List.sublistView(input, 1)).document;
      expect(document.width, 256); expect(document.height, 256);
      final rectangle = document.figures.single as MCOImageV4Rect;
      expect([rectangle.first, rectangle.second, rectangle.third].map((p) => (p.x, p.y)).toList(), shape.points);
      expect(rectangle.style.strokeWidth, width);
      expect(rectangle.style.fillColor == null ? null : document.palette[rectangle.style.fillColor!], style.fill);
      expect(rectangle.style.strokeColor == null ? null : document.palette[rectangle.style.strokeColor!], style.stroke);
      expect(document.backgroundColor == null ? null : document.palette[document.backgroundColor!], background);
      final pixels = await _rgba(document);
      if (style.fill == null && style.stroke == null) {
        final expectedTag = background == null ? 0 : background == 0 ? 1 : 2;
        for (var y = 0; y < 256; y++) {
          for (var x = 0; x < 256; x++) {
            if (_tag(pixels, x, y) != expectedTag) { throw StateError('$name unexpectedly paints at $x,$y'); }
          }
        }
      }
      if (shape.name == 'axis' && style.name == 'fill' && background == null) {
        expect(_tag(pixels, 64, 64), 0); expect(_tag(pixels, 65, 65), 1);
        expect(_tag(pixels, 192, 192), 1); expect(_tag(pixels, 193, 193), 0);
      }
      if (shape.name == 'axis' && style.name == 'fill-stroke' && width == 3 && background == null) {
        expect(_tag(pixels, 64, 64), 2, reason: 'Closed stroke paints over fill');
        expect(_tag(pixels, 128, 128), 1, reason: 'Fill remains visible inside the closed stroke');
      }
      final nameBytes = utf8.encode(name);
      integer(nameBytes.length, 2); records.add(nameBytes);
      integer(input.length, 4); records.add(input); integer(256, 2); integer(256, 2);
      for (var y = 0; y < 256; y++) {
        final runs = <(int, int)>[];
        var tag = _tag(pixels, 0, y), length = 1;
        for (var x = 1; x < 256; x++) {
          final next = _tag(pixels, x, y);
          if (next == tag) { length++; }
          else { runs.add((length, tag)); length = 1; tag = next; }
        }
        runs.add((length, tag));
        integer(runs.length, 2);
        for (final (length, tag) in runs) { integer(length, 2); integer(tag, 1); }
      }
      count++;
    }
    expect(_shapes.length, 12); expect(_styles.length, 4);
    for (final shape in _shapes) {
      for (final style in _styles) {
        final widths = shape.allWidths && style.stroke != null ? List.generate(256, (i) => i + 1) : _widths;
        for (final width in widths) { await capture(shape, style, width, null); }
        for (final background in [0, 1]) { await capture(shape, style, 3, background); }
      }
    }
    expect(count, 1516);
    final output = BytesBuilder(copy: false)..add(ascii.encode('MCOV4Q01'));
    output.add((ByteData(4)..setUint32(0, count, Endian.little)).buffer.asUint8List());
    output.add(records.takeBytes());
    final bytes = output.takeBytes();
    final manifest = const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': count, 'binarySha256': sha256.convert(bytes).toString(),
      'sources': {...hashes, script: sha256.convert(File(script).readAsBytesSync()).toString()},
      'renderer': 'Dart 256x256, no AA/grid/selection, mono white/black with transparent/white/black background',
      'record': 'u16 name length/name, u32 input length/input, u16 width/height; per row u16 run count, runs of u16 length/u8 tag (0 transparent, 1 white, 2 black)',
      'coverageComplete': false,
      'scope': '12 rectangle geometries, four fill/stroke states, axis and diamond strokes at every width 1..256, boundary/overscan/derived-corner/degenerate cases',
      'remaining': ['other sizes/profiles/coordinates', 'arbitrary paths and joins', 'ellipses/waves/glyphs', 'native rectangle rendering'],
    });
    final destination = Directory('$root/v4-rectangles');
    if (destination.existsSync()) {
      expect(File('${destination.path}/cases.bin').readAsBytesSync(), bytes, reason: 'Existing rectangle corpus is immutable');
      expect(File('${destination.path}/manifest.json').readAsStringSync(), manifest);
    } else {
      final stage = Directory('$root/.staging-v4-rectangles-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(bytes, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
      stage.renameSync(destination.path);
    }
    // ignore: avoid_print
    print('Captured $count exact rectangle masks; native rectangle rendering has not changed.');
  }, skip: !_enabled, timeout: const Timeout(Duration(minutes: 10)));
}
