import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mco_image_v4_view.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_COMPOSITION');
const _root = '../MCOimg-Windows-shell-extension/tests/fixtures';
const _script = 'test/tools/export_mcoimg_shell_v4_composition_test.dart';
const _count = 144;
const _codec = MCOImageV4Codec();

class _Case {
  final String name;
  final MCOImageV4Document document;
  const _Case(this.name, this.document);
}

Iterable<_Case> _cases() sync* {
  for (final profile in [0, 2, 7, 15]) {
    final p = PaletteProfile.values[profile];
    final palette = p.isDynamic
        ? MCOImageDynamicPalette.indicesFor(p).take(8).toList()
        : List.generate(MCOImagePalette.colorsFor(p).length < 8
            ? MCOImagePalette.colorsFor(p).length : 8, (i) => i);
    final last = palette.length - 1;
    for (final background in <int?>[null, 0]) {
      for (final align in MCOImageV4TextAlign.values) {
        MCOImageV4Text text({int x = 8, int y = 8, String value = 'Abg Й\none-two / three',
          int? fill, int? stroke = 1, int? width = 96}) => MCOImageV4Text(
          origin: MCOImageV4Point(x, y), fontSize: 16, align: align,
          text: value, width: width, style: MCOImageV4Style(fillColor: fill, strokeColor: stroke));
        MCOImageV4Rect rect(int color) => MCOImageV4Rect(
          first: const MCOImageV4Point(10, 12), second: const MCOImageV4Point(65, 12),
          third: const MCOImageV4Point(65, 30), style: MCOImageV4Style(fillColor: color));
        MCOImageV4Line line() => MCOImageV4Line(
          start: const MCOImageV4Point(2, 18), end: const MCOImageV4Point(120, 18),
          style: MCOImageV4Style(strokeColor: last, strokeWidth: 3));
        MCOImageV4RasterLayer raster() => MCOImageV4RasterLayer(
          x: 11, y: 10, width: 40, height: 24, transparentColor: palette[0],
          pixels: List.generate(40 * 24, (i) => palette[(i ~/ 40 + i % 40) % palette.length]));
        final scenes = <List<MCOImageV4Figure>>[
          [rect(last), text(), line(), text(x: 18, y: 14, value: 'Ag', stroke: last)],
          [text(fill: 0), rect(last), line()],
          [MCOImageV4Group(figures: [rect(last), MCOImageV4Group(figures: [
            text(x: -8, y: -4, width: null), line(),
          ])]), text(x: 248, y: 116, width: 37)],
          [raster(), text(fill: 0), raster(), text(x: 20, y: 16, value: 'Й', stroke: last)],
          [text(), raster(), rect(last), text(x: 16, y: 18, value: 'Abg', stroke: last)],
          [text(value: '', fill: last), text(x: -8, y: 16, fill: 0, stroke: null),
            rect(last), text(x: 96, y: 4, value: 'A\rB\tC\nD', width: 37)],
        ];
        for (var scene = 0; scene < scenes.length; scene++) {
          yield _Case('compose-p$profile-bg${background ?? 'clear'}-a${align.index}-s$scene',
            MCOImageV4Document(width: 256, height: 128, paletteProfile: p,
              mode: scene == 3 || scene == 4 ? MCOImageV4Mode.mixed : MCOImageV4Mode.vector,
              palette: palette, backgroundColor: background, figures: scenes[scene]));
        }
      }
    }
  }
}

// Compare semantic colors instead of local palette indexes after encoding.
Object _descriptor(MCOImageV4Document d, {bool normalizeInputNewlines = false}) {
  int? color(int? local) => local == null ? null : d.palette[local];
  List<int> point(MCOImageV4Point p) => [p.x, p.y];
  Object figure(MCOImageV4Figure f) {
    if (f is MCOImageV4Group) { return ['group', f.figures.map(figure).toList()]; }
    if (f is MCOImageV4RasterLayer) {
      return ['raster', f.x, f.y, f.width, f.height, f.transparentColor, f.pixels];
    }
    final style = [color(f.style.fillColor), color(f.style.strokeColor), f.style.strokeWidth];
    if (f is MCOImageV4Text) {
      // The public MCOtxt encoder canonicalizes CRLF and CR to LF. Literal RAW
      // wire fixtures in v4-text-edges separately preserve and test standalone CR.
      final text = normalizeInputNewlines
          ? f.text.replaceAll('\r\n', '\n').replaceAll('\r', '\n') : f.text;
      return ['text', style, point(f.origin), f.resolvedWidth(d.width), f.fontSize, f.align.index, text];
    }
    if (f is MCOImageV4Rect) { return ['rect', style, point(f.first), point(f.second), point(f.third)]; }
    if (f is MCOImageV4Line) { return ['line', style, point(f.start), point(f.end)]; }
    throw StateError('Unexpected composition fixture figure');
  }
  return [d.width, d.height, d.mode.index, d.paletteProfile.index, color(d.backgroundColor),
    d.figures.map(figure).toList()];
}

({Uint8List input, MCOImageV4Document document}) _checked(_Case c) {
  final encoded = _codec.encode(c.document, nonce: 0);
  final decoded = _codec.decodeBody(encoded.body).document;
  expect(_descriptor(decoded), _descriptor(c.document, normalizeInputNewlines: true), reason: c.name);
  return (input: Uint8List.fromList([0x14, ...encoded.body]), document: decoded);
}

Future<Uint8List> _render(MCOImageV4Document d) async {
  final recorder = ui.PictureRecorder();
  MCOImageV4Painter(d, antiAlias: false, showGrid: false).paint(ui.Canvas(recorder), const ui.Size(256, 128));
  final picture = recorder.endRecording();
  ui.Image? image;
  try {
    image = await picture.toImage(256, 128);
    final data = await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    if (data == null) { throw StateError('No composition reference pixels'); }
    final pixels = Uint8List.fromList(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
    for (var i = 0; i < pixels.length; i += 4) {
      if (pixels[i + 3] == 0) { pixels[i] = pixels[i + 1] = pixels[i + 2] = 0; }
    }
    return pixels;
  } finally { image?.dispose(); picture.dispose(); }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('composition encoding canonicalizes CR and CRLF while preserving TAB and LF', () {
    final source = _cases().first.document.copyWith(figures: [
      const MCOImageV4Text(origin: MCOImageV4Point(8, 8), fontSize: 16,
        align: MCOImageV4TextAlign.left, text: 'A\rB\r\nC\tD\nE',
        style: MCOImageV4Style(strokeColor: 1)),
    ]);
    final decoded = _checked(_Case('newline-canonicalization', source)).document;
    expect((decoded.figures.single as MCOImageV4Text).text, 'A\nB\nC\tD\nE');
    expect((source.figures.single as MCOImageV4Text).text, 'A\rB\r\nC\tD\nE');
  });
  test('composition wire preserves text, geometry, groups, raster and drawing order', () {
    final cases = _cases().toList();
    expect(cases.length, _count);
    expect(cases.map((c) => c.name).toSet().length, _count);
    for (final c in cases) { _checked(c); }
  });
  test('freeze mixed text and geometry from unchanged Dart', () async {
    final hashes = <String, String>{};
    for (final bundle in ['v4-glyphs', 'v4-text-edges']) {
      final m = jsonDecode(File('$_root/$bundle/manifest.json').readAsStringSync()) as Map<String, dynamic>;
      for (final (file, key) in [('cases.bin', 'binarySha256'), ('layout.json', 'layoutSha256')]) {
        expect(sha256.convert(File('$_root/$bundle/$file').readAsBytesSync()).toString(), m[key]);
      }
      final sources = m['sources'] as Map<String, dynamic>;
      for (final path in sources.keys) {
        final hash = sha256.convert(File(path).readAsBytesSync()).toString();
        expect(hash, sources[path], reason: 'Unchanged source required: $path');
        hashes[path] = hash;
      }
    }
    hashes[_script] = sha256.convert(File(_script).readAsBytesSync()).toString();
    final destination = Directory('$_root/v4-composition');
    if (destination.existsSync()) {
      final m = jsonDecode(File('${destination.path}/manifest.json').readAsStringSync()) as Map<String, dynamic>;
      expect(m['schema'], 1); expect(m['cases'], _count); expect(m['sources'], hashes);
      expect(sha256.convert(File('${destination.path}/cases.bin').readAsBytesSync()).toString(), m['binarySha256']);
      stdout.writeln('Verified existing immutable composition corpus; no pixels regenerated.');
      return;
    }
    final loader = FontLoader(MCOImageV4TextRendering.fontFamily)..addFont(rootBundle.load('assets/fonts/Inter.ttf'));
    await loader.load();
    final bytes = BytesBuilder(copy: false);
    void integer(int value, int size) {
      final data = ByteData(size);
      if (size == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      bytes.add(data.buffer.asUint8List());
    }
    bytes.add(ascii.encode('MCOV4C01')); integer(_count, 4);
    var fractional = 0;
    for (final c in _cases()) {
      final fixture = _checked(c), pixels = await _render(fixture.document);
      expect(pixels.length, 256 * 128 * 4);
      final name = utf8.encode(c.name);
      expect(fixture.input.length, lessThanOrEqualTo(1048576));
      integer(name.length, 2); bytes.add(name);
      integer(fixture.input.length, 4); bytes.add(fixture.input);
      integer(256, 2); integer(128, 2);
      var hasFractional = false;
      for (var y = 0; y < 128; y++) {
        int pixel(int x) { final p = (y * 256 + x) * 4;
          final a = pixels[p + 3]; hasFractional |= a > 0 && a < 255;
          if (c.document.backgroundColor != null) { expect(a, 255, reason: c.name); }
          return pixels[p] | (pixels[p + 1] << 8) | (pixels[p + 2] << 16) | (a << 24);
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
      if (hasFractional) { fractional++; }
      expect(bytes.length, lessThanOrEqualTo(64 * 1024 * 1024));
    }
    expect(fractional, greaterThan(0));
    final binary = bytes.takeBytes();
    final manifest = '${const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': _count, 'binarySha256': sha256.convert(binary).toString(),
      'sources': hashes, 'hostOs': Platform.operatingSystem, 'dartRuntime': Platform.version,
      'renderer': 'Unchanged Dart and bundled Inter; 256x128 straight RGBA; no geometry AA/grid; glyph AA retained',
      'record': 'MCOV4C01/u32 count; u16 name/name, u32 input/input, u16 width/height; per row u16 runs; u16 length/u32 RGBA little-endian',
      'groups': '4 profiles x 2 backgrounds x 3 alignments x 6 ordered vector/group/raster scenes',
      'fractionalAlphaCases': fractional, 'nativeValidated': false,
    })}\n';
    final stage = Directory('$_root/.staging-v4-composition-${DateTime.now().microsecondsSinceEpoch}')..createSync();
    File('${stage.path}/cases.bin').writeAsBytesSync(binary, flush: true);
    File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
    if (destination.existsSync()) { throw StateError('Refusing to replace existing composition baseline'); }
    stage.renameSync(destination.path);
    stdout.writeln('Captured $_count composition references; native renderer and existing baselines unchanged.');
  }, skip: !_enabled);
}
