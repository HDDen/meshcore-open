# MeshCore Open — task map

This is the Advanced mod Flutter fork. [AGENTS.md](AGENTS.md) owns agent rules;
[feature index](documentation/README.md) owns user-guide navigation. Read a row
below that matches the task, then search its sources/tests. Do not read every
linked document. Source and focused tests take precedence over historical notes.

## Architecture

- `lib/main.dart`: app wiring, services, startup, theme and locale.
- `lib/connector/meshcore_connector.dart`: shared session state and dispatch;
  BLE/TCP/USB managers and `lib/helpers/` contain narrower mechanisms.
- `lib/models/`, `lib/services/`, `lib/storage/`: data, operations and persistence.
- `lib/screens/`, `lib/widgets/`, `lib/theme/`: UI and theme integration.
- `test/`: behavior/regressions; `tool/`: benchmarks and golden preparation.
- `lib_serv`: separate private module/repository. Consult its own docs index
  only for tasks involving it. Do not describe private internals in this file.

## Read by task

Paths in the source column are repository-relative. Search for matching tests
with `rg --files test`; the list below is a starting point, not a dependency list.

| Task | Current guide | Source starting points |
|---|---|---|
| Startup, scanner, TCP/BLE/USB, reconnect/cancel | [Connections](documentation/scanner-and-connection.md), [offline mode](documentation/offline-mode.md) | `lib/main.dart`, `lib/screens/tcp_screen.dart`, connector, `lib/helpers/tcp_reconnect_pause.dart`, `lib/helpers/connection_menu_state.dart` |
| Frames, handshake and node commands | [Protocol](documentation/ble-protocol.md) | `lib/connector/meshcore_protocol.dart`, connector dispatch; compare firmware for wire changes |
| Route/hash widths, ACKs and send retries | [Routing paths](documentation/routing-paths.md), [channel send routes](documentation/channel-direct-routing.md), [messaging](documentation/chat-and-messaging.md) | connector send/ACK paths, `lib/services/adaptive_tx_power.dart`, `lib/screens/mod_messaging_general_settings_screen.dart`, `lib/screens/adaptive_tx_power_settings_screen.dart`, `lib/helpers/android_keyboard_lifecycle.dart`, `lib/helpers/cyr2lat_settings_session.dart`, `lib/services/additional_identity_inbox.dart` |
| Channel/PSK identities, aliases, communities | [Channels](documentation/channels.md), [history storage](documentation/message-history-storage.md) | `lib/storage/channel_identity_store.dart`, `lib/storage/`, channels screen |
| meshseq melodies | [Melodies and verification](documentation/meshseq.md) | `lib/meshseq/`, `native/meshseq/`, `third_party/meshseq/`, `test/meshseq/` |
| Channel chess games | [Chess](documentation/games.md) | `lib/games/`, channel chat, `test/games/` |
| Contact keys, discovery, repeater administration | [Contacts](documentation/contacts.md), [repeater management](documentation/repeater-management.md) | contacts/discovery screens, connector contacts handlers, `lib/widgets/repeater_actions.dart` |
| SQLite, history paging, backup/restore | [History storage](documentation/message-history-storage.md), [backup/restore](documentation/backup-and-restore.md) | `lib/storage/`, `lib/helpers/channel_history_deduplication*.dart`, `lib/screens/backup_screen.dart`, connector restore paths |
| Data directories and portability | [Data directories](documentation/data-directories.md) | startup/storage initialization, native runners |
| Additional identities, key vault and sender history | [Keys and senders](documentation/additional-identities.md), [backup](documentation/backup-and-restore.md) | `lib/services/additional_identity_vault.dart`, `lib/services/additional_identity_inbox.dart`, identity screens |
| Themes, message layout and editor | [Themes](documentation/themes.md), [design](documentation/design.md) | `lib/theme/`, `lib/helpers/mcoa_theme_options.dart`, shared bubble widgets, `lib/widgets/conditional_intrinsic_width.dart`, `lib/screens/mod_visual_general_settings_screen.dart`, theme screens |
| Filtering, hidden messages, legacy blocker | [Message filter](documentation/message-filter.md) | `lib/services/message_filter/`, `lib/widgets/filtered_channel_message.dart`, `lib/helpers/blocked_senders.dart` |
| Bookmarks and message navigation | [Bookmarks](documentation/bookmarks.md), [messaging](documentation/chat-and-messaging.md) | bookmarks screen, `lib/helpers/bookmark_destination.dart`, chat initial-message targets |
| Regions and channel display filter | [Regions](documentation/regions.md) | `lib/helpers/channel_region_filter.dart`, `lib/widgets/channel_region_filter_control.dart`, connector region discovery |
| Map markers, nearby repeaters, path tracing | [Map](documentation/map-and-location.md), [tracing](documentation/path-tracing.md) | map screen, `lib/widgets/coincident_repeater_marker_layer.dart`, `lib/helpers/coincident_repeater_offsets.dart`, `lib/helpers/phone_location_service.dart`, `lib/helpers/path_editor_map_picker.dart`, `lib/widgets/path_editor_sheet.dart` |
| MCOimg/AEIC, models, image send/receive | [Images](documentation/image-messages.md) (including reduced frame budgets and balanced chunks without parity) | `lib/services/image_chunk_transport.dart`, `lib/screens/mod_mcoimg_settings_screen.dart`, `lib/helpers/aeic_sender_prefix.dart`, image stores, canvas editor, codec references in `docs/` |
| MCMP/MCOtxt, signatures and wire data | [Additional features](documentation/additional-features.md), [MCOtxt JS](documentation/mcotxt-js.md) | codec helpers, `lib/widgets/mcmp_signature_badge.dart`, normative specifications in `docs/` |
| Notifications, battery thresholds and queue drain | [Notifications](documentation/notifications.md) | `lib/services/notification_service.dart`, `lib/helpers/low_battery_alert_tracker.dart`, connector queue/battery handlers |
| Radio polling and quick actions | [Radio statistics](documentation/radio-statistics.md), [quick actions](documentation/quick-actions.md) | polling helpers, `lib/helpers/quick_actions_header_access.dart`, radio widgets, settings-target helpers |
| Background lifecycle and power saving | [Power saving](documentation/power-saving.md), [background activity](documentation/background-activity.md) | lifecycle/background helpers and services, synchronous frame/ACK admission; read only relevant platform sections |
| Builds and dependency issues | [Development workflow](documentation/development-workflow.md), [ONNX builds](documentation/onnx-offline-release-build.md), [Linux/Nix](documentation/linux-nix.md) | platform runners, pubspec/lockfiles; release tooling belongs to its owning module |
| Windows MCOimg Shell extension (separate repository) | [Standalone project](../MCOimg-Windows-shell-extension/README.md) | Native sources/build/package in `../MCOimg-Windows-shell-extension/`; application reference exporters remain in `test/tools/` and `tool/` |
| Localization | [Development workflow](documentation/development-workflow.md) | `lib/l10n/*.arb`, `l10n.yaml`; owner runs generation |
| Updates | [App updates](documentation/app-updates.md) | update service and release-selection helpers |

## Keeping context small

Keep current contracts in the linked guides; update the relevant section rather
than adding another chronological paragraph here. Keep protocol values in the
protocol source/reference. Never duplicate full specifications into instructions.
The previous 5,069-line guide is retained as a byte-exact private historical
snapshot under `lib_serv/docs/archive/context-2026-11-26/`, with a section index
and checksums. Read that index only when current guides/source do not explain a
mechanism. Without the private checkout, previous public content remains in Git
history. Historical line-number references are not current source locations.
