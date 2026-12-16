// Owner-run conformance capture from the unchanged, pinned meshseq reference.
// No Dart implementation, audio playback, network, or existing fixture writes.
'use strict';
const assert = require('node:assert/strict');
const crypto = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');
const { spawnSync } = require('node:child_process');

const root = path.resolve(__dirname, '..');
const vendor = path.join(root, 'third_party', 'meshseq');
const readJson = p => JSON.parse(fs.readFileSync(p, 'utf8').replace(/^\uFEFF/, ''));
const manifest = readJson(path.join(vendor, 'reference-manifest.json'));
assert.equal(manifest.schema, 1);
for (const [file, hash] of Object.entries(manifest.files)) {
  assert.equal(crypto.createHash('sha256').update(fs.readFileSync(path.join(vendor, file)))
    .digest('hex'), hash, `Pinned reference changed: ${file}`);
}
const args = process.argv.slice(2);
assert(args.length === 0 || (args.length === 1 && args[0] === '--write'),
  'Usage: node tool/meshseq_reference_baseline.cjs [--write]');
const result = spawnSync(process.execPath, [path.join(vendor, 'tests', 'check-vectors.js')],
  { stdio: 'inherit' });
if (result.error) throw result.error;
assert.equal(result.status, 0, 'Unchanged upstream test vectors must pass first');

const SQ1 = require(path.join(vendor, 'site', 'sq1-player.js'));
assert.equal(SQ1.VERSION, manifest.version);
const vectors = readJson(path.join(vendor, 'test-vectors.json')).vectors;
const hex = data => Buffer.from(data).toString('hex');
const describe = song => ({ song, seconds: SQ1.passSeconds(song), loops: SQ1.loops(song) });
function outcome(run) {
  try { return { accepted: true, value: run() }; }
  catch { return { accepted: false }; }
}
const decoded = vectors.map(v => ({
  name: v.name,
  input: v.text ? { text: v.text } : { hex: v.hex },
  expected: outcome(() => {
    const bytes = v.text ? SQ1.textBytes(v.text) : Buffer.from(v.hex, 'hex');
    return { hex: hex(bytes), ...describe(SQ1.decodeBytes(bytes)) };
  }),
}));
for (let i = 0; i < vectors.length; i++) {
  assert.equal(decoded[i].expected.accepted, !vectors[i].expect.error, vectors[i].name);
}
const sample = vectors.find(v => v.text && !v.expect.error).text;
const bytes = SQ1.textBytes(sample);
const texts = [
  sample, `before ${sample} after`, `${sample}\n${sample}`, `prefix${sample}`,
  ...['.', ',', ')', '!', '?', ':', '"'].map(p => `before ${sample}${p} after`),
  `\u00a0${sample}\u3000`, `\u200b${sample}`, 'sq1:', 'ordinary text',
  sample.replace(/"/g, '\u201d'), sample.replace('sq1:', 'sq1:\u200b'),
  sample.slice(0, -1), `${sample}A`,
];
const tokens = texts.map(text => ({ text, expected: SQ1.findSequences(text).map(item => ({
  start: item.start, end: item.end, text: item.text,
  hex: hex(SQ1.textBytes(item.text)), ...describe(item.song),
})) }));
const standaloneText = texts.map(text => ({ text, expected: outcome(() => ({
  hex: hex(SQ1.textBytes(text)), ...describe(SQ1.decodeText(text)),
})) }));
const time = 1700000000; // Fixed synthetic time, independent of the capture clock.
const names = ['', 'Alice', 'Тест', 'A'.repeat(32), 'я'.repeat(32)];
const valid = names.map(name => ({ name, time,
  hex: hex(SQ1.wrapDatagram(bytes, name, time)) }));
const plain = SQ1.wrapDatagram(bytes, '', time);
const unknown = Uint8Array.from(plain); unknown[1] = 0x54;
const mismatch = Uint8Array.from(plain); mismatch[1] = 0x43;
const invalid = [
  { name: 'empty', data: [] },
  { name: 'truncated-name-varuint', data: [0x80] },
  { name: 'noncanonical-name-varuint', data: [0x80, 0] },
  { name: 'name-over-64-bytes', data: [65, ...Array(65).fill(65), ...plain.slice(1)] },
  { name: 'unknown-subtype', data: unknown },
  { name: 'revision-mismatch', data: mismatch },
  ...Array.from({ length: 6 }, (_, size) => ({
    name: `truncated-envelope-${size}`, data: plain.slice(0, size),
  })),
];
const datagrams = [...valid.map(v => ({ name: v.name, hex: v.hex })),
  ...invalid.map(v => ({ name: v.name, hex: hex(v.data) }))].map(v => ({
    ...v, expected: outcome(() => {
      const envelope = SQ1.unwrapDatagram(Buffer.from(v.hex, 'hex'));
      return envelope == null ? null : { name: envelope.name, time: envelope.time,
        hex: hex(envelope.payload), ...describe(SQ1.decodeBytes(envelope.payload)) };
    }),
  }));
const captured = { schema: 1, sourceRevision: manifest.revision, version: SQ1.VERSION,
  dataType: SQ1.DATAGRAM_TYPE, decoded, standaloneText, tokens, encodedDatagrams: valid, datagrams };
const target = path.join(root, 'test', 'fixtures', 'meshseq', 'reference-baseline.json');
if (args[0] === '--write') {
  fs.mkdirSync(path.dirname(target), { recursive: true });
  fs.writeFileSync(target, JSON.stringify(captured) + '\n', { encoding: 'utf8', flag: 'wx' });
  console.log(`Captured unchanged reference baseline: ${path.relative(root, target)}`);
} else {
  assert(fs.existsSync(target), 'Capture once with --write, review and approve before integration');
  assert.deepEqual(JSON.parse(JSON.stringify(captured)), readJson(target));
  console.log('Pinned decoder, timing, tokens and datagram baseline match. No files written.');
}
