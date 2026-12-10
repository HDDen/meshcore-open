import 'package:flutter/material.dart';

import '../connector/meshcore_connector.dart';
import '../l10n/l10n.dart';

/// The quick selector shares the existing per-chat compression preferences.
class ChatCompressionMenu {
  ChatCompressionMenu.channel(MeshCoreConnector connector, int index)
      : enabled = [
          connector.isChannelMcmpEnabled(index),
          connector.isChannelSmazEnabled(index),
          connector.isChannelCyr2LatEnabled(index),
          connector.isChannelMCOtxtEnabled(index),
        ],
        setters = [
          (value) => connector.setChannelMcmpEnabled(index, value),
          (value) => connector.setChannelSmazEnabled(index, value),
          (value) => connector.setChannelCyr2LatEnabled(index, value),
          (value) => connector.setChannelMCOtxtEnabled(index, value),
        ];

  ChatCompressionMenu.contact(MeshCoreConnector connector, String key)
      : enabled = [
          connector.isContactMcmpEnabled(key),
          connector.isContactSmazEnabled(key),
          connector.isContactCyr2LatEnabled(key),
          connector.isContactMCOtxtEnabled(key),
        ],
        setters = [
          (value) => connector.setContactMcmpEnabled(key, value),
          (value) => connector.setContactSmazEnabled(key, value),
          (value) => connector.setContactCyr2LatEnabled(key, value),
          (value) => connector.setContactMCOtxtEnabled(key, value),
        ];

  final List<bool> enabled;
  final List<Future<void> Function(bool)> setters;
  static const names = ['MCMP', 'SMAZ', 'Cyr2Lat', 'MCOtxt'];

  String label(BuildContext context) {
    final active = [for (var i = 0; i < names.length; i++) if (enabled[i]) names[i]];
    return '${context.l10n.chatCompression_menuTitle}: '
        '${active.isEmpty ? context.l10n.chatCompression_off : active.join(', ')}';
  }

  Future<void> open(BuildContext context) async {
    final selected = await showDialog<int>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: Text(context.l10n.chatCompression_menuTitle),
        children: [
          for (var i = -1; i < names.length; i++)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(dialogContext, i),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon((i < 0 ? !enabled.contains(true) : enabled[i])
                    ? Icons.radio_button_checked : Icons.radio_button_unchecked),
                title: Text(i < 0 ? context.l10n.chatCompression_off : names[i]),
              ),
            ),
        ],
      ),
    );
    if (selected == null) return;
    // Disable the other modes first, preserving their version/profile options.
    for (var i = 0; i < setters.length; i++) {
      if (i != selected && enabled[i]) await setters[i](false);
    }
    if (selected >= 0) await setters[selected](true);
  }
}
