// Owner-run, fixed corpus; does not play audio or update expected data.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_synth.dart';

void main() {
  final baseline = jsonDecode(File('test/fixtures/meshseq/reference-baseline.json').readAsStringSync()) as Map;
  final rows = (baseline['decoded'] as List).where((row) => row['expected']['accepted'] == true).take(24).toList();
  for (var round = 1; round <= 3; round++) {
    var frames = 0, micros = 0, checksum = 0, peakVoices = 0;
    for (final row in rows) {
      final input = row['input'] as Map;
      final payload = input['text'] != null ? MeshseqCodec.textBytes(input['text'] as String)
          : Uint8List.fromList([for (var i = 0; i < (input['hex'] as String).length; i += 2)
              int.parse((input['hex'] as String).substring(i, i + 2), radix: 16)]);
      final clock = Stopwatch()..start();
      final synth = MeshseqSynth(MeshseqCodec.decode(payload));
      for (var at = 0; at < 96000 && !synth.done; at += 3200) {
        final pcm = synth.render(3200); frames += pcm.length ~/ 2;
        if (synth.activeVoices > peakVoices) { peakVoices = synth.activeVoices; }
        for (var i = 0; i < pcm.length; i += 64) { checksum = (checksum * 31 + pcm[i]) & 0x7fffffff; }
      }
      synth.stop(); clock.stop(); micros += clock.elapsedMicroseconds;
    }
    stdout.writeln('meshseq round=$round corpus=${rows.length} frames=$frames renderUs=$micros '
      'audioSeconds=${(frames / 32000).toStringAsFixed(3)} maxActive=$peakVoices checksum=$checksum');
  }
}
