# UI Design Reference

Current starting points: [MeshTheme](../lib/theme/mesh_theme.dart),
[shared widgets](../lib/widgets/mesh_ui.dart), [settings rows](../lib/widgets/mesh_nav_tile.dart).
Use this page for common UI contracts; [Themes](themes.md) owns optional colors,
fallback precedence, editor behavior and activation preferences. Source wins over a
historical audit; update the relevant current section when a mechanism changes.

## 1. Principles

Use Material widgets and shared components. Preserve readable contrast, system text
scaling, accessible labels and more than color alone for state. Default translated
text should wrap; compact headers/actions can use their documented ellipsis or horizontal
scroll behavior. Keep the established screen layout instead of applying a new global
centering/font rule during an unrelated change.

## 2. Colour and theme

Light, dark and custom/preset/holiday schemes share `MeshTheme._build` component styling.
Custom schemes derive surfaces from their background/accent, keeping stock semantic
status colors for the same brightness. Use roles rather than dark-only ink/bg/line values.

| Purpose | Source |
|---|---|
| Page | `colorScheme.surface` |
| Card/sheet/dialog | `surfaceContainerLow`; menu/snackbar/input fill generally `surfaceContainerHigh` |
| Main/secondary ink | `onSurface` / `onSurfaceVariant` |
| Borders | `outlineVariant`; stronger outline/input border uses `outline` |
| Main action/selection | `primary` / `onPrimary` |
| Error | `error`; banners can use `errorContainer` / `onErrorContainer` |
| Status/signal | `MeshTheme.snrColor`, semantic `MeshPalette.signal/warn/alert`; keep meaningful state colors |
| Message appearance | `MeshBubbleTheme` and direction-specific `McoaThemeStyle` |
| Map/LOS | `MapPalette`, `MeshMapTheme`, `LosPalette` |
| Feature Attention/Warning | `McoaThemeStyle.attention/warning` with each caller's original fallback; [scope](themes.md#attention-warning-and-message-ink) |

Use `readableAccent(color, background, minContrast:)` when coloring ink against a tint:
shared helper thresholds are 4.5 for text, 3 for icons. `StatusChip` keeps the label in
surface ink and colors its dot/icon. Replaceable icons use `ThemedIcon(ThemeIconSlot…)`.
Do not infer message text color from the global primary: incoming/outgoing, badges and
semantic signature states have separate roles.

## 3. Typography

Fonts are Inter (default sans) and JetBrains Mono with system fallbacks. `MeshTheme.display`
exists but is not the default. Material 2021 text styles provide the base:

| Role | Base size/weight | Use |
|---|---|---|
| `titleLarge` | 22/400 | Large headings |
| `titleMedium` | 16/500 | Sheet/empty-state headings; shared components adjust weight |
| `titleSmall` | 14/500 | Card/banner subheads |
| `bodyLarge` | 16/400 | Body; settings titles use w600 |
| `bodyMedium` | 14/400 | Ordinary text and row subtitles |
| `bodySmall` | 12/400 | Captions/meta |
| `labelMedium`, `labelSmall` | 12/500, 11/500 | Labels; reserve the smaller style for dense documented controls |

Theme component values: app-bar title 20/w600, spacing −0.2; filled/elevated buttons
14/w600; segmented 13/w600; tabs 13.5/w700 selected, w500 otherwise; chip 12.5/w600;
snackbar 16; tooltip 12; slider value mono 12.

Use `SectionHeader` (13/w700, letter spacing 0.6) above cards. `meshTileTitleStyle` is
`bodyLarge` w600; one `MeshSettingsTileTheme` wraps stock ListTile/SwitchListTile/
CheckboxListTile rows to match `MeshNavTile`. Subtitles use bodyMedium/onSurfaceVariant.
Numbers, units, keys, hashes and CLI output use `MeshTheme.mono`; `StatTile` uses mono
20/w600 value and 12 unit. Chat body is normally 14 × chat scale. The 0.8–1.8 chat scale
stacks with system scaling; select it through `ChatTextScaleService`.

Prefer readable themed styles, usually at least 12 for captions. Existing compact
controls such as [path tracing](path-tracing.md) and region headers deliberately use
11; do not claim the repository has no smaller text or normalize them incidentally.
The app does not globally clamp system scaling; ReviewModeBanner has its own exception.

## 4. Spacing, shape and sizing

| Component | Shared values |
|---|---|
| `MeshCard` | Margin 16 horizontal/4 vertical, padding 14, radius md, 1-px outlineVariant, low surface, no elevation |
| Card of rows | Zero inner padding, `Divider(height: 1, indent: 16)` |
| `SectionHeader` | LTRB 16/20/16/8 |
| `MeshNavTile` | Padding 16/12, icon 24, gap 16, chevron 24 |
| Switch row | Content padding 16/4, secondary icon 24 |
| Popup row | Icon slot 20, gap 12 |
| Banner | Padding 16/12, icon 24, gap 12 |
| Sheet header | LTRB 20/8/8/4, drag handle 36×4 |
| `MeshRadii` | xs 6, sm 10, md 14, lg 18, xl 24, pill 999 |
| Other defaults | Icon 22, avatar 40, list bottom clearance under FAB 88 |

The normal minimum tap target is 48×48. Compact controls need an adequate enclosing
hit target or an existing deliberate layout contract. Avoid shrinking targets merely
to fit translated labels. Prefer shared radii; explicit 6-px trace actions are documented
feature styling rather than a new global button shape.

## 5. Components

| Need | Component/contract |
|---|---|
| Content group | `MeshCard`; tap/long-press ink, selection haptic for long press |
| Group caption | `SectionHeader`; pass normal-case l10n, uppercasing is internal |
| Navigation setting | `MeshNavTile`; null onTap dims to 50% and announces disabled; explain why in subtitle |
| Switch/checkbox setting | Stock tile inside `MeshSettingsTileTheme` |
| Choice in sheet | `MeshSheetOption` |
| Popup action | `MeshMenuItemRow` or its existing adapter; up to 2 lines then ellipsis, retained icon slot, `leading` supports themed icons |
| Segmented label | `MeshSegmentLabel`; shrinks to 12 before system scale, then two centered word-wrapped lines |
| Image selection | Centered Wrap, selectable InkWell thumbnail, sm radius, selected 3-px primary border plus check badge and selected semantics |
| Status/metric | `StatusChip`, `StatTile` (wrapping label/value), `SignalBars`, `RouteChip` |
| Count | Material Badge in navigation (99+), `UnreadBadge` in lists (9999+) |
| Empty/no results | `EmptyState`, scrollable at large text; use distinct search-off state |
| Failed load | `ErrorRetryCard` where appropriate; pass localized retry label |
| Radio offline | `RadioDisconnectedBanner`; hidden while connected |
| Sync | `SyncProgressAppBarBottom` (3 px) |
| Feedback | `showDismissibleSnackBar`: replace current, tap-to-dismiss, safe async handling |
| Entrance | Optional `ListEntrance` |

Primary form/dialog actions use FilledButton; secondary actions use OutlinedButton or
low-emphasis TextButton, with Cancel first and confirmation last. Destructive confirms
use error/onError; feature-specific menu ink follows theme scope. Tonal buttons can give
secondary emphasis. Avoid introducing ElevatedButton for new ordinary actions. Default
button shape is pill; respect feature-specific compact controls.

One FAB per screen for the main action. Give FAB/IconButton localized labels/tooltips.
Selected images/segments and error states must remain understandable without color.

## 6. Sheets, dialogs and pages

| Interaction | Container |
|---|---|
| Confirmation, short input/message | `showDialog` + AlertDialog; title, concise content, Cancel/action |
| Options/item actions/quick tools | `showMeshSheet` + `BottomSheetHeader` for keyboard/navigation insets |
| Resizable scroll panel | Raw modal sheet + DraggableScrollableSheet when needed |
| Sections, many fields, remote settings or Save/Discard flow | Page with appropriate unsaved-change guard (`PopScope`) |

Close a sheet before its next modal step. Long forms/large text must keep details and
actions reachable by scrolling. Some existing screens use raw sheets/large dialogs;
check their inset and focus behavior rather than copying an assumed universal pattern.

## 7. App bars

Use `AppBarTitle` for node/status-aware top-level/settings titles or `AdaptiveAppBarTitle`
for a plain one-line title. Titles can ellipsize; node/status adornments adapt to width.
The theme defaults to `centerTitle: false`; screens may deliberately center, while chats
keep their name/route composition. No repository rule requires every title to center.

Keep frequent actions compact and place the rest in overflow; group screen actions before
app-level connection/settings entries with PopupMenuDivider. Use each feature's documented
order and theme color, including [channel menus](channels.md) and [message filtering](message-filter.md).
During connect/recovery the connection action remains cancellable: [connections](scanner-and-connection.md#mobile-reconnect-after-background-suspension).

Search replaces title/actions; leading/system Back closes search first. Show long-work
progress in app-bar bottom rather than displacing the page. Channel region/filter width
priority is documented in [regions](regions.md#per-channel-message-display-filter-mcoa).

## 8. States

| State | Contract |
|---|---|
| First load | Spinner until data exists, then partial content |
| In-place work | Disable the control and use an 18×18, stroke-2 spinner with the control's themed foreground |
| Empty/error | Separate empty and no-results states; action error snackbar, retryable-load card; localized explanation |
| Offline | Preserve saved screens; use `isRadioReadOnly`/`context.radioReadOnly`, disable live/destructive actions, hide live FABs, guard handlers with `ensureRadioConnected`; composer uses OfflineComposerBar |
| Unsupported | Disabled setting with firmware/connection explanation |
| Unknown remote value | Placeholder until fetched or user-edited, not a fabricated real value |

Remote-setting screens track fetched/dirty keys. Unknown metrics use an em dash/localized
Not available, switches off, dropdowns no selection, fields empty. Controls can remain
usable but dimmed to 60%; editing makes the value known. Provide initial explanation,
Refresh all and individual refresh where applicable. Repeater pages keep their offline
banner and disable radio-dependent actions. [Offline behavior](offline-mode.md) is canonical.

## 9. Text and localization

Strings go through `context.l10n`; add base keys in `app_en.arb`, including fallbacks,
tooltips and retry labels. Keep ARB strings normal-case; widgets handle uppercasing.
Preserve technical meaning and established localized radio terminology (Russian hops:
«хопы», not the botanical «хмели»); keys/CLI commands retain their literal syntax.

Let rows/subtitles grow. Use Flexible/Expanded/Wrap or scrolling instead of fixed label
widths. Menus and compact controls use their defined line limits/ellipsis; wide region
headers intentionally stay one line and scroll. Do not impose one wrapping rule on all
features. Test layouts with long translations and large system text (1.3×/2×) at narrow
phone widths around 320 dp; include keyboard and insets.

## 10. Checklist for a UI change

Review theme inheritance/semantic ink, readable type, hit targets/accessibility,
shared components and modal choice; include loading/empty/error/offline/unknown states.
Check light, dark and custom themes, narrow/large-text layouts and long translations.
Update the relevant contract only when it changes. The owner runs generation/formatting/
tests/builds; this documentation edit requires none.

Source-focused tests include [shared UI](../test/widgets/mesh_ui_merge_baseline_test.dart),
[theme style](../test/widgets/mcoa_theme_style_test.dart),
[preview](../test/widgets/mcoa_theme_preview_test.dart) and
[editor behavior](../test/widgets/theme_ui_merge_test.dart).

## 11. Known inconsistencies

Historical file/call counts and lists of suspected UI defects are retained in the
[archive](archive/design-themes-2026-11-26/README.md), not presented as current findings.
Existing screens contain exceptions to shared patterns. Confirm one in source/device
before changing it; a documentation cleanup does not authorize unrelated UI changes.
