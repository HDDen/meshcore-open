part of '../services/additional_identity_inbox.dart';

class _McoE2 {
  static List<McoE4> a(AdditionalIdentityInbox p0, int p1, int p2,
      Iterable<Contact> p3, String p4,
      Uint8List? Function(Uint8List, Uint8List) p5) {
    if (p0._disposed) { return []; }
    final q0 = p0._revision;
    return [for (final q1 in p0._recipients[p1] ?? <_Recipient>[])
      if (q1.entry.identity.publicKeyHex != p4)
        for (final q2 in p3)
          if (q2.type == advTypeChat && q2.publicKey.length == pubKeySize &&
              q2.publicKey.first == p2 && !p0._ownKeys.contains(q2.publicKeyHex))
            McoE4(a: '${q1.entry.identity.publicKeyHex}:${q2.publicKeyHex}',
              b: '${q1.entry.name} / ${q2.name}',
              c: (q3) {
                if (q0 != p0._revision || p0._disposed) { return null; }
                final q4 = q1.secretFor(q2);
                return q4 == null ? null : p5(q4, q3);
              },
              d: (q3, q4, q5, q6) async {
                if (q0 != p0._revision || p0._disposed || !q6()) { return 0; }
                final q7 = DirectEchoRecovery.parsePlaintext(q4);
                if (q7 == null) { return 0; }
                final q8 = utf8.decode(q7.textBytes);
                final q9 = q1.entry.identity.publicKeyHex;
                final q10 = await p0._storage.insertAdditionalIdentityMessage((
                  recipientKey: q9, senderKey: q2.publicKeyHex, senderName: q2.name,
                  peerType: q2.type, roomAuthorHex: null, timestampSeconds: q7.timestamp,
                  receivedAtMs: q5.a.millisecondsSinceEpoch, wireText: q8,
                  text: MessageTextCodec.tryDecodeKnownCompression(q8,
                    inheritedTimestamp: q7.timestamp) ?? q8,
                  isUnread: !(p0._visibleChats[q2.publicKeyHex]?.any((q11) => q11(q9)) ?? false),
                  isOutgoing: false, status: MessageStatus.delivered, rowId: 0,
                  sentByFlood: null, region: null, path: null, dispatchedAtMs: null,
                  tripTimeMs: null, airtimeMs: null, usedCyr2Lat: false,
                ));
                if (q10) { p0._historyChanged(); }
                return q10 ? 1 : 2;
              }),
    ];
  }
}
