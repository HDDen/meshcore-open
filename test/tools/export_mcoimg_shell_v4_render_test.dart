import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/widgets/mco_image_v4_view.dart';

const _enabled = bool.fromEnvironment('MCOIMG_SHELL_V4_RENDER');

class _Corpus {
  final Uint8List bytes;
  var offset = 0;
  _Corpus(this.bytes);
  Uint8List take(int length) {
    if (length < 0 || length > bytes.length - offset) { throw StateError('Truncated accepted command corpus'); }
    final result = Uint8List.sublistView(bytes, offset, offset + length);
    offset += length;
    return result;
  }
  int integer(int count) {
    final data = ByteData.sublistView(take(count));
    return count == 2 ? data.getUint16(0, Endian.little) : data.getUint32(0, Endian.little);
  }
}

bool _hasText(MCOImageV4Figure figure) => figure is MCOImageV4Text ||
    (figure is MCOImageV4Group && figure.figures.any(_hasText));

Future<Uint8List> _rgba(MCOImageV4Document document) async {
  expect(document.figures.any(_hasText), isFalse, reason: 'Glyph pixels are outside this baseline');
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  MCOImageV4Painter(document, antiAlias: false, showGrid: false).paint(
    canvas, ui.Size(document.width.toDouble(), document.height.toDouble()));
  final picture = recorder.endRecording();
  ui.Image? image;
  try {
    image = await picture.toImage(document.width, document.height);
    final data = await image.toByteData(format: ui.ImageByteFormat.rawStraightRgba);
    if (data == null) { throw StateError('No Dart renderer pixels'); }
    final result = Uint8List.fromList(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
    for (var i = 0; i < result.length; i += 4) {
      if (result[i + 3] == 0) { result[i] = result[i + 1] = result[i + 2] = 0; }
    }
    return result;
  } finally { image?.dispose(); picture.dispose(); }
}

class _CompositorCase {
  final String name;
  final MCOImageV4Document document;
  final List<int?> expectedRefs;
  _CompositorCase(this.name, this.document, this.expectedRefs);
}
List<_CompositorCase> _compositorCases(PaletteProfile profile) {
  final palette = profile.isDynamic ? MCOImageDynamicPalette.indicesFor(profile).take(2).toList() : [0, 1];
  MCOImageV4RasterLayer layer(List<int> refs, {int x = 0, int y = 0, int? transparent}) => MCOImageV4RasterLayer(
    x: x, y: y, width: 2, height: 2, pixels: refs.map((ref) => palette[ref]).toList(),
    transparentColor: transparent == null ? null : palette[transparent]);
  _CompositorCase item(String name, List<MCOImageV4Figure> figures, List<int?> expected, {int? background}) =>
      _CompositorCase(name, MCOImageV4Document(mode: figures.isEmpty ? MCOImageV4Mode.vector : MCOImageV4Mode.mixed,
        width: 2, height: 2, paletteProfile: profile, palette: palette, backgroundColor: background, figures: figures), expected);
  const pattern = [0, 1, 1, 0];
  return [
    item('transparent-empty', [], [null, null, null, null]),
    item('background-zero', [], [0, 0, 0, 0], background: 0),
    item('background-one', [], [1, 1, 1, 1], background: 1),
    item('transparent-layer', [layer(pattern, transparent: 0)], [null, 1, 1, null]),
    item('layer-on-background', [layer(pattern, transparent: 0)], pattern, background: 0),
    item('overlap', [layer([1, 1, 1, 1]), layer(pattern, transparent: 1)], pattern),
    item('reverse-overlap', [layer(pattern, transparent: 1), layer([1, 1, 1, 1])], [1, 1, 1, 1]),
    item('clip-negative', [layer(pattern, x: -1, y: -1)], [0, null, null, null]),
    item('clip-positive', [layer(pattern, x: 1, y: 1)], [null, null, null, 0]),
  ];
}
Uint8List _expected(PaletteProfile profile, List<int?> refs) {
  final colors = MCOImagePalette.colorsFor(profile);
  final result = Uint8List(refs.length * 4);
  for (var i = 0; i < refs.length; i++) {
    final ref = refs[i];
    if (ref == null) { continue; }
    final argb = colors[ref].toARGB32();
    result[i * 4] = (argb >> 16) & 255; result[i * 4 + 1] = (argb >> 8) & 255;
    result[i * 4 + 2] = argb & 255; result[i * 4 + 3] = (argb >> 24) & 255;
  }
  return result;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('capture non-text v4 pixels from unchanged Dart renderer', () async {
    const root = '../MCOimg-Windows-shell-extension/tests/fixtures';
    final seed = jsonDecode(File('$root/reference/manifest.json').readAsStringSync()) as Map<String, dynamic>;
    final sources = ['lib/helpers/mcoimg_v4_codec.dart', 'lib/helpers/mcoimg_v4_model.dart', 'lib/helpers/mcoimg_v3_codec.dart',
      'lib/helpers/mcoimg_palette.dart', 'lib/helpers/mcoimg_dynamic_palettes.dart', 'lib/helpers/mcoimg_types.dart',
      'lib/widgets/mco_image_v4_view.dart'];
    final digests = {for (final path in sources) path: sha256.convert(File(path).readAsBytesSync()).toString()};
    for (final entry in digests.entries) {
      expect(entry.value, (seed['sources'] as Map)[entry.key], reason: 'Source differs from frozen seed: ${entry.key}');
    }
    const codec = MCOImageV4Codec();
    // Verify the renderer still agrees with the original seed before new capture.
    var checkedSeed = 0;
    for (final value in seed['fixtures'] as List) {
      final row = value as Map<String, dynamic>;
      if (row['version'] != 4 || row['nonNormativeTextGlyphs'] == true) { continue; }
      final input = File('$root/reference/${row['input']}').readAsBytesSync();
      final expected = File('$root/reference/${row['rgba']}').readAsBytesSync();
      expect(sha256.convert(input).toString(), row['inputSha256']);
      expect(sha256.convert(expected).toString(), row['rgbaSha256']);
      final document = codec.decodeBody(Uint8List.sublistView(input, 1)).document;
      expect(await _rgba(document), expected, reason: 'Original seed renderer changed: ${row['name']}');
      checkedSeed++;
    }
    expect(checkedSeed, 34);
    final records = BytesBuilder(copy: false);
    void integer(int value, int bytes) {
      final data = ByteData(bytes);
      if (bytes == 2) { data.setUint16(0, value, Endian.little); }
      else { data.setUint32(0, value, Endian.little); }
      records.add(data.buffer.asUint8List());
    }
    final counts = <String, int>{}, inputDigests = <String, String>{};
    var count = 0;
    void record(String name, Uint8List input, MCOImageV4Document document, Uint8List pixels) {
      final label = utf8.encode(name);
      expect(pixels.length, document.width * document.height * 4);
      integer(label.length, 2); records.add(label); integer(input.length, 4); records.add(input);
      integer(document.width, 2); integer(document.height, 2); integer(pixels.length, 4); records.add(pixels); count++;
    }
    const corpora = {'v4-commands': ('MCOV4C01', 272), 'v4-extended': ('MCOV4E01', 1360),
      'v4-groups': ('MCOV4G01', 192), 'v4-raster': ('MCOV4R01', 400)};
    for (final entry in corpora.entries) {
      final file = File('$root/${entry.key}/cases.bin');
      final bytes = file.readAsBytesSync();
      expect(bytes.length, inInclusiveRange(12, 64 * 1024 * 1024));
      final manifest = jsonDecode(File('$root/${entry.key}/manifest.json').readAsStringSync()) as Map<String, dynamic>;
      final digest = sha256.convert(bytes).toString();
      expect(digest, manifest['binarySha256']); inputDigests[file.path.replaceAll('\\', '/')] = digest;
      final corpus = _Corpus(bytes);
      expect(ascii.decode(corpus.take(8)), entry.value.$1);
      final cases = corpus.integer(4);
      expect(cases, entry.value.$2); expect(cases, manifest['cases']);
      for (var index = 0; index < cases; index++) {
        final name = utf8.decode(corpus.take(corpus.integer(2)));
        final length = corpus.integer(4); expect(length, inInclusiveRange(3, 1048576));
        final input = corpus.take(length);
        final snapshotLength = corpus.integer(4); expect(snapshotLength, inInclusiveRange(1, 1048576));
        corpus.take(snapshotLength); // Structural expectations remain in the accepted source corpus.
        final document = codec.decodeBody(Uint8List.sublistView(input, 1)).document;
        record('${entry.key}/$name', input, document, await _rgba(document));
      }
      expect(corpus.offset, bytes.length); counts[entry.key] = cases;
    }
    var compositors = 0;
    for (final profile in PaletteProfile.values) {
      for (final sample in _compositorCases(profile)) {
        final encoded = codec.encode(sample.document, nonce: 0);
        final input = Uint8List.fromList([0x14, ...encoded.body]);
        final document = codec.decodeBody(encoded.body).document;
        final pixels = await _rgba(document);
        expect(pixels, _expected(profile, sample.expectedRefs), reason: 'p${profile.index}-${sample.name}');
        record('compositor/p${profile.index}-${sample.name}', input, document, pixels); compositors++;
      }
    }
    expect(compositors, 144); counts['compositor'] = compositors; expect(count, 2368);
    final output = BytesBuilder(copy: false)..add(ascii.encode('MCOV4P01'));
    final size = ByteData(4)..setUint32(0, count, Endian.little);
    output.add(size.buffer.asUint8List()); output.add(records.takeBytes());
    final bytes = output.takeBytes();
    const script = 'test/tools/export_mcoimg_shell_v4_render_test.dart';
    final manifest = const JsonEncoder.withIndent('  ').convert({
      'schema': 1, 'cases': count, 'counts': counts, 'binarySha256': sha256.convert(bytes).toString(),
      'sources': {...digests, script: sha256.convert(File(script).readAsBytesSync()).toString()},
      'inputCorpora': inputDigests, 'originalSeedComparisons': checkedSeed,
      'renderer': 'Dart native canvas size, no AA/grid/selection, straight RGBA, alpha=0 RGB=0',
      'coverageComplete': false, 'scope': 'accepted non-text command corpora plus independent background/transparency/layer-order/clipping cases',
      'remaining': ['text glyph rendering', 'complete vector pixel coverage', 'native rendering'],
    });
    final destination = Directory('$root/v4-render');
    if (destination.existsSync()) {
      expect(File('${destination.path}/cases.bin').readAsBytesSync(), bytes, reason: 'Existing pixel corpus is immutable');
      expect(File('${destination.path}/manifest.json').readAsStringSync(), manifest);
    } else {
      final stage = Directory('$root/.staging-v4-render-${DateTime.now().microsecondsSinceEpoch}')..createSync();
      File('${stage.path}/cases.bin').writeAsBytesSync(bytes, flush: true);
      File('${stage.path}/manifest.json').writeAsStringSync(manifest, flush: true);
      stage.renameSync(destination.path);
    }
    // ignore: avoid_print
    print('Captured $count non-text v4 RGBA cases; native rendering remains unvalidated.');
  }, skip: !_enabled, timeout: const Timeout(Duration(minutes: 10)));
}
