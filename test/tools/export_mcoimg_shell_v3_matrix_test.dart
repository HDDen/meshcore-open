import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v3_codec.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V3_MATRIX');

// Test-only field assembly, independent of both native and Dart encoders.
class _Bits {
  final _bytes = <int>[];
  var _value = 0;
  var _used = 0;
  void put(int value, int bits) {
    if (bits < 0 || bits > 32 || value < 0 || value >= (1 << bits)) {
      throw StateError('Invalid matrix wire field $value/$bits');
    }
    for (var shift = 0; shift < bits; shift++) {
      _value |= ((value >> shift) & 1) << _used;
      if (++_used == 8) { _bytes.add(_value); _value = 0; _used = 0; }
    }
  }
  void compact(int value) {
    if (value <= 3) { put(0, 1); put(value, 2); }
    else if (value <= 19) { put(1, 1); put(0, 1); put(value - 4, 4); }
    else if (value <= 275) { put(1, 1); put(1, 1); put(0, 1); put(value - 20, 8); }
    else { put(7, 3); varUint(value); }
  }
  void varUint(int value) {
    do {
      final next = value >> 7;
      put((value & 127) | (next == 0 ? 0 : 128), 8);
      value = next;
    } while (value != 0);
  }
  void bounded(int value, int maximum) {
    if (value > maximum) throw StateError('Invalid matrix bound');
    if (maximum <= 7) { put(value, maximum.bitLength); }
    else { compact(value); }
  }
  List<int> finish() => [..._bytes, if (_used != 0) _value];
}

class _Form {
  final int container;
  final int flags;
  final bool hybrid;
  final bool overrideHeader;
  const _Form(this.container, {this.flags = 0, this.hybrid = false, this.overrideHeader = false});
  bool get common => (flags & 1) != 0;
  bool get delta => (flags & 2) != 0;
  bool get shared => (flags & 4) != 0;
  String get label => 'c$container-f$flags-h${hybrid ? 1 : 0}-o${overrideHeader ? 1 : 0}';
}

const _counts = [2, 4, 8, 16, 32, 64, 16, 32, 8, 8, 16, 32, 64, 128, 256, 512];
bool _compactHeader(int algorithm) => algorithm == 0 || algorithm == 1 || algorithm == 4;
bool _backgroundAlgorithm(int algorithm) => algorithm == 3 || algorithm == 4 || algorithm == 15;

void _palette(_Bits bits, int profile, List<int> refs) {
  bits.put(0, 1); // Flat palette prefix, including the first large-profile branch.
  bits.put(refs.length - 1, _counts[profile] <= 64 ? (_counts[profile] - 1).bitLength : 6);
  for (final ref in refs) { bits.put(ref, (_counts[profile] - 1).bitLength); }
}

List<int> _linear(int algorithm) => switch (algorithm) {
  3 || 15 => [1, 0, 0, 0],
  7 => [1, 1, 1, 1],
  _ => [0, 1, 0, 1],
};

void _body(_Bits bits, int profile, int algorithm, {required bool shared,
    required bool inherited, required bool implicit}) {
  final colorBits = (_counts[profile] - 1).bitLength;
  final sparse = algorithm == 3 || algorithm == 15;
  final direct = algorithm == 10 || algorithm == 12;
  final pixels = _linear(algorithm);
  if (_backgroundAlgorithm(algorithm) && !inherited && !implicit) { bits.put(0, colorBits); }
  if (algorithm == 0) {
    for (final pixel in pixels) { bits.put(pixel, colorBits); }
    return;
  }
  if (algorithm == 4) {
    bits.put(1, shared ? 1 : colorBits);
    for (final pixel in pixels) { bits.put(pixel, 1); }
    return;
  }
  if (!shared && !direct) { _palette(bits, profile, sparse ? [1] : [0, 1]); }
  final valueBits = direct ? colorBits : sparse && !shared ? 0 : 1;
  switch (algorithm) {
    case 1:
      for (final pixel in pixels) { bits.put(pixel, valueBits); }
      return;
    case 2 || 14:
      for (var i = 0; i < 4; i++) {
        bits.put(pixels[i], valueBits);
        if (algorithm == 14) { bits.varUint(1); } else { bits.bounded(0, 3 - i); }
      }
      return;
    case 3 || 15:
      if (algorithm == 15) { bits.varUint(1); bits.varUint(0); }
      else { bits.bounded(0, 3); bits.bounded(0, 3); }
      bits.put(shared ? 1 : 0, valueBits);
      if (algorithm == 15) { bits.varUint(1); } else { bits.bounded(0, 3); }
      return;
    case 5:
      bits.put(0, 1); bits.put(1, 1); bits.put(1, 1); // first row, repeat second
      return;
    case 6:
      bits.put(0, 1); bits.bounded(3, 3); // one full literal run
      for (final pixel in pixels) { bits.put(pixel, valueBits); }
      return;
    case 7:
      bits.put(1, 1); bits.put(1, 1); // solid quadtree leaf
      return;
    case 8 || 9 || 10:
      for (var plane = 0; plane < valueBits; plane++) {
        bits.put(0, 1); // raw plane (alternate plane forms have seed/literal tests)
        for (final pixel in pixels) { bits.put((pixel >> plane) & 1, 1); }
      }
      return;
    case 11 || 12 || 13:
      bits.put(0, 1); // explicit first row
      if (algorithm == 13) { bits.put(0, 1); } // no shift predictors
      bits.put(0, valueBits); bits.put(1, valueBits);
      bits.put(algorithm == 13 ? 0 : 1, algorithm == 13 ? 2 : 3); // raw second row
      bits.put(0, valueBits); bits.put(1, valueBits);
      return;
    default:
      throw StateError('Missing matrix body for $algorithm');
  }
}

void _geometry(_Bits bits, bool compact) {
  final width = compact ? 1 : 8;
  bits.put(0, width); bits.put(0, width); bits.put(1, width); bits.put(1, width);
}

void _regionHeader(_Bits bits, int algorithm, int scan) {
  bits.put(algorithm, 5);
  if (!_compactHeader(algorithm)) { bits.put(scan, 2); }
}

Uint8List _wire(int profile, int algorithm, int scan, _Form form, bool transparent, bool implicit) {
  final container = form.container;
  final rootScan = container <= 3 ? scan : 0;
  final colorBits = (_counts[profile] - 1).bitLength;
  final bits = _Bits();
  bits.put(0, 2); bits.put(1, 6); // canonical 2x2 dimensions
  bits.put((container << 5) | (container < 4 ? algorithm : 1), 8); // two regions
  if (transparent) { bits.put(0, colorBits); }
  if (container < 2) {
    _body(bits, profile, algorithm, shared: false, inherited: false, implicit: implicit);
  } else {
    if (!implicit) { bits.put(0, colorBits); }
    if (container < 4) {
      _geometry(bits, container == 3);
      _body(bits, profile, algorithm, shared: false, inherited: true, implicit: implicit);
    } else {
      if (container == 5) {
        bits.put(form.common ? 1 : 0, 1);
        bits.put(form.delta ? 1 : 0, 1);
        bits.put(form.shared ? 1 : 0, 1);
      }
      if (form.common) {
        if (form.hybrid) { bits.put(31, 5); }
        _regionHeader(bits, algorithm, scan);
      }
      if (form.shared) { _palette(bits, profile, [0, 1]); }
      for (var region = 0; region < 2; region++) {
        if (form.delta && region != 0) {
          for (var field = 0; field < 4; field++) { bits.compact(0); }
        } else { _geometry(bits, container == 5); }
        if (form.hybrid) { bits.put(form.overrideHeader ? 1 : 0, 1); }
        if (!form.common || form.overrideHeader) { _regionHeader(bits, algorithm, scan); }
        _body(bits, profile, algorithm, shared: form.shared, inherited: true, implicit: implicit);
      }
    }
  }
  return Uint8List.fromList([0x13, 0, profile | (rootScan << 4) |
    (transparent ? 0x80 : 0) | (implicit ? 0x40 : 0), ...bits.finish()]);
}

List<int> _rowMajor(List<int> linear, int scan) {
  final positions = const [[0, 1, 2, 3], [0, 2, 1, 3], [0, 1, 3, 2], [0, 2, 3, 1]][scan];
  final result = List<int>.filled(4, 0);
  for (var i = 0; i < 4; i++) { result[positions[i]] = linear[i]; }
  return result;
}

void main() {
  test('capture v3 cross-profile container algorithm scan matrix from unchanged Dart', () {
    const referenceSources = ['lib/helpers/mcoimg_v3_codec.dart', 'lib/helpers/mcoimg_palette.dart',
      'lib/helpers/mcoimg_dynamic_palettes.dart', 'lib/helpers/mcoimg_types.dart'];
    final seed = jsonDecode(File('../MCOimg-Windows-shell-extension/tests/fixtures/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final pinnedSources = seed['sources'] as Map<String, dynamic>;
    for (final path in referenceSources) {
      expect(sha256.convert(File(path).readAsBytesSync()).toString(), pinnedSources[path],
          reason: 'Source differs from the original approved seed: $path');
    }
    final forms = <_Form>[
      const _Form(0), const _Form(2), const _Form(3), const _Form(4),
      for (var flags = 0; flags < 8; flags++) _Form(5, flags: flags),
      for (final shared in [false, true])
        for (final overrideHeader in [false, true])
          _Form(5, flags: 3 | (shared ? 4 : 0), hybrid: true, overrideHeader: overrideHeader),
    ];
    final records = BytesBuilder(copy: false);
    final codec = MCOImageV3Codec();
    final covered = <String, Set<int>>{
      'profiles': <int>{}, 'algorithms': <int>{}, 'containers': <int>{}, 'scans': <int>{},
    };
    final counts = <String, int>{};
    var total = 0;
    void integer(int value, int bytes) {
      final data = ByteData(bytes);
      if (bytes == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      records.add(data.buffer.asUint8List());
    }
    for (var profile = 0; profile < 16; profile++) {
      final profileEnum = PaletteProfile.values[profile];
      final colors = MCOImagePalette.colorsFor(profileEnum);
      final globalIndices = profileEnum.isDynamic ? MCOImageDynamicPalette.indicesFor(profileEnum) : null;
      for (var algorithm = 0; algorithm < 16; algorithm++) {
        if ((algorithm == 10 || algorithm == 12) && profile < 6) { continue; }
        for (var scan = 0; scan < 4; scan++) {
          if (algorithm == 7 && scan != 0) { continue; }
          for (final template in forms) {
            final container = template.container == 0 && _compactHeader(algorithm) ? 1 : template.container;
            final form = _Form(container, flags: template.flags, hybrid: template.hybrid, overrideHeader: template.overrideHeader);
            if (_compactHeader(algorithm) && scan != 0 && container != 2) { continue; }
            if (form.shared && (algorithm == 0 || algorithm == 10 || algorithm == 12)) { continue; }
            for (final transparent in [false, true]) {
              for (final implicit in [false, true]) {
                if (implicit && container < 2 && !_backgroundAlgorithm(algorithm)) { continue; }
                final label = 'p$profile-a$algorithm-s$scan-${form.label}-t${transparent ? 1 : 0}-w${implicit ? 1 : 0}';
                final wire = _wire(profile, algorithm, scan, form, transparent, implicit);
                final expected = _rowMajor(_linear(algorithm), scan);
                final decoded = codec.decodeAppPayloadWithoutSender(wire);
                expect(decoded.width, 2, reason: label);
                expect(decoded.height, 2, reason: label);
                expect(decoded.paletteProfile, profileEnum, reason: label);
                expect(decoded.transparentColor, transparent ? (globalIndices?[0] ?? 0) : null, reason: label);
                expect(decoded.pixels, expected.map((ref) => globalIndices?[ref] ?? ref).toList(), reason: label);
                final rgba = <int>[];
                for (final ref in expected) {
                  final argb = transparent && ref == 0 ? 0 : colors[ref].toARGB32();
                  rgba.addAll([(argb >> 16) & 255, (argb >> 8) & 255, argb & 255, (argb >> 24) & 255]);
                }
                final name = utf8.encode(label);
                integer(name.length, 2); records.add(name);
                integer(wire.length, 4); records.add(wire);
                integer(2, 2); integer(2, 2); integer(rgba.length, 4); records.add(rgba);
                total++;
                covered['profiles']!.add(profile); covered['algorithms']!.add(algorithm);
                covered['containers']!.add(container); covered['scans']!.add(scan);
                counts['c$container'] = (counts['c$container'] ?? 0) + 1;
              }
            }
          }
        }
      }
    }
    expect(covered['profiles'], hasLength(16)); expect(covered['algorithms'], hasLength(16));
    expect(covered['containers'], hasLength(6)); expect(covered['scans'], hasLength(4));
    final binary = BytesBuilder(copy: false)..add(ascii.encode('MCOV3A01'));
    final countBytes = ByteData(4)..setUint32(0, total, Endian.little);
    binary.add(countBytes.buffer.asUint8List()); binary.add(records.takeBytes());
    final bytes = binary.takeBytes();
    final sourcePaths = [...referenceSources,
      'test/tools/export_mcoimg_shell_v3_matrix_test.dart'];
    final metadata = const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': total, 'binarySha256': sha256.convert(bytes).toString(),
      'sources': {for (final path in sourcePaths) path: sha256.convert(File(path).readAsBytesSync()).toString()},
      'counts': counts, 'coverageComplete': false,
      'scope': '2x2, two profile colors, all profiles/algorithm families/scans, block/bounds/regions, region header flags, transparency and implicit white where allowed',
      'remaining': ['nontrivial dimensions and palette cardinalities', 'all predictor/mask/plane body forms',
        'malformed branch corpus', 'solid containers use the existing seed/literal tests'],
    });
    final destination = Directory('../MCOimg-Windows-shell-extension/tests/fixtures/v3-matrix');
    if (destination.existsSync()) {
      expect(File('${destination.path}/cases.bin').readAsBytesSync(), bytes, reason: 'Existing matrix is immutable');
      expect(File('${destination.path}/manifest.json').readAsStringSync(), metadata, reason: 'Existing matrix metadata is immutable');
    } else {
      destination.parent.createSync(recursive: true);
      final stage = Directory('${destination.parent.path}/.staging-v3-matrix-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(bytes, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(metadata, flush: true);
      stage.renameSync(destination.path);
    }
    // ignore: avoid_print
    print('Validated and captured $total v3 matrix cases; existing seed/palette corpora preserved.');
  }, skip: !_enabled, timeout: const Timeout(Duration(minutes: 5)));
}
