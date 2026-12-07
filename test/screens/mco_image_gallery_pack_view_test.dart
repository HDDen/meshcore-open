import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mco_image_identity.dart';
import 'package:meshcore_open/helpers/mcoimg_v3_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg_v4_model.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/mco_image_pack.dart';
import 'package:meshcore_open/screens/mco_image_gallery_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/mco_image_pack_originals.dart';
import 'package:meshcore_open/storage/mco_image_gallery_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/mco_image_original.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:visibility_detector/visibility_detector.dart';

const _pathProvider = MethodChannel('plugins.flutter.io/path_provider');

Map<String, dynamic> _info(Object? view, {Object? maxChatSize}) => {
  'name': 'View fixture',
  'id': 'view-fixture',
  'ver': '1',
  'maxImageSize': 2048,
  'preferredGalleryView': ?view,
  'maxChatSize': ?maxChatSize,
};

Uint8List _pack(Object? view, {Object? maxChatSize, bool vector = false, int count = 1}) {
  final Uint8List binary;
  if (vector) {
    const codec = MCOImageV4Codec();
    final encoded = codec.encode(MCOImageV4Document(
      width: 2,
      height: 1,
      paletteProfile: PaletteProfile.mono,
      palette: const [0, 1],
      figures: const [MCOImageV4Text(
        origin: MCOImageV4Point(0, 0),
        width: 2,
        fontSize: 1,
        align: MCOImageV4TextAlign.center,
        text: '😀',
        style: MCOImageV4Style(strokeColor: 1),
      )],
    ));
    binary = codec.appPayloadWithoutSender(encoded);
  } else {
    binary = MCOImageV3Codec().encode(MCOImage(
      width: 2,
      height: 1,
      paletteProfile: PaletteProfile.mono,
      pixels: [0, 1],
      encodingVersion: MCOImageEncodingVersion.v3,
    )).toAppPayloadWithoutSender();
  }
  final archive = Archive();
  void add(String path, List<int> bytes) {
    archive.addFile(ArchiveFile(path, bytes.length, bytes));
  }
  add('info.json', utf8.encode(jsonEncode(_info(view, maxChatSize: maxChatSize))));
  for (var i = 1; i <= count; i++) {
    add('images/$i/image.mcoimg.bin', binary);
  }
  // A large, non-square original also exercises tile constraints.
  for (var i = 1; i <= count; i++) {
    add('images/$i/image.lottie.json', utf8.encode(jsonEncode({
    'v': '5.7.4', 'fr': 30, 'ip': 0, 'op': 1,
    'w': 640, 'h': 320, 'layers': [],
    })));
  }
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

class _TrackingGalleryStore extends MCOImageGalleryStore {
  int rebuilds = 0;

  @override
  Future<void> rebuildPackOriginalsIndex() async {
    rebuilds++;
    await super.rebuildPackOriginalsIndex();
  }
}

Uint8List _indexedPack(String id, String? hash) {
  final archive = ZipDecoder().decodeBytes(_pack('LoRa'));
  final output = Archive();
  for (final file in archive.files) {
    final bytes = file.name == 'info.json'
        ? utf8.encode(jsonEncode({..._info('LoRa'), 'id': id}))
        : file.content;
    output.addFile(ArchiveFile(file.name, bytes.length, bytes));
  }
  if (hash != null) {
    final bytes = utf8.encode(hash);
    output.addFile(ArchiveFile('images/1/image.md5', bytes.length, bytes));
  }
  return Uint8List.fromList(ZipEncoder().encode(output));
}

Future<void> _pumpUntil(
  WidgetTester tester,
  bool Function() ready,
  String description,
) async {
  // File/composition futures can complete outside the widget test's fake clock.
  // Pumping two frames alone does not guarantee that their consumers rebuilt.
  for (var i = 0; i < 200; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
    await tester.pump(const Duration(milliseconds: 20));
    if (ready()) {
      return;
    }
  }
  fail('Timed out waiting for $description');
}

Future<void> _waitForGallery(WidgetTester tester) => _pumpUntil(
  tester,
  () => find.text('2x1').evaluate().isNotEmpty,
  'the gallery pack item',
);

Future<void> _waitForImage(WidgetTester tester) => _pumpUntil(
  tester,
  () {
    final finder = find.byType(MCOImageOriginalOrFallback);
    return finder.evaluate().length == 1 && tester.getSize(finder).longestSide > 0;
  },
  'the resolved image layout',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final view in [null, 'LoRa', 'classicFormats', 'unknown', 42]) {
    test('pack metadata accepts gallery preference $view', () {
      final pack = MCOImagePackMetadata.fromJson(_info(view), folderName: 'fixture');
      expect(pack.preferredGalleryView, view == 'classicFormats'
          ? MCOImageGalleryView.classicFormats : MCOImageGalleryView.lora);
      expect(pack.maxImageSize, 2048);
      expect(pack.groupTitle, 'View fixture (ver. 1)');
    });
  }

  for (final size in [null, 48, 48.5, 0, -3, '48', double.infinity]) {
    test('maxChatSize accepts only finite positive numbers: $size', () {
      final pack = MCOImagePackMetadata.fromJson(
        _info(null, maxChatSize: size), folderName: 'fixture',
      );
      expect(pack.maxChatSize,
          size is num && size.isFinite && size > 0 ? size.toDouble() : 256.0);
      expect(pack.preferredGalleryView, MCOImageGalleryView.lora);
    });
  }

  test('pack constructor defaults maxChatSize to 256', () {
    const pack = MCOImagePackMetadata(
      name: 'Fixture', id: 'fixture', version: '1', folderName: 'fixture',
    );
    expect(pack.maxChatSize, 256);
  });

  late Directory root;
  late Duration previousVisibilityInterval;
  setUp(() async {
    previousVisibilityInterval = VisibilityDetectorController.instance.updateInterval;
    // Deliver visibility changes at the frame boundary without a 500 ms timer.
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
    root = await Directory.systemTemp.createTemp('mco_gallery_view_');
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_pathProvider, (_) async => root.path);
    // Keep unrelated bundled packs out of this fixture.
    messenger.setMockMessageHandler('flutter/assets', (_) async => null);
    McoImagePackOriginals.instance.replaceIndex({});
  });
  tearDown(() async {
    VisibilityDetectorController.instance.notifyNow();
    VisibilityDetectorController.instance.updateInterval = previousVisibilityInterval;
    McoImagePackOriginals.instance.replaceIndex({});
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_pathProvider, null);
    messenger.setMockMessageHandler('flutter/assets', null);
    PrefsManager.reset();
    await root.delete(recursive: true);
  });

  test('new pack updates index without rescanning existing packs and preserves every file', () async {
    final store = _TrackingGalleryStore();
    await PrefsManager.instance.setString(MCOImageGalleryStore.packOriginalsIndexKey, '{}');
    final first = _indexedPack('first', '11111111111111111111111111111111');
    final second = _indexedPack('second', '22222222222222222222222222222222');
    final a = await store.importPack(first);
    final before = PrefsManager.instance.getString(MCOImageGalleryStore.packOriginalsIndexKey)!;
    final b = await store.importPack(second);
    expect(store.rebuilds, 0);
    final index = jsonDecode(PrefsManager.instance.getString(MCOImageGalleryStore.packOriginalsIndexKey)!) as Map;
    expect(index.length, 2);
    expect(index['11111111111111111111111111111111'],
        (jsonDecode(before) as Map)['11111111111111111111111111111111']);
    expect(index['22222222222222222222222222222222'],
        ['${b.folderName}/images/1/image.lottie.json']);
    final directory = await store.packsDirectoryPath();
    for (final entry in [(a, first), (b, second)]) {
      for (final file in ZipDecoder().decodeBytes(entry.$2).files) {
        final installed = File([directory, entry.$1.folderName, ...file.name.split('/')].join(Platform.pathSeparator));
        expect(await installed.readAsBytes(), orderedEquals(file.content), reason: file.name);
      }
    }
  });

  test('replacing a pack removes stale hashes; duplicate hashes retain full rebuild policy', () async {
    final store = _TrackingGalleryStore();
    await PrefsManager.instance.setString(MCOImageGalleryStore.packOriginalsIndexKey, '{}');
    await store.importPack(_indexedPack('first', '11111111111111111111111111111111'));
    await store.importPack(_indexedPack('first', '22222222222222222222222222222222'));
    expect(store.rebuilds, 1);
    final index = jsonDecode(PrefsManager.instance.getString(MCOImageGalleryStore.packOriginalsIndexKey)!) as Map;
    expect(index.keys, ['22222222222222222222222222222222']);
    await store.importPack(_indexedPack('second', '22222222222222222222222222222222'));
    expect(store.rebuilds, 2);
  });

  for (final hash in [null, 'invalid-md5']) {
    test('new pack calculates missing or invalid MD5 ($hash) without rescanning', () async {
      final store = _TrackingGalleryStore();
      await PrefsManager.instance.setString(MCOImageGalleryStore.packOriginalsIndexKey, '{}');
      final bytes = _indexedPack('fallback', hash);
      final archive = ZipDecoder().decodeBytes(bytes);
      final bin = archive.files.singleWhere((file) => file.name.endsWith('.mcoimg.bin')).content;
      await store.importPack(bytes);
      final index = jsonDecode(PrefsManager.instance.getString(MCOImageGalleryStore.packOriginalsIndexKey)!) as Map;
      expect(index.keys, [MCOImageIdentity.hashFromBinaryPayload(bin)]);
      expect(store.rebuilds, 0);
    });
  }

  test('missing or malformed index is rebuilt including existing packs', () async {
    final store = _TrackingGalleryStore();
    await store.importPack(_indexedPack('first', '11111111111111111111111111111111'));
    await PrefsManager.instance.setString(MCOImageGalleryStore.packOriginalsIndexKey, 'broken');
    final before = store.rebuilds;
    await store.importPack(_indexedPack('second', '22222222222222222222222222222222'));
    expect(store.rebuilds, before + 1);
    final index = jsonDecode(PrefsManager.instance.getString(MCOImageGalleryStore.packOriginalsIndexKey)!) as Map;
    expect(index.length, 2);
  });

  for (final view in [null, 'LoRa', 'classicFormats']) {
    test('import and reload apply pack gallery default $view', () async {
      final store = MCOImageGalleryStore();
      final pack = await store.importPack(_pack(view));
      expect(pack.preferredGalleryView == MCOImageGalleryView.classicFormats,
          view == 'classicFormats');
      final items = (await store.loadItems()).where((item) => item.isPackItem).toList();
      expect(items, hasLength(1));
      expect(items.single.showPngFallback, view == 'classicFormats');
      expect(items.single.tryDecodeImage(), isNotNull);
      expect(await McoImagePackOriginals.instance.maxChatSizeForText(
        items.single.textPayload,
      ), 256);
      expect(items.single.originalRelativePaths.single, endsWith('image.lottie.json'));
      final reloaded = await MCOImageGalleryStore().loadItems();
      expect(reloaded.single.showPngFallback, view == 'classicFormats');
    });
  }

  test('chat size follows the pack even without a usable original, and refreshes on import', () async {
    final store = MCOImageGalleryStore();
    final pack = await store.importPack(_pack('classicFormats', maxChatSize: 30.5));
    final item = (await store.loadItems()).single;
    final originals = McoImagePackOriginals.instance;
    expect(await originals.maxChatSizeForText(item.textPayload), 30.5);
    final original = File([
      await store.packsDirectoryPath(),
      ...item.originalRelativePaths.single.split('/'),
    ].join(Platform.pathSeparator));
    await original.delete();
    expect(await originals.resolveOriginalForText(item.textPayload), isNull);
    expect(await originals.maxChatSizeForText(item.textPayload), 30.5);
    await store.importPack(_pack('LoRa', maxChatSize: 60));
    expect(await originals.maxChatSizeForText(item.textPayload), 60);
    await store.removePack(pack);
    expect(await originals.maxChatSizeForText(item.textPayload), isNull);
  });

  for (final forceLora in [false, true]) {
    testWidgets('maxChatSize caps the chat image (forceLora=$forceLora)', (tester) async {
      final item = await tester.runAsync(() async {
        final store = MCOImageGalleryStore();
        await store.importPack(_pack('classicFormats', maxChatSize: 30.5));
        final item = (await store.loadItems()).single;
        // Resolve file data before mounting; layout completion is awaited below.
        await McoImagePackOriginals.instance.maxChatSizeForText(item.textPayload);
        await McoImagePackOriginals.instance.resolveOriginalForText(item.textPayload);
        return item;
      });
      final settings = AppSettingsService();
      addTearDown(settings.dispose);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        VisibilityDetectorController.instance.notifyNow();
        await tester.pump();
      });
      await tester.pumpWidget(ChangeNotifierProvider.value(
        value: settings,
        child: MaterialApp(home: Scaffold(body: Center(
          child: MCOImageOriginalOrFallback(
            text: item!.textPayload,
            image: item.tryDecodeImage()!,
            forceLora: forceLora,
          ),
        ))),
      ));
      await _waitForImage(tester);
      final size = tester.getSize(find.byType(MCOImageOriginalOrFallback));
      expect(size.longestSide, closeTo(30.5, 0.01));
      expect(size.width / size.height, closeTo(2, 0.01));
      expect(tester.takeException(), isNull);
    });
  }

  for (final view in ['LoRa', 'classicFormats']) {
    testWidgets('favorites persist, stay inside their pack and restore order ($view)', (tester) async {
      final store = MCOImageGalleryStore();
      await tester.runAsync(() => store.importPack(_pack(view, count: 3)));
      final items = await tester.runAsync(() => store.loadItems());
      expect(items, hasLength(3), reason: 'Each pack sticker needs both BIN and original');
      final ids = items!.map((item) => item.id).toList();
      // Resolve real file reads before widget gestures and teardown on Windows.
      await tester.runAsync(() async {
        for (final item in items) {
          await McoImagePackOriginals.instance.resolveOriginalCandidates(
            item.originalRelativePaths,
          );
        }
      });
      final settings = AppSettingsService();
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        VisibilityDetectorController.instance.notifyNow();
        await tester.pump();
        settings.dispose();
      });
      Future<void> open() async {
        await tester.pumpWidget(ChangeNotifierProvider.value(
          value: settings,
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: MCOImageGalleryScreen(key: UniqueKey())),
          ),
        ));
        await _pumpUntil(tester,
          () => find.byKey(ValueKey('gallery-item:${ids.last}')).evaluate().isNotEmpty,
          'all three stickers',
        );
      }
      Finder tile(String id) => find.byKey(ValueKey('gallery-item:$id'));
      await open();
      final l10n = AppLocalizations.of(tester.element(find.byType(MCOImageGalleryScreen)));
      await tester.ensureVisible(tile(ids.last));
      await tester.longPress(tile(ids.last));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.text(view == 'classicFormats' ? l10n.chat_canvasGalleryShowBIN : l10n.chat_canvasGalleryShowPNG)).dy,
          lessThan(tester.getTopLeft(find.text(l10n.listFilter_addToFavorites)).dy));
      await tester.tap(find.text(l10n.listFilter_addToFavorites));
      await tester.pumpAndSettle();
      await _pumpUntil(tester, () => find.byIcon(Icons.star).evaluate().length == 1, 'favorite star');
      expect(await store.loadFavoriteIds(), {ids.last});
      expect(tester.getTopLeft(tile(ids.last)).dx, lessThan(tester.getTopLeft(tile(ids.first)).dx));
      expect(tester.widget<Icon>(find.byIcon(Icons.star)).color,
          Theme.of(tester.element(tile(ids.last))).colorScheme.primary);
      // A fresh screen reloads persisted favorites for file-backed pack entries.
      await open();
      expect(find.byIcon(Icons.star), findsOneWidget);
      await tester.tap(tile(ids.last), buttons: kSecondaryMouseButton, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      expect(find.text(l10n.listFilter_removeFromFavorites), findsOneWidget);
      await tester.tap(find.text(l10n.listFilter_removeFromFavorites));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.star), findsNothing);
      expect(await store.loadFavoriteIds(), isEmpty);
      expect(tester.getTopLeft(tile(ids.first)).dx, lessThan(tester.getTopLeft(tile(ids.last)).dx));
      expect(tester.takeException(), isNull);
    });
  }

  for (final version in [3, 4]) {
    for (final view in ['LoRa', 'classicFormats']) {
      for (final edit in [false, true]) {
        testWidgets('gallery v$version $view: tap sends BIN; explicit edit opens canvas (edit=$edit)', (tester) async {
          final imported = await tester.runAsync(() async {
            final store = MCOImageGalleryStore();
            await store.importPack(_pack(view, vector: version == 4));
            return (await store.loadItems()).single;
          });
          final originalItem = imported!;
          final settings = AppSettingsService();
          addTearDown(settings.dispose);
          addTearDown(() async {
            await tester.pumpWidget(const SizedBox.shrink());
            VisibilityDetectorController.instance.notifyNow();
            await tester.pump();
          });
          MCOImageGalleryResult? result;
          await tester.pumpWidget(ChangeNotifierProvider.value(
            value: settings,
            child: MaterialApp(
              locale: const Locale('en'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Builder(builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () async {
                    result = await showModalBottomSheet<MCOImageGalleryResult>(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => const MCOImageGalleryScreen(),
                    );
                  },
                  child: const Text('Open gallery'),
                ),
              )),
            ),
          ));
          await tester.tap(find.text('Open gallery'));
          await _waitForGallery(tester);
          await tester.ensureVisible(find.text('2x1'));
          await tester.pump();
          final tile = find.text('2x1').hitTestable();
          expect(tile, findsOneWidget);
          if (edit) {
            final l10n = AppLocalizations.of(tester.element(find.byType(MCOImageGalleryScreen)));
            await tester.longPress(tile);
            await _pumpUntil(tester,
              () => find.text(l10n.chat_canvasSendToEdit).hitTestable().evaluate().length == 1,
              'the explicit edit action',
            );
            await tester.tap(find.text(l10n.chat_canvasSendToEdit).hitTestable());
          } else {
            await tester.tap(tile);
          }
          await _pumpUntil(tester,
            () => result != null && find.byType(MCOImageGalleryScreen).evaluate().isEmpty,
            'the selected gallery result',
          );
          expect(result!.action, edit ? MCOImageGalleryAction.edit : MCOImageGalleryAction.send);
          expect(result!.item.binaryPayload, orderedEquals(originalItem.binaryPayload));
          expect(result!.item.textPayload, originalItem.textPayload);
          if (!edit) {
            expect(result!.item.showPngFallback, view == 'classicFormats');
          }
          expect(tester.takeException(), isNull);
        });
      }
    }
  }

  for (final view in ['LoRa', 'classicFormats']) {
    testWidgets('gallery default $view can switch both ways without overflowing', (tester) async {
      await tester.runAsync(() => MCOImageGalleryStore().importPack(
        _pack(view, maxChatSize: 1),
      ));
      final settings = AppSettingsService();
      addTearDown(settings.dispose);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        VisibilityDetectorController.instance.notifyNow();
        await tester.pump();
      });
      await tester.pumpWidget(ChangeNotifierProvider.value(
        value: settings,
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: MCOImageGalleryScreen()),
        ),
      ));
      await _waitForGallery(tester);
      final l10n = AppLocalizations.of(tester.element(find.byType(MCOImageGalleryScreen)));
      var original = view == 'classicFormats';
      for (var i = 0; i < 3; i++) {
        // Sliver children can be built below the viewport. Reveal the badge
        // before checking the tile or sending a real pointer gesture to it.
        await tester.ensureVisible(find.text('2x1'));
        await tester.pump();
        expect(find.byType(MCOImageOriginalOrFallback),
            original ? findsOneWidget : findsNothing);
        if (original) {
          await _waitForImage(tester);
          final widget = tester.widget<MCOImageOriginalOrFallback>(
              find.byType(MCOImageOriginalOrFallback));
          final originalFinder = find.byType(MCOImageOriginalOrFallback);
          final tile = tester.getSize(find.ancestor(
            of: originalFinder, matching: find.byType(InkWell),
          ).first);
          expect(widget.maxSize, lessThanOrEqualTo(tile.shortestSide));
          final bounds = tester.getSize(originalFinder);
          expect(bounds.width, lessThanOrEqualTo(tile.width));
          expect(bounds.height, lessThanOrEqualTo(tile.height));
          expect(widget.expandOriginalToMaxSize, isTrue);
          expect(widget.applyChatSize, isFalse);
          expect(widget.maxSize, greaterThan(1));
        }
        expect(tester.takeException(), isNull);
        if (i == 2) {
          break;
        }
        final badge = find.text('2x1').hitTestable();
        expect(badge, findsOneWidget);
        await tester.longPress(badge);
        await tester.pump(const Duration(milliseconds: 300));
        final action = original ? l10n.chat_canvasGalleryShowBIN : l10n.chat_canvasGalleryShowPNG;
        await _pumpUntil(
          tester, () => find.text(action).hitTestable().evaluate().length == 1,
          'the display action sheet',
        );
        await tester.tap(find.text(action).hitTestable());
        await tester.pump(const Duration(milliseconds: 300));
        await _pumpUntil(
          tester, () => find.byType(BottomSheet).evaluate().isEmpty,
          'the action sheet to close',
        );
        original = !original;
      }
    });
  }
}
