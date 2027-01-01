import 'package:flutter/material.dart';

abstract class McoG0 {
  const McoG0();
  Widget a(BuildContext context, McoG1 value);
  Widget b(BuildContext context, McoG2 value);
  Widget c(BuildContext context, Widget child);
  Widget d(BuildContext context, int count, bool expanded);
}

class McoG1 {
  const McoG1({required this.title, required this.text, required this.time, this.detail = '', this.signal = '', this.route = '', this.outgoing = false,
    this.onLongPress, this.onTap, this.onSecondaryTap});
  final VoidCallback? onLongPress, onTap, onSecondaryTap;
  final bool outgoing;
  final String title, text, detail, signal, route;
  final DateTime time;
}

class McoG2 {
  const McoG2({required this.title, required this.subtitle, this.preview, this.sender, this.time,
    this.unread = 0, this.locked = false, this.trailing, this.onTap});
  final String title, subtitle;
  final String? preview, sender;
  final DateTime? time;
  final int unread;
  final bool locked;
  final Widget? trailing;
  final VoidCallback? onTap;
}
