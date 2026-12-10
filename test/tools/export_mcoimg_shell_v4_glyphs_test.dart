import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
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

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_GLYPHS');
const _sizes = [2, 4, 8, 16, 32, 64, 16, 32, 8, 8, 16, 32, 64, 128, 256, 512];
const _samples = [
  'MeshCore 123', 'АБВГД абвгд Ёё', 'Привіт ї ґ Є І', 'Прывітанне Ўў Іі',
  'Été Straße città', 'e\u0301 a\u0308 Й', 'AV fi ffi office',
  'one two three four five six', 'A\nB\n\nC', '  A  B  ', '', 'A\r\nB\tC\u0000D',
];
const _styles = [(null, 1), (0, null), (0, 1), (null, null)];
class _Case {
  final String name, text;
  final int font, align, x, y, profile;
  final int? width, fill, stroke, background;
  final bool fallback;
  const _Case(this.name, this.text, {this.font = 16, this.align = 0, this.x = 8, this.y = 0,
    this.profile = 0, this.width, this.fill, this.stroke = 1, this.background, this.fallback = false});
}
Iterable<_Case> _cases() sync* {
  for (var font = 1; font <= 256; font++) {
    yield _Case('font-$font', 'AgjpWQ 09', font: font);
  }
  for (var sample = 0; sample < _samples.length; sample++) {
    for (final font in [3, 8, 16, 31]) {
      for (var align = 0; align < 3; align++) {
        for (final width in <int?>[null, 1, 37, 240]) {
          yield _Case('layout-$sample-f$font-a$align-w${width ?? 'default'}', _samples[sample], font: font, align: align, width: width);
        }
      }
    }
  }
  for (var style = 0; style < _styles.length; style++) {
    for (final background in <int?>[null, 0, 1]) {
      for (var align = 0; align < 3; align++) {
        final (fill, stroke) = _styles[style];
        yield _Case('style-$style-bg${background ?? 'clear'}-a$align', 'Abg\nТест',
          fill: fill, stroke: stroke, background: background, align: align, width: 96);
      }
    }
  }
  for (final (x, y) in [(-16, -16), (0, 0), (255, 127), (271, 143)]) {
    for (final font in [8, 32]) {
      for (final width in <int?>[null, 48]) {
        for (var align = 0; align < 3; align++) {
          yield _Case('clip-$x-$y-f$font-a$align-w${width ?? 'default'}', 'Abg Й', x: x, y: y, font: font, width: width, align: align);
        }
      }
    }
  }
  for (var profile = 0; profile < 16; profile++) {
    yield _Case('profile-$profile', 'Abg Й', profile: profile, width: 96, align: 1, fill: 0);
  }
  const fallback = ['🙂🧪', '汉字', 'שלום', 'مرحبا', '👨‍👩‍👧‍👦'];
  for (var sample = 0; sample < fallback.length; sample++) {
    for (var align = 0; align < 3; align++) {
      yield _Case('fallback-$sample-a$align', fallback[sample], width: 160, align: align, fallback: true);
    }
  }
}
class _Bits {
  final _bytes = <int>[];
  var _used = 0;
  void put(int value, int bits) {
    if (bits < 0 || bits > 32 || value < 0 || value >= (1 << bits)) { throw StateError('Invalid glyph fixture field'); }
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
      do { final next = value >> 7; put((value & 127) | (next == 0 ? 0 : 128), 8); value = next; } while (value != 0);
    }
  }
  Uint8List finish() => Uint8List.fromList(_bytes);
}
Uint8List _wire(_Case c) {
  // Literal RAW_UTF8 MCOtxt generation 7: no model search supplies expectations.
  final text = mct.BitWriter();
  text.writeBits(1, 3); text.writeBits(7, 3); text.writeBits(0, 8);
  text.writeBits(7, 3); text.writeBits(1, 3); text.writeBits(0, 4);
  for (final byte in utf8.encode(c.text)) { text.writeBits(byte, 8); }
  final data = text.toBytes(), b = _Bits(), colorBits = (_sizes[c.profile] - 1).bitLength;
  b.put(0, 2); b.put(c.profile, 4);
  b.put(3, 2); b.put(1, 1); b.put(255, 8); b.put(127, 8); // canonical 256x128
  b.put(1, 1); b.put(c.background == null ? 0 : 1, 1);
  if (c.background != null) { b.put(c.background!, colorBits); }
  b.put(1, 4); b.put(c.fill == null ? 0 : 1, 1);
  if (c.fill != null) { b.put(c.fill!, colorBits); }
  b.put(2, 4); b.put(c.stroke == null ? 0 : 1, 1);
  if (c.stroke != null) { b.put(c.stroke!, colorBits); }
  b.put(3, 4); b.put(0, 8); // stroke width 1
  b.put(15, 4); b.put(15, 4); b.put(0, 4); // TEXT
  b.put(c.x + 16, 9); b.put(c.y + 16, 8);
  b.put(c.width == null ? 6 : 7, 3);
  if (c.width != null) { b.put(c.width! - 1, 9); }
  b.put(c.align, 2); b.put(c.font - 1, 8);
  b.compact(text.bitLength);
  for (var bit = 0; bit < text.bitLength; bit++) { b.put((data[bit >> 3] >> (7 - (bit & 7))) & 1, 1); }
  b.put(0, 4);
  return Uint8List.fromList([0x14, 0, ...b.finish()]);
}
Future<Uint8List> _render(MCOImageV4Document document) async {
  final recorder = ui.PictureRecorder();
  MCOImageV4Painter(document, antiAlias: false, showGrid: false).paint(ui.Canvas(recorder), const ui.Size(256, 128));
  final picture = recorder.endRecording();
  ui.Image? image;
  try {
    image = await picture.toImage(256, 128);
    final data = await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    if (data == null) { throw StateError('No Dart glyph pixels'); }
    final bytes = Uint8List.fromList(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
    for (var i = 0; i < bytes.length; i += 4) {
      if (bytes[i + 3] == 0) { bytes[i] = bytes[i + 1] = bytes[i + 2] = 0; }
    }
    return bytes;
  } finally { image?.dispose(); picture.dispose(); }
}
int? _profileRef(MCOImageV4Document document, int? local) {
  if (local == null) { return null; }
  final color = document.palette[local];
  return document.paletteProfile.isDynamic
      ? MCOImageDynamicPalette.profileColorIdForGlobalIndex(document.paletteProfile, color)!
      : color;
}
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('glyph fixture assertions compare profile refs for fixed and dynamic palettes', () {
    const codec = MCOImageV4Codec();
    var sawRemappedColor = false;
    for (var profile = 0; profile < 16; profile++) {
      for (final (fill, stroke) in _styles) {
        for (final background in <int?>[null, 0, 1]) {
          final c = _Case('palette-check', 'A', profile: profile, fill: fill, stroke: stroke, background: background);
          final document = codec.decodeBody(Uint8List.sublistView(_wire(c), 1)).document;
          final figure = document.figures.single as MCOImageV4Text;
          expect(document.paletteProfile.index, profile);
          expect(_profileRef(document, figure.style.fillColor), fill);
          expect(_profileRef(document, figure.style.strokeColor), stroke);
          expect(_profileRef(document, document.backgroundColor), background);
          final local = figure.style.strokeColor;
          if (local != null && document.palette[local] != stroke) { sawRemappedColor = true; }
        }
      }
    }
    expect(sawRemappedColor, isTrue, reason: 'Must exercise a Global512 index different from its profile ref');
  });
  test('freeze glyph RGBA and layout from unchanged Dart and bundled Inter', () async {
    const root = '../MCOimg-Windows-shell-extension/tests/fixtures';
    const script = 'test/tools/export_mcoimg_shell_v4_glyphs_test.dart';
    final seed = jsonDecode(File('$root/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final seedSources = seed['sources'] as Map<String, dynamic>;
    final paths = <String>{'assets/fonts/Inter.ttf', 'lib/helpers/mcoimg_v4_codec.dart',
      'lib/helpers/mcoimg_v4_model.dart', 'lib/helpers/mcoimg_palette.dart',
      'lib/helpers/mcoimg_dynamic_palettes.dart', 'lib/helpers/mcoimg_types.dart',
      'lib/widgets/mco_image_v4_view.dart', ...seedSources.keys.where((path) => path.startsWith('lib/MCOtxt/'))};
    final hashes = <String, String>{};
    for (final path in paths.toList()..sort()) {
      final hash = sha256.convert(File(path).readAsBytesSync()).toString();
      expect(hash, seedSources[path], reason: 'Source differs from frozen seed: $path');
      hashes[path] = hash;
    }
    hashes[script] = sha256.convert(File(script).readAsBytesSync()).toString();
    final loader = FontLoader(MCOImageV4TextRendering.fontFamily)..addFont(rootBundle.load('assets/fonts/Inter.ttf'));
    await loader.load();
    final cases = _cases().toList();
    expect(cases.length, 947); expect(cases.where((c) => c.fallback).length, 15);
    expect(cases.map((c) => c.name).toSet().length, cases.length);
    final bytes = BytesBuilder(copy: false), layouts = <Map<String, dynamic>>[];
    void integer(int value, int size) {
      final data = ByteData(size);
      if (size == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      bytes.add(data.buffer.asUint8List());
    }
    bytes.add(ascii.encode('MCOV4Y01')); integer(cases.length, 4);
    const codec = MCOImageV4Codec();
    var fractionalCases = 0;
    for (final c in cases) {
      final input = _wire(c);
      final document = codec.decodeBody(Uint8List.sublistView(input, 1)).document;
      expect(document.width, 256); expect(document.height, 128);
      final figure = document.figures.single as MCOImageV4Text;
      expect(figure.text, c.text); expect(figure.origin.x, c.x); expect(figure.origin.y, c.y);
      expect(figure.fontSize, c.font); expect(figure.align.index, c.align); expect(figure.width, c.width);
      expect(document.paletteProfile.index, c.profile, reason: c.name);
      expect(_profileRef(document, figure.style.fillColor), c.fill, reason: c.name);
      expect(_profileRef(document, figure.style.strokeColor), c.stroke, reason: c.name);
      expect(_profileRef(document, document.backgroundColor), c.background, reason: c.name);
      final expectedWidth = c.width ?? math.max(1, math.min(256, 256 - c.x));
      expect(figure.resolvedWidth(256), expectedWidth);
      expect(MCOImageV4TextRendering.lineBoxFor(c.font), (c.font * 1.209).ceil());
      final painter = MCOImageV4TextRendering.painterFor(figure: figure, canvasWidth: 256, color: const ui.Color(0xff000000));
      try {
        expect(painter.width, expectedWidth.toDouble());
        expect(painter.height.isFinite && painter.height >= 0, isTrue);
        layouts.add({'name': c.name, 'fallbackDiagnostic': c.fallback, 'width': painter.width, 'height': painter.height,
          'lines': [for (final line in painter.computeLineMetrics()) {'hardBreak': line.hardBreak, 'ascent': line.ascent,
            'descent': line.descent, 'unscaledAscent': line.unscaledAscent, 'height': line.height,
            'width': line.width, 'left': line.left, 'baseline': line.baseline, 'lineNumber': line.lineNumber}]});
      } finally { painter.dispose(); }
      final pixels = await _render(document);
      expect(pixels.length, 256 * 128 * 4);
      for (var i = 3; i < pixels.length; i += 4) {
        if (pixels[i] > 0 && pixels[i] < 255) { fractionalCases++; break; }
      }
      if (c.profile == 0 && ((c.fill == null && c.stroke == null) || (c.fill == null && c.text.isEmpty))) {
        final color = c.background == 0 ? 255 : 0, alpha = c.background == null ? 0 : 255;
        for (var i = 0; i < pixels.length; i += 4) {
          if (pixels[i] != color || pixels[i + 1] != color || pixels[i + 2] != color || pixels[i + 3] != alpha) {
            throw StateError('Invisible glyph case changed its background: ${c.name}');
          }
        }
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
    }
    expect(fractionalCases, greaterThan(0), reason: 'Glyph AA must be preserved, not reduced to binary masks');
    final binary = bytes.takeBytes();
    expect(binary.length, lessThanOrEqualTo(96 * 1024 * 1024));
    final layout = '${const JsonEncoder.withIndent('  ').convert(layouts)}\n';
    final manifest = '${const JsonEncoder.withIndent('  ').convert({'schema': 1, 'cases': cases.length,
      'binarySha256': sha256.convert(binary).toString(), 'layoutSha256': sha256.convert(utf8.encode(layout)).toString(),
      'sources': hashes, 'hostOs': Platform.operatingSystem, 'dartRuntime': Platform.version,
      'renderer': 'Dart, bundled Inter, 256x128, no geometry AA/grid/selection; glyph AA retained, straight RGBA; alpha=0 RGB=0',
      'record': 'MCOV4Y01/u32 count; u16 name/name, u32 input/input, u16 width/height; per row u16 runs; each run u16 length/u32 RGBA little-endian bytes',
      'fallbackDiagnostics': cases.where((c) => c.fallback).map((c) => c.name).toList(),
      'coverageComplete': false, 'fractionalAlphaCases': fractionalCases,
      'scope': 'all font sizes 1-256; Latin/Cyrillic/accents/combining/ligatures, alignment/wrapping/whitespace, style/background, clipping and all palette profiles',
      'remaining': ['native glyph/layout audit', 'system fallback is host-dependent and non-normative', 'other canvas sizes and composed text/group/raster scenes']})}\n';
    final destination = Directory('$root/v4-glyphs');
    if (destination.existsSync()) {
      expect(File('${destination.path}/cases.bin').readAsBytesSync(), binary, reason: 'Accepted glyph corpus is immutable');
      expect(File('${destination.path}/layout.json').readAsStringSync(), layout);
      expect(File('${destination.path}/manifest.json').readAsStringSync(), manifest);
    } else {
      final stage = Directory('$root/.staging-v4-glyphs-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(binary, flush: true);
      File('${stage.path}/layout.json').writeAsStringSync(layout, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
      stage.renameSync(destination.path);
    }
    // ignore: avoid_print
    print('Captured 947 glyph/layout cases (15 host fallback diagnostics). Native text rendering is unchanged.');
  }, skip: !_enabled, timeout: const Timeout(Duration(minutes: 10)));
}
