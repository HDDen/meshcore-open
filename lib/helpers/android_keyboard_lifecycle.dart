import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../utils/platform_info.dart';

/// Close the Android input session before a background transition can leave
/// an interrupted IME animation and its resize insets attached to the window.
class AndroidKeyboardLifecycle extends StatefulWidget {
  const AndroidKeyboardLifecycle({super.key, required this.child, this.isAndroid});

  final Widget child;
  final bool? isAndroid;

  @override
  State<AndroidKeyboardLifecycle> createState() => _AndroidKeyboardLifecycleState();
}

class _AndroidKeyboardLifecycleState extends State<AndroidKeyboardLifecycle>
    with WidgetsBindingObserver {
  bool _background = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!(widget.isAndroid ?? PlatformInfo.isAndroid)) {
      return;
    }
    if (state == AppLifecycleState.resumed) {
      _background = false;
    } else if (!_background &&
        (state == AppLifecycleState.hidden || state == AppLifecycleState.paused)) {
      _background = true;
      FocusManager.instance.primaryFocus?.unfocus();
      unawaited(SystemChannels.textInput.invokeMethod<void>('TextInput.hide'));
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
