/* Browser-local ZIP32 reader for existing .mcoimg.pack files. No server upload. */
(function(root) {
  'use strict';
  const ARCHIVE_LIMIT=320*1024*1024, ORIGINAL_LIMIT=200*1024*1024, MAX_ENTRIES=4096;
  const fail=message=>{throw new Error(message);};
  const utf8=new TextDecoder('utf-8',{fatal:true});
  async function inflateRaw(data, limit) {
    let stream;
    try { stream=new DecompressionStream('deflate-raw'); }
    catch (_) { fail('Для сжатого ZIP нужен браузер с поддержкой deflate-raw. Обновите браузер или сохраните ZIP без сжатия.'); }
    const reader=new Blob([data]).stream().pipeThrough(stream).getReader(), parts=[];let size=0;
    try {
      while(true) { const {value,done}=await reader.read();if(done)break;size+=value.length;if(size>limit)fail('Распакованный файл превышает заявленный размер');parts.push(value); }
    } catch(error) { await reader.cancel().catch(()=>{});throw error; }
    finally { reader.releaseLock(); }
    const result=new Uint8Array(size);let offset=0;for(const part of parts){result.set(part,offset);offset+=part.length;}return result;
  }
  function pathName(raw) {
    let name;
    try { name=utf8.decode(raw).replace(/\\/g,'/'); } catch (_) { fail('Имена файлов ZIP должны быть в UTF-8'); }
    const parts=name.replace(/\/$/,'').split('/');
    if(!name||name.includes('\0')||name.startsWith('/')||name.includes(':')||parts.some(p=>!p||p==='.'||p==='..'))fail('Небезопасный путь в ZIP');
    return name;
  }
  async function readZip(bytes, options={}) {
    if(!(bytes instanceof Uint8Array)||bytes.length<22||bytes.length>ARCHIVE_LIMIT)fail('Ожидался ZIP размером до 320 МБ');
    const v=new DataView(bytes.buffer,bytes.byteOffset,bytes.byteLength), bounds=(p,n)=>{if(p<0||p+n>bytes.length)fail('Обрезанный ZIP');};
    let end=-1;
    for(let p=bytes.length-22;p>=Math.max(0,bytes.length-65557);p--)if(v.getUint32(p,true)===0x06054b50&&p+22+v.getUint16(p+20,true)===bytes.length){end=p;break;}
    if(end<0)fail('Не найден конец ZIP');
    const count=v.getUint16(end+10,true), size=v.getUint32(end+12,true), start=v.getUint32(end+16,true);
    if(v.getUint16(end+4,true)||v.getUint16(end+6,true)||v.getUint16(end+8,true)!==count||count===65535||start===0xffffffff||size===0xffffffff)fail('ZIP64 и многотомные ZIP не поддерживаются');
    if(!count||count>MAX_ENTRIES||start+size!==end)fail('Некорректный каталог ZIP или слишком много файлов');
    bounds(start,size);const entries=[],names=new Set();let p=start,total=0;
    for(let i=0;i<count;i++) {
      bounds(p,46);if(v.getUint32(p,true)!==0x02014b50)fail('Повреждён каталог ZIP');
      const flags=v.getUint16(p+8,true),method=v.getUint16(p+10,true),crc=v.getUint32(p+16,true),compressed=v.getUint32(p+20,true),length=v.getUint32(p+24,true),n=v.getUint16(p+28,true),extra=v.getUint16(p+30,true),comment=v.getUint16(p+32,true),local=v.getUint32(p+42,true);
      if(flags&0x41||v.getUint16(p+34,true)||compressed===0xffffffff||length===0xffffffff||local===0xffffffff)fail('Зашифрованный, ZIP64 или многотомный архив не поддерживается');
      if(method!==0&&method!==8)fail('Поддерживаются только ZIP STORE и DEFLATE');
      bounds(p+46,n+extra+comment);const rawName=bytes.subarray(p+46,p+46+n),name=pathName(rawName),key=name.toLowerCase();
      if(names.has(key))fail('Повторяющийся путь в ZIP: '+name);names.add(key);
      total+=length;if(total>ARCHIVE_LIMIT)fail('Распакованный пак превышает 320 МБ');
      bounds(local,30);if(local>=start||v.getUint32(local,true)!==0x04034b50)fail('Повреждён заголовок файла ZIP');
      const ln=v.getUint16(local+26,true),le=v.getUint16(local+28,true),dataStart=local+30+ln+le;
      bounds(local+30,ln+le);if(v.getUint16(local+6,true)!==flags||v.getUint16(local+8,true)!==method||ln!==n||!rawName.every((b,j)=>b===bytes[local+30+j]))fail('Заголовки файла ZIP не совпадают');
      if(!(flags&8)&&(v.getUint32(local+14,true)!==crc||v.getUint32(local+18,true)!==compressed||v.getUint32(local+22,true)!==length))fail('Размеры файла ZIP не совпадают');
      if(dataStart+compressed>start)fail('Данные файла выходят за границы ZIP');
      if(name.endsWith('/')&&length)fail('Некорректный каталог ZIP');
      entries.push({name,method,crc,length,compressed,dataStart});p+=46+n+extra+comment;
    }
    if(p!==end)fail('Неверная длина каталога ZIP');
    const result=[];
    for(const entry of entries) {
      const compressed=bytes.subarray(entry.dataStart,entry.dataStart+entry.compressed);
      const data=entry.method===0?compressed:await (options.inflateRaw||inflateRaw)(compressed,entry.length);
      if(data.length!==entry.length||root.PackCore.crc32(data)!==entry.crc)fail('Неверный размер или CRC файла: '+entry.name);
      if(!entry.name.endsWith('/'))result.push({name:entry.name,data});
    }
    return result;
  }
  async function readPack(bytes,options={}) {
    const files=await readZip(bytes,options), infoFile=files.find(f=>f.name==='info.json');
    if(!infoFile||infoFile.data.length>256*1024)fail('Не найден корректный info.json');
    let info;try {info=JSON.parse(utf8.decode(infoFile.data));}catch(_){fail('Не удалось прочитать info.json');}
    if(!info||typeof info!=='object'||Array.isArray(info)||['name','id','ver'].some(k=>typeof info[k]!=='string'||!info[k].trim()))fail('В info.json нужны строковые name, id и ver');
    for(const k of ['author','authorUrl','packUrl'])if(info[k]!=null&&typeof info[k]!=='string')fail('Некорректное поле '+k+' в info.json');
    for(const k of ['maxImageSize','maxChatSize'])if(info[k]!=null&&(typeof info[k]!=='number'||!Number.isFinite(info[k])||info[k]<=0||k==='maxImageSize'&&!Number.isInteger(info[k])))fail('Некорректное поле '+k+' в info.json');
    const groups=new Map(),extras=[];let originalSize=0;
    for(const file of files) {
      if(file===infoFile)continue;
      const parts=file.name.split('/');
      if(parts[0]==='images'&&parts.length<3)fail('Некорректный файл в каталоге images');
      if(parts[0]!=='images'){extras.push(file);continue;}
      if(!groups.has(parts[1]))groups.set(parts[1],[]);
      groups.get(parts[1]).push({name:parts.slice(2).join('/'),data:file.data});
    }
    if(!groups.size||groups.size>100)fail('Пак должен содержать от 1 до 100 стикеров');
    const stickers=[];
    for(const [folder,entries] of [...groups].sort(([a],[b])=>a.localeCompare(b,'en',{numeric:true}))) {
      const bins=entries.filter(f=>/\.mcoimg\.bin$/i.test(f.name)),originals=entries.filter(f=>/\.(png|webp|gif|jpe?g|lottie(?:\.json)?)$/i.test(f.name));
      if(bins.length!==1||!originals.length)fail('Для стикера '+folder+' нужен один .mcoimg.bin и хотя бы один оригинал');
      if(!bins[0].data.length||bins[0].data.length>1024*1024)fail('BIN стикера '+folder+' должен быть непустым и не больше 1 МБ');
      for(const f of originals)originalSize+=f.data.length;
      if(originalSize>ORIGINAL_LIMIT)fail('Общий размер оригиналов превышает 200 МБ');
      const others=entries.filter(f=>!bins.includes(f)&&!originals.includes(f)&&!/\.md5$/i.test(f.name));
      stickers.push({folder,bin:bins[0],originals,extras:others});
    }
    return {info,stickers,extras};
  }
  root.PackReader=Object.freeze({readZip,readPack});
}(typeof window!=='undefined'?window:globalThis));
