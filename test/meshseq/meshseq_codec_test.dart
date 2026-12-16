import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/meshseq/meshseq_codec.dart';

Uint8List unhex(String text) => Uint8List.fromList([
  for (var i = 0; i < text.length; i += 2) int.parse(text.substring(i, i + 2), radix: 16),
]);
String hex(Uint8List bytes) => bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
Map<String,dynamic> description(MeshseqSong song) => {
  'song': song.data, 'seconds': song.seconds, 'loops': song.loops,
};

void main() {
  final file = File('test/fixtures/meshseq/reference-baseline.json');
  if (!file.existsSync()) {
    test('owner-approved unchanged reference baseline is present', () {
      fail('Capture and approve the unchanged reference before running integration tests. See documentation/meshseq.md.');
    });
    return;
  }
  final baseline = jsonDecode(file.readAsStringSync()) as Map;
  group('fixed upstream decoder, pitch and extension corpus', () {
    for (final row in baseline['decoded'] as List) {
      test(row['name'] as String, () {
        final input = row['input'] as Map, expected = row['expected'] as Map;
        MeshseqSong decode() => input['text'] != null ? MeshseqCodec.decodeText(input['text'] as String) : MeshseqCodec.decode(unhex(input['hex'] as String));
        if (expected['accepted'] != true) { expect(decode, throwsFormatException); return; }
        final song = decode(), value = expected['value'] as Map;
        expect(hex(song.payload), value['hex']);
        expect(song.data, value['song']);
        expect(song.seconds, closeTo((value['seconds'] as num).toDouble(), 1e-9));
        expect(song.loops, value['loops']);
        expect(MeshseqCodec.decodeText(MeshseqCodec.textFromBytes(song.payload)).data, song.data);
      });
    }
  });
  for (final (index, row) in (baseline['standaloneText'] as List).indexed) {
    test('standalone cleanup and canonical basE91 $index', () {
      final expected = row['expected'] as Map;
      if (expected['accepted'] != true) { expect(() => MeshseqCodec.decodeText(row['text'] as String), throwsFormatException); return; }
      final song = MeshseqCodec.decodeText(row['text'] as String);
      expect({'hex': hex(song.payload), ...description(song)}, expected['value']);
    });
  }
  for (final (index, row) in (baseline['tokens'] as List).indexed) {
    test('chat boundaries, punctuation and ordinary text $index', () {
      final actual = MeshseqCodec.find(row['text'] as String).map((token) => {
        'start': token.start, 'end': token.end, 'text': token.text,
        'hex': hex(token.song.payload), ...description(token.song),
      }).toList();
      expect(actual, row['expected']);
      expect(MeshseqCodec.find(row['text'] as String), same(MeshseqCodec.find(row['text'] as String)));
    });
  }
  for (final (index, row) in (baseline['datagrams'] as List).indexed) {
    test('datagram decode and rejection $index ${row['name']}', () {
      final expected = row['expected'] as Map;
      MeshseqDatagram? decode() => MeshseqCodec.unwrap(unhex(row['hex'] as String));
      if (expected['accepted'] != true) { expect(decode, throwsFormatException); return; }
      final result = decode();
      expect(result == null ? null : {'name': result.name, 'time': result.time,
        'hex': hex(result.song.payload), ...description(result.song)}, expected['value']);
    });
  }
  test('outgoing datagrams exactly match the unchanged reference', () {
    for (final row in baseline['encodedDatagrams'] as List) {
      final original = unhex(row['hex'] as String), song = MeshseqCodec.unwrap(original)!.song;
      expect(MeshseqCodec.wrap(song.payload, row['name'] as String, row['time'] as int), original);
    }
  });
}
