# Channels

## Overview

Channels broadcast group traffic encrypted with a 16-byte PSK. Peers need the same
PSK, not the same radio slot. Firmware reports the channel limit at login (normally
40). Open the middle QuickSwitchBar tab to view channels.

| Type | Identity and access |
|---|---|
| Public | Globe, green; well-known PSK |
| Hashtag | Hash icon, blue; PSK derived from the hashtag with SHA-256 |
| Private | Lock, blue; random PSK shared as 32 hexadecimal characters |
| Community | Group/tag, magenta; channel PSK derived from the community secret with HMAC-SHA256 |

Channel sender names alone do not verify identity; signed MCMP can verify a full key.
Direct messages use contact identities and delivery ACKs. Channel echoes describe
observed propagation, not delivery to every member.

## Region display filter (MCOa)

The header funnel or the first chat-menu action, **Region filter**, opens the same
per-channel denylist. No region and Unknown regions are separate switches, initially
on. See [regions](regions.md#per-channel-message-display-filter-mcoa) for indicators,
PSK-scoped storage, new regions and backup behavior. This display filter is separate
from the [spam filter](message-filter.md) and the outgoing flood region.

## Channels List Screen

Search uses a 300-ms debounce. Cards show type, name, unread state and, in manual
mode, a drag handle. An unnamed slot uses “Channel N”. The add FAB and empty-state
public-channel shortcut open channel creation; an unmatched search has its own empty
state. Pull to refresh reloads the radio's channel list.

The header menu contains Search messages, Manage Communities when online, Bookmarks,
a separator, Disconnect/Connect, and Settings. Connection/reconnection work shows
Disconnect so it can be cancelled; offline state uses Connect.

With contacts-with-history enabled, [CompanionCLI](companion-cli.md) is available even
without channels/history. It is a service row, not a radio channel: manual position
is saved per node, while automatic sorts put it first.

### Sorting Options

| Mode | Behavior |
|---|---|
| Manual (initial mode) | Saved drag order; channels without a saved position follow radio slot indices; handles hidden during search |
| A–Z | Alphabetical |
| Latest messages | Most recent first |
| Unread | Most unread first |

Groups allowing ordering retain their manual order. With unread priority enabled,
unread entries move ahead of read entries, preserving manual order within each set;
counts do not introduce alphabetical sorting. Channel preview sender display is
covered in [channel previews](channel-preview.md).

## Adding a Channel

The add sheet supports Public (only if absent), Hashtag, Private, channel QR and
community QR. A hashtag can use the regular or selected community namespace. Private
join accepts a name and 32-hex PSK; spaces/dashes and other non-hex formatting are
stripped. Create Private generates a random PSK. Create Community generates a
32-byte secret, optionally adds its public channel and shows the sharing QR.

Names are limited to **31 UTF-8 bytes**, including `#` and any community prefix.
Wait for completed channel sync before adding. A free slot is selected again at
confirmation; creating a channel never silently authorizes overwriting another.

## Channel Actions (Long-Press / Right-Click)

| Action | Effect |
|---|---|
| Edit | Name/key, random-key generator, SMAZ, Cyr2Lat and per-channel URL-image preview |
| Mute / Unmute | Channel notification suppression |
| Delete | Confirm removal from radio and cleanup of messages/settings/region/images, subject to shared-history safeguards below |

History and settings follow channel names and linked former names/keys, not a reused
radio slot. A reused slot starts a new channel; re-adding a known name can recover
its history, and same-name channels on different nodes share history. Renaming under
the same key or changing the key under the same name keeps history/settings/region;
changing both makes a new channel. Changes observed from another app are reconciled too.

With shared history, deletion asks for this node or every merged node. If another
current slot still uses the same name or linked history, deletion preserves it even
for “all nodes”. Cleanup stays bound to the captured original node/names after a
refresh failure or connection change. If the slot was replaced, old-slot image
cleanup is skipped to protect the replacement; old images may remain.

## Import safety

QR codes, pasted links and links in messages require completed channel sync; slots
without confirmed replies are reserved. Confirmation rechecks the connection,
update target and free slot. A changed target/session requires a new import; an
occupied candidate slot is replaced by a currently free one. Creation cannot silently
replace an existing channel.

The confirmation scrolls on short screens and with large text; full name/region and
Cancel/Add remain accessible. Gallery scanning, separate channel/community scanners
and `region_scope` are supported. Updating an existing channel preserves its name
and history; an omitted `region_scope` clears its region after confirmation.

## Channel Chat

### App Bar

The title shows channel name/type. The sending-region line has priority over its
filter indicator; the sender is on the next line. The funnel or first overflow item
opens the region filter. No unread-count text consumes this line. Mute visibility
follows settings. Choose **Chat background** for a color/photo; greeting effects
are separate in [Themes → Holidays](themes.md#chat-backgrounds).

### Message Display

Incoming posts use an avatar and sender name; bubble, text and badge colors follow
the [theme](themes.md). Newest posts are at the bottom, older pages load at the top,
and a jump-to-bottom control appears when scrolled away. Pinch adjusts text
0.8–1.8×; double-tap resets it. Tracing adds path prefixes, time and heard-repeat
count; known message regions can appear independently of tracing.

Supported content includes text/links, `g:{gifId}` GIFs, `m:{lat},{lon}|{label}|` map
pins, [mesh images](image-messages.md), enabled URL previews and reactions. Reactions
use the channel's effective sender name. **Chat actions → Share contact** inserts a
card into the draft; unlocked additional keys appear first and share name/public key.
Press Send to post the card.

### Channel Message Time and Ordering

| Field | Meaning |
|---|---|
| `timestamp` | Bubble time: sender's outer GROUP_TEXT timestamp or the MCMP v3 body time for GROUP_DATA. Outgoing rows align it to the first transmission attempt |
| `receivedAt` | Local timeline time: first physical arrival before asynchronous verification; for outgoing posts, the first radio-send attempt after delay/quiet wait |
| `sentByRadioAt` | That first outgoing transmission-attempt time; retries do not move it |

With the optional [channel history deduplication](message-history-storage.md#дедупликация-общей-истории-каналов),
the combined transcript instead uses exact sender timestamps and merges matching
publications across nodes before increasing unread or notification counts.
The following describes the default with that option disabled.

Ordering, paging, shared-history insertion and channel-card last-message time use
`receivedAt`, not bubble time. Duplicate packets merge: outgoing copies retain their
first attempt times; incoming copies retain the earliest physical receipt even if
a later copy finishes verification first. A thrown transport write still fixes that
first attempt time; retry/replay after BLE reconnect does not rewrite it.

Shared history retains the current node's copy when present. Secondary-only copies
use their stored local `receivedAt`; no global first-receipt time across radios is
invented. Old stored rows without `receivedAt` fall back to `timestamp`.

Queued firmware messages have sender time but no node receive time. Initial backlog
replay is FIFO with monotonic local times: current local time if it advances, otherwise
the previous assigned value plus 1 ms. These describe import order/time, not when
the radio historically heard a packet.

### Replies (Channel Chat Only)

Swipe left on a post, including your own, or choose Reply from long-press/right-click.
Vertical scrolling does not reply; a successful swipe gives haptic feedback. The reply
banner can be cancelled. Sent quotes use `@[{senderName}] {text}`; received quote blocks
link to the original and support GIF/POI previews. A known original region is chosen
unless its chip is crossed out; this does not change channel settings. See
[reply regions](regions.md#reply-using-the-original-region).

### Message Path Viewing

Choose Path from the message menu. The path screen receives an opening snapshot;
reopen it to see later echoes. [Tracing details](additional-features.md#channel-message-path-viewing).

### Channel Auto-Resend

Enable **Resend channel messages until they travel far enough** in App Settings →
Messaging. After a send, the app waits for echoes and retries up to its configured
limit until either the hop target or enabled nearby-repeater target is reached.
There is no addressed channel-delivery ACK.

**Required nearby repeaters** is independent of hops: 2–10, step 1, default 2.
Count distinct first-hop repeaters across attempts; repeated echoes from the same
prefix, the local radio and zero-hop echoes do not satisfy extra repeater counts.
Changing this target/toggle affects an ongoing wait. Old settings without this field
inherit their required-hop value clamped to 2–10; later slider changes are independent.

**Stop sending** cancels only the message's remaining attempts while the series is
active and below both targets. Queued retries check cancellation before transmission;
a frame already handed to the transport cannot be recalled. The control disappears
on success, cancellation or exhaustion. Before the initial delayed send, the existing
delayed-send cancellation remains. Stopping keeps the message, packet time, actual
attempt count and heard paths; it does not reopen the editor or certify propagation.
Late echoes never restart a stopped/exhausted series.

An unmet target leaves **insufficient observed coverage**, even with echoes below
the goal: one one-hop repeater cannot meet 2 hops OR 3 nearby repeaters. Heard repeats
and our send attempts are separate counters. Tracing shows a warning icon unless the
message already has the general warning. If the mod retransmission warning is enabled,
its 5–15-s timeout runs from the last send; if already elapsed the warning text appears
immediately. Disabling that text does not remove the insufficient-coverage flag.

A late qualifying route or enough distinct nearby repeaters clears that flag and its
warning; a sub-target echo does not. Outside an unmet-target state, an echo still
clears the ordinary no-retransmission warning. Radio-send status is separate from
observed coverage. Goals/flags of the completed series are session-local; saved warning
text persists, but a new session processes late echoes without the old target state.

### Context Actions (Long-Press / Right-Click)

The menu includes Reply, Path, reaction on incoming posts, Copy, Mark as Unread on
incoming posts, filtering actions, Bookmark, Select messages, and local Delete.
Bookmark precedes Select messages; selection precedes Delete. Delete does not remove
a post from other radios. Selection and spam actions are described in the
[message-filter guide](message-filter.md#review-restore-and-selection).

## Notifications in an open channel

A visible channel chat suppresses its incoming notifications while the application
is visible, including during composition. Other channels notify normally. Hidden or
backgrounded chat resumes normal notification rules. Spam matching can separately
suppress unread/notifications; the region display denylist does not.

## Message filter

Rules, duplicate detection, learning and compact expandable placeholders are described
in [Message filter](message-filter.md). The settings entry is before App Settings;
channel menus provide a per-channel switch and loaded-filtered-message review.

### Legacy sender blocker

The older blocker is a separate mechanism, disabled by default. Its existing stored
marks/rules remain, but do not hide posts or suppress notifications while off.
See [legacy behavior](message-filter.md#legacy-sender-blocker); modern filter rules are
independent.

## Communities

Communities provide a private channel namespace with a name and 32-byte random secret.
The first 16 bytes of HMAC-SHA256 derive channel keys:

| Channel | HMAC input |
|---|---|
| Public | `channel:v1:__public__` |
| Hashtag | `channel:v1:{hashtag}` |

Sharing QR payload:

```json
{"v": 1, "type": "meshcore_community", "name": "...", "k": "<base64url-secret>"}
```

Join confirmation scrolls to show the full name/ID, public-channel checkbox and actions.
Without that checkbox, membership is added locally without a radio channel. Cancel
saves nothing and resumes scanning; the already-member panel also keeps full details
and OK/Close accessible. Long community and Cyr2Lat profile names wrap in selectors,
including with large system text.

Manage Communities opens a draggable 30–90%-height sheet. Rows show name and the first
8 hex ID characters; tap or Show QR shares it. Leave Community requires confirmation
with the number of associated radio channels to remove, then deletes those channels
and local membership. [Backup and restore](backup-and-restore.md#каналы-контакты-и-локальные-списки)
handles community data separately from its channels.

## Отложенное сохранение при неизвестном канале

A received text/binary history frame for an unknown channel slot is durably staged:
`pending_channel_frames` in native SQLite, preferences on Web. Known-channel posts
skip this extra write. This works over BLE/TCP/USB without new firmware, including
MCMP/MCOtxt history; AEIC assembly is separate. Failure to stage stops queue draining.

Channel information is requested, then the frame follows ordinary processing. Remove
the staged record only after successful processing and preserve its first arrival.
Unfinished records survive restart and retry when the same node reconnects and its
channel list arrives. Refresh/reconnect can retry; no endless background polling starts.

The buffer is scoped by full node key. Once resolved, channel name/key fingerprint are
pinned, so slot reuse cannot redirect it. If only a slot was known originally, protocol
cannot reliably detect slot replacement before its first metadata reply.

This protects frames received by the app; it cannot recover one already released by
firmware but never received. Full durability needs node replay or an acknowledged
storage protocol. Real iPhone verification remains separate from synthetic tests.

## Sources and verification

Start with [channel identities](../lib/storage/channel_identity_store.dart),
[timeline](../lib/helpers/channel_message_timeline_helper.dart),
[deferred inbox](../lib/helpers/deferred_channel_inbox.dart) and the channel screens.
For changed behavior the owner can select tests for
[deletion](../test/connector/channel_delete_merge_baseline_test.dart),
[timeline caching](../test/helpers/channel_message_timeline_cache_test.dart) or
[staged frames](../test/storage/pending_channel_frames_test.dart).
Documentation-only edits need no Flutter generation/tests. Previous descriptions are
retained in the [archive](archive/channels-filtering-2026-11-26/README.md).
