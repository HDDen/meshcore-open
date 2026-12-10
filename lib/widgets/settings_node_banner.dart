import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/node_banner_service.dart';
import '../storage/prefs_manager.dart';
import 'get_node_banner.dart';

/// Local settings promotion, independent of the disabled scanner DNS banner.
class SettingsNodeBanner extends StatefulWidget {
  const SettingsNodeBanner({super.key, this.dismissible = true});

  final bool dismissible;

  static final Uri url = Uri.parse('https://luchik.mcoadvanced.ru?from=mcoapp');

  @override
  State<SettingsNodeBanner> createState() => _SettingsNodeBannerState();
}

class _SettingsNodeBannerState extends State<SettingsNodeBanner> {
  static const _hideKey = 'settingsLuchikHide';
  bool _visible = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.dismissible) {
      unawaited(_loadVisibility());
    } else {
      _visible = true;
    }
  }

  Future<void> _loadVisibility() async {
    await PrefsManager.initialize();
    if (!mounted) return;
    setState(() => _visible = PrefsManager.instance.getBool(_hideKey) != true);
  }

  Future<void> _hide() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final saved = await PrefsManager.instance.setBool(_hideKey, true);
      if (mounted && saved) setState(() => _visible = false);
    } catch (_) {
      debugPrint('Could not save node banner visibility');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  static Future<NodeBannerConfig?> _loadConfig() async =>
      NodeBannerConfig(url: SettingsNodeBanner.url);

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();
    final color = Theme.of(context).colorScheme.onPrimaryContainer.withValues(alpha: 0.8);
    return GetNodeBanner(
      loadConfig: _loadConfig,
      footer: widget.dismissible ? TextButton(
        onPressed: _saving ? null : _hide,
        child: Text(
          context.l10n.scanner_getNodeHide,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: color,
            decoration: TextDecoration.underline,
            decorationColor: color,
            decorationStyle: TextDecorationStyle.dashed,
          ),
        ),
      ) : null,
    );
  }
}
