// Fixed pre-change corpus. No Flutter imports: the generator runs in Dart.
import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:pointycastle/export.dart';

class ChannelRouteWireCase {
  const ChannelRouteWireCase(this.width, this.length);
  final int width;
  final int length;
  String get id => 'w$width-n$length';
  Uint8List get psk => Uint8List.fromList(List.generate(16, (i) => i * 7 + 1));
  int get timestamp => 0x12345678;
  String get sender => 'Узел';
  Uint8List get text => Uint8List.fromList(
      List.generate(length, (i) => (i * 17 + 65) & 255));
  String get region => length.isEven ? 'ru-kda' : '';
  int get dataType => 0x0120;
  Uint8List get data => Uint8List.fromList(
      List.generate(length, (i) => (i * 31 + 1) & 255));
}

Iterable<ChannelRouteWireCase> channelRouteWireCorpus() sync* {
  for (final width in [1, 2, 3]) {
    for (final length in [0, 1, 7, 8, 9, 15, 16, 17, 140, 150, 155, 160, 165]) {
      yield ChannelRouteWireCase(width, length);
    }
  }
}

String channelRouteWireHex(List<int> bytes) => bytes
    .map((b) => b.toRadixString(16).padLeft(2, '0')).join();

// Snapshot of the unchanged channel builders. The Flutter test compares the
// real helpers against its literal output. Keep this snapshot unchanged when
// implementing routes; it is not the implementation of the new feature.
Map<String, String> legacyChannelRouteWire(ChannelRouteWireCase sample) {
  Uint8List encrypt(List<int> plain) {
    final padded = Uint8List(((plain.length + 15) ~/ 16) * 16)
      ..setRange(0, plain.length, plain);
    final cipher = ECBBlockCipher(AESEngine())
      ..init(true, KeyParameter(sample.psk));
    final encrypted = Uint8List(padded.length);
    for (var i = 0; i < padded.length; i += 16) {
      cipher.processBlock(padded, i, encrypted, i);
    }
    final key = Uint8List(32)..setRange(0, 16, sample.psk);
    final mac = crypto.Hmac(crypto.sha256, key).convert(encrypted).bytes;
    return Uint8List.fromList([...mac.take(2), ...encrypted]);
  }

  final prefix = utf8.encode('${sample.sender}: ');
  final textLength = sample.text.length.clamp(0, 160 - prefix.length).toInt();
  final timestamp = ByteData(4)..setUint32(0, sample.timestamp, Endian.little);
  final plainText = <int>[
    ...timestamp.buffer.asUint8List(), 0, ...prefix,
    ...sample.text.take(textLength),
  ];
  final encryptedText = encrypt(plainText);
  final textPayload = <int>[
    crypto.sha256.convert(sample.psk).bytes.first, ...encryptedText,
  ];
  int? code;
  if (sample.region.isNotEmpty) {
    final key = crypto.sha256.convert(utf8.encode('#${sample.region}'))
        .bytes.sublist(0, 16);
    final mac = crypto.Hmac(crypto.sha256, key)
        .convert([5, ...textPayload]).bytes;
    code = mac[0] | (mac[1] << 8);
    if (code == 0) code = 1;
    if (code == 65535) code = 65534;
  }
  final textFrame = <int>[
    65, 1, (5 << 2) | (code == null ? 1 : 0),
    if (code != null) ...[code & 255, code >> 8, 0, 0],
    (sample.width - 1) << 6, ...textPayload,
  ];
  final dataPlain = <int>[
    sample.dataType & 255, sample.dataType >> 8,
    sample.data.length, ...sample.data,
  ];
  final dataFrame = <int>[
    62, 3, 255, sample.dataType & 255, sample.dataType >> 8, ...sample.data,
  ];
  return {
    'textPlain': channelRouteWireHex(plainText),
    'textEncrypted': channelRouteWireHex(encryptedText),
    'textFrame': channelRouteWireHex(textFrame),
    'dataPlain': channelRouteWireHex(dataPlain),
    'dataEncrypted': channelRouteWireHex(encrypt(dataPlain)),
    'dataFrame': channelRouteWireHex(dataFrame),
  };
}
