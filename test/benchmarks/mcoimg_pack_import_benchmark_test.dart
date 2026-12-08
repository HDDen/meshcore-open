// Owner-run diagnostic: MCOIMG_BENCH_PACK points to a local pack.
// Uses an isolated temporary application directory, never the real gallery.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/services/mco_image_pack_originals.dart';
import 'package:meshcore_open/storage/mco_image_gallery_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('measure actual pack import and gallery reload', () async {
    final path = Platform.environment['MCOIMG_BENCH_PACK'];
    if (path == null || path.isEmpty) {
      fail('Set MCOIMG_BENCH_PACK to the absolute path of a local .mcoimg.pack');
    }
    final bytes = await File(path).readAsBytes();
    final temporary = await Directory.systemTemp.createTemp('mcoimg_import_bench_');
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (_) async => temporary.path);
    messenger.setMockMessageHandler('flutter/assets', (_) async => null);
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    try {
      await PrefsManager.initialize();
      final store = MCOImageGalleryStore();
      await store.ensureBundledPacksInstalled();
      for (var round = 0; round < 3; round++) {
        final watch = Stopwatch()..start();
        final pack = await store.importPack(bytes);
        watch.stop();
        final importUs = watch.elapsedMicroseconds;
        watch..reset()..start();
        final items = await store.loadItems();
        watch.stop();
        // ignore: avoid_print
        print('round=$round bytes=${bytes.length} importUs=$importUs '
            'galleryReloadUs=${watch.elapsedMicroseconds} items=${items.length}');
        await store.removePack(pack);
      }
    } finally {
      McoImagePackOriginals.instance.replaceIndex({});
      PrefsManager.reset();
      messenger.setMockMethodCallHandler(channel, null);
      messenger.setMockMessageHandler('flutter/assets', null);
      // The target is the exact directory returned by createTemp above.
      await temporary.delete(recursive: true);
    }
  }, timeout: const Timeout(Duration(minutes: 5)),
    skip: (Platform.environment['MCOIMG_BENCH_PACK'] ?? '').isEmpty
        ? 'Set MCOIMG_BENCH_PACK to run this diagnostic explicitly' : false);
}
