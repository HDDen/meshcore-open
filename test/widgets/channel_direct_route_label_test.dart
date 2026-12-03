import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/widgets/channel_direct_route_label.dart';
import 'package:meshcore_open/widgets/mesh_ui.dart';

void main() {
  for (final locale in ['en', 'ru']) {
    for (final width in [1, 2, 3]) {
      testWidgets('direct route displays traversed hashes ($locale, width=$width)', (tester) async {
        final message = ChannelMessage.outgoing('hello', 'Node', 1);
        Future<void> show(ChannelMessage value) => tester.pumpWidget(MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: ChannelDirectRouteLabel(
              message: value, color: Colors.blue))));
        await show(message);
        expect(find.byType(RouteChip), findsNothing);
        for (final count in [1, 2]) {
          final path = [for (var i = 0; i < count; i++)
            ...List.filled(width, i == 0 ? 0xAA : 0xBB)];
          await show(message.copyWith(directTotalHops: 2,
              directCompletedHops: count, directObservedPath: path,
              directPathHashWidth: width));
          final chip = tester.widget<RouteChip>(find.byType(RouteChip));
          expect(chip.hops, count);
          expect(chip.isDirect, isTrue);
          final label = tester.widget<Text>(find.byKey(
              ValueKey('channel-direct-route:${message.messageId}'))).data!;
          expect(label, contains(List.filled(width, 'AA').join()));
          if (count == 2) {
            expect(label, contains(List.filled(width, 'BB').join()));
          }
          expect(tester.takeException(), isNull);
        }
        await show(message.copyWith(isOutgoing: false,
            directObservedPath: [0xAA], directPathHashWidth: 1));
        expect(find.byType(RouteChip), findsNothing);
      });
    }
  }
}
