import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../games/chess/chess_channel_notices.dart';
import '../games/chess/chess_direct.dart';
import '../games/chess/chess_service.dart';
import '../models/message.dart';

/// Adds personal invitations to the transcript without channel notice settings.
class DirectChessTimeline extends StatelessWidget {
  const DirectChessTimeline({super.key, required this.messages,
    required this.contactKey, required this.identityKey, required this.builder});
  final List<Message> messages;
  final String contactKey;
  final String? identityKey;
  final Widget Function(List<ChannelTimelineSlot>, ChessService?) builder;

  @override
  Widget build(BuildContext context) {
    final root = context.watch<ChessService?>();
    final service = identityKey == null ? root : root?.identityService(identityKey!);
    Widget buildRows() {
      final games = service?.gamesForChannel(ChessDirect.address(contactKey));
      final notices = games == null ? <ChessChannelNotice>[]
          : chessChannelNotices(games)
              .where((notice) => notice.kind == ChessChannelNoticeKind.invite).toList();
      return builder(mergeChannelTimeline(
        rows: [for (final message in messages.reversed)
          ChannelTimelineRow(at: message.receivedAt ?? message.timestamp, id: message.messageId)],
        notices: notices,
      ), service);
    }
    return service == null ? buildRows() : ListenableBuilder(
      listenable: service, builder: (_, _) => buildRows());
  }
}
