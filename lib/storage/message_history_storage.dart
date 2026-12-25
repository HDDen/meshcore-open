import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/contact_option_storage.dart';
import '../helpers/deferred_channel_inbox.dart';
import '../models/message_filter.dart';
import '../models/pending_channel_frame.dart';
import '../helpers/background_work_tracker.dart';
import '../helpers/persistence_background_work.dart';
import '../models/wardrive_sample.dart';
import '../models/additional_identity_message.dart';
import '../models/message.dart' show MessageStatus;
import '../models/companion_cli_entry.dart';
import '../models/repeater_cli_entry.dart';
import 'data_root.dart';
import 'message_history_database.dart';
import 'message_history_backup_snapshot.dart';
import 'prefs_manager.dart';

enum MessageHistoryKind { direct, channel }

class MessageHistoryStorage implements PendingChannelFrameRepository {
  MessageHistoryStorage._();

  static final MessageHistoryStorage instance = MessageHistoryStorage._();

  final PersistenceBackgroundWork _persistenceWork = PersistenceBackgroundWork();

  void attachBackgroundWorkTracker(BackgroundWorkTracker tracker) =>
      _persistenceWork.attach(tracker);

  void detachBackgroundWorkTracker(BackgroundWorkTracker tracker) =>
      _persistenceWork.detach(tracker);

  static const String databaseFileName = 'message_history.sqlite';
  static const String _discoveredContactsKey = 'discovered_contacts';
  static const String _directPrefix = 'messages_';
  static const String _channelPrefix = 'channel_messages_';
  static final RegExp _directKeyPattern = RegExp(
    r'^messages_(?:[0-9a-fA-F]{10}(?:[0-9a-fA-F]{64})?|[0-9a-fA-F]{64})$',
  );
  static final RegExp _channelKeyPattern = RegExp(
    r'^channel_messages_(?:[0-9a-fA-F]{10}(?:\d+|name_[A-Za-z0-9_-]+)|\d+)$',
  );

  MessageHistoryDatabase? _database;
  final Map<(String, String, String), String> _contactOptions = {};
  Future<void> _contactOptionWrites = Future<void>.value();
  Future<void> _channelHistoryMerges = Future<void>.value();
  final _legacyChannelBindings = <(String, String, String)>{};
  bool _reduceDeliveryObservationWrites = false;

  void setReduceDeliveryObservationWrites(bool enabled) {
    _reduceDeliveryObservationWrites = !kIsWeb && enabled;
  }
  final Map<MessageHistoryKind, Set<String>> _keys = {
    for (final kind in MessageHistoryKind.values) kind: <String>{},
  };
  final Set<String> _directMarkerKeys = {};
  LegacyMessageValidator? _legacyMessageValidator;
  final ValueNotifier<LegacyMessageHistoryProgress> migrationProgress =
      ValueNotifier(
        const LegacyMessageHistoryProgress(
          completedHistories: 0,
          totalHistories: 0,
          processedMessages: 0,
        ),
      );
  bool _initialized = false;

  static const _pendingChannelPrefix = 'pending_channel_frame_';

  @override
  Future<void> putPendingChannelFrame(PendingChannelFrame frame) =>
      _persistenceWork.run(() async {
        _requireInitialized();
        if (!kIsWeb) {
          await _database!.putPendingChannelFrame(frame);
          return;
        }
        final saved = await PrefsManager.instance.setString(
          '$_pendingChannelPrefix${frame.nodeKey}_${frame.id}',
          jsonEncode({
            'id': frame.id,
            'nodeKey': frame.nodeKey,
            'channelIndex': frame.channelIndex,
            'frame': base64Encode(frame.frame),
            'receivedAtMs': frame.receivedAt.millisecondsSinceEpoch,
            'channelName': frame.channelName,
            'channelKey': frame.channelKey,
          }),
        );
        if (!saved) {
          throw StateError('Could not retain a pending channel frame');
        }
      });

  @override
  Future<List<PendingChannelFrame>> readPendingChannelFrames(String nodeKey) =>
      _readPendingFrames(nodeKey, contactMessages: false);

  Future<List<PendingChannelFrame>> readPendingContactFrames(String nodeKey) =>
      _readPendingFrames(nodeKey, contactMessages: true);

  Future<List<PendingChannelFrame>> _readPendingFrames(
    String nodeKey, {
    required bool contactMessages,
  }) async {
    _requireInitialized();
    if (!kIsWeb) {
      return contactMessages
          ? _database!.readPendingContactFrames(nodeKey)
          : _database!.readPendingChannelFrames(nodeKey);
    }
    final prefs = PrefsManager.instance;
    final prefix = '$_pendingChannelPrefix${nodeKey}_';
    final frames = <PendingChannelFrame>[];
    for (final key in prefs.getKeys().where((key) => key.startsWith(prefix))) {
      final value = jsonDecode(prefs.getString(key)!) as Map<String, dynamic>;
      final channelIndex = value['channelIndex'] as int;
      final isContact = channelIndex == PendingChannelFrame.contactMessageIndex;
      if (isContact != contactMessages) continue;
      frames.add(PendingChannelFrame(
        id: value['id'] as String,
        nodeKey: value['nodeKey'] as String,
        channelIndex: channelIndex,
        frame: base64Decode(value['frame'] as String),
        receivedAt: DateTime.fromMillisecondsSinceEpoch(value['receivedAtMs'] as int),
        channelName: value['channelName'] as String?,
        channelKey: value['channelKey'] as String?,
      ));
    }
    frames.sort((a, b) => a.receivedAt.compareTo(b.receivedAt));
    return frames;
  }

  @override
  Future<void> removePendingChannelFrame(String nodeKey, String id) =>
      _persistenceWork.run(() async {
        _requireInitialized();
        if (!kIsWeb) {
          await _database!.removePendingChannelFrame(nodeKey, id);
          return;
        }
        if (!await PrefsManager.instance.remove('$_pendingChannelPrefix${nodeKey}_$id')) {
          throw StateError('Could not acknowledge a pending channel frame');
        }
      });

  Future<bool> initializeAndMigrate({
    Future<void> Function()? onMigrationStarted,
    LegacyMessageValidator? validateMessage,
    // Tests hand in a database over an in-memory executor; production opens
    // the file in the application support directory.
    MessageHistoryDatabase Function()? databaseFactory,
  }) async {
    _legacyMessageValidator = validateMessage;
    if (_initialized) return false;

    if (kIsWeb) {
      final prefs = PrefsManager.instance;
      for (final key in prefs.getKeys()) {
        final kind = key.startsWith(_channelPrefix)
            ? MessageHistoryKind.channel
            : key.startsWith(_directPrefix)
            ? MessageHistoryKind.direct
            : null;
        if (kind == null) continue;
        _keys[kind]!.add(key);
        if (kind == MessageHistoryKind.direct &&
            (prefs.getString(key)?.contains('m:') ?? false)) {
          _directMarkerKeys.add(key);
        }
      }
      _initialized = true;
      return false;
    }

    final prefs = PrefsManager.instance;
    final directPreferenceKeys = prefs
        .getKeys()
        .where(_directKeyPattern.hasMatch)
        .toList();
    final channelPreferenceKeys = prefs
        .getKeys()
        .where(_channelKeyPattern.hasMatch)
        .toList();
    final hasPreferenceHistory =
        directPreferenceKeys.isNotEmpty || channelPreferenceKeys.isNotEmpty;

    final database = databaseFactory?.call() ?? MessageHistoryDatabase();
    _database = database;
    try {
      final migrationComplete = await database.isLegacyMigrationComplete();
      var migrated = false;
      if (!migrationComplete && hasPreferenceHistory) {
        await onMigrationStarted?.call();
        final histories = _readPreferenceHistories(
          prefs,
          directPreferenceKeys,
          channelPreferenceKeys,
        );
        migrationProgress.value = LegacyMessageHistoryProgress(
          completedHistories: 0,
          totalHistories: histories.length,
          processedMessages: 0,
        );
        await database.importLegacyHistories(
          histories,
          onProgress: (progress) => migrationProgress.value = progress,
          validateMessage: validateMessage,
        );
        migrated = true;
      } else if (!migrationComplete) {
        await database.markLegacyMigrationComplete();
      }

      if (hasPreferenceHistory) {
        // The database transaction and its completion marker are committed
        // before cleanup. If cleanup is interrupted, the next launch safely
        // resumes these removals without importing the same messages twice.
        for (final key in [...directPreferenceKeys, ...channelPreferenceKeys]) {
          await prefs.remove(key);
        }
      }
      await _moveDiscoveredContacts(prefs, database);
      await _moveWardriveData(prefs, database);
      await _moveNodeCollections(prefs, database);
      await _moveContactOptions(prefs, database);
      _contactOptions
        ..clear()
        ..addEntries((await database.readContactOptionRows()).map(
          (row) => MapEntry((row.nodeKey, row.contactKey, row.name), row.value),
        ));

      // The moves are each one transaction, and the log they and the last
      // session leave behind is folded into the file now, before anything is
      // read, rather than kept beside it until a checkpoint comes round.
      try {
        await database.truncateWriteAheadLog();
      } catch (error) {
        developer.log(
          'The history log was not truncated at startup: $error',
          name: 'MessageHistory',
        );
      }

      await _refreshCaches();
      _initialized = true;
      return migrated;
    } catch (_) {
      await database.close();
      _database = null;
      rethrow;
    }
  }

  Future<void> _moveContactOptions(
    SharedPreferences prefs,
    MessageHistoryDatabase database,
  ) async {
    final candidates = contactOptionsFromPreferences({
      for (final key in prefs.getKeys()) key: prefs.get(key),
    });
    if (candidates.isEmpty) return;
    // A failed SQL transaction leaves every preference intact. If cleanup is
    // interrupted after commit, INSERT DO NOTHING makes the next retry safe.
    await database.importContactOptions(candidates.values);
    for (final key in candidates.keys) {
      await prefs.remove(key);
    }
  }

  /// Ready before runApp: getters never return startup defaults while a SELECT
  /// is still outstanding. Values change only after a successful SQL commit.
  String? contactOption(String nodeKey, String contactKey, String name) {
    _requireInitialized();
    return _contactOptions[(nodeKey.toLowerCase(), contactKey.toLowerCase(), name)];
  }

  Future<void> _queueContactOptionWrite(Future<void> Function() write) =>
      _persistenceWork.run(() {
        final result = _contactOptionWrites.then((_) => write());
        _contactOptionWrites = result.then<void>((_) {}, onError: (Object _, StackTrace _) {});
        return result;
      });

  Future<void> writeContactOptions(
    String nodeKey,
    String contactKey,
    Map<String, String?> values,
  ) {
    _requireInitialized();
    final database = _database;
    if (database == null) {
      throw StateError('Contact settings database is not open');
    }
    final scope = nodeKey.toLowerCase();
    final contact = contactKey.toLowerCase();
    final updates = Map<String, String?>.of(values);
    if (updates.keys.any((name) => !contactOptionDefinitions.containsKey(name))) {
      throw ArgumentError('Unknown contact option');
    }
    return _queueContactOptionWrite(() async {
      await database.writeContactOptions(scope, contact, updates);
      for (final entry in updates.entries) {
        final key = (scope, contact, entry.key);
        if (entry.value == null) {
          _contactOptions.remove(key);
        } else {
          _contactOptions[key] = entry.value!;
        }
      }
    });
  }

  Future<bool> restoreContactOptions(
    List<ContactOptionRow> rows, {
    required bool Function() stillCurrent,
  }) async {
    _requireInitialized();
    final database = _database;
    if (database == null) return false;
    var applied = false;
    await _queueContactOptionWrite(() async {
      if (!await database.importContactOptions(rows, stillCurrent: stillCurrent)) {
        return;
      }
      for (final row in rows) {
        _contactOptions[(row.nodeKey, row.contactKey, row.name)] = row.value;
      }
      applied = true;
    });
    return applied;
  }

  /// The oldest SMAZ setting has no node in its preference key. Assign it only
  /// when a real node first asks for it, retaining the old migration exclusion.
  Future<void> importLegacyContactSmaz(String nodeKey, String contactKey) {
    _requireInitialized();
    final database = _database;
    if (database == null) {
      throw StateError('Contact settings database is not open');
    }
    final scope = nodeKey.toLowerCase();
    final contact = contactKey.toLowerCase();
    return _queueContactOptionWrite(() async {
      final prefs = PrefsManager.instance;
      final legacyKey = 'contact_smaz_$contact';
      final value = prefs.get(legacyKey);
      if (value is! bool) return;
      final row = ContactOptionRow(
        nodeKey: scope, contactKey: contact, name: 'smaz_enabled', value: value ? '1' : '0',
      );
      await database.importContactOptions([row]);
      final saved = (await database.readContactSettings(scope, 'smaz_enabled'))[contact];
      if (saved != null) {
        _contactOptions[(scope, contact, 'smaz_enabled')] = saved;
      }
      await prefs.remove(legacyKey);
    });
  }

  Future<void> copyContactOptions(String nodeKey, String from, String to) {
    _requireInitialized();
    final database = _database;
    if (database == null) {
      throw StateError('Contact settings database is not open');
    }
    final scope = nodeKey.toLowerCase();
    final source = from.toLowerCase();
    final target = to.toLowerCase();
    return _queueContactOptionWrite(() async {
      final rows = <ContactOptionRow>[
        for (final name in contactOptionDefinitions.keys)
          if (_contactOptions[(scope, source, name)] case final String value)
            ContactOptionRow(nodeKey: scope, contactKey: target, name: name, value: value),
      ];
      await database.importContactOptions(rows);
      for (final row in await database.readContactOptionRows()) {
        if (row.nodeKey == scope && row.contactKey == target) {
          _contactOptions[(scope, target, row.name)] = row.value;
        }
      }
    });
  }

  List<LegacyMessageHistoryEntry> _readPreferenceHistories(
    SharedPreferences prefs,
    Iterable<String> directKeys,
    Iterable<String> channelKeys,
  ) {
    final entries = <LegacyMessageHistoryEntry>[];
    void append(Iterable<String> keys, MessageHistoryKind kind) {
      for (final key in keys) {
        final storedValue = prefs.get(key);
        final value = storedValue is String ? storedValue : null;
        entries.add(
          LegacyMessageHistoryEntry(
            kind: kind.index,
            storageKey: key,
            jsonValue: value,
            rawValue: storedValue is String
                ? storedValue
                : jsonEncode(storedValue),
          ),
        );
      }
    }

    append(directKeys, MessageHistoryKind.direct);
    append(channelKeys, MessageHistoryKind.channel);
    return entries;
  }

  /// Moves the discovered-contacts list out of preferences, where it was one
  /// JSON array, into its table, one row per node. The key is removed only
  /// after the rows are committed, and rows already in the table win, so an
  /// import cut short runs again at the next launch without touching newer
  /// rows. A failure costs this launch the old list and leaves the key for
  /// the next one: a cache of heard nodes is not worth refusing to start.
  Future<void> _moveDiscoveredContacts(
    SharedPreferences prefs,
    MessageHistoryDatabase database,
  ) async {
    final value = prefs.get(_discoveredContactsKey);
    if (value == null) return;
    try {
      final decoded = value is String ? jsonDecode(value) : null;
      if (decoded is! List) {
        developer.log(
          'Discovered contacts in preferences are not a JSON array; '
          'left in place',
          name: 'MessageHistoryMigration',
        );
        return;
      }
      final rows = <String, String>{};
      var skipped = 0;
      for (final entry in decoded) {
        final key = _discoveredContactKey(entry);
        if (key == null) {
          skipped++;
          continue;
        }
        rows[key] = jsonEncode(entry);
      }
      await database.importDiscoveredContacts(rows);
      await prefs.remove(_discoveredContactsKey);
      developer.log(
        'Moved ${rows.length} discovered contacts into the database'
        '${skipped > 0 ? ', skipped $skipped without a readable key' : ''}',
        name: 'MessageHistoryMigration',
      );
    } catch (error, stackTrace) {
      developer.log(
        'Discovered contacts stay in preferences for now: $error',
        name: 'MessageHistoryMigration',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// The row key of a stored discovered contact: its public key as the
  /// lowercase hex `Contact.publicKeyHex` gives, or null when the entry has
  /// none, which the store could not have read either.
  static String? _discoveredContactKey(Object? entry) {
    if (entry is! Map) return null;
    final encoded = entry['publicKey'];
    if (encoded is! String) return null;
    final List<int> bytes;
    try {
      bytes = base64Decode(encoded);
    } on FormatException {
      return null;
    }
    if (bytes.length != 32) return null;
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  Future<void> _refreshCaches() async {
    for (final kind in MessageHistoryKind.values) {
      _keys[kind]!
        ..clear()
        ..addAll(await _database!.storageKeys(kind.index));
    }
    _directMarkerKeys
      ..clear()
      ..addAll(
        await _database!.markerStorageKeys(MessageHistoryKind.direct.index),
      );
    _nodeNames
      ..clear()
      ..addAll(await _database!.readNodeStateByName(_nodeIdentityStateName));
  }

  Future<void> restartAfterMigration() async {
    if (kIsWeb) return;
    if (!Platform.isWindows && !Platform.isLinux && !Platform.isMacOS) return;
    await _database?.close();
    // The arguments the app was started with, or a `--data-dir` profile
    // would restart in another folder. The lock goes first; the new process
    // waits for it.
    await releaseDataRootLock();
    await Process.start(
      DataRoot.launchExecutable ?? Platform.resolvedExecutable,
      DataRoot.launchArguments,
      mode: ProcessStartMode.detached,
    );
    exit(0);
  }

  Future<LegacyMessageMigrationWarning?> pendingMigrationWarning() async {
    _requireInitialized();
    if (kIsWeb) return null;
    return _database!.pendingLegacyMigrationWarning();
  }

  Future<void> acknowledgeMigrationWarning() async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.acknowledgeLegacyMigrationWarning();
  }

  Future<List<LegacyRejectedRecord>> legacyRejectedRecords() async {
    _requireInitialized();
    if (kIsWeb) return const [];
    return _database!.legacyRejectedRecords();
  }

  Future<LegacyQuarantineRetryResult> retryLegacyRejected() async {
    _requireInitialized();
    if (kIsWeb) {
      return const LegacyQuarantineRetryResult(restored: 0, remaining: 0);
    }
    final result = await _database!.retryLegacyRejected(
      validateMessage: _legacyMessageValidator,
    );
    await _refreshCaches();
    return result;
  }

  Future<int> clearLegacyRejected() async {
    _requireInitialized();
    if (kIsWeb) return 0;
    return _database!.clearLegacyRejected();
  }

  Future<MessageHistoryDatabaseStats?> maintenanceStats() async {
    _requireInitialized();
    if (kIsWeb) return null;
    return _database!.maintenanceStats();
  }

  Future<void> incrementalVacuum({int pages = 512}) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.incrementalVacuum(pages: pages);
  }

  Future<void> fullVacuum() async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.fullVacuum();
  }

  Future<({int spam, int notSpam})> filterTrainingLabelCounts() {
    _requireInitialized();
    return _database!.filterTrainingLabelCounts();
  }

  Future<List<FilterExample>> readFilterTrainingExamples() {
    _requireInitialized();
    return _database!.readFilterTrainingExamples();
  }

  Future<List<FilterTrainingRow>> readFilterTrainingCorpus() {
    _requireInitialized();
    return _database!.readFilterTrainingCorpus();
  }

  Future<int> restoreFilterTrainingCorpus(List<FilterTrainingRow> incoming) =>
      _persistenceWork.run(() {
        _requireInitialized();
        return _database!.restoreFilterTrainingCorpus(incoming);
      });

  Future<void> writeFilterTrainingExamples(
    Iterable<FilterExample> examples, {
    required bool manual,
  }) => _persistenceWork.run(() async {
    _requireInitialized();
    await _database!.writeFilterTrainingExamples(
      examples,
      manual: manual,
    );
  });

  Future<void> clearFilterTrainingExamples() => _persistenceWork.run(() async {
    _requireInitialized();
    await _database!.clearFilterTrainingExamples();
  });

  Future<String?> getString(MessageHistoryKind kind, String key) async {
    _requireInitialized();
    if (kIsWeb) return PrefsManager.instance.getString(key);
    final messages = await _database!.readMessageJson(kind.index, key);
    return messages.isEmpty ? null : '[${messages.join(',')}]';
  }

  Future<String?> getLatestString(
    MessageHistoryKind kind,
    String key, {
    required int limit,
  }) async {
    _requireInitialized();
    if (kIsWeb) {
      final value = PrefsManager.instance.getString(key);
      if (value == null) return null;
      final messages = _decodeMessageList(value, key);
      final start = messages.length > limit ? messages.length - limit : 0;
      return jsonEncode(messages.sublist(start));
    }
    final messages = await _database!.readLatestMessageJson(
      kind.index,
      key,
      limit: limit,
    );
    return messages.isEmpty ? null : '[${messages.join(',')}]';
  }

  Future<String?> getStringBefore(
    MessageHistoryKind kind,
    String key, {
    required int timelineAtMs,
    required String messageId,
    required int limit,
  }) async {
    _requireInitialized();
    if (kIsWeb) {
      final value = PrefsManager.instance.getString(key);
      if (value == null) return null;
      final messages = _decodeMessageList(value, key);
      final anchor = messages.indexWhere(
        (message) => message['messageId'] == messageId,
      );
      if (anchor <= 0) return null;
      final start = anchor > limit ? anchor - limit : 0;
      return jsonEncode(messages.sublist(start, anchor));
    }
    final messages = await _database!.readMessageJsonBefore(
      kind.index,
      key,
      cursor: MessageHistoryCursor(
        timelineAtMs: timelineAtMs,
        messageId: messageId,
      ),
      limit: limit,
    );
    return messages.isEmpty ? null : '[${messages.join(',')}]';
  }

  Future<String?> getStringAfter(
    MessageHistoryKind kind,
    String key, {
    required int timelineAtMs,
    required String messageId,
    required int limit,
  }) async {
    _requireInitialized();
    if (limit <= 0) return null;
    if (kIsWeb) {
      final value = PrefsManager.instance.getString(key);
      if (value == null) return null;
      final messages = _decodeMessageList(value, key);
      final anchor = messages.indexWhere(
        (message) => message['messageId'] == messageId,
      );
      if (anchor < 0 || anchor >= messages.length - 1) return null;
      final available = messages.length - anchor - 1;
      final count = available < limit ? available : limit;
      return jsonEncode(messages.sublist(anchor + 1, anchor + 1 + count));
    }
    final messages = await _database!.readMessageJsonAfter(
      kind.index,
      key,
      cursor: MessageHistoryCursor(
        timelineAtMs: timelineAtMs,
        messageId: messageId,
      ),
      limit: limit,
    );
    return messages.isEmpty ? null : '[${messages.join(',')}]';
  }

  Future<String?> searchString(
    MessageHistoryKind kind,
    String key,
    String normalizedQuery,
  ) async {
    _requireInitialized();
    if (normalizedQuery.isEmpty || kIsWeb) return getString(kind, key);
    final messages = await _database!.searchMessageJson(
      kind.index,
      key,
      normalizedQuery,
    );
    return messages.isEmpty ? null : '[${messages.join(',')}]';
  }

  // A channel's history lies under the key of every name it has had (see
  // ChannelIdentities), so the channel store reads over a list of keys. One
  // key is the plain read; on the web the lists are merged in timeline order.

  bool hasAnyKey(MessageHistoryKind kind, Iterable<String> keys) {
    _requireInitialized();
    final known = _keys[kind]!;
    return keys.any(known.contains);
  }

  Future<String?> getStringForKeys(
    MessageHistoryKind kind,
    List<String> keys,
  ) async {
    _requireInitialized();
    if (keys.isEmpty) return null;
    if (keys.length == 1) return getString(kind, keys.single);
    if (kIsWeb) {
      final messages = _mergedWebMessages(keys);
      return messages.isEmpty ? null : jsonEncode(messages);
    }
    final messages = await _database!.readMessageJsonForKeys(kind.index, keys);
    return messages.isEmpty ? null : '[${messages.join(',')}]';
  }

  Future<String?> getLatestStringForKeys(
    MessageHistoryKind kind,
    List<String> keys, {
    required int limit,
  }) async {
    _requireInitialized();
    if (keys.isEmpty) return null;
    if (keys.length == 1) return getLatestString(kind, keys.single, limit: limit);
    if (kIsWeb) {
      final messages = _mergedWebMessages(keys);
      if (messages.isEmpty) return null;
      final start = messages.length > limit ? messages.length - limit : 0;
      return jsonEncode(messages.sublist(start));
    }
    final messages = await _database!.readLatestMessageJsonForKeys(
      kind.index,
      keys,
      limit: limit,
    );
    return messages.isEmpty ? null : '[${messages.join(',')}]';
  }

  Future<String?> getStringBeforeForKeys(
    MessageHistoryKind kind,
    List<String> keys, {
    required int timelineAtMs,
    required String messageId,
    required int limit,
  }) async {
    _requireInitialized();
    if (keys.isEmpty) return null;
    if (keys.length == 1) {
      return getStringBefore(
        kind,
        keys.single,
        timelineAtMs: timelineAtMs,
        messageId: messageId,
        limit: limit,
      );
    }
    if (kIsWeb) {
      final messages = _mergedWebMessages(keys);
      final anchor = messages.indexWhere(
        (message) => message['messageId'] == messageId,
      );
      if (anchor <= 0) return null;
      final start = anchor > limit ? anchor - limit : 0;
      return jsonEncode(messages.sublist(start, anchor));
    }
    final messages = await _database!.readMessageJsonBeforeForKeys(
      kind.index,
      keys,
      cursor: MessageHistoryCursor(
        timelineAtMs: timelineAtMs,
        messageId: messageId,
      ),
      limit: limit,
    );
    return messages.isEmpty ? null : '[${messages.join(',')}]';
  }

  Future<String?> getStringAfterForKeys(
    MessageHistoryKind kind,
    List<String> keys, {
    required int timelineAtMs,
    required String messageId,
    required int limit,
  }) async {
    _requireInitialized();
    if (keys.isEmpty || limit <= 0) return null;
    if (keys.length == 1) {
      return getStringAfter(
        kind,
        keys.single,
        timelineAtMs: timelineAtMs,
        messageId: messageId,
        limit: limit,
      );
    }
    if (kIsWeb) {
      final messages = _mergedWebMessages(keys);
      final anchor = messages.indexWhere(
        (message) => message['messageId'] == messageId,
      );
      if (anchor < 0 || anchor >= messages.length - 1) return null;
      final available = messages.length - anchor - 1;
      final count = available < limit ? available : limit;
      return jsonEncode(messages.sublist(anchor + 1, anchor + 1 + count));
    }
    final messages = await _database!.readMessageJsonAfterForKeys(
      kind.index,
      keys,
      cursor: MessageHistoryCursor(
        timelineAtMs: timelineAtMs,
        messageId: messageId,
      ),
      limit: limit,
    );
    return messages.isEmpty ? null : '[${messages.join(',')}]';
  }

  Future<String?> searchStringForKeys(
    MessageHistoryKind kind,
    List<String> keys,
    String normalizedQuery,
  ) async {
    _requireInitialized();
    if (keys.isEmpty) return null;
    if (normalizedQuery.isEmpty || kIsWeb) return getStringForKeys(kind, keys);
    final messages = await _database!.searchMessageJsonForKeys(
      kind.index,
      keys,
      normalizedQuery,
    );
    return messages.isEmpty ? null : '[${messages.join(',')}]';
  }

  /// Removes [messageId] from every key of [keys] it is stored under.
  Future<void> deleteMessageFromKeys(
    MessageHistoryKind kind,
    Iterable<String> keys,
    String messageId,
  ) async {
    for (final key in keys) {
      if (!_keys[kind]!.contains(key)) continue;
      await deleteMessage(kind, key, messageId);
    }
  }

  /// The web form of a read over several keys: the lists under every key,
  /// in the order the database would give them.
  List<Map<String, dynamic>> _mergedWebMessages(List<String> keys) {
    final messages = <Map<String, dynamic>>[];
    for (final key in keys) {
      final value = PrefsManager.instance.getString(key);
      if (value == null) continue;
      messages.addAll(_decodeMessageList(value, key));
    }
    int timelineOf(Map<String, dynamic> message) =>
        message['receivedAt'] as int? ?? message['timestamp'] as int? ?? 0;
    messages.sort((a, b) {
      final byTime = timelineOf(a).compareTo(timelineOf(b));
      if (byTime != 0) return byTime;
      return '${a['messageId']}'.compareTo('${b['messageId']}');
    });
    return messages;
  }

  Future<MessageHistorySummaryRow?> directSummary(String key) async {
    _requireInitialized();
    if (kIsWeb) return null;
    return _database!.readDirectSummary(key);
  }

  Future<Map<String, MessageHistorySummaryRow>> directSummaries(
    Iterable<String> keys,
  ) async {
    _requireInitialized();
    if (kIsWeb) return const {};
    return _database!.readDirectSummaries(keys);
  }

  Future<List<ContactLocationCacheRecord>> loadContactLocationCache() async {
    _requireInitialized();
    if (kIsWeb) return const [];
    return _database!.readContactLocationCache();
  }

  Future<void> upsertContactLocationCache(
    List<ContactLocationCacheUpsert> rows,
  ) async {
    _requireInitialized();
    if (kIsWeb || rows.isEmpty) return;
    await _database!.upsertContactLocationCache(rows);
  }

  Future<void> clearContactLocationEstimatesForKeys(
    Iterable<String> publicKeyHexes,
  ) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.clearContactLocationEstimatesForKeys(publicKeyHexes);
  }

  Future<void> insertHeardPackets(List<HeardPacketInsert> packets) async {
    _requireInitialized();
    if (kIsWeb || packets.isEmpty) return;
    await _database!.insertHeardPackets(packets);
  }

  Future<List<HeardPacketRecord>> latestHeardPackets({
    required int limit,
  }) async {
    _requireInitialized();
    if (kIsWeb) return const [];
    return _database!.readLatestHeardPackets(limit: limit);
  }

  static const String _wardriveSamplesKey = 'wardrive_samples_v1';
  static const String _wardriveSessionsKey = 'wardrive_sessions_v1';
  static const String _wardriveUploadsKey = 'wardrive_uploaded_samples_v1';

  /// How many wardrive samples and sessions the tables keep, the oldest
  /// going first. The preference form kept 3000 samples for the size of the
  /// preferences file; the database does not care about that.
  static const int wardriveSampleLimit = 6000;
  static const int wardriveSessionLimit = 200;

  /// Moves wardrive samples, sessions and upload records out of their
  /// preference keys into the tables, once. The three go in one transaction
  /// and the keys are removed only after it commits, so a move cut short runs
  /// again at the next launch with rows already there winning. An upload
  /// record is carried over only for a sample that is carried over: a record
  /// about a sample that is gone is of no use. A failure leaves the keys for
  /// the next launch; this launch then sees empty tables, as the discovered
  /// contacts do in the same case.
  Future<void> _moveWardriveData(
    SharedPreferences prefs,
    MessageHistoryDatabase database,
  ) async {
    final rawSamples = prefs.getStringList(_wardriveSamplesKey);
    final rawSessions = prefs.getStringList(_wardriveSessionsKey);
    final rawUploads = prefs.getString(_wardriveUploadsKey);
    if (rawSamples == null && rawSessions == null && rawUploads == null) {
      return;
    }
    try {
      var skipped = 0;
      final samples = <WardriveSampleRow>[];
      for (final raw in rawSamples ?? const <String>[]) {
        final sample = _decodeWardriveSample(raw);
        if (sample == null) {
          skipped++;
          continue;
        }
        samples.add((
          id: sample.id,
          timestampMs: sample.timestamp.millisecondsSinceEpoch,
          publicKeyHex: sample.publicKeyHex,
          pingSuccess: sample.pingSuccess,
          sampleJson: jsonEncode(sample.toStorageJson()),
        ));
      }
      final sessions = <({int startTimeMs, String sessionJson})>[];
      for (final raw in rawSessions ?? const <String>[]) {
        final session = _decodeWardriveSession(raw);
        if (session == null) {
          skipped++;
          continue;
        }
        sessions.add((
          startTimeMs: session.startTime.millisecondsSinceEpoch,
          sessionJson: jsonEncode(session.toJson()),
        ));
      }
      final uploads = <({String sampleId, String endpointUrl})>[];
      if (rawUploads != null && rawUploads.isNotEmpty) {
        final decoded = jsonDecode(rawUploads);
        if (decoded is Map) {
          for (final entry in decoded.entries) {
            final ids = entry.value;
            if (ids is! List) continue;
            for (final id in ids) {
              uploads.add((
                sampleId: id.toString(),
                endpointUrl: entry.key.toString(),
              ));
            }
          }
        }
      }
      await database.importWardriveData(
        samples: samples,
        sessions: sessions,
        uploads: uploads,
        sampleCap: wardriveSampleLimit,
        sessionCap: wardriveSessionLimit,
        uploadedAtMs: DateTime.now().millisecondsSinceEpoch,
      );
      await prefs.remove(_wardriveSamplesKey);
      await prefs.remove(_wardriveSessionsKey);
      await prefs.remove(_wardriveUploadsKey);
      developer.log(
        'Moved ${samples.length} wardrive samples, ${sessions.length} sessions '
        'and ${uploads.length} upload records into the database'
        '${skipped > 0 ? ', skipped $skipped unreadable rows' : ''}',
        name: 'MessageHistoryMigration',
      );
    } catch (error, stackTrace) {
      developer.log(
        'Wardrive data stays in preferences for now: $error',
        name: 'MessageHistoryMigration',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  static WardriveSample? _decodeWardriveSample(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return WardriveSample.fromJson(Map<String, Object?>.from(decoded));
    } catch (_) {
      return null;
    }
  }

  static WardriveSession? _decodeWardriveSession(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return WardriveSession.fromJson(Map<String, Object?>.from(decoded));
    } catch (_) {
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // The collections a node keeps: contacts, channels, path histories,
  // delivery observations and the small per-node values, moved out of their
  // preference blobs once and read and written by their stores through the
  // methods after the move.

  static const String _nodeIdentityStateName = 'node_identity';
  static const String _deliveryObservationsKey = 'delivery_observations';
  static final RegExp _nodeContactsKey = RegExp(r'^contacts([0-9a-fA-F]{10})$');
  static final RegExp _nodeChannelsKey = RegExp(r'^channels([0-9a-fA-F]{10})$');
  static final RegExp _scopedPathHistoryKey = RegExp(
    r'^path_history_([0-9a-fA-F]{10})_([0-9a-fA-F]{64})$',
  );
  static final RegExp _sharedPathHistoryKey = RegExp(
    r'^path_history_([0-9a-fA-F]{64})$',
  );

  /// The per-node preference keys that become `node_state` rows: the key is
  /// the prefix with the node appended, the row name is the value.
  static const Map<String, String> _nodeStateKeyPrefixes = {
    'channel_order_': 'channel_order',
    'channel_groups_expanded': 'channel_groups_expanded',
    'channel_screen_order': 'channel_screen_order',
    'channel_groups': 'channel_groups',
    'contact_groups': 'contact_groups',
    'communities_v1': 'communities',
    'node_identity_': 'node_identity',
  };

  /// App-wide preference keys that become `node_state` rows under the empty
  /// node key, named as the key.
  static const List<String> _appStateKeys = [
    'repeater_passwords',
    'repeater_auto_clock_sync_after_login',
  ];

  /// The node's own name per node key, read once at startup so that
  /// `NodeIdentityStore.loadName` stays synchronous, as the connector reads
  /// it while naming offline scopes.
  final Map<String, String> _nodeNames = {};

  /// Moves the node collections out of preferences, once, in one
  /// transaction, and removes the keys after the commit; a row already in a
  /// table wins, so a move cut short between the two runs again without
  /// touching newer rows, and a failure leaves every key for the next launch.
  /// A path history written before the keys carried a node goes under the
  /// empty node key, the shared row every node reads until it saves its own,
  /// which is what the preference fallback did. An element that is not a
  /// record is skipped; a blob that is not JSON at all stays where it is.
  /// The bare keys of the time before scoping (`contacts`, `channels` and
  /// the like) are left alone: only the preference form of the stores ever
  /// read them.
  Future<void> _moveNodeCollections(
    SharedPreferences prefs,
    MessageHistoryDatabase database,
  ) async {
    final contacts = <NodeContactRow>[];
    final channels = <NodeChannelRow>[];
    final histories = <PathHistoryRow>[];
    final observations = <String>[];
    final state = <NodeStateRow>[];
    final moved = <String>[];
    var skipped = 0;

    String? stringOf(String key) {
      final value = prefs.get(key);
      return value is String ? value : null;
    }

    List<dynamic>? listOf(String key) {
      final value = stringOf(key);
      if (value == null) return null;
      try {
        final decoded = jsonDecode(value);
        return decoded is List ? decoded : null;
      } on FormatException {
        return null;
      }
    }

    for (final key in prefs.getKeys()) {
      var match = _nodeContactsKey.firstMatch(key);
      if (match != null) {
        final entries = listOf(key);
        if (entries == null) continue;
        for (final entry in entries) {
          final contactKey = _discoveredContactKey(entry);
          if (contactKey == null) {
            skipped++;
            continue;
          }
          contacts.add((
            nodeKey: match.group(1)!.toLowerCase(),
            contactKey: contactKey,
            contactJson: jsonEncode(entry),
          ));
        }
        moved.add(key);
        continue;
      }
      match = _nodeChannelsKey.firstMatch(key);
      if (match != null) {
        final entries = listOf(key);
        if (entries == null) continue;
        for (final entry in entries) {
          final index = entry is Map ? entry['index'] : null;
          if (index is! int) {
            skipped++;
            continue;
          }
          channels.add((
            nodeKey: match.group(1)!.toLowerCase(),
            channelIndex: index,
            channelJson: jsonEncode(entry),
          ));
        }
        moved.add(key);
        continue;
      }
      match = _scopedPathHistoryKey.firstMatch(key);
      final shared = match == null ? _sharedPathHistoryKey.firstMatch(key) : null;
      if (match != null || shared != null) {
        final value = stringOf(key);
        if (value == null) continue;
        Object? decoded;
        try {
          decoded = jsonDecode(value);
        } on FormatException {
          decoded = null;
        }
        if (decoded is Map) {
          histories.add((
            nodeKey: match?.group(1)?.toLowerCase() ?? '',
            contactKey: (match?.group(2) ?? shared!.group(1)!).toLowerCase(),
            historyJson: value,
          ));
        } else {
          skipped++;
        }
        moved.add(key);
        continue;
      }
      if (key == _deliveryObservationsKey) {
        final entries = listOf(key);
        if (entries == null) continue;
        final records = entries.whereType<Map>().toList();
        final start = records.length > 100 ? records.length - 100 : 0;
        for (final record in records.sublist(start)) {
          observations.add(jsonEncode(record));
        }
        skipped += entries.length - records.length;
        moved.add(key);
        continue;
      }
      var matched = false;
      for (final prefix in _nodeStateKeyPrefixes.entries) {
        final node = RegExp(
          '^${RegExp.escape(prefix.key)}([0-9a-fA-F]{10})\$',
        ).firstMatch(key);
        if (node == null) continue;
        final value = stringOf(key);
        if (value != null) {
          state.add((
            nodeKey: node.group(1)!.toLowerCase(),
            name: prefix.value,
            value: value,
          ));
          moved.add(key);
        }
        matched = true;
        break;
      }
      if (matched) continue;
      if (_appStateKeys.contains(key)) {
        final value = stringOf(key);
        if (value == null) continue;
        state.add((nodeKey: '', name: key, value: value));
        moved.add(key);
      }
    }
    if (moved.isEmpty) return;
    try {
      await database.importNodeCollections(
        contacts: contacts,
        channels: channels,
        histories: histories,
        observations: observations,
        state: state,
      );
      for (final key in moved) {
        await prefs.remove(key);
      }
      developer.log(
        'Moved ${contacts.length} contacts, ${channels.length} channels, '
        '${histories.length} path histories, ${observations.length} delivery '
        'observations and ${state.length} node values out of ${moved.length} '
        'preference keys into the database'
        '${skipped > 0 ? ', skipped $skipped unreadable elements' : ''}',
        name: 'MessageHistoryMigration',
      );
    } catch (error, stackTrace) {
      developer.log(
        'The node collections stay in preferences for now: $error',
        name: 'MessageHistoryMigration',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<List<String>> loadNodeContacts(String nodeKey) async {
    _requireInitialized();
    if (kIsWeb) return const [];
    return _database!.readNodeContacts(nodeKey.toLowerCase());
  }

  Future<void> writeNodeContacts({
    required String nodeKey,
    required Map<String, String> upserts,
    required List<String> deleteKeys,
  }) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.writeNodeContacts(
      nodeKey: nodeKey.toLowerCase(),
      upserts: upserts,
      deleteKeys: deleteKeys,
    );
  }

  Future<List<String>> loadNodeChannels(String nodeKey) async {
    _requireInitialized();
    if (kIsWeb) return const [];
    return _database!.readNodeChannels(nodeKey.toLowerCase());
  }

  Future<List<String>> mcoE3() async => hasDatabase ? _database!.readNodeChannelKeys() : const [];

  Future<void> writeNodeChannels({
    required String nodeKey,
    required Map<int, String> upserts,
    required List<int> deleteIndexes,
  }) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.writeNodeChannels(
      nodeKey: nodeKey.toLowerCase(),
      upserts: upserts,
      deleteIndexes: deleteIndexes,
    );
  }

  /// The history of [nodeKey] for the contact, else the shared one; the
  /// empty node key reads the shared row alone.
  Future<String?> loadPathHistoryJson(String nodeKey, String contactKey) async {
    _requireInitialized();
    if (kIsWeb) return null;
    return _database!.readPathHistory(
      nodeKey.toLowerCase(),
      contactKey.toLowerCase(),
    );
  }

  Future<void> savePathHistoryJson({
    required String nodeKey,
    required String contactKey,
    required String historyJson,
  }) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.writePathHistory(
      nodeKey: nodeKey.toLowerCase(),
      contactKey: contactKey.toLowerCase(),
      historyJson: historyJson,
    );
  }

  Future<void> deletePathHistory(String nodeKey, String contactKey) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.deletePathHistory(
      nodeKey.toLowerCase(),
      contactKey.toLowerCase(),
    );
  }

  Future<void> clearPathHistoriesForNode(String nodeKey) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.clearPathHistoriesForNode(nodeKey.toLowerCase());
  }

  Future<void> clearPathHistories() async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.clearPathHistories();
  }

  Future<List<String>> loadDeliveryObservations() async {
    _requireInitialized();
    if (kIsWeb) return const [];
    return _database!.readDeliveryObservations();
  }

  Future<void> replaceDeliveryObservations(List<String> observations) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.replaceDeliveryObservations(
      observations,
      reduceWrites: _reduceDeliveryObservationWrites,
    );
  }

  Future<bool> insertAdditionalIdentityMessage(AdditionalIdentityMessage message) =>
      _persistenceWork.run(() {
        _requireInitialized();
        return _database!.insertAdditionalIdentityMessage(message);
      });

  Future<int?> latestAdditionalIdentitySendTimestamp(String recipientKey) {
    _requireInitialized();
    return _database!.latestAdditionalIdentitySendTimestamp(recipientKey);
  }

  Future<int?> latestAdditionalIdentityReceivedTimestamp(
    String recipientKey,
    String senderKey,
  ) {
    _requireInitialized();
    return _database!.latestAdditionalIdentityReceivedTimestamp(recipientKey, senderKey);
  }

  Future<bool> updateAdditionalIdentitySendStatus(
    String recipientKey,
    String peerKey,
    int timestamp,
    MessageStatus status, {
    int? dispatchedAtMs,
    int? tripTimeMs,
    int? airtimeMs,
  }) => _persistenceWork.run(() {
    _requireInitialized();
    return _database!.updateAdditionalIdentitySendStatus(
      recipientKey,
      peerKey,
      timestamp,
      status,
      dispatchedAtMs: dispatchedAtMs,
      tripTimeMs: tripTimeMs,
      airtimeMs: airtimeMs,
    );
  });

  Future<List<AdditionalIdentityMessage>> readAdditionalIdentityMessages(
    String recipientKey, {
    int limit = 100,
    String? senderKey,
    (int, int)? before,
  }) {
    _requireInitialized();
    return _database!.readAdditionalIdentityMessages(
      recipientKey,
      limit: limit.clamp(1, 1000),
      senderKey: senderKey,
      before: before,
    );
  }

  Future<List<AdditionalIdentityMessage>> readAdditionalIdentityMessagesForSender(
    String senderKey,
    List<String> recipientKeys,
  ) {
    _requireInitialized();
    return _database!.readAdditionalIdentityMessagesForSender(
      senderKey,
      recipientKeys,
    );
  }

  Future<bool> deleteAdditionalIdentityMessage(String recipientKey, int rowId) =>
      _persistenceWork.run(() {
        _requireInitialized();
        return _database!.deleteAdditionalIdentityMessage(recipientKey, rowId);
      });

  Future<bool> clearAdditionalIdentityMessages(
    String senderKey,
    List<String> recipientKeys,
  ) => _persistenceWork.run(() {
    _requireInitialized();
    return _database!.clearAdditionalIdentityMessages(senderKey, recipientKeys);
  });

  Future<List<AdditionalIdentityThread>> readAdditionalIdentityThreads(
    String recipientKey,
  ) {
    _requireInitialized();
    return _database!.readAdditionalIdentityThreads(recipientKey);
  }

  Future<bool> markAdditionalIdentityThreadRead(
    String recipientKey,
    String senderKey,
  ) => _persistenceWork.run(() {
    _requireInitialized();
    return _database!.markAdditionalIdentityThreadRead(recipientKey, senderKey);
  });

  Future<String?> readAdditionalIdentitySender(String peerKey) {
    _requireInitialized();
    return _database!.readAdditionalIdentitySender(peerKey);
  }

  Future<void> writeAdditionalIdentitySender(String peerKey, String? key) =>
      _persistenceWork.run(() {
        _requireInitialized();
        return _database!.writeAdditionalIdentitySender(peerKey, key);
      });

  Future<String?> readAdditionalIdentityVault() {
    _requireInitialized();
    return _database!.readAdditionalIdentityVault();
  }

  Future<bool> replaceAdditionalIdentityVault(String? previous, String next) =>
      _persistenceWork.run(() {
        _requireInitialized();
        return _database!.replaceAdditionalIdentityVault(previous, next);
      });

  Future<String?> readNodeState(String nodeKey, String name) async {
    _requireInitialized();
    if (kIsWeb) return null;
    return _database!.readNodeState(nodeKey.toLowerCase(), name);
  }

  Future<void> writeNodeState({
    required String nodeKey,
    required String name,
    required String value,
  }) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.writeNodeState(
      nodeKey: nodeKey.toLowerCase(),
      name: name,
      value: value,
    );
  }

  Future<bool> replaceNodeStateIfUnchanged({
    required String nodeKey,
    required String name,
    required String? expected,
    required String value,
    required bool Function() stillCurrent,
  }) => _persistenceWork.run(() {
    _requireInitialized();
    return _database!.replaceNodeStateIfUnchanged(
      nodeKey: nodeKey.toLowerCase(),
      name: name,
      expected: expected,
      value: value,
      stillCurrent: stillCurrent,
    );
  });

  Future<void> deleteNodeState(String nodeKey, String name) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.deleteNodeState(nodeKey.toLowerCase(), name);
  }

  /// The node's own name as last saved, from the cache read at startup.
  String? nodeName(String nodeKey) => _nodeNames[nodeKey.toLowerCase()];
  List<String> get mcoE2 => List.unmodifiable(_nodeNames.keys);

  Future<void> saveNodeName(String nodeKey, String name) async {
    _requireInitialized();
    if (kIsWeb) return;
    _nodeNames[nodeKey.toLowerCase()] = name;
    await _database!.writeNodeState(
      nodeKey: nodeKey.toLowerCase(),
      name: _nodeIdentityStateName,
      value: name,
    );
  }

  Future<bool> insertWardriveSample(
    WardriveSampleRow row, {
    required int cap,
  }) {
    _requireInitialized();
    return _database!.insertWardriveSample(row, cap: cap);
  }

  Future<int> importWardriveSamples(
    List<WardriveSampleRow> rows, {
    required int cap,
  }) {
    _requireInitialized();
    return _database!.importWardriveSamples(rows, cap: cap);
  }

  Future<List<String>> readWardriveSamples({
    required int limit,
    int offset = 0,
  }) {
    _requireInitialized();
    return _database!.readWardriveSamples(limit: limit, offset: offset);
  }

  Future<int> countWardriveSamples() {
    _requireInitialized();
    return _database!.countWardriveSamples();
  }

  Future<void> deleteWardriveSamples(List<String> ids) {
    _requireInitialized();
    return _database!.deleteWardriveSamples(ids);
  }

  Future<void> clearWardriveData() {
    _requireInitialized();
    return _database!.clearWardriveData();
  }

  Future<void> insertWardriveSession({
    required int startTimeMs,
    required String sessionJson,
    required int cap,
  }) {
    _requireInitialized();
    return _database!.insertWardriveSession(
      startTimeMs: startTimeMs,
      sessionJson: sessionJson,
      cap: cap,
    );
  }

  Future<List<String>> readWardriveSessions() {
    _requireInitialized();
    return _database!.readWardriveSessions();
  }

  Future<void> markWardriveUploaded({
    required String endpointUrl,
    required Iterable<String> sampleIds,
  }) {
    _requireInitialized();
    return _database!.markWardriveUploaded(
      endpointUrl: endpointUrl,
      sampleIds: sampleIds,
      uploadedAtMs: DateTime.now().millisecondsSinceEpoch,
    );
  }

  Future<List<String>> readWardrivePendingUploads({
    required String endpointUrl,
    required bool includeUploaded,
    required int limit,
    required int offset,
  }) {
    _requireInitialized();
    return _database!.readWardrivePendingUploads(
      endpointUrl: endpointUrl,
      includeUploaded: includeUploaded,
      limit: limit,
      offset: offset,
    );
  }

  /// Closes the database and forgets every cache, for a test that
  /// initialises the storage more than once in one process.
  Future<void> resetForTesting() async {
    await _contactOptionWrites;
    await _channelHistoryMerges;
    _legacyChannelBindings.clear();
    _contactOptionWrites = Future<void>.value();
    _channelHistoryMerges = Future<void>.value();
    _contactOptions.clear();
    await _database?.close();
    _reduceDeliveryObservationWrites = false;
    _persistenceWork.detachAll();
    _database = null;
    for (final keys in _keys.values) {
      keys.clear();
    }
    _directMarkerKeys.clear();
    _nodeNames.clear();
    _initialized = false;
  }

  /// Whether the database is open: false on the web, which never creates it,
  /// and in a process that has not initialised the storage, such as a unit
  /// test.
  Future<String?> readChannelRegionFilter(String node, String channel) async =>
      hasDatabase ? _database!.readChannelRegionFilter(node, channel) : null;

  Future<bool> importChannelRegionFilter(String node, String channel, String hidden) =>
      _persistenceWork.run(() async {
        if (!hasDatabase) throw StateError('Message history database is not open');
        return _database!.importChannelRegionFilter(node, channel, hidden);
      });

  Future<void> writeChannelRegionFilter(String node, String channel, String hidden) =>
      _persistenceWork.run(() async {
        if (!hasDatabase) throw StateError('Message history database is not open');
        await _database!.writeChannelRegionFilter(node, channel, hidden);
      });

  Future<List<String>> readMessageBookmarks(String node) =>
      _persistenceWork.run(() => _database!.readMessageBookmarks(node));

  Future<void> writeMessageBookmark(String node, String id, int at, String json) =>
      _persistenceWork.run(() => _database!.writeMessageBookmark(node, id, at, json));

  Future<void> clearMessageBookmarks(String node) =>
      _persistenceWork.run(() => _database!.clearMessageBookmarks(node));

  Future<void> removeMessageBookmark(String node, String id) =>
      _persistenceWork.run(() => _database!.removeMessageBookmark(node, id));

  bool get isInitialized => _initialized;
  bool get hasDatabase => _initialized && _database != null;

  bool get hasAdaptiveTxPowerJournal => hasDatabase || (kIsWeb && _initialized);

  static String _webTxPowerKey(String nodeKey) => 'adaptive_tx_power:$nodeKey';

  Future<int?> readAdaptiveTxPowerBaseline(String nodeKey) async {
    if (kIsWeb && _initialized) {
      return PrefsManager.instance.getInt(_webTxPowerKey(nodeKey));
    }
    return _database?.readAdaptiveTxPowerBaseline(nodeKey);
  }

  Future<void> writeAdaptiveTxPowerBaseline(String nodeKey, int? power) async {
    if (kIsWeb && _initialized) {
      final prefs = PrefsManager.instance;
      final key = _webTxPowerKey(nodeKey);
      final saved = power == null
          ? await prefs.remove(key)
          : await prefs.setInt(key, power);
      if (!saved) throw StateError('TX power journal write failed');
      return;
    }
    final database = _database;
    if (database == null) throw StateError('TX power journal is unavailable');
    await database.writeAdaptiveTxPowerBaseline(nodeKey, power);
  }

  Future<Map<String, List<String>>> snapshotBackupMessages({
    required String scope,
    required bool includeDirect,
    required Map<String, List<String>> channelKeys,
    required bool Function() stillCurrent,
  }) => _persistenceWork.run(() async {
    if (!hasDatabase) throw StateError('Message history database is not open');
    return _database!.snapshotBackupMessages(
      scope: scope,
      includeDirect: includeDirect,
      channelKeys: channelKeys,
      stillCurrent: stillCurrent,
    );
  });

  Future<int> mergeBackupMessages(
    List<HistoryBackupBatch> histories, {
    required bool Function() stillCurrent,
  }) => _persistenceWork.run(() async {
    _legacyChannelBindings.clear();
    if (!hasDatabase) throw StateError('Message history database is not open');
    final result = await _database!.mergeBackupMessages(
      histories,
      stillCurrent: stillCurrent,
    );
    for (final entry in result.keys.entries) {
      _keys[MessageHistoryKind.values[entry.key]]!.addAll(entry.value);
    }
    _directMarkerKeys.addAll(result.directMarkerKeys);
    return result.added;
  });

  MessageHistoryDatabase get _cliDatabase {
    if (!hasDatabase) {
      throw StateError('CLI history database is not open');
    }
    return _database!;
  }

  Future<List<CompanionCliEntry>> readCompanionCliHistory() => _cliDatabase.readCompanionCliHistory();
  Future<void> writeCompanionCliEntry(CompanionCliEntry entry) =>
      _persistenceWork.run(() => _cliDatabase.writeCompanionCliEntry(entry));
  Future<void> clearCompanionCliHistory(String nodeKey) =>
      _persistenceWork.run(() => _cliDatabase.clearCompanionCliHistory(nodeKey));
  Future<List<RepeaterCliEntry>> readRepeaterCliHistory(String nodeKey, String repeaterKey) =>
      _cliDatabase.readRepeaterCliHistory(nodeKey, repeaterKey);
  Future<void> writeRepeaterCliEntry(RepeaterCliEntry entry) =>
      _persistenceWork.run(() => _cliDatabase.writeRepeaterCliEntry(entry));
  Future<void> clearRepeaterCliHistory(String nodeKey, String repeaterKey) =>
      _persistenceWork.run(() => _cliDatabase.clearRepeaterCliHistory(nodeKey, repeaterKey));

  Future<List<ChannelIdentityRow>> readChannelIdentities() async {
    _requireInitialized();
    if (kIsWeb) return const [];
    return _database!.readChannelIdentities();
  }

  Future<void> replaceChannelIdentities(List<ChannelIdentityRow> rows) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.replaceChannelIdentities(rows);
  }

  Future<List<ContactIdentityRow>> readContactIdentities() async {
    _requireInitialized();
    if (kIsWeb) return const [];
    return _database!.readContactIdentities();
  }

  Future<void> replaceContactIdentities(List<ContactIdentityRow> rows) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.replaceContactIdentities(rows);
  }

  Future<List<String>> loadDiscoveredContacts() async {
    _requireInitialized();
    if (kIsWeb) return const [];
    return _database!.readDiscoveredContacts();
  }

  Future<void> writeDiscoveredContacts({
    required Map<String, String> upserts,
    required List<String> deleteKeys,
  }) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.writeDiscoveredContacts(
      upserts: upserts,
      deleteKeys: deleteKeys,
    );
  }

  Future<Map<String, String>> loadContactSettings(
    String nodeKey,
    String name,
  ) async {
    _requireInitialized();
    if (kIsWeb) return const {};
    return _database!.readContactSettings(nodeKey, name);
  }

  Future<void> saveContactSetting({
    required String nodeKey,
    required String contactKey,
    required String name,
    required String value,
  }) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.upsertContactSetting(
      nodeKey: nodeKey,
      contactKey: contactKey,
      name: name,
      value: value,
    );
  }

  Future<void> deleteContactSetting({
    required String nodeKey,
    required String contactKey,
    required String name,
  }) async {
    _requireInitialized();
    if (kIsWeb) return;
    await _database!.deleteContactSetting(
      nodeKey: nodeKey,
      contactKey: contactKey,
      name: name,
    );
  }

  Set<String> getKeys(MessageHistoryKind kind) {
    _requireInitialized();
    return Set.unmodifiable(_keys[kind]!);
  }

  bool mayContainMarker(String key) {
    _requireInitialized();
    return _directMarkerKeys.contains(key);
  }

  Future<bool> rewriteChannelHistoryRows(
    List<String> keys,
    Map<String, dynamic>? Function(Map<String, dynamic>) rewrite,
  ) {
    final operation = _channelHistoryMerges.then((_) => _persistenceWork.run(() async {
      _requireInitialized();
      if (!kIsWeb) return _database!.rewriteChannelHistoryRows(keys, rewrite);
      var changed = false;
      for (final key in keys) {
        final encoded = PrefsManager.instance.getString(key);
        if (encoded == null) continue;
        final rows = _decodeMessageList(encoded, key);
        final updated = <Map<String, dynamic>>[];
        var keyChanged = false;
        for (final row in rows) {
          final next = rewrite(row);
          if (!identical(next, row)) keyChanged = true;
          if (next != null) updated.add(next);
        }
        if (!keyChanged) continue;
        await PrefsManager.instance.setString(key, jsonEncode(updated));
        changed = true;
      }
      return changed;
    }));
    _channelHistoryMerges = operation.then<void>((_) {},
        onError: (Object error, StackTrace stack) {});
    return operation;
  }

  Future<void> bindLegacyChannelHistory(
    List<String> keys, String pskId, String name,
  ) => _persistenceWork.run(() async {
    _requireInitialized();
    final pending = [for (final key in keys)
      if (!_legacyChannelBindings.contains((key, pskId, name))) key];
    if (pending.isEmpty) return;
    if (!kIsWeb) {
      await _database!.bindLegacyChannelHistory(pending, pskId, name);
      _legacyChannelBindings.addAll(pending.map((key) => (key, pskId, name)));
      return;
    }
    for (final key in pending) {
      final encoded = PrefsManager.instance.getString(key);
      if (encoded == null) continue;
      final rows = _decodeMessageList(encoded, key);
      var changed = false;
      for (final row in rows) {
        if (row.containsKey('historyChannelPskId') ||
            row.containsKey('historyChannelName')) {
          continue;
        }
        row['historyChannelPskId'] = pskId;
        row['historyChannelName'] = name;
        changed = true;
      }
      if (changed) await PrefsManager.instance.setString(key, jsonEncode(rows));
    }
    _legacyChannelBindings.addAll(pending.map((key) => (key, pskId, name)));
  });

  Future<bool> mergeChannelHistoryDuplicate({
    required List<String> storageKeys,
    required int timestampMs,
    required String senderName,
    required bool Function(Map<String, dynamic>) matches,
    required Map<String, dynamic> Function(Map<String, dynamic>) merge,
    bool Function()? canApply,
  }) {
    final operation = _channelHistoryMerges.then(
      (_) => _persistenceWork.run(() async {
        _requireInitialized();
        if (!kIsWeb) {
          return _database!.mergeChannelHistoryDuplicate(
            storageKeys: storageKeys,
            timestampMs: timestampMs,
            senderName: senderName,
            matches: matches,
            merge: merge,
            canApply: canApply,
          );
        }
        for (final key in storageKeys) {
          final encoded = PrefsManager.instance.getString(key);
          if (encoded == null) continue;
          final rows = _decodeMessageList(encoded, key);
          final index = rows.indexWhere(
            (row) => row['timestamp'] == timestampMs &&
                row['senderName'] == senderName && matches(row),
          );
          if (index < 0) continue;
          if (canApply?.call() == false) {
            throw StateError('Channel receive context changed');
          }
          rows[index] = merge(rows[index]);
          await PrefsManager.instance.setString(key, jsonEncode(rows));
          return true;
        }
        return false;
      }),
    );
    _channelHistoryMerges = operation.then<void>(
      (_) {},
      onError: (Object error, StackTrace stack) {},
    );
    return operation;
  }

  Future<void> setString(
    MessageHistoryKind kind,
    String key,
    String value,
  ) => _persistenceWork.run(() async {
    _requireInitialized();
    final messages = _decodeMessageList(value, key);
    if (kind == MessageHistoryKind.channel && messages.any(
      (row) => !row.containsKey('historyChannelPskId'),
    )) {
      _legacyChannelBindings.removeWhere((binding) => binding.$1 == key);
    }
    if (messages.isEmpty) return;
    if (kIsWeb) {
      final existingValue = PrefsManager.instance.getString(key);
      final existing = existingValue == null
          ? <Map<String, dynamic>>[]
          : _decodeMessageList(existingValue, key);
      final indexes = <String, int>{};
      for (var index = 0; index < existing.length; index++) {
        final id = existing[index]['messageId'];
        if (id is String && id.isNotEmpty) indexes[id] = index;
      }
      for (final message in messages) {
        final id = message['messageId'];
        final index = id is String ? indexes[id] : null;
        if (index == null) {
          existing.add(message);
          if (id is String && id.isNotEmpty) indexes[id] = existing.length - 1;
        } else {
          existing[index] = message;
        }
      }
      final encoded = jsonEncode(existing);
      await PrefsManager.instance.setString(key, encoded);
      _keys[kind]!.add(key);
      if (kind == MessageHistoryKind.direct) {
        if (encoded.contains('m:')) {
          _directMarkerKeys.add(key);
        } else {
          _directMarkerKeys.remove(key);
        }
      }
      return;
    }
    final containsMarker = await _database!.upsertMessages(
      kind.index,
      key,
      messages,
    );
    _keys[kind]!.add(key);
    // Point upserts keep this cache add-only. A stale positive only causes one
    // harmless extra history read; replace/delete paths recompute it exactly.
    if (kind == MessageHistoryKind.direct && containsMarker) {
      _directMarkerKeys.add(key);
    }
  });

  Future<void> updateChannelRuleVerdicts(ChannelRuleVerdictUpdates updates) =>
      _persistenceWork.run(() async {
        _requireInitialized();
        await _database!.updateChannelRuleVerdicts(updates);
      });

  Future<void> replaceString(
    MessageHistoryKind kind,
    String key,
    String value,
  ) => _persistenceWork.run(() async {
    _requireInitialized();
    final messages = _decodeMessageList(value, key);
    if (kind == MessageHistoryKind.channel) {
      _legacyChannelBindings.removeWhere((binding) => binding.$1 == key);
    }
    if (kIsWeb) {
      if (messages.isEmpty) {
        await remove(kind, key);
        return;
      }
      await PrefsManager.instance.setString(key, value);
    } else {
      final containsMarker = await _database!.replaceMessages(
        kind.index,
        key,
        messages,
      );
      if (kind == MessageHistoryKind.direct) {
        if (containsMarker) {
          _directMarkerKeys.add(key);
        } else {
          _directMarkerKeys.remove(key);
        }
      }
    }
    if (messages.isEmpty) {
      _keys[kind]!.remove(key);
      _directMarkerKeys.remove(key);
      return;
    }
    _keys[kind]!.add(key);
    if (kind == MessageHistoryKind.direct && kIsWeb) {
      final hasMarker = value.contains('m:');
      if (hasMarker) {
        _directMarkerKeys.add(key);
      } else {
        _directMarkerKeys.remove(key);
      }
    }
  });

  Future<void> deleteMessage(
    MessageHistoryKind kind,
    String key,
    String messageId,
  ) => _persistenceWork.run(() async {
    _requireInitialized();
    if (kIsWeb) {
      final value = PrefsManager.instance.getString(key);
      if (value == null) return;
      final messages = _decodeMessageList(value, key)
        ..removeWhere((message) => message['messageId'] == messageId);
      await replaceString(kind, key, jsonEncode(messages));
      return;
    }
    final state = await _database!.deleteMessage(kind.index, key, messageId);
    if (!state.hasMessages) {
      _keys[kind]!.remove(key);
    }
    if (kind == MessageHistoryKind.direct) {
      if (state.containsMarker) {
        _directMarkerKeys.add(key);
      } else {
        _directMarkerKeys.remove(key);
      }
    }
  });

  Future<void> remove(MessageHistoryKind kind, String key) =>
      _persistenceWork.run(() async {
    _requireInitialized();
    if (kIsWeb) {
      await PrefsManager.instance.remove(key);
      _keys[kind]!.remove(key);
      if (kind == MessageHistoryKind.direct) {
        _directMarkerKeys.remove(key);
      }
      return;
    }
    await _database!.removeHistory(kind.index, key);
    _keys[kind]!.remove(key);
    if (kind == MessageHistoryKind.direct) {
      _directMarkerKeys.remove(key);
    }
  });

  void _requireInitialized() {
    if (!_initialized) {
      throw StateError('MessageHistoryStorage is not initialized.');
    }
  }

  List<Map<String, dynamic>> _decodeMessageList(String value, String key) {
    final decoded = jsonDecode(value);
    if (decoded is! List) {
      throw FormatException('History entry is not a JSON array: $key');
    }
    return decoded.map((entry) {
      if (entry is! Map<String, dynamic>) {
        throw FormatException('History message is not an object: $key');
      }
      return Map<String, dynamic>.from(entry);
    }).toList();
  }
}
