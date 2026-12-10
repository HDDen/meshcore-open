import 'dart:async';

import 'package:flutter/material.dart';

import '../helpers/path_helper.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/l10n.dart';
import '../models/channel.dart';
import '../models/channel_send_route.dart';
import '../models/contact.dart';
import '../storage/channel_route_store.dart';
import '../storage/channel_route_history_store.dart';
import '../utils/app_logger.dart';
import 'channel_route_history_list.dart';
import 'path_editor_sheet.dart';

class ChannelRoutingSheet extends StatefulWidget {
  const ChannelRoutingSheet({super.key, required this.channel,
    required this.contacts, required this.defaultHashWidth, required this.store,
    required this.scrollController});
  final Channel channel;
  final List<Contact> contacts;
  final int defaultHashWidth;
  final ChannelRouteStore store;
  final ScrollController scrollController;

  static Future<void> show(BuildContext context, {required Channel channel,
    required List<Contact> contacts, required int defaultHashWidth,
    ChannelRouteStore? store}) => showModalBottomSheet<void>(
      context: context, isScrollControlled: true, useSafeArea: true,
      builder: (context) => DraggableScrollableSheet(
        expand: false, initialChildSize: 0.75, minChildSize: 0.4, maxChildSize: 0.95,
        builder: (context, scrollController) => ChannelRoutingSheet(
          channel: channel, contacts: contacts, defaultHashWidth: defaultHashWidth,
          store: store ?? ChannelRouteStore(), scrollController: scrollController),
      ),
    );

  @override
  State<ChannelRoutingSheet> createState() => _ChannelRoutingSheetState();
}

class _ChannelRoutingSheetState extends State<ChannelRoutingSheet> {
  ChannelSendRoute? _route;
  bool _invalid = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    try {
      _route = widget.store.load(widget.channel);
      final initial = _route;
      if (initial != null) unawaited(_rememberInitialRoute(initial));
    } catch (_) {
      _invalid = true;
    }
  }

  Future<void> _rememberInitialRoute(ChannelSendRoute route) async {
    try {
      await ChannelRouteHistoryStore().remember(widget.channel.storageId!, route);
    } catch (error) {
      appLogger.warn('Could not retain the current channel route: $error');
    }
  }

  int get _width => _route?.hashWidth ?? widget.defaultHashWidth.clamp(1, 3).toInt();

  Future<void> _manual() async {
    final width = _width;
    final bytes = await PathEditorSheet.show(context,
      availableContacts: widget.contacts, initialPath: _route?.bytes ?? const [],
      pathHashByteWidth: width);
    if (!mounted || bytes == null) return;
    try {
      final route = ChannelSendRoute.direct(hashWidth: width, bytes: bytes);
      setState(() { _route = route; _invalid = false; });
    } on FormatException {
      showDismissibleSnackBar(context, content: Text(context.l10n
          .channels_routeHopLimit(width == 1 ? 63 : 64 ~/ width)));
    }
  }

  Future<void> _save() async {
    if (_saving || _invalid) return;
    setState(() => _saving = true);
    try {
      final id = widget.channel.storageId!;
      final history = ChannelRouteHistoryStore();
      final selected = _route;
      if (selected != null) await history.remember(id, selected);
      await widget.store.save(widget.channel, selected);
      if (mounted) Navigator.pop(context);
    } catch (error) {
      appLogger.warn('Could not save channel route: $error');
      if (mounted) {
        showDismissibleSnackBar(context,
            content: Text(context.l10n.channels_routeSaveFailed));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final route = _route;
    return Column(children: [
      Expanded(child: ListView(controller: widget.scrollController,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24), children: [
        Text(l10n.routing_title, style: theme.textTheme.headlineSmall),
        Text(widget.channel.name.isEmpty
            ? l10n.channels_channelIndex(widget.channel.index) : widget.channel.name,
            style: theme.textTheme.titleMedium),
        if (_invalid) Padding(padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(l10n.channels_routeInvalidHint,
              style: TextStyle(color: theme.colorScheme.error))),
        const SizedBox(height: 12),
        ListTile(key: const ValueKey('channel-route-flood'),
          leading: const Icon(Icons.waves), title: Text(l10n.routing_modeFlood),
          selected: !_invalid && route == null,
          trailing: !_invalid && route == null ? const Icon(Icons.check) : null,
          onTap: _saving ? null : () => setState(() {
            _route = null; _invalid = false;
          })),
        ListTile(key: const ValueKey('channel-route-direct'),
          leading: const Icon(Icons.near_me), title: Text(l10n.routing_modeDirect),
          subtitle: Text(l10n.routing_directNoHops),
          selected: !_invalid && route != null && route.hopCount == 0,
          trailing: !_invalid && route != null && route.hopCount == 0
              ? const Icon(Icons.check) : null,
          onTap: _saving ? null : () => setState(() {
            _route = ChannelSendRoute.direct(hashWidth: _width, bytes: []);
            _invalid = false;
          })),
        ListTile(key: const ValueKey('channel-route-manual'),
          leading: const Icon(Icons.edit_road), title: Text(l10n.routing_modeManual),
          selected: !_invalid && route != null && route.hopCount > 0,
          trailing: !_invalid && route != null && route.hopCount > 0
              ? const Icon(Icons.check) : null,
          onTap: _saving ? null : _manual),
        if (!_invalid) Card(child: Padding(padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l10n.routing_currentRoute, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            SelectableText(key: const ValueKey('channel-route-current-path'),
                route == null ? l10n.routing_floodBroadcast
                : route.hopCount == 0 ? l10n.routing_directNoHops
                : PathHelper.resolvePathNames(route.bytes, widget.contacts, route.hashWidth)),
            if (route != null) ...[
              const SizedBox(height: 8),
              Text(l10n.channels_routeWidth(route.hashWidth),
                  style: theme.textTheme.bodySmall),
            ],
          ]))),
        const SizedBox(height: 12),
        ChannelRouteHistoryList(channelId: widget.channel.storageId!,
          contacts: widget.contacts, selected: _route, enabled: !_saving,
          onSelect: (route) => setState(() { _route = route; _invalid = false; })),
      ])),
      SafeArea(top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Row(children: [
          Expanded(child: TextButton(onPressed: _saving ? null
              : () => Navigator.pop(context), child: Text(l10n.common_cancel))),
          const SizedBox(width: 12),
          Expanded(child: FilledButton(key: const ValueKey('channel-route-save'),
              onPressed: _saving || _invalid ? null : _save,
              child: Text(l10n.common_save))),
          ]),
        ),
      ),
    ]);
  }
}
