// Owner-run listening corpus; writes review WAVs only under build/.
import 'dart:io';
import 'dart:typed_data';

import 'package:meshcore_open/meshseq/meshseq_instrument_voice.dart';

void main() {
  const rate = 32000, lead = 1600;
  final directory = Directory('build/meshseq-instrument-review')..createSync(recursive: true);
  for (var program = 0; program < 128; program++) {
    final voice = MeshseqInstrumentVoice(program: program, pitch: 60, rate: rate, seconds: 1);
    final frames = lead + voice.length;
    final bytes = Uint8List(44 + frames * 2), header = ByteData.sublistView(bytes);
    void ascii(int at, String value) { bytes.setRange(at, at + value.length, value.codeUnits); }
    ascii(0, 'RIFF'); header.setUint32(4, bytes.length - 8, Endian.little);
    ascii(8, 'WAVE'); ascii(12, 'fmt '); header.setUint32(16, 16, Endian.little);
    header.setUint16(20, 1, Endian.little); header.setUint16(22, 1, Endian.little);
    header.setUint32(24, rate, Endian.little); header.setUint32(28, rate * 2, Endian.little);
    header.setUint16(32, 2, Endian.little); header.setUint16(34, 16, Endian.little);
    ascii(36, 'data'); header.setUint32(40, frames * 2, Endian.little);
    for (var frame = lead; frame < frames; frame++) {
      final sample = meshseqMasterSample(voice.next());
      header.setInt16(44 + frame * 2, (sample * 32767).round().clamp(-32767, 32767).toInt(), Endian.little);
    }
    File('${directory.path}/${program.toString().padLeft(3, '0')}.wav').writeAsBytesSync(bytes);
  }
  stdout.writeln('128 native review WAVs written to ${directory.path}. '
    'Open tool/meshseq_instrument_review.html through a local HTTP server. '
    'These are listening samples, not a golden baseline.');
}
