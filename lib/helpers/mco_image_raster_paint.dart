import 'dart:ui';

import 'mco_image_raster_rects.dart';

/// One non-antialiased fill per color avoids separately composited run edges.
/// Shared edges use the same endpoint calculation, including fractional scales.
void paintMcoRasterRects(
  Canvas canvas,
  Iterable<McoRasterRect> rects, {
  required Color Function(int) colorForValue,
  double cellWidth = 1,
  double cellHeight = 1,
  Offset offset = Offset.zero,
}) {
  final paths = <int, Path>{};
  for (final rect in rects) {
    final path = paths.putIfAbsent(rect.color, Path.new);
    path.addRect(Rect.fromLTRB(
      offset.dx + rect.x * cellWidth,
      offset.dy + rect.y * cellHeight,
      offset.dx + (rect.x + rect.width) * cellWidth,
      offset.dy + (rect.y + rect.height) * cellHeight,
    ));
  }
  final paint = Paint()..isAntiAlias = false;
  for (final entry in paths.entries) {
    paint.color = colorForValue(entry.key);
    canvas.drawPath(entry.value, paint);
  }
}
