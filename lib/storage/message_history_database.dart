import 'dart:convert';
import 'dart:developer' as developer;

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../helpers/contact_option_storage.dart';
import '../helpers/message_text_codec.dart';
import '../helpers/delivery_observation_write_plan.dart';
import '../helpers/legacy_sender_blocker.dart';
import '../models/additional_identity_message.dart';
import '../models/message.dart' show MessageStatus;
import '../models/companion_cli_entry.dart';
import '../models/message_filter.dart';
import '../models/repeater_cli_entry.dart';
import '../models/pending_channel_frame.dart';

part 'message_history_database.g.dart';

@TableIndex(
  name: 'history_message_timeline',
  columns: {#kind, #storageKey, #timelineAtMs, #messageId},
)
@TableIndex(
  name: 'history_message_identity',
  columns: {#kind, #storageKey, #messageId},
  unique: true,
)
@TableIndex(
  name: 'history_message_summary',
  columns: {#kind, #storageKey, #isCli, #timelineAtMs, #messageId},
)
@TableIndex(
  name: 'history_message_marker',
  columns: {#kind, #storageKey, #containsMarker},
)
class HistoryMessages extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get kind => integer()();

  TextColumn get storageKey => text()();

  TextColumn get messageId => text()();

  TextColumn get packetHash => text().nullable()();

  IntColumn get timelineAtMs => integer()();

  IntColumn get timestampMs => integer()();

  IntColumn get receivedAtMs => integer().nullable()();

  TextColumn get senderKey => text().nullable()();

  TextColumn get senderName => text().nullable()();

  BoolColumn get isOutgoing => boolean()();

  BoolColumn get isCli => boolean().withDefault(const Constant(false))();

  IntColumn get status => integer()();

  TextColumn get rawText => text()();

  BlobColumn get rawPayload => blob().nullable()();

  TextColumn get searchText => text()();

  BoolColumn get containsMarker =>
      boolean().withDefault(const Constant(false))();

  TextColumn get messageJson => text()();
}

class HistoryMetadata extends Table {
  TextColumn get key => text()();

  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@TableIndex(
  name: 'legacy_rejected_location',
  columns: {#kind, #storageKey, #messageIndex},
)
class LegacyRejectedMessages extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get kind => integer()();

  TextColumn get storageKey => text()();

  IntColumn get messageIndex => integer().nullable()();

  TextColumn get resolvedMessageId => text().nullable()();

  TextColumn get rawValue => text()();

  TextColumn get errorType => text()();

  TextColumn get errorText => text()();

  IntColumn get createdAtMs => integer()();

  IntColumn get lastAttemptAtMs => integer().nullable()();
}

class MessageHistoryCursor {
  const MessageHistoryCursor({
    required this.timelineAtMs,
    required this.messageId,
  });

  final int timelineAtMs;
  final String messageId;
}

class MessageHistorySummaryRow {
  const MessageHistorySummaryRow({
    required this.messageCount,
    required this.latestTimestampMs,
    required this.latestRawText,
  });

  final int messageCount;
  final int latestTimestampMs;
  final String latestRawText;
}

class LegacyMessageHistoryEntry {
  const LegacyMessageHistoryEntry({
    required this.kind,
    required this.storageKey,
    required this.jsonValue,
    required this.rawValue,
  });

  final int kind;
  final String storageKey;
  final String? jsonValue;
  final String rawValue;
}

typedef LegacyMessageValidator =
    void Function(int kind, Map<String, dynamic> message);

typedef HistoryBackupBatch = ({
  int kind,
  String key,
  List<String> aliases,
  List<Map<String, dynamic>> messages,
});

typedef HistoryBackupWrite = ({
  int added,
  Map<int, Set<String>> keys,
  Set<String> directMarkerKeys,
});

class LegacyMessageHistoryProgress {
  const LegacyMessageHistoryProgress({
    required this.completedHistories,
    required this.totalHistories,
    required this.processedMessages,
    this.skippedHistories = 0,
    this.skippedMessages = 0,
  });

  final int completedHistories;
  final int totalHistories;
  final int processedMessages;
  final int skippedHistories;
  final int skippedMessages;
}

class LegacyMessageMigrationWarning {
  const LegacyMessageMigrationWarning({
    required this.skippedHistories,
    required this.skippedMessages,
  });

  final int skippedHistories;
  final int skippedMessages;
}

class LegacyRejectedRecord {
  const LegacyRejectedRecord({
    required this.id,
    required this.kind,
    required this.storageKey,
    required this.messageIndex,
    required this.resolvedMessageId,
    required this.rawValue,
    required this.errorType,
    required this.errorText,
    required this.createdAtMs,
    required this.lastAttemptAtMs,
  });

  final int id;
  final int kind;
  final String storageKey;
  final int? messageIndex;
  final String? resolvedMessageId;
  final String rawValue;
  final String errorType;
  final String errorText;
  final int createdAtMs;
  final int? lastAttemptAtMs;
}

class LegacyQuarantineRetryResult {
  const LegacyQuarantineRetryResult({
    required this.restored,
    required this.remaining,
  });

  final int restored;
  final int remaining;
}

/// One wardrive sample as the `wardrive_samples` table takes it: the JSON the
/// store reads back, plus the columns its queries order and filter by.
typedef NodeContactRow = ({
  String nodeKey,
  String contactKey,
  String contactJson,
});

typedef NodeChannelRow = ({String nodeKey, int channelIndex, String channelJson});

typedef PathHistoryRow = ({
  String nodeKey,
  String contactKey,
  String historyJson,
});

typedef NodeStateRow = ({String nodeKey, String name, String value});

/// One row of `channel_identities`: a (key, name) pair a channel was seen
/// under and the group that makes it one channel with the other pairs.
typedef ChannelIdentityRow = ({int groupId, String pskId, String name});

/// One row of `contact_identities`: a public key and the group that makes
/// it one contact with the other keys the user linked to it.
typedef ContactIdentityRow = ({int groupId, String publicKeyHex});

typedef WardriveSampleRow = ({
  String id,
  int timestampMs,
  String publicKeyHex,
  bool? pingSuccess,
  String sampleJson,
});

class MessageHistoryDatabaseStats {
  const MessageHistoryDatabaseStats({
    required this.directMessages,
    required this.channelMessages,
    required this.rejectedEntries,
    required this.rejectedBytes,
    required this.pageCount,
    required this.freePageCount,
    required this.pageSize,
    required this.autoVacuumMode,
  });

  final int directMessages;
  final int channelMessages;
  final int rejectedEntries;
  final int rejectedBytes;
  final int pageCount;
  final int freePageCount;
  final int pageSize;
  final int autoVacuumMode;

  int get reclaimableBytes => freePageCount * pageSize;
}

class MessageHistoryState {
  const MessageHistoryState({
    required this.hasMessages,
    required this.containsMarker,
  });

  final bool hasMessages;
  final bool containsMarker;
}

class ContactLocationCacheRecord {
  const ContactLocationCacheRecord({
    required this.publicKeyHex,
    required this.name,
    required this.contactType,
    required this.realLatitude,
    required this.realLongitude,
    required this.estimatedLatitude,
    required this.estimatedLongitude,
    required this.anchorPublicKeysJson,
    required this.anchorLatitudesJson,
    required this.anchorLongitudesJson,
    required this.highConfidence,
    required this.updatedAtMs,
  });

  final String publicKeyHex;
  final String name;
  final int contactType;
  final double? realLatitude;
  final double? realLongitude;
  final double? estimatedLatitude;
  final double? estimatedLongitude;
  final String anchorPublicKeysJson;
  final String anchorLatitudesJson;
  final String anchorLongitudesJson;
  final bool highConfidence;
  final int updatedAtMs;
}

class ContactLocationCacheUpsert {
  const ContactLocationCacheUpsert({
    required this.publicKeyHex,
    required this.name,
    required this.contactType,
    required this.realLatitude,
    required this.realLongitude,
    required this.estimatedLatitude,
    required this.estimatedLongitude,
    required this.anchorPublicKeysJson,
    required this.anchorLatitudesJson,
    required this.anchorLongitudesJson,
    required this.highConfidence,
    required this.updatedAtMs,
  });

  final String publicKeyHex;
  final String name;
  final int contactType;
  final double? realLatitude;
  final double? realLongitude;
  final double? estimatedLatitude;
  final double? estimatedLongitude;
  final String anchorPublicKeysJson;
  final String anchorLatitudesJson;
  final String anchorLongitudesJson;
  final bool highConfidence;
  final int updatedAtMs;
}

class HeardPacketRecord {
  const HeardPacketRecord({
    required this.id,
    required this.heardAtMs,
    required this.packetType,
    required this.initialHop,
    required this.lastHop,
    required this.regionHash,
    required this.pathHashSize,
    required this.snr,
    required this.rssi,
    required this.payload,
  });

  final int id;
  final int heardAtMs;
  final int packetType;
  final Uint8List? initialHop;
  final Uint8List? lastHop;
  final Uint8List? regionHash;
  final int pathHashSize;
  final double? snr;
  final int? rssi;
  final Uint8List payload;
}

class HeardPacketInsert {
  const HeardPacketInsert({
    required this.heardAtMs,
    required this.packetType,
    required this.initialHop,
    required this.lastHop,
    required this.regionHash,
    required this.pathHashSize,
    required this.snr,
    required this.rssi,
    required this.payload,
  });

  final int heardAtMs;
  final int packetType;
  final Uint8List? initialHop;
  final Uint8List? lastHop;
  final Uint8List? regionHash;
  final int pathHashSize;
  final double? snr;
  final int? rssi;
  final Uint8List payload;
}

@DriftDatabase(
  tables: [HistoryMessages, HistoryMetadata, LegacyRejectedMessages],
)
class MessageHistoryDatabase extends _$MessageHistoryDatabase {
  Future<void> _deliveryObservationWrites = Future<void>.value();
  static const int currentSchemaVersion = 3;
  static const String _legacyMigrationKey = 'legacy_migration_complete';
  static const String _legacySkippedHistoriesKey =
      'legacy_migration_skipped_histories';
  static const String _legacySkippedMessagesKey =
      'legacy_migration_skipped_messages';
  static const String _legacyWarningPendingKey =
      'legacy_migration_warning_pending';

  MessageHistoryDatabase()
    : super(
        driftDatabase(
          name: 'message_history',
          native: _nativeOptions,
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ),
      );

  /// A database over any executor, for tests: an in-memory one, or a file
  /// under a temporary directory. Production goes through the unnamed
  /// constructor and the application support directory.
  MessageHistoryDatabase.withExecutor(super.executor);

  /// The file in the application support directory, and the pragmas of every
  /// connection to it, run in the database isolate at each open. The
  /// write-ahead log, so a commit appends to the log instead of writing a
  /// rollback journal and then the file, and so a read no longer waits behind
  /// a write; `synchronous = FULL`, so every commit is on disk before the
  /// write returns, a power cut included, which the owner asked for because a
  /// message, unlike a tile, cannot be fetched again (3.5 ms a commit
  /// measured, against 11 to 15 with the rollback journal and 0.2 with
  /// NORMAL); and a limit on the log, which is reused after a checkpoint but
  /// never shrunk by itself. The closure captures nothing, as a function
  /// handed to the isolate must.
  static final DriftNativeOptions _nativeOptions = DriftNativeOptions(
    databaseDirectory: getApplicationSupportDirectory,
    setup: (database) {
      // Для новой БД — до WAL и миграций. Существующую схему не перестраиваем.
      if (database.select('SELECT 1 FROM sqlite_master LIMIT 1').isEmpty) {
        database.execute('PRAGMA auto_vacuum = INCREMENTAL');
      }
      database
        ..execute('PRAGMA journal_mode = WAL')
        ..execute('PRAGMA synchronous = FULL')
        ..execute('PRAGMA journal_size_limit = 4194304');
    },
  );

  /// The same pragmas for a database the tests open over a file of their
  /// own, through `NativeDatabase(file, setup: setupConnection)`. Typed by
  /// the options rather than by name, since the sqlite3 types are not this
  /// package's to import.
  static final setupConnection = _nativeOptions.setup!;

  /// Folds the write-ahead log into the file and cuts it to nothing. The
  /// app never closes this database, so a session leaves its log behind at
  /// the size of the largest transaction it held; run at every launch and
  /// after a vacuum, which writes the whole rebuilt file into the log.
  /// Outside WAL mode it does nothing.
  Future<void> truncateWriteAheadLog() =>
      customStatement('PRAGMA wal_checkpoint(TRUNCATE)');

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await customStatement('PRAGMA auto_vacuum = INCREMENTAL');
      await migrator.createAll();
      await _ensureAuxiliaryTables();
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await _ensureAuxiliaryTables();
      }
      if (from < 3) {
        await _ensureCliHistoryTables();
      }
    },
    beforeOpen: (_) => _ensureAuxiliaryTables(),
  );

  Future<void> _ensureMessageBookmarksTable() async {
    await customStatement('''CREATE TABLE IF NOT EXISTS message_bookmarks (
      node_key TEXT NOT NULL, bookmark_id TEXT NOT NULL,
      received_at INTEGER NOT NULL, bookmark_json TEXT NOT NULL,
      PRIMARY KEY (node_key, bookmark_id)
    )''');
    await customStatement('CREATE INDEX IF NOT EXISTS message_bookmarks_time '
        'ON message_bookmarks(node_key, received_at DESC)');
  }

  Future<List<String>> readMessageBookmarks(String node) async {
    final rows = await customSelect(
      'SELECT bookmark_json FROM message_bookmarks WHERE node_key = ? '
      'ORDER BY received_at DESC, bookmark_id', variables: [Variable<String>(node)],
    ).get();
    return [for (final row in rows) row.read<String>('bookmark_json')];
  }

  Future<void> writeMessageBookmark(String node, String id, int at, String json) => customStatement(
    'INSERT INTO message_bookmarks(node_key, bookmark_id, received_at, bookmark_json) '
    'VALUES (?, ?, ?, ?) ON CONFLICT(node_key, bookmark_id) DO UPDATE SET '
    'received_at = excluded.received_at, bookmark_json = excluded.bookmark_json',
    [node, id, at, json],
  );

  Future<void> clearMessageBookmarks(String node) => customStatement(
    'DELETE FROM message_bookmarks WHERE node_key = ?', [node],
  );

  Future<void> removeMessageBookmark(String node, String id) => customStatement(
    'DELETE FROM message_bookmarks WHERE node_key = ? AND bookmark_id = ?', [node, id],
  );

  Future<void> _ensureAuxiliaryTables() async {
    await customStatement('CREATE INDEX IF NOT EXISTS history_channel_duplicate '
        'ON history_messages(kind, storage_key, timestamp_ms, sender_name)');
    await _ensureLegacyRejectedMessagesTable();
    await _ensureContactLocationCacheTable();
    await _ensureHeardPacketsTable();
    await _ensureContactSettingsTable();
    await _ensureDiscoveredContactsTable();
    await _ensureWardriveTables();
    await _ensureNodeCollectionTables();
    await _ensureChannelIdentitiesTable();
    await _ensureContactIdentitiesTable();
    await _ensureCliHistoryTables();
    await _ensureMessageBookmarksTable();
    await _ensurePendingChannelFramesTable();
    await _ensureFilterTrainingExamplesTable();
    await _ensureAdditionalIdentityVaultTable();
    await _ensureAdditionalIdentityMessagesTable();
    await customStatement('''
CREATE TABLE IF NOT EXISTS additional_identity_senders (
  peer_key TEXT PRIMARY KEY,
  identity_key TEXT NOT NULL
)
''');
  }

  Future<void> _ensureAdditionalIdentityVaultTable() => customStatement('''
CREATE TABLE IF NOT EXISTS additional_identity_vault (
  id INTEGER PRIMARY KEY CHECK (id = 1),
  envelope TEXT NOT NULL
)
''');

  Future<void> _ensureAdditionalIdentityMessagesTable() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS additional_identity_messages (
  recipient_key TEXT NOT NULL,
  sender_key TEXT NOT NULL,
  sender_name TEXT NOT NULL,
  sent_at_s INTEGER NOT NULL,
  received_at_ms INTEGER NOT NULL,
  wire_text TEXT NOT NULL,
  text TEXT NOT NULL,
  peer_type INTEGER NOT NULL DEFAULT 1,
  room_author_hex TEXT,
  is_deleted INTEGER NOT NULL DEFAULT 0,
  is_unread INTEGER NOT NULL DEFAULT 1,
  is_outgoing INTEGER NOT NULL DEFAULT 0,
  delivery_status TEXT NOT NULL DEFAULT 'delivered',
  sent_by_flood INTEGER,
  region TEXT,
  path BLOB,
  dispatched_at_ms INTEGER,
  trip_time_ms INTEGER,
  airtime_ms INTEGER,
  used_cyr2lat INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (recipient_key, sender_key, sent_at_s, wire_text)
)
''');
    await customStatement('''
CREATE INDEX IF NOT EXISTS additional_identity_inbox_order
ON additional_identity_messages (recipient_key, sender_key, received_at_ms DESC)
''');
    await customStatement('''
CREATE INDEX IF NOT EXISTS additional_identity_sender_history
ON additional_identity_messages (sender_key, received_at_ms DESC)
''');
    final columns = await customSelect(
      'PRAGMA table_info(additional_identity_messages)',
    ).get();
    final names = {for (final column in columns) column.read<String>('name')};
    for (final (name, definition) in [
      ('peer_type', 'INTEGER NOT NULL DEFAULT 1'),
      ('room_author_hex', 'TEXT'),
      ('is_deleted', 'INTEGER NOT NULL DEFAULT 0'),
      ('is_unread', 'INTEGER NOT NULL DEFAULT 1'),
      ('is_outgoing', 'INTEGER NOT NULL DEFAULT 0'),
      ('delivery_status', "TEXT NOT NULL DEFAULT 'delivered'"),
      ('sent_by_flood', 'INTEGER'),
      ('region', 'TEXT'),
      ('path', 'BLOB'),
      ('dispatched_at_ms', 'INTEGER'),
      ('trip_time_ms', 'INTEGER'),
      ('airtime_ms', 'INTEGER'),
      ('used_cyr2lat', 'INTEGER NOT NULL DEFAULT 0'),
    ]) {
      if (!names.contains(name)) {
        await customStatement(
          'ALTER TABLE additional_identity_messages ADD COLUMN $name $definition',
        );
      }
    }
    // Pending ACKs live in the process. Recover interrupted sends on reopen.
    await customStatement("""
UPDATE additional_identity_messages
SET delivery_status = 'failed'
WHERE is_outgoing = 1 AND delivery_status IN ('pending', 'sent')
""");
  }

  Future<bool> insertAdditionalIdentityMessage(
    AdditionalIdentityMessage message,
  ) async {
    final changed = await customUpdate(
      '''
INSERT INTO additional_identity_messages
  (recipient_key, sender_key, sender_name, sent_at_s, received_at_ms,
   wire_text, text, peer_type, room_author_hex, is_unread, is_outgoing,
   delivery_status, sent_by_flood, region, path, dispatched_at_ms,
   trip_time_ms, airtime_ms, used_cyr2lat)
VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
ON CONFLICT(recipient_key, sender_key, sent_at_s, wire_text) DO NOTHING
''',
      variables: [
        Variable<String>(message.recipientKey),
        Variable<String>(message.senderKey),
        Variable<String>(message.senderName),
        Variable<int>(message.timestampSeconds),
        Variable<int>(message.receivedAtMs),
        Variable<String>(message.wireText),
        Variable<String>(message.text),
        Variable<int>(message.peerType),
        Variable<String>(message.roomAuthorHex),
        Variable<int>(message.isUnread ? 1 : 0),
        Variable<int>(message.isOutgoing ? 1 : 0),
        Variable<String>(message.status.name),
        Variable<bool>(message.sentByFlood),
        Variable<String>(message.region),
        Variable<Uint8List>(message.path),
        Variable<int>(message.dispatchedAtMs),
        Variable<int>(message.tripTimeMs),
        Variable<int>(message.airtimeMs),
        Variable<int>(message.usedCyr2Lat ? 1 : 0),
      ],
      updateKind: UpdateKind.insert,
    );
    return changed != 0;
  }

  Future<int?> latestAdditionalIdentitySendTimestamp(String recipientKey) async {
    final row = await customSelect(
      '''
SELECT MAX(sent_at_s) AS latest
FROM additional_identity_messages
WHERE recipient_key = ? AND is_outgoing = 1
''',
      variables: [Variable<String>(recipientKey)],
    ).getSingle();
    return row.readNullable<int>('latest');
  }

  Future<int?> latestAdditionalIdentityReceivedTimestamp(
    String recipientKey,
    String senderKey,
  ) async {
    final row = await customSelect(
      '''
SELECT MAX(sent_at_s) AS latest
FROM additional_identity_messages
WHERE recipient_key = ? AND sender_key = ? AND is_outgoing = 0
''',
      variables: [Variable<String>(recipientKey), Variable<String>(senderKey)],
    ).getSingle();
    return row.readNullable<int>('latest');
  }

  Future<bool> updateAdditionalIdentitySendStatus(
    String recipientKey,
    String peerKey,
    int timestamp,
    MessageStatus status, {
    int? dispatchedAtMs,
    int? tripTimeMs,
    int? airtimeMs,
  }) async {
    final changed = await customUpdate(
      '''
UPDATE additional_identity_messages
SET delivery_status = ?, dispatched_at_ms = COALESCE(?, dispatched_at_ms),
    trip_time_ms = COALESCE(?, trip_time_ms), airtime_ms = COALESCE(?, airtime_ms)
WHERE recipient_key = ? AND sender_key = ? AND sent_at_s = ? AND is_outgoing = 1
  AND delivery_status IN ('pending', 'sent')
''',
      variables: [
        Variable<String>(status.name),
        Variable<int>(dispatchedAtMs),
        Variable<int>(tripTimeMs),
        Variable<int>(airtimeMs),
        Variable<String>(recipientKey),
        Variable<String>(peerKey),
        Variable<int>(timestamp),
      ],
      updateKind: UpdateKind.update,
    );
    return changed != 0;
  }

  Future<bool> deleteAdditionalIdentityMessage(
    String recipientKey,
    int rowId,
  ) async {
    final changed = await customUpdate(
      '''
UPDATE additional_identity_messages
SET is_deleted = 1, is_unread = 0
WHERE recipient_key = ? AND rowid = ? AND is_deleted = 0
''',
      variables: [Variable<String>(recipientKey), Variable<int>(rowId)],
      updateKind: UpdateKind.update,
    );
    return changed != 0;
  }

  Future<bool> clearAdditionalIdentityMessages(
    String senderKey,
    List<String> recipientKeys,
  ) async {
    if (recipientKeys.isEmpty) return false;
    final placeholders = List.filled(recipientKeys.length, '?').join(', ');
    final changed = await customUpdate(
      '''
UPDATE additional_identity_messages
SET is_deleted = 1, is_unread = 0
WHERE sender_key = ? AND recipient_key IN ($placeholders) AND is_deleted = 0
''',
      variables: [
        Variable<String>(senderKey),
        for (final key in recipientKeys) Variable<String>(key),
      ],
      updateKind: UpdateKind.update,
    );
    return changed != 0;
  }

  Future<List<AdditionalIdentityThread>> readAdditionalIdentityThreads(
    String recipientKey,
  ) async {
    final rows = await customSelect(
      '''
SELECT sender_key, sender_name, peer_type, unread
FROM (
  SELECT sender_key, sender_name, peer_type, received_at_ms, rowid,
    SUM(is_unread) OVER (PARTITION BY sender_key) AS unread,
    ROW_NUMBER() OVER (
      PARTITION BY sender_key ORDER BY received_at_ms DESC, rowid DESC
    ) AS newest
  FROM additional_identity_messages
  WHERE recipient_key = ? AND is_deleted = 0
)
WHERE newest = 1
ORDER BY received_at_ms DESC, rowid DESC
''',
      variables: [Variable<String>(recipientKey)],
    ).get();
    return [
      for (final row in rows)
        (
          senderKey: row.read<String>('sender_key'),
          senderName: row.read<String>('sender_name'),
          peerType: row.read<int>('peer_type'),
          unread: row.read<int>('unread'),
        ),
    ];
  }

  Future<bool> markAdditionalIdentityThreadRead(
    String recipientKey,
    String senderKey,
  ) async {
    final changed = await customUpdate(
      '''
UPDATE additional_identity_messages
SET is_unread = 0
WHERE recipient_key = ? AND sender_key = ? AND is_unread = 1 AND is_deleted = 0
''',
      variables: [Variable<String>(recipientKey), Variable<String>(senderKey)],
      updateKind: UpdateKind.update,
    );
    return changed != 0;
  }

  Future<List<AdditionalIdentityMessage>> readAdditionalIdentityMessages(
    String recipientKey, {
    required int limit,
    String? senderKey,
    (int, int)? before,
  }) async {
    final rows = await customSelect(
      '''
SELECT rowid, recipient_key, sender_key, sender_name, sent_at_s,
  received_at_ms, wire_text, text, peer_type, room_author_hex,
  is_unread, is_outgoing, delivery_status, sent_by_flood, region, path,
  dispatched_at_ms, trip_time_ms, airtime_ms, used_cyr2lat
FROM additional_identity_messages
WHERE recipient_key = ? AND is_deleted = 0
${senderKey == null ? '' : 'AND sender_key = ?'}
${before == null ? '' : 'AND (received_at_ms, rowid) < (?, ?)'}
ORDER BY received_at_ms DESC, rowid DESC
LIMIT ?
''',
      variables: [
        Variable<String>(recipientKey),
        if (senderKey != null) Variable<String>(senderKey),
        if (before != null) ...[
          Variable<int>(before.$1),
          Variable<int>(before.$2),
        ],
        Variable<int>(limit),
      ],
    ).get();
    return [
      for (final row in rows) _additionalIdentityMessage(row),
    ];
  }

  Future<List<AdditionalIdentityMessage>> readAdditionalIdentityMessagesForSender(
    String senderKey,
    List<String> recipientKeys,
  ) async {
    if (recipientKeys.isEmpty) return const [];
    final placeholders = List.filled(recipientKeys.length, '?').join(', ');
    final rows = await customSelect(
      '''
SELECT rowid, recipient_key, sender_key, sender_name, sent_at_s,
  received_at_ms, wire_text, text, peer_type, room_author_hex,
  is_unread, is_outgoing, delivery_status, sent_by_flood, region, path,
  dispatched_at_ms, trip_time_ms, airtime_ms, used_cyr2lat
FROM additional_identity_messages
WHERE sender_key = ? AND recipient_key IN ($placeholders) AND is_deleted = 0
ORDER BY received_at_ms DESC, rowid DESC
''',
      variables: [
        Variable<String>(senderKey),
        for (final key in recipientKeys) Variable<String>(key),
      ],
    ).get();
    return [
      for (final row in rows) _additionalIdentityMessage(row),
    ];
  }

  static AdditionalIdentityMessage _additionalIdentityMessage(QueryRow row) => (
    recipientKey: row.read<String>('recipient_key'),
    senderKey: row.read<String>('sender_key'),
    senderName: row.read<String>('sender_name'),
    peerType: row.read<int>('peer_type'),
    roomAuthorHex: row.readNullable<String>('room_author_hex'),
    timestampSeconds: row.read<int>('sent_at_s'),
    receivedAtMs: row.read<int>('received_at_ms'),
    wireText: row.read<String>('wire_text'),
    text: row.read<String>('text'),
    isUnread: row.read<int>('is_unread') != 0,
    isOutgoing: row.read<int>('is_outgoing') != 0,
    status: MessageStatus.values.byName(row.read<String>('delivery_status')),
    rowId: row.read<int>('rowid'),
    sentByFlood: row.readNullable<bool>('sent_by_flood'),
    region: row.readNullable<String>('region'),
    path: row.readNullable<Uint8List>('path'),
    dispatchedAtMs: row.readNullable<int>('dispatched_at_ms'),
    tripTimeMs: row.readNullable<int>('trip_time_ms'),
    airtimeMs: row.readNullable<int>('airtime_ms'),
    usedCyr2Lat: row.read<int>('used_cyr2lat') != 0,
  );

  Future<String?> readAdditionalIdentitySender(String peerKey) async {
    final row = await customSelect(
      'SELECT identity_key FROM additional_identity_senders WHERE peer_key = ?',
      variables: [Variable<String>(peerKey)],
    ).getSingleOrNull();
    return row?.read<String>('identity_key');
  }

  Future<void> writeAdditionalIdentitySender(String peerKey, String? key) async {
    if (key == null) {
      await customUpdate(
        'DELETE FROM additional_identity_senders WHERE peer_key = ?',
        variables: [Variable<String>(peerKey)],
        updateKind: UpdateKind.delete,
      );
      return;
    }
    await customInsert(
      '''
INSERT INTO additional_identity_senders (peer_key, identity_key) VALUES (?, ?)
ON CONFLICT(peer_key) DO UPDATE SET identity_key = excluded.identity_key
''',
      variables: [Variable<String>(peerKey), Variable<String>(key)],
    );
  }

  Future<String?> readAdditionalIdentityVault() async {
    final row = await customSelect(
      'SELECT envelope FROM additional_identity_vault WHERE id = 1',
    ).getSingleOrNull();
    return row?.read<String>('envelope');
  }

  Future<bool> replaceAdditionalIdentityVault(String? previous, String next) =>
      transaction(() async {
        if (await readAdditionalIdentityVault() != previous) return false;
        await customInsert(
          '''
INSERT INTO additional_identity_vault (id, envelope) VALUES (1, ?)
ON CONFLICT(id) DO UPDATE SET envelope = excluded.envelope
''',
          variables: [Variable<String>(next)],
        );
        return true;
      });

  // One corpus for the entire data folder, independent of the node identity.
  Future<void> _ensureFilterTrainingExamplesTable() async {
    await customStatement("""
CREATE TABLE IF NOT EXISTS filter_training_corpus (
  id INTEGER PRIMARY KEY,
  text TEXT NOT NULL,
  sender TEXT NOT NULL,
  kind INTEGER NOT NULL CHECK (kind IN (0, 1, 2)),
  source_key TEXT
)
""");
    await customStatement("""
CREATE UNIQUE INDEX IF NOT EXISTS filter_training_manual_identity
ON filter_training_corpus (text, sender) WHERE kind <> 0
""");
  }

  Future<({int spam, int notSpam})> filterTrainingLabelCounts() async {
    final row = await customSelect("""
SELECT COUNT(CASE WHEN kind = 2 THEN 1 END) AS spam,
       COUNT(CASE WHEN kind = 1 THEN 1 END) AS not_spam
FROM filter_training_corpus
""").getSingle();
    return (spam: row.read<int>('spam'), notSpam: row.read<int>('not_spam'));
  }

  Future<List<FilterExample>> readFilterTrainingExamples() async {
    final rows = await customSelect("""
SELECT sender, text, kind FROM filter_training_corpus ORDER BY id
""").get();
    return [
      for (final row in rows)
        FilterExample(
          sender: row.read<String>('sender'),
          text: row.read<String>('text'),
          spam: row.read<int>('kind') == 2,
        ),
    ];
  }

  Future<List<FilterTrainingRow>> readFilterTrainingCorpus() async {
    final rows = await customSelect('''
SELECT sender, text, kind, source_key FROM filter_training_corpus ORDER BY id
''').get();
    return [
      for (final row in rows)
        (
          sender: row.read<String>('sender'),
          text: row.read<String>('text'),
          kind: FilterTrainingKind.values[row.read<int>('kind')],
          sourceKey: row.readNullable<String>('source_key'),
        ),
    ];
  }

  Future<int> restoreFilterTrainingCorpus(List<FilterTrainingRow> incoming) =>
      transaction(() async {
        final existing = await readFilterTrainingCorpus();
        final counts = <FilterTrainingKind, int>{};
        final labels = <String, FilterTrainingKind>{};
        final identities = <(String, String)>{};
        for (final row in existing) {
          if (row.kind == FilterTrainingKind.ordinary) continue;
          labels[row.text] = row.kind;
          identities.add((row.text, row.sender));
          counts.update(row.kind, (count) => count + 1, ifAbsent: () => 1);
        }

        // Allocate free manual slots to the newest eligible rows first.
        final manual = <int>[];
        for (var index = incoming.length - 1; index >= 0; index--) {
          final row = incoming[index];
          if (row.kind == FilterTrainingKind.ordinary) continue;
          final label = labels[row.text];
          final count = counts[row.kind] ?? 0;
          if (count >= row.kind.capacity || (label != null && label != row.kind) ||
              !identities.add((row.text, row.sender))) {
            continue;
          }
          labels[row.text] = row.kind;
          counts[row.kind] = count + 1;
          manual.add(index);
        }

        (String, String, String) ordinaryKey(FilterTrainingRow row) => (
          row.sender, row.text,
          row.sourceKey ?? FilterExample.sourceKeyFor(row.sender, row.text),
        );
        final copies = <(String, String, String), int>{};
        var ordinaryCount = 0;
        for (final row in existing) {
          if (row.kind != FilterTrainingKind.ordinary || labels.containsKey(row.text)) continue;
          ordinaryCount++;
          copies.update(ordinaryKey(row), (count) => count + 1, ifAbsent: () => 1);
        }
        final missing = <int>[];
        for (final (index, row) in incoming.indexed) {
          if (row.kind != FilterTrainingKind.ordinary || labels.containsKey(row.text)) continue;
          final key = ordinaryKey(row);
          final count = copies[key] ?? 0;
          if (count > 0) {
            copies[key] = count - 1;
          } else {
            missing.add(index);
          }
        }
        final overflow = (ordinaryCount + missing.length - FilterTrainingKind.ordinary.capacity)
            .clamp(0, missing.length);
        final positions = [...missing.skip(overflow), ...manual]..sort();
        final additions = [for (final index in positions) incoming[index]];
        if (additions.isEmpty) return 0;
        await batch((batch) {
          for (final text in {for (final index in manual) incoming[index].text}) {
            batch.customStatement(
              'DELETE FROM filter_training_corpus WHERE text = ? AND kind = 0', [text],
            );
          }
          for (final row in additions) {
            batch.customStatement(
              'INSERT INTO filter_training_corpus (sender, text, kind, source_key) '
              'VALUES (?, ?, ?, ?)',
              [row.sender, row.text, row.kind.index,
                row.kind == FilterTrainingKind.ordinary ? ordinaryKey(row).$3 : null],
            );
          }
        });
        return additions.length;
      });

  Future<void> writeFilterTrainingExamples(
    Iterable<FilterExample> examples, {
    required bool manual,
  }) async {
    if (examples.isEmpty) return;
    await batch((batch) {
      for (final example in examples) {
        if (manual) {
          final kind = example.spam ? 2 : 1;
          // The latest explicit class applies to this text. Within that
          // class, keep a separate example per normalized sender.
          batch.customStatement(
            'DELETE FROM filter_training_corpus WHERE text = ? AND kind <> ?',
            [example.text, kind],
          );
          batch.customStatement(
            'INSERT OR REPLACE INTO filter_training_corpus (text, sender, kind) '
            'VALUES (?, ?, ?)',
            [example.text, example.sender, kind],
          );
        } else {
          // Only skip the previous ordinary author/text pair. Do this in SQL
          // as well so it works across batches and after reopening the app.
          final sourceKey = example.sourceKey ??
              FilterExample.sourceKeyFor(example.sender, example.text);
          batch.customStatement(
            """
INSERT INTO filter_training_corpus (text, sender, kind, source_key)
SELECT ?, ?, 0, ?
WHERE NOT EXISTS (
  SELECT 1 FROM filter_training_corpus WHERE text = ? AND kind <> 0
) AND ? IS NOT (
  SELECT source_key FROM filter_training_corpus WHERE kind = 0
  ORDER BY id DESC LIMIT 1
)
""",
            [example.text, example.sender, sourceKey, example.text, sourceKey],
          );
        }
      }
      for (final kind in manual ? [1, 2] : [0]) {
        batch.customStatement(
          """
DELETE FROM filter_training_corpus
WHERE kind = ? AND id NOT IN (
  SELECT id FROM filter_training_corpus WHERE kind = ?
  ORDER BY id DESC LIMIT ?
)
""",
          [kind, kind, FilterTrainingKind.values[kind].capacity],
        );
      }
    });
  }

  Future<void> clearFilterTrainingExamples() =>
      customStatement('DELETE FROM filter_training_corpus');

  // Auxiliary table: no history rewrite, schema version change or generator.
  Future<void> _ensurePendingChannelFramesTable() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS pending_channel_frames (
  node_key TEXT NOT NULL,
  frame_id TEXT NOT NULL,
  channel_index INTEGER NOT NULL,
  frame BLOB NOT NULL,
  received_at_ms INTEGER NOT NULL,
  channel_name TEXT,
  channel_key TEXT,
  PRIMARY KEY (node_key, frame_id)
)
''');
  }

  Future<void> putPendingChannelFrame(PendingChannelFrame frame) async {
    await customStatement(
      'INSERT INTO pending_channel_frames '
      '(node_key, frame_id, channel_index, frame, received_at_ms, channel_name, channel_key) '
      'VALUES (?, ?, ?, ?, ?, ?, ?) '
      'ON CONFLICT(node_key, frame_id) DO UPDATE SET '
      'channel_name = excluded.channel_name, channel_key = excluded.channel_key',
      [
        frame.nodeKey,
        frame.id,
        frame.channelIndex,
        frame.frame,
        frame.receivedAt.millisecondsSinceEpoch,
        frame.channelName,
        frame.channelKey,
      ],
    );
  }

  Future<List<PendingChannelFrame>> readPendingChannelFrames(String nodeKey) =>
      _readPendingFrames(nodeKey, contactMessages: false);

  Future<List<PendingChannelFrame>> readPendingContactFrames(String nodeKey) =>
      _readPendingFrames(nodeKey, contactMessages: true);

  Future<List<PendingChannelFrame>> _readPendingFrames(
    String nodeKey, {
    required bool contactMessages,
  }) async {
    final slotFilter = contactMessages
        ? 'channel_index = ?'
        : 'channel_index <> ?';
    final rows = await customSelect(
      'SELECT * FROM pending_channel_frames WHERE node_key = ? AND $slotFilter '
      'ORDER BY received_at_ms, rowid',
      variables: [
        Variable<String>(nodeKey),
        const Variable<int>(PendingChannelFrame.contactMessageIndex),
      ],
    ).get();
    return [
      for (final row in rows)
        PendingChannelFrame(
          id: row.read<String>('frame_id'),
          nodeKey: row.read<String>('node_key'),
          channelIndex: row.read<int>('channel_index'),
          frame: row.read<Uint8List>('frame'),
          receivedAt: DateTime.fromMillisecondsSinceEpoch(row.read<int>('received_at_ms')),
          channelName: row.readNullable<String>('channel_name'),
          channelKey: row.readNullable<String>('channel_key'),
        ),
    ];
  }

  Future<void> removePendingChannelFrame(String nodeKey, String id) =>
      customStatement(
        'DELETE FROM pending_channel_frames WHERE node_key = ? AND frame_id = ?',
        [nodeKey, id],
      );

  Future<void> _ensureCliHistoryTables() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS companion_cli_history (
  node_key TEXT NOT NULL,
  entry_id TEXT NOT NULL,
  node_name TEXT NOT NULL,
  created_at_ms INTEGER NOT NULL,
  command TEXT NOT NULL,
  response TEXT,
  status TEXT NOT NULL,
  failure TEXT,
  PRIMARY KEY (node_key, entry_id)
)
''');
    await customStatement('CREATE INDEX IF NOT EXISTS companion_cli_timeline '
        'ON companion_cli_history(node_key, created_at_ms, entry_id)');
    await customStatement('''
CREATE TABLE IF NOT EXISTS repeater_cli_history (
  node_key TEXT NOT NULL,
  repeater_key TEXT NOT NULL,
  entry_id TEXT NOT NULL,
  node_name TEXT NOT NULL,
  repeater_name TEXT NOT NULL,
  created_at_ms INTEGER NOT NULL,
  entry_type TEXT NOT NULL,
  text TEXT NOT NULL,
  PRIMARY KEY (node_key, repeater_key, entry_id)
)
''');
    await customStatement('CREATE INDEX IF NOT EXISTS repeater_cli_timeline '
        'ON repeater_cli_history(node_key, repeater_key, created_at_ms, entry_id)');
  }

  Future<List<CompanionCliEntry>> readCompanionCliHistory() async {
    final rows = await customSelect('SELECT * FROM companion_cli_history '
        'ORDER BY created_at_ms, entry_id, node_key').get();
    return [for (final row in rows) CompanionCliEntry(
      id: row.read<String>('entry_id'), nodeKey: row.read<String>('node_key'),
      nodeName: row.read<String>('node_name'), command: row.read<String>('command'),
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.read<int>('created_at_ms')),
      response: row.readNullable<String>('response'), failure: row.readNullable<String>('failure'),
      status: CompanionCliStatus.values.firstWhere(
        (value) => value.name == row.read<String>('status'),
        orElse: () => CompanionCliStatus.disconnected),
    )];
  }

  Future<void> writeCompanionCliEntry(CompanionCliEntry entry) async {
    await customInsert('''
INSERT INTO companion_cli_history
  (node_key, entry_id, node_name, created_at_ms, command, response, status, failure)
VALUES (?, ?, ?, ?, ?, ?, ?, ?)
ON CONFLICT(node_key, entry_id) DO UPDATE SET
  node_name = excluded.node_name, created_at_ms = excluded.created_at_ms,
  command = excluded.command, response = excluded.response,
  status = excluded.status, failure = excluded.failure
''', variables: [Variable<String>(entry.nodeKey), Variable<String>(entry.id),
      Variable<String>(entry.nodeName), Variable<int>(entry.createdAt.millisecondsSinceEpoch),
      Variable<String>(entry.command), Variable<String>(entry.response),
      Variable<String>(entry.status.name), Variable<String>(entry.failure)]);
  }

  Future<void> clearCompanionCliHistory(String nodeKey) async {
    await customUpdate('DELETE FROM companion_cli_history WHERE node_key = ?',
      variables: [Variable<String>(nodeKey)], updateKind: UpdateKind.delete);
  }

  Future<List<RepeaterCliEntry>> readRepeaterCliHistory(String nodeKey, String repeaterKey) async {
    final rows = await customSelect('SELECT * FROM repeater_cli_history '
      'WHERE node_key = ? AND repeater_key = ? ORDER BY created_at_ms, rowid',
      variables: [Variable<String>(nodeKey), Variable<String>(repeaterKey)]).get();
    return [for (final row in rows) RepeaterCliEntry(
      id: row.read<String>('entry_id'), nodeKey: row.read<String>('node_key'),
      repeaterKey: row.read<String>('repeater_key'), nodeName: row.read<String>('node_name'),
      repeaterName: row.read<String>('repeater_name'), type: row.read<String>('entry_type'),
      text: row.read<String>('text'),
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.read<int>('created_at_ms')),
    )];
  }

  Future<void> writeRepeaterCliEntry(RepeaterCliEntry entry) async {
    await customInsert('''
INSERT INTO repeater_cli_history
  (node_key, repeater_key, entry_id, node_name, repeater_name, created_at_ms, entry_type, text)
VALUES (?, ?, ?, ?, ?, ?, ?, ?)
ON CONFLICT(node_key, repeater_key, entry_id) DO UPDATE SET text = excluded.text
''', variables: [Variable<String>(entry.nodeKey), Variable<String>(entry.repeaterKey),
      Variable<String>(entry.id), Variable<String>(entry.nodeName), Variable<String>(entry.repeaterName),
      Variable<int>(entry.createdAt.millisecondsSinceEpoch), Variable<String>(entry.type),
      Variable<String>(entry.text)]);
  }

  Future<void> clearRepeaterCliHistory(String nodeKey, String repeaterKey) async {
    await customUpdate('DELETE FROM repeater_cli_history WHERE node_key = ? AND repeater_key = ?',
      variables: [Variable<String>(nodeKey), Variable<String>(repeaterKey)], updateKind: UpdateKind.delete);
  }

  // The pairs of key and name that are one channel, app-wide, one row per
  // pair; `group_id` ties the rows of one channel. Tiny and rewritten whole.
  Future<void> _ensureChannelIdentitiesTable() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS channel_identities (
  group_id INTEGER NOT NULL,
  psk_id TEXT NOT NULL,
  name TEXT NOT NULL,
  PRIMARY KEY (psk_id, name)
)
''');
  }

  Future<List<ChannelIdentityRow>> readChannelIdentities() async {
    final rows = await customSelect(
      'SELECT group_id, psk_id, name FROM channel_identities '
      'ORDER BY group_id, psk_id, name',
    ).get();
    return [
      for (final row in rows)
        (
          groupId: row.read<int>('group_id'),
          pskId: row.read<String>('psk_id'),
          name: row.read<String>('name'),
        ),
    ];
  }

  /// Replaces the table with [rows], in one transaction.
  Future<void> replaceChannelIdentities(List<ChannelIdentityRow> rows) async {
    await batch((batch) {
      batch.customStatement('DELETE FROM channel_identities');
      for (final row in rows) {
        batch.customStatement(
          'INSERT INTO channel_identities (group_id, psk_id, name) '
          'VALUES (?, ?, ?)',
          [row.groupId, row.pskId, row.name],
        );
      }
    });
  }

  // The public keys the user linked as one contact, app-wide, one row per
  // key; `group_id` ties the rows of one contact. Tiny and rewritten whole.
  Future<void> _ensureContactIdentitiesTable() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS contact_identities (
  group_id INTEGER NOT NULL,
  public_key_hex TEXT NOT NULL PRIMARY KEY
)
''');
  }

  Future<List<ContactIdentityRow>> readContactIdentities() async {
    final rows = await customSelect(
      'SELECT group_id, public_key_hex FROM contact_identities '
      'ORDER BY group_id, public_key_hex',
    ).get();
    return [
      for (final row in rows)
        (
          groupId: row.read<int>('group_id'),
          publicKeyHex: row.read<String>('public_key_hex'),
        ),
    ];
  }

  /// Replaces the table with [rows], in one transaction.
  Future<void> replaceContactIdentities(List<ContactIdentityRow> rows) async {
    await batch((batch) {
      batch.customStatement('DELETE FROM contact_identities');
      for (final row in rows) {
        batch.customStatement(
          'INSERT INTO contact_identities (group_id, public_key_hex) '
          'VALUES (?, ?)',
          [row.groupId, row.publicKeyHex],
        );
      }
    });
  }

  Future<void> _ensureLegacyRejectedMessagesTable() async {
    // Pre-release builds already used schema version 1 before quarantine was
    // added. Keep that version, but repair those local databases in place.
    await customStatement('''
CREATE TABLE IF NOT EXISTS legacy_rejected_messages (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  kind INTEGER NOT NULL,
  storage_key TEXT NOT NULL,
  message_index INTEGER NULL,
  resolved_message_id TEXT NULL,
  raw_value TEXT NOT NULL,
  error_type TEXT NOT NULL,
  error_text TEXT NOT NULL,
  created_at_ms INTEGER NOT NULL,
  last_attempt_at_ms INTEGER NULL
)
''');
    await customStatement('''
CREATE INDEX IF NOT EXISTS legacy_rejected_location
ON legacy_rejected_messages (kind, storage_key, message_index)
''');
  }

  Future<void> _ensureContactLocationCacheTable() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS contact_location_cache (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  public_key_hex TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  contact_type INTEGER NOT NULL,
  real_latitude REAL NULL,
  real_longitude REAL NULL,
  estimated_latitude REAL NULL,
  estimated_longitude REAL NULL,
  anchor_public_keys_json TEXT NOT NULL DEFAULT '[]',
  anchor_latitudes_json TEXT NOT NULL DEFAULT '[]',
  anchor_longitudes_json TEXT NOT NULL DEFAULT '[]',
  high_confidence INTEGER NOT NULL DEFAULT 0,
  updated_at_ms INTEGER NOT NULL
)
''');
    await customStatement('''
CREATE INDEX IF NOT EXISTS contact_location_cache_type_estimated
ON contact_location_cache (contact_type, estimated_latitude, estimated_longitude)
''');
  }

  Future<void> _ensureHeardPacketsTable() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS heard_packets (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  heard_at_ms INTEGER NOT NULL,
  packet_type INTEGER NOT NULL,
  initial_hop BLOB NULL,
  last_hop BLOB NULL,
  region_hash BLOB NULL,
  path_hash_size INTEGER NOT NULL,
  snr REAL NULL,
  rssi INTEGER NULL,
  payload BLOB NOT NULL
)
''');
    await customStatement('''
CREATE INDEX IF NOT EXISTS heard_packets_time
ON heard_packets (heard_at_ms)
''');
    await customStatement('''
CREATE INDEX IF NOT EXISTS heard_packets_type_time
ON heard_packets (packet_type, heard_at_ms)
''');
    await customStatement('''
CREATE INDEX IF NOT EXISTS heard_packets_region_time
ON heard_packets (region_hash, heard_at_ms)
''');
  }

  Future<void> _ensureChannelRegionFilters() => customStatement('''
CREATE TABLE IF NOT EXISTS channel_region_filters (
  node_key TEXT NOT NULL,
  channel_id TEXT NOT NULL,
  hidden_regions TEXT NOT NULL,
  PRIMARY KEY (node_key, channel_id)
)
''');

  Future<String?> readChannelRegionFilter(String node, String channel) async {
    await _ensureChannelRegionFilters();
    final row = await customSelect(
      'SELECT hidden_regions FROM channel_region_filters WHERE node_key = ? AND channel_id = ?',
      variables: [Variable<String>(node), Variable<String>(channel)],
    ).getSingleOrNull();
    return row?.read<String>('hidden_regions');
  }

  Future<bool> importChannelRegionFilter(String node, String channel, String hidden) async {
    await _ensureChannelRegionFilters();
    final count = await customUpdate(
      'INSERT INTO channel_region_filters (node_key, channel_id, hidden_regions) VALUES (?, ?, ?) '
      'ON CONFLICT(node_key, channel_id) DO NOTHING',
      variables: [Variable<String>(node), Variable<String>(channel), Variable<String>(hidden)],
    );
    return count > 0;
  }

  Future<void> writeChannelRegionFilter(String node, String channel, String hidden) async {
    await _ensureChannelRegionFilters();
    await customStatement(
      'INSERT INTO channel_region_filters (node_key, channel_id, hidden_regions) VALUES (?, ?, ?) '
      'ON CONFLICT(node_key, channel_id) DO UPDATE SET hidden_regions = excluded.hidden_regions',
      [node, channel, hidden],
    );
  }

  /// Per-contact settings of one node: `name` names the setting and `value`
  /// holds it as text. The contact's flood region is the first of them. An
  /// auxiliary table like the two above, so a database that predates it
  /// gains it on the next open without a schema bump.
  Future<void> _ensureContactSettingsTable() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS contact_settings (
  node_key TEXT NOT NULL,
  contact_key TEXT NOT NULL,
  name TEXT NOT NULL,
  value TEXT NOT NULL,
  PRIMARY KEY (node_key, contact_key, name)
)
''');
  }

  /// The values of the setting [name] for every contact of [nodeKey], keyed
  /// by contact key.
  Future<Map<String, String>> readContactSettings(
    String nodeKey,
    String name,
  ) async {
    final rows = await customSelect(
      '''
SELECT contact_key, value
FROM contact_settings
WHERE node_key = ? AND name = ?
''',
      variables: [Variable<String>(nodeKey), Variable<String>(name)],
    ).get();
    return {
      for (final row in rows)
        row.read<String>('contact_key'): row.read<String>('value'),
    };
  }

  /// Only app-owned options; flood_region and future unrelated tenants stay out
  /// of the startup cache and out of codec-selection transactions.
  Future<List<ContactOptionRow>> readContactOptionRows() async {
    final names = contactOptionDefinitions.keys.toList();
    final rows = await customSelect(
      'SELECT node_key, contact_key, name, value FROM contact_settings '
      'WHERE name IN (${List.filled(names.length, '?').join(', ')})',
      variables: names.map((name) => Variable<String>(name)).toList(),
    ).get();
    return [
      for (final row in rows)
        ContactOptionRow(
          nodeKey: row.read<String>('node_key'),
          contactKey: row.read<String>('contact_key'),
          name: row.read<String>('name'),
          value: row.read<String>('value'),
        ),
    ];
  }

  /// Commit before deleting any source preferences. Existing SQL choices win
  /// on retry, including explicit false and empty quick-answer lists.
  Future<bool> importContactOptions(
    Iterable<ContactOptionRow> rows, {
    bool Function()? stillCurrent,
  }) => transaction(() async {
        if (stillCurrent?.call() == false) return false;
        for (final row in rows) {
          await customInsert(
            'INSERT INTO contact_settings (node_key, contact_key, name, value) '
            'VALUES (?, ?, ?, ?) ON CONFLICT(node_key, contact_key, name) DO NOTHING',
            variables: [
              Variable<String>(row.nodeKey),
              Variable<String>(row.contactKey),
              Variable<String>(row.name),
              Variable<String>(row.value),
            ],
          );
        }
        return true;
      });

  /// A codec selection is a single transaction, including disabling the other
  /// codecs. A null value deletes an option (for example a custom profile).
  Future<void> writeContactOptions(
    String nodeKey,
    String contactKey,
    Map<String, String?> values,
  ) => transaction(() async {
    for (final entry in values.entries) {
      if (entry.value == null) {
        await deleteContactSetting(nodeKey: nodeKey, contactKey: contactKey, name: entry.key);
      } else {
        await upsertContactSetting(
          nodeKey: nodeKey,
          contactKey: contactKey,
          name: entry.key,
          value: entry.value!,
        );
      }
    }
  });

  Future<void> upsertContactSetting({
    required String nodeKey,
    required String contactKey,
    required String name,
    required String value,
  }) async {
    await customInsert(
      '''
INSERT INTO contact_settings (node_key, contact_key, name, value)
VALUES (?, ?, ?, ?)
ON CONFLICT(node_key, contact_key, name) DO UPDATE SET value = excluded.value
''',
      variables: [
        Variable<String>(nodeKey),
        Variable<String>(contactKey),
        Variable<String>(name),
        Variable<String>(value),
      ],
    );
  }

  Future<void> deleteContactSetting({
    required String nodeKey,
    required String contactKey,
    required String name,
  }) async {
    await customUpdate(
      '''
DELETE FROM contact_settings
WHERE node_key = ? AND contact_key = ? AND name = ?
''',
      variables: [
        Variable<String>(nodeKey),
        Variable<String>(contactKey),
        Variable<String>(name),
      ],
    );
  }

  /// The nodes the app has heard of but no radio stores, one row per node
  /// holding the JSON `ContactDiscoveryStore` writes. The list is the app's,
  /// not a node's, so the table has no node column.
  Future<void> _ensureDiscoveredContactsTable() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS discovered_contacts (
  public_key_hex TEXT NOT NULL PRIMARY KEY,
  contact_json TEXT NOT NULL
)
''');
  }

  /// Every discovered contact's JSON, in the order the rows were first
  /// written: an update keeps its row, so this is the order the list keeps.
  Future<List<String>> readDiscoveredContacts() async {
    final rows = await customSelect(
      'SELECT contact_json FROM discovered_contacts ORDER BY rowid',
    ).get();
    return [for (final row in rows) row.read<String>('contact_json')];
  }

  /// Writes [upserts] (contact JSON by public key) and removes [deleteKeys],
  /// in one transaction.
  Future<void> writeDiscoveredContacts({
    required Map<String, String> upserts,
    required List<String> deleteKeys,
  }) async {
    if (upserts.isEmpty && deleteKeys.isEmpty) return;
    // One batch, one transaction, one round trip to the database isolate.
    await batch((batch) {
      for (final key in deleteKeys) {
        batch.customStatement(
          'DELETE FROM discovered_contacts WHERE public_key_hex = ?',
          [key],
        );
      }
      for (final entry in upserts.entries) {
        batch.customStatement(
          '''
INSERT INTO discovered_contacts (public_key_hex, contact_json)
VALUES (?, ?)
ON CONFLICT(public_key_hex) DO UPDATE SET contact_json = excluded.contact_json
''',
          [entry.key, entry.value],
        );
      }
    });
  }

  /// Adds [rows] from the former preference copy of the list. A row already
  /// in the table is newer than that copy and is kept.
  Future<void> importDiscoveredContacts(Map<String, String> rows) async {
    if (rows.isEmpty) return;
    await batch((batch) {
      for (final entry in rows.entries) {
        batch.customStatement(
          '''
INSERT INTO discovered_contacts (public_key_hex, contact_json)
VALUES (?, ?)
ON CONFLICT(public_key_hex) DO NOTHING
''',
          [entry.key, entry.value],
        );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // The collections a node keeps, formerly one preference blob each: the
  // contacts and channels of a node one row per item, a contact's path
  // history one row per contact, the delivery observations one row each,
  // and the small per-node collections (channel order and groups, contact
  // groups, communities, the node's name) as one JSON value per node and
  // name in `node_state`, app-wide values under the empty node key. Every
  // JSON is what the store always wrote; the columns are only what the
  // queries need.

  Future<void> _ensureNodeCollectionTables() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS node_contacts (
  node_key TEXT NOT NULL,
  contact_key TEXT NOT NULL,
  contact_json TEXT NOT NULL,
  PRIMARY KEY (node_key, contact_key)
)
''');
    await customStatement('''
CREATE TABLE IF NOT EXISTS node_channels (
  node_key TEXT NOT NULL,
  channel_index INTEGER NOT NULL,
  channel_json TEXT NOT NULL,
  PRIMARY KEY (node_key, channel_index)
)
''');
    await customStatement('''
CREATE TABLE IF NOT EXISTS contact_path_history (
  node_key TEXT NOT NULL,
  contact_key TEXT NOT NULL,
  history_json TEXT NOT NULL,
  PRIMARY KEY (node_key, contact_key)
)
''');
    await customStatement('''
CREATE TABLE IF NOT EXISTS delivery_observations (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  observation_json TEXT NOT NULL
)
''');
    await customStatement('''
CREATE TABLE IF NOT EXISTS node_state (
  node_key TEXT NOT NULL,
  name TEXT NOT NULL,
  value TEXT NOT NULL,
  PRIMARY KEY (node_key, name)
)
''');
  }

  /// A node's contacts, in the order their rows were first written: an
  /// update keeps its row, so this is the order the list keeps.
  Future<List<String>> readNodeContacts(String nodeKey) async {
    final rows = await customSelect(
      'SELECT contact_json FROM node_contacts WHERE node_key = ? ORDER BY rowid',
      variables: [Variable<String>(nodeKey)],
    ).get();
    return [for (final row in rows) row.read<String>('contact_json')];
  }

  /// Writes [upserts] (contact JSON by public key) and removes [deleteKeys]
  /// of one node, in one transaction.
  Future<void> writeNodeContacts({
    required String nodeKey,
    required Map<String, String> upserts,
    required List<String> deleteKeys,
  }) async {
    if (upserts.isEmpty && deleteKeys.isEmpty) return;
    await batch((batch) {
      for (final key in deleteKeys) {
        batch.customStatement(
          'DELETE FROM node_contacts WHERE node_key = ? AND contact_key = ?',
          [nodeKey, key],
        );
      }
      for (final entry in upserts.entries) {
        batch.customStatement(
          '''
INSERT INTO node_contacts (node_key, contact_key, contact_json)
VALUES (?, ?, ?)
ON CONFLICT(node_key, contact_key) DO UPDATE SET contact_json = excluded.contact_json
''',
          [nodeKey, entry.key, entry.value],
        );
      }
    });
  }

  /// A node's channels in slot order, as JSON.
  Future<List<String>> readNodeChannels(String nodeKey) async {
    final rows = await customSelect(
      '''
SELECT channel_json FROM node_channels
WHERE node_key = ? ORDER BY channel_index
''',
      variables: [Variable<String>(nodeKey)],
    ).get();
    return [for (final row in rows) row.read<String>('channel_json')];
  }

  Future<List<String>> readNodeChannelKeys() async {
    final rows = await customSelect('SELECT DISTINCT node_key FROM node_channels ORDER BY node_key').get();
    return [for (final row in rows) row.read<String>('node_key')];
  }

  Future<void> writeNodeChannels({
    required String nodeKey,
    required Map<int, String> upserts,
    required List<int> deleteIndexes,
  }) async {
    if (upserts.isEmpty && deleteIndexes.isEmpty) return;
    await batch((batch) {
      for (final index in deleteIndexes) {
        batch.customStatement(
          'DELETE FROM node_channels WHERE node_key = ? AND channel_index = ?',
          [nodeKey, index],
        );
      }
      for (final entry in upserts.entries) {
        batch.customStatement(
          '''
INSERT INTO node_channels (node_key, channel_index, channel_json)
VALUES (?, ?, ?)
ON CONFLICT(node_key, channel_index) DO UPDATE SET channel_json = excluded.channel_json
''',
          [nodeKey, entry.key, entry.value],
        );
      }
    });
  }

  /// A contact's path history for [nodeKey], or the shared row under the
  /// empty node key, which is where the histories written before the keys
  /// carried a node went: every node reads it until it saves its own.
  Future<String?> readPathHistory(String nodeKey, String contactKey) async {
    final rows = await customSelect(
      '''
SELECT node_key, history_json FROM contact_path_history
WHERE contact_key = ? AND node_key IN (?, '')
''',
      variables: [Variable<String>(contactKey), Variable<String>(nodeKey)],
    ).get();
    String? shared;
    for (final row in rows) {
      if (row.read<String>('node_key') == nodeKey) {
        return row.read<String>('history_json');
      }
      shared = row.read<String>('history_json');
    }
    return shared;
  }

  Future<void> writePathHistory({
    required String nodeKey,
    required String contactKey,
    required String historyJson,
  }) async {
    // Compare with the row inside SQLite, not with an in-memory last-save
    // cache: another writer, a deletion or a rollback may have changed it.
    // Changed snapshots still commit immediately; identical ones do no update.
    await customInsert(
      '''
INSERT INTO contact_path_history (node_key, contact_key, history_json)
VALUES (?, ?, ?)
ON CONFLICT(node_key, contact_key) DO UPDATE SET history_json = excluded.history_json
WHERE contact_path_history.history_json IS NOT excluded.history_json
''',
      variables: [
        Variable<String>(nodeKey),
        Variable<String>(contactKey),
        Variable<String>(historyJson),
      ],
    );
  }

  /// Removes the contact's history of [nodeKey] and the shared one.
  Future<void> deletePathHistory(String nodeKey, String contactKey) async {
    await customUpdate(
      '''
DELETE FROM contact_path_history
WHERE contact_key = ? AND node_key IN (?, '')
''',
      variables: [Variable<String>(contactKey), Variable<String>(nodeKey)],
      updateKind: UpdateKind.delete,
    );
  }

  /// Deletes only one radio's routes, retaining shared and real-radio histories.
  Future<void> clearPathHistoriesForNode(String nodeKey) => customUpdate(
    'DELETE FROM contact_path_history WHERE node_key = ?',
    variables: [Variable<String>(nodeKey)],
    updateKind: UpdateKind.delete,
  );

  Future<void> clearPathHistories() => customUpdate(
    'DELETE FROM contact_path_history',
    updateKind: UpdateKind.delete,
  );

  Future<List<String>> readDeliveryObservations() async {
    final rows = await customSelect(
      'SELECT observation_json FROM delivery_observations ORDER BY id',
    ).get();
    return [for (final row in rows) row.read<String>('observation_json')];
  }

  /// Replaces the observations with [observations], in one transaction; the
  /// service hands over its whole capped list.
  Future<void> replaceDeliveryObservations(
    List<String> observations, {
    bool reduceWrites = false,
  }) {
    final snapshot = List<String>.of(observations);
    // Off/On идут в одном порядке, включая смену профиля во время записи.
    final write = _deliveryObservationWrites.then((_) => reduceWrites
        ? _updateDeliveryObservations(snapshot)
        : _replaceDeliveryObservations(snapshot));
    _deliveryObservationWrites = write.catchError((Object error) {});
    return write;
  }

  Future<void> _replaceDeliveryObservations(List<String> observations) async {
    await batch((batch) {
      batch.customStatement('DELETE FROM delivery_observations');
      for (final observation in observations) {
        batch.customStatement(
          'INSERT INTO delivery_observations (observation_json) VALUES (?)',
          [observation],
        );
      }
    });
  }

  Future<void> _updateDeliveryObservations(List<String> observations) =>
      transaction(() async {
        // Актуальные строки в той же транзакции: кэша успешности записи нет.
        final rows = await customSelect(
          'SELECT id, observation_json FROM delivery_observations ORDER BY id',
        ).get();
        final plan = planDeliveryObservationWrite(
          [for (final row in rows) row.read<String>('observation_json')],
          observations,
        );
        if (plan.changedRows == 0) return;
        await batch((batch) {
          if (plan.removePrefixCount > 0) {
            batch.customStatement(
              'DELETE FROM delivery_observations WHERE id <= ?',
              [rows[plan.removePrefixCount - 1].read<int>('id')],
            );
          }
          for (final observation in plan.append) {
            batch.customStatement(
              'INSERT INTO delivery_observations (observation_json) VALUES (?)',
              [observation],
            );
          }
        });
      });

  Future<String?> readNodeState(String nodeKey, String name) async {
    final row = await customSelect(
      'SELECT value FROM node_state WHERE node_key = ? AND name = ?',
      variables: [Variable<String>(nodeKey), Variable<String>(name)],
    ).getSingleOrNull();
    return row?.read<String>('value');
  }

  /// The value named [name] of every node that has one, by node key.
  Future<Map<String, String>> readNodeStateByName(String name) async {
    final rows = await customSelect(
      'SELECT node_key, value FROM node_state WHERE name = ?',
      variables: [Variable<String>(name)],
    ).get();
    return {
      for (final row in rows)
        row.read<String>('node_key'): row.read<String>('value'),
    };
  }

  Future<void> writeNodeState({
    required String nodeKey,
    required String name,
    required String value,
  }) async {
    await customInsert(
      '''
INSERT INTO node_state (node_key, name, value) VALUES (?, ?, ?)
ON CONFLICT(node_key, name) DO UPDATE SET value = excluded.value
''',
      variables: [
        Variable<String>(nodeKey),
        Variable<String>(name),
        Variable<String>(value),
      ],
    );
  }

  Future<bool> replaceNodeStateIfUnchanged({
    required String nodeKey,
    required String name,
    required String? expected,
    required String value,
    required bool Function() stillCurrent,
  }) => transaction(() async {
    final previous = await readNodeState(nodeKey, name);
    if (previous != expected || !stillCurrent()) return false;
    await writeNodeState(nodeKey: nodeKey, name: name, value: value);
    return true;
  });

  Future<void> deleteNodeState(String nodeKey, String name) async {
    await customUpdate(
      'DELETE FROM node_state WHERE node_key = ? AND name = ?',
      variables: [Variable<String>(nodeKey), Variable<String>(name)],
      updateKind: UpdateKind.delete,
    );
  }

  /// Moves the preference form of the node collections over, once, in one
  /// transaction. A row already there wins: the transaction and the
  /// removal of the keys are two steps, and a launch cut short between them
  /// runs the move again against rows that are newer than the keys. The
  /// observations are taken only into an empty table, for the same reason.
  Future<void> importNodeCollections({
    required List<NodeContactRow> contacts,
    required List<NodeChannelRow> channels,
    required List<PathHistoryRow> histories,
    required List<String> observations,
    required List<NodeStateRow> state,
  }) async {
    await transaction(() async {
      // Batches inside the transaction: one round trip per batch instead of
      // one per row, and the count of the observations read between them.
      await batch((batch) {
        if (contacts.isEmpty && channels.isEmpty && histories.isEmpty) return;
        for (final row in contacts) {
          batch.customStatement(
            '''
INSERT INTO node_contacts (node_key, contact_key, contact_json)
VALUES (?, ?, ?)
ON CONFLICT(node_key, contact_key) DO NOTHING
''',
            [row.nodeKey, row.contactKey, row.contactJson],
          );
        }
        for (final row in channels) {
          batch.customStatement(
            '''
INSERT INTO node_channels (node_key, channel_index, channel_json)
VALUES (?, ?, ?)
ON CONFLICT(node_key, channel_index) DO NOTHING
''',
            [row.nodeKey, row.channelIndex, row.channelJson],
          );
        }
        for (final row in histories) {
          batch.customStatement(
            '''
INSERT INTO contact_path_history (node_key, contact_key, history_json)
VALUES (?, ?, ?)
ON CONFLICT(node_key, contact_key) DO NOTHING
''',
            [row.nodeKey, row.contactKey, row.historyJson],
          );
        }
      });
      if (observations.isNotEmpty) {
        final count = await customSelect(
          'SELECT COUNT(*) AS n FROM delivery_observations',
        ).getSingle();
        if (count.read<int>('n') == 0) {
          await batch((batch) {
            for (final observation in observations) {
              batch.customStatement(
                'INSERT INTO delivery_observations (observation_json) VALUES (?)',
                [observation],
              );
            }
          });
        }
      }
      await batch((batch) {
        for (final row in state) {
          batch.customStatement(
            '''
INSERT INTO node_state (node_key, name, value) VALUES (?, ?, ?)
ON CONFLICT(node_key, name) DO NOTHING
''',
            [row.nodeKey, row.name, row.value],
          );
        }
      });
    });
  }

  // ---------------------------------------------------------------------------
  // Wardrive: samples, sessions and upload records. One JSON per row plus the
  // columns the queries need; the store (WardriveSampleStore) owns the shapes.

  Future<void> _ensureWardriveTables() async {
    await customStatement('''
CREATE TABLE IF NOT EXISTS wardrive_samples (
  id TEXT NOT NULL PRIMARY KEY,
  timestamp_ms INTEGER NOT NULL,
  public_key_hex TEXT NOT NULL,
  ping_success INTEGER NULL,
  sample_json TEXT NOT NULL
)
''');
    await customStatement('''
CREATE INDEX IF NOT EXISTS wardrive_samples_time
ON wardrive_samples (timestamp_ms, id)
''');
    await customStatement('''
CREATE TABLE IF NOT EXISTS wardrive_sessions (
  start_time_ms INTEGER NOT NULL PRIMARY KEY,
  session_json TEXT NOT NULL
)
''');
    await customStatement('''
CREATE TABLE IF NOT EXISTS wardrive_uploads (
  sample_id TEXT NOT NULL,
  endpoint_url TEXT NOT NULL,
  uploaded_at_ms INTEGER NOT NULL,
  PRIMARY KEY (sample_id, endpoint_url)
)
''');
  }

  static const String _insertWardriveSampleSql = '''
INSERT INTO wardrive_samples
  (id, timestamp_ms, public_key_hex, ping_success, sample_json)
VALUES (?, ?, ?, ?, ?)
ON CONFLICT(id) DO NOTHING
''';

  static const String _insertWardriveSessionSql = '''
INSERT INTO wardrive_sessions (start_time_ms, session_json)
VALUES (?, ?)
ON CONFLICT(start_time_ms) DO NOTHING
''';

  static const String _trimWardriveSessionsSql = '''
DELETE FROM wardrive_sessions WHERE start_time_ms IN (
  SELECT start_time_ms FROM wardrive_sessions
  ORDER BY start_time_ms DESC LIMIT -1 OFFSET ?
)
''';

  static const String _deleteOrphanWardriveUploadsSql = '''
DELETE FROM wardrive_uploads
WHERE sample_id NOT IN (SELECT id FROM wardrive_samples)
''';

  List<Variable<Object>> _wardriveSampleVariables(WardriveSampleRow row) => [
    Variable<String>(row.id),
    Variable<int>(row.timestampMs),
    Variable<String>(row.publicKeyHex),
    Variable<int>(_pingSuccessColumn(row.pingSuccess)),
    Variable<String>(row.sampleJson),
  ];

  /// The same values as raw batch arguments.
  List<Object?> _wardriveSampleArguments(WardriveSampleRow row) => [
    row.id,
    row.timestampMs,
    row.publicKeyHex,
    _pingSuccessColumn(row.pingSuccess),
    row.sampleJson,
  ];

  static int? _pingSuccessColumn(bool? pingSuccess) => switch (pingSuccess) {
    null => null,
    true => 1,
    false => 0,
  };

  /// Stores one sample; false when its id is there already. The table is
  /// then trimmed to its [cap] newest samples and the upload records of
  /// whatever the trim removed go with them.
  Future<bool> insertWardriveSample(
    WardriveSampleRow row, {
    required int cap,
  }) async {
    return transaction(() async {
      final changes = await customUpdate(
        _insertWardriveSampleSql,
        variables: _wardriveSampleVariables(row),
        updateKind: UpdateKind.insert,
      );
      if (changes == 0) return false;
      await _trimWardriveSamples(cap);
      return true;
    });
  }

  /// Adds the samples of [rows] that are not there yet, in one transaction,
  /// and returns how many were added.
  Future<int> importWardriveSamples(
    List<WardriveSampleRow> rows, {
    required int cap,
  }) async {
    if (rows.isEmpty) return 0;
    return transaction(() async {
      // A batch reports no change counts, so the rows are counted around it.
      final before = await countWardriveSamples();
      await batch((batch) {
        for (final row in rows) {
          batch.customStatement(
            _insertWardriveSampleSql,
            _wardriveSampleArguments(row),
          );
        }
      });
      final added = await countWardriveSamples() - before;
      if (added > 0) await _trimWardriveSamples(cap);
      return added;
    });
  }

  Future<void> _trimWardriveSamples(int cap) async {
    await customUpdate(
      '''
DELETE FROM wardrive_samples WHERE id IN (
  SELECT id FROM wardrive_samples
  ORDER BY timestamp_ms DESC, id DESC LIMIT -1 OFFSET ?
)
''',
      variables: [Variable<int>(cap)],
      updateKind: UpdateKind.delete,
    );
    await _deleteOrphanWardriveUploads();
  }

  Future<void> _deleteOrphanWardriveUploads() async {
    await customUpdate(
      _deleteOrphanWardriveUploadsSql,
      updateKind: UpdateKind.delete,
    );
  }

  /// Sample JSON, newest first by the sample's own timestamp.
  Future<List<String>> readWardriveSamples({
    required int limit,
    int offset = 0,
  }) async {
    final rows = await customSelect(
      '''
SELECT sample_json FROM wardrive_samples
ORDER BY timestamp_ms DESC, id DESC LIMIT ? OFFSET ?
''',
      variables: [Variable<int>(limit), Variable<int>(offset)],
    ).get();
    return [for (final row in rows) row.read<String>('sample_json')];
  }

  Future<int> countWardriveSamples() async {
    final row = await customSelect(
      'SELECT COUNT(*) AS n FROM wardrive_samples',
    ).getSingle();
    return row.read<int>('n');
  }

  /// Removes the samples with [ids] and their upload records.
  Future<void> deleteWardriveSamples(List<String> ids) async {
    if (ids.isEmpty) return;
    await batch((batch) {
      const chunkSize = 400;
      for (var offset = 0; offset < ids.length; offset += chunkSize) {
        final end = offset + chunkSize < ids.length
            ? offset + chunkSize
            : ids.length;
        final chunk = ids.sublist(offset, end);
        final placeholders = List.filled(chunk.length, '?').join(',');
        batch.customStatement(
          'DELETE FROM wardrive_samples WHERE id IN ($placeholders)',
          chunk,
        );
      }
      batch.customStatement(_deleteOrphanWardriveUploadsSql);
    });
  }

  Future<void> clearWardriveData() async {
    await transaction(() async {
      await customUpdate(
        'DELETE FROM wardrive_uploads',
        updateKind: UpdateKind.delete,
      );
      await customUpdate(
        'DELETE FROM wardrive_samples',
        updateKind: UpdateKind.delete,
      );
      await customUpdate(
        'DELETE FROM wardrive_sessions',
        updateKind: UpdateKind.delete,
      );
    });
  }

  /// Stores a session under its start time (a second one with the same
  /// start is ignored) and keeps the [cap] newest.
  Future<void> insertWardriveSession({
    required int startTimeMs,
    required String sessionJson,
    required int cap,
  }) async {
    await transaction(() async {
      await customUpdate(
        _insertWardriveSessionSql,
        variables: [Variable<int>(startTimeMs), Variable<String>(sessionJson)],
        updateKind: UpdateKind.insert,
      );
      await customUpdate(
        _trimWardriveSessionsSql,
        variables: [Variable<int>(cap)],
        updateKind: UpdateKind.delete,
      );
    });
  }

  /// Session JSON, newest first.
  Future<List<String>> readWardriveSessions() async {
    final rows = await customSelect(
      'SELECT session_json FROM wardrive_sessions ORDER BY start_time_ms DESC',
    ).get();
    return [for (final row in rows) row.read<String>('session_json')];
  }

  Future<void> markWardriveUploaded({
    required String endpointUrl,
    required Iterable<String> sampleIds,
    required int uploadedAtMs,
  }) async {
    final ids = sampleIds.toList();
    if (ids.isEmpty) return;
    await transaction(() async {
      for (final id in ids) {
        await customUpdate(
          '''
INSERT INTO wardrive_uploads (sample_id, endpoint_url, uploaded_at_ms)
VALUES (?, ?, ?)
ON CONFLICT(sample_id, endpoint_url) DO NOTHING
''',
          variables: [
            Variable<String>(id),
            Variable<String>(endpointUrl),
            Variable<int>(uploadedAtMs),
          ],
          updateKind: UpdateKind.insert,
        );
      }
    });
  }

  /// Sample JSON of the samples that carry a reading and, unless
  /// [includeUploaded], have no upload record for [endpointUrl]; newest
  /// first, one page.
  Future<List<String>> readWardrivePendingUploads({
    required String endpointUrl,
    required bool includeUploaded,
    required int limit,
    required int offset,
  }) async {
    final rows = await customSelect(
      '''
SELECT s.sample_json FROM wardrive_samples s
WHERE s.ping_success IS NOT NULL
  AND (? = 1 OR NOT EXISTS (
    SELECT 1 FROM wardrive_uploads u
    WHERE u.sample_id = s.id AND u.endpoint_url = ?
  ))
ORDER BY s.timestamp_ms DESC, s.id DESC
LIMIT ? OFFSET ?
''',
      variables: [
        Variable<int>(includeUploaded ? 1 : 0),
        Variable<String>(endpointUrl),
        Variable<int>(limit),
        Variable<int>(offset),
      ],
    ).get();
    return [for (final row in rows) row.read<String>('sample_json')];
  }

  /// Moves the preference form of the wardrive data over, once, in one
  /// transaction: samples and sessions already in the tables win, an upload
  /// record is taken only for a sample that is there, and both tables are
  /// trimmed to their caps at the end.
  Future<void> importWardriveData({
    required List<WardriveSampleRow> samples,
    required List<({int startTimeMs, String sessionJson})> sessions,
    required List<({String sampleId, String endpointUrl})> uploads,
    required int sampleCap,
    required int sessionCap,
    required int uploadedAtMs,
  }) async {
    await transaction(() async {
      await batch((batch) {
        for (final row in samples) {
          batch.customStatement(
            _insertWardriveSampleSql,
            _wardriveSampleArguments(row),
          );
        }
        for (final session in sessions) {
          batch.customStatement(_insertWardriveSessionSql, [
            session.startTimeMs,
            session.sessionJson,
          ]);
        }
        for (final upload in uploads) {
          // The WHERE is what SQLite needs to parse an upsert over a SELECT.
          batch.customStatement(
            '''
INSERT INTO wardrive_uploads (sample_id, endpoint_url, uploaded_at_ms)
SELECT ?, ?, ? WHERE EXISTS (SELECT 1 FROM wardrive_samples WHERE id = ?)
ON CONFLICT(sample_id, endpoint_url) DO NOTHING
''',
            [upload.sampleId, upload.endpointUrl, uploadedAtMs, upload.sampleId],
          );
        }
      });
      await _trimWardriveSamples(sampleCap);
      await customUpdate(
        _trimWardriveSessionsSql,
        variables: [Variable<int>(sessionCap)],
        updateKind: UpdateKind.delete,
      );
    });
  }

  Future<bool> isLegacyMigrationComplete() async {
    final row = await (select(
      historyMetadata,
    )..where((row) => row.key.equals(_legacyMigrationKey))).getSingleOrNull();
    return row?.value == '1';
  }

  Future<void> markLegacyMigrationComplete() async {
    await into(historyMetadata).insertOnConflictUpdate(
      HistoryMetadataCompanion.insert(key: _legacyMigrationKey, value: '1'),
    );
  }

  Future<LegacyMessageMigrationWarning?> pendingLegacyMigrationWarning() async {
    final values = await _metadataValues({
      _legacyWarningPendingKey,
      _legacySkippedHistoriesKey,
      _legacySkippedMessagesKey,
    });
    if (values[_legacyWarningPendingKey] != '1') return null;
    return LegacyMessageMigrationWarning(
      skippedHistories:
          int.tryParse(values[_legacySkippedHistoriesKey] ?? '') ?? 0,
      skippedMessages:
          int.tryParse(values[_legacySkippedMessagesKey] ?? '') ?? 0,
    );
  }

  Future<void> acknowledgeLegacyMigrationWarning() async {
    await into(historyMetadata).insertOnConflictUpdate(
      HistoryMetadataCompanion.insert(
        key: _legacyWarningPendingKey,
        value: '0',
      ),
    );
  }

  String _adaptiveTxPowerKey(String nodeKey) => 'adaptive_tx_power:$nodeKey';

  Future<int?> readAdaptiveTxPowerBaseline(String nodeKey) async {
    final key = _adaptiveTxPowerKey(nodeKey);
    final values = await _metadataValues({key});
    return int.tryParse(values[key] ?? '');
  }

  Future<void> writeAdaptiveTxPowerBaseline(String nodeKey, int? power) async {
    final key = _adaptiveTxPowerKey(nodeKey);
    if (power == null) {
      await (delete(historyMetadata)..where((row) => row.key.equals(key))).go();
      return;
    }
    await into(historyMetadata).insertOnConflictUpdate(
      HistoryMetadataCompanion.insert(key: key, value: power.toString()),
    );
  }

  Future<Map<String, String>> _metadataValues(Set<String> keys) async {
    final query = select(historyMetadata)..where((row) => row.key.isIn(keys));
    return {for (final row in await query.get()) row.key: row.value};
  }

  Future<Set<String>> storageKeys(int kind) async {
    final query = selectOnly(historyMessages, distinct: true)
      ..addColumns([historyMessages.storageKey])
      ..where(historyMessages.kind.equals(kind));
    return (await query.get())
        .map((row) => row.read(historyMessages.storageKey)!)
        .toSet();
  }

  Future<Set<String>> markerStorageKeys(int kind) async {
    final query = selectOnly(historyMessages, distinct: true)
      ..addColumns([historyMessages.storageKey])
      ..where(
        historyMessages.kind.equals(kind) &
            historyMessages.containsMarker.equals(true),
      );
    return (await query.get())
        .map((row) => row.read(historyMessages.storageKey)!)
        .toSet();
  }

  Future<List<String>> readMessageJson(int kind, String storageKey) async {
    final query = select(historyMessages)
      ..where(
        (row) => row.kind.equals(kind) & row.storageKey.equals(storageKey),
      )
      ..orderBy([
        (row) => OrderingTerm.asc(row.timelineAtMs),
        (row) => OrderingTerm.asc(row.messageId),
      ]);
    return (await query.get()).map((row) => row.messageJson).toList();
  }

  // The same four reads over several storage keys at once: a channel's
  // history lies under the key of every name it has had. One key takes the
  // single-key query, whose plan the indexes were built for.

  Future<List<String>> readMessageJsonForKeys(
    int kind,
    List<String> storageKeys,
  ) async {
    if (storageKeys.isEmpty) return const [];
    if (storageKeys.length == 1) return readMessageJson(kind, storageKeys.single);
    final query = select(historyMessages)
      ..where(
        (row) => row.kind.equals(kind) & row.storageKey.isIn(storageKeys),
      )
      ..orderBy([
        (row) => OrderingTerm.asc(row.timelineAtMs),
        (row) => OrderingTerm.asc(row.messageId),
      ]);
    return (await query.get()).map((row) => row.messageJson).toList();
  }

  Future<List<String>> readLatestMessageJsonForKeys(
    int kind,
    List<String> storageKeys, {
    required int limit,
  }) async {
    if (limit <= 0 || storageKeys.isEmpty) return const [];
    if (storageKeys.length == 1) {
      return readLatestMessageJson(kind, storageKeys.single, limit: limit);
    }
    final query = select(historyMessages)
      ..where(
        (row) => row.kind.equals(kind) & row.storageKey.isIn(storageKeys),
      )
      ..orderBy([
        (row) => OrderingTerm.desc(row.timelineAtMs),
        (row) => OrderingTerm.desc(row.messageId),
      ])
      ..limit(limit);
    return (await query.get()).reversed.map((row) => row.messageJson).toList();
  }

  Future<List<String>> readMessageJsonBeforeForKeys(
    int kind,
    List<String> storageKeys, {
    required MessageHistoryCursor cursor,
    required int limit,
  }) async {
    if (limit <= 0 || storageKeys.isEmpty) return const [];
    if (storageKeys.length == 1) {
      return readMessageJsonBefore(
        kind,
        storageKeys.single,
        cursor: cursor,
        limit: limit,
      );
    }
    final query = select(historyMessages)
      ..where(
        (row) =>
            row.kind.equals(kind) &
            row.storageKey.isIn(storageKeys) &
            (row.timelineAtMs.isSmallerThanValue(cursor.timelineAtMs) |
                (row.timelineAtMs.equals(cursor.timelineAtMs) &
                    row.messageId.isSmallerThanValue(cursor.messageId))),
      )
      ..orderBy([
        (row) => OrderingTerm.desc(row.timelineAtMs),
        (row) => OrderingTerm.desc(row.messageId),
      ])
      ..limit(limit);
    return (await query.get()).reversed.map((row) => row.messageJson).toList();
  }

  Future<List<String>> readMessageJsonAfterForKeys(
    int kind,
    List<String> storageKeys, {
    required MessageHistoryCursor cursor,
    required int limit,
  }) async {
    if (limit <= 0 || storageKeys.isEmpty) return const [];
    if (storageKeys.length == 1) {
      return readMessageJsonAfter(
        kind,
        storageKeys.single,
        cursor: cursor,
        limit: limit,
      );
    }
    final query = select(historyMessages)
      ..where(
        (row) =>
            row.kind.equals(kind) &
            row.storageKey.isIn(storageKeys) &
            (row.timelineAtMs.isBiggerThanValue(cursor.timelineAtMs) |
                (row.timelineAtMs.equals(cursor.timelineAtMs) &
                    row.messageId.isBiggerThanValue(cursor.messageId))),
      )
      ..orderBy([
        (row) => OrderingTerm.asc(row.timelineAtMs),
        (row) => OrderingTerm.asc(row.messageId),
      ])
      ..limit(limit);
    return (await query.get()).map((row) => row.messageJson).toList();
  }

  Future<List<String>> searchMessageJsonForKeys(
    int kind,
    List<String> storageKeys,
    String normalizedQuery,
  ) async {
    if (storageKeys.isEmpty) return const [];
    if (storageKeys.length == 1) {
      return searchMessageJson(kind, storageKeys.single, normalizedQuery);
    }
    final query = select(historyMessages)
      ..where(
        (row) =>
            row.kind.equals(kind) &
            row.storageKey.isIn(storageKeys) &
            row.searchText.contains(normalizedQuery),
      )
      ..orderBy([
        (row) => OrderingTerm.asc(row.timelineAtMs),
        (row) => OrderingTerm.asc(row.messageId),
      ]);
    return (await query.get()).map((row) => row.messageJson).toList();
  }

  Future<List<String>> readLatestMessageJson(
    int kind,
    String storageKey, {
    required int limit,
  }) async {
    if (limit <= 0) return const [];
    final query = select(historyMessages)
      ..where(
        (row) => row.kind.equals(kind) & row.storageKey.equals(storageKey),
      )
      ..orderBy([
        (row) => OrderingTerm.desc(row.timelineAtMs),
        (row) => OrderingTerm.desc(row.messageId),
      ])
      ..limit(limit);
    return (await query.get()).reversed.map((row) => row.messageJson).toList();
  }

  Future<List<String>> readMessageJsonBefore(
    int kind,
    String storageKey, {
    required MessageHistoryCursor cursor,
    required int limit,
  }) async {
    if (limit <= 0) return const [];
    final query = select(historyMessages)
      ..where(
        (row) =>
            row.kind.equals(kind) &
            row.storageKey.equals(storageKey) &
            (row.timelineAtMs.isSmallerThanValue(cursor.timelineAtMs) |
                (row.timelineAtMs.equals(cursor.timelineAtMs) &
                    row.messageId.isSmallerThanValue(cursor.messageId))),
      )
      ..orderBy([
        (row) => OrderingTerm.desc(row.timelineAtMs),
        (row) => OrderingTerm.desc(row.messageId),
      ])
      ..limit(limit);
    return (await query.get()).reversed.map((row) => row.messageJson).toList();
  }

  Future<List<String>> readMessageJsonAfter(
    int kind,
    String storageKey, {
    required MessageHistoryCursor cursor,
    required int limit,
  }) async {
    if (limit <= 0) return const [];
    final query = select(historyMessages)
      ..where(
        (row) =>
            row.kind.equals(kind) &
            row.storageKey.equals(storageKey) &
            (row.timelineAtMs.isBiggerThanValue(cursor.timelineAtMs) |
                (row.timelineAtMs.equals(cursor.timelineAtMs) &
                    row.messageId.isBiggerThanValue(cursor.messageId))),
      )
      ..orderBy([
        (row) => OrderingTerm.asc(row.timelineAtMs),
        (row) => OrderingTerm.asc(row.messageId),
      ])
      ..limit(limit);
    return (await query.get()).map((row) => row.messageJson).toList();
  }

  Future<List<String>> searchMessageJson(
    int kind,
    String storageKey,
    String normalizedQuery,
  ) async {
    final query = select(historyMessages)
      ..where(
        (row) =>
            row.kind.equals(kind) &
            row.storageKey.equals(storageKey) &
            row.searchText.contains(normalizedQuery),
      )
      ..orderBy([
        (row) => OrderingTerm.asc(row.timelineAtMs),
        (row) => OrderingTerm.asc(row.messageId),
      ]);
    return (await query.get()).map((row) => row.messageJson).toList();
  }

  Future<List<ContactLocationCacheRecord>> readContactLocationCache() async {
    final rows = await customSelect('''
SELECT public_key_hex,
       name,
       contact_type,
       real_latitude,
       real_longitude,
       estimated_latitude,
       estimated_longitude,
       anchor_public_keys_json,
       anchor_latitudes_json,
       anchor_longitudes_json,
       high_confidence,
       updated_at_ms
FROM contact_location_cache
''').get();
    return rows.map((row) {
      return ContactLocationCacheRecord(
        publicKeyHex: row.read<String>('public_key_hex'),
        name: row.read<String>('name'),
        contactType: row.read<int>('contact_type'),
        realLatitude: row.readNullable<double>('real_latitude'),
        realLongitude: row.readNullable<double>('real_longitude'),
        estimatedLatitude: row.readNullable<double>('estimated_latitude'),
        estimatedLongitude: row.readNullable<double>('estimated_longitude'),
        anchorPublicKeysJson: row.read<String>('anchor_public_keys_json'),
        anchorLatitudesJson: row.read<String>('anchor_latitudes_json'),
        anchorLongitudesJson: row.read<String>('anchor_longitudes_json'),
        highConfidence: row.read<int>('high_confidence') != 0,
        updatedAtMs: row.read<int>('updated_at_ms'),
      );
    }).toList();
  }

  Future<void> upsertContactLocationCache(
    List<ContactLocationCacheUpsert> rows,
  ) async {
    if (rows.isEmpty) return;
    await transaction(() async {
      for (final row in rows) {
        await customInsert(
          '''
INSERT INTO contact_location_cache (
  public_key_hex,
  name,
  contact_type,
  real_latitude,
  real_longitude,
  estimated_latitude,
  estimated_longitude,
  anchor_public_keys_json,
  anchor_latitudes_json,
  anchor_longitudes_json,
  high_confidence,
  updated_at_ms
) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
ON CONFLICT(public_key_hex) DO UPDATE SET
  name = excluded.name,
  contact_type = excluded.contact_type,
  real_latitude = excluded.real_latitude,
  real_longitude = excluded.real_longitude,
  estimated_latitude = excluded.estimated_latitude,
  estimated_longitude = excluded.estimated_longitude,
  anchor_public_keys_json = excluded.anchor_public_keys_json,
  anchor_latitudes_json = excluded.anchor_latitudes_json,
  anchor_longitudes_json = excluded.anchor_longitudes_json,
  high_confidence = excluded.high_confidence,
  updated_at_ms = excluded.updated_at_ms
''',
          variables: [
            Variable<String>(row.publicKeyHex),
            Variable<String>(row.name),
            Variable<int>(row.contactType),
            Variable<double>(row.realLatitude),
            Variable<double>(row.realLongitude),
            Variable<double>(row.estimatedLatitude),
            Variable<double>(row.estimatedLongitude),
            Variable<String>(row.anchorPublicKeysJson),
            Variable<String>(row.anchorLatitudesJson),
            Variable<String>(row.anchorLongitudesJson),
            Variable<int>(row.highConfidence ? 1 : 0),
            Variable<int>(row.updatedAtMs),
          ],
        );
      }
    });
  }

  /// Drops the estimates of [publicKeyHexes]. A row that holds none is left
  /// as it is, its `updated_at_ms` included: the caller names the keys that
  /// became located, not the ones known to carry a guess.
  Future<void> clearContactLocationEstimatesForKeys(
    Iterable<String> publicKeyHexes,
  ) async {
    final keys = publicKeyHexes
        .map((key) => key.toLowerCase())
        .where((key) => key.isNotEmpty)
        .toSet()
        .toList(growable: false);
    if (keys.isEmpty) return;
    const chunkSize = 400;
    for (var offset = 0; offset < keys.length; offset += chunkSize) {
      final end = offset + chunkSize < keys.length
          ? offset + chunkSize
          : keys.length;
      final chunk = keys.sublist(offset, end);
      final placeholders = List.filled(chunk.length, '?').join(',');
      await customUpdate(
        '''
UPDATE contact_location_cache
SET estimated_latitude = NULL,
    estimated_longitude = NULL,
    anchor_public_keys_json = '[]',
    anchor_latitudes_json = '[]',
    anchor_longitudes_json = '[]',
    high_confidence = 0,
    updated_at_ms = ?
WHERE public_key_hex IN ($placeholders)
  AND estimated_latitude IS NOT NULL
''',
        variables: [
          Variable<int>(DateTime.now().millisecondsSinceEpoch),
          for (final key in chunk) Variable<String>(key),
        ],
      );
    }
  }

  Future<void> insertHeardPackets(List<HeardPacketInsert> packets) async {
    if (packets.isEmpty) return;
    await transaction(() async {
      for (final packet in packets) {
        await customInsert(
          '''
INSERT INTO heard_packets (
  heard_at_ms,
  packet_type,
  initial_hop,
  last_hop,
  region_hash,
  path_hash_size,
  snr,
  rssi,
  payload
) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
''',
          variables: [
            Variable<int>(packet.heardAtMs),
            Variable<int>(packet.packetType),
            Variable<Uint8List>(packet.initialHop),
            Variable<Uint8List>(packet.lastHop),
            Variable<Uint8List>(packet.regionHash),
            Variable<int>(packet.pathHashSize),
            Variable<double>(packet.snr),
            Variable<int>(packet.rssi),
            Variable<Uint8List>(packet.payload),
          ],
        );
      }
    });
  }

  Future<List<HeardPacketRecord>> readLatestHeardPackets({
    required int limit,
  }) async {
    if (limit <= 0) return const [];
    final rows = await customSelect(
      '''
SELECT id,
       heard_at_ms,
       packet_type,
       initial_hop,
       last_hop,
       region_hash,
       path_hash_size,
       snr,
       rssi,
       payload
FROM heard_packets
ORDER BY heard_at_ms DESC, id DESC
LIMIT ?
''',
      variables: [Variable<int>(limit)],
    ).get();
    return rows.map((row) {
      return HeardPacketRecord(
        id: row.read<int>('id'),
        heardAtMs: row.read<int>('heard_at_ms'),
        packetType: row.read<int>('packet_type'),
        initialHop: row.readNullable<Uint8List>('initial_hop'),
        lastHop: row.readNullable<Uint8List>('last_hop'),
        regionHash: row.readNullable<Uint8List>('region_hash'),
        pathHashSize: row.read<int>('path_hash_size'),
        snr: row.readNullable<double>('snr'),
        rssi: row.readNullable<int>('rssi'),
        payload: row.read<Uint8List>('payload'),
      );
    }).toList();
  }

  Future<MessageHistorySummaryRow?> readDirectSummary(String storageKey) async {
    return (await readDirectSummaries([storageKey]))[storageKey];
  }

  Future<Map<String, MessageHistorySummaryRow>> readDirectSummaries(
    Iterable<String> storageKeys,
  ) async {
    final keys = storageKeys.toSet().toList(growable: false);
    if (keys.isEmpty) return const {};

    final result = <String, MessageHistorySummaryRow>{};
    const chunkSize = 400;
    for (var offset = 0; offset < keys.length; offset += chunkSize) {
      final end = offset + chunkSize < keys.length
          ? offset + chunkSize
          : keys.length;
      final chunk = keys.sublist(offset, end);
      final placeholders = List.filled(chunk.length, '?').join(',');
      final query = customSelect(
        '''
SELECT grouped.storage_key,
       grouped.message_count,
       latest.timeline_at_ms AS latest_timestamp_ms,
       latest.raw_text AS latest_raw_text
FROM (
  SELECT storage_key, COUNT(*) AS message_count
  FROM history_messages
  WHERE kind = 0
    AND is_cli = 0
    AND storage_key IN ($placeholders)
  GROUP BY storage_key
) AS grouped
JOIN history_messages AS latest
  ON latest.id = (
    SELECT candidate.id
    FROM history_messages AS candidate
    WHERE candidate.kind = 0
      AND candidate.is_cli = 0
      AND candidate.storage_key = grouped.storage_key
    ORDER BY candidate.timeline_at_ms DESC, candidate.message_id DESC
    LIMIT 1
  )
''',
        variables: [for (final key in chunk) Variable<String>(key)],
        readsFrom: {historyMessages},
      );
      for (final row in await query.get()) {
        result[row.read<String>('storage_key')] = MessageHistorySummaryRow(
          messageCount: row.read<int>('message_count'),
          latestTimestampMs: row.read<int>('latest_timestamp_ms'),
          latestRawText: row.read<String>('latest_raw_text'),
        );
      }
    }
    return result;
  }

  /// Appends missing messages, leaving existing IDs and their local metadata.
  Future<HistoryBackupWrite> mergeBackupMessages(
    List<HistoryBackupBatch> histories, {
    required bool Function() stillCurrent,
  }) => transaction(() async {
    void checkDestination() {
      if (!stillCurrent()) throw StateError('Backup history destination changed');
    }

    checkDestination();
    var added = 0;
    final keys = <int, Set<String>>{};
    final markerKeys = <String>{};
    for (final history in histories) {
      checkDestination();
      final idColumn = historyMessages.messageId;
      final query = selectOnly(historyMessages)
        ..addColumns([idColumn])
        ..where(
          historyMessages.kind.equals(history.kind) &
              historyMessages.storageKey.isIn([history.key, ...history.aliases]),
        );
      final ids = (await query.map((row) => row.read(idColumn)!).get()).toSet();
      final occurrences = <String, int>{};
      final rows = <HistoryMessagesCompanion>[];
      for (final message in history.messages) {
        final storedId = message['messageId'] as String?;
        final id = storedId == null || storedId.isEmpty
            ? _messageIdFor(message, occurrences)
            : storedId;
        if (!ids.add(id)) continue;
        final row = _companionFor(
          history.kind,
          history.key,
          message,
          messageId: id,
        );
        rows.add(row);
        if (history.kind == 0 && row.containsMarker.value) {
          markerKeys.add(history.key);
        }
      }
      if (rows.isEmpty) continue;
      await batch((batch) => batch.insertAll(historyMessages, rows));
      added += rows.length;
      (keys[history.kind] ??= {}).add(history.key);
    }
    checkDestination();
    return (added: added, keys: keys, directMarkerKeys: markerKeys);
  });

  /// Patch selected rows against the current database snapshot. Unrelated
  /// arrivals in the same name-keyed bucket cannot be removed by a rewrite.
  Future<bool> rewriteChannelHistoryRows(
    List<String> keys,
    Map<String, dynamic>? Function(Map<String, dynamic>) rewrite,
  ) => transaction(() async {
    if (keys.isEmpty) return false;
    final query = select(historyMessages)
      ..where((row) => row.kind.equals(1) & row.storageKey.isIn(keys));
    var changed = false;
    for (final row in await query.get()) {
      final raw = jsonDecode(row.messageJson) as Map<String, dynamic>;
      final updated = rewrite(raw);
      if (identical(updated, raw)) continue;
      if (updated == null) {
        await (delete(historyMessages)..where((item) => item.id.equals(row.id))).go();
      } else {
        await upsertMessages(1, row.storageKey, [updated]);
      }
      changed = true;
    }
    return changed;
  });

  /// Backfill only rows whose original channel identity was not yet recorded.
  Future<void> bindLegacyChannelHistory(
    List<String> keys, String pskId, String name,
  ) async {
    if (keys.isEmpty) return;
    final placeholders = List.filled(keys.length, '?').join(',');
    await customStatement('''
UPDATE history_messages
SET message_json = json_set(message_json,
  '\$.historyChannelPskId', ?, '\$.historyChannelName', ?)
WHERE kind = 1 AND storage_key IN ($placeholders)
  AND json_type(message_json, '\$.historyChannelPskId') IS NULL
  AND json_type(message_json, '\$.historyChannelName') IS NULL
''', [pskId, name, ...keys]);
  }

  /// Update an existing publication in another node's channel history. Lookup
  /// and metadata merge share a transaction, so concurrent copies cannot lose paths.
  Future<bool> mergeChannelHistoryDuplicate({
    required List<String> storageKeys,
    required int timestampMs,
    required String senderName,
    required bool Function(Map<String, dynamic>) matches,
    required Map<String, dynamic> Function(Map<String, dynamic>) merge,
    bool Function()? canApply,
  }) => transaction(() async {
    if (storageKeys.isEmpty) return false;
    final query = select(historyMessages)
      ..where((row) =>
          row.kind.equals(1) &
          row.storageKey.isIn(storageKeys) &
          row.timestampMs.equals(timestampMs) &
          row.senderName.equals(senderName))
      ..orderBy([
        (row) => OrderingTerm.asc(row.receivedAtMs),
        (row) => OrderingTerm.asc(row.storageKey),
        (row) => OrderingTerm.asc(row.messageId),
      ]);
    for (final row in await query.get()) {
      final stored = jsonDecode(row.messageJson) as Map<String, dynamic>;
      if (!matches(stored)) continue;
      if (canApply?.call() == false) {
        throw StateError('Channel receive context changed');
      }
      await upsertMessages(1, row.storageKey, [merge(stored)]);
      if (canApply?.call() == false) {
        throw StateError('Channel receive context changed');
      }
      return true;
    }
    return false;
  });

  Future<bool> upsertMessages(
    int kind,
    String storageKey,
    List<Map<String, dynamic>> messages,
  ) async {
    if (messages.isEmpty) return false;
    final companions = _companionsFor(kind, storageKey, messages);
    // The conflict target is the identity index, named explicitly. Drift's
    // default target is the primary key, and `id` is autoincrement and absent
    // on insert, so a second save of one message never conflicted on it: it
    // tripped the unique identity index instead, the batch failed, and no
    // update of an existing row ever reached the disk.
    await batch((batch) {
      for (final companion in companions) {
        batch.insert(
          historyMessages,
          companion,
          onConflict: DoUpdate(
            (_) => companion,
            target: [
              historyMessages.kind,
              historyMessages.storageKey,
              historyMessages.messageId,
            ],
          ),
        );
      }
    });
    return companions.any((companion) => companion.containsMarker.value);
  }

  /// Patches only rule metadata on rows that still belong to channel history.
  Future<void> updateChannelRuleVerdicts(ChannelRuleVerdictUpdates updates) =>
      batch((batch) {
        for (final channel in updates.entries) {
          for (final row in channel.value.entries) {
            final reason = row.value?.reason.name;
            final detail = row.value?.detail;
            batch.customStatement(
              _updateChannelRuleVerdictSql,
              [reason, reason, detail, channel.key, row.key,
                LegacySenderBlocker.instance.enabled ? 1 : 0, reason, detail],
            );
          }
        }
      });

  static const _updateChannelRuleVerdictSql = r'''
UPDATE history_messages
SET message_json = CASE WHEN ? IS NULL
  THEN json_remove(message_json, '$.filterReason', '$.filterDetail')
  ELSE json_set(message_json, '$.filterReason', ?, '$.filterDetail', ?)
END
WHERE kind = 1 AND storage_key = ? AND message_id = ? AND is_outgoing = 0
  AND (? = 0 OR COALESCE(json_extract(message_json, '$.wasBlocked'), 0) = 0)
  AND COALESCE(json_extract(message_json, '$.filterRestored'), 0) = 0
  AND COALESCE(json_extract(message_json, '$.filterReason'), '')
      IN ('', 'textRule', 'senderRule')
  AND (json_extract(message_json, '$.filterReason') IS NOT ?
       OR json_extract(message_json, '$.filterDetail') IS NOT ?)
''';

  Future<bool> replaceMessages(
    int kind,
    String storageKey,
    List<Map<String, dynamic>> messages,
  ) async {
    var containsMarker = false;
    await transaction(() async {
      await removeHistory(kind, storageKey);
      if (messages.isEmpty) return;
      final companions = _companionsFor(kind, storageKey, messages);
      containsMarker = companions.any(
        (companion) => companion.containsMarker.value,
      );
      await batch((batch) {
        batch.insertAll(historyMessages, companions);
      });
    });
    return containsMarker;
  }

  Future<MessageHistoryState> deleteMessage(
    int kind,
    String storageKey,
    String messageId,
  ) async {
    await (delete(historyMessages)..where(
          (row) =>
              row.kind.equals(kind) &
              row.storageKey.equals(storageKey) &
              row.messageId.equals(messageId),
        ))
        .go();
    final state = await customSelect(
      '''
SELECT COUNT(*) AS message_count,
       COALESCE(MAX(CASE WHEN contains_marker THEN 1 ELSE 0 END), 0)
         AS contains_marker
FROM history_messages
WHERE kind = ? AND storage_key = ?
''',
      variables: [Variable<int>(kind), Variable<String>(storageKey)],
      readsFrom: {historyMessages},
    ).getSingle();
    return MessageHistoryState(
      hasMessages: state.read<int>('message_count') > 0,
      containsMarker: state.read<int>('contains_marker') != 0,
    );
  }

  Future<void> importLegacyHistories(
    List<LegacyMessageHistoryEntry> histories, {
    void Function(LegacyMessageHistoryProgress progress)? onProgress,
    LegacyMessageValidator? validateMessage,
    int chunkSize = 200,
  }) async {
    if (chunkSize <= 0) throw ArgumentError.value(chunkSize, 'chunkSize');
    var processedMessages = 0;
    var skippedHistories = 0;
    var skippedMessages = 0;
    await transaction(() async {
      for (
        var historyIndex = 0;
        historyIndex < histories.length;
        historyIndex++
      ) {
        final history = histories[historyIndex];
        late final List<dynamic> decoded;
        try {
          final value = history.jsonValue;
          final parsed = value == null ? null : jsonDecode(value);
          if (parsed is! List<dynamic>) {
            throw const FormatException('History entry is not a JSON array');
          }
          decoded = parsed;
        } catch (error, stackTrace) {
          if (_isFatalLegacyDataError(error)) rethrow;
          skippedHistories++;
          await into(legacyRejectedMessages).insert(
            _rejectedCompanion(
              history: history,
              messageIndex: null,
              resolvedMessageId: null,
              rawValue: history.rawValue,
              error: error,
            ),
          );
          _logSkippedLegacyData(history.storageKey, null, error, stackTrace);
          onProgress?.call(
            LegacyMessageHistoryProgress(
              completedHistories: historyIndex + 1,
              totalHistories: histories.length,
              processedMessages: processedMessages,
              skippedHistories: skippedHistories,
              skippedMessages: skippedMessages,
            ),
          );
          await Future<void>.delayed(Duration.zero);
          continue;
        }
        final fallbackOccurrences = <String, int>{};
        for (var offset = 0; offset < decoded.length; offset += chunkSize) {
          final end = offset + chunkSize < decoded.length
              ? offset + chunkSize
              : decoded.length;
          final companions = <HistoryMessagesCompanion>[];
          final rejected = <LegacyRejectedMessagesCompanion>[];
          for (var index = offset; index < end; index++) {
            final entry = decoded[index];
            String? resolvedMessageId;
            try {
              if (entry is! Map<String, dynamic>) {
                throw const FormatException('History message is not an object');
              }
              final message = Map<String, dynamic>.from(entry);
              resolvedMessageId = _messageIdFor(
                message,
                fallbackOccurrences,
              );
              validateMessage?.call(history.kind, message);
              companions.add(
                _companionFor(
                  history.kind,
                  history.storageKey,
                  message,
                  messageId: resolvedMessageId,
                ),
              );
            } catch (error, stackTrace) {
              if (_isFatalLegacyDataError(error)) rethrow;
              skippedMessages++;
              rejected.add(
                _rejectedCompanion(
                  history: history,
                  messageIndex: index,
                  resolvedMessageId: resolvedMessageId,
                  rawValue: _safeRawLegacyValue(entry),
                  error: error,
                ),
              );
              _logSkippedLegacyData(
                history.storageKey,
                index,
                error,
                stackTrace,
              );
            }
          }
          if (companions.isNotEmpty || rejected.isNotEmpty) {
            await batch((batch) {
              if (companions.isNotEmpty) {
                batch.insertAll(historyMessages, companions);
              }
              if (rejected.isNotEmpty) {
                batch.insertAll(legacyRejectedMessages, rejected);
              }
            });
          }
          processedMessages += end - offset;
          onProgress?.call(
            LegacyMessageHistoryProgress(
              completedHistories: historyIndex,
              totalHistories: histories.length,
              processedMessages: processedMessages,
              skippedHistories: skippedHistories,
              skippedMessages: skippedMessages,
            ),
          );
          await Future<void>.delayed(Duration.zero);
        }
        onProgress?.call(
          LegacyMessageHistoryProgress(
            completedHistories: historyIndex + 1,
            totalHistories: histories.length,
            processedMessages: processedMessages,
            skippedHistories: skippedHistories,
            skippedMessages: skippedMessages,
          ),
        );
        await Future<void>.delayed(Duration.zero);
      }
      await _storeLegacyMigrationOutcome(
        skippedHistories: skippedHistories,
        skippedMessages: skippedMessages,
      );
      await markLegacyMigrationComplete();
    });
  }

  Future<void> _storeLegacyMigrationOutcome({
    required int skippedHistories,
    required int skippedMessages,
  }) async {
    final hasSkipped = skippedHistories > 0 || skippedMessages > 0;
    await batch((batch) {
      batch.insertAllOnConflictUpdate(historyMetadata, [
        HistoryMetadataCompanion.insert(
          key: _legacySkippedHistoriesKey,
          value: '$skippedHistories',
        ),
        HistoryMetadataCompanion.insert(
          key: _legacySkippedMessagesKey,
          value: '$skippedMessages',
        ),
        HistoryMetadataCompanion.insert(
          key: _legacyWarningPendingKey,
          value: hasSkipped ? '1' : '0',
        ),
      ]);
    });
  }

  bool _isFatalLegacyDataError(Object error) {
    return error is OutOfMemoryError || error is StackOverflowError;
  }

  LegacyRejectedMessagesCompanion _rejectedCompanion({
    required LegacyMessageHistoryEntry history,
    required int? messageIndex,
    required String? resolvedMessageId,
    required String rawValue,
    required Object error,
  }) {
    return LegacyRejectedMessagesCompanion.insert(
      kind: history.kind,
      storageKey: history.storageKey,
      messageIndex: Value(messageIndex),
      resolvedMessageId: Value(resolvedMessageId),
      rawValue: rawValue,
      errorType: error.runtimeType.toString(),
      errorText: _safeErrorText(error),
      createdAtMs: DateTime.now().millisecondsSinceEpoch,
    );
  }

  String _safeRawLegacyValue(Object? value) {
    try {
      return jsonEncode(value);
    } catch (_) {
      return '$value';
    }
  }

  String _safeErrorText(Object error) {
    const maxLength = 1000;
    String text;
    try {
      text = '$error';
    } catch (_) {
      text = error.runtimeType.toString();
    }
    return text.length <= maxLength ? text : text.substring(0, maxLength);
  }

  void _logSkippedLegacyData(
    String storageKey,
    int? messageIndex,
    Object error,
    StackTrace stackTrace,
  ) {
    final location = messageIndex == null
        ? storageKey
        : '$storageKey[$messageIndex]';
    developer.log(
      'Skipping invalid legacy message history entry $location: '
      '${error.runtimeType}: $error',
      name: 'MessageHistoryMigration',
      error: error,
      stackTrace: stackTrace,
    );
  }

  Future<List<LegacyRejectedRecord>> legacyRejectedRecords() async {
    final rows = await (select(legacyRejectedMessages)
          ..orderBy([
            (row) => OrderingTerm.asc(row.storageKey),
            (row) => OrderingTerm.asc(row.messageIndex),
            (row) => OrderingTerm.asc(row.id),
          ]))
        .get();
    return rows
        .map(
          (row) => LegacyRejectedRecord(
            id: row.id,
            kind: row.kind,
            storageKey: row.storageKey,
            messageIndex: row.messageIndex,
            resolvedMessageId: row.resolvedMessageId,
            rawValue: row.rawValue,
            errorType: row.errorType,
            errorText: row.errorText,
            createdAtMs: row.createdAtMs,
            lastAttemptAtMs: row.lastAttemptAtMs,
          ),
        )
        .toList(growable: false);
  }

  Future<LegacyQuarantineRetryResult> retryLegacyRejected({
    LegacyMessageValidator? validateMessage,
  }) async {
    var restored = 0;
    await transaction(() async {
      final rows = await (select(legacyRejectedMessages)
            ..orderBy([(row) => OrderingTerm.asc(row.id)]))
          .get();
      for (var rowIndex = 0; rowIndex < rows.length; rowIndex++) {
        final row = rows[rowIndex];
        if (row.messageIndex == null) {
          restored += await _retryRejectedContainer(
            row,
            validateMessage: validateMessage,
          );
        } else {
          restored += await _retryRejectedMessage(
            row,
            validateMessage: validateMessage,
          );
        }
        if ((rowIndex + 1) % 100 == 0) {
          await Future<void>.delayed(Duration.zero);
        }
      }
      await _refreshLegacyMigrationCounts(clearWarningWhenEmpty: true);
    });
    final remaining = await legacyRejectedCount();
    return LegacyQuarantineRetryResult(
      restored: restored,
      remaining: remaining,
    );
  }

  Future<int> _retryRejectedMessage(
    LegacyRejectedMessage row, {
    LegacyMessageValidator? validateMessage,
  }) async {
    late final HistoryMessagesCompanion companion;
    try {
      final decoded = jsonDecode(row.rawValue);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('History message is not an object');
      }
      final message = Map<String, dynamic>.from(decoded);
      validateMessage?.call(row.kind, message);
      final messageId = row.resolvedMessageId ??
          _messageIdFor(message, <String, int>{});
      companion = _companionFor(
        row.kind,
        row.storageKey,
        message,
        messageId: messageId,
      );
    } catch (error) {
      if (_isFatalLegacyDataError(error)) rethrow;
      await _updateRejectedFailure(row.id, error);
      return 0;
    }
    await into(historyMessages).insertOnConflictUpdate(companion);
    await (delete(
      legacyRejectedMessages,
    )..where((entry) => entry.id.equals(row.id))).go();
    return 1;
  }

  Future<int> _retryRejectedContainer(
    LegacyRejectedMessage row, {
    LegacyMessageValidator? validateMessage,
  }) async {
    late final List<dynamic> decoded;
    try {
      final parsed = jsonDecode(row.rawValue);
      if (parsed is! List<dynamic>) {
        throw const FormatException('History entry is not a JSON array');
      }
      decoded = parsed;
    } catch (error) {
      if (_isFatalLegacyDataError(error)) rethrow;
      await _updateRejectedFailure(row.id, error);
      return 0;
    }
    final fallbackOccurrences = <String, int>{};
    final restored = <HistoryMessagesCompanion>[];
    final stillRejected = <LegacyRejectedMessagesCompanion>[];
    for (var index = 0; index < decoded.length; index++) {
      final entry = decoded[index];
      String? resolvedMessageId;
      try {
        if (entry is! Map<String, dynamic>) {
          throw const FormatException('History message is not an object');
        }
        final message = Map<String, dynamic>.from(entry);
        resolvedMessageId = _messageIdFor(message, fallbackOccurrences);
        validateMessage?.call(row.kind, message);
        restored.add(
          _companionFor(
            row.kind,
            row.storageKey,
            message,
            messageId: resolvedMessageId,
          ),
        );
      } catch (error) {
        if (_isFatalLegacyDataError(error)) rethrow;
        stillRejected.add(
          LegacyRejectedMessagesCompanion.insert(
            kind: row.kind,
            storageKey: row.storageKey,
            messageIndex: Value(index),
            resolvedMessageId: Value(resolvedMessageId),
            rawValue: _safeRawLegacyValue(entry),
            errorType: error.runtimeType.toString(),
            errorText: _safeErrorText(error),
            createdAtMs: row.createdAtMs,
            lastAttemptAtMs: Value(DateTime.now().millisecondsSinceEpoch),
          ),
        );
      }
      if ((index + 1) % 200 == 0) {
        await Future<void>.delayed(Duration.zero);
      }
    }
    await batch((batch) {
      if (restored.isNotEmpty) {
        batch.insertAllOnConflictUpdate(historyMessages, restored);
      }
      if (stillRejected.isNotEmpty) {
        batch.insertAll(legacyRejectedMessages, stillRejected);
      }
    });
    await (delete(
      legacyRejectedMessages,
    )..where((entry) => entry.id.equals(row.id))).go();
    return restored.length;
  }

  Future<void> _updateRejectedFailure(int id, Object error) async {
    await (update(
      legacyRejectedMessages,
    )..where((row) => row.id.equals(id))).write(
      LegacyRejectedMessagesCompanion(
        errorType: Value(error.runtimeType.toString()),
        errorText: Value(_safeErrorText(error)),
        lastAttemptAtMs: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  Future<int> legacyRejectedCount() async {
    final count = legacyRejectedMessages.id.count();
    final query = selectOnly(legacyRejectedMessages)..addColumns([count]);
    return (await query.getSingle()).read(count) ?? 0;
  }

  Future<int> clearLegacyRejected() async {
    var deleted = 0;
    await transaction(() async {
      deleted = await delete(legacyRejectedMessages).go();
      await _storeLegacyMigrationOutcome(
        skippedHistories: 0,
        skippedMessages: 0,
      );
    });
    return deleted;
  }

  Future<void> _refreshLegacyMigrationCounts({
    required bool clearWarningWhenEmpty,
  }) async {
    final rows = await customSelect(
      '''
SELECT SUM(CASE WHEN message_index IS NULL THEN 1 ELSE 0 END)
         AS skipped_histories,
       SUM(CASE WHEN message_index IS NOT NULL THEN 1 ELSE 0 END)
         AS skipped_messages
FROM legacy_rejected_messages
''',
      readsFrom: {legacyRejectedMessages},
    ).getSingle();
    final histories = rows.readNullable<int>('skipped_histories') ?? 0;
    final messages = rows.readNullable<int>('skipped_messages') ?? 0;
    await batch((batch) {
      batch.insertAllOnConflictUpdate(historyMetadata, [
        HistoryMetadataCompanion.insert(
          key: _legacySkippedHistoriesKey,
          value: '$histories',
        ),
        HistoryMetadataCompanion.insert(
          key: _legacySkippedMessagesKey,
          value: '$messages',
        ),
        if (clearWarningWhenEmpty && histories == 0 && messages == 0)
          HistoryMetadataCompanion.insert(
            key: _legacyWarningPendingKey,
            value: '0',
          ),
      ]);
    });
  }

  Future<MessageHistoryDatabaseStats> maintenanceStats() async {
    final counts = await customSelect(
      '''
SELECT SUM(CASE WHEN kind = 0 THEN 1 ELSE 0 END) AS direct_messages,
       SUM(CASE WHEN kind = 1 THEN 1 ELSE 0 END) AS channel_messages
FROM history_messages
''',
      readsFrom: {historyMessages},
    ).getSingle();
    final rejected = await customSelect(
      '''
SELECT COUNT(*) AS rejected_entries,
       COALESCE(SUM(LENGTH(CAST(raw_value AS BLOB))), 0) AS rejected_bytes
FROM legacy_rejected_messages
''',
      readsFrom: {legacyRejectedMessages},
    ).getSingle();
    final pageCount = await _pragmaInt('page_count');
    final freePageCount = await _pragmaInt('freelist_count');
    final pageSize = await _pragmaInt('page_size');
    final autoVacuumMode = await _pragmaInt('auto_vacuum');
    return MessageHistoryDatabaseStats(
      directMessages: counts.readNullable<int>('direct_messages') ?? 0,
      channelMessages: counts.readNullable<int>('channel_messages') ?? 0,
      rejectedEntries: rejected.read<int>('rejected_entries'),
      rejectedBytes: rejected.read<int>('rejected_bytes'),
      pageCount: pageCount,
      freePageCount: freePageCount,
      pageSize: pageSize,
      autoVacuumMode: autoVacuumMode,
    );
  }

  Future<int> _pragmaInt(String name) async {
    final row = await customSelect('PRAGMA $name').getSingle();
    if (row.data.isEmpty) return 0;
    final value = row.data.values.first;
    return value is int ? value : 0;
  }

  Future<void> incrementalVacuum({int pages = 512}) async {
    if (pages <= 0) throw ArgumentError.value(pages, 'pages');
    await customStatement('PRAGMA incremental_vacuum($pages)');
  }

  Future<void> fullVacuum() async {
    await truncateWriteAheadLog();
    await customStatement('PRAGMA auto_vacuum = INCREMENTAL');
    await customStatement('VACUUM');
    // The vacuum wrote the whole rebuilt file into the log.
    await truncateWriteAheadLog();
  }

  Future<void> removeHistory(int kind, String storageKey) async {
    await (delete(historyMessages)..where(
          (row) => row.kind.equals(kind) & row.storageKey.equals(storageKey),
        ))
        .go();
  }

  List<HistoryMessagesCompanion> _companionsFor(
    int kind,
    String storageKey,
    List<Map<String, dynamic>> messages, {
    Map<String, int>? fallbackOccurrences,
  }) {
    final occurrences = fallbackOccurrences ?? <String, int>{};
    return messages.map((message) {
      final messageId = _messageIdFor(message, occurrences);
      return _companionFor(
        kind,
        storageKey,
        message,
        messageId: messageId,
      );
    }).toList();
  }

  HistoryMessagesCompanion _companionFor(
    int kind,
    String storageKey,
    Map<String, dynamic> message, {
    required String messageId,
  }) {
    final timestamp = message['timestamp'] as int? ?? 0;
    final receivedAt = message['receivedAt'] as int?;
    final displayText = message['text'] as String? ?? '';
    final rawText = message['rawText'] as String? ?? displayText;
    final decodedText = message['rawText'] != null
        ? displayText
        : (MessageTextCodec.tryDecodeKnownCompression(rawText) ?? rawText);
    final senderName = message['senderName'] as String?;
    final timelineAt = kind == 1 || _hasRoomAuthorKey(message)
        ? receivedAt ?? timestamp
        : timestamp;
    final storedMessage = Map<String, dynamic>.from(message)
      ..['messageId'] = messageId;

    return HistoryMessagesCompanion.insert(
      kind: kind,
      storageKey: storageKey,
      messageId: messageId,
      packetHash: Value(message['packetHash'] as String?),
      timelineAtMs: timelineAt,
      timestampMs: timestamp,
      receivedAtMs: Value(receivedAt),
      senderKey: Value(message['senderKey'] as String?),
      senderName: Value(senderName),
      isOutgoing: message['isOutgoing'] as bool? ?? false,
      isCli: Value(message['isCli'] as bool? ?? false),
      status: message['status'] as int? ?? 0,
      rawText: rawText,
      rawPayload: Value(_decodePayload(message['rawPayload'])),
      searchText: '${senderName ?? ''} $decodedText'.trim().toLowerCase(),
      containsMarker: Value(
        rawText.contains('m:') || decodedText.contains('m:'),
      ),
      messageJson: jsonEncode(storedMessage),
    );
  }

  bool _hasRoomAuthorKey(Map<String, dynamic> message) {
    final encoded = message['fourByteRoomContactKey'];
    if (encoded is! String || encoded.isEmpty) return false;
    try {
      return base64Decode(encoded).isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Uint8List? _decodePayload(dynamic value) {
    if (value is! String || value.isEmpty) return null;
    try {
      return Uint8List.fromList(base64Decode(value));
    } catch (_) {
      return null;
    }
  }

  String _messageIdFor(
    Map<String, dynamic> message,
    Map<String, int> fallbackOccurrences,
  ) {
    final messageId = message['messageId'];
    final fallbackJson = jsonEncode({
      'timestamp': message['timestamp'],
      'receivedAt': message['receivedAt'],
      'senderKey': message['senderKey'],
      'senderName': message['senderName'],
      'isOutgoing': message['isOutgoing'],
      'isCli': message['isCli'],
      'text': message['text'],
    });
    final fallbackHash = sha256.convert(utf8.encode(fallbackJson));
    final baseId = messageId is String && messageId.isNotEmpty
        ? messageId
        : 'legacy_$fallbackHash';
    final occurrence = fallbackOccurrences.update(
      baseId,
      (value) => value + 1,
      ifAbsent: () => 0,
    );
    return occurrence == 0 ? baseId : '$baseId#$occurrence';
  }
}
