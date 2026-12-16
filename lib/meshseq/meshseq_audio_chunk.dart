import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'meshseq_synth.dart';

class MeshseqAudioChunk {
  const MeshseqAudioChunk(this.pcm, this.passStarts);
  final Uint8List pcm;
  final List<int> passStarts;
}

/// Batches bounded DSP calls into one output write, preserving repeat markers.
/// Web yields between DSP batches so controls can cancel an obsolete render.
Future<MeshseqAudioChunk?> renderMeshseqAudioChunk(
  MeshseqSynth synth, int frames, {
  bool yieldBetweenBatches = false,
  bool Function()? isCancelled,
}) async {
  if (frames < 1 || frames > 32000) { throw RangeError.range(frames, 1, 32000); }
  final pcm = Uint8List(frames * 2), starts = <int>[];
  var at = 0;
  while (at < frames && !synth.done) {
    if (isCancelled?.call() == true) { return null; }
    final batch = synth.render(math.min(8192, frames - at));
    if (batch.isEmpty) { break; }
    pcm.setRange(at * 2, at * 2 + batch.length, batch);
    at += batch.length ~/ 2;
    starts.addAll(synth.passStarts);
    if (yieldBetweenBatches && at < frames && !synth.done) {
      await Future<void>.delayed(Duration.zero);
    }
  }
  if (isCancelled?.call() == true) { return null; }
  return MeshseqAudioChunk(Uint8List.sublistView(pcm, 0, at * 2), starts);
}
