import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_COMMANDS');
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
  _Program('empty', (b, c) {}, preset: false),
  _Program('default-overscan-dot', (b, c) { b.put(4, 4); b.point(-1, 8); }, preset: false),
  _Program('dot', (b, c) { b.put(4, 4); b.point(1, 2); }),
  _Program('line', (b, c) { b.put(5, 4); b.point(0, 0); b.point(7, 7); }),
  _Program('rectangle', (b, c) { b.put(6, 4); b.point(1, 1); b.point(6, 1); b.point(1, 6); }),
  _Program('ellipse', (b, c) { b.put(7, 4); b.point(2, 2); b.point(5, 2); b.point(2, 5); }),
  _Program('axis-rectangle', (b, c) { b.put(8, 4); b.put(0, 1); b.point(0, 0); b.point(7, 7); }),
  _Program('axis-ellipse-swapped', (b, c) { b.put(13, 4); b.put(1, 1); b.point(0, 0); b.point(7, 7); }),
  for (final closed in [false, true])
    _Program('absolute-path-${closed ? 1 : 0}', (b, c) {
      b.put(9, 4); b.put(closed ? 1 : 0, 1); b.compact(closed ? 0 : 1);
      b.point(1, 1); b.point(6, 2); b.point(4, 6);
    }),
  _Program('delta-and-absolute-path', (b, c) {
    b.put(10, 4); b.put(0, 1); b.put(0, 2); b.compact(1); b.point(1, 1);
    b.put(0, 1); b.put(2, 3); b.put(0, 1); b.put(2, 3); // +1,+1
    b.put(1, 1); b.put(8, 4); b.put(1, 1); b.put(8, 4); // absolute 7,7
  }),
  for (final negative in [false, true])
    _Program('wave-${negative ? 1 : 0}', (b, c) {
      b.put(11, 4); b.put(negative ? 1 : 0, 1); b.point(0, 3); b.point(7, 3);
      b.put(negative ? 1 : 0, 1); b.put(negative ? 2 : 1, 3);
    }),
  _Program('repeat-and-style', (b, c) {
    b.put(4, 4); b.point(2, 2);
    _style(b, c, fill: 1, stroke: 0, width: 3);
    b.put(12, 4); b.put(2, 5); b.put(1, 5); // +1,-1
    b.put(14, 4); b.put(0, 2); b.put(1, 3); b.put(2, 3); // -1,+1
  }),
  _Program('repeat-path', (b, c) {
    b.put(9, 4); b.put(0, 1); b.compact(1); b.point(1, 1); b.point(3, 2); b.point(5, 4);
    b.put(12, 4); b.put(2, 5); b.put(2, 5); // +1,+1
  }),
  _Program('cleared-colors-line', (b, c) {
    _style(b, c, fill: null, stroke: null, width: 1);
    b.put(5, 4); b.point(1, 1); b.point(5, 5);
  }),
  _Program('transport', (b, c) { b.put(4, 4); b.point(1, 1); },
      tail: const [3, 4, 80, 101, 101, 114, 0x78, 0x56, 0x34, 0x12]),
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
    else { throw StateError('Unexpected extended figure in base corpus'); }
    result.writeln('F:$kind:${ref(figure.style.fillColor)}:${ref(figure.style.strokeColor)}:${figure.style.strokeWidth}:${closed ? 1 : 0}:$depth:${points.map((p) => '${p.x},${p.y}').join(';')}');
  }
  final name = packet.targetName == null ? '-' : utf8.encode(packet.targetName!)
      .map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  result.writeln('T:$name:${packet.replyTimestamp ?? -1}');
  return result.toString();
}

void main() {
  test('capture base v4 command structures from unchanged Dart', () {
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
        final snapshot = utf8.encode(_snapshot(decoded));
        integer(name.length, 2); records.add(name);
        integer(input.length, 4); records.add(input);
        integer(snapshot.length, 4); records.add(snapshot);
        count++;
      }
    }
    final output = BytesBuilder(copy: false)..add(ascii.encode('MCOV4C01'));
    final size = ByteData(4)..setUint32(0, count, Endian.little);
    output.add(size.buffer.asUint8List()); output.add(records.takeBytes());
    final bytes = output.takeBytes();
    const script = 'test/tools/export_mcoimg_shell_v4_commands_test.dart';
    final manifest = const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': count, 'binarySha256': sha256.convert(bytes).toString(),
      'sources': {...digests, script: sha256.convert(File(script).readAsBytesSync()).toString()},
      'coverageComplete': false, 'scope': 'base vector opcodes/styles/repeats, every profile, 8x8; structural snapshots, not RGBA',
      'remaining': ['extended commands', 'mixed/raster', 'MCOtxt', 'native rendering', 'full malformed/resource-limit audit'],
    });
    final destination = Directory('../MCOimg-Windows-shell-extension/tests/fixtures/v4-commands');
    if (destination.existsSync()) {
      expect(File('${destination.path}/cases.bin').readAsBytesSync(), bytes, reason: 'Existing command corpus is immutable');
      expect(File('${destination.path}/manifest.json').readAsStringSync(), manifest);
    } else {
      destination.parent.createSync(recursive: true);
      final stage = Directory('${destination.parent.path}/.staging-v4-commands-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(bytes, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
      stage.renameSync(destination.path);
    }
    // ignore: avoid_print
    print('Captured $count base v4 command structure cases; native rendering is not validated.');
  }, skip: !_enabled);
}
