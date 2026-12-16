// PCM adaptation of voiceNote in the MIT meshseq reference. See third_party/meshseq/.
import 'dart:math' as math;
import 'dart:typed_data';

import 'meshseq_instruments.dart';

double _number(Map<String, dynamic> recipe, String key, double fallback) =>
    (recipe[key] as num?)?.toDouble() ?? fallback;
List<double>? _vector(Map<String, dynamic> recipe, String key) =>
    (recipe[key] as List?)?.map((v) => (v as num).toDouble()).toList();
double _hz(num pitch) => 440 * math.pow(2, (pitch - 69) / 12).toDouble();
double _tanh(double x) {
  if (x > 12) { return 1; }
  if (x < -12) { return -1; }
  final e = math.exp(2 * x);
  return (e - 1) / (e + 1);
}

/// Recipe-based mono voice. All state survives render boundaries. Expensive
/// pitch/filter changes run at a 1 ms control interval, never per PCM sample.
class MeshseqInstrumentVoice {
  MeshseqInstrumentVoice({required this.program, required int pitch,
    required this.rate, required double seconds, double phase = 0,
    int? from, List<int>? pitches, double fast = 0,
  }) : recipe = meshseqInstruments[program] {
    final r = recipe;
    _base = _hz(pitch);
    _level = meshseqInstrumentLevels[program];
    _reverse = r['rev'] == true;
    final end = _reverse ? seconds : math.max(.03, seconds - math.min(.02, seconds * .1));
    _end = (end * rate).round();
    final attack = _number(r, 'a', .005);
    _attack = math.max<int>(1, (attack * rate).round());
    _top = math.min<int>(_end, _attack);
    _peak = attack > 0 ? _level * _top / _attack : _level;
    _sustain = _level * _number(r, 's', .8);
    _decay = math.exp(-3 / (_number(r, 'd', .3) * rate));
    _release = math.exp(-3 / (_number(r, 'r', .1) * rate));
    _amplitude = _reverse ? .0001 : 0;
    _reverseRise = math.pow(_level / .0001, 1 / math.max<int>(1, _end)).toDouble();
    _reverseRelease = math.exp(-1 / (.01 * rate));
    _vibrato = _vector(r, 'vib'); _tremolo = _vector(r, 'trem');
    _bend = _vector(r, 'bend'); _fm = _vector(r, 'fm');
    _partial = _vector(r, 'pc'); _breath = _vector(r, 'nz');
    _arp = pitches?.map((p) => math.pow(2, (p - pitch) / 12).toDouble()).toList();
    _arpFrames = math.max<int>(1, (math.max(.001, fast) * rate).round());
    _glide = _arp == null && from != null && from != pitch ? (from - pitch).toDouble() : 0;
    _glideFrames = (math.min(.16, math.min(.072 + .008 * _glide.abs(), seconds / 2)) * rate).round();
    _noiseOnly = r['noise'] == true;
    _noise = (_noiseOnly || _breath != null) ? _noiseTable(rate) : null;
    _breathValue = _breath?[0] ?? 0;
    _breathDecay = _breath == null ? 0 : math.exp(-3 / (_breath[1] * rate));
    _partialValue = _partial?[1] ?? 0;
    _partialDecay = _partial == null ? 0 : math.exp(-3 / (_partial[2] * rate));
    _fmValue = _fm?[1] ?? 0;
    _fmDecay = _fm == null ? 0 : math.exp(-3 / (_fm[2] * rate));
    if (_breath != null) { _breathFilter = _Biquad(rate, math.min(15000, _base * _breath[2]), .8, true); }
    final layers = <List<double>>[[1,1,0], ...?_vectorLayers(r)];
    final total = layers.fold<double>(0, (v, layer) => v + layer[1]);
    if (!_noiseOnly) {
      for (final layer in layers) {
        _oscillators.add(_Oscillator(program, r['w'] ?? 'sawtooth', rate,
          _base * layer[0], layer[1] / total, layer[2], phase * layer[0], _fm));
      }
    }
    _cutoff = r['lp'] == null ? 0 : math.min(16000, _base * _number(r, 'lp', 0) + (r['bp'] == true ? 0 : 300));
    _filterEnvelope = _number(r, 'fe', 0);
    _filterTime = _number(r, 'ft', .2);
    _filterMixDecay = math.exp(-3 / (_filterTime * rate));
    final q = _number(r, 'q', r['bp'] == true ? 1 : .7);
    _fadeFilter = _filterEnvelope > 0 && _filterTime < .4 && q <= 1;
    if (_cutoff > 0) {
      _filter = _Biquad(rate, _fadeFilter ? _cutoff : math.min(18000, _cutoff * (1 + _filterEnvelope)), q, r['bp'] == true);
      if (_fadeFilter) { _brightFilter = _Biquad(rate, math.min(18000, _cutoff * (1 + _filterEnvelope)), q, r['bp'] == true); }
    }
    final drive = _number(r, 'dr', 0);
    _drive = drive == 0 ? null : _driveTables.putIfAbsent(drive, () =>
      Float64List.fromList(List.generate(2049, (i) => _tanh(drive * (i / 1024 - 1)) / _tanh(drive))));
    final echo = _vector(r, 'echo');
    if (echo != null) {
      _echo = Float64List(math.max<int>(1, (echo[0] * rate).round()));
      _feedback = echo[1];
    }
    length = frameLength(program, seconds, rate);
    _controlFrames = math.max<int>(1, rate ~/ 1000);
  }
  final int program, rate;
  final Map<String, dynamic> recipe;
  late final int length, _end, _attack, _top, _arpFrames, _glideFrames, _controlFrames;
  late final double _base, _level, _peak, _sustain, _decay, _release, _reverseRise, _reverseRelease;
  late final double _glide, _cutoff, _filterEnvelope, _filterTime, _filterMixDecay;
  late final double _breathDecay, _partialDecay, _fmDecay;
  late final bool _reverse, _noiseOnly, _fadeFilter;
  late final List<double>? _vibrato, _tremolo, _bend, _fm, _partial, _breath, _arp;
  late final Float64List? _noise, _drive;
  final _oscillators = <_Oscillator>[];
  _Biquad? _filter, _brightFilter, _breathFilter;
  Float64List? _echo;
  double _feedback = 0, _amplitude = 0, _pitchRatio = 1, _pitchDelta = 0;
  double _noiseAt = 0, _partialPhase = 0, _partialValue = 0, _breathValue = 0, _fmValue = 0, _filterMix = 1;
  int _at = 0, _echoAt = 0;
  static final _driveTables = <double, Float64List>{};
  static final _noiseTables = <int, Float64List>{};
  static int frameLength(int program, double seconds, int rate) {
    final r = meshseqInstruments[program];
    final end = r['rev'] == true ? seconds : math.max(.03, seconds - math.min(.02, seconds * .1));
    final echo = r['echo'] as List?;
    return ((end + _number(r, 'r', .1) * 4 + .05 + (echo == null ? 0 : (echo[0] as num) * 6)) * rate).ceil();
  }
  static Float64List _noiseTable(int rate) => _noiseTables.putIfAbsent(rate, () {
    var seed = 12345;
    return Float64List.fromList(List.generate(rate * 2, (_) {
      // JS multiplies in double precision before converting to signed integer.
      seed = (seed.toDouble() * 1103515245 + 12345).toInt() & 0x7fffffff;
      return seed / 0x3fffffff - 1;
    }));
  });
  static List<List<double>>? _vectorLayers(Map<String, dynamic> r) =>
    (r['st'] as List?)?.map((v) => (v as List).map((n) => (n as num).toDouble()).toList()).toList();
  bool get finished => _at >= length;
  /// Envelope estimate for voice allocation, independent of oscillator phase.
  double get activity => _amplitude;
  double _ratioAt(int frame) {
    var cents = 0.0;
    if (_arp == null) {
      if (_glide != 0 && frame < _glideFrames) {
        cents = _glide * 100 * (1 - frame / math.max<int>(1, _glideFrames));
      } else if (_glide == 0 && _bend != null) {
        cents = _bend[0] * 100 * math.exp(-3 * frame / (rate * _bend[1]));
      }
    }
    final vib = _vibrato;
    if (vib != null) {
      final depth = vib[1] * math.min(1.0, frame / (rate * ((vib.length > 2 ? vib[2] : 0) + .05)));
      cents += _Tables.sine(frame * vib[0] / rate) * depth;
    }
    return math.pow(2, cents / 1200).toDouble();
  }
  double next() {
    if (finished) { return 0; }
    if (_at % _controlFrames == 0) {
      _pitchRatio = _ratioAt(_at);
      _pitchDelta = (_ratioAt(_at + _controlFrames) - _pitchRatio) / _controlFrames;
      if (_filter != null && !_fadeFilter && _filterEnvelope != 0) {
        _filter!.setFrequency(math.min(18000, _cutoff * (1 + _filterEnvelope * _filterMix)));
      }
    }
    final arp = _arp;
    final ratio = _pitchRatio * (arp == null || arp.isEmpty ? 1 : arp[(_at ~/ _arpFrames) % arp.length]);
    var sample = 0.0;
    if (_noiseOnly) {
      sample = _noiseSample(ratio);
    } else {
      for (final oscillator in _oscillators) { sample += oscillator.next(ratio, _fmValue); }
      if (_partial != null && _at < _partial[2] * 5 * rate) {
        sample += _Tables.sine(_partialPhase) * _partialValue;
        _partialPhase = (_partialPhase + _base * _partial[0] / rate) % 1;
        _partialValue *= _partialDecay;
      }
    }
    if (_breath != null) {
      final noise = _noiseSample(1);
      sample += _breathFilter!.next(noise) * _breathValue;
      _breathValue = _at >= _end ? _breathValue * _release :
        _breath[0] * .35 + (_breathValue - _breath[0] * .35) * _breathDecay;
    }
    if (_filter != null) {
      final dark = _filter!.next(sample);
      sample = _brightFilter == null ? dark : dark + (_brightFilter!.next(sample) - dark) * _filterMix;
    }
    if (_drive != null) { sample = _Tables.lookup(_drive, sample.clamp(-1.0, 1.0).toDouble() * .5 + .5); }
    final trem = _tremolo;
    if (trem != null) { sample *= 1 - trem[1] / 2 + _Tables.sine(_at * trem[0] / rate) * trem[1] / 2; }
    sample *= _amplitude;
    if (_reverse) {
      _amplitude = _at < _end ? math.min(_level, _amplitude * _reverseRise) : _amplitude * _reverseRelease;
    } else if (_at < _top) {
      _amplitude = _peak * (_at + 1) / _top;
    } else if (_at < _end) {
      _amplitude = _sustain + (_amplitude - _sustain) * _decay;
    } else { _amplitude *= _release; }
    if (_echo != null) {
      final delayed = _echo![_echoAt] * _feedback;
      _echo![_echoAt] = sample + delayed;
      sample += delayed;
      _echoAt = (_echoAt + 1) % _echo!.length;
    }
    _fmValue = (_fm?[1] ?? 0) * .15 + (_fmValue - (_fm?[1] ?? 0) * .15) * _fmDecay;
    _pitchRatio += _pitchDelta; _filterMix *= _filterMixDecay; _at++;
    return sample;
  }
  double _noiseSample(double ratio) {
    final data = _noise!;
    final at = _noiseAt.floor(), fraction = _noiseAt - at;
    final value = data[at % data.length] * (1 - fraction) + data[(at + 1) % data.length] * fraction;
    _noiseAt = (_noiseAt + ratio) % data.length;
    return value;
  }
}

class _Oscillator {
  _Oscillator(int program, Object wave, this.rate, this.frequency, this.gain,
    double detune, double phase, this.fm) : _phase = phase % 1 {
    _detune = math.pow(2, detune / 1200).toDouble();
    _phase = (phase * _detune) % 1;
    _fmPhase = (phase * (fm?[0] ?? 0)) % 1;
    _table = _Tables.wave(program, wave, rate, frequency * _detune);
  }
  final int rate;
  final double frequency, gain;
  final List<double>? fm;
  late final double _detune;
  late final Float64List _table;
  double _phase, _fmPhase = 0;
  double next(double ratio, double index) {
    final sample = _Tables.lookup(_table, _phase) * gain;
    var hz = frequency;
    if (fm != null) {
      hz += frequency * index * _Tables.sine(_fmPhase);
      _fmPhase = (_fmPhase + math.min(frequency * fm![0], rate * .5) / rate) % 1;
    }
    hz *= _detune * ratio;
    hz = hz.clamp(-rate * .5, rate * .5).toDouble();
    _phase = (_phase + hz / rate) % 1;
    return sample;
  }
}

class _Biquad {
  _Biquad(this.rate, double frequency, this.q, this.bandpass) { setFrequency(frequency); }
  final int rate;
  final double q;
  final bool bandpass;
  double b0 = 0, b1 = 0, b2 = 0, a1 = 0, a2 = 0, z1 = 0, z2 = 0;
  void setFrequency(double frequency) {
    final w = 2 * math.pi * frequency.clamp(1.0, rate * .499) / rate;
    // Web Audio expresses low/high-pass Q in dB, band-pass Q is linear.
    final quality = bandpass ? q : math.pow(10, q / 20).toDouble();
    final c = math.cos(w), alpha = math.sin(w) / (2 * quality), a = 1 + alpha;
    b0 = (bandpass ? alpha : (1 - c) / 2) / a;
    b1 = bandpass ? 0 : (1 - c) / a;
    b2 = (bandpass ? -alpha : (1 - c) / 2) / a;
    a1 = -2 * c / a; a2 = (1 - alpha) / a;
  }
  double next(double input) {
    final output = b0 * input + z1;
    z1 = b1 * input - a1 * output + z2; z2 = b2 * input - a2 * output;
    return output;
  }
}

class _Tables {
  static final _sine = Float64List.fromList(List.generate(2049, (i) => math.sin(i * 2 * math.pi / 2048)));
  static final _waves = <String, Float64List>{};
  static final _normalization = <String, double>{};
  static double sine(double phase) => lookup(_sine, phase % 1);
  static double lookup(Float64List data, double phase) {
    final x = phase * (data.length - 1), i = x.floor();
    if (i >= data.length - 1) { return data.last; }
    return data[i] + (data[i + 1] - data[i]) * (x - i);
  }
  static Float64List wave(int program, Object wave, int rate, double hz) {
    if (wave == 'sine') { return _sine; }
    final available = math.max<int>(1, (rate * .49 / hz).floor());
    // At most 128 cached tables (~2 MiB). Tables retain instrument-specific
    // harmonic spectra; high notes discard harmonics above Nyquist.
    final cap = wave is List ? math.min<int>(available, wave.length) : math.min<int>(available, 64);
    final name = wave is List ? 'gm$program' : wave.toString(), key = '$name:$cap';
    final cached = _waves.remove(key);
    if (cached != null) { _waves[key] = cached; return cached; }
    final harmonics = wave is List ? wave.map((v) => (v as num).toDouble()).toList() :
      List<double>.generate(64, (i) {
        final n = i + 1;
        if (wave == 'square') { return n.isOdd ? 1 / n : 0; }
        if (wave == 'triangle') { return n.isOdd ? (i % 4 == 0 ? 1 : -1) / (n * n) : 0; }
        return (n.isOdd ? 1 : -1) / n;
      });
    double value(int i, int count) {
      var sum = 0.0;
      for (var n = 0; n < count; n++) { sum += harmonics[n] * _sine[(i * (n + 1)) & 2047]; }
      return sum;
    }
    final norm = _normalization.putIfAbsent(name, () {
      var peak = 0.0;
      for (var i = 0; i < 2048; i++) { peak = math.max(peak, value(i, harmonics.length).abs()); }
      return math.max(.000001, peak);
    });
    final table = Float64List.fromList(List.generate(2049, (i) => value(i & 2047, cap) / norm));
    _waves[key] = table;
    if (_waves.length > 128) { _waves.remove(_waves.keys.first); }
    return table;
  }
}

/// Original master gain and soft-clip knee; avoids compressing quiet samples.
double meshseqMasterSample(double sample) {
  final value = sample * 1.4, magnitude = value.abs();
  if (magnitude <= .8) { return value; }
  final shaped = .8 + .12 * _Tables.lookup(_masterCurve, ((magnitude - .8) / 1.92).clamp(0.0, 1.0).toDouble());
  return value < 0 ? -shaped : shaped;
}
final _masterCurve = Float64List.fromList(List.generate(2049, (i) => _tanh(i * 16 / 2048)));
