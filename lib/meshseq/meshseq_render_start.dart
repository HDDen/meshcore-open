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
    final advanced = synth.advance(math.min<int>(8192, remaining));
    if (advanced == 0) { break; }
    remaining -= advanced;
    await Future<void>.delayed(Duration.zero);
  }
  return isCancelled?.call() != true;
}
