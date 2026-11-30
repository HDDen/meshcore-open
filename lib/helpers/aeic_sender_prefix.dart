import '../services/image_chunk_transport.dart' show senderPrefixFromKey;

const int kAeicAnonymousSenderPrefix = 0xAE1C;

/// Chooses the existing AEIC header's sender prefix without changing its format.
/// Names are matched exactly after trimming. Ambiguous names identify nobody.
int? resolveAeicSenderPrefix({
  required int? nodePrefix,
  required String? senderName,
  Iterable<({String name, List<int> publicKey})> additionalIdentities = const [],
}) {
  // Preserve the readiness check: sending still requires the node SELF_INFO.
  if (nodePrefix == null) {
    return null;
  }
  final name = senderName?.trim();
  if (name == null || name.isEmpty) {
    return nodePrefix;
  }
  int? matched;
  for (final identity in additionalIdentities) {
    if (identity.name.trim() != name) {
      continue;
    }
    final prefix = senderPrefixFromKey(identity.publicKey);
    if (prefix == null) {
      continue;
    }
    if (matched != null) {
      return kAeicAnonymousSenderPrefix;
    }
    matched = prefix;
  }
  return matched ?? kAeicAnonymousSenderPrefix;
}
