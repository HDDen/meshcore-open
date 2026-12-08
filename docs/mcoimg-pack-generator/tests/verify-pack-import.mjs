// Owner-run: node docs/mcoimg-pack-generator/tests/verify-pack-import.mjs [--write-fixture]
import fs from 'node:fs'; import path from 'node:path'; import vm from 'node:vm';
import assert from 'node:assert/strict'; import {deflateRawSync,inflateRawSync} from 'node:zlib'; import {fileURLToPath} from 'node:url';
const root=path.dirname(path.dirname(fileURLToPath(import.meta.url)));
const context={Uint8Array,DataView,TextDecoder,TextEncoder,Blob};vm.createContext(context);
for(const name of ['pack-core.js','pack-reader.js'])vm.runInContext(fs.readFileSync(path.join(root,'assets',name),'utf8'),context,{filename:name});
const encode=s=>new TextEncoder().encode(s), inflateRaw=(data,limit)=>new Uint8Array(inflateRawSync(data,{maxOutputLength:Math.max(1,limit)}));
const info={name:'Imported',id:'imported',ver:'1',preferredGalleryView:'classicFormats',extension:{preserved:true}};
const png=new Uint8Array(Buffer.from('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=','base64'));
const bin=new Uint8Array(fs.readFileSync(path.join(root,'assets/sticker-template.mcoimg.bin')));
const files=[{name:'info.json',data:encode(JSON.stringify(info))},{name:'notes.txt',data:encode('Keep root extra')},
  ...['10','2'].flatMap(n=>[{name:`images/${n}/sticker.mcoimg.bin`,data:bin},{name:`images/${n}/оригинал.png`,data:png},{name:`images/${n}/extra.txt`,data:encode('Keep sticker extra')},{name:`images/${n}/old.md5`,data:encode('old hash')}])];
// Independent ZIP writer for DEFLATE, descriptor flags and malformed-input cases.
function zip(entries,method=8,descriptor=false){
  const chunks=[],directory=[];let offset=0;
  for(const entry of entries){
    const name=Buffer.from(entry.name,'utf8'),data=Buffer.from(entry.data),packed=method===8?deflateRawSync(data):data,crc=context.PackCore.crc32(data),flags=0x800|(descriptor?8:0);
    const header=Buffer.alloc(30);header.writeUInt32LE(0x04034b50);header.writeUInt16LE(20,4);header.writeUInt16LE(flags,6);header.writeUInt16LE(method,8);header.writeUInt16LE(name.length,26);
    if(!descriptor){header.writeUInt32LE(crc,14);header.writeUInt32LE(packed.length,18);header.writeUInt32LE(data.length,22);}
    chunks.push(header,name,packed);let tail=0;
    if(descriptor){const d=Buffer.alloc(16);d.writeUInt32LE(0x08074b50);d.writeUInt32LE(crc,4);d.writeUInt32LE(packed.length,8);d.writeUInt32LE(data.length,12);chunks.push(d);tail=16;}
    const central=Buffer.alloc(46);central.writeUInt32LE(0x02014b50);central.writeUInt16LE(20,4);central.writeUInt16LE(20,6);central.writeUInt16LE(flags,8);central.writeUInt16LE(method,10);central.writeUInt32LE(crc,16);central.writeUInt32LE(packed.length,20);central.writeUInt32LE(data.length,24);central.writeUInt16LE(name.length,28);central.writeUInt32LE(offset,42);directory.push(central,name);offset+=30+name.length+packed.length+tail;
  }
  const central=Buffer.concat(directory),end=Buffer.alloc(22);end.writeUInt32LE(0x06054b50);end.writeUInt16LE(entries.length,8);end.writeUInt16LE(entries.length,10);end.writeUInt32LE(central.length,12);end.writeUInt32LE(offset,16);return new Uint8Array(Buffer.concat([...chunks,central,end]));
}
for(const bytes of [new Uint8Array(await context.PackCore.zip(files).arrayBuffer()),zip(files),zip(files,8,true)]){
  const before=bytes.slice(),pack=await context.PackReader.readPack(bytes,{inflateRaw});
  assert.deepEqual(Array.from(pack.stickers,s=>s.folder),['2','10']);assert.equal(pack.info.extension.preserved,true);
  assert.equal(pack.extras[0].name,'notes.txt');assert.equal(pack.stickers[0].originals[0].name,'оригинал.png');assert.equal(pack.stickers[0].extras[0].name,'extra.txt');
  assert.deepEqual(pack.stickers[0].bin.data,bin);assert.deepEqual(bytes,before);
}
// Packs above the former 100-sticker cap retain every sticker and its files.
const largeFiles=[{name:'info.json',data:encode(JSON.stringify(info))},
  ...Array.from({length:150},(_,i)=>[
    {name:`images/${i+1}/sticker.mcoimg.bin`,data:bin},
    {name:`images/${i+1}/original.png`,data:png}]).flat()];
const largePack=await context.PackReader.readPack(
  new Uint8Array(await context.PackCore.zip(largeFiles).arrayBuffer()));
assert.equal(largePack.stickers.length,150);
assert.equal(largePack.stickers[149].folder,'150');
for(const sticker of largePack.stickers){
  assert.deepEqual(sticker.bin.data,bin);
  assert.deepEqual(sticker.originals[0].data,png);
}
await assert.rejects(context.PackReader.readPack(zip([
  {name:'info.json',data:encode(JSON.stringify(info))}],0)),/хотя бы один стикер/);
for(const name of ['../outside','/absolute','images/../outside','C:/drive'])await assert.rejects(context.PackReader.readZip(zip([{name,data:png}],0)),/путь/);
await assert.rejects(context.PackReader.readZip(zip([{name:'same',data:png},{name:'SAME',data:png}],0)),/Повторяющийся/);
const corrupt=zip(files,0);corrupt[30+new DataView(corrupt.buffer).getUint16(26,true)]^=1;await assert.rejects(context.PackReader.readZip(corrupt),/CRC/);
await assert.rejects(context.PackReader.readZip(corrupt.slice(0,-5)));
const huge=zip(files,0),hv=new DataView(huge.buffer),central=hv.getUint32(huge.length-6,true);hv.setUint32(central+24,321*1024*1024,true);await assert.rejects(context.PackReader.readZip(huge),/320/);
const encrypted=zip(files,0),ev=new DataView(encrypted.buffer);ev.setUint16(ev.getUint32(encrypted.length-6,true)+8,0x801,true);await assert.rejects(context.PackReader.readZip(encrypted),/Зашифрованный/);
await assert.rejects(context.PackReader.readPack(zip(files.filter(f=>f.name!=='info.json'),0)),/info.json/);
await assert.rejects(context.PackReader.readPack(zip(files.filter(f=>!f.name.endsWith('.png')),0)),/оригинал/);
const badInfo=[{name:'info.json',data:encode(JSON.stringify({...info,maxChatSize:'invalid'}))},...files.filter(f=>f.name!=='info.json')];await assert.rejects(context.PackReader.readPack(zip(badInfo,0)),/maxChatSize/);
if(process.argv.includes('--write-fixture')){const dir=path.join(root,'tests/generated');fs.mkdirSync(dir,{recursive:true});fs.writeFileSync(path.join(dir,'import-deflate.mcoimg.pack'),zip(files,8,true));}
console.log('Pack import: STORE/DEFLATE/descriptors, CRC, limits, paths, metadata, originals and extra files passed.');
