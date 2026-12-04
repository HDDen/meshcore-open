# Themes and chat backgrounds

Open **Settings → App Settings → Appearance → Themes**. New installations default to
**MeshCore Liam (dark)**, listed immediately after standard MeshCore; existing saved
choices survive updates. Theme settings are local. [Design](design.md) defines shared
UI roles/components; this guide defines user controls, optional overrides and precedence.

## General visual preferences

Open **Modification settings → Visual → General** for the channel index and preview
sender switches, channel mute/header radio statistics visibility, SNR activity,
map zoom panel visibility, compression ratio and sender-name accounting, message
regions, unread channel sorting, DPI/icon scaling, monochrome sender names and
sender-name size. These controls save app preferences immediately. Moving them to
this page does not reset existing values or change theme override precedence.

## Choosing a theme

| Choice | Behavior |
|---|---|
| MeshCore | Uses saved System/Light/Dark mode; choosing one of those Appearance modes returns to standard MeshCore |
| Built-in | Liam plus Forest, Ocean, Ember, Grape, High Contrast, Paper, Mint and Sky; Customize a copy edits a new version |
| My themes | Saved/imported themes; edit, copy, export or delete from menu |
| Holidays | Halloween, Thanksgiving, Christmas, New Year palettes/icons/backgrounds |

The active item is marked. Custom background determines light/dark brightness.

## Previewing a theme

Four tabs: Channel chat, Direct chat, Channels, Contacts. Synthetic names/keys/messages
use the real bubbles, badges, input and cards. Examples include routing, signal, region,
compression, incoming/outgoing quotes and both bordered/simplified mentions regardless
of current messaging preferences. Chat examples include `https://localhost` and times
two days before editor opening. Preview search is inert, composers show a zero-byte
counter with placeholder, and nothing connects/sends/marks read.

Switching tabs or folding sections preserves the draft. Background, Accent, Chat background,
Icons and Map markers start collapsed; headings/+ expand independently, minus folds.
The MCOa block likewise has Interface, Incoming, Outgoing, Chats and MCOa settings sections.

## Creating and sharing a theme

Create a named theme; choose background/accent, named or image-based icons for supported
tabs/Send/Settings/avatars/map markers. Tile tint and own-position accent are configurable.

| Operation | Result |
|---|---|
| Save and use | Saves/applies the draft |
| Copy / Paste theme code | Copies one theme; paste imports and applies |
| Export to file / Export my themes | JSONL, one theme object per line |
| Import from file | Adds themes to library, retaining active selection |

The optional `mcoa` object has **version 1** for storage, share codes and JSON/JSONL;
upstream theme fields are unchanged. Themes without it inherit defaults; unsupported
extension versions and unknown fields are ignored. See [model](../lib/helpers/mcoa_theme_options.dart)
for the exact color-key inventory rather than a frozen slot count.

## Chat backgrounds

Chat/channel **⋮ → Chat background** selects a color/local photo; Fade blends toward
theme surface, None clears that conversation's choice. Theme background fills chats
without a choice. **Use in every chat** temporarily prioritizes the active theme's
background while preserving individual choices. Contact/channel backgrounds follow them
across radios. Photos are local JPEG XL; a theme's local photo is included when shared.

## MCOa theme settings

### Colors and inheritance

Color rows use an HSV square/hue slider plus HEX/opacity; swatches have editable HEX.
Complete RGB/ARGB, optionally prefixed `#`, updates draft/preview immediately. Default or
an empty HEX clears the override. Hint/swatch can display inherited color without storing
that fallback. Clearing returns to the matching ordinary/theme role.

| Group | Scope and fallback |
|---|---|
| Interface | Status bar, header/ink and composer background/actions/input/border/hint/text/send/counter states. Status color also paints the top inset on iOS/edge-to-edge Android without consuming safe-area padding |
| Incoming / Outgoing | Independent bubble border/background/text/badges, quotes, bordered mentions, hop-chip border/background/text, links, reception signal and metadata |
| Chats | Channel/contact cards, rooms, additional keys, CompanionCLI and groups: card border/background, title/preview/service ink, index border/background/text/dot, unread background/text, contact key/prefix and search fields |

Composer counters keep their thresholds/limits; other byte-counted inputs stay ordinary.
Repeater CLI send uses composer send-button colors. Link overrides include underline;
unset links use the standard style. Message SNR/RSSI uses its override or quality ramp;
external signal indicators and failed-message semantic warnings keep their roles.

The Incoming and Outgoing sections each have **Accent color 2 (button text, etc.)**
after the mention text color. The independent `incoming_accent_2` and
`outgoing_accent_2` keys color the Add/Update contact button's label, icon and
loading indicator in shared contact messages, in both channel and direct chats.
Disabled buttons dim the selected ink. Clearing the override inherits the actual
FilledButton foreground, keeping its background/foreground pair together even
with a white custom accent; it does not change ordinary message text or links.

Unsupported packet/image placeholders inherit the incoming/outgoing message text color;
inside a quote they inherit its quote-text color.

Hop text is independent of the general badge color. Simplified mentions stay transparent
and inherit message text; mention background/text overrides affect only bordered mentions.
Avatars remain independent of Chats colors. Individual channel/group background/foreground
wins over its corresponding theme slot, then ordinary fallback. Individual foreground
covers title/preview/service, not the independent index/unread slots.

Explicitly resetting an individual channel card background/text color to the theme is
remembered across refresh/restart and renamed-channel inheritance. An older color from
another radio or former name does not override this reset. Transparent color remains
an explicit color choice, separate from using the theme.

### Search fields

Preview Channels shows the real shared search field; Contacts uses its contact variant.
`mcoa.colors` search keys are `chats_search_border`, `chats_search_background`,
`chats_search_text`, `chats_search_hint_icons`; contacts additionally uses
`chats_search_contacts_background`. Contact background wins over shared background,
then current input theme; clearing each restores that chain. It affects collapsed contact
search too, never channel search. Geometry/focus width, queries, clear/filter behavior
remain unchanged.

### Attention, Warning and message ink

Interface ends with independent optional Attention/Warning swatches. Picker fallbacks
show existing amber/red action colors, but an unset value preserves **each caller's**
fallback rather than globally assigning amber/red.

| Override | Uses and unset behavior |
|---|---|
| `mcoa.colors.attention` | Channel spam/filter actions, Support development, Reboot device. Settings use their existing amber; message filtering falls back to ordinary primary |
| `mcoa.colors.warning` | Delete all paths and message Delete, including room/additional-key chats. Settings retain original red fallback; message Delete has no explicit override when absent. Required-backup-password fields use their warning fallback; error snackbar still uses error/onError |

Settings subtitles retain existing **70% alpha**. Neutral incoming MCMP icons inherit
incoming text; outgoing MCMP icons inherit outgoing **badge** ink. POI text/icons inherit
message text by direction. Verification success/collision/error retain semantic colors.
The channel region/filter separator is spacing rather than a bullet; its layout contract
is in [regions](regions.md#per-channel-message-display-filter-mcoa).

### Metadata layout

| Option under `mcoa` | Behavior |
|---|---|
| `separate_incoming_metadata`, `separate_outgoing_metadata` | Independent, default false; separate background for that direction while retaining its bubble/badge colors |
| `colors.incoming_metadata_background`, `colors.outgoing_metadata_background` | Own metadata backing, fallback to theme surface; continuous join without a second pair of rounded top corners, rounded bottom corners |
| `incoming_metadata_top_padding`, `outgoing_metadata_top_padding` | 0–40 logical pixels, default 0. Enabled with separation; retained when separation is off. Inset belongs to metadata backing, not the rounded body |
| `incoming_metadata_spacing` | Incoming-only 0–40 extra gap, default 0, two equal halves retained in message area. Outgoing spacing unchanged |

These apply to regular chat renderers/previews (channel/direct/room/additional-key for
separation) without changing message width or existing small metadata-row gaps. Layout
options stay in the theme and do not change app preferences.

### Sender names and activation preferences

Incoming Sender name color overrides sender ink in channel/contact chats. With no explicit
color, brightness (−100…100, midpoint 0) darkens/lightens the app's colored names while
preserving hue/alpha. Monochrome names keep ordinary appearance. Assigning explicit color
resets/disables brightness; clearing re-enables it at midpoint, not the old value.
`mcoa.incoming_sender_name_brightness` stores the adjustment. Clearing restores ordinary
name coloring. Obsolete monochrome-name preferences in older themes are ignored.

Optional `mcoa.preferences`:

| Key | Range/meaning |
|---|---|
| `ui_scale_percent` | DPI 50–200% |
| `sender_name_scale_percent` | 25–400%; numeric fields accept up to three digits |
| `simplified_mentions` | App's simplified-mention setting |
| `show_channel_indices` | True shows indices, inverse of Hide channel indices |

Editing updates only draft/preview. **Explicit activation** or Save and use applies the
provided preferences **once**; missing fields leave app values unchanged. Later app
changes, including across restart, are not forced back by the active theme. Brightness,
colors and layout are theme data; the global monochrome preference is not controlled.

## Automatic holiday themes

Switch automatically defaults off. Using the local calendar, a holiday applies from
**17 days before through its day**, choosing the nearest when windows overlap:

| Holiday | Date | Window opens |
|---|---|---|
| Halloween | October 31 | October 14 |
| Thanksgiving | Fourth Thursday of November | November 5–11 |
| Christmas | December 25 | December 8 |
| New Year | January 1 | December 15 |

Christmas therefore runs through December 25, New Year takes over December 26. Check
on foreground return and the next visible schedule transition. Automatic selection
temporarily overrides the saved theme; manually choosing another theme/standard mode
skips that occurrence. Switching automation off restores saved selection immediately.

## Holiday message animations

Separate option under Themes → Holidays, default off. A fresh greeting near the visible
chat end can animate; supported-language recognition works year-round, old history stays
quiet. Only one effect across chats; greetings during it or **5 s** afterwards are skipped.
Touches pass through. Effects stop when app/chat loses visibility and respect reduced
motion and power-saving policy. This switch is independent of holiday theme scheduling.

## Sources and verification

[Theme style](../lib/theme/mcoa_theme_style.dart), [options](../lib/helpers/mcoa_theme_options.dart),
[activation](../lib/helpers/mcoa_theme_preferences.dart), [editor](../lib/widgets/mcoa_theme_editor.dart),
[preview](../lib/widgets/mcoa_theme_preview.dart), [holiday schedule](../lib/models/holiday_schedule.dart),
[default Liam preset](../lib/helpers/liam_dark_theme.dart).
For behavior changes the owner can select focused tests, for example:

```powershell
flutter test test/models/mcoa_theme_options_test.dart test/widgets/mcoa_theme_style_test.dart test/widgets/theme_ui_merge_test.dart
flutter test test/models/liam_dark_theme_test.dart test/services/holiday_auto_switch_test.dart test/widgets/holiday_animation_merge_test.dart
```

Check light/dark/custom/legacy themes, clearing overrides, preview isolation and large-text
layouts. Documentation-only changes require no Flutter generation/tests. Old descriptions
and historical UI-audit inventories are in the [archive](archive/design-themes-2026-11-26/README.md).
