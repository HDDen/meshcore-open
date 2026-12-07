(function () {
  'use strict';
  const $ = s => document.querySelector(s), form = $('#metadata'), host = $('#stickers');
  const stickers = []; let sequence = 0, pending = 0, busy = false;
  let extraMetadata = {}, packExtras = [];
  let emojiListCursor = 0;
  const metadataKeys = ['name','id','ver','author','authorUrl','packUrl','maxImageSize','maxChatSize','preferredGalleryView'];
  const LIMIT = 200 * 1024 * 1024;
  const formats = /\.(png|webp|gif|jpe?g|json|lottie)$/i;
  function status(text, error = false) { $('#status').textContent = text; $('#status').classList.toggle('error', error); }
  function field(name) { return form.elements.namedItem(name); }
  function metadata() {
    const info = {...extraMetadata, name: field('name').value.trim(), id: field('id').value.trim(), ver: field('ver').value.trim()};
    for (const name of ['author', 'authorUrl', 'packUrl']) { const v = field(name).value.trim(); if (v) info[name] = v; }
    for (const name of ['maxImageSize', 'maxChatSize']) {
      const raw = field(name).value.trim(); if (raw) info[name] = Number(raw);
    }
    info.preferredGalleryView = field('preferredGalleryView').value;
    return info;
  }
  function automaticCaption() { return 'Стикерпак\n' + field('packUrl').value.trim(); }
  function sync() {
    $('#json-preview').textContent = JSON.stringify(metadata(), null, 2);
    $('#sticker-count').textContent = `${stickers.length} шт.`;
    $('#export-summary').textContent = `${stickers.length} стикеров · ${stickers.reduce((n, s) => n + s.files.length, 0)} оригиналов · ZIP собирается на этом устройстве`;
    stickers.forEach((s, i) => { s.el.querySelector('.number').textContent = String(i + 1).padStart(2, '0'); });
    validateSymbols(); $('#export-pack').disabled = busy || pending > 0; $('#open-pack').disabled = busy || pending > 0;
    $('#request-emoji-list').disabled = busy || pending > 0;
  }
  function validateSymbols() {
    const counts = new Map();
    for (const s of stickers.filter(s => s.source === 'text')) { const key = s.symbol.value.trim().normalize('NFC'); counts.set(key, (counts.get(key) || 0) + 1); }
    for (const s of stickers) {
      const key = s.symbol.value.trim().normalize('NFC');
      const error = s.source !== 'text' ? '' : !key ? 'Заполните эмодзи или текст' : counts.get(key) > 1 ? 'Такое значение уже есть в паке' : '';
      s.el.querySelector('.symbol-error').textContent = error; s.symbol.classList.toggle('invalid', !!error);
      s.symbol.setCustomValidity(error);
    }
  }
  // Preview only: typography varies across browsers. The BIN retains the exact template geometry.
  function paint(s) {
    if (s.source === 'bin') { paintImported(s); return; }
    s.drawToken = (s.drawToken || 0) + 1;
    s.el.querySelector('.bin-dimensions').textContent = '17 × 16';
    const targetCanvas = s.el.querySelector('canvas'); targetCanvas.width = 340; targetCanvas.height = 320;
    const canvas = s.el.querySelector('canvas'), ctx = canvas.getContext('2d');
    ctx.clearRect(0, 0, 340, 320); ctx.fillStyle = '#fff'; ctx.fillRect(0, 0, 340, 320);
    const lines = s.caption.value.replace(/\r\n?/g, '\n').split('\n');
    const texts = [s.symbol.value.trim(), lines.shift() || '', lines.join('\n')];
    const geometry = [{x:0,y:2,w:16,font:3}, {x:3,y:9,w:10,font:1}, {x:0,y:11,w:16,font:1}];
    ctx.save(); ctx.scale(20, 20); ctx.fillStyle = '#000'; ctx.textBaseline = 'top';
    texts.forEach((text, i) => {
      const g = geometry[i]; ctx.font = `${g.font}px Arial, sans-serif`;
      const rows = [];
      for (const paragraph of text.split('\n')) {
        let row = '';
        const units = typeof Intl.Segmenter === 'function'
          ? Array.from(new Intl.Segmenter('ru', {granularity:'grapheme'}).segment(paragraph), v => v.segment)
          : Array.from(paragraph);
        for (const char of units) { if (row && ctx.measureText(row + char).width > g.w) { rows.push(row); row = ''; } row += char; }
        rows.push(row);
      }
      rows.forEach((row, n) => ctx.fillText(row, g.x + (g.w - ctx.measureText(row).width) / 2 + 0.5, g.y + 0.5 + n * g.font * 1.15));
    }); ctx.restore();
    try {
      s.bin = s.preservedTemplateBin || PackCore.makeSticker(texts[0], s.caption.value); s.binError = '';
      s.el.querySelector('.bin-size').textContent = `${s.bin.length} байт BIN${s.bin.length > 160 ? ' · проверьте лимит передачи в приложении' : ''}`;
    } catch (e) { s.bin = null; s.binError = e.message; s.el.querySelector('.bin-size').textContent = e.message; }
  }
  function updateSource(s) {
    const imported = s.source === 'bin';
    s.el.querySelector('.text-settings').hidden = imported;
    s.el.querySelector('.bin-settings').hidden = !imported;
    s.symbol.required = !imported; s.symbol.disabled = imported;
    s.caption.disabled = imported;
    s.el.querySelector('.reset-caption').disabled = imported;
    s.el.querySelector('.preview-note').textContent = imported
      ? 'Предпросмотр BIN: v1–v3 растровые, v4 векторные, текстовые и смешанные. Шрифты могут отличаться от приложения. В архив попадают исходные байты файла.'
      : 'Шрифты и переносы LoRa-превью могут отличаться от приложения. В BIN сохраняется геометрия исходного шаблона.';
  }
  function paintImported(s) {
    const canvas = s.el.querySelector('canvas'), token = s.drawToken = (s.drawToken || 0) + 1;
    if (!s.imported) {
      s.bin = null; s.binError = 'Выберите готовый .mcoimg.bin';
      canvas.width = 340; canvas.height = 320;
      const ctx = canvas.getContext('2d'); ctx.font = '15px sans-serif'; ctx.textAlign = 'center'; ctx.fillStyle = '#6d7b73'; ctx.fillText('Выберите .mcoimg.bin',170,160);
      s.el.querySelector('.bin-size').textContent = s.binError; s.el.querySelector('.bin-dimensions').textContent = '—'; return;
    }
    s.bin = s.imported.bytes; s.binError = '';
    const doc = s.imported.doc;
    s.el.querySelector('.bin-dimensions').textContent = `${doc.width} × ${doc.height}`;
    s.el.querySelector('.bin-size').textContent = `${s.bin.length} байт BIN · v${doc.version}${s.bin.length > 160 ? ' · проверьте лимит передачи' : ''}`;
    // Draw to a detached canvas, so a late decode cannot overwrite a newer selection.
    const staging = document.createElement('canvas');
    s.binDrawPromise = PackBinPreview.draw(s.bin, staging, doc).then(() => {
      if (token !== s.drawToken || !stickers.includes(s)) return;
      canvas.width = staging.width; canvas.height = staging.height; canvas.getContext('2d').drawImage(staging, 0, 0);
    }).catch(error => {
      if (token === s.drawToken && s.source === 'bin') { s.binError = error.message; s.el.querySelector('.bin-size').textContent = error.message; status(error.message, true); }
    });
  }
  async function loadBin(s, file) {
    if (!file) return;
    const request = s.binRequest = (s.binRequest || 0) + 1; pending++; sync();
    try {
      if (!/\.bin$/i.test(file.name) || !file.size || file.size > 1024 * 1024) throw new Error('Выберите непустой BIN размером до 1 МБ');
      const bytes = new Uint8Array(await file.arrayBuffer());
      const doc = PackBinPreview.decode(bytes);
      // Preflight drawing: never accept a file whose preview cannot be decoded.
      await PackBinPreview.draw(bytes, document.createElement('canvas'), doc);
      if (request !== s.binRequest || !stickers.includes(s)) return;
      s.imported = {bytes, doc, name:file.name};
      s.el.querySelector('.bin-file-name').textContent = file.name;
      if (s.source === 'bin') { paint(s); view(s,'lora'); }
      status('BIN загружен. Исходные байты будут сохранены в архиве.');
    } catch (error) { if (request === s.binRequest) status('BIN не принят: ' + error.message, true); }
    finally { pending--; sync(); }
  }
  function schedulePaint(s) {
    clearTimeout(s.paintTimer);
    s.paintTimer = setTimeout(() => { if (stickers.includes(s)) paint(s); }, 160);
  }
  function disposePreview(s) {
    s.previewToken++;
    if (s.animation) s.animation.destroy(); s.animation = null;
    if (s.objectUrl) URL.revokeObjectURL(s.objectUrl); s.objectUrl = null;
    s.el.querySelector('.original-preview').replaceChildren();
  }
  function placeholder(s, text) { const p = document.createElement('p'); p.textContent = text; s.el.querySelector('.original-preview').replaceChildren(p); }
  function view(s, mode) {
    s.mode = mode;
    s.el.querySelector('canvas').hidden = mode !== 'lora';
    s.el.querySelector('.original-preview').hidden = mode !== 'original';
    for (const b of s.el.querySelectorAll('.tab')) { const active = b.dataset.view === mode; b.classList.toggle('active', active); b.setAttribute('aria-pressed', String(active)); }
    if (mode === 'original') original(s); else disposePreview(s);
  }
  async function original(s) {
    disposePreview(s); const token = s.previewToken;
    const entry = s.files[s.selected] || s.files[0];
    if (!entry) { placeholder(s, 'Выберите оригинал. Без него в архив попадёт PNG-превью LoRa-экземпляра.'); return; }
    const box = s.el.querySelector('.original-preview');
    if (/\.lottie$/i.test(entry.name)) {
      placeholder(s, '.lottie сохранится в архиве. Для предпросмотра выберите Lottie JSON или изображение.'); return;
    }
    if (/\.json$/i.test(entry.name)) {
      try {
        const data = JSON.parse(await entry.file.text());
        if (token !== s.previewToken || !stickers.includes(s)) return;
        if (!Array.isArray(data.layers) || !(data.w > 0 && data.h > 0 && data.fr > 0)) throw new Error('Файл не похож на Lottie JSON');
        if ((data.assets || []).some(a => a.p && !/^data:image\//i.test(a.p)) || (data.fonts?.list || []).some(f => f.fPath)) {
          throw new Error('Для локального превью Lottie должен содержать встроенные изображения и не запрашивать внешние шрифты');
        }
        s.animation = lottie.loadAnimation({container:box, renderer:'svg', loop:true, autoplay:!matchMedia('(prefers-reduced-motion: reduce)').matches, animationData:data});
        s.animation.addEventListener('data_failed', () => { if (token === s.previewToken) placeholder(s, 'Не удалось показать Lottie. Исходный файл сохранится в паке.'); });
      } catch (e) { if (token === s.previewToken) placeholder(s, e.message); }
      return;
    }
    const img = document.createElement('img'); img.alt = entry.name;
    s.objectUrl = URL.createObjectURL(entry.file); img.src = s.objectUrl;
    img.addEventListener('error', () => { if (token === s.previewToken) placeholder(s, 'Браузер не смог открыть изображение. Проверьте файл перед сборкой.'); }); box.append(img);
  }
  function fileList(s) {
    const list = s.el.querySelector('.file-list'); list.replaceChildren();
    s.files.forEach((entry, index) => {
      const li = document.createElement('li'); li.classList.toggle('selected', index === s.selected);
      const name = document.createElement('button'); name.type = 'button'; name.className = 'file-name'; name.textContent = `${entry.name} · ${(entry.file.size / 1024).toFixed(1)} КБ`;
      name.addEventListener('click', () => { s.selected = index; fileList(s); view(s, 'original'); });
      const remove = document.createElement('button'); remove.type = 'button'; remove.className = 'quiet danger'; remove.textContent = '×'; remove.setAttribute('aria-label', 'Удалить ' + entry.name);
      remove.addEventListener('click', () => { s.files.splice(index, 1); s.selected = Math.min(s.selected, Math.max(0, s.files.length - 1)); fileList(s); if (s.mode === 'original') original(s); sync(); });
      li.append(name, remove); list.append(li);
    });
  }
  async function addFiles(s, files) {
    if (busy) return;
    pending++; sync();
    try {
      for (const file of files) {
        if (!formats.test(file.name)) throw new Error('Неподдерживаемый формат: ' + file.name);
        const total = stickers.reduce((sum, item) => sum + item.files.reduce((n, f) => n + f.file.size, 0), 0);
        if (total + file.size > LIMIT) throw new Error('Общий размер оригиналов ограничен 200 МБ для сборки в памяти браузера');
        let name = PackCore.safeName(file.name); if (/\.json$/i.test(name) && !/\.lottie\.json$/i.test(name)) name = name.replace(/\.json$/i, '.lottie.json');
        if (/\.json$/i.test(name)) { const data = JSON.parse(await file.text()); if (!Array.isArray(data.layers) || !(data.w > 0 && data.h > 0 && data.fr > 0)) throw new Error('Ожидался Lottie JSON: ' + file.name); }
        if (!stickers.includes(s)) return;
        if (s.files.some(f => f.name.toLowerCase() === name.toLowerCase())) throw new Error('Файл с таким именем уже добавлен: ' + name);
        s.files.push({name, file});
      }
      fileList(s); if (s.files.length) { s.selected = s.files.length - 1; view(s, 'original'); } status('Файлы добавлены. Они доступны только в этой вкладке.');
    } catch (e) { fileList(s); status(e.message, true); }
    finally { pending--; sync(); }
  }
  const isFileDrag = event => Array.from(event.dataTransfer?.types || []).includes('Files');
  function clearFileDrag() {
    for (const s of stickers) { s.dragDepth = 0; s.el.querySelector('.upload').classList.remove('drag-over'); }
  }
  function wireOriginalDrop(s) {
    const zone = s.el.querySelector('.upload');
    s.dragDepth = 0;
    zone.addEventListener('dragenter', event => {
      if (!isFileDrag(event)) return;
      event.preventDefault();
      if (!busy) { s.dragDepth++; zone.classList.add('drag-over'); }
    });
    zone.addEventListener('dragover', event => {
      if (!isFileDrag(event)) return;
      event.preventDefault(); event.dataTransfer.dropEffect = busy ? 'none' : 'copy';
    });
    zone.addEventListener('dragleave', () => {
      s.dragDepth = Math.max(0, s.dragDepth - 1);
      if (!s.dragDepth) zone.classList.remove('drag-over');
    });
    zone.addEventListener('drop', event => {
      if (!isFileDrag(event)) return;
      event.preventDefault(); event.stopPropagation(); clearFileDrag();
      if (!busy) addFiles(s, Array.from(event.dataTransfer.files));
    });
  }
  // Keep a missed file drop from navigating away and losing the unsaved pack.
  window.addEventListener('dragover', event => {
    if (!isFileDrag(event)) return;
    event.preventDefault();
    if (busy || !event.target.closest?.('.upload')) event.dataTransfer.dropEffect = 'none';
  });
  window.addEventListener('drop', event => { if (isFileDrag(event)) event.preventDefault(); clearFileDrag(); });
  window.addEventListener('dragend', clearFileDrag);
  function emojiPolicy() { return $('input[name="new-emoji-policy"]:checked').value; }
  function listedEmojis() {
    const value = $('#new-emoji-list').value;
    return value.trim() ? value.split('|').map(item => item.trim()) : [];
  }
  function nextStickerSymbol(first) {
    if (emojiPolicy() === 'list') return listedEmojis()[emojiListCursor++] ?? '';
    if (first) return '😀';
    const choose = emojiPolicy() === 'ordered' ? PackCore.nextEmoji : PackCore.randomEmoji;
    return choose(stickers.map(item => item.symbol.value));
  }
  function updateEmojiPolicy() {
    const useList = emojiPolicy() === 'list';
    $('#emoji-list-settings').hidden = !useList;
    const values = listedEmojis(), seed = stickers[0];
    // Only the untouched example follows the list; imported/edited text stays.
    if (useList && values.length && seed?.initialExample && seed.autoSymbol) {
      seed.symbol.value = values[0]; seed.preservedTemplateBin = null;
      emojiListCursor = Math.max(emojiListCursor, 1);
      paint(seed); sync();
    }
  }
  function addSticker(first = false, initial = null) {
    if (stickers.length >= 100) { status('В одном паке можно собрать до 100 стикеров.', true); return; }
    const seed = stickers[0]; const el = $('#sticker-template').content.firstElementChild.cloneNode(true);
    const s = {id:++sequence, el, symbol:el.querySelector('.symbol'), caption:el.querySelector('.caption'), files:[], selected:0, previewToken:0, autoCaption:seed ? seed.autoCaption : true, mode:'lora', source:'text', imported:null};
    s.el.querySelector('.source-select').addEventListener('change', event => { s.source = event.target.value; clearTimeout(s.paintTimer); updateSource(s); paint(s); sync(); });
    s.el.querySelector('.bin-file').addEventListener('change', event => { const file = event.target.files[0]; event.target.value = ''; loadBin(s,file); });
    s.el.querySelector('.clear-bin').addEventListener('click', () => { s.binRequest = (s.binRequest || 0) + 1; s.imported = null; s.el.querySelector('.bin-file-name').textContent = 'Файл не выбран'; paint(s); sync(); });
    s.initialExample = first && !initial; s.autoSymbol = !initial;
    s.symbol.value = initial ? initial.texts?.[0] ?? '' : nextStickerSymbol(first);
    s.caption.value = initial?.texts ? initial.texts[1] + '\n' + initial.texts[2] : seed ? seed.caption.value : automaticCaption();
    s.extraFiles = initial?.extras || [];
    if (initial) {
      s.autoCaption = false; s.files = initial.files; s.imported = initial.imported;
      s.source = initial.texts ? 'text' : 'bin';
      s.preservedTemplateBin = initial.texts ? initial.imported.bytes : null;
      el.querySelector('.source-select').value = s.source;
      el.querySelector('.bin-file-name').textContent = initial.imported.name;
      fileList(s);
    }
    // Associate real labels with each control, including mobile screen readers.
    for (const control of el.querySelectorAll('input,textarea')) { control.id = `sticker-${s.id}-${control.className}`; control.closest('label')?.setAttribute('for', control.id); }
    s.symbol.addEventListener('input', () => { s.autoSymbol = false; s.preservedTemplateBin = null; schedulePaint(s); sync(); });
    s.caption.addEventListener('input', () => { s.preservedTemplateBin = null; s.autoCaption = false; schedulePaint(s); });
    el.querySelector('.reset-caption').addEventListener('click', () => { s.preservedTemplateBin = null; s.autoCaption = true; s.caption.value = automaticCaption(); paint(s); });
    wireOriginalDrop(s);
    el.querySelector('.files').addEventListener('change', event => { const files = Array.from(event.target.files); event.target.value = ''; addFiles(s, files); });
    el.querySelector('.clear-files').addEventListener('click', () => { s.files = []; s.selected = 0; fileList(s); disposePreview(s); if (s.mode === 'original') original(s); sync(); });
    el.querySelector('.remove-sticker').addEventListener('click', () => { clearTimeout(s.paintTimer); disposePreview(s); stickers.splice(stickers.indexOf(s), 1); el.remove(); sync(); });
    for (const tab of el.querySelectorAll('.tab')) tab.addEventListener('click', () => view(s, tab.dataset.view));
    stickers.push(s); host.append(el); updateSource(s); paint(s);
    if (initial && s.files.length) view(s, 'original');
    sync();
    if (!first && !initial) { s.symbol.focus({preventScroll:true}); el.scrollIntoView({block:'start', behavior:matchMedia('(prefers-reduced-motion: reduce)').matches ? 'instant' : 'smooth'}); }
  }
  function validate() {
    const info = metadata();
    for (const name of ['name','id','ver']) if (!info[name]) { field(name).focus(); throw new Error('Заполните обязательные поля пака'); }
    if (!/^[a-zA-Z0-9_-]+$/.test(info.id)) { field('id').focus(); throw new Error('ID: только латиница, цифры, дефис и подчёркивание'); }
    for (const name of ['authorUrl','packUrl']) if (info[name]) { let url; try { url = new URL(info[name]); } catch (_) {} if (!url || !['https:','http:'].includes(url.protocol)) { field(name).focus(); throw new Error('Укажите полный HTTP(S)-адрес в поле ' + name); } }
    for (const name of ['maxChatSize','maxImageSize']) if (name in info && (!Number.isFinite(info[name]) || info[name] <= 0 || name === 'maxImageSize' && !Number.isInteger(info[name]))) { field(name).focus(); throw new Error('Размер должен быть положительным числом; размер галереи — целым'); }
    if (!stickers.length) throw new Error('Добавьте хотя бы один стикер');
    validateSymbols();
    for (const s of stickers) { if (s.source === 'text' && !s.symbol.checkValidity()) { s.symbol.focus(); s.symbol.reportValidity(); throw new Error('Эмодзи/текст должны быть заполнены и уникальны'); } paint(s); if (s.binError) throw new Error(s.binError); }
    return info;
  }
  function download(blob, name) {
    const a = document.createElement('a'), url = URL.createObjectURL(blob); a.href = url; a.download = name; document.body.append(a); a.click(); a.remove(); setTimeout(() => URL.revokeObjectURL(url), 60000);
  }
  $('#export-pack').addEventListener('click', async () => {
    if (busy || pending) return; let controls;
    try {
      const info = validate(); busy = true;
      controls = Array.from(document.querySelectorAll('input,textarea,select,button')); controls.forEach(c => { c.disabled = true; });
      const files = [{name:'info.json', data:new TextEncoder().encode(JSON.stringify(info, null, 2) + '\n')}, ...packExtras];
      for (let i = 0; i < stickers.length; i++) {
        const s = stickers[i], folder = `images/${String(i + 1).padStart(3, '0')}`;
        status(`Подготовка стикера ${i + 1} из ${stickers.length}…`);
        files.push({name:folder + '/sticker.mcoimg.bin', data:s.bin});
        files.push({name:folder + '/sticker.md5', data:new TextEncoder().encode(PackCore.identityHash(s.bin))});
        for (const extra of s.extraFiles) files.push({name:folder + '/' + extra.name, data:extra.data});
        await s.binDrawPromise;
        if (s.binError) throw new Error(s.binError);
        if (!s.files.length) {
          const blob = await new Promise(resolve => s.el.querySelector('canvas').toBlob(resolve, 'image/png'));
          if (!blob) throw new Error('Не удалось создать PNG-превью');
          files.push({name:folder + '/preview.png', data:new Uint8Array(await blob.arrayBuffer())});
        } else for (const f of s.files) files.push({name:folder + '/' + f.name, data:new Uint8Array(await f.file.arrayBuffer())});
        await new Promise(resolve => setTimeout(resolve, 0));
      }
      status('Сборка ZIP-архива…'); await new Promise(resolve => setTimeout(resolve, 0));
      const blob = PackCore.zip(files); download(blob, `${info.id}-${PackCore.safeName(info.ver)}.mcoimg.pack`);
      status(`Готово: ${stickers.length} стикеров, ${(blob.size / 1024).toFixed(1)} КБ. Скачивание запущено.`);
    } catch (e) { status(e.message || 'Не удалось собрать пак', true); }
    finally { busy = false; controls?.forEach(c => { c.disabled = false; }); stickers.forEach(updateSource); sync(); }
  });
  function editableTemplateTexts(bytes, doc) {
    try { return PackCore.readSticker(bytes); } catch (_) { /* Recognize the previous supplied text template below. */ }
    const geometries = [
      [[0,2,16,3],[3,9,10,1],[0,11,16,1]],
      [[0,2,16,4],[3,9,10,1],[0,11,16,1]],
      [[0,1,16,6],[3,9,10,1],[0,11,16,1]],
      [[4,1,5,6],[3,9,10,1],[0,11,16,1]],
    ];
    const background = PackBinPreview.decode(PackCore.template()).background;
    if (doc.version !== 4 || doc.width !== 17 || doc.height !== 16 || doc.profile !== 2 || doc.background !== background || doc.figures.length !== 3) return null;
    const matches = geometries.some(geometry => doc.figures.every((f,i) => f.kind === 'text' &&
      f.origin[0] === geometry[i][0] && f.origin[1] === geometry[i][1] &&
      f.width === geometry[i][2] && f.font === geometry[i][3] && f.align === 1 &&
      f.style.fill === null && f.style.stroke === 0 && f.style.width === 1));
    return matches ? doc.figures.map(f => f.text) : null;
  }
  async function openPack(file) {
    if (!file || busy || pending) return;
    let controls; busy = true;
    try {
      controls = Array.from(document.querySelectorAll('input,textarea,select,button')); controls.forEach(c => { c.disabled = true; });
      if (!/\.mcoimg\.pack$/i.test(file.name) || !file.size || file.size > 320 * 1024 * 1024) throw new Error('Выберите .mcoimg.pack размером до 320 МБ');
      status('Чтение пака…');
      const pack = await PackReader.readPack(new Uint8Array(await file.arrayBuffer()));
      const prepared = [];
      for (const entry of pack.stickers) {
        status(`Проверка стикера ${prepared.length + 1} из ${pack.stickers.length}…`);
        const bytes = entry.bin.data, doc = PackBinPreview.decode(bytes);
        await PackBinPreview.draw(bytes, document.createElement('canvas'), doc);
        const texts = editableTemplateTexts(bytes, doc);
        prepared.push({
          imported:{bytes,doc,name:entry.bin.name}, texts, extras:entry.extras,
          files:entry.originals.map(f => ({name:f.name,file:new File([f.data],f.name.split('/').at(-1))})),
        });
      }
      // Validate and prepare every file before replacing the current editable pack.
      for (const s of stickers) { clearTimeout(s.paintTimer); disposePreview(s); }
      stickers.length = 0; emojiListCursor = 0; host.replaceChildren();
      extraMetadata = Object.fromEntries(Object.entries(pack.info).filter(([key]) => !metadataKeys.includes(key)));
      packExtras = pack.extras;
      for (const key of metadataKeys) field(key).value = pack.info[key] ?? '';
      field('preferredGalleryView').value = pack.info.preferredGalleryView === 'classicFormats' ? 'classicFormats' : 'LoRa';
      for (const entry of prepared) addSticker(false, entry);
      status(`Пак открыт: ${prepared.length} стикеров. Можно редактировать и скачать заново.`);
    } catch (error) { status('Пак не открыт: ' + error.message, true); }
    finally { busy = false; controls?.forEach(c => { c.disabled = false; }); stickers.forEach(updateSource); sync(); }
  }
  $('#open-pack').addEventListener('click', () => $('#pack-file').click());
  $('#pack-file').addEventListener('change', event => { const file=event.target.files[0];event.target.value='';openPack(file); });
  form.addEventListener('submit', event => event.preventDefault());
  form.addEventListener('input', event => {
    if (event.target.name === 'packUrl') for (const s of stickers) if (s.autoCaption) { s.preservedTemplateBin = null; s.caption.value = automaticCaption(); schedulePaint(s); }
    sync();
  });
  for (const control of document.querySelectorAll('input[name="new-emoji-policy"]')) control.addEventListener('change', updateEmojiPolicy);
  $('#new-emoji-list').addEventListener('input', updateEmojiPolicy);
  $('#request-emoji-list').addEventListener('click', async () => {
    if (busy || pending || emojiPolicy() !== 'list') return;
    const url = window.prompt('Введите url стикерпака');
    if (url === null) return;
    if (!url.trim()) { window.alert('Введите URL стикерпака.'); return; }
    pending++; sync(); status('Запрашиваем список эмодзи…');
    try {
      const {getEmojiList} = await import('./emoji-pack.js');
      const result = await getEmojiList(url.trim());
      const input = $('#new-emoji-list'); input.value = result;
      input.dispatchEvent(new Event('input', {bubbles:true}));
      const message = result ? 'Список эмодзи получен и записан в поле.' : 'Запрос выполнен: стикерпак вернул пустой список эмодзи.';
      status(message); window.alert(message);
    } catch (error) {
      const message = 'Не удалось получить список эмодзи: ' + (error.message || 'неизвестная ошибка');
      status(message, true); window.alert(message);
    } finally { pending--; sync(); }
  });
  $('#add-sticker').addEventListener('click', () => addSticker());
  $('#copy-json').addEventListener('click', async () => {
    const text = JSON.stringify(metadata(), null, 2);
    try {
      if (navigator.clipboard && window.isSecureContext) await navigator.clipboard.writeText(text);
      else {
        const area = document.createElement('textarea'); area.value = text; document.body.append(area); area.select();
        const copied = document.execCommand('copy'); area.remove(); if (!copied) throw new Error('Выделите JSON и скопируйте вручную');
      }
      status('info.json скопирован');
    } catch (e) { status(e.message || 'Не удалось скопировать JSON', true); }
  });
  window.addEventListener('beforeunload', () => { for (const s of stickers) disposePreview(s); });
  addSticker(true); updateEmojiPolicy();
}());
