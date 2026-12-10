import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mco_image_v4_view.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_CURVES');
const _widths = [1, 2, 3, 7, 16, 63, 128, 255, 256];
enum _Kind { ellipse, wave }
class _Geometry {
  final String name;
  final _Kind kind;
  final List<(int, int)> points;
  final bool allWidths, lineFallback;
  const _Geometry(this.name, this.kind, this.points, {this.allWidths = false, this.lineFallback = false});
}
const _ellipses = [
  _Geometry('circle', _Kind.ellipse, [(64, 128), (192, 128), (128, 192)], allWidths: true),
  _Geometry('circle-shifted', _Kind.ellipse, [(0, 64), (128, 64), (64, 128)]),
  _Geometry('axis', _Kind.ellipse, [(32, 128), (224, 128), (128, 176)], allWidths: true),
  _Geometry('vertical', _Kind.ellipse, [(128, 32), (128, 224), (176, 128)]),
  _Geometry('axis-reversed', _Kind.ellipse, [(224, 128), (32, 128), (128, 176)]),
  _Geometry('rotated-circle', _Kind.ellipse, [(64, 64), (192, 192), (192, 64)]),
  _Geometry('slanted', _Kind.ellipse, [(32, 64), (224, 192), (48, 192)]),
  _Geometry('line-fallback', _Kind.ellipse, [(32, 128), (224, 128), (128, 128)], lineFallback: true),
  _Geometry('below-half-minor', _Kind.ellipse, [(32, 128), (224, 129), (128, 129)], lineFallback: true),
  _Geometry('above-half-minor', _Kind.ellipse, [(32, 128), (224, 130), (128, 130)]),
  _Geometry('min-overscan', _Kind.ellipse, [(-16, 64), (128, 64), (64, -16)]),
  _Geometry('max-overscan', _Kind.ellipse, [(128, 192), (271, 192), (192, 271)]),
];
const _waves = [
  _Geometry('horizontal', _Kind.wave, [(32, 128), (224, 128)]),
  _Geometry('vertical', _Kind.wave, [(128, 32), (128, 224)]),
  _Geometry('slanted', _Kind.wave, [(32, 64), (224, 192)]),
  _Geometry('reversed', _Kind.wave, [(224, 192), (32, 64)]),
  _Geometry('overscan', _Kind.wave, [(-16, 192), (271, 64)]),
  _Geometry('coincident', _Kind.wave, [(128, 128), (128, 128)]),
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
class _Case {
  final _Geometry geometry;
  final _Style style;
  final int width, depth;
  final int? background;
  final bool closed;
  const _Case(this.geometry, this.style, this.width, {this.depth = 0, this.background, this.closed = false});
  String get name => '${geometry.name}-${closed ? 'closed' : 'open'}-${style.name}-w$width-d$depth-bg${background ?? 'clear'}';
}
Iterable<_Case> _ellipseCases() sync* {
  for (final geometry in _ellipses) {
    for (final style in _styles) {
      final widths = geometry.allWidths && style.stroke != null ? List.generate(256, (i) => i + 1) : _widths;
      for (final width in widths) { yield _Case(geometry, style, width, closed: true); }
      for (final background in [0, 1]) { yield _Case(geometry, style, 3, closed: true, background: background); }
    }
  }
}
Iterable<_Case> _waveCases() sync* {
  for (final geometry in _waves) {
    for (final depth in [1, -1, 7, -7, 64, -64, 256, -256]) {
      for (final closed in [false, true]) {
        for (final style in _styles) {
          for (final width in _widths) { yield _Case(geometry, style, width, depth: depth, closed: closed); }
        }
      }
    }
    for (final closed in [false, true]) {
      for (final style in _styles) {
        for (final background in [0, 1]) { yield _Case(geometry, style, 3, depth: 7, closed: closed, background: background); }
      }
    }
  }
}
class _Bits {
  final _bytes = <int>[];
  var _used = 0;
  void put(int value, int bits) {
    if (bits < 0 || bits > 32 || value < 0 || value >= (1 << bits)) { throw StateError('Invalid curve fixture field'); }
    for (var shift = 0; shift < bits; shift++) {
      if (_used == 0) { _bytes.add(0); }
      _bytes[_bytes.length - 1] |= ((value >> shift) & 1) << _used;
      _used = (_used + 1) % 8;
    }
  }
  Uint8List finish() => Uint8List.fromList(_bytes);
}
Uint8List _wire(_Case c) {
  final bits = _Bits();
  bits.put(0, 2); bits.put(0, 4); // vector, mono
  bits.put(3, 2); bits.put(0, 1); bits.put(255, 8); // canonical 256x256
  bits.put(1, 1); bits.put(c.background == null ? 0 : 1, 1);
  if (c.background != null) { bits.put(c.background!, 1); }
  bits.put(1, 4); bits.put(c.style.fill == null ? 0 : 1, 1);
  if (c.style.fill != null) { bits.put(c.style.fill!, 1); }
  bits.put(2, 4); bits.put(c.style.stroke == null ? 0 : 1, 1);
  if (c.style.stroke != null) { bits.put(c.style.stroke!, 1); }
  bits.put(3, 4); bits.put(c.width - 1, 8);
  bits.put(c.geometry.kind == _Kind.ellipse ? 7 : 11, 4);
  if (c.geometry.kind == _Kind.wave) { bits.put(c.closed ? 1 : 0, 1); }
  for (final (x, y) in c.geometry.points) { bits.put(x + 16, 9); bits.put(y + 16, 9); }
  if (c.geometry.kind == _Kind.wave) { bits.put(c.depth < 0 ? 1 : 0, 1); bits.put(c.depth.abs() - 1, 8); }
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
    if (data == null) { throw StateError('No Dart curve pixels'); }
    return Uint8List.fromList(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
  } finally { image?.dispose(); picture.dispose(); }
}
int _tag(Uint8List pixels, int x, int y) {
  final offset = (y * 256 + x) * 4;
  final alpha = pixels[offset + 3];
  if (alpha == 0) { return 0; }
  if (alpha != 255) { throw StateError('Fractional curve coverage at $x,$y'); }
  final red = pixels[offset];
  if ((red != 0 && red != 255) || pixels[offset + 1] != red || pixels[offset + 2] != red) {
    throw StateError('Unexpected curve color at $x,$y');
  }
  return red == 255 ? 1 : 2;
}
class _Captured {
  final String folder, manifest;
  final Uint8List bytes;
  const _Captured(this.folder, this.bytes, this.manifest);
}
Future<_Captured> _capture(String folder, String magic, Iterable<_Case> cases, int expectedCount) async {
  const root = '../MCOimg-Windows-shell-extension/tests/fixtures';
  const script = 'test/tools/export_mcoimg_shell_v4_curves_test.dart';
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
  for (final c in cases) {
    final input = _wire(c);
    final document = codec.decodeBody(Uint8List.sublistView(input, 1)).document;
    expect(document.width, 256); expect(document.height, 256);
    final figure = document.figures.single;
    final points = switch (figure) {
      MCOImageV4Ellipse(:final first, :final second, :final third) => [first, second, third],
      MCOImageV4Wave(:final start, :final end) => [start, end],
      _ => throw StateError('Unexpected curve fixture kind'),
    };
    expect(points.map((p) => (p.x, p.y)).toList(), c.geometry.points);
    expect(figure is MCOImageV4Ellipse, c.geometry.kind == _Kind.ellipse);
    if (figure is MCOImageV4Wave) { expect(figure.depth, c.depth); expect(figure.closed, c.closed); }
    expect(figure.style.strokeWidth, c.width);
    expect(figure.style.fillColor == null ? null : document.palette[figure.style.fillColor!], c.style.fill);
    expect(figure.style.strokeColor == null ? null : document.palette[figure.style.strokeColor!], c.style.stroke);
    expect(document.backgroundColor == null ? null : document.palette[document.backgroundColor!], c.background);
    final pixels = await _rgba(document);
    final noPaint = c.style.fill == null && c.style.stroke == null;
    final emptyWave = c.geometry.kind == _Kind.wave && c.geometry.name == 'coincident';
    final emptyFill = c.geometry.lineFallback && c.style.stroke == null;
    final uniformTag = noPaint || emptyWave || emptyFill ? (c.background == null ? 0 : c.background == 0 ? 1 : 2) : null;
    if (c.background == null && c.geometry.name == 'circle') {
      if (c.style.name == 'fill') { expect(_tag(pixels, 128, 128), 1); expect(_tag(pixels, 0, 0), 0); }
      if (c.style.name == 'fill-stroke' && c.width == 3) { expect(_tag(pixels, 128, 128), 1); expect(_tag(pixels, 192, 128), 2); }
    }
    if (c.background == null && c.geometry.name == 'horizontal' && c.depth.abs() == 64) {
      final inside = c.depth > 0 ? 160 : 96, outside = c.depth > 0 ? 96 : 160, tip = c.depth > 0 ? 192 : 64;
      if (c.style.name == 'fill') { expect(_tag(pixels, 128, inside), 1); expect(_tag(pixels, 128, outside), 0); }
      if (c.style.name == 'fill-stroke' && c.width == 3) { expect(_tag(pixels, 128, inside), 1); expect(_tag(pixels, 128, tip), 2); }
    }
    final name = utf8.encode(c.name);
    integer(name.length, 2); records.add(name); integer(input.length, 4); records.add(input);
    integer(256, 2); integer(256, 2);
    for (var y = 0; y < 256; y++) {
      final runs = <(int, int)>[];
      var tag = _tag(pixels, 0, y), length = 1;
      if (uniformTag != null && tag != uniformTag) { throw StateError('${c.name} unexpectedly paints at 0,$y'); }
      for (var x = 1; x < 256; x++) {
        final next = _tag(pixels, x, y);
        if (uniformTag != null && next != uniformTag) { throw StateError('${c.name} unexpectedly paints at $x,$y'); }
        if (next == tag) { length++; }
        else { runs.add((length, tag)); length = 1; tag = next; }
      }
      runs.add((length, tag)); integer(runs.length, 2);
      for (final (length, tag) in runs) { integer(length, 2); integer(tag, 1); }
    }
    count++;
  }
  expect(count, expectedCount);
  final output = BytesBuilder(copy: false)..add(ascii.encode(magic));
  output.add((ByteData(4)..setUint32(0, count, Endian.little)).buffer.asUint8List());
  output.add(records.takeBytes());
  final bytes = output.takeBytes();
  final manifest = const JsonEncoder.withIndent('  ').convert({
    'schema': 1, 'cases': count, 'binarySha256': sha256.convert(bytes).toString(),
    'sources': {...hashes, script: sha256.convert(File(script).readAsBytesSync()).toString()},
    'renderer': 'Dart 256x256, no AA/grid/selection, mono white/black with transparent/white/black background',
    'record': 'u16 name length/name, u32 input length/input, u16 width/height; per row u16 run count, runs of u16 length/u8 tag (0 transparent, 1 white, 2 black)',
    'coverageComplete': false,
    'scope': folder == 'v4-ellipses'
        ? '12 ellipse geometries, circles, rotated/slanted/reversed axes, half-pixel minor-axis fallback, overscan, four fill/stroke states, all circle/axis stroke widths 1..256'
        : 'six quadratic wave geometries, signed depths 1/7/64/256, open/closed stroke, nine widths, coincident endpoints, overscan and four fill/stroke states',
    'remaining': ['other sizes/profiles/coordinates', 'native curve rendering', 'text glyphs'],
  });
  // ignore: avoid_print
  print('Prepared $count exact $folder masks; awaiting validation of both curve corpora before writing.');
  return _Captured(folder, bytes, manifest);
}
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('freeze exact ellipses and quadratic waves before native curve port', () async {
    expect(_ellipses.length, 12); expect(_waves.length, 6);
    final captured = [
      await _capture('v4-ellipses', 'MCOV4O01', _ellipseCases(), 1516),
      await _capture('v4-waves', 'MCOV4W01', _waveCases(), 3552),
    ];
    const root = '../MCOimg-Windows-shell-extension/tests/fixtures';
    // Both pixel/geometry passes and existing-output comparisons must succeed
    // before staging either corpus. Accepted output is never overwritten.
    for (final result in captured) {
      final destination = Directory('$root/${result.folder}');
      if (destination.existsSync()) {
        expect(File('${destination.path}/cases.bin').readAsBytesSync(), result.bytes, reason: 'Existing curve corpus is immutable');
        expect(File('${destination.path}/manifest.json').readAsStringSync(), result.manifest);
      }
    }
    final staged = <(Directory, Directory)>[];
    for (final result in captured) {
      final destination = Directory('$root/${result.folder}');
      if (destination.existsSync()) { continue; }
      final stage = Directory('$root/.staging-${result.folder}-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(result.bytes, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(result.manifest, flush: true);
      staged.add((stage, destination));
    }
    final published = <(Directory, Directory)>[];
    try {
      for (final (stage, destination) in staged) {
        stage.renameSync(destination.path);
        published.add((destination, stage));
      }
    } catch (_) {
      // Only move back directories created by this invocation; never delete or
      // change an accepted existing corpus on a publication failure.
      for (final (destination, stage) in published.reversed) { destination.renameSync(stage.path); }
      rethrow;
    }
    // ignore: avoid_print
    print('Captured 1516 ellipse and 3552 wave masks; native curve rendering has not changed.');
  }, skip: !_enabled, timeout: const Timeout(Duration(minutes: 10)));
}
