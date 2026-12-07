// Owner-run checks; no npm packages required. Optional fixture feeds the independent Dart decoder.
import fs from 'node:fs';
import path from 'node:path';
import vm from 'node:vm';
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
import {fileURLToPath} from 'node:url';
const root = path.dirname(path.dirname(fileURLToPath(import.meta.url)));
const context = {TextEncoder, TextDecoder, Uint8Array, DataView, Blob}; vm.createContext(context);
for (const name of ['vendor/mcotxt.js', 'vendor/mcoimg-codec.global.js', 'vendor/mcoimg-v3-codec.global.js', 'vendor/mcoimg-browser.global.js', 'bin-palettes.js', 'pack-core.js', 'bin-preview.js']) vm.runInContext(fs.readFileSync(path.join(root, 'assets', name), 'utf8'), context);
const core = context.PackCore;
const template = new Uint8Array(fs.readFileSync(path.join(root, 'assets/sticker-template.mcoimg.bin')));
assert.equal(Buffer.from(core.template()).toString('hex'), Buffer.from(template).toString('hex'));
assert.deepEqual(Array.from(core.readSticker(template)), ['🤔', 'Стикерпак', 'https://t.me/mcoadvanced/1772/4269']);
assert.equal(core.crc32(new TextEncoder().encode('123456789')), 0xcbf43926);
const md5 = bytes => createHash('md5').update(bytes).digest('hex');
assert.equal(core.identityHash(template), md5(template));
// Existing v2/v3 reference payloads; legacy is unchanged, only the v3 nonce is zeroed.
for (const base64 of ['uCAIBlNAsmYC', 'E3oBjQBCvgE=']) {
  const bytes = new Uint8Array(Buffer.from(base64,'base64')), expected = bytes.slice();
  if (expected[0] === 0x13) expected[1] = 0;
  assert.equal(core.identityHash(bytes), md5(expected));
}
const withTail = new Uint8Array([...template,2,123,0,0,0]); withTail[1]=91;
const preserved = withTail.slice();
assert.equal(core.identityHash(withTail), md5(template));
assert.deepEqual(withTail, preserved);
assert.throws(() => core.identityHash(withTail.slice(0,-1)));

// Every new card up to the application limit gets an unused emoji, even if
// the random generator repeatedly picks the same slot among available values.
const occupied = ['😀'];
for (let i=1;i<100;i++) {
  const symbol=core.randomEmoji(occupied,()=>0);
  assert.ok(symbol.length>0 && !occupied.includes(symbol));
  occupied.push(symbol);
}
assert.equal(new Set(occupied).size,100);
assert.notEqual(core.randomEmoji(['  😀  '],()=>0),'😀');
const lastCandidate=core.randomEmoji([],()=>0.999999);
assert.notEqual(core.randomEmoji([lastCandidate],()=>0.999999),lastCandidate);

assert.equal(core.nextEmoji([]),'😀');
assert.equal(core.nextEmoji(['😀']),'😁');
assert.equal(core.nextEmoji(['😀','😂']),'😁'); // Reuse the earliest free slot.
assert.equal(core.nextEmoji(['  😀  ','😁']),'😂');
const ordered=[];
for(let i=0;i<100;i++) { const symbol=core.nextEmoji(ordered);assert.ok(symbol&&!ordered.includes(symbol));ordered.push(symbol); }
assert.equal(new Set(ordered).size,100);

const cases = [
  ['😀', 'Стикерпак\nhttps://example.com/smiles.mcoimg.pack'],
  ['👩‍🚀', 'Другой заголовок\nhttps://example.com/pack\nЕщё строка'],
  ['QRS', 'Стикерпак\n'],
  ['е\u0308', '\n' + 'https://example.com/'.repeat(28)],
];
for (const [symbol, caption] of cases) {
  const bin = core.makeSticker(symbol, caption), lines = caption.split('\n');
  const expected = [symbol, lines.shift(), lines.join('\n')].map(context.MCOtxt.normalizeText);
  assert.deepEqual(Array.from(core.readSticker(bin)), expected);
  assert.equal(bin[0], 0x14); assert.equal(bin[1], 0);
}
assert.throws(() => core.readSticker(template.slice(0, -5)));
assert.equal(core.safeName('../../wrong.png').includes('/'), false);
const info = {name:'Test pack', id:'test-pack', ver:'1.0.0', preferredGalleryView:'classicFormats', maxChatSize:128};
// A real tiny PNG for archive/import validation, independent of browser canvas.
const png = new Uint8Array(Buffer.from('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=', 'base64'));
const files = [{name:'info.json', data:new TextEncoder().encode(JSON.stringify(info))}];
const expected = [];
cases.forEach(([symbol, caption], i) => {
  const folder = `images/${String(i + 1).padStart(3, '0')}`;
  const bin = core.makeSticker(symbol, caption);
  files.push({name:folder + '/sticker.mcoimg.bin', data:bin}, {name:folder + '/sticker.md5', data:new TextEncoder().encode(core.identityHash(bin))}, {name:folder + '/оригинал.png', data:png});
  assert.equal(core.identityHash(bin), md5(bin));
  const lines = caption.split('\n'); expected.push([symbol, lines.shift(), lines.join('\n')].map(context.MCOtxt.normalizeText));
});
const zip = new Uint8Array(await core.zip(files).arrayBuffer()), view = new DataView(zip.buffer), decoder = new TextDecoder();
let offset = 0;
for (const file of files) {
  assert.equal(view.getUint32(offset, true), 0x04034b50);
  assert.equal(view.getUint16(offset + 8, true), 0);
  assert.equal(view.getUint16(offset + 6, true), 0x800);
  const length = view.getUint32(offset + 18, true), nameLength = view.getUint16(offset + 26, true);
  const start = offset + 30 + nameLength;
  assert.equal(decoder.decode(zip.slice(offset + 30, start)), file.name);
  assert.deepEqual(zip.slice(start, start + length), file.data);
  assert.equal(view.getUint32(offset + 14, true), core.crc32(file.data));
  offset = start + length;
}
assert.equal(view.getUint32(offset, true), 0x02014b50);
assert.equal(view.getUint32(zip.length - 22, true), 0x06054b50);
assert.equal(view.getUint16(zip.length - 12, true), files.length);
assert.throws(() => core.zip([{name:'../oops', data:png}]));
assert.throws(() => core.zip([{name:'a', data:png}, {name:'a', data:png}]));
if (process.argv.includes('--write-fixture')) {
  const out = path.join(root, 'tests/generated'); fs.mkdirSync(out, {recursive:true});
  fs.writeFileSync(path.join(out, 'sample.mcoimg.pack'), zip);
  fs.writeFileSync(path.join(out, 'expected.json'), JSON.stringify(expected));
  console.log('Wrote tests/generated sample archive for independent Dart verification.');
}
console.log('Template text extraction, new text round trips, ZIP records, CRC and path checks passed.');
