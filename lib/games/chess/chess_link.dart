import 'dart:async';
import 'dart:convert';
import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';

import '../../connector/meshcore_connector.dart';
import '../../connector/meshcore_protocol.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/locale_tag.dart';
import '../../services/app_settings_service.dart';
import '../../services/additional_identity_inbox.dart';
import '../../services/image_chunk_transport.dart' show ParsedChannelData, parseChannelDataFrame;
import '../../services/notification_reply.dart';
import '../../services/notification_service.dart';
import '../../storage/prefs_manager.dart';
import '../game_packet.dart';
import 'review_chess.dart';
import 'chess_direct.dart';

/// A game payload heard on a channel.
class ChessIncoming {
  final String channelId;
  final Uint8List payload;

  const ChessIncoming(this.channelId, this.payload);
}

/// What the chess service needs from the radio. [ConnectorChessLink] is the
/// app's implementation; tests use an in-memory one.
abstract class ChessLink implements Listenable {
  Stream<ChessIncoming> get incoming;

  /// Sends [payload] on the channel with storage id [channelId].
  Future<bool> send(String channelId, Uint8List payload);

  /// Our advert name.
  String get selfName;

  /// Per-radio storage scope (10 hex chars), or '' when unknown.
  String get storageScope;

  bool get canSend;

  /// Shows a notification for a game event on [channelId], honouring the
  /// channel's notification mode.
  void notify(String channelId, String text);

  /// Localized strings for notification text.
  AppLocalizations get l10n;
}

/// [ChessLink] over [MeshCoreConnector]. Listens to the public frame stream
/// for GRP_DATA with [meshcoreOpenDataType] and sends with
/// [MeshCoreConnector.sendChannelData]; nothing else in the connector is
/// involved.
abstract interface class ChessChannelIdentity {
  String nameForChannel(String channelId);
}

class ConnectorChessLink extends ChangeNotifier implements ChessLink, ChessChannelIdentity {
  static const int _maxBuffered = 64;

  final MeshCoreConnector connector;
  final AppSettingsService? settings;
  final String? identityKey;
  StreamSubscription<AdditionalIdentityReceipt>? _identityReceipts;
  final StreamController<ChessIncoming> _incoming =
      StreamController<ChessIncoming>.broadcast();
  final List<ParsedChannelData> _awaitingMap = [];
  final ReviewChess _reviewChess = ReviewChess();
  final List<Timer> _reviewTimers = [];
  StreamSubscription<Uint8List>? _frames;
  String _lastScope = '';
  String _lastName = '';
  bool _lastCanSend = false;
  String? _reviewSeedScope;

  ConnectorChessLink(this.connector, {this.settings, this.identityKey}) {
    if (identityKey == null) {
      _frames = connector.receivedFrames.listen(_onFrame);
    } else {
      _identityReceipts = connector.additionalIdentityInbox?.receipts.listen((receipt) {
        if (receipt.recipientKey != identityKey || !receipt.isCurrent() ||
            connector.additionalIdentityInbox?.entryFor(identityKey!) == null ||
            receipt.contact.type != advTypeChat || receipt.roomRecipientKey != null) {
          return;
        }
        final text = utf8.decode(receipt.plaintext.textBytes, allowMalformed: true);
        final payload = ChessDirect.decode(text);
        if (payload != null) {
          _incoming.add(ChessIncoming(ChessDirect.address(receipt.contact.publicKeyHex), payload));
        }
      });
      connector.additionalIdentityInbox?.addListener(_onConnectorChanged);
    }
    connector.addListener(_onConnectorChanged);
    _lastScope = storageScope;
    _lastName = selfName;
    _lastCanSend = canSend;
  }

  void _onFrame(Uint8List frame) {
    if (frame.isEmpty) return;
    if (frame[0] == respCodeContactMsgRecv || frame[0] == respCodeContactMsgRecvV3) {
      final typeOffset = frame[0] == respCodeContactMsgRecvV3 ? 11 : 8;
      if (frame.length <= typeOffset || frame[typeOffset] != txtTypePlain) return;
      final parsed = parseContactMessageText(frame);
      if (parsed == null) return;
      final payload = ChessDirect.decode(parsed.text);
      if (payload == null) return;
      final candidates = connector.contacts.where((c) => c.type == advTypeChat && c.publicKey.length >= 6 && listEquals(
        c.publicKey.sublist(0, 6), parsed.senderPrefix)).toList();
      if (candidates.length == 1) {
        _incoming.add(ChessIncoming(ChessDirect.address(candidates.single.publicKeyHex), payload));
      }
      return;
    }
    if (frame[0] != respCodeChannelDataRecv) return;
    final parsed = parseChannelDataFrame(frame);
    if (parsed == null || parsed.dataType != meshcoreOpenDataType) return;
    if (GamePacketHeader.appOf(parsed.payload) != GameApp.chess) return;
    if (!connector.channelMapConfirmed) {
      // Slot numbers are not trustworthy until the channel list is loaded.
      if (_awaitingMap.length >= _maxBuffered) _awaitingMap.removeAt(0);
      _awaitingMap.add(parsed);
      return;
    }
    _emit(parsed);
  }

  void _emit(ParsedChannelData parsed) {
    final channelId = connector.channelIdForSlot(parsed.channelIndex);
    if (channelId == null) return;
    _incoming.add(ChessIncoming(channelId, parsed.payload));
  }

  void _onConnectorChanged() {
    if (connector.channelMapConfirmed && _awaitingMap.isNotEmpty) {
      final pending = List.of(_awaitingMap);
      _awaitingMap.clear();
      pending.forEach(_emit);
    }
    final scope = storageScope;
    final name = selfName;
    final can = canSend;
    if (scope != _lastScope || name != _lastName || can != _lastCanSend) {
      _lastScope = scope;
      _lastName = name;
      _lastCanSend = can;
      notifyListeners();
    }
    if (identityKey == null) _maybeSeedReviewGame();
  }

  /// Drops a sample game into the public channel of a review session, on the
  /// chess stream rather than as a radio frame, so it cannot disturb the
  /// queued-message sync. A real session never calls this.
  void _maybeSeedReviewGame() {
    if (!connector.isReviewMode || !connector.channelMapConfirmed) {
      if (!connector.isReviewMode) {
        _reviewSeedScope = null;
        _reviewChess.reset();
        _cancelReviewTimers();
      }
      return;
    }
    final scope = storageScope;
    if (scope.isEmpty || scope == _reviewSeedScope) return;
    final channelId = connector.channelIdForSlot(0);
    if (channelId == null) return;
    _reviewSeedScope = scope;
    _reviewChess.reset();
    for (final payload in _reviewChess.seedPayloads()) {
      _incoming.add(ChessIncoming(channelId, payload));
    }
  }

  void _scheduleReview(Duration delay, void Function() action) {
    late final Timer timer;
    timer = Timer(delay, () {
      _reviewTimers.remove(timer);
      if (_incoming.isClosed) return;
      action();
    });
    _reviewTimers.add(timer);
  }

  void _cancelReviewTimers() {
    for (final timer in _reviewTimers) {
      timer.cancel();
    }
    _reviewTimers.clear();
  }

  @override
  Stream<ChessIncoming> get incoming => _incoming.stream;

  @override
  Future<bool> send(String channelId, Uint8List payload) async {
    if (channelId.startsWith('contact:')) {
      final key = channelId.substring('contact:'.length);
      final contact = connector.contacts.where((c) => c.publicKeyHex.toLowerCase() == key).firstOrNull;
      if (contact == null) return false;
      try {
        if (identityKey != null) {
          if (!canSend) return false;
          await connector.sendAdditionalIdentityMessage(identityKey!, contact,
            ChessDirect.encode(payload), preserveChessText: true);
          return true;
        }
        return await connector.sendChessDirect(contact, ChessDirect.encode(payload));
      } catch (_) { return false; }
    }
    if (identityKey != null) return false;
    final slot = connector.channels
        .where((c) => c.storageId == channelId)
        .map((c) => c.index)
        .firstOrNull;
    if (slot == null) return false;
    try {
      final ok = await connector.sendChannelData(
        channelIndex: slot,
        dataType: meshcoreOpenDataType,
        payload: payload,
      );
      if (ok && connector.isReviewMode) {
        _reviewChess.onLocalPacket(
          payload,
          selfName: selfName,
          schedule: (delay, reply) {
            _scheduleReview(delay, () {
              _incoming.add(ChessIncoming(channelId, reply));
            });
          },
        );
      }
      return ok;
    } catch (_) {
      return false;
    }
  }

  @override
  String nameForChannel(String channelId) {
    if (identityKey != null || channelId.startsWith('contact:')) return selfName;
    final channel = connector.channels.where((c) => c.storageId == channelId).firstOrNull;
    return channel == null ? selfName
        : connector.channelSenderNameInEffect(channel.index) ?? selfName;
  }

  @override
  String get selfName => identityKey == null ? connector.selfName ?? ''
      : connector.additionalIdentityInbox?.entryFor(identityKey!)?.name ?? '';

  @override
  String get storageScope {
    if (identityKey != null) return 'identity:$identityKey';
    final key = connector.storageKeyHex;
    return key.length >= 10 ? key.substring(0, 10) : '';
  }

  @override
  bool get canSend => connector.isSessionReady && connector.isConnected &&
      (identityKey == null || (connector.supportsRawPacketSend &&
        connector.additionalIdentityInbox?.entryFor(identityKey!) != null));

  @override
  void notify(String channelId, String text) {
    final s = settings?.settings;
    if (s == null || !s.notificationsEnabled) {
      return;
    }
    if (channelId.startsWith('contact:')) {
      final contact = connector.contacts.where((c) =>
        c.publicKeyHex.toLowerCase() == channelId.substring('contact:'.length)).firstOrNull;
      if (contact != null && s.notifyOnNewMessage) {
        unawaited(NotificationService().showMessageNotification(
          contactName: contact.name, contactId: contact.publicKeyHex,
          message: text, urlImagesEnabled: false));
      }
      return;
    }
    if (!s.notifyOnNewChannelMessage) return;
    final channel = connector.channels
        .where((c) => c.storageId == channelId)
        .firstOrNull;
    if (channel == null) return;
    final mode = settings!.getChannelNotificationMode(channel.muteKey);
    if (mode == ChannelNotificationMode.muted) return;
    unawaited(
      NotificationService().showChannelMessageNotification(
        channelName: channel.muteKey,
        senderName: l10n.chess_notificationSender,
        message: text,
        urlImagesEnabled: false,
        channelIndex: channel.index,
      ),
    );
  }

  @override
  AppLocalizations get l10n {
    try {
      final tag = PrefsManager.instance.getString(notificationLanguagePrefsKey);
      if (tag != null && tag.isNotEmpty) {
        return lookupAppLocalizations(localeFromTag(tag));
      }
    } catch (_) {}
    return lookupAppLocalizations(const Locale('en'));
  }

  @override
  void dispose() {
    _frames?.cancel();
    _identityReceipts?.cancel();
    if (identityKey != null) connector.additionalIdentityInbox?.removeListener(_onConnectorChanged);
    _cancelReviewTimers();
    connector.removeListener(_onConnectorChanged);
    _incoming.close();
    super.dispose();
  }
}
