import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;

import '../connector/meshcore_protocol.dart';
import '../models/channel.dart';
import '../models/channel_send_route.dart';
import 'channel_echo_recovery.dart';
import 'channel_raw_packet.dart';

/// Applies a channel's route without depending on its application data type.
/// Call after waits/queue admission with the actual originating channel.
class ChannelPacketRouting {
  ChannelPacketRouting();

  /// A flood path records passed hops; a direct path records future hops.
  static Uint8List receivedPath(Uint8List bytes, {required bool isFlood}) =>
      isFlood ? bytes : Uint8List(0);

  /// Whole AES blocks that fit after the direct envelope, MAC and route.
  static int textBudget(ChannelSendRoute route, String senderName) {
    final cipherBytes = ((maxFrameSize - 7 - route.bytes.length) ~/ 16) * 16;
    final groupBytes = (cipherBytes - 5).clamp(0, ChannelEchoRecovery.maxGroupTextBytes);
    return (groupBytes - utf8.encode('$senderName: ').length).clamp(0, 160).toInt();
  }

  final Expando<Channel> _contexts = Expando<Channel>();

  Uint8List tag(Uint8List frame, Channel channel) {
    _contexts[frame] = channel;
    return frame;
  }

  PreparedChannelFrame prepareOutgoing({
    required Uint8List frame,
    required Channel? Function(int) findChannel,
    required ChannelSendRoute? Function(Channel) routeFor,
    required String senderName,
    required bool supportsRawPackets,
  }) {
    var channel = _contexts[frame];
    if (channel == null && frame.length >= 3) {
      if (frame[0] == cmdSendChannelTxtMsg) {
        channel = findChannel(frame[2]);
      } else if (frame[0] == cmdSendChannelData) {
        channel = findChannel(frame[1]);
      }
    }
    if (channel == null || channel.storageId == null) {
      return PreparedChannelFrame(frame, () {});
    }
    final target = channel;
    final route = routeFor(target);
    final revision = route?.encode();
    final bytes = prepare(frame: frame, channel: target, route: route,
        senderName: senderName, supportsRawPackets: supportsRawPackets);
    return PreparedChannelFrame(bytes, () {
      if (findChannel(target.index)?.storageId != target.storageId ||
          routeFor(target)?.encode() != revision) {
        throw StateError('Channel or route changed before transmission');
      }
    }, channel: target, route: route);
  }

  static Uint8List prepare({
    required Uint8List frame,
    required Channel channel,
    required ChannelSendRoute? route,
    required String senderName,
    required bool supportsRawPackets,
  }) {
    if (route == null) return frame;
    if (frame.isEmpty) throw const FormatException('Missing channel command');
    if (frame[0] == cmdSendChannelData) {
      if (frame.length < 5 || frame[1] != channel.index) {
        throw const FormatException('Invalid channel data command');
      }
      final oldPath = frame[2];
      final offset = oldPath == 255 ? 3 :
          3 + (oldPath & 63) * ((oldPath >> 6) + 1);
      if (offset + 2 > frame.length) {
        throw const FormatException('Incomplete channel data command');
      }
      return _checked(Uint8List.fromList([
        cmdSendChannelData, channel.index, route.packedPathLength,
        ...route.bytes, ...frame.sublist(offset),
      ]));
    }
    if (!supportsRawPackets) {
      throw UnsupportedError('Channel text routing requires raw packet support');
    }
    if (frame[0] == cmdSendChannelTxtMsg) {
      if (frame.length < 7 || frame[1] != txtTypePlain ||
          frame[2] != channel.index) {
        throw const FormatException('Invalid channel text command');
      }
      final text = Uint8List.sublistView(frame, 7);
      if (utf8.encode('$senderName: ').length + text.length >
          ChannelEchoRecovery.maxGroupTextBytes) {
        throw ArgumentError('Channel text exceeds the packet text budget');
      }
      final plaintext = ChannelEchoRecovery.groupTextPlaintext(
        timestampSeconds: ByteData.sublistView(frame, 3, 7)
            .getUint32(0, Endian.little),
        senderName: senderName, textBytes: text,
      );
      return directFrame(
        payloadType: payloadTypeGRPTXT, route: route,
        payload: ChannelRawPacket.groupTextPayload(
          psk: channel.psk, plaintext: plaintext,
        ),
      );
    }
    if (frame[0] == cmdSendRawPacket) {
      // A caller must supply channel context; never rewrite transit packets
      // or identify the channel from its collision-prone one-byte hash alone.
      if (frame.length < 4) {
        throw const FormatException('Incomplete raw channel command');
      }
      final header = frame[2];
      final type = (header >> 2) & 15;
      if (header >> 6 != 0 ||
          (type != payloadTypeGRPTXT && type != payloadTypeGRPDATA)) {
        throw const FormatException('Not a channel packet');
      }
      final routing = header & 3;
      final pathOffset = routing == 0 || routing == 3 ? 7 : 3;
      if (pathOffset >= frame.length) {
        throw const FormatException('Missing raw packet path');
      }
      final packed = frame[pathOffset];
      final width = (packed >> 6) + 1;
      final pathLength = (packed & 63) * width;
      final payloadOffset = pathOffset + 1 + pathLength;
      if (width > 3 || pathLength > 64 || payloadOffset + 19 > frame.length) {
        throw const FormatException('Incomplete raw channel packet');
      }
      final payload = Uint8List.sublistView(frame, payloadOffset);
      if (payload[0] != ChannelRawPacket.channelHash(channel.psk) ||
          (payload.length - 3) % 16 != 0) {
        throw const FormatException('Raw packet does not match the channel');
      }
      final key = Uint8List(32)..setRange(0, channel.psk.length, channel.psk);
      final mac = crypto.Hmac(crypto.sha256, key)
          .convert(payload.sublist(3)).bytes;
      if (mac[0] != payload[1] || mac[1] != payload[2]) {
        throw const FormatException('Raw packet does not match the channel MAC');
      }
      return directFrame(payloadType: type, payload: payload, route: route);
    }
    throw const FormatException('Unsupported channel command');
  }

  /// Payload is already encrypted and authenticated; only its envelope changes.
  static Uint8List directFrame({
    required int payloadType,
    required Uint8List payload,
    required ChannelSendRoute route,
  }) {
    if (payloadType != payloadTypeGRPTXT && payloadType != payloadTypeGRPDATA) {
      throw ArgumentError.value(payloadType, 'payloadType');
    }
    return _checked(Uint8List.fromList([
      cmdSendRawPacket, 0, (payloadType << 2) | 2,
      route.packedPathLength, ...route.bytes, ...payload,
    ]));
  }

  static Uint8List _checked(Uint8List frame) {
    if (frame.length > maxFrameSize) {
      throw ArgumentError('Channel route and data exceed the companion frame budget');
    }
    return frame;
  }
}

class PreparedChannelFrame {
  const PreparedChannelFrame(this.bytes, this.checkCurrent, {this.channel, this.route});
  final Channel? channel;
  final ChannelSendRoute? route;
  final Uint8List bytes;
  final void Function() checkCurrent;
}
