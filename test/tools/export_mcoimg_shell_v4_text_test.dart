import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/MCOtxt/mcotxt.dart' as mct;
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_TEXT');
const _sizes = [2, 4, 8, 16, 32, 64, 16, 32, 8, 8, 16, 32, 64, 128, 256, 512];

class _Text {
  final String name, text;
  final Uint8List data;
  final int bits;
  final String mode;
  _Text(this.name, this.text, this.data, this.bits, this.mode);
}

_Text _raw(String name, String input, {int generation = 0, String? expected}) {
  final b = mct.BitWriter();
  b.writeBits(1, 3);
  if (generation < 7) { b.writeBits(generation, 3); }
  else { b.writeBits(7, 3); b.writeBits(generation - 7, 8); }
  b.writeBits(7, 3); b.writeBits(1, 3); b.writeBits(0, 4);
  for (final byte in utf8.encode(input)) { b.writeBits(byte, 8); }
  return _Text(name, expected ?? input, b.toBytes(), b.bitLength, 'literalRawUtf8');
}

List<_Text> _samples() {
  const phrases = [
    'Hello world! This is a message. TEST 123, hello again. ',
    'Привет, мир! Это сообщение. ТЕСТ 123, снова привет. ',
    'Bonjour le monde ! Ceci est un message. ÉTÉ 123, déjà vu. ',
    'Hallo Welt! Das ist eine Nachricht. GRÜSSE 123, für alle. ',
    'Ciao mondo! Questo è un messaggio. CITTÀ 123, perché sì. ',
    'Привіт, світе! Це повідомлення. ТЕСТ 123, їжак і ґанок. ',
    'Прывітанне, свет! Гэта паведамленне. ТЭСТ 123, яшчэ раз. ',
  ];
  final result = <_Text>[];
  for (final language in mct.MCOtxtLanguageId.values) {
    final text = phrases[language.index] * 2;
    final encoded = mct.MCOtxtCodec.encode(text, options: mct.MCOtxtEncodeOptions(
      languageA: language, languageB: language == mct.MCOtxtLanguageId.en ? mct.MCOtxtLanguageId.ru : mct.MCOtxtLanguageId.en,
      modelGeneration: 0, collectStats: false));
    expect(encoded.decodedText, text, reason: language.name);
    result.add(_Text('model-${language.name}', text, encoded.data, encoded.bitLength, encoded.encodingMode.name));
  }
  expect(result.any((value) => value.mode == 'mcotxt'), isTrue);
  result.addAll([
    _raw('raw-empty', ''), _raw('raw-ascii', 'Hi'),
    _raw('raw-cyrillic', 'Привет\nMeshCore'), _raw('raw-emoji', '🙂🧪'),
    _raw('raw-cjk', '汉字'), _raw('raw-combining', 'e\u0301'),
    _raw('raw-bom', '\uFEFFHello', expected: 'Hello'), _raw('raw-nul-crlf', 'A\u0000B\r\nC'),
    _raw('raw-generation-7', 'Future text', generation: 7),
    _raw('raw-generation-262', 'Future text', generation: 262),
  ]);
  for (final value in result) {
    expect(mct.MCOtxtCodec.decode(value.data, bitLength: value.bits).text, value.text, reason: value.name);
  }
  return result;
}

// Test-only wire assembly: v4 is LSB first; embedded MCOtxt is MSB first.
class _Bits {
  final _output = <int>[];
  var _used = 0;
  void put(int value, int bits) {
    if (bits < 0 || bits > 32 || value < 0 || value >= (1 << bits)) { throw StateError('Invalid text fixture field'); }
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
      do { final next = value >> 7; put((value & 127) | (next == 0 ? 0 : 128), 8); value = next; } while (value != 0);
    }
  }
  void point(int x, int y) { put(x + 3, 5); put(y + 2, 4); } // canvas 20x10
  void ext(int code) { put(15, 4); put(code, 4); }
  void text(_Text value, {int x = 1, int y = 2, int mask = 0, int width = 4, int font = 6, int align = 2}) {
    ext(15); put(0, 4); point(x, y); put(mask, 3);
    if ((mask & 1) != 0) { put(width - 1, 5); }
    if ((mask & 2) != 0) { put(align, 2); }
    if ((mask & 4) != 0) { put(font - 1, 5); }
    compact(value.bits);
    for (var i = 0; i < value.bits; i++) { put((value.data[i >> 3] >> (7 - (i & 7))) & 1, 1); }
  }
  void repeat() { put(14, 4); put(0, 2); put(2, 3); put(0, 3); } // +1,0
  void layer() { ext(14); point(0, 0); put(4, 4); compact(2); put(0, 8); put(0xc0, 8); } // implicit solid white, every profile
  List<int> finish() => List<int>.of(_output);
}

String _hex(String text) => utf8.encode(text).map((b) => b.toRadixString(16).padLeft(2, '0')).join();
String _x(_Text value, {int x = 1, int y = 2, int? width, int font = 2, int align = 0}) =>
    'X:0:1:2:$x:$y:${width ?? -1}:$font:$align:${_hex(value.text)}';

class _Program {
  final String name;
  final void Function(_Bits) emit;
  final List<String> expected;
  final bool mixed;
  _Program(this.name, this.emit, this.expected, {this.mixed = false});
}
List<_Program> _programs(List<_Text> samples) {
  final value = samples.singleWhere((s) => s.name == 'raw-ascii');
  return [
    for (var mask = 0; mask <= 7; mask++)
      _Program('mask-$mask', (b) { b.text(value, mask: mask); },
        [_x(value, width: (mask & 1) != 0 ? 4 : null, font: (mask & 4) != 0 ? 6 : 2, align: (mask & 2) != 0 ? 2 : 0)]),
    _Program('sticky-fields', (b) {
      b.text(value, mask: 7); b.text(value, x: 2, y: 3); b.text(value, x: 3, y: 4, mask: 2, align: 1);
    }, [_x(value, width: 4, font: 6, align: 2), _x(value, x: 2, y: 3, font: 6, align: 2), _x(value, x: 3, y: 4, font: 6, align: 1)]),
    _Program('group-state', (b) {
      b.text(value, mask: 6, font: 5, align: 1); b.ext(13); b.compact(0);
      b.text(value, x: 2, y: 3, mask: 6, font: 3, align: 2); b.text(value, x: 3, y: 4);
    }, [_x(value, font: 5, align: 1), 'G:0:1:2:1', _x(value, x: 2, y: 3, font: 3, align: 2), 'E', _x(value, x: 3, y: 4, font: 5, align: 1)]),
    _Program('repeat-state', (b) {
      b.text(value, mask: 6, font: 5, align: 2); b.text(value, x: 2, y: 3, mask: 6, font: 3, align: 0);
      b.ext(9); b.put(1, 3); b.put(1, 1); b.put(0, 2); b.put(2, 3); b.put(2, 3);
      b.text(value, x: 4, y: 4);
    }, [_x(value, font: 5, align: 2), _x(value, x: 2, y: 3, font: 3), _x(value, x: 2, y: 3, font: 5, align: 2), _x(value, x: 4, y: 4, font: 3)]),
    _Program('mixed-text-history', (b) { b.text(value); b.layer(); b.repeat(); },
      [_x(value), 'R:0:0:1:1:-1:0', _x(value, x: 2)], mixed: true),
    for (final sample in samples) _Program(sample.name, (b) { b.text(sample); }, [_x(sample)]),
  ];
}

Uint8List _wire(int profile, int nonce, void Function(_Bits) emit, {bool mixed = false}) {
  final c = (_sizes[profile] - 1).bitLength;
  final b = _Bits();
  b.put(mixed ? 1 : 0, 2); b.put(profile, 4); b.put(1, 2); b.put(19, 5); b.put(9, 5);
  b.put(1, 1); b.put(0, 1); // transparent background
  b.put(1, 4); b.put(1, 1); b.put(0, c); b.put(2, 4); b.put(1, 1); b.put(1, c); b.put(3, 4); b.put(1, 5);
  emit(b); b.put(0, 4);
  return Uint8List.fromList([0x14, nonce, ...b.finish()]);
}

String _snapshot(DecodedMCOImageV4 packet) {
  final d = packet.document;
  int ref(int value) => d.paletteProfile.isDynamic
      ? MCOImageDynamicPalette.profileColorIdForGlobalIndex(d.paletteProfile, value)! : value;
  int local(int? value) => value == null ? -1 : ref(d.palette[value]);
  String style(MCOImageV4Style s) => '${local(s.fillColor)}:${local(s.strokeColor)}:${s.strokeWidth}';
  final out = StringBuffer()
    ..writeln('H:${d.mode.index}:${d.paletteProfile.index}:${d.width}:${d.height}:${packet.nonce}:${packet.canonicalDocument.length}:${local(d.backgroundColor)}');
  void figure(MCOImageV4Figure f) {
    if (f is MCOImageV4Text) {
      out.writeln('X:${style(f.style)}:${f.origin.x}:${f.origin.y}:${f.width ?? -1}:${f.fontSize}:${f.align.index}:${_hex(f.text)}');
    } else if (f is MCOImageV4Group) {
      out.writeln('G:${style(f.style)}:${f.figures.length}');
      for (final child in f.figures) { figure(child); }
      out.writeln('E');
    } else if (f is MCOImageV4RasterLayer) {
      out.writeln('R:${f.x}:${f.y}:${f.width}:${f.height}:${f.transparentColor == null ? -1 : ref(f.transparentColor!)}:${f.pixels.map(ref).join(',')}');
    } else { throw StateError('Unexpected vector figure in text corpus'); }
  }
  for (final f in d.figures) { figure(f); }
  out.writeln('T:-:-1');
  return out.toString();
}

void main() {
  test('text damage and unsupported streams remain distinct in Dart', () {
    final raw = _raw('hi', 'Hi');
    final damaged = <String, void Function(_Bits)>{
      'alignment': (b) { b.text(raw, mask: 2, align: 3); },
      'width': (b) { b.text(raw, mask: 1, width: 25); },
      'font': (b) { b.text(raw, mask: 4, font: 25); },
      'no header': (b) { b.text(_Text('empty-bits', '', Uint8List(0), 0, 'bad')); },
      'truncated bits': (b) { b.ext(15); b.put(0, 4); b.point(1, 2); b.put(0, 3); b.compact(10000); },
    };
    for (final entry in damaged.entries) {
      final input = _wire(0, 0, entry.value);
      expect(() => const MCOImageV4Codec().decodeBody(Uint8List.sublistView(input, 1)),
        throwsA(anyOf(isA<MCOImageInvalidPayloadException>(), isA<MCOImageInvalidInputException>())), reason: entry.key);
    }
    for (final value in [
      _Text('foreign-version', '', Uint8List.fromList([0x40, 0x70]), 12, 'unsupported'),
      _Text('foreign-model', '', Uint8List.fromList([0x24, 0x70]), 12, 'unsupported'),
    ]) {
      final input = _wire(0, 0, (b) { b.text(value); });
      expect(() => const MCOImageV4Codec().decodeBody(Uint8List.sublistView(input, 1)),
        throwsA(isA<MCOImageUnsupportedFormatException>()), reason: value.name);
    }
  });
  test('capture v4 text structures from unchanged Dart', () {
    final seed = jsonDecode(File('../MCOimg-Windows-shell-extension/tests/fixtures/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final sources = [
      'lib/helpers/mcoimg_v4_codec.dart', 'lib/helpers/mcoimg_v4_model.dart', 'lib/helpers/mcoimg_v3_codec.dart',
      'lib/helpers/mcoimg_palette.dart', 'lib/helpers/mcoimg_dynamic_palettes.dart', 'lib/helpers/mcoimg_types.dart',
      ...Directory('lib/MCOtxt').listSync(recursive: true).whereType<File>()
        .where((f) => f.path.endsWith('.dart')).map((f) => f.path.replaceAll('\\', '/')),
    ]..sort();
    final digests = {for (final path in sources) path: sha256.convert(File(path).readAsBytesSync()).toString()};
    for (final entry in digests.entries) {
      expect(entry.value, (seed['sources'] as Map)[entry.key], reason: 'Source differs from frozen seed: ${entry.key}');
    }
    final previous = mct.MCOtxtCodec.defaultLanguagePair;
    late final List<_Text> samples;
    try { mct.MCOtxtCodec.defaultLanguagePair = null; samples = _samples(); }
    finally { mct.MCOtxtCodec.defaultLanguagePair = previous; }
    final programs = _programs(samples);
    expect(programs.length, 29);
    expect(programs.map((program) => program.name).toSet().length, programs.length);
    final records = BytesBuilder(copy: false);
    void integer(int value, int bytes) {
      final data = ByteData(bytes);
      if (bytes == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      records.add(data.buffer.asUint8List());
    }
    var count = 0;
    for (var profile = 0; profile < 16; profile++) {
      for (var index = 0; index < programs.length; index++) {
        final program = programs[index];
        final nonce = (profile * programs.length + index) & 255;
        final input = _wire(profile, nonce, program.emit, mixed: program.mixed);
        final decoded = const MCOImageV4Codec().decodeBody(Uint8List.sublistView(input, 1));
        expect(decoded.document.width, 20); expect(decoded.document.height, 10);
        expect(decoded.document.paletteProfile, PaletteProfile.values[profile]);
        expect(decoded.document.mode, program.mixed ? MCOImageV4Mode.mixed : MCOImageV4Mode.vector);
        expect(decoded.nonce, nonce); expect(decoded.targetName, isNull); expect(decoded.replyTimestamp, isNull);
        final normalized = _snapshot(decoded);
        expect(normalized.split('\n').where((line) => line.isNotEmpty && !line.startsWith('H:') && !line.startsWith('T:')).toList(),
          program.expected, reason: 'p$profile-${program.name}');
        final name = utf8.encode('p$profile-${program.name}'), snapshot = utf8.encode(normalized);
        integer(name.length, 2); records.add(name); integer(input.length, 4); records.add(input);
        integer(snapshot.length, 4); records.add(snapshot); count++;
      }
    }
    final output = BytesBuilder(copy: false)..add(ascii.encode('MCOV4T01'));
    final size = ByteData(4)..setUint32(0, count, Endian.little);
    output.add(size.buffer.asUint8List()); output.add(records.takeBytes());
    final bytes = output.takeBytes();
    const script = 'test/tools/export_mcoimg_shell_v4_text_test.dart';
    final manifest = const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': count, 'binarySha256': sha256.convert(bytes).toString(),
      'sources': {...digests, script: sha256.convert(File(script).readAsBytesSync()).toString()},
      'textModes': {for (final sample in samples) sample.name: sample.mode},
      'coverageComplete': false, 'scope': 'text masks/sticky/group/repeat state, seven language candidates, literal RAW_UTF8 and escaped generations, all profiles, 20x10; structures, not glyph RGBA',
      'remaining': ['complete MCOtxt token/error branch corpus', 'native text decoding', 'native rendering', 'full malformed/resource-limit audit'],
    });
    final destination = Directory('../MCOimg-Windows-shell-extension/tests/fixtures/v4-text');
    if (destination.existsSync()) {
      expect(File('${destination.path}/cases.bin').readAsBytesSync(), bytes, reason: 'Existing text corpus is immutable');
      expect(File('${destination.path}/manifest.json').readAsStringSync(), manifest);
    } else {
      destination.parent.createSync(recursive: true);
      final stage = Directory('${destination.parent.path}/.staging-v4-text-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(bytes, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
      stage.renameSync(destination.path);
    }
    // ignore: avoid_print
    print('Captured $count text structure cases; native text/glyph rendering is not validated.');
  }, skip: !_enabled);
}
