import '../models/app_settings.dart';
import '../utils/app_logger.dart';
import 'channel_name_keyed_store.dart';
import 'prefs_manager.dart';

class ChannelSettingsStore with ChannelNameKeyedStore {
  static const String _keyPrefix = 'channel_smaz_';
  static const String _mcmpKeyPrefix = 'channel_mcmp_';
  static const String _mcmpVersionKeyPrefix = 'channel_mcmp_version_';
  static const String _mcmpUseSignKeyPrefix = 'channel_mcmp_use_sign_';
  static const String _mcotxtKeyPrefix = 'channel_mcotxt_';
  static const String _mcotxtPlainWhenSmallerKeyPrefix =
      'channel_mcotxt_plain_when_smaller_';
  static const String _cyr2latKeyPrefix = 'channel_cyr2lat_';
  static const String _sendingDelayKeyPrefix = 'channel_sending_delay_';
  static const String _quickAnswersKeyPrefix = 'channel_quick_answer_ids_';
  static const String _widgetColorKeyPrefix = 'channel_widget_color_';
  static const String _widgetTextColorKeyPrefix = 'channel_widget_text_color_';
  static const String _urlImagesKeyPrefix = 'channel_url_images_';
  static const String _senderNameKeyPrefix = 'channel_sender_name_';

  String publicKeyHex = '';
  set setPublicKeyHex(String value) =>
      publicKeyHex = value.length >= 10 ? value.substring(0, 10) : '';

  String get keyFor => '$_keyPrefix$publicKeyHex';
  String get keyForMcmp => '$_mcmpKeyPrefix$publicKeyHex';
  String get keyForMcmpVersion => '$_mcmpVersionKeyPrefix$publicKeyHex';
  String get keyForMcmpUseSign => '$_mcmpUseSignKeyPrefix$publicKeyHex';
  String get keyForMCOtxt => '$_mcotxtKeyPrefix$publicKeyHex';
  String get keyForMCOtxtPlainWhenSmaller =>
      '$_mcotxtPlainWhenSmallerKeyPrefix$publicKeyHex';
  String get keyForCyr2Lat => '$_cyr2latKeyPrefix$publicKeyHex';
  String get keyForSendingDelay => '$_sendingDelayKeyPrefix$publicKeyHex';
  String get keyForQuickAnswerIds => '$_quickAnswersKeyPrefix$publicKeyHex';
  String get keyForWidgetColor => '$_widgetColorKeyPrefix$publicKeyHex';
  String get keyForWidgetTextColor => '$_widgetTextColorKeyPrefix$publicKeyHex';
  String get keyForUrlImages => '$_urlImagesKeyPrefix$publicKeyHex';
  String get keyForSenderName => '$_senderNameKeyPrefix$publicKeyHex';

  Future<T?> _loadValue<T>({
    required String nameKeyPrefix,
    required int channelIndex,
    required T? Function(String key) read,
    required Future<bool> Function(String key, T value) write,
    List<String> additionalLegacyKeys = const [],
    bool Function(String key)? isExplicitlyCleared,
  }) async {
    if (publicKeyHex.isEmpty) return null;
    final nameKey = channelStorageKey(nameKeyPrefix, channelIndex);
    if (nameKey == null) return null;
    if (isExplicitlyCleared?.call(nameKey) ?? false) return null;
    final current = read(nameKey);
    if (current != null) return current;
    if (allowsLegacyIndexMigration) {
      for (final legacyKey in <String>[
        '$nameKeyPrefix$channelIndex',
        ...additionalLegacyKeys,
      ]) {
        final legacy = read(legacyKey);
        if (legacy == null) continue;
        await write(nameKey, legacy);
        await PrefsManager.instance.remove(legacyKey);
        appLogger.info(
          'Migrated channel setting to name-keyed storage $nameKey',
        );
        return legacy;
      }
    }
    // The channel's other names in this scope, then the same channel on the
    // other nodes: a renamed channel keeps its settings and a node that
    // never set any takes those another node keeps for the channel. Read,
    // not copied, so a change there still reaches here; a value set here
    // wins from then on.
    for (final key in channelInheritedKeys(
      keyPrefix: nameKeyPrefix,
      scope: publicKeyHex,
      channelIndex: channelIndex,
    )) {
      if (isExplicitlyCleared?.call(key) ?? false) return null;
      final inherited = read(key);
      if (inherited != null) return inherited;
    }
    return null;
  }

  Future<void> _saveValue<T>({
    required String nameKeyPrefix,
    required int channelIndex,
    required T? value,
    required Future<bool> Function(String key, T value) write,
  }) async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot save channel setting.');
      return;
    }
    final key = channelStorageKey(nameKeyPrefix, channelIndex);
    if (key == null) {
      appLogger.warn('Channel name is not registered. Cannot save setting.');
      return;
    }
    if (value == null) {
      if (PrefsManager.instance.containsKey(key)) {
        await PrefsManager.instance.remove(key);
      }
    } else {
      await write(key, value);
    }
  }

  Future<bool> loadSmazEnabled(int channelIndex) async =>
      await _loadValue<bool>(
        nameKeyPrefix: keyFor,
        channelIndex: channelIndex,
        read: PrefsManager.instance.getBool,
        write: PrefsManager.instance.setBool,
        additionalLegacyKeys: ['$_keyPrefix$channelIndex'],
      ) ??
      false;

  Future<void> saveSmazEnabled(int channelIndex, bool enabled) =>
      _saveValue<bool>(
        nameKeyPrefix: keyFor,
        channelIndex: channelIndex,
        value: enabled,
        write: PrefsManager.instance.setBool,
      );

  Future<bool> loadMcmpEnabled(int channelIndex) async =>
      await _loadValue<bool>(
        nameKeyPrefix: keyForMcmp,
        channelIndex: channelIndex,
        read: PrefsManager.instance.getBool,
        write: PrefsManager.instance.setBool,
      ) ??
      false;

  Future<void> saveMcmpEnabled(int channelIndex, bool enabled) =>
      _saveValue<bool>(
        nameKeyPrefix: keyForMcmp,
        channelIndex: channelIndex,
        value: enabled,
        write: PrefsManager.instance.setBool,
      );

  /// Default MCMP version for a channel or contact that never had one saved.
  ///
  /// v3 is the current container; v2 is kept only so existing conversations
  /// that were pinned to it keep working. Applies to everything with no stored
  /// value, not only to newly created entries — there is deliberately no
  /// migration, so a channel or contact whose version was never written moves
  /// to v3 on its own. `MeshCoreConnector` repeats this default in its
  /// in-memory getters, for the window before the stored value is read back.
  Future<int> loadMcmpVersion(int channelIndex) async =>
      await _loadValue<int>(
        nameKeyPrefix: keyForMcmpVersion,
        channelIndex: channelIndex,
        read: PrefsManager.instance.getInt,
        write: PrefsManager.instance.setInt,
      ) ??
      3;

  Future<void> saveMcmpVersion(int channelIndex, int version) =>
      _saveValue<int>(
        nameKeyPrefix: keyForMcmpVersion,
        channelIndex: channelIndex,
        value: version,
        write: PrefsManager.instance.setInt,
      );

  /// Whether v3 messages are signed, for a channel or contact that never had
  /// the flag saved.
  ///
  /// Off: the v3 container is taken for its structure — timestamp, precise
  /// reply anchor, compression — while a signature costs 64 body bytes and a
  /// `CMD_SIGN_*` round trip through the node, which firmware without those
  /// commands answers only by timing out. Signing is opted into per
  /// conversation instead. Read only where it can apply: channels, and room
  /// servers; a direct message is authenticated by its own transport.
  Future<bool> loadMcmpUseSign(int channelIndex) async =>
      await _loadValue<bool>(
        nameKeyPrefix: keyForMcmpUseSign,
        channelIndex: channelIndex,
        read: PrefsManager.instance.getBool,
        write: PrefsManager.instance.setBool,
      ) ??
      false;

  Future<void> saveMcmpUseSign(int channelIndex, bool useSign) =>
      _saveValue<bool>(
        nameKeyPrefix: keyForMcmpUseSign,
        channelIndex: channelIndex,
        value: useSign,
        write: PrefsManager.instance.setBool,
      );

  /// The name the channel sends under instead of the node's: null when never
  /// set, which reads through to the owner's other nodes like every setting
  /// here; the empty string for the node's own name set on this node, which
  /// shadows theirs (see channel_sender_name.dart).
  Future<String?> loadSenderName(int channelIndex) => _loadValue<String>(
    nameKeyPrefix: keyForSenderName,
    channelIndex: channelIndex,
    read: PrefsManager.instance.getString,
    write: PrefsManager.instance.setString,
  );

  Future<void> saveSenderName(int channelIndex, String name) =>
      _saveValue<String>(
        nameKeyPrefix: keyForSenderName,
        channelIndex: channelIndex,
        value: name,
        write: PrefsManager.instance.setString,
      );

  Future<bool> loadMCOtxtEnabled(int channelIndex) async =>
      await _loadValue<bool>(
        nameKeyPrefix: keyForMCOtxt,
        channelIndex: channelIndex,
        read: PrefsManager.instance.getBool,
        write: PrefsManager.instance.setBool,
      ) ??
      false;

  Future<void> saveMCOtxtEnabled(int channelIndex, bool enabled) =>
      _saveValue<bool>(
        nameKeyPrefix: keyForMCOtxt,
        channelIndex: channelIndex,
        value: enabled,
        write: PrefsManager.instance.setBool,
      );

  /// Default on: an MCOtxt channel sends a message as plain text whenever
  /// that packet is the smaller of the two.
  Future<bool> loadMCOtxtPlainWhenSmaller(int channelIndex) async =>
      await _loadValue<bool>(
        nameKeyPrefix: keyForMCOtxtPlainWhenSmaller,
        channelIndex: channelIndex,
        read: PrefsManager.instance.getBool,
        write: PrefsManager.instance.setBool,
      ) ??
      true;

  Future<void> saveMCOtxtPlainWhenSmaller(int channelIndex, bool enabled) =>
      _saveValue<bool>(
        nameKeyPrefix: keyForMCOtxtPlainWhenSmaller,
        channelIndex: channelIndex,
        value: enabled,
        write: PrefsManager.instance.setBool,
      );

  Future<bool> loadCyr2LatEnabled(int channelIndex) async =>
      await _loadValue<bool>(
        nameKeyPrefix: keyForCyr2Lat,
        channelIndex: channelIndex,
        read: PrefsManager.instance.getBool,
        write: PrefsManager.instance.setBool,
      ) ??
      false;

  Future<void> saveCyr2LatEnabled(int channelIndex, bool enabled) =>
      _saveValue<bool>(
        nameKeyPrefix: keyForCyr2Lat,
        channelIndex: channelIndex,
        value: enabled,
        write: PrefsManager.instance.setBool,
      );

  Future<bool> loadSendingDelayEnabled(int channelIndex) async =>
      await _loadValue<bool>(
        nameKeyPrefix: keyForSendingDelay,
        channelIndex: channelIndex,
        read: PrefsManager.instance.getBool,
        write: PrefsManager.instance.setBool,
      ) ??
      false;

  Future<void> saveSendingDelayEnabled(int channelIndex, bool enabled) =>
      _saveValue<bool>(
        nameKeyPrefix: keyForSendingDelay,
        channelIndex: channelIndex,
        value: enabled,
        write: PrefsManager.instance.setBool,
      );

  Future<List<String>> loadQuickAnswerIds(int channelIndex) async {
    final value = await _loadValue<List<String>>(
      nameKeyPrefix: keyForQuickAnswerIds,
      channelIndex: channelIndex,
      read: PrefsManager.instance.getStringList,
      write: PrefsManager.instance.setStringList,
    );
    return AppSettings.normalizeQuickAnswerIds(value);
  }

  Future<void> saveQuickAnswerIds(int channelIndex, List<String> answerIds) =>
      _saveValue<List<String>>(
        nameKeyPrefix: keyForQuickAnswerIds,
        channelIndex: channelIndex,
        value: AppSettings.normalizeQuickAnswerIds(answerIds),
        write: PrefsManager.instance.setStringList,
      );

  /// Includes the fork's name/alias/foreign-node inheritance. Only a genuinely
  /// absent choice falls back to the app-wide default in the connector.
  Future<bool?> loadUrlImagesChoice(int channelIndex) async =>
      await _loadValue<bool>(
        nameKeyPrefix: keyForUrlImages,
        channelIndex: channelIndex,
        read: PrefsManager.instance.getBool,
        write: PrefsManager.instance.setBool,
      );

  Future<bool> loadUrlImagesEnabled(int channelIndex) async =>
      await loadUrlImagesChoice(channelIndex) ?? false;

  Future<void> saveUrlImagesEnabled(int channelIndex, bool enabled) =>
      _saveValue<bool>(
        nameKeyPrefix: keyForUrlImages,
        channelIndex: channelIndex,
        value: enabled,
        write: PrefsManager.instance.setBool,
      );

  Future<String?> loadCyr2LatProfileId(int channelIndex) => _loadValue<String>(
    nameKeyPrefix: '${keyForCyr2Lat}profile_',
    channelIndex: channelIndex,
    read: PrefsManager.instance.getString,
    write: PrefsManager.instance.setString,
  );

  Future<void> saveCyr2LatProfileId(int channelIndex, String? profileId) =>
      _saveValue<String>(
        nameKeyPrefix: '${keyForCyr2Lat}profile_',
        channelIndex: channelIndex,
        value: profileId,
        write: PrefsManager.instance.setString,
      );

  // Keep an integer at the ordinary key so alias/foreign-scope discovery and
  // older readers retain their storage shape. The separate flag distinguishes
  // an explicit theme default from an absent/inherited choice and transparent 0.
  String _colorResetKey(String key) => '${key}_use_theme';

  bool _colorWasReset(String key) =>
      PrefsManager.instance.containsKey(key) &&
      PrefsManager.instance.getBool(_colorResetKey(key)) == true;

  Future<int?> _loadWidgetColor(String prefix, int index) => _loadValue<int>(
    nameKeyPrefix: prefix,
    channelIndex: index,
    read: PrefsManager.instance.getInt,
    write: PrefsManager.instance.setInt,
    isExplicitlyCleared: _colorWasReset,
  );

  Future<void> _saveWidgetColor(String prefix, int index, int? color) async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot save channel setting.');
      return;
    }
    final key = channelStorageKey(prefix, index);
    if (key == null) {
      appLogger.warn('Channel name is not registered. Cannot save setting.');
      return;
    }
    final prefs = PrefsManager.instance;
    await prefs.setInt(key, color ?? 0);
    if (color == null) {
      await prefs.setBool(_colorResetKey(key), true);
    } else {
      await prefs.remove(_colorResetKey(key));
    }
  }

  Future<int?> loadWidgetColor(int channelIndex) =>
      _loadWidgetColor(keyForWidgetColor, channelIndex);

  Future<void> saveWidgetColor(int channelIndex, int? colorValue) =>
      _saveWidgetColor(keyForWidgetColor, channelIndex, colorValue);

  Future<int?> loadWidgetTextColor(int channelIndex) =>
      _loadWidgetColor(keyForWidgetTextColor, channelIndex);

  Future<void> saveWidgetTextColor(int channelIndex, int? colorValue) =>
      _saveWidgetColor(keyForWidgetTextColor, channelIndex, colorValue);

  Future<void> clearChannelSettings(int channelIndex) async {
    final prefixes = <String>[
      keyFor,
      keyForMcmp,
      keyForMcmpVersion,
      keyForMcmpUseSign,
      keyForMCOtxt,
      keyForMCOtxtPlainWhenSmaller,
      keyForCyr2Lat,
      '${keyForCyr2Lat}profile_',
      keyForSendingDelay,
      keyForQuickAnswerIds,
      keyForWidgetColor,
      keyForWidgetTextColor,
      keyForUrlImages,
      keyForSenderName,
    ];
    final prefs = PrefsManager.instance;
    for (final prefix in prefixes) {
      for (final nameKey in channelStorageKeys(prefix, channelIndex)) {
        if (prefs.containsKey(nameKey)) await prefs.remove(nameKey);
        if (prefs.containsKey(_colorResetKey(nameKey))) {
          await prefs.remove(_colorResetKey(nameKey));
        }
      }
      final indexKey = '$prefix$channelIndex';
      if (prefs.containsKey(indexKey)) await prefs.remove(indexKey);
      if (prefs.containsKey(_colorResetKey(indexKey))) {
        await prefs.remove(_colorResetKey(indexKey));
      }
    }
  }

  /// Removes, in this scope, every setting stored under each of [names]:
  /// what a deletion reaching every node does in the other nodes' scopes.
  Future<void> clearSettingsForNames(Iterable<String> names) async {
    if (publicKeyHex.isEmpty) return;
    final prefs = PrefsManager.instance;
    for (final prefix in _settingPrefixes) {
      for (final name in names) {
        final key = ChannelNameKeyedStore.nameStorageKey(prefix, name);
        if (prefs.containsKey(key)) await prefs.remove(key);
        if (prefs.containsKey(_colorResetKey(key))) {
          await prefs.remove(_colorResetKey(key));
        }
      }
    }
  }

  List<String> get _settingPrefixes => [
    keyFor,
    keyForMcmp,
    keyForMcmpVersion,
    keyForMcmpUseSign,
    keyForMCOtxt,
    keyForMCOtxtPlainWhenSmaller,
    keyForCyr2Lat,
    '${keyForCyr2Lat}profile_',
    keyForSendingDelay,
    keyForQuickAnswerIds,
    keyForWidgetColor,
    keyForWidgetTextColor,
    keyForUrlImages,
    keyForSenderName,
  ];
}
