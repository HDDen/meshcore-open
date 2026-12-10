import 'dart:convert';

import 'package:characters/characters.dart';

import '../models/channel_message.dart';
import 'cyr2lat.dart';

/// What a composer's text still carries of a reply; see
/// [ExactQuoteHelper.composerReply].
typedef ComposerReply = ({String prefix, String wirePrefix, String? fragment});

/// An incoming reply's quote line, with the message it was matched to.
class ResolvedQuote<T> {
  /// Reply text with the quote line removed.
  final String text;

  /// Fragment exactly as received, kept so the quote stays visible even when
  /// nothing local matched it.
  final String fragment;

  /// Local message the fragment was cut from, when one was found.
  final T? quoted;

  const ResolvedQuote({
    required this.text,
    required this.fragment,
    required this.quoted,
  });
}

/// Plain-text replies carry only "@[sender]", which the receiver resolves to
/// that sender's most recent message. That is wrong whenever the answer targets
/// an older one, and plain text has no room for a real anchor like MCMP v3
/// provides. This helper adds a short quote fragment — ">first characters" on
/// its own line — that costs a few bytes and lets the receiver find the exact
/// message the reply belongs to.
///
/// Both ends of the mechanism live here: [formatReply] decides whether an
/// outgoing reply needs a fragment and builds the wire form, [resolveReply]
/// takes that wire form apart and matches it against local history.
class ExactQuoteHelper {
  ExactQuoteHelper._();

  static const String _marker = '>';

  /// How an incoming reply is taken apart while replies are drawn as plain
  /// mentions (`AppSettings.incomingQuoteAsMentions`).
  ///
  /// That setting exists for replies whose only anchor is a name. Plain
  /// "@[sender]" resolves to that sender's newest message, and a quote bubble
  /// drawn around a guess claims more than the message actually says, so a
  /// mention is the honest rendering of it.
  ///
  /// A reply that names its target exactly is a different thing and keeps its
  /// bubble. An MCMP v3 anchor carries the author and timestamp of the quoted
  /// post; a plain-text fragment that matched a message in local history is
  /// just as definite.
  ///
  /// The two are governed separately. An MCMP anchor is part of the container,
  /// costs no payload and is never something the author typed, so it always
  /// counts. The text fragment is the feature `AppSettings.exactQuote` turns
  /// on and off: with it off the ">" line is not looked at, and whatever
  /// stands there stays in the message as ordinary text. An MCMP message never
  /// carries a fragment of its own for the same reason it needs none — so a
  /// ">" line inside one is the author's own writing and is never touched.
  ///
  /// [parsesFragment] decides whether the ">fragment" line is matched against
  /// history, [stripsFragment] decides whether the line is cut out of the body
  /// that gets displayed and stored, and [rendersAsQuote] answers the question
  /// the bubble itself asks.
  static bool parsesFragment({
    required bool quotesAsMentions,
    required bool exactQuoteEnabled,
    required bool hasMcmpAnchor,
  }) {
    // An MCMP anchor already pins the quoted message, so a leading ">" line
    // there is the author's own text and must not be eaten.
    if (hasMcmpAnchor) return false;
    return !quotesAsMentions || exactQuoteEnabled;
  }

  /// A fragment is cut out only when something will display it back.
  ///
  /// With a bubble in front of the message the fragment would merely be
  /// repeated, so it goes. With replies rendered as mentions and nothing
  /// matched there is no bubble at all, and cutting the line out would
  /// silently swallow the only excerpt the sender paid payload for; it stays
  /// in the body verbatim instead.
  static bool stripsFragment({
    required bool quotesAsMentions,
    required bool fragmentResolved,
  }) => !quotesAsMentions || fragmentResolved;

  /// Whether an incoming reply is drawn as a quote rather than as a plain
  /// mention.
  ///
  /// Two anchors qualify, and both require a message that was actually found.
  /// An MCMP v3 anchor names its target by author and timestamp, and
  /// [replyToMessageId] is the local post it matched. [replyIsExact] is the
  /// plain-text fragment's outcome, decided once on receipt — which is also
  /// where `AppSettings.exactQuote` was consulted, so this answer does not
  /// depend on it a second time.
  ///
  /// An anchor that resolved to nothing is deliberately not enough. There is
  /// no message to show inside the bubble and none to scroll to, so a mention
  /// states the little that is known more honestly than an empty quote would.
  static bool rendersAsQuote({
    required int? containerReplyTimestamp,
    required String? replyToMessageId,
    required bool replyIsExact,
  }) =>
      replyIsExact ||
      (containerReplyTimestamp != null && replyToMessageId != null);

  /// Appended when the fragment is shorter than the message it came from, so a
  /// quote that could not be resolved still reads as an excerpt. Stripped
  /// again before matching.
  static const String _ellipsis = '...';

  static final RegExp _whitespace = RegExp(r'\s+');
  static final RegExp _leadingBracketMention = RegExp(r'^@\[[^\]]+\]\s*');
  static final RegExp _leadingPlainMention = RegExp(r'^@\S+\s+');

  /// Trailing whitespace and punctuation are cut off a fragment so the
  /// ellipsis does not hang off a comma or a dangling space. A question
  /// mark is kept — it carries meaning the reader recognises the message by.
  static final RegExp _fragmentTrailing = RegExp(r'[\s.+,-]+$');

  /// Tried in this order when matching a transliterated fragment. Extended
  /// first because it is a superset of the standard table and the more common
  /// choice, transliteration last because it is the least look-alike of the
  /// three.
  static const List<Map<String, String>> _builtInCharMaps = [
    Cyr2Lat.extendedCharMap,
    Cyr2Lat.defaultCharMap,
    Cyr2Lat.transliterationCharMap,
  ];

  /// Wire form of a reply: "@[sender] text", with a ">fragment" line inserted
  /// when the mention alone would not identify the quoted message.
  ///
  /// [enabled] is false when the user turned the feature off or when the
  /// message travels as MCMP v3, which already carries an exact anchor. With
  /// [fragmentForLatest] off no fragment is spent when [quotedMessageId] is
  /// the newest message from [senderName] in [history] either, a bare
  /// mention resolving to it; on, the newest message is quoted like any
  /// other, since a receiver's newest message from that author need not be
  /// the sender's, and [history] goes unread.
  ///
  /// [maxFragmentBytes] is the airtime budget for the fragment, measured on the
  /// wire: bytes rather than characters, and counted after cyr2lat
  /// transliteration, since that is what the packet actually pays for.
  ///
  /// [outboundCharMap] is the cyr2lat table this message will be transliterated
  /// with, or null when it travels untransliterated. The fragment itself is cut
  /// from the readable original — transliteration happens later, to the whole
  /// message at once — but the budget is spent in transliterated bytes.
  ///
  /// [quoteFragment] is the quote line as the composer shows it, which the
  /// user may have shortened by hand to save payload ([composerReply]). It
  /// takes the place of the budget's cut whenever a fragment is due and it
  /// still quotes the start of [quotedText].
  static String formatReply({
    required String senderName,
    required String text,
    required String? quotedText,
    required String? quotedMessageId,
    required List<ChannelMessage> history,
    required bool enabled,
    required bool fragmentForLatest,
    required int maxFragmentBytes,
    Map<String, String>? outboundCharMap,
    String? quoteFragment,
  }) => formatReplyWith(
    senderName: senderName,
    text: text,
    quotedText: quotedText,
    quotedMessageId: quotedMessageId,
    history: history,
    authorOf: (message) => message.senderName,
    idOf: (message) => message.messageId,
    enabled: enabled,
    fragmentForLatest: fragmentForLatest,
    maxFragmentBytes: maxFragmentBytes,
    outboundCharMap: outboundCharMap,
    quoteFragment: quoteFragment,
  );

  /// [formatReply] over any kind of message, for conversations whose
  /// messages do not carry their author: [authorOf] names it the way a
  /// reply's mention would, null when the conversation cannot, and [idOf]
  /// identifies the message.
  static String formatReplyWith<T>({
    required String senderName,
    required String text,
    required String? quotedText,
    required String? quotedMessageId,
    required List<T> history,
    required String? Function(T message) authorOf,
    required String Function(T message) idOf,
    required bool enabled,
    required bool fragmentForLatest,
    required int maxFragmentBytes,
    Map<String, String>? outboundCharMap,
    String? quoteFragment,
  }) {
    final mention = _mention(senderName);
    var fragment = enabled
        ? _fragmentFor(
            senderName,
            quotedText,
            quotedMessageId,
            history,
            authorOf,
            idOf,
            fragmentForLatest,
            maxFragmentBytes,
            outboundCharMap,
          )
        : null;
    if (fragment != null && quoteFragment != null && quotedText != null) {
      fragment = _canonicalFragment(quoteFragment, quotedText) ?? fragment;
    }
    if (fragment == null) return '$mention$text';
    return '$mention$_marker$fragment\n$text';
  }

  /// Takes the quote line off an incoming reply and matches it against
  /// [history]. [body] is what follows the mention; [extraCharMaps] adds
  /// user-defined cyr2lat profiles to the built-in tables.
  ///
  /// Returns null when [body] carries no quote line, which is the common case
  /// for messages from other clients.
  static ResolvedQuote<ChannelMessage>? resolveReply({
    required String body,
    required String mentionedNode,
    required List<ChannelMessage> history,
    List<Map<String, String>> extraCharMaps = const [],
  }) => resolveReplyWith(
    body: body,
    mentionedNode: mentionedNode,
    history: history,
    authorOf: (message) => message.senderName,
    textOf: (message) => message.text,
    extraCharMaps: extraCharMaps,
  );

  /// [resolveReply] over any kind of message; see [formatReplyWith].
  static ResolvedQuote<T>? resolveReplyWith<T>({
    required String body,
    required String mentionedNode,
    required List<T> history,
    required String? Function(T message) authorOf,
    required String Function(T message) textOf,
    List<Map<String, String>> extraCharMaps = const [],
  }) {
    final line = splitQuoteLine(body);
    if (line == null) return null;
    return ResolvedQuote(
      text: line.text,
      fragment: line.fragment,
      quoted: _findQuoted(
        history,
        mentionedNode,
        line.fragment,
        extraCharMaps,
        authorOf,
        textOf,
      ),
    );
  }

  /// The quote line [body] starts with, taken apart without matching it: the
  /// fragment as written and the text after the line, or null when there is
  /// none. [body] is what follows the reply's mention.
  static ({String fragment, String text})? splitQuoteLine(String body) {
    if (!body.startsWith(_marker)) return null;
    final newline = body.indexOf('\n');
    if (newline <= _marker.length) return null;
    return (
      fragment: body.substring(_marker.length, newline),
      text: body.substring(newline + 1),
    );
  }

  /// The reply a composer's [text] still carries. [prefix] is the mention
  /// and quote line the composer put in front of the draft, for a reply to
  /// [senderName]'s [quotedText].
  ///
  /// The quote line may be edited by hand as long as it still quotes the
  /// start of [quotedText]. A fragment shortened from its end, which is how
  /// a quote is trimmed to save payload, keeps the reply, and [formatReply]
  /// sends it as trimmed through its `quoteFragment`. Returns the prefix
  /// [text] starts with, that prefix as the wire will carry it, and the
  /// fragment of its quote line as typed, null when the prefix has none.
  /// The wire form is what the composer's byte counter puts in front of the
  /// draft on every keystroke: it needs no history, while [formatReply]
  /// does, and reading history merges shared history anew each time.
  /// Returns null altogether once the mention is touched or the line quotes
  /// something else, which drops the reply.
  static ComposerReply? composerReply({
    required String text,
    required String prefix,
    required String senderName,
    required String? quotedText,
  }) {
    final mention = _mention(senderName);
    if (text.startsWith(prefix)) {
      final line = prefix.startsWith(mention)
          ? splitQuoteLine(prefix.substring(mention.length))
          : null;
      return (prefix: prefix, wirePrefix: prefix, fragment: line?.fragment);
    }
    if (quotedText == null ||
        !prefix.startsWith('$mention$_marker') ||
        !text.startsWith(mention)) {
      return null;
    }
    final line = splitQuoteLine(text.substring(mention.length));
    if (line == null) return null;
    final wireFragment = _canonicalFragment(line.fragment, quotedText);
    if (wireFragment == null) return null;
    return (
      prefix: '$mention$_marker${line.fragment}\n',
      wirePrefix: '$mention$_marker$wireFragment\n',
      fragment: line.fragment,
    );
  }

  static String _mention(String senderName) => '@[$senderName] ';

  static String? _fragmentFor<T>(
    String senderName,
    String? quotedText,
    String? quotedMessageId,
    List<T> history,
    String? Function(T message) authorOf,
    String Function(T message) idOf,
    bool fragmentForLatest,
    int maxFragmentBytes,
    Map<String, String>? outboundCharMap,
  ) {
    if (quotedText == null || quotedText.isEmpty) return null;
    if (!fragmentForLatest) {
      for (var i = history.length - 1; i >= 0; i--) {
        final candidate = history[i];
        if (authorOf(candidate) != senderName) continue;
        if (idOf(candidate) == quotedMessageId) return null;
        break;
      }
    }
    return _buildFragment(quotedText, maxFragmentBytes, outboundCharMap);
  }

  /// Cuts [text] down to [maxFragmentBytes] wire bytes without splitting a
  /// character, and marks the cut with an ellipsis. Trailing whitespace and
  /// punctuation are dropped first so the ellipsis does not hang off a comma
  /// or a half-typed space. Returns null when nothing usable is left, so
  /// callers can fall back to a bare mention.
  static String? _buildFragment(
    String text,
    int maxFragmentBytes,
    Map<String, String>? charMap,
  ) {
    final source = _normalize(text);
    if (source.isEmpty) return null;
    final buffer = StringBuffer();
    var bytes = 0;
    var truncated = false;
    for (final rune in source.runes) {
      final char = String.fromCharCode(rune);
      final onWire = charMap == null ? char : (charMap[char] ?? char);
      final charBytes = utf8.encode(onWire).length;
      if (bytes + charBytes > maxFragmentBytes) {
        truncated = true;
        break;
      }
      buffer.write(char);
      bytes += charBytes;
    }
    final fragment = buffer.toString().replaceFirst(_fragmentTrailing, '');
    if (fragment.isEmpty) return null;
    return truncated ? '$fragment$_ellipsis' : fragment;
  }

  /// [fragment] in the form the wire carries, when it still quotes the start
  /// of [quotedText]. An ellipsis, whole or partly deleted, and trailing
  /// punctuation come off, and the ellipsis goes back on when the fragment
  /// stops short of the message, as [_buildFragment] marks its own cut:
  /// receivers strip a whole ellipsis before matching and never a partial
  /// one, so a quote trimmed by hand down to one or two dots would match
  /// nothing. Null when nothing is left or the fragment quotes something
  /// else.
  static String? _canonicalFragment(String fragment, String quotedText) {
    final core = fragment.replaceFirst(_fragmentTrailing, '');
    if (core.isEmpty) return null;
    final source = _normalize(quotedText).replaceFirst(_fragmentTrailing, '');
    if (!source.startsWith(core)) return null;
    return core.length < source.length ? '$core$_ellipsis' : core;
  }

  /// The most recent message from [mentionedNode] that [fragment] was cut
  /// from.
  static T? _findQuoted<T>(
    List<T> history,
    String mentionedNode,
    String fragment,
    List<Map<String, String>> extraCharMaps,
    String? Function(T message) authorOf,
    String Function(T message) textOf,
  ) {
    if (history.isEmpty) {
      return null;
    }
    final literalDots = fragment.endsWith('..') && !fragment.endsWith(_ellipsis);
    final mc1Cut = literalDots &&
        fragment.substring(0, fragment.length - 2).characters.take(11).length == 10;
    final needle = fragment.endsWith(_ellipsis)
        ? fragment.substring(0, fragment.length - _ellipsis.length)
        : mc1Cut ? fragment.substring(0, fragment.length - 2) : fragment;
    if (needle.isEmpty) {
      return null;
    }
    final charMaps = _builtInCharMaps.followedBy(extraCharMaps);
    for (var i = history.length - 1; i >= 0; i--) {
      final candidate = history[i];
      if (authorOf(candidate) != mentionedNode) continue;
      if (_matches(textOf(candidate), fragment, needle, literalDots, charMaps)) {
        return candidate;
      }
    }
    return null;
  }

  /// A direct prefix match covers the normal case. When the reply was sent
  /// with cyr2lat the fragment arrived transliterated while the original sits
  /// in history in Cyrillic, so the candidate is put through every known
  /// substitution table and compared again. Encoding the candidate rather than
  /// decoding the fragment keeps this unambiguous: several Cyrillic letters
  /// map onto the same Latin one, so the reverse direction has no single
  /// answer.
  static bool _matches(
    String candidateText,
    String fragment,
    String needle,
    bool literalDots,
    Iterable<Map<String, String>> charMaps,
  ) {
    final candidate = _normalize(candidateText);
    if (literalDots && candidate.startsWith(fragment)) {
      return true;
    }
    if (candidate.startsWith(needle)) return true;
    for (final charMap in charMaps) {
      if (_transliterate(candidate, charMap).startsWith(needle)) return true;
    }
    return false;
  }

  /// Whitespace is collapsed and trimmed before a fragment is cut and again
  /// before a candidate is compared, so a quote taken from a multi-line
  /// message still matches the message it came from.
  static String _normalize(String text) =>
      _stripReplyScaffolding(text).replaceAll(_whitespace, ' ').trim();

  /// Drops the reply scaffolding a quoted message may itself begin with: a
  /// quote line of its own, or a mention of somebody else. Anchoring to that
  /// would point at the previous conversation rather than at what the author
  /// actually wrote, so both sides strip it before a fragment is cut or
  /// compared.
  static String _stripReplyScaffolding(String text) {
    var result = text.trimLeft();
    while (true) {
      final mention =
          _leadingBracketMention.matchAsPrefix(result) ??
          _leadingPlainMention.matchAsPrefix(result);
      if (mention != null && mention.end > 0) {
        result = result.substring(mention.end).trimLeft();
        continue;
      }
      if (result.startsWith(_marker)) {
        final newline = result.indexOf('\n');
        if (newline > 0) {
          result = result.substring(newline + 1).trimLeft();
          continue;
        }
      }
      return result;
    }
  }

  static String _transliterate(String text, Map<String, String> charMap) {
    final buffer = StringBuffer();
    for (final rune in text.runes) {
      final char = String.fromCharCode(rune);
      buffer.write(charMap[char] ?? char);
    }
    return buffer.toString();
  }
}
