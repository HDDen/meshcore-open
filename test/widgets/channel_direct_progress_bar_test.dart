import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/widgets/channel_direct_progress_bar.dart';

void main() {
  testWidgets('two-hop route has separate segments filled by heard progress', (tester) async {
    final message = ChannelMessage.outgoing('hello', 'Node', 1);
    Future<void> show(ChannelMessage value) => tester.pumpWidget(MaterialApp(
      home: Scaffold(body: Center(child: SizedBox(width: 200,
        child: ChannelDirectProgressBar(message: value, color: Colors.blue))))));
    Finder segments() => find.descendant(
        of: find.byType(ChannelDirectProgressBar), matching: find.byType(ColoredBox));
    final pendingColor = Colors.blue.withValues(alpha: 0.15);

    await show(message);
    expect(segments(), findsNothing);
    for (final completed in [0, 1, 2]) {
      await show(message.copyWith(directTotalHops: 2, directCompletedHops: completed));
      expect(segments(), findsNWidgets(2));
      expect(tester.widgetList<ColoredBox>(segments()).map((box) => box.color),
          [completed >= 1 ? Colors.blue : pendingColor,
           completed >= 2 ? Colors.blue : pendingColor]);
      final first = tester.getRect(segments().at(0));
      final second = tester.getRect(segments().at(1));
      expect(second.left - first.right, closeTo(1, 0.01));
      expect(find.byTooltip('$completed/2'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
    await show(message.copyWith(isOutgoing: false,
        directTotalHops: 2, directCompletedHops: 1));
    expect(segments(), findsNothing);
  });
}
