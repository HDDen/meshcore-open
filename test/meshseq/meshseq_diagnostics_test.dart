import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/meshseq/meshseq_diagnostics.dart';
import 'package:meshcore_open/services/app_debug_log_service.dart';
import 'package:meshcore_open/utils/app_logger.dart';

void main() {
  late AppDebugLogService logs;
  setUp(() {
    logs = AppDebugLogService();
    appLogger.initialize(logs, enabled: true);
  });
  tearDown(() {
    appLogger.setEnabled(false);
    logs.dispose();
  });

  test('native diagnostics retain service failure metadata and exclude call arguments', () {
    reportMeshseqFailure('position', PlatformException(code: 'meshseq_audio',
      message: 'PRIVATE-UNFILTERED-MESSAGE', details: {
        'method': 'position', 'origin': 'background-service',
        'exception': 'SecurityException', 'nativeMessage': 'Synthetic service permission denied',
        'nativeStack': 'Synthetic native stack', 'pcm': 'PRIVATE-PCM', 'id': 'PRIVATE-ID',
      }), StackTrace.fromString('Synthetic Dart stack'));
    final entry = logs.entries.single;
    expect(entry.tag, 'Meshseq');
    expect(entry.level, AppDebugLogLevel.error);
    for (final expected in ['stage=position', 'origin=background-service', 'SecurityException',
      'Synthetic service permission denied', 'Synthetic native stack', 'Synthetic Dart stack']) {
      expect(entry.message, contains(expected));
    }
    expect(entry.message, isNot(contains('PRIVATE-')));
  });

  test('worker diagnostics preserve origin and stack', () {
    reportMeshseqFailure('prepare', const MeshseqRenderFailure('prepare',
        'FormatException', 'Synthetic worker stack'), StackTrace.empty);
    expect(logs.entries.single.message, contains('workerStage=prepare workerType=FormatException'));
    expect(logs.entries.single.message, contains('Synthetic worker stack'));
  });

  test('stalled diagnostics include numeric output state without arbitrary data', () {
    reportMeshseqFailure('stalled', StateError('meshseq audio stalled'), StackTrace.empty,
      outputState: {'androidSdk': 28, 'playState': 3, 'writtenFrames': 64000,
        'submittedFrames': 0, 'headFrames': 0, 'bufferFrames': 8000,
        'capacityFrames': 96000, 'pcm': 'PRIVATE-PCM', 'device': 'PRIVATE-DEVICE'});
    final message = logs.entries.single.message;
    for (final expected in ['stage=stalled', 'androidSdk=28', 'headFrames=0',
      'writtenFrames=64000', 'submittedFrames=0', 'bufferFrames=8000', 'capacityFrames=96000']) {
      expect(message, contains(expected));
    }
    expect(message, isNot(contains('PRIVATE-')));
  });

  test('logging respects the application switch', () {
    appLogger.setEnabled(false);
    reportMeshseqFailure('open', PlatformException(code: 'synthetic'), StackTrace.empty);
    expect(logs.entries, isEmpty);
  });
}
