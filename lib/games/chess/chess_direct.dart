import 'dart:typed_data';

import 'chess_packets.dart';

abstract final class ChessDirect {
  static const prefix = 'chs:';
  static String address(String key) => 'contact:${key.toLowerCase()}';
  static String encode(Uint8List bytes) => '$prefix${_ChessBase91.encode(bytes)}';
  static Uint8List? decode(String text) {
    if (!text.startsWith(prefix) || text.length > 207) { return null; }
    try {
      final body = text.substring(prefix.length);
      final bytes = _ChessBase91.decode(body);
      if (bytes.length > 163 || _ChessBase91.encode(bytes) != body || ChessPacket.decode(bytes) == null) { return null; }
      return bytes;
    } catch (_) { return null; }
  }
}

class _ChessBase91 {
  static const String _alphabet =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
      '!#\$%&()*+,./:;<=>?@[]^_`{|}~"';
  static final Map<String, int> _decode = {
    for (var i = 0; i < _alphabet.length; i++) _alphabet[i]: i,
  };

  static String encode(Uint8List data) {
    final result = StringBuffer();
    var b = 0;
    var n = 0;

    for (final byte in data) {
      b |= byte << n;
      n += 8;
      if (n > 13) {
        var value = b & 8191;
        if (value > 88) {
          b >>= 13;
          n -= 13;
        } else {
          value = b & 16383;
          b >>= 14;
          n -= 14;
        }
        result
          ..write(_alphabet[value % 91])
          ..write(_alphabet[value ~/ 91]);
      }
    }

    if (n != 0) {
      result.write(_alphabet[b % 91]);
      if (n > 7 || b > 90) {
        result.write(_alphabet[b ~/ 91]);
      }
    }
    return result.toString();
  }

  static Uint8List decode(String text) {
    final out = <int>[];
    var b = 0;
    var n = 0;
    var v = -1;

    for (final codeUnit in text.codeUnits) {
      final ch = String.fromCharCode(codeUnit);
      final decoded = _decode[ch];
      if (decoded == null) {
        throw FormatException('Invalid Base91 character: $ch');
      }
      if (v < 0) {
        v = decoded;
      } else {
        v += decoded * 91;
        b |= v << n;
        n += (v & 8191) > 88 ? 13 : 14;
        do {
          out.add(b & 0xff);
          b >>= 8;
          n -= 8;
        } while (n > 7);
        v = -1;
      }
    }

    if (v >= 0) {
      out.add((b | (v << n)) & 0xff);
    }

    return Uint8List.fromList(out);
  }
}
