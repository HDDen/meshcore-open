import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/direct_ack_packet.dart';

void main() {
  const hash = [0x78, 0x56, 0x34, 0x12];

  for (final ack in [hash, [...hash, 5], [...hash, 5, 0xa5]]) {
    test('${ack.length}-byte ACK retains hash, attempt and random bytes in either carrier', () {
      expect(DirectAckPacket.payload(
        type: payloadTypeACK, version: 0, bytes: Uint8List.fromList(ack),
      ), ack);
      for (final remaining in [0, 1, 15]) {
        expect(DirectAckPacket.payload(
          type: payloadTypeMULTIPART, version: 0,
          bytes: Uint8List.fromList([(remaining << 4) | payloadTypeACK, ...ack]),
        ), ack);
      }
    });
  }

  test('unsupported versions, truncated hashes and other multipart types are ignored', () {
    for (final (type, version, bytes) in [
      (payloadTypeACK, 1, hash),
      (payloadTypeMULTIPART, 1, [0x13, ...hash]),
      (payloadTypeACK, 0, [0x78, 0x56, 0x34]),
      (payloadTypeMULTIPART, 0, [0x13, 0x78, 0x56, 0x34]),
      (payloadTypeMULTIPART, 0, <int>[]),
      (payloadTypeMULTIPART, 0, [0x12, ...hash]),
      (payloadTypePATH, 0, hash),
    ]) {
      expect(DirectAckPacket.payload(
        type: type, version: version, bytes: Uint8List.fromList(bytes),
      ), isNull);
    }
  });
}
