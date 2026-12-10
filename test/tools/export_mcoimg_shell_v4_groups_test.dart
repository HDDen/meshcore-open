import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_GROUPS');
const _sizes = [2, 4, 8, 16, 32, 64, 16, 32, 8, 8, 16, 32, 64, 128, 256, 512];

class _Bits {
  final _output = <int>[];
  var _used = 0;
  void put(int value, int bits) {
    if (bits < 0 || bits > 32 || value < 0 || value >= (1 << bits)) {
      throw StateError('Invalid fixture field');
    }
    for (var shift = 0; shift < bits; shift++) {
      if (_used == 0) { _output.add(0); }
      _output[_output.length - 1] |= ((value >> shift) & 1) << _used;
      _used = (_used + 1) % 8;
    }
  }
  void compact(int value) {
    if (value < 0 || value > 3) { throw StateError('Fixture compact value outside 0..3'); }
    put(0, 1); put(value, 2);
  }
  void point(int x, int y) { put(x + 1, 4); put(y + 1, 4); }
  void dot(int x, int y) { put(4, 4); point(x, y); }
  void extended(int command) { put(15, 4); put(command, 4); }
  void group(int count) { extended(13); compact(count - 1); }
  void repeat(int dx, int dy) {
    put(14, 4); put(0, 2); delta(dx, dy);
  }
  void delta(int x, int y) {
    put(x < 0 ? -x * 2 - 1 : x * 2, 3);
    put(y < 0 ? -y * 2 - 1 : y * 2, 3);
  }
  Uint8List finish() => Uint8List.fromList(_output);
}

void _style(_Bits b, int bits, {int? fill = 0, int? stroke = 1, int width = 2}) {
  b.put(1, 4); b.put(fill == null ? 0 : 1, 1);
  if (fill != null) { b.put(fill, bits); }
  b.put(2, 4); b.put(stroke == null ? 0 : 1, 1);
  if (stroke != null) { b.put(stroke, bits); }
  b.put(3, 4); b.put(width - 1, 3);
}

// Expected styles are profile references, independent of reconstructed local slots.
String _dot(int x, int y, {String style = '0:1:2'}) => 'F:0:$style:0:0:$x,$y';
List<String> _group(List<String> children, int count, {String style = '0:1:2'}) =>
    ['G:$style:$count', ...children, 'E'];

class _Program {
  final String name;
  final void Function(_Bits, int) emit;
  final List<String> expected;
  _Program(this.name, this.emit, this.expected);
}

void _styledGroup(_Bits b, int c) {
  b.group(2); b.dot(1, 1);
  _style(b, c, fill: 1, stroke: 0, width: 3); b.dot(2, 2);
}

List<_Program> _programs() => [
  _Program('single', (b, c) { b.group(1); b.dot(1, 1); }, _group([_dot(1, 1)], 1)),
  _Program('style-scope', (b, c) { _styledGroup(b, c); b.dot(3, 3); },
      [..._group([_dot(1, 1), _dot(2, 2, style: '1:0:3')], 2), _dot(3, 3)]),
  _Program('history-scope', (b, c) {
    b.dot(0, 0); b.group(3); b.dot(1, 1); b.put(5, 4); b.point(2, 2); b.point(3, 2);
    b.extended(9); b.put(1, 3); b.put(1, 1); b.put(0, 2); b.delta(1, 1);
    b.extended(9); b.put(1, 3); b.put(1, 1); b.put(0, 2); b.delta(0, 1);
  }, [_dot(0, 0), ..._group([_dot(1, 1), 'F:1:0:1:2:0:0:2,2;3,2', _dot(2, 2)], 3), _dot(0, 1)]),
  _Program('expanded-child-count', (b, c) {
    b.group(4); b.extended(10); b.put(0, 1); b.compact(1);
    b.point(1, 1); b.point(2, 2); b.point(3, 3);
    b.extended(4); b.put(0, 1); b.put(0, 2); b.compact(0);
    b.point(1, 2); b.put(0, 1); b.put(2, 3);
  }, _group([_dot(1, 1), _dot(2, 2), _dot(3, 3), 'F:4:0:1:2:0:0:1,2;2,2'], 4)),
  _Program('repeat-same-style', (b, c) { _styledGroup(b, c); b.repeat(1, 0); }, [
    ..._group([_dot(1, 1), _dot(2, 2, style: '1:0:3')], 2),
    ..._group([_dot(2, 1), _dot(3, 2, style: '1:0:3')], 2),
  ]),
  _Program('repeat-changed-style', (b, c) {
    _styledGroup(b, c); _style(b, c, fill: null, stroke: 1, width: 1); b.repeat(1, 0);
  }, [
    ..._group([_dot(1, 1), _dot(2, 2, style: '1:0:3')], 2),
    ..._group([_dot(2, 1, style: '-1:1:1'), _dot(3, 2, style: '-1:1:1')], 2, style: '-1:1:1'),
  ]),
  _Program('nested-repeat', (b, c) {
    b.group(2); b.group(1); b.dot(1, 1); b.repeat(1, 0);
  }, _group([..._group([_dot(1, 1)], 1), ..._group([_dot(2, 1)], 1)], 2)),
  _Program('nested-style-short-circuit', (b, c) {
    b.group(1); _style(b, c, fill: 1, stroke: 0, width: 3);
    b.group(2); b.dot(1, 1); _style(b, c, width: 1); b.dot(2, 2);
    _style(b, c, fill: 1, stroke: 0, width: 3); b.repeat(1, 0); b.dot(3, 3);
  }, [
    ..._group(_group([_dot(1, 1, style: '1:0:3'), _dot(2, 2, style: '0:1:1')], 2, style: '1:0:3'), 1),
    ..._group(_group([_dot(2, 1, style: '1:0:3'), _dot(3, 2, style: '0:1:1')], 2, style: '1:0:3'), 1, style: '1:0:3'),
    _dot(3, 3, style: '1:0:3'),
  ]),
  for (final changes in [false, true])
    _Program('color-run-$changes', (b, c) {
      b.group(1); _style(b, c, fill: 1, stroke: 0, width: 3); b.dot(1, 1);
      b.extended(12); b.put(1, 1); b.put(1, 1); b.put(0, 2); b.delta(0, 1);
      b.compact(0); b.put(changes ? 1 : 0, 1);
      if (changes) { b.put(1, 1); b.put(0, c); }
      b.dot(2, 4);
    }, [
      ..._group([_dot(1, 1, style: '1:0:3')], 1),
      ..._group([_dot(1, 2, style: '1:0:3')], 1),
      ..._group([_dot(1, 3, style: changes ? '0:0:2' : '1:0:3')], 1, style: changes ? '0:0:2' : '0:1:2'),
      _dot(2, 4, style: changes ? '0:0:2' : '0:1:2'),
    ]),
  _Program('depth-four', (b, c) {
    for (var i = 0; i < 4; i++) { b.group(1); }
    b.dot(1, 1);
  }, _group(_group(_group(_group([_dot(1, 1)], 1), 1), 1), 1)),
  _Program('mixed-vector-shapes', (b, c) {
    b.group(4);
    b.put(6, 4); b.point(1, 1); b.point(3, 1); b.point(1, 3);
    b.put(7, 4); b.point(2, 2); b.point(4, 2); b.point(2, 4);
    b.put(9, 4); b.put(0, 1); b.compact(0); b.point(1, 1); b.point(3, 3);
    b.put(11, 4); b.put(1, 1); b.point(1, 3); b.point(5, 3); b.put(0, 1); b.put(1, 3);
  }, _group(['F:2:0:1:2:0:0:1,1;3,1;1,3', 'F:3:0:1:2:0:0:2,2;4,2;2,4',
    'F:4:0:1:2:0:0:1,1;3,3', 'F:5:0:1:2:1:2:1,3;5,3'], 4)),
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
  String style(MCOImageV4Style s) => '${ref(s.fillColor)}:${ref(s.strokeColor)}:${s.strokeWidth}';
  final output = StringBuffer()
    ..writeln('H:${document.mode.index}:${document.paletteProfile.index}:${document.width}:${document.height}:${packet.nonce}:${packet.canonicalDocument.length}:${ref(document.backgroundColor)}');
  void figure(MCOImageV4Figure f) {
    if (f is MCOImageV4Group) {
      output.writeln('G:${style(f.style)}:${f.figures.length}');
      for (final child in f.figures) { figure(child); }
      output.writeln('E');
      return;
    }
    late final int kind;
    late final List<MCOImageV4Point> points;
    var closed = false;
    var depth = 0;
    if (f is MCOImageV4Dot) { kind = 0; points = [f.point]; }
    else if (f is MCOImageV4Line) { kind = 1; points = [f.start, f.end]; }
    else if (f is MCOImageV4AreaFigure) { kind = f is MCOImageV4Rect ? 2 : 3; points = [f.first, f.second, f.third]; }
    else if (f is MCOImageV4Path) { kind = 4; points = f.points; closed = f.closed; }
    else if (f is MCOImageV4Wave) { kind = 5; points = [f.start, f.end]; closed = f.closed; depth = f.depth; }
    else { throw StateError('Unexpected raster/text figure in group corpus'); }
    output.writeln('F:$kind:${style(f.style)}:${closed ? 1 : 0}:$depth:${points.map((p) => '${p.x},${p.y}').join(';')}');
  }
  for (final f in document.figures) { figure(f); }
  output.writeln('T:-:-1');
  return output.toString();
}

Uint8List _wire(int profile, int nonce, void Function(_Bits, int) emit) {
  final bits = (_sizes[profile] - 1).bitLength;
  final b = _Bits();
  b.put(0, 2); b.put(profile, 4); b.put(0, 2); b.put(7, 6);
  b.put(1, 1); b.put(0, 1); // transparent background
  _style(b, bits); emit(b, bits); b.put(0, 4);
  return Uint8List.fromList([0x14, nonce, ...b.finish()]);
}

void main() {
  test('group failures are rejected by unchanged Dart', () {
    final cases = <String, void Function(_Bits, int)>{
      'premature END': (b, c) { b.group(1); b.put(0, 4); },
      'no inherited outer history': (b, c) { b.dot(1, 1); b.group(1); b.repeat(1, 0); },
      'too many expanded children': (b, c) {
        b.group(1); b.extended(10); b.put(0, 1); b.compact(0); b.point(1, 1); b.point(2, 2);
      },
      'raster forbidden inside group': (b, c) { b.group(1); b.extended(14); },
    };
    for (final entry in cases.entries) {
      final input = _wire(0, 0, entry.value);
      expect(() => const MCOImageV4Codec().decodeBody(Uint8List.sublistView(input, 1)),
          throwsA(isA<MCOImageCodecException>()), reason: entry.key);
    }
  });
  test('capture v4 group structures from unchanged Dart', () {
    final seed = jsonDecode(File('../MCOimg-Windows-shell-extension/tests/fixtures/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final sources = ['lib/helpers/mcoimg_v4_codec.dart', 'lib/helpers/mcoimg_v4_model.dart',
      'lib/helpers/mcoimg_palette.dart', 'lib/helpers/mcoimg_dynamic_palettes.dart', 'lib/helpers/mcoimg_types.dart'];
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
    final programs = _programs();
    expect(programs.length, 12);
    expect(programs.map((program) => program.name).toSet().length, programs.length);
    var count = 0;
    for (var profile = 0; profile < 16; profile++) {
      for (var index = 0; index < programs.length; index++) {
        final program = programs[index];
        final nonce = (profile * programs.length + index) & 255;
        final input = _wire(profile, nonce, program.emit);
        final decoded = const MCOImageV4Codec().decodeBody(Uint8List.sublistView(input, 1));
        expect(decoded.document.width, 8); expect(decoded.document.height, 8);
        expect(decoded.document.paletteProfile, PaletteProfile.values[profile]);
        expect(decoded.nonce, nonce);
        expect(decoded.targetName, isNull); expect(decoded.replyTimestamp, isNull);
        final normalized = _snapshot(decoded);
        expect(normalized.split('\n').where((line) => line.startsWith('G:') || line.startsWith('F:') || line == 'E').toList(),
            program.expected, reason: 'p$profile-${program.name}');
        final name = utf8.encode('p$profile-${program.name}');
        final snapshot = utf8.encode(normalized);
        integer(name.length, 2); records.add(name);
        integer(input.length, 4); records.add(input);
        integer(snapshot.length, 4); records.add(snapshot);
        count++;
      }
    }
    final output = BytesBuilder(copy: false)..add(ascii.encode('MCOV4G01'));
    final size = ByteData(4)..setUint32(0, count, Endian.little);
    output.add(size.buffer.asUint8List()); output.add(records.takeBytes());
    final bytes = output.takeBytes();
    const script = 'test/tools/export_mcoimg_shell_v4_groups_test.dart';
    final manifest = const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': count, 'binarySha256': sha256.convert(bytes).toString(),
      'sources': {...digests, script: sha256.convert(File(script).readAsBytesSync()).toString()},
      'coverageComplete': false, 'scope': 'groups, nested scope/history, recursive style/translation, expanded child counts, every profile, 8x8; structures, not RGBA',
      'remaining': ['mixed/raster', 'MCOtxt', 'native rendering', 'full malformed/resource-limit audit'],
    });
    final destination = Directory('../MCOimg-Windows-shell-extension/tests/fixtures/v4-groups');
    if (destination.existsSync()) {
      expect(File('${destination.path}/cases.bin').readAsBytesSync(), bytes, reason: 'Existing group corpus is immutable');
      expect(File('${destination.path}/manifest.json').readAsStringSync(), manifest);
    } else {
      destination.parent.createSync(recursive: true);
      final stage = Directory('${destination.parent.path}/.staging-v4-groups-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(bytes, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
      stage.renameSync(destination.path);
    }
    // ignore: avoid_print
    print('Captured $count group structure cases; native rendering is not validated.');
  }, skip: !_enabled);
}
