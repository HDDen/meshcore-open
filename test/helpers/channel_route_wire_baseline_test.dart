import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/helpers/channel_echo_recovery.dart';
import 'package:meshcore_open/helpers/channel_raw_packet.dart';

import '../../tool/channel_route_wire_corpus.dart';

void main() {
  test('unchanged channel wire corpus matches the frozen literal', () {
    final file = File('test/fixtures/channel_route_wire_baseline.json');
    expect(file.existsSync(), isTrue,
        reason: 'Generate the pre-change baseline first: dart '
            '--packages=.dart_tool/package_config.json '
            'tool/generate_channel_route_wire_baseline.dart --write');
    final expected = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final actual = <String, Map<String, String>>{};
    for (final sample in channelRouteWireCorpus()) {
      final textPlain = ChannelEchoRecovery.groupTextPlaintext(
        timestampSeconds: sample.timestamp, senderName: sample.sender,
        textBytes: sample.text,
      );
      final dataPlain = ChannelEchoRecovery.groupDataPlaintext(
        dataType: sample.dataType, payload: sample.data,
      );
      actual[sample.id] = {
        'textPlain': channelRouteWireHex(textPlain),
        'textEncrypted': channelRouteWireHex(
            ChannelEchoRecovery.encryptedPayloadFor(sample.psk, textPlain)),
        'textFrame': channelRouteWireHex(ChannelRawPacket.groupTextFrame(
          psk: sample.psk, timestampSeconds: sample.timestamp,
          senderName: sample.sender, textBytes: sample.text,
          pathHashWidth: sample.width, region: sample.region,
        )),
        'dataPlain': channelRouteWireHex(dataPlain),
        'dataEncrypted': channelRouteWireHex(
            ChannelEchoRecovery.encryptedPayloadFor(sample.psk, dataPlain)),
        'dataFrame': channelRouteWireHex(buildSendChannelDataFrame(
          3, sample.dataType, sample.data,
        )),
      };
    }
    expect(actual, expected);
  });
}
