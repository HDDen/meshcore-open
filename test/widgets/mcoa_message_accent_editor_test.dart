import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/custom_theme.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/widgets/mcoa_theme_editor.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
  });
  tearDown(PrefsManager.reset);

  for (final locale in ['en', 'ru']) {
    testWidgets('accent 2 follows mention ink and edits directions independently ($locale)', (tester) async {
      var theme = const CustomTheme(id: 'accent-editor', name: 'Accent editor',
        background: Color(0xFF101010), accent: Colors.white);
      final settings = AppSettingsService();
      addTearDown(settings.dispose);
      addTearDown(() => tester.pumpWidget(const SizedBox.shrink()));
      await tester.pumpWidget(ChangeNotifierProvider.value(
        value: settings,
        child: MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SingleChildScrollView(
            child: StatefulBuilder(builder: (context, setState) => McoaThemeEditor(
              theme: theme,
              onChanged: (options) => setState(() => theme = theme.copyWith(mcoa: options)),
            )),
          )),
        ),
      ));
      final label = locale == 'ru' ? 'Акцентный цвет 2 (текст кнопок и т.д.)' : 'Accent color 2 (button text, etc.)';
      for (final direction in ['incoming', 'outgoing']) {
        final toggle = find.byKey(ValueKey('theme-section-mcoa-$direction-toggle'));
        await tester.ensureVisible(toggle);await tester.tap(toggle);await tester.pumpAndSettle();
        final mention = find.byKey(ValueKey('mcoa-color-${direction}_mention_text'));
        final accent = find.byKey(ValueKey('mcoa-color-${direction}_accent_2'));
        final hop = find.byKey(ValueKey('mcoa-color-${direction}_hop_border'));
        expect(tester.getTopLeft(mention).dy, lessThan(tester.getTopLeft(accent).dy));
        expect(tester.getTopLeft(accent).dy, lessThan(tester.getTopLeft(hop).dy));
        expect(find.descendant(of: accent, matching: find.text(label)), findsOneWidget);
        final hex = find.byKey(ValueKey('mcoa-color-hex-${direction}_accent_2'));
        await tester.ensureVisible(hex);
        await tester.enterText(hex, direction == 'incoming' ? '#123456' : '#654321');
        await tester.pump();
      }
      expect(theme.mcoa.colors['incoming_accent_2'], const Color(0xFF123456));
      expect(theme.mcoa.colors['outgoing_accent_2'], const Color(0xFF654321));
      final incoming = find.byKey(const ValueKey('mcoa-color-hex-incoming_accent_2'));
      await tester.ensureVisible(incoming);await tester.enterText(incoming, '');await tester.pump();
      expect(theme.mcoa.colors['incoming_accent_2'], isNull);
      expect(theme.mcoa.colors['outgoing_accent_2'], const Color(0xFF654321));
      expect(tester.takeException(), isNull);
    });
  }
}
