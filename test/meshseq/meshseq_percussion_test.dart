import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/meshseq/meshseq_percussion.dart';

List<double> hit(int kind) {
  final voice = MeshseqPercussion(kind, 32000, 12345);
  final samples = <double>[];
  while (!voice.finished) {
    samples.add(voice.next());
  }
  return samples;
}
double energy(List<double> samples, double from, double to) {
  final start = (from * 32000).round(), end = (to * 32000).round();
  var total = 0.0;
  for (var i = start; i < end && i < samples.length; i++) {
    total += samples[i] * samples[i];
  }
  return total / (end - start);
}
void main() {
  test('all eight drum recipes are finite, audible and reproducible', () {
    final sounds = [for (var k = 0; k < 8; k++) hit(k)];
    for (var k = 0; k < 8; k++) {
      expect(sounds[k], hit(k));
      expect(sounds[k].every((v) => v.isFinite), isTrue);
      expect(energy(sounds[k], 0, .04), greaterThan(.000001));
      for (var j = 0; j < k; j++) { expect(sounds[k], isNot(equals(sounds[j]))); }
    }
  });
  test('open hats and crash retain their distinct decay tails', () {
    final closed = hit(2), open = hit(3), crash = hit(7);
    expect(energy(closed, .08, .1), lessThan(.0000001));
    expect(energy(open, .08, .1), greaterThan(energy(closed, .08, .1) * 100));
    expect(crash.length, greaterThan(32000));
    expect(energy(crash, .3, .4), greaterThan(.0000001));
    expect(energy(crash, .7, .8), lessThan(energy(crash, .3, .4)));
  });
}
