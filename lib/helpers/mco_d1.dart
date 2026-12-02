import 'dart:typed_data';

import 'package:flutter/widgets.dart';

import '../models/channel_message.dart';
import '../screens/channel_message_path_screen.dart';

Widget mcoD1(List<int> a, int b) {
  final c = Uint8List.fromList(a);
  return ChannelMessagePathMapScreen(
    message: ChannelMessage(senderName: '', text: '',
      timestamp: DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      isOutgoing: false, pathBytes: c, pathLength: c.length ~/ b, pathHashWidth: b),
    initialPath: c, channelMessage: true, includeLocalEndpoint: false,
  );
}
