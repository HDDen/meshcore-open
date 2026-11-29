# Channel message filter

Open **Settings → Message filter** (before App Settings). The filter starts **off**;
individual channels can be excluded. This guide covers spam/content verdicts, not
[per-channel region display filtering](regions.md#per-channel-message-display-filter-mcoa).

## Rules and verified identities

Rules match text, sender name or both, using substring, whole-word or exact matching.
The editor scrolls with the keyboard, keeping labels and actions accessible.

| Rule | Verified MCMP identity |
|---|---|
| Name/text rule without a key | Existing name/text matching |
| Sender rule with a retained key | Matching verified key survives sender rename; another verified key with the same name does not match. Without a verified signature, fall back to the stored name |
| MCMP key | Exactly 64 hexadecimal public-key characters, locked Exact matching. Matches only a successfully verified signature, independently of name; unsigned messages do not match |

Filtering a verified signed sender from the message menu creates an MCMP-key rule.
Keyed rules show a key icon and identity in the editor/confirmation. Renaming/toggling
a keyed sender rule retains identity; switching to Text removes its sender binding.
Old name-only rules retain their behavior. MCMP-key rules round-trip in the existing
`mcoaMessageFilter` backup section, not as upstream name/text rules or official-format
MeshCore fields. See [backup](backup-and-restore.md#спам-фильтр-и-учебные-примеры).

Manual rule changes also project onto older posts in chat and search. On SQLite,
changed rule marks for loaded posts save 1 s after the last edit. Manual spam marks
and automatic verdicts remain; a restored post keeps its exception after restart.

## Optional automatic checks

Two independent switches start off: **Repeated publications** (both sender cases
below) and **Repeated characters**.

| Check | Condition |
|---|---|
| Same-sender repeated publication | At least 3 words and 10 characters; 2–5 sends (default 2), each gap at most 10 minutes |
| Cross-sender repeated publication | At least 6 words and 10 characters; third distinct sender within 30 minutes |
| Repeated characters | At least 20 identical consecutive characters, excluding digits and whitespace |

Reply/bracketed/plain mentions of our node or channel alias skip publication checks.
A synced copy of an indexed publication does not count twice. The session-local tracker
keeps at most 1,000 recent publications per channel. Restoring a post exempts that text
from publication checking in that channel for the current session.

## Local learning

**Learn from spam feedback** is a separate opt-in on SQLite platforms. Mark as spam
and Not spam label examples in the current profile. The model needs at least **two
spam examples and one ordinary-conversation example** before filtering.

All nodes in the current app data folder share one SQLite corpus. Manual labels keep
separate examples for different senders of the same text. Ordinary examples are written
in short batches; consecutive same-sender/same-text examples are skipped, while a
different sender can add another. Limits are 300 ordinary examples and 200 per manual
class. Disabling learning clears the active model; **Reset learning** clears the corpus,
preserving rules and message history. Backup of examples is optional and separate.

If feedback is requested while learning is off, the confirmation can enable it and
then apply the action. Cancel applies nothing. Cancelling Not spam leaves text visible
in its expanded preview with its filter label. Turning the filter off displays existing
marked posts again; sender-block state is separate.

## Review, restore and selection

Filtered posts stay in history. Choose hidden rows or expandable placeholders. Both
single posts and adjacent same-day groups expand **inline**, using compact text; group
placeholders do not navigate to another screen. The single header shows the actual
sender. Expanded contents span the width and align left; sender-rule details do not
add a duplicate sender heading. Body and reason share the compact font size.

**Filtered messages** in the channel menu separately reviews loaded filtered posts.
Review rows show the sender-and-message line at full width with actions, omitting
extra sender/reason/pattern headers. **Not spam** restores a post. **Unblock sender**
disables all matching name/verified-key sender rules without deleting them; text rules
and other senders stay unchanged. Shared copies are read-only for verdict changes.

Incoming-message actions are Mark as spam, Filter this sender, Filter similar messages;
icons/text use Attention when defined, otherwise the existing theme accent. If enabled,
legacy Block contact follows that group. Bookmark is above Select messages near the
bottom; Select messages precedes Delete.

Long-press → **Select messages**, then tap rows or Select all loaded messages. Selection
also starts by long-pressing a post in review or an expanded group. Copy keeps chat
order. Local deletion requires confirmation; bulk spam actions apply only to eligible
current-node posts. Shared-history posts can be copied. Bulk Not spam asks once to
enable learning for the selection.

## Search, unread and notifications

While filtering applies to the channel, normal preview and text search skip filtered
posts. Newly rule-matched posts add neither unread count nor notification. Hide mode
still offers Load older messages when a whole page is filtered. Disabling the channel
filter reveals its marked posts without deleting verdicts. The region display denylist
has different semantics: it does not suppress notifications or mark messages read.

## Legacy sender blocker

Block contact and Blocked senders belong to the older, separate mechanism, hidden and
inactive by default. Stored rules and blocked-message metadata are retained; while
disabled they do not hide posts or suppress notifications. The modern message filter
continues independently. Public builds keep the legacy mechanism disabled; access
handling for private builds belongs to private-module documentation.

## Sources and verification

| Area | Starting point |
|---|---|
| Settings/rules | [settings screen](../lib/screens/message_filter_settings_screen.dart), [model](../lib/models/message_filter.dart), [rule matcher](../lib/services/message_filter/message_filter_rules.dart) |
| Verified sender binding | [identity](../lib/helpers/sender_filter_identity.dart) |
| Repeated publications | [duplicate tracker](../lib/services/message_filter/duplicate_tracker.dart) |
| Learning | [learning service](../lib/services/message_filter/message_filter_learning.dart) |
| Hidden/review UI and selection | [filtered message widget](../lib/widgets/filtered_channel_message.dart) |

For changes to these mechanisms, the owner can run the relevant group, for example:

```powershell
flutter test test/services/message_filter/sender_key_filter_test.dart test/services/message_filter/duplicate_tracker_test.dart
flutter test test/services/message_filter/message_filter_learning_test.dart test/storage/message_filter_training_sql_test.dart
flutter test test/widgets/filtered_channel_message_test.dart test/screens/message_filter_settings_screen_test.dart
```

These are behavior checks, not required for documentation-only edits. Historical
wording is retained in the [channel archive](archive/channels-filtering-2026-11-26/README.md).
