import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../services/app_settings_service.dart';

/// Restore deleted built-in profiles once per visit, leaving saved edits intact.
class Cyr2LatSettingsSession extends StatefulWidget {
  const Cyr2LatSettingsSession({super.key, required this.child});
  final Widget child;

  @override
  State<Cyr2LatSettingsSession> createState() => _Cyr2LatSettingsSessionState();
}

class _Cyr2LatSettingsSessionState extends State<Cyr2LatSettingsSession> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(context.read<AppSettingsService>().restoreMissingStandardCyr2LatProfiles());
      }
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
