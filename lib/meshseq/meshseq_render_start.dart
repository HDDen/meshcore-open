import 'dart:async';
import 'dart:math' as math;

import 'meshseq_synth.dart';

/// Reconstructs phase, envelopes, filters and echo without retaining old PCM.
/// Yielding lets the browser process input; native playback runs this in its
/// worker isolate, which can be terminated immediately by a newer request.
Future<bool> prepareMeshseqStart(MeshseqSynth synth, int frames, {
  bool Function()? isCancelled,
}) async {
  var remaining = frames;
  while (remaining > 0 && !synth.done) {
    if (isCancelled?.call() == true) { return false; }
    final pcm = synth.render(math.min<int>(8192, remaining));
    if (pcm.isEmpty) { break; }
    remaining -= pcm.length ~/ 2;
    await Future<void>.delayed(Duration.zero);
  }
  return isCancelled?.call() != true;
}
