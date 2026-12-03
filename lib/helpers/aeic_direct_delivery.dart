import 'dart:convert';
import 'dart:typed_data';

import '../connector/meshcore_protocol.dart';
import '../models/channel_send_route.dart';
import '../services/image_chunk_transport.dart' show parseImageChunkHeader, dataTypeAeicImage;
import 'channel_direct_progress.dart';
import 'channel_echo_recovery.dart';
import 'channel_packet_routing.dart';
import 'channel_raw_packet.dart';

class AeicDirectProgress {
  const AeicDirectProgress(this.channelIndex, this.channelId, this.senderPrefix, this.imgId,
      this.startedAt, this.totalSteps, this.completedSteps, this.route);
  final int channelIndex;
  final String channelId;
  final int senderPrefix;
  final int imgId;
  final DateTime startedAt;
  final int totalSteps;
  final int completedSteps;
  final ChannelSendRoute route;
}

/// The manifest fixes the denominator before any chunk is sent. Live state is
/// bounded; published counters are persisted with the outgoing image separately.
class AeicDirectDelivery {
  AeicDirectDelivery({required this.onUpdate, this.onChunkProgress, this.maxImages = 32,
      this.ttl = const Duration(minutes: 10)});
  final void Function(AeicDirectProgress) onUpdate;
  final void Function(int channel, Uint8List blob, int total, int completed)? onChunkProgress;
  final int maxImages;
  final Duration ttl;
  final _images = <String, _Image>{};
  int get length => _images.length;
  void clear() => _images.clear();
  static String _key(int channel, int sender, int id) => '$channel:$sender:$id';

  void begin({required int channelIndex, required String channelId,
    required ChannelSendRoute? route, required List<Uint8List> blobs,
    DateTime? now}) {
    final at = now ?? DateTime.now();
    _prune(at);
    if (blobs.isEmpty) return;
    final first = parseImageChunkHeader(blobs.first);
    if (first == null) return;
    final key = _key(channelIndex, first.senderPrefix, first.imgId);
    _images.remove(key);
    if (route == null || route.hopCount == 0) return;
    final chunks = <String, _Chunk>{};
    final indices = <int>{};
    for (final blob in blobs) {
      final header = parseImageChunkHeader(blob);
      if (header == null || header.senderPrefix != first.senderPrefix ||
          header.imgId != first.imgId || header.total != first.total ||
          !indices.add(header.index)) {
        return;
      }
      chunks[base64Encode(blob)] = _Chunk();
    }
    if (List.generate(first.total, (i) => i).any((i) => !indices.contains(i))) {
      return;
    }
    final image = _Image(channelIndex, channelId, first.senderPrefix,
        first.imgId, route, chunks, at);
    _images[key] = image;
    while (_images.length > maxImages) {
      _images.remove(_images.keys.first);
    }
    onUpdate(image.progress);
  }

  AeicDirectProgress? progressFor(int channel, int sender, int id,
      DateTime firstSeen, {String? channelId, DateTime? now}) {
    _prune(now ?? DateTime.now());
    final image = _images[_key(channel, sender, id)];
    if (image == null || firstSeen.isBefore(image.startedAt) ||
        (channelId != null && channelId != image.channelId)) {
      return null;
    }
    return image.progress;
  }

  void register(PreparedChannelFrame prepared, {DateTime? now}) {
    _prune(now ?? DateTime.now());
    final frame = prepared.bytes;
    final channel = prepared.channel;
    if (channel == null || frame.length < 5 || frame[0] != cmdSendChannelData) return;
    final packed = frame[2];
    final offset = packed == 255 ? 3 : 3 +
        (packed & 63) * ((packed >> 6) + 1);
    if (offset + 2 > frame.length ||
        (frame[offset] | (frame[offset + 1] << 8)) != dataTypeAeicImage) {
      return;
    }
    final blob = Uint8List.sublistView(frame, offset + 2);
    final header = parseImageChunkHeader(blob);
    if (header == null) return;
    final image = _images[_key(channel.index, header.senderPrefix, header.imgId)];
    if (image == null || image.invalid || image.channelId != channel.storageId) return;
    final chunk = image.chunks[base64Encode(blob)];
    if (chunk == null) return;
    if (prepared.route?.encode() != image.route.encode()) {
      image.invalid = true;
      onUpdate(image.progress);
      return;
    }
    chunk.tracker ??= ChannelDirectProgressTracker(payloadType: payloadTypeGRPDATA,
      route: image.route, payload: ChannelRawPacket.groupTextPayload(
        psk: channel.psk, plaintext: ChannelEchoRecovery.groupDataPlaintext(
          dataType: dataTypeAeicImage, payload: blob)));
    onChunkProgress?.call(channel.index, blob, chunk.tracker!.totalHops,
        chunk.tracker!.completedHops);
  }

  void observe(Uint8List frame, {DateTime? now}) {
    _prune(now ?? DateTime.now());
    if (_images.isEmpty) return;
    final echo = ChannelDirectEcho.tryParse(frame);
    if (echo == null || echo.payloadType != payloadTypeGRPDATA) return;
    for (final image in _images.values.toList(growable: false)) {
      if (image.invalid) continue;
      var changed = false;
      for (final entry in image.chunks.entries) {
        final stage = entry.value.tracker?.observe(echo);
        if (stage == null) continue;
        changed = true;
        onChunkProgress?.call(image.channelIndex,
            Uint8List.fromList(base64Decode(entry.key)),
            entry.value.tracker!.totalHops, stage);
      }
      if (changed) onUpdate(image.progress);
    }
  }

  void _prune(DateTime at) => _images.removeWhere(
      (_, image) => at.difference(image.startedAt) > ttl);
}

class _Image {
  _Image(this.channelIndex, this.channelId, this.senderPrefix, this.imgId,
      this.route, this.chunks, this.startedAt);
  final int channelIndex;
  final String channelId;
  final int senderPrefix;
  final int imgId;
  final ChannelSendRoute route;
  final Map<String, _Chunk> chunks;
  final DateTime startedAt;
  bool invalid = false;
  AeicDirectProgress get progress => AeicDirectProgress(
      channelIndex, channelId, senderPrefix, imgId, startedAt,
      invalid ? 0 : route.hopCount * chunks.length,
      invalid ? 0 : chunks.values.fold<int>(0,
          (sum, chunk) => sum + (chunk.tracker?.completedHops ?? 0)), route);
}

class _Chunk {
  ChannelDirectProgressTracker? tracker;
}
