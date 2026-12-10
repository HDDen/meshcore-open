import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_EXTENDED');
const _sizes = [2, 4, 8, 16, 32, 64, 16, 32, 8, 8, 16, 32, 64, 128, 256, 512];

class _Bits {
  final _output = <int>[];
  var _byte = 0;
  var _used = 0;
  void put(int value, int bits) {
    if (bits < 0 || bits > 32 || value < 0 || value >= (1 << bits)) { throw StateError('Invalid v4 field'); }
    for (var shift = 0; shift < bits; shift++) {
      _byte |= ((value >> shift) & 1) << _used;
      if (++_used == 8) { _output.add(_byte); _byte = 0; _used = 0; }
    }
  }
  void compact(int value) {
    if (value < 0 || value > 3) { throw StateError('Fixture uses only compact values 0..3'); }
    put(0, 1); put(value, 2);
  }
  void point(int x, int y) { put(x + 1, 4); put(y + 1, 4); } // 8x8, margin 1
  void extended(int command) { put(15, 4); put(command, 4); }
  void signed(int value, int bits) { put(value < 0 ? -value * 2 - 1 : value * 2, bits); }
  void delta(int x, int y, int bits) { signed(x, bits); signed(y, bits); }
  List<int> finish() => [..._output, if (_used != 0) _byte];
}

void _style(_Bits b, int colorBits, {int? fill = 0, int? stroke = 1, int width = 2}) {
  b.put(1, 4); b.put(fill == null ? 0 : 1, 1);
  if (fill != null) { b.put(fill, colorBits); }
  b.put(2, 4); b.put(stroke == null ? 0 : 1, 1);
  if (stroke != null) { b.put(stroke, colorBits); }
  b.put(3, 4); b.put(width - 1, 3);
}

class _Program {
  final String name;
  final void Function(_Bits, int) emit;
  final bool preset;
  final List<int> tail;
  _Program(this.name, this.emit, {this.preset = true, this.tail = const []});
}

List<_Program> _programs() => [
  for (var selector = 0; selector < 4; selector++) ...[
    _Program('line-delta-$selector', (b, c) {
      b.extended(0); b.put(selector, 2); b.point(3, 3); b.delta(-2, 2, selector + 3);
    }),
    for (final vertical in [false, true])
      _Program('axis-delta-$selector-$vertical', (b, c) {
        b.extended(1); b.put(vertical ? 1 : 0, 1); b.put(selector, 2);
        b.point(3, 3); b.signed(-2, selector + 3);
      }),
    for (final ellipse in [false, true])
      _Program('area-delta-$selector-$ellipse', (b, c) {
        b.extended(2); b.put(ellipse ? 1 : 0, 1); b.put(selector, 2);
        b.point(2, 2); b.delta(2, 0, selector + 3); b.delta(-2, 2, selector + 3);
      }),
    for (final closed in [false, true]) ...[
      _Program('wave-delta-$selector-$closed', (b, c) {
        b.extended(3); b.put(closed ? 1 : 0, 1); b.put(closed ? 1 : 0, 1); b.put(1, 3);
        b.put(selector, 2); b.point(2, 3); b.delta(3, 0, selector + 3);
      }),
      _Program('orthogonal-$selector-$closed', (b, c) {
        b.extended(4); b.put(closed ? 1 : 0, 1); b.put(selector, 2); b.compact(closed ? 0 : 1);
        b.point(3, 3); b.put(0, 1); b.signed(-2, selector + 3);
        b.put(1, 1); b.signed(2, selector + 3);
      }),
      _Program('bounds-delta-$selector-$closed', (b, c) {
        b.extended(6); b.put(closed ? 1 : 0, 1); b.put(selector, 2); b.compact(closed ? 0 : 1);
        b.point(1, 2); b.put(3, 4); b.put(2, 4); // local bounds 4x3
        b.put(0, 2); b.put(0, 2); b.delta(2, 2, selector + 3); b.delta(-1, -1, selector + 3);
      }),
    ],
    _Program('dot-run-delta-$selector', (b, c) {
      b.extended(10); b.put(1, 1); b.put(selector, 2); b.compact(1);
      b.point(3, 3); b.delta(-2, 2, selector + 3); b.delta(2, -2, selector + 3);
      b.put(14, 4); b.put(0, 2); b.delta(1, 0, 3); // last generated dot becomes history
    }),
  ],
  for (final closed in [false, true])
    _Program('bounds-$closed', (b, c) {
      b.extended(5); b.put(closed ? 1 : 0, 1); b.compact(closed ? 0 : 1);
      b.point(-1, 2); b.put(3, 4); b.put(2, 4);
      for (final p in [(0, 0), (3, 2), (1, 1)]) { b.put(p.$1, 2); b.put(p.$2, 2); }
    }),
  _Program('bounds-unit-axis', (b, c) {
    b.extended(5); b.put(0, 1); b.compact(0); b.point(2, 2); b.put(0, 4); b.put(2, 4);
    b.put(0, 1); b.put(0, 2); b.put(0, 1); b.put(2, 2); // width 1 still consumes a bit
  }),
  for (final vertical in [false, true])
    _Program('axis-absolute-$vertical', (b, c) {
      b.extended(7); b.put(vertical ? 1 : 0, 1); b.put(4, 4); b.put(0, 4); b.put(9, 4);
    }),
  for (final negative in [false, true])
    _Program('ellipse-depth-$negative', (b, c) {
      b.extended(8); b.point(1, 3); b.point(5, 3); b.put(negative ? 1 : 0, 1); b.put(1, 3);
    }),
  for (var distance = 2; distance <= 8; distance++)
    for (final short in [false, true])
      _Program('repeat-back-$distance-$short', (b, c) {
        for (var index = 0; index < 8; index++) { b.put(4, 4); b.point(index, 2); }
        _style(b, c, fill: 1, stroke: 0, width: 3);
        b.extended(9); b.put(distance - 1, 3); b.put(short ? 1 : 0, 1);
        if (short) { b.put(0, 2); }
        b.delta(0, 1, short ? 3 : 5);
      }),
  _Program('dot-run-absolute', (b, c) {
    b.extended(10); b.put(0, 1); b.compact(1); b.point(-1, -1); b.point(8, 8); b.point(2, 3);
  }),
  for (var mask = 1; mask <= 7; mask++)
    _Program('style-mask-$mask', (b, c) {
      b.extended(11); b.put(mask, 3);
      if ((mask & 1) != 0) { b.put(0, 1); } // clear fill
      if ((mask & 2) != 0) { b.put(1, 1); b.put(0, c); }
      if ((mask & 4) != 0) { b.put(2, 3); }
      b.put(5, 4); b.point(1, 1); b.point(4, 4);
    }),
  for (final stroke in [false, true])
    for (final short in [false, true])
      for (final changes in [false, true])
        _Program('repeat-color-$stroke-$short-$changes', (b, c) {
          b.put(5, 4); b.point(1, 2); b.point(3, 2);
          b.extended(12); b.put(stroke ? 1 : 0, 1); b.put(short ? 1 : 0, 1);
          if (short) { b.put(0, 2); }
          b.delta(0, 1, short ? 3 : 5); b.compact(1); b.put(changes ? 1 : 0, 1);
          if (changes) {
            b.put(1, 1); b.put(0, c); // second copy uses color 0
            b.put(0, 1); // third copy clears selected color
          }
          b.put(5, 4); b.point(0, 0); b.point(1, 1); // run's final style must persist
          b.extended(9); b.put(2, 3); b.put(1, 1); b.put(0, 2); b.delta(1, 0, 3);
        }),
];

String _snapshot(DecodedMCOImageV4 packet) {
  final document = packet.document;
  int ref(int? local) {
    if (local == null) { return -1; }
    final color = document.palette[local];
    return document.paletteProfile.isDynamic
        ? MCOImageDynamicPalette.profileColorIdForGlobalIndex(document.paletteProfile, color)!
        : color;
  }
  final result = StringBuffer()
    ..writeln('H:${document.mode.index}:${document.paletteProfile.index}:${document.width}:${document.height}:${packet.nonce}:${packet.canonicalDocument.length}:${ref(document.backgroundColor)}');
  for (final figure in document.figures) {
    late final int kind;
    late final List<MCOImageV4Point> points;
    var closed = false;
    var depth = 0;
    if (figure is MCOImageV4Dot) { kind = 0; points = [figure.point]; }
    else if (figure is MCOImageV4Line) { kind = 1; points = [figure.start, figure.end]; }
    else if (figure is MCOImageV4AreaFigure) {
      kind = figure is MCOImageV4Rect ? 2 : 3; points = [figure.first, figure.second, figure.third];
    } else if (figure is MCOImageV4Path) { kind = 4; points = figure.points; closed = figure.closed; }
    else if (figure is MCOImageV4Wave) { kind = 5; points = [figure.start, figure.end]; closed = figure.closed; depth = figure.depth; }
    else { throw StateError('Unexpected group/raster/text figure in extended corpus'); }
    result.writeln('F:$kind:${ref(figure.style.fillColor)}:${ref(figure.style.strokeColor)}:${figure.style.strokeWidth}:${closed ? 1 : 0}:$depth:${points.map((p) => '${p.x},${p.y}').join(';')}');
  }
  final name = packet.targetName == null ? '-' : utf8.encode(packet.targetName!)
      .map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  result.writeln('T:$name:${packet.replyTimestamp ?? -1}');
  return result.toString();
}

// Handwritten expectations protect the field builder as well as the decoder:
// expected geometry/style is not obtained by encoding the desired document.
void _check(String name, String snapshot) {
  String figure(int kind, String points, {int fill = 0, int stroke = 1,
      int width = 2, bool closed = false, int depth = 0}) =>
      'F:$kind:$fill:$stroke:$width:${closed ? 1 : 0}:$depth:$points';
  final closed = name.endsWith('-true');
  late final List<String> expected;
  if (name.startsWith('line-delta-')) {
    expected = [figure(1, '3,3;1,5')];
  } else if (name.startsWith('axis-delta-')) {
    expected = [figure(1, closed ? '3,3;3,1' : '3,3;1,3')];
  } else if (name.startsWith('area-delta-')) {
    expected = [figure(closed ? 3 : 2, '2,2;4,2;2,4')];
  } else if (name.startsWith('wave-delta-')) {
    expected = [figure(5, '2,3;5,3', closed: closed, depth: closed ? -2 : 2)];
  } else if (name.startsWith('orthogonal-')) {
    expected = [figure(4, '3,3;1,3;1,5', closed: closed)];
  } else if (name.startsWith('bounds-delta-')) {
    expected = [figure(4, '1,2;3,4;2,3', closed: closed)];
  } else if (name.startsWith('dot-run-delta-')) {
    expected = [for (final p in ['3,3', '1,5', '3,3', '4,3']) figure(0, p)];
  } else if (name == 'bounds-unit-axis') {
    expected = [figure(4, '2,2;2,4')];
  } else if (name.startsWith('bounds-')) {
    expected = [figure(4, '-1,2;2,4;0,3', closed: closed)];
  } else if (name.startsWith('axis-absolute-')) {
    expected = [figure(1, closed ? '3,-1;3,8' : '-1,3;8,3')];
  } else if (name.startsWith('ellipse-depth-')) {
    expected = [figure(3, '1,3;5,3;3,${closed ? 1 : 5}')];
  } else if (name.startsWith('repeat-back-')) {
    final distance = int.parse(name.split('-')[2]);
    expected = [for (var index = 0; index < 8; index++) figure(0, '$index,2'),
      figure(0, '${8 - distance},3', fill: 1, stroke: 0, width: 3)];
  } else if (name == 'dot-run-absolute') {
    expected = [for (final p in ['-1,-1', '8,8', '2,3']) figure(0, p)];
  } else if (name.startsWith('style-mask-')) {
    final mask = int.parse(name.split('-').last);
    expected = [figure(1, '1,1;4,4', fill: (mask & 1) != 0 ? -1 : 0,
      stroke: (mask & 2) != 0 ? 0 : 1, width: (mask & 4) != 0 ? 3 : 2)];
  } else if (name.startsWith('repeat-color-')) {
    final parts = name.split('-');
    final stroke = parts[2] == 'true';
    final changes = parts[4] == 'true';
    String run(String points, int changedColor) => figure(1, points,
      fill: changes && !stroke ? changedColor : 0,
      stroke: changes && stroke ? changedColor : 1);
    expected = [figure(1, '1,2;3,2'), figure(1, '1,3;3,3'),
      run('1,4;3,4', 0), run('1,5;3,5', -1),
      run('0,0;1,1', -1), run('2,4;4,4', -1)];
  } else {
    throw StateError('Missing independent expectation: $name');
  }
  expect(snapshot.split('\n').where((line) => line.startsWith('F:')).toList(),
      expected, reason: name);
}

void main() {
  test('capture extended v4 command structures from unchanged Dart', () {
    final seed = jsonDecode(File('../MCOimg-Windows-shell-extension/tests/fixtures/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final sources = ['lib/helpers/mcoimg_v4_codec.dart', 'lib/helpers/mcoimg_v4_model.dart',
      'lib/helpers/mcoimg_palette.dart', 'lib/helpers/mcoimg_dynamic_palettes.dart', 'lib/helpers/mcoimg_types.dart'];
    final digests = {for (final path in sources) path: sha256.convert(File(path).readAsBytesSync()).toString()};
    for (final entry in digests.entries) {
      expect(entry.value, (seed['sources'] as Map)[entry.key], reason: 'Source differs from frozen seed: ${entry.key}');
    }
    const codec = MCOImageV4Codec();
    final records = BytesBuilder(copy: false);
    void integer(int value, int bytes) {
      final data = ByteData(bytes);
      if (bytes == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      records.add(data.buffer.asUint8List());
    }
    final programs = _programs();
    expect(programs.length, 85);
    expect(programs.map((program) => program.name).toSet().length, programs.length);
    var count = 0;
    for (var profile = 0; profile < 16; profile++) {
      final colorBits = (_sizes[profile] - 1).bitLength;
      for (var index = 0; index < programs.length; index++) {
        final program = programs[index];
        final writer = _Bits();
        writer.put(0, 2); writer.put(profile, 4); writer.put(0, 2); writer.put(7, 6);
        writer.put(1, 1); writer.put(0, 1); // transparent background
        if (program.preset) { _style(writer, colorBits); }
        program.emit(writer, colorBits); writer.put(0, 4); // END
        final nonce = (profile * programs.length + index) & 255;
        final input = Uint8List.fromList([0x14, nonce, ...writer.finish(), ...program.tail]);
        final decoded = codec.decodeBody(Uint8List.sublistView(input, 1));
        expect(decoded.document.width, 8); expect(decoded.document.height, 8);
        expect(decoded.document.paletteProfile, PaletteProfile.values[profile]);
        final name = utf8.encode('p$profile-${program.name}');
        final normalized = _snapshot(decoded);
        _check(program.name, normalized);
        final snapshot = utf8.encode(normalized);
        integer(name.length, 2); records.add(name);
        integer(input.length, 4); records.add(input);
        integer(snapshot.length, 4); records.add(snapshot);
        count++;
      }
    }
    final output = BytesBuilder(copy: false)..add(ascii.encode('MCOV4E01'));
    final size = ByteData(4)..setUint32(0, count, Endian.little);
    output.add(size.buffer.asUint8List()); output.add(records.takeBytes());
    final bytes = output.takeBytes();
    const script = 'test/tools/export_mcoimg_shell_v4_extended_test.dart';
    final manifest = const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': count, 'binarySha256': sha256.convert(bytes).toString(),
      'sources': {...digests, script: sha256.convert(File(script).readAsBytesSync()).toString()},
      'coverageComplete': false, 'scope': 'extended commands 0..12, all delta widths, history distances, style masks, every profile, 8x8; structural snapshots, not RGBA',
      'remaining': ['groups', 'mixed/raster', 'MCOtxt', 'native rendering', 'full malformed/resource-limit audit'],
    });
    final destination = Directory('../MCOimg-Windows-shell-extension/tests/fixtures/v4-extended');
    if (destination.existsSync()) {
      expect(File('${destination.path}/cases.bin').readAsBytesSync(), bytes, reason: 'Existing extended corpus is immutable');
      expect(File('${destination.path}/manifest.json').readAsStringSync(), manifest);
    } else {
      destination.parent.createSync(recursive: true);
      final stage = Directory('${destination.parent.path}/.staging-v4-extended-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(bytes, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
      stage.renameSync(destination.path);
    }
    // ignore: avoid_print
    print('Captured $count extended v4 command structure cases; native rendering is not validated.');
  }, skip: !_enabled);
}
