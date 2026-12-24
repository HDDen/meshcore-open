import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../utils/app_logger.dart';

/// Sendable worker failure metadata. Never carries the song or its message key.
class MeshseqRenderFailure implements Exception {
  const MeshseqRenderFailure(this.stage, this.type, this.stack);
  final String stage;
  final String type;
  final String stack;
}

void reportMeshseqFailure(String stage, Object error, StackTrace stack,
    {Map<String, Object?>? outputState}) {
  if (!appLogger.isEnabled) return;
  final lines = <String>[
    'Playback failed platform=${kIsWeb ? 'web' : defaultTargetPlatform.name} stage=$stage type=${error.runtimeType}',
  ];
  const stateFields = ['androidSdk', 'audioState', 'playState', 'writtenFrames', 'submittedFrames',
    'headFrames', 'bufferFrames', 'capacityFrames', 'underruns'];
  void appendState(Map state) {
    for (final name in stateFields) {
      final value = state[name];
      if (value is num) lines.add('$name=$value');
    }
  }
  if (outputState != null) appendState(outputState);
  if (error is PlatformException) {
    lines.add('code=${error.code}');
    final details = error.details;
    if (details is Map) {
      appendState(details);
      for (final field in ['method', 'origin', 'exception', 'nativeMessage', 'nativeStack']) {
        final value = details[field];
        if (value is String) {
          lines.add('$field=${value.length > 8192 ? value.substring(0, 8192) : value}');
        }
      }
    }
  } else if (error is MeshseqRenderFailure) {
    lines.add('workerStage=${error.stage} workerType=${error.type}\n${error.stack}');
  } else if (error is StateError && error.message.startsWith('meshseq ')) {
    lines.add(error.message);
  }
  lines.add(stack.toString());
  try { appLogger.error(lines.join('\n'), tag: 'Meshseq'); }
  catch (_) { /* Diagnostics must not prevent playback cleanup. */ }
}
