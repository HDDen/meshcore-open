import 'dart:js_interop';
import 'dart:math' as math;
import 'dart:typed_data';

@JS('globalThis.AudioContext')
external JSFunction? get _constructor;
@JS('AudioContext')
extension type _Context._(JSObject _) implements JSObject {
  external _Context();
  external double get currentTime;
  external JSObject get destination;
  external _Buffer createBuffer(int channels, int length, double rate);
  external _Source createBufferSource();
  external JSPromise<JSAny?> resume();
  external JSPromise<JSAny?> suspend();
  external JSPromise<JSAny?> close();
}
extension type _Buffer._(JSObject _) implements JSObject {
  external JSFloat32Array getChannelData(int channel);
}
extension type _Source._(JSObject _) implements JSObject {
  external set buffer(_Buffer value);
  external void connect(JSObject destination);
  external void start(double time);
  external void disconnect();
  external set onended(JSFunction? callback);
}

// Uses the browser already running the web app, not an embedded engine or plugin.
bool get supported => _constructor != null;
_Context? _context;
int _id = -1, _rate = 32000, _written = 0;
double _start = 0, _next = 0;
Future<void> open(int id, int rate) async {
  final old = _context;
  _context = null; _id = id;
  if (old != null) { await old.close().toDart; }
  if (_id != id) { return; }
  final context = _Context();
  _context = context; _id = id; _rate = rate; _written = 0;
  try { await context.resume().toDart; } catch (_) { await close(id); rethrow; }
  if (_id != id || !identical(_context, context)) { return; }
  _start = context.currentTime + .02; _next = _start;
}
Future<void> write(int id, Uint8List pcm) async {
  final context = _context;
  if (id != _id || context == null) { return; }
  final count = pcm.length ~/ 2, bytes = ByteData.sublistView(pcm);
  final buffer = context.createBuffer(1, count, _rate.toDouble());
  final floats = buffer.getChannelData(0).toDart;
  for (var i = 0; i < count; i++) { floats[i] = bytes.getInt16(i * 2, Endian.little) / 32768; }
  final source = context.createBufferSource();
  source.buffer = buffer; source.connect(context.destination);
  source.onended = ((JSAny? event) { source.disconnect(); source.onended = null; }).toJS;
  if (_written == 0) { _start = context.currentTime + .02; _next = _start; }
  _next = math.max(_next, context.currentTime);
  source.start(_next); _next += count / _rate; _written += count;
}
Future<int> position(int id) async {
  final context = _context;
  if (id != _id || context == null) { return 0; }
  return ((context.currentTime - _start) * _rate).floor().clamp(0, _written).toInt();
}
Future<void> pause(int id) async {
  final context = _context;
  if (id == _id && context != null) { await context.suspend().toDart; }
}
Future<void> resume(int id) async {
  final context = _context;
  if (id == _id && context != null) { await context.resume().toDart; }
}
Future<void> close(int id) async {
  if (id != _id) { return; }
  final context = _context;
  _context = null; _id = -1; _written = 0;
  if (context != null) { try { await context.close().toDart; } catch (_) { /* Already closed. */ } }
}
Future<Map<String, Object?>?> diagnostics(int id) async => null;
