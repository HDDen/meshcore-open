part of '../connector/meshcore_connector.dart';

class _McoD0 {
  final _a = DirectEchoKeyStore();
  TxPowerSession? _b;
  Object? _c;

  void a() {
    c();
    _c = Object();
  }

  void c() {
    _a.clear();
    _b = null;
  }

  void b(MeshCoreConnector p0, SettingsSectionsService? p1) {
    final p2 = _c;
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
        await p0._dispatchFrame(
          Uint8List.fromList([cmdSendRawPacket, q1, ...q0]),
          waitForGenericAck: true,
          beforeSend: () {
            if (p0._disposed || !identical(p0._settingsSectionsService, p1) ||
                !q2()) {
              throw StateError(p3?.call(1) ?? '');
            }
          },
        );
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
    );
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
}
