import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mc1_emoji.dart';

void main() {
  test('MC1 emoji rule supports modifiers, flags, keycaps and ZWJ clusters', () {
    for (final value in ['👍', '👍🏽', '🏽', '🇫🇷', '1️⃣', '#️⃣',
      '👨‍👩‍👧‍👦', '❤️', '©️', '®️', '↔️', '⌨️']) {
      expect(isMc1ReactionEmoji(value), isTrue, reason: value);
    }
  });

  test('single ASCII symbols and unpresented low scalars are ordinary text', () {
    for (final value in ['', '1', '#', '*', '©', '®', '↔', '⌨']) {
      expect(isMc1ReactionEmoji(value), isFalse, reason: value);
    }
  });

  test('nearby symbols and unassigned gaps do not become hidden reactions', () {
    for (final value in ['中', '∀', '✓', '\u{1F100}', '\u{1FA7D}',
      '👍👍', '👍 thanks', '👍\n']) {
      expect(isMc1ReactionEmoji(value), isFalse, reason: value);
    }
  });
}
