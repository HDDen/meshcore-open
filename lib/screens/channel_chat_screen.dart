import 'dart:async';
import '../meshseq/meshseq_codec.dart';
import '../meshseq/meshseq_message.dart';
import '../meshseq/meshseq_draft_preview.dart';
import '../models/bookmarked_message.dart';
import '../widgets/message_bookmark.dart';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:file_selector/file_selector.dart' as file_selector;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mco_service/mco_service.dart' show mcoE8;
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart' as image_picker;
import 'package:intl/intl.dart' hide TextDirection;
import 'package:latlong2/latlong.dart';
import 'package:meshcore_open/screens/region_management_screen.dart';
import 'package:meshcore_open/storage/region_store.dart';
import 'package:provider/provider.dart';

import '../config/build_features.dart';
import '../connector/meshcore_connector.dart';
import '../games/chess/chess_channel_notices.dart';
import '../games/chess/chess_service.dart';
import '../games/chess/ui/chess_channel_card.dart';
import '../games/chess/ui/chess_games_sheet.dart';
import '../widgets/offline_composer_bar.dart';
import '../utils/radio_guard.dart';
import '../models/community.dart';
import '../storage/community_store.dart';
import '../utils/platform_info.dart';
import '../helpers/marker_message.dart';
import '../helpers/blocked_senders.dart';
import '../helpers/channel_binary_data_helper.dart';
import '../helpers/channel_filtered_row_grouping.dart';
import '../helpers/channel_region_filter.dart';
import '../widgets/channel_region_filter_control.dart';
import '../helpers/last_value_memo.dart';
import '../helpers/channel_echo_recovery.dart';
import '../helpers/channel_qr_link.dart'; // channel-qr-share
import '../helpers/chat_keyboard_navigation_history.dart';
import '../helpers/chat_scroll_controller.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/composer_draft_cache.dart';
import '../helpers/keyboard_focus_utils.dart';
import '../helpers/contact_share_helper.dart';
import '../helpers/cyr2lat.dart';
import '../helpers/exact_quote_helper.dart';
import '../helpers/gif_helper.dart';
import '../helpers/mco_image_file_saver.dart';
import '../helpers/mcoimg_codec.dart';
import '../helpers/mcoimg_v3_codec.dart';
import '../helpers/mcoimg_v4_codec.dart';
import '../helpers/message_content_cache.dart';
import '../helpers/mention_autocomplete.dart';
import '../helpers/inserted_text_limiter.dart';
import '../helpers/message_markup.dart';
import '../helpers/message_url_image_helper.dart';
import '../helpers/ipfs_link_attach_flow.dart';
import '../helpers/offline_mode_helper.dart';
import '../helpers/quick_answers_helper.dart';
import '../helpers/path_helper.dart';
import '../helpers/reaction_helper.dart';
import '../helpers/reply_target_index.dart';
import '../helpers/shared_marker_deletions.dart';
import '../helpers/signal_reading_text.dart';
import '../helpers/snack_bar_builder.dart';
import '../helpers/image_send_availability.dart';
import '../l10n/l10n.dart';
import '../models/app_settings.dart';
import '../models/channel.dart';
import '../models/channel_message.dart';
import '../models/message_filter.dart';
import '../models/message_compression.dart';
import '../widgets/chat_compression_menu.dart';
import '../models/mco_image_gallery_item.dart';
import '../models/contact.dart';
import '../models/image_codec_support.dart' show aeicRatePointForUi;
import '../models/translation_support.dart';
import '../services/app_settings_service.dart';
import '../services/message_filter/message_filter_service.dart';
import '../services/message_filter/message_filter_text.dart';
import '../services/chat_background_service.dart';
import '../services/chat_text_scale_service.dart';
import '../services/image_chunk_transport.dart';
import '../services/image_codec_backend.dart' show kImageCodecFeatureAvailable;
import '../services/image_codec_service.dart';
import '../services/mco_image_pack_originals.dart';
import '../services/received_image_store.dart';
import '../storage/channel_identity_store.dart';
import '../services/translation_service.dart';
import '../utils/lora_airtime.dart';
import '../utils/emoji_utils.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/blocked_message_body.dart';
import '../widgets/blocked_senders_sheet.dart';
import '../widgets/channel_filter_actions.dart';
import '../widgets/channel_message_selection.dart';
import '../widgets/chat_route_activity.dart';
import '../widgets/swipe_reply_bubble.dart';
import '../widgets/filtered_channel_message.dart';
import '../widgets/byte_count_input.dart';
import '../widgets/chat_day_separator.dart';
import '../widgets/channel_edit_sheet.dart';
import '../widgets/channel_sender_name_dialog.dart';
import '../widgets/channel_sender_name_line.dart';
import '../widgets/channel_direct_progress_bar.dart';
import '../widgets/channel_direct_route_label.dart';
import '../widgets/aeic_direct_progress_bar.dart';
import '../widgets/channel_route_control.dart';
import '../widgets/channel_routing_sheet.dart';
import '../widgets/chat_additional_actions_menu.dart';
import '../widgets/mcoa_chat_bubble_box.dart';
import '../widgets/conditional_intrinsic_width.dart';
import '../widgets/composer_text_builder.dart';
import '../widgets/chat_zoom_wrapper.dart';
import '../widgets/emoji_picker.dart';
import '../widgets/gif_message.dart';
import '../widgets/jump_to_bottom_button.dart';
import '../widgets/gif_picker.dart';
import '../widgets/image_send_codec_binding.dart';
import '../widgets/image_send_preview_sheet.dart';
import '../widgets/mco_image_message.dart';
import '../widgets/mco_image_original.dart';
import '../widgets/mcmp_signature_badge.dart';
import '../widgets/tx_power_boost_badge.dart';
import '../widgets/message_translation_button.dart';
import '../widgets/markup_text_editing_controller.dart';
import '../widgets/mention_chip.dart';
import '../widgets/mcoa_message_metadata_spacing.dart';
import '../widgets/channel_notification_mode_sheet.dart';
import '../widgets/formatted_message_text.dart';
import '../widgets/mention_suggestions_panel.dart';
import '../widgets/channel_resend_shortfall_indicator.dart';
import '../widgets/message_status_icon.dart';
import '../widgets/message_search_sheet.dart';
import '../widgets/popup_menu_row.dart';
import '../widgets/quick_answers_picker_dialog.dart';
import '../widgets/quick_actions_button.dart';
import '../widgets/radio_stats_entry.dart';
import '../widgets/received_image_message.dart';
import '../widgets/received_image_actions.dart';
import '../widgets/message_resend_badge.dart';
import '../widgets/shared_contact_message.dart';
import '../widgets/sync_progress_overlay.dart';
import '../widgets/translated_message_content.dart';
import '../widgets/unknown_app_data_placeholder.dart';
import '../widgets/unread_divider.dart';
import '../theme/mesh_theme.dart';
import '../theme/mcoa_theme_style.dart';
import '../widgets/chat_background.dart';
import '../widgets/holiday_animations.dart';
import '../storage/mco_image_gallery_store.dart';
import 'mco_image_gallery_screen.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/confirm_clear_dialog.dart';
import '../widgets/channel_data_scope_dialog.dart';
import '../widgets/future_timestamp_indicator.dart';
import 'app_settings_screen.dart';
import 'channel_message_path_screen.dart';
import 'canvas_editor_screen.dart';
import 'channel_share_screen.dart'; // channel-qr-share
import 'channels_screen.dart';
import 'contacts_screen.dart';
import 'map_screen.dart';
import '../widgets/pending_send_cancel_bar.dart';
import '../widgets/stop_sending_bar.dart';

class ChannelChatScreen extends StatefulWidget {
  final Channel channel;
  final int initialUnreadCount;
  final String? initialMessageId;

  /// Render-only theme samples: no route tracking, storage or radio work.
  final List<ChannelMessage>? previewMessages;
  final Widget? Function(ChannelMessage message, TextStyle style, double textScale)?
      previewMessageBodyBuilder;

  const ChannelChatScreen({
    super.key,
    required this.channel,
    this.initialUnreadCount = 0,
    this.initialMessageId,
    this.previewMessages,
    this.previewMessageBodyBuilder,
  });

  @override
  State<ChannelChatScreen> createState() => _ChannelChatScreenState();
}

class _ChannelChatScreenState extends State<ChannelChatScreen> {
  final _regionFilterTimeline = ChannelRegionFilterTimeline();

  Future<void> _configureRegionFilter(MeshCoreConnector connector) async {
    final node = connector.selfPublicKeyHex;
    final channelId = widget.channel.storageId;
    final hidden = await showChannelRegionFilterDialog(
      context,
      knownRegions: RegionStore().loadRegions(),
      hidden: connector.getChannelHiddenRegions(widget.channel.index),
    );
    if (hidden == null || !mounted || connector.selfPublicKeyHex != node ||
        widget.channel.storageId != channelId) {
      return;
    }
    try {
      await connector.setChannelHiddenRegions(widget.channel, hidden);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.channelRegionFilter_saveError)),
        );
      }
    }
  }

  static final RegExp _replyWhitespacePattern = RegExp(r'\s+');

  final MarkupTextEditingController _textController =
      MarkupTextEditingController();
  final ChatScrollController _scrollController = ChatScrollController();
  final _holidayWatcher = HolidayTriggerWatcher();
  final ChatBottomSnapGuard _bottomSnapGuard = ChatBottomSnapGuard();
  final FocusNode _textFieldFocusNode = FocusNode();
  final FocusNode _screenFocusNode = FocusNode();
  bool _keyboardNavigationActive = true;
  bool _ignoreNextTextFieldFocus = false;
  String _lastTextFieldText = '';
  ChannelMessage? _replyingToMessage;
  /// Whether the reply goes out under the quoted message's region rather
  /// than the channel's own: off until the chip in the reply banner, shown
  /// for a message with a known region, is tapped.
  bool _useReplyRegion = false;
  String? _plainReplyComposerPrefix;
  List<Contact> _mentionSuggestions = const [];
  _ComposerEncoding? _composerEncodingMemo;
  final ReplyTargetIndex _replyTargets = ReplyTargetIndex();
  MentionQuery? _mentionQuery;
  final MentionSearchDebounce _mentionSearchDebounce = MentionSearchDebounce();
  final CommunityStore _communityStore = CommunityStore();
  final CommunityPskIndex _communityIndex = CommunityPskIndex();
  final Map<Object, GlobalKey> _messageKeys = {};
  Map<String, GlobalKey> _groupMessageKeys = const {};
  Map<Key, int> _transcriptIndexByKey = const {};
  _TranscriptOrder? _transcriptOrder;
  final _filteredRowsMemo =
      LastValueMemo<
        (_TranscriptOrder, String?, int, String),
        List<_ChannelChatRow>
      >();
  ReceivedImageStore? _watchedImageStore;
  int _imageStoreVersion = 0;
  ModalRoute<dynamic>? _route;
  final _routeActivity = ChatRouteActivity();
  final _messageContentCache =
      MessageContentCache<_ParsedChannelMessageContent>();

  /// Message ids whose MCOimg variant the user flipped away from the default
  /// (the default is "show pack original" when the mod setting is enabled,
  /// otherwise "show received LoRa version").
  final Set<String> _mcoVariantOverridden = {};

  /// Messages the user asked to see as typed, markup markers and all. Session
  /// only: leaving the channel restores the formatted view.
  final Set<String> _rawMarkupMessageIds = {};
  final _messageSelection = ChannelMessageSelection();

  /// Blocked bodies the user tapped to read. Display only — a revealed body is
  /// still never parsed — and forgotten whenever the block list changes, so a
  /// re-blocked sender starts hidden again.
  final Set<String> _revealedBlockedMessages = {};

  /// Effective "render the received LoRa version" flag for a message,
  /// combining the mod setting default with the per-message override.
  bool _mcoForceLora(String messageId, bool showReplacements) {
    final defaultLora = !showReplacements;
    final overridden = _mcoVariantOverridden.contains(messageId);
    return defaultLora != overridden;
  }

  bool _isLoadingOlder = false;
  ChannelMessage? _oldestWithoutEarlierHistory;
  final ImageIdAllocator _imageIds = ImageIdAllocator();
  int _imageSendSent = 0;
  int _imageSendTotal = 0;
  Region region = '';
  String? _highlightedMessageId;
  int _highlightSequence = 0;
  int _messageScrollGeneration = 0;
  final List<String> _replyReturnMessageIds = [];
  bool _replyReturnNavigationInProgress = false;

  MeshCoreConnector? _connector;
  StreamSubscription<void>? _mcmpSigningFailedSubscription;
  DateTime? _lastChannelSendAt;
  // True while a send is awaiting outgoing translation, so a second tap
  // can't send the same text again.
  bool _isSendingText = false;
  String? _lastChannelSentText;
  /// Suppresses the one snap-to-bottom that follows the next list rebuild.
  ///
  /// Blocking, unblocking or revealing a body changes bubble heights, and the
  /// snap would drag the reader to the newest message instead of leaving them
  /// where they were reading.
  bool _channelSkipNextBottomSnap = false;
  String? _unreadDividerMessageId;

  String? _cachedFormatLocale;
  late DateFormat _hmFormat;
  late DateFormat _hmsFormat;
  late DateFormat _mdFormat;

  bool _ipfsUploading = false;

  String get _composerDraftKey =>
      ComposerDraftCache.channelKey(widget.channel.index);

  @override
  void initState() {
    super.initState();
    if (widget.previewMessages != null) return;
    _restoreComposerDraft();
    _textController.addListener(_onTextFieldTextChange);
    _textController.addListener(_updateMentionSuggestions);
    _textFieldFocusNode.addListener(_onTextFieldFocusChange);
    _textFieldFocusNode.addListener(_updateMentionSuggestions);
    if (PlatformInfo.isDesktop) {
      HardwareKeyboard.instance.addHandler(_handleDesktopKeyEvent);
    }
    _scrollController.onScrollNearTop = _loadOlderMessages;
    _scrollController.showJumpToBottom.addListener(_clearDividerAtBottom);
    BlockedSenders.instance.addListener(_handleBlockedSendersChanged);
    region = context.read<MeshCoreConnector>().getChannelRegion(
      widget.channel.index,
    );
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final connector = context.read<MeshCoreConnector>();
      final settings = context.read<AppSettingsService>().settings;
      final idx = widget.channel.index;
      final unread = widget.initialUnreadCount;
      final messages = connector.getChannelMessages(widget.channel);
      final initialMessageId = widget.initialMessageId;
      _loadCommunities();
      ChannelMessage? anchor;
      if (unread > 0) {
        anchor = _findOldestUnreadChannelAnchor(messages, unread);
      }
      setState(() {
        if (anchor != null) _unreadDividerMessageId = anchor.messageId;
      });
      _connector = connector;
      _routeActivity.attach(
        register: (isCurrent) => connector.trackChannelChatRoute(idx, isCurrent),
        activate: () => connector.setActiveChannel(idx),
      );
      _mcmpSigningFailedSubscription = connector.mcmpSigningFailures.listen(
        (_) => _showMcmpSigningFailed(),
      );
      if (PlatformInfo.isDesktop && !connector.isOfflineMode) {
        _ignoreNextTextFieldFocus = true;
        _textFieldFocusNode.requestFocus();
        _keyboardNavigationActive = true;
      }
      if (initialMessageId != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          _scrollToMessage(
            initialMessageId,
            highlightOnSuccess: true,
            animate: false,
            stabilize: true,
          );
        });
      } else if (anchor != null && settings.jumpToOldestUnread) {
        _channelSkipNextBottomSnap = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          _scrollController.jumpToEstimatedOffset(
            unreadCount: unread,
            totalMessages: messages.length,
            onJumped: () {
              if (!mounted) return;
              _scrollToMessage(anchor!.messageId, quiet: true);
            },
          );
        });
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.previewMessages != null) return;
    final route = ModalRoute.of(context);
    _routeActivity.updateRoute(route);
    if (!identical(route, _route)) {
      _route?.secondaryAnimation?.removeStatusListener(_onCoveringRouteStatus);
      _route = route;
      route?.secondaryAnimation?.addStatusListener(_onCoveringRouteStatus);
    }
  }

  /// Reloads communities when a route pushed on top of this one is popped,
  /// so a community joined or created elsewhere gets its badge and type here.
  void _onCoveringRouteStatus(AnimationStatus status) {
    if (status == AnimationStatus.dismissed && mounted) {
      _loadCommunities();
    }
  }

  /// Loads the community list; also re-run whenever a covering route pops
  /// (see [_onCoveringRouteStatus]).
  Future<void> _loadCommunities() async {
    final connector = context.read<MeshCoreConnector>();
    _communityStore.setPublicKeyHex = connector.storageKeyHex;
    final communities = await _communityStore.loadCommunities();
    if (mounted) {
      setState(() {
        _communityIndex.initialize(communities);
      });
    }
  }

  ChannelMessage? _findOldestUnreadChannelAnchor(
    List<ChannelMessage> messages,
    int unreadCount,
  ) {
    if (unreadCount <= 0 || messages.isEmpty) return null;
    var n = 0;
    ChannelMessage? oldest;
    for (final m in messages.reversed) {
      if (m.isOutgoing) continue;
      n++;
      oldest = m;
      if (n >= unreadCount) break;
    }
    return oldest;
  }

  void _clearDividerAtBottom() {
    if (!_scrollController.showJumpToBottom.value &&
        _unreadDividerMessageId != null) {
      setState(() => _unreadDividerMessageId = null);
    }
  }

  void _onTextFieldFocusChange() {
    if (!_textFieldFocusNode.hasFocus) {
      _keyboardNavigationActive = true;
      _ignoreNextTextFieldFocus = false;
      return;
    }
    if (_ignoreNextTextFieldFocus) {
      _ignoreNextTextFieldFocus = false;
    } else {
      _keyboardNavigationActive = false;
    }
  }

  /// Keeps the mention picker in sync with the caret. Runs on every text and
  /// selection change, so it also closes the picker when the caret leaves the
  /// half-typed name.
  void _updateMentionSuggestions() {
    if (!mounted) return;
    final query = _textFieldFocusNode.hasFocus
        ? MentionAutocomplete.queryAt(_textController.value)
        : null;
    // Remember where the mention sits before anything else: one more typed
    // letter moves its end, the picker replaces exactly that range, and the
    // list it belongs to may still be a moment behind.
    _mentionQuery = query;
    if (query == null) {
      _mentionSearchDebounce.cancel();
      if (_mentionSuggestions.isNotEmpty) {
        setState(() => _mentionSuggestions = const []);
      }
      return;
    }
    _mentionSearchDebounce.schedule(
      query,
      () => _searchMentionSuggestions(query.filter),
    );
  }

  void _searchMentionSuggestions(String filter) {
    if (!mounted) return;
    final connector = context.read<MeshCoreConnector>();
    final suggestions = MentionAutocomplete.suggestionsFor(
      // Not just the node's contacts: the app's own discovery cache holds
      // nodes heard advertising that were never added to the radio, and those
      // are worth addressing too.
      connector.allContacts,
      filter,
      excludeKeyHex: connector.selfPublicKeyHex,
    );
    if (_sameContacts(suggestions, _mentionSuggestions)) return;
    setState(() => _mentionSuggestions = suggestions);
  }

  bool _sameContacts(List<Contact> a, List<Contact> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i].publicKeyHex != b[i].publicKeyHex) return false;
    }
    return true;
  }

  /// Uses the remembered range rather than re-reading the caret: by the time a
  /// row is picked the composer may already have lost focus, and with it the
  /// selection this would be derived from.
  void _applyMentionSuggestion(Contact contact) {
    final query = _mentionQuery;
    final value = _textController.value;
    if (query == null || query.end > value.text.length) return;
    _mentionQuery = null;
    _textController.value = MentionAutocomplete.apply(
      value,
      query,
      contact.name,
    );
    _textFieldFocusNode.requestFocus();
  }

  void _onTextFieldTextChange() {
    final text = _textController.text;
    if (text == _lastTextFieldText) return;
    _lastTextFieldText = text;
    // Touching the mention or rewriting the quote line drops the reply;
    // trimming the quote from its end keeps it.
    if (_plainReplyComposerPrefix != null && _composerReply(text) == null) {
      setState(() {
        _plainReplyComposerPrefix = null;
        _replyingToMessage = null;
        _useReplyRegion = false;
      });
    }
    ComposerDraftCache.write(_composerDraftKey, _composerBodyText(text));
    if (_textFieldFocusNode.hasFocus) {
      _keyboardNavigationActive = false;
    }
  }

  void _restoreComposerDraft() {
    final draft = ComposerDraftCache.read(_composerDraftKey);
    if (draft == null) return;
    _textController.value = TextEditingValue(
      text: draft,
      selection: TextSelection.collapsed(offset: draft.length),
    );
    _lastTextFieldText = draft;
  }

  Future<void> _loadOlderMessages() async {
    if (_isLoadingOlder) return;
    setState(() => _isLoadingOlder = true);

    final connector = context.read<MeshCoreConnector>();
    final oldest = connector.getLoadedChannelMessages(widget.channel).firstOrNull;
    try {
      final older = await connector.loadOlderChannelMessages(
        widget.channel.index,
      );
      if (mounted) {
        _oldestWithoutEarlierHistory = older.isEmpty ? oldest : null;
      }
    } finally {
      if (mounted) setState(() => _isLoadingOlder = false);
    }
  }

  @override
  void dispose() {
    _holidayWatcher.dispose();
    _route?.secondaryAnimation?.removeStatusListener(_onCoveringRouteStatus);
    _watchedImageStore?.removeListener(_onImageStoreChanged);
    _routeActivity.dispose();
    _mcmpSigningFailedSubscription?.cancel();
    if (PlatformInfo.isDesktop) {
      HardwareKeyboard.instance.removeHandler(_handleDesktopKeyEvent);
    }
    _scrollController.showJumpToBottom.removeListener(_clearDividerAtBottom);
    BlockedSenders.instance.removeListener(_handleBlockedSendersChanged);
    _textController.removeListener(_onTextFieldTextChange);
    _textController.removeListener(_updateMentionSuggestions);
    _textFieldFocusNode.removeListener(_onTextFieldFocusChange);
    _textFieldFocusNode.removeListener(_updateMentionSuggestions);
    _mentionSearchDebounce.cancel();
    _screenFocusNode.dispose();
    _textFieldFocusNode.dispose();
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _showMcmpSigningFailed() {
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.chat_mcmpSigningFailed),
      backgroundColor: Theme.of(context).colorScheme.error,
    );
  }

  void _setReplyingTo(ChannelMessage message) {
    if (!ensureRadioConnected(context)) return;
    final connector = context.read<MeshCoreConnector>();
    final settings = context.read<AppSettingsService>().settings;
    final draft = _composerBodyText(_textController.text);
    final showPlainReplyInComposer =
        settings.exactQuote &&
        !connector.channelReplyCarriesContainerAnchor(
          widget.channel.index,
          draft.isEmpty ? 'x' : draft,
        );
    final prefix = showPlainReplyInComposer
        ? _formatReply(
            senderName: message.senderName,
            text: '',
            quotedText: message.text,
            quotedMessageId: message.messageId,
          )
        : null;

    setState(() {
      _channelSkipNextBottomSnap = true;
      _replyingToMessage = message;
      // Off until the chip in the reply banner is tapped (Denis, 2026-10-12).
      _useReplyRegion = false;
      _plainReplyComposerPrefix = prefix;
    });
    // Replying means typing next: open the keyboard on the composer.
    _textFieldFocusNode.requestFocus();
    if (prefix != null) {
      final value = '$prefix$draft';
      _textController.value = TextEditingValue(
        text: value,
        selection: TextSelection.collapsed(offset: value.length),
      );
    } else if (_textController.text != draft) {
      _textController.value = TextEditingValue(
        text: draft,
        selection: TextSelection.collapsed(offset: draft.length),
      );
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _textFieldFocusNode.requestFocus();
      unawaited(SystemChannels.textInput.invokeMethod<void>('TextInput.show'));
    });
  }

  void _cancelReply() {
    final draft = _composerBodyText(_textController.text);
    setState(() {
      _replyingToMessage = null;
      _useReplyRegion = false;
      _plainReplyComposerPrefix = null;
    });
    if (_textController.text != draft) {
      _textController.value = TextEditingValue(
        text: draft,
        selection: TextSelection.collapsed(offset: draft.length),
      );
    }
  }

  /// The reply the composer's [text] still carries; see
  /// [ExactQuoteHelper.composerReply].
  ComposerReply? _composerReply(String text) {
    final prefix = _plainReplyComposerPrefix;
    final replyingTo = _replyingToMessage;
    if (prefix == null || replyingTo == null) return null;
    return ExactQuoteHelper.composerReply(
      text: text,
      prefix: prefix,
      senderName: replyingTo.senderName,
      quotedText: replyingTo.text,
    );
  }

  String _composerBodyText(String text) {
    final reply = _composerReply(text);
    return reply == null ? text : text.substring(reply.prefix.length);
  }

  String _composerWireText(String text) {
    final reply = _composerReply(text);
    if (reply == null) return _applyReplyMention(text);
    return '${reply.wirePrefix}${text.substring(reply.prefix.length)}';
  }

  void _highlightMessage(String messageId) {
    final sequence = ++_highlightSequence;
    if (mounted) {
      setState(() {
        _highlightedMessageId = messageId;
      });
    }

    unawaited(
      Future<void>.delayed(const Duration(milliseconds: 1000)).then((_) {
        if (!mounted || _highlightSequence != sequence) return;
        setState(() {
          if (_highlightedMessageId == messageId) {
            _highlightedMessageId = null;
          }
        });
      }),
    );
  }

  String _normalizeReplyLookupText(String text) {
    return text.trim().replaceAll(_replyWhitespacePattern, ' ').toLowerCase();
  }

  String? _findReplyFallbackMessageId(
    List<ChannelMessage> messages,
    ChannelMessage reply,
  ) {
    final senderName = reply.replyToSenderName?.trim();
    final replyText = reply.replyToText;
    if (senderName == null || senderName.isEmpty || replyText == null) {
      return null;
    }

    final normalizedQuotedText = _normalizeReplyLookupText(replyText);
    if (normalizedQuotedText.isEmpty) {
      return null;
    }

    for (int i = messages.length - 1; i >= 0; i--) {
      final candidate = messages[i];
      if (candidate.senderName.trim() != senderName) continue;

      final normalizedCandidateText = _normalizeReplyLookupText(candidate.text);
      if (normalizedCandidateText.isEmpty) continue;

      if (normalizedCandidateText.contains(normalizedQuotedText) ||
          normalizedQuotedText.contains(normalizedCandidateText)) {
        return candidate.messageId;
      }
    }

    return null;
  }

  GlobalKey? _messageKeyFor(String messageId) =>
      _groupMessageKeys[messageId] ?? _messageKeys[messageId];

  BuildContext? _tryGetMessageContext(String messageId) =>
      _messageKeyFor(messageId)?.currentContext;

  bool _showBookmarkedOnly = false;

  List<ChannelMessage> _messagesForDisplay(MeshCoreConnector connector) {
    final rows = _allMessagesForDisplay(connector);
    return !_showBookmarkedOnly ? rows : rows.where((message) => connector.isMessageBookmarked(
      BookmarkSourceType.channel, widget.channel.storageId ?? 'slot:${widget.channel.index}', message.messageId,
    )).toList();
  }

  List<ChannelMessage> _allMessagesForDisplay(MeshCoreConnector connector) {
    return _regionFilterTimeline.resolve(
      connector.getChannelMessageTimeline(widget.channel),
      connector.getChannelHiddenRegions(widget.channel.index),
    );
  }

  _ParsedChannelMessageContent _parsedMessageContent({
    required String cacheKey,
    required String text,
  }) {
    return _messageContentCache.resolve(
      key: cacheKey,
      text: text,
      build: () => _ParsedChannelMessageContent.parse(text),
    );
  }

  Future<BuildContext?> _materializeMessageContext(String messageId) async {
    final connector = context.read<MeshCoreConnector>();
    var emptyOlderLoads = 0;
    var loadedTargetRetries = 0;

    while (mounted) {
      final targetContext = _tryGetMessageContext(messageId);
      if (targetContext != null && targetContext.mounted) {
        return targetContext;
      }

      final messages = _messagesForDisplay(connector);
      final targetIndex = messages.indexWhere(
        (message) => message.messageId == messageId,
      );
      if (targetIndex >= 0) {
        if (_scrollController.hasClients) {
          final rowIndex = _transcriptIndexByKey[_messageKeyFor(messageId)];
          final rowCount = _transcriptIndexByKey.length;
          final fraction = rowIndex != null
              ? (rowCount > 1 ? rowIndex / (rowCount - 1) : 0.0)
              : (messages.length > 1
                    ? (messages.length - 1 - targetIndex) /
                          (messages.length - 1)
                    : 0.0);
          final targetOffset =
              _scrollController.position.maxScrollExtent * fraction;
          final materializedContext = await _probeMessageContextAroundOffset(
            messageId,
            targetOffset,
          );
          if (materializedContext != null && materializedContext.mounted) {
            return materializedContext;
          }
        }
        if (loadedTargetRetries < 2) {
          loadedTargetRetries++;
          await Future<void>.delayed(const Duration(milliseconds: 150));
          await WidgetsBinding.instance.endOfFrame;
          continue;
        }
        // The message is already loaded, so loading older history cannot make
        // it materialize.
        return null;
      }
      loadedTargetRetries = 0;
      final olderMessages = await connector.loadOlderChannelMessages(
        widget.channel.index,
      );
      if (olderMessages.isEmpty) {
        if (emptyOlderLoads < 5) {
          emptyOlderLoads++;
          await Future<void>.delayed(const Duration(milliseconds: 150));
          await WidgetsBinding.instance.endOfFrame;
          continue;
        }
        return null;
      }
      emptyOlderLoads = 0;
      await WidgetsBinding.instance.endOfFrame;
    }

    return null;
  }

  // Keep in sync with ChatScreen._probeMessageContextAroundOffset.
  Future<BuildContext?> _probeMessageContextAroundOffset(
    String messageId,
    double estimatedOffset,
  ) async {
    if (!_scrollController.hasClients) return null;
    final position = _scrollController.position;
    final viewport = position.viewportDimension;
    final offsetsInViewports = <double>[
      0,
      -0.75,
      0.75,
      -1.5,
      1.5,
      -2.5,
      2.5,
      -4,
      4,
    ];
    for (final multiplier in offsetsInViewports) {
      if (!mounted || !_scrollController.hasClients) return null;
      final maxExtent = _scrollController.position.maxScrollExtent;
      final offset = (estimatedOffset + viewport * multiplier).clamp(
        0.0,
        maxExtent,
      );
      _scrollController.jumpTo(offset);
      await WidgetsBinding.instance.endOfFrame;
      final context = _tryGetMessageContext(messageId);
      if (context != null && context.mounted) return context;
    }
    return null;
  }

  Future<String?> _resolveReplyTargetMessageId(ChannelMessage reply) async {
    final connector = context.read<MeshCoreConnector>();

    while (mounted) {
      final messages = connector.getChannelMessages(widget.channel);
      final directMessageId = reply.replyToMessageId;
      if (directMessageId != null &&
          messages.any((message) => message.messageId == directMessageId)) {
        return directMessageId;
      }

      final fallbackMessageId = _findReplyFallbackMessageId(messages, reply);
      if (fallbackMessageId != null) {
        return fallbackMessageId;
      }

      final olderMessages = await connector.loadOlderChannelMessages(
        widget.channel.index,
      );
      if (olderMessages.isEmpty) {
        return null;
      }
      await WidgetsBinding.instance.endOfFrame;
    }

    return null;
  }

  Future<bool> _scrollToMessage(
    String messageId, {
    bool highlightOnSuccess = false,
    bool quiet = false,
    bool animate = true,
    bool stabilize = false,
  }) async {
    final scrollGeneration = ++_messageScrollGeneration;
    final messenger = ScaffoldMessenger.of(context);
    final originalMessageNotFoundText =
        context.l10n.chat_originalMessageNotFound;
    final targetContext = await _materializeMessageContext(messageId);

    if (!mounted || scrollGeneration != _messageScrollGeneration) return false;

    if (targetContext == null) {
      if (quiet) return false;
      messenger.showSnackBar(
        SnackBar(
          content: GestureDetector(
            onTap: messenger.hideCurrentSnackBar,
            child: Text(originalMessageNotFoundText),
          ),
          duration: const Duration(seconds: 2),
          dismissDirection: DismissDirection.down,
          clipBehavior: Clip.hardEdge,
        ),
      );
      return false;
    }

    if (!targetContext.mounted) {
      return false;
    }

    await _ensureMessageVisible(
      messageId,
      initialContext: targetContext,
      animate: animate,
      stabilize: stabilize,
      scrollGeneration: scrollGeneration,
      onInitialPositioned: highlightOnSuccess
          ? () => _highlightMessage(messageId)
          : null,
    );
    return true;
  }

  Future<void> _showMessageSearch() {
    return MessageSearchSheet.show(
      context,
      scope: MessageSearchScope.channels,
      channelFilter: widget.channel,
      onOpenResult: (result) async {
        if (!mounted || result.type != MessageSearchEntryType.channel) return;
        Navigator.of(context).pop();
        await WidgetsBinding.instance.endOfFrame;
        if (!mounted) return;
        await _scrollToMessage(
          result.messageId,
          highlightOnSuccess: true,
          animate: false,
          stabilize: true,
        );
      },
    );
  }

  // Keep in sync with ChatScreen._ensureMessageVisible.
  Future<void> _ensureMessageVisible(
    String messageId, {
    required BuildContext initialContext,
    required bool animate,
    required bool stabilize,
    required int scrollGeneration,
    VoidCallback? onInitialPositioned,
  }) async {
    await Scrollable.ensureVisible(
      initialContext,
      duration: animate ? const Duration(milliseconds: 300) : Duration.zero,
      curve: Curves.easeInOut,
      alignment: 0.3,
    );
    await WidgetsBinding.instance.endOfFrame;
    onInitialPositioned?.call();
    if (!stabilize) return;

    const checks = [
      Duration(milliseconds: 100),
      Duration(milliseconds: 250),
      Duration(milliseconds: 500),
      Duration(milliseconds: 1000),
    ];
    for (final delay in checks) {
      await Future<void>.delayed(delay);
      if (!mounted || scrollGeneration != _messageScrollGeneration) return;
      await WidgetsBinding.instance.endOfFrame;
      if (scrollGeneration != _messageScrollGeneration) return;
      var context = _tryGetMessageContext(messageId);
      if (context == null || !context.mounted) {
        context = await _materializeMessageContext(messageId);
      }
      if (context == null ||
          !context.mounted ||
          !mounted ||
          scrollGeneration != _messageScrollGeneration) {
        return;
      }
      await Scrollable.ensureVisible(
        context,
        duration: Duration.zero,
        alignment: 0.3,
      );
      await WidgetsBinding.instance.endOfFrame;
    }
  }

  void _cancelMessageScrollStabilization() {
    _messageScrollGeneration++;
  }

  Future<void> _scrollToReplyTarget(ChannelMessage reply) async {
    final messenger = ScaffoldMessenger.of(context);
    final originalMessageNotFoundText =
        context.l10n.chat_originalMessageNotFound;
    final resolvedMessageId = await _resolveReplyTargetMessageId(reply);

    if (!mounted) return;

    if (resolvedMessageId == null) {
      messenger.showSnackBar(
        SnackBar(
          content: GestureDetector(
            onTap: messenger.hideCurrentSnackBar,
            child: Text(originalMessageNotFoundText),
          ),
          duration: const Duration(seconds: 2),
          dismissDirection: DismissDirection.down,
          clipBehavior: Clip.hardEdge,
        ),
      );
      return;
    }

    final didScroll = await _scrollToMessage(
      resolvedMessageId,
      highlightOnSuccess: true,
    );
    if (!mounted || !didScroll || resolvedMessageId == reply.messageId) return;

    // Each quoted-message jump adds its source to the return path. This lets
    // the user follow a chain of nested replies and walk back through it.
    _replyReturnMessageIds.add(reply.messageId);
    _screenFocusNode.requestFocus();
  }

  Future<bool> _returnFromReplyNavigation() async {
    if (_replyReturnMessageIds.isEmpty) return false;
    if (_replyReturnNavigationInProgress) return true;
    _replyReturnNavigationInProgress = true;
    try {
      while (_replyReturnMessageIds.isNotEmpty) {
        final returnMessageId = _replyReturnMessageIds.removeLast();
        final didReturn = await _scrollToMessage(
          returnMessageId,
          highlightOnSuccess: true,
        );
        if (didReturn || !mounted) return didReturn;
      }
      return false;
    } finally {
      _replyReturnNavigationInProgress = false;
    }
  }

  Future<void> _handleJumpToBottom() async {
    if (await _returnFromReplyNavigation() || !mounted) return;
    _cancelMessageScrollStabilization();
    _scrollController.jumpToBottom();
  }

  Future<void> _editChannelRoute() async {
    final connector = context.read<MeshCoreConnector>();
    await ChannelRoutingSheet.show(context, channel: widget.channel,
      contacts: connector.allContacts,
      defaultHashWidth: connector.pathHashByteWidth);
    if (mounted) setState(() {});
  }

  void _editChannelSenderName(MeshCoreConnector connector) {
    unawaited(
      showChannelSenderNameDialog(
        context,
        currentName: connector.channelSenderName(widget.channel.index),
        nodeName: connector.selfName,
        onSave: (name) => unawaited(
          connector.setChannelSenderName(widget.channel.index, name),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final samples = widget.previewMessages;
    if (samples != null) {
      final connector = context.read<MeshCoreConnector>();
      final settings = context.watch<AppSettingsService>();
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final message in samples)
            _buildMessageBubble(message, 1, connector, settings, false),
        ],
      );
    }
    final connector = context.read<MeshCoreConnector>();
    final nodeKey = context.select<MeshCoreConnector, String>(
      (connector) => connector.selfPublicKeyHex,
    );
    final selecting = _messageSelection.isActive(connector, nodeKey);
    return PopScope(
      canPop: !selecting,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && selecting && !_messageSelection.busy) {
          setState(_messageSelection.clear);
        }
      },
      child: _buildChat(context, selecting: selecting),
    );
  }

  Widget _buildChat(BuildContext context, {required bool selecting}) {
    final channelRoutingEnabled = context.select<AppSettingsService, bool>(
      (service) => service.settings.channelRoutingEnabled,
    );
    final selectionBar = selecting
        ? PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: Consumer<MeshCoreConnector>(
              builder: (context, connector, _) =>
                  _buildMessageSelectionBar(context, connector),
            ),
          )
        : null;
    return Focus(
      focusNode: _screenFocusNode,
      autofocus: PlatformInfo.isDesktop,
      child: Scaffold(
        appBar: selectionBar ?? AppBar(
          title: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => openRegionSelectDialog(widget.channel),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(children: [
                  Flexible(child:
                Text(
                  widget.channel.name.isEmpty
                      ? context.l10n.channels_channelIndex(
                          widget.channel.index,
                        )
                      : widget.channel.name,
                  // Two lines sit under the name, so it gives up a little
                  // height, as the direct chat's does over its region line.
                  style: const TextStyle(fontSize: 15),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                  ),
                  if (channelRoutingEnabled) ...[
                  const SizedBox(width: 8),
                  ConstrainedBox(constraints: const BoxConstraints(maxWidth: 140),
                    child: Transform.translate(offset: const Offset(-2, 1),
                      child: ChannelRouteControl(channel: widget.channel,
                        onEdit: () => unawaited(_editChannelRoute())))),
                  ],
                ]),
                Consumer<MeshCoreConnector>(
                  builder: (context, connector, _) {
                    final radioDefault = connector.defaultRegionScopeLabel;
                    final regionHeader = region.isNotEmpty
                        ? context.l10n.channels_regionSetTo(region)
                        : connector.isChannelExplicitlyUnscoped(
                                widget.channel.index,
                              ) &&
                              connector.supportsExplicitUnscopedFlood
                        ? context.l10n.settings_regionNoRegion
                        : radioDefault != null &&
                              connector.channelUsesRadioDefaultScope(
                                widget.channel.index,
                              )
                        ? context.l10n.channels_regionSetTo(radioDefault)
                        : context.l10n.channels_regionNotSet;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ChannelRegionFilterLine(
                          regionHeader: regionHeader,
                          knownRegions: RegionStore().loadRegions(),
                          hidden: connector.getChannelHiddenRegions(widget.channel.index),
                          onConfigure: () => _configureRegionFilter(connector),
                        ),
                        // The sender name of the channel, tappable on its
                        // own text; the rest of the header keeps the region.
                        ChannelSenderNameLine(
                          name: connector.channelSenderNameInEffect(
                            widget.channel.index,
                          ),
                          lock: connector.channelSenderNameLock(
                            widget.channel.index,
                          ),
                          onEdit: () => _editChannelSenderName(connector),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          centerTitle: false,
          bottom: const SyncProgressAppBarBottom(),
          actions: [
            Consumer<AppSettingsService>(
              builder: (context, settings, _) {
                // Mod setting: the bell can leave the app bar altogether.
                if (settings.settings.hideChannelMuteButton) {
                  return const SizedBox.shrink();
                }
                final muteKey = widget.channel.muteKey;
                final mode = settings.getChannelNotificationMode(muteKey);
                return IconButton(
                  tooltip: context.l10n.channels_notificationModeTooltip(
                    channelNotificationModeLabel(context, mode),
                  ),
                  icon: Icon(channelNotificationModeIcon(mode)),
                  onPressed: () => showChannelNotificationModeSheet(context, muteKey),
                );
              },
            ),
            const QuickActionsHeaderButton(header: QuickActionsHeader.channel),
            const RadioStatsIconButton(),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) {
                switch (value) {
                  case 'gameNotices':
                    final settings = context.read<AppSettingsService>();
                    final id = widget.channel.storageId;
                    if (id != null) {
                      unawaited(settings.setChannelGameNotices(id, !settings.gameNoticesVisible(id)));
                    }
                  case 'regionFilter':
                    unawaited(_configureRegionFilter(context.read<MeshCoreConnector>()));
                  case 'showBookmarks':
                    setState(() => _showBookmarkedOnly = !_showBookmarkedOnly);
                  case 'searchMessages':
                    unawaited(_showMessageSearch());
                  case 'background':
                    unawaited(showChatBackgroundSheet(
                      context,
                      ChatBackgroundService.channelKey(widget.channel),
                    ));
                  case 'channelRoute':
                    unawaited(_editChannelRoute());
                  case 'compression':
                    unawaited(ChatCompressionMenu.channel(context.read<MeshCoreConnector>(), widget.channel.index).open(context));
                  case 'editChannel':
                    final connector = context.read<MeshCoreConnector>();
                    showChannelEditSheet(context, connector, widget.channel);
                  case 'shareChannel': // channel-qr-share
                    final channel = widget.channel;
                    final shareConnector = context.read<MeshCoreConnector>();
                    unawaited(
                      ChannelShareScreen.open(
                        context,
                        channel: channel,
                        displayName: channel.name.isEmpty
                            ? shareConnector.channelDisplayName(channel.index)
                            : channel.name,
                        initialRegion: shareConnector.getChannelRegion(
                          channel.index,
                        ),
                      ),
                    );
                  case 'toggleMessageFilter':
                    final filter = context
                        .read<MeshCoreConnector>()
                        .messageFilterService;
                    final channelId = widget.channel.storageId;
                    if (filter != null &&
                        filter.settings.enabled &&
                        channelId != null) {
                      unawaited(
                        toggleChannelMessageFilter(context, filter, channelId),
                      );
                    }
                  case 'filteredMessages':
                    unawaited(
                      showFilteredChannelMessages(context, widget.channel),
                    );
                  case 'blockedSenders':
                    unawaited(BlockedSendersSheet.show(context));
                  case 'clearChat':
                    _confirmClearChat();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'regionFilter',
                  child: PopupMenuRow(
                    icon: Icons.filter_alt_outlined,
                    text: context.l10n.channelRegionFilter_menu,
                  ),
                ),
                PopupMenuItem(value: 'showBookmarks', child: PopupMenuRow(
                  icon: _showBookmarkedOnly ? Icons.bookmark : Icons.bookmark_border,
                  text: context.l10n.chat_showBookmarks,
                )),
                PopupMenuItem(
                  value: 'searchMessages',
                  child: PopupMenuRow(
                    icon: Icons.search,
                    text: context.l10n.chat_searchMessages,
                  ),
                ),
                PopupMenuItem(
                  value: 'compression',
                  child: PopupMenuRow(icon: Icons.compress,
                    text: ChatCompressionMenu.channel(context.read<MeshCoreConnector>(), widget.channel.index).label(context)),
                ),
                if (!context.read<MeshCoreConnector>().isOfflineMode)
                  PopupMenuItem(
                    value: 'editChannel',
                    child: PopupMenuRow(
                      icon: Icons.edit_outlined,
                      text: context.l10n.channels_editChannel,
                    ),
                  ),
                if (channelRoutingEnabled && widget.channel.storageId != null)
                  PopupMenuItem(key: const ValueKey('channel-route-menu-open'),
                    value: 'channelRoute',
                    child: PopupMenuRow(icon: Icons.route,
                      text: context.l10n.channels_setRoute)),
                if (widget.channel.storageId != null)
                  PopupMenuItem(value: 'gameNotices', child: PopupMenuRow(
                    icon: context.read<AppSettingsService>().gameNoticesVisible(widget.channel.storageId)
                        ? Icons.check_box : Icons.check_box_outline_blank,
                    text: context.l10n.channels_gameNotices,
                  )),
                if (ChatBackgroundService.channelKey(widget.channel).isNotEmpty &&
                    context.read<ChatBackgroundService?>() != null)
                  PopupMenuItem(
                    value: 'background',
                    child: PopupMenuRow(
                      icon: Icons.wallpaper,
                      text: context.l10n.chatBackground_title,
                    ),
                  ),
                // channel-qr-share: fork-only, see helpers/channel_qr_link.dart
                if (ChannelQrLink.enabled)
                  PopupMenuItem(
                    value: 'shareChannel',
                    child: PopupMenuRow(
                      icon: Icons.qr_code_2,
                      text: context.l10n.common_share,
                    ),
                  ),
                if (widget.channel.storageId != null &&
                    context.read<MeshCoreConnector>()
                        .messageFilterService?.settings.enabled == true)
                  CheckedPopupMenuItem(
                    value: 'toggleMessageFilter',
                    checked: context.read<MeshCoreConnector>()
                        .isChannelFilterEnabled(widget.channel),
                    child: Text(context.l10n.messageFilter_currentChannelToggle),
                  ),
                if (context.read<MeshCoreConnector>().isChannelFilterEnabled(
                  widget.channel,
                ))
                  PopupMenuItem(
                    value: 'filteredMessages',
                    child: PopupMenuRow(
                      icon: Icons.filter_alt_outlined,
                      text: context.l10n.messageFilter_displayTitle,
                    ),
                  ),
                // Not gated on offline mode: the block list is local data
                // and stays editable with no radio attached.
                if (BlockedSenders.instance.enabled) PopupMenuItem(
                  value: 'blockedSenders',
                  child: PopupMenuRow(
                    icon: Icons.block,
                    iconColor: Colors.red,
                    text: context.l10n.chat_blockedSenders,
                    textStyle: const TextStyle(color: Colors.red),
                  ),
                ),
                if (!context.read<MeshCoreConnector>().isOfflineMode)
                  PopupMenuItem(
                    value: 'clearChat',
                    child: PopupMenuRow(
                      icon: Icons.delete,
                      iconColor: Colors.red,
                      text: context.l10n.contact_clearChat,
                      textStyle: const TextStyle(color: Colors.red),
                    ),
                  ),
              ],
            ),
          ],
        ),
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              Expanded(
                child: Selector<
                  MeshCoreConnector,
                  ({
                    List<ChannelMessage> messages,
                    int pathHashByteWidth,
                    bool urlImagesEnabled,
                    bool filterEnabled,
                    bool hideFiltered,
                    int resendRevision,
                  })
                >(
                  selector: (context, connector) => (
                    messages: _messagesForDisplay(connector),
                    pathHashByteWidth: connector.pathHashByteWidth,
                    urlImagesEnabled: connector.isChannelUrlImagesEnabled(
                      widget.channel.index,
                    ),
                    filterEnabled: connector.isChannelFilterEnabled(widget.channel),
                    hideFiltered: connector.hidesFilteredChannelRows(widget.channel),
                    // The attempt badge's spinner follows the resend loop,
                    // which changes nothing in the message list itself.
                    resendRevision: Object.hash(connector.channelResendRevision, connector.bookmarkRevision),
                  ),
                  shouldRebuild: (previous, next) =>
                      !identical(previous.messages, next.messages) ||
                      previous.pathHashByteWidth != next.pathHashByteWidth ||
                      previous.urlImagesEnabled != next.urlImagesEnabled ||
                      previous.filterEnabled != next.filterEnabled ||
                      previous.hideFiltered != next.hideFiltered ||
                      previous.resendRevision != next.resendRevision,
                  builder: (context, timeline, child) {
                    final connector = context.read<MeshCoreConnector>();
                    final settingsService = context
                        .watch<AppSettingsService>();
                    final messages = timeline.messages;
                    final reversedRows = _transcriptRowsFor(
                      context,
                      messages,
                      groupFiltered:
                          timeline.filterEnabled && !timeline.hideFiltered,
                      connector: connector,
                    );
                    final newest = messages.lastOrNull;
                    final compacted = _showBookmarkedOnly || connector.getChannelHiddenRegions(widget.channel.index).isNotEmpty ||
                        timeline.hideFiltered ||
                        (timeline.filterEnabled &&
                            reversedRows.any((row) => row.filteredGroup != null));
                    final oldest = compacted
                        ? connector
                              .getLoadedChannelMessages(widget.channel)
                              .firstOrNull
                        : null;
                    final showOlderButton =
                        oldest != null &&
                        !identical(oldest, _oldestWithoutEarlierHistory) &&
                        !connector.isOfflineSharedMode;
                    final showOlderControl = _isLoadingOlder || showOlderButton;
                    _holidayWatcher.onNewest(
                      context,
                      id: newest?.messageId,
                      text:
                          timeline.filterEnabled && (newest?.isFiltered ?? false)
                          ? null
                          : newest?.text,
                      receivedAt: newest?.receivedAt,
                      messageContext: (id) =>
                          _scrollController.showJumpToBottom.value
                              ? null
                              : _tryGetMessageContext(id),
                    );

                    if (reversedRows.isEmpty && !showOlderControl) {
                      _messageKeys.clear();
                      _groupMessageKeys = const {};
                      _transcriptIndexByKey = const {};
                      return ChatBackdrop(
                        chatKey: ChatBackgroundService.channelKey(widget.channel),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                widget.channel.isPublicChannel
                                    ? Icons.public
                                    : Icons.tag,
                                size: 64,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                context.l10n.chat_noMessages,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                context.l10n.chat_sendMessageToStart,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    final itemCount =
                        reversedRows.length + (showOlderControl ? 1 : 0);

                    final rowKeys = _indexTranscriptRows(reversedRows);
                    final indexByKey = _transcriptIndexByKey;

                    // Auto-scroll to bottom if user is already at bottom
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (_bottomSnapGuard.isSuppressed) return;
                      if (_channelSkipNextBottomSnap) {
                        _channelSkipNextBottomSnap = false;
                        return;
                      }
                      _scrollController.followNewMessage(
                        reversedRows.isEmpty ? null : reversedRows.first.id,
                      );
                    });

                    return Stack(
                      children: [
                        Positioned.fill(
                          child: ChatBackgroundPaint(
                            chatKey: ChatBackgroundService.channelKey(widget.channel),
                          ),
                        ),
                        Listener(
                          onPointerDown: (_) =>
                              _cancelMessageScrollStabilization(),
                          onPointerSignal: (_) =>
                              _cancelMessageScrollStabilization(),
                          child: ChatZoomWrapper(
                            child: ListView.builder(
                                  reverse: true, // List grows from bottom up
                                  controller: _scrollController,
                                  padding: const EdgeInsets.all(8),
                                  itemCount: itemCount + 1,
                                  // Rows move by key: a new message shifts
                                  // every index, and each visible row would
                                  // otherwise take its neighbour's subtree.
                                  findChildIndexCallback: (key) {
                                    final i = indexByKey[key];
                                    return i == null ? null : i + 1;
                                  },
                                  itemBuilder: (context, index) {
                                    if (index == 0) {
                                      return JumpToBottomReservedSpacer(
                                        scrollController: _scrollController,
                                      );
                                    }
                                    final adjustedIndex = index - 1;

                                    // A page may contain only hidden rows or
                                    // collapse into one group. Keep paging
                                    // reachable with the raw history cursor.
                                    if (showOlderControl &&
                                        adjustedIndex == reversedRows.length) {
                                      if (!_isLoadingOlder) {
                                        return Center(
                                          child: TextButton(
                                            onPressed: _loadOlderMessages,
                                            child: Text(
                                              context.l10n.messageFilter_loadOlder,
                                            ),
                                          ),
                                        );
                                      }
                                      return const Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 16,
                                        ),
                                        child: Center(
                                          child: SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    final messageIndex = adjustedIndex;
                                    final row = reversedRows[messageIndex];
                                    final group = row.filteredGroup;
                                    final isUnreadAnchor =
                                        _unreadDividerMessageId != null &&
                                        (group?.last.messageId ?? row.id) ==
                                            _unreadDividerMessageId;
                                    return Container(
                                      key: rowKeys[messageIndex],
                                      child: Builder(
                                        builder: (context) {
                                          final textScale = context
                                              .select<
                                                ChatTextScaleService,
                                                double
                                              >((service) => service.scale);
                                          final message = row.message;
                                          final notice = row.notice;
                                          final game = notice == null ? null : context.read<ChessService>().game(notice.channelId, notice.gameId);
                                          final body = notice != null
                                              ? game == null ? const SizedBox.shrink() : ChessChannelNoticeTile(game: game, kind: notice.kind)
                                              : group != null
                                              ? FilteredChannelGroup(
                                                  messages: group,
                                                  channel: widget.channel,
                                                )
                                              : message != null
                                              ? _buildMessageBubble(
                                                  message,
                                                  textScale,
                                                  connector,
                                                  settingsService,
                                                  timeline.urlImagesEnabled,
                                                )
                                              : _buildImageBubble(
                                                  row.image!,
                                                  textScale,
                                                  settingsService,
                                                );
                                          final bubble = !selecting
                                              ? body
                                              : group == null &&
                                                    message != null &&
                                                    _canSelectMessage(connector, message)
                                              ? ChannelSelectionRow(
                                                  selected: _messageSelection.contains(message),
                                                  onTap: () => _toggleMessageSelection(connector, message),
                                                  child: body,
                                                )
                                              : IgnorePointer(child: body);
                                          // The list is reversed: the row
                                          // after this one is the older one.
                                          final startsDay =
                                              messageIndex ==
                                                  reversedRows.length - 1 ||
                                              !isSameChatDay(
                                                reversedRows[messageIndex + 1]
                                                    .receivedAt,
                                                row.receivedAt,
                                              );
                                          if (isUnreadAnchor || startsDay) {
                                            return Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                if (startsDay)
                                                  ChatDaySeparator(
                                                    day: row.receivedAt,
                                                  ),
                                                if (isUnreadAnchor)
                                                  const UnreadDivider(),
                                                bubble,
                                              ],
                                            );
                                          }
                                          return bubble;
                                        },
                                      ),
                                    );
                                  },
                                ),
                            ),
                          ),
                        JumpToBottomButton(
                          scrollController: _scrollController,
                          onJumpToBottom: () =>
                              unawaited(_handleJumpToBottom()),
                        ),
                      ],
                    );
                  },
                ),
              ),
              if (!selecting)
                Builder(
                  builder: (context) => _buildMessageComposer(context),
                ),
            ],
          ),
        ),
      ),
    );
  }

  bool _handleDesktopKeyEvent(KeyEvent event) {
    if (!PlatformInfo.isDesktop) {
      return false;
    }
    if (isEditableTextFocused()) {
      return false;
    }
    if (ModalRoute.of(context)?.isCurrent != true) {
      return false;
    }
    if ((PlatformInfo.isWindows || PlatformInfo.isLinux) &&
        event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.keyF &&
        HardwareKeyboard.instance.isControlPressed) {
      unawaited(_showMessageSearch());
      return true;
    }
    final isNavigationKeyDown = event is KeyDownEvent;
    final isScrollKeyEvent = event is KeyDownEvent || event is KeyRepeatEvent;
    if (!isNavigationKeyDown && !isScrollKeyEvent) {
      return false;
    }
    switch (event.logicalKey) {
      case LogicalKeyboardKey.escape:
        unawaited(_handleEscapeNavigation());
        return true;
      case LogicalKeyboardKey.arrowLeft:
        if (!isNavigationKeyDown || !_keyboardNavigationActive) return false;
        unawaited(_handleEscapeNavigation());
        return true;
      case LogicalKeyboardKey.pageUp:
        if (!isScrollKeyEvent) return false;
        return _scrollMessagesByPage(1);
      case LogicalKeyboardKey.pageDown:
        if (!isScrollKeyEvent) return false;
        return _scrollMessagesByPage(-1);
      case LogicalKeyboardKey.arrowUp:
        if (!isScrollKeyEvent || !_keyboardNavigationActive) return false;
        return _scrollMessagesByLine(1);
      case LogicalKeyboardKey.arrowDown:
        if (!isScrollKeyEvent || !_keyboardNavigationActive) return false;
        return _scrollMessagesByLine(-1);
    }
    return false;
  }

  bool _scrollMessagesByPage(int direction) {
    if (!_scrollController.hasClients) return false;
    _cancelMessageScrollStabilization();
    return _scrollController.scrollBy(
      _scrollController.position.viewportDimension * 0.85 * direction,
    );
  }

  bool _scrollMessagesByLine(int direction) {
    _cancelMessageScrollStabilization();
    return _scrollController.scrollBy(72.0 * direction);
  }

  void _markAsUnread(ChannelMessage message) {
    final connector = context.read<MeshCoreConnector>();
    final messages = connector.getChannelMessages(widget.channel);
    var count = 0;
    var found = false;
    for (final m in messages) {
      if (m.messageId == message.messageId) found = true;
      if (found && !m.isOutgoing) count++;
    }
    connector.setChannelUnreadCount(widget.channel.index, count);
  }

  Future<void> _handleEscapeNavigation() async {
    final connector = context.read<MeshCoreConnector>();
    if (_messageSelection.isActive(connector, connector.selfPublicKeyHex)) {
      if (!_messageSelection.busy) setState(_messageSelection.clear);
      return;
    }
    if (await _returnFromReplyNavigation() || !mounted) return;

    ChatKeyboardNavigationHistory.rememberChannel(widget.channel);
    final navigator = Navigator.of(context);
    final didPop = await navigator.maybePop();
    if (!mounted || didPop) return;
    navigator.pushReplacement(
      MaterialPageRoute(
        builder: (_) => const ChannelsScreen(hideBackButton: true),
      ),
    );
  }

  /// Signature status badge shown next to the sender name of incoming
  /// messages: status icon, verified-key fingerprint and the name-collision
  /// warning. Outgoing messages show their signed/unsigned badge in the meta
  /// row instead.
  Widget _buildMcmpSignatureIcon(ChannelMessage message, Color textColor) {
    if (message.isOutgoing ||
        !McmpSignatureBadge.isVisible(
          status: message.mcmpSignatureStatus,
          isOutgoing: false,
          wasMcmpV3: message.containerTimestamp != null,
        )) {
      return const SizedBox.shrink();
    }
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: McmpSignatureBadge(
        status: message.mcmpSignatureStatus,
        isOutgoing: false,
        isSigned: message.mcmpIsSigned,
        wasMcmpV3: message.containerTimestamp != null,
        verifiedSenderKeyHex: message.verifiedSenderKeyHex,
        nameCollision: message.mcmpNameCollision,
        packetTimestamp: message.timestamp,
        containerTimestamp: message.containerTimestamp,
        textScale: 1.0,
        color: textColor,
        errorColor: scheme.error,
      ),
    );
  }

  Widget _buildMessageBubble(
    ChannelMessage message, double scale, MeshCoreConnector connector,
    AppSettingsService settings, bool urlImagesEnabled,
  ) => _buildUnmarkedMessageBubble(message, scale, connector, settings, urlImagesEnabled);

  Widget _buildUnmarkedMessageBubble(
    ChannelMessage message,
    double textScale,
    MeshCoreConnector connector,
    AppSettingsService settingsService,
    bool urlImagesEnabled,
  ) {
    if (message.isFiltered &&
        connector.isChannelFilterEnabled(widget.channel) &&
        !message.isLegacyBlocked &&
        !BlockedSenders.instance.hidesStoredMessage(
          message,
          connector.channelDisplayName(widget.channel.index),
        )) {
      return MessageBookmarkBadge(
        marked: connector.isMessageBookmarked(BookmarkSourceType.channel,
            widget.channel.storageId ?? 'slot:${widget.channel.index}', message.messageId),
        child: FilteredChannelMessage(
          message: message,
          channel: widget.channel,
          connector: connector,
          onSelect: () => _toggleMessageSelection(connector, message),
        ),
      );
    }
    final enableTracing = settingsService.settings.enableMessageTracing;
    final noRetransmissionWarningsEnabled =
        settingsService.settings.noRetransmissionWarningSeconds > 0;
    final showCompressionRatio = settingsService.settings.showCompressionRatio;
    final showHops = settingsService.settings.showHops;
    final enableTimeSeconds = settingsService.settings.enableTimeSeconds;
    final incomingQuoteAsMentions =
        settingsService.settings.incomingQuoteAsMentions;
    final simplifiedMentions = settingsService.settings.simplifiedMentions;
    final showMessageRegion = settingsService.settings.showMessageRegion;
    final regionOnHopsLine = settingsService.settings.regionOnHopsLine;
    final isOutgoing = message.isOutgoing;
    // The attempt badge: every outgoing message while the resend-until-N-hops
    // setting is on, otherwise only a message that was resent; a spinner
    // while the resends run, the replay icon once the loop has ended.
    final resendInProgress =
        isOutgoing && connector.channelResendProgress(message.messageId) != null;
    final showStopSending = isOutgoing &&
        settingsService.settings.channelMinHopsEnabled &&
        connector.canStopChannelSending(message.messageId);
    // Not while the message waits out its sending delay: nothing has gone
    // on the air yet, and the bar under the bubble already says so.
    final showSendAttempts =
        isOutgoing &&
        // Not before the node has taken the frame: the clock alone until then.
        message.status == ChannelMessageStatus.sent &&
        connector.pendingChannelSendAt(message.messageId) == null &&
        (message.resendCount > 0 ||
            settingsService.settings.channelMinHopsEnabled);
    // A body that arrived while its sender was blocked is never parsed: no
    // pin, no image, no shared contact, no coordinate link, no quote.
    // Everything below reads `bodyText` instead of the message, so revealing
    // the text in the bubble cannot bring those handlers back.
    //
    // Two independent answers, and either one hides the body. The flag was
    // decided at the instant the message arrived, with no clock involved, and
    // is never cleared — that is what keeps a muted batch hidden after the
    // block is lifted. The rule is asked again here because the flag cannot
    // reach a copy merged in from another node's shared history, which that
    // node stored without ever seeing our rules.
    final blockedBody =
        message.isLegacyBlocked ||
            (widget.previewMessages == null &&
                BlockedSenders.instance.hidesStoredMessage(
                  message,
                  connector.channelDisplayName(widget.channel.index),
                ))
        ? message.text
        : null;
    final bodyText = blockedBody == null ? message.text : '';
    final compressionType =
        message.compressionType ??
        (message.wasMcmpCompressed ? MessageCompressionType.mcmp : null);
    final compressionRatioPrefix =
        showCompressionRatio && message.compressionSavingsPercent != null
        ? '${message.compressionSavingsPercent}% '
        : '';
    // MCMP labels carry the format version: "mcmp3" / "mcmp2".
    final compressionTypeLabel = compressionType == null
        ? null
        : compressionType == MessageCompressionType.mcmp
        ? (message.containerTimestamp != null ? 'mcmp3' : 'mcmp2')
        : compressionType.label;
    final compressionLabel = compressionTypeLabel == null
        ? null
        : '$compressionRatioPrefix$compressionTypeLabel'
              '${message.wasBinaryTransport ? ' bin' : ''}';
    final scheme = Theme.of(context).colorScheme;
    final parsedContent = _parsedMessageContent(
      cacheKey: 'body:${message.messageId}',
      text: bodyText,
    );
    final gifId = parsedContent.gifId;
    final mcoImageMetadata = parsedContent.mcoImageMetadata;
    final mcoImage = mcoImageMetadata.image;
    final unsupportedMcoImageVersion = mcoImageMetadata.unsupportedVersion;
    final unknownAppData = parsedContent.unknownAppData;
    final mcoImageBadgeLabel = MCOImageMessage.buildBadgeLabel(
      metadata: mcoImageMetadata,
      sourceText: bodyText,
      isBinary: message.wasBinaryTransport,
      showResolution: settingsService.settings.showMcoImageResolution,
      showFormat: settingsService.settings.showMcoImageFormat,
      showAlgorithm: settingsService.settings.showMcoImageAlgorithm,
      showBytes: settingsService.settings.showMcoImageBytes,
      senderName: message.senderName,
      binaryPacketBytes: message.binaryPacketBytes,
    );
    final isMediaMessage =
        gifId != null ||
        mcoImage != null ||
        unsupportedMcoImageVersion != null ||
        unknownAppData != null;
    final poi = parsedContent.poi;
    // `del:m:...` matches the marker pattern as well, so the badge is told
    // which one it is rather than guessing from the payload.
    final poiRemoved = parsedContent.poiRemoved;
    final coordinate = parsedContent.coordinate;
    final sharedContact = parsedContent.sharedContact;
    final isPlainTextMessage =
        poi == null &&
        coordinate == null &&
        !isMediaMessage &&
        sharedContact == null;
    final hasReplyContext =
        blockedBody == null &&
        (message.replyToSenderName != null || message.replyToText != null);
    final replyMentionName = message.replyToSenderName?.trim();
    // Replies render as plain mentions only while their target is a guess.
    // One that named the message it answers — an MCMP v3 anchor, or a quote
    // fragment that matched local history — keeps its bubble, because there is
    // a real message to point at and its text was cut from the body for it.
    final preciseIncomingQuote = ExactQuoteHelper.rendersAsQuote(
      containerReplyTimestamp: message.containerReplyTimestamp,
      replyToMessageId: message.replyToMessageId,
      replyIsExact: message.replyIsExact,
    );
    final showIncomingReplyMention =
        !isOutgoing &&
        incomingQuoteAsMentions &&
        hasReplyContext &&
        !preciseIncomingQuote &&
        replyMentionName != null &&
        replyMentionName.isNotEmpty;
    final translatedDisplayText =
        blockedBody == null &&
            message.translatedText != null &&
            message.translatedText!.trim().isNotEmpty
        ? message.translatedText!.trim()
        : bodyText;
    final originalDisplayText = message.isOutgoing
        ? message.originalText
        : (translatedDisplayText != bodyText ? bodyText : null);
    final sharedHistorySourceName = message.sharedHistorySourceName?.trim();
    final sourceLabel = message.sourceLabel?.trim();
    final packetRegion = message.packetRegion?.trim();
    final String packetRegionLabel;
    if (packetRegion != null && packetRegion.isNotEmpty) {
      packetRegionLabel = packetRegion;
    } else if (message.packetRegionNotMatched) {
      packetRegionLabel =
          context.l10n.channels_messageRegionNotMatchesWithKnown;
    } else if (message.packetRegionInfoAvailable) {
      packetRegionLabel = context.l10n.channels_messageRegionEmpty;
    } else {
      packetRegionLabel = context.l10n.channels_messageRegionUnknown;
    }
    final hasDirectObservedPath =
        message.isOutgoing && message.directObservedPath.isNotEmpty;
    final displayPath = message.pathBytes.isNotEmpty
        ? message.pathBytes
        : (message.pathVariants.isNotEmpty
              ? message.pathVariants.first
              : Uint8List(0));
    final pendingSendAt = connector.pendingChannelSendAt(message.messageId);
    final pendingSendDelaySeconds = connector.pendingChannelSendDelaySeconds(
      message.messageId,
    );
    final outgoingRadioWaitSeconds = _outgoingRadioWaitSeconds(message);
    final displayPathHashWidth =
        message.pathHashWidth ?? connector.pathHashByteWidth;
    final displayHopCount = _displayHopCount(
      displayPath,
      displayPathHashWidth,
      message.pathLength,
    );
    final showSignalReading =
        settingsService.settings.showLastHopSignal &&
        (message.snr != null || message.rssi != null);
    final noRetransmissionWarningSeconds = noRetransmissionWarningsEnabled
        ? message.noRetransmissionWarningSeconds
        : null;
    final hasNoRetransmissionWarning =
        noRetransmissionWarningSeconds != null &&
        noRetransmissionWarningSeconds > 0;
    final showFailureVisual =
        message.status == ChannelMessageStatus.failed ||
        hasNoRetransmissionWarning;
    final showTxPowerBoostBadge = isOutgoing &&
        message.status == ChannelMessageStatus.sent &&
        message.sentWithTxPowerBoost;

    final isHighlighted = _highlightedMessageId == message.messageId;
    final bubbleTheme = MeshBubbleTheme.of(context);
    final bubbleColor = showFailureVisual
        ? scheme.errorContainer
        : isOutgoing
        ? McoaThemeStyle.color(context, 'background', bubbleTheme.me, outgoing: true)
        : McoaThemeStyle.color(context, 'background', scheme.surfaceContainerLow, outgoing: false);
    final bubbleBorder = showFailureVisual
        ? scheme.error
        : isOutgoing
        ? McoaThemeStyle.color(context, 'border', bubbleTheme.meBorder, outgoing: true)
        : McoaThemeStyle.color(context, 'border', scheme.outlineVariant, outgoing: false);
    final textColor = showFailureVisual
        ? scheme.onErrorContainer
        : isOutgoing
        ? McoaThemeStyle.color(context, 'text', bubbleTheme.meInk, outgoing: true)
        : McoaThemeStyle.color(context, 'text', scheme.onSurface, outgoing: false);
    final senderNameScale = settingsService.settings.senderNameScale;
    final senderNameGapScale = settingsService.settings.senderNameGapScale;
    final defaultSenderNameColor = settingsService.settings.monochromeSenderNames
        ? scheme.onSurface
        : _colorForName(message.senderName);
    final senderNameColor = isOutgoing ? defaultSenderNameColor
        : McoaThemeStyle.senderNameColor(context, defaultSenderNameColor,
            colored: !settingsService.settings.monochromeSenderNames);
    final metaColor = McoaThemeStyle.color(context, 'badges',
        textColor.withValues(alpha: 0.65), outgoing: isOutgoing);
    final borderRadius = isOutgoing
        ? const BorderRadius.only(
            topLeft: Radius.circular(MeshRadii.lg),
            topRight: Radius.circular(MeshRadii.lg),
            bottomLeft: Radius.circular(MeshRadii.lg),
            bottomRight: Radius.circular(MeshRadii.xs),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(MeshRadii.xs),
            topRight: Radius.circular(MeshRadii.lg),
            bottomLeft: Radius.circular(MeshRadii.lg),
            bottomRight: Radius.circular(MeshRadii.lg),
          );
    const maxSwipeOffset = 64.0;
    const replySwipeThreshold = 64.0;
    const bodyFontSize = 14.0;
    final messageBody = LayoutBuilder(
      builder: (context, constraints) => Column(
        crossAxisAlignment: isOutgoing
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: isOutgoing
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (!isOutgoing) ...[
                _buildAvatar(message.senderName),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: GestureDetector(
                  onTap: PlatformInfo.isDesktop
                      ? null
                      : () => _showMessagePathInfo(message),
                  onLongPress: () => unawaited(_showMessageActions(message)),
                  onSecondaryTapUp: PlatformInfo.isDesktop
                      ? (_) => unawaited(_showMessageActions(message))
                      : null,
                  child: McoaChatBubbleBox(
                    bookmarked: connector.isMessageBookmarked(BookmarkSourceType.channel,
                        widget.channel.storageId ?? 'slot:${widget.channel.index}', message.messageId),
                    outgoing: isOutgoing,
                    metadataVisible: enableTracing,
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.easeInOut,
                    padding: isMediaMessage
                        ? const EdgeInsets.all(4)
                        : const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                    constraints: BoxConstraints(
                      maxWidth: constraints.maxWidth * 0.72,
                    ),
                    decoration: BoxDecoration(
                      color: isHighlighted
                          ? Color.alphaBlend(
                              Colors.green.withValues(alpha: 0.5),
                              bubbleColor,
                            )
                          : bubbleColor,
                      borderRadius: borderRadius,
                      border: Border.all(color: bubbleBorder, width: 1),
                    ),
                    child: _stretchToContentWhen(
                      pendingSendAt != null || showStopSending,
                      Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isOutgoing) ...[
                          Padding(
                            padding: isMediaMessage
                                ? EdgeInsets.only(
                                    left: 8,
                                    top: 4,
                                    bottom: 4 * textScale * senderNameGapScale,
                                  )
                                : EdgeInsets.zero,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () =>
                                        _openContactsForSender(
                                          message.senderName,
                                        ),
                                    child: Text(
                                      message.senderName,
                                      overflow: TextOverflow.ellipsis,
                                      style: MeshTheme.mono(
                                        fontSize:
                                            11 * textScale * senderNameScale,
                                        fontWeight: FontWeight.w700,
                                        color: senderNameColor,
                                      ),
                                    ),
                                  ),
                                ),
                                _buildMcmpSignatureIcon(message, textColor),
                              ],
                            ),
                          ),
                          // The gap under the name grows with the name.
                          if (!isMediaMessage)
                            SizedBox(
                              height: 2 * textScale * senderNameGapScale,
                            ),
                        ],
                        if (hasReplyContext && !showIncomingReplyMention) ...[
                          _buildReplyPreview(message, textScale),
                          const SizedBox(height: 8),
                        ],
                        if (showIncomingReplyMention &&
                            !isPlainTextMessage) ...[
                          _buildReplyMentionChip(
                            message,
                            replyMentionName,
                            textScale,
                            simplified: simplifiedMentions,
                            textStyle: TextStyle(
                              color: textColor,
                              fontSize: bodyFontSize * textScale,
                            ),
                          ),
                          const SizedBox(height: 6),
                        ],
                        if (blockedBody != null)
                          BlockedMessageBody(
                            text: blockedBody,
                            revealed: _revealedBlockedMessages.contains(
                              message.messageId,
                            ),
                            onToggle: () => _toggleBlockedBody(message),
                            style: TextStyle(
                              color: textColor,
                              fontSize: bodyFontSize * textScale,
                            ),
                          )
                        else if (poi != null)
                          _buildPoiMessage(
                            context,
                            poi,
                            textColor,
                            textScale,
                            message.senderName,
                            isRemoval: poiRemoved,
                            trailing: (!enableTracing && isOutgoing)
                                ? Padding(
                                    padding: const EdgeInsets.only(bottom: 2),
                                    child: MessageStatusIcon(
                                      isAcked:
                                          message.status ==
                                              ChannelMessageStatus.sent &&
                                          displayPath.isNotEmpty,
                                      isFailed: showFailureVisual,
                                      isChannel: true,
                                      repeatCount: message.repeatCount,
                                      resendProgress: connector.channelResendProgress(
                                        message.messageId,
                                      ),
                                      hopShortfall: connector.channelHopShortfall(
                                        message.messageId,
                                      ),
                                    ),
                                  )
                                : null,
                          )
                        else if (coordinate != null)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Flexible(
                                child: _CoordinateMessageLink(
                                  text: bodyText.trim(),
                                  coordinate: coordinate,
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: bodyFontSize * textScale,
                                    decoration: TextDecoration.underline,
                                    decorationColor: textColor,
                                  ),
                                ),
                              ),
                              if (!enableTracing && isOutgoing) ...[
                                const SizedBox(width: 4),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 2),
                                  child: MessageStatusIcon(
                                    isAcked:
                                        message.status ==
                                            ChannelMessageStatus.sent &&
                                        displayPath.isNotEmpty,
                                    isFailed: showFailureVisual,
                                    isChannel: true,
                                    repeatCount: message.repeatCount,
                                    resendProgress: connector.channelResendProgress(
                                      message.messageId,
                                    ),
                                    hopShortfall: connector.channelHopShortfall(
                                      message.messageId,
                                    ),
                                  ),
                                ),
                                // With tracing off the meta row is hidden, so
                                // the signing lock rides next to the inline
                                // status icon.
                                if (McmpSignatureBadge.isVisible(
                                  status: message.mcmpSignatureStatus,
                                  isOutgoing: true,
                                  wasMcmpV3: message.containerTimestamp != null,
                                )) ...[
                                  const SizedBox(width: 4),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 2),
                                    child: McmpSignatureBadge(
                                      status: message.mcmpSignatureStatus,
                                      isOutgoing: true,
                                      isSigned: message.mcmpIsSigned,
                                      wasMcmpV3: message.containerTimestamp != null,
                                      verifiedSenderKeyHex:
                                          message.verifiedSenderKeyHex,
                                      nameCollision: message.mcmpNameCollision,
                                      textScale: textScale,
                                      color: metaColor,
                                      errorColor: scheme.error,
                                    ),
                                  ),
                                ],
                              ],
                            ],
                          )
                        else if (unsupportedMcoImageVersion != null)
                          _buildUnsupportedMcoImageMessage(
                            context,
                            unsupportedMcoImageVersion,
                            mcoImageMetadata.currentMaxSupportedVersion,
                            textColor,
                            textScale,
                          )
                        else if (unknownAppData != null)
                          _buildUnknownAppDataMessage(
                            context,
                            unknownAppData,
                            textColor,
                            textScale,
                          )
                        else if (gifId != null)
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: GifMessage(
                                  url:
                                      'https://media.giphy.com/media/$gifId/giphy.gif',
                                  backgroundColor: Colors.transparent,
                                  fallbackTextColor: textColor.withValues(
                                    alpha: 0.7,
                                  ),
                                ),
                              ),
                              if (!enableTracing && isOutgoing)
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      color: bubbleColor,
                                      borderRadius: const BorderRadius.only(
                                        bottomLeft: Radius.circular(10),
                                        topRight: Radius.circular(12),
                                      ),
                                    ),
                                    child: MessageStatusIcon(
                                      isAcked:
                                          message.status ==
                                              ChannelMessageStatus.sent &&
                                          displayPath.isNotEmpty,
                                      isFailed: showFailureVisual,
                                      isChannel: true,
                                      repeatCount: message.repeatCount,
                                      resendProgress: connector.channelResendProgress(
                                        message.messageId,
                                      ),
                                      hopShortfall: connector.channelHopShortfall(
                                        message.messageId,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          )
                        else if (mcoImage != null)
                          Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: MCOImageOriginalOrFallback(
                                    text: bodyText,
                                    image: mcoImage,
                                    forceLora: _mcoForceLora(
                                      message.messageId,
                                      settingsService
                                          .settings
                                          .showMcoImagePackReplacements,
                                    ),
                                  ),
                                ),
                              ),
                              if (!enableTracing && isOutgoing)
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      color: bubbleColor,
                                      borderRadius: const BorderRadius.only(
                                        bottomLeft: Radius.circular(10),
                                        topRight: Radius.circular(12),
                                      ),
                                    ),
                                    child: MessageStatusIcon(
                                      isAcked:
                                          message.status ==
                                              ChannelMessageStatus.sent &&
                                          displayPath.isNotEmpty,
                                      isFailed: showFailureVisual,
                                      isChannel: true,
                                      repeatCount: message.repeatCount,
                                      resendProgress: connector.channelResendProgress(
                                        message.messageId,
                                      ),
                                      hopShortfall: connector.channelHopShortfall(
                                        message.messageId,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          )
                        else if (sharedContact != null)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Flexible(
                                child: SharedContactMessage(
                                  contact: sharedContact,
                                  textStyle: TextStyle(
                                    color: textColor,
                                    fontSize: bodyFontSize * textScale,
                                  ),
                                  metaColor: metaColor,
                                  textScale: textScale,
                                  onAddContact: () =>
                                      _addSharedContact(sharedContact),
                                ),
                              ),
                              if (!enableTracing && isOutgoing) ...[
                                const SizedBox(width: 4),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 2),
                                  child: MessageStatusIcon(
                                    isAcked:
                                        message.status ==
                                            ChannelMessageStatus.sent &&
                                        displayPath.isNotEmpty,
                                    isFailed: showFailureVisual,
                                    isChannel: true,
                                    repeatCount: message.repeatCount,
                                    resendProgress: connector.channelResendProgress(
                                      message.messageId,
                                    ),
                                    hopShortfall: connector.channelHopShortfall(
                                      message.messageId,
                                    ),
                                  ),
                                ),
                                // With tracing off the meta row is hidden, so
                                // the signing lock rides next to the inline
                                // status icon.
                                if (McmpSignatureBadge.isVisible(
                                  status: message.mcmpSignatureStatus,
                                  isOutgoing: true,
                                  wasMcmpV3: message.containerTimestamp != null,
                                )) ...[
                                  const SizedBox(width: 4),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 2),
                                    child: McmpSignatureBadge(
                                      status: message.mcmpSignatureStatus,
                                      isOutgoing: true,
                                      isSigned: message.mcmpIsSigned,
                                      wasMcmpV3: message.containerTimestamp != null,
                                      verifiedSenderKeyHex:
                                          message.verifiedSenderKeyHex,
                                      nameCollision: message.mcmpNameCollision,
                                      textScale: textScale,
                                      color: metaColor,
                                      errorColor: scheme.error,
                                    ),
                                  ),
                                ],
                              ],
                            ],
                          )
                        else ...[
                          if (urlImagesEnabled && settingsService.settings.loadLinkImages && parsedContent.potentialImageUrl)
                            MessageUrlImageFutureBuilder(
                              publicGateway: context.read<AppSettingsService>().settings.publicIpfsGateway,
                              messageId: message.messageId,
                              text: bodyText,
                              builder: (context, snapshot) {
                                final imageUrl = snapshot.data;
                                if (imageUrl == null) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    top: 4,
                                    bottom: 12,
                                  ),
                                  child: Align(
                                    alignment: isOutgoing
                                        ? Alignment.centerRight
                                        : Alignment.centerLeft,
                                    child: MessageUrlImagePreview(
                                      imageUrl: imageUrl,
                                    ),
                                  ),
                                );
                              },
                            )
                          else if (parsedContent.potentialImageUrl)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                context.l10n.urlImage_possible,
                                style: TextStyle(
                                  color: metaColor,
                                  fontSize: 11 * textScale,
                                ),
                              ),
                            ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Flexible(
                                child: _buildMessageTextContent(
                                  message: message,
                                  displayText: translatedDisplayText,
                                  originalText: originalDisplayText,
                                  textStyle: TextStyle(
                                    color: textColor,
                                    fontSize: bodyFontSize * textScale,
                                  ),
                                  originalStyle: TextStyle(
                                    fontSize: bodyFontSize * textScale,
                                    fontStyle: FontStyle.italic,
                                    color: textColor.withValues(alpha: 0.72),
                                  ),
                                  replyMentionName:
                                      showIncomingReplyMention &&
                                          isPlainTextMessage
                                      ? replyMentionName
                                      : null,
                                  simplifiedMention: simplifiedMentions,
                                  textScale: textScale,
                                ),
                              ),
                              if (!enableTracing && isOutgoing) ...[
                                const SizedBox(width: 4),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 2),
                                  child: MessageStatusIcon(
                                    isAcked:
                                        message.status ==
                                            ChannelMessageStatus.sent &&
                                        displayPath.isNotEmpty,
                                    isFailed: showFailureVisual,
                                    isChannel: true,
                                    repeatCount: message.repeatCount,
                                    resendProgress: connector.channelResendProgress(
                                      message.messageId,
                                    ),
                                    hopShortfall: connector.channelHopShortfall(
                                      message.messageId,
                                    ),
                                  ),
                                ),
                                // With tracing off the meta row is hidden, so
                                // the signing lock rides next to the inline
                                // status icon.
                                if (McmpSignatureBadge.isVisible(
                                  status: message.mcmpSignatureStatus,
                                  isOutgoing: true,
                                  wasMcmpV3: message.containerTimestamp != null,
                                )) ...[
                                  const SizedBox(width: 4),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 2),
                                    child: McmpSignatureBadge(
                                      status: message.mcmpSignatureStatus,
                                      isOutgoing: true,
                                      isSigned: message.mcmpIsSigned,
                                      wasMcmpV3: message.containerTimestamp != null,
                                      verifiedSenderKeyHex:
                                          message.verifiedSenderKeyHex,
                                      nameCollision: message.mcmpNameCollision,
                                      textScale: textScale,
                                      color: metaColor,
                                      errorColor: scheme.error,
                                    ),
                                  ),
                                ],
                              ],
                            ],
                          ),
                        ],
                        // Standalone textual signing badge for outgoing
                        // messages, kept commented in case it comes back —
                        // the lock icon now lives in the meta row after the
                        // compression label.
                        // if (isOutgoing &&
                        //     McmpSignatureBadge.isVisible(
                        //       status: message.mcmpSignatureStatus,
                        //       isOutgoing: true,
                        //       wasMcmpV3: message.containerTimestamp != null,
                        //     )) ...[
                        //   const SizedBox(height: 3),
                        //   Padding(
                        //     padding: isMediaMessage
                        //         ? const EdgeInsets.symmetric(horizontal: 8)
                        //         : EdgeInsets.zero,
                        //     child: McmpSignatureBadge(...),
                        //   ),
                        // ],
                        if (enableTracing) ...[
                          if ((!isOutgoing &&
                                  McoaThemeStyle.of(context).incomingMetadataSpacing > 0) ||
                              McoaThemeStyle.of(context).separateMetadataFor(isOutgoing))
                            McoaMessageMetadataSpacing(
                              metadataTopPadding: McoaThemeStyle.of(context)
                                  .metadataTopPaddingFor(isOutgoing).toDouble(),
                              messageBottomPadding: McoaThemeStyle.of(context)
                                  .separateMetadataFor(isOutgoing)
                                      ? (isMediaMessage ? 4 : 8) : 0,
                              height: isOutgoing ? 0 : McoaThemeStyle.of(context)
                                  .incomingMetadataSpacing.toDouble(),
                            ),
                          // A message heard with no repeater in between has
                          // no hop list, but it does have a reading, and that
                          // is the one measured over a single link rather than
                          // the last leg of a relay. The route chip says
                          // DIRECT and the reading follows it.
                          if (showHops &&
                              (displayPath.isNotEmpty || hasDirectObservedPath ||
                                  showSignalReading)) ...[
                            const SizedBox(height: 4),
                            Padding(
                              padding: isMediaMessage
                                  ? const EdgeInsets.symmetric(horizontal: 8)
                                  : EdgeInsets.zero,
                              child: Wrap(
                                spacing: 4,
                                runSpacing: 2,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  if (hasDirectObservedPath)
                                    ChannelDirectRouteLabel(message: message,
                                      color: metaColor, textScale: textScale)
                                  else
                                    RouteChip(
                                      isDirect: (message.pathLength ?? -1) >= 0,
                                      hops: displayHopCount,
                                    ),
                                  Text.rich(
                                    TextSpan(
                                      children: [
                                        if (displayPath.isNotEmpty)
                                          TextSpan(
                                            text: context.l10n.channels_via(
                                              _formatPathPrefixes(
                                                displayPath,
                                                displayPathHashWidth,
                                              ),
                                            ),
                                          ),
                                        if (showSignalReading)
                                          ...signalReadingSpans(
                                            colorOverride: McoaThemeStyle.of(context).colors[
                                              isOutgoing ? 'outgoing_signal' : 'incoming_signal'
                                            ],
                                            snr: message.snr,
                                            rssi: message.rssi,
                                            spreadingFactor:
                                                connector.currentSf,
                                            afterHopList:
                                                displayPath.isNotEmpty || hasDirectObservedPath,
                                          ),
                                        // The region joins the hop row's own
                                        // text under the "region next to hop
                                        // count" setting, in its font and on
                                        // its baseline; a message with no hop
                                        // row keeps the line below.
                                        if (showMessageRegion &&
                                            regionOnHopsLine)
                                          TextSpan(
                                            text:
                                                ' ${context.l10n.channels_messageRegion(packetRegionLabel)}',
                                          ),
                                      ],
                                    ),
                                    style: MeshTheme.mono(
                                      fontSize: 9.5 * textScale,
                                      color: metaColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          if (showMessageRegion &&
                              !(regionOnHopsLine &&
                                  showHops &&
                                  (displayPath.isNotEmpty || hasDirectObservedPath ||
                                      showSignalReading))) ...[
                            const SizedBox(height: 3),
                            Padding(
                              padding: isMediaMessage
                                  ? const EdgeInsets.symmetric(horizontal: 8)
                                  : EdgeInsets.zero,
                              child: Text(
                                context.l10n.channels_messageRegion(
                                  packetRegionLabel,
                                ),
                                style: MeshTheme.mono(
                                  fontSize: 10 * textScale,
                                  color: metaColor,
                                ),
                              ),
                            ),
                          ],
                          mcoE8(context, message.mcoE1),
                          if (sourceLabel != null && sourceLabel.isNotEmpty) ...[
                            const SizedBox(height: 3),
                            Padding(
                              padding: isMediaMessage
                                  ? const EdgeInsets.symmetric(horizontal: 8)
                                  : EdgeInsets.zero,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: metaColor.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    sourceLabel,
                                    style: MeshTheme.mono(
                                      fontSize: 9.5 * textScale,
                                      color: metaColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 3),
                          Padding(
                            padding: isMediaMessage
                                ? const EdgeInsets.only(
                                    left: 8,
                                    right: 8,
                                    bottom: 4,
                                  )
                                : EdgeInsets.zero,
                            child: Wrap(
                              runSpacing: 2,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  // Timeline order uses receivedAt, while the
                                  // bubble shows the packet's own timestamp.
                                  _formatTime(
                                    context,
                                    message.timestamp,
                                    enableSeconds: enableTimeSeconds,
                                  ),
                                  style: MeshTheme.mono(
                                    fontSize: 10 * textScale,
                                    color: metaColor,
                                  ),
                                ),
                                if (message.hasFutureTimestamp) ...[
                                  const SizedBox(width: 4),
                                  FutureTimestampIndicator(
                                    size: 16 * textScale,
                                  ),
                                ],
                                if (outgoingRadioWaitSeconds != null) ...[
                                  const SizedBox(width: 3),
                                  Text(
                                    '($outgoingRadioWaitSeconds)',
                                    style: MeshTheme.mono(
                                      fontSize: 10 * textScale,
                                      color: metaColor,
                                    ),
                                  ),
                                ],
                                if (message.repeatCount > 0) ...[
                                  const SizedBox(width: 6),
                                  Icon(
                                    Icons.repeat,
                                    size: 11 * textScale,
                                    color: metaColor,
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    '${message.repeatCount}',
                                    style: MeshTheme.mono(
                                      fontSize: 10 * textScale,
                                      color: metaColor,
                                    ),
                                  ),
                                ],
                                if (isOutgoing && !showFailureVisual)
                                  ChannelResendShortfallIndicator(
                                    shortfall: connector.channelHopShortfall(
                                      message.messageId,
                                    ),
                                    size: 12 * textScale,
                                  ),
                                if (showSendAttempts || showTxPowerBoostBadge)
                                  MessageResendBadge(
                                    resends: message.resendCount,
                                    pending: resendInProgress,
                                    color: metaColor, textScale: textScale,
                                    showAttempts: showSendAttempts,
                                    boosted: showTxPowerBoostBadge,
                                    withLna: message.sentWithAdaptiveLna,
                                  ),
                                // Under the resend setting the sent check
                                // mark is left out: the attempt badge already
                                // says the message went out.
                                if (isOutgoing &&
                                    !(message.status ==
                                            ChannelMessageStatus.sent &&
                                        !showFailureVisual &&
                                        settingsService
                                            .settings
                                            .channelMinHopsEnabled)) ...[
                                  const SizedBox(width: 4),
                                  Icon(
                                    showFailureVisual
                                        ? Icons.error_outline
                                        : message.status ==
                                              ChannelMessageStatus.sent
                                        ? Icons.check
                                        : message.status ==
                                              ChannelMessageStatus.pending
                                        ? Icons.schedule
                                        : Icons.error_outline,
                                    size: 12 * textScale,
                                    color: showFailureVisual
                                        ? Colors.red
                                        : metaColor,
                                  ),
                                ],
                                if (mcoImageBadgeLabel != null) ...[
                                  const SizedBox(width: 6),
                                  Text(
                                    mcoImageBadgeLabel,
                                    style: MeshTheme.mono(
                                      fontSize: 10 * textScale,
                                      color: metaColor,
                                    ),
                                  ),
                                ],
                                if (enableTracing &&
                                    compressionLabel != null) ...[
                                  const SizedBox(width: 6),
                                  Text(
                                    compressionLabel,
                                    style: MeshTheme.mono(
                                      fontSize: 10 * textScale,
                                      color: metaColor,
                                    ),
                                  ),
                                ],
                                // Outgoing signing lock, right after the
                                // compression-type label.
                                if (isOutgoing &&
                                    McmpSignatureBadge.isVisible(
                                      status: message.mcmpSignatureStatus,
                                      isOutgoing: true,
                                      wasMcmpV3: message.containerTimestamp != null,
                                    )) ...[
                                  const SizedBox(width: 6),
                                  McmpSignatureBadge(
                                    status: message.mcmpSignatureStatus,
                                    isOutgoing: true,
                                    isSigned: message.mcmpIsSigned,
                                    wasMcmpV3: message.containerTimestamp != null,
                                    verifiedSenderKeyHex:
                                        message.verifiedSenderKeyHex,
                                    nameCollision: message.mcmpNameCollision,
                                    textScale: textScale,
                                    color: metaColor,
                                    errorColor: scheme.error,
                                  ),
                                ],
                                if (sharedHistorySourceName != null &&
                                    sharedHistorySourceName.isNotEmpty) ...[
                                  const SizedBox(width: 6),
                                  Text(
                                    'sync $sharedHistorySourceName',
                                    style: MeshTheme.mono(
                                      fontSize: 10 * textScale,
                                      color: metaColor,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ] else if (showTxPowerBoostBadge)
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                              isMediaMessage ? 8 : 0, 3, 0, 0,
                            ),
                            child: TxPowerBoostBadge(
                              withLna: message.sentWithAdaptiveLna,
                              size: 12 * textScale,
                              color: metaColor,
                            ),
                          ),
                        if (hasNoRetransmissionWarning) ...[
                          const SizedBox(height: 3),
                          Padding(
                            padding: isMediaMessage
                                ? const EdgeInsets.symmetric(horizontal: 8)
                                : EdgeInsets.zero,
                            // A resent message names its attempts, the first
                            // send counted: the seconds would count from the
                            // last attempt only.
                            child: Text(
                              message.resendCount > 0 ||
                                  connector.channelHopShortfall(
                                    message.messageId,
                                  ) != null
                                  ? context.l10n
                                        .settings_modSettingsNoRetraInfoResends(
                                          message.resendCount + 1,
                                        )
                                  : context.l10n.settings_modSettingsNoRetraInfo(
                                      noRetransmissionWarningSeconds,
                                    ),
                              style: MeshTheme.mono(
                                fontSize: 10 * textScale,
                                color: metaColor,
                              ),
                            ),
                          ),
                        ],
                        if (pendingSendAt != null &&
                            pendingSendDelaySeconds != null)
                          PendingSendCancelBar(
                            sendAt: pendingSendAt,
                            delaySeconds: pendingSendDelaySeconds,
                            onCancel: () => _cancelPendingChannelSend(
                              connector,
                              message.messageId,
                            ),
                            foregroundColor: textColor,
                            contentPadding: isMediaMessage
                                ? const EdgeInsets.symmetric(horizontal: 8)
                                : EdgeInsets.zero,
                          )
                        else if (showStopSending)
                          StopSendingBar(
                            key: ValueKey('channel-stop-sending:${message.messageId}'),
                            onStop: () => connector.stopSendingChannelMessage(message.messageId),
                            foregroundColor: textColor,
                            contentPadding: isMediaMessage
                                ? const EdgeInsets.symmetric(horizontal: 8)
                                : EdgeInsets.zero,
                          ),
                        if (isOutgoing && message.directTotalHops > 0) ...[
                          const SizedBox(height: 6),
                          ChannelDirectProgressBar(message: message, color: metaColor),
                        ],
                      ],
                    ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Outside the bubble, so it needs the gate of its own: a
          // placeholder must not carry a row of emoji.
          if (blockedBody == null && message.reactions.isNotEmpty) ...[
            const SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.only(left: isOutgoing ? 0 : 42),
              child: _buildReactionsDisplay(message),
            ),
          ],
        ],
      ),
    );

    // Our own bubbles take the swipe too: a reply may quote our own message
    // as it quotes anyone's. They keep the inset they had without it.
    if (!PlatformInfo.isDesktop) {
      return SwipeReplyBubble(
        maxSwipeOffset: maxSwipeOffset,
        replySwipeThreshold: replySwipeThreshold,
        padding: EdgeInsets.symmetric(vertical: 3, horizontal: isOutgoing ? 0 : 8),
        onReply: () => _setReplyingTo(message),
        hint: _buildReplySwipeHint(isStart: false, iconOnly: isOutgoing),
        child: McoaMessageScope(outgoing: isOutgoing, child: messageBody),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: McoaMessageScope(outgoing: isOutgoing, child: messageBody),
      );
    }
  }

  Widget _buildReplySwipeHint({required bool isStart, bool iconOnly = false}) {
    final colorScheme = Theme.of(context).colorScheme;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.reply, color: colorScheme.primary),
        const SizedBox(width: 6),
        Text(
          context.l10n.chat_reply,
          style: TextStyle(
            color: colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );

    return Container(
      alignment: isStart ? Alignment.centerLeft : Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: colorScheme.primary.withValues(alpha: 0.08),
      // Our own bubble lies over the side the hint is drawn on and slides
      // away only as far as the icon, so the label would show as a cut tail.
      child: iconOnly
          ? Icon(Icons.reply, color: colorScheme.primary)
          : isStart
          ? content
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.l10n.chat_reply,
                  style: TextStyle(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(Icons.reply, color: colorScheme.primary),
              ],
            ),
    );
  }

  Widget _buildUnsupportedMcoImageMessage(
    BuildContext context,
    int received,
    int current,
    Color textColor,
    double textScale,
  ) {
    return _buildPlaceholderText(
      MCOImageMessage.unsupportedFormatText(
        context,
        receivedVersion: received,
        currentMaxSupportedVersion: current,
      ),
      textColor,
      textScale,
    );
  }

  /// A packet from a known namespace that nothing in this build could read:
  /// the message keeps the payload, the bubble says only that it arrived.
  Widget _buildUnknownAppDataMessage(
    BuildContext context,
    UnknownChannelAppData data,
    Color textColor,
    double textScale,
  ) {
    return _buildPlaceholderText(
      unknownAppDataPlaceholderText(context.l10n, data),
      textColor,
      textScale,
    );
  }

  Widget _buildPlaceholderText(
    String text,
    Color textColor,
    double textScale,
  ) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12 * textScale,
        color: textColor,
        fontStyle: FontStyle.italic,
      ),
    );
  }

  Widget _buildMessageTextContent({
    required ChannelMessage message,
    required String displayText,
    required String? originalText,
    required TextStyle textStyle,
    required TextStyle originalStyle,
    required String? replyMentionName,
    required bool simplifiedMention,
    required double textScale,
  }) {
    // flutter_linkify ignores the ambient MediaQuery scaler, so the message
    // body must apply the global UI scale explicitly (as an additional
    // multiplier for backward compatibility with the untouched system scale).
    final uiScale = context.read<AppSettingsService>().settings.uiScale;
    final bodyTextScaler = TextScaler.linear(uiScale);
    final previewBody = widget.previewMessages == null
        ? null
        : widget.previewMessageBodyBuilder?.call(message, textStyle, textScale);
    if (previewBody != null) return previewBody;
    if (MeshseqCodec.contains(displayText)) {
      return MeshseqMessage(text: displayText, style: textStyle,
        packetSize: MeshseqPacketSize.channel(message.text, message.senderName,
          binaryPayloadBytes: message.wasBinaryTransport ? message.binaryPacketBytes : null,
          hops: message.pathLength, hashWidth: message.pathHashWidth,
          scoped: message.packetRegionInfoAvailable ? message.packetRegion != null : null),
        proseBuilder: (plain) => TranslatedMessageContent(displayText: plain, style: textStyle, textScaler: bodyTextScaler));
    }
    if (replyMentionName == null || replyMentionName.isEmpty) {
      return TranslatedMessageContent(
        displayText: displayText,
        originalText: originalText,
        style: textStyle,
        originalStyle: originalStyle,
        textScaler: bodyTextScaler,
        onSecondaryTap: PlatformInfo.isDesktop
            ? () => unawaited(_showMessageActions(message))
            : null,
        markupEnabled: !_rawMarkupMessageIds.contains(message.messageId),
      );
    }

    final trimmedDisplay = displayText.trim();
    final trimmedOriginal = originalText?.trim();
    final shouldShowOriginal =
        trimmedOriginal != null &&
        trimmedOriginal.isNotEmpty &&
        trimmedOriginal != trimmedDisplay;

    final display = _buildInlineReplyMentionText(
      message: message,
      senderName: replyMentionName,
      text: trimmedDisplay,
      style: textStyle,
      textScale: textScale,
      simplifiedMention: simplifiedMention,
    );

    if (!shouldShowOriginal) return display;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        display,
        const SizedBox(height: 6),
        Text(trimmedOriginal, style: originalStyle),
      ],
    );
  }

  Widget _buildInlineReplyMentionText({
    required ChannelMessage message,
    required String senderName,
    required String text,
    required TextStyle style,
    required double textScale,
    required bool simplifiedMention,
  }) {
    final chip = MentionChip(
      senderName: senderName,
      textScale: textScale,
      simplified: simplifiedMention,
      textStyle: style,
      onTap: () => _scrollToReplyTarget(message),
    );
    // The reply chip leads, and the body still runs through the mention
    // renderer so any further "@[name]" inside it is drawn the same way.
    return FormattedMessageText(
      text: text,
      style: style,
      textScale: textScale,
      simplified: simplifiedMention,
      markupEnabled: !_rawMarkupMessageIds.contains(message.messageId),
      leadingSpans: [
        WidgetSpan(
          alignment: chip.alignment,
          baseline: chip.baseline,
          child: chip,
        ),
        if (text.isNotEmpty) TextSpan(text: simplifiedMention ? ' ' : '  '),
      ],
    );
  }

  Widget _buildReplyMentionChip(
    ChannelMessage message,
    String senderName,
    double textScale, {
    required bool simplified,
    required TextStyle textStyle,
  }) {
    return MentionChip(
      senderName: senderName,
      textScale: textScale,
      simplified: simplified,
      textStyle: textStyle,
      onTap: () => _scrollToReplyTarget(message),
    );
  }

  Widget _buildReplyPreview(ChannelMessage message, double textScale) {
    final connector = context.read<MeshCoreConnector>();
    final isOwnNode = connector.isChannelSenderNameOurs(
      widget.channel.index,
      message.replyToSenderName,
    );
    // A quote is the one way a muted sender's text still reaches the screen,
    // snapshotted into the reply when it arrived. Emptying the text here is
    // the same funnel the bubble body uses: every parser below reads this, so
    // a hidden quote shows no image, no pin and no coordinates either.
    final quotedMessageId = message.replyToMessageId;
    // The original comes from the list the transcript is built from, indexed
    // once per list object instead of merging own and shared history for
    // every reply bubble; a quote of our own message needs no original.
    final quoted = quotedMessageId == null || isOwnNode
        ? null
        : _replyTargets.find(
            connector.getChannelMergedMessages(widget.channel),
            quotedMessageId,
          );
    final quoteBlocked =
        widget.previewMessages == null &&
        BlockedSenders.instance.hidesQuotedMessage(
          quoted: quoted,
          senderName: message.replyToSenderName,
          channelName: connector.channelDisplayName(widget.channel.index),
          isOwnQuote: isOwnNode,
        );
    final quoteFiltered =
        !isOwnNode &&
        (quoted?.isFiltered ?? false) &&
        connector.isChannelFilterEnabled(widget.channel);
    final replyText = quoteBlocked || quoteFiltered
        ? ''
        : (message.replyToText ?? '');
    final colorScheme = Theme.of(context).colorScheme;
    final previewTextColor = McoaThemeStyle.color(context, 'quote_text',
        colorScheme.onSurface.withValues(alpha: 0.7), outgoing: message.isOutgoing);

    final parsedContent = _parsedMessageContent(
      cacheKey: 'reply:${message.messageId}',
      text: replyText,
    );
    final gifId = parsedContent.gifId;
    final poi = parsedContent.poi;
    final mcoImageMetadata = parsedContent.mcoImageMetadata;
    final mcoImage = mcoImageMetadata.image;
    final unsupportedMcoImageVersion = mcoImageMetadata.unsupportedVersion;
    final unknownAppData = parsedContent.unknownAppData;

    Widget contentPreview;
    if (quoteBlocked) {
      contentPreview = BlockedQuoteBody(
        style: TextStyle(
          fontSize: 12 * textScale,
          color: previewTextColor.withValues(alpha: 0.55),
          fontStyle: FontStyle.italic,
        ),
      );
    } else if (quoteFiltered) {
      contentPreview = Text(
        context.l10n.messageFilter_ghostIconTooltip,
        style: TextStyle(fontSize: 12 * textScale, color: previewTextColor),
      );
    } else if (gifId != null) {
      contentPreview = ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: GifMessage(
          url: 'https://media.giphy.com/media/$gifId/giphy.gif',
          backgroundColor: colorScheme.surfaceContainerHighest,
          fallbackTextColor: previewTextColor,
          maxSize: 80,
        ),
      );
    } else if (poi != null) {
      contentPreview = Row(
        children: [
          Icon(Icons.location_on_outlined, size: 14, color: previewTextColor),
          const SizedBox(width: 4),
          Text(
            context.l10n.chat_location,
            style: TextStyle(fontSize: 12 * textScale, color: previewTextColor),
          ),
        ],
      );
    } else if (mcoImage != null) {
      contentPreview = ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: MCOImageOriginalOrFallback(
          text: replyText,
          image: mcoImage,
          maxSize: 80,
          forceLora: _mcoForceLora(
            message.replyToMessageId ?? '${message.messageId}:reply',
            context
                .watch<AppSettingsService>()
                .settings
                .showMcoImagePackReplacements,
          ),
        ),
      );
    } else if (unsupportedMcoImageVersion != null) {
      contentPreview = _buildUnsupportedMcoImageMessage(
        context,
        unsupportedMcoImageVersion,
        mcoImageMetadata.currentMaxSupportedVersion,
        previewTextColor,
        textScale,
      );
    } else if (unknownAppData != null) {
      contentPreview = _buildUnknownAppDataMessage(
        context,
        unknownAppData,
        previewTextColor,
        textScale,
      );
    } else {
      contentPreview = Text(
        replyText,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12 * textScale,
          color: previewTextColor,
          fontStyle: FontStyle.italic,
        ),
      );
    }

    return GestureDetector(
      onTap:
          (quoteFiltered && connector.hidesFilteredChannelRows(widget.channel)) ||
              (message.replyToMessageId == null &&
                  message.replyToSenderName == null &&
                  message.replyToText == null)
          ? null
          : () => _scrollToReplyTarget(message),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: McoaThemeStyle.color(context, 'quote_background',
              colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
              outgoing: message.isOutgoing),
          borderRadius: BorderRadius.circular(MeshRadii.sm),
          border: Border(
            left: BorderSide(color: colorScheme.primary, width: 3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.chat_replyTo(message.replyToSenderName ?? ''),
              style: TextStyle(
                fontSize: 11 * textScale,
                fontWeight: FontWeight.bold,
                color: McoaThemeStyle.color(context, 'quote_text',
                    isOwnNode ? colorScheme.primary : colorScheme.onSurface,
                    outgoing: message.isOutgoing),
              ),
            ),
            const SizedBox(height: 2),
            contentPreview,
          ],
        ),
      ),
    );
  }

  Widget _buildReactionsDisplay(ChannelMessage message) {
    final scheme = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: message.reactions.entries.map((entry) {
        final emoji = entry.key;
        final count = entry.value.length;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(MeshRadii.pill),
            border: Border.all(color: scheme.outlineVariant, width: 1),
          ),
          child: InkWell(
            onTap: () => _showReactionsReport(message),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  emoji,
                  style: MeshTheme.emoji(fontSize: 16),
                  textHeightBehavior: const TextHeightBehavior(
                    applyHeightToFirstAscent: false,
                    applyHeightToLastDescent: false,
                  ),
                ),
                if (count > 1) ...[
                  const SizedBox(width: 4),
                  Text(
                    '$count',
                    style: MeshTheme.mono(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurface,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  void _showReactionsReport(ChannelMessage message) {
    final scheme = Theme.of(context).colorScheme;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.reaction_report),
        content: SizedBox(
          width: double.maxFinite,
          child: Scrollbar(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(vertical: 4),
              children: message.reactionList().map((reaction) {
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(MeshRadii.pill),
                      border: Border.all(
                        color: scheme.outlineVariant,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          reaction.emoji,
                          style: MeshTheme.emoji(fontSize: 16),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            reaction.senderName ??
                                context.l10n.reaction_unknownSender,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPoiMessage(
    BuildContext context,
    MarkerPayload poi,
    Color textColor,
    double textScale,
    String senderName, {
    bool isRemoval = false,
    Widget? trailing,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(
            isRemoval
                ? Icons.location_off_outlined
                : Icons.location_on_outlined,
            color: textColor,
          ),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          onPressed: () {
            // The message's own name, as the map keys its pins: our own
            // message carries the name it went out under.
            final fromName = senderName;
            final key = buildSharedMarkerKey(
              sourceId: 'channel:${widget.channel.index}',
              label: poi.label,
              fromName: fromName,
              flags: poi.flags,
              isChannel: true,
            );
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MapScreen(
                  highlightPosition: poi.position,
                  highlightLabel: poi.label,
                  highlightMarkerKey: key,
                ),
              ),
            );
          },
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isRemoval
                    ? context.l10n.chat_poiRemoved
                    : context.l10n.chat_poiShared,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 14 * textScale,
                ),
              ),
              if (poi.label.isNotEmpty)
                Text(
                  poi.label,
                  style: TextStyle(color: textColor, fontSize: 12 * textScale),
                ),
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 4), trailing],
      ],
    );
  }

  /// The image codec, or null when it is not registered (screen tests).
  ImageCodecService? get _imageCodec {
    try {
      return context.read<ImageCodecService>();
    } on ProviderNotFoundException {
      return null;
    }
  }

  /// Whether the image codec model is currently downloading.
  ///
  /// The image button must stay hidden while the model downloads: an encode
  /// cannot start until the weights are on disk, and the preview sheet would
  /// have nothing to show but a spinner.
  bool get _imageCodecDownloading {
    try {
      return context.watch<ImageCodecService>().isDownloading;
    } on ProviderNotFoundException {
      return false;
    }
  }

  /// Takes no [BuildContext]: it uses the [State]'s own, so the `mounted`
  /// checks around each `await` are the ones that actually govern it.
  Future<void> _showImageSendPreview() async {
    final codec = _imageCodec;
    final available = await ensureImageSendAvailable(
      context,
      codec: codec,
      statusReason: codec?.statusReason,
    );
    if (!mounted || !available || codec == null) return;
    final connector = context.read<MeshCoreConnector>();

    // The picked bytes are kept past the preview on purpose: the sender's own
    // bubble renders from them (see [_registerOutgoingImage]). The bitstream
    // cannot serve: turning it back into pixels is a ~2.16 GiB, ~1 s decode
    // of an image the sender is already holding.
    final file_selector.XFile? picked;
    try {
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        picked = await image_picker.ImagePicker().pickImage(
          source: image_picker.ImageSource.gallery,
          requestFullMetadata: false,
        );
      } else {
        picked = await file_selector.openFile(
          acceptedTypeGroups: const [
            file_selector.XTypeGroup(
              label: 'Images',
              extensions: ['png', 'jpg', 'jpeg', 'webp'],
            ),
          ],
        );
      }
    } on Exception catch (e) {
      debugPrint('image pick failed: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.chat_imagePickFailed)),
      );
      return;
    }
    if (picked == null) return; // cancelled at the picker

    final Uint8List sourceBytes;
    final int originalFileBytes;
    try {
      sourceBytes = await picked.readAsBytes();
      // XFile.length() is the on-disk size shown against the transmitted size,
      // and unlike dart:io it also works on web.
      originalFileBytes = await picked.length();
    } on Exception catch (e) {
      debugPrint('image read failed: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.chat_imagePickFailed)),
      );
      return;
    }

    if (!mounted) return;
    final result = await showImageSendPreviewSheet(
      context: context,
      imageBytes: sourceBytes,
      originalFileBytes: originalFileBytes,
      codec: codec,
    );
    if (result == null) return; // cancelled at the preview
    if (!mounted) return;
    await _sendImage(connector, result, sourceBytes: sourceBytes);
  }

  /// Chunks [result] and puts it on the channel as GRP_DATA packets.
  ///
  /// Chunk geometry, CRC and parity all come from [buildImageChunks] \u2014 the
  /// single source of truth for the wire format \u2014 and the blobs go out through
  /// [MeshCoreConnector.sendImageChunks] as one list, so the connector owns the
  /// inter-chunk pacing and the whole image sits inside one scoped send.
  ///
  /// [sourceBytes] is the original picked file. It is only ever used to draw
  /// the sender's own bubble; nothing about the transmission depends on it.
  Future<void> _sendImage(
    MeshCoreConnector connector,
    ImageSendPreviewResult result, {
    required Uint8List sourceBytes,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    if (!connector.supportsChannelData) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.imageSend_deviceUnsupported)),
      );
      return;
    }
    final senderPrefix = connector.imageSenderPrefixForChannel(widget.channel.index);
    if (senderPrefix == null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.imageSend_deviceUnsupported)),
      );
      return;
    }

    // The codec stretched the whole frame into a square, which the receiver
    // cannot undo from pixels alone. Naming the source shape here costs no
    // extra bytes -- it rides in spare bits of the metadata byte -- and lets
    // the receiver letterbox back. Our own entry is given the same code, or
    // the sender would be the one person seeing the picture squashed.
    final aspectCode = await _aspectCodeOf(sourceBytes);

    final ImageChunkSet chunkSet;
    try {
      final q0 = connector.mcoY3(widget.channel.index);
      chunkSet = buildImageChunks(
        payload: result.payload,
        metadata: ImageStreamMetadata(
          rate: result.rate,
          squareSize: kImageCodecSquareSize,
          aspectCode: aspectCode,
        ),
        senderPrefix: senderPrefix,
        imgId: _imageIds.next(),
        parity: result.includeParity && q0 == kImageChunkBlobBytes,
        maxBlobBytes: q0,
      );
    } on ArgumentError {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.imageSend_tooLarge)),
      );
      return;
    }

    // Pace on the measured per-packet airtime when the radio parameters are
    // known; fall back to the base gap when they are not, rather than
    // hammering the channel back-to-back.
    final total = result.airtime;
    final perPacket = total == null
        ? Duration.zero
        : Duration(
            microseconds: total.inMicroseconds ~/
                (result.packetCount == 0 ? 1 : result.packetCount),
          );

    setState(() {
      _imageSendTotal = chunkSet.blobs.length;
      _imageSendSent = 0;
    });
    try {
      final sent = await connector.sendImageChunks(
        chunkSet.blobs,
        channelIndex: widget.channel.index,
        interChunkDelay: imageSendChunkGap(perPacket),
        onProgress: (sentChunks, totalChunks) {
          if (!mounted) return;
          setState(() => _imageSendSent = sentChunks);
        },
      );
      // Register before the snack bar, so the bubble is on screen by the time
      // the confirmation appears rather than a frame behind it.
      if (sent) {
        await _registerOutgoingImage(
          result: result,
          chunkSet: chunkSet,
          senderPrefix: senderPrefix,
          sourceBytes: sourceBytes,
          aspectCode: aspectCode,
          connector: connector,
        );
      }
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            sent
                ? l10n.imageSend_sentConfirmation(chunkSet.blobs.length)
                : l10n.imageSend_deviceUnsupported,
          ),
        ),
      );
    } on Exception catch (error) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.imageSend_sendFailed('$error'))),
      );
    } finally {
      if (mounted) {
        setState(() {
          _imageSendTotal = 0;
          _imageSendSent = 0;
        });
      }
    }
  }

  /// Puts the image the user just sent into [ReceivedImageStore] so it appears
  /// in their own transcript.
  ///
  /// GRP_DATA is not echoed back to the sender and an image is not a
  /// [ChannelMessage], so without this the sender sees a "sent" snack bar and
  /// an otherwise empty conversation. Reuse the selected reconstruction in
  /// the receiver-preview cache; if unavailable, retain the manual-decode
  /// placeholder and original photo. No new inference is queued here.
  ///
  /// Best effort throughout: a failure here has already been preceded by a
  /// successful transmission, so it must not turn into an error the user sees.
  Future<void> _registerOutgoingImage({
    required ImageSendPreviewResult result,
    required ImageChunkSet chunkSet,
    required int senderPrefix,
    required Uint8List sourceBytes,
    required int aspectCode,
    required MeshCoreConnector connector,
  }) async {
    final ReceivedImageStore store;
    try {
      store = context.read<ReceivedImageStore>();
    } on ProviderNotFoundException {
      return; // screen test without the store
    }
    final previewPng = await _squarePreviewPng(sourceBytes);
    if (previewPng == null) return;
    // Resolved the same way a text message's region line is, so the two agree
    // on a channel whose region comes from the node's default scope.
    final region = await connector.outgoingChannelRegionLabel(
      widget.channel.index,
    );
    try {
      final registered = await store.registerOutgoing(
        channelIndex: widget.channel.index,
        channelId: widget.channel.storageId,
        // The same 16 bits the chunk header carries, so the entry keys the
        // same way an inbound one would.
        senderPrefix: senderPrefix,
        imgId: chunkSet.imgId,
        previewPng: previewPng,
        receiverPreviewPng: result.previewPng,
        // The very bytes the recipients decode, so our own preview of their
        // view cannot drift from what they actually get.
        bitstream: result.payload,
        rate: aeicRatePointForUi(result.rate),
        chunkCount: chunkSet.dataChunkCount,
        // The stored crop is the stretched square, exactly as the recipients
        // get it, so our bubble has to undo the stretch the same way theirs
        // does.
        aspectCode: aspectCode,
        region: region,
        regionInfoAvailable: true,
      );
      await connector.syncImageTxPowerBoost(registered);
      await connector.syncImageDirectProgress(registered);
    } on Exception catch (error) {
      debugPrint('outgoing image registration failed: $error');
    }
  }

  /// The [kImageAspectCodes] entry matching [imageBytes]'s shape.
  ///
  /// Decodes only to read the dimensions. Falls back to "unknown" (rendered
  /// square) rather than guessing, because asserting the wrong shape would
  /// letterbox the receiver's copy incorrectly and look like a codec bug.
  static Future<int> _aspectCodeOf(Uint8List imageBytes) async {
    ui.Image? image;
    try {
      final codec = await ui.instantiateImageCodec(imageBytes);
      image = (await codec.getNextFrame()).image;
      return imageAspectCodeFor(image.width, image.height);
    } on Exception catch (error) {
      debugPrint('aspect probe failed: $error');
      return kImageAspectUnknown;
    } finally {
      image?.dispose();
    }
  }

  /// [imageBytes] stretched to 512x512, as PNG.
  ///
  /// This is what the preview sheet showed (`BoxFit.fill` on a 1:1 box is
  /// exactly the stretch the codec applies) and what the codec actually
  /// encoded, so the sender's bubble matches both. Deliberately not a decode of the
  /// bitstream: that would cost ~2.16 GiB and ~1 s to reproduce, less well, an
  /// image this device is already holding in memory.
  ///
  /// Returns null rather than throwing on an undecodable source; the send has
  /// already happened by the time this runs.
  static Future<Uint8List?> _squarePreviewPng(Uint8List imageBytes) async {
    ui.Image? source;
    ui.Image? square;
    try {
      final codec = await ui.instantiateImageCodec(imageBytes);
      source = (await codec.getNextFrame()).image;
      final dst = kImageCodecSquareSize.toDouble();
      final recorder = ui.PictureRecorder();
      ui.Canvas(recorder).drawImageRect(
        source,
        // Whole frame, matching _toSquareRgb in image_codec_service.dart. If
        // one of these two is a crop and the other a stretch, the sender's
        // bubble silently stops matching what the receiver sees.
        ui.Rect.fromLTWH(
          0,
          0,
          source.width.toDouble(),
          source.height.toDouble(),
        ),
        ui.Rect.fromLTWH(0, 0, dst, dst),
        ui.Paint()..filterQuality = ui.FilterQuality.medium,
      );
      square = await recorder.endRecording().toImage(
        kImageCodecSquareSize,
        kImageCodecSquareSize,
      );
      final data = await square.toByteData(format: ui.ImageByteFormat.png);
      return data?.buffer.asUint8List();
    } on Exception catch (error) {
      debugPrint('outgoing image preview render failed: $error');
      return null;
    } finally {
      source?.dispose();
      square?.dispose();
    }
  }

  /// Received/sent AEIC images for this channel, as transcript rows.
  ///
  /// Returns nothing when [ReceivedImageStore] is not registered, so a screen
  /// test without the provider still renders.
  /// [context] must be the context of the element currently building (the
  /// `Consumer` builder's, not the `State`'s), because `watch` asserts on that.
  /// The transcript's rows, newest first. The order is memoised on the
  /// message list object, its length and its two end ids, and on the image
  /// store's version: the merge of messages and images and the sort by
  /// arrival used to run on every rebuild of the transcript, relays
  /// included. When filtering uses placeholders, also memoise grouping for
  /// the immutable display snapshot supplied by the connector.
  List<_ChannelChatRow> _transcriptRowsFor(
    BuildContext context,
    List<ChannelMessage> messages, {
    required bool groupFiltered,
    required MeshCoreConnector connector,
  }) {
    ReceivedImageStore? store;
    if (kImageCodecFeatureAvailable) {
      try {
        store = context.watch<ReceivedImageStore>();
      } on ProviderNotFoundException {
        store = null;
      }
    }
    if (!identical(store, _watchedImageStore)) {
      _watchedImageStore?.removeListener(_onImageStoreChanged);
      _watchedImageStore = store;
      store?.addListener(_onImageStoreChanged);
      _imageStoreVersion++;
    }
    // A link in the identity table changes which images are the channel's.
    final imageVersion = Object.hash(
      _imageStoreVersion,
      _showBookmarkedOnly,
      ChannelIdentities.instance.revision,
    );
    var order = _transcriptOrder;
    if (order == null ||
        !order.matches(messages, imageVersion, widget.channel.index)) {
      // The channel's images are those stamped with the IDs of its identity
      // group; the slot names only those written before the IDs existed.
      final images = store == null || _showBookmarkedOnly
          ? const <ReceivedImageEntry>[]
          : store.entriesForChannelIds(
              _imageChannelIds(),
              unstampedSlot: widget.channel.index,
            );
      order = _TranscriptOrder.build(
        messages: messages,
        images: images,
        imageVersion: imageVersion,
        channelIndex: widget.channel.index,
      );
      _transcriptOrder = order;
    }
    if (!groupFiltered) {
      _filteredRowsMemo.clear();
      return _withChessRows(context, order.rows(messages));
    }

    final channelName = connector.channelDisplayName(widget.channel.index);
    final blocked = BlockedSenders.instance;
    final unreadAnchor = _unreadDividerMessageId;
    final key = (order, unreadAnchor, blocked.revision, channelName);
    return _withChessRows(context, _filteredRowsMemo.of(
      key,
      () => groupAdjacentFilteredRows(
        key.$1.rows(messages),
        isFiltered: (row) {
          final message = row.message;
          return message != null &&
              message.isFiltered &&
              !message.isLegacyBlocked &&
              !blocked.hidesStoredMessage(message, channelName);
        },
        canJoin: (newer, older) =>
            newer.id != unreadAnchor &&
            isSameChatDay(newer.receivedAt, older.receivedAt),
        buildGroup: (members) => _ChannelChatRow(
          message: members.first.message,
          filteredGroup: [for (final member in members) member.message!],
        ),
      ),
    ));
  }

  List<_ChannelChatRow> _withChessRows(BuildContext context, List<_ChannelChatRow> rows) {
    final service = context.watch<ChessService?>();
    final id = widget.channel.storageId;
    final visible = context.select<AppSettingsService, bool>((s) => s.gameNoticesVisible(id));
    if (service == null || id == null || !visible || _showBookmarkedOnly) { return rows; }
    final notices = chessChannelNotices(service.gamesForChannel(id));
    if (notices.isEmpty) { return rows; }
    return [
      for (final slot in mergeChannelTimeline(
        rows: [for (final row in rows) ChannelTimelineRow(at: row.receivedAt, id: row.id)],
        notices: notices,
      ))
        if (slot.notice case final notice?) _ChannelChatRow(notice: notice)
        else rows[slot.layoutIndex!],
    ];
  }

  List<Key> _indexTranscriptRows(List<_ChannelChatRow> rows) {
    final rowKeys = <Key>[];
    final liveKeys = <Object>{};
    final indexByKey = <Key, int>{};
    final occurrencesById = <String, int>{};
    Map<String, GlobalKey>? groupMessageKeys;
    for (final row in rows) {
      final occurrence = occurrencesById.update(
        row.id,
        (n) => n + 1,
        ifAbsent: () => 0,
      );
      final Object identity = occurrence == 0 ? row.id : (row.id, occurrence);
      final group = row.filteredGroup;
      final Key key;
      if (occurrence == 0 || group != null) {
        liveKeys.add(identity);
        final anchor = _messageKeys.putIfAbsent(identity, GlobalKey.new);
        key = anchor;
        if (group != null) {
          // Every member resolves to this visible anchor. Keep the first
          // occurrence in display order when history contains duplicate IDs.
          for (var i = 1; i < group.length; i++) {
            final id = group[i].messageId;
            final memberOccurrence = occurrencesById.update(
              id,
              (n) => n + 1,
              ifAbsent: () => 0,
            );
            if (memberOccurrence == 0) {
              (groupMessageKeys ??= {})[id] = anchor;
            }
          }
        }
      } else {
        key = ValueKey(identity);
      }
      indexByKey[key] = rowKeys.length;
      rowKeys.add(key);
    }
    _messageKeys.removeWhere((identity, _) => !liveKeys.contains(identity));
    _groupMessageKeys = groupMessageKeys ?? const {};
    _transcriptIndexByKey = indexByKey;
    return rowKeys;
  }

  Set<String> _imageChannelIds() {
    final identity = ChannelIdentity.of(widget.channel);
    if (identity == null) return const {};
    return {
      for (final member in ChannelIdentities.instance.membersOf(identity))
        member.pskId,
    };
  }

  void _onImageStoreChanged() => _imageStoreVersion++;

  /// Bubble for one AEIC image, following the GIF-message precedent: minimal
  /// chrome, the renderer owns every state (receiving / decoding / failed) and
  /// the mandatory AI-reconstruction label.
  Widget _buildImageBubble(
    ReceivedImageEntry entry,
    double textScale,
    AppSettingsService settingsService,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final settings = settingsService.settings;
    final enableTimeSeconds = settings.enableTimeSeconds;
    final isOutgoing = entry.isOutgoing;
    final bubbleTheme = MeshBubbleTheme.of(context);
    final textColor = McoaThemeStyle.color(
      context,
      'text',
      isOutgoing ? bubbleTheme.meInk : scheme.onSurface,
      outgoing: isOutgoing,
    );
    final metaColor = McoaThemeStyle.color(
      context,
      'badges',
      textColor.withValues(alpha: 0.65),
      outgoing: isOutgoing,
    );
    final boost = context.read<MeshCoreConnector>().imageTxPowerBoost(entry);
    final resend = isOutgoing
        ? context.read<MeshCoreConnector>().imageResendProgress(
            entry.channelIndex,
            entry.senderPrefix,
            entry.imgId,
            entry.firstSeen,
          )
        : null;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: isOutgoing
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isOutgoing) ...[
            _buildAvatar(_imageSenderLabel(entry)),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: ReceivedImageActions(
              entry: entry,
              store: context.read<ReceivedImageStore>(),
              child: McoaChatBubbleBox(
                outgoing: isOutgoing,
                metadataVisible: settings.enableMessageTracing,
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: McoaThemeStyle.color(
                    context,
                    'background',
                    isOutgoing ? bubbleTheme.me : scheme.surfaceContainerLow,
                    outgoing: isOutgoing,
                  ),
                  borderRadius: BorderRadius.circular(MeshRadii.lg),
                  border: Border.all(
                    color: McoaThemeStyle.color(
                      context,
                      'border',
                      isOutgoing ? bubbleTheme.meBorder : scheme.outlineVariant,
                      outgoing: isOutgoing,
                    ),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!isOutgoing)
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 8,
                          top: 4,
                          bottom: 4,
                        ),
                        child: Text(
                          _imageSenderLabel(entry),
                          style: TextStyle(
                            fontSize: 13 * textScale,
                            fontWeight: FontWeight.w700,
                            color: textColor,
                          ),
                        ),
                      ),
                    ReceivedImageMessage(
                      streamId: entry.streamId,
                      isOutgoing: isOutgoing,
                      fallbackTextColor: textColor,
                      captionFontSize: 10 * textScale,
                      strings: _receivedImageStrings(context),
                      // The placeholder's "no model installed" tap lands here.
                      // `focusImageMessages` scrolls straight to the image block
                      // It sits below six other sections, so the plain screen
                      // would open at the top with no sign of what was tapped for.
                      onOpenCodecSettings: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              const AppSettingsScreen(focusImageMessages: true),
                        ),
                      ),
                    ),
                    if (settings.enableMessageTracing &&
                        (McoaThemeStyle.of(
                              context,
                            ).separateMetadataFor(isOutgoing) ||
                            (!isOutgoing &&
                                McoaThemeStyle.of(
                                      context,
                                    ).incomingMetadataSpacing >
                                    0)))
                      McoaMessageMetadataSpacing(
                        height: isOutgoing
                            ? 0
                            : McoaThemeStyle.of(
                                context,
                              ).incomingMetadataSpacing.toDouble(),
                        metadataTopPadding: McoaThemeStyle.of(
                          context,
                        ).metadataTopPaddingFor(isOutgoing).toDouble(),
                        messageBottomPadding:
                            McoaThemeStyle.of(
                              context,
                            ).separateMetadataFor(isOutgoing)
                            ? 4
                            : 0,
                      ),
                    if (settings.enableMessageTracing &&
                        settings.showMessageRegion)
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 8,
                          right: 8,
                          bottom: 3,
                        ),
                        child: Text(
                          context.l10n.channels_messageRegion(
                            _imageRegionLabel(entry),
                          ),
                          style: MeshTheme.mono(
                            fontSize: 10 * textScale,
                            color: metaColor,
                          ),
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                        right: 8,
                        bottom: 4,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _formatTime(
                              context,
                              entry.firstSeen,
                              enableSeconds: enableTimeSeconds,
                            ),
                            style: MeshTheme.mono(
                              fontSize: 10 * textScale,
                              color: metaColor,
                            ),
                          ),
                          if (settings.enableMessageTracing)
                            ..._imagePacketRepeats(entry, textScale, metaColor),
                          if (resend != null ||
                              entry.sentWithTxPowerBoost ||
                              boost != null)
                            MessageResendBadge(
                              resends: resend?.resends ?? 0,
                              pending: resend != null,
                              showAttempts: resend != null,
                              color: metaColor,
                              textScale: textScale,
                              boosted:
                                  entry.sentWithTxPowerBoost || boost != null,
                              withLna:
                                  entry.sentWithAdaptiveLna ||
                                  boost?.withLna == true,
                            ),
                        ],
                      ),
                    ),
                    if (entry.isOutgoing && entry.directTotalSteps > 0)
                      Padding(padding: const EdgeInsets.fromLTRB(8, 2, 8, 4),
                        child: AeicDirectProgressBar(entry: entry, color: metaColor)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// The region line of an image bubble, worded like a text message's.
  ///
  /// Only our own sends carry one: the chunk frames of an incoming image hold
  /// neither a path nor a scope, so there is nothing to resolve, and those read
  /// as unknown rather than claiming the channel's region. There is no
  /// "does not match a known region" case for the same reason — nothing was
  /// resolved to compare.
  String _imageRegionLabel(ReceivedImageEntry entry) {
    final region = entry.region?.trim();
    if (region != null && region.isNotEmpty) return region;
    if (!entry.regionInfoAvailable) {
      return context.l10n.channels_messageRegionUnknown;
    }
    return context.l10n.channels_messageRegionEmpty;
  }

  /// The per-packet repeat counters, as a tail for the time row.
  ///
  /// An image has no single packet to count repeats on the way a text
  /// message does: every chunk travels as its own frame and is repeated on
  /// its own. The counts are therefore listed in packet order — one value
  /// per chunk, including the ones nobody repeated, so a position that stays
  /// at zero is visible rather than missing. Parity rides one index past the
  /// data chunks and is appended only when it was actually heard.
  List<Widget> _imagePacketRepeats(
    ReceivedImageEntry entry,
    double textScale,
    Color metaColor,
  ) {
    if (!entry.isOutgoing || entry.totalChunks <= 0) {
      return const <Widget>[];
    }
    final repeats = entry.chunkRepeats;
    int countFor(int index) => index < repeats.length ? repeats[index] : 0;
    final counts = <int>[
      for (var i = 0; i < entry.totalChunks; i++) countFor(i),
      if (countFor(entry.totalChunks) > 0) countFor(entry.totalChunks),
    ];
    return <Widget>[
      const SizedBox(width: 6),
      Icon(Icons.repeat, size: 11 * textScale, color: metaColor),
      const SizedBox(width: 2),
      Text(
        counts.join('\u00b7'),
        style: MeshTheme.mono(fontSize: 10 * textScale, color: metaColor),
      ),
    ];
  }

  /// GRP_DATA carries no sender name, only the 2-byte public-key prefix the
  /// chunk header stamps, so resolve that against the contact list and fall
  /// back to the raw prefix only when nobody matches.
  ///
  /// Two bytes is 65,536 values, so a collision between two known contacts is
  /// possible. When it happens the sender is genuinely ambiguous and naming
  /// either one would be a guess, so the prefix is shown instead.
  String _imageSenderLabel(ReceivedImageEntry entry) {
    final hex = entry.senderPrefix.toRadixString(16).padLeft(4, '0');
    final connector = context.read<MeshCoreConnector>();
    if (entry.isOutgoing) return connector.selfName ?? context.l10n.receivedImage_senderPrefix(hex);
    final matches = connector.contacts
        .where((c) => c.publicKeyHex.toLowerCase().startsWith(hex))
        .toList();
    if (matches.length == 1) return matches.single.name;
    return context.l10n.receivedImage_senderPrefix(hex);
  }

  void _showGifPicker(BuildContext context) {
    showMeshSheet<void>(
      context,
      builder: (context) => GifPicker(
        onGifSelected: (gifId) {
          _textController.text = GifHelper.encodeGif(gifId);
        },
      ),
    );
  }

  void _insertTextIntoComposer(String text) {
    final value = _textController.value;
    final selection = value.selection;
    final range = selection.isValid
        ? selection
        : TextSelection.collapsed(offset: value.text.length);
    final nextText = value.text.replaceRange(range.start, range.end, text);
    final nextOffset = range.start + text.length;
    _textController.value = TextEditingValue(
      text: nextText,
      selection: TextSelection.collapsed(offset: nextOffset),
    );
    _textFieldFocusNode.requestFocus();
  }

  void _insertSelfContact(MeshCoreConnector connector) {
    final publicKey = connector.selfPublicKey;
    if (publicKey == null || publicKey.isEmpty) return;
    _insertTextIntoComposer(
      formatContactShareText(
        publicKey: publicKey,
        type: advTypeChat,
        name: connector.selfName ?? connector.deviceDisplayName,
      ),
    );
  }

  Future<void> _insertMyLocation(MeshCoreConnector connector) async {
    final location = await connector.refreshSelfLocation();
    if (!mounted || location == null) return;
    _insertTextIntoComposer(
      '${location.latitude.toStringAsFixed(6)},'
      '${location.longitude.toStringAsFixed(6)}',
    );
  }

  Future<void> _pickAndInsertLocationFromMap() async {
    final location = await Navigator.push<LatLng>(
      context,
      MaterialPageRoute(
        builder: (context) => const MapScreen(locationPickerMode: true),
      ),
    );
    if (!mounted || location == null) return;
    _insertTextIntoComposer(
      '${location.latitude.toStringAsFixed(6)},'
      '${location.longitude.toStringAsFixed(6)}',
    );
  }

  /// Opens the contacts list filtered to [senderName], so tapping the author
  /// of a channel message leads to that person's contact entry. The name is
  /// all a channel message carries, so this is a search rather than a direct
  /// jump: several contacts may share it, or none may exist yet.
  void _openContactsForSender(String senderName) =>
      ContactsScreen.openWithSearch(context, senderName);

  Future<void> _pickAndInsertContact() async {
    final contact = await Navigator.push<Contact>(
      context,
      MaterialPageRoute(
        builder: (_) => const ContactsScreen(
          selectionMode: true,
          includeAdditionalIdentities: true,
        ),
      ),
    );
    if (contact == null || !mounted) return;
    _insertTextIntoComposer(formatContactShareTextForContact(contact));
  }

  Future<void> _showCanvasEditor(
    int maxTextChars, {
    MCOImage? initialImage,
    Uint8List? initialImageBytes,
    int? initialImageWidth,
    int? initialImageHeight,
    PaletteProfile? initialPaletteProfile,
  }) async {
    final result = await Navigator.push<CanvasEditorResult>(
      context,
      MaterialPageRoute(
        builder: (context) => CanvasEditorScreen(
          maxTextChars: maxTextChars,
          maxBinaryPayloadBytes: ChannelBinaryDataHelper.canSend
              ? _maxChannelBinaryPayloadBytes(
                  context.read<AppSettingsService>().settings,
                )
              : null,
          binarySenderName: context.read<MeshCoreConnector>().channelSendName(
            widget.channel.index,
          ),
          initialImage: initialImage,
          initialImageBytes: initialImageBytes,
          initialImageWidth: initialImageWidth,
          initialImageHeight: initialImageHeight,
          initialPaletteProfile: initialPaletteProfile,
          replyTargetName: _replyingToMessage?.senderName,
          replyTimestamp: _replyingToMessage == null
              ? null
              : _replyingToMessage!.containerTimestamp ??
                    _replyingToMessage!.timestamp.millisecondsSinceEpoch ~/
                        1000,
        ),
      ),
    );
    if (result == null || result.text.isEmpty) return;
    if (!mounted) return;
    final encodedText = result.text;
    _textController.text = encodedText;
    _textController.selection = TextSelection.collapsed(
      offset: encodedText.length,
    );
    await _sendMessage(
      skipTranslation: true,
      skipReplyContext: true,
      embeddedReplyTarget: result.encodedImageV4 == null
          ? null
          : _replyingToMessage,
      mcoImageV3: result.mcoImageV3,
    );
  }

  Future<void> _attachIpfsLink(MeshCoreConnector connector) async {
    if (_ipfsUploading || connector.isOfflineMode || !connector.isConnected) return;
    setState(() => _ipfsUploading = true);
    try {
      final settings = context.read<AppSettingsService>().settings;
      bool draftFits(String draft) {
        // Reply/compression settings may change while the picker/upload is open.
        _composerEncodingMemo = null;
        final encoding = _composerEncoding(connector, draft.trim(), usesChannelEncoding: true);
        final currentSettings = context.read<AppSettingsService>().settings;
        final bytes = encoding.binaryPayloadBytes ?? utf8.encode(encoding.outboundText).length;
        final limit = encoding.binaryPayloadBytes == null
            ? _maxChannelInputBytes(connector, currentSettings)
            : _maxChannelBinaryPayloadBytes(currentSettings);
        return bytes <= limit;
      }
      await attachIpfsLinkToDraft(
        context: context,
        controller: _textController,
        focusNode: _textFieldFocusNode,
        maxBytes: _maxChannelInputBytes(connector, settings),
        encodeOutbound: (text) => text,
        draftFits: draftFits,
        composeDraft: (link, draft) {
          // Keep the editable exact-quote header at the beginning of the
          // composer; only its body receives the uploaded link.
          final prefix = _composerReply(draft)?.prefix ?? '';
          return '$prefix${composeIpfsLinkDraft(
            messageUrl: link,
            existingText: draft.substring(prefix.length),
          )}';
        },
      );
    } finally {
      if (mounted) setState(() => _ipfsUploading = false);
    }
  }

  Future<void> _showMcoImageGallery(int maxTextChars) async {
    final result = await showModalBottomSheet<MCOImageGalleryResult>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const MCOImageGalleryScreen(),
    );
    if (result == null || !mounted) return;
    if (result.action == MCOImageGalleryAction.edit) {
      await _openGalleryItemInCanvas(maxTextChars, result.item);
      return;
    }
    await _sendGalleryItem(result.item);
  }

  Future<void> _openGalleryItemInCanvas(
    int maxTextChars,
    MCOImageGalleryItem item,
  ) async {
    final useRasterOriginal = item.showPngFallback && !item.originalIsLottie;
    final image = useRasterOriginal ? null : item.tryDecodeImage();
    await _showCanvasEditor(
      maxTextChars,
      initialImage: image,
      initialImageBytes: image == null && !item.originalIsLottie
          ? item.pngBytes
          : null,
      initialImageWidth: item.width,
      initialImageHeight: item.height,
      initialPaletteProfile: item.paletteProfile,
    );
  }

  Future<void> _sendGalleryItem(MCOImageGalleryItem item) async {
    final connector = context.read<MeshCoreConnector>();
    final settings = context.read<AppSettingsService>().settings;
    final text = item.textPayload;
    final binaryPayloadBytes = _channelBinaryPayloadBytes(connector, text);
    final payloadBytes =
        binaryPayloadBytes ??
        utf8
            .encode(
              connector.prepareChannelOutboundText(widget.channel.index, text),
            )
            .length;
    final maxBytes = binaryPayloadBytes == null
        ? _maxChannelInputBytes(connector, settings)
        : _maxChannelBinaryPayloadBytes(settings);
    if (payloadBytes > maxBytes) {
      showDismissibleSnackBar(
        context,
        content: Text(
          context.l10n.chat_canvasCannotSend(payloadBytes - maxBytes),
        ),
        backgroundColor: Theme.of(context).colorScheme.errorContainer,
      );
      return;
    }
    _textController.text = text;
    _textController.selection = TextSelection.collapsed(offset: text.length);
    await _sendMessage(skipTranslation: true, skipReplyContext: true);
  }

  Widget _buildAvatar(String senderName) {
    final initial = _getFirstCharacterOrEmoji(senderName);
    final color = _getColorForName(senderName);

    return CircleAvatar(
      radius: 18,
      backgroundColor: color.withValues(alpha: 0.2),
      child: Text(
        initial,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  String _getFirstCharacterOrEmoji(String name) {
    if (name.isEmpty) return '?';

    final emoji = firstEmoji(name);
    if (emoji != null) return emoji;

    final runes = name.runes.toList();
    if (runes.isEmpty) return '?';
    return String.fromCharCode(runes[0]).toUpperCase();
  }

  Color _getColorForName(String name) {
    // Generate a consistent color based on the name hash
    final hash = name.hashCode;
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.pink,
      Colors.teal,
      Colors.indigo,
      Colors.cyan,
      Colors.amber,
      Colors.deepOrange,
    ];

    return colors[hash.abs() % colors.length];
  }

  Widget _buildReplyBanner(double textScale) {
    final message = _replyingToMessage!;
    final scheme = Theme.of(context).colorScheme;
    final parsedContent = _parsedMessageContent(
      cacheKey: 'body:${message.messageId}',
      text: message.text,
    );
    final mcoImageMetadata = parsedContent.mcoImageMetadata;
    final mcoImage = mcoImageMetadata.image;
    final unsupportedMcoImageVersion = mcoImageMetadata.unsupportedVersion;
    final unknownAppData = parsedContent.unknownAppData;
    final previewTextColor = scheme.onSecondaryContainer.withValues(alpha: 0.7);

    Widget preview;
    if (mcoImage != null) {
      preview = LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth;
          const maxHeight = 70.0;
          final aspectRatio = mcoImage.width / mcoImage.height;
          var width = maxWidth;
          var height = width / aspectRatio;
          if (height > maxHeight) {
            height = maxHeight;
            width = height * aspectRatio;
          }
          return Align(
            alignment: Alignment.centerLeft,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                width: width,
                height: height,
                child: MCOImageOriginalOrFallback(
                  text: message.text,
                  image: mcoImage,
                  maxSize: width > height ? width : height,
                  forceLora: _mcoForceLora(
                    message.messageId,
                    context
                        .watch<AppSettingsService>()
                        .settings
                        .showMcoImagePackReplacements,
                  ),
                ),
              ),
            ),
          );
        },
      );
    } else if (unsupportedMcoImageVersion != null) {
      preview = _buildUnsupportedMcoImageMessage(
        context,
        unsupportedMcoImageVersion,
        mcoImageMetadata.currentMaxSupportedVersion,
        previewTextColor,
        textScale,
      );
    } else if (unknownAppData != null) {
      preview = _buildUnknownAppDataMessage(context, unknownAppData, previewTextColor, textScale);
    } else {
      preview = Text(
        message.text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 11 * textScale, color: previewTextColor),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        border: Border(
          bottom: BorderSide(color: scheme.outlineVariant, width: 1),
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.reply, size: 18, color: scheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.chat_replyingTo(message.senderName),
                  style: MeshTheme.mono(
                    fontSize: 11 * textScale,
                    fontWeight: FontWeight.w700,
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                preview,
              ],
            ),
          ),
          // The quoted message's region: the reply goes back under it while
          // the chip is on, under the channel's own region when struck out.
          if (message.packetRegion?.isNotEmpty ?? false)
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: InkWell(
                borderRadius: BorderRadius.circular(MeshRadii.xs),
                onTap: () =>
                    setState(() => _useReplyRegion = !_useReplyRegion),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: _useReplyRegion
                        ? scheme.primaryContainer
                        : scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(MeshRadii.xs),
                    border: Border.all(
                      color: _useReplyRegion
                          ? scheme.primary
                          : scheme.outlineVariant,
                    ),
                  ),
                  child: Text(
                    context.l10n.channels_regionSetTo(message.packetRegion!),
                    style:
                        MeshTheme.mono(
                          fontSize: 10 * textScale,
                          color: _useReplyRegion
                              ? scheme.onPrimaryContainer
                              : scheme.onSurfaceVariant,
                        ).copyWith(
                          decoration: _useReplyRegion
                              ? null
                              : TextDecoration.lineThrough,
                        ),
                  ),
                ),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.close, size: 18),
            onPressed: _cancelReply,
            color: Theme.of(context).colorScheme.onSecondaryContainer,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildImageSendProgress(ColorScheme scheme) {
    final total = _imageSendTotal;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        border: Border(
          bottom: BorderSide(color: scheme.outlineVariant, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.imageSend_sendingProgress(_imageSendSent, total),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: total == 0 ? null : _imageSendSent / total,
          ),
        ],
      ),
    );
  }

  Widget _buildMessageComposer(BuildContext context) {
    final connector = context.watch<MeshCoreConnector>();
    if (!connector.isConnected) return const OfflineComposerBar();
    final settings = context.watch<AppSettingsService>().settings;
    final scheme = Theme.of(context).colorScheme;
    final maxBytes = _maxChannelComposerBytes(connector, settings);
    final mediaQuery = MediaQuery.of(context);
    // Shown for a plain-text reply as well, whose mention and quote line sit
    // in the field itself: the banner carries the close button and the
    // region chip, which that line has no room for (Denis, 2026-10-13).
    final showsReplyBanner = _replyingToMessage != null;
    final replyBannerHeight = showsReplyBanner
        ? (_parsedMessageContent(
                    cacheKey: 'body:${_replyingToMessage!.messageId}',
                    text: _replyingToMessage!.text,
                  ).mcoImageMetadata.image !=
                  null
              ? 106.0
              : 64.0)
        : 0.0;
    final maxInputHeight =
        (mediaQuery.size.height -
                mediaQuery.padding.top -
                kToolbarHeight -
                mediaQuery.viewInsets.bottom -
                replyBannerHeight -
                48)
            .clamp(56.0, 240.0)
            .toDouble();
    final usesChannelEncoding =
        connector.isChannelMcmpEnabled(widget.channel.index) ||
        connector.isChannelMCOtxtEnabled(widget.channel.index) ||
        connector.isChannelSmazEnabled(widget.channel.index) ||
        connector.isChannelCyr2LatEnabled(widget.channel.index);

    // One encoding per keystroke: the counter and the echo budget below
    // read the same memo, so the compressor does not run twice.
    _composerEncodingMemo = null;
    String encodeComposerText(String text) {
      final encoding = _composerEncoding(
        connector,
        text,
        usesChannelEncoding: usesChannelEncoding,
      );
      final binaryPayloadBytes = encoding.binaryPayloadBytes;
      if (binaryPayloadBytes != null) {
        return _byteCountPlaceholder(binaryPayloadBytes);
      }
      return encoding.outboundText;
    }

    // Bytes over the length whose echo the RX log still carries, shown in
    // the counter as `(-N)`. Both forms are costed as the firmware builds
    // the packet: group text with the name prefix and the packet header,
    // a binary payload with the data header the counter leaves out. The
    // echo is the first repeater's copy, one hop at the node's hash width.
    int? echoExcessBytes(String text) {
      final encoding = _composerEncoding(
        connector,
        text,
        usesChannelEncoding: usesChannelEncoding,
      );
      final binaryPayloadBytes = encoding.binaryPayloadBytes;
      final plaintextLength = binaryPayloadBytes != null
          ? ChannelEchoRecovery.groupDataPlaintextLength(
              dataBytes: binaryPayloadBytes,
            )
          : ChannelEchoRecovery.groupTextPlaintextLength(
              senderPrefixBytes: channelSenderPrefixBytes(
                connector.channelSendName(widget.channel.index),
              ),
              textBytes: utf8.encode(encoding.outboundText).length,
            );
      return ChannelEchoRecovery.plaintextBytesOverEchoLimit(
        plaintextLength: plaintextLength,
        pathHashWidth: connector.pathHashByteWidth,
        transportCodes: connector.channelSendCarriesTransportCodes(
          widget.channel.index,
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          alignment: Alignment.bottomCenter,
          child: _mentionSuggestions.isEmpty
              ? const SizedBox(width: double.infinity)
              : MentionSuggestionsPanel(
                  contacts: _mentionSuggestions,
                  onSelected: _applyMentionSuggestion,
                ),
        ),
        if (showsReplyBanner)
          Builder(
            builder: (context) {
              final textScale = context.select<ChatTextScaleService, double>(
                (service) => service.scale,
              );
              return _buildReplyBanner(textScale);
            },
          ),
        if (_imageSendTotal > 0) _buildImageSendProgress(scheme),
        MeshseqDraftPreview(controller: _textController),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: McoaThemeStyle.of(context).colors['composer_background'] ?? scheme.surface,
            border: Border(
              top: BorderSide(color: scheme.outlineVariant, width: 1),
            ),
          ),
          child: SafeArea(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /*
                 * Upstream dev places this compact popup in the composer.
                 * MCOa keeps it disabled because ChatAdditionalActionsButton
                 * below opens our complete bottom-sheet actions menu.
                 *
                 * PopupMenuButton<String>(
                 *   icon: const Icon(Icons.add_circle_outline),
                 *   position: PopupMenuPosition.over,
                 *   tooltip: context.l10n.chat_selectSendAction,
                 *   onSelected: (action) {
                 *     switch (action) {
                 *       case 'gif':
                 *         _showGifPicker(context);
                 *         break;
                 *       case 'meshcore-image':
                 *         _showImageSendPreview();
                 *         break;
                 *     }
                 *   },
                 *   itemBuilder: (context) => [
                 *     PopupMenuItem(
                 *       value: 'gif',
                 *       child: Text(context.l10n.chat_sendGif),
                 *     ),
                 *     PopupMenuItem(
                 *       value: 'meshcore-image',
                 *       child: Text(context.l10n.chat_sendImageLora),
                 *     ),
                 *   ],
                 * ),
                 */
                ChatComposerSideAction(
                  child: ChatAdditionalActionsButton(
                    canvasActive: settings.canvasActive,
                    offlineMode: connector.isOfflineMode,
                    onSendSelfContact: () => _insertSelfContact(connector),
                    onSendMyLocation: () =>
                        unawaited(_insertMyLocation(connector)),
                    onSendContact: () => _pickAndInsertContact(),
                    onPickLocationFromMap: () =>
                        unawaited(_pickAndInsertLocationFromMap()),
                    onOpenQuickAnswers: _showQuickAnswersPicker,
                    chessLabelBuilder: () => chessMenuLabel(context, widget.channel),
                    onOpenChess: () {
                      if (mounted) {
                        unawaited(showChessGamesSheet(context, widget.channel));
                      }
                    },
                    onSendGif: () => _showGifPicker(context),
                    onSendIpfs: settings.uploadIpfsEndpoint.trim().isNotEmpty && !_ipfsUploading
                        ? () => unawaited(_attachIpfsLink(connector))
                        : null,
                    onSendImage:
                        kImageCodecFeatureAvailable &&
                            settings.imageMessagesEnabled &&
                            !_imageCodecDownloading
                        ? _showImageSendPreview
                        : null,
                    // Readiness is checked on tap with a reason dialog. A
                    // visible action must not silently ignore every tap.
                    onOpenCanvas: () => _showCanvasEditor(maxBytes),
                    onOpenMcoImageGallery: () => _showMcoImageGallery(maxBytes),
                  ),
                ),
                if (BuildFeatures.llmTranslationEnabled &&
                    settings.translationEnabled)
                  MessageTranslationButton(
                    enabled: settings.composerTranslationEnabled,
                    languageCode: settings.translationTargetLanguageCode,
                    onPressed: _showTranslationOptions,
                  ),
                Expanded(
                  child: ComposerTextBuilder(
                    controller: _textController,
                    builder: (context, composerText) {
                      final gifId = GifHelper.parseGif(composerText);
                      if (gifId != null) {
                        return Focus(
                          autofocus: true,
                          onKeyEvent: (node, event) {
                            if (event is KeyDownEvent &&
                                (event.logicalKey == LogicalKeyboardKey.enter ||
                                    event.logicalKey ==
                                        LogicalKeyboardKey.numpadEnter)) {
                              _sendMessage();
                              return KeyEventResult.handled;
                            }
                            return KeyEventResult.ignored;
                          },
                          child: Row(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: GifMessage(
                                    url:
                                        'https://media.giphy.com/media/$gifId/giphy.gif',
                                    backgroundColor:
                                        scheme.surfaceContainerHighest,
                                    fallbackTextColor: scheme.onSurface
                                        .withValues(alpha: 0.6),
                                    maxSize: 160,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () {
                                  _textController.clear();
                                  _textFieldFocusNode.requestFocus();
                                },
                              ),
                            ],
                          ),
                        );
                      }
                      return ByteCountedTextField(
                        mcoaComposer: true,
                        maxBytes: maxBytes,
                        controller: _textController,
                        focusNode: _textFieldFocusNode,
                        enabled: !connector.isOfflineMode,
                        maxHeight: maxInputHeight,
                        hintText: context.l10n.chat_typeMessage,
                        onSubmitted: (_) => _sendMessage(),
                        extraFormatters:
                            connector.isChannelMcmpEnabled(widget.channel.index)
                            ? [
                                InsertedTextLimiter(
                                  maxInsertedChars: settings.mcmpTextLimit,
                                ),
                              ]
                            : const [],
                        encoder:
                            _replyingToMessage != null || usesChannelEncoding
                            ? encodeComposerText
                            : null,
                        excessBytes: settings.recoverLongPacketEchoes
                            ? echoExcessBytes
                            : null,
                        decoration: InputDecoration(
                          hintText: context.l10n.chat_typeMessage,
                          hintMaxLines: 1,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(MeshRadii.md),
                          ),
                          filled: true,
                          fillColor: scheme.surfaceContainerLow,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 6),
                ChatComposerSideAction(
                  child: ComposerTextBuilder(
                    controller: _textController,
                    builder: (context, composerText) {
                      final hasText = _composerBodyText(
                        composerText,
                      ).trim().isNotEmpty;
                      return ChatComposerSendButton(
                        tooltip: context.l10n.chat_sendMessage,
                        size: 40,
                        iconSize: 20,
                        backgroundColor: hasText
                            ? scheme.primary
                            : scheme.surfaceContainerHighest,
                        foregroundColor: hasText
                            ? scheme.onPrimary
                            : scheme.onSurfaceVariant,
                        onLongPress: connector.isOfflineMode
                            ? null
                            : _showQuickAnswersPicker,
                        onPressed: hasText && !connector.isOfflineMode
                            ? () {
                                HapticFeedback.lightImpact();
                                _sendMessage();
                              }
                            : null,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _applyReplyMention(String text, {String? quoteFragment}) {
    final replyingTo = _replyingToMessage;
    if (replyingTo == null) return text;
    final connector = context.read<MeshCoreConnector>();
    if (connector.channelReplyCarriesContainerAnchor(
      widget.channel.index,
      text.isEmpty ? 'x' : text,
    )) {
      return text;
    }
    return _formatReply(
      senderName: replyingTo.senderName,
      text: text,
      quotedText: replyingTo.text,
      quotedMessageId: replyingTo.messageId,
      quoteFragment: quoteFragment,
    );
  }

  String _formatReply({
    required String senderName,
    required String text,
    required String? quotedText,
    required String? quotedMessageId,
    String? quoteFragment,
  }) {
    final connector = context.read<MeshCoreConnector>();
    final settings = context.read<AppSettingsService>().settings;
    // MCMP v3 and MCOtxt carry their own exact reply anchor, so a text
    // fragment would only waste payload.
    final enabled =
        settings.exactQuote &&
        !connector.channelReplyCarriesContainerAnchor(
          widget.channel.index,
          text,
        );
    return ExactQuoteHelper.formatReply(
      senderName: senderName,
      text: text,
      quotedText: quotedText,
      quotedMessageId: quotedMessageId,
      // Read only when it decides anything, whether the quoted message is
      // the author's latest: with shared history on, the getter merges it
      // anew on every call.
      history: enabled && !settings.exactQuoteLatest
          ? connector.getChannelMessages(widget.channel)
          : const <ChannelMessage>[],
      enabled: enabled,
      fragmentForLatest: settings.exactQuoteLatest,
      maxFragmentBytes: settings.exactQuoteLimit,
      outboundCharMap: connector.channelCyr2LatCharMap(widget.channel.index),
      quoteFragment: quoteFragment,
    );
  }

  /// [message] as the connector holds it now rather than as it was when the
  /// reply started. Our own message learns its packet time only as it goes on
  /// the air, and a quick answer to it can start before that; the anchor has
  /// to carry the time that went out.
  ChannelMessage? _currentCopyOf(
    MeshCoreConnector connector,
    ChannelMessage? message,
  ) {
    if (message == null) return null;
    final messages = connector.getChannelMessages(widget.channel);
    for (var i = messages.length - 1; i >= 0; i--) {
      if (messages[i].messageId == message.messageId) return messages[i];
    }
    return message;
  }

  Future<void> _showQuickAnswersPicker() async {
    final connector = context.read<MeshCoreConnector>();
    final selectedAnswerIds = await connector.loadChannelQuickAnswerIds(
      widget.channel.index,
    );
    if (!mounted) return;
    final answer = await showQuickAnswersPickerDialog(
      context,
      answers: filterAvailableQuickAnswers(
        selectedAnswerIds: selectedAnswerIds,
        globalAnswers: context.read<AppSettingsService>().settings.quickAnswers,
      ),
    );
    if (answer == null) return;
    if (!mounted) return;
    if (answer.sendAtSelect) {
      await _sendMessage(quickAnswerText: answer.text);
      return;
    }
    insertQuickAnswerIntoComposer(
      controller: _textController,
      focusNode: _textFieldFocusNode,
      text: answer.text,
    );
  }

  Future<void> _showTranslationOptions() async {
    final settingsService = context.read<AppSettingsService>();
    final settings = settingsService.settings;
    await showMessageTranslationSheet(
      context: context,
      enabled: settings.composerTranslationEnabled,
      selectedLanguageCode: settings.translationTargetLanguageCode,
      onEnabledChanged: settingsService.setComposerTranslationEnabled,
      onLanguageSelected: settingsService.setTranslationTargetLanguageCode,
    );
  }

  Future<void> _sendMessage({
    String? quickAnswerText,
    bool skipTranslation = false,
    bool skipReplyContext = false,
    ChannelMessage? embeddedReplyTarget,
    EncodedMCOImageV3? mcoImageV3,
  }) async {
    if (_isSendingText) return;
    _isSendingText = true;
    try {
      await _sendMessageInner(
        quickAnswerText: quickAnswerText,
        skipTranslation: skipTranslation,
        skipReplyContext: skipReplyContext,
        embeddedReplyTarget: embeddedReplyTarget,
        mcoImageV3: mcoImageV3,
      );
    } finally {
      _isSendingText = false;
    }
  }

  Future<void> _sendMessageInner({
    String? quickAnswerText,
    bool skipTranslation = false,
    bool skipReplyContext = false,
    ChannelMessage? embeddedReplyTarget,
    EncodedMCOImageV3? mcoImageV3,
  }) async {
    final composerReply = _composerReply(_textController.text);
    final composerTextAtSend = _textController.text;
    final rawText = quickAnswerText ??
        _composerBodyText(_textController.text);
    final text = quickAnswerText == null ? rawText.trim() : rawText;
    if (text.trim().isEmpty) return;
    final connector = context.read<MeshCoreConnector>();
    if (blockIfOffline(context, connector)) return;

    final now = DateTime.now();
    if (_lastChannelSendAt != null &&
        now.difference(_lastChannelSendAt!) < const Duration(seconds: 1)) {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_sendCooldown),
      );
      return;
    }
    _lastChannelSendAt = now;

    final settings = context.read<AppSettingsService>().settings;
    final translationService = context.read<TranslationService>();

    String messageText = text;
    String? originalText;
    String? translatedLanguageCode;
    String? translationModelId;
    if (BuildFeatures.llmTranslationEnabled &&
        settings.translationEnabled &&
        !MeshseqCodec.contains(text) &&
        !skipTranslation) {
      final targetLanguageCode = translationService.resolvedTargetLanguageCode(
        Localizations.localeOf(context).languageCode,
      );
      if (translationService.shouldTranslateOutgoing(
        text: text,
        targetLanguageCode: targetLanguageCode,
      )) {
        final result = await translationService.translateOutgoingText(
          text: text,
          targetLanguageCode: targetLanguageCode,
        );
        if (!mounted) return;
        if (result != null &&
            result.status == MessageTranslationStatus.completed &&
            result.translatedText.isNotEmpty) {
          messageText = result.translatedText;
          originalText = text;
          translatedLanguageCode = result.targetLanguageCode;
          translationModelId = result.modelId;
        }
      }
    }
    if (!skipReplyContext) {
      messageText = _applyReplyMention(
        messageText,
        quoteFragment: composerReply?.fragment,
      );
    }
    final compressionSourceText = messageText;

    final outboundText =
        _channelPlainFallback(connector, messageText) ??
        connector.prepareChannelOutboundText(widget.channel.index, messageText);
    final textPayloadBytes = utf8.encode(outboundText).length;
    final binaryPayloadBytes = _channelBinaryPayloadBytes(
      connector,
      messageText,
    );
    final payloadBytes = binaryPayloadBytes ?? textPayloadBytes;
    final maxBytes = binaryPayloadBytes == null
        ? _maxChannelInputBytes(connector, settings)
        : _maxChannelBinaryPayloadBytes(settings);
    if (payloadBytes > maxBytes) {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_messageTooLong(maxBytes)),
      );
      return;
    }

    // When messageText is transformed with cyr2lat, it (generally) hasn't visual differences,
    // but we getting messages doubles in chat screen (source text and transformed).
    // To prevent, we'll perform transform of source before pass to main sender logic.
    // We can pass whole text, senderName will be kept intact
    if (connector.isChannelCyr2LatEnabled(widget.channel.index) &&
        // Shared contact payloads must stay untouched.
        parseSharedContactText(messageText) == null &&
        // So must markers and `del:` commands: the connector transliterates a
        // marker's label only, and leaves a command byte-identical to the
        // marker it names. Transliterating the whole line here would defeat
        // both, whether the text came from the map or was typed by hand.
        !SharedMarkerDeletion.isMarkerPayload(messageText)) {
      messageText = Cyr2Lat.encode(messageText);
    }
    // end transform

    // store last sended msg to resend mechanism
    _lastChannelSentText = messageText;

    final replyTarget = _currentCopyOf(
      connector,
      skipReplyContext ? embeddedReplyTarget : _replyingToMessage,
    );
    // Read before _cancelReply clears the toggle.
    final replyRegion = _useReplyRegion ? replyTarget?.packetRegion : null;
    // Keep anything typed while the outgoing translation ran.
    if (quickAnswerText == null &&
        _textController.text == composerTextAtSend) {
      ComposerDraftCache.clear(_composerDraftKey);
      _textController.clear();
      _textFieldFocusNode.requestFocus();
    }
    _cancelReply();
    if (settings.sendingDelayForCancellationSeconds > 0 &&
        connector.isChannelSendingDelayEnabled(widget.channel.index)) {
      connector.scheduleChannelMessage(
        widget.channel,
        messageText,
        inputText: text,
        mcoImageV3: mcoImageV3,
        uncompressedText: compressionSourceText,
        delaySeconds: settings.sendingDelayForCancellationSeconds,
        originalText: originalText,
        translatedLanguageCode: translatedLanguageCode,
        translationModelId: translationModelId,
        replyToMessageId: replyTarget?.messageId,
        replyToSenderName: replyTarget?.senderName,
        replyToText: replyTarget?.text,
        // Prefer the timestamp transmitted in the quoted MCMP body: for
        // binary transports the outer timestamp is receiver-local and would
        // not resolve on other devices.
        replyToTimestamp: replyTarget == null
            ? null
            : replyTarget.containerTimestamp ??
                  replyTarget.timestamp.millisecondsSinceEpoch ~/ 1000,
        region: replyRegion,
      );
    } else {
      connector.sendChannelMessage(
        widget.channel,
        messageText,
        mcoImageV3: mcoImageV3,
        uncompressedText: compressionSourceText,
        originalText: originalText,
        translatedLanguageCode: translatedLanguageCode,
        translationModelId: translationModelId,
        replyToMessageId: replyTarget?.messageId,
        replyToSenderName: replyTarget?.senderName,
        replyToText: replyTarget?.text,
        // Prefer the timestamp transmitted in the quoted MCMP body: for
        // binary transports the outer timestamp is receiver-local and would
        // not resolve on other devices.
        replyToTimestamp: replyTarget == null
            ? null
            : replyTarget.containerTimestamp ??
                  replyTarget.timestamp.millisecondsSinceEpoch ~/ 1000,
        region: replyRegion,
      );
    }
  }

  void _cancelPendingChannelSend(
    MeshCoreConnector connector,
    String messageId,
  ) {
    final text = connector.cancelPendingChannelSend(messageId);
    if (text == null) return;
    _textController.text = text;
    _textController.selection = TextSelection.collapsed(offset: text.length);
    _textFieldFocusNode.requestFocus();
  }

  int _maxChannelComposerBytes(
    MeshCoreConnector connector,
    AppSettings settings,
  ) {
    if (ChannelBinaryDataHelper.canSend &&
        (connector.isChannelMcmpEnabled(widget.channel.index) ||
            connector.isChannelMCOtxtEnabled(widget.channel.index))) {
      return _maxChannelBinaryPayloadBytes(settings);
    }
    return _maxChannelInputBytes(connector, settings);
  }

  int _maxChannelBinaryPayloadBytes(AppSettings settings) {
    final outgoingLimit = settings.channelMaxbytesOutgoing;
    if (outgoingLimit > 0) {
      return math.min(maxChannelDataLength, outgoingLimit);
    }
    return maxChannelDataLength;
  }

  int? _channelBinaryPayloadBytes(MeshCoreConnector connector, String text) {
    if (!ChannelBinaryDataHelper.canSend) return null;
    final senderName = connector.channelSendName(widget.channel.index);
    final sequence = MeshseqCodec.standalone(text);
    if (sequence != null) {
      if (!connector.supportsChannelData) { return null; }
      try { return MeshseqCodec.wrap(sequence.payload, senderName, 0).length; } on FormatException { return null; }
    }
    if (MeshseqCodec.contains(text)) { return null; }
    final imagePayloadBytes = ChannelBinaryDataHelper.mcoImagePayloadLength(
      text,
      senderName,
    );
    if (imagePayloadBytes != null) return imagePayloadBytes;
    if (connector.isChannelMCOtxtEnabled(widget.channel.index)) {
      // The connector may send this one as plain text; count it as such.
      if (_channelPlainFallback(connector, text) != null) return null;
      return ChannelBinaryDataHelper.mcotxtAppPayloadLength(
        text,
        senderName,
        replyAuthorName: _replyingToMessage?.senderName,
        replyTimestamp: _replyingToMessage == null
            ? null
            : _replyingToMessage!.containerTimestamp ??
                  (_replyingToMessage!.timestamp.millisecondsSinceEpoch ~/
                      1000),
      );
    }
    if (!connector.isChannelMcmpEnabled(widget.channel.index)) return null;
    if (connector.channelMcmpVersion(widget.channel.index) == 3) {
      return ChannelBinaryDataHelper.mcmpV3AppPayloadLength(
        text,
        senderName,
        includeSignature: connector.channelMcmpUseSign(widget.channel.index),
      );
    }
    return ChannelBinaryDataHelper.mcmpPayloadLength(text, senderName);
  }

  Future<void> _confirmClearChat() async {
    final askScope = context
        .read<AppSettingsService>()
        .settings
        .sharedMessageHistoryMode
        .includesChannels;
    final bool allNodes;
    if (askScope) {
      final scope = await showChannelDataScopeDialog(
        context,
        title: context.l10n.contact_clearChat,
        message: context.l10n.channels_clearChatConfirm,
      );
      if (scope == null) return;
      allNodes = scope == ChannelDataScope.allNodes;
    } else {
      final confirmed = await showConfirmClearDialog(
        context,
        title: context.l10n.contact_clearChat,
        message: context.l10n.channels_clearChatConfirm,
      );
      if (!confirmed) return;
      allNodes = false;
    }
    if (!mounted) return;
    context.read<MeshCoreConnector>().clearMessagesForChannel(
      widget.channel.index,
      allNodes: allNodes,
    );
  }

  String _byteCountPlaceholder(int bytes) => List.filled(bytes, 'x').join();

  /// The plain text the connector's "plain when smaller" rule would send
  /// instead of MCOtxt, with the exact-quote fragment it puts back, or null.
  String? _channelPlainFallback(MeshCoreConnector connector, String text) {
    final replyingTo = _replyingToMessage;
    return connector.channelPlainIfSmallerThanMCOtxt(
      widget.channel.index,
      text,
      replyToSenderName: replyingTo?.senderName,
      replyToText: replyingTo?.text,
      replyToMessageId: replyingTo?.messageId,
      replyToTimestamp: replyingTo == null
          ? null
          : replyingTo.containerTimestamp ??
                (replyingTo.timestamp.millisecondsSinceEpoch ~/ 1000),
    );
  }

  /// The composer's outbound form of [text], memoised for the last text so
  /// that the counter and the echo budget, which the field evaluates
  /// together, cost one encoding per keystroke. The memo is dropped on every
  /// build, like the field's own cache, since the reply target and the
  /// channel's compression settings change what the same text encodes to.
  _ComposerEncoding _composerEncoding(
    MeshCoreConnector connector,
    String text, {
    required bool usesChannelEncoding,
  }) {
    final memo = _composerEncodingMemo;
    if (memo != null &&
        memo.text == text &&
        memo.usesChannelEncoding == usesChannelEncoding) {
      return memo;
    }
    final sendText = _composerWireText(text);
    final binaryPayloadBytes = _channelBinaryPayloadBytes(connector, sendText);
    final outboundText = binaryPayloadBytes != null || !usesChannelEncoding
        ? sendText
        : _channelPlainFallback(connector, sendText) ??
              connector.prepareChannelOutboundText(
                widget.channel.index,
                sendText,
              );
    return _composerEncodingMemo = _ComposerEncoding(
      text: text,
      usesChannelEncoding: usesChannelEncoding,
      binaryPayloadBytes: binaryPayloadBytes,
      outboundText: outboundText,
    );
  }

  int _maxChannelInputBytes(MeshCoreConnector connector, AppSettings settings) {
    var limit = connector.maxChannelTextBytes(widget.channel.index);
    final outgoingLimit = settings.channelMaxbytesOutgoing;
    if (outgoingLimit > 0) {
      // This user limit counts "<sender>: " plus the message bytes.
      final textLimit =
          outgoingLimit -
          channelSenderPrefixBytes(
            connector.channelSendName(widget.channel.index),
          );
      limit = math.min(limit, math.max(0, textLimit));
    }
    if (connector.isChannelMcmpEnabled(widget.channel.index)) {
      return math.max(0, limit - 2);
    }
    return limit;
  }

  String _formatTime(
    BuildContext context,
    DateTime time, {
    required bool enableSeconds,
  }) {
    final now = DateTime.now();
    final locale = Localizations.localeOf(context).toString();
    if (locale != _cachedFormatLocale) {
      _cachedFormatLocale = locale;
      _hmFormat = DateFormat.Hm(locale);
      _hmsFormat = DateFormat.Hms(locale);
      _mdFormat = DateFormat.Md(locale);
    }
    final hm = enableSeconds ? _hmsFormat.format(time) : _hmFormat.format(time);

    if (DateUtils.isSameDay(now, time)) return hm;
    return '${_mdFormat.format(time)} $hm';
  }

  int? _outgoingRadioWaitSeconds(ChannelMessage message) {
    if (!message.isOutgoing || message.sentByRadioAt == null) return null;
    final waitSeconds = message.sentByRadioAt!
        .difference(message.timestamp)
        .inSeconds;
    return waitSeconds < 0 ? 0 : waitSeconds;
  }

  void _showMessagePathInfo(ChannelMessage message) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ChannelMessagePathScreen(message: message, channelMessage: true),
      ),
    );
  }

  void _toggleBlockedBody(ChannelMessage message) {
    setState(() {
      _channelSkipNextBottomSnap = true;
      final id = message.messageId;
      if (!_revealedBlockedMessages.remove(id)) {
        _revealedBlockedMessages.add(id);
      }
    });
  }

  /// Mutes or unmutes the sender of [message] across every channel.
  ///
  /// Blocking a message whose MCMP v3 signature verified pins the rule to that
  /// key, so somebody else answering to the same name stays visible; anything
  /// else blocks the name alone, since an unsigned message proves nothing
  /// about who sent it.
  ///
  /// A rule only decides what happens to messages arriving after it, so the
  /// one exception is [message] itself — the user pointed at it, so it is
  /// flagged too and disappears behind the placeholder along with any command
  /// it carried. Unblocking leaves that flag alone, as it does every other.
  /// A body revealed by hand is forgotten whenever the table changes, so a
  /// re-blocked sender starts hidden again rather than staying open from the
  /// last time the block was lifted. The redraw itself comes from the
  /// connector, which re-emits the same signal.
  void _handleBlockedSendersChanged() {
    if (!mounted || _revealedBlockedMessages.isEmpty) return;
    setState(_revealedBlockedMessages.clear);
  }

  void _toggleSenderBlock(ChannelMessage message) {
    unawaited(
      _bottomSnapGuard.run(() async {
        await _toggleSenderBlockWithoutScrolling(message);
      }),
    );
  }

  Future<void> _toggleSenderBlockWithoutScrolling(
    ChannelMessage message,
  ) async {
    final blocked = BlockedSenders.instance;
    final channelName = context.read<MeshCoreConnector>().channelDisplayName(
      widget.channel.index,
    );
    if (!blocked.enabled) { return; }
    if (blocked.isSenderBlocked(message, channelName)) {
      await blocked.unblock(message.senderName);
      return;
    }
    await blocked.block(message);
    if (!mounted) return;
    await context.read<MeshCoreConnector>().markChannelMessageBlocked(
      widget.channel,
      message,
    );
  }

  bool _canSelectMessage(MeshCoreConnector connector, ChannelMessage message) =>
      !message.isLegacyBlocked &&
      !BlockedSenders.instance.hidesStoredMessage(
        message,
        connector.channelDisplayName(widget.channel.index),
      );

  void _toggleMessageSelection(
    MeshCoreConnector connector,
    ChannelMessage message,
  ) {
    _textFieldFocusNode.unfocus();
    setState(() => _messageSelection.toggle(connector, message));
  }

  AppBar _buildMessageSelectionBar(
    BuildContext context,
    MeshCoreConnector connector,
  ) {
    final channel = widget.channel;
    final timeline = _messagesForDisplay(connector);
    final rows = _transcriptRowsFor(
      context,
      timeline,
      groupFiltered: connector.isChannelFilterEnabled(channel) &&
          !connector.hidesFilteredChannelRows(channel),
      connector: connector,
    );
    final selectable = [
      for (final row in rows.reversed)
        if (row.message case final message?
            when row.filteredGroup == null &&
                _canSelectMessage(connector, message))
          message,
    ];
    final selected = selectable.where(_messageSelection.contains).toList();
    final editable = connector.isConnected && connector.isChannelFilterEnabled(channel)
        ? selected.where((message) =>
            canSelectChannelVerdict(connector, channel, message))
        : const <ChannelMessage>[];
    final spam = MessageFilterService.learningAvailable
        ? editable.where((message) => !message.isFiltered).toList()
        : const <ChannelMessage>[];
    final notSpam = editable.where((message) => message.isFiltered).toList();
    final deletable = connector.isOfflineMode
        ? const <ChannelMessage>[]
        : selected
            .where((message) => message.sharedHistorySourceName == null)
            .toList();
    return buildChannelSelectionAppBar(
      context,
      count: selected.length,
      busy: _messageSelection.busy,
      onClose: () => setState(_messageSelection.clear),
      onSelectAll: () => setState(() => _messageSelection.selectAll(selectable)),
      onCopy: () {
        copySelectedChannelMessages(context, selected);
        setState(_messageSelection.clear);
      },
      onDelete: deletable.isEmpty
          ? null
          : () => _messageSelection.run(
              this.context,
              setState,
              () => deleteSelectedChannelMessages(
                this.context, connector, channel, deletable,
              ),
            ),
      onSpam: spam.isEmpty
          ? null
          : () => _messageSelection.run(
              this.context,
              setState,
              () => saveChannelMessageVerdicts(
                this.context, connector, channel, spam,
                const FilterVerdict(reason: FilterReason.manual),
              ),
            ),
      onNotSpam: notSpam.isEmpty
          ? null
          : () => _messageSelection.run(
              this.context,
              setState,
              () => saveChannelMessageVerdicts(
                this.context, connector, channel, notSpam, null,
              ),
            ),
    );
  }

  Future<void> _showMessageActions(ChannelMessage message) async {
    final readOnly = isRadioReadOnly(context.read<MeshCoreConnector>());
    final translationService = context.read<TranslationService>();
    final mcoImage = MCOImageMessage.tryDecode(message.text);
    final hasMcoOriginal = mcoImage == null
        ? false
        : await McoImagePackOriginals.instance.hasOriginalForText(message.text);
    if (!mounted) return;
    final settings = context.read<AppSettingsService>().settings;
    final connector = context.read<MeshCoreConnector>();
    // The rule, not the message: one that arrived while blocked keeps its
    // placeholder after the block is lifted, and offering "unblock" there
    // would do nothing.
    final isSenderBlocked = BlockedSenders.instance.isSenderBlocked(
      message,
      connector.channelDisplayName(widget.channel.index),
    );
    final filter = connector.messageFilterService;
    final filterChannelId = widget.channel.storageId;
    final canFilterMessage =
        !readOnly && filter != null &&
        filter.appliesTo(filterChannelId) &&
        filterChannelId != null &&
        !connector.isOfflineSharedMode &&
        !message.isOutgoing &&
        !message.isLegacyBlocked &&
        !isSenderBlocked &&
        message.sharedHistorySourceName == null;
    // Blocking is the consequential half of that entry; lifting it is not, so
    // only that half is red.
    final filterActionColor = McoaThemeStyle.attention(context, Theme.of(context).colorScheme.primary);
    final blockActionColor = isSenderBlocked
        ? null
        : Theme.of(context).colorScheme.error;
    final canTranslateMessage =
        translationService.canTranslateIncoming(
          text: message.text,
          isCli: false,
          isOutgoing: message.isOutgoing,
        ) &&
        (message.translatedText?.trim().isEmpty ?? true);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(sheetContext).size.height * 0.85,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.reply),
                  title: Text(context.l10n.chat_reply),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _setReplyingTo(message);
                  },
                ),
                if (PlatformInfo.isDesktop)
                  ListTile(
                    leading: const Icon(Icons.route),
                    title: Text(context.l10n.chat_path),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _showMessagePathInfo(message);
                    },
                  ),
              // Can't react to your own messages
              if (!message.isOutgoing)
                ListTile(
                  enabled: !readOnly,
                  leading: const Icon(Icons.add_reaction_outlined),
                  title: Text(context.l10n.chat_addReaction),
                  onTap: () {
                      Navigator.pop(sheetContext);
                      _showEmojiPicker(message);
                    },
                  ),
                ListTile(
                  leading: const Icon(Icons.copy),
                  title: Text(context.l10n.common_copy),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _copyMessageText(message.text);
                  },
                ),
                if (canTranslateMessage)
                  ListTile(
                    leading: const Icon(Icons.translate),
                    title: Text(context.l10n.translation_translateMessage),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      unawaited(
                        context
                            .read<MeshCoreConnector>()
                            .translateChannelMessage(
                              widget.channel.index,
                              message,
                              manualTranslation: true,
                            ),
                      );
                    },
                  ),
                if (message.isOutgoing)
                  ListTile(
                    leading: const Icon(Icons.send_outlined),
                    title: Text(context.l10n.common_retry),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _resendMessage(message);
                    },
                  ),
                if (!message.isOutgoing)
                  ListTile(
                    leading: const Icon(Icons.mark_chat_unread_outlined),
                    title: Text(context.l10n.chat_markAsUnread),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _markAsUnread(message);
                    },
                  ),
                if (!message.isOutgoing &&
                    message.mcmpIsSigned &&
                    message.mcmpSignature != null)
                  ListTile(
                    leading: const Icon(Icons.verified_user_outlined),
                    title: Text(context.l10n.chat_mcmpManualRecheckSign),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      unawaited(_recheckMessageSignature(message));
                    },
                  ),
                ListTile(
                  leading: const Icon(Icons.route_outlined),
                  title: Text(context.l10n.channels_copyPath),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    unawaited(_copyMessagePath(message));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.account_tree_outlined),
                  title: Text(context.l10n.channels_copyPathExtended),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    unawaited(_copyMessagePath(message, extended: true));
                  },
                ),
                if (MessageMarkup.has(message.text))
                  ListTile(
                    leading: const Icon(Icons.text_format),
                    title: Text(
                      _rawMarkupMessageIds.contains(message.messageId)
                          ? context.l10n.chat_showWithMarkdown
                          : context.l10n.chat_showWithoutMarkdown,
                    ),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _toggleMessageMarkup(message.messageId);
                    },
                  ),
                if (hasMcoOriginal)
                  ListTile(
                    leading: const Icon(Icons.swap_horiz),
                    title: Text(
                      _mcoForceLora(
                            message.messageId,
                            settings.showMcoImagePackReplacements,
                          )
                          ? context.l10n.mcogallery_showPacked
                          : context.l10n.mcogallery_showLora,
                    ),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _toggleMcoImageVariant(message.messageId);
                    },
                  ),
                if (mcoImage != null)
                  ListTile(
                    leading: const Icon(Icons.photo_library_outlined),
                    title: Text(context.l10n.chat_canvasSendToGallery),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      unawaited(_saveMcoImageToGallery(message.text));
                    },
                  ),
                if (mcoImage != null)
                  ListTile(
                    leading: const Icon(Icons.save_alt_outlined),
                    title: Text(context.l10n.chat_canvasSave),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      unawaited(_saveMcoImageMessage(mcoImage));
                    },
                  ),
                if (mcoImage != null && ChannelBinaryDataHelper.isAvailable)
                  ListTile(
                    leading: const Icon(Icons.data_object_outlined),
                    title: Text(context.l10n.chat_canvasSaveBinary),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      unawaited(_saveMcoImageBinaryMessage(message.text));
                    },
                  ),
                if (mcoImage != null && settings.canvasActive)
                  ListTile(
                    leading: const Icon(Icons.edit_outlined),
                    title: Text(context.l10n.chat_canvasSendToEdit),
                    onTap: () {
                      final connector = context.read<MeshCoreConnector>();
                      final maxBytes = _maxChannelInputBytes(
                        connector,
                        settings,
                      );
                      Navigator.pop(sheetContext);
                      unawaited(
                        _showCanvasEditor(maxBytes, initialImage: mcoImage),
                      );
                    },
                  ),
                if (canFilterMessage && MessageFilterService.learningAvailable)
                  ListTile(
                    iconColor: filterActionColor,
                    textColor: filterActionColor,
                    leading: const Icon(Icons.flag_outlined),
                    title: Text(context.l10n.messageFilter_markSpam),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      unawaited(saveChannelMessageVerdict(
                        context,
                        connector,
                        widget.channel,
                        message,
                        const FilterVerdict(reason: FilterReason.manual),
                      ));
                    },
                  ),
                if (canFilterMessage && message.senderName.trim().isNotEmpty)
                  ListTile(
                    iconColor: filterActionColor,
                    textColor: filterActionColor,
                    leading: const Icon(Icons.person_search_outlined),
                    title: Text(context.l10n.messageFilter_filterSender),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      unawaited(addChannelSenderFilter(
                        context,
                        filter,
                        channelId: filterChannelId,
                        sender: message.senderName,
                        verifiedSenderKey: BlockedSenders.verifiedKeyOf(message),
                      ));
                    },
                  ),
                if (canFilterMessage &&
                    message.text.trim().isNotEmpty &&
                    !MessageFilterText.isStructuredPayload(
                      message.text.trimLeft(),
                    ))
                  ListTile(
                    iconColor: filterActionColor,
                    textColor: filterActionColor,
                    leading: const Icon(Icons.filter_alt_outlined),
                    title: Text(context.l10n.messageFilter_filterLikeThis),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      unawaited(addChannelTextFilter(
                        context,
                        filter,
                        channelId: filterChannelId,
                        text: message.text,
                      ));
                    },
                  ),
                if (BlockedSenders.instance.enabled && !message.isOutgoing)
                  ListTile(
                    leading: const Icon(Icons.block),
                    iconColor: blockActionColor,
                    textColor: blockActionColor,
                    title: Text(
                      isSenderBlocked
                          ? context.l10n.chat_unblockSender
                          : context.l10n.chat_blockSender,
                    ),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _toggleSenderBlock(message);
                    },
                  ),
                MessageBookmarkAction(connector: connector, bookmark: BookmarkedMessage.fromChannel(
                  message: message, channelId: widget.channel.storageId ?? 'slot:${widget.channel.index}',
                  channelName: widget.channel.name, senderName: message.senderName,
                )),
                if (_canSelectMessage(connector, message))
                  ListTile(
                    leading: const Icon(Icons.check_circle_outline),
                    title: Text(context.l10n.chat_selectMessages),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _toggleMessageSelection(connector, message);
                    },
                  ),
                ListTile(
                  enabled: !readOnly,
                  leading: const Icon(Icons.delete_outline),
                  iconColor: McoaThemeStyle.of(context).colors['warning'],
                  textColor: McoaThemeStyle.of(context).colors['warning'],
                  title: Text(context.l10n.common_delete),
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    await _deleteMessage(message);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.close),
                  title: Text(context.l10n.common_cancel),
                  onTap: () => Navigator.pop(sheetContext),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showEmojiPicker(ChannelMessage message) {
    showMeshSheet<void>(
      context,
      builder: (context) => EmojiPicker(
        onEmojiSelected: (emoji) {
          _sendReaction(message, emoji);
        },
      ),
    );
  }

  void _sendReaction(ChannelMessage message, String emoji) {
    final connector = context.read<MeshCoreConnector>();
    if (blockIfOffline(context, connector)) return;
    final emojiIndex = ReactionHelper.emojiToIndex(emoji);
    if (emojiIndex == null) return; // Unknown emoji, skip
    final hash = message.computeReactionHash();
    final reactionText = ReactionHelper.encodeReaction(hash, emojiIndex);
    connector.sendChannelMessage(widget.channel, reactionText);
  }

  void _copyMessageText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    // Android shows its own clipboard chip; the snackbar is redundant there
    // and lingers over the input field after the chip dismisses.
    if (PlatformInfo.isAndroid) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.chat_messageCopied),
    );
  }

  Future<void> _saveMcoImageMessage(MCOImage image) async {
    try {
      await MCOImageFileSaver.savePng(image);
    } catch (error) {
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(error.toString()),
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }

  void _toggleMcoImageVariant(String messageId) {
    setState(() {
      if (!_mcoVariantOverridden.add(messageId)) {
        _mcoVariantOverridden.remove(messageId);
      }
    });
  }

  void _toggleMessageMarkup(String messageId) {
    setState(() {
      if (!_rawMarkupMessageIds.add(messageId)) {
        _rawMarkupMessageIds.remove(messageId);
      }
    });
  }

  Future<void> _saveMcoImageToGallery(String text) async {
    try {
      await MCOImageGalleryStore().addFromText(text);
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_canvasSendToGallery),
      );
    } catch (error) {
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(error.toString()),
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }

  Future<void> _saveMcoImageBinaryMessage(String text) async {
    try {
      await MCOImageFileSaver.saveBinaryPayloadFromText(text);
    } catch (error) {
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(error.toString()),
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }

  Future<void> _copyMessagePath(
    ChannelMessage message, {
    bool extended = false,
  }) async {
    try {
      final pathText = _messagePathText(message, extended: extended);
      await Clipboard.setData(ClipboardData(text: pathText));
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.channels_copiedPath),
      );
    } catch (_) {
      if (!mounted) return;
      final colorScheme = Theme.of(context).colorScheme;
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.channels_copyPathFailed),
        backgroundColor: colorScheme.errorContainer,
      );
    }
  }

  Future<void> _deleteMessage(ChannelMessage message) async {
    final connector = context.read<MeshCoreConnector>();
    if (blockIfOffline(context, connector)) return;
    await connector.deleteChannelMessage(widget.channel, message);
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.chat_messageDeleted),
    );
  }

  Future<void> _addSharedContact(SharedContactInfo contact) async {
    final connector = context.read<MeshCoreConnector>();
    if (blockIfOffline(context, connector)) return;
    final nodeKey = connector.selfPublicKeyHex;
    final selfPublicKey = connector.selfPublicKey;
    if (selfPublicKey != null &&
        selfPublicKey.isNotEmpty &&
        contact.publicKeyHex == connector.selfPublicKeyHex) {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_contactIsYou),
      );
      return;
    }

    final alreadyExists = connector.contacts.any(
      (existing) => existing.publicKeyHex == contact.publicKeyHex,
    );
    if (alreadyExists) {
      final replace = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          content: Text(context.l10n.chat_sureToReplaceContact),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(context.l10n.common_cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(context.l10n.common_ok),
            ),
          ],
        ),
      );
      if (replace != true || !mounted) return;
    }

    try {
      if (connector.selfPublicKeyHex != nodeKey) {
        throw StateError('Connected radio changed');
      }
      await connector.addOrUpdateSharedContact(
        publicKey: contact.publicKey,
        type: contact.type,
        name: contact.name,
      );
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.contacts_contactImported),
      );
    } catch (_) {
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.contacts_contactImportFailed),
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }

  Future<void> _recheckMessageSignature(ChannelMessage message) async {
    final connector = context.read<MeshCoreConnector>();
    final status = await connector.recheckChannelMessageSignature(
      widget.channel.index,
      message.messageId,
    );
    if (!mounted || status == null) return;
    showDismissibleSnackBar(
      context,
      content: Text(McmpSignatureBadge.statusLabel(context, status)),
    );
  }

  void _resendMessage(ChannelMessage message) {
    final connector = Provider.of<MeshCoreConnector>(context, listen: false);
    if (blockIfOffline(context, connector)) return;
    final remainingSeconds = _remainingResendWaitSeconds(message);
    if (remainingSeconds != null) {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_retryingMessageWait(remainingSeconds)),
      );
      return;
    }

    connector.cancelPendingChannelSend(message.messageId);
    _lastChannelSendAt = DateTime.now();
    final mcoImageV3 = _mcoImageV3ForResend(message.text);
    final isMcoImageV4 = MCOImageV4Codec.isTextPayload(
      message.text.trimLeft(),
    );
    final resendText = mcoImageV3 == null && !isMcoImageV4
        ? _restoreReplyMentionForResend(message)
        : message.text;
    _lastChannelSentText = resendText;
    connector.sendChannelMessage(
      widget.channel,
      resendText,
      mcoImageV3: mcoImageV3,
      originalText: message.originalText,
      translatedLanguageCode: message.translatedLanguageCode,
      translationModelId: message.translationModelId,
      replyToMessageId: message.replyToMessageId,
      replyToSenderName: message.replyToSenderName,
      replyToText: message.replyToText,
      // Keep the reply anchor on manual resend (metadata is rebuilt and the
      // message re-signed, but the quoted target stays the same).
      replyToTimestamp: message.containerReplyTimestamp,
    );
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.chat_retryingMessage),
    );
  }

  String _restoreReplyMentionForResend(ChannelMessage message) {
    if (ChannelMessage.parseReplyMention(message.text) != null) {
      return message.text;
    }
    final replySenderName =
        (message.replyToSenderName ?? message.containerReplyAuthorName)?.trim();
    if (replySenderName == null || replySenderName.isEmpty) {
      return message.text;
    }
    return _formatReply(
      senderName: replySenderName,
      text: message.text,
      quotedText: message.replyToText,
      quotedMessageId: message.replyToMessageId,
    );
  }

  EncodedMCOImageV3? _mcoImageV3ForResend(String text) {
    final trimmedLeft = text.trimLeft();
    if (!MCOImageV3Codec.isTextPayload(trimmedLeft)) {
      return null;
    }
    try {
      final body = MCOImageV3Codec.bodyFromText(trimmedLeft);
      final payloadInfo = MCOImageV3Codec.inspectText(trimmedLeft);
      final candidate = EncodedMCOImage(
        payload: body,
        text: trimmedLeft,
        mode: ImageMode.extended,
        scan: ScanMode.h,
        byteLength: body.length,
        charLength: trimmedLeft.length,
        codecVersion: MCOImageV3Codec.version,
        requestedEncodingVersion: MCOImageEncodingVersion.v3,
        actualEncodingVersion: MCOImageEncodingVersion.v3,
        paletteKind: 'v3',
        container: payloadInfo?.algorithm ?? 'v3',
      );
      return EncodedMCOImageV3(
        body: body,
        byteLength: body.length,
        encodedCandidate: candidate,
      );
    } on MCOImageCodecException {
      return null;
    }
  }

  int? _remainingResendWaitSeconds(ChannelMessage message) {
    final resendTimeoutSeconds = context
        .read<AppSettingsService>()
        .settings
        .channelResendTimeoutSeconds;
    final resendTimeout = Duration(seconds: resendTimeoutSeconds);
    final now = DateTime.now();
    var maxRemainingMs = 0;

    final messageElapsed = now.difference(message.timestamp);
    if (!messageElapsed.isNegative && messageElapsed < resendTimeout) {
      maxRemainingMs = math.max(
        maxRemainingMs,
        resendTimeout.inMilliseconds - messageElapsed.inMilliseconds,
      );
    }

    final lastSentAt = _lastChannelSendAt;
    if (lastSentAt != null && _lastChannelSentText == message.text) {
      final lastSendElapsed = now.difference(lastSentAt);
      if (!lastSendElapsed.isNegative && lastSendElapsed < resendTimeout) {
        maxRemainingMs = math.max(
          maxRemainingMs,
          resendTimeout.inMilliseconds - lastSendElapsed.inMilliseconds,
        );
      }
    }

    if (maxRemainingMs <= 0) return null;
    return ((maxRemainingMs + 999) ~/ 1000).clamp(1, resendTimeoutSeconds);
  }

  String _formatPathPrefixes(Uint8List pathBytes, int pathHashByteWidth) {
    // Keep the compact comma-separated form while still allowing long paths
    // to wrap inside the message bubble.
    return PathHelper.splitPathBytes(
      pathBytes,
      pathHashByteWidth,
    ).map(PathHelper.formatHopHex).join(',\u200B');
  }

  int _displayHopCount(
    Uint8List pathBytes,
    int pathHashByteWidth,
    int? storedHopCount,
  ) {
    if (pathBytes.isEmpty) {
      return storedHopCount ?? 0;
    }
    return PathHelper.splitPathBytes(pathBytes, pathHashByteWidth).length;
  }

  /// Deterministic name-to-hue mapping consistent with [AvatarCircle].
  Color _colorForName(String name) {
    const hues = [
      MeshPalette.blue,
      MeshPalette.magenta,
      MeshPalette.signal,
      MeshPalette.warn,
      Color(0xFF8FA8F0),
      Color(0xFF6FD9CE),
    ];
    var h = 0;
    for (final c in name.codeUnits) {
      h = (h * 31 + c) & 0x7fffffff;
    }
    return hues[h % hues.length];
  }

  String _messagePathText(ChannelMessage message, {bool extended = false}) {
    final pathBytes = message.pathBytes.isNotEmpty
        ? message.pathBytes
        : (message.pathVariants.isNotEmpty
              ? message.pathVariants.first
              : Uint8List(0));
    if (pathBytes.isEmpty) return 'Direct';
    final pathHashWidth =
        message.pathHashWidth ??
        context.read<MeshCoreConnector>().pathHashByteWidth;
    final hops = PathHelper.splitPathBytes(pathBytes, pathHashWidth);
    if (!extended) {
      return hops.map(PathHelper.formatHopHex).join(', ');
    }
    return _extendedMessagePathText(hops, pathHashWidth, message.senderName);
  }

  String _extendedMessagePathText(
    List<Uint8List> hops,
    int pathHashWidth,
    String senderName,
  ) {
    final connector = context.read<MeshCoreConnector>();
    final contactsByPrefix = <String, List<Contact>>{};
    final width = pathHashWidth.clamp(1, 4).toInt();
    final messageSenderName = senderName.trim();

    for (final contact in connector.allContacts) {
      if (contact.publicKey.isEmpty) continue;
      if (contact.type != advTypeRepeater && contact.type != advTypeRoom) {
        continue;
      }
      final keyBytes = contact.publicKey.sublist(
        0,
        math.min(width, contact.publicKey.length),
      );
      final key = PathHelper.formatHopHex(keyBytes);
      contactsByPrefix.putIfAbsent(key, () => []).add(contact);
    }

    for (final contacts in contactsByPrefix.values) {
      contacts.sort((a, b) => b.lastSeen.compareTo(a.lastSeen));
    }
    final collidedPrefixes = contactsByPrefix.entries
        .where((entry) => entry.value.length > 1)
        .map((entry) => entry.key)
        .toSet();
    final settings = context.read<AppSettingsService>().settings;
    final template = settings.copyMsgPathTemplate;
    final finalTemplate = settings.copyMsgPathFinalTemplate;

    final pathText = hops.asMap().entries.map((entry) {
      final hopIndex = entry.key + 1;
      final hop = entry.value;
      final isLastHop = entry.key == hops.length - 1;
      final prefix = PathHelper.formatHopHex(hop);
      final candidates = contactsByPrefix[prefix];
      final contact = candidates == null || candidates.isEmpty
          ? null
          : candidates.removeAt(0);
      final contactName = contact?.name.trim() ?? '';
      final name = contactName.isEmpty || contactName.toLowerCase() == 'unknown'
          ? '-'
          : contactName;
      final collisionMarker = collidedPrefixes.contains(prefix) ? '!' : '';
      return _applyMessagePathTemplate(
        template,
        hopKey: prefix,
        hopName: name,
        hopIndex: hopIndex,
        hopCount: hops.length,
        senderName: messageSenderName,
        collisionMarker: collisionMarker,
        divider: isLastHop ? '' : '\n',
      );
    }).join();
    return _applyMessagePathFinalTemplate(
      finalTemplate,
      path: pathText,
      hopCount: hops.length,
      senderName: messageSenderName,
    );
  }

  String _applyMessagePathTemplate(
    String template, {
    required String hopKey,
    required String hopName,
    required int hopIndex,
    required int hopCount,
    required String senderName,
    required String collisionMarker,
    required String divider,
  }) {
    return template
        .replaceAll('%hopKey%', hopKey)
        .replaceAll('%hopName%', hopName)
        .replaceAll('%hopInd%', hopIndex.toString())
        .replaceAll('%hops%', hopCount.toString())
        .replaceAll('%senderName%', senderName)
        .replaceAll('%collisionMarker%', collisionMarker)
        .replaceAll('%div%', divider)
        .replaceAll(r'\n', '\n');
  }

  String _applyMessagePathFinalTemplate(
    String template, {
    required String path,
    required int hopCount,
    required String senderName,
  }) {
    return template
        .replaceAll('%path%', path)
        .replaceAll('%hops%', hopCount.toString())
        .replaceAll('%senderName%', senderName)
        .replaceAll(r'\n', '\n');
  }

  Future<void> openRegionSelectDialog(Channel channel) async {
    await showDialog(
      context: context,
      builder: (BuildContext context) => _RegionSelectDialog(channel: channel),
    );
    if (!mounted) return;
    await _connector?.loadChannelSettings();
    if (!mounted) return;
    setState(() {
      region = _connector?.getChannelRegion(channel.index) ?? '';
    });
  }
}

class _CoordinateMessageLink extends StatelessWidget {
  final String text;
  final MarkerPayload coordinate;
  final TextStyle style;

  const _CoordinateMessageLink({
    required this.text,
    required this.coordinate,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MapScreen(
              highlightPosition: coordinate.position,
              highlightLabel: coordinate.label,
            ),
          ),
        );
      },
      child: Text(text, style: style),
    );
  }
}

class _RegionSelectDialog extends StatefulWidget {
  final Channel channel;

  const _RegionSelectDialog({required this.channel});

  @override
  State<_RegionSelectDialog> createState() => _RegionSelectDialogState();
}

class _RegionSelectDialogState extends State<_RegionSelectDialog> {
  final RegionStore regionStore = RegionStore();

  /// Where the firmware cannot override the node's default scope, say that
  /// a channel without a region floods under it.
  List<Widget> _buildRadioDefaultNote(BuildContext context) {
    final connector = context.read<MeshCoreConnector>();
    final radioDefault = connector.defaultRegionScopeLabel;
    if (radioDefault == null || connector.supportsExplicitUnscopedFlood) {
      return const [];
    }
    return [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Text(
          context.l10n.channels_regionRadioDefaultApplies(radioDefault),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    ];
  }

  /// "No region", the first row of the list and drawn like the others: the
  /// flood carries no scope at all, the node's default included (firmware
  /// 12+).
  Widget _buildUnscopedTile(BuildContext context) {
    final connector = context.read<MeshCoreConnector>();
    final selected = connector.isChannelExplicitlyUnscoped(
      widget.channel.index,
    );
    return ListTile(
      title: Text(context.l10n.chat_floodRegionNone),
      tileColor: selected ? Colors.blue.withValues(alpha: 0.2) : null,
      onTap: () {
        // Tapping the selected option clears it back to the default.
        connector.setChannelRegion(
          widget.channel.index,
          selected ? '' : kUnscopedRegion,
        );
        Navigator.pop(context);
      },
    );
  }

  List<Region> regions = [];
  int selectedIndex = -1;

  @override
  void initState() {
    super.initState();
    loadRegions();
  }

  void loadRegions() {
    setState(() {
      regions = regionStore.loadRegions();
      final channelRegion = context.read<MeshCoreConnector>().getChannelRegion(
        widget.channel.index,
      );
      selectedIndex = regions.indexOf(channelRegion);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppBar(
              backgroundColor: Colors.transparent,
              title: AdaptiveAppBarTitle(
                context.l10n.channels_regionSelect_Title,
              ),
              centerTitle: true,
              actions: [
                IconButton(
                  tooltip: context.l10n.channels_clearRegion,
                  icon: const Icon(Icons.backspace_outlined),
                  onPressed: () {
                    context.read<MeshCoreConnector>().setChannelRegion(
                      widget.channel.index,
                      '',
                    );
                    Navigator.pop(context);
                  },
                ),
                IconButton(
                  tooltip: context.l10n.settings_regionSettingsSubtitle,
                  icon: const Icon(Icons.settings),
                  onPressed: () async {
                    await pushRegionManagementScreen(context);
                    if (!mounted) return;
                    loadRegions();
                  },
                ),
              ],
            ),
            ..._buildRadioDefaultNote(context),
            const SizedBox(height: 15),
            Expanded(
              // A tile's colour is ink, painted on the dialog's Material, so
              // a tile scrolled under the bar kept showing its colour there;
              // a Material of the list's own inside a clip keeps it in the
              // list.
              child: ClipRect(
                child: Material(
                  type: MaterialType.transparency,
                  child: ListView(
                    children: [
                      if (context
                          .read<MeshCoreConnector>()
                          .supportsExplicitUnscopedFlood)
                        _buildUnscopedTile(context),
                      for (var index = 0; index < regions.length; index++)
                        ListTile(
                          title: Text(regions[index]),
                          tileColor: selectedIndex == index
                              ? Colors.blue.withValues(alpha: 0.2)
                              : null,
                          onTap: () {
                            context.read<MeshCoreConnector>().setChannelRegion(
                              widget.channel.index,
                              regions[index],
                            );
                            Navigator.pop(context);
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One row of the channel transcript.
///
/// Exactly one of [message] / [image] is non-null. Images cannot be
/// `ChannelMessage`s: they arrive as GRP_DATA chunks with no text frame behind
/// them, are keyed on (sender prefix, img id, channel) rather than a message id,
/// and are persisted by [ReceivedImageStore] instead of the channel message
/// store.
@immutable
class _ChannelChatRow {
  final ChannelMessage? message;
  final ReceivedImageEntry? image;
  final List<ChannelMessage>? filteredGroup;
  final ChessChannelNotice? notice;

  const _ChannelChatRow({this.message, this.image, this.filteredGroup, this.notice});

  DateTime get receivedAt => notice?.at ?? message?.receivedAt ?? image!.firstSeen;

  /// Stable identity for the scroll-to-message [GlobalKey] map. The `aeic:`
  /// prefix keeps a stream id from ever colliding with a message id.
  String get id => notice == null ? message?.messageId ?? 'aeic:${image!.streamId}'
      : '${notice!.id}:${notice!.at.millisecondsSinceEpoch}';
}

/// Memoised ordering of a channel transcript, newest first. Rows hold
/// positions, not message objects: the connector replaces messages in place
/// (status, repeats, reactions) without changing their order or id, so
/// [rows] always reads the current object from the live list.
class _TranscriptOrder {
  final List<ChannelMessage> _source;
  final int _sourceLength;
  final String? _firstId;
  final String? _lastId;
  final int _imageVersion;
  final int _channelIndex;

  /// Newest first. `>= 0` is a message index; `< 0` is image `-(i + 1)`.
  final List<int> _order;
  final List<ReceivedImageEntry> _images;

  _TranscriptOrder._(
    this._source,
    this._sourceLength,
    this._firstId,
    this._lastId,
    this._imageVersion,
    this._channelIndex,
    this._order,
    this._images,
  );

  factory _TranscriptOrder.build({
    required List<ChannelMessage> messages,
    required List<ReceivedImageEntry> images,
    required int imageVersion,
    required int channelIndex,
  }) {
    DateTime timeOf(int code) =>
        code >= 0 ? messages[code].receivedAt : images[-code - 1].firstSeen;
    // Images are not ChannelMessages: they arrive as GRP_DATA chunks and are
    // owned by ReceivedImageStore, so the two sources are merged here in
    // arrival (receivedAt) order and the list indexes rows, not messages.
    final order = <int>[
      for (var i = 0; i < messages.length; i++) i,
      for (var i = 0; i < images.length; i++) -(i + 1),
    ];
    // Ties keep their place in the concatenated list, as a stable sort
    // would: messages in store order, then images.
    int positionOf(int code) =>
        code >= 0 ? code : messages.length + (-code - 1);
    order.sort((a, b) {
      final byTime = timeOf(a).compareTo(timeOf(b));
      return byTime != 0 ? byTime : positionOf(a).compareTo(positionOf(b));
    });
    return _TranscriptOrder._(
      messages,
      messages.length,
      messages.isEmpty ? null : messages.first.messageId,
      messages.isEmpty ? null : messages.last.messageId,
      imageVersion,
      channelIndex,
      order.reversed.toList(growable: false),
      images,
    );
  }

  bool matches(List<ChannelMessage> messages, int imageVersion, int channel) {
    return identical(messages, _source) &&
        messages.length == _sourceLength &&
        imageVersion == _imageVersion &&
        channel == _channelIndex &&
        (messages.isEmpty ? null : messages.first.messageId) == _firstId &&
        (messages.isEmpty ? null : messages.last.messageId) == _lastId;
  }

  List<_ChannelChatRow> rows(List<ChannelMessage> messages) => [
    for (final code in _order)
      code >= 0
          ? _ChannelChatRow(message: messages[code])
          : _ChannelChatRow(image: _images[-code - 1]),
  ];
}

@immutable
class _ParsedChannelMessageContent {
  const _ParsedChannelMessageContent({
    required this.gifId,
    required this.mcoImageMetadata,
    required this.unknownAppData,
    required this.poi,
    required this.poiRemoved,
    required this.coordinate,
    required this.sharedContact,
    required this.potentialImageUrl,
  });

  factory _ParsedChannelMessageContent.parse(String text) {
    final trimmed = text.trim();
    final isMarker = trimmed.startsWith(SharedMarkerDeletion.markerPrefix);
    final isMarkerDeletion = trimmed.startsWith(
      SharedMarkerDeletion.markerDeletionPrefix,
    );
    return _ParsedChannelMessageContent(
      gifId: GifHelper.parseGif(text),
      mcoImageMetadata: MCOImageMessage.decodeMetadata(text),
      unknownAppData: trimmed.startsWith(
        ChannelBinaryDataHelper.unknownAppDataPrefix,
      )
          ? UnknownChannelAppData.parseSentinel(trimmed)
          : null,
      poi: isMarker || isMarkerDeletion ? parseMarkerText(trimmed) : null,
      poiRemoved: isMarkerDeletion,
      coordinate: trimmed.contains(',') ? parseCoordinateText(trimmed) : null,
      sharedContact: trimmed.startsWith('<') && trimmed.endsWith('>')
          ? parseSharedContactText(trimmed)
          : null,
      potentialImageUrl: MessageUrlImageHelper.hasPotentialImageUrl(trimmed),
    );
  }

  final String? gifId;
  final MCOImageDecodeMetadata mcoImageMetadata;
  final UnknownChannelAppData? unknownAppData;
  final MarkerPayload? poi;
  final bool poiRemoved;
  final MarkerPayload? coordinate;
  final SharedContactInfo? sharedContact;
  final bool potentialImageUrl;
}

/// [ReceivedImageStrings] built from the app's localizations.
///
/// The R6 badge and caption are deliberately absent from this class; they are
/// private consts in `received_image_message.dart` and must stay mandatory.
ReceivedImageStrings _receivedImageStrings(BuildContext context) {
  final l10n = context.l10n;
  return ReceivedImageStrings(
    incoming: l10n.receivedImage_incoming,
    queued: l10n.receivedImage_queued,
    tapToDecode: l10n.receivedImage_tapToDecode,
    awaiting: l10n.receivedImage_awaiting,
    tapToProcess: l10n.receivedImage_tapToProcess,
    decoding: l10n.receivedImage_decoding,
    incomplete: l10n.receivedImage_incomplete,
    corrupt: l10n.receivedImage_corrupt,
    decoderMissing: l10n.receivedImage_decoderMissing,
    evicted: l10n.receivedImage_evicted,
    retry: l10n.receivedImage_retry,
    decodeAgain: l10n.receivedImage_decodeAgain,
    openSettings: l10n.receivedImage_openSettings,
  );
}

/// What the composer's text becomes on the wire: the binary payload length
/// when the channel sends a binary envelope, else the outbound text.
class _ComposerEncoding {
  const _ComposerEncoding({
    required this.text,
    required this.usesChannelEncoding,
    required this.binaryPayloadBytes,
    required this.outboundText,
  });

  final String text;
  final bool usesChannelEncoding;
  final int? binaryPayloadBytes;
  final String outboundText;
}

/// Wraps the bubble column in [IntrinsicWidth] while a pending-send or stop bar
/// is shown. The bar's divider has to follow the bubble's own width, which a
/// loosely laid out column cannot tell it: without the wrapper the bar either
/// shrinks to its row or, asking for infinite width, blows the bubble up to
/// its maximum. The intrinsic pass is not worth paying on every bubble.
Widget _stretchToContentWhen(bool condition, Widget child) =>
    ConditionalIntrinsicWidth(enabled: condition, child: child);
