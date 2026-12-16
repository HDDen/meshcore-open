// meshseq revision 4, adapted from the MIT reference by gurton-thego.
// Reference and license: third_party/meshseq/. Audio timbres are independent.
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

typedef MeshseqMap = Map<String, dynamic>;

class MeshseqSong {
  MeshseqSong(this.data, this.payload);
  final MeshseqMap data;
  final Uint8List payload;
  List<MeshseqMap> get parts => (data['parts'] as List).cast<MeshseqMap>();
  MeshseqMap get drums => data['drums'] as MeshseqMap;
  int get bar => data['bar'] != 0 ? data['bar'] as int : 4 * (data['spq'] as int);
  int get patternSteps => bar * (drums['bars'] as int);
  double get stepSeconds => 60 / (data['bpm'] as int) / (data['spq'] as int);
  late final int lengthSteps = _measureLength();
  int _measureLength() {
    var length = 0;
    for (final voice in parts) {
      length = math.max(length, voice['end'] as int? ?? 0);
      for (final n in voice['notes'] as List) { length = math.max(length, (n['s'] + n['l']) as int); }
    }
    final plan = drumPlan();
    return math.max(length, plan == null ? 0 : patternSteps * (plan['order'] as List).length);
  }
  late final double seconds = lengthSteps * 60 / (data['bpm'] as int) / (data['spq'] as int);
  late final double playSeconds = swung(lengthSteps) * stepSeconds;
  bool get loops => data['loop'] == true && seconds >= 1;
  double get swingUnit {
    final spq = data['spq'] as int;
    final unit = spq / (data['swing16'] == true ? 4 : 2);
    return (data['swing'] as int? ?? 0) > 0 && spq % 3 != 0 && unit >= 1 && unit == unit.roundToDouble() ? unit : 0;
  }
  double swung(num step) {
    final u = swingUnit;
    if (u == 0) { return step.toDouble(); }
    final pickup = data['pickup'] as int? ?? 0;
    final lead = pickup > 0 && pickup < bar ? bar - pickup : 0;
    final shift = u * math.min(data['swing'] as int, 100) / 300;
    final x = (step + lead) % (2 * u);
    return step + (x <= u ? x * (u + shift) / u : u + shift + (x - u) * (u - shift) / u) - x;
  }
  late final MeshseqMap? _drumPlan = _makeDrumPlan();
  MeshseqMap? drumPlan() => _drumPlan;
  MeshseqMap? _makeDrumPlan() {
    final extra = drums['extra'] as List;
    var order = (drums['order'] as List).cast<int>().where((x) => x >= 0 && x <= extra.length && x < 8).toList();
    if (order.isEmpty) { order = [0]; }
    final used = order.where((x) => x > 0).toSet().toList()..sort();
    final patterns = [drums['hits'], for (final x in used) extra[x - 1]];
    if (!patterns.any((p) => (p as List).any((h) => (h as List).any((s) => (s as int) < patternSteps)))) { return null; }
    final soft = drums['extraSoft'] as List;
    return {'patterns': patterns, 'soft': [drums['soft'], for (final x in used) x <= soft.length ? soft[x - 1] : MeshseqCodec.emptyHits()],
      'order': [for (final x in order) x == 0 ? 0 : used.indexOf(x) + 1]};
  }
  List<List<int>> drumEvents() {
    final plan = drumPlan();
    if (plan == null) { return []; }
    final out = <List<int>>[], order = (plan['order'] as List).cast<int>();
    final length = lengthSteps;
    for (var slot = 0, at = 0; at < length; slot++, at += patternSteps) {
      final j = order[slot % order.length];
      final hits = plan['patterns'][j] as List, soft = plan['soft'][j] as List;
      for (var k = 0; k < 8; k++) {
        for (final s in (hits[k] as List).cast<int>()) {
          if (s < patternSteps && at + s < length) { out.add([at + s, k, (soft[k] as List).contains(s) ? 1 : 0]); }
        }
      }
    }
    out.sort((a, b) { final c = a[0].compareTo(b[0]); return c == 0 ? a[1].compareTo(b[1]) : c; });
    return out;
  }
}

class MeshseqToken {
  const MeshseqToken(this.start, this.end, this.text, this.song);
  final int start, end;
  final String text;
  final MeshseqSong song;
}

class MeshseqDatagram {
  const MeshseqDatagram(this.name, this.time, this.song);
  final String name;
  final int time;
  final MeshseqSong song;
}

abstract final class MeshseqCodec {
  static const dataType = 0x0180;
  static const prefix = 'sq1:';
  static const _alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!#\$%&()*+,./:;<=>?@[]^_`{|}~"';
  static final _drop = RegExp(r'[\u0009-\u000d\u001c-\u0020\u0085\u00a0\u1680\u2000-\u200d\u2028\u2029\u202f\u205f-\u2060\u3000\ufeff]+');
  static const _space = r'\u0009-\u000d\u0020\u0085\u00a0\u1680\u2000-\u200a\u2028\u2029\u202f\u205f\u3000';
  static final _tokens = RegExp('(?:^|[$_space])(sq1:[^$_space]*)');
  // Bounded cache also covers ordinary messages; no repeated parsing on rebuild.
  static final _cache = <String, List<MeshseqToken>>{};
  static int _cacheUnits = 0;
  static String cleanText(String text) => text.replaceAll(RegExp(r'[\u201c\u201d\u201e\u201f\u2033\u02ba]'), '"')
      .replaceAll('\u2026', '...').replaceAll(_drop, '');
  static String cleanMessage(String text) {
    final s = text.replaceAll(RegExp(r'[\t\n\r\v\f\u2028\u2029]'), ' ')
        .replaceAll(RegExp(r'[\u0000-\u001f\u007f-\u009f\u061c\u200e\u200f\u202a-\u202e\u2066-\u2069\ufeff]'), '')
        .replaceAll(RegExp(' {2,}'), ' ').trim();
    return String.fromCharCodes(s.runes.take(40)).trim();
  }
  static String cleanName(String name) => String.fromCharCodes(cleanMessage(name).runes.take(32)).trim();
  static String base91(Uint8List bytes) {
    var b = 0, n = 0;
    final out = StringBuffer();
    for (final byte in bytes) {
      b |= byte << n; n += 8;
      if (n > 13) {
        var v = b & 8191;
        if (v > 88) { b >>= 13; n -= 13; } else { v = b & 16383; b >>= 14; n -= 14; }
        out.write(_alphabet[v % 91]); out.write(_alphabet[v ~/ 91]);
      }
    }
    if (n > 0) { out.write(_alphabet[b % 91]); if (n > 7 || b > 90) { out.write(_alphabet[b ~/ 91]); } }
    return out.toString();
  }
  static Uint8List textBytes(String text) {
    if (text.length > 200000) { throw const FormatException('meshseq input too large'); }
    final s = cleanText(text);
    if (!s.startsWith(prefix)) { throw const FormatException('meshseq prefix'); }
    final body = s.substring(4), out = <int>[];
    var v = -1, b = 0, n = 0;
    for (final ch in body.split('')) {
      final c = _alphabet.indexOf(ch);
      if (c < 0) { throw const FormatException('meshseq alphabet'); }
      if (v < 0) { v = c; } else {
        v += c * 91; b |= v << n; n += (v & 8191) > 88 ? 13 : 14;
        do { out.add(b & 255); b >>= 8; n -= 8; } while (n > 7);
        v = -1;
      }
    }
    if (v >= 0) { out.add((b | (v << n)) & 255); }
    final bytes = Uint8List.fromList(out);
    if (base91(bytes) != body) { throw const FormatException('meshseq noncanonical text'); }
    return bytes;
  }
  static MeshseqSong decodeText(String text) => decode(textBytes(text));
  static String textFromBytes(Uint8List bytes) => '$prefix${base91(bytes)}';
  static List<MeshseqToken> find(String text) {
    if (!text.contains(prefix) || text.length > 200000) { return const []; }
    final cached = _cache.remove(text);
    if (cached != null) { _cache[text] = cached; return cached; }
    final found = <MeshseqToken>[];
    for (final match in _tokens.allMatches(text)) {
      var token = match.group(1)!;
      final start = match.end - token.length;
      for (var cut = 0; cut < 2; cut++) {
        if (cut == 1) {
          if (token.isEmpty || !'.,)!?:"'.contains(token[token.length - 1])) { break; }
          token = token.substring(0, token.length - 1);
        }
        try { found.add(MeshseqToken(start, start + token.length, token, decodeText(token))); break; } on FormatException { /* Ordinary text. */ }
      }
    }
    final result = List<MeshseqToken>.unmodifiable(found);
    // Expanded repeat data can be much larger than its source text.
    final weight = text.length + found.fold<int>(0, (n, t) => n + t.song.payload.length * 8 + (t.song.drums['order'] as List).length * 8 + t.song.parts.fold<int>(0, (m, v) => m + (v['notes'] as List).length * 96));
    if (weight <= 4000000) {
      while (_cache.isNotEmpty && (_cache.length >= 96 || _cacheUnits + weight > 4000000)) {
        final key = _cache.keys.first;
        _cacheUnits -= _weights.remove(key)!; _cache.remove(key);
      }
      _cache[text] = result; _weights[text] = weight; _cacheUnits += weight;
    }
    return result;
  }
  static final _weights = <String, int>{};
  static bool contains(String text) => text.contains(prefix) && find(text).isNotEmpty;
  static MeshseqSong? standalone(String text) {
    if (text.length > 200000 || !text.trimLeft().startsWith(prefix)) { return null; }
    final cleaned = cleanText(text);
    final tokens = find(cleaned);
    return tokens.length == 1 && tokens.first.start == 0 && tokens.first.end == cleaned.length ? tokens.first.song : null;
  }
  static List<List<int>> emptyHits() => List.generate(8, (_) => <int>[]);
  static MeshseqMap _voice(int k) {
    const extra = [[60,4],[48,89],[60,11],[60,73],[48,48],[60,56],[28,33],[48,24]];
    return {'base': k == 0 ? 60 : k == 1 ? 31 : extra[k - 2][0],
      'voice': k == 0 ? 81 : k == 1 ? 38 : extra[k - 2][1], 'notes': <MeshseqMap>[]};
  }
  static MeshseqSong decode(Uint8List bytes) {
    if (bytes.length < 3 || bytes.length > 131072 || bytes[0] >> 4 != 4 || bytes[0] & 15 == 0) {
      throw const FormatException('meshseq header');
    }
    final r = _Reader(bytes), header = bytes[2];
    r.at = 3;
    final parts = [_voice(0), _voice(1)];
    final drums = <String,dynamic>{'bars': ((header >> 5) & 3) + 1, 'hits': emptyHits(), 'extra': <dynamic>[], 'order': <int>[], 'soft': emptyHits(), 'extraSoft': <dynamic>[]};
    final data = <String,dynamic>{'spq': bytes[0] & 15, 'bpm': bytes[1] + 40, 'bar': 0, 'parts': parts, 'drums': drums, 'active': 0};
    if (header & 128 != 0) { data['loop'] = true; }
    if (header & 8 != 0) { data['bar'] = r.byte(); if (data['bar'] == 0) { throw const FormatException('meshseq bar'); } }
    final song = MeshseqSong(data, Uint8List.fromList(bytes));
    void readVoice(MeshseqMap v) {
      v['base'] = r.byte(); v['voice'] = r.byte() & 127;
      if ((v['base'] as int) > 99) { throw const FormatException('meshseq pitch'); }
      final end = r.atAfter(r.count()), ev = <List<int>>[];
      const durations = [1,2,3,4,6,8,12,16];
      while (r.at < end) {
        final x = r.byte(), code = x >> 3, d = x & 7;
        if (code == 30) {
          if (r.at >= end) { throw const FormatException('meshseq repeat'); }
          final y = r.byte(); int length, distance;
          if (y & 128 != 0) {
            if (r.at >= end) { throw const FormatException('meshseq repeat'); }
            final z = r.byte(); length = ((d << 6) | ((y >> 1) & 63)) + 2; distance = (((y & 1) << 8) | z) + 1;
          } else { length = ((d << 1) | ((y >> 6) & 1)) + 2; distance = (y & 63) + 1; }
          final from = ev.length - distance;
          if (from < 0) { throw const FormatException('meshseq repeat origin'); }
          for (var q = 0; q < length; q++) { ev.add(ev[from + q]); }
        } else { ev.add([code, durations[d]]); }
        if (ev.length > 65535) { throw const FormatException('meshseq events'); }
      }
      var current = 0, last = false;
      final notes = v['notes'] as List<MeshseqMap>;
      for (final e in ev) {
        if (e[0] == 31) { if (last) { notes.last['l'] += e[1]; } }
        else if (e[0] != 0) { notes.add({'s': current, 'l': e[1], 'p': (v['base'] as int) + e[0] - 1}); last = true; }
        else { last = false; }
        current += e[1];
      }
      final lastEnd = notes.fold<int>(0, (m,n) => math.max(m, (n['s'] + n['l']) as int));
      if (current > lastEnd) { v['end'] = current; }
    }
    List<List<int>> pattern() {
      final hits = emptyHits(), mask = r.byte(), p = song.patternSteps, count = (p + 7) ~/ 8;
      for (var k = 0; k < 8; k++) {
        if (mask & (1 << k) == 0) { continue; }
        final start = r.at; r.atAfter(count);
        for (var s = 0; s < p; s++) { if (bytes[start + (s >> 3)] & (1 << (s & 7)) != 0) { hits[k].add(s); } }
        r.at += count;
      }
      return hits;
    }
    for (var k = 0; k < 2; k++) { if (header & (1 << k) != 0) { readVoice(parts[k]); } }
    if (header & 4 != 0) { drums['hits'] = pattern(); }
    if (header & 16 == 0 && r.at != bytes.length) { throw const FormatException('meshseq trailing bytes'); }
    final seen = <int>{}, levels = <int,int>{}, soft = <int,List<List<int>>>{}, groups = <int>[], fast = <List<int>>[];
    var glide = 0;
    while (header & 16 != 0 && r.at < bytes.length) {
      final type = r.byte(), size = r.count(), end = r.atAfter(size);
      if (type >= 1 && type <= 10 && !seen.add(type)) { throw const FormatException('meshseq repeated block'); }
      r.limit = end;
      if (type == 1 && size > 0) {
        final k = r.byte(); if (k > 7) { throw const FormatException('meshseq patterns'); }
        drums['extra'] = List.generate(k, (_) => pattern());
        final order = <int>[];
        while (r.at < end) { final b = r.byte(); order.addAll(List.filled((b & 31) + 1, b >> 5 <= k ? b >> 5 : 0)); }
        drums['order'] = order;
      } else if (type == 2 && size > 0) {
        final mask = r.byte();
        for (var k = 0; k < 8; k++) {
          if (mask & (1 << k) == 0) { continue; }
          while (parts.length < k + 3) { parts.add(_voice(parts.length)); }
          readVoice(parts[k + 2]);
        }
      } else if (type == 3) {
        while (r.at < end) { final b = r.byte(); levels[b >> 4] = b & 15; }
      } else if (type == 4) {
        while (r.at < end) { final j = r.byte(); soft[j] = pattern(); }
      } else if (type == 5 && size > 0) {
        final pickup = r.byte(); if (pickup > 0 && pickup < song.bar) { data['pickup'] = pickup; }
      } else if (type == 6) {
        while (r.at + 1 < end) { groups.add(r.byte() | (r.byte() << 8)); }
      } else if (type == 7) {
        final m = cleanMessage(utf8.decode(bytes.sublist(r.at, end), allowMalformed: true)); if (m.isNotEmpty) { data['message'] = m; }
      } else if (type == 8 && size > 0) {
        final amount = r.byte(); if (amount > 0) { data['swing'] = math.min(amount, 100); if (size >= 2 && r.byte() == 1) { data['swing16'] = true; } }
      } else if (type == 9 && size >= 2) { glide |= r.byte() | (r.byte() << 8); }
      else if (type == 10) { while (r.at + 1 < end) { fast.add([r.byte(), r.byte()]); } }
      r.at = end; r.limit = bytes.length;
    }
    for (final entry in levels.entries) {
      if (entry.value >= 15) { continue; }
      if (entry.key == 15) { drums['level'] = entry.value; }
      else if (entry.key < parts.length) { parts[entry.key]['level'] = entry.value; }
    }
    final used = <int>{}, accepted = <List<int>>[];
    for (final mask in groups) {
      final ks = [for (var k = 0; k < parts.length; k++) if (mask & (1 << k) != 0 && (parts[k]['notes'] as List).isNotEmpty && !used.contains(k)) k];
      if (ks.length >= 2) { used.addAll(ks); accepted.add(ks); }
    }
    if (accepted.isNotEmpty) { data['groups'] = accepted; }
    for (var k = 0; k < parts.length; k++) { if (glide & (1 << k) != 0 && (parts[k]['notes'] as List).isNotEmpty) { parts[k]['glide'] = true; } }
    for (final f in fast) {
      for (final ks in accepted) { if (ks.contains(f[0]) && parts[ks.first]['fast'] == null) { parts[ks.first]['fast'] = math.max(10, f[1] == 0 ? 20 : f[1]); break; } }
    }
    for (final e in soft.entries) {
      final extra = drums['extra'] as List, extraSoft = drums['extraSoft'] as List;
      if (e.key > extra.length) { continue; }
      final pat = e.key == 0 ? drums['hits'] as List : extra[e.key - 1] as List;
      final filtered = [for (var k = 0; k < 8; k++) e.value[k].where((s) => (pat[k] as List).contains(s)).toList()];
      if (e.key == 0) { drums['soft'] = filtered; } else {
        while (extraSoft.length < e.key) { extraSoft.add(emptyHits()); }
        extraSoft[e.key - 1] = filtered;
      }
    }
    if (song.lengthSteps == 0 || song.seconds > 600) { throw const FormatException('meshseq duration'); }
    return song;
  }
  static Uint8List wrap(Uint8List payload, String name, int time) {
    final n = utf8.encode(cleanName(name));
    if (n.length > 64) { throw const FormatException('meshseq sender name exceeds 64 bytes'); }
    return Uint8List.fromList([n.length, ...n, 0x44, time & 255, (time >> 8) & 255, (time >> 16) & 255, (time >> 24) & 255, ...payload]);
  }
  static MeshseqDatagram? unwrap(Uint8List bytes) {
    final r = _Reader(bytes); var n = r.byte() & 127;
    if (bytes[0] & 128 != 0) { final high = r.byte(); if (high == 0 || high & 128 != 0) { throw const FormatException('meshseq name length'); } n |= high << 7; }
    if (n > 64) { throw const FormatException('meshseq name length'); }
    final end = r.atAfter(n), name = cleanName(utf8.decode(bytes.sublist(r.at, end), allowMalformed: true)); r.at = end;
    final format = r.byte(); if (format >> 4 != 4) { return null; }
    var time = 0; for (var k = 0; k < 4; k++) { time |= r.byte() << (8 * k); }
    if (r.at >= bytes.length || bytes[r.at] >> 4 != format & 15) { throw const FormatException('meshseq revision mismatch'); }
    return MeshseqDatagram(name, time, decode(Uint8List.sublistView(bytes, r.at)));
  }
}

class _Reader {
  _Reader(this.bytes) : limit = bytes.length;
  final Uint8List bytes;
  int at = 0, limit;
  int atAfter(int count) { if (at + count > limit) { throw const FormatException('meshseq truncated'); } return at + count; }
  int byte() { atAfter(1); return bytes[at++]; }
  int count() { final low = byte(); if (low & 128 == 0) { return low; } final high = byte(); if (high & 128 != 0) { throw const FormatException('meshseq count'); } return (low & 127) | (high << 7); }
}
