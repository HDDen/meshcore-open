import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'contact_identity_store.dart';

import '../models/direct_echo_observation.dart';
import '../models/message.dart';
import '../models/message_compression.dart';
import '../models/translation_support.dart';
import '../helpers/channel_path_signal_helper.dart';
import '../helpers/mcmp_app_codec.dart';
import '../helpers/message_text_codec.dart';
import '../helpers/mesh_compressor.dart';
import '../utils/app_logger.dart';
import 'message_history_database.dart';
import 'message_history_storage.dart';

class MessageStore {
  static const String _keyPrefix = 'messages_';

  String publicKeyHex = '';
  set setPublicKeyHex(String value) =>
      publicKeyHex = value.length >= 10 ? value.substring(0, 10) : '';

  String get keyFor => '$_keyPrefix$publicKeyHex';

  /// Upper bound on persisted messages per conversation. The oldest entries
  /// beyond it are dropped on save.
  static const int maxStoredMessages = 1000;

  /// The keys the conversation with [contactKeyHex] lies under in this
  /// scope: the contact's own first, then those of the keys the user linked
  /// to it as the same person ([ContactIdentities]).
  List<String> _storageKeys(String contactKeyHex) => [
    '$keyFor$contactKeyHex',
    for (final key in ContactIdentities.instance.keysOf(contactKeyHex).skip(1))
      '$keyFor$key',
  ];

  /// A message saved under the contact's own key leaves the keys linked to
  /// it, where it may have been loaded from, or a read over them would list
  /// it twice.
  Future<void> _dropFromLinkedKeys(
    MessageHistoryStorage history,
    String contactKeyHex,
    Iterable<Message> messages,
  ) async {
    final linked = _storageKeys(contactKeyHex).sublist(1);
    if (linked.isEmpty || !history.hasAnyKey(MessageHistoryKind.direct, linked)) {
      return;
    }
    for (final message in messages) {
      if (message.messageId.isEmpty) continue;
      await history.deleteMessageFromKeys(
        MessageHistoryKind.direct,
        linked,
        message.messageId,
      );
    }
  }

  Future<void> saveMessages(
    String contactKeyHex,
    List<Message> messages,
  ) async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot save messages.');
      return;
    }
    final history = MessageHistoryStorage.instance;
    final key = '$keyFor$contactKeyHex';
    final jsonList = messages.map(_messageToJson).toList();
    await history.setString(
      MessageHistoryKind.direct,
      key,
      jsonEncode(jsonList),
    );
    await _dropFromLinkedKeys(history, contactKeyHex, messages);
  }

  Future<void> saveMessage(String contactKeyHex, Message message) async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot save message.');
      return;
    }
    final history = MessageHistoryStorage.instance;
    await history.setString(
      MessageHistoryKind.direct,
      '$keyFor$contactKeyHex',
      jsonEncode([_messageToJson(message)]),
    );
    await _dropFromLinkedKeys(history, contactKeyHex, [message]);
  }

  Future<void> replaceMessages(
    String contactKeyHex,
    List<Message> messages,
  ) async {
    if (publicKeyHex.isEmpty) return;
    final key = '$keyFor$contactKeyHex';
    await MessageHistoryStorage.instance.replaceString(
      MessageHistoryKind.direct,
      key,
      jsonEncode(messages.map(_messageToJson).toList()),
    );
  }

  Future<void> deleteMessage(String contactKeyHex, String messageId) async {
    if (publicKeyHex.isEmpty || messageId.isEmpty) return;
    await MessageHistoryStorage.instance.deleteMessageFromKeys(
      MessageHistoryKind.direct,
      _storageKeys(contactKeyHex),
      messageId,
    );
  }

  Future<List<Message>> loadMessages(String contactKeyHex) async {
    final jsonString = await _loadMessagesJson(contactKeyHex);
    return _messagesFromJson(jsonString, contextKey: contactKeyHex);
  }

  Future<List<Message>> loadLatestMessages(
    String contactKeyHex, {
    required int limit,
  }) async {
    final keys = await _ensureScopedHistoryKeys(contactKeyHex);
    if (keys == null) return const [];
    final jsonString = await MessageHistoryStorage.instance
        .getLatestStringForKeys(
          MessageHistoryKind.direct,
          keys,
          limit: limit,
        );
    return _messagesFromJson(jsonString, contextKey: contactKeyHex);
  }

  Future<List<Message>> loadMessagesBefore(
    String contactKeyHex, {
    required Message before,
    required int limit,
  }) async {
    final keys = await _ensureScopedHistoryKeys(contactKeyHex);
    if (keys == null) return const [];
    final jsonString = await MessageHistoryStorage.instance
        .getStringBeforeForKeys(
          MessageHistoryKind.direct,
          keys,
          timelineAtMs: _timelineAt(before).millisecondsSinceEpoch,
          messageId: before.messageId,
          limit: limit,
        );
    return _messagesFromJson(jsonString, contextKey: contactKeyHex);
  }

  Future<List<Message>> loadMessagesAfter(
    String contactKeyHex, {
    required Message after,
    required int limit,
  }) async {
    final keys = await _ensureScopedHistoryKeys(contactKeyHex);
    if (keys == null) return const [];
    final jsonString = await MessageHistoryStorage.instance
        .getStringAfterForKeys(
          MessageHistoryKind.direct,
          keys,
          timelineAtMs: _timelineAt(after).millisecondsSinceEpoch,
          messageId: after.messageId,
          limit: limit,
        );
    return _messagesFromJson(jsonString, contextKey: contactKeyHex);
  }

  Future<List<Message>> loadScopedMessages(String contactKeyHex) async {
    final jsonString = await loadMessagesJsonForSearch(contactKeyHex);
    return _messagesFromJson(jsonString, contextKey: contactKeyHex);
  }

  List<Message> _messagesFromJson(
    String? jsonString, {
    required String contextKey,
  }) {
    if (jsonString == null) return [];

    try {
      final jsonList = jsonDecode(jsonString) as List<dynamic>;
      final messages = <Message>[];
      for (var index = 0; index < jsonList.length; index++) {
        final entry = jsonList[index];
        try {
          if (entry is! Map<String, dynamic>) {
            throw const FormatException('Message entry is not an object');
          }
          messages.add(decodeStoredMessage(entry));
        } catch (error, stackTrace) {
          if (error is OutOfMemoryError || error is StackOverflowError) {
            rethrow;
          }
          appLogger.warn(
            'Skipping invalid direct message at index $index '
            'for $contextKey: '
            '${error.runtimeType}: $error\n$stackTrace',
            tag: 'MessageHistory',
          );
        }
      }
      return messages;
    } catch (error) {
      if (error is OutOfMemoryError || error is StackOverflowError) rethrow;
      appLogger.warn(
        'Could not decode direct message history for $contextKey: '
        '${error.runtimeType}: $error',
        tag: 'MessageHistory',
      );
      return [];
    }
  }

  Future<String?> loadMessagesJsonForSearch(
    String contactKeyHex, {
    bool includeLegacyUnscoped = false,
    String? normalizedQuery,
    List<String>? normalizedQueries,
  }) async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot load messages.');
      return null;
    }
    final history = MessageHistoryStorage.instance;
    final keys = _storageKeys(contactKeyHex);
    final queries = _searchQueries(normalizedQuery, normalizedQueries);
    var jsonString = queries == null
        ? await history.getStringForKeys(MessageHistoryKind.direct, keys)
        : await _searchHistoryString(history, keys, queries);
    if ((jsonString == null || jsonString.isEmpty) &&
        includeLegacyUnscoped &&
        !history.hasAnyKey(MessageHistoryKind.direct, keys)) {
      final legacyKey = '$_keyPrefix$contactKeyHex';
      jsonString = queries == null
          ? await history.getString(MessageHistoryKind.direct, legacyKey)
          : await _searchHistoryString(history, [legacyKey], queries);
    }
    return jsonString == null || jsonString.isEmpty ? null : jsonString;
  }

  List<String>? _searchQueries(
    String? normalizedQuery,
    List<String>? normalizedQueries,
  ) {
    final result = <String>{};
    for (final query in normalizedQueries ?? const <String>[]) {
      final normalized = query.trim();
      if (normalized.isNotEmpty) result.add(normalized);
    }
    final normalized = normalizedQuery?.trim();
    if (normalized != null && normalized.isNotEmpty) result.add(normalized);
    return result.isEmpty ? null : result.toList(growable: false);
  }

  Future<String?> _searchHistoryString(
    MessageHistoryStorage history,
    List<String> keys,
    List<String> normalizedQueries,
  ) async {
    final entries = <String>{};
    for (final query in normalizedQueries) {
      final jsonString = await history.searchStringForKeys(
        MessageHistoryKind.direct,
        keys,
        query,
      );
      if (jsonString == null || jsonString.isEmpty) continue;
      try {
        final decoded = jsonDecode(jsonString);
        if (decoded is! List<dynamic>) continue;
        for (final entry in decoded) {
          entries.add(jsonEncode(entry));
        }
      } catch (_) {
        continue;
      }
    }
    return entries.isEmpty ? null : '[${entries.join(',')}]';
  }

  Future<String?> _loadMessagesJson(String contactKeyHex) async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot load messages.');
      return null;
    }
    final history = MessageHistoryStorage.instance;
    final key = '$keyFor$contactKeyHex';
    final oldKey = '$_keyPrefix$contactKeyHex';
    String? jsonString = await history.getStringForKeys(
      MessageHistoryKind.direct,
      _storageKeys(contactKeyHex),
    );
    if (jsonString == null || jsonString.isEmpty) {
      // Attempt migration from legacy unscoped key on first load
      final legacyJsonString = await history.getString(
        MessageHistoryKind.direct,
        oldKey,
      );
      await history.remove(MessageHistoryKind.direct, oldKey);
      if (legacyJsonString != null && legacyJsonString.isNotEmpty) {
        appLogger.info(
          'Migrating messages from legacy key $oldKey to scoped key $key',
        );
        await history.setString(
          MessageHistoryKind.direct,
          key,
          legacyJsonString,
        );
        jsonString = legacyJsonString;
      }
    }
    return jsonString;
  }

  /// The keys the conversation lies under, or null when there is none
  /// (after the one-time move from the unscoped key).
  Future<List<String>?> _ensureScopedHistoryKeys(String contactKeyHex) async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot load messages.');
      return null;
    }
    final history = MessageHistoryStorage.instance;
    final keys = _storageKeys(contactKeyHex);
    if (history.hasAnyKey(MessageHistoryKind.direct, keys)) return keys;
    final key = keys.first;

    final oldKey = '$_keyPrefix$contactKeyHex';
    final legacyJsonString = await history.getString(
      MessageHistoryKind.direct,
      oldKey,
    );
    if (legacyJsonString != null && legacyJsonString.isNotEmpty) {
      await history.remove(MessageHistoryKind.direct, oldKey);
      await history.replaceString(
        MessageHistoryKind.direct,
        key,
        legacyJsonString,
      );
      return [key];
    }
    if (history.getKeys(MessageHistoryKind.direct).contains(keyFor)) {
      return [keyFor];
    }
    return null;
  }

  DateTime _timelineAt(Message message) {
    if (message.fourByteRoomContactKey.isNotEmpty) {
      return message.receivedAt ?? message.timestamp;
    }
    return message.timestamp;
  }

  /// True when this conversation could hold a shared marker.
  ///
  /// The database prepares a small key cache at startup, so the map can reject
  /// conversations without markers without loading their message rows.
  ///
  /// This stays synchronous so a sweep over every contact pays no async hop.
  bool mayContainMarker(String contactKeyHex) {
    if (publicKeyHex.isEmpty) return false;
    final history = MessageHistoryStorage.instance;
    for (final key in [
      ..._storageKeys(contactKeyHex),
      '$_keyPrefix$contactKeyHex',
      keyFor,
    ]) {
      if (history.mayContainMarker(key)) return true;
    }
    return false;
  }

  Future<MessageStoreSummary?> loadMessageSummary(
    String contactKeyHex, {
    bool includeLegacyUnscoped = true,
  }) async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot load messages.');
      return null;
    }
    final history = MessageHistoryStorage.instance;
    final key = '$keyFor$contactKeyHex';
    final oldKey = '$_keyPrefix$contactKeyHex';
    final databaseSummary = _mergeSummaries([
      for (final row
          in (await history.directSummaries(
            _storageKeys(contactKeyHex),
          )).values)
        _summaryFromDatabase(row),
    ]);
    if (databaseSummary != null) return databaseSummary;
    var jsonString = await history.getString(MessageHistoryKind.direct, key);
    if ((jsonString == null || jsonString.isEmpty) && includeLegacyUnscoped) {
      final legacyJsonString = await history.getString(
        MessageHistoryKind.direct,
        oldKey,
      );
      if (legacyJsonString != null && legacyJsonString.isNotEmpty) {
        jsonString = legacyJsonString;
      }
    }
    if (jsonString == null || jsonString.isEmpty) {
      return null;
    }

    try {
      final jsonList = jsonDecode(jsonString) as List<dynamic>;
      DateTime? latestMessageAt;
      String latestRawMessageText = '';
      var messageCount = 0;
      for (final entry in jsonList) {
        if (entry is! Map<String, dynamic>) continue;
        if (entry['isCli'] as bool? ?? false) continue;
        final timestampMs = entry['timestamp'] as int?;
        if (timestampMs == null) continue;
        messageCount++;
        final roomAuthorKey = entry['fourByteRoomContactKey'] as String?;
        final timelineMs = roomAuthorKey?.isNotEmpty == true
            ? (entry['receivedAt'] as int? ?? timestampMs)
            : timestampMs;
        final timestamp = DateTime.fromMillisecondsSinceEpoch(timelineMs);
        if (latestMessageAt == null || timestamp.isAfter(latestMessageAt)) {
          latestMessageAt = timestamp;
          final rawText = entry['text'];
          latestRawMessageText = rawText is String ? rawText : '';
        }
      }
      if (messageCount == 0 || latestMessageAt == null) return null;
      final latestMessageText =
          MessageTextCodec.tryDecodeKnownCompression(latestRawMessageText) ??
          latestRawMessageText;
      return MessageStoreSummary(
        messageCount: messageCount,
        latestMessageAt: latestMessageAt,
        latestMessageText: latestMessageText,
      );
    } catch (_) {
      return null;
    }
  }

  Future<Map<String, MessageStoreSummary>> loadMessageSummaries(
    Iterable<String> contactKeyHexes, {
    bool includeLegacyUnscoped = false,
  }) async {
    final contactKeys = contactKeyHexes.toSet();
    if (publicKeyHex.isEmpty || contactKeys.isEmpty) return const {};

    if (kIsWeb) {
      final result = <String, MessageStoreSummary>{};
      for (final contactKeyHex in contactKeys) {
        final summary = await loadMessageSummary(
          contactKeyHex,
          includeLegacyUnscoped: includeLegacyUnscoped,
        );
        if (summary != null) result[contactKeyHex] = summary;
      }
      return result;
    }

    final scopedStorageKeys = <String, String>{
      for (final contactKeyHex in contactKeys)
        for (final storageKey in _storageKeys(contactKeyHex))
          storageKey: contactKeyHex,
    };
    final legacyStorageKeys = includeLegacyUnscoped
        ? {
            for (final contactKeyHex in contactKeys)
              '$_keyPrefix$contactKeyHex': contactKeyHex,
          }
        : const <String, String>{};
    final databaseSummaries = await MessageHistoryStorage.instance
        .directSummaries([
          ...scopedStorageKeys.keys,
          ...legacyStorageKeys.keys,
        ]);
    final result = <String, MessageStoreSummary>{};
    for (final contactKeyHex in contactKeys) {
      final scoped = _mergeSummaries([
        for (final storageKey in _storageKeys(contactKeyHex))
          if (databaseSummaries[storageKey] case final row?)
            _summaryFromDatabase(row),
      ]);
      final legacy = databaseSummaries['$_keyPrefix$contactKeyHex'];
      final summary =
          scoped ?? (legacy == null ? null : _summaryFromDatabase(legacy));
      if (summary != null) result[contactKeyHex] = summary;
    }
    return result;
  }

  /// One summary over the keys of a contact: the messages counted together,
  /// the newest of them the preview.
  static MessageStoreSummary? _mergeSummaries(
    List<MessageStoreSummary> summaries,
  ) {
    if (summaries.isEmpty) return null;
    var merged = summaries.first;
    for (final summary in summaries.skip(1)) {
      final newer = summary.latestMessageAt.isAfter(merged.latestMessageAt);
      merged = MessageStoreSummary(
        messageCount: merged.messageCount + summary.messageCount,
        latestMessageAt: newer ? summary.latestMessageAt : merged.latestMessageAt,
        latestMessageText: newer
            ? summary.latestMessageText
            : merged.latestMessageText,
      );
    }
    return merged;
  }

  MessageStoreSummary _summaryFromDatabase(
    MessageHistorySummaryRow databaseSummary,
  ) {
    final latestMessageText =
        MessageTextCodec.tryDecodeKnownCompression(
          databaseSummary.latestRawText,
        ) ??
        databaseSummary.latestRawText;
    return MessageStoreSummary(
      messageCount: databaseSummary.messageCount,
      latestMessageAt: DateTime.fromMillisecondsSinceEpoch(
        databaseSummary.latestTimestampMs,
      ),
      latestMessageText: latestMessageText,
    );
  }

  Future<void> clearMessages(String contactKeyHex) async {
    if (publicKeyHex.isEmpty) {
      appLogger.warn('Public key hex is not set. Cannot clear messages.');
      return;
    }
    // The keys linked to this one go with it: the chat showed them as one.
    final history = MessageHistoryStorage.instance;
    for (final key in _storageKeys(contactKeyHex)) {
      await history.remove(MessageHistoryKind.direct, key);
    }
  }

  Map<String, dynamic> _messageToJson(Message msg) {
    return {
      'senderKey': base64Encode(msg.senderKey),
      'text': msg.text,
      'rawText': msg.rawText ?? msg.text,
      'timestamp': msg.timestamp.millisecondsSinceEpoch,
      'receivedAt': msg.receivedAt?.millisecondsSinceEpoch,
      'isOutgoing': msg.isOutgoing,
      'isCli': msg.isCli,
      'status': msg.status.index,
      'messageId': msg.messageId,
      'originalText': msg.originalText,
      'translatedText': msg.translatedText,
      'translatedLanguageCode': msg.translatedLanguageCode,
      'translationStatus': msg.translationStatus.value,
      'translationModelId': msg.translationModelId,
      'wasMcmpCompressed': msg.wasMcmpCompressed,
      'compressionType': msg.compressionType?.name,
      'compressionSavingsPercent': msg.compressionSavingsPercent,
      'compressionOriginalBytes': msg.compressionOriginalBytes,
      'compressionPayloadBytes': msg.compressionPayloadBytes,
      'mcmpSignatureStatus': msg.mcmpSignatureStatus.name,
      'containerTimestamp': msg.containerTimestamp,
      'containerSenderName': msg.containerSenderName,
      'mcmpIsSigned': msg.mcmpIsSigned,
      'mcmpSignature': msg.mcmpSignature != null
          ? base64Encode(msg.mcmpSignature!)
          : null,
      'containerReplyAuthorName': msg.containerReplyAuthorName,
      'containerReplyTimestamp': msg.containerReplyTimestamp,
      'verifiedSenderKeyHex': msg.verifiedSenderKeyHex,
      'mcmpNameCollision': msg.mcmpNameCollision,
      'replyToMessageId': msg.replyToMessageId,
      'replyToSenderName': msg.replyToSenderName,
      'replyToText': msg.replyToText,
      'replyIsExact': msg.replyIsExact,
      'retryCount': msg.retryCount,
      if (msg.sendAttemptLimit != null) 'sendAttemptLimit': msg.sendAttemptLimit,
      'estimatedTimeoutMs': msg.estimatedTimeoutMs,
      'expectedAckHash': msg.expectedAckHash,
      'sentAt': msg.sentAt?.millisecondsSinceEpoch,
      'sentByRadioAt': msg.sentByRadioAt?.millisecondsSinceEpoch,
      'sentByRadioWaitSeconds': msg.sentByRadioWaitSeconds,
      'deliveredAt': msg.deliveredAt?.millisecondsSinceEpoch,
      'tripTimeMs': msg.tripTimeMs,
      if (msg.airtimeMs != null) 'airtimeMs': msg.airtimeMs,
      if (msg.sentWithTxPowerBoost) 'sentWithTxPowerBoost': true,
      if (msg.sentWithAdaptiveLna) 'sentWithAdaptiveLna': true,
      'pathLength': msg.pathLength,
      'pathBytes': msg.pathBytes.isNotEmpty
          ? base64Encode(msg.pathBytes)
          : null,
      'deliveryProgressTotalSteps': msg.deliveryProgressTotalSteps,
      'deliveryProgressCompletedSteps': msg.deliveryProgressCompletedSteps,
      'directEchoObservations': msg.directEchoObservations.isEmpty
          ? null
          : DirectEchoObservation.encodeList(msg.directEchoObservations),
      'repeatCount': msg.repeatCount,
      'floodPathObservations': msg.floodPathObservations.isEmpty
          ? null
          : ChannelPathSignalHelper.encode(msg.floodPathObservations),
      'floodPathHashWidth': msg.floodPathHashWidth,
      'sentByFlood': msg.sentByFlood,
      // An empty route is a delivery without repeaters and is written as
      // such; only an unknown one is null.
      'deliveryPathBytes': msg.deliveryPathBytes == null
          ? null
          : base64Encode(msg.deliveryPathBytes!),
      'deliveryPathHashWidth': msg.deliveryPathHashWidth,
      'packetRegion': msg.packetRegion,
      'packetRegionInfoAvailable': msg.packetRegionInfoAvailable,
      'packetRegionNotMatched': msg.packetRegionNotMatched,
      'reactions': msg.reactions,
      'reactionStatuses': msg.reactionStatuses.map(
        (key, value) => MapEntry(key, value.index),
      ),
      'fourByteRoomContactKey': base64Encode(msg.fourByteRoomContactKey),
      'wasBlocked': msg.wasBlocked,
      'sourceLabel': msg.sourceLabel,
      'mcoE1': ?msg.mcoE1,
    };
  }

  static Message decodeStoredMessage(Map<String, dynamic> json) {
    final storedText = json['text'] as String;
    final rawText = json['rawText'] as String? ?? storedText;
    final isCli = json['isCli'] as bool? ?? false;
    final wasMcmpCompressed =
        json['wasMcmpCompressed'] as bool? ??
        MeshCompressor.instance.hasPrefix(rawText);
    final decodedText = json['rawText'] != null || isCli
        ? storedText
        : (MessageTextCodec.tryDecodeKnownCompression(rawText) ?? rawText);
    final detectedCompression = isCli
        ? null
        : MessageCompressionMetadata.fromEncodedText(
            encodedText: rawText,
            decodedText: decodedText,
          );

    final rawPathLength = json['pathLength'] as int?;
    final rawPathBytes = json['pathBytes'] != null
        ? Uint8List.fromList(base64Decode(json['pathBytes'] as String))
        : Uint8List(0);

    int? decodedPathLength = rawPathLength;
    Uint8List decodedPathBytes = rawPathBytes;

    if (rawPathLength != null) {
      if (rawPathLength == 0xFF || rawPathLength < 0) {
        decodedPathLength = -1;
        decodedPathBytes = Uint8List(0);
      } else if (rawPathLength >= 64) {
        final mode = (rawPathLength & 0xC0) >> 6;
        final hopCount = rawPathLength & 0x3F;
        final width = mode + 1;
        final byteLen = hopCount * width;
        decodedPathLength = hopCount;
        if (byteLen <= rawPathBytes.length) {
          decodedPathBytes = rawPathBytes.sublist(0, byteLen);
        } else {
          decodedPathBytes = Uint8List(0);
        }
      } else if (rawPathLength == 0) {
        decodedPathBytes = Uint8List(0);
      }
    }

    return Message(
      senderKey: Uint8List.fromList(base64Decode(json['senderKey'] as String)),
      text: decodedText,
      rawText: rawText,
      timestamp: DateTime.fromMillisecondsSinceEpoch(json['timestamp'] as int),
      receivedAt: json['receivedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['receivedAt'] as int)
          : null,
      isOutgoing: json['isOutgoing'] as bool,
      isCli: isCli,
      status: MessageStatus.values[json['status'] as int],
      messageId: json['messageId'] as String?,
      originalText: json['originalText'] as String?,
      translatedText: json['translatedText'] as String?,
      translatedLanguageCode: json['translatedLanguageCode'] as String?,
      translationStatus: parseMessageTranslationStatus(
        json['translationStatus'],
      ),
      translationModelId: json['translationModelId'] as String?,
      wasMcmpCompressed: wasMcmpCompressed,
      compressionType:
          MessageCompressionTypeLabel.fromJson(json['compressionType']) ??
          detectedCompression?.type ??
          (wasMcmpCompressed ? MessageCompressionType.mcmp : null),
      compressionSavingsPercent:
          json['compressionSavingsPercent'] as int? ??
          detectedCompression?.savingsPercent,
      compressionOriginalBytes:
          json['compressionOriginalBytes'] as int? ??
          detectedCompression?.originalBytes,
      compressionPayloadBytes:
          json['compressionPayloadBytes'] as int? ??
          detectedCompression?.payloadBytes,
      mcmpSignatureStatus: _parseMcmpSignatureStatus(
        json['mcmpSignatureStatus'],
      ),
      // Rows written before the rename still carry the mcmp* keys.
      containerTimestamp:
          json['containerTimestamp'] as int? ?? json['mcmpTimestamp'] as int?,
      containerSenderName:
          json['containerSenderName'] as String? ??
          json['mcmpSenderName'] as String?,
      mcmpIsSigned: json['mcmpIsSigned'] as bool? ?? false,
      mcmpSignature: json['mcmpSignature'] != null
          ? Uint8List.fromList(base64Decode(json['mcmpSignature'] as String))
          : null,
      containerReplyAuthorName:
          json['containerReplyAuthorName'] as String? ??
          json['mcmpReplyAuthorName'] as String?,
      containerReplyTimestamp:
          json['containerReplyTimestamp'] as int? ??
          json['mcmpReplyTimestamp'] as int?,
      verifiedSenderKeyHex: json['verifiedSenderKeyHex'] as String?,
      mcmpNameCollision: json['mcmpNameCollision'] as bool? ?? false,
      replyToMessageId: json['replyToMessageId'] as String?,
      replyToSenderName: json['replyToSenderName'] as String?,
      replyToText: json['replyToText'] as String?,
      replyIsExact: json['replyIsExact'] as bool? ?? false,
      retryCount: json['retryCount'] as int? ?? 0,
      sendAttemptLimit: json['sendAttemptLimit'] as int?,
      estimatedTimeoutMs: json['estimatedTimeoutMs'] as int?,
      expectedAckHash: json['expectedAckHash'] as int? ?? 0,
      sentAt: json['sentAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['sentAt'] as int)
          : null,
      sentByRadioAt: json['sentByRadioAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['sentByRadioAt'] as int)
          : null,
      sentByRadioWaitSeconds: (json['sentByRadioWaitSeconds'] as List<dynamic>?)
          ?.map((value) => value as int)
          .toList(),
      deliveredAt: json['deliveredAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['deliveredAt'] as int)
          : null,
      tripTimeMs: json['tripTimeMs'] as int?,
      airtimeMs: json['airtimeMs'] as int?,
      sentWithTxPowerBoost: json['sentWithTxPowerBoost'] == true,
      sentWithAdaptiveLna: json['sentWithAdaptiveLna'] == true,
      pathLength: decodedPathLength,
      pathBytes: decodedPathBytes,
      deliveryProgressTotalSteps:
          json['deliveryProgressTotalSteps'] as int? ?? 0,
      deliveryProgressCompletedSteps:
          json['deliveryProgressCompletedSteps'] as int? ?? 0,
      directEchoObservations: DirectEchoObservation.decodeList(
        json['directEchoObservations'],
      ),
      repeatCount: json['repeatCount'] as int? ?? 0,
      floodPathObservations: ChannelPathSignalHelper.decode(
        json['floodPathObservations'],
      ),
      floodPathHashWidth: json['floodPathHashWidth'] as int?,
      sentByFlood: json['sentByFlood'] as bool? ?? false,
      deliveryPathBytes: json['deliveryPathBytes'] is String
          ? Uint8List.fromList(
              base64Decode(json['deliveryPathBytes'] as String),
            )
          : null,
      deliveryPathHashWidth: json['deliveryPathHashWidth'] as int?,
      packetRegion: json['packetRegion'] as String?,
      packetRegionInfoAvailable:
          json['packetRegionInfoAvailable'] as bool? ?? false,
      packetRegionNotMatched: json['packetRegionNotMatched'] as bool? ?? false,
      reactions:
          (json['reactions'] as Map<String, dynamic>?)?.map(
            (key, value) => MapEntry(
              key,
              (value is int)
                  ? List<String?>.filled(value, null)
                  : List<String?>.from(value),
            ),
          ) ??
          {},
      reactionStatuses:
          (json['reactionStatuses'] as Map<String, dynamic>?)?.map(
            (key, value) => MapEntry(key, MessageStatus.values[value as int]),
          ) ??
          {},
      wasBlocked: json['wasBlocked'] as bool? ?? false,
      sourceLabel: json['sourceLabel'] as String?,
      mcoE1: json['mcoE1'] as String?,
      fourByteRoomContactKey: json['fourByteRoomContactKey'] != null
          ? Uint8List.fromList(
              base64Decode(json['fourByteRoomContactKey'] as String),
            )
          : null,
    );
  }

  static McmpSignatureStatus _parseMcmpSignatureStatus(dynamic value) {
    if (value is! String) return McmpSignatureStatus.none;
    for (final status in McmpSignatureStatus.values) {
      if (status.name == value) return status;
    }
    return McmpSignatureStatus.none;
  }
}

class MessageStoreSummary {
  const MessageStoreSummary({
    required this.messageCount,
    required this.latestMessageAt,
    required this.latestMessageText,
  });

  final int messageCount;
  final DateTime latestMessageAt;
  final String latestMessageText;
}
