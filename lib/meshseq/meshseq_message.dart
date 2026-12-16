import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'meshseq_codec.dart';
import 'meshseq_playback.dart';
import 'meshseq_synth.dart';

class MeshseqPacketSize {
  const MeshseqPacketSize(this.bytes, {this.estimated = true});
  final int bytes;
  final bool estimated;
  static MeshseqPacketSize channel(String text, String sender, {
    int? binaryPayloadBytes, int? hops, int? hashWidth, bool? scoped,
  }) {
    final clearBytes = binaryPayloadBytes == null
        ? 5 + utf8.encode('$sender: $text').length : 3 + binaryPayloadBytes;
    final path = math.max<int>(0, hops ?? 0) * (hashWidth ?? 1);
    return MeshseqPacketSize(5 + (scoped == true ? 4 : 0) + path + ((clearBytes + 15) ~/ 16) * 16,
      estimated: scoped == null || hops == null || hashWidth == null);
  }
  static MeshseqPacketSize direct(String text, {int? hops}) =>
      MeshseqPacketSize(6 + math.max<int>(0, hops ?? 0) + ((5 + utf8.encode(text).length + 15) ~/ 16) * 16);
}

/// Keeps prose outside protocol tokens on the normal text/mention rendering path.
class MeshseqMessage extends StatelessWidget {
  const MeshseqMessage({super.key, required this.text, required this.style,
    required this.proseBuilder, this.packetSize});
  final String text;
  final TextStyle style;
  final Widget Function(String) proseBuilder;
  final MeshseqPacketSize? packetSize;
  @override
  Widget build(BuildContext context) {
    final tokens = MeshseqCodec.find(text);
    if (tokens.isEmpty) { return proseBuilder(text); }
    final children = <Widget>[];
    var at = 0;
    for (final token in tokens) {
      final prose = text.substring(at, token.start).trim();
      if (prose.isNotEmpty) { children.add(proseBuilder(prose)); }
      children.add(_Player(key: ValueKey('${token.start}:${token.text}'), playbackKey: token.text, song: token.song, style: style, packetSize: packetSize));
      at = token.end;
    }
    final tail = text.substring(at).trim();
    if (tail.isNotEmpty) { children.add(proseBuilder(tail)); }
    return ConstrainedBox(constraints: const BoxConstraints(maxWidth: 360), child: Column(
      mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: children));
  }
}

class _Player extends StatefulWidget {
  const _Player({super.key, required this.playbackKey, required this.song, required this.style, this.packetSize});
  final String playbackKey;
  final MeshseqSong song;
  final TextStyle style;
  final MeshseqPacketSize? packetSize;
  @override
  State<_Player> createState() => _PlayerState();
}

class _PlayerState extends State<_Player> {
  String get _key => widget.playbackKey;
  final _player = MeshseqPlayback.instance;
  bool _active = false;
  late List<double> _levels;
  @override
  void initState() {
    super.initState(); _levels = _activity(widget.song);
    _active = _player.activeKey == _key;
    _player.addListener(_changed);
  }
  void _changed() {
    final active = _player.activeKey == _key;
    if (mounted && (_active || active)) { setState(() { _active = active; }); }
  }
  @override
  void didUpdateWidget(covariant _Player oldWidget) {
    super.didUpdateWidget(oldWidget);
    _active = _player.activeKey == _key;
    if (!identical(oldWidget.song, widget.song)) { _levels = _activity(widget.song); }
  }
  @override
  void dispose() {
    _player.removeListener(_changed);
    super.dispose();
  }
  String _duration(double seconds) {
    final s = seconds.floor();
    return '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
  }
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = widget.style.color ?? Theme.of(context).colorScheme.primary;
    final size = widget.packetSize;
    final byteLabel = size == null ? l10n.meshseq_unknownPacketSize
        : size.estimated ? l10n.meshseq_estimatedPacketBytes(size.bytes) : l10n.meshseq_packetBytes(size.bytes);
    final message = widget.song.data['message'] as String?;
    return Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Column(
      crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        if (message != null) Padding(padding: const EdgeInsets.only(bottom: 4), child: Text(message, style: widget.style)),
        Row(children: [
          IconButton.filled(
            tooltip: MeshseqPlayback.supported ? (_active ? l10n.scanner_stop : l10n.meshseq_play) : l10n.meshseq_unavailable,
            onPressed: !MeshseqPlayback.supported ? null : () => unawaited(_player.play(_key, widget.song)),
            icon: Icon(_active ? Icons.stop_rounded : Icons.play_arrow_rounded)),
          const SizedBox(width: 8),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Tooltip(message: l10n.meshseq_activity, child: SizedBox(height: 32, width: double.infinity,
              child: CustomPaint(painter: _ActivityPainter(_levels, color,
                _active ? _player.position / widget.song.playSeconds : 0)))),
            const SizedBox(height: 4),
            Text('${_active ? '${_duration(_player.position)} / ' : ''}${_duration(widget.song.playSeconds)} · $byteLabel',
              style: widget.style.copyWith(fontSize: 12, color: color.withValues(alpha: .7))),
          ])),
        ]),
        if (_player.failed && _player.failedKey == _key && !_active) Text(l10n.meshseq_audioFailed, style: widget.style.copyWith(fontSize: 12)),
      ]));
  }
  static List<double> _activity(MeshseqSong song) {
    final bars = List<double>.filled(48, 0), length = song.lengthSteps;
    for (final voice in song.parts) {
      final level = MeshseqSynth.gain(voice['level'] as int?);
      for (final n in voice['notes'] as List) {
        final a = ((n['s'] as int) * 48 ~/ length).clamp(0, 47).toInt();
        final b = (((n['s'] + n['l']) as int) * 48 / length).ceil().clamp(a + 1, 48).toInt();
        for (var i = a; i < b; i++) { bars[i] += level; }
      }
    }
    for (final h in song.drumEvents()) { bars[(h[0] * 48 ~/ length).clamp(0,47).toInt()] += .6; }
    final peak = bars.fold<double>(1, math.max);
    return [for (final b in bars) math.sqrt(b / peak)];
  }
}

class _ActivityPainter extends CustomPainter {
  const _ActivityPainter(this.levels, this.color, this.progress);
  final List<double> levels;
  final Color color;
  final double progress;
  @override
  void paint(Canvas canvas, Size size) {
    final step = size.width / levels.length;
    final paint = Paint();
    for (var i = 0; i < levels.length; i++) {
      final h = 2 + levels[i] * (size.height - 2);
      paint.color = color.withValues(alpha: i / levels.length < progress ? .95 : .35);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(i * step, (size.height - h) / 2,
        math.max(.5, step * .62), h), const Radius.circular(1)), paint);
    }
  }
  @override
  bool shouldRepaint(covariant _ActivityPainter oldDelegate) => oldDelegate.progress != progress || oldDelegate.color != color || !identical(oldDelegate.levels, levels);
}
