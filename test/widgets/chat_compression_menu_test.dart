import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/widgets/chat_compression_menu.dart';

class _Connector extends MeshCoreConnector {
  bool mcmp = true;
  bool mcotxt = false;
  @override
  bool isChannelMcmpEnabled(int index) => mcmp;
  @override
  bool isChannelSmazEnabled(int index) => false;
  @override
  bool isChannelCyr2LatEnabled(int index) => false;
  @override
  bool isChannelMCOtxtEnabled(int index) => mcotxt;
  @override
  Future<void> setChannelMcmpEnabled(int index, bool value) async { mcmp = value; }
  @override
  Future<void> setChannelMCOtxtEnabled(int index, bool value) async { mcotxt = value; }
}

void main() {
  testWidgets('selection shares preferences, updates label and can disable compression', (tester) async {
    final connector = _Connector();
    addTearDown(connector.dispose);
    late BuildContext host;
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: (context) {
        host = context;
        return const Scaffold();
      }),
    ));
    expect(ChatCompressionMenu.channel(connector, 0).label(host), 'Compression: MCMP');
    final selection = ChatCompressionMenu.channel(connector, 0).open(host);
    await tester.pumpAndSettle();
    await tester.tap(find.text('MCOtxt'));
    await tester.pumpAndSettle();
    await selection;
    expect(connector.mcmp, isFalse);
    expect(connector.mcotxt, isTrue);
    expect(ChatCompressionMenu.channel(connector, 0).label(host), 'Compression: MCOtxt');
    final disable = ChatCompressionMenu.channel(connector, 0).open(host);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Off'));
    await tester.pumpAndSettle();
    await disable;
    expect(connector.mcotxt, isFalse);
    expect(ChatCompressionMenu.channel(connector, 0).label(host), 'Compression: Off');
  });
}
