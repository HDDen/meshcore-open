import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'l10n/app_localizations.dart';
import 'meshseq/meshseq_license.dart';
import 'l10n/locale_tag.dart';
import 'helpers/legacy_offline_binding.dart';
import 'helpers/startup_tcp_autoconnect.dart';
import 'MCOtxt/mcotxt.dart';
import 'package:provider/provider.dart';

import 'review_mode/review_mode_storage.dart';
import 'screens/chrome_required_screen.dart';
import 'screens/channel_chat_screen.dart';
import 'screens/chat_screen.dart';
import 'utils/platform_info.dart';

import 'connector/meshcore_connector.dart';
import 'games/chess/chess_link.dart';
import 'games/chess/chess_service.dart';
import 'helpers/message_url_image_helper.dart';
import 'helpers/legacy_sender_blocker_binding.dart';
import 'models/image_codec_support.dart';
import 'screens/data_folder_problem_screen.dart';
import 'screens/data_transfer_screen.dart';
import 'screens/scanner_screen.dart';
import 'screens/startup_error_screen.dart';
import 'screens/message_history_database_screen.dart';
import 'services/image_chunk_transport.dart';
import 'services/image_codec_backend.dart' show kImageCodecFeatureAvailable;
import 'services/image_codec_service.dart';
import 'services/image_codec_settings_store.dart';
import 'services/received_image_blob_store_factory.dart';
import 'services/received_image_store.dart';
import 'services/storage_service.dart';
import 'services/message_filter/message_filter_service.dart';
import 'services/message_retry_service.dart';
import 'services/path_history_service.dart';
import 'services/adaptive_tx_power.dart';
import 'services/additional_identity_inbox.dart';
import 'services/app_settings_service.dart';
import 'services/chat_background_service.dart';
import 'services/app_update_service.dart';
import 'widgets/app_update_controls.dart';
import 'widgets/node_identity_import_prompt.dart';
import 'services/network_map/network_map_availability.dart';
import 'services/network_map/network_map_upload_service.dart';
import 'services/notification_service.dart';
import 'services/ble_debug_log_service.dart';
import 'services/app_debug_log_service.dart';
import 'services/background_service.dart';
import 'services/window_activation_service.dart';
import 'services/map_tile_cache_service.dart';
import 'services/chat_text_scale_service.dart';
import 'services/translation_service.dart';
import 'package:mco_service/mco_service.dart';
import 'services/ui_view_state_service.dart';
import 'services/timeout_prediction_service.dart';
import 'services/wardrive_service.dart';
import 'services/scroll_capture_service.dart';
import 'storage/data_root.dart';
import 'storage/prefs_manager.dart';
import 'storage/message_history_storage.dart';
import 'storage/message_history_maintenance.dart';
import 'storage/map_tile_cache_database.dart';
import 'storage/message_store.dart';
import 'storage/channel_message_store.dart';
import 'storage/channel_identity_store.dart';
import 'storage/contact_identity_store.dart';
import 'storage/mco_image_gallery_store.dart';
import 'helpers/app_system_ui_style.dart';
import 'helpers/android_keyboard_lifecycle.dart';
import 'helpers/mesh_compressor.dart';
import 'helpers/image_reassembly_maintenance.dart';
import 'helpers/ble_log_power_settings.dart';
import 'helpers/ios_background_execution_binding.dart';
import 'helpers/cpu_sleep_binding.dart';
import 'helpers/ble_peripheral_power_binding.dart';
import 'helpers/tcp_wifi_power_binding.dart';
import 'helpers/delivery_observation_power_binding.dart';
import 'helpers/ble_plugin_log_power_settings.dart';
import 'helpers/ios_presentation_guard.dart';
import 'theme/mesh_theme.dart';
import 'models/custom_theme.dart';
import 'utils/app_logger.dart';
import 'utils/module_diagnostic_logger.dart';
import 'utils/app_route_observer.dart';
import 'utils/startup_timing.dart';
import 'widgets/edge_swipe_pop.dart';
import 'widgets/image_send_codec_binding.dart';

String _startupErrorCode = 'MCO-STARTUP-001';
String _startupStage = 'Flutter initialization';

Future<void> main(List<String> args) async {
  StartupTiming.start(args);
  // Keep iOS presentation compatibility isolated from app/transport lifecycle.
  ensureMcoaWidgetsBinding();

  try {
    if (PlatformInfo.isIOS) {
      await FlutterBluePlus.setOptions(restoreState: true);
    }
    // Before anything reads or writes a file: on Windows and Linux every
    // path the app asks for is redirected into the data folder.
    _setStartupStage('MCO-STARTUP-110', 'Data folder');
    final dataRoot = await prepareDataRoot(args);
    if (dataRoot is DataRootProblem) {
      runApp(DataFolderProblemApp(problem: dataRoot));
      unawaited(StartupTiming.finish('data folder problem shown'));
      return;
    }
    // A new data folder is offered the data an earlier installation left in
    // the system folders, before any store opens a file in it.
    _setStartupStage('MCO-STARTUP-111', 'Data transfer');
    if (!await offerDataTransfer()) {
      unawaited(StartupTiming.finish('data transfer failure shown'));
      return;
    }
    // Asked here rather than over the app: the connection to the last node
    // starts with the app and moves its screens over any dialog.
    _setStartupStage('MCO-STARTUP-112', 'Old data cleanup');
    await offerDataCleanup();
    await _startApplication();
  } catch (error, stackTrace) {
    String? dataPath;
    try {
      // Windows and Linux never ask for a system folder, which would create
      // one: the data folder is the answer, once it has been chosen.
      dataPath = PlatformInfo.isWindows || PlatformInfo.isLinux
          ? DataRoot.path
          : (await getApplicationSupportDirectory()).path;
    } catch (_) {
      // The startup report remains useful even when the platform path lookup
      // was part of the failure.
    }
    runApp(
      StartupErrorApp(
        report: StartupFailureReport(
          code: _startupErrorCode,
          stage: _startupStage,
          error: error,
          stackTrace: stackTrace,
          dataPath: dataPath,
        ),
      ),
    );
    unawaited(StartupTiming.finish('startup error $_startupErrorCode'));
  }
}

Future<void> _startApplication() async {
  // On desktop, debugPrint is not suppressed in release builds and every
  // call is a synchronous stdout write. The connector logs heavily on hot
  // paths (frame handling, queue/channel sync), which shows up as syscall
  // overhead on low-end Linux machines (issue #202). The in-app debug log
  // screens are unaffected — they store entries themselves.
  if (kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
  }

  // Android 15+ forces edge-to-edge for apps targeting SDK 35; opt Android
  // 10-14 in too so they lay out the same way under the bars. Flutter ignores
  // this mode before Android 10, where the old layout remains.
  if (PlatformInfo.isAndroid) {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    ScrollCaptureService.initialize();
  }

  // Initialize SharedPreferences cache
  _setStartupStage('MCO-STARTUP-101', 'Shared preferences');
  await PrefsManager.initialize();
  _setStartupStage('MCO-STARTUP-100', 'Message history migration');
  final historyMigrated = await MessageHistoryStorage.instance
      .initializeAndMigrate(
        validateMessage: (kind, message) {
          if (kind == MessageHistoryKind.direct.index) {
            MessageStore.decodeStoredMessage(message);
          } else if (kind == MessageHistoryKind.channel.index) {
            ChannelMessageStore.decodeStoredMessage(message);
          }
        },
        onMigrationStarted: () async {
          runApp(
            MessageHistoryMigrationApp(
              progress: MessageHistoryStorage.instance.migrationProgress,
            ),
          );
          await WidgetsBinding.instance.endOfFrame;
        },
      );
  if (historyMigrated) {
    await MessageHistoryStorage.instance.restartAfterMigration();
  }
  // Which (key, name) pairs are one channel: read once, looked up by every
  // channel store from here on.
  await ChannelIdentities.instance.load();
  await ContactIdentities.instance.load();
  // Windows and Linux only: the map tile records in their own database, the
  // JSON index moved into it once, behind a notice while that takes.
  _setStartupStage('MCO-STARTUP-109', 'Map tile index');
  final mapTileRepository = await MapTileCacheRepository.openForThisPlatform(
    onImportStarted: () async {
      runApp(
        const StartupNoticeApp(
          message:
              'Moving the map tile index into its database. '
              'This happens once and takes a moment…',
          messageRussian:
              'Перенос индекса кэша карты в его базу данных. '
              'Это делается один раз и займёт немного времени…',
        ),
      );
      await WidgetsBinding.instance.endOfFrame;
    },
  );
  _setStartupStage('MCO-STARTUP-102', 'Message compression model');
  await MeshCompressor.instance.initialize();

  // Initialize services
  StartupTiming.mark('  service objects');
  final storage = StorageService();
  final messageFilter = MessageFilterService()..load();
  final additionalInbox = MessageHistoryStorage.instance.hasDatabase
      ? AdditionalIdentityInbox()
      : null;
  final connector = MeshCoreConnector(
    messageFilterService: messageFilter,
    additionalIdentityInbox: additionalInbox,
  );
  if (additionalInbox != null) unawaited(additionalInbox.restoreRemembered());
  final pathHistoryService = PathHistoryService(storage);
  final retryService = MessageRetryService();
  final appSettingsService = AppSettingsService();
  final bleDebugLogService = BleDebugLogService();
  final appDebugLogService = AppDebugLogService();
  final backgroundService = BackgroundService(
    debugLogService: appDebugLogService,
  );
  final mapTileCacheService = MapTileCacheService(
    appSettingsService: appSettingsService,
    recordRepository: mapTileRepository,
    sweepOrphanedFiles: mapTileRepository?.sweepOrphanedFiles ?? true,
  );
  final chatTextScaleService = ChatTextScaleService();
  final translationService = TranslationService(appSettingsService);
  final uiViewStateService = UiViewStateService();
  final settingsSectionsService = SettingsSectionsService();
  settingsSectionsService.mcoY9(DataRoot.path);
  settingsSectionsService.mcoY7((language) =>
    lookupAppLocalizations(Locale(language)).quickActions_extraHops);
  final timeoutPredictionService = TimeoutPredictionService(storage);
  final wardriveService = WardriveService(
    connector,
    backgroundService: backgroundService,
  );

  // Load settings before anything reads them. The image stack below takes its
  // model registry and its "process automatically" default straight off
  // `appSettingsService.settings`, so this cannot stay where it used to be
  // (after the constructions) without those two starting out wrong.
  _setStartupStage('MCO-STARTUP-103', 'Application and private settings');
  await appSettingsService.loadSettings();
  MessageHistoryStorage.instance.setReduceDeliveryObservationWrites(
    appSettingsService.settings.powerSaving.effective.reduceDeliveryObservationWrites,
  );
  // До подключения: сохранённая Wi-Fi-политика не допускает лишнего acquire.
  await backgroundService.setTcpWifiPowerSaving(
    appSettingsService.settings.powerSaving.effective.releaseTcpWifiLock,
  );
  // До auto-start приватного адаптера: первый клиент получает сохранённый режим.
  settingsSectionsService.setBlePeripheralLatency(
    appSettingsService.settings.powerSaving.effective.blePeripheralLatency.name,
  );
  StartupTiming.mark('  private settings module');
  await settingsSectionsService.initialize();
  mapTileCacheService.restrictedBulkDownloadAuthorizer =
      settingsSectionsService.authorizeRestrictedMapBulkDownload;
  appSettingsService.setExtraBatteryProfilesProvider(
    (deviceId) =>
        settingsSectionsService.batteryChemistryProfilesForDevice(deviceId),
  );
  settingsSectionsService.setBatteryProfileApplier((
    deviceKey,
    chemistry,
    minVolts,
    maxVolts,
  ) async {
    final batteryDeviceKey = connector.batteryDeviceKey ?? deviceKey;
    await appSettingsService.setBatteryChemistryForDevice(
      batteryDeviceKey,
      chemistry,
    );
    await appSettingsService.setBatteryCustomRangeForDevice(
      batteryDeviceKey,
      minVolts,
      maxVolts,
    );
  });
  // Undo a review-mode session the app was killed in before it could exit.
  await endReviewModeSession(appSettingsService);

  StartupTiming.mark('  image services');
  // ---- image messages (AEIC over GRP_DATA) --------------------------------
  // The codec owns the ONNX decoder; the store owns received-image state and
  // the decode queue; the reassembler/transport pair is the receive path the
  // connector feeds raw frames into.
  final imageCodecService = ImageCodecService(
    appSettingsService,
    settingsStore: AppSettingsImageCodecStore(appSettingsService),
  );
  final receivedImageStore = ReceivedImageStore(
    // Without a file-backed store this silently falls back to memory and every
    // received image — sidecar included — is gone at the next launch.
    blobs: createReceivedImageBlobStore(),
    decoder: ImageCodecServiceDecoder(imageCodecService),
    processAutomatically: appSettingsService.settings.imageProcessAutomatically,
  );
  // A decode peaks around 2.16 GiB, so the setting is the user's consent to
  // spend it. Mirrored on every settings change; the store applies it to
  // future arrivals only, so turning it on does not decode a backlog.
  appSettingsService.addListener(() {
    receivedImageStore.processAutomatically =
        appSettingsService.settings.imageProcessAutomatically;
  });
  // Availability/isBusy changes are the only thing that un-parks a decode
  // queue that stopped because the codec was unusable or busy.
  imageCodecService.addListener(receivedImageStore.notifyDecoderChanged);
  final imageReassembler = ImageStreamReassembler(
    store: receivedImageStore,
    channelIdForSlot: connector.channelIdForSlot,
  );
  final imageTransport = ImageChunkTransport(
    reassembler: imageReassembler,
    // The UI sends whole chunk sets through connector.sendImageChunks so it
    // gets real inter-chunk pacing and per-chunk progress; this closure only
    // keeps ImageChunkTransport.sendImage() usable on its own.
    send: (blob, channelIndex) => connector.sendImageChunks(
      <Uint8List>[blob],
      channelIndex: channelIndex,
      interChunkDelay: Duration.zero,
    ),
    // Overwritten by onImageSenderPrefix as soon as SELF_INFO lands.
    senderPrefix: 0,
  );

  // Initialize app logger
  appLogger.initialize(
    appDebugLogService,
    enabled: appSettingsService.settings.appDebugLogEnabled,
  );

  // Let the optional service module write to the exportable app log, preserving
  // diagnostic levels and tags; a no-op in the stub build.
  settingsSectionsService.attachDiagnosticLogger(
    (message) => appLogger.error(message, tag: 'License'),
    diagnostics: logModuleDiagnostic,
  );

  // Initialize notification service
  _setStartupStage('MCO-STARTUP-104', 'Desktop services');
  final notificationService = NotificationService();
  void syncLinkImageSettings() {
    notificationService.setPublicIpfsGateway(
      appSettingsService.settings.publicIpfsGateway,
    );
    MessageUrlImageHelper.loadLinkImages.value =
        appSettingsService.settings.loadLinkImages;
  }
  syncLinkImageSettings();
  appSettingsService.addListener(syncLinkImageSettings);
  await notificationService.initialize();
  settingsSectionsService.setLicenseExpiryNotifier(
    locale: () {
      final override = appSettingsService.settings.languageOverride;
      return override == null
          ? WidgetsBinding.instance.platformDispatcher.locale
          : Locale(override);
    },
    notify: (title, body) => notificationService.showLicenseExpiryNotification(
      title: title,
      body: body,
    ),
  );
  if (PlatformInfo.isAndroid &&
      appSettingsService.settings.notificationsEnabled &&
      (appSettingsService.settings.notifyOnNewMessage ||
          appSettingsService.settings.notifyOnNewChannelMessage)) {
    try {
      final notificationsGranted = await notificationService
          .areNotificationsEnabled();
      if (!notificationsGranted) {
        await notificationService.openAppNotificationSettings();
      }
    } catch (error) {
      debugPrint('Failed to open notification settings: $error');
    }
  }
  StartupTiming.mark('  background service');
  await backgroundService.initialize();
  backgroundService.setLanguageOverrideProvider(
    () => appSettingsService.settings.languageOverride,
  );
  StartupTiming.mark('  third-party licenses');
  _registerThirdPartyLicenses();

  _setStartupStage('MCO-STARTUP-105', 'Local models and application state');
  await chatTextScaleService.initialize();
  StartupTiming.mark('  translation models');
  await translationService.refreshDownloadedModels();
  StartupTiming.mark('  image codec models');
  await imageCodecService.refreshDownloadedModels();
  StartupTiming.mark('  received images');
  await receivedImageStore.load();
  StartupTiming.mark('  view state');
  await uiViewStateService.initialize();
  StartupTiming.mark('  timeout prediction');
  await timeoutPredictionService.initialize();
  unawaited(MCOImageGalleryStore().ensureBundledPacksInstalled());

  // Wire up connector with services
  StartupTiming.mark('  connector wiring');
  connector.initialize(
    retryService: retryService,
    pathHistoryService: pathHistoryService,
    appSettingsService: appSettingsService,
    settingsSectionsService: settingsSectionsService,
    translationService: translationService,
    bleDebugLogService: bleDebugLogService,
    appDebugLogService: appDebugLogService,
    backgroundService: backgroundService,
    timeoutPredictionService: timeoutPredictionService,
    imageCodecService: imageCodecService,
    imageTransport: kImageCodecFeatureAvailable ? imageTransport : null,
    receivedImageStore: kImageCodecFeatureAvailable ? receivedImageStore : null,
    // ImageStreamReassembler.addChunk already forwards every outcome to the
    // store together with the channel index (which ImageChunkOutcome itself
    // does not carry), so onImageChunk would be a second, channel-blind path.
    onImageSenderPrefix: kImageCodecFeatureAvailable
        ? (prefix) => imageReassembler.selfPrefix = prefix
        : null,
    // Repeats of our own image packets never reach `addChunk`: the firmware
    // surfaces them only in the RX log. This is that path, and it carries the
    // channel index the store needs to name the image.
    onImageChunkRepeat: kImageCodecFeatureAvailable
        ? (blob, channelIndex) => unawaited(
            receivedImageStore.noteOwnPacketRepeat(
              blob,
              channelIndex: channelIndex,
            ),
          )
        : null,
    // A channel's images are those stamped with the IDs of its identity
    // group; the slot names only those written before the IDs existed.
    deleteImagesForChannel: kImageCodecFeatureAvailable
        ? (channelIndex, channelIds) async {
            await receivedImageStore.deleteImagesForChannelIds(channelIds);
            await receivedImageStore.deleteImagesForChannel(channelIndex);
          }
        : null,
    stampImageChannelIds: kImageCodecFeatureAvailable
        ? receivedImageStore.stampLegacyChannelIds
        : null,
    forgetImageSlot: kImageCodecFeatureAvailable
        ? receivedImageStore.forgetChannelSlot
        : null,
  );

  final chessService = ChessService(
    link: ConnectorChessLink(connector, settings: appSettingsService),
  );

  // Upstream's network map uploader; see network_map_availability.dart.
  final networkMapUploadService = networkMapAvailable
      ? NetworkMapUploadService(
          connector: connector,
          settings: appSettingsService,
        )
      : null;

  _setStartupStage('MCO-STARTUP-106', 'Contacts and channel settings');
  await connector.restoreLastRadio();

  _setStartupStage('MCO-STARTUP-108', 'User interface');
  runApp(
    MeshCoreApp(
      connector: connector,
      retryService: retryService,
      pathHistoryService: pathHistoryService,
      storage: storage,
      appSettingsService: appSettingsService,
      bleDebugLogService: bleDebugLogService,
      appDebugLogService: appDebugLogService,
      backgroundService: backgroundService,
      mapTileCacheService: mapTileCacheService,
      chatTextScaleService: chatTextScaleService,
      translationService: translationService,
      uiViewStateService: uiViewStateService,
      settingsSectionsService: settingsSectionsService,
      timeoutPredictionService: timeoutPredictionService,
      wardriveService: wardriveService,
      imageCodecService: imageCodecService,
      receivedImageStore: receivedImageStore,
      imageReassembler: imageReassembler,
      networkMapUploadService: networkMapUploadService,
      chessService: chessService,
    ),
  );
  if (StartupTiming.enabled) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(StartupTiming.finish('first frame'));
    });
  }
}

void _setStartupStage(String code, String stage) {
  _startupErrorCode = code;
  _startupStage = stage;
  StartupTiming.mark('$code $stage');
}

/// [ReceivedImageDecoder] over [ImageCodecService].
///
/// Pure delegation. It exists so `received_image_store.dart` never imports
/// `image_codec_service.dart` (and so the store stays testable without an
/// 872 MB ONNX graph).
class ImageCodecServiceDecoder implements ReceivedImageDecoder {
  final ImageCodecService service;

  const ImageCodecServiceDecoder(this.service);

  @override
  ImageCodecAvailability get availability => service.availability;

  @override
  bool get isBusy => service.isBusy;

  @override
  Future<ImageCodecResult?> decodeBitstream({
    required Uint8List bitstream,
    required AeicRatePoint ratePoint,
    required int resolution,
  }) => service.decodeBitstream(
    bitstream: bitstream,
    ratePoint: ratePoint,
    resolution: resolution,
  );

  @override
  void cancelCodecJob() => service.cancelCodecJob();
}

/// [ImageCodecSettingsStore] backed by [AppSettingsService].
///
/// Replaces `PrefsImageCodecSettingsStore` now that the five `imageCodec*`
/// fields live on [AppSettings]; the JSON keys were already the same, so a
/// user upgrading keeps their model registry only if it was written through
/// this adapter — the old standalone `image_codec_settings` blob is not
/// migrated, because a placeholder-URL build cannot have produced one.
class AppSettingsImageCodecStore implements ImageCodecSettingsStore {
  final AppSettingsService _service;

  const AppSettingsImageCodecStore(this._service);

  @override
  ImageCodecPreferences get preferences => _service.settings.imageCodec;

  @override
  Future<void> load() async {
    // AppSettingsService.loadSettings() already ran in main().
  }

  @override
  Future<void> save(ImageCodecPreferences preferences) =>
      _service.setImageCodecPreferences(preferences);
}

/// An [ImageReassembler] that (a) learns the local sender prefix after
/// SELF_INFO and (b) forwards every outcome to [ReceivedImageStore] together
/// with the channel index.
///
/// Both exist because of upstream shapes this file cannot change:
///  * `ImageReassembler.selfPrefix` is `final`, but the local public key does
///    not exist until `RESP_CODE_SELF_INFO`, so a reassembler built here would
///    start with a null prefix and never be able to drop our own flood echo.
///    Overriding the getter is the smallest fix that does not touch the
///    transport; see the report's "needs from others".
///  * `ImageChunkOutcome` carries no channel index, so the connector's
///    `onImageChunk` callback cannot call `handleOutcome`, which requires one.
///    Intercepting `addChunk` — the only place the index is in scope — can.
class ImageStreamReassembler extends MaintainedImageReassembler {
  final ReceivedImageStore store;

  /// Resolves the radio slot a chunk arrived on to its [Channel.storageId],
  /// which the store stamps on the entry (the slot alone is not reliable).
  final String? Function(int channelIndex)? channelIdForSlot;

  int? _selfPrefix;

  ImageStreamReassembler({required this.store, this.channelIdForSlot, super.clock})
    : super(onFailed: ((failure) => unawaited(store.handleFailure(failure))));

  @override
  int? get selfPrefix => _selfPrefix;

  set selfPrefix(int? value) => _selfPrefix = value;

  @override
  ImageChunkOutcome addChunk(
    Uint8List blob, {
    int channelIndex = 0,
    DateTime? now,
  }) {
    final outcome = super.addChunk(blob, channelIndex: channelIndex, now: now);
    unawaited(
      store.handleOutcome(
        outcome,
        channelIndex: channelIndex,
        channelId: channelIdForSlot?.call(channelIndex),
      ),
    );
    return outcome;
  }
}

void _registerThirdPartyLicenses() {
  registerMeshseqLicense();
  LicenseRegistry.addLicense(() async* {
    yield const LicenseEntryWithLineBreaks(
      <String>['Open-Meteo Elevation API Data'],
      '''
Data used by LOS elevation lookups is provided by Open-Meteo.

Open-Meteo terms and attribution:
https://open-meteo.com/en/terms

Elevation API:
https://open-meteo.com/en/docs/elevation-api

Attribution license reference:
Creative Commons Attribution 4.0 International (CC BY 4.0)
https://creativecommons.org/licenses/by/4.0/
''',
    );
  });
}

class MeshCoreApp extends StatefulWidget {
  static final GlobalKey<NavigatorState> _navigatorKey =
      GlobalKey<NavigatorState>();
  static final GlobalKey<ScaffoldMessengerState> _scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();
  final MeshCoreConnector connector;
  final MessageRetryService retryService;
  final PathHistoryService pathHistoryService;
  final StorageService storage;
  final AppSettingsService appSettingsService;
  final BleDebugLogService bleDebugLogService;
  final AppDebugLogService appDebugLogService;
  final BackgroundService backgroundService;
  final MapTileCacheService mapTileCacheService;
  final ChatTextScaleService chatTextScaleService;
  final TranslationService translationService;
  final UiViewStateService uiViewStateService;
  final SettingsSectionsService settingsSectionsService;
  final TimeoutPredictionService timeoutPredictionService;
  final WardriveService wardriveService;
  final ImageCodecService imageCodecService;
  final ReceivedImageStore receivedImageStore;
  final ImageStreamReassembler imageReassembler;
  final NetworkMapUploadService? networkMapUploadService;
  final ChessService? chessService;

  const MeshCoreApp({
    super.key,
    required this.connector,
    required this.retryService,
    required this.pathHistoryService,
    required this.storage,
    required this.appSettingsService,
    required this.bleDebugLogService,
    required this.appDebugLogService,
    required this.backgroundService,
    required this.mapTileCacheService,
    required this.chatTextScaleService,
    required this.translationService,
    required this.uiViewStateService,
    required this.settingsSectionsService,
    required this.timeoutPredictionService,
    required this.wardriveService,
    required this.imageCodecService,
    required this.receivedImageStore,
    required this.imageReassembler,
    this.networkMapUploadService,
    this.chessService,
  });

  @override
  State<MeshCoreApp> createState() => _MeshCoreAppState();
}

class _MeshCoreAppState extends State<MeshCoreApp> with WidgetsBindingObserver {
  late final ImageReassemblyMaintenance _imageMaintenance;
  late final BleLogPowerSettings _bleLogPowerSettings;
  late final BlePluginLogPowerSettings _blePluginLogPowerSettings;
  late final IosBackgroundExecutionBinding _iosBackgroundExecution;
  late final CpuSleepBinding _cpuSleep;
  late final BlePeripheralPowerBinding _blePeripheralPower;
  TcpWifiPowerBinding? _tcpWifiPower;
  DeliveryObservationPowerBinding? _deliveryObservationPower;
  bool _hadReadyConnection = false;
  bool _recoveringConnection = false;
  bool _scannerNavigationScheduled = false;
  TxPowerSession? _txPowerRecoveryChecked;
  bool _txPowerRecoveryShowing = false;
  bool _directEchoRecoveryPromptScheduled = false;
  bool _directEchoRecoveryPromptShowing = false;
  TxPowerSession? _nodeIdentityImportChecked;
  bool _nodeIdentityImportShowing = false;
  late final LegacySenderBlockerBinding _legacySenderBlocker;
  late final LegacyOfflineBinding _legacyOffline;
  late final Widget _home = (PlatformInfo.isWeb && !PlatformInfo.isChrome)
      ? const ChromeRequiredScreen()
      : const ScannerScreen();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    iosAppPresentationActive.addListener(_syncHolidayThemeForeground);
    _syncHolidayThemeForeground();
    _legacySenderBlocker = LegacySenderBlockerBinding(widget.settingsSectionsService);
    _legacyOffline = LegacyOfflineBinding(widget.settingsSectionsService);
    widget.settingsSectionsService.setUiContextProvider(
      () => MeshCoreApp._navigatorKey.currentContext,
    );
    widget.connector.addListener(_handleConnectionStateChanged);
    _hadReadyConnection = widget.connector.isSessionReady;
    if (_hadReadyConnection) {
      unawaited(widget.connector.resumePendingOutgoingMessages());
    } else {
      widget.connector.pausePendingOutgoingMessages();
    }
    _imageMaintenance = ImageReassemblyMaintenance(
      reassembler: widget.imageReassembler,
      settings: widget.appSettingsService,
    );
    _bleLogPowerSettings = BleLogPowerSettings(
      log: widget.bleDebugLogService,
      settings: widget.appSettingsService,
    );
    _cpuSleep = CpuSleepBinding(
      connector: widget.connector, settings: widget.appSettingsService,
      service: widget.backgroundService, wardrive: widget.wardriveService,
      proxyChanges: widget.settingsSectionsService,
      onError: (error) => widget.appDebugLogService.warn(
        'CPU policy state unavailable: ${error.runtimeType}', tag: 'PowerSaving'),
      proxyActive: () => widget.settingsSectionsService.companionProxyEnabled &&
          (widget.settingsSectionsService.companionProxyRunning ||
           widget.settingsSectionsService.companionProxyBleRunning),
    );
    _iosBackgroundExecution = IosBackgroundExecutionBinding(
      connector: widget.connector,
      settings: widget.appSettingsService,
      sections: widget.settingsSectionsService,
      onState: (state) => widget.appDebugLogService.info(
        state, tag: 'iOSExecution', noNotify: true,
      ),
      onDiagnostics: (message) => widget.appDebugLogService.info(
        message, tag: 'iOSExecutionStats', noNotify: true,
      ),
      onError: (error) => widget.appDebugLogService.warn(
        'iOS background execution bridge unavailable (${error.runtimeType})',
        tag: 'iOSExecution',
      ),
    );
    _blePeripheralPower = BlePeripheralPowerBinding(
      settings: widget.appSettingsService,
      apply: widget.settingsSectionsService.setBlePeripheralLatency,
    );
    if (PlatformInfo.isAndroid) {
      _tcpWifiPower = TcpWifiPowerBinding(
        settings: widget.appSettingsService,
        apply: (value) => unawaited(
          widget.backgroundService.setTcpWifiPowerSaving(value),
        ),
      );
    }
    if (!PlatformInfo.isWeb) {
      _deliveryObservationPower = DeliveryObservationPowerBinding(
        settings: widget.appSettingsService,
        apply: MessageHistoryStorage.instance.setReduceDeliveryObservationWrites,
      );
    }
    _blePluginLogPowerSettings = BlePluginLogPowerSettings(
      settings: widget.appSettingsService,
      onError: (error, _) => widget.appDebugLogService.warn(
        'Could not change Bluetooth plugin log level (${error.runtimeType})',
        tag: 'PowerSaving',
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(
        widget.backgroundService.ensureBatteryOptimizationExemption(
          reason: 'startup',
        ),
      );
      if (mounted) { unawaited(autoconnectSavedTcpRadio(widget.connector)); }
      unawaited(_showMessageHistoryMigrationWarning());
      if (widget.connector.isSessionReady) _maybeScheduleTxPowerRecovery();
      _maybeScheduleDirectEchoRecoveryPrompt();
      _maybeScheduleNodeIdentityImport();
    });
  }

  Future<void> _showMessageHistoryMigrationWarning() async {
    try {
      final warning = await MessageHistoryStorage.instance
          .pendingMigrationWarning();
      if (warning == null || !mounted) return;
      final l10n = AppLocalizations.of(context);
      final maintenance = MessageHistoryMaintenance();
      final databasePath = await maintenance.databasePath();
      final diagnosticSummary = await maintenance.diagnosticLogSummary();
      appLogger.warn(
        'Legacy message history migration left '
        '${warning.skippedHistories} conversations and '
        '${warning.skippedMessages} messages in quarantine.\n'
        'Database: $databasePath\n$diagnosticSummary',
        tag: 'MessageHistory',
      );
      if (!mounted) return;
      final manage = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Text(l10n.messageHistoryMigrationWarningTitle),
          content: Text(
            l10n.messageHistoryMigrationWarningDescription(
              warning.skippedHistories,
              warning.skippedMessages,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.common_ok),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.messageHistoryMigrationManage),
            ),
          ],
        ),
      );
      await MessageHistoryStorage.instance.acknowledgeMigrationWarning();
      if (manage == true && mounted) {
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const MessageHistoryDatabaseScreen(),
          ),
        );
      }
    } catch (error, stackTrace) {
      appLogger.warn(
        'Could not show message history migration warning: '
        '${error.runtimeType}: $error\n$stackTrace',
        tag: 'MessageHistory',
      );
    }
  }

  @override
  void dispose() {
    iosAppPresentationActive.removeListener(_syncHolidayThemeForeground);
    widget.appSettingsService.setHolidayThemeForeground(false);
    widget.connector.removeListener(_handleConnectionStateChanged);
    unawaited(widget.connector.flushChannelRuleVerdicts());
    widget.connector.messageFilterService?.flushRecentClean();
    _legacySenderBlocker.dispose();
    _legacyOffline.dispose();
    _imageMaintenance.dispose();
    _bleLogPowerSettings.dispose();
    _blePluginLogPowerSettings.dispose();
    _cpuSleep.dispose();
    _blePeripheralPower.dispose();
    _tcpWifiPower?.dispose();
    _deliveryObservationPower?.dispose();
    _iosBackgroundExecution.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _handleConnectionStateChanged() {
    final connector = widget.connector;
    if (connector.isLegacyOfflineSession) {
      _scannerNavigationScheduled = false;
      return;
    }
    // A transport restart tears the link down as a manual disconnect and
    // brings it straight back: the stack stays where it is, as it does for
    // a recovering link. A restart that fails leaves the flag cleared and
    // the link down, which the next notification treats as usual.
    if (connector.isRestartingTransport) return;
    if (connector.wasManuallyDisconnected && !connector.hasRadioData) {
      _hadReadyConnection = false;
      _recoveringConnection = false;
      if (!connector.hasRadioData) _scheduleScannerNavigation();
      return;
    }
    if (connector.isConnected) {
      _scannerNavigationScheduled = false;
    }

    if (_hadReadyConnection &&
        !connector.isConnected &&
        !connector.isRecoveringConnection) {
      _hadReadyConnection = false;
      _recoveringConnection = false;
      connector.pausePendingOutgoingMessages();
      MeshCoreApp._scaffoldMessengerKey.currentState?.clearSnackBars();
      if (!connector.hasRadioData) _scheduleScannerNavigation();
      return;
    }

    if (_hadReadyConnection &&
        !connector.isConnected &&
        connector.isRecoveringConnection &&
        !_recoveringConnection) {
      _recoveringConnection = true;
      connector.pausePendingOutgoingMessages();
      _showConnectionSnackBar(
        isError: true,
        text: (l10n) => l10n.app_connectionLostReconnect,
      );
      return;
    }

    if (connector.hasCompletedSelfInfoHandshake && _recoveringConnection) {
      _recoveringConnection = false;
      _showConnectionSnackBar(
        isError: false,
        text: (l10n) => l10n.app_connectionLostReconnected,
      );
    }

    if (connector.isSessionReady) {
      _hadReadyConnection = true;
      unawaited(connector.resumePendingOutgoingMessages());
      _maybeScheduleTxPowerRecovery();
      _maybeScheduleDirectEchoRecoveryPrompt();
      _maybeScheduleNodeIdentityImport();
    }
  }

  void _maybeScheduleTxPowerRecovery() {
    final session = widget.connector.txPowerSession;
    if (session == null || session == _txPowerRecoveryChecked ||
        _txPowerRecoveryShowing || _nodeIdentityImportShowing) {
      return;
    }
    _txPowerRecoveryChecked = session;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_showTxPowerRecovery(session));
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  Future<void> _showTxPowerRecovery(TxPowerSession session) async {
    final connector = widget.connector;
    final context = MeshCoreApp._navigatorKey.currentContext;
    if (context == null || connector.txPowerSession != session) {
      if (_txPowerRecoveryChecked == session) _txPowerRecoveryChecked = null;
      return;
    }
    _txPowerRecoveryShowing = true;
    try {
      final recovery = await connector.pendingTxPowerRecovery();
      if (!context.mounted || recovery == null ||
          recovery.session != session || connector.txPowerSession != session) {
        return;
      }
      final l10n = AppLocalizations.of(context);
      final restore = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          content: Text(l10n.adaptiveTxPowerRecovery(
            recovery.current,
            recovery.initial,
          )),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.common_cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.common_ok),
            ),
          ],
        ),
      );
      if (mounted && restore != null) {
        await connector.resolveTxPowerRecovery(recovery, restore: restore);
      }
    } catch (error) {
      debugPrint('TX power recovery failed: $error');
      if (mounted && context.mounted) {
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(
          content: Text(AppLocalizations.of(context).settings_radioSettingsNotApplied),
        ));
      }
    } finally {
      _txPowerRecoveryShowing = false;
      if (mounted && connector.isSessionReady) {
        _maybeScheduleTxPowerRecovery();
        _maybeScheduleNodeIdentityImport();
      }
    }
  }

  void _maybeScheduleDirectEchoRecoveryPrompt() {
    if (_directEchoRecoveryPromptScheduled ||
        _directEchoRecoveryPromptShowing || _nodeIdentityImportShowing ||
        !widget.connector.isSessionReady) {
      return;
    }
    final settings = widget.appSettingsService.settings;
    if (settings.directEchoRecovery ||
        settings.directEchoRecoveryPromptHandled) {
      return;
    }
    _directEchoRecoveryPromptScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _directEchoRecoveryPromptScheduled = false;
      unawaited(_showDirectEchoRecoveryPromptIfNeeded());
    });
  }

  Future<void> _showDirectEchoRecoveryPromptIfNeeded() async {
    if (_directEchoRecoveryPromptShowing ||
        !mounted ||
        !widget.connector.isSessionReady) {
      return;
    }
    final settings = widget.appSettingsService.settings;
    if (settings.directEchoRecovery ||
        settings.directEchoRecoveryPromptHandled) {
      return;
    }
    final context = MeshCoreApp._navigatorKey.currentContext;
    if (context == null) return;

    _directEchoRecoveryPromptShowing = true;
    final l10n = AppLocalizations.of(context);
    final enable = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Text(
          l10n.settings_modSettingsDirectEchoRecoveryPrompt,
          style: const TextStyle(fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.common_ok),
          ),
        ],
      ),
    );
    _directEchoRecoveryPromptShowing = false;
    if (!mounted) return;
    if (enable != null) {
      await widget.appSettingsService.handleDirectEchoRecoveryPrompt(enable: enable);
    }
    if (mounted) _maybeScheduleNodeIdentityImport();
  }

  void _maybeScheduleNodeIdentityImport() {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (lifecycle != null && lifecycle != AppLifecycleState.resumed) return;
    final connector = widget.connector;
    final session = connector.txPowerSession;
    if (session == null || session == _nodeIdentityImportChecked ||
        _nodeIdentityImportShowing || _txPowerRecoveryShowing ||
        _directEchoRecoveryPromptScheduled || _directEchoRecoveryPromptShowing ||
        !NodeIdentityImportPrompt.shouldOffer(connector, session)) {
      return;
    }
    _nodeIdentityImportChecked = session;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_showNodeIdentityImport(session));
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  Future<void> _showNodeIdentityImport(TxPowerSession session) async {
    final context = MeshCoreApp._navigatorKey.currentContext;
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (context == null || _txPowerRecoveryShowing ||
        _directEchoRecoveryPromptScheduled || _directEchoRecoveryPromptShowing ||
        (lifecycle != null && lifecycle != AppLifecycleState.resumed)) {
      if (_nodeIdentityImportChecked == session) _nodeIdentityImportChecked = null;
      return;
    }
    _nodeIdentityImportShowing = true;
    try {
      await NodeIdentityImportPrompt.show(context, widget.connector, session);
    } finally {
      _nodeIdentityImportShowing = false;
      if (mounted && widget.connector.isSessionReady) {
        _maybeScheduleTxPowerRecovery();
        _maybeScheduleDirectEchoRecoveryPrompt();
        _maybeScheduleNodeIdentityImport();
      }
    }
  }

  void _scheduleScannerNavigation() {
    if (_scannerNavigationScheduled) return;
    _scannerNavigationScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || widget.connector.hasRadioData) return;
      MeshCoreApp._navigatorKey.currentState?.popUntil(
        (route) => route.isFirst,
      );
    });
  }

  void _showConnectionSnackBar({
    required bool isError,
    required String Function(AppLocalizations l10n) text,
  }) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final context = MeshCoreApp._navigatorKey.currentContext;
      final messenger = MeshCoreApp._scaffoldMessengerKey.currentState;
      if (context == null || messenger == null) return;
      final l10n = AppLocalizations.of(context);
      final content = Text(text(l10n));
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: isError
                ? GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: messenger.hideCurrentSnackBar,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: content,
                    ),
                  )
                : content,
            backgroundColor: isError ? Colors.red : Colors.green,
            padding: isError ? EdgeInsets.zero : null,
            duration: isError
                ? const Duration(days: 1)
                : const Duration(seconds: 4),
          ),
        );
    });
  }

  void _syncHolidayThemeForeground() {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    widget.appSettingsService.setHolidayThemeForeground(
      (lifecycle == null || lifecycle == AppLifecycleState.resumed) &&
          iosAppPresentationActive.value,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      unawaited(widget.connector.flushChannelRuleVerdicts());
      widget.connector.messageFilterService?.flushRecentClean();
    }
    _syncHolidayThemeForeground();
    if (state == AppLifecycleState.resumed ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      unawaited(widget.backgroundService.logRuntimeState(state.name));
    }
    if (state == AppLifecycleState.resumed) {
      _refreshNotificationPermissionState();
      unawaited(widget.connector.resumeQueuedMessageSyncAfterForeground());
      _maybeScheduleNodeIdentityImport();
    }
    // `inactive` is still on screen (iOS Control Center, a call banner, a Face
    // ID prompt), so it must not cancel a decode and mark the image corrupt.
    widget.receivedImageStore.setForeground(
      state == AppLifecycleState.resumed || state == AppLifecycleState.inactive,
    );
    // The neural codec has a very high memory peak, so release its native
    // sessions whenever the app leaves the foreground.
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      unawaited(widget.imageCodecService.handleMemoryPressure());
    }
    if (state == AppLifecycleState.resumed) {
      widget.connector.syncAppBadge();
    }
  }

  void _refreshNotificationPermissionState() {
    if (!PlatformInfo.isAndroid) {
      return;
    }
    final settings = widget.appSettingsService.settings;
    if (!settings.notificationsEnabled ||
        (!settings.notifyOnNewMessage && !settings.notifyOnNewChannelMessage)) {
      return;
    }
    unawaited(NotificationService().areNotificationsEnabled());
  }

  @override
  void didHaveMemoryPressure() {
    super.didHaveMemoryPressure();
    widget.connector.trimInactiveMessageHistoryWindows();
    unawaited(widget.imageCodecService.handleMemoryPressure());
    unawaited(widget.receivedImageStore.handleMemoryPressure());
  }

  @override
  Widget build(BuildContext context) {
    NotificationService().setTapHandler(_handleNotificationTap);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: widget.connector),
        ChangeNotifierProvider.value(value: widget.retryService),
        ChangeNotifierProvider.value(value: widget.pathHistoryService),
        ChangeNotifierProvider.value(value: widget.appSettingsService),
        ChangeNotifierProvider(
          create: (_) => ChatBackgroundService(widget.appSettingsService),
        ),
        ChangeNotifierProvider<AppUpdateService>(
          create: (_) => AppUpdateService(preferences: PrefsManager.instance),
        ),
        ChangeNotifierProvider.value(value: widget.bleDebugLogService),
        ChangeNotifierProvider.value(value: widget.appDebugLogService),
        ChangeNotifierProvider.value(value: widget.chatTextScaleService),
        ChangeNotifierProvider.value(value: widget.translationService),
        ChangeNotifierProvider.value(value: widget.uiViewStateService),
        ChangeNotifierProvider.value(value: widget.settingsSectionsService),
        Provider.value(value: widget.storage),
        Provider.value(value: widget.backgroundService),
        ChangeNotifierProvider.value(value: widget.mapTileCacheService),
        ChangeNotifierProvider.value(value: widget.timeoutPredictionService),
        ChangeNotifierProvider.value(value: widget.wardriveService),
        ChangeNotifierProvider.value(value: widget.imageCodecService),
        ChangeNotifierProvider.value(value: widget.receivedImageStore),
        if (widget.chessService case final chess?)
          ChangeNotifierProvider<ChessService>.value(value: chess),
        if (widget.networkMapUploadService case final uploads?)
          ChangeNotifierProvider<NetworkMapUploadService>.value(
            value: uploads,
          ),
      ],
      child: Consumer<AppSettingsService>(
        builder: (context, settingsService, child) {
          final selected = settingsService.activeCustomTheme;
          if (selected != _cachedCustomTheme) {
            _cachedCustomTheme = selected;
            _customThemeData = selected == null
                ? null
                : MeshTheme.fromCustom(selected);
          }
          return MaterialApp(
            title: 'MCO Advanced',
            navigatorKey: MeshCoreApp._navigatorKey,
            scaffoldMessengerKey: MeshCoreApp._scaffoldMessengerKey,
            navigatorObservers: [appRouteObserver],
            debugShowCheckedModeBanner: false,
            localizationsDelegates: [
              AppLocalizations.delegate,
              ...widget.settingsSectionsService.localizationsDelegates,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            locale: _localeFromSetting(
              settingsService.settings.languageOverride,
            ),
            theme: _customThemeData ?? MeshTheme.light(),
            darkTheme: _customThemeData ?? MeshTheme.dark(),
            themeMode: switch (_customThemeData?.brightness) {
              Brightness.dark => ThemeMode.dark,
              Brightness.light => ThemeMode.light,
              null => _themeModeFromSetting(settingsService.settings.themeMode),
            },
            builder: (context, child) {
              // Update notification service with resolved locale
              final locale = Localizations.localeOf(context);
              NotificationService().setLocale(locale);
              // MCOtxt plans with one language pair instead of trying every
              // available one; the UI language decides which.
              MCOtxtCodec.defaultLanguagePair = MCOtxtLanguagePair.forLocale(
                locale.languageCode,
              );

              final settings = settingsService.settings;
              Widget content = child ?? const SizedBox.shrink();

              // Global UI scale: multiply the user's factor on top of the
              // system text scale so accessibility settings are still honored.
              // Icons follow when enabled via IconThemeData.applyTextScaling.
              if (settings.uiScale != 1.0 || settings.uiScaleApplyToIcons) {
                final mediaQuery = MediaQuery.of(context);
                final systemScale = mediaQuery.textScaler.scale(1.0);
                final theme = Theme.of(context);
                content = MediaQuery(
                  data: mediaQuery.copyWith(
                    textScaler: TextScaler.linear(
                      systemScale * settings.uiScale,
                    ),
                  ),
                  child: Theme(
                    data: theme.copyWith(
                      iconTheme: theme.iconTheme.copyWith(
                        applyTextScaling: settings.uiScaleApplyToIcons,
                      ),
                      primaryIconTheme: theme.primaryIconTheme.copyWith(
                        applyTextScaling: settings.uiScaleApplyToIcons,
                      ),
                    ),
                    child: content,
                  ),
                );
              }

              content = EdgeSwipePop(
                navigatorKey: MeshCoreApp._navigatorKey,
                enabled: PlatformInfo.isMobile,
                child: content,
              );

              return AndroidKeyboardLifecycle(child: AppSystemUi(child: AppUpdateBinding(
                messengerKey: MeshCoreApp._scaffoldMessengerKey,
                child: content,
              )));
            },
            home: _home,
          );
        },
      ),
    );
  }

  CustomTheme? _cachedCustomTheme;
  ThemeData? _customThemeData;

  ThemeMode _themeModeFromSetting(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> _handleNotificationTap(String payload) {
    return _handleNotificationTapWithRetry(payload);
  }

  Future<void> _handleNotificationTapWithRetry(
    String payload, {
    int attempt = 0,
  }) async {
    final navigator = MeshCoreApp._navigatorKey.currentState;
    if (navigator == null || MeshCoreApp._navigatorKey.currentContext == null) {
      if (attempt >= 20) return;
      await Future<void>.delayed(const Duration(milliseconds: 150));
      return _handleNotificationTapWithRetry(payload, attempt: attempt + 1);
    }
    await WindowActivationService.restoreAndFocus();

    final separatorIndex = payload.indexOf(':');
    if (separatorIndex <= 0) return;
    final type = payload.substring(0, separatorIndex);
    final id = payload.substring(separatorIndex + 1);
    if (id.isEmpty || id == 'null') return;

    switch (type) {
      case 'message':
        final contacts = widget.connector.allContacts.where(
          (contact) => contact.publicKeyHex == id,
        );
        if (contacts.isEmpty) return;
        final contact = contacts.first;
        final unread = widget.connector.getUnreadCountForContact(contact);
        await navigator.push(
          MaterialPageRoute(
            builder: (_) => ChatScreen(
              contact: contact,
              initialUnreadCount: unread,
              showRadioHistoryInitially: true,
            ),
          ),
        );
        break;
      case 'channel':
        final channelIndex = int.tryParse(id);
        if (channelIndex == null) return;
        final channels = widget.connector.channels.where(
          (channel) => channel.index == channelIndex,
        );
        if (channels.isEmpty) return;
        final channel = channels.first;
        final unread = widget.connector.getUnreadCountForChannelIndex(
          channel.index,
        );
        await navigator.push(
          MaterialPageRoute(
            builder: (_) =>
                ChannelChatScreen(channel: channel, initialUnreadCount: unread),
          ),
        );
        break;
    }
  }

  Locale? _localeFromSetting(String? languageCode) {
    if (languageCode == null) return null;
    return localeFromTag(languageCode);
  }
}
