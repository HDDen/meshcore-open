// Owner-run in a browser via tests/browser.html on the local PHP server.
(async function () {
  const frame = document.querySelector('#generator'), output = document.querySelector('#result');
  function check(condition, message) { if (!condition) throw new Error(message); }
  async function until(predicate, message) {
    const end = performance.now() + 12000;
    while (!predicate()) { if (performance.now() > end) throw new Error(message); await new Promise(resolve => setTimeout(resolve, 25)); }
  }
  try {
    await until(() => frame.contentDocument?.querySelector('.source-select'), 'Генератор не открылся');
    const w = frame.contentWindow, d = frame.contentDocument, card = d.querySelector('.sticker');
    const select = card.querySelector('.source-select'), symbol = card.querySelector('.symbol');
    const status = () => d.querySelector('#status').textContent;
    function mode(value) { select.value = value; select.dispatchEvent(new w.Event('change', {bubbles:true})); }
    function upload(bytes, name='test.mcoimg.bin') {
      const transfer = new w.DataTransfer(); transfer.items.add(new w.File([bytes], name));
      const input = card.querySelector('.bin-file'); input.files = transfer.files; input.dispatchEvent(new w.Event('change', {bubbles:true}));
    }
    mode('bin');
    check(card.querySelector('.text-settings').hidden && symbol.disabled, 'Поля шаблона должны скрываться');
    check(!card.querySelector('.bin-settings').hidden, 'Поле BIN должно появиться');
    check(card.querySelector('.bin-size').textContent.includes('Выберите'), 'Пустой BIN не должен заменяться шаблоном');
    const original = new w.Uint8Array(await (await w.fetch('assets/sticker-template.mcoimg.bin')).arrayBuffer());
    // Same visible scene, distinct nonce and nonempty transport tail preserved in ZIP.
    const bytes = new w.Uint8Array(original.length + 5); bytes.set(original); bytes[1] = 77;
    bytes.set([2,123,0,0,0], original.length);
    upload(bytes);
    await until(() => status().startsWith('BIN загружен') && !d.querySelector('#export-pack').disabled, 'BIN не загрузился');
    check(card.querySelector('.bin-dimensions').textContent === '17 × 16', 'Неверные размеры BIN');
    const canvas = card.querySelector('canvas'), pixels = canvas.getContext('2d').getImageData(0,0,canvas.width,canvas.height).data;
    check(pixels.some((v,i) => i % 4 === 0 && v < 100), 'Предпросмотр BIN пустой');
    mode('text'); check(symbol.value === '😀' && !symbol.disabled, 'Текст шаблона должен сохраниться');
    mode('bin'); check(card.querySelector('.bin-file-name').textContent === 'test.mcoimg.bin', 'BIN должен сохраниться между переключениями');
    upload(new w.Uint8Array([0x14,0]),'broken.mcoimg.bin');
    await until(() => status().startsWith('BIN не принят') && !d.querySelector('#export-pack').disabled, 'Повреждённый BIN не отклонён');
    check(card.querySelector('.bin-file-name').textContent === 'test.mcoimg.bin', 'Ошибочный BIN заменил исправный');
    // Empty template text is irrelevant while BIN is selected.
    symbol.value = ''; symbol.dispatchEvent(new w.Event('input', {bubbles:true}));
    for (const [name,value] of Object.entries({name:'Test',id:'test-import',ver:'1'})) {
      const input = d.querySelector('#metadata').elements.namedItem(name); input.value=value; input.dispatchEvent(new w.Event('input', {bubbles:true}));
    }
    const objectUrls = new Map(), create = w.URL.createObjectURL.bind(w.URL), click = w.HTMLAnchorElement.prototype.click;
    let downloaded;
    w.URL.createObjectURL = blob => { const url=create(blob); objectUrls.set(url,blob); return url; };
    w.HTMLAnchorElement.prototype.click = function () { if(this.download) downloaded=objectUrls.get(this.href); else click.call(this); };
    try {
      d.querySelector('#export-pack').click();
      await until(() => downloaded || status().startsWith('Готово'), 'Пак не собрался с пустым полем эмодзи в режиме BIN');
      check(downloaded, 'Нет ZIP для скачивания');
      const zip=new Uint8Array(await downloaded.arrayBuffer()), view=new DataView(zip.buffer); let p=0, found=false, png=false, hashFound=false;
      while(p+30 <= zip.length && view.getUint32(p,true) === 0x04034b50) {
        const size=view.getUint32(p+18,true), n=view.getUint16(p+26,true), extra=view.getUint16(p+28,true), start=p+30+n+extra;
        const name=new TextDecoder().decode(zip.slice(p+30,p+30+n));
        if(name.endsWith('/sticker.mcoimg.bin')) { const actual=zip.slice(start,start+size); check(actual.length===bytes.length && actual.every((v,i)=>v===bytes[i]), 'Байты импортированного BIN изменились'); found=true; }
        if(name.endsWith('/sticker.md5')) { const hash=new TextDecoder().decode(zip.slice(start,start+size)); check(/^[0-9a-f]{32}$/.test(hash) && hash===w.PackCore.identityHash(original), 'Неверный канонический MD5 в архиве'); hashFound=true; }
        if(name.endsWith('/preview.png')) png=true;
        p=start+size;
      }
      check(found && png && hashFound, 'В ZIP должны быть исходный BIN, MD5 и PNG-превью');
    } finally { w.URL.createObjectURL=create; w.HTMLAnchorElement.prototype.click=click; }
    await until(() => !d.querySelector('#export-pack').disabled, 'Сборка не завершилась');
    const zone = card.querySelector('.upload'), child = zone.querySelector('.upload-head');
    const pngBlob = await new Promise(resolve => canvas.toBlob(resolve, 'image/png'));
    const files = new w.DataTransfer();
    files.items.add(new w.File([pngBlob], 'original-one.png', {type:'image/png'}));
    files.items.add(new w.File([pngBlob], 'original-two.png', {type:'image/png'}));
    function drag(target, type, data=files) {
      const event = new w.DragEvent(type, {bubbles:true,cancelable:true,dataTransfer:data});
      target.dispatchEvent(event); return event;
    }
    drag(zone, 'dragenter'); drag(child, 'dragenter'); drag(child, 'dragleave');
    check(zone.classList.contains('drag-over'), 'Подсветка исчезла при переходе между элементами блока');
    check(drag(zone, 'dragover').defaultPrevented, 'Зона не принимает файлы');
    check(drag(child, 'drop').defaultPrevented, 'Drop должен отменять открытие файла браузером');
    await until(() => zone.querySelectorAll('.file-list li').length===2 && !d.querySelector('#export-pack').disabled, 'Несколько файлов не добавились перетаскиванием');
    check(!zone.classList.contains('drag-over'), 'Подсветка осталась после drop');
    const invalid = new w.DataTransfer(); invalid.items.add(new w.File(['invalid'], 'unsupported.txt'));
    drag(zone,'drop',invalid);
    await until(() => status().includes('Неподдерживаемый формат'), 'Drop обходит проверку форматов');
    check(zone.querySelectorAll('.file-list li').length===2, 'Ошибочный файл изменил список оригиналов');
    check(drag(d.body,'drop',files).defaultPrevented, 'Drop вне зоны должен сохранять открытую страницу');
    zone.querySelector('.clear-files').click();
    check(!zone.querySelector('.file-list li'), 'Очистка перетащенных файлов не сработала');
    card.querySelector('.clear-bin').click();
    check(card.querySelector('.bin-file-name').textContent === 'Файл не выбран', 'Очистка BIN не сработала');
    d.querySelector('#export-pack').click();
    check(status().includes('Выберите готовый'), 'Без BIN сборка должна блокироваться');
    mode('text'); check(!symbol.disabled && !card.querySelector('.text-settings').hidden, 'Возврат к шаблону не сработал');
    // Open a pre-existing pack, edit its template/metadata, and export it again.
    check(d.querySelector('#open-pack'), 'Нет кнопки открытия пака');
    const pngBytes=new w.Uint8Array(await pngBlob.arrayBuffer());
    const legacy=new w.Uint8Array(Array.from(atob('E3oBjQBCvgE='),c=>c.charCodeAt(0)));
    const oldTemplate=new w.Uint8Array('140048f09d7f38e3a4320ee28487fc8c807f30ab096c85285f08050bf6e1f60fa3e50d8ef0cdbdcae8fa7a6830a975576f326ee400'.match(/../g).map(h=>parseInt(h,16)));
    const previousGeometry=new w.Uint8Array('140048f09d7f18e3af320ee28487fc8c807f30ab096c85285f08050bf6e1f60fa3e50d8ef0cdbdcae8fa7a6830a975576f326ee400'.match(/../g).map(h=>parseInt(h,16)));
    // Distinct texts keep this compatibility fixture exportable under the
    // existing uniqueness rule; retain the exact older geometry/style prefix.
    const previousTemplate=w.PackCore.makeSticker('😁','Стикерпак\nhttps://t.me/any_link');
    for(let bit=0;bit<60;bit++) {
      const index=2+(bit>>3), mask=1<<(bit&7);
      previousTemplate[index]=(previousTemplate[index]&~mask)|(previousGeometry[index]&mask);
    }
    const packInfo={name:'Imported',id:'imported',ver:'1',preferredGalleryView:'classicFormats',extension:{preserved:true}};
    const archive=w.PackCore.zip([
      {name:'info.json',data:new TextEncoder().encode(JSON.stringify(packInfo))},
      {name:'notes.txt',data:new TextEncoder().encode('Keep root extra')},
      {name:'images/1/source.mcoimg.bin',data:original},
      {name:'images/1/original.png',data:pngBytes},
      {name:'images/1/extra.txt',data:new TextEncoder().encode('Keep sticker extra')},
      {name:'images/2/source.mcoimg.bin',data:legacy},
      {name:'images/2/original.png',data:pngBytes},
      {name:'images/3/source.mcoimg.bin',data:oldTemplate},
      {name:'images/3/original.png',data:pngBytes},
      {name:'images/4/source.mcoimg.bin',data:previousTemplate},
      {name:'images/4/original.png',data:pngBytes},
    ]);
    function openArchive(blob,name='existing.mcoimg.pack') {
      const transfer=new w.DataTransfer();transfer.items.add(new w.File([blob],name));
      const input=d.querySelector('#pack-file');input.files=transfer.files;input.dispatchEvent(new w.Event('change',{bubbles:true}));
    }
    const importListPolicy=d.querySelector('input[name="new-emoji-policy"][value="list"]');
    const importListInput=d.querySelector('#new-emoji-list');
    importListPolicy.checked=true;importListPolicy.dispatchEvent(new w.Event('change',{bubbles:true}));
    importListInput.value='Позиция 1|Позиция 2|Позиция 3|Позиция 4|Позиция 5';
    importListInput.dispatchEvent(new w.Event('input',{bubbles:true}));
    openArchive(archive);
    await until(()=>status().startsWith('Пак открыт:')&&!d.querySelector('#open-pack').disabled,'Пак не открылся');
    let cards=d.querySelectorAll('.sticker');check(cards.length===4,'Не восстановлены все стикеры');
    const importedSymbols=Array.from(cards,card=>card.querySelector('.symbol').value);
    d.querySelector('#add-sticker').click();
    let appended=Array.from(d.querySelectorAll('.sticker')).at(-1);
    check(appended.querySelector('.symbol').value==='Позиция 5','После импорта четырёх стикеров нужен пятый элемент списка');
    appended.querySelector('.remove-sticker').click();
    importListInput.value='Позиция 1|Позиция 2|Позиция 3|Позиция 4';
    importListInput.dispatchEvent(new w.Event('input',{bubbles:true}));
    check(Array.from(d.querySelectorAll('.symbol'),input=>input.value).every((v,i)=>v===importedSymbols[i]),'Список изменил импортированные тексты');
    d.querySelector('#add-sticker').click();
    appended=Array.from(d.querySelectorAll('.sticker')).at(-1);
    check(appended.querySelector('.symbol').value==='','После импорта пака длиннее списка новое поле должно быть пустым');
    appended.querySelector('.remove-sticker').click();
    const importRandomPolicy=d.querySelector('input[name="new-emoji-policy"][value="random"]');
    importRandomPolicy.checked=true;importRandomPolicy.dispatchEvent(new w.Event('change',{bubbles:true}));
    for (const card of cards) {
      check(card.querySelector('[data-view="original"]').getAttribute('aria-pressed')==='true' && card.querySelector('canvas').hidden && !card.querySelector('.original-preview').hidden,'Импортированный стикер должен показывать оригинал по умолчанию');
    }
    cards[0].querySelector('[data-view="lora"]').click();
    check(!cards[0].querySelector('canvas').hidden && cards[0].querySelector('.original-preview').hidden,'Переключение с оригинала на LoRa не работает');
    cards[0].querySelector('[data-view="original"]').click();
    check(cards[0].querySelector('.source-select').value==='text','Шаблон не распознан');
    check(cards[0].querySelector('.symbol').value==='🤔','Не восстановлен текст эмодзи');
    check(cards[1].querySelector('.source-select').value==='bin','Произвольный BIN должен остаться готовым файлом');
    check(cards[2].querySelector('.source-select').value==='text'&&cards[2].querySelector('.symbol').value==='😀','Предыдущий шаблон не распознан');
    check(cards[3].querySelector('.source-select').value==='text'&&cards[3].querySelector('.symbol').value==='😁','Шаблон версии 3 не распознан');
    check(d.querySelector('#metadata').elements.namedItem('name').value==='Imported','Не восстановлены метаданные');
    check(cards[0].querySelector('.file-list').textContent.includes('original.png'),'Не восстановлены оригиналы');
    async function exportAgain() {
      downloaded=null;
      w.URL.createObjectURL=blob=>{const url=create(blob);objectUrls.set(url,blob);return url;};
      w.HTMLAnchorElement.prototype.click=function(){if(this.download)downloaded=objectUrls.get(this.href);else click.call(this);};
      try {
        d.querySelector('#export-pack').click();
        await until(()=>downloaded&&!d.querySelector('#export-pack').disabled,'Повторный экспорт не завершился');
        return await w.PackReader.readPack(new w.Uint8Array(await downloaded.arrayBuffer()));
      } finally {w.URL.createObjectURL=create;w.HTMLAnchorElement.prototype.click=click;}
    }
    const unchanged=await exportAgain();
    check(unchanged.stickers[0].bin.data.every((v,i)=>v===original[i])&&unchanged.stickers[0].bin.data.length===original.length,'BIN шаблона изменился без редактирования');
    check(unchanged.stickers[2].bin.data.length===oldTemplate.length&&unchanged.stickers[2].bin.data.every((v,i)=>v===oldTemplate[i]),'BIN предыдущего шаблона изменился без редактирования');
    check(unchanged.stickers[3].bin.data.length===previousTemplate.length&&unchanged.stickers[3].bin.data.every((v,i)=>v===previousTemplate[i]),'BIN шаблона версии 3 изменился без редактирования');
    check(unchanged.stickers[1].bin.data.every((v,i)=>v===legacy[i])&&unchanged.stickers[1].bin.data.length===legacy.length,'Произвольный BIN изменился');
    check(unchanged.stickers[0].originals[0].data.every((v,i)=>v===pngBytes[i])&&unchanged.stickers[0].originals[0].data.length===pngBytes.length,'Оригинал изменился');
    const nameField=d.querySelector('#metadata').elements.namedItem('name');nameField.value='Edited';nameField.dispatchEvent(new w.Event('input',{bubbles:true}));
    const emoji=cards[0].querySelector('.symbol');emoji.value='QRS';emoji.dispatchEvent(new w.Event('input',{bubbles:true}));
    const edited=await exportAgain();
    check(edited.info.name==='Edited'&&edited.info.extension.preserved,'Метаданные не сохранились');
    check(w.PackCore.readSticker(edited.stickers[0].bin.data)[0]==='QRS','Правка эмодзи не попала в BIN');
    check(edited.extras.some(f=>f.name==='notes.txt')&&edited.stickers[0].extras.some(f=>f.name==='extra.txt'),'Дополнительные файлы потерялись');
    openArchive(new w.Blob(['broken']),'broken.mcoimg.pack');
    await until(()=>status().startsWith('Пак не открыт:')&&!d.querySelector('#open-pack').disabled,'Повреждённый архив не отклонён');
    check(d.querySelectorAll('.sticker').length===4&&nameField.value==='Edited'&&emoji.value==='QRS','Ошибка импорта уничтожила редактируемый пак');
    let compressedNote='';
    const compressed=await fetch('generated/import-deflate.mcoimg.pack');
    if(compressed.ok) {
      openArchive(await compressed.blob(),'compressed.mcoimg.pack');
      await until(()=>(status().startsWith('Пак открыт:')||status().startsWith('Пак не открыт:'))&&!d.querySelector('#open-pack').disabled,'Открытие DEFLATE не завершилось');
      check(status().startsWith('Пак открыт:'),'DEFLATE: '+status());
    } else compressedNote=' DEFLATE-фикстура отсутствует: выполните verify-pack-import.mjs --write-fixture.';
    const usedSymbols=new Set(Array.from(d.querySelectorAll('.symbol'),input=>input.value.trim().normalize('NFC')));
    const inheritedCaption=d.querySelector('.caption').value;
    for(let i=0;i<5;i++) {
      d.querySelector('#add-sticker').click();
      const created=Array.from(d.querySelectorAll('.sticker')).at(-1);
      const symbol=created.querySelector('.symbol').value.trim().normalize('NFC');
      check(symbol.length>0&&!usedSymbols.has(symbol),'Новый стикер получил пустой или занятый эмодзи');
      check(created.querySelector('[data-view="lora"]').getAttribute('aria-pressed')==='true','Новая карточка без оригинала должна показывать LoRa');
      check(created.querySelector('.caption').value===inheritedCaption,'Наследование подписи изменилось');
      usedSymbols.add(symbol);
    }
    const randomPolicy=d.querySelector('input[name="new-emoji-policy"][value="random"]');
    const orderedPolicy=d.querySelector('input[name="new-emoji-policy"][value="ordered"]');
    check(randomPolicy.checked,'По умолчанию должен быть случайный режим');
    const beforePolicy=Array.from(d.querySelectorAll('.symbol'),input=>input.value);
    orderedPolicy.checked=true;orderedPolicy.dispatchEvent(new w.Event('change',{bubbles:true}));
    check(Array.from(d.querySelectorAll('.symbol'),input=>input.value).every((v,i)=>v===beforePolicy[i]),'Смена порядка изменила существующие стикеры');
    for(let i=0;i<3;i++) {
      const expected=w.PackCore.nextEmoji(usedSymbols);
      d.querySelector('#add-sticker').click();
      const created=Array.from(d.querySelectorAll('.sticker')).at(-1);
      const symbol=created.querySelector('.symbol').value;
      check(symbol===expected&&!usedSymbols.has(symbol),'Не выбран следующий свободный эмодзи');
      usedSymbols.add(symbol);
    }
    randomPolicy.checked=true;randomPolicy.dispatchEvent(new w.Event('change',{bubbles:true}));
    d.querySelector('#add-sticker').click();
    const afterSwitch=Array.from(d.querySelectorAll('.symbol')).at(-1).value;
    check(afterSwitch&&!usedSymbols.has(afterSwitch),'Возврат к случайному режиму создал дубликат');
    const listPolicy=d.querySelector('input[name="new-emoji-policy"][value="list"]');
    const listInput=d.querySelector('#new-emoji-list'), listSettings=d.querySelector('#emoji-list-settings');
    check(listSettings.hidden,'Поле списка видно в случайном режиме');
    const beforeList=Array.from(d.querySelectorAll('.symbol'),input=>input.value);
    listPolicy.checked=true;listPolicy.dispatchEvent(new w.Event('change',{bubbles:true}));
    check(!listSettings.hidden,'Режим списка не показал поле ввода');
    const positionalList=Array.from({length:beforeList.length+2},(_,i)=>`Список ${i+1}`);
    listInput.value=positionalList.join('|');listInput.dispatchEvent(new w.Event('input',{bubbles:true}));
    check(Array.from(d.querySelectorAll('.symbol'),input=>input.value).every((value,i)=>value===beforeList[i]),'Список изменил импортированные или существующие карточки');
    for(const expected of [...positionalList.slice(beforeList.length),'']) {
      d.querySelector('#add-sticker').click();
      check(Array.from(d.querySelectorAll('.symbol')).at(-1).value===expected,'Список после импорта нарушил порядок или подставил случайный эмодзи');
    }
    randomPolicy.checked=true;randomPolicy.dispatchEvent(new w.Event('change',{bubbles:true}));
    check(listSettings.hidden&&listInput.value===' Первый | Второй ','Смена режима потеряла список или не скрыла поле');

    // Fresh page: the untouched initial example consumes the first list item.
    frame.src='../index.php?emoji-list-test=1';
    await until(()=>frame.contentDocument!==d&&frame.contentDocument?.querySelector('.sticker .symbol'),'Новая страница для проверки списка не открылась');
    const fresh=frame.contentDocument, fw=frame.contentWindow;
    const freshList=fresh.querySelector('input[name="new-emoji-policy"][value="list"]');
    const freshInput=fresh.querySelector('#new-emoji-list'), firstSymbol=fresh.querySelector('.symbol');
    freshList.checked=true;freshList.dispatchEvent(new fw.Event('change',{bubbles:true}));
    check(firstSymbol.value==='😀','Пустой список изменил дефолтный эмодзи первой карточки');
    freshInput.value=' 👩‍🚀 | Текст | 👩‍🚀 ';freshInput.dispatchEvent(new fw.Event('input',{bubbles:true}));
    check(firstSymbol.value==='👩‍🚀','Первый элемент списка не заменил дефолтный эмодзи');
    fresh.querySelector('#add-sticker').click();
    check(Array.from(fresh.querySelectorAll('.symbol')).at(-1).value==='Текст','Вторая карточка не получила второй элемент');
    Array.from(fresh.querySelectorAll('.sticker')).at(-1).querySelector('.remove-sticker').click();
    fresh.querySelector('#add-sticker').click();
    check(Array.from(fresh.querySelectorAll('.symbol')).at(-1).value==='Текст','После удаления второй карточки новая вторая карточка должна получить второй элемент');
    fresh.querySelector('#add-sticker').click();
    const thirdSymbol=Array.from(fresh.querySelectorAll('.symbol')).at(-1);
    check(thirdSymbol.value==='👩‍🚀','Третья карточка должна получить третий элемент списка без пропуска дубликатов');
    check(!thirdSymbol.checkValidity(),'Дубликат из списка обошёл проверку уникальности');
    for(let i=0;i<2;i++) {
      fresh.querySelector('#add-sticker').click();
      const empty=Array.from(fresh.querySelectorAll('.symbol')).at(-1);
      check(empty.value===''&&!empty.checkValidity(),'После конца списка нужен пустой обязательный текст');
    }
    const requestButton=fresh.querySelector('#request-emoji-list');
    const savedPrompt=fw.prompt, savedAlert=fw.alert, savedFetch=fw.fetch;
    const alerts=[];let requests=0,prompts=0,requestMode='success';
    try {
      fw.prompt=message=>{prompts++;check(message==='Введите url стикерпака','Неверный текст запроса URL');return ' https://t.me/addstickers/TestPack ';};
      fw.alert=message=>alerts.push(message);
      fw.fetch=async (endpoint,options)=>{
        requests++;
        check(String(endpoint)===new URL('emoji-pack.php',fw.location.href).href,'PHP endpoint не относителен каталогу генератора');
        check(options.method==='POST'&&JSON.parse(options.body).pack==='https://t.me/addstickers/TestPack','URL не передан в getEmojiList');
        await new Promise(resolve=>setTimeout(resolve,30));
        return {ok:requestMode==='success',status:requestMode==='success'?200:400,json:async()=>requestMode==='success'
          ?{ok:true,emojis:['🦊','🐈','']}:{ok:false,error:'Synthetic API failure'}};
      };
      requestButton.click();requestButton.click();
      check(requestButton.disabled&&prompts===1,'Повторный запрос не заблокирован');
      await until(()=>alerts.length===1&&!requestButton.disabled,'Запрос эмодзи не завершился');
      check(requests===1&&freshInput.value==='🦊|🐈|','Результат getEmojiList не записан с сохранением пустых позиций');
      check(firstSymbol.value==='🦊','Полученный список не обновил первый дефолтный эмодзи');
      check(alerts[0].includes('получен'),'Нет alert об успешном запросе');
      const previous=freshInput.value;
      requestMode='failure';requestButton.click();
      await until(()=>alerts.length===2&&!requestButton.disabled,'Ошибка запроса не обработана');
      check(freshInput.value===previous&&alerts[1].includes('Synthetic API failure'),'Ошибка затёрла список или не показана в alert');
      fw.prompt=()=>null;requestButton.click();
      check(requests===2&&alerts.length===2,'Отмена вызвала запрос или изменила статус');
      fw.prompt=()=> '   ';requestButton.click();
      check(requests===2&&alerts.length===3&&freshInput.value===previous,'Пустой URL вызвал запрос или затёр список');
    } finally {fw.prompt=savedPrompt;fw.alert=savedAlert;fw.fetch=savedFetch;}
    firstSymbol.value='Вручную';firstSymbol.dispatchEvent(new fw.Event('input',{bubbles:true}));
    freshInput.value='Новый список|Ещё';freshInput.dispatchEvent(new fw.Event('input',{bubbles:true}));
    check(firstSymbol.value==='Вручную','Изменение списка затёрло ручной текст первой карточки');
    const freshRandom=fresh.querySelector('input[name="new-emoji-policy"][value="random"]');
    freshRandom.checked=true;freshRandom.dispatchEvent(new fw.Event('change',{bubbles:true}));
    fresh.querySelector('#add-sticker').click();
    check(Array.from(fresh.querySelectorAll('.symbol')).at(-1).value!=='','Случайный режим после списка перестал назначать эмодзи');
    const targetCount=105;
    for(let i=fresh.querySelectorAll('.sticker').length;i<targetCount;i++) {
      fresh.querySelector('#add-sticker').click();
    }
    check(fresh.querySelectorAll('.sticker').length===targetCount,'Добавление стикеров остановилось на прежнем лимите');
    output.textContent='Успех: BIN, ZIP/MD5, drag-and-drop, открытие пака, редактирование, экспорт, три режима подстановки эмодзи и запрос списка из стикерпака.'+compressedNote;output.style.color='green';
  } catch(error) { output.textContent='Ошибка: '+error.message; output.style.color='red'; }
}());
