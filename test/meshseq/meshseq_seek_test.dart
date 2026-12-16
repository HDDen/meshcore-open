import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_render_start.dart';
import 'package:meshcore_open/meshseq/meshseq_synth.dart';

MeshseqSong score(int program) => MeshseqSong({
  'bpm':120,'spq':4,'bar':0,
  'parts':[{'voice':program,'end':16,'notes':[
    {'s':0,'l':8,'p':60},{'s':8,'l':8,'p':64},
  ]}],
  'drums':{'bars':1,'hits':MeshseqCodec.emptyHits(),'extra':[],'order':[],
    'soft':MeshseqCodec.emptyHits(),'extraSoft':[]},
}, Uint8List(0));

void main() {
  for (var program = 0; program < 128; program++) {
    test('silent advance preserves subsequent PCM for GM $program', () {
      final sequential = MeshseqSynth(score(program));
      final sought = MeshseqSynth(score(program));
      // Unequal chunks and a non-aligned position must not alter DSP state.
      sequential.render(8000); sequential.render(3003);
      expect(sought.advance(8192), 8192);
      expect(sought.advance(2811), 2811);
      expect(sought.activeVoices, sequential.activeVoices);
      expect(sought.render(4096), sequential.render(4096));
      sought.stop(); sequential.stop();
    });
  }
  test('silent advance preserves percussion, voice stealing and repeat tails', () {
    final song = MeshseqSong({
      'bpm':240,'spq':4,'bar':0,
      'parts':[
        for (var part = 0; part < 4; part++) {
          'voice':[97, 102, 119, 4][part],'end':4,'notes':[
            for (var note = 0; note < 12; note++)
              {'s':0,'l':4,'p':48 + note + part},
          ],
        },
      ],
      'drums':{'bars':1,'hits':List.generate(8, (_) => [0, 1, 2, 3]),
        'extra':[],'order':[],'soft':MeshseqCodec.emptyHits(),'extraSoft':[]},
    }, Uint8List(0));
    final sequential = MeshseqSynth(song, loop: true);
    final sought = MeshseqSynth(song, loop: true);
    for (var batch = 0; batch < 12; batch++) {
      expect(sought.advance(4001), sequential.render(4001).length ~/ 2);
      expect(sought.passStarts, sequential.passStarts);
      expect(sought.activeVoices, sequential.activeVoices);
      expect(sought.render(127), sequential.render(127));
    }
    sought.loop = false; sequential.loop = false;
    while (!sequential.done) {
      expect(sought.advance(1001), sequential.render(1001).length ~/ 2);
      expect(sought.render(127), sequential.render(127));
    }
    expect(sought.done, isTrue);
    expect(sought.advance(1), 0);
    sought.stop(); sequential.stop();
  });
  test('silent advance validates bounds and does not revive stopped voices', () {
    final synth = MeshseqSynth(score(0));
    expect(() => synth.advance(0), throwsRangeError);
    expect(() => synth.advance(8193), throwsRangeError);
    synth.advance(1); synth.stop();
    expect(synth.advance(8192), 0);
    expect(synth.activeVoices, 0);
    expect(synth.render(1), isEmpty);
  });
  for (final program in [0, 4, 97, 102, 119]) {
    test('seek preserves phase, envelopes and effects for GM $program', () async {
      final song = score(program);
      final sequential = MeshseqSynth(song), sought = MeshseqSynth(song);
      for (var i = 0; i < 8; i++) { sequential.render(3200); }
      expect(await prepareMeshseqStart(sought, 25600), isTrue);
      expect(sought.render(4096), sequential.render(4096));
      sought.stop(); sequential.stop();
    });
  }
  test('seek reconstruction can be cancelled between bounded batches', () async {
    final synth = MeshseqSynth(score(102));
    var probes = 0;
    expect(await prepareMeshseqStart(synth, 64000,
      isCancelled: () => ++probes > 1), isFalse);
    expect(probes, 2);
    final sequential = MeshseqSynth(score(102));
    sequential.render(8192);
    expect(synth.render(4096), sequential.render(4096));
    sequential.stop();
    synth.stop();
    expect(synth.render(1), isEmpty);
  });
}
