/*
 * sq1-player.js: reference decoder and synth for meshseq "sq1:" sequences.  Codec revision 4, frozen at 1.0.
 *
 * Plain JavaScript, no dependencies, no DOM. Works as a <script> (sets window.SQ1), as a CommonJS module, or
 * pasted into anything with Web Audio. The decoder (and encoder) need no audio at all.
 *
 *   const song = SQ1.decodeText("sq1:#fKAyc7W0pXd1Em&+\"uJPY\"");     // the ringtone demo
 *   const ctx = new AudioContext();                          // create or resume it from a tap/click
 *   const out = SQ1.output(ctx);                             // a soft clipper into the speakers
 *   await SQ1.fit(out, song);                                // optional, recommended: turns a song down just enough
 *                                                            //   that its loudest moment won't distort (renders it
 *                                                            //   silently first; a fraction of a second)
 *   const end = SQ1.play(ctx, song, out);                    // starts one pass, returns its end time
 *   // play(ctx, song, out, when): call again at `end` with the same `out` to loop (when SQ1.loops(song)); SQ1.stop(out) stops.
 *   // Notes are rendered about 1.5 s ahead, off the real-time audio thread, so busy songs play smoothly on
 *   //   phones. play(ctx, song, out, when, { live: true }) synthesizes every note in real time instead.
 *   // Pasted text is cleaned first (curly quotes, "…", spaces and line breaks), see SQ1.cleanText.
 *
 * play() uses the same synth as the meshseq composer: its own small recipe for each of the 128 General MIDI
 * instruments, so they all sound different from each other, plus a synthesized 8-sound kit. Instrument numbers are requests, not promises: a client may render them with real
 * samples, a simpler synth, or plain beeps. Pitches, timing and drum hits must be played as written.
 *
 * Format spec: SPEC.md in the meshseq repo. Same bytes as the meshseq composer and meshseq.py.
 * Chat apps: SQ1.findSequences(message) finds the sequences in a message; SQ1.unwrapDatagram reads a 0x0180 datagram.
 */
(function (root) {
"use strict";
const DUR = [1, 2, 3, 4, 6, 8, 12, 16];
const VERSION = "1.0.0"; // this player's release (a pinned copy: cdn.jsdelivr.net/gh/gurton-thego/meshseq@v1.0.0/site/sq1-player.js)
const PREFIX = "sq1:", DEFAULT_VOICE = 81;
const clamp = (v, a, b) => Math.max(a, Math.min(b, v));

// ---------------------------------------------------------------- codec
// sq1, revision 4: the core (two voices and looping drums) and extension blocks (SPEC.md has all ten types).
// Header: [rev<<4 | grid steps per beat] [tempo - 40] [parts]
//   parts bit 0 voice 1, bit 1 voice 2, bit 2 drums, bit 3 a bar-length byte follows the header,
//   bit 4 extension blocks follow the drums, bits 5-6 drum pattern length in bars minus 1 (1-4 bars),
//   bit 7 loop: the sequence is meant to repeat until stopped
// Bar length (only when bit 3 is set): 1 byte, steps per bar 1-255. Otherwise a bar is 4 beats.
// Voice: [lowest note] [GM instrument] [byte count n: 1 byte if under 128, else 2 (low 7 bits | 0x80, then n >> 7)] [n event bytes]
//   event: pitch code (bits 7-3) + length index (bits 2-0)
//   pitch code 0 rest, 1-29 a note in the 29-semitone range, 30 repeat, 31 tie
//   repeat, short (2 bytes, second byte's top bit 0): copy 2-17 events from 1-64 events back
//   repeat, long (3 bytes, second byte's top bit 1): copy 2-513 events from 1-512 events back
// Drums: [sound mask] then, per sound in the mask, a step bitmap (step k = bit k%8 of byte k/8)
// Extensions (only when bit 4 is set): blocks of [type] [length, same 1-2 byte form as a voice count] [data] to the end.
//   A player skips any type it doesn't know. Type 1, drum arrangement: [K extra patterns, 0-7], then each
//   pattern as [sound mask][bitmaps], then the running order to the end of the block, one byte per run:
//   pattern index (0 = the main pattern) << 5 | (run length - 1). The order loops for the length of the sequence.
//   Type 2, more voices: [mask, bit k = voice k + 3 is present], then each present voice exactly like a core voice.
//   Type 3, levels: one byte per part that isn't at full level: part << 4 | level. Part 0-9 is voice 1-10, 15 the drums;
//   level 0-14 is 30 dB to 2 dB below full, in 2 dB steps (15, full, is never written).
//   Type 4, soft drum hits: groups of [pattern index] [sound mask] [a step bitmap per sound]; a set bit makes that
//   hit soft (10 dB below full). Hits that aren't marked play at full, as they would for a player without it.
const REV = 4, SPAN = 29, REP = 30, TIE = 31, SHORT_DIST = 64, SHORT_REP = 17, MAXDIST = 512, MAXREP = 513, MAXBYTES = 16383;
const EXT_ARRANGE = 1, MAXPATS = 8, EXT_VOICES = 2, MAXVOICES = 10, MAXEVENTS = 65535, EXT_LEVELS = 3, EXT_SOFT = 4, EXT_PICKUP = 5, EXT_GROUPS = 6, EXT_MESSAGE = 7, MESSAGE_MAX = 40, EXT_SWING = 8, EXT_GLIDE = 9, EXT_FAST = 10, FAST_MS = 20, FAST_MIN = 10, EXT_LAST = 10, MAX_SECONDS = 600, MIN_LOOP_SECONDS = 1, GLIDE_SEC = 0.072, GLIDE_PER = 0.008, GLIDE_MAX = 0.16;
// part levels 0-15: 15 is full, each step below is 2 dB quieter. Soft drum hits play 10 dB below full.
const FULL_LEVEL = 15, SOFT_GAIN = Math.pow(10, -10 / 20);
const levelGain = (L) => L == null || L >= FULL_LEVEL ? 1 : Math.pow(10, -(FULL_LEVEL - Math.max(0, L)) * 2 / 20);
// what a new voice 3-10 starts as: a lowest note and an instrument, so each added voice sounds different
const EXTRA_VOICES = [[60, 4], [48, 89], [60, 11], [60, 73], [48, 48], [60, 56], [28, 33], [48, 24]];
const KIT = ["kick", "snare", "closed hat", "open hat", "clap", "low block", "high block", "crash"];
const KIT_GM = [36, 38, 42, 46, 39, 77, 76, 49];
const lastNoteEnd = (notes) => notes.reduce((m, n) => Math.max(m, n.s + n.l), 0);
const barSteps = (song) => song.bar || 4 * song.spq;
const patSteps = (song) => song.drums.bars * barSteps(song);
const emptyVoice = (k) => k >= 2 ? { base: EXTRA_VOICES[(k - 2) % 8][0], voice: EXTRA_VOICES[(k - 2) % 8][1], notes: [] }
  : k ? { base: 31, voice: 38, notes: [] } : { base: 60, voice: DEFAULT_VOICE, notes: [] };
const emptyHits = () => [[], [], [], [], [], [], [], []];
// hits: the main pattern; extra: more patterns (each 8 hit lists); order: running order of pattern indices, 0 = main ([] = loop the main one)
// soft / extraSoft: which of those hits are soft, in the same shape; level: the drums' level (missing = full)
const emptyDrums = () => ({ bars: 2, hits: emptyHits(), extra: [], order: [], soft: emptyHits(), extraSoft: [] });
const emptySong = () => ({ spq: 4, bpm: 120, bar: 0, parts: [emptyVoice(0), emptyVoice(1)], drums: emptyDrums(), active: 0 });
const voiceLength = (v) => Math.max(lastNoteEnd(v.notes), v.end || 0);
const varint = (n) => n < 128 ? [n] : [0x80 | (n & 0x7F), n >> 7];
function hitsMask(hits, P) {
  let mask = 0;
  hits.forEach((h, k) => { if (h.some((s) => s < P)) mask |= 1 << k; });
  return mask;
}
const drumMask = (song) => hitsMask(song.drums.hits, patSteps(song));
// The drums as they play: the patterns in use (main first) and the running order over them.
// Unused patterns are dropped and the rest renumbered; null when no pattern has a hit.
function drumPlan(song) {
  const d = song.drums, P = patSteps(song), extra = d.extra || [];
  let order = (d.order || []).filter((x) => x === 0 || (x > 0 && x <= extra.length && x < MAXPATS));
  if (!order.length) order = [0];
  const used = [...new Set(order.filter((x) => x))].sort((a, b) => a - b);
  const pats = [d.hits, ...used.map((x) => extra[x - 1])];
  const softs = [d.soft || emptyHits(), ...used.map((x) => (d.extraSoft || [])[x - 1] || emptyHits())];
  order = order.map((x) => x ? used.indexOf(x) + 1 : 0);
  const masks = pats.map((h) => hitsMask(h, P));
  if (!masks.some((m) => m)) return null;
  return { P, pats, softs, masks, order };
}
const drumLength = (song) => { const p = drumPlan(song); return p ? p.P * p.order.length : 0; };
// the sequence is as long as its longest part: a voice (with any trailing rest) or one pass of the drum running order
function songLength(song) {
  return Math.max(drumLength(song), ...song.parts.map(voiceLength));
}
// every drum hit in the first `total` steps, as [step, sound, soft (1) or full (0)]
function drumEvents(song, total) {
  const p = drumPlan(song), out = [];
  if (!p) return out;
  const softSets = p.softs.map((h) => h.map((steps) => new Set(steps)));
  for (let slot = 0, t0 = 0; t0 < total; slot++, t0 += p.P) {
    const j = p.order[slot % p.order.length], h = p.pats[j];
    h.forEach((steps, k) => { for (const s of steps) if (s < p.P && t0 + s < total) out.push([t0 + s, k, softSets[j][k].has(s) ? 1 : 0]); });
  }
  return out.sort((a, b) => a[0] - b[0] || a[1] - b[1]);
}

// A pickup (extension 5) only says where the bar lines fall: the bytes, and what plays, start at the sequence's first
// step either way. Editors show bars where they belong, so they work on a "musical" copy that starts at the first bar
// line: storedOf turns that into the song to encode, musicalOf turns a decoded song back. Players don't need either.
const leadOf = (song) => { const q = song.pickup | 0, bar = barSteps(song); return q > 0 && q < bar ? bar - q : 0; };
// musical -> stored: notes move back by the lead (the part of the first bar before the music starts). drum patterns,
// written against the bars, are re-cut to start at the lead: each slot of the running order becomes the end of its
// pattern followed by the start of the next one (a plain looping pattern is simply rotated)
function storedOf(m) {
  const lead = leadOf(m);
  if (!lead) return m;
  const s = JSON.parse(JSON.stringify(m)), d = s.drums, P = patSteps(s);
  for (const v of s.parts) {
    v.notes = v.notes.filter((n) => n.s >= lead).map((n) => ({ ...n, s: n.s - lead }));
    if (v.end) v.end = Math.max(0, v.end - lead);
  }
  const pats = [d.hits, ...(d.extra || [])], softs = [d.soft || emptyHits(), ...(d.extraSoft || [])];
  const order = (d.order || []).length ? d.order.map((x) => (x < pats.length ? x : 0)) : [0];
  const keys = new Map(), outP = [], outS = [], outOrder = [];
  const piece = (src, a, b) => {
    const h = emptyHits();
    for (let k = 0; k < 8; k++) {
      for (const st of (src[a] || emptyHits())[k]) if (st >= lead && st < P) h[k].push(st - lead);
      for (const st of (src[b] || emptyHits())[k]) if (st < lead) h[k].push(st + P - lead);
    }
    return h;
  };
  order.forEach((a, i) => {
    const b = order[(i + 1) % order.length], key = a + ":" + b;
    if (!keys.has(key)) { keys.set(key, outP.length); outP.push(piece(pats, a, b)); outS.push(piece(softs, a, b)); }
    outOrder.push(keys.get(key));
  });
  if (outP.length > MAXPATS) throw new Error(`with a pickup, this running order needs ${outP.length} drum patterns, more than the ${MAXPATS} a sequence can hold.`);
  d.hits = outP[0]; d.soft = outS[0]; d.extra = outP.slice(1); d.extraSoft = outS.slice(1);
  d.order = (d.order || []).length ? outOrder : [];
  return s;
}
// stored -> musical: notes move forward by the lead, and the drums are read back in bar-aligned windows
function musicalOf(x) {
  const lead = leadOf(x);
  if (!lead) return x;
  const m = JSON.parse(JSON.stringify(x)), d = m.drums, P = patSteps(m), period = drumLength(x);
  for (const v of m.parts) { v.notes = v.notes.map((n) => ({ ...n, s: n.s + lead })); if (v.end) v.end += lead; }
  if (period) {
    const slots = period / P, win = Array.from({ length: slots }, () => [emptyHits(), emptyHits()]);
    for (const [st, k, soft] of drumEvents(x, period)) {
      const t = (st + lead) % period, w = win[Math.floor(t / P)];
      w[0][k].push(t % P); if (soft) w[1][k].push(t % P);
    }
    const keys = new Map(), pats = [], order = [];
    for (const [h, sf] of win) {
      h.forEach((a) => a.sort((p, q) => p - q)); sf.forEach((a) => a.sort((p, q) => p - q));
      const key = JSON.stringify(h) + JSON.stringify(sf);
      if (!keys.has(key)) { keys.set(key, pats.length); pats.push([h, sf]); }
      order.push(keys.get(key));
    }
    d.hits = pats[0][0]; d.soft = pats[0][1];
    d.extra = pats.slice(1).map((p) => p[0]); d.extraSoft = pats.slice(1).map((p) => p[1]);
    d.order = slots > 1 ? order : [];
  }
  return m;
}

function splitSteps(n) {
  const out = [];
  while (n > 0) { let d = 1; for (const x of DUR) if (x <= n) d = x; out.push(d); n -= d; }
  return out;
}
function voiceEvents(v) {
  const notes = [...v.notes].sort((a, b) => a.s - b.s);
  const ev = []; let cur = 0;
  const rest = (to) => { for (const d of splitSteps(to - cur)) { ev.push({ code: 0, steps: d, start: cur, kind: "rest" }); cur += d; } };
  for (const n of notes) {
    if (n.s > cur) rest(n.s);
    let t = n.s;
    // a pitch outside the voice's range is moved into it by octaves; never let it collide with the repeat or tie codes
    const code = fold(n.p, v.base) - v.base + 1;
    splitSteps(n.l).forEach((d, i) => { ev.push({ code: i ? TIE : code, steps: d, start: t, kind: i ? "tie" : "note", note: n }); t += d; });
    cur = n.s + n.l;
  }
  if ((v.end || 0) > cur) rest(v.end);
  for (const e of ev) e.byte = (e.code << 3) | DUR.indexOf(e.steps);
  return ev;
}
// Greedy repeat search: at each event take the longest earlier match (ties go to the nearest one).
// A short repeat costs 2 bytes and a long one 3, so a repeat is only used when it covers more events than it costs.
function repeatBytes(L, D) {
  const x = L - 2, y = D - 1;
  if (L <= SHORT_REP && D <= SHORT_DIST) return [(REP << 3) | (x >> 1), ((x & 1) << 6) | y];
  return [(REP << 3) | (x >> 6), 0x80 | ((x & 63) << 1) | (y >> 8), y & 0xFF];
}
function packVoice(ev) {
  const bytes = [], toks = [];
  let i = 0;
  while (i < ev.length) {
    let bestL = 0, bestD = 0;
    for (let D = 1; D <= Math.min(MAXDIST, i); D++) {
      let L = 0;
      while (L < MAXREP && i + L < ev.length && ev[i - D + L].byte === ev[i + L].byte) L++;
      if (L > bestL) { bestL = L; bestD = D; if (L === MAXREP) break; }
    }
    if (bestL > (bestL <= SHORT_REP && bestD <= SHORT_DIST ? 2 : 3)) {
      const b = repeatBytes(bestL, bestD);
      let steps = 0; for (let q = i; q < i + bestL; q++) steps += ev[q].steps;
      toks.push({ kind: "repeat", start: ev[i].start, steps, bytes: b, from: ev[i - bestD].start, count: bestL });
      bytes.push(...b); i += bestL;
    } else {
      const e = ev[i];
      toks.push({ kind: e.kind, start: e.start, steps: e.steps, bytes: [e.byte], note: e.note });
      bytes.push(e.byte); i++;
    }
  }
  return { bytes, toks };
}
function patternBytes(hits, mask, P) {
  const nb = Math.ceil(P / 8), out = [mask];
  hits.forEach((h, k) => {
    if (!(mask & (1 << k))) return;
    const bm = new Array(nb).fill(0);
    for (const s of h) if (s < P) bm[s >> 3] |= 1 << (s & 7);
    out.push(...bm);
  });
  return out;
}
// The shortest running order that plays the same: when the voices outlast the order, a repeating order can shrink
// to one period, and a plain loop of the main pattern needs no arrangement at all.
function plainOrder(plan, voices) {
  let o = plan.order;
  const n = o.length;
  if (voices >= plan.P * n) {
    for (let p = 1; p < n; p++) if (n % p === 0 && o.every((x, i) => x === o[i % p])) { o = o.slice(0, p); break; }
  }
  if (o.length === 1 && o[0] === 0) return null;
  // the order may have dropped patterns: renumber what's left
  const used = [...new Set(o.filter((x) => x))].sort((a, b) => a - b);
  return { pats: [plan.pats[0], ...used.map((x) => plan.pats[x])], masks: [plan.masks[0], ...used.map((x) => plan.masks[x])],
    softs: [plan.softs[0], ...used.map((x) => plan.softs[x])], order: o.map((x) => x ? used.indexOf(x) + 1 : 0) };
}
// a soft-hits group for one pattern: only steps that are hits count. [] when the pattern has no soft hits
function softBytes(index, hits, soft, P) {
  const sets = hits.map((h) => new Set(h.filter((s) => s < P)));
  const marked = soft.map((steps, k) => steps.filter((s) => s < P && sets[k].has(s)));
  const mask = hitsMask(marked, P);
  return mask ? [index, ...patternBytes(marked, mask, P)] : [];
}
function encodeSong(song) {
  if (!(Number.isInteger(song.spq) && song.spq >= 1 && song.spq <= 15)) throw new Error("the grid must be 1 to 15 steps per quarter note.");
  for (const v of song.parts) if (v.notes.length && !(Number.isInteger(v.base) && v.base >= 0 && v.base <= 128 - SPAN)) throw new Error("a voice's lowest note must be 0 to 99.");
  const voices = song.parts.map((v) => { const ev = voiceEvents(v); return { v, ev, ...packVoice(ev) }; });
  const bar = clamp(Math.round(barSteps(song)), 1, 255), plan = drumPlan(song);
  const arr = plan && plainOrder(plan, Math.max(...song.parts.map(voiceLength)));
  let parts = 0, truncated = false;
  voices.forEach((x, k) => { if (k < 2 && x.ev.length) parts |= 1 << k; });
  let extra = 0;
  voices.forEach((x, k) => { if (k >= 2 && k < MAXVOICES && x.ev.length) extra |= 1 << (k - 2); });
  if (bar !== 4 * song.spq) parts |= 8;
  if (plan) parts |= 4 | ((clamp(song.drums.bars, 1, 4) - 1) << 5);
  // levels: voices that have notes and aren't at full, then the drums
  const levels = [];
  voices.forEach((x, k) => { const L = x.v.level; if (k < MAXVOICES && x.ev.length && L != null && L < FULL_LEVEL) levels.push((k << 4) | clamp(L, 0, 14)); });
  if (plan && song.drums.level != null && song.drums.level < FULL_LEVEL) levels.push((15 << 4) | clamp(song.drums.level, 0, 14));
  // soft hits, numbered the way the written patterns are
  const softData = [];
  if (plan) {
    const pats = arr ? arr.pats : [plan.pats[0]], softs = arr ? arr.softs : [plan.softs[0]];
    pats.forEach((h, j) => softData.push(...softBytes(j, h, softs[j], plan.P)));
  }
  const pickup = song.pickup | 0, hasPickup = pickup > 0 && pickup < bar;
  // voice groups: each a mask of the voices in it that have notes; a group needs two
  const groupData = [], fastData = [], fastVoices = new Set();
  for (const ks of song.groups || []) {
    let m = 0, n = 0;
    for (const k of ks) if (k < MAXVOICES && voices[k] && voices[k].ev.length && !(m & (1 << k))) { m |= 1 << k; n++; }
    if (n >= 2) {
      groupData.push(m & 0xFF, m >> 8);
      // fast arp (type 10): the group's lowest voice and the step time in ms
      const f = ks.map((k) => song.parts[k]).find((v) => v && v.fast);
      if (f) { fastData.push(Math.log2(m & -m), Math.max(FAST_MIN, Math.min(255, Math.round(+f.fast || FAST_MS)))); for (let k = 0; k < MAXVOICES; k++) if (m & (1 << k)) fastVoices.add(k); }
    }
  }
  const msgData = song.message ? [...utf8Encode(cleanMessage(song.message))] : []; // a message (type 7)
  const swing = Math.max(0, Math.min(100, Math.round(song.swing || 0))); // swing (type 8)
  let glideMask = 0; // glide (type 9): the voices that slide from note to note
  song.parts.forEach((v, k) => { if (v.glide && !fastVoices.has(k) && k < MAXVOICES && voices[k] && voices[k].ev.length && v.notes.length) glideMask |= 1 << k; }); // glide doesn't apply in a fast arp
  if (arr || extra || levels.length || softData.length || hasPickup || groupData.length || msgData.length || swing || glideMask || fastData.length) parts |= 16;
  if (song.loop) parts |= 128;
  const out = [(REV << 4) | song.spq, clamp(Math.round(song.bpm), 40, 295) - 40, parts];
  if (parts & 8) out.push(bar);
  const voiceBytes = (x) => {
    while (x.bytes.length > MAXBYTES) { const t = x.toks.pop(); x.bytes.length -= t.bytes.length; truncated = true; }
    return [x.v.base, x.v.voice & 0x7F, ...varint(x.bytes.length), ...x.bytes];
  };
  voices.forEach((x, k) => { if (k < 2 && parts & (1 << k)) out.push(...voiceBytes(x)); });
  if (plan) out.push(...patternBytes(plan.pats[0], plan.masks[0], plan.P));
  if (arr) {
    const data = [arr.pats.length - 1];
    for (let j = 1; j < arr.pats.length; j++) data.push(...patternBytes(arr.pats[j], arr.masks[j], plan.P));
    for (let i = 0; i < arr.order.length;) {
      let run = 1;
      while (run < 32 && arr.order[i + run] === arr.order[i]) run++;
      data.push((arr.order[i] << 5) | (run - 1)); i += run;
    }
    out.push(EXT_ARRANGE, ...varint(data.length), ...data);
  }
  if (extra) {
    const data = [extra];
    voices.forEach((x, k) => { if (k >= 2 && extra & (1 << (k - 2))) data.push(...voiceBytes(x)); });
    out.push(EXT_VOICES, ...varint(data.length), ...data);
  }
  if (levels.length) out.push(EXT_LEVELS, ...varint(levels.length), ...levels);
  if (softData.length) out.push(EXT_SOFT, ...varint(softData.length), ...softData);
  if (hasPickup) out.push(EXT_PICKUP, 1, pickup);
  if (groupData.length) out.push(EXT_GROUPS, ...varint(groupData.length), ...groupData);
  if (msgData.length) out.push(EXT_MESSAGE, ...varint(msgData.length), ...msgData);
  if (swing) out.push(...(song.swing16 ? [EXT_SWING, 2, swing, 1] : [EXT_SWING, 1, swing])); // 8th swing unless it says 16ths
  if (glideMask) out.push(EXT_GLIDE, 2, glideMask & 0xFF, glideMask >> 8);
  if (fastData.length) out.push(EXT_FAST, ...varint(fastData.length), ...fastData);
  return { bytes: Uint8Array.from(out), voices, truncated };
}

// ---- glide (type 9): in a voice that glides, a note that starts as the one before it ends (or before) slides in from
// that note's pitch; a note after a rest starts cleanly. glideFroms gives, for each of a voice's notes in time order, the
// pitch it slides from, or null
function glideFroms(v) {
  if (!v.glide) return v.notes.map(() => null);
  return v.notes.map((n, i) => { const m = v.notes[i - 1]; return m && m.s + m.l >= n.s && m.p !== n.p ? m.p : null; });
}
// ---- swing (type 8): the second 8th of each pair (or, if it says so, each 16th) comes late, by up to a third of
// that 8th (100: the pair splits 2 to 1, a triplet feel). the steps between move in proportion, so a 16th run under
// 8th swing swings too. pairs count from the bar lines, so with a pickup (where the stored steps start partway into a
// bar) they're counted from where that bar would begin. nothing on a triplet grid, or where the grid is coarser than
// what swings. swungStep gives a stored step's time, in steps: a note or hit plays from swungStep(s) to swungStep(s + l)
const swingUnit = (song) => { const u = song.spq / (song.swing16 ? 4 : 2); return song.swing > 0 && song.spq % 3 !== 0 && Number.isInteger(u) && u >= 1 ? u : 0; };
const swingOf = (song) => { const u = swingUnit(song); return u ? u * Math.min(song.swing, 100) / 300 : 0; }; // how late, in steps
function swungStep(song, st, lead = leadOf(song)) {
  const u = swingUnit(song); if (!u) return st;
  const sh = swingOf(song), x = (((st + lead) % (2 * u)) + 2 * u) % (2 * u);
  return st + (x <= u ? x * (u + sh) / u : u + sh + (x - u) * (u - sh) / u) - x;
}
// ---- the message (type 7): a line of text that travels with the song ("happy birthday · bob"), UTF-8, shown by players
// as plain text. cleanMessage is the same everywhere (meshseq.py's clean_message too): line breaks and tabs become
// spaces, other control characters and the direction overrides that could make it display misleadingly are dropped,
// runs of spaces become one, and it's trimmed and cut to MESSAGE_MAX characters (code points)
function cleanMessage(t) {
  const s = String(t || "").replace(/[\t\n\r\v\f\u2028\u2029]/g, " ").replace(/[\u0000-\u001f\u007f-\u009f\u061c\u200e\u200f\u202a-\u202e\u2066-\u2069\ufeff]/g, "")
    .replace(/ {2,}/g, " ").trim();
  return [...s].slice(0, MESSAGE_MAX).join("").trim();
}
const utf8Encode = (s) => new TextEncoder().encode(s);
const utf8Decode = (b) => new TextDecoder("utf-8").decode(new Uint8Array(b)); // a broken sequence reads as U+FFFD, never an error
// a chord part's notes spread over one-note-at-a-time voices (voice groups, type 6). notes that start together are a
// chord: its notes go to the voices that are free by then in pitch order (top note to the highest voice, and so on
// down), so the lines never cross, each line moving as little as it can in that order; a note no voice can take
// (none free, or the line would span more than 29 semitones) starts a new voice. a note under a same-pitch note that
// starts later is cut short there. meshseq.py's spread_chords does exactly the same, so both give the same bytes
const SPREAD_NEW = 1000; // the cost of starting a new voice: more than any move, so only when a note must
function spreadChords(notes) {
  const ns = notes.map((n) => ({ s: n.s, l: n.l, p: n.p })).sort((a, b) => a.s - b.s || b.p - a.p), held = new Map();
  for (const n of ns) { const m = held.get(n.p); if (m && m.s + m.l > n.s) m.l = n.s - m.s; held.set(n.p, n); }
  const lines = [], live = ns.filter((n) => n.l > 0);
  for (let a = 0; a < live.length;) {
    let b = a; while (b < live.length && live[b].s === live[a].s) b++;
    const G = live.slice(a, b), s = G[0].s; a = b; // a chord, highest first
    const free = lines.map((v, i) => i).filter((i) => lines[i].end <= s).sort((x, y) => lines[y].last - lines[x].last || x - y);
    const n = G.length, m = free.length, fits = (i, j) => { const v = lines[free[j]]; return Math.max(v.hi, G[i].p) - Math.min(v.lo, G[i].p) <= 28; };
    // the cheapest in-order match of the chord's notes to the free voices (both highest first)
    const C = Array.from({ length: n + 1 }, (_, i) => Array.from({ length: m + 1 }, (_, j) => (j ? 0 : i * SPREAD_NEW)));
    for (let i = 1; i <= n; i++) for (let j = 1; j <= m; j++) {
      const take = fits(i - 1, j - 1) ? C[i - 1][j - 1] + Math.abs(G[i - 1].p - lines[free[j - 1]].last) : Infinity;
      C[i][j] = Math.min(take, C[i][j - 1], C[i - 1][j] + SPREAD_NEW);
    }
    const to = new Array(n).fill(-1);
    for (let i = n, j = m; i > 0;) { // ties: leave the lower voice free, then take, then a new voice
      if (j > 0 && C[i][j] === C[i][j - 1]) j--;
      else if (j > 0 && fits(i - 1, j - 1) && C[i][j] === C[i - 1][j - 1] + Math.abs(G[i - 1].p - lines[free[j - 1]].last)) { to[i - 1] = free[j - 1]; i--; j--; }
      else i--;
    }
    G.forEach((x, i) => {
      if (to[i] < 0) { lines.push({ notes: [], end: 0, last: x.p, lo: x.p, hi: x.p }); to[i] = lines.length - 1; }
      const v = lines[to[i]]; v.notes.push(x); v.end = x.s + x.l; v.last = x.p; v.lo = Math.min(v.lo, x.p); v.hi = Math.max(v.hi, x.p);
    });
  }
  return lines.map((v) => v.notes);
}
// how loud each voice plays in the mix. more than two parts at once add up, so they're scaled by √(2 / parts); a voice
// group counts as one part, and its voices share it (each 1 / √(voices in the group)), so a chord sits about level
// with a single note. a voice group is song.groups (decoded) or a part with chords: true (the editor's chord lane)
// ---- fast arp (type 10): a voice group whose notes, where they sound together, are cycled very fast in one voice,
// lowest first, a step every `fast` ms, like a tracker's arpeggio effect. heldSegments cuts notes into stretches where
// the same pitches are held; a stretch starts over wherever a note starts. playParts gives the parts as they play:
// each fast group becomes its first voice playing one note per stretch, with arp: { ms, offs } (semitones above it)
function heldSegments(notes) {
  const ev = []; for (const n of notes) ev.push([n.s, 1, n.p], [n.s + n.l, -1, n.p]);
  ev.sort((x, y) => x[0] - y[0]);
  const held = new Map(), segs = [];
  for (let i = 0; i < ev.length; ) {
    const t = ev[i][0]; let struck = false;
    for (; i < ev.length && ev[i][0] === t; i++) { const [, d, p] = ev[i]; held.set(p, (held.get(p) || 0) + d); if (d > 0) struck = true; }
    const set = [...held].filter(([, c]) => c > 0).map(([p]) => p).sort((x, y) => x - y), key = set.join();
    const last = segs[segs.length - 1];
    if (last && !struck && last.key === key) continue;
    segs.push({ t, set, key });
  }
  return segs.slice(0, -1).map((g, i) => ({ s: g.t, l: segs[i + 1].t - g.t, set: g.set })).filter((g) => g.set.length);
}
function playParts(song) {
  const fast = (song.groups || []).filter((ks) => song.parts[ks[0]] && song.parts[ks[0]].fast);
  if (!fast.length) return song.parts;
  const parts = song.parts.slice();
  for (const ks of fast) {
    const { glide, ...v0 } = song.parts[ks[0]], ms = +v0.fast || FAST_MS;
    parts[ks[0]] = { ...v0, notes: heldSegments(ks.flatMap((k) => song.parts[k].notes)).map((g) => ({ s: g.s, l: g.l, p: g.set[0], arp: { ms, offs: g.set.map((p) => p - g.set[0]) } })) };
    for (const k of ks.slice(1)) parts[k] = { ...song.parts[k], notes: [] };
  }
  return parts;
}
function mixOf(song) {
  const share = song.parts.map(() => 1), grouped = new Set();
  let parts = 0;
  for (const ks of song.groups || []) {
    const on = ks.filter((k) => song.parts[k] && song.parts[k].notes.length);
    if (!on.length) continue;
    parts++;
    if (song.parts[ks[0]].fast) { for (const k of on) { share[k] = k === ks[0] ? 1 : 0; grouped.add(k); } continue; } // one note at a time
    for (const k of on) { share[k] = 1 / Math.sqrt(on.length); grouped.add(k); }
  }
  song.parts.forEach((v, k) => {
    if (grouped.has(k) || !v.notes.length) return;
    parts++;
    if (v.chords) share[k] = 1 / Math.sqrt(Math.max(1, spreadChords(v.notes).length));
  });
  return { bus: parts > 2 ? Math.sqrt(2 / parts) : 1, share };
}
// decoding is strict about what a sender could only have produced by damage or by mistake: bytes after a core-only
// sequence, a known block twice, more than 7 extra patterns, nothing to play, or more than MAX_SECONDS of it. `own`
// (an editor reading back its own work in progress) skips the last two
function decodeBytes(b, own = false) {
  b = Uint8Array.from(b);
  if (b.length < 3) throw new Error("that's too short to be a sequence.");
  const rev = b[0] >> 4, spq = b[0] & 0x0F;
  if (!spq) throw new Error("the header's grid value is 0, which isn't valid.");
  if (rev > REV) throw new Error(`this sequence uses codec revision ${rev}, and this page reads revisions up to ${REV}. it may need a newer page.`);
  if (rev < REV) throw new Error("this isn't an sq1 sequence this page can read (its header names an unknown revision), so it may be damaged.");
  const song = emptySong();
  song.spq = spq; song.bpm = b[1] + 40;
  song.drums.bars = ((b[2] >> 5) & 3) + 1;
  if (b[2] & 128) song.loop = true;
  let i = 3;
  const need = (n) => { if (i + n > b.length) throw new Error("this sequence is cut off partway through, so it may not have been copied in full."); };
  if (b[2] & 8) {
    need(1);
    if (!b[3]) throw new Error("the header's bar length is 0, which isn't valid.");
    song.bar = b[i++];
  }
  const readVoice = (v) => {
    need(3);
    v.base = b[i]; v.voice = b[i + 1] & 0x7F;
    // the range's top note must be a MIDI note (127 or lower); a higher lowest note means the bytes are damaged
    if (v.base > 128 - SPAN) throw new Error("this sequence has a pitch range above the highest midi note, so it may be damaged.");
    let n = b[i + 2]; i += 3;
    if (n & 0x80) { need(1); if (b[i] & 0x80) throw new Error(DAMAGED_COUNT); n = (n & 0x7F) | (b[i++] << 7); }
    need(n);
    const ev = [];
    const cutRepeat = () => new Error("this sequence ends in the middle of a repeat, so it may be damaged.");
    for (let j = 0; j < n; j++) {
      const x = b[i + j], code = x >> 3, d = x & 7;
      if (code === REP) {
        if (j + 1 >= n) throw cutRepeat();
        const y = b[i + ++j];
        let L, D;
        if (y & 0x80) { if (j + 1 >= n) throw cutRepeat(); const z = b[i + ++j]; L = ((d << 6) | ((y >> 1) & 63)) + 2; D = (((y & 1) << 8) | z) + 1; }
        else { L = ((d << 1) | ((y >> 6) & 1)) + 2; D = (y & 63) + 1; }
        const from = ev.length - D;
        if (from < 0) throw new Error("this sequence has a repeat that points before its start, so it may be damaged.");
        for (let q = 0; q < L; q++) ev.push(ev[from + q]);
      } else ev.push([code, DUR[d]]);
      // a cap well beyond any one message (about 17,000 events at most), so a huge pasted payload can't stall a player
      if (ev.length > MAXEVENTS) throw new Error("this sequence is far too long to play (over 65,535 events in one voice).");
    }
    i += n;
    let cur = 0, last = false;
    for (const [code, steps] of ev) {
      if (code === TIE) { if (last) v.notes[v.notes.length - 1].l += steps; }
      else if (code) { v.notes.push({ s: cur, l: steps, p: v.base + code - 1 }); last = true; }
      else last = false;
      cur += steps;
    }
    if (cur > lastNoteEnd(v.notes)) v.end = cur;
  };
  for (const k of [0, 1]) if (b[2] & (1 << k)) readVoice(song.parts[k]);
  const P = patSteps(song), nb = Math.ceil(P / 8);
  const readPattern = (hits) => {
    need(1);
    const mask = b[i++];
    for (let k = 0; k < 8; k++) {
      if (!(mask & (1 << k))) continue;
      need(nb);
      for (let s = 0; s < P; s++) if (b[i + (s >> 3)] & (1 << (s & 7))) hits[k].push(s);
      i += nb;
    }
  };
  if (b[2] & 4) readPattern(song.drums.hits);
  if (!(b[2] & 16) && i < b.length) throw new Error("this sequence has extra bytes after its end, so it may have been changed or damaged.");
  if (b[2] & 16) {
    const seen = new Set(); // each known block type once
    const pendLevels = {}, pendSoft = {}, pendGroups = []; let pendGlide = 0; const pendFast = []; // applied after every block is read: blocks may come in any order
    while (i < b.length) {
      need(2);
      const type = b[i++];
      if (type >= 1 && type <= EXT_LAST) { if (seen.has(type)) throw new Error("this sequence has a part twice (a repeated block), so it may be damaged."); seen.add(type); }
      let n = b[i++];
      if (n & 0x80) { need(1); if (b[i] & 0x80) throw new Error(DAMAGED_COUNT); n = (n & 0x7F) | (b[i++] << 7); }
      need(n);
      const end = i + n;
      const bounded = (fn) => { const keep = b; b = b.subarray(0, end); try { fn(); } finally { b = keep; } };
      if (type === EXT_ARRANGE && n) {
        const K = b[i++], extra = [];
        if (K > MAXPATS - 1) throw new Error("this sequence names more than 8 drum patterns, so it may be damaged.");
        bounded(() => { for (let j = 0; j < K; j++) { const h = emptyHits(); readPattern(h); extra.push(h); } });
        const order = [];
        for (; i < end; i++) { const x = b[i] >> 5, run = (b[i] & 31) + 1; for (let r = 0; r < run; r++) order.push(x <= K ? x : 0); }
        song.drums.extra = extra; song.drums.order = order;
      } else if (type === EXT_VOICES && n) {
        const mask = b[i++];
        bounded(() => {
          for (let k = 0; k < 8; k++) {
            if (!(mask & (1 << k))) continue;
            while (song.parts.length < k + 3) song.parts.push(emptyVoice(song.parts.length));
            readVoice(song.parts[k + 2]);
          }
        });
      } else if (type === EXT_LEVELS) {
        for (; i < end; i++) pendLevels[b[i] >> 4] = b[i] & 15;
      } else if (type === EXT_SOFT) {
        bounded(() => { while (i < end) { need(1); const j = b[i++], h = emptyHits(); readPattern(h); pendSoft[j] = h; } });
      } else if (type === EXT_FAST) {
        for (; i + 1 < end; i += 2) pendFast.push([b[i], b[i + 1]]); // a voice of the group, then ms per step
      } else if (type === EXT_GLIDE && n >= 2) {
        pendGlide |= b[i] | (b[i + 1] << 8); // a voice mask, low byte first
      } else if (type === EXT_SWING && n) {
        if (b[i]) { song.swing = Math.min(b[i], 100); if (n >= 2 && b[i + 1] === 1) song.swing16 = true; }
      } else if (type === EXT_MESSAGE) {
        const m = cleanMessage(utf8Decode(b.slice(i, end))); if (m) song.message = m;
      } else if (type === EXT_GROUPS) {
        for (; i + 1 < end; i += 2) pendGroups.push(b[i] | (b[i + 1] << 8)); // a voice mask per group, low byte first
      } else if (type === EXT_PICKUP && n) {
        if (b[i] >= 1 && b[i] < barSteps(song)) song.pickup = b[i]; // steps before the first bar line; 0 or a whole bar or more means none
      }
      i = end; // unknown blocks (and anything after a known block's data) are skipped
    }
    for (const [k, L] of Object.entries(pendLevels)) {
      if (L >= FULL_LEVEL) continue;
      if (+k === 15) song.drums.level = L;
      else if (+k < song.parts.length) song.parts[+k].level = L;
    }
    // voice groups: voices that make one chord part. a group names at least two voices that are there, and a voice
    // belongs to one group at most (a later group naming it again loses it); anything else is ignored
    const inGroup = new Set(), groups = [];
    for (const m of pendGroups) {
      const ks = [];
      for (let k = 0; k < MAXVOICES; k++) if (m & (1 << k) && k < song.parts.length && song.parts[k].notes.length && !inGroup.has(k)) ks.push(k);
      if (ks.length >= 2) { ks.forEach((k) => inGroup.add(k)); groups.push(ks); }
    }
    if (groups.length) song.groups = groups;
    song.parts.forEach((v, k) => { if (pendGlide & (1 << k) && v.notes.length) v.glide = true; }); // glide (type 9)
    // fast arp (type 10): on the group that holds the voice it names (kept on the group's first voice); else ignored
    for (const [k, ms] of pendFast) { const g = groups.find((ks) => ks.includes(k)); if (g && !song.parts[g[0]].fast) song.parts[g[0]].fast = Math.max(FAST_MIN, ms || FAST_MS); } // 1-9 ms play as 10
    for (const [j, h] of Object.entries(pendSoft)) {
      const pat = +j === 0 ? song.drums.hits : song.drums.extra[+j - 1];
      if (!pat) continue; // a pattern that doesn't exist
      const soft = h.map((steps, k) => steps.filter((s) => pat[k].includes(s)));
      if (+j === 0) song.drums.soft = soft;
      else { while (song.drums.extraSoft.length < +j) song.drums.extraSoft.push(emptyHits()); song.drums.extraSoft[+j - 1] = soft; }
    }
  }
  if (!own) {
    const L = songLength(song);
    if (!L) throw new Error("this sequence has no notes or drum hits to play.");
    if (L * 60 / song.bpm / song.spq > MAX_SECONDS) throw new Error(`this sequence runs over ${MAX_SECONDS / 60} minutes, which players refuse, so it may be damaged.`);
  }
  return song;
}
// a pass's length in seconds, and whether a player should loop it: the loop bit, on a pass of a second or more (a
// shorter one plays once: looping it would be a buzz, not music)
const passSeconds = (song) => songLength(song) * 60 / song.bpm / song.spq;
const loops = (song) => !!song.loop && passSeconds(song) >= MIN_LOOP_SECONDS;

function fold(p, base) { while (p < base) p += 12; while (p >= base + SPAN) p -= 12; return p; }

// ---------------------------------------------------------------- basE91 text
const B91 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!#$%&()*+,./:;<=>?@[]^_`{|}~\"";
const B91_DEC = new Map([...B91].map((c, i) => [c, i]));
function b91encode(bytes) {
  let b = 0, n = 0, out = "";
  for (const byte of bytes) {
    b |= byte << n; n += 8;
    if (n > 13) {
      let v = b & 8191;
      if (v > 88) { b >>>= 13; n -= 13; } else { v = b & 16383; b >>>= 14; n -= 14; }
      out += B91[v % 91] + B91[Math.floor(v / 91)];
    }
  }
  if (n) { out += B91[b % 91]; if (n > 7 || b > 90) out += B91[Math.floor(b / 91)]; }
  return out;
}
function b91decode(text) {
  let v = -1, b = 0, n = 0; const out = [];
  for (const ch of text) {
    if (!B91_DEC.has(ch)) throw new Error(`"${ch}" can't appear in an sq1: message, so the text may have been cut or changed.`);
    const c = B91_DEC.get(ch);
    if (v < 0) v = c;
    else {
      v += c * 91; b |= v << n; n += (v & 8191) > 88 ? 13 : 14;
      do { out.push(b & 255); b >>>= 8; n -= 8; } while (n > 7);
      v = -1;
    }
  }
  if (v >= 0) out.push((b | (v << n)) & 255);
  return Uint8Array.from(out);
}

function encodeText(song) { return PREFIX + b91encode(encodeSong(song).bytes); }

// ---------------------------------------------------------------- datagram form
// a MeshCore channel datagram (data type 0x0180): the envelope MCO Advanced uses (the sender's name, length first as
// a varuint, then a format byte: 0x44, sq1 revision 4), then the send time (4 bytes, Unix seconds, little-endian; 0:
// unknown), then the sq1 payload. the time keeps two sends of one song from looking like one packet to the mesh
const DATAGRAM_TYPE = 0x0180, FORMAT_BYTE = 0x40 | REV, NAME_MAX_BYTES = 64, NAME_MAX = 32;
// a sender name as players show it: cleaned like a message, cut to NAME_MAX characters
function cleanName(t) { const s = cleanMessage(t); return [...s].slice(0, NAME_MAX).join("").trim(); }
function wrapDatagram(payload, name = "", time = Date.now() / 1000) {
  const n = utf8Encode(cleanName(name)), t = Math.floor(time) >>> 0;
  const len = n.length < 128 ? [n.length] : [0x80 | (n.length & 0x7F), n.length >> 7];
  return Uint8Array.from([...len, ...n, FORMAT_BYTE, t & 255, (t >>> 8) & 255, (t >>> 16) & 255, t >>> 24, ...payload]);
}
// { name, time, payload } from a datagram's application data; null when its format byte isn't sq1's (another app's
// format: show a placeholder); throws for a damaged one
function unwrapDatagram(data) {
  const d = Uint8Array.from(data);
  if (!d.length) throw new Error("an empty datagram.");
  let n = d[0] & 0x7F, i = 1;
  if (d[0] & 0x80) { if (d.length < 2 || d[1] & 0x80 || !d[1]) throw new Error("the datagram's name length is damaged."); n |= d[1] << 7; i = 2; }
  if (n > NAME_MAX_BYTES) throw new Error("the datagram's sender name is too long, so it may be damaged.");
  if (i + n >= d.length) throw new Error("the datagram is cut off.");
  const fmt = d[i + n];
  if (fmt >> 4 !== FORMAT_BYTE >> 4) return null;
  const at = i + n + 1, payload = d.slice(at + 4);
  if (d.length < at + 4 || !payload.length) throw new Error("the datagram is cut off.");
  if (payload[0] >> 4 !== (fmt & 0x0F)) throw new Error("the datagram's format byte and its sequence name different revisions, so it may be damaged.");
  return { name: cleanName(utf8Decode(d.slice(i, i + n))), time: (d[at] | d[at + 1] << 8 | d[at + 2] << 16 | d[at + 3] << 24) >>> 0, payload };
}
// text that went through a phone keyboard or a chat app: curly quotes and "…" go back to plain characters, and
// spaces, line breaks and invisible characters (none of which basE91 uses) are dropped
const DAMAGED_COUNT = "this sequence has a length over 16383 bytes, so it may be damaged."; // a count's second byte keeps its top bit clear
const cleanText = (t) => String(t).replace(/[\u201C\u201D\u201E\u201F\u2033\u02BA]/g, '"').replace(/\u2026/g, "...")
  .replace(/[\u0009-\u000D\u001C-\u0020\u0085\u00A0\u1680\u2000-\u200D\u2028-\u2029\u202F\u205F-\u2060\u3000\uFEFF]+/g, ""); // exactly the spec's list (meshseq.py's TEXT_DROP)
// the bytes of an sq1: text, which must be exactly what an encoder writes for them (canonical basE91): a character
// added, dropped or changed at the end can't silently make different bytes
function textBytes(text) {
  const s = cleanText(text);
  if (!s.startsWith(PREFIX)) throw new Error("an sq1 sequence starts with sq1:");
  const body = s.slice(PREFIX.length), bytes = b91decode(body);
  if (b91encode(bytes) !== body) throw new Error("this text has a character too many or too few, so it may have been cut or changed.");
  return bytes;
}
function decodeText(text) { return decodeBytes(textBytes(text)); }
// sq1 sequences in a chat message: each starts with sq1: at the message's start or after whitespace, and runs to the
// next whitespace. one that doesn't decode is tried once more without a trailing . , ) ! ? : or " (a sentence's
// punctuation); if neither decodes, it's left as text. returns [{ start, end, text, song }] (end exclusive)
const TOKEN_SPACE = /[\u0009-\u000D\u0020\u0085\u00A0\u1680\u2000-\u200A\u2028\u2029\u202F\u205F\u3000]/;
function findSequences(message) {
  const out = [], m = String(message || ""), re = new RegExp(`(?:^|${TOKEN_SPACE.source})(${PREFIX}[^${TOKEN_SPACE.source.slice(1, -1)}]*)`, "g");
  for (let r; (r = re.exec(m)); ) {
    let t = r[1], start = r.index + r[0].length - t.length, song = null;
    for (const cut of [0, 1]) {
      if (cut && !/[.,)!?:"]$/.test(t)) break;
      if (cut) t = t.slice(0, -1);
      try { song = decodeText(t); break; } catch {}
    }
    if (song) out.push({ start, end: start + t.length, text: t, song });
  }
  return out;
}

// ---------------------------------------------------------------- reference synth
// per-instrument level, measured offline so every recipe plays at about the same loudness
const INSTRUMENT_LEVEL = [0.458, 0.488, 0.485, 0.596, 0.326, 0.352, 0.486, 0.323, 0.435, 0.495, 0.416, 0.398, 0.52, 0.647, 0.52, 0.528, 0.256, 0.261, 0.33, 0.454, 0.336, 0.498, 0.327, 0.526, 0.488, 0.437, 0.404, 0.409, 0.558, 0.278, 0.167, 0.564, 0.438, 0.328, 0.427, 0.262, 0.439, 0.37, 0.341, 0.297, 0.297, 0.302, 0.333, 0.423, 0.433, 0.423, 0.366, 0.507, 0.769, 0.498, 0.446, 0.253, 0.587, 0.367, 0.232, 1.191, 0.309, 0.311, 0.302, 1.015, 0.241, 0.595, 0.414, 0.534, 0.312, 0.312, 0.295, 0.261, 0.339, 0.304, 0.319, 0.197, 0.212, 0.218, 0.223, 0.209, 0.21, 0.232, 0.197, 0.202, 0.127, 0.22, 0.236, 0.169, 0.22, 0.216, 0.386, 0.439, 0.357, 0.435, 0.595, 0.52, 0.284, 0.349, 0.339, 0.161, 0.356, 0.509, 0.382, 0.367, 0.559, 0.208, 0.192, 0.198, 0.372, 0.6, 0.473, 0.437, 0.456, 0.458, 0.297, 0.352, 0.364, 0.73, 0.583, 0.723, 0.437, 0.508, 0.497, 0.63, 2.702, 1.473, 0.63, 0.205, 0.375, 1.248, 0.889, 0.684];

// ---------------------------------------------------------------- instrument synth
// Every General MIDI instrument has its own small recipe, so all 128 sound different from one another.
// They're sketches of the instruments, not imitations. Loudness is evened out by INSTRUMENT_LEVEL,
// measured offline per recipe.
//
// Recipe fields (all optional):
//   w      waveform: "sine" | "square" | "sawtooth" | "triangle" | [harmonic amplitudes 1, 2, 3...]
//   st     extra oscillators: [[frequency ratio, level, detune cents], ...] (the main one is [1, 1, 0])
//   a d s r  envelope: attack seconds, decay time, sustain level 0-1, release seconds
//   lp q   lowpass cutoff as a multiple of the note frequency (0 = no filter), resonance
//   bp     use a bandpass instead of the lowpass
//   fe ft  filter envelope: cutoff starts at (1 + fe) times the cutoff and settles over ft seconds
//          (fe above 0 closes down, like a pluck; between -1 and 0 opens up, like brass)
//   vib    [rate Hz, depth cents, delay s]      trem [rate Hz, depth 0-1]
//   bend   [semitones at the start, glide s]    nz [level, decay s, filter as a multiple of the note]
//   fm     [modulator ratio, index, decay s]     pc [ratio, level, decay s] a percussive partial
//   dr     drive amount                         echo [delay s, feedback]
//   rev    true: swell up across the note (reverse cymbal)    noise: true: pitched noise instead of a tone
const INSTRUMENTS = [
  // piano
  { w: [1, .5, .33, .22, .15, .1, .07], a: .002, d: .8, s: 0, r: .15, lp: 8, fe: 2, ft: .3 },
  { w: [1, .7, .5, .42, .33, .26, .2, .15], st: [[1, .3, 4]], a: .002, d: .5, s: 0, r: .1, lp: 14, fe: 2, ft: .15 },
  { w: [1, .6, .4, .3, .2], st: [[1, .5, 7]], a: .002, d: .9, s: .05, r: .15, lp: 6, fe: 3, ft: .25 },
  { w: [1, .6, .45, .3, .2, .12], st: [[1, 1, 24]], a: .002, d: .6, s: 0, r: .1, lp: 9 },
  { w: "sine", fm: [1, 3.2, .45], st: [[1, .4, 3]], a: .002, d: 1.1, s: .08, r: .2, trem: [4.5, .3] },
  { w: "sine", fm: [14, 1.6, .12], st: [[1, .6, 4]], a: .002, d: .9, s: .05, r: .2 },
  { w: [.6, 1, .85, .7, .6, .5, .42, .36, .3, .25], a: .003, d: .45, s: 0, r: .08, lp: 14 },
  { w: "square", a: .001, d: .22, s: 0, r: .04, lp: 3, q: 7, fe: 4, ft: .07 },
  // chromatic percussion
  { w: "sine", fm: [4, 1.1, .3], a: .002, d: .55, s: 0, r: .2 },
  { w: "sine", st: [[2.76, .5, 0], [5.4, .25, 0]], a: .001, d: .9, s: 0, r: .3 },
  { w: "sine", st: [[4, .3, 0]], a: .001, d: .45, s: 0, r: .15, pc: [8, .25, .05] },
  { w: "sine", st: [[4, .15, 0]], a: .002, d: 1.6, s: 0, r: .4, trem: [5.5, .55] },
  { w: "sine", st: [[4, .4, 0], [10, .1, 0]], a: .001, d: .25, s: 0, r: .1 },
  { w: "sine", st: [[3, .5, 0], [6, .25, 0]], a: .001, d: .12, s: 0, r: .06 },
  { w: "sine", st: [[2, .6, 0], [3, .5, 0], [4.2, .4, 0], [5.4, .3, 0]], a: .002, d: 2, s: 0, r: .6 },
  { w: [1, .7, .6, .5, .4, .3], st: [[1, .7, 6], [2.01, .4, 0]], a: .001, d: .7, s: 0, r: .15, lp: 10, fe: 4, ft: .05 },
  // organ
  { w: [1, 1, .8, 0, .6, 0, 0, .5], a: .005, d: .1, s: 1, r: .05 },
  { w: [1, .8, .5], pc: [3, .9, .15], a: .003, d: .1, s: .9, r: .04 },
  { w: [1, 1, 1, .5, .8, .4, .3, .6], trem: [6.5, .3], a: .004, d: .1, s: 1, r: .06, dr: 1.5 },
  { w: [1, .5, 1, .3, .7, .2, .5, .4], st: [[.5, .6, 0], [2, .4, 0]], a: .08, d: .3, s: 1, r: .5 },
  { w: [1, .8, .6, .5, .4, .3], trem: [4, .12], a: .05, d: .2, s: .9, r: .15, lp: 4 },
  { w: "sawtooth", st: [[1, 1, 10]], trem: [6, .15], a: .04, d: .2, s: .9, r: .1, lp: 5 },
  { w: [1, .95, .8, .7, .55, .45, .4, .3, .25, .2, .15], vib: [5, 12, .25], nz: [.05, .3, 4], dr: 1.5, a: .025, d: .2, s: .9, r: .08, lp: 7, q: 2.5 },
  { w: "sawtooth", st: [[1, 1, -12], [2, .5, 8]], a: .03, d: .2, s: .9, r: .1, lp: 4 },
  // guitar
  { w: "triangle", a: .002, d: .6, s: 0, r: .1, lp: 4, fe: 3, ft: .1 },
  { w: "sawtooth", st: [[1, .4, 5]], a: .002, d: .7, s: 0, r: .1, lp: 6, fe: 4, ft: .08 },
  { w: [1, .7, .5, .35, .2, .12], nz: [.12, .02, 5], a: .003, d: .55, s: .25, r: .1, lp: 2.2, q: 2, fe: 2, ft: .06 },
  { w: [1, .3, .5, .2, .3, .1], a: .002, d: .8, s: .1, r: .1, lp: 5 },
  { w: [1, .6, .4], a: .001, d: .12, s: 0, r: .04, lp: 2, q: 1 },
  { w: "sawtooth", st: [[1, .8, 10], [2, .3, 0]], a: .003, d: .5, s: .7, r: .1, lp: 6, dr: 3 },
  { w: "square", st: [[1.4983, .6, 0]], a: .003, d: .5, s: .8, r: .1, lp: 5, dr: 6 },
  { w: "sine", st: [[2, 1, 0], [4, .4, 0]], a: .002, d: .9, s: 0, r: .2 },
  // bass
  { w: "triangle", a: .01, d: .6, s: .1, r: .08, lp: 2 },
  { w: [1, .6, .3, .1], a: .008, d: .7, s: .4, r: .08, lp: 2.5 },
  { w: "sawtooth", a: .002, d: .5, s: .3, r: .06, lp: 4, fe: 2, ft: .05 },
  { w: [1, .3], bend: [-.5, .06], vib: [5, 8, .3], a: .03, d: .4, s: .7, r: .1 },
  { w: "sawtooth", nz: [.25, .02, 6], a: .001, d: .3, s: .2, r: .05, lp: 6, fe: 6, ft: .04 },
  { w: "square", a: .001, d: .25, s: .15, r: .05, lp: 5, q: 4, fe: 5, ft: .03 },
  { w: "sawtooth", a: .002, d: .3, s: .5, r: .06, lp: 2, q: 6, fe: 6, ft: .12 },
  { w: "square", st: [[1, .8, 12]], a: .003, d: .4, s: .6, r: .08, lp: 3, q: 3, fe: 3, ft: .2 },
  // strings
  { w: "sawtooth", vib: [6, 20, .2], a: .05, d: .3, s: .9, r: .15, lp: 6 },
  { w: "sawtooth", vib: [5, 12, .3], nz: [.04, .3, 4], a: .09, d: .3, s: .9, r: .18, lp: 3.5 },
  { w: [1, .8, .7, .5, .4, .3, .2], vib: [4.6, 14, .35], a: .12, d: .3, s: .9, r: .2, lp: 2.2, q: 1.5 },
  { w: "sawtooth", st: [[.5, .3, 0]], vib: [4.2, 7, .3], a: .15, d: .3, s: .9, r: .2, lp: 1.5 },
  { w: "sawtooth", trem: [12, .7], a: .05, d: .3, s: .9, r: .15, lp: 4 },
  { w: [1, .6, .3, .2], a: .001, d: .25, s: 0, r: .05, lp: 3 },
  { w: [1, .4, .2, .1], st: [[2, .2, 0]], a: .002, d: 1.3, s: 0, r: .3, lp: 8, fe: 3, ft: .05 },
  { w: "sine", st: [[1.5, .5, 0], [2, .3, 0]], bend: [.4, .08], nz: [.3, .06, 2], a: .002, d: .9, s: 0, r: .3 },
  // ensemble
  { w: "sawtooth", st: [[1, 1, 9], [1, 1, -9]], a: .25, d: .3, s: .9, r: .4, lp: 4 },
  { w: "sawtooth", st: [[1, 1, 5], [1, 1, -5]], a: 0.05, d: .3, s: .9, r: 0.4, lp: 3 },
  { w: "sawtooth", st: [[1, 1, 14]], a: .15, d: .3, s: .9, r: .3, lp: 5 },
  { w: "square", st: [[1, 1, 12]], trem: [3, .15], a: 0.04, d: .3, s: .9, r: 0.35, lp: 3 },
  { w: [1, .8, .9, .6, .4, .5, .3, .2], st: [[1, 1, 8]], vib: [5, 10, .3], a: .2, d: .3, s: .9, r: .3, lp: 3 },
  { w: [1, .3, .1, .05], st: [[1, 1, 6]], vib: [5, 8, .3], a: .2, d: .3, s: .9, r: .3 },
  { w: "square", st: [[1, .7, 9]], vib: [5.5, 14, .15], a: .06, d: .3, s: .9, r: .2, lp: 3, q: 10 },
  { w: "sawtooth", st: [[1.5, .7, 0], [2, .8, 0], [.5, .6, 0]], nz: [.4, .08, 4], a: .002, d: .25, s: 0, r: .1, lp: 8 },
  // brass
  { w: "sawtooth", vib: [5.5, 10, .3], a: .03, d: .3, s: .85, r: .08, lp: 4, fe: 3, ft: .06 },
  { w: "sawtooth", bend: [-1, .05], a: .05, d: .3, s: .85, r: .1, lp: 2.5, fe: 2, ft: .1 },
  { w: "sawtooth", a: .06, d: .3, s: .9, r: .1, lp: 1.5, fe: 1.5, ft: .1 },
  { w: "sawtooth", bp: true, a: .02, d: .3, s: .85, r: .08, lp: 3, q: 4 },
  { w: [1, .5, .3, .15], vib: [4.5, 6, .4], a: .08, d: .3, s: .9, r: .15, lp: 2 },
  { w: "sawtooth", st: [[1, 1, 10], [.5, .5, 0]], a: .05, d: .3, s: .85, r: .1, lp: 3.5, fe: 2.5, ft: .08 },
  { w: "sawtooth", st: [[1, 1, 15]], a: .01, d: .3, s: .8, r: .1, lp: 2, q: 3, fe: 5, ft: .25 },
  { w: "sawtooth", st: [[1, 1, -12], [.5, .35, 0]], a: .03, d: .4, s: .8, r: .15, lp: 2.2, q: 1.8, fe: -.75, ft: .12 },
  // reed
  { w: [1, .9, .8, .6, .5, .4, .3], vib: [5.8, 16, .15], nz: [.03, .3, 4], a: .03, d: .3, s: .9, r: .08, lp: 6, dr: 1.3 },
  { w: [1, .8, .7, .5, .35, .25], vib: [5.5, 16, .25], nz: [.03, .3, 3], a: .03, d: .3, s: .9, r: .1, lp: 5 },
  { w: [1, .9, .6, .5, .4, .3, .25], vib: [5.2, 14, .25], nz: [.05, .3, 3], a: .035, d: .3, s: .9, r: .1, lp: 4, dr: 1.2 },
  { w: [1, .9, .7, .5, .4], vib: [4.5, 10, .3], nz: [.06, .3, 2], a: .04, d: .3, s: .9, r: .1, lp: 2, dr: 1.8 },
  { w: [.2, 1, 1, .7, .5, .3, .2], vib: [5.5, 10, .2], a: .03, d: .3, s: .9, r: .08, lp: 7, q: 3 },
  { w: [.8, 1, .5, .25, .1], vib: [5, 9, .25], a: .04, d: .3, s: .9, r: .1 },
  { w: [.3, 1, 1, .9, .7, .5, .4], nz: [.04, .3, 2], a: .04, d: .3, s: .9, r: .1, lp: 2, q: 2, dr: 1.5 },
  { w: [1, 0, .5, 0, .3, 0, .15, 0, .1], a: .03, d: .3, s: .9, r: .08, lp: 5 },
  // pipe
  { w: [1, .15], vib: [6, 12, .2], nz: [.08, .5, 4], a: .02, d: .3, s: .9, r: .06 },
  { w: [1, .25, .1], vib: [5, 10, .3], nz: [.1, .5, 3], a: .05, d: .3, s: .9, r: .1 },
  { w: [1, .3, .2, .05], nz: [.05, .04, 5], a: .02, d: .3, s: .9, r: .06 },
  { w: "sine", nz: [.2, .5, 2], a: .06, d: .3, s: .9, r: .12 },
  { w: "sine", nz: [.3, .6, 1.2], a: .08, d: .3, s: .8, r: .15, lp: 1.5 },
  { w: [1, .3], vib: [4, 20, .2], bend: [-.8, .15], nz: [.25, .4, 2], a: .1, d: .3, s: .9, r: .15 },
  { w: "sine", vib: [6, 25, .1], a: .01, d: .3, s: .95, r: .05 },
  { w: [1, .1, .05], vib: [5, 6, .3], a: .03, d: .3, s: .9, r: .08 },
  // synth lead
  { w: "square", a: .003, d: .3, s: 1, r: .02 },
  { w: "sawtooth", a: .003, d: .3, s: 1, r: .03 },
  { w: [1, .5, .2], nz: [.08, .5, 3], vib: [5.5, 8, .2], a: .01, d: .3, s: .95, r: .05 },
  { w: "square", nz: [.5, .04, 4], a: .005, d: .3, s: .9, r: .05, lp: 4 },
  { w: "sawtooth", st: [[1, .6, 8]], a: .003, d: .3, s: .9, r: .05, lp: 6, dr: 3 },
  { w: "sawtooth", vib: [5, 12, .2], a: .02, d: .3, s: .9, r: .08, lp: 2, q: 10 },
  { w: "sawtooth", st: [[1.4983, .8, 0]], a: .003, d: .3, s: 1, r: .03, lp: 5 },
  { w: "sawtooth", st: [[.5, .8, 0]], a: .003, d: .3, s: 1, r: .03, lp: 5 },
  // synth pad
  { w: "sine", st: [[2, .4, 0], [3, .2, 0]], fm: [2, 1.2, .8], a: 0.015, d: .5, s: .8, r: 0.6 },
  { w: "sawtooth", st: [[1, 1, 8]], a: 0.05, d: .5, s: .9, r: 0.6, lp: 1.5 },
  { w: "sawtooth", st: [[1, 1, 12], [1, 1, -12]], a: .1, d: .5, s: .8, r: .5, lp: 3, fe: 2, ft: .5 },
  { w: [1, .8, .9, .6, .4, .5, .3], st: [[1, 1, 7]], vib: [4, 8, .5], a: 0.06, d: .5, s: .9, r: 0.7 },
  { w: "sawtooth", vib: [3, 6, .5], a: 0.06, d: .5, s: .9, r: 0.5, lp: 2, fe: 1.5, ft: .8 },
  { w: "sine", st: [[2.01, .6, 0], [3.47, .4, 0], [5.3, .3, 0]], a: 0.025, d: .5, s: .9, r: 0.7 },
  { w: "sine", st: [[2, .5, 0], [4, .25, 0]], trem: [3, .3], a: 0.05, d: .5, s: .9, r: 0.8 },
  { w: "sawtooth", a: 0.03, d: .5, s: .9, r: 0.6, lp: 1, q: 3.5, fe: 6, ft: 1.2 },
  // synth effects
  { w: "sine", fm: [7.1, 3, .05], nz: [.3, .3, 3], a: .005, d: .4, s: .3, r: .3 },
  { w: "sawtooth", st: [[1, 1, 10], [.5, .6, -6]], vib: [2, 8, .4], a: 0.06, d: .5, s: .9, r: 0.9, lp: 2 },
  { w: "sine", fm: [7, 2, .4], st: [[3, .3, 0]], a: .002, d: 1, s: .1, r: .4 },
  { w: "triangle", st: [[2, .5, 0]], trem: [2, .4], a: 0.035, d: .5, s: .9, r: 0.6, lp: 3 },
  { w: "sawtooth", st: [[2, .5, 0], [4, .25, 0]], a: .2, d: .5, s: .9, r: .6, lp: 10 },
  { w: "sawtooth", vib: [3, 60, 0], a: .2, d: .5, s: .9, r: .5, lp: 2, q: 12 },
  { w: "square", echo: [.18, .45], a: .005, d: .4, s: .5, r: .2, lp: 3 },
  { w: "sine", fm: [.5, 6, .6], bend: [2, .3], a: .02, d: .5, s: .8, r: .4 },
  // folk
  { w: "sawtooth", st: [[2, .3, 3]], bend: [.3, .1], a: .002, d: 1.2, s: .1, r: .3, lp: 8, q: 5, fe: 4, ft: .2 },
  { w: [1, .85, .9, .6, .7, .5, .5, .4, .35, .3, .25, .2], bend: [.12, .03], a: .008, d: .3, s: 0, r: .05, lp: 9, q: 2.5 },
  { w: "sawtooth", nz: [.25, .02, 8], a: .001, d: .3, s: 0, r: .05, lp: 6, q: 6 },
  { w: [1, .4], bend: [.5, .02], a: .002, d: .7, s: 0, r: .2 },
  { w: "sine", fm: [5.4, 1.5, .05], a: .001, d: .5, s: 0, r: .2 },
  { w: "sawtooth", st: [[.5, .4, 0], [1, .5, 6]], a: .02, d: .3, s: 1, r: .1, lp: 6, q: 2 },
  { w: "sawtooth", vib: [6.5, 25, .05], bend: [-.3, .04], nz: [.05, .2, 5], a: .03, d: .3, s: .9, r: .08, lp: 7 },
  { w: [.3, 1, 1, .8, .6, .5], vib: [6, 20, .1], a: .03, d: .3, s: .9, r: .08, lp: 6 },
  // percussive
  { w: "sine", fm: [8, 2, .3], a: .001, d: .8, s: 0, r: .3 },
  { w: "triangle", st: [[2.3, .5, 0]], a: .001, d: .2, s: 0, r: .08 },
  { w: "sine", st: [[2, .5, 0], [3.9, .3, 0]], bend: [.2, .02], a: .002, d: .5, s: 0, r: .2 },
  { w: "sine", st: [[2.6, .5, 0]], a: .001, d: .06, s: 0, r: .03 },
  { w: "sine", bend: [1, .05], nz: [.5, .05, 2], a: .001, d: .5, s: 0, r: .2 },
  { w: "sine", st: [[1.6, .3, 0]], bend: [.5, .1], a: .001, d: .35, s: 0, r: .15 },
  { w: "triangle", bend: [1, .2], a: .001, d: .3, s: 0, r: .1 },
  { noise: true, rev: true, lp: 12, a: .01, d: .3, s: 1, r: .05 },
  // sound effects
  { noise: true, bp: true, lp: 2, q: 2, bend: [1, .08], a: .002, d: .1, s: 0, r: .05 },
  { noise: true, bp: true, lp: 1, q: 1, a: .05, d: .3, s: .8, r: .15 },
  { noise: true, lp: 4, trem: [.3, .6], a: 0.06, d: .5, s: .9, r: 0.6 },
  { w: "sine", vib: [12, 200, 0], bend: [5, .05], a: .005, d: .3, s: .9, r: .05 },
  { w: "square", st: [[1.25, .6, 0]], trem: [20, 1], a: .005, d: .3, s: .9, r: .05, lp: 4 },
  { noise: true, lp: 1, trem: [12, 1], a: .1, d: .3, s: .9, r: .2 },
  { noise: true, bp: true, lp: 3, q: .7, trem: [17, .8], a: .05, d: .3, s: .9, r: .3 },
  { noise: true, lp: 6, a: .001, d: .3, s: 0, r: .1 },
];

let NOISE = null;
function noiseBuffer(c) {
  if (!NOISE || NOISE.sampleRate !== c.sampleRate) {
    NOISE = c.createBuffer(1, c.sampleRate * 2, c.sampleRate);
    const d = NOISE.getChannelData(0);
    let seed = 12345;
    for (let i = 0; i < d.length; i++) { seed = (seed * 1103515245 + 12345) & 0x7fffffff; d[i] = (seed / 0x3fffffff) - 1; }
  }
  return NOISE;
}
const WAVES = new WeakMap();
function periodicWave(c, harm) {
  const cx = c; // one wave per note: a wave shared across notes keeps finished notes alive in some browsers
  let byCtx = WAVES.get(cx); if (!byCtx) WAVES.set(cx, byCtx = new Map());
  const key = harm.join(",");
  if (!byCtx.has(key)) {
    const real = new Float32Array(harm.length + 1), imag = new Float32Array(harm.length + 1);
    harm.forEach((h, i) => { imag[i + 1] = h; });
    byCtx.set(key, c.createPeriodicWave(real, imag));
  }
  return byCtx.get(key);
}
function setWave(c, o, w) { if (Array.isArray(w)) o.setPeriodicWave(periodicWave(c, w)); else o.type = w || "sawtooth"; }
function driveCurve(k) {
  const n = 1024, curve = new Float32Array(n), norm = Math.tanh(k);
  for (let i = 0; i < n; i++) { const x = (i / (n - 1)) * 2 - 1; curve[i] = Math.tanh(k * x) / norm; }
  return curve;
}

// one note of instrument `prog` at MIDI pitch `p`, from time t0 for dur seconds, into `out`
// Each voice starts its oscillators at its own point in the waveform (a fraction of a period). Without this, two
// voices playing the same note at the same moment on the same instrument are sample-for-sample identical and add up
// to double the peak, which drives a sharp attack (pianos, harp) into the output's soft clip as a click. Spread like
// this, any two of voices 1-4 sit at least a quarter period apart; voice 1 is unchanged.
const VOICE_PHASE = [0, .5, .25, .75, .125, .625, .375, .875, .0625, .5625];
const voicePhase = (k) => VOICE_PHASE[k] || 0;
// which brightness envelopes become a fade between two filters (see voiceNote): quick ones on an unresonant filter
const FADE_SWEEP = (R) => (R.ft ?? .2) < 0.4 && (R.q ?? (R.bp ? 1 : 0.7)) <= 1 && R.fe > 0;
// every node a note or drum hit makes is noted, and all of them are disconnected once its sources have stopped. left
// connected, a finished note stays in the audio graph until the browser gets round to collecting it, so a long or busy
// song piles up hundreds of dead notes that the audio thread still visits on every block: unnoticed on a desktop, a
// stutter later in the song on a phone
function tracked(c0) {
  const made = [];
  const c = new Proxy(c0, { get(t, k) {
    if (k === "raw") return t;
    const v = t[k]; if (typeof v !== "function") return v;
    return typeof k === "string" && /^create(?!PeriodicWave|Buffer$)/.test(k) ? (...a) => { const n = v.apply(t, a); made.push(n); return n; } : v.bind(t);
  } });
  const seal = () => {
    const src = made.filter((n) => "onended" in n);
    let left = src.length;
    const done = () => { if (--left > 0) return; for (const n of made) try { n.disconnect(); } catch { /* already */ } };
    for (const s of src) s.addEventListener("ended", done);
  };
  return { c, seal };
}
// how long a glide takes: longer for a bigger leap (about 80 ms for a semitone, up to 160 ms for an octave or more),
// and never more than half the note
const glideTime = (semis, dur) => Math.min(GLIDE_MAX, GLIDE_SEC + GLIDE_PER * Math.abs(semis), dur / 2);
function voiceNote(c0, out, prog, p, t0, dur, level = 1, phase = 0, from = null, arp = null) {
  const { c, seal } = tracked(c0);
  const R = INSTRUMENTS[prog] || INSTRUMENTS[81];
  const freq = 440 * Math.pow(2, (p - 69) / 12);
  const g = level * INSTRUMENT_LEVEL[prog];
  const a = R.a ?? .005, d = R.d ?? .3, s = R.s ?? .8, r = R.r ?? .1;
  const end = R.rev ? t0 + dur : t0 + Math.max(0.03, dur - Math.min(0.02, dur * 0.1));
  const stopAt = end + r * 4 + 0.05 + (R.echo ? R.echo[0] * 6 : 0);
  const nodes = [];
  const ts = Math.max(c.currentTime, t0 - phase / freq); // the oscillators run silently from here until t0

  // amplitude envelope
  const amp = c.createGain(); amp.gain.value = 0;
  if (R.rev) { amp.gain.setValueAtTime(0.0001, t0); amp.gain.exponentialRampToValueAtTime(g, end); amp.gain.setTargetAtTime(0, end, 0.01); }
  else {
    // a note shorter than its attack stops rising where it ends (at a level in proportion), then releases.
    // (scheduling the full rise past the note's end would cancel its release: in a fast run of a slow-attack
    // instrument every note would then keep sounding at full level and pile up into distortion)
    const top = Math.min(t0 + a, end), peak = a > 0 ? g * (top - t0) / a : g;
    amp.gain.setValueAtTime(0, t0);
    amp.gain.linearRampToValueAtTime(peak, top);
    if (s < 1 && top < end) amp.gain.setTargetAtTime(g * s, top, d / 3);
    amp.gain.setTargetAtTime(0, end, r / 3);
  }
  let head = amp; // sources connect into `head`, which flows to the output

  // tremolo
  if (R.trem) {
    const tg = c.createGain(); tg.gain.value = 1 - R.trem[1] / 2;
    const lfo = c.createOscillator(); lfo.frequency.value = R.trem[0];
    const depth = c.createGain(); depth.gain.value = R.trem[1] / 2;
    lfo.connect(depth); depth.connect(tg.gain); lfo.start(t0); lfo.stop(stopAt); nodes.push(lfo);
    tg.connect(amp); head = tg;
  }
  // drive
  if (R.dr) { const ws = c.createWaveShaper(); ws.curve = driveCurve(R.dr); ws.connect(head); head = ws; }
  // filter
  if (R.lp) {
    const type = R.bp ? "bandpass" : "lowpass", Q = R.q ?? (R.bp ? 1 : 0.7);
    const cut = Math.min(16000, freq * R.lp + (R.bp ? 0 : 300)), ft = R.ft ?? .2;
    const filter = (fr, into) => { const f = c.createBiquadFilter(); f.type = type; f.Q.value = Q; f.frequency.value = fr; f.connect(into); return f; };
    if (R.fe && FADE_SWEEP(R)) {
      // a quick brightness envelope on a plain filter: a fade from a bright filter to the dark one, not a moving
      // filter. Firefox moves a filter's frequency in steps every few milliseconds, and on a fast sweep each step
      // ticks; a fade between two fixed filters is smooth in every browser and sounds nearly the same.
      const bright = c.createGain(), dark = c.createGain();
      bright.gain.setValueAtTime(1, t0); bright.gain.setTargetAtTime(0, t0, ft / 3);
      dark.gain.value = 0; dark.gain.setValueAtTime(0, t0); dark.gain.setTargetAtTime(1, t0, ft / 3);
      bright.connect(head); dark.connect(head);
      const split = c.createGain();
      split.connect(filter(Math.min(18000, cut * (1 + R.fe)), bright)); split.connect(filter(cut, dark));
      head = split;
    } else if (R.fe) { // slow or resonant sweeps really move: their small steps don't tick, and a resonance has to travel
      const f = filter(cut, head); f.frequency.setValueAtTime(Math.min(18000, cut * (1 + R.fe)), t0); f.frequency.setTargetAtTime(cut, t0, ft / 3);
      head = f;
    } else head = filter(cut, head);
  }
  // echo
  if (R.echo) {
    const dl = c.createDelay(1); dl.delayTime.value = R.echo[0];
    const fb = c.createGain(); fb.gain.value = R.echo[1];
    amp.disconnect(); amp.connect(out); amp.connect(dl); dl.connect(fb); fb.connect(dl); fb.connect(out);
  } else amp.connect(out);

  // pitch movement shared by all oscillators: bend and vibrato, in cents
  const pitchMods = [];
  // glide (type 9): a note that slides in starts at the pitch it comes from and gets to its own in glideTime, in place
  // of the instrument's own bend
  const glide = !arp && from != null && from !== p ? (from - p) * 100 : 0, gT = glide ? glideTime(from - p, dur) : 0;
  // fast arp (type 10): the pitch steps through the held notes every arp.ms, in place of the bend, without a new attack
  const arpAt = (fn) => { const dt = Math.max(0.001, arp.ms / 1000); for (let i = 0, t = t0; t < stopAt && i < 20000; i++, t += dt) fn(arp.offs[i % arp.offs.length], t); };
  const addPitch = (param) => {
    const base = param.value;
    if (arp) arpAt((o, t) => param.setValueAtTime(base + o * 100, t));
    else if (glide) { param.setValueAtTime(base + glide, t0); param.linearRampToValueAtTime(base, t0 + gT); }
    else if (R.bend) { param.setValueAtTime(R.bend[0] * 100, t0); param.setTargetAtTime(0, t0, R.bend[1] / 3); }
    pitchMods.push(param);
  };
  let vibGain = null;
  if (R.vib) {
    const lfo = c.createOscillator(); lfo.frequency.value = R.vib[0];
    vibGain = c.createGain(); vibGain.gain.setValueAtTime(0, t0);
    vibGain.gain.linearRampToValueAtTime(R.vib[1], t0 + (R.vib[2] || 0) + 0.05);
    lfo.connect(vibGain); lfo.start(t0); lfo.stop(stopAt); nodes.push(lfo);
  }

  if (R.noise) { // pitched noise: the filter (relative to the note) gives it its pitch
    const n = c.createBufferSource(); n.buffer = noiseBuffer(c); n.loop = true;
    if (arp) arpAt((o, t) => n.playbackRate.setValueAtTime(Math.pow(2, o / 12), t));
    else if (glide) { n.playbackRate.setValueAtTime(Math.pow(2, glide / 1200), t0); n.playbackRate.exponentialRampToValueAtTime(1, t0 + gT); }
    else if (R.bend) { n.playbackRate.setValueAtTime(Math.pow(2, R.bend[0] / 12), t0); n.playbackRate.setTargetAtTime(1, t0, R.bend[1] / 3); }
    n.connect(head); n.start(t0); n.stop(stopAt);
  } else {
    const layers = [[1, 1, 0], ...(R.st || [])];
    const total = layers.reduce((m, l) => m + l[1], 0);
    for (const [ratio, lvl, det] of layers) {
      const o = c.createOscillator(); setWave(c, o, R.w); o.frequency.value = freq * ratio; o.detune.value = det || 0;
      addPitch(o.detune);
      if (vibGain) vibGain.connect(o.detune);
      const lg = c.createGain(); lg.gain.value = lvl / total;
      if (R.fm) {
        const m = c.createOscillator(); m.frequency.value = freq * ratio * R.fm[0];
        const mg = c.createGain(); mg.gain.setValueAtTime(freq * ratio * R.fm[1], t0); mg.gain.setTargetAtTime(freq * ratio * R.fm[1] * 0.15, t0, R.fm[2] / 3);
        m.connect(mg); mg.connect(o.frequency); m.start(ts); m.stop(stopAt);
      }
      o.connect(lg); lg.connect(head); o.start(ts); o.stop(stopAt);
    }
    if (R.pc) { // a short percussive partial at the start (organ key click, music box tine)
      const o = c.createOscillator(); o.type = "sine"; o.frequency.value = freq * R.pc[0];
      const pg = c.createGain(); pg.gain.setValueAtTime(R.pc[1], t0); pg.gain.setTargetAtTime(0, t0, R.pc[2] / 3);
      o.connect(pg); pg.connect(head); o.start(t0); o.stop(Math.min(stopAt, t0 + R.pc[2] * 5));
    }
  }
  if (R.nz) { // breath, chiff or pick noise, filtered around the note
    const n = c.createBufferSource(); n.buffer = noiseBuffer(c); n.loop = true;
    const f = c.createBiquadFilter(); f.type = "bandpass"; f.frequency.value = Math.min(15000, freq * R.nz[2]); f.Q.value = 0.8;
    const ng = c.createGain(); ng.gain.setValueAtTime(R.nz[0], t0); ng.gain.setTargetAtTime(R.nz[0] * 0.35, t0, R.nz[1] / 3);
    ng.gain.setTargetAtTime(0, end, r / 3);
    n.connect(f); f.connect(ng); ng.connect(head); n.start(t0); n.stop(stopAt);
  }
  seal();
}

let noiseBuf = null;
function noiseSrc(c) {
  if (!noiseBuf || noiseBuf.sampleRate !== c.sampleRate) {
    noiseBuf = c.createBuffer(1, c.sampleRate, c.sampleRate);
    const d = noiseBuf.getChannelData(0);
    for (let i = 0; i < d.length; i++) d[i] = Math.random() * 2 - 1;
  }
  const n = c.createBufferSource(); n.buffer = noiseBuf; n.loop = true; return n;
}
function envGain(c, out, t, peak, decay, attack = 0.001) {
  // every starting value is set outright as well as at t: a hit that starts partway through one of the audio
  // engine's 128-sample blocks can otherwise run at the default (a gain of 1, 440 Hz) until that block ends
  const g = c.createGain(); g.gain.value = 0.0001;
  g.gain.setValueAtTime(0.0001, t);
  g.gain.exponentialRampToValueAtTime(peak, t + attack);
  g.gain.exponentialRampToValueAtTime(0.0001, t + attack + decay);
  g.connect(out); return g;
}
function filt(c, type, freq, q) { const f = c.createBiquadFilter(); f.type = type; f.frequency.value = freq; if (q) f.Q.value = q; return f; }
function drumHit(c0, out, k, t) {
  const { c, seal } = tracked(c0);
  const run = (node, d) => { node.start(t); node.stop(t + d + 0.05); };
  if (k === 0) { // kick: a falling sine thump
    const o = c.createOscillator(); o.type = "sine"; o.frequency.value = 150;
    o.frequency.setValueAtTime(150, t); o.frequency.exponentialRampToValueAtTime(45, t + 0.12);
    o.connect(envGain(c, out, t, 0.9, 0.3)); run(o, 0.31);
  } else if (k === 1) { // snare: noise burst plus a short tone
    const n = noiseSrc(c), f = filt(c, "highpass", 1200); n.connect(f); f.connect(envGain(c, out, t, 0.42, 0.16)); run(n, 0.17);
    const o = c.createOscillator(); o.type = "triangle"; o.frequency.value = 220;
    o.frequency.setValueAtTime(220, t); o.frequency.exponentialRampToValueAtTime(160, t + 0.05);
    o.connect(envGain(c, out, t, 0.32, 0.07)); run(o, 0.08);
  } else if (k === 2 || k === 3) { // hats: bright noise, short or long
    const d = k === 2 ? 0.045 : 0.3, n = noiseSrc(c), f = filt(c, "highpass", 7000);
    n.connect(f); f.connect(envGain(c, out, t, 0.26, d)); run(n, d);
  } else if (k === 4) { // clap: three quick bursts and a tail
    const n = noiseSrc(c), f = filt(c, "bandpass", 1400, 1.2), g = c.createGain();
    g.gain.value = 0.0001; g.gain.setValueAtTime(0.0001, t);
    for (const dt of [0, 0.011, 0.022]) { g.gain.setValueAtTime(0.5, t + dt); g.gain.exponentialRampToValueAtTime(0.06, t + dt + 0.009); }
    g.gain.setValueAtTime(0.4, t + 0.031); g.gain.exponentialRampToValueAtTime(0.0001, t + 0.2);
    n.connect(f); f.connect(g); g.connect(out); run(n, 0.21);
  } else if (k === 5 || k === 6) { // blocks: short synthetic blips, a fifth apart, for woodblock, rim, clave or cowbell parts (GM 77 and 76 in a .mid)
    const fr = k === 5 ? 392 : 587, o = c.createOscillator(), f = filt(c, "bandpass", fr * 1.5, 1.4);
    o.type = "square"; o.frequency.value = fr * 1.06; o.frequency.setValueAtTime(fr * 1.06, t); o.frequency.exponentialRampToValueAtTime(fr, t + 0.012);
    o.connect(f); f.connect(envGain(c, out, t, 0.55, 0.07)); run(o, 0.08);
  } else { // crash: long washy noise
    const n = noiseSrc(c), f = filt(c, "highpass", 4500);
    n.connect(f); f.connect(envGain(c, out, t, 0.28, 1.1, 0.003)); run(n, 1.1);
  }
  seal();
}

// drums sit under the voices: their transients peak far higher than a sustained note
const DRUM_LEVEL = 0.5;
// Output stage: a fixed soft-clip curve (not a compressor), untouched up to 80% of full scale and gently rounded
// above that, sample by sample, so loud hits never turn the following notes down.
const MASTER = 1.4;
// out.trim turns the whole song down when it would otherwise reach the curve (see headroom / fit, below)
function output(c, dest) {
  const out = c.createGain(), trim = c.createGain(), pre = c.createGain(), shaper = c.createWaveShaper();
  out.gain.value = MASTER; pre.gain.value = 0.5; out.trim = trim; out.chain = [trim, pre, shaper];
  const n = 4096, curve = new Float32Array(n);
  for (let i = 0; i < n; i++) {
    const y = (i / (n - 1)) * 4 - 2, a = Math.abs(y); // the shaper's -1..1 input stands for -2..2
    curve[i] = Math.sign(y) * (a <= 0.8 ? a : 0.8 + 0.12 * Math.tanh((a - 0.8) / 0.12)); // tops out at 0.92, leaving room for oversampling overshoot
  }
  shaper.curve = curve; shaper.oversample = "none"; // oversampling filters ring past the ceiling
  out.connect(trim); trim.connect(pre); pre.connect(shaper); shaper.connect(dest || c.destination);
  return out;
}
// Headroom: how far to turn a song down so that its loudest moment stays below the soft clip, where it would start
// to distort. Renders one pass silently (faster than real time), finds the highest sample, and returns one fixed gain
// for the whole song: 1 when it already fits (a song is never turned up), less when it doesn't. Fixed, not a
// compressor, so a loud moment never makes the notes after it duck.
//   const out = SQ1.output(ctx); await SQ1.fit(out, song); SQ1.play(ctx, song, out);
const CEILING = 0.8; // where the output curve starts to bend, in the output's own units
// rendered in slices (3 s, then 8 s at a time, each with 2 s of lead-in for notes still ringing), as the editor does,
// so a long song never becomes one huge render
async function peakOf(song, sampleRate = 16000) {
  const OAC = typeof OfflineAudioContext !== "undefined" ? OfflineAudioContext : typeof webkitOfflineAudioContext !== "undefined" ? webkitOfflineAudioContext : null;
  if (!OAC) return 0;
  const stepSec = 60 / song.bpm / song.spq, total = songLength(song);
  const secs = (swungStep(song, total) - swungStep(song, 0)) * stepSec + 2; // plus the last notes' release and the crash's tail
  let peak = 0;
  for (let a = 0; a < secs; ) {
    const b = Math.min(secs, a ? a + 8 : 3), lead = a ? 2 : 0, len = b - a + lead;
    const oc = new OAC(1, Math.max(1, Math.ceil(len * sampleRate)), sampleRate);
    const o = oc.createGain(); o.gain.value = MASTER; o.connect(oc.destination);
    play(oc, song, o, lead - a, { window: len }); // song time a - lead is this render's time 0
    const data = (await oc.startRendering()).getChannelData(0);
    for (let i = Math.floor(lead * sampleRate); i < data.length; i++) { const x = Math.abs(data[i]); if (x > peak) peak = x; }
    a = b;
  }
  return peak;
}
// measured at 16 kHz for speed, which reads the peak a little low, and drum noise differs each time: hence the margin
const HEAD_MARGIN = 1.12;
async function headroom(song) { const peak = (await peakOf(song)) * HEAD_MARGIN; return peak > CEILING ? CEILING / peak : 1; }
async function fit(out, song) { const g = await headroom(song); out.trim.gain.value = g; return g; }
// Schedule one pass of a decoded song at time `when` (default: just after now) into `out` (default: output(c)).
// Returns the time the pass ends; call again at that time, with the same `out`, to loop without a gap.
//
// Playback renders ahead: the notes and drum hits are rendered a second at a time in an OfflineAudioContext, about
// 1.5 s before they play, and handed to `c` as finished audio. Synthesized live, a dense song can ask more of a
// phone's real-time audio thread than it has, and it hiccups; rendered ahead, the work only has to keep up on average.
// Each voice and the drums render to a stem of their own, played through their own level. The first moments of a
// pass, with no time to render them first, are synthesized live (so it starts at once), as is everything when
// opts.live is set, the browser has no OfflineAudioContext, or rendering fails.
// SQ1.stop(out) ends every pass playing into `out`.
const LOOKAHEAD = 1.5; // seconds of music prepared ahead
const CHUNK = 1; // seconds of music per offline render
const PRE = 0.05; // each render starts this much before its first note, so voices keep their phase offsets (see voiceNote)
const MIN_LEAD = 0.35; // a chunk with less time than this before it plays is synthesized live instead
const OAC = typeof OfflineAudioContext !== "undefined" ? OfflineAudioContext : typeof webkitOfflineAudioContext !== "undefined" ? webkitOfflineAudioContext : null;
// a render that fails falls back to live synthesis for a while, then rendering is tried again
let renderBrokenUntil = OAC ? 0 : Infinity;
const renderBroken = () => Date.now() < renderBrokenUntil;
let renderTook = 0.2; // seconds a chunk takes to render on this device (a guess until measured): a chunk with less
// time than that before it plays is synthesized live rather than rendered late
const passes = new Set();
let pumpTimer = null;
function pumpAll() {
  for (const p of passes) {
    renderAhead(p);
    if (p.i >= p.notes.length && !p.busy) passes.delete(p);
  }
  if (!passes.size && pumpTimer) { clearInterval(pumpTimer); pumpTimer = null; }
}
function renderAhead(p) {
  const c = p.c;
  while (!p.busy && p.i < p.notes.length) {
    const now = c.currentTime, a = p.at;
    if (a > now + LOOKAHEAD) return;
    let j = p.i; while (j < p.notes.length && p.notes[j].t < a + CHUNK) j++;
    const batch = p.notes.slice(p.i, j); p.i = j; p.at = a + CHUNK;
    if (!batch.length) continue;
    if (p.liveOnly || renderBroken() || a - PRE - now < Math.max(MIN_LEAD, renderTook * 1.5 + 0.1)) { // no time to render it first: synthesize it live
      for (const n of batch) if (n.t > now - 0.1) n.play(c, p.live[n.ch], n.t); // already late (the page stalled): skipped
      continue;
    }
    const sr = c.sampleRate, t0 = a - PRE, len = Math.max(...batch.map((n) => n.end)) - t0, nch = p.nv + 1;
    const fail = () => { renderBrokenUntil = Date.now() + 10000; p.busy = false; p.i -= batch.length; p.at = a; };
    let oc; try { oc = new OAC(nch, Math.ceil(len * sr), sr); } catch { fail(); continue; }
    const merge = oc.createChannelMerger(nch); merge.connect(oc.destination);
    const into = {};
    for (let k = 0; k < nch; k++) { const g = oc.createGain(); g.channelCount = 1; g.channelCountMode = "explicit"; g.connect(merge, 0, k); into[k < p.nv ? k : "d"] = g; }
    into.soft = oc.createGain(); into.soft.gain.value = SOFT_GAIN; into.soft.connect(into.d);
    for (const n of batch) n.play(oc, into[n.ch], n.t - t0);
    p.busy = true;
    const began = performance.now();
    const done = (buf) => {
      p.busy = false;
      renderTook = renderTook * 0.7 + (performance.now() - began) / 1000 * 0.3; // how long a render takes here, smoothed
      if (!passes.has(p)) return; // stopped meanwhile
      const src = c.createBufferSource(), split = c.createChannelSplitter(nch);
      src.buffer = buf; src.connect(split);
      for (let k = 0; k < nch; k++) split.connect(k < p.nv ? p.live[k] : p.live.d, k);
      const at = c.currentTime;
      if (t0 >= at) src.start(t0); else src.start(at, at - t0); // finished late: join it where it should be by now
      src.onended = () => { src.disconnect(); split.disconnect(); };
      renderAhead(p);
    };
    let r; try { r = oc.startRendering(); } catch { r = null; }
    if (r && r.then) r.then(done, () => { fail(); renderAhead(p); });
    else oc.oncomplete = (e) => done(e.renderedBuffer); // older Safari: an event, not a promise
  }
}
function play(c, song, out, when, opts = {}) {
  out = out || output(c);
  // times count from the first stored step's swung time, so a pass is exactly as long as the next one's start (with a
  // pickup, step 0 can sit off a swing pair's start)
  const total = songLength(song), s0 = swungStep(song, 0);
  const start = (when === undefined ? c.currentTime + 0.05 : when) - s0 * 60 / song.bpm / song.spq;
  const stepSec = 60 / song.bpm / song.spq, notes = [], live = {};
  // more than two parts at once add up: they're scaled by √(2 / parts), a voice group counting as one (see mixOf)
  const mix = mixOf(song), vbus = c.createGain();
  vbus.gain.value = mix.bus; vbus.connect(out);
  for (const [k, v] of playParts(song).entries()) { // (a fast arp group plays as its first voice: see playParts)
    // each voice at its saved level (an extension; full when there isn't one), and its share of a group
    const vg = c.createGain(); vg.gain.value = levelGain(v.level) * mix.share[k]; vg.connect(vbus); live[k] = vg;
    const R = INSTRUMENTS[v.voice] || INSTRUMENTS[DEFAULT_VOICE];
    const froms = glideFroms(v); // (glide, type 9)
    v.notes.forEach((n, i) => {
      const t = start + swungStep(song, n.s) * stepSec, d = swingOf(song) ? (swungStep(song, n.s + n.l) - swungStep(song, n.s)) * stepSec : n.l * stepSec; // (swing, type 8)
      notes.push({ t, ch: k, end: t + d + (R.r ?? 0.1) * 4 + 0.1 + (R.echo ? R.echo[0] * 6 : 0),
        play: (cx, o, tt) => voiceNote(cx, o, v.voice, n.p, tt, d, 1, voicePhase(k), froms[i], n.arp) });
    });
  }
  const dbus = c.createGain(); dbus.gain.value = DRUM_LEVEL * levelGain(song.drums.level); dbus.connect(out);
  const softBus = c.createGain(); softBus.gain.value = SOFT_GAIN; softBus.connect(dbus);
  live.d = dbus; live.soft = softBus;
  // drums follow the running order when there is one (an extension), else the main pattern loops; soft hits play 10 dB down
  for (const [st, k, soft] of drumEvents(song, total)) {
    const t = start + swungStep(song, st) * stepSec;
    notes.push({ t, ch: soft ? "soft" : "d", end: t + 1.3, play: (cx, o, tt) => drumHit(cx, o, k, tt) });
  }
  notes.sort((x, y) => x.t - y.t);
  // an offline context renders faster than real time, so it gets everything up front, as do hosts without timers
  const offline = (typeof OfflineAudioContext !== "undefined" && c instanceof OfflineAudioContext) ||
    (typeof webkitOfflineAudioContext !== "undefined" && c instanceof webkitOfflineAudioContext);
  // (opts.window: only what starts in the first that many seconds of `c`, for a slice of a longer render)
  if (offline || typeof setInterval !== "function") { for (const n of notes) if (!opts.window || (n.t >= 0 && n.t < opts.window)) n.play(c, live[n.ch], n.t); return start + swungStep(song, total) * stepSec; }
  const p = { c, out, notes, i: 0, at: start, busy: false, nv: song.parts.length, live, liveOnly: !!opts.live };
  passes.add(p);
  pumpAll();
  if (!pumpTimer && passes.size) pumpTimer = setInterval(pumpAll, 50);
  return start + swungStep(song, total) * stepSec;
}
// Stop everything playing into `out` (what play() was given, or SQ1.output's result): no more notes are scheduled,
// and the sound fades out over a few milliseconds. `out` can't be reused afterwards; make a new one with SQ1.output.
function stop(out) {
  for (const p of passes) if (p.out === out) passes.delete(p);
  try { out.gain.setTargetAtTime(0, out.context.currentTime, 0.01); setTimeout(() => { out.disconnect(); for (const n of out.chain || []) n.disconnect(); }, 200); } catch {}
}
// stop everything playing on a context, including passes started without an `out` of their own
function stopAll(c) { for (const o of new Set([...passes].filter((p) => p.c === c).map((p) => p.out))) stop(o); }

const SQ1 = { VERSION, PREFIX, cleanText, KIT, KIT_GM, DRUM_LEVEL, decodeText, encodeText, decodeBytes, encodeSong, songLength, drumEvents, barSteps, levelGain, FULL_LEVEL, SOFT_GAIN, storedOf, musicalOf, leadOf, emptySong, play, stop, stopAll, output, headroom, fit, peakOf, INSTRUMENTS, voiceNote, drumHit, b91encode, b91decode, spreadChords, mixOf, cleanMessage, MESSAGE_MAX, swungStep, swingUnit, glideFroms, heldSegments, playParts, FAST_MS, FAST_MIN, textBytes, findSequences, passSeconds, loops, MAX_SECONDS, MIN_LOOP_SECONDS, DATAGRAM_TYPE, wrapDatagram, unwrapDatagram, cleanName };
if (typeof module !== "undefined" && module.exports) module.exports = SQ1;
else root.SQ1 = SQ1;
})(typeof globalThis !== "undefined" ? globalThis : this);
