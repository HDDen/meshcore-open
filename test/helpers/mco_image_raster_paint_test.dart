import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mco_image_raster_paint.dart';
import 'package:meshcore_open/helpers/mco_image_raster_rects.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final scale in [1.0, 1.25, 2.75]) {
    test('fractional raster fills have no background seams at scale $scale', () async {
      const pixels = [
        0, 0, 0, 1,
        0, 0, 1, 1,
        0, 1, 1, 1,
        0, 0, 0, 1,
      ];
      const colors = [ui.Color(0xff808080), ui.Color(0xff4060ff)];
      final recorder = ui.PictureRecorder();
      final canvas = ui.Canvas(recorder)..scale(scale);
      paintMcoRasterRects(
        canvas,
        mcoImageRasterRects(pixels, 4, 4),
        colorForValue: (value) => colors[value],
        cellWidth: 13.3,
        cellHeight: 11.7,
        offset: const ui.Offset(2.3, 3.1),
      );
      final picture = recorder.endRecording();
      final image = await picture.toImage(160, 160);
      try {
        final bytes = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
        // Every interior physical pixel must be fully covered by one palette color.
        for (var y = (3.1 * scale).ceil() + 1; y < (49.9 * scale).floor() - 1; y++) {
          for (var x = (2.3 * scale).ceil() + 1; x < (55.5 * scale).floor() - 1; x++) {
            final i = (y * 160 + x) * 4;
            expect(bytes.getUint8(i + 3), 255, reason: 'Uncovered edge at $x,$y');
            final rgb = (bytes.getUint8(i) << 16) |
                (bytes.getUint8(i + 1) << 8) | bytes.getUint8(i + 2);
            expect(rgb, anyOf(0x808080, 0x4060ff));
          }
        }
        for (var y = 0; y < 4; y++) {
          for (var x = 0; x < 4; x++) {
            final px = ((2.3 + (x + .5) * 13.3) * scale).floor();
            final py = ((3.1 + (y + .5) * 11.7) * scale).floor();
            final i = (py * 160 + px) * 4;
            expect(bytes.getUint8(i), pixels[y * 4 + x] == 0 ? 128 : 64);
          }
        }
      } finally {
        image.dispose();
        picture.dispose();
      }
    });
  }

  test('transparent cells are left unpainted', () async {
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    paintMcoRasterRects(
      canvas,
      mcoImageRasterRects([1, 0, 0, 1], 2, 2, transparentColor: 0),
      colorForValue: (_) => const ui.Color(0xff4060ff),
      cellWidth: 10,
      cellHeight: 10,
    );
    final picture = recorder.endRecording();
    final image = await picture.toImage(20, 20);
    try {
      final bytes = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
      expect(bytes.getUint8((5 * 20 + 5) * 4 + 3), 255);
      expect(bytes.getUint8((5 * 20 + 15) * 4 + 3), 0);
      expect(bytes.getUint8((15 * 20 + 5) * 4 + 3), 0);
      expect(bytes.getUint8((15 * 20 + 15) * 4 + 3), 255);
    } finally {
      image.dispose();
      picture.dispose();
    }
  });
}
