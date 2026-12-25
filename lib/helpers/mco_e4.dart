part of '../connector/meshcore_connector.dart';

class _McoE0 {
  void Function()? _a;
  bool _g = false;

  void a(MeshCoreConnector p0) {
    _a = mcoE7(McoE3(
      a: () => _g || p0._disposed || p0.isReviewMode || p0._isOfflineSharedMode ||
          (p0._selfPublicKey == null && !p0._hasLoadedCachedChannelStorage) ||
          p0.selfPublicKeyHex.isEmpty ? null : (p0.selfPublicKeyHex, p0._channelInboxRevision),
      b: (q0, q1, q2) => b(p0, q0, q1, q2),
      c: () => p0._disposed || p0.isReviewMode || p0._state != MeshCoreConnectionState.disconnected
        ? [] : f(p0),
      d: (q0) => e(p0, q0),
    ));
  }

  void z() { _a?.call(); _a = null; }

  List<(String, String)> f(MeshCoreConnector p0) {
    final q0 = <String>{
      for (final q1 in p0.offlineHistorySources) q1.scope,
      ...MessageHistoryStorage.instance.mcoE2,
      if (p0.lastRadio != null) SharedMessageHistoryHelper.scopeFor(p0.lastRadio!.publicKeyHex),
    };
    return [for (final q1 in q0.toList()..sort())
      if (RegExp(r'^[0-9a-f]{10}$').hasMatch(q1))
        (q1, (NodeIdentityStore()..setPublicKeyHex = q1).loadName() ?? q1.toUpperCase())];
  }

  Future<bool> e(MeshCoreConnector p0, String p1) async {
    bool q0() => !p0._disposed && !p0.isReviewMode &&
      p0._state == MeshCoreConnectionState.disconnected;
    if (_g || !q0() || !f(p0).any((q1) => q1.$1 == p1)) { return false; }
    _g = true;
    try {
      await p0._unreadStore.flush();
      if (!q0()) { return false; }
      if (p0.isLegacyOfflineSession) { await p0.exitOfflineHistory(); }
      if (!q0()) { return false; }
      p0._channelInboxRevision++;
      p0._clearDirectEchoKey('E01');
      p0._clearOfflineHistoryData();
      final q1 = p1.padRight(pubKeySize * 2, '0');
      p0._offlineScopeKeyHex = q1;
      p0._selfPublicKey = null; p0._selfPublicKeyHex = '';
      p0._selfName = (NodeIdentityStore()..setPublicKeyHex = p1).loadName();
      p0._hasLoadedCachedChannelStorage = false;
      await p0._loadOfflineState(q1);
      return q0() && p0.selfPublicKeyHex == q1 && p0._hasLoadedCachedChannelStorage;
    } finally { _g = false; }
  }

  List<McoE4> b(MeshCoreConnector p0, int q0, int q1, int? q2) {
    if (p0._disposed) { return []; }
    if (q0 == payloadTypeGRPTXT || q0 == payloadTypeGRPDATA) {
      return [for (final q3 in p0._channels.isNotEmpty ? p0._channels : p0._cachedChannels)
        if (!q3.isEmpty && !p0._isSuppressedChannelSlot(q3.index) && p0._computeChannelHash(q3.psk) == q1)
          McoE4(a: '${q3.index}', b: q3.name,
            c: (q4) => p0._decryptPayload(q3.psk, q4),
            d: (q4, q5, q6, q7) => c(p0, q3, q4, q5, q6, () => q7() &&
              identical(p0._findChannelByIndex(q3.index), q3))),
      ];
    }
    if (q0 != payloadTypeTXTMSG || q2 == null) { return []; }
    final q3 = p0._selfPublicKey;
    final q4 = q3 != null && q3.isNotEmpty && q3[0] == q1 && p0._directEchoKeys.hasKey;
    return [
      if (q4) for (final q5 in DirectEchoRecovery.candidateSenders(p0.allContactsUnfiltered, q2))
        if (q5.type == advTypeChat && q5.publicKeyHex != p0.selfPublicKeyHex)
          McoE4(a: q5.publicKeyHex, b: q5.name,
            c: (q6) {
              final q7 = p0._directEchoKeys.secretFor(q5);
              return q7 == null ? null : p0._decryptPayload(q7, q6);
            },
            d: (q6, q7, q8, q9) => d(p0, q5, q6, q7, q8,
              () => q9() && p0._directEchoKeys.hasKey)),
      ...?p0.additionalIdentityInbox?.mcoE0(q1, q2, p0.allContactsUnfiltered,
        q4 ? p0.selfPublicKeyHex : '', p0._decryptPayload),
    ];
  }

  Future<int> c(MeshCoreConnector p0, Channel p1, Uint8List p2, Uint8List p3,
      McoE5 p4, bool Function() p5) async {
    if (!p5()) { return 0; }
    final q0 = p0._parseRawPacket(p2);
    if (q0 == null) { return 0; }
    final q1 = Uint8List.fromList(p3);
    final q2 = p0._resolvePacketRegion(q0);
    final ChannelMessage? q3;
    if (q0.payloadType == payloadTypeGRPDATA) {
      q3 = p0._parseLogRxChannelData(q0, p1.index, q1);
    } else {
      if (q1.length < 6) { return 0; }
      q3 = ChannelMessage.fromFrame(Uint8List.fromList([
        respCodeChannelMsgRecv, p1.index, q0.isFlood ? 0 : 255, q1[4] >> 2,
        ...q1.take(4), ...q1.skip(5),
      ]), includeSenderNameInCompressionRatio:
        p0._appSettingsService?.settings.compressionRatioWithSenderName == true);
    }
    if (q3 == null) { return 0; }
    final q4 = q0.payloadType == payloadTypeGRPDATA ? p0._groupDataOf(q1) : null;
    final q5 = p0._channelCopiesTakeOldPath(p1.index) ? null : q4 != null
      ? p0._computeChannelDataHash(p1.index, q4.dataType, q4.payload)
      : HeardChannelPackets.textKey(channelIndex: p1.index,
          timestampSeconds: q3.timestamp.millisecondsSinceEpoch ~/ 1000,
          senderName: q3.senderName, rawText: q3.rawText ?? q3.text);
    final q6 = ChannelPacketRouting.receivedPath(q0.pathBytes, isFlood: q0.isFlood);
    if (q5 != null && await p0._foldHeardChannelCopy(q5, p1.index,
      receivedAt: p4.a, pathBytes: q6, pathLength: q0.isFlood ? q0.hopCount : 0,
      pathHashWidth: q0.pathHashWidth, snr: p4.b, mcoE1: p4.c,
      packetRegion: q2.region, packetRegionInfoAvailable: true,
      packetRegionNotMatched: q2.notMatched, canApply: p5)) { return 2; }
    var q10 = false;
    try {
      var q7 = q3.copyWith(receivedAt: p4.a, mcoE1: p4.c,
        pathObservations: ChannelPathSignalHelper.includeReading(
          observations: q3.pathObservations, pathBytes: q6, snr: p4.b, rssi: null),
        pathBytes: q6, pathLength: q0.isFlood ? q0.hopCount : 0,
        pathHashWidth: q0.pathHashWidth, packetRegion: q2.region,
        packetRegionInfoAvailable: true, packetRegionNotMatched: q2.notMatched,
        packetHash: q3.packetHash ?? p0._computeContentHash(p1.index,
          q3.timestamp.millisecondsSinceEpoch ~/ 1000, '${q3.senderName}: ${q3.text}'));
      final q8 = p0._resolveChannelReplyAnchor(p1.index,
        q7.containerReplyAuthorName, q7.containerReplyTimestamp);
      if (q8 != null) {
        q7 = q7.copyWith(replyToMessageId: q8.messageId,
          replyToSenderName: q8.senderName, replyToText: q8.text);
      }
      q7 = await p0._verifyInboundChannelMessage(q7);
      if (!p5()) { return 0; }
      q10 = true;
      final q9 = await p0._addChannelMessage(p1.index, q7, heardKey: q5, canApply: p5);
      if (!p5()) { return 0; }
      p0._maybeIncrementChannelUnread(q7, isNew: q9);
      p0.notifyListeners();
      if (q9 && !q7.isOutgoing) {
        final q11 = await p0.translateChannelMessage(p1.index, q7);
        if (p5()) { await p0._maybeNotifyChannelMessage(q7, channelName: p1.name, translationResult: q11); }
      }
      return q9 ? 1 : 2;
    } finally {
      if (q5 != null && !q10) { p0._heardChannelPackets.abandon(q5); }
    }
  }

  Future<int> d(MeshCoreConnector p0, Contact p1, Uint8List p2, Uint8List p3,
      McoE5 p4, bool Function() p5) async {
    if (!p5()) { return 0; }
    final q0 = DirectEchoRecovery.parsePlaintext(Uint8List.fromList(p3));
    final q1 = p0._parseRawPacket(p2);
    if (q0 == null || q1 == null) { return 0; }
    final q2 = DirectEchoRecovery.buildContactMessageFrame(p1.publicKey, q0, snr: p4.b);
    final q3 = p0._parseContactMessage(q2);
    if (q3 == null || q3.senderKeyHex != p1.publicKeyHex) { return 0; }
    await p0._loadMessagesForContact(p1.publicKeyHex);
    if (!p5()) { return 0; }
    final q5 = {for (final q6 in p0._conversations[p1.publicKeyHex] ?? <Message>[]) q6.messageId};
    final q4 = p0._resolvePacketRegion(q1);
    await p0._processIncomingMessage(q2, receivedAt: p4.a, canApply: p5,
      mcoE0: q3.copyWith(mcoE1: p4.c, receivedAt: p4.a,
        sentByFlood: q1.isFlood, packetRegion: q4.region,
        packetRegionInfoAvailable: true, packetRegionNotMatched: q4.notMatched));
    if (!p5()) { return 0; }
    return (p0._conversations[p1.publicKeyHex] ?? <Message>[])
      .any((q6) => !q5.contains(q6.messageId)) ? 1 : 2;
  }
}
