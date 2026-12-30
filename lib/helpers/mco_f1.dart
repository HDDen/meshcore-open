import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:mco_service/mco_service.dart';
import '../theme/mesh_theme.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/node_info_sheet.dart';

Widget mcoF4(McoF0 source, List<McoF1> items) => IgnorePointer(child: CircleLayer(circles: [
  for (final item in items)
    if (item.h case final radius? when radius.isFinite && radius > 0)
      CircleMarker(point: LatLng(item.c, item.d), radius: radius, useRadiusInMeter: true,
        color: source.f.withValues(alpha: 0.1), borderStrokeWidth: 0),
]));

List<Marker> mcoF1(BuildContext context, McoF0 source, List<McoF1> items, {
  required bool showLabels, required bool interactive,
  required Marker Function(Key, LatLng, String) buildLabel,
}) => [
  for (final item in items) ...[
    Marker(key: ValueKey('node:${item.a}'), point: LatLng(item.c, item.d), width: 48, height: 48,
      child: GestureDetector(onTap: interactive ? () => mcoF2(context, source, item) : null,
        child: Center(child: item.f(DateTime.now())))),
    if (showLabels) buildLabel(ValueKey('label:${item.a}'), LatLng(item.c, item.d), item.b),
  ],
];

void mcoF2(BuildContext context, McoF0 source, McoF1 item) {
  showMeshSheet<void>(context, builder: (context) => ListenableBuilder(listenable: source, builder: (context, _) {
    final current = source.b('', 0, 0, DateTime.now()).where((e) => e.a == item.a).firstOrNull;
    return SafeArea(child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start, children: [
        BottomSheetHeader(title: current?.b ?? source.e, subtitle: source.e, trailing: source.g(20)),
        if (current != null) Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (final (label, value) in current.g(context)) NodeInfoRow(label: label, value: value),
          ])),
      ])));
  }));
}

Widget mcoF3(BuildContext context, McoF0 source, List<McoF1> items, ValueChanged<McoF1> onSelected) {
  final brightness = Theme.of(context).brightness;
  return Container(margin: const EdgeInsets.only(top: 6), constraints: const BoxConstraints(maxHeight: 180),
    decoration: BoxDecoration(color: MapPalette.panelOn(brightness),
      borderRadius: BorderRadius.circular(MeshRadii.md), border: Border.all(color: MapPalette.borderOn(brightness))),
    child: Material(color: Colors.transparent, borderRadius: BorderRadius.circular(MeshRadii.md),
      clipBehavior: Clip.antiAlias, child: ListView(shrinkWrap: true, padding: EdgeInsets.zero, children: [
      for (final item in items.take(8)) ListTile(dense: true, leading: source.g(20),
        title: Text(item.b), subtitle: Text(source.e), onTap: () => onSelected(item)),
    ])));
}
