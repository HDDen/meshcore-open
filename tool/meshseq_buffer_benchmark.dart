// Owner-run DSP batching comparison; no audio device or fixture updates.
import 'dart:io';
import 'dart:typed_data';

import 'package:meshcore_open/meshseq/meshseq_audio_chunk.dart';
import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_synth.dart';

import 'meshseq_seek_benchmark.dart' as fixture;

Future<({Uint8List pcm, int micros, int chunks})> measure(MeshseqSong song, int size) async {
  final synth = MeshseqSynth(song, loop: true), pcm = BytesBuilder(copy: false);
  var micros = 0, chunks = 0;
  for (var left = 96000; left > 0;) {
    final count = left.clamp(1, size).toInt();
    final clock = Stopwatch()..start();
    final bytes = size == 3200 ? synth.render(count)
      : (await renderMeshseqAudioChunk(synth, count))!.pcm;
    clock.stop(); micros += clock.elapsedMicroseconds;
    pcm.add(bytes); chunks++; left -= count;
  }
  synth.stop();
  return (pcm: pcm.takeBytes(), micros: micros, chunks: chunks);
}

Future<void> main() async {
  final songs = fixture.corpus();
  for (var round = 1; round <= 3; round++) {
    var beforeUs = 0, afterUs = 0, beforeChunks = 0, afterChunks = 0, checksum = 0;
    for (final song in songs) {
      final results = <int, ({Uint8List pcm, int micros, int chunks})>{};
      for (final size in round.isOdd ? [3200, 32000] : [32000, 3200]) {
        results[size] = await measure(song, size);
      }
      final before = results[3200]!, after = results[32000]!;
      beforeUs += before.micros; afterUs += after.micros;
      beforeChunks += before.chunks; afterChunks += after.chunks;
      if (before.pcm.length != after.pcm.length) { throw StateError('PCM length differs'); }
      for (var i = 0; i < before.pcm.length; i++) {
        if (before.pcm[i] != after.pcm[i]) { throw StateError('PCM differs at byte $i'); }
        checksum = (checksum * 31 + before.pcm[i]) & 0x7fffffff;
      }
    }
    stdout.writeln('meshseq buffer round=$round songs=${songs.length} '
      'beforeUs=$beforeUs afterUs=$afterUs beforeChunks=$beforeChunks '
      'afterChunks=$afterChunks checksum=$checksum outputs=equal');
  }
  stdout.writeln('DSP batching only; native channel cost and energy require device measurements.');
}
