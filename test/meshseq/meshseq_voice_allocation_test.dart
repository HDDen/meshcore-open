import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/meshseq/meshseq_codec.dart';
import 'package:meshcore_open/meshseq/meshseq_synth.dart';

MeshseqMap drums() => {
  'bars':1,'hits':MeshseqCodec.emptyHits(),'extra':[],'order':[],
  'soft':MeshseqCodec.emptyHits(),'extraSoft':[],
};

void main() {
  test('48 notes coexist with separately reserved percussion voices', () {
    final percussion = drums();
    percussion['hits'] = List.generate(8, (_) => [0]);
    final synth = MeshseqSynth(MeshseqSong({
      'bpm':120,'spq':4,'bar':0,
      'parts':[for (var part = 0; part < 4; part++) {
        'voice':16,'end':8,'notes':[
          for (var note = 0; note < 12; note++) {'s':0,'l':8,'p':48 + note},
        ],
      }],
      'drums':percussion,
    }, Uint8List(0)));
    synth.render(1);
    expect(synth.activeVoices, 56);
    synth.stop();
  });

  test('overflow removes the quieter newer note rather than the oldest', () {
    MeshseqSong song(bool includeQuiet) => MeshseqSong({
      'bpm':120,'spq':4,'bar':0,
      'parts':[
        {'voice':16,'end':8,'notes':[
          for (var note = 0; note < 24; note++) {'s':0,'l':8,'p':48 + note},
        ]},
        {'voice':16,'level':0,'end':8,'notes':[
          if (includeQuiet) {'s':0,'l':8,'p':84},
          {'s':1,'l':7,'p':86},
        ]},
        {'voice':16,'end':8,'notes':[
          for (var note = 0; note < 23; note++) {'s':0,'l':8,'p':60 + note},
        ]},
      ],
      'drums':drums(),
    }, Uint8List(0));
    final actual = MeshseqSynth(song(true)), expected = MeshseqSynth(song(false));
    actual.render(4000); expected.render(4000);
    // At step 1 a 49th note arrives. No other DSP state depends on the
    // removed note, so the subsequent PCM must match its omission entirely.
    expect(actual.render(4096), expected.render(4096));
    expect(actual.activeVoices, 48);
    actual.stop(); expected.stop();
  });

  test('percussion overflow removes a quieter hit rather than the oldest', () {
    MeshseqSong song(bool includeQuiet) {
      final percussion = drums();
      final hits = MeshseqCodec.emptyHits();
      hits[0] = [...List.filled(8, 0), 1];
      hits[7] = List.filled(includeQuiet ? 8 : 7, 0);
      final soft = MeshseqCodec.emptyHits(); soft[7] = [0];
      percussion['hits'] = hits; percussion['soft'] = soft;
      return MeshseqSong({
        'bpm':120,'spq':4,'bar':0,'parts':[], 'drums':percussion,
      }, Uint8List(0));
    }
    final actual = MeshseqSynth(song(true)), expected = MeshseqSynth(song(false));
    actual.render(4000); expected.render(4000);
    expect(actual.render(4096), expected.render(4096));
    expect(actual.activeVoices, lessThanOrEqualTo(16));
    actual.stop(); expected.stop();
  });

  test('repeat continues beyond five minutes without a playback time cap', () {
    final synth = MeshseqSynth(MeshseqSong({
      'bpm':120,'spq':4,'bar':0,
      'parts':[{'voice':0,'end':8,'notes':[]}],'drums':drums(),
    }, Uint8List(0)), sampleRate: 8000, loop: true);
    // An empty score exercises the full timeline cheaply without audio output.
    for (var i = 0; i < 301; i++) { expect(synth.advance(8000), 8000); }
    expect(synth.done, isFalse);
    expect(synth.render(128).length, 256);
    synth.stop();
  });
  test('a ten-minute score ends at its own duration without a five-minute cap', () {
    final synth = MeshseqSynth(MeshseqSong({
      'bpm':120,'spq':4,'bar':0,
      'parts':[{'voice':0,'end':4800,'notes':[]}],'drums':drums(),
    }, Uint8List(0)), sampleRate: 8000);
    for (var i = 0; i < 599; i++) { expect(synth.advance(8000), 8000); }
    expect(synth.done, isFalse);
    expect(synth.advance(8000), 8000);
    expect(synth.done, isTrue);
    synth.stop();
  });
}
