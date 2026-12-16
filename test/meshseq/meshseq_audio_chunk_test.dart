import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/meshseq/meshseq_audio_chunk.dart';
import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_synth.dart';

MeshseqSong score() => MeshseqSong({
  'bpm':120,'spq':4,'bar':0,
  'parts':[{'voice':102,'end':1,'notes':[{'s':0,'l':1,'p':60}]}],
  'drums':{'bars':1,'hits':MeshseqCodec.emptyHits(),'extra':[],'order':[],
    'soft':MeshseqCodec.emptyHits(),'extraSoft':[]},
}, Uint8List(0));

void main() {
  for (final yielding in [false, true]) {
    test('one-second PCM and all repeat markers survive batching, web=$yielding', () async {
      final synth = MeshseqSynth(score(), loop: true);
      final reference = MeshseqSynth(score(), loop: true);
      final expected = BytesBuilder(copy: false), starts = <int>[];
      for (var left = 32000; left > 0;) {
        final count = left.clamp(1, 3200).toInt();
        expected.add(reference.render(count)); starts.addAll(reference.passStarts);
        left -= count;
      }
      final chunk = (await renderMeshseqAudioChunk(synth, 32000,
        yieldBetweenBatches: yielding))!;
      expect(chunk.pcm, expected.takeBytes());
      expect(chunk.pcm.length, 64000);
      expect(chunk.passStarts, starts);
      expect(starts.length, greaterThan(1));
      expect(synth.render(8192), reference.render(8192));
      synth.stop(); reference.stop();
    });
  }
  test('final short chunk has no added silence and next read is empty', () async {
    final synth = MeshseqSynth(score()), reference = MeshseqSynth(score());
    while (!reference.done) {
      final expected = BytesBuilder(copy: false);
      for (var left = 32000; left > 0 && !reference.done;) {
        final pcm = reference.render(left.clamp(1, 8192).toInt());
        expected.add(pcm); left -= pcm.length ~/ 2;
      }
      expect((await renderMeshseqAudioChunk(synth, 32000))!.pcm, expected.takeBytes());
    }
    expect(synth.done, isTrue);
    expect((await renderMeshseqAudioChunk(synth, 32000))!.pcm, isEmpty);
    synth.stop(); reference.stop();
  });
  test('web cancellation discards partial chunk without advancing more batches', () async {
    final synth = MeshseqSynth(score(), loop: true);
    final reference = MeshseqSynth(score(), loop: true);
    var probes = 0;
    expect(await renderMeshseqAudioChunk(synth, 32000,
      yieldBetweenBatches: true, isCancelled: () => ++probes > 1), isNull);
    reference.advance(8192);
    expect(synth.render(4096), reference.render(4096));
    synth.stop(); reference.stop();
  });
  test('output batch allocation remains bounded', () async {
    final synth = MeshseqSynth(score());
    await expectLater(renderMeshseqAudioChunk(synth, 0), throwsRangeError);
    await expectLater(renderMeshseqAudioChunk(synth, 32001), throwsRangeError);
    synth.stop();
  });
}
