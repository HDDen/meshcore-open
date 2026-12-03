import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/channel.dart';
import '../models/channel_send_route.dart';
import '../storage/channel_route_store.dart';

/// The child tap wins over the surrounding region-header gesture.
class ChannelRouteControl extends StatelessWidget {
  const ChannelRouteControl({super.key, required this.channel,
    required this.onEdit});
  final Channel channel;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    if (channel.storageId == null) return const SizedBox.shrink();
    return ValueListenableBuilder<int>(valueListenable: ChannelRouteStore.changes,
      builder: (context, _, child) {
        ChannelSendRoute? route;
        var invalid = false;
        try {
          route = ChannelRouteStore().load(channel);
        } catch (_) {
          invalid = true;
        }
        final l10n = context.l10n;
        final label = invalid ? l10n.channels_routeInvalid : route == null
            ? l10n.routing_modeFlood : l10n.chat_hopsCount(route.hopCount);
        return GestureDetector(onTap: onEdit,
          child: Semantics(button: true, label: l10n.channels_setRoute,
            child: Tooltip(message: l10n.channels_setRoute,
              child: Text(label, key: const ValueKey('channel-route-open'),
                maxLines: 1, overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.normal,
                  color: invalid ? Theme.of(context).colorScheme.error : null,
                  decoration: TextDecoration.underline,
                  decorationStyle: TextDecorationStyle.dotted)))));
      });
  }
}
