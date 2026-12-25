import 'dart:typed_data';
import '../helpers/legacy_sender_blocker.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/channel_path_signal_helper.dart';
import '../helpers/mcmp_app_codec.dart';
import '../helpers/mesh_compressor.dart';
import '../helpers/message_text_codec.dart';
import '../helpers/reaction_helper.dart';
import 'direct_echo_observation.dart';
import 'message_compression.dart';
import 'translation_support.dart';

enum MessageStatus { pending, sent, delivered, failed }

/// How far a sender timestamp may run ahead of the local receive time before
/// the UI flags it as a wrong clock.
const Duration futureTimestampTolerance = Duration(minutes: 5);

/// Receive time for a persisted message JSON record. Records written before
/// `receivedAt` existed fall back to the sender timestamp, capped at now so a
/// stored future-dated message stops sorting below everything received later.
DateTime legacyAwareReceivedAt(Map<String, dynamic> json) {
  final stored = json['receivedAt'];
  if (stored is int) return DateTime.fromMillisecondsSinceEpoch(stored);
  final timestamp = DateTime.fromMillisecondsSinceEpoch(
    json['timestamp'] as int,
  );
  final now = DateTime.now();
  return timestamp.isAfter(now) ? now : timestamp;
}

class Message {
  static const Object _unset = Object();

  final Uint8List senderKey;
  final String text;
  final String? rawText;
  final DateTime timestamp;
  // App-local conversation order. Incoming contact and room messages receive
  // it on arrival; outgoing room posts receive it on first transmission.
  final DateTime? receivedAt;
  final bool isOutgoing;
  final bool isCli;
  final MessageStatus status;
  final String? originalText;
  final String? translatedText;
  final String? translatedLanguageCode;
  final MessageTranslationStatus translationStatus;
  final String? translationModelId;
  final bool wasMcmpCompressed;
  final MessageCompressionType? compressionType;
  final int? compressionSavingsPercent;
  final int? compressionOriginalBytes;
  final int? compressionPayloadBytes;
  final McmpSignatureStatus mcmpSignatureStatus;

  // Container metadata as carried by the compressed payload. MCMP v3 and
  // MCOtxt v1 fill the same four `container*` slots: both ship a timestamp,
  // an optional embedded sender name and a reply anchor. A name is reported
  // only when the body carries it; the MCOtxt text transport inherits its
  // timestamp from the outer packet. Kept verbatim so reply anchors resolve
  // precisely and MCMP signatures can be re-checked later; the signature
  // fields are MCMP-only.
  final int? containerTimestamp;
  final String? containerSenderName;
  final bool mcmpIsSigned;
  final Uint8List? mcmpSignature;
  final String? containerReplyAuthorName;
  final int? containerReplyTimestamp;

  /// Hex of the contact key that successfully verified the signature.
  final String? verifiedSenderKeyHex;

  /// True when the sender name belonged to more than one contact at the time
  /// the signature was checked.
  final bool mcmpNameCollision;

  // Resolved reply reference (from the container reply anchor or the quote
  // line), mirroring the ChannelMessage reply fields.
  final String? replyToMessageId;
  final String? replyToSenderName;
  final String? replyToText;

  /// The quote line matched a message in local history on receipt; see
  /// `ExactQuoteHelper.rendersAsQuote`.
  final bool replyIsExact;
  final String? sharedHistorySourceName;

  /// In-memory origin identity, or the legacy node-history storage scope.
  final String? sharedHistorySourceKey;
  final String? sourceLabel;
  final String? mcoE1;

  // NEW: Retry logic fields
  final String messageId;
  final int retryCount;
  final int? sendAttemptLimit;
  final int? estimatedTimeoutMs;
  final int? expectedAckHash;
  final DateTime? sentAt;
  // Internal TX anchor; UI keeps using timestamp as the visible compose time.
  final DateTime? sentByRadioAt;
  final List<int> sentByRadioWaitSeconds;
  final DateTime? deliveredAt;
  final int? tripTimeMs;
  final int? airtimeMs;
  // Live attempt only. Null until the node accepts a boosted send.
  final bool? activeTxBoostWithLna;
  final bool sentWithTxPowerBoost;
  final bool sentWithAdaptiveLna;
  final int? pathLength;
  final Uint8List pathBytes;
  final int deliveryProgressTotalSteps;
  final int deliveryProgressCompletedSteps;

  /// Raw copies of this incoming message heard before it finished its route
  /// (see `DirectEchoRecovery`); empty for everything else. The delivery
  /// progress fields above double as its route bar while it is non-empty.
  final List<DirectEchoObservation> directEchoObservations;

  /// Flood retransmissions of this message heard in the RX log (see
  /// `DirectFloodRepeats`): every relayed copy of an outgoing one, the copies
  /// after the delivered one of an incoming one. Zero for a message that
  /// travelled a known route or was never heard relayed.
  final int repeatCount;

  /// The routes the flood copies of this message were heard on (see
  /// `DirectFloodRepeats`), each in the order the packet travelled, sender
  /// first, with the signal our radio measured on that copy; one entry per
  /// distinct route. Empty for a message that took a known route or was never
  /// heard. [floodPathHashWidth] is the hash width those routes are written
  /// in, null while there are none.
  final List<ChannelPathObservation> floodPathObservations;
  final int? floodPathHashWidth;

  /// True when the packet travelled by flood: the node said so in
  /// RESP_CODE_SENT for an outgoing message, the CONTACT_MSG_RECV path byte
  /// for an incoming one. Only such a message carries a region, below.
  final bool sentByFlood;

  /// The route the acknowledged attempt of this outgoing message took, from
  /// our end, the first hop nearest to us, in [deliveryPathHashWidth] bytes
  /// per hop: the route the attempt whose ACK came back was sent along, or
  /// the route the recipient returned with the ACK of a flood. Empty for a
  /// delivery without repeaters; null while no acknowledgement named one,
  /// which is also what a message stored before the field reads as. Set
  /// once and never cleared: the message's `pathBytes` follow the latest
  /// attempt, which is not always the delivered one.
  final Uint8List? deliveryPathBytes;
  final int? deliveryPathHashWidth;

  /// The region the flood packet was scoped to, held as `ChannelMessage`
  /// holds it: the region name, or null with [packetRegionInfoAvailable] set
  /// for a plain flood, or [packetRegionNotMatched] when the transport code
  /// matched no region this app knows. With [packetRegionInfoAvailable]
  /// unset nothing is known about it.
  final String? packetRegion;
  final bool packetRegionInfoAvailable;
  final bool packetRegionNotMatched;
  final Map<String, List<String?>> reactions;
  final Map<String, MessageStatus> reactionStatuses;
  final Uint8List fourByteRoomContactKey;

  /// True when this message arrived while its author was blocked.
  ///
  /// Room-server posts only: a one-to-one conversation is the contact itself,
  /// which is deleted rather than muted. Stored with the message and never
  /// cleared, exactly like `ChannelMessage.wasBlocked` — lifting a block must
  /// not resurrect a marker or a `del:` command from the muted period.
  final bool wasBlocked;

  /// The persisted stamp only affects behavior while the legacy mode is on.
  bool get isLegacyBlocked => LegacySenderBlocker.instance.enabled && wasBlocked;

  Message({
    required this.senderKey,
    required this.text,
    this.rawText,
    required this.timestamp,
    this.receivedAt,
    required this.isOutgoing,
    this.isCli = false,
    this.status = MessageStatus.pending,
    String? messageId,
    this.originalText,
    this.translatedText,
    this.translatedLanguageCode,
    this.translationStatus = MessageTranslationStatus.none,
    this.translationModelId,
    this.wasMcmpCompressed = false,
    this.compressionType,
    this.compressionSavingsPercent,
    this.compressionOriginalBytes,
    this.compressionPayloadBytes,
    this.mcmpSignatureStatus = McmpSignatureStatus.none,
    this.containerTimestamp,
    this.containerSenderName,
    this.mcmpIsSigned = false,
    this.mcmpSignature,
    this.containerReplyAuthorName,
    this.containerReplyTimestamp,
    this.verifiedSenderKeyHex,
    this.mcmpNameCollision = false,
    this.replyToMessageId,
    this.replyToSenderName,
    this.replyToText,
    this.replyIsExact = false,
    this.sharedHistorySourceName,
    this.sharedHistorySourceKey,
    this.sourceLabel,
    this.mcoE1,
    this.retryCount = 0,
    this.sendAttemptLimit,
    this.estimatedTimeoutMs,
    this.expectedAckHash,
    this.sentAt,
    this.sentByRadioAt,
    List<int>? sentByRadioWaitSeconds,
    this.deliveredAt,
    this.tripTimeMs,
    this.airtimeMs,
    this.activeTxBoostWithLna,
    this.sentWithTxPowerBoost = false,
    this.sentWithAdaptiveLna = false,
    this.pathLength,
    Uint8List? pathBytes,
    this.deliveryProgressTotalSteps = 0,
    this.deliveryProgressCompletedSteps = 0,
    List<DirectEchoObservation>? directEchoObservations,
    this.repeatCount = 0,
    List<ChannelPathObservation>? floodPathObservations,
    this.floodPathHashWidth,
    this.sentByFlood = false,
    this.deliveryPathBytes,
    this.deliveryPathHashWidth,
    this.packetRegion,
    this.packetRegionInfoAvailable = false,
    this.packetRegionNotMatched = false,
    Uint8List? fourByteRoomContactKey,
    this.wasBlocked = false,
    Map<String, List<String?>>? reactions,
    Map<String, MessageStatus>? reactionStatuses,
  }) : messageId =
           messageId ??
           '${timestamp.millisecondsSinceEpoch}_${pubKeyToHex(senderKey)}_${text.hashCode}',
       sentByRadioWaitSeconds = sentByRadioWaitSeconds ?? const [],
       pathBytes = pathBytes ?? Uint8List(0),
       directEchoObservations = directEchoObservations ?? const [],
       floodPathObservations = floodPathObservations ?? const [],
       fourByteRoomContactKey = fourByteRoomContactKey ?? Uint8List(0),
       reactions = reactions ?? {},
       reactionStatuses = reactionStatuses ?? {};

  String get senderKeyHex => pubKeyToHex(senderKey);

  /// True when the sender's clock put [timestamp] clearly ahead of the time
  /// this device received the message.
  bool get hasFutureTimestamp {
    final at = receivedAt;
    return at != null && timestamp.difference(at) > futureTimestampTolerance;
  }

  Message copyWith({
    String? text,
    MessageStatus? status,
    DateTime? receivedAt,
    int? retryCount,
    int? sendAttemptLimit,
    int? estimatedTimeoutMs,
    int? expectedAckHash,
    DateTime? sentAt,
    Object? sentByRadioAt = _unset,
    List<int>? sentByRadioWaitSeconds,
    DateTime? deliveredAt,
    int? tripTimeMs,
    int? airtimeMs,
    Object? activeTxBoostWithLna = _unset,
    bool? sentWithTxPowerBoost,
    bool? sentWithAdaptiveLna,
    int? pathLength,
    Uint8List? pathBytes,
    int? deliveryProgressTotalSteps,
    int? deliveryProgressCompletedSteps,
    List<DirectEchoObservation>? directEchoObservations,
    int? repeatCount,
    List<ChannelPathObservation>? floodPathObservations,
    int? floodPathHashWidth,
    bool? sentByFlood,
    Uint8List? deliveryPathBytes,
    int? deliveryPathHashWidth,
    Object? packetRegion = _unset,
    bool? packetRegionInfoAvailable,
    bool? packetRegionNotMatched,
    bool? isCli,
    Object? originalText = _unset,
    Object? translatedText = _unset,
    Object? translatedLanguageCode = _unset,
    MessageTranslationStatus? translationStatus,
    Object? translationModelId = _unset,
    bool? wasMcmpCompressed,
    Object? compressionType = _unset,
    Object? compressionSavingsPercent = _unset,
    Object? compressionOriginalBytes = _unset,
    Object? compressionPayloadBytes = _unset,
    McmpSignatureStatus? mcmpSignatureStatus,
    Object? containerTimestamp = _unset,
    Object? containerSenderName = _unset,
    bool? mcmpIsSigned,
    Object? mcmpSignature = _unset,
    Object? containerReplyAuthorName = _unset,
    Object? containerReplyTimestamp = _unset,
    Object? verifiedSenderKeyHex = _unset,
    bool? mcmpNameCollision,
    Object? replyToMessageId = _unset,
    Object? replyToSenderName = _unset,
    Object? replyToText = _unset,
    bool? replyIsExact,
    Object? sharedHistorySourceName = _unset,
    Object? sharedHistorySourceKey = _unset,
    Object? sourceLabel = _unset,
    Object? mcoE1 = _unset,
    bool? isOutgoing,
    Map<String, List<String?>>? reactions,
    Map<String, MessageStatus>? reactionStatuses,
    Uint8List? fourByteRoomContactKey,
    bool? wasBlocked,
  }) {
    return Message(
      senderKey: senderKey,
      text: text ?? this.text,
      rawText: rawText,
      timestamp: timestamp,
      receivedAt: receivedAt ?? this.receivedAt,
      isOutgoing: isOutgoing ?? this.isOutgoing,
      isCli: isCli ?? this.isCli,
      status: status ?? this.status,
      messageId: messageId,
      originalText: originalText == _unset
          ? this.originalText
          : originalText as String?,
      translatedText: translatedText == _unset
          ? this.translatedText
          : translatedText as String?,
      translatedLanguageCode: translatedLanguageCode == _unset
          ? this.translatedLanguageCode
          : translatedLanguageCode as String?,
      translationStatus: translationStatus ?? this.translationStatus,
      translationModelId: translationModelId == _unset
          ? this.translationModelId
          : translationModelId as String?,
      wasMcmpCompressed: wasMcmpCompressed ?? this.wasMcmpCompressed,
      compressionType: compressionType == _unset
          ? this.compressionType
          : compressionType as MessageCompressionType?,
      compressionSavingsPercent: compressionSavingsPercent == _unset
          ? this.compressionSavingsPercent
          : compressionSavingsPercent as int?,
      compressionOriginalBytes: compressionOriginalBytes == _unset
          ? this.compressionOriginalBytes
          : compressionOriginalBytes as int?,
      compressionPayloadBytes: compressionPayloadBytes == _unset
          ? this.compressionPayloadBytes
          : compressionPayloadBytes as int?,
      mcmpSignatureStatus: mcmpSignatureStatus ?? this.mcmpSignatureStatus,
      containerTimestamp: containerTimestamp == _unset
          ? this.containerTimestamp
          : containerTimestamp as int?,
      containerSenderName: containerSenderName == _unset
          ? this.containerSenderName
          : containerSenderName as String?,
      mcmpIsSigned: mcmpIsSigned ?? this.mcmpIsSigned,
      mcmpSignature: mcmpSignature == _unset
          ? this.mcmpSignature
          : mcmpSignature as Uint8List?,
      containerReplyAuthorName: containerReplyAuthorName == _unset
          ? this.containerReplyAuthorName
          : containerReplyAuthorName as String?,
      containerReplyTimestamp: containerReplyTimestamp == _unset
          ? this.containerReplyTimestamp
          : containerReplyTimestamp as int?,
      verifiedSenderKeyHex: verifiedSenderKeyHex == _unset
          ? this.verifiedSenderKeyHex
          : verifiedSenderKeyHex as String?,
      mcmpNameCollision: mcmpNameCollision ?? this.mcmpNameCollision,
      replyToMessageId: replyToMessageId == _unset
          ? this.replyToMessageId
          : replyToMessageId as String?,
      replyToSenderName: replyToSenderName == _unset
          ? this.replyToSenderName
          : replyToSenderName as String?,
      replyToText: replyToText == _unset
          ? this.replyToText
          : replyToText as String?,
      replyIsExact: replyIsExact ?? this.replyIsExact,
      sharedHistorySourceName: sharedHistorySourceName == _unset
          ? this.sharedHistorySourceName
          : sharedHistorySourceName as String?,
      sharedHistorySourceKey: sharedHistorySourceKey == _unset
          ? this.sharedHistorySourceKey
          : sharedHistorySourceKey as String?,
      sourceLabel: sourceLabel == _unset
          ? this.sourceLabel
          : sourceLabel as String?,
      mcoE1: mcoE1 == _unset ? this.mcoE1 : mcoE1 as String?,
      retryCount: retryCount ?? this.retryCount,
      sendAttemptLimit: sendAttemptLimit ?? this.sendAttemptLimit,
      estimatedTimeoutMs: estimatedTimeoutMs ?? this.estimatedTimeoutMs,
      expectedAckHash: expectedAckHash ?? this.expectedAckHash,
      sentAt: sentAt ?? this.sentAt,
      sentByRadioAt: sentByRadioAt == _unset
          ? this.sentByRadioAt
          : sentByRadioAt as DateTime?,
      sentByRadioWaitSeconds:
          sentByRadioWaitSeconds ?? this.sentByRadioWaitSeconds,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      tripTimeMs: tripTimeMs ?? this.tripTimeMs,
      airtimeMs: airtimeMs ?? this.airtimeMs,
      activeTxBoostWithLna: activeTxBoostWithLna == _unset
          ? this.activeTxBoostWithLna
          : activeTxBoostWithLna as bool?,
      sentWithTxPowerBoost: sentWithTxPowerBoost ?? this.sentWithTxPowerBoost,
      sentWithAdaptiveLna: sentWithAdaptiveLna ?? this.sentWithAdaptiveLna,
      pathLength: pathLength ?? this.pathLength,
      pathBytes: pathBytes ?? this.pathBytes,
      deliveryProgressTotalSteps:
          deliveryProgressTotalSteps ?? this.deliveryProgressTotalSteps,
      deliveryProgressCompletedSteps:
          deliveryProgressCompletedSteps ??
          this.deliveryProgressCompletedSteps,
      directEchoObservations:
          directEchoObservations ?? this.directEchoObservations,
      repeatCount: repeatCount ?? this.repeatCount,
      floodPathObservations:
          floodPathObservations ?? this.floodPathObservations,
      floodPathHashWidth: floodPathHashWidth ?? this.floodPathHashWidth,
      sentByFlood: sentByFlood ?? this.sentByFlood,
      deliveryPathBytes: deliveryPathBytes ?? this.deliveryPathBytes,
      deliveryPathHashWidth:
          deliveryPathHashWidth ?? this.deliveryPathHashWidth,
      packetRegion: packetRegion == _unset
          ? this.packetRegion
          : packetRegion as String?,
      packetRegionInfoAvailable:
          packetRegionInfoAvailable ?? this.packetRegionInfoAvailable,
      packetRegionNotMatched:
          packetRegionNotMatched ?? this.packetRegionNotMatched,
      reactions: reactions ?? this.reactions,
      reactionStatuses: reactionStatuses ?? this.reactionStatuses,
      fourByteRoomContactKey:
          fourByteRoomContactKey ?? this.fourByteRoomContactKey,
      wasBlocked: wasBlocked ?? this.wasBlocked,
    );
  }

  static Message? fromFrame(Uint8List frame, Uint8List selfPubKey) {
    if (frame.length < msgTextOffset + 1) return null;
    final reader = BufferReader(frame);
    try {
      final code = reader.readByte();
      if (code != respCodeContactMsgRecv && code != respCodeContactMsgRecvV3) {
        return null;
      }

      final senderKey = reader.readBytes(pubKeySize);
      final timestampRaw = reader.readInt32LE();
      final flags = reader.readByte();
      if ((flags >> 2) != txtTypePlain) {
        return null;
      }
      final rawText = reader.readCString();
      final decodedDetails = MessageTextCodec.tryDecodeKnownCompressionDetails(
        rawText,
        inheritedTimestamp: timestampRaw,
      );
      final text = decodedDetails?.text ?? rawText;
      final compression = MessageCompressionMetadata.fromEncodedText(
        encodedText: rawText,
        decodedText: text,
      );

      return Message(
        senderKey: senderKey,
        text: text,
        rawText: rawText,
        timestamp: DateTime.fromMillisecondsSinceEpoch(timestampRaw * 1000),
        receivedAt: DateTime.now(),
        isOutgoing: false,
        isCli: false,
        status: MessageStatus.delivered,
        wasMcmpCompressed:
            MeshCompressor.instance.hasPrefix(rawText) ||
            McmpAppCodec.isTextPayload(rawText) ||
            decodedDetails?.mcotxtMessage != null,
        compressionType: compression?.type,
        compressionSavingsPercent: compression?.savingsPercent,
        compressionOriginalBytes: compression?.originalBytes,
        compressionPayloadBytes: compression?.payloadBytes,
        mcmpSignatureStatus:
            decodedDetails?.mcmpMessage?.signatureStatus ??
            McmpSignatureStatus.none,
        containerTimestamp:
            decodedDetails?.mcmpMessage?.timestamp ??
            decodedDetails?.mcotxtMessage?.metadataTimestamp,
        containerSenderName:
            decodedDetails?.mcmpMessage?.senderName ??
            decodedDetails?.mcotxtMessage?.senderName,
        mcmpIsSigned: decodedDetails?.mcmpMessage?.isSigned ?? false,
        mcmpSignature: decodedDetails?.mcmpMessage?.signature,
        containerReplyAuthorName:
            decodedDetails?.mcmpMessage?.replyAuthorName ??
            decodedDetails?.mcotxtMessage?.replyAuthorName,
        containerReplyTimestamp:
            decodedDetails?.mcmpMessage?.replyTimestamp ??
            decodedDetails?.mcotxtMessage?.replyTimestamp,
        pathBytes: Uint8List(0),
      );
    } catch (e) {
      return null;
    }
  }

  static Message outgoing(
    Uint8List recipientKey,
    String text, {
    String? rawText,
    String? messageId,
    DateTime? timestamp,
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
    bool wasMcmpCompressed = false,
    MessageCompressionType? compressionType,
    int? compressionSavingsPercent,
    int? compressionOriginalBytes,
    int? compressionPayloadBytes,
    McmpSignatureStatus mcmpSignatureStatus = McmpSignatureStatus.none,
    int? containerTimestamp,
    String? containerSenderName,
    bool mcmpIsSigned = false,
    Uint8List? mcmpSignature,
    String? containerReplyAuthorName,
    int? containerReplyTimestamp,
    String? replyToMessageId,
    String? replyToSenderName,
    String? replyToText,
    int? pathLength,
    Uint8List? pathBytes,
  }) {
    return Message(
      senderKey: recipientKey,
      text: text,
      rawText: rawText,
      originalText: originalText,
      translatedLanguageCode: translatedLanguageCode,
      translationModelId: translationModelId,
      wasMcmpCompressed: wasMcmpCompressed,
      compressionType: compressionType,
      compressionSavingsPercent: compressionSavingsPercent,
      compressionOriginalBytes: compressionOriginalBytes,
      compressionPayloadBytes: compressionPayloadBytes,
      mcmpSignatureStatus: mcmpSignatureStatus,
      containerTimestamp: containerTimestamp,
      containerSenderName: containerSenderName,
      mcmpIsSigned: mcmpIsSigned,
      mcmpSignature: mcmpSignature,
      containerReplyAuthorName: containerReplyAuthorName,
      containerReplyTimestamp: containerReplyTimestamp,
      replyToMessageId: replyToMessageId,
      replyToSenderName: replyToSenderName,
      replyToText: replyToText,
      timestamp: timestamp ?? DateTime.now(),
      isOutgoing: true,
      isCli: false,
      status: MessageStatus.pending,
      messageId: messageId,
      pathLength: pathLength,
      pathBytes: pathBytes,
    );
  }

  static ReactionInfo? parseReaction(String text) {
    return ReactionHelper.parseReaction(text);
  }
}
