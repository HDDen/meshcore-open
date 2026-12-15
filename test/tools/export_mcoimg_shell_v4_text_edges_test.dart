import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/MCOtxt/mcotxt.dart' as mct;
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mco_image_v4_view.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_TEXT_EDGES');
const _root = '../MCOimg-Windows-shell-extension/tests/fixtures';
const _script = 'test/tools/export_mcoimg_shell_v4_text_edges_test.dart';
const _count = 514;
const _sizes = [2, 4, 8, 16, 32, 64, 16, 32, 8, 8, 16, 32, 64, 128, 256, 512];

class _Layer {
  final String text;
  final int stroke, font, align, width, x, y;
  const _Layer(this.text, {this.stroke = 1, this.font = 16, this.align = 1,
    this.width = 96, this.x = 8}) : y = 0;
}

class _Case {
  final String name;
  final int profile;
  final int? background;
  final List<_Layer> layers;
  const _Case(this.name, this.layers, {this.profile = 0, this.background});
}

int _black(int profile) => MCOImagePalette.colorsFor(PaletteProfile.values[profile])
    .indexWhere((color) => color.toARGB32() == 0xff000000);

Iterable<_Case> _cases() sync* {
  for (var profile = 0; profile < 16; profile++) {
    final size = _sizes[profile];
    for (final stroke in {0, 1, size ~/ 2, size - 1}) {
      for (final bg in [-1, 0, _black(profile)]) {
        yield _Case('color-p$profile-c$stroke-bg$bg',
          [_Layer('Abg Й', stroke: stroke)], profile: profile,
          background: bg < 0 ? null : bg);
      }
    }
  }
  for (final (profile, stroke) in [(2, 3), (15, 1)]) {
    for (final font in [8, 31]) {
      for (var align = 0; align < 3; align++) {
        for (final bg in [-1, 0, _black(profile)]) {
          yield _Case('scale-p$profile-f$font-a$align-bg$bg',
            [_Layer('Abg Й', stroke: stroke, font: font, align: align, width: 37)],
            profile: profile, background: bg < 0 ? null : bg);
        }
      }
    }
  }
  const pairs = [(3, 3), (3, 6), (6, 3), (0, 2), (2, 0), (1, 6)];
  for (var pair = 0; pair < pairs.length; pair++) {
    final (first, second) = pairs[pair];
    for (final bg in [-1, 0, 2]) {
      for (final dx in [0, 1]) {
        yield _Case('overlap-$pair-bg$bg-dx$dx', [
          _Layer('A', stroke: first, x: 12, align: 0),
          _Layer('A', stroke: second, x: 12 + dx, align: 0),
        ], profile: 2, background: bg < 0 ? null : bg);
      }
    }
  }
  const punctuation = [
    'Hello, world! 123.', 'А-Б, В.Г: Д; Е?!', '(one) [two] {three}',
    r'one-two / three_four\five', r''' 'quote' "double" @#$%& ''',
    '1+2=3; 4<5>2 | ~^`*', 'one\u00a0two\u2011three',
    'foo... bar—baz – «тест»',
  ];
  for (var sample = 0; sample < punctuation.length; sample++) {
    for (final font in [8, 16, 31]) {
      for (var align = 0; align < 3; align++) {
        for (final width in [1, 37, 96]) {
          yield _Case('punct-$sample-f$font-a$align-w$width',
            [_Layer(punctuation[sample], font: font, align: align, width: width)]);
        }
      }
    }
  }
  const controls = ['\n', '\n\n', 'A\n', 'W\n\nA', 'W\n  \n A',
    'A\rB', 'A\r\n\r\nB', 'A\t\tB', '\u0000\u0000A', 'A\u0000B\u0000'];
  for (var sample = 0; sample < controls.length; sample++) {
    for (final width in [1, 12, 37, 96]) {
      yield _Case('control-$sample-w$width', [_Layer(controls[sample], width: width, align: 0)]);
    }
  }
}

class _Bits {
  final _bytes = <int>[];
  var _used = 0;
  void put(int value, int bits) {
    if (bits < 0 || bits > 32 || value < 0 || value >= (1 << bits)) {
      throw StateError('Invalid text-edge fixture field');
    }
    for (var shift = 0; shift < bits; shift++) {
      if (_used == 0) { _bytes.add(0); }
      _bytes[_bytes.length - 1] |= ((value >> shift) & 1) << _used;
      _used = (_used + 1) % 8;
    }
  }
  void compact(int value) {
    if (value <= 3) { put(0, 1); put(value, 2); }
    else if (value <= 19) { put(1, 1); put(0, 1); put(value - 4, 4); }
    else if (value <= 275) { put(3, 2); put(0, 1); put(value - 20, 8); }
    else {
      put(7, 3);
      do {
        final next = value >> 7;
        put((value & 127) | (next == 0 ? 0 : 128), 8);
        value = next;
      } while (value != 0);
    }
  }
  Uint8List finish() => Uint8List.fromList(_bytes);
}

Uint8List _wire(_Case c) {
  final b = _Bits(), colorBits = (_sizes[c.profile] - 1).bitLength;
  b.put(0, 2); b.put(c.profile, 4);
  b.put(3, 2); b.put(1, 1); b.put(255, 8); b.put(127, 8);
  b.put(1, 1); b.put(c.background == null ? 0 : 1, 1);
  if (c.background != null) { b.put(c.background!, colorBits); }
  for (final layer in c.layers) {
    // Independent literal RAW_UTF8 MCOtxt generation 7; no model selection.
    final text = mct.BitWriter();
    text.writeBits(1, 3); text.writeBits(7, 3); text.writeBits(0, 8);
    text.writeBits(7, 3); text.writeBits(1, 3); text.writeBits(0, 4);
    for (final byte in utf8.encode(layer.text)) { text.writeBits(byte, 8); }
    final data = text.toBytes();
    b.put(1, 4); b.put(0, 1); // No text panel fill.
    b.put(2, 4); b.put(1, 1); b.put(layer.stroke, colorBits);
    b.put(3, 4); b.put(0, 8);
    b.put(15, 4); b.put(15, 4); b.put(0, 4);
    b.put(layer.x + 16, 9); b.put(layer.y + 16, 8);
    b.put(7, 3); b.put(layer.width - 1, 9);
    b.put(layer.align, 2); b.put(layer.font - 1, 8);
    b.compact(text.bitLength);
    for (var bit = 0; bit < text.bitLength; bit++) {
      b.put((data[bit >> 3] >> (7 - (bit & 7))) & 1, 1);
    }
  }
  b.put(0, 4);
  return Uint8List.fromList([0x14, 0, ...b.finish()]);
}

int? _profileRef(MCOImageV4Document document, int? local) {
  if (local == null) { return null; }
  final color = document.palette[local];
  return document.paletteProfile.isDynamic
      ? MCOImageDynamicPalette.profileColorIdForGlobalIndex(document.paletteProfile, color)!
      : color;
}

MCOImageV4Document _decodeChecked(_Case c) {
  final input = _wire(c);
  final document = const MCOImageV4Codec().decodeBody(Uint8List.sublistView(input, 1)).document;
  expect(document.width, 256); expect(document.height, 128);
  expect(document.paletteProfile.index, c.profile);
  expect(_profileRef(document, document.backgroundColor), c.background);
  expect(document.figures.length, c.layers.length);
  for (var i = 0; i < c.layers.length; i++) {
    final figure = document.figures[i] as MCOImageV4Text, layer = c.layers[i];
    expect(figure.text, layer.text, reason: c.name);
    expect(figure.origin.x, layer.x); expect(figure.origin.y, layer.y);
    expect(figure.fontSize, layer.font); expect(figure.align.index, layer.align);
    expect(figure.width, layer.width); expect(figure.style.fillColor, isNull);
    expect(_profileRef(document, figure.style.strokeColor), layer.stroke);
  }
  return document;
}

Future<Uint8List> _render(MCOImageV4Document document) async {
  final recorder = ui.PictureRecorder();
  MCOImageV4Painter(document, antiAlias: false, showGrid: false).paint(ui.Canvas(recorder), const ui.Size(256, 128));
  final picture = recorder.endRecording();
  ui.Image? image;
  try {
    image = await picture.toImage(256, 128);
    final data = await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    if (data == null) { throw StateError('No text-edge reference pixels'); }
    final bytes = Uint8List.fromList(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
    for (var i = 0; i < bytes.length; i += 4) {
      if (bytes[i + 3] == 0) { bytes[i] = bytes[i + 1] = bytes[i + 2] = 0; }
    }
    return bytes;
  } finally { image?.dispose(); picture.dispose(); }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('text-edge corpus wire descriptors preserve profiles, controls and layer order', () {
    final cases = _cases().toList();
    expect(cases.length, _count);
    expect(cases.map((c) => c.name).toSet().length, _count);
    for (var profile = 0; profile < 16; profile++) {
      expect(MCOImagePalette.colorsFor(PaletteProfile.values[profile]).length, _sizes[profile]);
      expect(_black(profile), greaterThanOrEqualTo(0));
    }
    for (final c in cases) { _decodeChecked(c); }
  });
  test('freeze supplemental text RGBA and layout from unchanged Dart', () async {
    final base = jsonDecode(File('$_root/v4-glyphs/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    for (final (file, key) in [('cases.bin', 'binarySha256'), ('layout.json', 'layoutSha256')]) {
      expect(sha256.convert(File('$_root/v4-glyphs/$file').readAsBytesSync()).toString(), base[key], reason: 'Existing baseline changed');
    }
    final hashes = <String, String>{};
    final sources = base['sources'] as Map<String, dynamic>;
    for (final path in sources.keys.toList()..sort()) {
      final hash = sha256.convert(File(path).readAsBytesSync()).toString();
      expect(hash, sources[path], reason: 'Capture requires unchanged Dart/font source: $path');
      hashes[path] = hash;
    }
    hashes[_script] = sha256.convert(File(_script).readAsBytesSync()).toString();
    final destination = Directory('$_root/v4-text-edges');
    if (destination.existsSync()) {
      final manifest = jsonDecode(File('${destination.path}/manifest.json').readAsStringSync()) as Map<String, dynamic>;
      expect(manifest['sources'], hashes); expect(manifest['cases'], _count);
      expect(manifest['schema'], 1); expect(manifest['baseBinarySha256'], base['binarySha256']);
      for (final (file, key) in [('cases.bin', 'binarySha256'), ('layout.json', 'layoutSha256')]) {
        expect(sha256.convert(File('${destination.path}/$file').readAsBytesSync()).toString(), manifest[key]);
      }
      stdout.writeln('Verified existing immutable text-edge bundle; no rendering or writes performed.');
      return;
    }
    final loader = FontLoader(MCOImageV4TextRendering.fontFamily)..addFont(rootBundle.load('assets/fonts/Inter.ttf'));
    await loader.load();
    final bytes = BytesBuilder(copy: false), layouts = <Map<String, dynamic>>[];
    void integer(int value, int size) {
      final data = ByteData(size);
      if (size == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      bytes.add(data.buffer.asUint8List());
    }
    bytes.add(ascii.encode('MCOV4E01')); integer(_count, 4);
    var fractionalCases = 0, translucentColorCases = 0;
    final cases = _cases().toList();
    expect(cases.length, _count);
    expect(cases.map((c) => c.name).toSet().length, _count);
    for (final c in cases) {
      final input = _wire(c), document = _decodeChecked(c);
      expect(input.length, lessThanOrEqualTo(500));
      final figures = <Map<String, dynamic>>[];
      for (final figure in document.figures.cast<MCOImageV4Text>()) {
        final painter = MCOImageV4TextRendering.painterFor(figure: figure, canvasWidth: 256, color: const ui.Color(0xff000000));
        try {
          expect(painter.width, figure.width!.toDouble());
          figures.add({'width': painter.width, 'height': painter.height,
            'lines': [for (final line in painter.computeLineMetrics()) {
              'hardBreak': line.hardBreak, 'width': line.width, 'left': line.left,
              'baseline': line.baseline, 'lineNumber': line.lineNumber,
            }]});
        } finally { painter.dispose(); }
      }
      layouts.add({'name': c.name, 'figures': figures});
      final pixels = await _render(document);
      expect(pixels.length, 256 * 128 * 4);
      var fractional = false, translucentColor = false;
      for (var p = 0; p < pixels.length; p += 4) {
        final alpha = pixels[p + 3];
        if (alpha > 0 && alpha < 255) {
          fractional = true;
          translucentColor |= pixels[p] != pixels[p + 1] || pixels[p + 1] != pixels[p + 2];
        }
      }
      if (fractional) { fractionalCases++; }
      if (translucentColor) { translucentColorCases++; }
      if (c.background != null) {
        for (var p = 3; p < pixels.length; p += 4) { expect(pixels[p], 255, reason: c.name); }
      }
      final name = utf8.encode(c.name);
      integer(name.length, 2); bytes.add(name); integer(input.length, 4); bytes.add(input);
      integer(256, 2); integer(128, 2);
      for (var y = 0; y < 128; y++) {
        final runs = <(int, int)>[];
        int pixel(int x) { final p = (y * 256 + x) * 4; return pixels[p] | (pixels[p + 1] << 8) | (pixels[p + 2] << 16) | (pixels[p + 3] << 24); }
        for (var x = 0; x < 256;) {
          final start = x, rgba = pixel(x++);
          while (x < 256 && pixel(x) == rgba) { x++; }
          runs.add((x - start, rgba));
        }
        integer(runs.length, 2);
        for (final (length, rgba) in runs) { integer(length, 2); integer(rgba, 4); }
      }
      expect(bytes.length, lessThanOrEqualTo(64 * 1024 * 1024));
    }
    expect(fractionalCases, greaterThan(0)); expect(translucentColorCases, greaterThan(0));
    final binary = bytes.takeBytes(), layout = '${const JsonEncoder.withIndent('  ').convert(layouts)}\n';
    final manifest = '${const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': _count, 'baseBinarySha256': base['binarySha256'],
      'binarySha256': sha256.convert(binary).toString(),
      'layoutSha256': sha256.convert(utf8.encode(layout)).toString(), 'sources': hashes,
      'hostOs': Platform.operatingSystem, 'dartRuntime': Platform.version,
      'renderer': 'Unchanged Dart, bundled Inter, 256x128, no geometry AA/grid; glyph AA retained; straight RGBA; alpha=0 RGB=0',
      'record': 'MCOV4E01/u32 count; u16 name/name, u32 input/input, u16 width/height; per row u16 runs; u16 length/u32 RGBA little-endian bytes',
      'layout': 'One record per case; figures array in wire order; each has paragraph width/height and line metrics',
      'groups': {'color': 186, 'scale': 36, 'overlap': 36, 'punctuation': 216, 'controls': 40},
      'fractionalAlphaCases': fractionalCases, 'translucentColorCases': translucentColorCases,
      'nativeValidated': false, 'systemFallback': 'Not covered or required by this corpus',
    })}\n';
    final stage = Directory('$_root/.staging-v4-text-edges-${DateTime.now().microsecondsSinceEpoch}')..createSync();
    File('${stage.path}/cases.bin').writeAsBytesSync(binary, flush: true);
    File('${stage.path}/layout.json').writeAsStringSync(layout, flush: true);
    File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
    if (destination.existsSync()) { throw StateError('Refusing to replace existing text-edge baseline'); }
    stage.renameSync(destination.path);
    stdout.writeln('Captured $_count supplemental text references; existing corpora and native renderer unchanged.');
  }, skip: !_enabled);
}
