// Checks site/sq1-player.js against test-vectors.json.  Run: node tests/check-vectors.js
// Also a worked example of reading the vectors from another language: decode, then compare tempo, grid, bar length,
// sequence length, each voice's notes and level, every drum hit (with its soft flag) and which pattern hits are soft.
const fs = require("fs"), path = require("path");
const SQ1 = require(path.join(__dirname, "..", "site", "sq1-player.js"));
const data = JSON.parse(fs.readFileSync(path.join(__dirname, "..", "test-vectors.json"), "utf8"));
const LETTERS = "ABCDEFGH";

function describe(song, rev) {
  const L = SQ1.songLength(song), voices = [];
  song.parts.forEach((v, k) => {
    const lastEnd = v.notes.reduce((m, n) => Math.max(m, n.s + n.l), 0);
    if (!v.notes.length && !v.end) return;
    const e = { voice: k + 1, instrument: v.voice, lowest: v.base, notes: v.notes.map((n) => [n.s, n.l, n.p]).sort((a, b) => a[0] - b[0] || a[1] - b[1] || a[2] - b[2]) };
    if (v.end && v.end > lastEnd) e.ends_at = v.end;
    if (v.level != null && v.level < SQ1.FULL_LEVEL) e.level = v.level; // extension 3; absent means full
    if (SQ1.swingUnit(song) && v.notes.length) e.swung_starts = e.notes.map((n) => SQ1.swungStep(song, n[0])); // extension 8: in steps
    if (v.glide) { e.glide = true; e.glides_from = SQ1.glideFroms({ ...v, notes: e.notes.map(([s, l, p]) => ({ s, l, p })) }); } // extension 9
    voices.push(e);
  });
  const P = SQ1.barSteps(song) * song.drums.bars, hits = SQ1.drumEvents(song, L);
  let drums = null;
  if (hits.length || [song.drums.hits, ...(song.drums.extra || [])].some((p) => p.some((h) => h.some((s) => s < P)))) {
    // the patterns in use, as the running order names them (unused ones dropped, as the reference does)
    const order = (song.drums.order && song.drums.order.length ? song.drums.order : [0]);
    const used = [...new Set(order.filter((x) => x))].sort((a, b) => a - b), all = [song.drums.hits, ...(song.drums.extra || [])];
    const allSoft = [song.drums.soft, ...(song.drums.extraSoft || [])].map((p) => p || [[], [], [], [], [], [], [], []]);
    const pats = [all[0], ...used.map((x) => all[x])], softs = [allSoft[0], ...used.map((x) => allSoft[x] || allSoft[0].map(() => []))];
    const byKit = (h) => Object.fromEntries(h.map((s, k) => [SQ1.KIT[k], s.filter((x) => x < P).sort((a, b) => a - b)]).filter(([, s]) => s.length));
    drums = { bars: song.drums.bars, pattern_steps: P,
      patterns: pats.map(byKit),
      // extension 4: which of each pattern's hits are soft (a soft bit only counts on a real hit)
      soft: pats.map((h, j) => byKit(h.map((s, k) => (softs[j][k] || []).filter((x) => s.includes(x))))),
      order: order.map((x) => LETTERS[x ? used.indexOf(x) + 1 : 0]).join(""), hits };
    if (song.drums.level != null && song.drums.level < SQ1.FULL_LEVEL) drums.level = song.drums.level;
  }
  const out = { revision: rev, grid: song.spq, bpm: song.bpm, bar_steps: SQ1.barSteps(song), length_steps: L, voices, drums };
  if (song.loop) out.loop = true; // header bit 7
  if (SQ1.leadOf(song)) out.pickup = song.pickup; // extension 5
  if (song.groups) out.groups = song.groups.map((ks) => ks.map((k) => k + 1)); // extension 6
  if (song.message) out.message = song.message; // extension 7
  if (song.swing) out.swing = song.swing; // extension 8
  if (song.swing16) out.swing16 = true;
  const fast = (song.groups || []).filter((ks) => song.parts[ks[0]].fast).map((ks) => ({ group: ks[0] + 1, ms: song.parts[ks[0]].fast,
    held: SQ1.heldSegments(ks.flatMap((k) => song.parts[k].notes)).map((g) => [g.s, g.l, g.set]) }));
  if (fast.length) out.fast_arp = fast; // extension 10
  return out;
}
// the same JSON text for equal values, whatever order the keys were written in
const canon = (x) => JSON.stringify(x, (k, v) => v && typeof v === "object" && !Array.isArray(v) ? Object.fromEntries(Object.keys(v).sort().map((q) => [q, v[q]])) : v);

let failed = 0;
for (const v of data.vectors) {
  let ok;
  try {
    const bytes = v.text ? SQ1.textBytes(v.text) : Uint8Array.from(Buffer.from(v.hex, "hex"));
    const got = describe(SQ1.decodeBytes(bytes), bytes[0] >> 4);
    ok = !v.expect.error && canon(got) === canon(v.expect);
    if (!ok && !v.expect.error) console.log("   got     ", canon(got).slice(0, 300), "\n   expected", canon(v.expect).slice(0, 300));
  } catch (e) { ok = !!v.expect.error; if (!ok) console.log("   threw:", e.message); }
  console.log(ok ? "ok  " : "FAIL", v.name);
  if (!ok) failed++;
}
console.log(`${data.vectors.length - failed} of ${data.vectors.length} passed`);
process.exit(failed ? 1 : 0);
