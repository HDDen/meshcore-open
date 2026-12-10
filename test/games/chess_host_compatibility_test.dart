import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/games/chess/chess_packets.dart';
import 'package:meshcore_open/games/game_packet.dart';
import 'package:meshcore_open/helpers/channel_binary_data_helper.dart';
import 'package:meshcore_open/models/app_settings.dart';

void main() {
  test('upstream chess payload travels unchanged in the local companion frame', () {
    final payload = ChessDeclinePacket(gameId: 0x1234, declinerName: 'Bob').encode();
    expect(payload, [0x12, 0x34, 0x12, 0, 0, 3, 66, 111, 98]);
    expect(buildSendChannelDataFrame(2, meshcoreOpenDataType, payload),
      [cmdSendChannelData, 2, 255, 0, 1, ...payload]);
  });

  test('recognized chess avoids unknown-app bubbles; other payloads retain fallback', () {
    final previous = ChannelBinaryDataHelper.enabled;
    ChannelBinaryDataHelper.enabled = true;
    try {
      final payload = ChessDeclinePacket(gameId: 5, declinerName: 'Bob').encode();
      expect(ChannelBinaryDataHelper.tryDescribeUnknownAppData(
        dataType: meshcoreOpenDataType, payload: payload), isNull);
      for (final raw in [<int>[0x20, 0, 0, 0, 0], <int>[0x12]]) {
        expect(ChannelBinaryDataHelper.tryDescribeUnknownAppData(
          dataType: meshcoreOpenDataType, payload: Uint8List.fromList(raw)), isNotNull);
      }
    } finally { ChannelBinaryDataHelper.enabled = previous; }
  });

  test('game card visibility survives settings storage and unrelated edits', () {
    final initial = AppSettings(showChannelGameNotices: false,
      channelGameNoticeOverrides: {'synthetic-channel': true});
    final restored = AppSettings.fromJson(initial.toJson()).copyWith(enableTimeSeconds: true);
    expect(restored.showGameNoticesFor('synthetic-channel'), isTrue);
    expect(restored.showGameNoticesFor('other-channel'), isFalse);
    expect(AppSettings().showGameNoticesFor(null), isTrue);
  });
}
