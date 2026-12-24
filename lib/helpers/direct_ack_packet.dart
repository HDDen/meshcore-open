import 'dart:typed_data';

import '../connector/meshcore_protocol.dart';

/// Extracts the original ACK bytes from either radio carrier. This does not
/// schedule acknowledgements or change their hash/attempt representation.
abstract final class DirectAckPacket {
  static Uint8List? payload({
    required int type,
    required int version,
    required Uint8List bytes,
  }) {
    if (version != 0) return null;
    final int offset;
    if (type == payloadTypeACK) {
      offset = 0;
    } else if (type == payloadTypeMULTIPART && bytes.isNotEmpty &&
        (bytes.first & 0x0f) == payloadTypeACK) {
      offset = 1;
    } else {
      return null;
    }
    if (bytes.length < offset + 4) return null;
    return Uint8List.sublistView(bytes, offset);
  }
}
