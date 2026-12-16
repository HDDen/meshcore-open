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
    synth.stop();
    expect(synth.render(1), isEmpty);
  });
}
