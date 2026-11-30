import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/aeic_sender_prefix.dart';

void main() {
  const identities = [
    (name: 'Alice', publicKey: <int>[0xA1, 0xB2, 0xC3]),
    (name: 'Bob', publicKey: <int>[0xD4, 0xE5, 0xF6]),
  ];
  for (final name in [null, '', '  ']) {
    test('without an active override, keep the node prefix ($name)', () {
      expect(resolveAeicSenderPrefix(nodePrefix: 0x1234, senderName: name,
          additionalIdentities: identities), 0x1234);
    });
  }
  test('unmatched override uses AE1C instead of exposing the node prefix', () {
    expect(resolveAeicSenderPrefix(nodePrefix: 0x1234, senderName: 'Alias',
        additionalIdentities: identities), 0xAE1C);
  });
  test('matching additional identity supplies the first two public-key bytes', () {
    expect(resolveAeicSenderPrefix(nodePrefix: 0x1234, senderName: ' Alice ',
        additionalIdentities: identities), 0xA1B2);
    expect(resolveAeicSenderPrefix(nodePrefix: 0x1234, senderName: 'Bob',
        additionalIdentities: identities), 0xD4E5);
  });
  test('ambiguous, unavailable and differently cased names use AE1C', () {
    expect(resolveAeicSenderPrefix(nodePrefix: 0x1234, senderName: 'Alice',
        additionalIdentities: [...identities,
          (name: 'Alice', publicKey: <int>[0x77, 0x88])]), 0xAE1C);
    expect(resolveAeicSenderPrefix(nodePrefix: 0x1234, senderName: 'Alice'), 0xAE1C);
    expect(resolveAeicSenderPrefix(nodePrefix: 0x1234, senderName: 'alice',
        additionalIdentities: identities), 0xAE1C);
  });
  test('a real zero prefix is valid and does not bypass node readiness', () {
    expect(resolveAeicSenderPrefix(nodePrefix: 0x1234, senderName: 'Zero',
        additionalIdentities: [(name: 'Zero', publicKey: <int>[0, 0, 1])]), 0);
    expect(resolveAeicSenderPrefix(nodePrefix: null, senderName: 'Alice',
        additionalIdentities: identities), isNull);
  });
}
