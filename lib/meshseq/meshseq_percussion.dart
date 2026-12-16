// Percussion recipes adapted from the MIT meshseq reference (third_party/meshseq/).
import 'dart:math' as math;

/// Stateful mono percussion. Coefficients are prepared once per hit, and kept
/// across PCM chunks. Noise is seeded so rendering is reproducible.
class MeshseqPercussion {
  MeshseqPercussion(this.kind, this.rate, int seed) {
    _noise = (seed & 0x7fffffff) | 1;
    final decay = switch (kind) { 0 => .3, 1 => .16, 2 => .045, 3 => .3, 4 => .2, 5 || 6 => .07, _ => 1.1 };
    final peak = switch (kind) { 0 => .9, 1 => .42, 2 || 3 => .26, 5 || 6 => .55, _ => .28 };
    _envelope = _Envelope(rate, peak, decay, kind == 7 ? .003 : .001);
    _toneEnvelope = _Envelope(rate, .32, .07, .001);
    length = ((decay + .06) * rate).ceil();
    final frequency = switch (kind) { 1 => 1200.0, 2 || 3 => 7000.0, 4 => 1400.0, 5 => 392 * 1.5, 6 => 587 * 1.5, _ => 4500.0 };
    _filter = _Filter(rate, frequency, kind == 4 || kind == 5 || kind == 6,
      kind == 4 ? 1.2 : kind == 5 || kind == 6 ? 1.4 : 1);
    _frequency = kind == 0 ? 150 : kind == 1 ? 220 : (kind == 5 ? 392 : 587) * 1.06;
    final target = kind == 0 ? 45.0 : kind == 1 ? 160.0 : kind == 5 ? 392.0 : 587.0;
    final bend = kind == 0 ? .12 : kind == 1 ? .05 : .012;
    _bendFrames = (bend * rate).round();
    _bendFactor = math.pow(target / _frequency, 1 / _bendFrames).toDouble();
    _clapFast = math.pow(.06 / .5, 1 / (.009 * rate)).toDouble();
    _clapTail = math.pow(.0001 / .4, 1 / (.169 * rate)).toDouble();
  }
  final int kind, rate;
  late final int length, _bendFrames;
  late final double _bendFactor, _clapFast, _clapTail;
  late final _Envelope _envelope, _toneEnvelope;
  late final _Filter _filter;
  late double _frequency;
  int _at = 0, _noise = 1;
  double _phase = 0, _clap = .0001;
  static final _sine = List<double>.generate(2048, (i) => math.sin(i * 2 * math.pi / 2048));
  bool get finished => _at >= length;
  /// Remaining lifetime estimate, matching MC1's percussion allocation policy.
  double get activity => math.max(0.0, 1 - _at / length);
  double next() {
    _noise ^= (_noise << 13) & 0x7fffffff;
    _noise ^= _noise >> 17;
    _noise ^= (_noise << 5) & 0x7fffffff;
    final noise = (_noise & 65535) / 32768 - 1;
    final phase = _phase;
    _phase = (_phase + _frequency / rate) % 1;
    if (_at < _bendFrames) { _frequency *= _bendFactor; }
    final envelope = _envelope.next();
    double value;
    if (kind == 0) {
      value = _sine[(phase * 2048).floor() & 2047] * envelope;
    } else if (kind == 1) {
      value = _filter.next(noise) * envelope +
        (1 - 4 * (((phase + .25) % 1) - .5).abs()) * _toneEnvelope.next();
    } else if (kind == 4) {
      final a = (.011 * rate).round(), b = (.022 * rate).round();
      final tail = (.031 * rate).round();
      if (_at == 0 || _at == a || _at == b) { _clap = .5; }
      if (_at == tail) { _clap = .4; }
      value = _filter.next(noise) * _clap;
      if (_at >= tail) { _clap = math.max(.0001, _clap * _clapTail); }
      else if (_at < (.009 * rate).round() ||
          (_at >= a && _at < (.020 * rate).round()) ||
          (_at >= b && _at < tail)) { _clap *= _clapFast; }
    } else if (kind == 5 || kind == 6) {
      value = _filter.next(phase < .5 ? 1 : -1) * envelope;
    } else {
      value = _filter.next(noise) * envelope;
    }
    _at++;
    return value;
  }
}

class _Envelope {
  _Envelope(int rate, this.peak, double decay, double attack)
      : attackFrames = math.max<int>(1, (attack * rate).round()),
        decayFrames = math.max<int>(1, (decay * rate).round()) {
    rise = math.pow(peak / .0001, 1 / attackFrames).toDouble();
    fall = math.pow(.0001 / peak, 1 / decayFrames).toDouble();
  }
  final int attackFrames, decayFrames;
  final double peak;
  late final double rise, fall;
  double value = .0001;
  int at = 0;
  double next() {
    final result = value;
    value = at < attackFrames ? math.min(peak, value * rise) : math.max(.0001, value * fall);
    at++;
    return result;
  }
}

class _Filter {
  _Filter(int rate, double frequency, bool bandpass, double q) {
    final w = 2 * math.pi * math.min(frequency, rate * .49) / rate;
    final quality = bandpass ? q : math.pow(10, q / 20).toDouble();
    final c = math.cos(w), alpha = math.sin(w) / (2 * quality), a = 1 + alpha;
    b0 = (bandpass ? alpha : (1 + c) / 2) / a;
    b1 = bandpass ? 0 : -(1 + c) / a;
    b2 = (bandpass ? -alpha : (1 + c) / 2) / a;
    a1 = -2 * c / a; a2 = (1 - alpha) / a;
  }
  late final double b0, b1, b2, a1, a2;
  double z1 = 0, z2 = 0;
  double next(double input) {
    final output = b0 * input + z1;
    z1 = b1 * input - a1 * output + z2;
    z2 = b2 * input - a2 * output;
    return output;
  }
}
