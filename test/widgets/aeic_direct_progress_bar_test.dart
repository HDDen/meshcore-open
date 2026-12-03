import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/image_codec_support.dart';
import 'package:meshcore_open/services/received_image_store.dart';
import 'package:meshcore_open/widgets/aeic_direct_progress_bar.dart';

void main() {
  testWidgets('aggregate counters survive metadata roundtrip and render a bar', (tester) async {
    final store = ReceivedImageStore(processAutomatically: false);
    addTearDown(store.dispose);
    final entry = await store.registerOutgoing(channelIndex: 3, channelId: 'key',
      senderPrefix: 0x1234, imgId: 7, previewPng: Uint8List(1),
      bitstream: Uint8List(2), rate: AeicRatePoint.ft32, chunkCount: 2);
    final partial = entry.copyWith(directTotalSteps: 6, directCompletedSteps: 2);
    final restored = ReceivedImageEntry.fromJson(partial.toJson());
    expect(restored.directTotalSteps, 6);
    expect(restored.directCompletedSteps, 2);
    Future<void> show(ReceivedImageEntry image) => tester.pumpWidget(MaterialApp(
        home: Scaffold(body: AeicDirectProgressBar(entry: image, color: Colors.blue))));
    await show(entry);
    expect(find.byType(LinearProgressIndicator), findsNothing);
    await show(restored);
    expect(tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
        .value, closeTo(1 / 3, 0.0001));
    await show(restored.copyWith(directCompletedSteps: 6));
    expect(tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
        .value, 1);
  });
}
