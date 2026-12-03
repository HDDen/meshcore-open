# Path tracing

## Entry points

- Main map menu → Path Trace: build a route on the map.
- Contacts menu → Trace by hop hashes: enter a route without a map.
- Contact long-press → Path Trace / Ping.
- Message path view → radar action.

## Building a route

Tap map nodes in order or edit comma-separated prefixes. Delete removes the **whole
last hop**; Clear removes the route. Choose Round trip to return along the same hops,
or As entered to supply the exact outward/return sequence. **Trace** is the explicit
send action; choosing nodes or editing does not transmit.

Round trip, As entered, Delete, Clear and Close share one row, icons above small captions,
with the active mode highlighted. Upper buttons match the tallest button and align at
the top. The lower Request regions, View last result (when present) and Trace actions
center at natural widths. All use compact borderless text buttons, two-line/ellipsis
labels and **6-px** corners. The former explanatory hint is hidden.

The title chevron collapses controls while retaining route/mode. Close or system Back
hides the builder without discarding the draft. While open, including collapsed, the
whole map route ignores the app's edge-back swipe, even from margins beside the panel.
Buttons, editing and other map gestures remain usable.

## Selecting a route for the manual editor

In **Build Path**, **Choose on map** sits immediately before **Advanced HEX**.
The shared editor provides this for channels, chat contacts, repeaters and room
servers, including routing opened from login, CLI, status and telemetry screens.
It opens the map with the trace builder already active, including for an empty
route. The current hops and their hash width are passed to an isolated draft;
the ordinary map trace draft is retained. Pick repeaters in order, then press
**Close** in the trace panel to return to the editor. Its HEX field contains the
selected route and the Advanced HEX section opens automatically. The editor's
**Use Path** and the routing sheet's **Save** still apply the final selection.
Choosing nodes and closing the map do not send a trace; **Trace** remains explicit.

## Drafts and last result

Drafts live in memory for the app session. Returning from a result retains hops/mode;
reopening the builder resumes them. The map builder and Contacts manual editor keep
separate drafts. A route retains its own hash width even if the radio's current mode
changes. Unknown hops may stay without map coordinates. Region requests keep their
separate target-at-the-end behavior and do not replace the ordinary trace draft.

Route, mode or confirmed radio changes invalidate the saved result. A temporary reconnect
without radio identity does not discard the draft; a different confirmed identity does.
**View last result** reopens a labelled snapshot without subscribing to frames or sending
again, preserving collected direct echoes. A fresh Trace uses live validation/timeouts.

## Hop hashes and limits

Input accepts hex prefixes separated by commas, spaces or arrows; all hops in one route
must use the same width. Continuous hex uses the selected draft width or, for a new draft,
the radio's configured width. With **3-byte hashes**, every hop must resolve to a unique
known relay so its public key's fourth byte can be used by TRACE.

Validation checks hop count and encoded request size **including return hops**. Shorten
an over-limit route or use As entered. Packed routing widths must be handled per path;
see [routing paths](routing-paths.md). A successful trace provides per-hop SNR. The manual
editor needs GPS/tiles only when View map is opened.

Android phone coordinates use the system `LocationManager`, including the
location-enabled check, without requiring Google Location Services. This also
applies to route maps opened from a contact. Phone-location failure keeps the
existing radio-position fallback; tracing itself does not require a phone GPS fix.

## Result maps and animation

The route polyline runs from self through repeater hops to the target. Known-GPS hops
are green; inferred hops orange (`~HH`). Target is red with known GPS, magenta when guessed.
Without GPS, path-map positions can be inferred by averaging positions of contacts sharing
that last-hop prefix; this is separate from the main map's [guessed-location estimator](map-and-location.md#predicted--guessed-locations).

The bottom panel lists hop pairs/SNR and total distance. When several observed paths
exist, Single/Combined switches between one and all paths. Combined highlights shared
segments with a white halo and shared nodes with a path-count badge.

On message-path and trace maps, Expand hop list fills the map; Show map returns. Header
swipes up/down select collapsed/normal/expanded states. Packet animation pauses while
the expanded list covers the map. This result-panel gesture is distinct from the builder's
edge-back protection.

Animation supports toggle, Step back, Play, Step forward, Replay, follow-packet camera
lock and **0.5×/1×/2×/4×** speed, with a live “Hop x of y · from → to” label. A trace sends
a request through the mesh and receives per-hop SNR; replaying a saved result is local.

## Coordinates and offline use

Long-press/right-click on a path map can confirm a node-coordinate write. Source priority,
confirmation and the six-second post-refresh check are defined in
[setting coordinates](map-and-location.md#setting-node-coordinates-from-a-path-map).
This does not send a new trace or start GPS tracking. Saved paths/details remain readable
[offline](offline-mode.md), while live trace requests require a connection.

## Sources and verification

[Draft](../lib/models/map_path_trace_draft.dart),
[last result](../lib/helpers/saved_path_trace_result.dart),
[controls](../lib/widgets/path_trace_controls.dart),
[manual editor](../lib/screens/manual_path_trace_screen.dart),
[result map](../lib/screens/path_trace_map.dart); map-screen integration preserves the
route-wide edge-swipe blocker. For behavior changes the owner can run:

```powershell
flutter test test/models/map_path_trace_draft_test.dart test/helpers/saved_path_trace_result_test.dart test/widgets/path_trace_controls_test.dart
flutter test test/screens/map_screen_state_test.dart test/screens/path_trace_test.dart
```

Verify large-text/narrow layout, collapsed-panel swipes, last-result replay without TX
and radio-switch invalidation on device. Documentation-only edits require no Flutter
tests or generation. Previous text is retained in the [archive](archive/map-tracing-2026-11-26/README.md).
