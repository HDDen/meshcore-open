import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mco_service/mco_service.dart';
import 'package:provider/provider.dart';
import '../services/app_settings_service.dart';
import 'channel_preview_text.dart';
import '../l10n/l10n.dart';
import '../theme/mcoa_theme_style.dart';
import '../theme/mesh_theme.dart';
import '../widgets/mcoa_chat_bubble_box.dart';
import '../widgets/mcoa_message_metadata_spacing.dart';
import '../widgets/mcoa_chat_list_style.dart';
import '../widgets/mesh_ui.dart';

class McoG3 extends McoG0 {
  const McoG3();

  @override
  Widget a(BuildContext context, McoG1 value) {
    final settings = context.watch<AppSettingsService>().settings;
    final scheme = Theme.of(context).colorScheme;
    final outgoing = value.outgoing;
    final bubble = MeshBubbleTheme.of(context);
    final style = McoaThemeStyle.of(context);
    final ink = McoaThemeStyle.color(context, 'text', outgoing ? bubble.meInk : scheme.onSurface, outgoing: outgoing);
    final meta = McoaThemeStyle.color(context, 'badges', ink.withValues(alpha: 0.65), outgoing: outgoing);
    const hues = [MeshPalette.blue, MeshPalette.magenta, MeshPalette.signal, MeshPalette.warn,
      Color(0xff8fa8f0), Color(0xff6fd9ce)];
    var hash = 0;
    for (final c in value.title.codeUnits) { hash = (hash * 31 + c) & 0x7fffffff; }
    final nameColor = McoaThemeStyle.senderNameColor(context,
      settings.monochromeSenderNames ? scheme.onSurface : hues[hash % hues.length],
      colored: !settings.monochromeSenderNames);
    final time = (settings.enableTimeSeconds ? DateFormat.Hms() : DateFormat.Hm()).format(value.time.toLocal());
    final metadata = [value.detail, if (settings.showLastHopSignal) value.signal, if (settings.showHops) value.route]
      .where((part) => part.isNotEmpty).join(' · ');
    return GestureDetector(onLongPress: value.onLongPress, onTap: value.onTap,
      onSecondaryTapUp: value.onSecondaryTap == null ? null : (_) => value.onSecondaryTap!(),
      child: Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: LayoutBuilder(builder: (context, bounds) =>
      Row(mainAxisAlignment: outgoing ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end, children: [
        if (!outgoing) ...[
          CircleAvatar(radius: 18, backgroundColor: nameColor.withValues(alpha: 0.2),
            child: Text(value.title.isEmpty ? '?' : String.fromCharCode(value.title.runes.first).toUpperCase(),
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: nameColor))),
          const SizedBox(width: 6),
        ],
        Flexible(child: McoaChatBubbleBox(outgoing: outgoing, metadataVisible: true,
          duration: const Duration(milliseconds: 1000), curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          constraints: BoxConstraints(maxWidth: bounds.maxWidth * 0.72),
          decoration: BoxDecoration(
            color: McoaThemeStyle.color(context, 'background', outgoing ? bubble.me : scheme.surfaceContainerLow, outgoing: outgoing),
            border: Border.all(color: McoaThemeStyle.color(context, 'border', outgoing ? bubble.meBorder : scheme.outlineVariant, outgoing: outgoing)),
            borderRadius: outgoing ? const BorderRadius.only(topLeft: Radius.circular(MeshRadii.lg),
              topRight: Radius.circular(MeshRadii.lg), bottomLeft: Radius.circular(MeshRadii.lg),
              bottomRight: Radius.circular(MeshRadii.xs)) : const BorderRadius.only(topLeft: Radius.circular(MeshRadii.xs),
              topRight: Radius.circular(MeshRadii.lg), bottomLeft: Radius.circular(MeshRadii.lg),
              bottomRight: Radius.circular(MeshRadii.lg))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            if (!outgoing) ...[
              Text(value.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: MeshTheme.mono(color: nameColor, fontWeight: FontWeight.w700,
                fontSize: 11 * settings.senderNameScale)),
              SizedBox(height: 4 * settings.senderNameGapScale),
            ],
            if (value.onLongPress == null && value.onSecondaryTap == null) SelectableText(value.text, style: TextStyle(color: ink, fontSize: 14))
            else Text(value.text, style: TextStyle(color: ink, fontSize: 14)),
            McoaMessageMetadataSpacing(height: outgoing ? 0 : style.incomingMetadataSpacing.toDouble(),
              messageBottomPadding: style.separateMetadataFor(outgoing) ? 8 : 0,
              metadataTopPadding: style.metadataTopPaddingFor(outgoing).toDouble()),
            if (settings.enableMessageTracing && metadata.isNotEmpty)
              Text(metadata, style: MeshTheme.mono(fontSize: 9.5, color: meta)),
            Align(alignment: Alignment.centerRight, widthFactor: 1,
              child: Text(time, style: MeshTheme.mono(fontSize: 10, color: meta))),
          ]))),
      ]))));
  }

  @override
  Widget b(BuildContext context, McoG2 value) {
    final scheme = Theme.of(context).colorScheme;
    final showSender = context.watch<AppSettingsService>().settings.showChannelPreviewSender;
    return MeshCard(margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      color: McoaChatListStyle.override(context, 'background'),
      borderColor: McoaChatListStyle.override(context, 'border'), onTap: value.onTap,
      child: Row(children: [
        AvatarCircle(name: value.title, size: 42, icon: value.locked ? Icons.lock : Icons.public,
          color: value.locked ? MeshPalette.blue : MeshPalette.signal),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value.title, maxLines: 1, overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: McoaChatListStyle.color(context, 'title', scheme.onSurface))),
          const SizedBox(height: 2),
          if (value.preview case final preview?)
            Text.rich(buildChannelPreviewSpan(preview, senderName: value.sender, showSender: showSender,
              style: MeshTheme.mono(fontSize: 11.5, color: McoaChatListStyle.color(context, 'preview', scheme.onSurfaceVariant))),
              maxLines: 1, overflow: TextOverflow.ellipsis)
          else Text(value.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: McoaChatListStyle.color(context, 'preview', scheme.onSurfaceVariant))),
        ])),
        const SizedBox(width: 8),
        Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [
          if (value.time != null) Text(_time(context, value.time!),
            style: MeshTheme.mono(fontSize: 11, color: McoaChatListStyle.color(context, 'icons', scheme.onSurfaceVariant))),
          if (value.time != null && value.unread > 0) const SizedBox(height: 4),
          if (value.unread > 0) McoaChatListUnreadBadge(count: value.unread),
        ]),
        if (value.trailing != null) value.trailing!,
      ]));
  }

  @override
  Widget c(BuildContext context, Widget child) => Card(
    margin: const EdgeInsets.symmetric(vertical: 4),
    color: McoaChatListStyle.override(context, 'background'),
    shape: McoaChatListStyle.override(context, 'border') == null ? null : RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(MeshRadii.md),
      side: BorderSide(color: McoaChatListStyle.override(context, 'border')!)),
    child: ExpansionTileTheme(data: Theme.of(context).expansionTileTheme.copyWith(
      textColor: McoaChatListStyle.override(context, 'title'),
      collapsedTextColor: McoaChatListStyle.override(context, 'title')), child: child));

  @override
  Widget d(BuildContext context, int count, bool expanded) => Row(mainAxisSize: MainAxisSize.min, children: [
    if (count > 0) ...[McoaChatListUnreadBadge(count: count), const SizedBox(width: 8)],
    Icon(expanded ? Icons.remove : Icons.add, color: McoaChatListStyle.override(context, 'icons')),
  ]);

  String _time(BuildContext context, DateTime time) {
    final age = DateTime.now().difference(time);
    if (age.inMinutes < 1) { return context.l10n.channels_timeNow; }
    if (age.inMinutes < 60) { return context.l10n.channels_timeMinutes(age.inMinutes); }
    if (age.inHours < 24) { return context.l10n.channels_timeHours(age.inHours); }
    return context.l10n.channels_timeDays(age.inDays);
  }
}
