# Regions

Regions limit which configured repeaters forward a channel flood. They are routing scopes, not geographic fences or encryption keys. A region does not create a private channel: recipients still need the channel PSK, and forwarding depends on repeater configuration.

## Add and select regions

1. While connected, open Settings → Regions.
2. Add a region name manually, or choose Fetch from repeaters and add names from the results. Discovery queries nearby responding repeaters. Companion firmware code 13+ also supports zero-hop queries to responders absent from the saved contacts; older firmware requires saved contacts. An empty result does not prove that no regions exist on the wider mesh.
3. Manual names accept lowercase letters, digits, and hyphens, up to 30 characters. Use the exact name configured by your local repeater operators.
4. Choose a Default region to use for channels without their own override. None means the app sets no default scope (the radio default region, if any, applies).
5. In channel chat, tap the title or landscape icon to select an override. The subtitle shows the effective region, with `(default)` when inherited from the app default or `(radio default)` when the radio's own default applies.

Tapping the selected region again, or choosing Clear region, removes the channel override. **If a default exists, clearing an override falls back to that default; it does not force an unscoped send.** To send a channel truly unscoped, pick **No region (unscoped)** instead (see below).

The fetch results window opens immediately. Region names appear as each repeater
responds, sorted and without duplicates; you can add a region while other requests
are still pending. A spinner after the title remains visible through discovery
and region requests. An empty-results message appears only when fetching finishes.
Small status text above the list distinguishes preparing discovery, the 60-second
discovery reply window (with the number of unique repeaters heard), each region
query and processing its reply. The region-query summary shows replies received
and unique region names. Region replies are displayed immediately; discovery
responses alone contain no region list, and queries still start after that
discovery window ends. With a single responding repeater its region list can
therefore appear all at once. Final status distinguishes normal completion,
region-query timeouts, command errors, no eligible discovery responders and a
lost connection. Ending the discovery window normally is not counted as a failed
region query. Request timing and radio commands are unchanged by this display.
Closing the window stops waiting and cancels subsequent queries. A temporary route
installed for the current request is restored before that request finishes, subject
to the existing connection requirement. Already transmitted radio packets cannot
be recalled; late replies do not reopen the window or add regions automatically.

## Radio default region

Companion firmware v1.15.0 (firmware code 11) and later can store a default flood scope on the radio itself. The radio uses it for every flood sent without a scope override, by this app or any other app connected to the radio.

- On supported firmware, Settings → Regions shows **Radio default region**. Choosing a region writes it to the radio (`CMD_SET_DEFAULT_FLOOD_SCOPE`, 63); choosing None clears it. The app reads it back after connecting and after each change (`CMD_GET_DEFAULT_FLOOD_SCOPE`, 64 → `RESP_CODE_DEFAULT_FLOOD_SCOPE`, 28). The key written is derived the same way as for app regions.
- On older firmware the setting is hidden and these commands are never sent.

## Precedence and "No region"

The scope used for a channel flood is decided in this order:

1. **The channel's own assignment**: a region, or **No region (unscoped)**.
2. **The app default region**: a region, None, or **No region (unscoped)**.
3. **The radio default region**, when the app sets no scope (channel cleared and app default None).
4. Otherwise the flood is unscoped.

**No region (unscoped)** is offered only on firmware code 12 and later (companion v1.16.0+), where the app can override the radio default with `[54, 1]` around the send. On firmware code 11 the option is hidden: floods without a region use the radio default, and the channel region picker says so when a radio default is set. On firmware without a radio default, None and No region behave the same.

Replying with a message's original region (below) is a one-off override at step 1.

The saved region-name list is global to the app. Default and channel assignments are stored per connected radio identity. Removing a region from the list also clears matching assignments stored for every radio; it does not change repeater configuration or the radio default region stored on a radio.

A routed region request from the map requires the final repeater to be stored
on the node. If it is absent, the app asks to add it before installing the route;
Cancel or a failed import sends no region request. The explicit route's hash
width applies to the outgoing path and the reversed reply path. After the request
the app restores the contact's previous route, including its original hash width.

## Troubleshooting automatic region discovery

Automatic fetching first broadcasts a full-key zero-hop discovery request with
the same all-device type mask as Contacts discovery, waits for the companion ACK,
and collects replies for 60 seconds. Only repeater replies with the matching tag
are selected for region queries by zero-hop direct delivery. Repeater firmware
randomises its response delay based on airtime and `tx_delay_factor`; the former
15-second window could end before a valid reply arrived. An empty result can
mean no discovery replies, failed region requests, or no usable public names in
the replies; it does not prove the mesh has no configured regions.

Enable the application debug log and inspect `[Regions]` entries. They record
`Region discovery started/finished`, the number selected for querying, request
routing/tag/timeouts, companion rejection codes, and `acceptedNames` in replies.
Firmware rate-limits discovery and anonymous requests separately. In the checked
repeater firmware these limits are four discovery requests per 120 seconds and
four anonymous requests per 180 seconds, shared with other clients' requests.
When diagnosing repeated empty results, allow at least three minutes before a
single new attempt. Hidden repeaters and repeaters with forwarding disabled do
not answer discovery.

## Regions displayed on messages

Channel text messages show a region label beside routing metadata when a region is known. The label appears in the message bubble only when the message has path data; message tracing does not otherwise need to be enabled. The message-path screen always shows the known region.

Outgoing messages retain the effective region used when they were sent. Changing a channel or default region does not relabel earlier messages. Region metadata persists with message history; older records may have no region.

Incoming region names are inferred from raw **transport-flood** packets by testing locally known names (saved regions, channel overrides, the app default, and the radio default region). The name is not sent as plain text in the packet. Unknown names, ambiguous matches, and messages without suitable raw transport metadata do not get a region label. `foo` and `#foo` are treated as the same candidate for matching.

**No label does not prove a message was unscoped.** It can mean that its region could not be identified. A region label is routing metadata, not proof of the sender’s location or identity.

## Reply using the original region

When you reply to a message with a non-empty known region, the reply banner selects that region by default. Tap its region chip to turn this off; the chip becomes crossed out. Sending then uses the channel’s effective region instead. Canceling the reply clears this temporary choice; it does not change the channel setting.

Example: a channel defaults to `arizona`, but you reply to a message labeled `phoenix`. The reply uses `phoenix` while the reply-region chip is selected. If you cross out the chip, it uses `arizona`.

If the original message has no known region, the reply uses the channel’s effective region. This behavior applies to channel text replies; it is not a region selector for direct messages or a claim that image messages expose the same region metadata.

## Technical reference

Scoped sends temporarily set the companion’s flood scope (`[54, 0, key]`, or `[54, 1]` for No region on firmware code 12+), send the message, and then clear the scope override (`buildSetFloodScopeFrame('')`, `[54, 0]`); they do not restore a previously set scope. Channels with no scope to apply send without any scope command, so the radio default region applies. Channel sends are serialized to prevent another channel from inheriting the temporary setting. Repeaters and companion firmware must support the relevant scope functionality.

See [channels](channels.md), [routing paths](routing-paths.md), and [protocol metadata](ble-protocol.md#regions-and-image-data).

## Per-channel message display filter (MCOa)

Tap the funnel beside the sending region, or the first chat-menu item **Region filter**.
The sending-region text stays on one line, followed by spacing and the clickable filter;
there is no unread-count label. The line can scroll horizontally for long names.
The dialog **Show messages from regions** starts with **No region**, then
**Unknown regions**, followed by known region names. Every switch starts on.
Save applies the switches; Cancel leaves the filter unchanged.

Only disabled categories are saved. A newly added region is therefore visible
until explicitly disabled. No region means a message known to be unscoped;
Unknown regions includes unresolved region codes and older messages without
region metadata. Disabled names no longer in the region list remain in the
dialog so they can be re-enabled.

An outlined funnel with **No filter** means unrestricted display; this label truncates
with an ellipsis if needed. A filled funnel shows the first
allowed category and `+n` for the others; **None** means every listed category
is disabled. This filters incoming, outgoing and shared-history rows in that
channel's transcript. It does not delete messages, change spam verdicts, mark
messages read, suppress notifications or change the outgoing flood scope.
Older history can still be loaded when a page is hidden by the display filter.

Native builds store a JSON denylist in the auxiliary SQL table
`channel_region_filters`, keyed by node scope and channel PSK identity; radio
slot reuse cannot transfer a saved setting to another channel. Web uses its
preferences backend. The channel-settings backup includes this option in
`mcoaChannelSettings`, outside upstream settings. Restore maps PSK identities to
the destination channel and preserves an existing destination choice, including
an explicit empty denylist. Official MeshCore format omits the option.

В шапке канала имя назначенного региона и подпись активного фильтра отображаются
в одну строку без переноса и многоточия; длинную строку можно прокрутить горизонтально.
При отсутствии ограничений подпись «Без фильтра» занимает оставшееся место и при
необходимости сокращается многоточием. Счётчик непрочитанных из этой строки убран.
