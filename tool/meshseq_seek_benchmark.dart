// Owner-run comparison of render-and-discard and silent seek on the same DSP.
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_synth.dart';

List<MeshseqSong> corpus() {
  final baseline = jsonDecode(File('test/fixtures/meshseq/reference-baseline.json').readAsStringSync()) as Map;
  final songs = <MeshseqSong>[];
  for (final row in (baseline['decoded'] as List)
      .where((row) => row['expected']['accepted'] == true).take(24)) {
    final input = row['input'] as Map;
    if (input['text'] != null) {
      songs.add(MeshseqCodec.decodeText(input['text'] as String));
    } else {
      final hex = input['hex'] as String;
      songs.add(MeshseqCodec.decode(Uint8List.fromList([
        for (var i = 0; i < hex.length; i += 2)
          int.parse(hex.substring(i, i + 2), radix: 16),
      ])));
    }
  }
  for (var program = 0; program < 128; program++) {
    songs.add(MeshseqSong({
      'bpm':120,'spq':4,'bar':0,
      'parts':[{'voice':program,'end':12,'notes':[
        {'s':0,'l':4,'p':60},{'s':4,'l':4,'p':64},{'s':8,'l':4,'p':67},
      ]}],
      'drums':{'bars':1,'hits':MeshseqCodec.emptyHits(),'extra':[],'order':[],
        'soft':MeshseqCodec.emptyHits(),'extraSoft':[]},
    }, Uint8List(0)));
  }
  return songs;
}

({int micros, int frames, List<Uint8List> tails}) measure(
  List<MeshseqSong> songs, bool silent,
) {
  var micros = 0, frames = 0;
  final tails = <Uint8List>[];
  for (final song in songs) {
    final synth = MeshseqSynth(song, loop: true);
    final clock = Stopwatch()..start();
    // Three seconds plus a partial chunk, including repeat boundaries.
    for (var left = 96037; left > 0;) {
      final count = math.min(8192, left);
      final advanced = silent ? synth.advance(count) : synth.render(count).length ~/ 2;
      if (advanced != count) { throw StateError('Preparation frame count differs'); }
      left -= advanced; frames += advanced;
    }
    clock.stop(); micros += clock.elapsedMicroseconds;
    // Exclude the following audible PCM and comparison from preparation timing.
    tails.add(synth.render(4096));
    synth.stop();
  }
  return (micros: micros, frames: frames, tails: tails);
}

void main() {
  final songs = corpus();
  for (var round = 1; round <= 3; round++) {
    final order = round.isOdd ? [false, true] : [true, false];
    final results = {for (final silent in order) silent: measure(songs, silent)};
    final before = results[false]!, after = results[true]!;
    var checksum = 0;
    for (var song = 0; song < songs.length; song++) {
      final a = before.tails[song], b = after.tails[song];
      if (a.length != b.length) { throw StateError('PCM length differs at song $song'); }
      for (var i = 0; i < a.length; i++) {
        if (a[i] != b[i]) { throw StateError('PCM differs at song $song byte $i'); }
        checksum = (checksum * 31 + a[i]) & 0x7fffffff;
      }
    }
    stdout.writeln('meshseq seek round=$round songs=${songs.length} '
      'frames=${before.frames} beforeUs=${before.micros} afterUs=${after.micros} '
      'checksum=$checksum outputs=equal');
  }
}
