import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'meshseq_diagnostics.dart';

const _channel = MethodChannel('mco_advanced/meshseq_audio');
bool get supported => {
  TargetPlatform.android, TargetPlatform.iOS, TargetPlatform.macOS, TargetPlatform.windows, TargetPlatform.linux,
}.contains(defaultTargetPlatform);
Future<void> open(int id, int rate) => _channel.invokeMethod<void>('open', {'id': id, 'rate': rate});
Future<void> write(int id, Uint8List pcm) => _channel.invokeMethod<void>('write', {'id': id, 'pcm': pcm});
Future<int> position(int id) async => await _channel.invokeMethod<int>('position', {'id': id}) ?? 0;
Future<Map<String, Object?>?> diagnostics(int id) async {
  try {
    return await _channel.invokeMapMethod<String, Object?>('diagnostics', {'id': id})
        .timeout(const Duration(milliseconds: 500));
  } catch (_) { return null; }
}
Future<void> pause(int id) => _channel.invokeMethod<void>('pause', {'id': id});
Future<void> resume(int id) => _channel.invokeMethod<void>('resume', {'id': id});
Future<void> close(int id) async {
  try { await _channel.invokeMethod<void>('close', {'id': id}); }
  on PlatformException catch (error, stack) { reportMeshseqFailure('close', error, stack); }
  on MissingPluginException catch (error, stack) { reportMeshseqFailure('close', error, stack); }
}
