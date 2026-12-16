// Owner-run, fixed corpus; does not play audio or update expected data.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_synth.dart';
import 'meshseq_synth_baseline/meshseq_synth.dart' as previous;

void measure(String label, List<MeshseqSong> songs, int round) {
  var frames = 0, micros = 0, checksum = 0, peakVoices = 0;
  for (final song in songs) {
    final clock = Stopwatch()..start();
    late Uint8List Function(int) render;
    late void Function() stop;
    late int Function() active;
    // Exactly three seconds for both engines. Releases differ intentionally;
    // looping fixes the workload instead of stopping the older renderer early.
    if (label == 'before') {
      final synth = previous.MeshseqSynth(song, loop: true);
      render = synth.render; stop = synth.stop; active = () => synth.activeVoices;
    } else {
      final synth = MeshseqSynth(song, loop: true);
      render = synth.render; stop = synth.stop; active = () => synth.activeVoices;
    }
    for (var at = 0; at < 96000; at += 3200) {
      final pcm = render(3200); frames += pcm.length ~/ 2;
      if (active() > peakVoices) { peakVoices = active(); }
      for (var i = 0; i < pcm.length; i += 64) { checksum = (checksum * 31 + pcm[i]) & 0x7fffffff; }
    }
    stop(); clock.stop(); micros += clock.elapsedMicroseconds;
  }
  stdout.writeln('meshseq $label round=$round corpus=${songs.length} frames=$frames renderUs=$micros '
    'audioSeconds=${(frames / 32000).toStringAsFixed(3)} maxActive=$peakVoices checksum=$checksum');
}

void main() {
  final baseline = jsonDecode(File('test/fixtures/meshseq/reference-baseline.json').readAsStringSync()) as Map;
  final rows = (baseline['decoded'] as List).where((row) => row['expected']['accepted'] == true).take(24).toList();
  final songs = <MeshseqSong>[];
  for (final row in rows) {
    final input = row['input'] as Map;
    final payload = input['text'] != null ? MeshseqCodec.textBytes(input['text'] as String)
      : Uint8List.fromList([for (var i = 0; i < (input['hex'] as String).length; i += 2)
          int.parse((input['hex'] as String).substring(i, i + 2), radix: 16)]);
    songs.add(MeshseqCodec.decode(payload));
  }
  // Fixed three-note score in every GM program. No wire data or fixtures are
  // generated: both engines receive the same in-memory score objects.
  for (var program = 0; program < 128; program++) {
    songs.add(MeshseqSong({
      'bpm':120,'spq':4,'bar':0,'loop':true,
      'parts':[{'voice':program,'end':12,'notes':[
        {'s':0,'l':4,'p':60},{'s':4,'l':4,'p':64},{'s':8,'l':4,'p':67},
      ]}],
      'drums':{'bars':1,'hits':MeshseqCodec.emptyHits(),'extra':[],'order':[],
        'soft':MeshseqCodec.emptyHits(),'extraSoft':[]},
    }, Uint8List(0)));
  }
  for (var round = 1; round <= 3; round++) {
    for (final label in round.isOdd ? ['before', 'after'] : ['after', 'before']) {
      measure(label, songs, round);
    }
  }
}
