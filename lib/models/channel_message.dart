import 'dart:convert';
import 'dart:typed_data';
import '../helpers/legacy_sender_blocker.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/mcmp_app_codec.dart';
import '../helpers/channel_path_signal_helper.dart';
import '../helpers/mesh_compressor.dart';
import '../helpers/reaction_helper.dart';
import '../helpers/message_text_codec.dart';
import 'message_compression.dart';
import 'message_filter.dart';
import 'message.dart' show futureTimestampTolerance;
import 'translation_support.dart';
import '../utils/app_logger.dart';

enum ChannelMessageStatus { pending, sent, failed }

class Repeat {
  final Uint8List? repeaterKey;
  final String repeaterName;
  final int tripTimeMs;
  final List<Uint8List>? path;

  Repeat({
    this.repeaterKey,
    required this.repeaterName,
    required this.tripTimeMs,
    this.path,
  });

  String? get repeaterKeyHex =>
      repeaterKey != null ? pubKeyToHex(repeaterKey!) : null;
}

class ChannelMessage {
  static const Object _unset = Object();

  final Uint8List? senderKey;
  final String senderName;
  final String text;
  final String? rawText;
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
  final bool wasBinaryTransport;

  /// True when this message arrived while its sender was blocked.
  ///
  /// Stored with the message and never cleared: lifting a block must not
  /// resurrect a marker or a `del:` command from the muted period, and
  /// revealing the text by hand must not either.
  final bool wasBlocked;

  /// The persisted stamp only affects behavior while the legacy mode is on.
  bool get isLegacyBlocked => LegacySenderBlocker.instance.enabled && wasBlocked;

  /// A separate verdict for this post. It never changes the sender's block.
  final FilterVerdict? filterVerdict;

  /// A manual restore keeps this particular post visible under current rules.
  final bool filterRestored;

  bool get isFiltered => filterVerdict != null;

  final int? binaryPacketBytes;
  final Uint8List? rawPayload;
  final DateTime timestamp;
  final DateTime receivedAt;
  // Internal first-TX anchor. UI ordering and labels use receivedAt.
  final DateTime? sentByRadioAt;
  final List<int> sentByRadioWaitSeconds;
  final bool isOutgoing;
  final ChannelMessageStatus status;
  final List<Repeat> repeats;
  final int repeatCount;

  /// Repeated transmissions of this packet under the resend-until-N-hops
  /// setting: 0 for an incoming message and for one sent once.
  final int resendCount;
  final int directTotalHops;
  final int directCompletedHops;
  final List<int> directObservedPath;
  final int directPathHashWidth;
  final bool sentWithTxPowerBoost;
  final bool sentWithAdaptiveLna;
  final int? pathLength;
  final int? pathHashWidth;
  final Uint8List pathBytes;
  final List<Uint8List> pathVariants;

  /// Per-route signal readings collected from repeated copies of this packet.
  /// [snr] and [rssi] remain the bubble-compatible primary reading.
  final List<ChannelPathObservation> pathObservations;
  final int? channelIndex;
  final String? packetRegion;
  final bool packetRegionInfoAvailable;
  final bool packetRegionNotMatched;
  final int? noRetransmissionWarningSeconds;
  final String messageId;
  final String? packetHash;
  final String? replyToMessageId;
  final String? replyToSenderName;
  final String? replyToText;

  /// True when this reply's quote fragment matched a message in local history,
  /// so [replyToMessageId] is the post the sender actually answered rather
  /// than merely that sender's newest one.
  ///
  /// Decided once on receipt, because the fragment is only matched against
  /// history there, and read while replies are drawn as plain mentions
  /// (`AppSettings.incomingQuoteAsMentions`) — that rendering is for replies
  /// whose target is a guess. An MCMP v3 reply needs no flag of its own:
  /// `containerReplyTimestamp` together with a resolved [replyToMessageId] says
  /// the same thing. `ExactQuoteHelper.rendersAsQuote` reads both.
  final bool replyIsExact;
  final Map<String, List<String?>> reactions;
  final String? sharedHistorySourceName;
  final String? sourceLabel;
  final String? mcoE1;

  ChannelMessage({
    this.senderKey,
    required this.senderName,
    required this.text,
    this.rawText,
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
    this.wasBinaryTransport = false,
    this.wasBlocked = false,
    this.filterVerdict,
    this.filterRestored = false,
    this.binaryPacketBytes,
    this.rawPayload,
    required this.timestamp,
    DateTime? receivedAt,
    this.sentByRadioAt,
    List<int>? sentByRadioWaitSeconds,
    required this.isOutgoing,
    this.status = ChannelMessageStatus.pending,
    this.repeats = const [],
    this.repeatCount = 0,
    this.resendCount = 0,
    this.directTotalHops = 0,
    this.directCompletedHops = 0,
    this.directObservedPath = const [],
    this.directPathHashWidth = 1,
    this.sentWithTxPowerBoost = false,
    this.sentWithAdaptiveLna = false,
    this.pathLength,
    this.pathHashWidth,
    Uint8List? pathBytes,
    List<Uint8List>? pathVariants,
    List<ChannelPathObservation>? pathObservations,
    double? snr,
    int? rssi,
    this.channelIndex,
    this.packetRegion,
    this.packetRegionInfoAvailable = false,
    this.packetRegionNotMatched = false,
    this.noRetransmissionWarningSeconds,
    String? messageId,
    this.packetHash,
    this.replyToMessageId,
    this.replyToSenderName,
    this.replyToText,
    this.replyIsExact = false,
    Map<String, List<String?>>? reactions,
    this.sharedHistorySourceName,
    this.sourceLabel,
    this.mcoE1,
  }) : receivedAt = receivedAt ?? DateTime.now(),
       messageId =
           messageId ??
           '${timestamp.millisecondsSinceEpoch}_${senderName.hashCode}_${text.hashCode}',
       sentByRadioWaitSeconds = sentByRadioWaitSeconds ?? const [],
       reactions = reactions ?? {},
       pathBytes = pathBytes ?? Uint8List(0),
       pathVariants = _mergePathVariants(
         pathBytes ?? Uint8List(0),
         pathVariants,
       ),
       pathObservations = ChannelPathSignalHelper.includeReading(
         observations: pathObservations,
         pathBytes: pathBytes ?? Uint8List(0),
         snr: snr,
         rssi: rssi,
       );

  String? get senderKeyHex =>
      senderKey != null ? pubKeyToHex(senderKey!) : null;

  ChannelPathObservation? get primaryPathObservation =>
      ChannelPathSignalHelper.find(pathObservations, pathBytes);

  /// What our own radio measured for the route currently shown in the bubble.
  /// RSSI is absent when only the channel-message response was observed.
  double? get snr => primaryPathObservation?.snr;
  int? get rssi => primaryPathObservation?.rssi;

  /// True when the sender's clock put [timestamp] clearly ahead of the time
  /// this device received the message.
  bool get hasFutureTimestamp =>
      timestamp.difference(receivedAt) > futureTimestampTolerance;

  ChannelMessage copyWith({
    ChannelMessageStatus? status,
    bool? isOutgoing,
    DateTime? timestamp,
    List<Repeat>? repeats,
    int? repeatCount,
    int? resendCount,
    int? directTotalHops,
    int? directCompletedHops,
    List<int>? directObservedPath,
    int? directPathHashWidth,
    bool? sentWithTxPowerBoost,
    bool? sentWithAdaptiveLna,
    int? pathLength,
    int? pathHashWidth,
    Uint8List? pathBytes,
    List<Uint8List>? pathVariants,
    List<ChannelPathObservation>? pathObservations,
    int? channelIndex,
    Object? packetRegion = _unset,
    bool? packetRegionInfoAvailable,
    bool? packetRegionNotMatched,
    Object? noRetransmissionWarningSeconds = _unset,
    String? packetHash,
    String? replyToMessageId,
    String? replyToSenderName,
    String? replyToText,
    bool? replyIsExact,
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
    bool? wasBinaryTransport,
    bool? wasBlocked,
    Object? filterVerdict = _unset,
    bool? filterRestored,
    Object? binaryPacketBytes = _unset,
    Uint8List? rawPayload,
    Object? sharedHistorySourceName = _unset,
    Object? sourceLabel = _unset,
    Object? mcoE1 = _unset,
    DateTime? receivedAt,
    Object? sentByRadioAt = _unset,
    List<int>? sentByRadioWaitSeconds,
    Map<String, List<String?>>? reactions,
  }) {
    return ChannelMessage(
      senderKey: senderKey,
      senderName: senderName,
      text: text,
      rawText: rawText,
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
      wasBinaryTransport: wasBinaryTransport ?? this.wasBinaryTransport,
      wasBlocked: wasBlocked ?? this.wasBlocked,
      filterVerdict: filterVerdict == _unset
          ? this.filterVerdict
          : filterVerdict as FilterVerdict?,
      filterRestored: filterRestored ?? this.filterRestored,
      binaryPacketBytes: binaryPacketBytes == _unset
          ? this.binaryPacketBytes
          : binaryPacketBytes as int?,
      rawPayload: rawPayload ?? this.rawPayload,
      sharedHistorySourceName: sharedHistorySourceName == _unset
          ? this.sharedHistorySourceName
          : sharedHistorySourceName as String?,
      sourceLabel: sourceLabel == _unset
          ? this.sourceLabel
          : sourceLabel as String?,
      mcoE1: mcoE1 == _unset ? this.mcoE1 : mcoE1 as String?,
      timestamp: timestamp ?? this.timestamp,
      receivedAt: receivedAt ?? this.receivedAt,
      sentByRadioAt: sentByRadioAt == _unset
          ? this.sentByRadioAt
          : sentByRadioAt as DateTime?,
      sentByRadioWaitSeconds:
          sentByRadioWaitSeconds ?? this.sentByRadioWaitSeconds,
      isOutgoing: isOutgoing ?? this.isOutgoing,
      status: status ?? this.status,
      repeats: repeats ?? this.repeats,
      repeatCount: repeatCount ?? this.repeatCount,
      resendCount: resendCount ?? this.resendCount,
      directTotalHops: directTotalHops ?? this.directTotalHops,
      directCompletedHops: directCompletedHops ?? this.directCompletedHops,
      directObservedPath: directObservedPath ?? this.directObservedPath,
      directPathHashWidth: directPathHashWidth ?? this.directPathHashWidth,
      sentWithTxPowerBoost: sentWithTxPowerBoost ?? this.sentWithTxPowerBoost,
      sentWithAdaptiveLna: sentWithAdaptiveLna ?? this.sentWithAdaptiveLna,
      pathLength: pathLength ?? this.pathLength,
      pathHashWidth: pathHashWidth ?? this.pathHashWidth,
      pathBytes: pathBytes ?? this.pathBytes,
      pathVariants: pathVariants ?? this.pathVariants,
      pathObservations: pathObservations ?? this.pathObservations,
      channelIndex: channelIndex ?? this.channelIndex,
      packetRegion: packetRegion == _unset
          ? this.packetRegion
          : packetRegion as String?,
      packetRegionInfoAvailable:
          packetRegionInfoAvailable ?? this.packetRegionInfoAvailable,
      packetRegionNotMatched:
          packetRegionNotMatched ?? this.packetRegionNotMatched,
      noRetransmissionWarningSeconds: noRetransmissionWarningSeconds == _unset
          ? this.noRetransmissionWarningSeconds
          : noRetransmissionWarningSeconds as int?,
      messageId: messageId,
      packetHash: packetHash ?? this.packetHash,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      replyToSenderName: replyToSenderName ?? this.replyToSenderName,
      replyToText: replyToText ?? this.replyToText,
      replyIsExact: replyIsExact ?? this.replyIsExact,
      reactions: reactions ?? this.reactions,
    );
  }

  static ChannelMessage? fromFrame(
    Uint8List frame, {
    bool includeSenderNameInCompressionRatio = false,
    bool isOutgoing = false,
    String? sourceLabel,
  }) {
    // CHANNEL_MSG_RECV format varies by version:
    // V3: [0]=code [1]=SNR [2]=rsv1 [3]=rsv2 [4]=channel_idx [5]=path_len [path... optional] [txt_type] [timestamp x4] [text...]
    // Non-V3: [0]=code [1]=channel_idx [2]=path_len [3]=txt_type [4-7]=timestamp [8+]=text
    if (frame.length < 8) return null;
    try {
      final reader = BufferReader(frame);
      final code = reader.readByte();
      if (code != respCodeChannelMsgRecv && code != respCodeChannelMsgRecvV3) {
        return null;
      }

      int pathLen;
      int txtType;
      int? packetPathHashWidth;
      Uint8List pathBytes = Uint8List(0);
      int channelIdx;
      // Only V3 frames report the reception, and only its SNR — RSSI reaches
      // the app through the raw RX log push instead.
      double? snr;
      if (code == respCodeChannelMsgRecvV3) {
        snr = reader.readInt8() / 4.0;
        final flags = reader.readByte();
        final hasPath = (flags & 0x01) != 0;
        reader.skipBytes(1); // Skip reserved byte
        channelIdx = reader.readByte();
        final pathByte = reader.readUInt8();
        if (pathByte == 0xFF) {
          // The firmware's "no path": a packet that arrived over a direct
          // route, or a message the node itself put into the queue (its own
          // keyboard, a TerminalCLI reply). The v1 frame and the channel-data
          // frame report the same byte as -1; unpacked as width and hop
          // count it would claim 63 hops of 4-byte hashes.
          pathLen = -1;
        } else {
          // pathByte packs: top 2 bits = hash width mode, low 6 bits = hop count
          packetPathHashWidth = ((pathByte & 0xC0) >> 6) + 1;
          final hopCount = pathByte & 0x3F;
          pathLen = hopCount;
          // If a path is present, read hopCount * width bytes
          if (hasPath && hopCount > 0) {
            final totalPathBytes = hopCount * packetPathHashWidth;
            pathBytes = reader.readBytes(totalPathBytes);
          }
        }
        // After consuming optional path bytes, read the text type byte.
        txtType = reader.readByte();
      } else {
        channelIdx = reader.readByte();
        final pathByte = reader.readUInt8();
        pathLen = pathByte == 0xFF ? -1 : pathByte & 0x3F;
        txtType = reader.readByte();
      }
      final timestampRaw = reader.readUInt32LE();

      if (txtType != txtTypePlain) {
        return null;
      }

      final text = reader.readCString();

      // Extract sender name and actual message from "name: msg" format
      String senderName = 'Unknown';
      String actualText = text;

      final colonIndex = text.indexOf(':');
      if (colonIndex > 0 && colonIndex < text.length - 1 && colonIndex < 50) {
        final potentialSender = text.substring(0, colonIndex);
        if (!RegExp(r'[:\[\]]').hasMatch(potentialSender)) {
          senderName = potentialSender;
          final offset =
              (colonIndex + 1 < text.length && text[colonIndex + 1] == ' ')
              ? colonIndex + 2
              : colonIndex + 1;
          actualText = text.substring(offset);
        }
      }

      final decodedDetails = MessageTextCodec.tryDecodeKnownCompressionDetails(
        actualText,
        inheritedTimestamp: timestampRaw,
      );
      final decodedText = decodedDetails?.text ?? actualText;
      final compression = MessageCompressionMetadata.fromEncodedText(
        encodedText: actualText,
        decodedText: decodedText,
        sharedPayloadBytes: includeSenderNameInCompressionRatio
            ? utf8.encode('$senderName: ').length
            : 0,
      );

      final mcmpMessage = decodedDetails?.mcmpMessage;
      return ChannelMessage(
        senderKey: null,
        senderName: senderName,
        text: decodedText,
        rawText: actualText,
        wasMcmpCompressed:
            MeshCompressor.instance.hasPrefix(actualText) ||
            McmpAppCodec.isTextPayload(actualText) ||
            decodedDetails?.mcotxtMessage != null,
        compressionType: compression?.type,
        compressionSavingsPercent: compression?.savingsPercent,
        compressionOriginalBytes: compression?.originalBytes,
        compressionPayloadBytes: compression?.payloadBytes,
        mcmpSignatureStatus:
            mcmpMessage?.signatureStatus ?? McmpSignatureStatus.none,
        containerTimestamp:
            mcmpMessage?.timestamp ??
                decodedDetails?.mcotxtMessage?.metadataTimestamp,
        containerSenderName:
            mcmpMessage?.senderName ?? decodedDetails?.mcotxtMessage?.senderName,
        mcmpIsSigned: mcmpMessage?.isSigned ?? false,
        mcmpSignature: mcmpMessage?.signature,
        containerReplyAuthorName:
            mcmpMessage?.replyAuthorName ??
            decodedDetails?.mcotxtMessage?.replyAuthorName,
        containerReplyTimestamp:
            mcmpMessage?.replyTimestamp ??
            decodedDetails?.mcotxtMessage?.replyTimestamp,
        timestamp: DateTime.fromMillisecondsSinceEpoch(timestampRaw * 1000),
        isOutgoing: isOutgoing,
        status: ChannelMessageStatus.sent,
        pathLength: pathLen,
        pathHashWidth: packetPathHashWidth,
        pathBytes: pathBytes,
        snr: snr,
        channelIndex: channelIdx,
        sourceLabel: sourceLabel,
      );
    } catch (e) {
      appLogger.error('Error parsing channel message frame: $e');
      // If parsing fails, return null to avoid crashes
      return null;
    }
  }

  static ChannelMessage outgoing(
    String text,
    String senderName,
    int channelIndex, {
    String? rawText,
    String? messageId,
    DateTime? timestamp,
    DateTime? receivedAt,
    String? originalText,
    String? translatedLanguageCode,
    String? translationModelId,
    String? replyToMessageId,
    String? replyToSenderName,
    String? replyToText,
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
    bool wasBinaryTransport = false,
    int? binaryPacketBytes,
    Uint8List? rawPayload,
    String? packetRegion,
    bool packetRegionInfoAvailable = false,
    bool packetRegionNotMatched = false,
  }) {
    return ChannelMessage(
      senderKey: null,
      senderName: senderName,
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
      wasBinaryTransport: wasBinaryTransport,
      binaryPacketBytes: binaryPacketBytes,
      rawPayload: rawPayload,
      timestamp: timestamp ?? DateTime.now(),
      receivedAt: receivedAt,
      isOutgoing: true,
      status: ChannelMessageStatus.pending,
      messageId: messageId,
      pathLength: null,
      pathBytes: Uint8List(0),
      pathVariants: const [],
      channelIndex: channelIndex,
      packetRegion: packetRegion,
      packetRegionInfoAvailable: packetRegionInfoAvailable,
      packetRegionNotMatched: packetRegionNotMatched,
      replyToMessageId: replyToMessageId,
      replyToSenderName: replyToSenderName,
      replyToText: replyToText,
    );
  }

  static List<Uint8List> _mergePathVariants(
    Uint8List pathBytes,
    List<Uint8List>? pathVariants,
  ) {
    final merged = <Uint8List>[];

    void addPath(Uint8List bytes) {
      if (bytes.isEmpty) return;
      for (final existing in merged) {
        if (_pathsEqual(existing, bytes)) return;
      }
      merged.add(bytes);
    }

    if (pathVariants != null) {
      for (final variant in pathVariants) {
        addPath(variant);
      }
    }
    addPath(pathBytes);
    return merged;
  }

  static bool _pathsEqual(Uint8List a, Uint8List b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  static final _replyMentionPattern = RegExp(
    r'^@\[([^\]]+)\]\s+(.+)$', dotAll: true,
  );

  static ReplyInfo? parseReplyMention(String text) {
    if (!text.startsWith('@[')) {
      return null;
    }
    final match = _replyMentionPattern.firstMatch(text);
    if (match == null) return null;
    return ReplyInfo(
      mentionedNode: match.group(1)!,
      actualMessage: match.group(2)!,
    );
  }

  ReactionInfo? parseReaction() {
    final reactionInfo = ReactionHelper.parseReaction(text);
    reactionInfo?.senderName = senderName;
    return reactionInfo;
  }

  String computeReactionHash() {
    return ReactionHelper.computeReactionHash(
      timestamp.millisecondsSinceEpoch ~/ 1000,
      senderName,
      text,
    );
  }

  List<ReactionInfo> reactionList() {
    final hash = computeReactionHash();
    final result = <ReactionInfo>[];
    for (final entry in reactions.entries) {
      for (final senderName in entry.value) {
        result.add(
          ReactionInfo(
            targetHash: hash,
            emoji: entry.key,
            senderName: senderName,
            hashType: HashType.ours,
          ),
        );
      }
    }
    return result;
  }
}

class ReplyInfo {
  final String mentionedNode;
  final String actualMessage;

  ReplyInfo({required this.mentionedNode, required this.actualMessage});
}
