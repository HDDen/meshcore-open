import 'package:flutter/material.dart';

import '../helpers/path_helper.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/l10n.dart';
import '../models/channel_send_route.dart';
import '../models/contact.dart';
import '../storage/channel_route_history_store.dart';

class ChannelRouteHistoryList extends StatelessWidget {
  const ChannelRouteHistoryList({super.key, required this.channelId,
    required this.contacts, required this.selected, required this.onSelect,
    this.enabled = true});
  final String channelId;
  final List<Contact> contacts;
  final ChannelSendRoute? selected;
  final ValueChanged<ChannelSendRoute> onSelect;
  final bool enabled;

  Future<void> _remove(BuildContext context, ChannelSendRoute route) async {
    try {
      await ChannelRouteHistoryStore().remove(channelId, route);
    } catch (_) {
      if (context.mounted) {
        showDismissibleSnackBar(context,
            content: Text(context.l10n.channels_routeSaveFailed));
      }
    }
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
    valueListenable: ChannelRouteHistoryStore.changes,
    builder: (context, _, child) {
      final entries = ChannelRouteHistoryStore().load(channelId);
      final l10n = context.l10n;
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l10n.routing_knownPaths, style: Theme.of(context).textTheme.titleSmall),
        if (entries.isEmpty)
          Padding(padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(l10n.chat_noPathHistoryYet)),
        for (final entry in entries)
          Card(child: ListTile(
            key: ValueKey('channel-route-history:${entry.route.encode()}'),
            title: Text(PathHelper.resolvePathNames(
                entry.route.bytes, contacts, entry.route.hashWidth)),
            subtitle: Text('${l10n.chat_hopsCount(entry.route.hopCount)} · '
                '${l10n.channels_routeWidth(entry.route.hashWidth)}\n'
                '${entry.confirmedAt == null ? l10n.routing_qualityUntested : l10n.channels_routeHistoryConfirmed}'),
            leading: Icon(entry.confirmedAt == null
                ? Icons.route : Icons.check_circle_outline),
            selected: selected?.encode() == entry.route.encode(),
            onTap: enabled ? () => onSelect(entry.route) : null,
            trailing: IconButton(icon: const Icon(Icons.delete_outline),
              tooltip: l10n.common_delete,
              onPressed: enabled ? () => _remove(context, entry.route) : null),
          )),
      ]);
    });
}
