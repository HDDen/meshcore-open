// Owner-run: run export_v4_reference_test.dart first for independent Dart fixtures.
import fs from 'node:fs'; import path from 'node:path'; import vm from 'node:vm';
import assert from 'node:assert/strict'; import {fileURLToPath} from 'node:url';
const root=path.dirname(path.dirname(fileURLToPath(import.meta.url)));
const context={console,Uint8Array,Uint8ClampedArray,ArrayBuffer,DataView,TextDecoder,TextEncoder,Blob,URL,Promise,setTimeout,clearTimeout};vm.createContext(context);
for(const name of ['vendor/mcotxt.js','vendor/mcoimg-codec.global.js','vendor/mcoimg-v3-codec.global.js','vendor/mcoimg-browser.global.js','bin-palettes.js','pack-core.js','bin-preview.js'])vm.runInContext(fs.readFileSync(path.join(root,'assets',name),'utf8'),context,{filename:name});
const fixtures=JSON.parse(fs.readFileSync(path.join(root,'tests/generated/v4-reference.json'),'utf8'));
function normalized(doc){
  function figure(f){
    if(f.kind==='raster')return {kind:'raster',origin:f.origin,width:f.image.width,height:f.image.height,rgb:f.image.pixels.map(p=>p===f.image.transparentColor?null:context.PackPalette.pixel(f.image.paletteProfile,p))};
    const result={...f};if(f.children)result.children=f.children.map(figure);return result;
  }
  return {...doc,figures:doc.figures.map(figure)};
}
// Canvas call sink ensures all decoded figure kinds can be drawn without browser APIs.
function canvas(){const ctx=new Proxy({measureText:t=>({width:t.length}),createImageData:(w,h)=>({data:new Uint8ClampedArray(w*h*4)})},{get:(target,key)=>key in target?target[key]:()=>{}});return {width:0,height:0,getContext:()=>ctx};}
for(const item of fixtures){assert.equal(typeof item.identity,'string','Regenerate v4-reference.json: flutter test docs/mcoimg-pack-generator/tests/export_v4_reference_test.dart');const bytes=new Uint8Array(Buffer.from(item.bin,'base64')),before=Buffer.from(bytes);const doc=context.PackBinPreview.decode(bytes);assert.equal(context.PackCore.identityHash(bytes),item.identity);const nonceCopy=bytes.slice();nonceCopy[1]^=255;assert.equal(context.PackCore.identityHash(nonceCopy),item.identity);assert.deepEqual(JSON.parse(JSON.stringify(normalized(doc))),item.scene);context.PackBinPreview.drawV4(doc,canvas());assert.deepEqual(Buffer.from(bytes),before);}
const template=new Uint8Array(fs.readFileSync(path.join(root,'assets/sticker-template.mcoimg.bin')));
assert.throws(()=>context.PackBinPreview.decode(new Uint8Array()));
assert.throws(()=>context.PackBinPreview.decode(template.slice(0,8)));
const future=template.slice();future[2]=(future[2]&252)|3;assert.throws(()=>context.PackBinPreview.decode(future));
// Import/export must not strip the nonce or transport metadata.
const raw=new Uint8Array(Buffer.from(fixtures[0].bin,'base64'));const file='images/001/sticker.mcoimg.bin';
const zip=new Uint8Array(await context.PackCore.zip([{name:file,data:raw}]).arrayBuffer());const v=new DataView(zip.buffer);const start=30+v.getUint16(26,true);assert.deepEqual(zip.slice(start,start+raw.length),raw);
console.log('Independent Dart/JS v4 scene comparison, drawing, malformed input and unchanged BIN export passed.');
