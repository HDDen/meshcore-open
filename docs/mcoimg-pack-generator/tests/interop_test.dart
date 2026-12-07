import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mco_image_identity.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/models/mco_image_pack.dart';

void main() {
  test('browser pack is readable by independent app ZIP, metadata and v4 decoders', () {
    const base = 'docs/mcoimg-pack-generator/tests/generated';
    final fixture = File('$base/sample.mcoimg.pack');
    expect(fixture.existsSync(), isTrue,
      reason: 'First run node docs/mcoimg-pack-generator/tests/verify.mjs --write-fixture');
    final expected = jsonDecode(File('$base/expected.json').readAsStringSync()) as List;
    final archive = ZipDecoder().decodeBytes(fixture.readAsBytesSync(), verify: true);
    final info = archive.files.singleWhere((f) => f.name == 'info.json');
    final metadata = MCOImagePackMetadata.fromJson(
      jsonDecode(utf8.decode(info.content)) as Map<String, dynamic>, folderName: 'test');
    expect(metadata.id, 'test-pack');
    expect(metadata.preferredGalleryView, MCOImageGalleryView.classicFormats);
    expect(metadata.maxChatSize, 128);
    final template = File('docs/mcoimg-pack-generator/assets/sticker-template.mcoimg.bin').readAsBytesSync();
    final reference = const MCOImageV4Codec().decodeBody(Uint8List.sublistView(template, 1)).document;
    // Geometry from the owner's replacement template (primer_tekstivigi_stikera-5).
    final emojiLayer = reference.figures.whereType<MCOImageV4Text>().first;
    expect(emojiLayer.origin.x, 0);
    expect(emojiLayer.origin.y, 2);
    expect(emojiLayer.width, 16);
    expect(emojiLayer.fontSize, 3);
    for (var i = 0; i < expected.length; i++) {
      final folder = 'images/${(i + 1).toString().padLeft(3, '0')}';
      final file = archive.files.singleWhere((f) => f.name == '$folder/sticker.mcoimg.bin');
      final bytes = file.content;
      expect(bytes.first, 0x14);
      final hashFile = archive.files.singleWhere((f) => f.name == '$folder/sticker.md5');
      final hash = utf8.decode(hashFile.content);
      expect(hash, matches(RegExp(r'^[0-9a-f]{32}$')));
      expect(hash, MCOImageIdentity.hashFromBinaryPayload(bytes));
      final doc = const MCOImageV4Codec().decodeBody(Uint8List.sublistView(bytes, 1)).document;
      expect(doc.width, reference.width);
      expect(doc.height, reference.height);
      final figures = doc.figures.whereType<MCOImageV4Text>().toList();
      final originals = reference.figures.whereType<MCOImageV4Text>().toList();
      expect(figures.map((f) => f.text).toList(), expected[i]);
      expect(figures.length, originals.length);
      for (var j = 0; j < figures.length; j++) {
        expect(figures[j].origin.x, originals[j].origin.x);
        expect(figures[j].origin.y, originals[j].origin.y);
        expect(figures[j].width, originals[j].width);
        expect(figures[j].fontSize, originals[j].fontSize);
        expect(figures[j].align, originals[j].align);
      }
      expect(archive.files.any((f) => f.name == '$folder/оригинал.png'), isTrue);
    }
  });
}
