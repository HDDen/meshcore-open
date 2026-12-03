import 'package:flutter/material.dart';

import '../helpers/path_helper.dart';
import '../l10n/l10n.dart';
import '../models/channel_message.dart';
import '../theme/mesh_theme.dart';
import 'mesh_ui.dart';

/// The traversed prefix inferred from a matching direct echo's remaining route.
/// Kept separate from flood paths and their per-copy observations.
class ChannelDirectRouteLabel extends StatelessWidget {
  const ChannelDirectRouteLabel({super.key, required this.message,
    required this.color, this.textScale = 1});
  final ChannelMessage message;
  final Color color;
  final double textScale;

  @override
  Widget build(BuildContext context) {
    if (!message.isOutgoing || message.directObservedPath.isEmpty) {
      return const SizedBox.shrink();
    }
    final hops = PathHelper.splitPathBytes(
        message.directObservedPath, message.directPathHashWidth);
    return Wrap(spacing: 4, runSpacing: 2,
      crossAxisAlignment: WrapCrossAlignment.center, children: [
        RouteChip(isDirect: true, hops: hops.length),
        Text(context.l10n.channels_via(
            hops.map(PathHelper.formatHopHex).join(',\u200B')),
          key: ValueKey('channel-direct-route:${message.messageId}'),
          style: MeshTheme.mono(fontSize: 9.5 * textScale, color: color)),
      ]);
  }
}
