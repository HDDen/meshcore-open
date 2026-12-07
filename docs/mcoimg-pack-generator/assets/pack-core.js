/* Focused editor for the supplied three-TEXT MCOimg v4 template. No codec changes. */
(function (root) {
  'use strict';
  const TEMPLATE = '140048f09d7f18e42f310ee28487fc92947f30ab096c85285f08050bf6e1f60fa3e52d99c04926d31a5d5fb74167dd5384433527e5a1f5c6a143edf56efba001';
  const encoder = new TextEncoder();
  const fromHex = h => Uint8Array.from(h.match(/../g), x => parseInt(x, 16));
  const bitsOf = bytes => Array.from(bytes).flatMap(x => Array.from({length: 8}, (_, k) => (x >>> k) & 1));
  const templateBits = bitsOf(fromHex(TEMPLATE).slice(2));
  const prefixes = [templateBits.slice(0, 60), templateBits.slice(119, 154), templateBits.slice(228, 258)];
  function fail(message) { throw new Error(message); }
  function write(bits, n, width) { for (let k = 0; k < width; k++) bits.push((n >>> k) & 1); }
  function varuint(n) {
    const a = []; do { const b = n & 127; n >>>= 7; a.push(b | (n ? 128 : 0)); } while (n); return a;
  }
  function compact(bits, n) {
    if (n <= 3) { write(bits, 0, 1); write(bits, n, 2); }
    else if (n <= 19) { write(bits, 1, 2); write(bits, n - 4, 4); }
    else if (n <= 275) { write(bits, 3, 3); write(bits, n - 20, 8); }
    else { write(bits, 7, 3); for (const b of varuint(n)) write(bits, b, 8); }
  }
  function frame(text) {
    const result = root.MCOtxt.encodeFrame(text);
    if (!result.ok) fail(result.error?.message || result.message || 'Не удалось закодировать текст MCOtxt');
    const data = result.data;
    if (!(data instanceof Uint8Array)) fail('Некорректный результат MCOtxt');
    let p = 0; while (data[p++] & 128) { if (p > 5) fail('Некорректная длина MCOtxt'); }
    return {data: data.slice(p), length: result.bitLength};
  }
  function makeSticker(symbol, caption) {
    const lines = caption.replace(/\r\n?/g, '\n').split('\n');
    const texts = [symbol, lines.shift() || '', lines.join('\n')];
    const bits = [];
    for (let i = 0; i < 3; i++) {
      bits.push(...prefixes[i]);
      const f = frame(texts[i]); compact(bits, f.length);
      for (let k = 0; k < f.length; k++) bits.push((f.data[k >> 3] >> (7 - (k & 7))) & 1);
    }
    write(bits, 0, 4); // END, followed by canonical zero padding. No transport tail.
    const bytes = new Uint8Array(2 + Math.ceil(bits.length / 8)); bytes[0] = 0x14;
    bits.forEach((v, i) => { bytes[2 + (i >> 3)] |= v << (i & 7); });
    return bytes;
  }
  function readSticker(bytes) {
    if (bytes[0] !== 0x14 || bytes[1] !== 0) fail('Ожидался шаблон v4 без transport tail');
    const bits = bitsOf(bytes.slice(2)); let p = 0;
    function read(n) { if (p + n > bits.length) fail('Обрезанный BIN'); let v = 0; for (let k = 0; k < n; k++) v += bits[p++] * 2 ** k; return v; }
    function length() {
      if (!read(1)) return read(2);
      if (!read(1)) return read(4) + 4;
      if (!read(1)) return read(8) + 20;
      let v = 0, shift = 0, b; do { b = read(8); v += (b & 127) * 2 ** shift; shift += 7; if (shift > 35) fail('Некорректная длина'); } while (b & 128); return v;
    }
    const texts = [];
    for (const prefix of prefixes) {
      for (const expected of prefix) if (read(1) !== expected) fail('Геометрия отличается от шаблона');
      const n = length(), data = new Uint8Array(Math.ceil(n / 8));
      for (let k = 0; k < n; k++) data[k >> 3] |= read(1) << (7 - (k & 7));
      const result = root.MCOtxt.decodeFrame({data: new Uint8Array([...varuint(n), ...data])});
      if (!result.ok) fail('Не удалось прочитать MCOtxt'); texts.push(result.text);
    }
    if (read(4) !== 0 || bits.length - p > 7) fail('Некорректный конец документа');
    while (p < bits.length) if (read(1)) fail('Ненулевое дополнение');
    return texts;
  }
  function crc32(bytes) {
    let crc = 0xffffffff;
    for (const b of bytes) { crc ^= b; for (let k = 0; k < 8; k++) crc = (crc >>> 1) ^ (crc & 1 ? 0xedb88320 : 0); }
    return (crc ^ 0xffffffff) >>> 0;
  }
  function record(size) {
    const bytes = new Uint8Array(size), view = new DataView(bytes.buffer);
    return {bytes, u16: (p, v) => view.setUint16(p, v, true), u32: (p, v) => view.setUint32(p, v, true)};
  }
  // ZIP32 STORE: files stay byte-identical; local UTF-8 filenames, no server/CDN dependency.
  function zip(files) {
    if (files.length > 65535) fail('Слишком много файлов для ZIP32');
    const parts = [], directory = [], names = new Set(); let offset = 0, dirSize = 0;
    for (const file of files) {
      if (names.has(file.name) || /(^\/|\\|(^|\/)\.\.(\/|$))/.test(file.name)) fail('Некорректное имя файла ZIP');
      names.add(file.name); const name = encoder.encode(file.name), data = file.data;
      if (name.length > 65535 || data.length > 0xffffffff) fail('Файл слишком большой');
      const crc = crc32(data), h = record(30); h.u32(0, 0x04034b50); h.u16(4, 20); h.u16(6, 0x800);
      h.u16(12, 0x21); h.u32(14, crc); h.u32(18, data.length); h.u32(22, data.length); h.u16(26, name.length);
      parts.push(h.bytes, name, data);
      const c = record(46); c.u32(0, 0x02014b50); c.u16(4, 20); c.u16(6, 20); c.u16(8, 0x800);
      c.u16(14, 0x21); c.u32(16, crc); c.u32(20, data.length); c.u32(24, data.length); c.u16(28, name.length); c.u32(42, offset);
      directory.push(c.bytes, name); dirSize += 46 + name.length; offset += 30 + name.length + data.length;
      if (offset + dirSize > 0xffffffff) fail('Архив слишком большой для ZIP32');
    }
    const end = record(22); end.u32(0, 0x06054b50); end.u16(8, files.length); end.u16(10, files.length);
    end.u32(12, dirSize); end.u32(16, offset);
    return new Blob([...parts, ...directory, end.bytes], {type: 'application/zip'});
  }
  // Pack identity differs from a raw file checksum for v3/v4 transport metadata.
  function identityHash(bytes) {
    if (!(bytes instanceof Uint8Array) || !bytes.length) fail('Пустой BIN для MD5');
    const identity = bytes[0] === 0x14 ? root.PackBinPreview.canonicalPayload(bytes) : bytes;
    return root.MCOImgBrowser.packIdentityHash(identity);
  }
  // More candidates than the gallery's 100-card limit: faces and animals.
  const emojiCandidates = Object.freeze([
    ...Array.from({length:80}, (_,i) => String.fromCodePoint(0x1f600+i)),
    ...Array.from({length:63}, (_,i) => String.fromCodePoint(0x1f400+i)),
  ]);
  function availableEmojis(used) {
    const occupied = new Set(Array.from(used, value => value.trim().normalize('NFC')));
    const available = emojiCandidates.filter(value => !occupied.has(value));
    if (!available.length) fail('Нет свободных эмодзи');
    return available;
  }
  function randomEmoji(used, random = Math.random) {
    const available = availableEmojis(used);
    return available[Math.floor(random() * available.length)];
  }
  function nextEmoji(used) { return availableEmojis(used)[0]; }
  function safeName(name) {
    const cleaned = name.normalize('NFC').replace(/[<>:"/\\|?*\x00-\x1f]/g, '_').replace(/[. ]+$/g, '');
    return cleaned && !/^(con|prn|aux|nul|com[1-9]|lpt[1-9])(\.|$)/i.test(cleaned) ? cleaned : 'file_' + cleaned;
  }
  root.PackCore = Object.freeze({makeSticker, readSticker, zip, crc32, identityHash, randomEmoji, nextEmoji, safeName, template: () => fromHex(TEMPLATE)});
}(typeof window !== 'undefined' ? window : globalThis));
