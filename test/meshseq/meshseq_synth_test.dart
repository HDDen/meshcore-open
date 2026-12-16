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
  MeshseqSong sustained(int passes) => MeshseqSong({
    'bpm':120,'spq':4,'bar':0,
    'parts':[{'voice':97,'end':8 * passes,'notes':[
      for (var i = 0; i < passes; i++) {'s':8 * i,'l':8,'p':60},
    ]}],
    'drums':{'bars':1,'hits':MeshseqCodec.emptyHits(),'extra':[],'order':[],
      'soft':MeshseqCodec.emptyHits(),'extraSoft':[]},
  }, Uint8List(0));

  test('enabling repeat keeps PCM continuous across the next pass boundary', () {
    final song = sustained(1);
    final changing = MeshseqSynth(song), repeating = MeshseqSynth(song, loop: true);
    final before = changing.passFrames - 512;
    expect(render(changing, before, 4096), render(repeating, before, 113));
    changing.loop = true;
    expect(changing.render(1024), repeating.render(1024));
    expect(changing.passStarts, [changing.passFrames]);
    changing.stop(); repeating.stop();
  });
  test('disabling repeat finishes the current pass and preserves its release', () {
    final changing = MeshseqSynth(sustained(1), loop: true);
    final explicit = MeshseqSynth(sustained(2));
    final before = changing.passFrames + 512;
    expect(render(changing, before, 4096), render(explicit, before, 113));
    changing.loop = false;
    final remaining = explicit.renderFrames - before;
    expect(render(changing, remaining, 127), render(explicit, remaining, 4096));
    expect(changing.done, isTrue); expect(changing.render(1), isEmpty);
    changing.stop(); explicit.stop();
  });
  test('repeat can be enabled after the final PCM was generated', () {
    final song = sustained(1), changing = MeshseqSynth(sustained(1));
    render(changing, changing.renderFrames, 4096);
    expect(changing.done, isTrue);
    changing.loop = true;
    final fresh = MeshseqSynth(song, loop: true);
    expect(changing.render(128), fresh.render(128));
    expect(changing.passStarts, [changing.renderFrames]);
    changing.stop(); fresh.stop();
  });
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
    final other = MeshseqSynth(song, loop: true);
    final first = render(looping, looping.passFrames * 2, 2048);
    final second = render(other, other.passFrames * 2, 127);
    expect(first, second); expect(looping.activeVoices, lessThanOrEqualTo(64));
    looping.stop(); other.stop();
  });
  test('loop preserves release tails like an explicitly repeated score', () {
    MeshseqSong score(bool repeat) => MeshseqSong({
      'bpm':120,'spq':4,'bar':0,
      'parts':[{'voice':97,'end':repeat ? 16 : 8,'notes':[
        {'s':0,'l':8,'p':60}, if (repeat) {'s':8,'l':8,'p':60},
      ]}],
      'drums':{'bars':1,'hits':MeshseqCodec.emptyHits(),'extra':[],'order':[],
        'soft':MeshseqCodec.emptyHits(),'extraSoft':[]},
    }, Uint8List(0));
    final looping = MeshseqSynth(score(false), loop: true);
    final explicit = MeshseqSynth(score(true));
    expect(render(looping, 64000, 127), render(explicit, 64000, 4096));
    looping.stop(); explicit.stop();
  });
  test('invalid render requests cannot allocate unbounded audio buffers', () {
    final synth = MeshseqSynth(MeshseqCodec.decodeText(sample));
    expect(() => synth.render(10000000), throwsRangeError);
    expect(() => synth.render(0), throwsRangeError);
    expect(synth.render(2205).length, 4410);
  });
}
