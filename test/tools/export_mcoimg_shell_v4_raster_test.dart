import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v3_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_RASTER');
const _sizes = [2, 4, 8, 16, 32, 64, 16, 32, 8, 8, 16, 32, 64, 128, 256, 512];

class _Bits {
  final _output = <int>[];
  var _used = 0;
  void put(int value, int bits) {
    if (bits < 0 || bits > 32 || value < 0 || value >= (1 << bits)) { throw StateError('Invalid raster fixture field'); }
    for (var shift = 0; shift < bits; shift++) {
      if (_used == 0) { _output.add(0); }
      _output[_output.length - 1] |= ((value >> shift) & 1) << _used;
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
        put((value & 127) | (next == 0 ? 0 : 128), 8); value = next;
      } while (value != 0);
    }
  }
  void point(int x, int y) { put(x + 1, 4); put(y + 1, 4); }
  void dot(int x, int y) { put(4, 4); point(x, y); }
  void extended(int command) { put(15, 4); put(command, 4); }
  void delta(int x, int y, {int bits = 3}) {
    put(x < 0 ? -x * 2 - 1 : x * 2, bits);
    put(y < 0 ? -y * 2 - 1 : y * 2, bits);
  }
  void layer(List<int> v3, int x, int y) {
    extended(14); point(x, y); put(v3[2] >> 4, 4); compact(v3.length - 3);
    for (final byte in v3.skip(3)) { put(byte, 8); }
  }
  List<int> finish() => List<int>.of(_output);
}

// rawGlobal boundsBlock, 2x2: all scan forms are legal for this container.
Uint8List _raw(int profile, int scan, bool transparent, {bool implicit = false}) {
  final b = _Bits();
  final colorBits = (_sizes[profile] - 1).bitLength;
  b.put(0, 2); b.put(1, 6); b.put(0x40, 8);
  if (transparent) { b.put(0, colorBits); }
  if (!implicit) { b.put(0, colorBits); } // Otherwise canonical white is implicit.
  for (final value in [0, 0, 1, 1]) { b.put(value, 8); }
  for (final pixel in [0, 1, 0, 1]) { b.put(pixel, colorBits); }
  return Uint8List.fromList([0x13, 0, profile | (scan << 4) | (transparent ? 0x80 : 0) | (implicit ? 0x40 : 0), ...b.finish()]);
}

int _ref(PaletteProfile profile, int color) => profile.isDynamic
    ? MCOImageDynamicPalette.profileColorIdForGlobalIndex(profile, color)!
    : color;

void _checkV3(Uint8List input, int profile, int width, int height, List<int> pixels, int? transparent) {
  final image = MCOImageV3Codec().decodeAppPayloadWithoutSender(input);
  expect(image.paletteProfile, PaletteProfile.values[profile]);
  expect(image.width, width); expect(image.height, height);
  expect(image.pixels.map((value) => _ref(image.paletteProfile, value)).toList(), pixels);
  expect(image.transparentColor == null ? null : _ref(image.paletteProfile, image.transparentColor!), transparent);
}

Uint8List _wire(int profile, int nonce, void Function(_Bits, int) emit, {int mode = 1}) {
  final c = (_sizes[profile] - 1).bitLength;
  final b = _Bits();
  b.put(mode, 2); b.put(profile, 4); b.put(0, 2); b.put(7, 6); b.put(1, 1); b.put(0, 1);
  b.put(1, 4); b.put(1, 1); b.put(0, c);
  b.put(2, 4); b.put(1, 1); b.put(1, c);
  b.put(3, 4); b.put(1, 3); // outer style fill=0, stroke=1, width=2
  emit(b, c); b.put(0, 4);
  return Uint8List.fromList([0x14, nonce, ...b.finish()]);
}

String _raster(int x, int y, int width, int height, List<int> pixels, int? transparent) =>
    'R:$x:$y:$width:$height:${transparent ?? -1}:${pixels.join(',')}';
String _dot(int x, int y, {int stroke = 1}) => 'F:0:0:$stroke:2:0:0:$x,$y';

class _Program {
  final String name;
  final void Function(_Bits, int) emit;
  final List<String> expected;
  _Program(this.name, this.emit, this.expected);
}

List<_Program> _programs(int profile, Uint8List palette, int width, int height) {
  final raw = _raw(profile, 0, false);
  const pixels = [0, 1, 0, 1];
  final r = _raster(3, 3, 2, 2, pixels, null);
  return [
    for (var scan = 0; scan < 4; scan++)
      for (final transparent in [false, true])
        for (final implicit in [false, true])
          _Program('raw-s$scan-t$transparent-i$implicit', (b, c) {
            b.layer(_raw(profile, scan, transparent, implicit: implicit), 1, 2);
          }, [_raster(1, 2, 2, 2, const [[0, 1, 0, 1], [0, 0, 1, 1], [0, 1, 1, 0], [0, 1, 1, 0]][scan], transparent ? 0 : null)]),
    _Program('all-profile-colors', (b, c) { b.layer(palette, 0, 0); },
      [_raster(0, 0, width, height, List<int>.generate(_sizes[profile], (index) => index), null)]),
    for (final origin in [-1, 8])
      _Program('overscan-$origin', (b, c) { b.layer(raw, origin, origin); },
        [_raster(origin, origin, 2, 2, pixels, null)]),
    _Program('short-history', (b, c) {
      b.dot(1, 1); b.layer(raw, 3, 3); b.put(14, 4); b.put(0, 2); b.delta(1, 0);
    }, [_dot(1, 1), r, _dot(2, 1)]),
    _Program('long-history', (b, c) {
      b.dot(1, 1); b.layer(raw, 3, 3); b.put(12, 4); b.delta(1, 1, bits: 5);
    }, [_dot(1, 1), r, _dot(2, 2)]),
    _Program('back-history', (b, c) {
      b.dot(1, 1); b.put(5, 4); b.point(2, 2); b.point(3, 2); b.layer(raw, 3, 3);
      b.extended(9); b.put(1, 3); b.put(1, 1); b.put(0, 2); b.delta(1, 1);
    }, [_dot(1, 1), 'F:1:0:1:2:0:0:2,2;3,2', r, _dot(2, 2)]),
    _Program('color-run-history', (b, c) {
      b.dot(1, 1); b.layer(raw, 3, 3);
      b.extended(12); b.put(1, 1); b.put(1, 1); b.put(0, 2); b.delta(0, 1);
      b.compact(0); b.put(1, 1); b.put(1, 1); b.put(0, c); b.dot(2, 4);
    }, [_dot(1, 1), r, _dot(1, 2), _dot(1, 3, stroke: 0), _dot(2, 4, stroke: 0)]),
    _Program('paint-order', (b, c) { b.layer(raw, 0, 0); b.dot(2, 2); b.layer(raw, 3, 3); },
      [_raster(0, 0, 2, 2, pixels, null), _dot(2, 2), r]),
    _Program('group-history', (b, c) {
      b.layer(raw, 0, 0); b.extended(13); b.compact(0); b.dot(1, 1);
      b.layer(raw, 3, 3); b.put(14, 4); b.put(0, 2); b.delta(1, 0);
    }, [_raster(0, 0, 2, 2, pixels, null), 'G:0:1:2:1', _dot(1, 1), 'E', r, 'G:0:1:2:1', _dot(2, 1), 'E']),
  ];
}

String _snapshot(DecodedMCOImageV4 packet) {
  final d = packet.document;
  int local(int? value) => value == null ? -1 : _ref(d.paletteProfile, d.palette[value]);
  String style(MCOImageV4Style s) => '${local(s.fillColor)}:${local(s.strokeColor)}:${s.strokeWidth}';
  final out = StringBuffer()
    ..writeln('H:${d.mode.index}:${d.paletteProfile.index}:${d.width}:${d.height}:${packet.nonce}:${packet.canonicalDocument.length}:${local(d.backgroundColor)}');
  void figure(MCOImageV4Figure f) {
    if (f is MCOImageV4RasterLayer) {
      expect(f.style.fillColor, isNull); expect(f.style.strokeColor, isNull); expect(f.style.strokeWidth, 1);
      out.writeln(_raster(f.x, f.y, f.width, f.height,
        f.pixels.map((value) => _ref(d.paletteProfile, value)).toList(),
        f.transparentColor == null ? null : _ref(d.paletteProfile, f.transparentColor!)));
    } else if (f is MCOImageV4Group) {
      out.writeln('G:${style(f.style)}:${f.figures.length}');
      for (final child in f.figures) { figure(child); }
      out.writeln('E');
    } else if (f is MCOImageV4Dot) {
      out.writeln('F:0:${style(f.style)}:0:0:${f.point.x},${f.point.y}');
    } else if (f is MCOImageV4Line) {
      out.writeln('F:1:${style(f.style)}:0:0:${f.start.x},${f.start.y};${f.end.x},${f.end.y}');
    } else { throw StateError('Unexpected vector/text figure in raster corpus'); }
  }
  for (final f in d.figures) { figure(f); }
  out.writeln('T:-:-1');
  return out.toString();
}

void main() {
  test('raster failures are rejected by unchanged Dart', () {
    final raw = _raw(0, 0, false);
    final cases = <String, Uint8List>{
      'mixed without raster': _wire(0, 0, (b, c) { b.dot(1, 1); }),
      'vector raster': _wire(0, 0, (b, c) { b.layer(raw, 0, 0); }, mode: 0),
      'group raster': _wire(0, 0, (b, c) { b.extended(13); b.compact(0); b.layer(raw, 0, 0); }),
      for (final repeat in [12, 14])
        'no history op$repeat': _wire(0, 0, (b, c) {
          b.layer(raw, 0, 0); b.put(repeat, 4);
          if (repeat == 14) { b.put(0, 2); }
          b.delta(0, 0, bits: repeat == 14 ? 3 : 5);
        }),
      'no history back': _wire(0, 0, (b, c) { b.layer(raw, 0, 0); b.extended(9); b.put(1, 3); }),
      'no history color': _wire(0, 0, (b, c) { b.layer(raw, 0, 0); b.extended(12); }),
      for (final length in [0, 1])
        'short payload $length': _wire(0, 0, (b, c) {
          b.extended(14); b.point(0, 0); b.put(0, 4); b.compact(length);
          if (length == 1) { b.put(0, 8); }
        }),
      'v3 trailing byte': _wire(0, 0, (b, c) { b.layer([...raw, 0], 0, 0); }),
      'v3 padding': _wire(0, 0, (b, c) {
        final bad = Uint8List.fromList(raw); bad[bad.length - 1] |= 128; b.layer(bad, 0, 0);
      }),
      'invalid origin': _wire(0, 0, (b, c) { b.layer(raw, 9, 0); }),
      'truncated layer': _wire(0, 0, (b, c) { b.extended(14); b.point(0, 0); b.put(0, 4); b.compact(10000); }),
      'noncanonical length': _wire(0, 0, (b, c) {
        b.extended(14); b.point(0, 0); b.put(0, 4); b.put(7, 3); b.put(2, 8);
      }),
    };
    for (final entry in cases.entries) {
      expect(() => const MCOImageV4Codec().decodeBody(Uint8List.sublistView(entry.value, 1)),
        throwsA(isA<MCOImageCodecException>()), reason: entry.key);
    }
  });
  test('capture v4 raster structures from unchanged Dart', () {
    final seed = jsonDecode(File('../MCOimg-Windows-shell-extension/tests/fixtures/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final sources = ['lib/helpers/mcoimg_v3_codec.dart', 'lib/helpers/mcoimg_v4_codec.dart', 'lib/helpers/mcoimg_v4_model.dart',
      'lib/helpers/mcoimg_palette.dart', 'lib/helpers/mcoimg_dynamic_palettes.dart', 'lib/helpers/mcoimg_types.dart'];
    final digests = {for (final path in sources) path: sha256.convert(File(path).readAsBytesSync()).toString()};
    for (final entry in digests.entries) {
      expect(entry.value, (seed['sources'] as Map)[entry.key], reason: 'Source differs from frozen seed: ${entry.key}');
    }
    const paletteRoot = '../MCOimg-Windows-shell-extension/tests/fixtures/palettes';
    final paletteManifest = jsonDecode(File('$paletteRoot/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final records = BytesBuilder(copy: false);
    void integer(int value, int bytes) {
      final data = ByteData(bytes);
      if (bytes == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      records.add(data.buffer.asUint8List());
    }
    final paletteInputs = <String, String>{};
    var count = 0;
    for (var profile = 0; profile < 16; profile++) {
      final entry = (paletteManifest['fixtures'] as List).cast<Map<String, dynamic>>().singleWhere((value) => value['profile'] == profile);
      final path = '$paletteRoot/${entry['input']}';
      final palette = File(path).readAsBytesSync();
      final digest = sha256.convert(palette).toString();
      expect(digest, entry['inputSha256']); paletteInputs[path] = digest;
      final width = entry['width'] as int, height = entry['height'] as int;
      _checkV3(palette, profile, width, height, List<int>.generate(_sizes[profile], (i) => i), null);
      for (var scan = 0; scan < 4; scan++) {
        for (final transparent in [false, true]) {
          for (final implicit in [false, true]) {
            _checkV3(_raw(profile, scan, transparent, implicit: implicit), profile, 2, 2,
              const [[0, 1, 0, 1], [0, 0, 1, 1], [0, 1, 1, 0], [0, 1, 1, 0]][scan], transparent ? 0 : null);
          }
        }
      }
      final programs = _programs(profile, palette, width, height);
      expect(programs.length, 25);
      expect(programs.map((program) => program.name).toSet().length, programs.length);
      for (var index = 0; index < programs.length; index++) {
        final program = programs[index];
        final nonce = (profile * programs.length + index) & 255;
        final input = _wire(profile, nonce, program.emit);
        final decoded = const MCOImageV4Codec().decodeBody(Uint8List.sublistView(input, 1));
        expect(decoded.document.mode, MCOImageV4Mode.mixed);
        expect(decoded.document.paletteProfile, PaletteProfile.values[profile]);
        expect(decoded.document.width, 8); expect(decoded.document.height, 8); expect(decoded.nonce, nonce);
        expect(decoded.targetName, isNull); expect(decoded.replyTimestamp, isNull);
        final normalized = _snapshot(decoded);
        expect(normalized.split('\n').where((line) => line.isNotEmpty && !line.startsWith('H:') && !line.startsWith('T:')).toList(),
          program.expected, reason: 'p$profile-${program.name}');
        final name = utf8.encode('p$profile-${program.name}'), snapshot = utf8.encode(normalized);
        integer(name.length, 2); records.add(name); integer(input.length, 4); records.add(input);
        integer(snapshot.length, 4); records.add(snapshot); count++;
      }
    }
    final output = BytesBuilder(copy: false)..add(ascii.encode('MCOV4R01'));
    final size = ByteData(4)..setUint32(0, count, Endian.little);
    output.add(size.buffer.asUint8List()); output.add(records.takeBytes());
    final bytes = output.takeBytes();
    const script = 'test/tools/export_mcoimg_shell_v4_raster_test.dart';
    final manifest = const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': count, 'binarySha256': sha256.convert(bytes).toString(),
      'sources': {...digests, script: sha256.convert(File(script).readAsBytesSync()).toString()},
      'paletteInputs': paletteInputs, 'coverageComplete': false,
      'scope': 'mixed layers, all profile colors, all v3 header high nibbles (bounds/scans/transparency/implicit white), order, overscan and vector-only history; structures, not rendered RGBA',
      'remaining': ['MCOtxt', 'native rendering', 'full malformed/resource-limit audit'],
    });
    final destination = Directory('../MCOimg-Windows-shell-extension/tests/fixtures/v4-raster');
    if (destination.existsSync()) {
      expect(File('${destination.path}/cases.bin').readAsBytesSync(), bytes, reason: 'Existing raster corpus is immutable');
      expect(File('${destination.path}/manifest.json').readAsStringSync(), manifest);
    } else {
      destination.parent.createSync(recursive: true);
      final stage = Directory('${destination.parent.path}/.staging-v4-raster-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(bytes, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
      stage.renameSync(destination.path);
    }
    // ignore: avoid_print
    print('Captured $count raster structure cases; native rendering is not validated.');
  }, skip: !_enabled);
}
