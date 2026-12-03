import 'package:flutter/material.dart';

import '../models/channel_message.dart';

/// Heard repeater forwards, not an ACK from recipients of the channel.
class ChannelDirectProgressBar extends StatelessWidget {
  const ChannelDirectProgressBar({super.key, required this.message,
    required this.color});
  final ChannelMessage message;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final total = message.directTotalHops;
    if (!message.isOutgoing || total <= 0) return const SizedBox.shrink();
    final completed = message.directCompletedHops.clamp(0, total);
    return Tooltip(
      message: '$completed/$total',
      child: Semantics(
        value: '$completed/$total',
        child: SizedBox(
          key: ValueKey('channel-direct-progress:${message.messageId}'),
          height: 3,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: List.generate(total, (index) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index + 1 < total ? 1 : 0),
                child: ColoredBox(
                  color: index < completed
                      ? color
                      : color.withValues(alpha: 0.15),
                ),
              ),
            )),
          ),
        ),
      ),
    );
  }
}
