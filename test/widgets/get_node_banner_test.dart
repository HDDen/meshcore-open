import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/services/node_banner_service.dart';
import 'package:meshcore_open/widgets/get_node_banner.dart';
import 'package:meshcore_open/widgets/settings_node_banner.dart';
import 'package:meshcore_open/screens/donate_screen.dart';

final _config = NodeBannerConfig(url: Uri.parse('https://example.com/node'));

class _NoNetwork extends HttpOverrides {
  int clientCreations = 0;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    clientCreations++;
    throw const SocketException('Unexpected banner network access');
  }
}

void main() {
  late HttpOverrides? previousNetwork;
  late _NoNetwork network;
  setUp(() async {
    previousNetwork = HttpOverrides.current;
    network = _NoNetwork();
    HttpOverrides.global = network;
    PrefsManager.reset();
    SharedPreferences.setMockInitialValues({});
    await PrefsManager.initialize();
  });
  tearDown(() {
    HttpOverrides.global = previousNetwork;
    PrefsManager.reset();
  });

  Future<void> pumpBanner(
    WidgetTester tester, {
    required Size size,
    required double textScale,
    NodeBannerConfig? config,
    bool hidden = false,
    Future<NodeBannerConfig?> Function()? loader,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData(
            size: size,
            textScaler: TextScaler.linear(textScale),
          ),
          child: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GetNodeBanner(
                    loadConfig:
                        loader ?? () async => hidden ? null : config ?? _config,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('direct production banner stays hidden without HTTP', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(bottomNavigationBar: GetNodeBanner()),
      ),
    );
    await tester.pump();
    expect(getNodeBannerAvailable, isFalse);
    expect(tester.getSize(find.byType(GetNodeBanner)).height, 0);
    expect(find.byType(InkWell), findsNothing);
    expect(network.clientCreations, 0);
    expect(tester.takeException(), isNull);
  });

  for (final language in ['en', 'ru']) {
    testWidgets('settings promotion is local and scrolls with large text ($language)', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(language),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
            child: Scaffold(
              body: ListView(children: const [SettingsNodeBanner()]),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final context = tester.element(find.byType(SettingsNodeBanner));
      final l10n = AppLocalizations.of(context);
      expect(find.text(l10n.scanner_getNodeTitle), findsOneWidget);
      expect(find.text(l10n.scanner_getNodeBody), findsOneWidget);
      await tester.ensureVisible(find.text(l10n.scanner_getNodeAction));
      expect(find.text(l10n.scanner_getNodeAction), findsOneWidget);
      expect(find.text(l10n.scanner_getNodeDisclosure), findsOneWidget);
      final banner = tester.widget<GetNodeBanner>(find.byType(GetNodeBanner));
      final config = await banner.loadConfig!();
      expect(config!.url.toString(), 'https://luchik.mcoadvanced.ru?from=mcoapp');
      expect(config.title, isNull);
      expect(config.body, isNull);
      expect(config.action, isNull);
      expect(getNodeBannerAvailable, isFalse);
      expect(network.clientCreations, 0);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('settings dismissal persists after reopening and preference reload', (tester) async {
    Widget app() => MaterialApp(
      locale: const Locale('ru'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SingleChildScrollView(child: const SettingsNodeBanner()),
      ),
    );
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    final hide = find.text('Больше не показывать');
    expect(hide, findsOneWidget);
    final text = tester.widget<Text>(hide);
    expect(text.style!.decorationStyle, TextDecorationStyle.dashed);
    await tester.ensureVisible(hide);
    await tester.tap(hide);
    await tester.pumpAndSettle();
    expect(PrefsManager.instance.getBool('settingsLuchikHide'), isTrue);
    expect(find.byType(GetNodeBanner), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    PrefsManager.reset();
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.byType(GetNodeBanner), findsNothing);
    expect(network.clientCreations, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets('saved hidden settings banner never builds its content', (tester) async {
    await PrefsManager.instance.setBool('settingsLuchikHide', true);
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: SettingsNodeBanner())),
    );
    expect(find.byType(GetNodeBanner), findsNothing);
    await tester.pumpAndSettle();
    expect(find.byType(GetNodeBanner), findsNothing);
    expect(network.clientCreations, 0);
    expect(tester.takeException(), isNull);
  });

  for (final hidden in [false, true]) {
    testWidgets('donate banner ignores settings dismissal ($hidden)', (tester) async {
      await PrefsManager.instance.setBool('settingsLuchikHide', hidden);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ru'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const DonateScreen(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(GetNodeBanner), findsOneWidget);
      expect(find.text('Больше не показывать'), findsNothing);
      final banner = tester.widget<GetNodeBanner>(find.byType(GetNodeBanner));
      expect(banner.footer, isNull);
      expect((await banner.loadConfig!())!.url, SettingsNodeBanner.url);
      final upstream = find.text(DonateScreen.upstreamUrl);
      final title = find.text('Нужна новая нода?');
      expect(tester.getTopLeft(title).dy, greaterThan(tester.getBottomLeft(upstream).dy));
      await tester.ensureVisible(find.text('Узнать подробнее'));
      await tester.pumpAndSettle();
      expect(find.text('Узнать подробнее').hitTestable(), findsOneWidget);
      expect(PrefsManager.instance.getBool('settingsLuchikHide'), hidden);
      expect(network.clientCreations, 0);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('shows the pitch and affiliate link', (tester) async {
    await pumpBanner(tester, size: const Size(390, 844), textScale: 1);
    await tester.pump();

    expect(find.text('Need a new node?'), findsOneWidget);
    expect(find.text('Learn more'), findsOneWidget);
    expect(find.textContaining('Affiliate link'), findsOneWidget);
    // The full description fits within the available screen height.
    expect(
      tester.getSize(find.byType(GetNodeBanner)).height,
      lessThan(844),
    );
  });

  testWidgets('lays out on a narrow phone with large text', (tester) async {
    await pumpBanner(tester, size: const Size(320, 800), textScale: 1.5);
    await tester.pump();
    expect(tester.takeException(), isNull);
    final disclosure = find.textContaining('Affiliate link');
    await tester.ensureVisible(disclosure);
    await tester.pumpAndSettle();
    expect(disclosure.hitTestable(), findsOneWidget);
    expect(find.text('Learn more'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('uses text overrides from the record', (tester) async {
    await pumpBanner(
      tester,
      size: const Size(390, 844),
      textScale: 1,
      config: NodeBannerConfig(
        url: Uri.parse('https://example.com'),
        title: 'Spring sale',
        action: 'Shop now',
      ),
    );
    await tester.pump();

    expect(find.text('Spring sale'), findsOneWidget);
    expect(find.text('Shop now'), findsOneWidget);
    expect(find.textContaining('Affiliate link'), findsOneWidget);
  });

  testWidgets('shows nothing when there is no config', (tester) async {
    await pumpBanner(
      tester,
      size: const Size(390, 844),
      textScale: 1,
      hidden: true,
    );
    await tester.pump();

    expect(find.byType(InkWell), findsNothing);
    expect(tester.getSize(find.byType(GetNodeBanner)).height, 0);
  });

  testWidgets('a failed injected loader leaves the banner hidden', (tester) async {
    await pumpBanner(
      tester,
      size: const Size(390, 844),
      textScale: 1,
      loader: () async => throw StateError('synthetic configuration failure'),
    );
    await tester.pump();
    expect(tester.getSize(find.byType(GetNodeBanner)).height, 0);
    expect(network.clientCreations, 0);
    expect(tester.takeException(), isNull);
  });

  for (final fail in [false, true]) {
    testWidgets('loader completion after dispose is safe (failure=$fail)', (
      tester,
    ) async {
      final pending = Completer<NodeBannerConfig?>();
      await pumpBanner(
        tester,
        size: const Size(390, 844),
        textScale: 1,
        loader: () => pending.future,
      );
      await tester.pumpWidget(const SizedBox.shrink());
      if (fail) {
        pending.completeError(StateError('synthetic late failure'));
      } else {
        pending.complete(_config);
      }
      await tester.pump();
      expect(network.clientCreations, 0);
      expect(tester.takeException(), isNull);
    });
  }
}
