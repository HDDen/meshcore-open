import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/services/mco_image_pack_originals.dart';

void main() {
  group('MCOimg pack original display sizing', () {
    test('scales from natural dimensions instead of MCOimg dimensions', () {
      final original = ResolvedMcoImageOriginal(
        file: File('replacement.png'),
        relativePath: 'pack/replacement.png',
        format: McoImageOriginalFormat.png,
        naturalSize: const ui.Size(128, 64),
      );

      expect(original.displaySizeAtScale(1), const ui.Size(128, 64));
      expect(original.displaySizeAtScale(2), const ui.Size(256, 128));
    });

    test('caps a constrained preview without changing its aspect ratio', () {
      final original = ResolvedMcoImageOriginal(
        file: File('animation.lottie'),
        relativePath: 'pack/animation.lottie',
        format: McoImageOriginalFormat.lottie,
        naturalSize: const ui.Size(512, 256),
      );

      expect(
        original.displaySizeAtScale(2, maxSize: 200),
        const ui.Size(200, 100),
      );
    });
  });

  group('MCOimg pack original formats', () {
    test('recognizes the compound Lottie suffix explicitly', () {
      expect(
        mcoImageOriginalFormatForFileName('animation.LOTTIE.JSON'),
        McoImageOriginalFormat.lottieJson,
      );
      expect(
        mcoImageOriginalFormatForFileName('animation.LOTTIE'),
        McoImageOriginalFormat.lottie,
      );
      expect(isMcoImageOriginalFileName('animation.json'), isFalse);
      expect(
        mcoImageOriginalFormatForFileName('animation.webp'),
        McoImageOriginalFormat.webp,
      );
      expect(isMcoImageOriginalFileName('animation.apng'), isFalse);
    });

    test('orders supported originals by wire-pack preference', () {
      final names = [
        'preview.jpeg',
        'preview.gif',
        'preview.png',
        'preview.jpg',
        'preview.webp',
        'preview.lottie',
        'preview.lottie.json',
      ]..sort(compareMcoImageOriginalFileNames);

      expect(names, [
        'preview.lottie.json',
        'preview.lottie',
        'preview.webp',
        'preview.png',
        'preview.gif',
        'preview.jpg',
        'preview.jpeg',
      ]);
    });

    test('uses natural file-name order within the same format', () {
      final names = ['preview10.png', 'preview2.png', 'preview1.png']
        ..sort(compareMcoImageOriginalFileNames);

      expect(names, ['preview1.png', 'preview2.png', 'preview10.png']);
    });

    test('reads both legacy string and candidate-list index entries', () {
      final index = decodeMcoImageOriginalsIndex({
        'legacy': 'pack/images/1/preview.png',
        'current': [
          'pack/images/2/preview.lottie.json',
          'pack/images/2/preview.png',
        ],
      });

      expect(index['legacy'], ['pack/images/1/preview.png']);
      expect(index['current'], [
        'pack/images/2/preview.lottie.json',
        'pack/images/2/preview.png',
      ]);
    });

    test('rebuilds only missing, malformed, or legacy indexes', () {
      expect(mcoImageOriginalsIndexNeedsRebuild(null), isTrue);
      expect(
        mcoImageOriginalsIndexNeedsRebuild({'hash': 'preview.png'}),
        isTrue,
      );
      expect(
        mcoImageOriginalsIndexNeedsRebuild({
          'hash': ['preview.png'],
        }),
        isFalse,
      );
    });
  });
}
