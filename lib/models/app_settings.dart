import 'telemetry_pressure_unit.dart';
import 'adaptive_tx_power_settings.dart';
import '../helpers/liam_dark_theme.dart';
import 'custom_theme.dart';
import 'image_codec_support.dart';
import 'translation_support.dart';
import 'power_saving_settings.dart';
import 'low_battery_alert_settings.dart';
import 'quick_actions_settings.dart';
import 'quick_actions_header_settings.dart';
import '../helpers/cyr2lat.dart';

String normalizeIpfsGateway(String value) {
  var gateway = value.trim();
  if (gateway.isEmpty) return gateway;
  if (!gateway.startsWith('http://') && !gateway.startsWith('https://')) {
    gateway = 'https://$gateway';
  }
  gateway = gateway.replaceAll('{cid}', '');
  if (gateway.endsWith('/ipfs')) gateway = '$gateway/';
  if (!gateway.endsWith('/ipfs/')) {
    gateway = '${gateway.endsWith('/') ? gateway : '$gateway/'}ipfs/';
  }
  return gateway;
}

enum UnitSystem { metric, imperial }

enum ChannelNotificationMode { all, mentionsOnly, muted }

enum SharedMessageHistoryMode { disabled, channels, contacts, all }

extension UnitSystemValue on UnitSystem {
  String get value {
    switch (this) {
      case UnitSystem.imperial:
        return 'imperial';
      case UnitSystem.metric:
        return 'metric';
    }
  }
}

extension SharedMessageHistoryModeValue on SharedMessageHistoryMode {
  String get value {
    switch (this) {
      case SharedMessageHistoryMode.channels:
        return 'channels';
      case SharedMessageHistoryMode.contacts:
        return 'contacts';
      case SharedMessageHistoryMode.all:
        return 'all';
      case SharedMessageHistoryMode.disabled:
        return 'disabled';
    }
  }

  bool get includesChannels =>
      this == SharedMessageHistoryMode.channels ||
      this == SharedMessageHistoryMode.all;

  bool get includesContacts =>
      this == SharedMessageHistoryMode.contacts ||
      this == SharedMessageHistoryMode.all;
}

class Cyr2LatProfile {
  final String id;
  final String name;
  final Map<String, String> charMap;

  Cyr2LatProfile({required this.id, required this.name, required this.charMap});

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'char_map': charMap};
  }

  factory Cyr2LatProfile.fromJson(Map<String, dynamic> json) {
    return Cyr2LatProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      charMap:
          (json['char_map'] as Map?)?.map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          ) ??
          {},
    );
  }

  Cyr2LatProfile copyWith({
    String? id,
    String? name,
    Map<String, String>? charMap,
  }) {
    return Cyr2LatProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      charMap: charMap ?? this.charMap,
    );
  }
}

class TcpConnectionBookmark {
  final String host;
  final int port;
  final DateTime lastConnectedAt;
  final String name;
  final bool isFavorite;
  final String wifiSsid;

  TcpConnectionBookmark({
    required this.host,
    required this.port,
    required this.lastConnectedAt,
    this.name = '',
    this.isFavorite = false,
    this.wifiSsid = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'host': host,
      'port': port,
      'last_connected_at': lastConnectedAt.toIso8601String(),
      'name': name,
      'is_favorite': isFavorite,
      'wifi_ssid': wifiSsid,
    };
  }

  factory TcpConnectionBookmark.fromJson(Map<String, dynamic> json) {
    return TcpConnectionBookmark(
      host: json['host'] as String? ?? '',
      port: json['port'] as int? ?? 0,
      lastConnectedAt:
          DateTime.tryParse(json['last_connected_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      name: json['name'] as String? ?? '',
      isFavorite: json['is_favorite'] as bool? ?? false,
      wifiSsid: json['wifi_ssid'] as String? ?? '',
    );
  }

  TcpConnectionBookmark copyWith({
    String? host,
    int? port,
    DateTime? lastConnectedAt,
    String? name,
    bool? isFavorite,
    String? wifiSsid,
  }) {
    return TcpConnectionBookmark(
      host: host ?? this.host,
      port: port ?? this.port,
      lastConnectedAt: lastConnectedAt ?? this.lastConnectedAt,
      name: name ?? this.name,
      isFavorite: isFavorite ?? this.isFavorite,
      wifiSsid: wifiSsid ?? this.wifiSsid,
    );
  }
}

class QuickAnswer {
  final String id;
  final String text;
  final bool sendAtSelect;

  const QuickAnswer({
    required this.id,
    required this.text,
    this.sendAtSelect = false,
  });

  Map<String, dynamic> toJson() {
    return {'id': id, 'text': text, 'sendAtSelect': sendAtSelect};
  }

  factory QuickAnswer.fromJson(Map<String, dynamic> json) {
    return QuickAnswer(
      id: json['id']?.toString() ?? '',
      text: json['text']?.toString() ?? '',
      sendAtSelect: json['sendAtSelect'] == true,
    );
  }

  QuickAnswer copyWith({String? id, String? text, bool? sendAtSelect}) {
    return QuickAnswer(
      id: id ?? this.id,
      text: text ?? this.text,
      sendAtSelect: sendAtSelect ?? this.sendAtSelect,
    );
  }
}

class AppSettings {
  static const Object _unset = Object();
  static const List<String> _standardCyr2LatProfileIds = [
    'default',
    'cyrillic_extended',
    'cyrillic_transliteration',
  ];
  // Used only when no gateway was saved; existing addresses stay unchanged.
  static const String defaultPublicIpfsGateway =
      'https://ipfs.filebase.io/ipfs/';
  static const String stadiaDemo = '51bd0381-4685-4666-bae8-48940f6d77c0';

  static const double defaultMaxRouteWeight = 5.0;
  static const double defaultInitialRouteWeight = 3.0;
  static const double defaultRouteWeightSuccessIncrement = 0.5;
  static const double defaultRouteWeightFailureDecrement = 0.2;
  static const int defaultMaxMessageRetries = 5;
  static const int maxAutomaticDirectFloodRetries = 5;

  static int normalizeAutomaticDirectFloodRetries(int value) =>
      value.clamp(0, maxAutomaticDirectFloodRetries).toInt();

  final bool clearPathOnMaxRetry;
  final bool mapShowRepeaters;
  final bool mapShowChatNodes;
  final bool mapShowOtherNodes;
  final bool mapShowOnlineLinks;
  final bool pathTraceHighTimeoutEnabled;
  final bool mapShowOverlaps;
  final double mapTimeFilterHours; // 0 = all time
  final bool mapKeyPrefixEnabled;
  final String mapKeyPrefix;
  final bool mapShowMarkers;
  final bool mapShowGuessedLocations;
  final bool mapClusterNodes;
  final bool enableMessageTracing;
  final bool enableTimeSeconds;
  final bool showKeyboardHidingButton;
  final bool canvasActive;
  final bool canvasShowLockButton;
  final bool showHops;
  final bool hideChannelIndexIndicator;
  final bool showChannelPreviewSender;
  final bool checkGitHubUpdates;

  /// Hide the mute bell in the channel chat's app bar (mod settings).
  final bool hideChannelMuteButton;
  final bool hideRadioStatsButton;
  final PowerSavingSettings powerSaving;
  final bool snrIndicatorAllRepActivity;
  final bool hideMapZoomControls;
  final bool alwaysRequestMapLocation;
  final bool showMcoImageResolution;
  final bool showMcoImageFormat;
  final bool showMcoImageAlgorithm;
  final bool showMcoImageBytes;
  final bool showMcoImagePackReplacements;
  final double mcoImageReplacementsScale;
  final int mcoImageReplacementsLottieScalePercent;

  /// The size of sender names in channel and room bubbles, in percent of
  /// their own size, on top of the chat zoom and the DPI setting.
  final int senderNameScalePercent;

  /// The sizes the sender-name slider offers: not evenly spaced, so a
  /// slider selection is snapped to the nearest; theme inputs keep exact percentages.
  static const List<int> senderNameScaleOptions = [
    25,
    50,
    100,
    125,
    150,
    175,
    200,
    225,
    250,
    275,
    300,
    325,
    350,
    375,
    400,
  ];

  static int snapSenderNameScalePercent(int value) {
    var nearest = senderNameScaleOptions.first;
    for (final option in senderNameScaleOptions) {
      if ((option - value).abs() < (nearest - value).abs()) nearest = option;
    }
    return nearest;
  }

  /// The factor a sender name's font size takes.
  double get senderNameScale => senderNameScalePercent / 100;

  /// The factor the gap under a sender name takes: the name's own, and
  /// above the default size a third more, so a name made larger stands a
  /// little further from the text than its size alone would put it; at the
  /// default size and below the gap follows the name exactly.
  double get senderNameGapScale =>
      senderNameScalePercent > 100 ? senderNameScale * 1.3 : senderNameScale;

  final bool mcoImageScaleNearestNeighbor;
  final int mcoImageReplacementsSharpness;

  /// Global UI scale multiplier applied on top of the system text scale
  /// (affects fonts, and icons when [uiScaleApplyToIcons] is enabled).
  final double uiScale;

  /// When true, the [uiScale] multiplier also scales icons (via
  /// IconThemeData.applyTextScaling), not only text.
  final bool uiScaleApplyToIcons;

  final QuickActionsSettings quickActions;
  final QuickActionsHeaderSettings quickActionsHeader;
  final bool showQuickActionsInMainHeader;
  final bool showQuickActionsInChannelHeader;
  final bool showQuickActionsInContactHeader;
  final bool showCompressionRatio;
  final bool compressionRatioWithSenderName;
  final bool monochromeSenderNames;
  final bool showMessageRegion;
  final bool channelsUnreadSorting;
  final bool incomingQuoteAsMentions;

  /// Adds a short quote fragment to plain-text replies so the recipient can
  /// tell which message is being answered when it is not the sender's latest.
  final bool exactQuote;

  /// Spends that fragment on the sender's latest message too, where the
  /// mention alone would resolve to it; off, such a reply carries the
  /// mention alone.
  final bool exactQuoteLatest;

  /// Wire bytes that quote fragment may spend.
  final int exactQuoteLimit;

  /// Appends the SNR and RSSI our own radio measured to the hop list of a
  /// channel message.
  final bool showLastHopSignal;

  /// Recognises an RX-log copy of our own channel packet that the frame
  /// limit cut short, so the repeat of a long message is still counted.
  final bool recoverLongPacketEchoes;

  /// Decrypts a direct message to us from its raw RX-log copy, heard before
  /// the packet finished its route. Off by default: it exports the node's
  /// private key into the app's memory.
  final bool directEchoRecovery;

  /// Ignore received frames from slots confirmed to be empty by the radio.
  final bool suppressPhantomChannels;
  final bool nodeIdentityImportPromptEnabled;

  /// Whether the one-time direct echo recovery opt-in prompt was answered.
  final bool directEchoRecoveryPromptHandled;
  final bool simplifiedMentions;
  final SharedMessageHistoryMode sharedMessageHistoryMode;
  final bool channelHistoryDeduplicationEnabled;
  final bool channelRoutingEnabled;
  final int noRetransmissionWarningSeconds;
  final bool backgroundTcpEnabled;
  final bool roomServerShowNotemptyOnChatscreen;
  final bool roomServerShowNotemptyContactsOnChatscreen;
  final bool roomServerDisableRoomAndContactsSorting;
  final Map<String, double>? mapCacheBounds;
  final int mapCacheMinZoom;
  final int mapCacheMaxZoom;
  final String mapRasterSourceId;
  final String mapTileEndpointId;
  final String? mapTileApiKey;
  final String? mapYandexApiKey;
  final String? mapYandexSigningSecret;

  /// Yandex tile `scale` parameter. Higher renders the same tile at a
  /// multiple of 256 px — crisper on dense screens, at the cost of traffic
  /// and cache size.
  final double mapYandexTileScale;
  final bool notificationsEnabled;
  final LowBatteryAlertSettings lowBatteryAlerts;
  final bool notifyOnNewMessage;
  final bool notifyOnNewChannelMessage;
  final bool notifyOnNewAdvert;
  final bool autoSendZeroHopAdvertOnGpsUpdate;
  final int gpsIntervalSeconds;
  final bool autoRouteRotationEnabled;
  final bool experimentalRouteRanking;

  bool get usesExperimentalRouteRanking =>
      autoRouteRotationEnabled && experimentalRouteRanking;
  final double maxRouteWeight;
  final double initialRouteWeight;
  final double routeWeightSuccessIncrement;
  final double routeWeightFailureDecrement;
  final int maxMessageRetries;
  final int channelResendTimeoutSeconds;
  final bool channelMinHopsEnabled;
  final AdaptiveTxPowerSettings adaptiveTxPower;
  final int channelMinHops;
  final int channelMinHopsRetries;
  final int automaticDirectFloodRetries;

  /// Both personal Flood modes use the same boost preference.
  int get floodBoostRetryLimit =>
      (maxMessageRetries > automaticDirectFloodRetries
              ? maxMessageRetries
              : automaticDirectFloodRetries)
          .clamp(0, 10)
          .toInt();

  /// Seconds to listen for echoes before each resend of [channelMinHops].
  final int channelMinHopsDelaySeconds;

  /// When on, hearing the message repeated by at least [channelMinHopsRepeaterCount]
  /// different first-hop repeaters also satisfies the channel resend.
  final bool channelMinHopsCountRepeaters;

  /// Independent of the route hop target; supported range is 2–10.
  final int channelMinHopsRepeaterCount;

  /// A channel bubble's region on the hop-count row instead of a line of
  /// its own.
  final bool regionOnHopsLine;
  final String themeMode;

  /// User themes, with the built-in presets kept in [CustomTheme.presets].
  final List<CustomTheme> customThemes;

  /// A saved theme or preset ID. Null uses the stock [themeMode].
  final String? activeThemeId;

  /// Optional festive themes and one-shot greeting effects.
  final bool holidayAutoSwitch;
  final bool holidayAnimationsEnabled;

  /// The single occurrence skipped after a manual choice during a holiday.
  final String? holidayThemeDismissed;
  final String? languageOverride; // null = system default
  final bool appDebugLogEnabled;
  final Map<String, String> batteryChemistryByDeviceId;
  final Map<String, String> batteryChemistryByRepeaterId;
  final Map<String, double> batteryCustomMinVoltsByDeviceId;
  final Map<String, double> batteryCustomMaxVoltsByDeviceId;
  final UnitSystem unitSystem;
  final TelemetryPressureUnit telemetryPressureUnit;
  // Legacy mute keeps its existing mentions-only meaning.
  final Set<String> mutedChannels;
  final Set<String> silencedChannels;

  ChannelNotificationMode channelNotificationModeFor(String name) =>
      silencedChannels.contains(name) ? ChannelNotificationMode.muted :
      mutedChannels.contains(name) ? ChannelNotificationMode.mentionsOnly :
      ChannelNotificationMode.all;
  /// Default for chess cards in a channel chat. A channel can override it.
  final bool showChannelGameNotices;

  /// Per-channel override of [showChannelGameNotices], keyed by the channel's
  /// storage id. A missing key follows the default.
  final Map<String, bool> channelGameNoticeOverrides;
  final bool mapShowDiscoveryContacts;
  final String tcpServerAddress;
  final int tcpServerPort;
  final String tcpServerWifiSsid;
  final List<TcpConnectionBookmark> tcpConnectionBookmarks;
  final bool jumpToOldestUnread;
  final bool loadLinkImages;
  final bool showLinkImagesByDefault;
  final String publicIpfsGateway;
  final String uploadIpfsGateway;
  final String uploadIpfsEndpoint;
  final String uploadIpfsApiKey;
  final bool imageMessagesEnabled;

  /// Opt-in upload of header-only packet records to the network map.
  final bool networkMapUploadEnabled;

  /// Whether the one-time network map opt-in dialog has been shown.
  final bool networkMapPromptShown;

  /// Keep the discovered list short: 350 entries instead of 1000 (see
  /// `MeshCoreConnector.evictingDiscoveredContactsCap`).
  final bool evictDiscoveredContactsEnabled;

  /// Whether a received image is decoded as soon as it is reassembled.
  ///
  /// Off by default and deliberately so: a decode peaks around 2.16 GiB
  /// resident and takes about a second, so an unattended chat must not be able
  /// to trigger one per arriving image. When false, `ReceivedImageStore` parks
  /// the arrival as a "Tap to process" placeholder instead of queueing it.
  final bool imageProcessAutomatically;

  // ---- neural image codec (AEIC-SE) ---------------------------------------
  // Structural twins of the translation block above; the JSON keys match
  // ImageCodecPreferences.toJson so ImageCodecService reads them unchanged.
  final bool imageCodecEnabled;
  final String? imageCodecSelectedModelId;
  final String? imageCodecModelSourceUrl;

  /// [AeicRatePoint.wireValue] of the composer's default rate point.
  /// 4 == ft32, the only rate point this build ships.
  final int imageCodecRatePoint;

  final List<ImageCodecModelRecord> imageCodecDownloadedModels;

  final bool translationEnabled;
  final bool autoTranslateIncomingMessages;
  final String? translationTargetLanguageCode;
  final bool composerTranslationEnabled;
  final String? translationModelSourceUrl;
  final String? translationSelectedModelId;
  final List<TranslationModelRecord> translationDownloadedModels;
  final int mcmpTextLimit;
  final int channelMaxbytesOutgoing;
  final List<QuickAnswer> quickAnswers;
  final String copyMsgPathTemplate;
  final String copyMsgPathFinalTemplate;
  final bool channelsSendAsBinary;
  final String doNotFilterMessagesOnChannels;
  final List<Cyr2LatProfile> cyr2latProfiles;
  final String selectedCyr2latProfileId;
  static const int defaultMcmpTextLimit = 600;
  static const int maxMcmpTextLimit = 10000;
  static const int maxChannelMaxbytesOutgoing = 1000;
  static const String defaultCopyMsgPathTemplate =
      r'%collisionMarker%%hopKey%: %hopName%%div%';
  static const String defaultCopyMsgPathFinalTemplate =
      r'@%senderName% - %hops%h:\n%path%';
  static const int minChannelResendTimeoutSeconds = 10;
  static const int defaultChannelResendTimeoutSeconds = 30;
  static const int maxChannelResendTimeoutSeconds = 30;
  static const int defaultExactQuoteLimit = 30;
  static const int minExactQuoteLimit = 3;
  static const int maxExactQuoteLimit = 100;
  static const int defaultNoRetransmissionWarningSeconds = 12;
  static const int minNoRetransmissionWarningSeconds = 5;
  static const int maxNoRetransmissionWarningSeconds = 15;
  final int sendingDelayForCancellationSeconds;
  static const int defaultSendingDelayForCancellationSeconds = 5;
  static const int maxSendingDelayForCancellationSeconds = 300;
  static const String defaultDoNotFilterMessagesOnChannels =
      'TerminalCLI\nSomethingElse';

  static List<Cyr2LatProfile> get standardCyr2LatProfiles => [
    Cyr2LatProfile(
      id: 'default',
      name: 'Cyrillic standard',
      charMap: Cyr2Lat.defaultCharMap,
    ),
    Cyr2LatProfile(
      id: 'cyrillic_extended',
      name: 'Cyrillic extended',
      charMap: Cyr2Lat.extendedCharMap,
    ),
    Cyr2LatProfile(
      id: 'cyrillic_transliteration',
      name: 'Cyrillic transliteration',
      charMap: Cyr2Lat.transliterationCharMap,
    ),
  ];

  static List<Cyr2LatProfile> _withStandardCyr2LatProfiles(
    List<Cyr2LatProfile>? profiles, {
    bool restoreMissing = true,
  }) {
    final merged = <Cyr2LatProfile>[
      for (final profile in profiles ?? const <Cyr2LatProfile>[]) profile,
    ];
    for (final standard in standardCyr2LatProfiles) {
      final index = merged.indexWhere((profile) => profile.id == standard.id);
      if (index < 0 && (restoreMissing || profiles == null || profiles.isEmpty)) {
        merged.add(standard);
      }
    }
    merged.sort((a, b) {
      final aIndex = _standardCyr2LatProfileIds.indexOf(a.id);
      final bIndex = _standardCyr2LatProfileIds.indexOf(b.id);
      if (aIndex >= 0 && bIndex >= 0) return aIndex.compareTo(bIndex);
      if (aIndex >= 0) return -1;
      if (bIndex >= 0) return 1;
      return 0;
    });
    return merged;
  }

  static int normalizeMcmpTextLimit(dynamic value) {
    int? parsed;
    if (value is int) {
      parsed = value;
    } else if (value is num) {
      parsed = value.toInt();
    } else if (value is String) {
      parsed = int.tryParse(value);
    }
    return (parsed ?? defaultMcmpTextLimit).clamp(1, maxMcmpTextLimit).toInt();
  }

  static int normalizeChannelMaxbytesOutgoing(dynamic value) {
    int? parsed;
    if (value is int) {
      parsed = value;
    } else if (value is num) {
      parsed = value.toInt();
    } else if (value is String) {
      parsed = int.tryParse(value);
    }
    return (parsed ?? 0).clamp(0, maxChannelMaxbytesOutgoing).toInt();
  }

  static List<QuickAnswer> normalizeQuickAnswers(dynamic value) {
    if (value is! List) return const [];
    final usedIds = <String>{};
    final answers = <QuickAnswer>[];
    for (var index = 0; index < value.length; index++) {
      final answer = _quickAnswerFrom(value[index], index);
      if (answer.text.trim().isEmpty) continue;
      final id = answer.id.trim().isEmpty
          ? _legacyQuickAnswerId(answer.text, index)
          : answer.id;
      if (!usedIds.add(id)) continue;
      // Preserve meaningful trailing spaces for command templates.
      answers.add(answer.copyWith(id: id));
    }
    return List.unmodifiable(answers);
  }

  static QuickAnswer _quickAnswerFrom(dynamic entry, int index) {
    if (entry is QuickAnswer) return entry;
    if (entry is Map) {
      return QuickAnswer.fromJson(Map<String, dynamic>.from(entry));
    }
    final text = entry?.toString() ?? '';
    // Local dev builds stored plain strings before quick answers received
    // stable ids. Keep this tolerant without writing a migration.
    return QuickAnswer(id: _legacyQuickAnswerId(text, index), text: text);
  }

  static List<String> normalizeQuickAnswerIds(dynamic value) {
    if (value is! List) return const [];
    final usedIds = <String>{};
    final ids = <String>[];
    for (final entry in value) {
      final id = entry?.toString() ?? '';
      if (id.trim().isEmpty || !usedIds.add(id)) continue;
      ids.add(id);
    }
    return List.unmodifiable(ids);
  }

  static String normalizeCopyMsgPathTemplate(dynamic value) {
    if (value is! String || value.isEmpty) {
      return defaultCopyMsgPathTemplate;
    }
    return value;
  }

  static String normalizeCopyMsgPathFinalTemplate(dynamic value) {
    if (value is! String || value.isEmpty) {
      return defaultCopyMsgPathFinalTemplate;
    }
    return value;
  }

  static String _legacyQuickAnswerId(String text, int index) {
    var hash = 0x811c9dc5;
    for (final codeUnit in text.codeUnits) {
      hash ^= codeUnit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return 'qa_${index}_${hash.toRadixString(16).padLeft(8, '0')}';
  }

  static int normalizeSendingDelayForCancellation(dynamic value) {
    int? parsed;
    if (value is int) {
      parsed = value;
    } else if (value is num) {
      parsed = value.toInt();
    } else if (value is String) {
      parsed = int.tryParse(value);
    }
    return (parsed ?? defaultSendingDelayForCancellationSeconds)
        .clamp(0, maxSendingDelayForCancellationSeconds)
        .toInt();
  }

  static int normalizeChannelResendTimeoutSeconds(dynamic value) {
    int? parsed;
    if (value is int) {
      parsed = value;
    } else if (value is num) {
      parsed = value.toInt();
    } else if (value is String) {
      parsed = int.tryParse(value);
    }
    return (parsed ?? defaultChannelResendTimeoutSeconds)
        .clamp(minChannelResendTimeoutSeconds, maxChannelResendTimeoutSeconds)
        .toInt();
  }

  static const double defaultMapYandexTileScale = 1.0;
  /// Below 1.0 the server renders the tile smaller than 256 px and the map
  /// upscales it — blurry, but a fraction of the traffic, which is the point
  /// on a metered or barely-there connection.
  static const List<double> mapYandexTileScaleOptions = [
    0.25,
    0.5,
    0.75,
    1.0,
    1.5,
    2.0,
    3.0,
  ];

  /// `0.25`, `0.5`, `1.0` — always a decimal point, never a rounded second
  /// digit. The same text goes into the picker and into the request, so it
  /// cannot drift between what the user sees and what is cached.
  static String formatMapYandexTileScale(double scale) {
    final text = scale.toStringAsFixed(2);
    return text.endsWith('0') ? text.substring(0, text.length - 1) : text;
  }

  /// Snaps to one of [mapYandexTileScaleOptions]; the API accepts 0.1 to 4.0,
  /// but arbitrary values only cost bandwidth without looking better.
  static double normalizeMapYandexTileScale(dynamic value) {
    final parsed = value is num ? value.toDouble() : null;
    if (parsed == null) return defaultMapYandexTileScale;
    for (final option in mapYandexTileScaleOptions) {
      if ((option - parsed).abs() < 0.001) return option;
    }
    return defaultMapYandexTileScale;
  }

  static int normalizeExactQuoteLimit(dynamic value) {
    int? parsed;
    if (value is int) {
      parsed = value;
    } else if (value is num) {
      parsed = value.toInt();
    } else if (value is String) {
      parsed = int.tryParse(value);
    }
    if (parsed == null) return defaultExactQuoteLimit;
    return parsed.clamp(minExactQuoteLimit, maxExactQuoteLimit).toInt();
  }

  static int normalizeNoRetransmissionWarningSeconds(dynamic value) {
    int? parsed;
    if (value is int) {
      parsed = value;
    } else if (value is num) {
      parsed = value.toInt();
    } else if (value is String) {
      parsed = int.tryParse(value);
    }
    if (parsed == null) return defaultNoRetransmissionWarningSeconds;
    if (parsed <= 0) return 0;
    return parsed
        .clamp(
          minNoRetransmissionWarningSeconds,
          maxNoRetransmissionWarningSeconds,
        )
        .toInt();
  }

  /// The five `imageCodec*` fields as the value object `ImageCodecService`
  /// consumes. Assembled rather than stored so the settings blob stays flat.
  ImageCodecPreferences get imageCodec => ImageCodecPreferences(
    enabled: imageCodecEnabled,
    selectedModelId: imageCodecSelectedModelId,
    modelSourceUrl: imageCodecModelSourceUrl,
    ratePoint: imageCodecRatePoint,
    downloadedModels: imageCodecDownloadedModels,
  );

  String get effectiveMapTileApiKey {
    final apiKey = mapTileApiKey?.trim();
    if (apiKey == null || apiKey.isEmpty) {
      return stadiaDemo;
    }
    return apiKey;
  }

  String get effectiveUploadIpfsGateway => uploadIpfsGateway.trim();

  bool get usesstadiaDemo => effectiveMapTileApiKey == stadiaDemo;

  /// Yandex ships no demo key — Tiles API answers nothing without one, so an
  /// empty value means "not configured" and the map falls back to OSM.
  String get effectiveMapYandexApiKey => mapYandexApiKey?.trim() ?? '';

  /// Signing secret bound to the key in the Yandex console. Empty means
  /// requests go out unsigned, which the "optional" signature mode allows.
  String get effectiveMapYandexSigningSecret =>
      mapYandexSigningSecret?.trim() ?? '';

  Map<String, String> get cyr2latCharMap {
    final profile = cyr2latProfiles.firstWhere(
      (p) => p.id == selectedCyr2latProfileId,
      orElse: () => cyr2latProfiles.first,
    );
    return profile.charMap;
  }

  AppSettings({
    this.clearPathOnMaxRetry = true,
    this.mapShowRepeaters = true,
    this.mapShowChatNodes = true,
    this.mapShowOtherNodes = true,
    this.mapShowOnlineLinks = true,
    this.pathTraceHighTimeoutEnabled = false,
    this.mapShowOverlaps = false,
    this.mapTimeFilterHours = 168,
    this.mapKeyPrefixEnabled = false,
    this.mapKeyPrefix = '',
    this.mapShowMarkers = true,
    this.mapShowGuessedLocations = true,
    this.mapClusterNodes = true,
    this.enableMessageTracing = true,
    this.enableTimeSeconds = true,
    this.showKeyboardHidingButton = true,
    this.canvasActive = true,
    this.canvasShowLockButton = true,
    this.showHops = true,
    this.hideChannelIndexIndicator = true,
    this.showChannelPreviewSender = true,
    this.checkGitHubUpdates = true,
    this.hideChannelMuteButton = true,
    this.hideRadioStatsButton = true,
    this.powerSaving = const PowerSavingSettings(),
    this.snrIndicatorAllRepActivity = true,
    this.hideMapZoomControls = false,
    this.alwaysRequestMapLocation = true,
    this.showMcoImageResolution = false,
    this.showMcoImageFormat = true,
    this.showMcoImageAlgorithm = true,
    this.showMcoImageBytes = true,
    this.showMcoImagePackReplacements = true,
    this.mcoImageReplacementsScale = 1.0,
    this.mcoImageReplacementsLottieScalePercent = 50,
    this.senderNameScalePercent = 100,
    this.mcoImageScaleNearestNeighbor = true,
    this.mcoImageReplacementsSharpness = 0,
    this.uiScale = 1.0,
    this.quickActions = const QuickActionsSettings.defaults(),
    this.quickActionsHeader = const QuickActionsHeaderSettings.defaults(),
    this.showQuickActionsInMainHeader = true,
    this.showQuickActionsInChannelHeader = true,
    this.showQuickActionsInContactHeader = true,
    this.uiScaleApplyToIcons = true,
    this.showCompressionRatio = true,
    this.compressionRatioWithSenderName = false,
    this.monochromeSenderNames = false,
    this.showMessageRegion = true,
    this.channelsUnreadSorting = true,
    this.incomingQuoteAsMentions = true,
    this.exactQuote = true,
    this.exactQuoteLatest = true,
    this.exactQuoteLimit = defaultExactQuoteLimit,
    this.showLastHopSignal = true,
    this.recoverLongPacketEchoes = true,
    this.directEchoRecovery = false,
    this.suppressPhantomChannels = true,
    this.nodeIdentityImportPromptEnabled = true,
    this.directEchoRecoveryPromptHandled = false,
    this.simplifiedMentions = false,
    this.sharedMessageHistoryMode = SharedMessageHistoryMode.disabled,
    this.channelHistoryDeduplicationEnabled = false,
    this.channelRoutingEnabled = true,
    int? noRetransmissionWarningSeconds,
    this.backgroundTcpEnabled = true,
    this.roomServerShowNotemptyOnChatscreen = false,
    this.roomServerShowNotemptyContactsOnChatscreen = false,
    this.roomServerDisableRoomAndContactsSorting = false,
    this.mapCacheBounds,
    this.mapCacheMinZoom = 10,
    this.mapCacheMaxZoom = 15,
    this.mapRasterSourceId = 'osm_auto',
    this.mapTileEndpointId = 'standard_2x',
    this.mapTileApiKey,
    this.mapYandexApiKey,
    this.mapYandexSigningSecret,
    this.mapYandexTileScale = defaultMapYandexTileScale,
    this.notificationsEnabled = true,
    this.lowBatteryAlerts = const LowBatteryAlertSettings(),
    this.notifyOnNewMessage = true,
    this.notifyOnNewChannelMessage = true,
    this.notifyOnNewAdvert = false,
    this.autoSendZeroHopAdvertOnGpsUpdate = false,
    this.gpsIntervalSeconds = 900,
    this.autoRouteRotationEnabled = false,
    this.experimentalRouteRanking = false,
    this.maxRouteWeight = defaultMaxRouteWeight,
    this.initialRouteWeight = defaultInitialRouteWeight,
    this.routeWeightSuccessIncrement = defaultRouteWeightSuccessIncrement,
    this.routeWeightFailureDecrement = defaultRouteWeightFailureDecrement,
    this.maxMessageRetries = defaultMaxMessageRetries,
    int? channelResendTimeoutSeconds,
    this.channelMinHopsEnabled = false,
    this.adaptiveTxPower = const AdaptiveTxPowerSettings(),
    this.channelMinHops = 2,
    this.channelMinHopsRetries = 1,
    this.automaticDirectFloodRetries = 0,
    this.channelMinHopsDelaySeconds = 30,
    this.channelMinHopsCountRepeaters = false,
    this.channelMinHopsRepeaterCount = 2,
    this.regionOnHopsLine = false,
    this.themeMode = 'system',
    this.customThemes = const [],
    this.activeThemeId = liamDarkThemeId,
    this.holidayAutoSwitch = false,
    this.holidayAnimationsEnabled = false,
    this.holidayThemeDismissed,
    this.languageOverride,
    this.appDebugLogEnabled = false,
    Map<String, String>? batteryChemistryByDeviceId,
    Map<String, String>? batteryChemistryByRepeaterId,
    Map<String, double>? batteryCustomMinVoltsByDeviceId,
    Map<String, double>? batteryCustomMaxVoltsByDeviceId,
    this.unitSystem = UnitSystem.metric,
    this.telemetryPressureUnit = TelemetryPressureUnit.hPa,
    Set<String>? mutedChannels,
    Set<String>? silencedChannels,
    this.showChannelGameNotices = true,
    Map<String, bool>? channelGameNoticeOverrides,
    this.mapShowDiscoveryContacts = true,
    this.tcpServerAddress = '',
    this.tcpServerPort = 0,
    this.tcpServerWifiSsid = '',
    List<TcpConnectionBookmark>? tcpConnectionBookmarks,
    this.jumpToOldestUnread = true,
    this.loadLinkImages = false,
    this.showLinkImagesByDefault = false,
    this.publicIpfsGateway = defaultPublicIpfsGateway,
    this.uploadIpfsGateway = '',
    this.uploadIpfsEndpoint = '',
    this.uploadIpfsApiKey = '',
    this.imageMessagesEnabled = false,
    this.networkMapUploadEnabled = false,
    this.networkMapPromptShown = false,
    this.evictDiscoveredContactsEnabled = false,
    this.imageProcessAutomatically = false,
    this.imageCodecEnabled = false,
    this.imageCodecSelectedModelId,
    this.imageCodecModelSourceUrl,
    this.imageCodecRatePoint = 4,
    List<ImageCodecModelRecord>? imageCodecDownloadedModels,
    this.translationEnabled = false,
    this.autoTranslateIncomingMessages = true,
    this.translationTargetLanguageCode,
    this.composerTranslationEnabled = false,
    this.translationModelSourceUrl,
    this.translationSelectedModelId,
    List<TranslationModelRecord>? translationDownloadedModels,
    int? mcmpTextLimit,
    int? channelMaxbytesOutgoing,
    List<QuickAnswer>? quickAnswers,
    String? copyMsgPathTemplate,
    String? copyMsgPathFinalTemplate,
    this.channelsSendAsBinary = true,
    int? sendingDelayForCancellationSeconds,
    this.doNotFilterMessagesOnChannels = defaultDoNotFilterMessagesOnChannels,
    List<Cyr2LatProfile>? cyr2latProfiles,
    bool restoreStandardCyr2LatProfiles = true,
    String? selectedCyr2latProfileId,
  }) : batteryChemistryByDeviceId = batteryChemistryByDeviceId ?? {},
       batteryChemistryByRepeaterId = batteryChemistryByRepeaterId ?? {},
       batteryCustomMinVoltsByDeviceId = batteryCustomMinVoltsByDeviceId ?? {},
       batteryCustomMaxVoltsByDeviceId = batteryCustomMaxVoltsByDeviceId ?? {},
       channelGameNoticeOverrides = channelGameNoticeOverrides ?? {},
       mutedChannels = mutedChannels ?? {},
       silencedChannels = silencedChannels ?? {},
       tcpConnectionBookmarks = tcpConnectionBookmarks ?? const [],
       imageCodecDownloadedModels = imageCodecDownloadedModels ?? const [],
       translationDownloadedModels = translationDownloadedModels ?? const [],
       channelResendTimeoutSeconds = normalizeChannelResendTimeoutSeconds(
         channelResendTimeoutSeconds,
       ),
       mcmpTextLimit = normalizeMcmpTextLimit(mcmpTextLimit),
       channelMaxbytesOutgoing = normalizeChannelMaxbytesOutgoing(
         channelMaxbytesOutgoing,
       ),
       quickAnswers = normalizeQuickAnswers(quickAnswers),
       copyMsgPathTemplate = normalizeCopyMsgPathTemplate(copyMsgPathTemplate),
       copyMsgPathFinalTemplate = normalizeCopyMsgPathFinalTemplate(
         copyMsgPathFinalTemplate,
       ),
       noRetransmissionWarningSeconds = normalizeNoRetransmissionWarningSeconds(
         noRetransmissionWarningSeconds,
       ),
       sendingDelayForCancellationSeconds =
           normalizeSendingDelayForCancellation(
             sendingDelayForCancellationSeconds,
           ),
       cyr2latProfiles = _withStandardCyr2LatProfiles(
         cyr2latProfiles, restoreMissing: restoreStandardCyr2LatProfiles,
       ),
       selectedCyr2latProfileId = selectedCyr2latProfileId ?? 'default';

  /// Whether [storageId]'s channel chat shows chess cards. A channel with no
  /// storage id, and one with no override, follows the app default.
  bool showGameNoticesFor(String? storageId) {
    if (storageId == null) return showChannelGameNotices;
    return channelGameNoticeOverrides[storageId] ?? showChannelGameNotices;
  }

  Map<String, dynamic> toJson() {
    return {
      'clear_path_on_max_retry': clearPathOnMaxRetry,
      'map_show_repeaters': mapShowRepeaters,
      'map_show_chat_nodes': mapShowChatNodes,
      'map_show_other_nodes': mapShowOtherNodes,
      'map_show_online_links': mapShowOnlineLinks,
      'path_trace_high_timeout_enabled': pathTraceHighTimeoutEnabled,
      'map_show_overlaps': mapShowOverlaps,
      'map_time_filter_hours': mapTimeFilterHours,
      'map_key_prefix_enabled': mapKeyPrefixEnabled,
      'map_key_prefix': mapKeyPrefix,
      'map_show_markers': mapShowMarkers,
      'map_show_guessed_locations': mapShowGuessedLocations,
      'map_cluster_nodes': mapClusterNodes,
      'enable_message_tracing': enableMessageTracing,
      'enable_time_seconds': enableTimeSeconds,
      'show_keyboard_hiding_button': showKeyboardHidingButton,
      'canvas_active': canvasActive,
      'canvas_show_lock_button': canvasShowLockButton,
      'show_hops': showHops,
      'hide_channel_index_indicator': hideChannelIndexIndicator,
      'show_channel_preview_sender': showChannelPreviewSender,
      'check_github_updates': checkGitHubUpdates,
      'hide_channel_mute_button': hideChannelMuteButton,
      'hide_radio_stats_button': hideRadioStatsButton,
      'power_saving': powerSaving.toJson(),
      'snr_indicator_all_rep_activity': snrIndicatorAllRepActivity,
      'hide_map_zoom_controls': hideMapZoomControls,
      'always_request_map_location': alwaysRequestMapLocation,
      'show_mco_image_resolution': showMcoImageResolution,
      'show_mco_image_format': showMcoImageFormat,
      'show_mco_image_algorithm': showMcoImageAlgorithm,
      'show_mco_image_bytes': showMcoImageBytes,
      'show_mco_image_pack_replacements': showMcoImagePackReplacements,
      'mco_image_replacements_scale': mcoImageReplacementsScale,
      'mco_image_replacements_lottie_scale_percent':
          mcoImageReplacementsLottieScalePercent,
      'sender_name_scale_percent': senderNameScalePercent,
      'mco_image_scale_nearest_neighbor': mcoImageScaleNearestNeighbor,
      'mco_image_replacements_sharpness': mcoImageReplacementsSharpness,
      'ui_scale': uiScale,
      'quick_actions': quickActions.toJson(),
      'quick_actions_header': quickActionsHeader.toJson(),
      'quick_actions_in_main_header': showQuickActionsInMainHeader,
      'quick_actions_in_channel_header': showQuickActionsInChannelHeader,
      'quick_actions_in_contact_header': showQuickActionsInContactHeader,
      'ui_scale_apply_to_icons': uiScaleApplyToIcons,
      'show_compression_ratio': showCompressionRatio,
      'compression_ratio_with_sender_name': compressionRatioWithSenderName,
      'monochrome_sender_names': monochromeSenderNames,
      'show_message_region': showMessageRegion,
      'channels_unread_sorting': channelsUnreadSorting,
      'incoming_quote_as_mentions': incomingQuoteAsMentions,
      'exact_quote': exactQuote,
      'exact_quote_latest': exactQuoteLatest,
      'exact_quote_limit': exactQuoteLimit,
      'show_last_hop_signal': showLastHopSignal,
      'recover_long_packet_echoes': recoverLongPacketEchoes,
      'direct_echo_recovery': directEchoRecovery,
      'suppress_phantom_channels': suppressPhantomChannels,
      'node_identity_import_prompt_enabled': nodeIdentityImportPromptEnabled,
      'direct_echo_recovery_prompt_handled': directEchoRecoveryPromptHandled,
      'simplified_mentions': simplifiedMentions,
      'shared_message_history_mode': sharedMessageHistoryMode.value,
      'channel_history_deduplication_enabled': channelHistoryDeduplicationEnabled,
      'channel_routing_enabled': channelRoutingEnabled,
      'no_retransmission_warning_seconds': noRetransmissionWarningSeconds,
      'background_tcp_enabled': backgroundTcpEnabled,
      'room_server_show_notempty_on_chatscreen':
          roomServerShowNotemptyOnChatscreen,
      'room_server_show_notempty_contacts_on_chatscreen':
          roomServerShowNotemptyContactsOnChatscreen,
      'room_server_disable_room_and_contacts_sorting':
          roomServerDisableRoomAndContactsSorting,
      'map_cache_bounds': mapCacheBounds,
      'map_cache_min_zoom': mapCacheMinZoom,
      'map_cache_max_zoom': mapCacheMaxZoom,
      'map_raster_source_id': mapRasterSourceId,
      'map_tile_endpoint_id': mapTileEndpointId,
      'map_tile_api_key': mapTileApiKey,
      'map_yandex_api_key': mapYandexApiKey,
      'map_yandex_signing_secret': mapYandexSigningSecret,
      'map_yandex_tile_scale': mapYandexTileScale,
      'notifications_enabled': notificationsEnabled,
      'low_battery_alerts': lowBatteryAlerts.toJson(),
      'notify_on_new_message': notifyOnNewMessage,
      'notify_on_new_channel_message': notifyOnNewChannelMessage,
      'notify_on_new_advert': notifyOnNewAdvert,
      'auto_send_zero_hop_advert_on_gps_update':
          autoSendZeroHopAdvertOnGpsUpdate,
      'gps_interval_seconds': gpsIntervalSeconds,
      'auto_route_rotation_enabled': autoRouteRotationEnabled,
      'experimental_route_ranking': experimentalRouteRanking,
      'max_route_weight': maxRouteWeight,
      'initial_route_weight': initialRouteWeight,
      'route_weight_success_increment': routeWeightSuccessIncrement,
      'route_weight_failure_decrement': routeWeightFailureDecrement,
      'max_message_retries': maxMessageRetries,
      'channel_resend_timeout_seconds': channelResendTimeoutSeconds,
      'channel_min_hops_enabled': channelMinHopsEnabled,
      'adaptive_tx_power': adaptiveTxPower.toJson(),
      'channel_min_hops': channelMinHops,
      'channel_min_hops_retries': channelMinHopsRetries,
      'automatic_direct_flood_retries': automaticDirectFloodRetries,
      'channel_min_hops_delay_seconds': channelMinHopsDelaySeconds,
      'channel_min_hops_count_repeaters': channelMinHopsCountRepeaters,
      'channel_min_hops_repeater_count': channelMinHopsRepeaterCount,
      'region_on_hops_line': regionOnHopsLine,
      'theme_mode': themeMode,
      if (customThemes.isNotEmpty)
        'custom_themes': customThemes.map((theme) => theme.toJson()).toList(),
      if (activeThemeId != null) 'active_theme_id': activeThemeId,
      if (holidayAutoSwitch) 'holiday_auto_switch': true,
      if (holidayAnimationsEnabled) 'holiday_animations_enabled': true,
      'holiday_theme_dismissed': ?holidayThemeDismissed,
      'language_override': languageOverride,
      'app_debug_log_enabled': appDebugLogEnabled,
      'battery_chemistry_by_device_id': batteryChemistryByDeviceId,
      'battery_chemistry_by_repeater_id': batteryChemistryByRepeaterId,
      'battery_custom_min_volts_by_device_id': batteryCustomMinVoltsByDeviceId,
      'battery_custom_max_volts_by_device_id': batteryCustomMaxVoltsByDeviceId,
      'unit_system': unitSystem.value,
      'telemetry_pressure_unit': telemetryPressureUnit.name,
      'muted_channels': mutedChannels.toList(),
      'silenced_channels': silencedChannels.toList(),
      'show_channel_game_notices': showChannelGameNotices,
      'channel_game_notice_overrides': channelGameNoticeOverrides,
      'map_show_discovery_contacts': mapShowDiscoveryContacts,
      'tcp_server_address': tcpServerAddress,
      'tcp_server_port': tcpServerPort,
      'tcp_server_wifi_ssid': tcpServerWifiSsid,
      'tcp_connection_bookmarks': tcpConnectionBookmarks
          .map((bookmark) => bookmark.toJson())
          .toList(),
      'jump_to_oldest_unread': jumpToOldestUnread,
      'load_link_images': loadLinkImages,
      'show_link_images_by_default': showLinkImagesByDefault,
      'public_ipfs_gateway': publicIpfsGateway,
      'upload_ipfs_gateway': uploadIpfsGateway,
      'upload_ipfs_endpoint': uploadIpfsEndpoint,
      'upload_ipfs_api_key': uploadIpfsApiKey,
      'image_messages_enabled': imageMessagesEnabled,
      'network_map_upload_enabled': networkMapUploadEnabled,
      'network_map_prompt_shown': networkMapPromptShown,
      'evict_discovered_contacts_enabled': evictDiscoveredContactsEnabled,
      'image_process_automatically': imageProcessAutomatically,
      'image_codec_enabled': imageCodecEnabled,
      'image_codec_selected_model_id': imageCodecSelectedModelId,
      'image_codec_model_source_url': imageCodecModelSourceUrl,
      'image_codec_rate_point': imageCodecRatePoint,
      'image_codec_downloaded_models': imageCodecDownloadedModels
          .map((model) => model.toJson())
          .toList(),
      'translation_enabled': translationEnabled,
      'auto_translate_incoming_messages': autoTranslateIncomingMessages,
      'translation_target_language_code': translationTargetLanguageCode,
      'composer_translation_enabled': composerTranslationEnabled,
      'translation_model_source_url': translationModelSourceUrl,
      'translation_selected_model_id': translationSelectedModelId,
      'translation_downloaded_models': translationDownloadedModels
          .map((model) => model.toJson())
          .toList(),
      'mcmp_text_limit': mcmpTextLimit,
      'channel_maxbytes_outgoing': channelMaxbytesOutgoing,
      'quick_answers': quickAnswers.map((answer) => answer.toJson()).toList(),
      'copy_msg_path_template': copyMsgPathTemplate,
      'copy_msg_path_final_template': copyMsgPathFinalTemplate,
      'channels_send_as_binary': channelsSendAsBinary,
      'sending_delay_for_cancellation_seconds':
          sendingDelayForCancellationSeconds,
      'do_not_filter_messages_on_channels': doNotFilterMessagesOnChannels,
      'cyr2lat_profiles': cyr2latProfiles
          .map((profile) => profile.toJson())
          .toList(),
      'selected_cyr2lat_profile_id': selectedCyr2latProfileId,
    };
  }

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    UnitSystem parseUnitSystem(dynamic value) {
      if (value is String && value.toLowerCase() == 'imperial') {
        return UnitSystem.imperial;
      }
      return UnitSystem.metric;
    }

    SharedMessageHistoryMode parseSharedMessageHistoryMode(dynamic value) {
      if (value is String) {
        switch (value.toLowerCase()) {
          case 'channels':
            return SharedMessageHistoryMode.channels;
          case 'contacts':
            return SharedMessageHistoryMode.contacts;
          case 'all':
            return SharedMessageHistoryMode.all;
        }
      }
      return SharedMessageHistoryMode.disabled;
    }

    double? parseDouble(dynamic value) {
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value.replaceAll(',', '.'));
      return null;
    }

    return AppSettings(
      clearPathOnMaxRetry: json['clear_path_on_max_retry'] as bool? ?? true,
      mapShowRepeaters: json['map_show_repeaters'] as bool? ?? true,
      mapShowChatNodes: json['map_show_chat_nodes'] as bool? ?? true,
      mapShowOtherNodes: json['map_show_other_nodes'] as bool? ?? true,
      mapShowOnlineLinks: json['map_show_online_links'] as bool? ?? true,
      pathTraceHighTimeoutEnabled:
          json['path_trace_high_timeout_enabled'] as bool? ?? false,
      mapShowOverlaps: json['map_show_overlaps'] as bool? ?? false,
      mapTimeFilterHours:
          (json['map_time_filter_hours'] as num?)?.toDouble() ?? 168,
      mapKeyPrefixEnabled: json['map_key_prefix_enabled'] as bool? ?? false,
      mapKeyPrefix: json['map_key_prefix'] as String? ?? '',
      mapShowMarkers: json['map_show_markers'] as bool? ?? true,
      mapShowGuessedLocations:
          json['map_show_guessed_locations'] as bool? ?? true,
      mapClusterNodes: json['map_cluster_nodes'] as bool? ?? true,
      enableMessageTracing: json['enable_message_tracing'] as bool? ?? true,
      enableTimeSeconds: json['enable_time_seconds'] as bool? ?? true,
      showKeyboardHidingButton:
          json['show_keyboard_hiding_button'] as bool? ?? true,
      canvasActive: json['canvas_active'] as bool? ?? true,
      canvasShowLockButton: json['canvas_show_lock_button'] as bool? ?? true,
      showHops: json['show_hops'] as bool? ?? true,
      hideChannelIndexIndicator:
          json['hide_channel_index_indicator'] as bool? ?? true,
      showChannelPreviewSender:
          json['show_channel_preview_sender'] as bool? ?? true,
      checkGitHubUpdates: json['check_github_updates'] as bool? ?? true,
      hideChannelMuteButton:
          json['hide_channel_mute_button'] as bool? ?? true,
      hideRadioStatsButton: json['hide_radio_stats_button'] as bool? ?? true,
      powerSaving: PowerSavingSettings.fromJson(json['power_saving']),
      snrIndicatorAllRepActivity:
          json['snr_indicator_all_rep_activity'] as bool? ?? true,
      hideMapZoomControls: json['hide_map_zoom_controls'] as bool? ?? false,
      alwaysRequestMapLocation:
          json['always_request_map_location'] as bool? ?? true,
      showMcoImageResolution:
          json['show_mco_image_resolution'] as bool? ?? false,
      showMcoImageFormat: json['show_mco_image_format'] as bool? ?? true,
      showMcoImageAlgorithm: json['show_mco_image_algorithm'] as bool? ?? true,
      showMcoImageBytes: json['show_mco_image_bytes'] as bool? ?? true,
      showMcoImagePackReplacements:
          json['show_mco_image_pack_replacements'] as bool? ?? true,
      mcoImageReplacementsScale:
          (json['mco_image_replacements_scale'] as num?)?.toDouble() ?? 1.0,
      mcoImageReplacementsLottieScalePercent:
          ((json['mco_image_replacements_lottie_scale_percent'] as num?)
                      ?.toInt() ??
                  50)
              .clamp(10, 100)
              .toInt(),
      senderNameScalePercent:
          ((json['sender_name_scale_percent'] as num?)?.toInt() ?? 100)
              .clamp(25, 400).toInt(),
      mcoImageScaleNearestNeighbor:
          json['mco_image_scale_nearest_neighbor'] as bool? ?? true,
      mcoImageReplacementsSharpness:
          (json['mco_image_replacements_sharpness'] as num?)?.toInt() ?? 0,
      uiScale: (json['ui_scale'] as num?)?.toDouble() ?? 1.0,
      quickActions: QuickActionsSettings.fromJson(json['quick_actions']),
      quickActionsHeader: QuickActionsHeaderSettings.fromJson(json['quick_actions_header']),
      showQuickActionsInMainHeader: json['quick_actions_in_main_header'] != false,
      showQuickActionsInChannelHeader: json['quick_actions_in_channel_header'] != false,
      showQuickActionsInContactHeader: json['quick_actions_in_contact_header'] != false,
      uiScaleApplyToIcons: json['ui_scale_apply_to_icons'] as bool? ?? true,
      showCompressionRatio: json['show_compression_ratio'] as bool? ?? true,
      compressionRatioWithSenderName:
          json['compression_ratio_with_sender_name'] as bool? ?? false,
      monochromeSenderNames:
          json['monochrome_sender_names'] as bool? ?? false,
      showMessageRegion: json['show_message_region'] as bool? ?? true,
      channelsUnreadSorting: json['channels_unread_sorting'] as bool? ?? true,
      incomingQuoteAsMentions:
          json['incoming_quote_as_mentions'] as bool? ?? true,
      exactQuote: json['exact_quote'] as bool? ?? true,
      exactQuoteLatest: json['exact_quote_latest'] as bool? ?? true,
      exactQuoteLimit: normalizeExactQuoteLimit(json['exact_quote_limit']),
      showLastHopSignal: json['show_last_hop_signal'] as bool? ?? true,
      recoverLongPacketEchoes:
          json['recover_long_packet_echoes'] as bool? ?? true,
      directEchoRecovery: json['direct_echo_recovery'] as bool? ?? false,
      suppressPhantomChannels: json['suppress_phantom_channels'] as bool? ?? true,
      nodeIdentityImportPromptEnabled: json['node_identity_import_prompt_enabled'] as bool? ?? true,
      directEchoRecoveryPromptHandled:
          json['direct_echo_recovery_prompt_handled'] as bool? ?? false,
      simplifiedMentions: json['simplified_mentions'] as bool? ?? false,
      sharedMessageHistoryMode: parseSharedMessageHistoryMode(
        json['shared_message_history_mode'],
      ),
      channelHistoryDeduplicationEnabled: json['channel_history_deduplication_enabled'] == true,
      channelRoutingEnabled: json['channel_routing_enabled'] as bool? ?? true,
      noRetransmissionWarningSeconds: json['no_retransmission_warning_seconds'],
      backgroundTcpEnabled: json['background_tcp_enabled'] as bool? ?? true,
      roomServerShowNotemptyOnChatscreen:
          json['room_server_show_notempty_on_chatscreen'] as bool? ?? false,
      roomServerShowNotemptyContactsOnChatscreen:
          json['room_server_show_notempty_contacts_on_chatscreen'] as bool? ??
          false,
      roomServerDisableRoomAndContactsSorting:
          json['room_server_disable_room_and_contacts_sorting'] as bool? ??
          false,
      mapCacheBounds: (json['map_cache_bounds'] as Map?)?.map(
        (key, value) => MapEntry(key.toString(), (value as num).toDouble()),
      ),
      mapCacheMinZoom: json['map_cache_min_zoom'] as int? ?? 10,
      mapCacheMaxZoom: json['map_cache_max_zoom'] as int? ?? 15,
      mapRasterSourceId: json['map_raster_source_id'] as String? ?? 'osm_auto',
      mapTileEndpointId: json['map_tile_endpoint_id'] as String? ?? 'standard',
      mapTileApiKey: json['map_tile_api_key'] as String?,
      mapYandexApiKey: json['map_yandex_api_key'] as String?,
      mapYandexSigningSecret: json['map_yandex_signing_secret'] as String?,
      mapYandexTileScale: normalizeMapYandexTileScale(
        json['map_yandex_tile_scale'],
      ),
      notificationsEnabled: json['notifications_enabled'] as bool? ?? true,
      lowBatteryAlerts: LowBatteryAlertSettings.fromJson(json['low_battery_alerts']),
      notifyOnNewMessage: json['notify_on_new_message'] as bool? ?? true,
      notifyOnNewChannelMessage:
          json['notify_on_new_channel_message'] as bool? ?? true,
      notifyOnNewAdvert: json['notify_on_new_advert'] as bool? ?? false,
      autoSendZeroHopAdvertOnGpsUpdate:
          json['auto_send_zero_hop_advert_on_gps_update'] as bool? ?? false,
      gpsIntervalSeconds:
          (json['gps_interval_seconds'] as num?)?.toInt() ?? 900,
      autoRouteRotationEnabled:
          json['auto_route_rotation_enabled'] as bool? ?? false,
      experimentalRouteRanking: json['experimental_route_ranking'] == true,
      maxRouteWeight:
          (json['max_route_weight'] as num?)?.toDouble() ?? defaultMaxRouteWeight,
      initialRouteWeight:
          (json['initial_route_weight'] as num?)?.toDouble() ??
          defaultInitialRouteWeight,
      routeWeightSuccessIncrement:
          (json['route_weight_success_increment'] as num?)?.toDouble() ??
          defaultRouteWeightSuccessIncrement,
      routeWeightFailureDecrement:
          (json['route_weight_failure_decrement'] as num?)?.toDouble() ??
          defaultRouteWeightFailureDecrement,
      maxMessageRetries:
          json['max_message_retries'] as int? ?? defaultMaxMessageRetries,
      channelResendTimeoutSeconds: json['channel_resend_timeout_seconds'],
      channelMinHopsEnabled: json['channel_min_hops_enabled'] as bool? ?? false,
      adaptiveTxPower: AdaptiveTxPowerSettings.fromJson(json['adaptive_tx_power']),
      channelMinHops: json['channel_min_hops'] as int? ?? 2,
      channelMinHopsRetries: json['channel_min_hops_retries'] as int? ?? 1,
      automaticDirectFloodRetries: normalizeAutomaticDirectFloodRetries(
        json['automatic_direct_flood_retries'] as int? ?? 0,
      ),
      channelMinHopsDelaySeconds:
          json['channel_min_hops_delay_seconds'] as int? ?? 30,
      channelMinHopsCountRepeaters:
          json['channel_min_hops_count_repeaters'] as bool? ?? false,
      // Preserve the old shared target when importing settings predating the split.
      channelMinHopsRepeaterCount:
          (json['channel_min_hops_repeater_count'] as int? ??
                  json['channel_min_hops'] as int? ??
                  2)
              .clamp(2, 10)
              .toInt(),
      regionOnHopsLine: json['region_on_hops_line'] as bool? ?? false,
      themeMode: json['theme_mode'] as String? ?? 'system',
      customThemes: CustomTheme.readSavedThemes(json['custom_themes']),
      activeThemeId: json['active_theme_id'] is String
          ? json['active_theme_id'] as String
          : null,
      holidayAutoSwitch: json['holiday_auto_switch'] == true,
      holidayAnimationsEnabled: json['holiday_animations_enabled'] == true,
      holidayThemeDismissed: json['holiday_theme_dismissed'] is String
          ? json['holiday_theme_dismissed'] as String
          : null,
      languageOverride: json['language_override'] as String?,
      appDebugLogEnabled: json['app_debug_log_enabled'] as bool? ?? false,
      batteryChemistryByDeviceId:
          (json['battery_chemistry_by_device_id'] as Map?)?.map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          ) ??
          {},
      batteryChemistryByRepeaterId:
          (json['battery_chemistry_by_repeater_id'] as Map?)?.map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          ) ??
          {},
      batteryCustomMinVoltsByDeviceId:
          (json['battery_custom_min_volts_by_device_id'] as Map?)?.map(
            (key, value) => MapEntry(key.toString(), parseDouble(value) ?? 0.0),
          ) ??
          {},
      batteryCustomMaxVoltsByDeviceId:
          (json['battery_custom_max_volts_by_device_id'] as Map?)?.map(
            (key, value) => MapEntry(key.toString(), parseDouble(value) ?? 0.0),
          ) ??
          {},
      unitSystem: parseUnitSystem(json['unit_system']),
      telemetryPressureUnit: TelemetryPressureUnit.fromJson(json['telemetry_pressure_unit']),
      silencedChannels: (json['silenced_channels'] as List?)?.map((e) => e.toString()).toSet() ?? {},
      mutedChannels:
          ((json['muted_channels'] as List?)
              ?.map((e) => e.toString())
              .toSet()) ??
          {},
      showChannelGameNotices:
          json['show_channel_game_notices'] as bool? ?? true,
      channelGameNoticeOverrides:
          (json['channel_game_notice_overrides'] as Map?)?.map(
            (key, value) => MapEntry(key.toString(), value == true),
          ) ??
          {},
      mapShowDiscoveryContacts:
          json['map_show_discovery_contacts'] as bool? ?? true,
      tcpServerAddress: json['tcp_server_address'] as String? ?? '',
      tcpServerPort: json['tcp_server_port'] as int? ?? 0,
      tcpServerWifiSsid: json['tcp_server_wifi_ssid'] as String? ?? '',
      tcpConnectionBookmarks:
          (json['tcp_connection_bookmarks'] as List<dynamic>?)
              ?.map(
                (entry) => TcpConnectionBookmark.fromJson(
                  Map<String, dynamic>.from(entry as Map),
                ),
              )
              .where(
                (bookmark) => bookmark.host.isNotEmpty && bookmark.port > 0,
              )
              .toList() ??
          const [],
      jumpToOldestUnread: json['jump_to_oldest_unread'] as bool? ?? true,
      loadLinkImages: json['load_link_images'] as bool? ?? false,
      showLinkImagesByDefault: json['show_link_images_by_default'] as bool? ?? false,
      publicIpfsGateway: json['public_ipfs_gateway'] as String? ?? defaultPublicIpfsGateway,
      uploadIpfsGateway: json['upload_ipfs_gateway'] as String? ?? '',
      uploadIpfsEndpoint: json['upload_ipfs_endpoint'] as String? ?? '',
      uploadIpfsApiKey: json['upload_ipfs_api_key'] as String? ?? '',
      imageMessagesEnabled: json['image_messages_enabled'] as bool? ?? false,
      networkMapUploadEnabled:
          json['network_map_upload_enabled'] as bool? ?? false,
      networkMapPromptShown: json['network_map_prompt_shown'] as bool? ?? false,
      evictDiscoveredContactsEnabled:
          json['evict_discovered_contacts_enabled'] as bool? ?? false,
      imageProcessAutomatically:
          json['image_process_automatically'] as bool? ?? false,
      imageCodecEnabled: json['image_codec_enabled'] as bool? ?? false,
      imageCodecSelectedModelId:
          json['image_codec_selected_model_id'] as String?,
      imageCodecModelSourceUrl: json['image_codec_model_source_url'] as String?,
      imageCodecRatePoint: json['image_codec_rate_point'] as int? ?? 4,
      imageCodecDownloadedModels:
          (json['image_codec_downloaded_models'] as List<dynamic>?)
              ?.map(
                (entry) => ImageCodecModelRecord.fromJson(
                  Map<String, dynamic>.from(entry as Map),
                ),
              )
              .toList() ??
          const [],
      translationEnabled: json['translation_enabled'] as bool? ?? false,
      autoTranslateIncomingMessages:
          json['auto_translate_incoming_messages'] as bool? ?? true,
      translationTargetLanguageCode:
          json['translation_target_language_code'] as String?,
      composerTranslationEnabled:
          json['composer_translation_enabled'] as bool? ?? false,
      translationModelSourceUrl:
          json['translation_model_source_url'] as String?,
      translationSelectedModelId:
          json['translation_selected_model_id'] as String?,
      translationDownloadedModels:
          (json['translation_downloaded_models'] as List<dynamic>?)
              ?.map(
                (entry) => TranslationModelRecord.fromJson(
                  Map<String, dynamic>.from(entry as Map),
                ),
              )
              .toList() ??
          const [],
      mcmpTextLimit: json['mcmp_text_limit'],
      channelMaxbytesOutgoing: json['channel_maxbytes_outgoing'],
      quickAnswers: normalizeQuickAnswers(json['quick_answers']),
      copyMsgPathTemplate: json['copy_msg_path_template'] as String?,
      copyMsgPathFinalTemplate: json['copy_msg_path_final_template'] as String?,
      channelsSendAsBinary: json['channels_send_as_binary'] as bool? ?? true,
      sendingDelayForCancellationSeconds:
          json['sending_delay_for_cancellation_seconds'],
      doNotFilterMessagesOnChannels:
          json['do_not_filter_messages_on_channels'] as String? ??
          defaultDoNotFilterMessagesOnChannels,
      cyr2latProfiles:
          (json['cyr2lat_profiles'] as List<dynamic>?)
              ?.map(
                (entry) => Cyr2LatProfile.fromJson(
                  Map<String, dynamic>.from(entry as Map),
                ),
              )
              .toList() ??
          // Backward compatibility: if old cyr2lat_char_map exists, create a profile from it
          (json['cyr2lat_char_map'] != null
              ? [
                  Cyr2LatProfile(
                    id: 'migrated',
                    name: 'Migrated Profile',
                    charMap:
                        (json['cyr2lat_char_map'] as Map?)?.map(
                          (key, value) =>
                              MapEntry(key.toString(), value.toString()),
                        ) ??
                        Cyr2Lat.defaultCharMap,
                  ),
                ]
              : standardCyr2LatProfiles),
      selectedCyr2latProfileId:
          json['selected_cyr2lat_profile_id'] as String? ??
          (json['cyr2lat_char_map'] != null ? 'migrated' : 'default'),
    );
  }

  AppSettings copyWith({
    bool? clearPathOnMaxRetry,
    bool? mapShowRepeaters,
    bool? mapShowChatNodes,
    bool? mapShowOtherNodes,
    bool? mapShowOnlineLinks,
    bool? pathTraceHighTimeoutEnabled,
    bool? mapShowOverlaps,
    double? mapTimeFilterHours,
    bool? mapKeyPrefixEnabled,
    String? mapKeyPrefix,
    bool? mapShowMarkers,
    bool? mapShowGuessedLocations,
    bool? mapClusterNodes,
    bool? enableMessageTracing,
    bool? enableTimeSeconds,
    bool? showKeyboardHidingButton,
    bool? canvasActive,
    bool? canvasShowLockButton,
    bool? showHops,
    bool? hideChannelIndexIndicator,
    bool? showChannelPreviewSender,
    bool? checkGitHubUpdates,
    bool? hideChannelMuteButton,
    bool? hideRadioStatsButton,
    PowerSavingSettings? powerSaving,
    bool? snrIndicatorAllRepActivity,
    bool? hideMapZoomControls,
    bool? alwaysRequestMapLocation,
    bool? showMcoImageResolution,
    bool? showMcoImageFormat,
    bool? showMcoImageAlgorithm,
    bool? showMcoImageBytes,
    bool? showMcoImagePackReplacements,
    double? mcoImageReplacementsScale,
    int? mcoImageReplacementsLottieScalePercent,
    int? senderNameScalePercent,
    bool? mcoImageScaleNearestNeighbor,
    int? mcoImageReplacementsSharpness,
    double? uiScale,
    QuickActionsSettings? quickActions,
    QuickActionsHeaderSettings? quickActionsHeader,
    bool? showQuickActionsInMainHeader,
    bool? showQuickActionsInChannelHeader,
    bool? showQuickActionsInContactHeader,
    bool? uiScaleApplyToIcons,
    bool? showCompressionRatio,
    bool? compressionRatioWithSenderName,
    bool? monochromeSenderNames,
    bool? showMessageRegion,
    bool? channelsUnreadSorting,
    bool? incomingQuoteAsMentions,
    bool? exactQuote,
    bool? exactQuoteLatest,
    int? exactQuoteLimit,
    bool? showLastHopSignal,
    bool? recoverLongPacketEchoes,
    bool? directEchoRecovery,
    bool? suppressPhantomChannels,
    bool? nodeIdentityImportPromptEnabled,
    bool? directEchoRecoveryPromptHandled,
    bool? simplifiedMentions,
    SharedMessageHistoryMode? sharedMessageHistoryMode,
    bool? channelHistoryDeduplicationEnabled,
    bool? channelRoutingEnabled,
    int? noRetransmissionWarningSeconds,
    bool? backgroundTcpEnabled,
    bool? roomServerShowNotemptyOnChatscreen,
    bool? roomServerShowNotemptyContactsOnChatscreen,
    bool? roomServerDisableRoomAndContactsSorting,
    Object? mapCacheBounds = _unset,
    int? mapCacheMinZoom,
    int? mapCacheMaxZoom,
    String? mapRasterSourceId,
    String? mapTileEndpointId,
    Object? mapTileApiKey = _unset,
    Object? mapYandexApiKey = _unset,
    Object? mapYandexSigningSecret = _unset,
    double? mapYandexTileScale,
    bool? notificationsEnabled,
    LowBatteryAlertSettings? lowBatteryAlerts,
    bool? notifyOnNewMessage,
    bool? notifyOnNewChannelMessage,
    bool? notifyOnNewAdvert,
    bool? autoSendZeroHopAdvertOnGpsUpdate,
    int? gpsIntervalSeconds,
    bool? autoRouteRotationEnabled,
    bool? experimentalRouteRanking,
    double? maxRouteWeight,
    double? initialRouteWeight,
    double? routeWeightSuccessIncrement,
    double? routeWeightFailureDecrement,
    int? maxMessageRetries,
    int? channelResendTimeoutSeconds,
    bool? channelMinHopsEnabled,
    AdaptiveTxPowerSettings? adaptiveTxPower,
    int? channelMinHops,
    int? channelMinHopsRetries,
    int? automaticDirectFloodRetries,
    int? channelMinHopsDelaySeconds,
    bool? channelMinHopsCountRepeaters,
    int? channelMinHopsRepeaterCount,
    bool? regionOnHopsLine,
    String? themeMode,
    List<CustomTheme>? customThemes,
    Object? activeThemeId = _unset,
    bool? holidayAutoSwitch,
    bool? holidayAnimationsEnabled,
    Object? holidayThemeDismissed = _unset,
    Object? languageOverride = _unset,
    bool? appDebugLogEnabled,
    Map<String, String>? batteryChemistryByDeviceId,
    Map<String, String>? batteryChemistryByRepeaterId,
    Map<String, double>? batteryCustomMinVoltsByDeviceId,
    Map<String, double>? batteryCustomMaxVoltsByDeviceId,
    UnitSystem? unitSystem,
    TelemetryPressureUnit? telemetryPressureUnit,
    Set<String>? mutedChannels,
    Set<String>? silencedChannels,
    bool? showChannelGameNotices,
    Map<String, bool>? channelGameNoticeOverrides,
    bool? mapShowDiscoveryContacts,
    String? tcpServerAddress,
    int? tcpServerPort,
    String? tcpServerWifiSsid,
    List<TcpConnectionBookmark>? tcpConnectionBookmarks,
    bool? jumpToOldestUnread,
    bool? loadLinkImages,
    bool? showLinkImagesByDefault,
    String? publicIpfsGateway,
    String? uploadIpfsGateway,
    String? uploadIpfsEndpoint,
    String? uploadIpfsApiKey,
    bool? imageMessagesEnabled,
    bool? networkMapUploadEnabled,
    bool? networkMapPromptShown,
    bool? evictDiscoveredContactsEnabled,
    bool? imageProcessAutomatically,
    bool? imageCodecEnabled,
    Object? imageCodecSelectedModelId = _unset,
    Object? imageCodecModelSourceUrl = _unset,
    int? imageCodecRatePoint,
    List<ImageCodecModelRecord>? imageCodecDownloadedModels,
    bool? translationEnabled,
    bool? autoTranslateIncomingMessages,
    Object? translationTargetLanguageCode = _unset,
    bool? composerTranslationEnabled,
    Object? translationModelSourceUrl = _unset,
    Object? translationSelectedModelId = _unset,
    List<TranslationModelRecord>? translationDownloadedModels,
    int? mcmpTextLimit,
    int? channelMaxbytesOutgoing,
    List<QuickAnswer>? quickAnswers,
    String? copyMsgPathTemplate,
    String? copyMsgPathFinalTemplate,
    bool? channelsSendAsBinary,
    int? sendingDelayForCancellationSeconds,
    String? doNotFilterMessagesOnChannels,
    List<Cyr2LatProfile>? cyr2latProfiles,
    String? selectedCyr2latProfileId,
  }) {
    return AppSettings(
      clearPathOnMaxRetry: clearPathOnMaxRetry ?? this.clearPathOnMaxRetry,
      mapShowRepeaters: mapShowRepeaters ?? this.mapShowRepeaters,
      mapShowChatNodes: mapShowChatNodes ?? this.mapShowChatNodes,
      mapShowOtherNodes: mapShowOtherNodes ?? this.mapShowOtherNodes,
      mapShowOnlineLinks: mapShowOnlineLinks ?? this.mapShowOnlineLinks,
      pathTraceHighTimeoutEnabled:
          pathTraceHighTimeoutEnabled ?? this.pathTraceHighTimeoutEnabled,
      mapShowOverlaps: mapShowOverlaps ?? this.mapShowOverlaps,
      mapTimeFilterHours: mapTimeFilterHours ?? this.mapTimeFilterHours,
      mapKeyPrefixEnabled: mapKeyPrefixEnabled ?? this.mapKeyPrefixEnabled,
      mapKeyPrefix: mapKeyPrefix ?? this.mapKeyPrefix,
      mapShowMarkers: mapShowMarkers ?? this.mapShowMarkers,
      mapShowGuessedLocations:
          mapShowGuessedLocations ?? this.mapShowGuessedLocations,
      mapClusterNodes: mapClusterNodes ?? this.mapClusterNodes,
      enableMessageTracing: enableMessageTracing ?? this.enableMessageTracing,
      enableTimeSeconds: enableTimeSeconds ?? this.enableTimeSeconds,
      showKeyboardHidingButton:
          showKeyboardHidingButton ?? this.showKeyboardHidingButton,
      canvasActive: canvasActive ?? this.canvasActive,
      canvasShowLockButton: canvasShowLockButton ?? this.canvasShowLockButton,
      showHops: showHops ?? this.showHops,
      hideChannelIndexIndicator:
          hideChannelIndexIndicator ?? this.hideChannelIndexIndicator,
      showChannelPreviewSender:
          showChannelPreviewSender ?? this.showChannelPreviewSender,
      checkGitHubUpdates: checkGitHubUpdates ?? this.checkGitHubUpdates,
      hideChannelMuteButton:
          hideChannelMuteButton ?? this.hideChannelMuteButton,
      hideRadioStatsButton: hideRadioStatsButton ?? this.hideRadioStatsButton,
      powerSaving: powerSaving ?? this.powerSaving,
      snrIndicatorAllRepActivity:
          snrIndicatorAllRepActivity ?? this.snrIndicatorAllRepActivity,
      hideMapZoomControls: hideMapZoomControls ?? this.hideMapZoomControls,
      alwaysRequestMapLocation:
          alwaysRequestMapLocation ?? this.alwaysRequestMapLocation,
      showMcoImageResolution:
          showMcoImageResolution ?? this.showMcoImageResolution,
      showMcoImageFormat: showMcoImageFormat ?? this.showMcoImageFormat,
      showMcoImageAlgorithm:
          showMcoImageAlgorithm ?? this.showMcoImageAlgorithm,
      showMcoImageBytes: showMcoImageBytes ?? this.showMcoImageBytes,
      showMcoImagePackReplacements:
          showMcoImagePackReplacements ?? this.showMcoImagePackReplacements,
      mcoImageReplacementsScale:
          mcoImageReplacementsScale ?? this.mcoImageReplacementsScale,
      mcoImageReplacementsLottieScalePercent:
          mcoImageReplacementsLottieScalePercent ??
          this.mcoImageReplacementsLottieScalePercent,
      senderNameScalePercent:
          senderNameScalePercent ?? this.senderNameScalePercent,
      mcoImageScaleNearestNeighbor:
          mcoImageScaleNearestNeighbor ?? this.mcoImageScaleNearestNeighbor,
      mcoImageReplacementsSharpness:
          mcoImageReplacementsSharpness ?? this.mcoImageReplacementsSharpness,
      uiScale: uiScale ?? this.uiScale,
      quickActions: quickActions ?? this.quickActions,
      quickActionsHeader: quickActionsHeader ?? this.quickActionsHeader,
      showQuickActionsInMainHeader:
          showQuickActionsInMainHeader ?? this.showQuickActionsInMainHeader,
      showQuickActionsInChannelHeader:
          showQuickActionsInChannelHeader ?? this.showQuickActionsInChannelHeader,
      showQuickActionsInContactHeader:
          showQuickActionsInContactHeader ?? this.showQuickActionsInContactHeader,
      uiScaleApplyToIcons: uiScaleApplyToIcons ?? this.uiScaleApplyToIcons,
      showCompressionRatio: showCompressionRatio ?? this.showCompressionRatio,
      compressionRatioWithSenderName:
          compressionRatioWithSenderName ?? this.compressionRatioWithSenderName,
      monochromeSenderNames:
          monochromeSenderNames ?? this.monochromeSenderNames,
      showMessageRegion: showMessageRegion ?? this.showMessageRegion,
      channelsUnreadSorting:
          channelsUnreadSorting ?? this.channelsUnreadSorting,
      incomingQuoteAsMentions:
          incomingQuoteAsMentions ?? this.incomingQuoteAsMentions,
      exactQuote: exactQuote ?? this.exactQuote,
      exactQuoteLatest: exactQuoteLatest ?? this.exactQuoteLatest,
      exactQuoteLimit: exactQuoteLimit ?? this.exactQuoteLimit,
      showLastHopSignal: showLastHopSignal ?? this.showLastHopSignal,
      recoverLongPacketEchoes:
          recoverLongPacketEchoes ?? this.recoverLongPacketEchoes,
      directEchoRecovery: directEchoRecovery ?? this.directEchoRecovery,
      suppressPhantomChannels:
          suppressPhantomChannels ?? this.suppressPhantomChannels,
      nodeIdentityImportPromptEnabled:
          nodeIdentityImportPromptEnabled ?? this.nodeIdentityImportPromptEnabled,
      directEchoRecoveryPromptHandled:
          directEchoRecoveryPromptHandled ??
          this.directEchoRecoveryPromptHandled,
      simplifiedMentions: simplifiedMentions ?? this.simplifiedMentions,
      sharedMessageHistoryMode:
          sharedMessageHistoryMode ?? this.sharedMessageHistoryMode,
      channelHistoryDeduplicationEnabled:
          (sharedMessageHistoryMode ?? this.sharedMessageHistoryMode).includesChannels &&
          (channelHistoryDeduplicationEnabled ?? this.channelHistoryDeduplicationEnabled),
      channelRoutingEnabled: channelRoutingEnabled ?? this.channelRoutingEnabled,
      noRetransmissionWarningSeconds:
          noRetransmissionWarningSeconds ?? this.noRetransmissionWarningSeconds,
      backgroundTcpEnabled: backgroundTcpEnabled ?? this.backgroundTcpEnabled,
      roomServerShowNotemptyOnChatscreen:
          roomServerShowNotemptyOnChatscreen ??
          this.roomServerShowNotemptyOnChatscreen,
      roomServerShowNotemptyContactsOnChatscreen:
          roomServerShowNotemptyContactsOnChatscreen ??
          this.roomServerShowNotemptyContactsOnChatscreen,
      roomServerDisableRoomAndContactsSorting:
          roomServerDisableRoomAndContactsSorting ??
          this.roomServerDisableRoomAndContactsSorting,
      mapCacheBounds: mapCacheBounds == _unset
          ? this.mapCacheBounds
          : mapCacheBounds as Map<String, double>?,
      mapCacheMinZoom: mapCacheMinZoom ?? this.mapCacheMinZoom,
      mapCacheMaxZoom: mapCacheMaxZoom ?? this.mapCacheMaxZoom,
      mapRasterSourceId: mapRasterSourceId ?? this.mapRasterSourceId,
      mapTileEndpointId: mapTileEndpointId ?? this.mapTileEndpointId,
      mapYandexApiKey: mapYandexApiKey == _unset
          ? this.mapYandexApiKey
          : mapYandexApiKey as String?,
      mapYandexSigningSecret: mapYandexSigningSecret == _unset
          ? this.mapYandexSigningSecret
          : mapYandexSigningSecret as String?,
      mapYandexTileScale: mapYandexTileScale ?? this.mapYandexTileScale,
      mapTileApiKey: mapTileApiKey == _unset
          ? this.mapTileApiKey
          : mapTileApiKey as String?,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      lowBatteryAlerts: lowBatteryAlerts ?? this.lowBatteryAlerts,
      notifyOnNewMessage: notifyOnNewMessage ?? this.notifyOnNewMessage,
      notifyOnNewChannelMessage:
          notifyOnNewChannelMessage ?? this.notifyOnNewChannelMessage,
      notifyOnNewAdvert: notifyOnNewAdvert ?? this.notifyOnNewAdvert,
      autoSendZeroHopAdvertOnGpsUpdate:
          autoSendZeroHopAdvertOnGpsUpdate ??
          this.autoSendZeroHopAdvertOnGpsUpdate,
      gpsIntervalSeconds: gpsIntervalSeconds ?? this.gpsIntervalSeconds,
      autoRouteRotationEnabled:
          autoRouteRotationEnabled ?? this.autoRouteRotationEnabled,
      experimentalRouteRanking:
          experimentalRouteRanking ?? this.experimentalRouteRanking,
      maxRouteWeight: maxRouteWeight ?? this.maxRouteWeight,
      initialRouteWeight: initialRouteWeight ?? this.initialRouteWeight,
      routeWeightSuccessIncrement:
          routeWeightSuccessIncrement ?? this.routeWeightSuccessIncrement,
      routeWeightFailureDecrement:
          routeWeightFailureDecrement ?? this.routeWeightFailureDecrement,
      maxMessageRetries: maxMessageRetries ?? this.maxMessageRetries,
      channelResendTimeoutSeconds:
          channelResendTimeoutSeconds ?? this.channelResendTimeoutSeconds,
      channelMinHopsEnabled:
          channelMinHopsEnabled ?? this.channelMinHopsEnabled,
      adaptiveTxPower: adaptiveTxPower ?? this.adaptiveTxPower,
      channelMinHops: channelMinHops ?? this.channelMinHops,
      channelMinHopsRetries:
          channelMinHopsRetries ?? this.channelMinHopsRetries,
      automaticDirectFloodRetries:
          automaticDirectFloodRetries ?? this.automaticDirectFloodRetries,
      channelMinHopsDelaySeconds:
          channelMinHopsDelaySeconds ?? this.channelMinHopsDelaySeconds,
      channelMinHopsCountRepeaters:
          channelMinHopsCountRepeaters ?? this.channelMinHopsCountRepeaters,
      channelMinHopsRepeaterCount:
          channelMinHopsRepeaterCount ?? this.channelMinHopsRepeaterCount,
      regionOnHopsLine: regionOnHopsLine ?? this.regionOnHopsLine,
      themeMode: themeMode ?? this.themeMode,
      customThemes: customThemes ?? this.customThemes,
      activeThemeId: activeThemeId == _unset
          ? this.activeThemeId
          : activeThemeId as String?,
      holidayAutoSwitch: holidayAutoSwitch ?? this.holidayAutoSwitch,
      holidayAnimationsEnabled:
          holidayAnimationsEnabled ?? this.holidayAnimationsEnabled,
      holidayThemeDismissed: holidayThemeDismissed == _unset
          ? this.holidayThemeDismissed
          : holidayThemeDismissed as String?,
      languageOverride: languageOverride == _unset
          ? this.languageOverride
          : languageOverride as String?,
      appDebugLogEnabled: appDebugLogEnabled ?? this.appDebugLogEnabled,
      batteryChemistryByDeviceId:
          batteryChemistryByDeviceId ?? this.batteryChemistryByDeviceId,
      batteryChemistryByRepeaterId:
          batteryChemistryByRepeaterId ?? this.batteryChemistryByRepeaterId,
      batteryCustomMinVoltsByDeviceId:
          batteryCustomMinVoltsByDeviceId ??
          this.batteryCustomMinVoltsByDeviceId,
      batteryCustomMaxVoltsByDeviceId:
          batteryCustomMaxVoltsByDeviceId ??
          this.batteryCustomMaxVoltsByDeviceId,
      unitSystem: unitSystem ?? this.unitSystem,
      telemetryPressureUnit: telemetryPressureUnit ?? this.telemetryPressureUnit,
      mutedChannels: mutedChannels ?? this.mutedChannels,
      silencedChannels: silencedChannels ?? this.silencedChannels,
      showChannelGameNotices: showChannelGameNotices ?? this.showChannelGameNotices,
      channelGameNoticeOverrides: channelGameNoticeOverrides ?? this.channelGameNoticeOverrides,
      mapShowDiscoveryContacts:
          mapShowDiscoveryContacts ?? this.mapShowDiscoveryContacts,
      tcpServerAddress: tcpServerAddress ?? this.tcpServerAddress,
      tcpServerPort: tcpServerPort ?? this.tcpServerPort,
      tcpServerWifiSsid: tcpServerWifiSsid ?? this.tcpServerWifiSsid,
      tcpConnectionBookmarks:
          tcpConnectionBookmarks ?? this.tcpConnectionBookmarks,
      jumpToOldestUnread: jumpToOldestUnread ?? this.jumpToOldestUnread,
      loadLinkImages: loadLinkImages ?? this.loadLinkImages,
      showLinkImagesByDefault: showLinkImagesByDefault ?? this.showLinkImagesByDefault,
      publicIpfsGateway: publicIpfsGateway ?? this.publicIpfsGateway,
      uploadIpfsGateway: uploadIpfsGateway ?? this.uploadIpfsGateway,
      uploadIpfsEndpoint: uploadIpfsEndpoint ?? this.uploadIpfsEndpoint,
      uploadIpfsApiKey: uploadIpfsApiKey ?? this.uploadIpfsApiKey,
      imageMessagesEnabled: imageMessagesEnabled ?? this.imageMessagesEnabled,
      networkMapUploadEnabled:
          networkMapUploadEnabled ?? this.networkMapUploadEnabled,
      networkMapPromptShown:
          networkMapPromptShown ?? this.networkMapPromptShown,
      evictDiscoveredContactsEnabled:
          evictDiscoveredContactsEnabled ?? this.evictDiscoveredContactsEnabled,
      imageProcessAutomatically:
          imageProcessAutomatically ?? this.imageProcessAutomatically,
      imageCodecEnabled: imageCodecEnabled ?? this.imageCodecEnabled,
      imageCodecSelectedModelId: imageCodecSelectedModelId == _unset
          ? this.imageCodecSelectedModelId
          : imageCodecSelectedModelId as String?,
      imageCodecModelSourceUrl: imageCodecModelSourceUrl == _unset
          ? this.imageCodecModelSourceUrl
          : imageCodecModelSourceUrl as String?,
      imageCodecRatePoint: imageCodecRatePoint ?? this.imageCodecRatePoint,
      imageCodecDownloadedModels:
          imageCodecDownloadedModels ?? this.imageCodecDownloadedModels,
      translationEnabled: translationEnabled ?? this.translationEnabled,
      autoTranslateIncomingMessages:
          autoTranslateIncomingMessages ?? this.autoTranslateIncomingMessages,
      translationTargetLanguageCode: translationTargetLanguageCode == _unset
          ? this.translationTargetLanguageCode
          : translationTargetLanguageCode as String?,
      composerTranslationEnabled:
          composerTranslationEnabled ?? this.composerTranslationEnabled,
      translationModelSourceUrl: translationModelSourceUrl == _unset
          ? this.translationModelSourceUrl
          : translationModelSourceUrl as String?,
      translationSelectedModelId: translationSelectedModelId == _unset
          ? this.translationSelectedModelId
          : translationSelectedModelId as String?,
      translationDownloadedModels:
          translationDownloadedModels ?? this.translationDownloadedModels,
      mcmpTextLimit: mcmpTextLimit ?? this.mcmpTextLimit,
      channelMaxbytesOutgoing:
          channelMaxbytesOutgoing ?? this.channelMaxbytesOutgoing,
      quickAnswers: quickAnswers ?? this.quickAnswers,
      copyMsgPathTemplate: copyMsgPathTemplate ?? this.copyMsgPathTemplate,
      copyMsgPathFinalTemplate:
          copyMsgPathFinalTemplate ?? this.copyMsgPathFinalTemplate,
      channelsSendAsBinary: channelsSendAsBinary ?? this.channelsSendAsBinary,
      sendingDelayForCancellationSeconds:
          sendingDelayForCancellationSeconds ??
          this.sendingDelayForCancellationSeconds,
      doNotFilterMessagesOnChannels:
          doNotFilterMessagesOnChannels ?? this.doNotFilterMessagesOnChannels,
      cyr2latProfiles: cyr2latProfiles ?? this.cyr2latProfiles,
      restoreStandardCyr2LatProfiles: false,
      selectedCyr2latProfileId:
          selectedCyr2latProfileId ?? this.selectedCyr2latProfileId,
    );
  }
}
