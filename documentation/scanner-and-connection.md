# Scanner & Connection

## Startup and navigation

The app starts on Scanner (unsupported web browsers see Chrome Required). Opening
saved history is an explicit **Offline** action; it does not replace startup scanning.
Offline data, the Connect sheet and legacy history are described in [Offline mode](offline-mode.md).

After the first frame, startup attempts the **last successfully connected TCP radio**
if TCP Autoconnect is enabled and its saved endpoint is valid. It uses that radio's
host/port, not a subsequently edited but unconnected address. Web, review mode,
explicit legacy-offline sessions, manual cancellation, an existing attempt/retry
and the TCP cooldown suppress this startup attempt. Failure does not discard saved data.
The TCP screen's own autoconnect is separate but obeys the same suppression policy.

A successful scanner/USB/TCP/review connection opens Channels as the only main screen.
Reconnect from the Connect sheet retains the current screen. Manual disconnect or
loss of a saved radio normally leaves its data visible read-only; it does not force
a return to Scanner. Without saved data, Scanner remains the fallback.

## BLE Scanner (Home Screen)

Scanner has USB/TCP transport buttons, a Bluetooth warning, device list, Scan toggle
and bottom Offline button. TCP is unavailable on Web; USB is supported on Android,
Windows/Linux/macOS and Chrome Web. Bluetooth-off disables scanning; Android can offer
Enable Bluetooth. Empty-state text distinguishes searching from idle.

The status strip distinguishes disconnected (grey), scanning (blue), connecting or
disconnecting (orange), and connected (green). A device tile shows name (Unknown Device
fallback), ID, RSSI and Connect; tapping the row also connects. Android commonly shows
a BLE MAC, while iOS/macOS use a system UUID.

| RSSI | Color |
|---|---|
| At least −60 dBm | Green |
| −70 to −60 dBm | Light green |
| −80 to −70 dBm | Amber |
| −90 to −80 dBm | Orange |
| Below −90 dBm | Red |

The last two tiers share an icon shape. Discovery filters the advertised Nordic UART
service, allowing nonstandard device names; stock name prefixes are not the only
criterion. Android uses low-latency scanning; scans normally stop after 10 s.
iOS/macOS wait for adapter initialization; turning Bluetooth off stops scanning.

Opening TCP, including the saved transport, waits for any scan startup and stops BLE
scanning first. The upstream purchase banner is disabled: no related DNS/cache work,
refresh timer or user setting enables it, even with old cached configuration.

### Connecting to a Device

Tap a device, stop scanning, connect (15-s timeout, 6 s on Linux), request MTU 185
where supported, discover Nordic UART services and subscribe to TX notifications.
Successful connection opens Channels; errors show a snackbar. Message/device sync
continues through the existing connector flow; a received SELF_INFO alone is not
proof that the entire initial sync has completed.

### Offline History

The bottom button opens the saved last-radio view by default. A separately enabled
legacy picker can choose a saved scope or merged history. Availability, read-only
limits and leaving legacy sessions are defined only in [Offline mode](offline-mode.md).

## USB Connection

Open USB from Scanner. Port tiles show friendly name and, when different, raw port
name. Tap to connect; success opens Channels, failure refreshes ports and reports
platform-specific causes such as permissions, missing/busy ports, detachment or timeout.
Desktop discovery polls every 2 s while idle; mobile uses manual Scan. Polling pauses
while connecting/connected. BLE/TCP switchers replace the transport page, so Back
returns to Scanner rather than walking through transport pages.

USB loss does not automatically reconnect; saved data remains available for reading.
Choose a radio/USB to connect again. The legacy history action is available only when
that separate mode is enabled.

### Linux USB backend

Desktop uses vendored `third_party/flserial`. Linux initializes FIFO mutexes before
starting its reader and waits for the Dart callback before delivering immediate
post-open bytes. Linux/macOS native reads wait up to 10 ms in select; short RX bursts
may accumulate until that deadline before queued TX/close is checked. Scheduler latency
also applies. Windows retains its native timeout; handshake/close ordering is unchanged.

Native changes require dependency resolution and a rebuild, not hot reload. The GLIBC
baud-symbol patch is x86-64 only; other architectures keep their libc bindings. See
[backend patches](../third_party/flserial/PATCHES.md) for the native test. Fake transports
do not measure USB behavior or native CPU savings; no extra radio polling/HTTP is implied.

## TCP Connection

Open TCP/IP from Scanner (non-Web). Enter host and port **1–65535**; invalid input,
timeout and connection failure show error snackbars. Connect shows progress; the status
strip identifies the actual endpoint. Fields/bookmarks retain endpoint information;
a later edit is not evidence of a successful connection to that address.

### Переход после автоматического восстановления

The TCP screen observes later successful attempts after an initial failure, including
Tailscale recovery. It navigates once the handshake reaches SELF_INFO, not merely when
a socket opens. If another route covers it, navigation waits until TCP is visible.
Repeated notifications/old preparation cannot duplicate navigation or close a newer
session. The saved bookmark uses the actual connected endpoint, not changed field text.
Full contacts/channel/message sync remains a separate milestone for failure accounting.

### Automatic Reconnect

Unexpected loss of a previously handshaken TCP link retries the **same endpoint**;
a first dial to a wrong address is not automatically repeated. BLE and TCP share the
normal 1/2/4/8/16/30-s early backoff. Later background delays can increase by the selected
[power-saving policy](power-saving.md#переподключения-в-фоне). Manual disconnect/cancel
or switching to BLE/USB cancels recovery.

TCP keepalive uses 30 s idle, 10-s probe intervals and 3 probes: a dead link is usually
noticed around a minute, subject to platform execution/network behavior. USB has no
automatic reconnect. Recoverable BLE loss keeps the current screen and pending sends;
a successful handshake resumes queued work, with reconnecting/reconnected feedback.
Android's foreground service reflects this state and retains the main Flutter engine;
it does not create a second BLE connector.

## TCP reconnect pause

[Cooldown](../lib/helpers/tcp_reconnect_pause.dart) pauses **automatic TCP attempts for
30 s** after either five consecutive attempts ending before full initial sync or five
unexpected losses within a rolling minute. Contacts, channels and queued-message sync
must finish: SELF_INFO alone does not clear incomplete-attempt history. Full sync clears
that consecutive counter, while rapid losses still count within the minute.

Startup, recovery and reopening TCP share the pause. Resuming the app cannot bypass it.
Manual attempts, including another endpoint, remain available and neither clear nor
extend an active pause. Changing endpoints resets failure accumulation but not an active
cooldown. After expiry, automation can resume unless explicitly cancelled. Counters are
process-local and do not affect BLE/USB.

## Mobile reconnect after background suspension

On Android/iOS, returning to the app accelerates a pending BLE/TCP recovery timer without
creating a second attempt. An active attempt is not duplicated; iOS cancels/retries a
readiness wait older than 20 s. Already-connected CoreBluetooth peripherals can resume
service discovery without another connection event. Subsequent failures use normal
backoff. Manual disconnect, explicit offline viewing and TCP cooldown remain respected.

The Contacts/Channels/Map menus show **Disconnect** during connect, recovery, scheduled
retry (including cooldown) and transport restart. Confirming it cancels automatic recovery.
Only idle disconnected/scanning sessions offer Connect; this is based on work state,
not merely whether a socket is currently open.

## Disconnect and cleanup

BLE/TCP cleanup limits stalled subscription cancellation, BLE platform replies and
model release to **3 s per step**; several stalled steps can add up. Failed stages are
logged and cleanup continues. TCP socket shutdown also has a 3-s limit and force-closes
the old socket on exit. This does not enable recovery after manual disconnect.
Native USB close and offline review-storage cleanup retain their own completion rules.
Actual outstanding operations remain subject to [background-work tracking](background-activity.md).

## Platform-specific background behavior

### Встроенный Tailscale и переход на BLE

Successful BLE connection stops unused embedded Tailscale while preserving authorization.
A running Tailscale proxy keeps the network even without clients; LAN proxy/BLE sharing
do not require it. Switching off Tailscale/TCP sharing while BLE is connected also stops
that network. Opening TCP settings or recovering an existing Tailscale link does not
trigger this stop. Later Tailscale use reuses the account unless authorization expired
or was revoked. Private proxy internals belong to private-module documentation.

Changing TX Power, radio parameters or path-hash size through companion proxy does not
require disconnecting its clients. A settings verification uses the existing connection.

### Интерфейс iOS во время фоновой работы

When background retention is disabled, audio stops immediately but existing UI/GPU
protection remains until both app and scene fully activate. Compatibility protection
pauses UI updates while preserving screen/draft; Dart/transport/timers run only while
iOS allows execution. Full activation removes the app's GPU prohibition and requests
a fresh frame. Without compatibility or with `MCO_IOS_RENDER_GUARD=false`, the extra
native GPU guard is not enabled. A queued recheck accounts for Flutter's own foreground
handler; it cannot stop an already-running GPU command or repair corrupted glyphs.

The built-in TCP background backend uses ImmortalizerJailed. Its overlay is blue for
manual permission and red for prohibition; after 5 s without dragging it folds into
an edge handle. Tap/drag restores it; position/collapse survive foreground return and
hiding cancels its one-shot UI timer. Manual Off persists across restart. Silent audio
starts only in the background, not for Control Center alone, and stops on return.
BLE/USB alone do not qualify as TCP retention. An old injected backend prevents a second
built-in backend; it should not also be injected into an IPA already containing it.

Diagnostics distinguish readiness from audio activity (`armed=1, audio=0` can be normal
in foreground). `iOSRendering` keeps `gate=uiPipeline`; `nativeGpuGuard`/`gpuDisabled`
report availability/state. Full return normally has `gpuDisabled=false`; an unavailable
engine can report `nativeGpuGuard=false, gpuDisabled=null`. Use an iOS rebuild and
on-device verification for render changes; record transition logs and whether navigation
or refresh changes a glyph defect. Private-API behavior and battery savings are not
established by synthetic tests.

See [iOS power options](ios-immortalizer-power.md) for scenario eligibility and
[background diagnostics](ios-background-diagnostics.md) for `iOSExecutionStats`,
`iOSFrameStats`, units and collection. Copying app logs requests a snapshot without
starting audio or changing retention.

### Experimental iOS background TCP receiver

This is a separate research receiver, not the UI-retention backend. With background
TCP enabled, the TCP screen stores SSID with endpoint/bookmark, tries the current SSID
and can ask on manual dial if unavailable. After a successful foreground connection it
saves `NEAppPushManager` configuration; diagnostics use `iOS TCP`. Background TCP defaults
on (also Android), preserving an explicitly saved Off value.

The receiver opens its own connection, can drain pending messages and notify, but does
not keep Flutter UI running or save fetched messages to app history. With phantom-channel
suppression it checks the slot: empty name plus all-zero key suppresses notification;
lookup timeout allows notification. Configuration success does not prove activation or
delivery on an iPhone. Foreground sharing, history reconciliation and disabling an already
saved receiver still need work/device verification. Check signing, entitlements and target
on a Mac for the build profile; normal BLE proxy peripheral background mode is retained.

## Sources and verification

Start with [startup](../lib/helpers/startup_tcp_autoconnect.dart),
[cooldown](../lib/helpers/tcp_reconnect_pause.dart),
[menu state](../lib/helpers/connection_menu_state.dart),
[Connect sheet](../lib/widgets/connect_sheet.dart), connector transport managers and
[offline behavior](offline-mode.md). For changed behavior the owner selects tests, e.g.:

```powershell
flutter test test/helpers/startup_tcp_autoconnect_test.dart test/helpers/tcp_reconnect_pause_test.dart test/helpers/connection_menu_state_test.dart
flutter test test/screens/tcp_flow_test.dart test/screens/tcp_reconnect_navigation_test.dart test/screens/usb_flow_test.dart
```

For native USB changes the owner also runs `flutter pub get` and rebuilds the target;
see backend/platform guides. No generation or Flutter tests are needed for editing this
text. Original descriptions are in the [archive](archive/connections-offline-2026-11-26/README.md).
