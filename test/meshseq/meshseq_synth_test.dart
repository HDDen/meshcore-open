import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_synth.dart';

const sample = 'sq1:#fKAyc7W0pXd1Em&+"uJPY"';
Uint8List render(MeshseqSynth synth, int frames, int chunk) {
  final output = BytesBuilder(copy: false);
  for (var at = 0; at < frames;) {
    final count = (frames - at).clamp(1, chunk).toInt();
    output.add(synth.render(count)); at += count;
  }
  return output.toBytes();
}
void main() {
  test('chunk boundaries preserve phase, timing and deterministic percussion', () {
    final song = MeshseqCodec.decodeText(sample);
    final a = render(MeshseqSynth(song), 22050, 4096);
    final b = render(MeshseqSynth(song), 22050, 113);
    expect(a, b);
    expect(a.any((v) => v != 0), isTrue);
  });
  test('stop releases voices and does not render any more PCM', () {
    final synth = MeshseqSynth(MeshseqCodec.decodeText(sample));
    expect(synth.render(4096), isNotEmpty);
    synth.stop();
    expect(synth.activeVoices, 0); expect(synth.done, isTrue);
    expect(synth.render(4096), isEmpty);
  });
  test('non-looping playback ends and looping playback remains bounded', () {
    final song = MeshseqCodec.decodeText(sample), single = MeshseqSynth(song);
    for (var i = 0; i < 1000 && !single.done; i++) { single.render(8192); }
    expect(single.done, isTrue); expect(single.render(64), isEmpty);
    final looping = MeshseqSynth(song, loop: true);
    final first = render(looping, looping.passFrames, 2048);
    final second = render(looping, looping.passFrames, 127);
    expect(first, second); expect(looping.activeVoices, lessThanOrEqualTo(48));
    looping.stop();
  });
  test('invalid render requests cannot allocate unbounded audio buffers', () {
    final synth = MeshseqSynth(MeshseqCodec.decodeText(sample));
    expect(() => synth.render(10000000), throwsRangeError);
    expect(() => synth.render(0), throwsRangeError);
    expect(synth.render(2205).length, 4410);
  });
}
