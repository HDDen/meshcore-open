import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mco_image_v4_view.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_DOT_KERNELS');

// Validate the proposed translation rule against independent, previously frozen
// pixels before publishing a header. An unclipped capture alone is not proof
// that aliased circle coverage is invariant under translation.
void _validateFrozenDots(List<(int, List<(int, int)>)> kernels) {
  final bytes = File('../MCOimg-Windows-shell-extension/tests/fixtures/v4-strokes/cases.bin').readAsBytesSync();
  final data = ByteData.sublistView(bytes);
  var offset = 0;
  int integer(int size) {
    if (offset + size > bytes.length) { throw StateError('Truncated frozen stroke corpus'); }
    final value = size == 2 ? data.getUint16(offset, Endian.little) : data.getUint32(offset, Endian.little);
    offset += size;
    return value;
  }
  String text(int size) {
    if (offset + size > bytes.length) { throw StateError('Truncated frozen stroke name'); }
    final value = utf8.decode(bytes.sublist(offset, offset + size));
    offset += size;
    return value;
  }
  expect(text(8), 'MCOV4L01');
  final count = integer(4);
  expect(count, 3840);
  var dots = 0, mismatches = 0;
  String? firstMismatch;
  const anchors = {'dot-center': 128, 'dot-origin': 0,
    'dot-min-overscan': -16, 'dot-max-overscan': 271};
  for (var index = 0; index < count; index++) {
    final name = text(integer(2));
    final inputLength = integer(4);
    if (inputLength > bytes.length - offset) { throw StateError('Truncated frozen stroke input'); }
    offset += inputLength;
    final width = integer(2), height = integer(2);
    expect(width, 256); expect(height, 256);
    final split = name.lastIndexOf('-w');
    final origin = split < 0 ? null : anchors[name.substring(0, split)];
    final diameter = origin == null ? null : int.parse(name.substring(split + 2));
    if (origin != null) { dots++; }
    var differs = false;
    for (var y = 0; y < height; y++) {
      final expectedLeft = integer(2), expectedRight = integer(2);
      if (origin == null || diameter == null) { continue; }
      final kernel = kernels[diameter - 1];
      final row = y - origin - kernel.$1;
      var left = 0, right = 0;
      if (row >= 0 && row < kernel.$2.length) {
        left = (origin + kernel.$2[row].$1).clamp(0, width);
        right = (origin + kernel.$2[row].$2).clamp(0, width);
        if (right <= left) { left = 0; right = 0; }
      }
      if (left != expectedLeft || right != expectedRight) {
        differs = true;
        firstMismatch ??= '$name row $y: expected [$expectedLeft,$expectedRight), got [$left,$right)';
      }
    }
    if (differs) { mismatches++; }
  }
  expect(offset, bytes.length);
  expect(dots, 1024);
  if (mismatches != 0) {
    throw StateError('Dot translation rule differs from $mismatches frozen masks. '
      '$firstMismatch. Header was not written. Do not regenerate the baseline or patch individual pixels; '
      'the native rasterization approach must change.');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('export full unclipped canonical dot coverage from unchanged Dart', () async {
    final seed = jsonDecode(File('../MCOimg-Windows-shell-extension/tests/fixtures/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final sources = ['lib/helpers/mcoimg_v4_model.dart', 'lib/helpers/mcoimg_types.dart',
      'lib/helpers/mcoimg_palette.dart', 'lib/helpers/mcoimg_dynamic_palettes.dart', 'lib/widgets/mco_image_v4_view.dart'];
    final hashes = {for (final path in sources) path: sha256.convert(File(path).readAsBytesSync()).toString()};
    for (final entry in hashes.entries) {
      expect(entry.value, (seed['sources'] as Map)[entry.key], reason: 'Source differs from frozen seed: ${entry.key}');
    }
    final out = StringBuffer('// GENERATED canonical dot coverage; native rendering uses no Dart runtime.\n#pragma once\n#include <array>\n#include <cstdint>\nnamespace mcoimg::dot_tables {\n');
    for (final entry in hashes.entries) { out.writeln('// ${entry.key} SHA256 ${entry.value}'); }
    final descriptions = <(int, int)>[];
    final kernels = <(int, List<(int, int)>)>[];
    for (var diameter = 1; diameter <= 256; diameter++) {
      final document = MCOImageV4Document(width: 256, height: 256, paletteProfile: PaletteProfile.mono,
        palette: [0, 1], figures: [MCOImageV4Dot(point: const MCOImageV4Point(0, 0),
          style: MCOImageV4Style(strokeColor: 1, strokeWidth: diameter))]);
      final recorder = ui.PictureRecorder();
      final canvas = ui.Canvas(recorder);
      // Capture outside the document's normal clip to retain the entire kernel.
      // Its point remains integer anchored (+0.5), with only an integer translation.
      MCOImageV4Painter(document, antiAlias: false, showGrid: false, paintBackground: false,
        logicalViewport: const ui.Rect.fromLTWH(-129, -129, 260, 260)).paint(canvas, const ui.Size(260, 260));
      final picture = recorder.endRecording();
      ui.Image? image;
      late final Uint8List pixels;
      try {
        image = await picture.toImage(260, 260);
        final data = await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
        if (data == null) { throw StateError('No dot kernel pixels'); }
        pixels = Uint8List.fromList(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
      } finally { image?.dispose(); picture.dispose(); }
      final rows = <(int, int)>[];
      var first = -1, last = -1;
      for (var y = 0; y < 260; y++) {
        var left = 260, right = 0;
        for (var x = 0; x < 260; x++) {
          final offset = (y * 260 + x) * 4;
          final alpha = pixels[offset + 3];
          if (alpha != 0 && alpha != 255) { throw StateError('Fractional dot coverage'); }
          if (alpha != 0) {
            if (pixels[offset] != 0 || pixels[offset + 1] != 0 || pixels[offset + 2] != 0) { throw StateError('Nonblack dot coverage'); }
            if (x == 0 || y == 0 || x == 259 || y == 259) { throw StateError('Kernel capture clips the dot'); }
            if (left == 260) { left = x; }
            right = x + 1;
          }
        }
        if (left == 260) { rows.add((0, 0)); continue; }
        for (var x = left; x < right; x++) {
          if (pixels[(y * 260 + x) * 4 + 3] != 255) { throw StateError('Hole inside dot kernel'); }
        }
        if (first < 0) { first = y; }
        last = y; rows.add((left - 129, right - 129));
      }
      expect(first, greaterThanOrEqualTo(0));
      final spans = rows.sublist(first, last + 1).expand((row) => [row.$1, row.$2]).toList();
      descriptions.add((first - 129, last - first + 1));
      kernels.add((first - 129, rows.sublist(first, last + 1)));
      out.writeln('inline constexpr std::array<std::int16_t, ${spans.length}> span$diameter{{');
      for (var i = 0; i < spans.length; i += 16) { out.writeln('  ${spans.skip(i).take(16).join(', ')},'); }
      out.writeln('}};');
    }
    out.writeln('struct Kernel { int first_y; unsigned rows; const std::int16_t* spans; };\ninline constexpr std::array<Kernel, 256> kernels{{');
    for (var i = 0; i < descriptions.length; i++) {
      out.writeln('  {${descriptions[i].$1}, ${descriptions[i].$2}u, span${i + 1}.data()},');
    }
    out.writeln('}};\n}');
    _validateFrozenDots(kernels);
    final content = out.toString();
    final target = File('../MCOimg-Windows-shell-extension/src/rendering/generated/dot_kernels.h');
    if (target.existsSync()) {
      expect(target.readAsStringSync(), content, reason: 'Existing canonical kernels differ; do not overwrite validated data');
    } else {
      target.parent.createSync(recursive: true); target.writeAsStringSync(content, flush: true);
    }
    // ignore: avoid_print
    print('Exported 256 unclipped dot kernels; independent clipped-corpus validation remains required.');
  }, skip: !_enabled, timeout: const Timeout(Duration(minutes: 5)));
}
