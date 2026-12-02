import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/android_keyboard_lifecycle.dart';

void main() {
  for (final android in [true, false]) {
    testWidgets('background input cleanup is Android-only (android=$android)', (tester) async {
      final controller = TextEditingController(text: 'Unsent draft');
      final focus = FocusNode();
      void restoreForeground() {
        final binding = tester.binding;
        if (binding.lifecycleState == AppLifecycleState.paused) {
          binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
        }
        if (binding.lifecycleState == AppLifecycleState.hidden) {
          binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
        }
        binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      }

      restoreForeground();
      try {
        await tester.pumpWidget(MaterialApp(
          home: AndroidKeyboardLifecycle(
            isAndroid: android,
            child: Scaffold(body: TextField(controller: controller, focusNode: focus)),
          ),
        ));
        await tester.showKeyboard(find.byType(TextField));
        controller.selection = const TextSelection.collapsed(offset: 5);
        final draft = controller.value;
        expect(focus.hasFocus, isTrue);
        tester.testTextInput.log.clear();

        // Temporary interruptions and keyboard-related focus changes must not
        // close the editor. Only a genuine background transition does so.
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
        await tester.pump();
        expect(focus.hasFocus, isTrue);
        expect(tester.testTextInput.log.where((call) => call.method == 'TextInput.hide'), isEmpty);

        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
        await tester.pump();
        expect(focus.hasFocus, !android);
        final hides = tester.testTextInput.log.where((call) => call.method == 'TextInput.hide').length;
        expect(hides, android ? greaterThan(0) : equals(0));
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
        await tester.pump();
        expect(tester.testTextInput.log.where((call) => call.method == 'TextInput.hide').length, hides);
        expect(controller.value, draft);

        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
        await tester.pump();
        expect(focus.hasFocus, !android);
        await tester.showKeyboard(find.byType(TextField));
        expect(focus.hasFocus, isTrue);
        expect(controller.value, draft);

        // Another background cycle must close the new input session as well.
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
        tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
        await tester.pump();
        expect(focus.hasFocus, !android);
      } finally {
        restoreForeground();
        await tester.pumpWidget(const SizedBox.shrink());
        focus.dispose();
        controller.dispose();
      }
    });
  }
}
