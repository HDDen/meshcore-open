# Map & Location

Open the rightmost QuickSwitchBar tab or tap a shared chat pin. The map uses raster
tiles and supports zoom **2–18**; initial framing uses the spread of plotted points.
[Themes](themes.md) can tint tiles and replace markers while retaining status indicators.
Route building and trace results have a separate [path-tracing guide](path-tracing.md).

Android phone-location requests and continuous wardrive updates use the system
`LocationManager`; the enabled check also avoids Google Location Services.
Location permission and the system location switch are still required. Other
platforms retain their existing location provider.

## Location Data Sources

| Source | Meaning |
|---|---|
| Self display | An available phone fix has priority when phone-location requests are enabled; otherwise use the radio's reported GPS/fixed position |
| Radio self position | SELF_INFO supplies one coordinate pair without separate GPS/fixed source fields; manual changes write to the node, not the phone |
| Remote contacts | Mesh adverts carry integer latitude/longitude × 1,000,000; valid telemetry can supplement locally |
| Message region | Forwarding scope, not a coordinate or proof of physical location; see [regions](regions.md) |

Setting the node's coordinates does not override an available phone fix on the map.

## Node markers and telemetry

Default markers: Chat = blue/person, Repeater = green/router, Room = purple/meeting,
Sensor = orange/sensors. Names appear from zoom 14. Confirmed coordinates and guessed
positions are visually distinct.

A remote contact's Telemetry screen can update its position from the existing request;
there is no extra map polling. Missing, zero/zero, non-finite or out-of-range GPS leaves
the prior position intact. The fix/receive time are stored per connected-node scope,
survive sync/restart and contribute display freshness. A newer advert replaces the fix;
repeat copies do not. Writes to the radio keep the original advert timestamp and do
not write this received telemetry position back.

For an active Companion/Sensor, **Update location** sends one telemetry request using
the selected route/region. Repeaters/rooms use their authenticated telemetry screens
instead. While pending, the action is disabled with progress. Feedback distinguishes
valid coordinates, no valid fix and failure. A successful reply centers the map only
if that node is still selected. Leaving/covering the map or changing connection cancels
the wait; an already sent packet cannot be recalled. No automatic retry/periodic request
is added.

### Совпадающие координаты репитеров

On the **last six zoom levels (13–18)**, local repeaters within **8 m** are separated
into compact visual groups. Every pair in a group must satisfy the limit, so a chain
of neighboring points cannot spread a whole street. Public keys determine stable
placement; small-group centers are about **42 px** apart. Labels/hit targets move with
the markers, making each repeater selectable for actions or trace building.

Only display offsets change: stored coordinates, distance calculations and routes stay
geographic. Below zoom 13 markers use their ordinary positions. The helper expresses
this as `zoom >= maxZoom - 5`, so the threshold follows a future maximum-zoom change.

## Predicted / Guessed Locations

A `not_listed_location` marker and `~` coordinates indicate an estimate, not measured
triangulation or a guaranteed location. Guessed locations can be hidden in filters.
Only contacts without GPS seen within the last **7 days** are candidates.

| Step | Rule |
|---|---|
| Anchors | Known Repeater/Room GPS positions indexed by each supported 1–3-byte public-key prefix |
| Paths | Walk the current and recent PathHistoryService routes from self outward; the last resolved anchor is used for that path |
| Prefix collisions | Pick the nearest candidate within maximum link range from the previous hop. Without self position, discard ambiguous prefixes and keep unambiguous matches |
| Link range | Free-space LoRa estimate from frequency, bandwidth, spreading factor and TX power, capped at **150 km** |
| Voting | Each path votes for its ending anchor. Reject incompatible anchors farther than twice link range; if none agree, keep the most-voted anchor |
| Position | One anchor: deterministic public-key/FNV-1a offset on a **330-m** circle. Multiple anchors: vote-weighted average plus **120-m** offset for two, **80-m** for three or more |
| Confidence | One anchor: muted grey border. Two or more: type-colored border; this is relative heuristic confidence |

The estimate runs in a background isolate. Cache inputs include paths, anchor positions,
path-history version, radio parameters and self position; unchanged UI rebuilds reuse it.

## Shared Map Pins

Pins are flags: direct = blue, private channel = purple, public channel = orange.
Tap for details; Hide is session-only, Remove persists. Same sender + same chat/channel
+ case-insensitive label identifies one moving pin. Newer posts update its location
and retain earlier points as a track; reuse a label to update a shared pin.

Long-press empty map space → **Share marker here**, enter a label (Point of interest by
default), then choose a contact/channel. The live byte counter keeps the complete pin
within one message. The update hint wraps fully. Format is `m:<lat>,<lon>|<label>|poi`;
labels replace `|` with `/` and line breaks with spaces. To send the radio's own position,
use [Share my location](chat-and-messaging.md#input-bar) in chat.

## Node actions and overlays

Marker details show type, route, coordinates, last seen and public key. Actions depend
on type: Open Chat, Manage Repeater or Join Room. Search selection opens a bottom action
card above the right-side discovery/wardrive/filter/zoom controls; covered controls do
not receive taps until the card closes. Repeater actions include management and wardrive
coverage visibility.

Contact deletion waits for node confirmation and reports failure; its dialog warns if
auto-add can restore the contact after an advert. See [contact deletion](contacts.md#deleting-a-contact).

Map action notifications float above navigation/controls without moving layout. Only
one is shown: a new notification replaces it; tap dismisses, otherwise it closes after
**4 s**. Information uses surface colors, failed/unavailable actions use error colors.

## Filters and legend

The Filters control collapses the quick row and remembers that choice; active restrictions
remain. The filter sheet exposes type/activity options plus guessed locations, discovered
contacts, overlapping markers and pins; public-key prefix filtering is supported. Last-seen
uses an exponential slider to six months plus All time; the default **7-day** limit remains.
The filter-count badge is temporarily hidden. Filter changes send no radio command and
start neither wardrive nor location tracking. The expandable legend shows node/pin counts
and marker types.

## Setting Node Coordinates from a Path Map

From the main map choose **Set as my location** after long-pressing. On message-path/trace
maps, long-press or desktop right-click opens coordinate confirmation directly. Cancel
sends nothing. Confirm writes the connected node's advertised location, refreshes info
and waits up to **6 s after refresh returns** for matching coordinates. Failure uses error
feedback. It starts neither another trace nor GPS tracking; self display still prefers
a phone fix, falling back to the updated node position.

## Path Trace Map

[Path tracing](path-tracing.md) covers entry points, map/manual drafts, round-trip limits,
last-result replay, gesture protection, SNR results and packet animation. Keep routing hash
width per draft; editing a route does not itself send a trace.

## Line-of-Sight (LOS) Analysis

The terrain/antenna action opens a map with draggable results sheet. Long-press adds a
custom endpoint (rename/delete available); tapping markers chooses A/B and runs LOS once
both are set. Controls include node visibility, endpoint lists, antenna heights **0–400 ft**,
Run LOS and a collapsible options section.

The chart shows terrain (green), beam (white), horizon (yellow) and clickable obstruction
points. Map/summary use clear = green, marginal = amber within **5 m**, blocked = red,
with distance and clearance/obstruction. Open-Meteo supplies **21/41/81** elevation samples
according to distance, cached **24 h**. K-factor adjusts with frequency from **4/3 at
915 MHz**. Uncached elevation needs internet; it is separate from tile caching.

## Offline Map Cache

Open **Settings → App Settings → Map Display → Offline Map Cache**. Select Use Current
View for bounds, set zoom **3–18**, review the tile estimate and confirm Download Tiles.
The screen shows bounds/polygon and download progress; up to **8** connections download
in parallel. Stadia sources require their configured API key for bulk download; OSM is
for live/already cached viewing. Provider limits/terms still apply.

Clear Area removes bounds but keeps downloaded tiles and zoom range. Clear Cache removes
cached data. Controls scroll and clear labels wrap on narrow/large-text layouts; clearing
is disabled during download while Cancel remains available. Cached tiles work offline
where the selected backend supports them; uncached areas need internet.

## GPX Export

Settings → Export offers Repeater/Room, Chat-contact or All-contact waypoints with known
coordinates; each includes name, lat/lon, type and full key. Desktop uses a save dialog,
mobile the share menu. See [GPX export](settings.md#экспорт-gpx).

### GPS телефона и discovery

Contacts-screen neighbor discovery does not request phone GPS. One-shot map discovery
and phone-position actions use a bounded **15-s** location request, falling back to a
valid radio position. They do not write phone coordinates to the radio.

Continuous GPS subscribes only while wardrive runs. A saved enabled switch or one-shot
request does not start continuous tracking. Stopping wardrive, disabling the option or
disposing the service cancels it; late setup cannot reactivate it. A one-shot completion
does not stop an active wardrive subscription. A previously started one-shot can still
wait for its fix/timeout, so distinguish it from continuous GPS during device checks.

## Regions and offline use

A message region is routing scope, not geography. Cached tiles and saved details remain
readable [offline](offline-mode.md); live radio actions are blocked. Uncached tiles and
LOS elevations require internet independently of radio connectivity.

## Heard Repeater Details

Tap either signal indicator and a repeater row. Direct reception keeps its ranking;
activity lists newest heard entries first. Lists preserve multi-byte prefixes and `(?)`
for ambiguity. Resolved contacts show route, coordinates, last advert and full key;
management/login is a separate action. App-only contacts are added to the radio only
after confirmation when needed.

Unknown-prefix entries show received prefix, SNR and time. When several contacts share
a prefix without a matching full key, the suggested name is a guess and contact actions
are unavailable. Viewing sends nothing: no advert/status/GPS requests. Map details retain
repeater actions and wardrive coverage controls; offline radio actions remain blocked.

## Sources and verification

Start with map screen and [guessed estimator](../lib/helpers/guessed_location_estimator.dart),
[visual offsets](../lib/helpers/coincident_repeater_offsets.dart),
[marker layer](../lib/widgets/coincident_repeater_marker_layer.dart),
[telemetry position](../lib/helpers/contact_telemetry_location.dart),
[tile service](../lib/services/map_tile_cache_service.dart).
For changed behavior the owner selects focused checks, for example:

```powershell
flutter test test/helpers/coincident_repeater_offsets_test.dart test/widgets/coincident_repeater_marker_layer_test.dart test/helpers/guessed_location_estimator_test.dart
flutter test test/screens/map_screen_state_test.dart test/services/map_tile_cache_service_test.dart
```

Device checks cover marker taps/trace selection, GPS sources, narrow layouts and offline
tiles. These commands are unnecessary for documentation-only edits. Original wording is
in the [archive](archive/map-tracing-2026-11-26/README.md).
