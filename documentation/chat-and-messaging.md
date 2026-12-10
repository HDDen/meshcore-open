# Chat & Messaging

## Overview

The app supports two chat modes:
- **Direct messages**: Encrypted point-to-point messages to individual contacts
- **Channel messages**: Broadcast messages to shared channels (see [Channels](channels.md))

This page covers direct messaging. For channel chat, see the Channels documentation.

## CyrToLat profile edits and reset

Built-in CyrToLat profiles can be edited just like custom profiles. Saved names
and replacement rules survive other preference changes and app restarts.
Deleting a built-in profile removes it from the current settings visit and clears
its edits. On the next visit to App Settings, or after restarting the app, the
missing built-in profile returns with its factory name and rules. Existing edited
profiles are left intact. Custom profiles stay deleted; the last remaining profile
cannot be removed. Deleting the selected profile selects a remaining profile.

## Android keyboard after backgrounding

Moving the app to the background closes the Android keyboard input session and
releases the editor focus. The unsent draft and selection remain intact; tap the
message field to continue typing after returning. Temporary interruptions that
only make the app inactive do not close the editor. When the Android window
regains focus, it requests fresh system insets so Flutter can update its layout.

## Messaging preferences

**Modification settings → Messaging** has three settings screens:
**General**, **Adaptive TX Power**, and **Additional identities**. General contains
mention and quotation options, Shared History and its channel deduplication option,
retransmission warnings, last-hop signal display, long-packet echo recovery,
direct-message early recovery, and phantom-channel suppression. Deduplication
still requires channel Shared History. The mobile background TCP switch stays
on the main settings screen.

## How to Access

From the Contacts screen, tap any Chat-type contact to open the ChatScreen.

## Chat Screen Layout

### App Bar

- **Title**: Contact name
- **Subtitle**: Current routing path label (e.g., "2 hops", "flood (auto)", "direct (forced)") and unread count. Tapping the subtitle shows the full path details.
- **Action button**:
  - **Overflow menu** (⋮ icon): Contains Search Messages, Routing, Info, Telemetry, Settings, Chat Background, and Clear Chat. Routing opens the routing sheet where you can switch between Auto, Direct, and Flood routing and manage recent paths (hop count, round-trip time, age, success count, color-coded by repeater). Info shows a dialog with contact type, path, GPS coordinates, and public key.

### Message List

- Scrollable list with newest messages at the bottom
- **Outgoing messages**: Right-aligned, primary color background. **Failed messages** change to a red-toned error container background
- **Incoming messages**: Left-aligned, grey background with a colored avatar (initial letter or first emoji of sender name; color is deterministic from a hash of the sender name)
- Long-press a message and choose **Bookmark** to show a yellow bookmark on the bubble. **Show bookmarks** in the chat menu toggles a filter for bookmarked messages; use **Bookmarks** in the Channels screen menu to browse saved messages, including those from deleted contacts or channels. From the bookmarks list, copy a message with its copy button. It is ordered oldest-to-newest and opens at the newest message. The Export screen can save or share a dated Markdown file, grouped by contact and then channel, with linked URLs and URL-image embeds. Links remain tappable, and supported URL-image previews are shown when **Load images from links** is enabled in App Settings.
- Bubble width capped at 72% of screen width
- Hyperlinks rendered as tappable green underlined text
- Message text follows the system font size (Android/iOS accessibility text size); pinch-to-zoom scales on top of it
- **Pinch-to-zoom**: Two-finger zoom (0.8x–1.8x) and double-tap to reset
- **Jump to bottom**: Floating button appears when scrolled away from the bottom
- **Reply swipe on mobile**: Swipe a message left to reply. Vertical scrolling leaves the reply composer closed.
- **Unread messages**: Incoming messages count as unread while another screen or dialog covers the chat. Returning marks them read and keeps the loaded history and scroll position.
- **Lazy loading**: Scrolling to top loads older messages from storage. The newest 200 messages are kept in memory; up to 1000 per conversation are kept in storage
- **Arrival order**: Messages are ordered by when they arrived on this device, not by the sender's clock. If a message's time is more than 5 minutes in the future, a small clock-warning icon appears next to its time (the sender's clock is probably wrong); tap it for an explanation

### Chat Background

From the overflow menu in a direct chat or a channel, **Chat background**
lets you choose a color or local photo and adjust its fade. The setting follows
the contact or channel when you reopen it. A theme can supply a default
background or override individual chat backgrounds while the theme is active.
Choose **None** to clear the chat's own background.

In **Settings → App Settings → Themes → Holidays**, you can enable short
effects for holiday greetings. They play once for a new visible message in
the active chat. Existing history stays quiet.
[Themes](themes.md#holiday-message-animations)

### Message Search

Search Messages is available from the Contacts and Channels list menus and from each contact, room-server, or channel chat. On Windows and Linux, Ctrl+F opens the same sheet.

- Input is case-insensitive and debounced for 1500 ms. Query preparation also includes variants from the current cyr2lat profiles; it is shared by search entry points without changing punctuation or whitespace matching.
- Stored compressed text is decoded before matching; binary image payloads are not presented as searchable text.
- Results appear in bounded batches without blocking the UI and are sorted newest first.
- Channel searches deduplicate the same message saved under multiple node scopes and prefer a copy that can be materialized in the open chat.
- Tapping a result opens its conversation, loads enough history to find the target, scrolls to it and briefly highlights it. Search state/results remain available when returning from the chat.
- The Contacts entry searches contacts and room servers. The Channels entry searches channels and also the contact/room categories enabled for the Channels screen. Per-chat search limits the same engine to that one conversation.
- With shared history enabled, configured secondary node scopes are included. Offline shared mode searches its already merged cross-node view; single-node offline mode remains limited to the selected node.

Conversation history is bounded to the most recent 500 retained messages per contact or channel. Lazy loading and search operate on the rows still present in the corresponding scoped stores.

### Input Bar

- **Send action button** (left, ⊕ icon): Opens a menu with **Send GIF** (GIF picker bottom sheet) and **Share my location**
- **Share my location**: Sends your radio's current position (from the radio, not the phone's GPS) as a location pin. You're asked for a label (default: your node name) before sending; the keyboard's Send key confirms. If the radio reports no usable position (none set, or 0,0), the item is hidden and a snackbar says "Your radio has no location set". Location shares follow the same send cooldown as typed messages and are never sent as a reply. In channel chat the menu also holds **Send low-res image over radio** when image messages are set up
- **Translation button** (optional, between GIF and text field): Shown only when translation is enabled in App Settings. Tap to configure outgoing-message translation language and on/off toggle.
- **Text field** (center): Auto-capitalization, enforces UTF-8 byte limit in real-time
- **Send button** (right): Submits the message
- On desktop: Enter/Numpad Enter also submits
- When a GIF is selected, the text field shows an inline GIF preview with a dismiss button

## Message Types

| Type | Wire Format | Display |
|---|---|---|
| Plain text | Raw UTF-8 string | Inline text with link detection |
| URL image preview | Image URL in text (per-contact opt-in; requires internet) | Downloaded inline preview |
| GIF | `g:<giphy-id>` | Inline GIF image from Giphy CDN |
| Location pin | `m:<lat>,<lon>\|<label>\|...` | Location icon + label; tap to open map |
| Reaction | `r:<hash>:<emoji-index>` | Applied to target message as emoji pill |

## Message Status

Outgoing messages display a status indicator:

| Status | Icon | Meaning |
|---|---|---|
| Pending | Grey double-check | Queued, waiting for device to transmit (visually identical to Sent) |
| Sent | Grey double-check | Device confirmed transmission (visually identical to Pending) |
| Delivered | Green double-check | Remote node acknowledged receipt |
| Failed | Red X | All retries exhausted |

### Message Tracing Mode

When enabled in App Settings, additional metadata appears inside each bubble:
- Timestamp (HH:MM)
- Retry count (e.g., "Retry 2 of 4") — only shown for outgoing messages where at least one retry has occurred
- Status icon (outgoing only)
- Round-trip time in seconds (if delivered)

## Message Length Limits

- **Direct messages**: 156 bytes (UTF-8) — enforced in real-time by the input formatter
- **Channel messages**: 160 minus sender name UTF-8 byte length minus 2 bytes for the `"<name>: "` prefix (the name counts as at most 31 bytes, and as 31 when unknown)
- Over-length paste shows a snackbar error

## Send Queue

Only one message per contact can be in-flight at a time (to avoid overflowing the firmware's 8-entry ACK table). If you send multiple messages rapidly, they are queued and sent sequentially — each waits for the previous one to be delivered, fail, or exhaust retries before transmitting.

## Retry Mechanism

When a direct message is sent:

1. The app computes an expected ACK hash: `SHA256([timestamp][attempt][text][selfPubKey])[0:4]` — matching the firmware's hash calculation. If SMAZ compression is enabled, the compressed text (not the original) is hashed
2. On device acknowledgment (`RESP_CODE_SENT`), the message transitions to "sent" and a timeout timer starts. If that acknowledgment never arrives (for example a dropped BLE notification), a backup timer (the delivery timeout plus 5 seconds) runs the normal retry path instead of leaving the message pending; a late ACK still marks it delivered
3. **Timeout duration**: Preferably from the ML timeout prediction service; otherwise from the device's own `est_timeout` in `RESP_CODE_SENT` (clamped to the physics range); otherwise calculated from LoRa airtime physics: `500 + (airtime × 6 + 250) × (pathLength + 1)` ms for direct paths, `500 + 16 × airtime` ms for flood (airtime is estimated from the radio's current spreading factor, bandwidth, and coding rate). The result is capped at 45 seconds.
4. On timeout, the message is retried with **exponential backoff**: `1000 × 2^retryCount` ms (1s, 2s, 4s, 8s, 16s...)
5. **Max retries**: Configurable (default 5, range 2–10)
6. After max retries, the message is marked "failed" — but a **60-second grace window** remains during which a late ACK can still resolve the message to "delivered"
7. If **Clear Path on Max Retry** is enabled (App Settings), the contact's stored routing path is automatically cleared when max retries are exhausted
8. **Auto route rotation**: When enabled (and no manual path override is set), the retry service uses a diversity window to avoid re-using recently tried paths, cycling through known routes on each attempt

Timeout learning uses the route of the attempt confirmed by the ACK. For example,
if a direct attempt is confirmed after a retry was sent by flood, the app learns
the direct route's delivery time. When the ACK does not identify a reliable route,
it can still mark the message delivered, but it does not train the timeout model.
The message size used for learning is the UTF-8 size of its prepared outgoing text,
including a prepared compressed or signed container.

If the node's `SENT` reply is lost but the recipient's valid ACK arrives,
the ACK still marks the message delivered and cancels a scheduled retry. This
also works during the failed-message grace window. Without a confirmed route,
that delivery does not teach the timeout model or increase a route's score.
If the original radio operation is still finishing, its CPU protection lasts
until that operation completes.

### Manual Retry

Long-press a failed message → "Retry" to re-send using the current routing settings.

## Reactions

Add emoji reactions to incoming messages (not your own):

1. Long-press (or right-click on desktop) a message
2. Select "Add reaction" from the context menu
3. Choose from quick emojis (thumbs up, heart, laugh, party, clap, fire) or browse the full emoji picker
4. Reactions appear as pills below the message bubble with emoji and count
5. Pending reactions show at 50% opacity with a spinner
6. Failed reactions show a red retry icon (tap to retry)

### Receiving MeshCore One (MC1) messages

Incoming MC1 text reactions
use `@[target author]emoji\nhash`, the older `emoji@[target author]\nhash`, or
`emoji\nhash` in a direct conversation. The hash is the first five bytes of
SHA-256 over UTF-8 message text followed by the sender's four-byte little-endian
timestamp, encoded as eight Crockford Base32 characters. The target author is
matched separately for channel messages.

Receive support covers ordinary channel text, direct conversations, room
posts and binary channel datagrams. It does not change our outgoing reaction or reply format.

- MC1 replies with a ten-grapheme preview and `..` are resolved against local
  history. If several messages from the mentioned author match, the newest
  matching message is used. Existing quote display settings still apply. If the
  original is missing, its excerpt remains available without a jump target.
- Reaction matching uses the original decoded body before quote presentation
  removes the mention/preview. Crockford alternate spellings (`O` for `0`,
  `I`/`L` for `1`) are normalized.
- Reactions that arrive before their target are hidden from the chat and wait
  in a session-local queue. The queue holds at most 512 reactions across chats,
  expires entries after 24 hours, and is cleared on radio/session history reset.
  Unmatched reactions are not restored after restarting the app. Matching is
  limited to loaded messages; an original outside that window must be loaded
  before it can be matched.
- Applied reactions are saved on their target message, and repeated delivery of
  the same MC1 reaction does not increase its count. A failed target write keeps
  the waiting reaction available for another attempt.
- Room-post reactions match the author's four-byte public-key prefix and the
  timestamp-free hash `SHA-256(0x01 + UTF-8(post text))`, rather than the server's
  timestamp or the author's contact name. Unknown reacting room authors are
  represented by their prefix.
- Binary channel reactions use `SHA-256(0x01 + data)`: the complete original
  data field, including the sender-name envelope and format bytes, without the
  packet timestamp, route or data-type field. This covers MCOimg (`0x0120`) and
  MeshSeq (`0x0180`), including reactions received before the datagram. MeshSeq
  is retained as an unsupported-content card; it is not played by this client.
  Old history rows without original binary bytes cannot be matched reliably.
- Direct reactions may target either participant's messages. Native reaction
  targeting rules remain unchanged. Room targets require an eight-digit hex
  author prefix and the mention-first form. Channel reactions accept both
  mention-first and legacy emoji-first forms; direct reactions omit the target
  author. Emoji recognition follows MC1's single-grapheme/first-scalar rule
  using a pinned Unicode 17.0 Emoji property table, without Unicode property
  regex escapes. The Unicode data license is in `third_party/unicode_emoji/LICENSE.txt`.

The simplified-mentions preference controls chip appearance. MC1 uses the same
reply rendering path and does not need a separate performance toggle. Ordinary
messages are rejected by cheap prefix/suffix checks before reaction/reply work.
Target authors are checked before decoding and SHA-256. A pending-reaction replay
shares a temporary cache keyed by message object, discarded after that replay;
there is no persistent/global message-hash cache. Reaction-only copies inherit
that replay's cached hash; changing hash inputs requires a new calculation.
Per-chat queue counts skip empty chats without walking other chats' pending
entries or allocating a result list. Expiration and sender blocking are checked
before an existing queue is used. Quote fragments are prepared
once per history search and the reply regex is reused.

For an owner-run comparison on a fixed synthetic corpus:
`flutter test test/benchmarks/mc1_receive_benchmark_test.dart --dart-define=MC1_RUN_BENCHMARK=true --reporter expanded`.
It checks output equivalence and prints timings for the frozen old matcher and
the current matcher, plus old/current reply detection and empty-chat queue checks. It excludes BLE, SQL,
rendering and energy consumption; no measured speedup is claimed without results.

Regression coverage: `test/helpers/mc1_receive_baseline_test.dart` preserves the
owner-validated native contracts and updates the former gap cases;
`test/helpers/mc1_reception_test.dart` covers matching, waiting and persistence
boundaries. The existing reaction and exact-quote suites remain applicable.

## Context Actions (Long-Press / Right-Click)

| Action | Availability | Description |
|---|---|---|
| Add reaction | Incoming messages only | Opens emoji picker |
| View path | All platforms: long-press/right-click menu | Shows message routing path |
| Copy | All messages | Copies text to clipboard |
| Translate | Incoming messages only (when translation is enabled and not yet translated) | Translates the message on-demand using the on-device model |
| Mark as Unread | Incoming messages only | Marks this message and all subsequent incoming messages as unread |
| Delete | All messages | Removes locally (not from mesh) |
| Retry | Failed outgoing messages | Re-sends the message |
| Open chat with sender | Room server chats | Opens 1:1 chat with the message sender |

## Image and translation setup

Enable URL images in the contact’s chat settings to preview supported image links; see [URL images](additional-features.md#url-image-previews). Mesh image packets are currently sent through channel chat, not this direct-message composer. Set up translation and download a model in [App Settings](settings.md#translation) before using incoming or pre-send translation.


## Reaction and GIF picker spacing

In direct and channel chats, reaction and GIF panels keep their content above
the system navigation area and the keyboard. The shared sheet reserves the
larger bottom inset once, so a child SafeArea does not add the same gap again.
The reaction picker keeps the Advanced mod's categories, quick reactions and
scrollable header. The GIF panel can shrink when the keyboard is visible;
empty results and error/retry content can scroll in a short window.

Choosing a GIF still inserts it into the composer for review before sending.
Typing in GIF search does not make requests until submitting the search.
Closing either picker makes no selection and sends no message.

## Quick compression selection

The chat header menu shows the selected compression mode. In channels it appears
before Edit channel; in contact and room-server chats it appears before Settings.
Choose Off, MCMP, SMAZ, Cyr2Lat or MCOtxt. This changes the same local per-chat
preferences as the existing settings; version, signature and profile options
remain available there.
