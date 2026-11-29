import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/widgets/conditional_intrinsic_width.dart';

class _MediaProbe extends StatefulWidget {
  const _MediaProbe({required this.onInit, required this.onDispose});
  final VoidCallback onInit;
  final VoidCallback onDispose;

  @override
  State<_MediaProbe> createState() => _MediaProbeState();
}

class _MediaProbeState extends State<_MediaProbe> {
  @override
  void initState() {
    super.initState();
    widget.onInit();
  }

  @override
  void dispose() {
    widget.onDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      const SizedBox(width: 80, height: 100, child: ColoredBox(color: Colors.green));
}

void main() {
  testWidgets('finishing or failing a send retains media and restores ordinary sizing', (tester) async {
    var initialized = 0;
    var disposed = 0;
    Widget app(bool intrinsic) => MaterialApp(home: Scaffold(body: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(width: 300, child: Align(alignment: Alignment.topLeft,
        child: ConditionalIntrinsicWidth(enabled: intrinsic, child: Column(
          key: const ValueKey('content'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [_MediaProbe(onInit: () { initialized++; }, onDispose: () { disposed++; })],
        )),
      )),
    )));
    await tester.pumpWidget(app(true));
    expect(tester.getSize(find.byKey(const ValueKey('content'))).width, 80);
    final original = tester.state(find.byType(_MediaProbe));
    await tester.pumpWidget(app(false));
    expect(tester.getSize(find.byKey(const ValueKey('content'))).width, 300);
    expect(tester.state(find.byType(_MediaProbe)), same(original));
    await tester.pumpWidget(app(true));
    expect(tester.getSize(find.byKey(const ValueKey('content'))).width, 80);
    expect(initialized, 1);
    expect(disposed, 0);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    expect(disposed, 1);
  });
}
