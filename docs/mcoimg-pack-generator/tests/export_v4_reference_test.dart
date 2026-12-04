// Owner-run fixture preparation from the unchanged application codec.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mco_image_identity.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/helpers/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';

Map<String, Object?> scene(MCOImageV4Document doc) {
  int pixel(int ref) {
    if (doc.paletteProfile.isDynamic) {
      return MCOImageDynamicPalette.global512[ref].toARGB32() & 0xffffff;
    }
    return MCOImagePalette.colorsFor(doc.paletteProfile)[ref].toARGB32() & 0xffffff;
  }
  int? local(int? index) => index == null ? null : pixel(doc.palette[index]);
  List<int> point(MCOImageV4Point p) => [p.x, p.y];
  Map<String, Object?> figure(MCOImageV4Figure f) {
    final style = {'fill': local(f.style.fillColor), 'stroke': local(f.style.strokeColor), 'width': f.style.strokeWidth};
    if (f is MCOImageV4Dot) return {'kind':'dot', 'points':[point(f.point)], 'style':style};
    if (f is MCOImageV4Line) return {'kind':'line', 'points':[point(f.start), point(f.end)], 'style':style};
    if (f is MCOImageV4AreaFigure) return {'kind':f is MCOImageV4Rect ? 'rect':'ellipse', 'points':[point(f.first),point(f.second),point(f.third)], 'style':style};
    if (f is MCOImageV4Path) return {'kind':'path','points':f.points.map(point).toList(),'closed':f.closed,'style':style};
    if (f is MCOImageV4Wave) return {'kind':'wave','points':[point(f.start),point(f.end)],'depth':f.depth,'closed':f.closed,'style':style};
    if (f is MCOImageV4Text) return {'kind':'text','origin':point(f.origin),'width':f.width ?? MCOImageV4Text.defaultWidthFor(canvasWidth:doc.width,originX:f.origin.x),'font':f.fontSize,'align':f.align.index,'text':f.text,'style':style};
    if (f is MCOImageV4Group) return {'kind':'group','children':f.figures.map(figure).toList(),'style':style};
    if (f is MCOImageV4RasterLayer) return {'kind':'raster','origin':[f.x,f.y],'width':f.width,'height':f.height,'rgb':f.pixels.map((c)=>c==f.transparentColor?null:pixel(c)).toList()};
    throw StateError('Unknown figure');
  }
  return {'width':doc.width,'height':doc.height,'profile':doc.paletteProfile.index,'background':local(doc.backgroundColor),'figures':doc.figures.map(figure).toList(),'version':4};
}
void main() {
  test('export independent v4 reference scenes for browser decoder checks', () {
    const codec = MCOImageV4Codec();
    final cases = <Map<String,Object?>>[];
    for (final profile in [PaletteProfile.master8, PaletteProfile.mono, PaletteProfile.dynamicGlobal512]) {
      final palette=[MCOImagePalette.whiteIndexFor(profile),MCOImagePalette.blackIndexFor(profile)];
      const style=MCOImageV4Style(strokeColor:1);
      final shapes=<MCOImageV4Figure>[
        const MCOImageV4Dot(point:MCOImageV4Point(2,2),style:style),
        const MCOImageV4Dot(point:MCOImageV4Point(3,3),style:style),
        const MCOImageV4Dot(point:MCOImageV4Point(4,4),style:style),
        const MCOImageV4Line(start:MCOImageV4Point(0,0),end:MCOImageV4Point(16,0),style:style),
        const MCOImageV4Line(start:MCOImageV4Point(1,1),end:MCOImageV4Point(17,1),style:style),
        const MCOImageV4Rect(first:MCOImageV4Point(2,2),second:MCOImageV4Point(15,12),third:MCOImageV4Point(2,12),style:style),
        const MCOImageV4Ellipse(first:MCOImageV4Point(3,4),second:MCOImageV4Point(13,4),third:MCOImageV4Point(8,8),style:style),
        MCOImageV4Path(points:const [MCOImageV4Point(1,1),MCOImageV4Point(8,1),MCOImageV4Point(8,13),MCOImageV4Point(16,13)],closed:false,style:style),
        const MCOImageV4Wave(start:MCOImageV4Point(2,2),end:MCOImageV4Point(14,2),depth:3,closed:false,style:style),
        MCOImageV4Group(figures:const [MCOImageV4Dot(point:MCOImageV4Point(6,6),style:style),MCOImageV4Text(origin:MCOImageV4Point(0,10),fontSize:2,align:MCOImageV4TextAlign.center,text:'Тест 😀',style:style)]),
      ];
      for (final mixed in [false,true]) {
        final doc=MCOImageV4Document(mode:mixed?MCOImageV4Mode.mixed:MCOImageV4Mode.vector,width:32,height:24,paletteProfile:profile,palette:palette,backgroundColor:0,figures:[...shapes,if(mixed)MCOImageV4RasterLayer(x:20,y:12,width:2,height:2,pixels:[palette[0],palette[1],palette[1],palette[0]])]);
        final encoded=codec.encode(doc,nonce:91,targetName:'Receiver',replyTimestamp:123);
        final decoded=codec.decodeBody(encoded.body).document;
        final bin = Uint8List.fromList([0x14,...encoded.body]);
        cases.add({'bin':base64Encode(bin),'scene':scene(decoded),'identity':MCOImageIdentity.hashFromBinaryPayload(bin)});
      }
    }
    final template=File('docs/mcoimg-pack-generator/assets/sticker-template.mcoimg.bin').readAsBytesSync();
    cases.add({'bin':base64Encode(template),'scene':scene(codec.decodeBody(Uint8List.sublistView(template,1)).document),'identity':MCOImageIdentity.hashFromBinaryPayload(template)});
    final out=File('docs/mcoimg-pack-generator/tests/generated/v4-reference.json');
    out.parent.createSync(recursive:true);out.writeAsStringSync(jsonEncode(cases));
    expect(cases.length,7);
  });
}
