part of '../connector/meshcore_connector.dart';

typedef _McoD2 = ({Uint8List a, void Function() b});

class _McoD0 {
  final _a = DirectEchoKeyStore();
  final _e = DirectEchoKeyStore();
  TxPowerSession? _f;
  void Function()? _i;
  TxPowerSession? _b;
  Object? _c;
  final _d = Set<Uint8List>.identity();

  void a() {
    c();
    _c = Object();
  }

  void c() {
    _a.clear();
    n();
    _i = null;
    _b = null;
    _d.clear();
  }

  void b(MeshCoreConnector p0, SettingsSectionsService? p1) {
    final p2 = _c;
    _i = p1?.mcoZ5;
    final p3 = p1?.mcoQ1;
    final p4 = p1?.mcoQ2;
    p1?.mcoQ0(
      a: () => (
        a: (p0.txPowerSession, p0.currentFreqHz, p0.currentBwHz,
          p0.currentSf, p0.currentCr),
        b: p0.selfPublicKeyHex,
        c: !p0._disposed && identical(p0._settingsSectionsService, p1) &&
            p0.isSessionReady && !p0.isOfflineMode && !p0.isReviewMode &&
            !p0.isRestartingTransport && !p0._awaitingSelfInfo &&
            !p0._isLoadingContacts && !p0._isSyncingChannels && !p0._channelSyncInFlight,
        d: p0._clientRepeat,
        e: p0.supportsRawPacketSend,
        f: p0.currentSf,
      ),
      b: (q0, q1, q2) => p0._runChannelCommandLocked(() async {
        if (q0.length > maxFrameSize - 2 || q0.length < 2) {
          throw ArgumentError(p3?.call(0));
        }
        final q3 = Uint8List.fromList([cmdSendRawPacket, q1, ...q0]);
        _d.add(q3);
        try {
          await p0._dispatchFrame(q3, waitForGenericAck: true, beforeSend: () {
            if (p0._disposed || !identical(p0._settingsSectionsService, p1) || !q2()) {
              throw StateError(p3?.call(1) ?? '');
            }
          });
        } finally { _d.remove(q3); }
      }),
      c: p0._estimateTextPacketAirtime,
      d: (q0) {
        final q1 = p0._parseRawPacket(q0);
        return q1 != null && !p0._resolvePacketRegion(q1).notMatched;
      },
      e: (q0, q1) {
        if (p0._disposed || !identical(p0._settingsSectionsService, p1) ||
            !p0.hasLoadedContacts || p0.isLoadingContacts) {
          return (complete: false, plaintext: null);
        }
        var q2 = true;
        for (final q3 in DirectEchoRecovery.candidateSenders(p0._contacts, q0)) {
          final q4 = _a.hasKey && _b == p0.txPowerSession
              ? _a : p0._directEchoKeys;
          final q5 = q4.secretFor(q3);
          if (q5 == null) {
            q2 = false;
            continue;
          }
          final q6 = p0._decryptPayload(q5, q1);
          if (q6 != null && q6.isNotEmpty) {
            return (complete: true, plaintext: q6);
          }
        }
        return (complete: q2, plaintext: null);
      },
      f: () => [...RegionStore().loadRegions(), ?p0._defaultRegionScope],
      g: p0._computeRegionTransportCode,
      h: (q0) async {
        final q1 = p0.txPowerSession;
        bool q2() => !p0._disposed && q1 != null &&
            identical(_c, p2) &&
            identical(p0._settingsSectionsService, p1) &&
            p0.txPowerSession == q1 && p0.isSessionReady &&
            !p0.isRestartingTransport && q0();
        if (q1 == null || !q2()) return false;
        Uint8List? q3;
        try {
          q3 = await p0._exportNodePrivateKey(q1, q0: q2);
          if (q3 == null || !q2()) return false;
          if (!await MeshCoreExpandedIdentity.mcoD4(q3, q1.nodeKey) ||
              !q2()) {
            return false;
          }
          _a.setPrivateKey(q3);
          _b = q1;
          return true;
        } catch (_) {
          p4?.call(2);
          return false;
        } finally {
          if (q3 != null) { q3.fillRange(0, q3.length, 0); }
        }
      },
      i: () {
        if (identical(_c, p2)) c();
      },
      j: (q0) => d(p0, p1, q0)?.a,
      k: (q0) {
        final q1 = d(p0, p1, q0);
        if (q1 == null) {
          return null;
        }
        q1.a.fillRange(0, q1.a.length, 0);
        return q1.b;
      },
      l: () {
        if (p0._disposed || !identical(p0._settingsSectionsService, p1)) {
          return [];
        }
        final q0 = p0._channels.isNotEmpty ? p0._channels : p0._cachedChannels;
        return [for (final q1 in q0) if (!q1.isEmpty)
          (a: crypto.sha256.convert(q1.psk).toString(), b: q1.name)];
      },
      m: () => [
        Map<String, String>.of(Cyr2Lat.defaultCharMap),
        Map<String, String>.of(Cyr2Lat.extendedCharMap),
        Map<String, String>.of(Cyr2Lat.transliterationCharMap),
        for (final q0 in p0._appSettingsService?.settings.cyr2latProfiles ?? const <Cyr2LatProfile>[])
          Map<String, String>.of(q0.charMap),
      ],
      n: (q0) {
        final q1 = p0._appSettingsService;
        q1?.addListener(q0);
        return () => q1?.removeListener(q0);
      },
      s: (q0, q1) => h(p0, p1, q0, q1),
      t: () => p0.pathHashByteWidth,
      u: mcoD1,
      v: () {
        if (p0._disposed || !identical(p0._settingsSectionsService, p1)) { return []; }
        return [for (final q0 in p0.contacts) (a: List<int>.of(q0.publicKey), b: q0.name, c: q0.type)];
      },
      w: () {
        if (p0._disposed || !identical(p0._settingsSectionsService, p1)) { return []; }
        return [for (final q0 in p0.discoveredContacts) if (q0.publicKeyHex != p0.storageKeyHex)
          (a: List<int>.of(q0.publicKey), b: q0.name, c: q0.type)];
      },
      r: (q0) => buildMessageSearchQueries(q0, maps: [
        for (final q1 in p0._appSettingsService?.settings.cyr2latProfiles ?? const <Cyr2LatProfile>[])
          q1.charMap,
      ]),
      q: (q0, q1) => f(p0, p1, q0, q1),
      o: (q0, q1) => e(p0, p1, q0, q1),
      p: (q0) {
        p0.addListener(q0);
        return () { if (!p0._disposed) p0.removeListener(q0); };
      },
    );
  }

  void g(MeshCoreConnector p0, SettingsSectionsService? p1, Uint8List q0) {
    if (p0._disposed || p1 == null || _d.contains(q0) || q0.isEmpty ||
        !const {cmdSendTxtMsg, cmdSendChannelTxtMsg, cmdSendChannelData,
          cmdSendRawPacket}.contains(q0[0])) {
      return;
    }
    p1.mcoQ3(p0.selfPublicKeyHex, q0, c: p0._selfName, d: p0._channelPskFor,
      e: (q1) {
        for (final q2 in p0._contacts) {
          if (q2.publicKey.length == 32 && q1.length == 6 &&
              listEquals(q2.publicKey.sublist(0, 6), q1)) {
            return q2.publicKey;
          }
        }
        return null;
      },
      f: ChannelEchoRecovery.encryptedPayloadFor);
  }

  ({bool a, Uint8List? b}) h(MeshCoreConnector p0, SettingsSectionsService? p1,
      Uint8List q0, List<Uint8List> q1) {
    if (p0._disposed || !identical(p0._settingsSectionsService, p1)) {
      return (a: false, b: null);
    }
    final q2 = p0._parseRawPacket(q0);
    if (q2 == null || q2.payloadType != 2 || q2.payload.length < 5) {
      return (a: false, b: null);
    }
    final q3 = _a.hasKey && _b == p0.txPowerSession ? _a : p0._directEchoKeys;
    if (!q3.hasKey) { return (a: false, b: null); }
    final q4 = <Uint8List>[...q1,
      for (final q5 in p0._contacts) if (q5.publicKey.length == 32) q5.publicKey];
    final q5 = <String>{};
    var q6 = false, q7 = true;
    for (final q8 in q4) {
      if (q8.length != 32 || q8[0] != q2.payload[0] || !q5.add(pubKeyToHex(q8))) {
        continue;
      }
      q6 = true;
      final q9 = Contact(publicKey: q8, name: '', type: advTypeChat,
        pathLength: -1, path: Uint8List(0), lastSeen: DateTime.fromMillisecondsSinceEpoch(0));
      final q10 = q3.secretFor(q9);
      if (q10 == null) { q7 = false; continue; }
      final q11 = p0._decryptPayload(q10, Uint8List.sublistView(q2.payload, 2));
      if (q11 != null) { return (a: true, b: q11); }
    }
    return (a: q6 && q7, b: null);
  }

  Future<({bool? a, String? b})?> f(MeshCoreConnector p0, SettingsSectionsService? p1,
      Uint8List q0, List<String> q1) async {
    final q2 = p0.txPowerSession;
    bool q3() => !p0._disposed && q2 != null && p0.txPowerSession == q2 &&
      identical(p0._settingsSectionsService, p1);
    if (!q3()) return null;
    final q4 = p0._parseRawPacket(q0), q5 = d(p0, p1, q0);
    if (q4 == null || q5 == null) return null;
    try {
      DecodedMcmpAppMessage? q6;
      String? q7;
      if (q4.payloadType == 5) {
        if (q5.a.length < 6 || (q5.a[4] >> 2) != 0) return null;
        final q8 = BufferReader(q5.a);
        final q9 = q8.readUInt32LE();
        q8.readByte();
        final q10 = p0._splitSenderText(q8.readCString());
        q7 = q10.senderName;
        q6 = MessageTextCodec.tryDecodeKnownCompressionDetails(q10.text,
          inheritedTimestamp: q9)?.mcmpMessage;
        if (q6 == null) {
          return (a: q10.text.trimLeft().startsWith(McmpAppCodec.textPrefix) ? null : false, b: null);
        }
      } else {
        final q8 = p0._groupDataOf(q5.a);
        if (q8 == null) return null;
        final q9 = ChannelBinaryDataHelper.tryDecodeAppData(dataType: q8.dataType, payload: q8.payload);
        q7 = q9?.senderName;
        q6 = q9?.mcmpMessage;
        if (q6 == null) { return (a: q8.dataType == ChannelAppDataHelper.appDataType && q9 == null ? null : false, b: null); }
      }
      if (q7 == null) return null;
      if (q6.signature == null) { return (a: false, b: null); }
      for (final q8 in p0._channels.isNotEmpty ? p0._channels : p0._cachedChannels) {
        if (q8.isEmpty || crypto.sha256.convert(q8.psk).toString() != q5.b) continue;
        final q9 = [...p0._contacts];
        for (final q10 in q1) {
          if (!RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(q10)) continue;
          q9.add(Contact(publicKey: hexToPubKey(q10), name: q7, type: advTypeChat,
            pathLength: -1, path: Uint8List(0), lastSeen: DateTime.fromMillisecondsSinceEpoch(0)));
        }
        final q10 = await McmpSignatureVerifier.verifyChannelMessage(message: q6,
          senderName: q7, channelPsk: q8.psk, contacts: q9);
        return (a: true, b: q3() && q10.status == McmpSignatureStatus.valid ? q10.verifiedSenderKeyHex : null);
      }
      return (a: true, b: null);
    } finally { q5.a.fillRange(0, q5.a.length, 0); }
  }

  Future<bool> e(MeshCoreConnector p0, SettingsSectionsService? p1,
      Uint8List q0, bool Function() q1) async {
    final q2 = p0.txPowerSession;
    bool q3() => !p0._disposed && q1() && q2 != null &&
        p0.txPowerSession == q2 && identical(p0._settingsSectionsService, p1);
    if (!q3()) return true;
    final q4 = p0._parseRawPacket(q0);
    if (q4 == null || !q4.isFlood || q4.pathBytes.isEmpty ||
        (q4.payloadType != 5 && q4.payloadType != 6) || q4.payload.length < 4) {
      return true;
    }
    var q5 = false;
    final q6 = p0._channels.isNotEmpty ? p0._channels : p0._cachedChannels;
    for (final q7 in q6) {
      if (q7.isEmpty || p0._isSuppressedChannelSlot(q7.index) ||
          p0._computeChannelHash(q7.psk) != q4.payload[0]) {
        continue;
      }
      final q8 = p0._decryptPayload(q7.psk, Uint8List.sublistView(q4.payload, 1));
      if (q8 == null) continue;
      try {
        String q9;
        String? q10;
        int? q11;
        _ParsedText? q12;
        if (q4.payloadType == 5) {
          if (q8.length < 6 || (q8[4] >> 2) != 0) continue;
          final q13 = BufferReader(q8);
          q11 = q13.readUInt32LE();
          q13.readByte();
          q12 = p0._splitSenderText(q13.readCString());
          q9 = HeardChannelPackets.textKey(channelIndex: q7.index,
            timestampSeconds: q11, senderName: q12.senderName, rawText: q12.text);
        } else {
          final q13 = p0._groupDataOf(q8);
          if (q13 == null) continue;
          q10 = p0._computeChannelDataHash(q7.index, q13.dataType, q13.payload);
          q9 = q10;
        }
        final q14 = await p0._heardChannelPackets.lookup(q9);
        if (!q3()) return true;
        if (q14 is HeardAsReaction) { q5 = true; continue; }
        final q15 = p0._channelMessages[q7.index];
        if (q15 == null) continue;
        final q16 = q15.lastIndexWhere((q17) => !q17.isOutgoing &&
          (q14 is HeardAsMessage ? q17.messageId == q14.messageId :
            q10 != null ? q17.packetHash == q10 :
            q17.timestamp.millisecondsSinceEpoch ~/ 1000 == q11 &&
            q17.senderName == q12?.senderName && (q17.rawText ?? q17.text) == q12?.text));
        if (q16 < 0) continue;
        final q17 = q15[q16];
        if (q17.pathVariants.isNotEmpty && q17.pathHashWidth != null &&
            q17.pathHashWidth != q4.pathHashWidth) {
          continue;
        }
        q5 = true;
        if (q17.pathVariants.any((q18) => p0._pathsEqual(q18, q4.pathBytes))) continue;
        final q18 = q17.copyWith(pathVariants: [...q17.pathVariants, q4.pathBytes],
          pathHashWidth: q17.pathHashWidth ?? q4.pathHashWidth);
        q15[q16] = q18;
        try {
          await p0._channelMessageStore.saveChannelMessage(q7.index, q18, requireBinding: true);
        } catch (_) {
          if (q3() && q16 < q15.length && identical(q15[q16], q18)) { q15[q16] = q17; }
          rethrow;
        }
        if (!q3()) return true;
        p0.notifyListeners();
      } finally { q8.fillRange(0, q8.length, 0); }
    }
    return q5;
  }

  ({Uint8List a, String b})? d(MeshCoreConnector p0,
      SettingsSectionsService? p1, Uint8List q0) {
    if (p0._disposed || !identical(p0._settingsSectionsService, p1)) {
      return null;
    }
    final q1 = p0._parseRawPacket(q0);
    if (q1 == null || q1.payloadVer != 0 || q1.payload.length < 4 ||
        (q1.payloadType != 5 && q1.payloadType != 6)) {
      return null;
    }
    final q2 = Uint8List.sublistView(q1.payload, 1);
    final q3 = p0._channels.isNotEmpty ? p0._channels : p0._cachedChannels;
    for (final q4 in q3) {
      if (q4.isEmpty || p0._computeChannelHash(q4.psk) != q1.payload[0]) {
        continue;
      }
      final q5 = p0._decryptPayload(q4.psk, q2);
      if (q5 != null) {
        return (a: q5, b: crypto.sha256.convert(q4.psk).toString());
      }
    }
    return null;
  }

  void n() {
    _e.clear();
    _f = null;
    _i?.call();
  }

  FutureOr<_McoD2?> j(MeshCoreConnector p0,
      SettingsSectionsService? p1, Uint8List q0, Uint8List q1, Channel? q2, bool q3) {
    // Unrelated frames retain synchronous ACK/work registration.
    if (p1 == null || q3 || _d.contains(q0) || q1.isEmpty ||
        !const {cmdSendChannelTxtMsg, cmdSendChannelData, cmdSendRawPacket}.contains(q1[0])) { return null; }
    if (q2 == null && q0.length >= 3) {
      if (q0[0] == cmdSendChannelTxtMsg) { q2 = p0._findChannelByIndex(q0[2]); }
      if (q0[0] == cmdSendChannelData) { q2 = p0._findChannelByIndex(q0[1]); }
    }
    if (q2 == null || !p1.mcoZ0) { return null; }
    final q4 = q2;
    final q5 = p0.txPowerSession;
    final q6 = p0.selfPublicKeyHex;
    bool current() => !p0._disposed && p0.isConnected && p0.txPowerSession == q5 &&
      p0.selfPublicKeyHex == q6 && identical(p0._settingsSectionsService, p1);
    _McoD2? prepare() {
      if (!current()) { throw StateError('S30a'); }
      final q7 = p1.mcoZ2(q1, b: p0.pathHashByteWidth, c: p0._selfName ?? 'Me',
        d: q4.index, e: q4.psk, f: p0._outgoingChannelRegion(q4.index), g: true,
        h: p0.supportsRawPacketSend, i: q0[0] == cmdSendRawPacket,
        j: ChannelEchoRecovery.encryptedPayloadFor, k: ChannelRawPacket.regionTransportCode);
      if (q7 == null) { throw StateError('S30a'); }
      return (a: q7.a, b: () {
        if (!current()) { throw StateError('S30a'); }
        q7.b();
      });
    }
    if (q1[0] != cmdSendRawPacket && p0.channelUsesRadioDefaultScope(q4.index) &&
        !p0._hasLoadedDefaultRegionScope) {
      return () async {
        await p0._refreshDefaultRegionScope();
        if (!p0._hasLoadedDefaultRegionScope) { throw StateError('S30c'); }
        return prepare();
      }();
    }
    return prepare();
  }

  Future<({DateTime? a})?> l(MeshCoreConnector p0, SettingsSectionsService? p1,
      Contact q0, String q1, int q2, int q3, bool q4,
      bool Function()? q5, void Function()? q6) async {
    if (!q4 || p1 == null || !p1.mcoZ0 || (q0.type != advTypeChat && q0.type != advTypeRoom)) { return null; }
    if (!p0.supportsRawPacketSend) { throw StateError('S30d'); }
    final q7 = p0.txPowerSession;
    final q8 = p0.selfPublicKeyHex;
    bool admission() => !p0._disposed && p0.isConnected && q7 != null &&
      p0.txPowerSession == q7 && p0.selfPublicKeyHex == q8 &&
      identical(p0._settingsSectionsService, p1) && p1.mcoZ0;
    bool current() => admission() && q5?.call() != false;
    if (q7 == null || !current()) { return (a: null); }
    if (!await p1.mcoZ1() || !current()) { throw StateError('S30a'); }
    if (!_e.hasKey || _f != q7) {
      Uint8List? q9;
      try {
        q9 = await p0._exportNodePrivateKey(q7, q0: current);
        if (q9 == null || !current() || !await MeshCoreExpandedIdentity.mcoD4(q9, q7.nodeKey) || !current()) {
          throw StateError('S30b');
        }
        _e.setPrivateKey(q9);
        _f = q7;
        _i = p1.mcoZ5;
      } finally { q9?.fillRange(0, q9.length, 0); }
    }
    var q9 = p0.getContactRegion(q0.publicKeyHex);
    if (ContactRegionStore.isUnscoped(q9)) {
      q9 = '';
    } else if (q9.isEmpty) {
      if (!p0._hasLoadedDefaultRegionScope) { await p0._refreshDefaultRegionScope(); }
      if (!p0._hasLoadedDefaultRegionScope) { throw StateError('S30c'); }
      q9 = p0._defaultRegionScope ?? '';
    }
    if (!current()) { return (a: null); }
    final q10 = _e.secretFor(q0);
    final q11 = p0._selfPublicKey;
    if (q10 == null || q11 == null) { throw StateError('S30b'); }
    final q12 = p1.mcoZ3(a: q8, b: q11, c: q0.publicKey, d: q10,
      e: q3, f: q2, g: Uint8List.fromList(utf8.encode(q1)), h: q9,
      i: p0.pathHashByteWidth, j: admission, k: ChannelEchoRecovery.encryptedPayloadFor,
      l: ChannelRawPacket.regionTransportCode, m: p0._estimateTextPacketAirtime);
    if (q12 == null) { throw StateError('S30a'); }
    final q13 = DateTime.now();
    try {
      await p0._dispatchFrame(q12.a, waitForGenericAck: true, beforeSend: () {
        if (!current()) { throw StateError('S30a'); }
        q12.c();
        q6?.call();
        p0._handleMessageSent(q12.b);
      });
      return (a: q13);
    } catch (error) {
      if (error is! TimeoutException) { q12.d(); }
      rethrow;
    }
  }

  void m(MeshCoreConnector p0, SettingsSectionsService? p1, Uint8List q0) {
    if (!_e.hasKey || _f != p0.txPowerSession || p1 == null || !p1.mcoZ0) { return; }
    final q1 = p1.mcoZ4(p0.selfPublicKeyHex, q0, (q2, q3) {
      for (final q4 in p0.allContactsUnfiltered) {
        if (listEquals(q4.publicKey, q2)) {
          final q5 = _e.secretFor(q4);
          return q5 == null ? null : p0._decryptPayload(q5, q3);
        }
      }
      return null;
    });
    if (q1 == null) { return; }
    p0._lastHeardAck = (ackHash: q1.b, attemptByte: q1.c, atFrame: p0._companionFrameSequence);
    p0._handleSendConfirmed(q1.a);
  }

  ({int a, int b, int c})? o(MeshCoreConnector p0, SettingsSectionsService? p1, int q0) {
    if (p1?.mcoZ0 != true) { return null; }
    final q1 = p0._findChannelByIndex(q0);
    if (q1 == null || p0._effectiveChannelRoute(q1) != null) { return null; }
    final q2 = p0._outgoingChannelRegion(q0).isNotEmpty ||
      (!p0._hasLoadedDefaultRegionScope && p0.channelUsesRadioDefaultScope(q0));
    return p1?.mcoZ6(p0.pathHashByteWidth, q2);
  }
}
