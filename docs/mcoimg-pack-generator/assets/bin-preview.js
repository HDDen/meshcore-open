/* Read-only MCOimg BIN preview. v4 grammar: docs/mcoimg_v4_reference.md.
 * Original bytes are never re-encoded. Canvas typography is approximate. */
(function(root) {
  'use strict';
  const fail = s => { throw new Error(s); }, bits = n => Math.max(1, Math.ceil(Math.log2(n)));
  class Reader {
    constructor(bytes) { this.bytes = bytes; this.p = 0; }
    read(n) { if (n < 0 || this.p + n > this.bytes.length * 8) fail('Обрезанный BIN'); let v=0; for(let i=0;i<n;i++) v += ((this.bytes[this.p>>3] >> (this.p++ & 7)) & 1)*2**i; return v; }
    compact() { if (!this.read(1)) return this.read(2); if (!this.read(1)) return this.read(4)+4; if (!this.read(1)) return this.read(8)+20; const v=this.varint(); if(v<=275) fail('Неканоническая длина'); return v; }
    varint() { let v=0; for(let i=0;i<5;i++){const b=this.read(8);v+=(b&127)*2**(i*7);if(!(b&128)){if(i && !(b&127))fail('Неканонический varuint');return v;}}fail('Неверная длина'); }
  }
  const canonicalEnds = new WeakMap();
  const zz = v => v & 1 ? -(v+1)/2 : v/2;
  function decodeV4(bytes) {
    if(bytes.length<4 || bytes[0]!==0x14)fail('Неверный заголовок MCOimg v4');
    const r=new Reader(bytes.subarray(2)), mode=r.read(2), profile=r.read(4), dm=r.read(2); let w,h;
    if(mode>1)fail('Этот режим MCOimg v4 пока не поддерживается');
    if(dm===0)w=h=r.read(6)+1;
    else if(dm===1){w=r.read(5)+1;h=r.read(5)+1;}
    else if(dm===2){w=r.read(6)+1;h=r.read(6)+1;}
    else{const rect=r.read(1);w=r.read(8)+1;h=rect?r.read(8)+1:w;}
    if((dm===1 && w===h)||(dm===2&&(w===h||w<=32&&h<=32))||(dm===3&&(w===h?w<=64:w<=64&&h<=64)))fail('Неканонические размеры v4');
    const mx=Math.min(16,Math.ceil(w/8)),my=Math.min(16,Math.ceil(h/8));
    const xb=bits(w+mx*2),yb=bits(h+my*2),sb=bits(Math.max(w,h)),cb=bits(root.PackPalette.size(profile));
    const coord=(axis)=>r.read(axis?yb:xb)-(axis?my:mx), point=()=>[coord(0),coord(1)], delta=()=>[3,4,5,6][r.read(2)];
    const color=()=>r.read(1)?root.PackPalette.ref(profile,r.read(cb)):null;
    const bg=r.read(1)?color():0xffffff;let figureCount=0,commands=0,copies=0,hasRaster=false;
    const add=(a,b)=>[a[0]+b[0],a[1]+b[1]], offset=d=>[zz(r.read(d)),zz(r.read(d))];
    function checkPoint(p){if(!p.every(Number.isFinite)||p[0]<-mx||p[0]>=w+mx||p[1]<-my||p[1]>=h+my)fail('Координата вне холста v4');}
    function validate(f){ if(++figureCount>10000)fail('Слишком много фигур'); for(const p of f.points||[])checkPoint(p); if(f.origin)checkPoint(f.origin); }
    function moved(f,dx,dy,style){
      if(++copies>100000)fail('Слишком много повторяемых фигур');
      const clone={...f,style:{...style}};
      if(f.points)clone.points=f.points.map(p=>[p[0]+dx,p[1]+dy]);
      if(f.origin)clone.origin=[f.origin[0]+dx,f.origin[1]+dy];
      if(f.children){const same=f.style.fill===style.fill&&f.style.stroke===style.stroke&&f.style.width===style.width;clone.children=f.children.map(c=>moved(c,dx,dy,same?c.style:style));}
      return clone;
    }
    function stream(style,textState,limit=null,depth=0){
      if(depth>12)fail('Слишком глубокие группы');const out=[],history=[];
      const emit=f=>{validate(f);out.push(f);if(f.kind!=='raster')history.push(f);if(limit!==null&&out.length>limit)fail('Переполнение группы');};
      const figure=(kind,points,extra={})=>({kind,points,style:{...style},...extra});
      const repeat=(distance,d,wide=false)=>{const source=history[history.length-distance];if(!source)fail('Повтор без исходной фигуры'); const dx=zz(r.read(wide?xb+1:d)),dy=zz(r.read(wide?yb+1:d));emit(moved(source,dx,dy,style));};
      while(limit===null||out.length<limit){
        if(++commands>30000)fail('Слишком много команд');const op=r.read(4);
        if(op===0){if(limit!==null)fail('END внутри группы');break;}
        if(op===1){style.fill=color();continue;}if(op===2){style.stroke=color();continue;}if(op===3){style.width=r.read(sb)+1;continue;}
        if(op===12){repeat(1,0,true);continue;}if(op===14){repeat(1,delta());continue;}
        if(op===4){emit(figure('dot',[point()]));continue;}
        if(op===5){emit(figure('line',[point(),point()]));continue;}
        if(op===6||op===7){emit(figure(op===6?'rect':'ellipse',[point(),point(),point()]));continue;}
        if(op===8||op===13){const swapped=r.read(1),a=point(),b=point();emit(figure(op===8?'rect':'ellipse',[a,b,swapped?[b[0],a[1]]:[a[0],b[1]]]));continue;}
        if(op===11){const closed=!!r.read(1),a=point(),b=point(),sign=r.read(1),depth=(r.read(sb)+1)*(sign?-1:1);emit(figure('wave',[a,b],{closed,depth}));continue;}
        if(op===9||op===10){const closed=!!r.read(1),d=op===10?delta():0,n=r.compact()+(closed?3:2);if(n>10000)fail('Слишком длинный путь');const ps=[point()];for(let i=1;i<n;i++){const prev=ps[i-1];ps.push(op===9?point():[r.read(1)?coord(0):prev[0]+zz(r.read(d)),r.read(1)?coord(1):prev[1]+zz(r.read(d))]);}emit(figure('path',ps,{closed}));continue;}
        if(op!==15)fail('Неизвестная команда');const ext=r.read(4);
        if(ext===0){const d=delta(),a=point();emit(figure('line',[a,add(a,offset(d))]));}
        else if(ext===1){const vertical=r.read(1),d=delta(),a=point(),v=zz(r.read(d));emit(figure('line',[a,add(a,vertical?[0,v]:[v,0])]));}
        else if(ext===2){const ellipse=r.read(1),d=delta(),a=point(),b=add(a,offset(d));emit(figure(ellipse?'ellipse':'rect',[a,b,add(b,offset(d))]));}
        else if(ext===3){const closed=!!r.read(1),sign=r.read(1),depth=(r.read(sb)+1)*(sign?-1:1),d=delta(),a=point();emit(figure('wave',[a,add(a,offset(d))],{closed,depth}));}
        else if(ext>=4&&ext<=6){
          const closed=!!r.read(1),d=ext===5?0:delta(),n=r.compact()+(closed?3:2);if(n>10000)fail('Слишком длинный путь');let ps;
          if(ext===4){ps=[point()];for(let i=1;i<n;i++){const vertical=r.read(1),v=zz(r.read(d));ps.push(add(ps[i-1],vertical?[0,v]:[v,0]));}}
          else{const origin=point(),bw=r.read(xb)+1,bh=r.read(yb)+1,lx=bits(bw),ly=bits(bh),local=[];
            checkPoint(origin);checkPoint(add(origin,[bw-1,bh-1]));
            for(let i=0;i<n;i++){const p=ext===5||!i?[r.read(lx),r.read(ly)]:add(local[i-1],offset(d));if(p[0]<0||p[0]>=bw||p[1]<0||p[1]>=bh)fail('Путь вне bounds');local.push(p);}ps=local.map(p=>add(origin,p));}
          emit(figure('path',ps,{closed}));
        }
        else if(ext===7){const vertical=r.read(1);let a,b;if(vertical){const x=coord(0);a=[x,coord(1)];b=[x,coord(1)];}else{const y=coord(1);a=[coord(0),y];b=[coord(0),y];}emit(figure('line',[a,b]));}
        else if(ext===8){const a=point(),b=point(),sign=r.read(1),d=(r.read(sb)+1)*(sign?-1:1),dx=b[0]-a[0],dy=b[1]-a[1],l=Math.hypot(dx,dy);if(!l)fail('Нулевая ось');const p=[(a[0]+b[0])/2-dy/l*d,(a[1]+b[1])/2+dx/l*d];if(p.some(v=>Math.abs(v-Math.round(v))>1e-9))fail('Нецелая координата ellipse depth');emit(figure('ellipse',[a,b,p.map(Math.round)]));}
        else if(ext===9){const distance=r.read(3)+1,short=r.read(1);if(distance<2)fail('Некорректный repeat back');repeat(distance,short?delta():0,!short);}
        else if(ext===10){const useDelta=r.read(1),d=useDelta?delta():0,n=r.compact()+2;if(n>10000)fail('Слишком много точек');let p=point();emit(figure('dot',[p]));for(let i=1;i<n;i++){p=useDelta?add(p,offset(d)):point();emit(figure('dot',[p]));}}
        else if(ext===11){const mask=r.read(3);if(!mask)fail('Пустой стиль');if(mask&1)style.fill=color();if(mask&2)style.stroke=color();if(mask&4)style.width=r.read(sb)+1;}
        else if(ext===12){const stroke=r.read(1),short=r.read(1),d=short?delta():0,dx=zz(r.read(short?d:xb+1)),dy=zz(r.read(short?d:yb+1)),count=r.compact()+2,changes=r.read(1);if(count>10000)fail('Слишком много повторов');let prev=history.at(-1);if(!prev)fail('Повтор без фигуры');const base={...style};for(let i=0;i<count;i++){const next={...base};if(i&&changes)next[stroke?'stroke':'fill']=color();prev=moved(prev,dx,dy,next);emit(prev);style={...next};}}
        else if(ext===13){const count=r.compact()+1;if(count>10000)fail('Слишком большая группа');const children=stream({...style},{...textState},count,depth+1);emit({kind:'group',children,style:{...style}});}
        else if(ext===14){if(mode!==1||depth)fail('Недопустимый растровый слой');const origin=point(),high=r.read(4),n=r.compact();if(n<2||n>65536)fail('Неверная длина растра');const body=new Uint8Array(n+2);body[1]=(high<<4)|profile;for(let i=0;i<n;i++)body[i+2]=r.read(8);const image=new root.MCOImgV3.MCOImageV3Codec().decodeBody(body);if(image.paletteProfile!==profile)fail('Профиль растра не совпадает');emit({kind:'raster',origin,image});hasRaster=true;}
        else if(ext===15){if(r.read(4)!==0)fail('Неизвестное расширение v4');const origin=point(),mask=r.read(3),width=mask&1?r.read(xb)+1:Math.max(1,Math.min(w,w-origin[0]));if(mask&2)textState.align=r.read(2);if(mask&4)textState.font=r.read(sb)+1;if(textState.align>2||textState.font>Math.max(w,h))fail('Неверный текстовый стиль');const n=r.compact();if(n>262144)fail('Слишком большой текст');const data=new Uint8Array(Math.ceil(n/8));for(let i=0;i<n;i++)data[i>>3]|=r.read(1)<<(7-(i&7));const prefix=[];let v=n;do{const b=v&127;v>>>=7;prefix.push(b|(v?128:0));}while(v);const text=root.MCOtxt.decodeFrame({data:new Uint8Array([...prefix,...data])});if(!text.ok)fail('Неподдерживаемый или повреждённый текст MCOtxt');emit({kind:'text',origin,width,font:textState.font,align:textState.align,text:text.text,style:{...style}});}
      }
      return out;
    }
    const figures=stream({fill:null,stroke:0,width:1},{align:0,font:Math.max(1,Math.floor(w*12/100))});
    if(mode===1&&!hasRaster)fail('В mixed-документе нет растра');
    while(r.p%8)if(r.read(1))fail('Ненулевое дополнение');
    const canonicalEnd = 2 + r.p / 8;
    // Validate optional transport tail, but preserve it byte-for-byte on export.
    if(r.p<r.bytes.length*8){const flags=r.read(8);if(flags&~3)fail('Неизвестный transport tail');if(flags&1){const n=r.varint();if(!n||n>1024)fail('Неверное имя получателя');const a=new Uint8Array(n);for(let i=0;i<n;i++)a[i]=r.read(8);new TextDecoder('utf-8',{fatal:true}).decode(a);}if(flags&2)r.read(32);if(r.p!==r.bytes.length*8)fail('Лишние байты BIN');}
    const doc = {width:w,height:h,profile,background:bg,figures,version:4};
    canonicalEnds.set(doc, canonicalEnd);
    return doc;
  }
  // Same identity bytes as MCOImageV4Codec.canonicalAppPayloadWithoutSender.
  function canonicalPayload(bytes) {
    const doc = decodeV4(bytes);
    const canonical = bytes.slice(0, canonicalEnds.get(doc));
    canonical[1] = 0;
    return canonical;
  }
  const css=c=>'#'+c.toString(16).padStart(6,'0');
  function raster(ctx,image,x=0,y=0){for(let j=0;j<image.height;j++)for(let i=0;i<image.width;i++){const c=image.pixels[j*image.width+i];if(c===image.transparentColor)continue;const rgb=root.PackPalette.pixel(image.paletteProfile,c);if(rgb===undefined)fail('Неверный цвет растра');ctx.fillStyle=css(rgb);ctx.fillRect(x+i,y+j,1,1);}}
  function drawV4(doc,canvas){
    canvas.width=Math.max(doc.width,Math.round(doc.width* Math.min(20,512/Math.max(doc.width,doc.height))));canvas.height=Math.round(canvas.width*doc.height/doc.width);
    const ctx=canvas.getContext('2d');ctx.clearRect(0,0,canvas.width,canvas.height);ctx.save();ctx.scale(canvas.width/doc.width,canvas.height/doc.height);
    if(doc.background!==null){ctx.fillStyle=css(doc.background);ctx.fillRect(0,0,doc.width,doc.height);}
    ctx.beginPath();ctx.rect(0,0,doc.width,doc.height);ctx.clip();ctx.lineCap='square';ctx.lineJoin='miter';ctx.imageSmoothingEnabled=false;
    function draw(f){
      if(f.kind==='group'){f.children.forEach(draw);return;}if(f.kind==='raster'){raster(ctx,f.image,...f.origin);return;}
      const s=f.style;ctx.lineWidth=s.width; if(s.fill!==null)ctx.fillStyle=css(s.fill);if(s.stroke!==null)ctx.strokeStyle=css(s.stroke);
      if(f.kind==='text'){
        ctx.font=`${f.font}px Inter,Arial,sans-serif`;ctx.textBaseline='top';const rows=[];
        for(const para of f.text.split('\n')){let row='';const units=typeof Intl.Segmenter==='function'?Array.from(new Intl.Segmenter('ru',{granularity:'grapheme'}).segment(para),s=>s.segment):Array.from(para);for(const char of units){if(row&&ctx.measureText(row+char).width>f.width){rows.push(row);row='';}row+=char;}rows.push(row);}
        const [x,y]=f.origin;if(s.fill!==null)ctx.fillRect(x+0.5,y+0.5,f.width,rows.length*f.font*1.15);
        if(s.stroke!==null){ctx.fillStyle=css(s.stroke);rows.forEach((text,i)=>{const len=ctx.measureText(text).width;ctx.fillText(text,x+0.5+(f.align===1?(f.width-len)/2:f.align===2?f.width-len:0),y+0.5+i*f.font*1.15);});}return;
      }
      const ps=(f.points||[]).map(p=>[p[0]+0.5,p[1]+0.5]);ctx.beginPath();
      if(f.kind==='dot'){if(s.stroke===null)return;ctx.arc(...ps[0],s.width/2,0,Math.PI*2);ctx.fillStyle=css(s.stroke);ctx.fill();return;}
      if(f.kind==='line'){ctx.moveTo(...ps[0]);ctx.lineTo(...ps[1]);if(s.stroke!==null)ctx.stroke();return;}
      if(f.kind==='rect'){const [a,b,c]=ps,d=[a[0]+b[0]-c[0],a[1]+b[1]-c[1]];ctx.moveTo(...a);ctx.lineTo(...c);ctx.lineTo(...b);ctx.lineTo(...d);ctx.closePath();}
      else if(f.kind==='ellipse'){const [a,b,c]=ps,dx=b[0]-a[0],dy=b[1]-a[1],len=Math.hypot(dx,dy);if(!len)return;const x=(a[0]+b[0])/2,y=(a[1]+b[1])/2,depth=Math.abs((c[0]-x)*-dy/len+(c[1]-y)*dx/len);if(depth<0.5){ctx.moveTo(...a);ctx.lineTo(...b);}else ctx.ellipse(x,y,len/2,depth,Math.atan2(dy,dx),0,Math.PI*2);}
      else if(f.kind==='wave'){const[a,b]=ps,dx=b[0]-a[0],dy=b[1]-a[1],len=Math.hypot(dx,dy);if(!len)return;ctx.moveTo(...a);ctx.quadraticCurveTo((a[0]+b[0])/2-dy/len*2*f.depth,(a[1]+b[1])/2+dx/len*2*f.depth,...b);if(f.closed)ctx.closePath();}
      else if(f.kind==='path'){ctx.moveTo(...ps[0]);ps.slice(1).forEach(p=>ctx.lineTo(...p));if(f.closed)ctx.closePath();}
      if(s.fill!==null)ctx.fill();if(s.stroke!==null)ctx.stroke();
    }
    doc.figures.forEach(draw);ctx.restore();return doc;
  }
  function decode(bytes){if(!(bytes instanceof Uint8Array)||!bytes.length||bytes.length>1024*1024)fail('BIN должен быть непустым и не больше 1 МБ');if(bytes[0]===0x14)return decodeV4(bytes);const image=root.MCOImgBrowser.decodePayload(bytes);return {width:image.width,height:image.height,version:image.encodingVersion,legacy:true};}
  async function draw(bytes,canvas,doc=decode(bytes)){if(doc.legacy)await root.MCOImgBrowser.drawBinaryPayloadToCanvas(bytes,canvas);else drawV4(doc,canvas);return doc;}
  root.PackBinPreview=Object.freeze({decode,decodeV4,draw,drawV4,canonicalPayload});
}(typeof window !== 'undefined' ? window : globalThis));
