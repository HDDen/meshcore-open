# Offline Mode

The default mode shows one saved radio read-only. Startup still opens Scanner; use
its bottom **Offline** button to enter saved Channels. With no saved radio/data the
button is disabled. Opening it stops scanning and cancels/disconnects active recovery
before loading saved data. Startup TCP autoconnect is defined in
[Startup and navigation](scanner-and-connection.md#startup-and-navigation).

## What you see

Contacts, channels, chats, unread state and map use the saved radio's data. Chats can
scroll, search and jump. The header shows **Offline · radio name** and Connect instead
of live battery/signal (icon-only on narrow screens). Connecting/recovery shows a
Reconnecting chip opening the same Connect sheet. A read-only composer offers Connect;
a draft typed before loss is retained for reconnect.

A completed new connection from Scanner/USB/TCP/review opens Channels as the sole main
screen. Reconnect from the sheet retains the current screen. Disconnect confirmation
leaves the saved screen offline; it does not force a return to Scanner. Without saved
data, Scanner is the fallback. Recovery/cancellation rules live in
[connections](scanner-and-connection.md#mobile-reconnect-after-background-suspension).

## Connecting

| Sheet action | Availability/effect |
|---|---|
| Reconnect to name | Last BLE/TCP radio with usable saved endpoint/ID, non-Web; direct attempt without Scanner |
| Choose a radio | Opens Scanner; Web or a supported saved USB transport opens USB instead |
| Stop reconnecting | Cancels a pending automatic reconnect |

The header/overflow uses Connect only when idle. While connecting, recovering or waiting
for a retry/cooldown, the menu offers Disconnect so that work can be cancelled. Manual
attempts remain possible during [TCP cooldown](scanner-and-connection.md#tcp-reconnect-pause).
USB has no direct reconnect action; choose USB and its port again.

## What is available offline

| Available | Unavailable/disabled |
|---|---|
| Read, scroll, search/jump, copy, message details/paths and path maps | Sending text/reactions/replies, resend, GIF/image/location/contact sharing and map pins |
| Reading translation, text size, chat background, notification mode, saved region labels | Add/edit/delete channels, join/leave communities, refresh radio lists |
| Saved contacts/groups and read-only room chat without login | Contact add/remove/favourite/share/adverts; discovery import/export/delete; forget path and live path trace |
| App settings, message-filter settings, themes and language | Radio settings/commands, region fetching, repeater/room login, management and telemetry |
| Locally saved routing overrides for the next send | Clear chat, message/bulk delete, spam/not-spam changes |

Routing-sheet overrides are saved locally (“Path saved locally”) and used on the next
send; they do not send a radio command now. Notification taps can open the saved chat.

## Notes

- `last_radio` remembers the last radio that completed connection, not every known node.
- Review mode does not replace it; ending review restores that radio's saved data.
- Connecting to another radio changes the displayed scope to that radio.
- The last-radio record selects storage; it does not import or replace a node key.
- SQLite stores, themes and additional identities retain their existing ownership.

## MCOa integration

Normal offline mode uses the saved list ordering. A separately enabled legacy mode
uses the old picker: combined history first, then individual saved scopes, with its
own alphabetical ordering. It is disabled by default; public builds cannot unlock it.
The Scanner Offline button remains available for the normal mode. Legacy-specific
activation belongs to private-module documentation, not these instructions.

Legacy history permits reading/search/map/gallery/canvas but blocks sending, live
contact/channel operations, repeater/room login, wardrive, discovery and trace. Close
a legacy session before BLE/USB/TCP connection so live frames cannot enter its synthetic
scope. It does not replace the default last-radio mode.

## Sources and verification

[Offline button](../lib/widgets/offline_history_button.dart),
[Connect sheet](../lib/widgets/connect_sheet.dart),
[last-radio storage](../lib/storage/last_radio_store.dart),
[offline guard](../lib/helpers/offline_mode_helper.dart),
[composer](../lib/widgets/offline_composer_bar.dart).
For behavior changes the owner can run:

```powershell
flutter test test/screens/offline_mode_test.dart test/helpers/startup_tcp_autoconnect_test.dart test/helpers/connection_menu_state_test.dart
```

On-device checks cover saved-data/no-data startup, cancellation during TCP recovery,
draft preservation and choosing another radio. Synthetic tests do not establish native
background reliability. Documentation edits need no Flutter tests or generation.
Original descriptions are in the [archive](archive/connections-offline-2026-11-26/README.md).
