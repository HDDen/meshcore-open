import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/meshseq/meshseq_instruments.dart';
import 'package:meshcore_open/meshseq/meshseq_instrument_voice.dart';

// Read the unchanged JS recipes, not expectations produced by the PCM engine.
Object referenceArray(String source, String name) {
  final start = source.indexOf('const $name = [');
  if (start < 0) { throw StateError('Reference declaration missing: $name'); }
  final a = source.indexOf('[', start), b = source.indexOf('];', a);
  var text = source.substring(a, b + 1).replaceAll(RegExp(r'//[^\r\n]*'), '');
  text = text.replaceAllMapped(RegExp(r'([{,]\s*)([a-zA-Z]\w*)\s*:'),
    (m) => '${m[1]}"${m[2]}":');
  text = text.replaceAllMapped(RegExp(r'([:\[,\s])(-?)\.(\d+)'),
    (m) => '${m[1]}${m[2]}0.${m[3]}');
  text = text.replaceAllMapped(RegExp(r',\s*([}\]])'), (m) => m[1]!);
  return jsonDecode(text) as Object;
}
List<double> samples(int program, {int rate = 32000, int pitch = 60,
  double seconds = .5, int frames = 32000}) {
  final voice = MeshseqInstrumentVoice(program: program, pitch: pitch, rate: rate, seconds: seconds);
  final result = <double>[];
  for (var i = 0; i < frames && !voice.finished; i++) { result.add(voice.next()); }
  return result;
}
double energy(List<double> data, int from, int to) {
  var sum = 0.0;
  for (var i = from; i < to; i++) { sum += data[i] * data[i]; }
  return sum / (to - from);
}
double harmonic(List<double> data, int multiple) {
  var real = 0.0, imag = 0.0;
  for (var i = 3200; i < 9600; i++) {
    final angle = 2 * math.pi * 440 * multiple * i / 32000;
    real += data[i] * math.cos(angle); imag += data[i] * math.sin(angle);
  }
  return math.sqrt(real * real + imag * imag);
}
void main() {
  test('all 128 recipes and calibrated gains match the pinned original', () {
    final source = File('third_party/meshseq/site/sq1-player.js').readAsStringSync();
    final recipes = referenceArray(source, 'INSTRUMENTS') as List;
    expect(meshseqInstruments, hasLength(128));
    expect(meshseqInstrumentLevels, hasLength(128));
    for (var i = 0; i < 128; i++) {
      expect(meshseqInstruments[i], recipes[i], reason: 'GM program $i');
    }
    expect(meshseqInstrumentLevels, referenceArray(source, 'INSTRUMENT_LEVEL'));
  });
  test('every program produces finite audible PCM at low, middle and high pitches', () {
    for (var program = 0; program < 128; program++) {
      for (final pitch in [36, 60, 96]) {
        final voice = MeshseqInstrumentVoice(program: program, pitch: pitch, rate: 32000, seconds: .12);
        var peak = 0.0;
        for (var i = 0; i < 8000 && !voice.finished; i++) {
          final value = voice.next();
          if (!value.isFinite || value.abs() > 100) { fail('Unstable GM $program at pitch $pitch, frame $i'); }
          peak = math.max(peak, value.abs());
        }
        expect(peak, greaterThan(.000001), reason: 'Silent GM $program at pitch $pitch');
      }
    }
  });
  test('piano decays, organ sustains, reverse cymbal swells', () {
    final piano = samples(0, seconds: 1), organ = samples(16, seconds: 1);
    final reverse = samples(119, seconds: 1);
    expect(energy(piano, 24000, 28000), lessThan(energy(piano, 3200, 7200) * .1));
    final organRatio = energy(organ, 24000, 28000) / energy(organ, 3200, 7200);
    expect(organRatio, inInclusiveRange(.85, 1.15));
    expect(energy(reverse, 24000, 28000), greaterThan(energy(reverse, 3200, 7200) * 100));
  });
  test('square and saw leads retain their odd/even harmonic difference', () {
    final square = samples(80, pitch: 69), saw = samples(81, pitch: 69);
    expect(harmonic(square, 2) / harmonic(square, 1), lessThan(.02));
    expect(harmonic(saw, 2) / harmonic(saw, 1), inInclusiveRange(.4, .6));
  });
  test('long releases are retained and echo extends the note lifetime', () {
    expect(MeshseqInstrumentVoice.frameLength(97, .5, 32000), greaterThan(32000 * 4));
    expect(MeshseqInstrumentVoice.frameLength(102, .5, 32000), greaterThan(32000 * 2));
  });
  test('master output preserves quiet samples and limits overload without NaNs', () {
    expect(meshseqMasterSample(.1), closeTo(.14, .000001));
    for (final value in [-1000.0, -1.0, 0.0, 1.0, 1000.0]) {
      final output = meshseqMasterSample(value);
      expect(output.isFinite, isTrue); expect(output.abs(), lessThanOrEqualTo(.920001));
      expect(meshseqMasterSample(-value), closeTo(-output, .000001));
    }
  });
}
