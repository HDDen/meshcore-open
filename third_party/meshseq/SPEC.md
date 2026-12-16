# sq1 format specification (codec revision 4)

Status: stable since meshseq 1.0. Revision 4 is frozen: every string that decodes today decodes the same way in later releases, and anything new arrives as an extension block that existing decoders skip. `sq1:` is the permanent text prefix; the header's revision nibble tells layouts apart. Encoders write revision 4. Revisions 1–3 were pre-release layouts and aren't part of the format; a decoder may reject them.

## Core, extensions and conformance
- **Core:** header, optional bar length, up to two voices, one looping drum pattern.
- **Extensions:** tagged blocks after the drums. Revision 4 defines ten: the drum arrangement (type 1), more voices (type 2), levels (type 3), soft drum hits (type 4), the pickup (type 5), voice groups (type 6), a message (type 7), swing (type 8), glide (type 9) and fast arp (type 10). Blocks are how the format grows: a decoder skips any type it doesn't know by its length, and each extension is designed so that skipping it still sounds sensible (the arrangement falls back to looping the main pattern, extra voices fall back to voices 1 and 2, levels to full level, soft hits to full hits, a voice group to its voices played separately, swing to straight time, glide to notes that start cleanly, a fast arp to its chords held; the pickup and the message change nothing that plays). An extension costs nothing in a sequence that doesn't use it.
- **A full sq1 decoder** reads the core and every extension type defined in this spec (today 1–10), and skips unknown types. This is what an app should implement: once one voice parses, the other voices are the same loop, the arrangement and the soft hits are the pattern parser run a few times, levels are one byte each, a voice group and the glide mask two, swing one, a fast arp two per group, and the message is a line of text.

### Playback levels
Every level must play what it plays exactly as written (pitches, lengths, timing, tempo), and every level should offer looping: playing the sequence again from the start, with no gap, until stopped. A sequence with the loop bit set loops by default. Looping is a big part of how these short sequences get used. Pick the highest a device can manage:

| level | plays | for |
|---|---|---|
| **full** (the gold standard) | every voice, the drum running order, levels, soft hits, swing and glide (and shows the message), with the reference synth (`sq1-player.js`) or a General MIDI synth | apps and anything with a web view or MIDI playback |
| **basic** | voices 1 and 2 and the main drum pattern | small devices, simple synths |
| **minimal** | voice 1 as beeps | buzzer-only hardware |

Recommended wording for apps: "plays sq1 (full)" or "plays sq1 (basic)". The editor and README point at full as the target; the lower levels exist so nothing is ever unplayable.

### What implementing full support takes
Rough sizes, for anyone deciding:
- **basE91 decoding:** about 30 lines.
- **Parsing everything (core, repeats, ties, all ten extensions):** about 200 lines. `decodeBytes` in `site/sq1-player.js` is a direct reference to port, but see the test vectors first.
- **Timing:** schedule notes against the platform's audio clock, a little ahead of time (see the player's lookahead below).
- **Sound** is the only big piece, and it doesn't depend on how many voices or patterns are supported:
  - **The recommended path, for any app that can show a web page:** run `sq1-player.js` as is. That's the reference sound with no porting, so a song sounds the same in every app that does it, and the same as the editor. Native apps can do this too, in a hidden web view (WKWebView on iOS, WebView on Android, the webview packages for Flutter and React Native): bundle the file with the app, so it plays with no internet connection, and call it from native code. `site/sq1-embed.html` is a ready-made page for this: bundled beside sq1-player.js, it takes `sq1.play(text)`, `sq1.playDatagram(base64)` and `sq1.stop()` from native code, handles headroom and looping, and reports `ready`, `playing`, `ended`, `stopped` and `error` back through the web view's bridge (the README has Android and iOS code).
  - Native apps that can't host a web view: convert the song to a MIDI file (about 50 lines; voice n on channel n with voice 10 on channel 11, a voice group on its first voice's channel, drums on channel 10) and use the platform's MIDI playback. Android has a General MIDI synth built in; iOS needs a soundfont bundled with the app.
  - Python tools (terminal apps, bots, scripts) that can play a WAV: `meshseq.py render` (and its `render_audio` / `write_wav`) renders every voice and the drums in plain Python, standard library only. Its drums are the reference synth's, worked out sample by sample, but its instruments are a few chip-style waveforms, not the reference synth's 128 recipes. It's not meant as a model for an app's synth: an app that ports it sounds different from the editor and from every app using `sq1-player.js`.
  - Porting the reference synth to a native audio engine is possible but is real work: it's built on Web Audio oscillators, filters and delays.
- **Zero-code option:** an app that doesn't play sequences itself can turn an `sq1:` message into a link to the demo page, which opens with it in the preview box, one tap from playing. Two link forms open there:
  - `https://meshseq.mxdash.net/#sq1.` + the payload bytes in base64url (no padding). The editor's "copy link" makes these: they're the shortest, and use only letters, digits, `-` and `_`.
  - `https://meshseq.mxdash.net/#` + the `sq1:` text with **every character other than a letter or digit** percent-encoded. Easiest for an app that has only the text. Plain `encodeURIComponent` isn't enough: it leaves `( ) * ! ' . ~` alone, and chat apps' link detection stops at some of them (Signal ends a link at an unmatched `)`), or drops a trailing `.`.

## Text form
`sq1:` + basE91(payload), standard basE91 alphabet (`A-Z a-z 0-9 !#$%&()*+,./:;<=>?@[]^_`{|}~"`).
Before decoding, text is cleaned of what phone keyboards and chat apps do to it: curly and other double quotes (U+201C, U+201D, U+201E, U+201F, U+2033, U+02BA) become `"`, the ellipsis character (U+2026) becomes `...`, and whitespace and invisible characters are removed: exactly U+0009–000D, U+001C–0020, U+0085, U+00A0, U+1680, U+2000–200D, U+2028, U+2029, U+202F, U+205F, U+2060, U+3000 and U+FEFF. Any other character outside the alphabet makes the string invalid. None of those are in the basE91 alphabet, so this never changes a valid string. `SQ1.cleanText` and meshseq.py's `clean_text` do it.
- **Canonical:** the decoded bytes must encode back to exactly the cleaned text; otherwise reject it. A character added, dropped or changed at the end (a sentence's full stop, a cut-off copy) then fails instead of quietly making different bytes. `SQ1.textBytes` and meshseq.py's `text_bytes` check it.
- **The prefix:** `sq1:` is permanent. Codec revisions are told apart by byte 0 of the payload (and the datagram's format byte), never by the prefix.
- **In a chat message** (as opposed to text pasted on its own, which is cleaned as above): a sequence starts with `sq1:` at the start of the message or right after whitespace, and runs to the next whitespace (U+0009–000D, U+0020, U+0085, U+00A0, U+1680, U+2000–200A, U+2028, U+2029, U+202F, U+205F, U+3000). The token is then cleaned and decoded as above. One that doesn't decode may be tried once more without one trailing `.` `,` `)` `!` `?` `:` or `"` (a sentence's punctuation); if neither decodes, it's ordinary text. Clients should keep a token's characters away from their own text processing (emoji shortcodes, mentions, link detection). `SQ1.findSequences(message)` and meshseq.py's `find_sequences` do this.
- **Budget:** 130 characters including the prefix by default (about 100 payload bytes). A MeshCore channel text holds 160 bytes including the `Name: ` prefix the firmware adds, so 160 − name bytes − 2; the firmware cuts a longer one off without saying so. 130 leaves room for a 28-byte name. The format itself has no practical length limit; the budget is a property of the message, not of the codec. The text form also travels anywhere text does, Meshtastic included; the datagram form is MeshCore's.

## Datagram form
The same payload bytes, unchanged, inside a MeshCore channel datagram (`PAYLOAD_TYPE_GRP_DATA`; companion command `CMD_SEND_CHANNEL_DATA`, received as `RESP_CODE_CHANNEL_DATA_RECV`). It's encrypted with the channel key like channel text, and a client that doesn't play sq1 never shows a string of basE91.

The datagram starts with the envelope that [MCO Advanced](https://github.com/HDDen/meshcore-open/blob/HEAD/docs/CHANNEL_APP_DATA.md) uses for its channel formats (MCOimg, MCOtxt, MCMP), adopted as is, so the sender's name travels with the song and clients that already parse MCO Advanced envelopes can reuse that code. After its format byte, sq1 adds the send time:

| Field | Size | Meaning |
|---|---:|---|
| `senderNameLength` | varuint | UTF-8 byte length of `senderName` (base-128, low group first, bit 7 = more; 1 byte for names under 128 bytes) |
| `senderName` | that many bytes | the sender's channel display name, what a text message carries as its `Name: ` prefix; may be empty |
| `format` | 1 byte | `0x44`: sq1 (high nibble 4), codec revision 4 (low nibble, which byte 0 of the body repeats) |
| `time` | 4 bytes | when it was sent: Unix seconds, little-endian; 0 if the sender has no clock |
| `body` | the rest | the sq1 payload, byte for byte as the text form carries it before basE91 |

- **Why the time:** MeshCore drops a packet it has recently seen, by a hash of its encrypted contents, and channel encryption is deterministic (AES-ECB, no nonce). Without something that changes, the same song sent twice from the same name would look like one packet, and the second would vanish. MeshCore's own channel texts carry a timestamp for the same reason. Receivers may show the time; it's the sender's clock, so they shouldn't rely on it for anything that matters.

- **Data type:** `0x0180`, registered to meshseq in MeshCore's [number allocations](https://github.com/meshcore-dev/MeshCore/blob/main/docs/number_allocations.md). Receivers take only `0x0180`: `0xFFFF` is MeshCore's shared development value, and anything could be there.
- **Reading the envelope:** the name length is canonical (a second byte of 0 is damage) and at most 64 bytes; a longer one is damage. A format byte whose high nibble isn't 4 isn't sq1 (another app's format: keep it and show a placeholder line, as MCO Advanced's rules say). A format byte whose low nibble differs from the body's first byte's high nibble is damage. Damage: reject the datagram.
- **The name, shown:** cleaned as a message is (type 7: control characters and direction overrides dropped, whitespace made single spaces, trimmed) and cut to 32 characters. Encoders write it cleaned the same way.
- **Revision:** a decoder keys on the format byte. A future sq1 revision that older decoders must not read would take a new revision nibble (and its own first byte, as in the text form).
- `SQ1.wrapDatagram` / `SQ1.unwrapDatagram` and meshseq.py's `wrap_datagram` / `unwrap_datagram` read and write it.
- **Size:** `application_data` (envelope and all) up to 163 bytes. The firmware takes 165 (`MAX_GROUP_DATA_LENGTH`: a 184-byte packet payload, less a cipher block and the type and length header), but meshcore_py refuses more than 163, so 163 is what every tool can send. The song's own budget depends on the name: 163 − 1 − name bytes − 1 − 4, so 154 bytes for "bob" and 145 for a 12-character name. That's about half again as much as fits a 130-character text message.
- **Who checks the size:** only the sending app knows the name for certain, so it has the last word: a song that doesn't fit with the sender's name goes as `sq1:` text if that fits, or isn't sent. The editor estimates with a name length it's told, or 12 characters.
- **Channels only.** Direct messages and room servers take the text form.

### Which form to send
Both carry the same bytes, so any player plays either. Send a datagram on a channel where that suits, and text everywhere else: in direct messages and rooms, for clients that don't play sq1 (their users can paste the text into the demo page), and for links. A client that plays sq1 should do both: play sq1 datagrams, and recognise `sq1:` text in channel and direct messages. A sequence over 130 characters that fits a datagram can only go as one; the editor marks it "datagram bytes left" in amber, and meshseq.py's `--datagram` fits a MIDI import to that size. `tools/meshseq-datagram.py` sends and listens for sq1 datagrams through a companion radio, for testing.

Example: the 7/8 test string below, sent by "bob" at Unix time 1,765,200,000: data type `80 01` (0x0180, low byte first), then `03 62 6f 62` (name), `44` (sq1, revision 4), `80 d0 36 69` (the time), then its 20 payload bytes `44 6e 0d 0e 3c …`.

## Header (3 bytes, plus 1 for a custom bar)
| byte | meaning |
|---|---|
| 0 | high nibble: codec revision (4). low nibble: grid steps per quarter note, 1–15 (4 = 16ths, 2 = 8ths, 3 = 8th triplets, 6 = 16th triplets, 8 = 32nds, 12 = 32nd triplets). On a 32nd grid the longest single event is a half note and drum bitmaps take 4 bytes per sound per 4/4 bar |
| 1 | tempo − 40 (40–295 BPM) |
| 2 | parts: bit 0 voice 1, bit 1 voice 2, bit 2 drums, bit 3 a bar-length byte follows, bit 4 extension blocks follow the drums, bits 5–6 drum pattern length in bars minus 1 (1–4 bars), bit 7 loop (see below) |
| 3 | only if bit 3 is set: steps per bar, 1–255 (0 is invalid). Without it a bar is 4 beats (4 × grid steps per quarter) |

### Loop (header bit 7)
Set: the sequence is meant to repeat, with no gap, until the listener stops it (a ringtone, a groove, a chiptune loop). Clear: it plays once, unless the listener asks a player to loop it. It costs nothing, so every playback level can honor it, beeps included, without reading past the header.
- It's a request: a player may cap it (stop after a few minutes, or loop only once someone has pressed play), and must always offer a way to stop. A chat app shouldn't let an incoming message loop forever on its own.
- Players that don't know the bit play the sequence once (or loop it if their user asks), which is how every sequence behaved before.
- A pass under 1 second isn't looped, even with the bit set: it plays once. Looping something that short is a buzz, not music. Encoders don't set the bit on one. `SQ1.loops(song)` and meshseq.py's `loops` say whether to loop.

### Meter
Only the bar's length is stored, not how its beats group, so 3/4 and 6/8 are the same byte. On a 16th grid: 12 = 3/4 or 6/8, 14 = 7/8, 20 = 5/4, 10 = 5/8, 13 = 13/16. 4/4 costs nothing extra. The bar length sets the drum pattern length (bars × steps per bar) and how editors and MIDI export draw bar lines; voices don't depend on it. A display name can be found as the smallest denominator d in 4, 8, 16, 32 for which steps × d / (4 × grid) is a whole number.

## Voice (for each voice present, voice 1 first)
| bytes | meaning |
|---|---|
| 1 | lowest note of the voice's 29-semitone range (MIDI note) |
| 1 | General MIDI instrument 0–127. Bit 7 is reserved: encoders write 0, decoders ignore it |
| 1–2 | n = number of event bytes that follow: one byte if n < 128; otherwise `0x80 | (n & 0x7F)` then `n >> 7` (n up to 16383, so the second byte's top bit is clear; a set bit is damage: reject the sequence) |
| n | events |

Event byte: bits 7–3 code, bits 2–0 length index.
- code 0 rest; 1–29 a note (lowest + 0..28); 30 repeat; 31 tie (keeps the previous note going). A tie with no note sounding (a voice's first event, or right after a rest) lengthens the silence, like a rest; encoders never write one, but decoders read it that way rather than rejecting it.
- length index → grid steps: 0:1 1:2 2:3 3:4 4:6 5:8 6:12 7:16 (on a 16th grid: 16th, 8th, dotted 8th, quarter, dotted quarter, half, dotted half, whole). Longer notes/rests are split, with ties for notes.
- Encoders must keep every note inside the voice's range: a pitch outside it is moved by whole octaves into it before encoding. (A note one above the range would otherwise land on code 30 and be read as a repeat. This bit the "ringtone" example once.)
- Sparse voices pay for silence: a gap longer than a whole note takes one byte per whole note (plus one for any remainder), unless a repeat covers it.

### Repeats
A repeat copies `count` earlier events, one at a time, starting `distance` events back in the expanded event list (so it may overlap what it produces: distance 4, count 400 repeats a 4-event figure 100 times). With x = count − 2 and y = distance − 1:

| form | bytes | count | distance | layout |
|---|---|---|---|---|
| short | 2 | 2–17 | 1–64 | `30<<3 | x>>1`, `(x&1)<<6 | y` (second byte < 0x80) |
| long | 3 | 2–513 | 1–512 | `30<<3 | x>>6`, `0x80 | (x&63)<<1 | y>>8`, `y & 0xFF` |

Encoders choose greedily: at each event, the longest earlier match within 512 events back (ties go to the nearest), written short if it fits, else long; used only when it covers more events than it costs (3+ events for short, 4+ for long). The web composer, meshseq.py and sq1-player.js produce identical bytes.

Example: a 4-bar phrase of 14 notes looped 30 times (120 bars, 420 notes) plus a 1-bar drum pattern is 37 characters; duplicating it to 240 bars adds 4.

## Drums (if bit 2 is set)
- 1 byte sound mask: bit k = kit sound k is used. The mask can be 0, meaning the main pattern (A) is silent. That happens when every drum hit is in an arrangement's extra patterns, for example a running order of B B B C with an empty A. The drums bit is still set; a player that doesn't know the arrangement then plays no drums.
- Then for each sound in the mask (lowest first): ceil(P/8) bytes, P = drum bars × steps per bar. Step s = bit s%8 of byte s/8. On a 16th grid in 4/4 that's 2 bytes per sound per bar: a 4-bar pattern with 5 sounds is 41 bytes.
- Without an arrangement the pattern loops for the length of the sequence.

Kit: 0 kick, 1 snare, 2 closed hat, 3 open hat, 4 clap, 5 low block, 6 high block, 7 crash.
The blocks are short, synthetic tones a fifth apart (about 392 and 587 Hz), for woodblock, rim, clave and cowbell parts. MIDI export uses GM notes 36, 38, 42, 46, 39, 77, 76, 49 on channel 10: the blocks go out as the GM low and high wood block, so other synths play something close. On import, toms, hand percussion, cowbell and claves fold onto the two blocks (low ones to 5, high ones to 6). Up to 0.7.0 these slots were called low and high tom and exported as GM 45 and 50; the bytes are unchanged.

## Extension blocks (if bit 4 is set)
From the end of the drums (or of the voices, if there are no drums) to the end of the payload, a sequence of blocks:

| bytes | meaning |
|---|---|
| 1 | type |
| 1–2 | n, the data length (same 1–2 byte form as a voice's count) |
| n | data |

Unknown types are skipped. Type numbers:

| types | use |
|---|---|
| 0 | reserved |
| 1–127 (0x01–0x7F) | assigned in this spec (today 1–10) |
| 128–254 (0x80–0xFE) | experiments: anyone may use them, with no need to ask. Decoders skip them like any unknown type, so an experiment never breaks a player. Two experiments can pick the same number, so a player that reads one should check its data looks right and skip it if not. An experiment that proves itself gets a number below 128 here |
| 255 (0xFF) | reserved, so a later revision can add longer type numbers if 127 ever run out |

Encoders that write only types 1–127 never produce anything a player can't read or skip.

Short, overlong and repeated blocks, the same for every type:
- Each known type (today 1–10) appears at most once. A second block of the same known type is damage: reject the sequence. (Unknown types can't be checked, and are skipped every time.)
- A known block of length 0 is skipped, like an unknown one.
- A block whose data stops partway through something its type defines (a drum pattern in type 1, a voice in type 2, a soft-hit group in type 4) is damage: reject the sequence. So is a block whose length runs past the end of the payload.
- Types made of fixed small units (a byte per level in type 3, 2 bytes per group in types 6 and 10, the 2-byte mask in type 9) ignore a leftover partial unit, and any type ignores data past what it defines (type 5 and 8 read their first bytes only).

### Type 1: drum arrangement
| bytes | meaning |
|---|---|
| 1 | K, extra patterns (0–7; more is damage: reject the sequence). Patterns are numbered 0 = the main pattern, then 1–K |
| per pattern | sound mask + bitmaps, exactly like the main pattern, same P |
| rest of block | running order, one byte per run: `pattern << 5 | (run − 1)` (pattern 0–7, run 1–32) |

- The order plays one pattern per slot, each slot P steps long, and loops for the length of the sequence (like the plain pattern does).
- Each run byte can name patterns 0–7, but only patterns 0 to K exist (K being the extra-pattern count in the block's first byte). A run that names a pattern that isn't there, such as pattern 5 when K is 2, is played as pattern 0, the main pattern: that only happens if the bytes are damaged or an encoder made a mistake. An empty order means the main pattern loops.
- K = 0 is a running order of the main pattern alone. It's how drums go on longer than the voices: the order's slots set the drum pass (A A A A under a one-bar voice plays four bars of drums).
- Fallback: a player without this extension loops the main pattern. Encoders and editors keep the main groove in pattern 0 so the fallback sounds right.
- Encoders write the arrangement only when it changes what plays. They drop unused patterns, and when the voices outlast the order they shrink a repeating order to one period (A B A B → A B); `A` alone or `A A A A` under longer voices becomes a plain pattern with no extension (under shorter voices, `A A A A` stays, as K = 0).
- Cost on a 16th grid: a 1-bar fill with 3 sounds plus the order "A A A B" is 2 (block header) + 1 + 7 + 2 = 12 bytes, about 15 characters.

### Type 2: more voices
| bytes | meaning |
|---|---|
| 1 | mask: bit k = voice k + 3 is present (voices 3–10) |
| per voice | each present voice, lowest first, laid out exactly like a core voice (lowest note, instrument, 1–2 byte count, events, repeats) |

- Fallback: a player without this extension plays voices 1 and 2 and the drums. Editors keep the essentials (melody, bass) in the core voices and put harmony, pads and countermelodies in 3 and up.
- Voices are still one note at a time each; chords come from several voices, or from instruments that sound chord-like.
- Encoders write only voices that have events; an empty voice between two others is left out of the mask and comes back as an empty voice.
- Cost: 2–3 bytes of block header once, then 3–4 bytes per voice plus its events.

### Type 3: levels
One byte per part that plays below full level: `part << 4 | level`.
- part: 0–9 = voice 1–10, 15 = the drums (as a whole). 10–14 are reserved; a byte naming them, or a voice that isn't there, is ignored.
- level: 0–14, in 2 dB steps below full: gain = 10^(−2 × (15 − level) / 20), so 14 is −2 dB and 0 is −30 dB. 15 is full level and is never written (a decoder that meets it treats it as full). A part with no byte plays at full level.
- Fallback: a player without this extension plays everything at full level. Levels are for balance (a pad under a lead, quieter drums), not for silence: leave a part out instead.
- In General MIDI terms a level is channel volume: MIDI export writes CC7 = round(127 × √gain) at the start of the part's channel (CC7 is roughly a square law), and nothing for full level.
- Cost: 2 bytes of block header, then 1 per part turned down.
- Example: `03 03 1a 25 fc` is type 3, 3 bytes: voice 2 at level 10 (−10 dB), voice 3 at level 5 (−20 dB), the drums at level 12 (−6 dB).

### Type 4: soft drum hits
Which drum hits play soft. Groups, one per pattern that has soft hits, until the block ends:

| bytes | meaning |
|---|---|
| 1 | pattern: 0 = the main pattern, 1–7 = the arrangement's extra patterns, numbered as in type 1 |
| 1 | sound mask |
| per sound in the mask | ceil(P/8) bytes, bit s = the hit on step s is soft, laid out exactly like a pattern's bitmaps |

- A soft hit plays 10 dB below a full one (gain 10^(−10/20), about 0.32). A set bit only counts where the pattern has a hit; a bit on an empty step, or a group naming a pattern that isn't there, is ignored. A group cut off by the end of the block is damage: reject the sequence.
- Soft, not accented: full hits stay what they've always been, so a player without this extension plays every hit full and nothing gets louder than intended. Ghost notes, quiet hats between loud ones, and fills that build up are what it's for.
- The group may come before the type 1 block that defines its pattern: a decoder applies soft hits after reading every block.
- MIDI export writes soft hits at velocity 71 (about −10 dB under a square law) and full hits at 127.
- Cost: 2 bytes of block header, then per pattern 2 bytes plus ceil(P/8) per sound with soft hits (a 1-bar 16th-grid pattern with soft hats: 6 bytes in all).
- Example, from the test strings below: `04 06 00 06 00 10 44 44` is type 4, 6 bytes: pattern 0, sounds snare and closed hat; snare step 12 soft; hat steps 2, 6, 10 and 14 soft.

### Type 5: pickup
One byte: q, the number of grid steps before the first bar line, 1 to (steps per bar − 1). A tune that starts partway into a bar (an anacrusis: "we wish you a merry christmas" opens on the last beat of a 3/4 bar) is stored from where it starts, like any other; q only says where the bar lines fall: at q, q + one bar, and so on.
- Playback doesn't use it. Notes, drums and the sequence length are all counted from the first stored step, as without the block, so a player that skips it plays exactly the same thing. It's for editors (to draw bar lines and number bars, with the part bar as bar 0) and for MIDI export (which starts everything (bar − q) steps into the first bar, so the bars line up in other software).
- A value of 0, or a whole bar or more, means no pickup: ignore it.
- Drums are stored from the first step too. An editor that shows patterns against the bars turns them into the stored patterns by cutting each slot of the running order where the music starts: a slot becomes the end of its pattern from (bar − q) on, followed by the start of the next slot's pattern. A plain looping pattern is simply rotated, at no cost; a running order with changes can need a few more patterns (still at most 8). `SQ1.storedOf` and `SQ1.musicalOf` (and meshseq.py's `stored_of` and `musical_of`) convert both ways; players don't need them.
- Cost: 3 bytes (type, length 1, q), only when there's a pickup.
- Example, from the test strings below: `05 01 04` is type 5, 1 byte: the first bar line comes 4 steps in, so on a 16th grid in 3/4 the music starts on beat 3.

### Type 6: voice groups
Voices that make one chord part. A voice still plays one note at a time; a chord takes as many voices as it has notes, and a group says that those voices belong together: a piano part's chords, a pad, a strummed guitar. One group per 2 bytes, until the block ends:

| bytes | meaning |
|---|---|
| 2 | voice mask, low byte first: bit k = voice k + 1 (bits 0–9 for voices 1–10; bits 10–15 are reserved, written 0 and ignored) |

- A group counts only the voices it names that are there (with notes). A voice belongs to one group at most: a later group that names it again loses it. A group left with fewer than two voices is ignored.
- What it changes in playback, for a player that reads it: the mix. A group counts as one part when the voices are scaled down for how many parts there are (see the reference synth's mix), and its voices share that part: each plays at 1/√m of its level, m being the voices in the group. So a chord sits about level with a single note, and a chordal part doesn't push the rest of the mix down. MIDI export puts the group on one channel, its first voice's.
- Fallback: a player without this extension plays the voices as separate voices, which is what they are: every note is still there, a little louder.
- Encoders give every voice in a group the same instrument and level, so a player that skips the block still plays one instrument.
- Spreading a chord part over voices (what the editor and meshseq.py do; any way that keeps each voice one note at a time is valid): notes that start together are a chord, taken in time order. A chord's notes go to the voices that are free by then (their last note has ended) in pitch order, so the lines never cross: both sorted highest first (voices by their last note, ties by voice number), each note matched to a voice further down the list than the note above it took, choosing the match with the least total movement (the sum of each voice's leap, in semitones). A voice can't take a note that would stretch it past 29 semitones. A note left over (no voice free, or none that fits) starts a new voice, which costs more than any movement, so a new voice is started only when a note needs one. Among matches that move equally, a note takes the higher of two voices. (In code: a small dynamic-programming match, `spreadChords` in sq1-player.js and `spread_chords` in meshseq.py.) A note under a same-pitch note that starts later is cut short there. The first voice keeps the part's place among the voices; the others go after every other voice. Each voice's lowest note (its range) is its lowest note.
- Cost: 2 bytes of block header plus 2 per group, on top of the voices themselves (3–4 bytes each plus their notes). Ungrouping saves only the block: the voices stay.
- Example, from the test strings below: `06 02 3c 00` is type 6, 2 bytes: one group, mask `0x003c`, voices 3, 4, 5 and 6.

### Type 7: message
A line of text that travels with the song: "happy birthday · bob 🎂", who made it, what it's for. UTF-8, the whole block.
- Players that read it show it as plain text with the song (never as markup or a link), and play the song exactly the same: it changes nothing that plays. A player without this extension shows nothing.
- Decoders clean it, and encoders clean it before writing, the same way: tabs and line breaks (U+0009–000D, U+2028, U+2029) become spaces; other control characters (U+0000–001F, U+007F–009F) and the direction marks and overrides (U+061C, U+200E, U+200F, U+202A–202E, U+2066–2069) and U+FEFF are dropped, so a message can't run backwards or change how the text around it reads; runs of spaces become one; then it's trimmed (leading and trailing U+0020, U+00A0, U+1680, U+2000–200A, U+202F, U+205F and U+3000 removed) and cut to 40 characters (code points; an emoji built from several, such as a flag, counts as several). Invalid UTF-8 decodes as U+FFFD, one for each maximal invalid sequence (the WHATWG and Unicode rule, which JavaScript's TextDecoder and Python's `errors="replace"` both follow). A message that's empty after cleaning is no message.
- Cost: 2 bytes of block header plus the text's UTF-8 length (1 byte for plain letters, up to 4 for an emoji). Every byte counts against the 130-character text form, so a message is for short lines.
- Example: `07 05 68 65 6c 6c 6f` is type 7, 5 bytes: "hello".

### Type 8: swing
| bytes | meaning |
|---|---|
| 1 | w, how much: 1–100 (0 means none; above 100 counts as 100) |
| 0–1 | what swings: 1 = 16th notes; absent (or 0) = 8th notes. Other values are reserved: read them as 8ths |

The second 8th (or 16th) of each pair comes late, by w/300 of that 8th (or 16th): at 100 the pair splits 2 to 1, a triplet feel. Swing 33 is light and 50 medium.
- In grid steps, a swung 8th is u = steps per quarter ÷ 2 (a swung 16th: ÷ 4), and the late one comes sh = u × w / 300 steps late. Pairs run from the first bar line, 2u steps each, straight on through the song (in a bar that isn't a whole number of pairs, such as 7/8 with 8th swing, a pair carries across the bar line). A step at x steps into its pair plays at x × (u + sh) / u if x ≤ u, or u + sh + (x − u) × (u − sh) / u after: the second half starts late and is squeezed to fit, and any finer notes in the pair move in proportion (with 8th swing on a 16th grid, a 16th run swings too). With u = 1 (16ths on a 16th grid, 8ths on an 8th grid) that's simply: odd steps sh late.
- Where the stored steps start: with a pickup (type 5), stored step s sits s + (bar − q) steps after the first bar line, and that's what's counted.
- It moves notes and drum hits alike: an event at stored step s starts at its swung time, and a note lasts from its start's swung time to its end's. Lengths are stored as written; only timing changes.
- No effect on a triplet grid (steps per quarter a multiple of 3: the grid already swings), or where u isn't a whole number (16th swing on an 8th grid). Encoders may still store it; players ignore it there.
- Fallback: a player without this extension plays straight time.
- Cost: 3 bytes (type, length 1, w) for 8ths; 4 for 16ths.
- Examples: `08 01 32` is type 8, 1 byte: swing 50, 8ths. `08 02 32 01`: swing 50, 16ths.

### Type 9: glide
Voices that slide from note to note, the way a synth lead or bass in mono/legato mode does.

| bytes | meaning |
|---|---|
| 2 | voice mask, low byte first: bit k = voice k + 1 (bits 10–15 reserved, written 0 and ignored) |

- In a voice that glides, a note slides in from the note before it when that note ends as it starts, or later (legato), at a different pitch. It starts at the earlier note's pitch and reaches its own over 72 ms plus 8 ms per semitone of the leap (about 80 ms for a semitone, 120 ms for a fifth), at most 160 ms and at most half the note; the reference synth's slide is linear in pitch, in place of the instrument's own opening bend. Players may time their slides differently. A note after a rest starts cleanly, and so does a repeated pitch. Nothing else about the note changes: it starts on time and lasts as long.
- In a voice group (type 6), each voice glides on its own line, by the same rule: an encoder marks every voice of a group that glides.
- A block with more than 2 bytes: only the first two count. A bit for a voice that isn't there, or has no notes, is ignored.
- MIDI export: a gliding voice's channel gets portamento on (controller 65 at 127) with a short portamento time (controller 5 at 8), and its note-offs at the same moment as a note-on come after it, so the notes overlap and synths that glide on legato glide there.
- Fallback: a player without this extension plays every note cleanly.
- Cost: 4 bytes for any number of voices.
- Example, from the test vectors: `09 02 02 00` is type 9, 2 bytes: voice 2 glides.

### Type 10: fast arp
A voice group (type 6) played the way a tracker plays a chord on one channel: its notes that sound together are cycled very fast in one voice, lowest first, a step at a time, so they blur into a shimmering chord. One entry per group, 2 bytes each, until the block ends:

| bytes | meaning |
|---|---|
| 1 | a voice in the group, 0–9 for voices 1–10 (encoders write the group's lowest voice). A voice that isn't in a group, or a value above 9, makes the entry ignored |
| 1 | ms per step, 10–255; 0 means 20 (50 steps a second, a tracker's tick), and 1–9 play as 10, so a fast arp can't ask for more steps than a player can schedule |

- What plays: the group's notes are cut into stretches where the same pitches are held. A stretch starts wherever a note in the group starts (a chord struck again starts over), or a note ends and changes what's held. In each stretch, one note sounds: the lowest held pitch for the first step, then the next one up, and so on, back to the lowest after the highest, a step every ms. The steps run in real time, not on the grid, so tempo and swing move where stretches start and end but not how fast they cycle. A stretch holding one pitch is that note.
- In the reference synth a stretch is one note of the group's instrument (its first voice's) whose pitch jumps at each step, with no new attack: re-attacking 50 times a second buzzes; jumping shimmers. It plays at the group's level, as one voice (no 1/√m share: only one pitch sounds at a time). Glide (type 9) doesn't apply inside a fast arp: encoders leave the group's voices out of the glide mask, and a player ignores them there.
- A group gets one entry; a second naming the same group is ignored.
- MIDI export: each stretch is one held note on the group's channel, with pitch bend jumping to each step's offset, so a General MIDI synth steps the pitch without a new attack, as the reference synth does. The channel's bend range is set to ±24 semitones first (RPN 0: controllers 101 0, 100 0, 6 24, 38 0, then 101 127, 100 127). A stretch wider than 24 semitones is written as a note per step instead (each at least one tick). A synth that ignores the range message plays the steps as a narrow wobble.
- Fallback: a player without this extension plays the group as held chords, which is what it stores: the harmony is all there.
- Cost: 2 bytes of block header plus 2 per group (4 bytes for one).
- Example, from the test vectors: `0a 02 01 14` is type 10, 2 bytes: the group holding voice 2, a step every 20 ms.

### Order of blocks
Encoders write blocks in type order (1, 2, …, 10) and only the ones a sequence needs. Decoders must accept any order, which is why soft hits wait until the arrangement is known.

## Decoding limits (what keeps a decoder safe)
- A voice's lowest note must be 99 or lower, so its top note is a MIDI note (127 or lower). A higher value means damaged bytes: reject the sequence.
- A voice may expand to at most 65,535 events after repeats; reject anything longer. One 130-character message can expand to about 15,000 notes at most (a single note repeated with long repeats), so this only stops huge pasted payloads.
- A sequence longer than 10 minutes (its length in steps × 60 / tempo / steps per quarter, as a decoded song plays, swing aside) is refused: reject it. That bounds everything a player has to schedule: drum hits (about 350,000 at most, at the fastest tempo, finest grid and all 8 sounds), notes and running-order slots, and a fast arp's steps (60,000 a group at most, at 10 ms).
- A sequence with nothing to play (a length of 0) is refused too.
- After a core-only sequence (header bit 4 clear) the payload ends: any byte after the drums (or the voices) is damage.
- Players still need a stop control: 10 minutes looping is a long time.
- Garbled-input testing: 30,000 random, cut, flipped and padded payloads through the JS decoder and 8,000 through Python gave only clean errors or valid songs, each in under 11 ms.

## Playback rules (what every player must do)
- Pitches, note lengths, timing, tempo and drum hits play exactly as written.
- Velocity isn't stored per note. Every note plays at full velocity (127) times its voice's level (type 3); every drum hit plays full, or 10 dB down if it's soft (type 4), times the drums' level.
- Sequence length = the longest part: a voice (including its trailing rests) or one pass of the drums, whichever is longer. One pass of the drums is P steps, or with an arrangement P × slots in the running order. Looping restarts at exactly that point. A voice shorter than that goes silent until the loop restarts; drums shorter than the longest voice repeat (pattern or order), and are cut off at the end if the voice doesn't end on a boundary.
- A player that skips the arrangement uses P for the drum pass, so the sequence can be shorter for it when only the drums are long. That's the accepted cost of the fallback.
- With swing (type 8), events on late steps start late, as type 8 says; with glide (type 9), legato notes in a gliding voice slide in; with a fast arp (type 10), a group's held notes cycle in one voice. None of these changes the sequence length or any note's start step.
- Each voice is one note at a time; chords come from several voices, which type 6 can mark as one part. With type 2, voices 3–10 play alongside 1 and 2, and the longest of them counts toward the sequence length (so a player that skips type 2 may loop sooner, as with the drum arrangement).

## Instruments are requests, not promises
The instrument byte is a standard General MIDI program number. A player should honor it as well as it can, but how it sounds is the player's choice, and the same sequence is expected to sound different on different players, the way one MIDI file does on different synths. That's not a bug.

Ways to make the sound, lightest to richest (any of them can serve the playback levels above):
1. **Beeps.** Square-wave tones; the minimal level. Fits a device with only a buzzer.
2. **Small synth.** `sq1-player.js` is the reference: its own recipe for each of the 128 instruments, about 85 KB with the decoder (unminified and commented; about half that minified). Using it gives clients the same sound as the demo page.
3. **System MIDI.** Convert to a MIDI file (voice n → channel n, with voice 10 on channel 11, a voice group on its first voice's channel; drums → channel 10; velocity 127, soft hits 71; levels as CC7; swing in the timing; glide as portamento, CC65 and CC5; a fast arp as one note per chord with pitch bend steps, after setting the bend range to ±24; a time signature meta event for the bar; with a pickup, everything starts that far into the first bar) and hand it to the platform's MIDI playback.
4. **Samples.** Any GM soundfont. Watch for silent placeholder notes outside an instrument's real range in pre-rendered soundfonts, and for loudness differences between instruments.

Only the sequence's bytes travel over the mesh (as `sq1:` text or a datagram). No player needs a soundfont to be compliant.

## Reference synth (demo page and sq1-player.js)
- 128 recipes, one per GM instrument, built from: waveform or harmonic series, extra detuned/ratio oscillators, amplitude envelope, low/bandpass filter with its own envelope, vibrato, tremolo, pitch bends, breath/pick noise, FM, a percussive partial, drive, echo, and pitched noise for the effects. They're sketches of the instruments, chosen so every one sounds different from the others, not imitations.
- Attacks run from 1 ms (plucks, percussion) to 250 ms (strings, choir, some pads); releases from 20 ms to 0.9 s. A note shorter than its instrument's attack stops rising where it ends, at a level in proportion, and then releases as usual. (Without that, fast runs on slow-attack instruments pile up into distortion: scheduling the full rise past the note's end cancels its release.)
- Distinctness was checked offline: each instrument rendered at C4, compared on band spectrum and envelope; the closest pair (soprano vs tenor sax) is still clearly apart, and none are silent.
- `INSTRUMENT_LEVEL` evens out loudness: a gain per instrument, first measured on a single note, then checked with a perceptual loudness measure (K-weighting, as in LUFS) on a phrase of short and long notes, and adjusted by ear in a listening pass over all 128. 127 of 128 sit within 3 dB of the median; the sweep pad is deliberately quieter. Plucked sounds sit about 1.5 dB under the median, since they sound a little louder than they measure.
- Mix: voices at their level (scaled by √(2 / n) when n > 2 parts have notes, so a many-voice arrangement sits level with a one- or two-voice tune; a part is a voice, or a voice group (type 6) as one, whose voices each play at 1/√(its voices)), drums on their own bus at 0.5 times their level (soft hits through a further 10 dB down), master gain 1.4, then a fixed soft-clip curve (linear to 0.8 of full scale, tanh-rounded to a 0.92 ceiling, no oversampling). No compressor: compressors duck the notes after a loud hit and soften attacks.
- Headroom: before a song plays, the composer renders it silently (16 kHz, faster than real time, in slices: 3 s, then 8 s at a time, each with 2 s of lead-in for notes still ringing, so a long piece never becomes one huge render; playback starts after the first slice and glides down if a later one is louder), finds its highest sample before the curve, counts it 12% higher (the low sample rate reads peaks a little low, and drum noise differs each time), and turns the whole song down by one fixed gain so that peak sits at 0.8, where the curve starts to bend. It's never a boost: a song that already fits plays as it is. Fast runs on ringing instruments are what overload: each note keeps ringing as the next starts, so a 32nd-note vibraphone run peaks near 2.0 though a single note peaks near 0.5. Measured at 44.1 kHz with headroom, the four demos and that run spend 0% of their samples in the curve's bend (traveler 1.5% and the run 10% without it). `SQ1.fit(out, song)` does the same for players built on sq1-player.js.
- Each voice starts its oscillators at its own point in the waveform: voices 1–10 at 0, ½, ¼, ¾, ⅛, ⅝, ⅜, ⅞, 1/16 and 9/16 of a period (the oscillators start that much early, silent until the note begins). Without it, two voices playing the same note at the same moment on the same instrument are identical sample for sample and double the peak, so sharp attacks (pianos, harp) hit the soft clip and click. Any two of voices 1–4 are at least a quarter period apart.
- Quick brightness envelopes on an unresonant filter are a fade from a bright filter to the dark one, not a moving filter: Firefox updates a filter's frequency in steps every few milliseconds, and a fast sweep ticks on each step. Slow or resonant sweeps still move the filter.
- Swing and glide: notes and hits start at their swung times (type 8); a gliding note's oscillators start at the earlier note's pitch (as detune; pitched noise as playback rate) and ramp linearly to their own (72 ms + 8 ms a semitone, at most 160 ms or half the note), in place of the instrument's own opening bend; vibrato carries on as usual. A fast arp's stretch (type 10) is one note whose oscillators jump to each step's pitch (detune set at each step; pitched noise as playback rate), also in place of the bend, through its release.
- Players that loop should let a finished pass's notes finish their release (the composer keeps each pass connected for 3 s after it ends) instead of cutting them off at the loop point.
- Drums are always synthesized. Their recipes (`drumHit` in sq1-player.js) are short enough to port exactly, and meshseq.py's renderer does.

## Reference player API: sq1-player.js
Plain JavaScript, no dependencies, no DOM; works as a `<script>` (sets `window.SQ1`) or a CommonJS module. Hosted next to the composer (always the latest); apps should load a pinned release, `https://cdn.jsdelivr.net/gh/gurton-thego/meshseq@v1.0.0/site/sq1-player.js` (any release tag). `SQ1.VERSION` is its release. A full sq1 player: the core and all ten extensions.
- `SQ1.decodeText(text)` → song; `SQ1.encodeText(song)` → text; `SQ1.decodeBytes`, `SQ1.encodeSong` for raw bytes; `SQ1.textBytes(text)` → the payload of a text (canonical, checked). Decoding throws for anything the spec calls damage, a sequence over `SQ1.MAX_SECONDS` (600) included.
- `SQ1.findSequences(message)` → the sequences in a chat message, as `{start, end, text, song}`, by the chat-token rule (text form). `SQ1.unwrapDatagram(bytes)` → `{name, time, payload}` from a 0x0180 datagram's data, or null for another format; `SQ1.wrapDatagram(payload, name, time?)` builds one; `SQ1.cleanName` cleans a sender name for display.
- `SQ1.songLength(song)` → length in grid steps, by the rule above. `SQ1.barSteps(song)` → steps per bar.
- `SQ1.drumEvents(song, total)` → every drum hit in the first `total` steps as `[step, sound, soft]` (soft 1 or 0), following the running order.
- `SQ1.leadOf(song)` → for a song with a pickup, the steps of the first bar before the music starts (0 without one). `SQ1.storedOf(song)` and `SQ1.musicalOf(song)` convert between a song written against the bars (an editor's) and the stored one (type 5 above).
- `SQ1.mixOf(song)` → `{ bus, share }`: the gain for all the voices together (√(2 / parts)) and each voice's share of a voice group, by the mix rule above. `SQ1.spreadChords(notes)` spreads a chord part's notes over voices (type 6), for an encoder. A decoded song has `groups` (lists of voice indices from 0) when it has voice groups.
- `SQ1.swungStep(song, step)` → a stored step's time in steps, with swing (type 8): a note plays from `swungStep(s)` to `swungStep(s + l)`. `SQ1.swingUnit(song)` → the swung 8th or 16th in steps, 0 where swing does nothing. `SQ1.glideFroms(voice)` → for each of the voice's notes in time order, the pitch it slides in from (type 9), or null. `SQ1.heldSegments(notes)` → the stretches a fast arp cycles (type 10), as `{s, l, set}` (pitches low to high); `SQ1.playParts(song)` → the parts as they play, each fast arp group as its first voice playing one note per stretch with `arp: {ms, offs}` (the semitones above it it steps through). `SQ1.cleanMessage(text)` cleans a message by type 7's rule; `SQ1.MESSAGE_MAX` is 40.
- `SQ1.levelGain(level)` → the gain for a level (1 for none or full); `SQ1.SOFT_GAIN` the gain of a soft hit; `SQ1.FULL_LEVEL` is 15. Handy for players that schedule drums themselves.
- `SQ1.play(ctx, song, out?, when?, opts?)` starts one pass on a Web Audio context and returns its end time; call again at that time, with the same `out`, to loop without a gap. `out` defaults to `SQ1.output(ctx)`, the master gain and soft-clip curve above. Playback renders ahead: about 1.5 s before they play, notes and drum hits are rendered a second at a time in an `OfflineAudioContext`, one stem per voice and one for the drums, and played on `ctx` as finished audio through each voice's level. Synthesized live, a dense song can ask more of a phone's real-time audio thread than it has, and it hiccups; rendered ahead, the work only has to keep up on average. The first moments of a pass (with no time to render them first), any chunk this device couldn't render in time, and everything when `opts.live` is set (`SQ1.play(ctx, song, out, when, { live: true })`) or offline rendering isn't available are synthesized live. An `OfflineAudioContext` passed as `ctx` gets everything up front. Start the next pass a second or two before the current one ends, so its opening can be rendered too.
- `SQ1.fit(out, song)` (async) sets `out.trim` to the song's headroom, so its loudest moment stays below the curve; call it once per song, before `play`. `SQ1.headroom(song)` returns the gain without setting it, `SQ1.peakOf(song, sampleRate?)` the raw peak. Needs `OfflineAudioContext`; without it the gain is 1.
- `SQ1.stop(out)` stops everything playing into `out`, with a short fade, and disconnects it. `SQ1.stopAll(ctx)` stops everything on a context, including passes started without an `out` of their own.
- A decoded song has `loop: true` when the sequence asks to repeat; `SQ1.loops(song)` says whether to loop it (the bit, on a pass of at least a second). A player loops by calling `play` again at each end time until stopped, and plays it once otherwise. `SQ1.passSeconds(song)` is a pass's length.
- `SQ1.cleanText(text)` is the pasted-text cleanup above; `decodeText` applies it.
- On Android, creating the AudioContext with `{ latencyHint: "playback" }` gives the audio a larger buffer and fewer dropouts when the page is busy.
- Errors are thrown with plain messages (e.g. a cut-off text).

Song shape (shared by the composer, the player and meshseq.py):
`{spq, bpm, bar, loop?, pickup?, groups?, message?, swing?, swing16?, parts: [{base, voice, notes: [{s, l, p}], end?, level?, glide?, fast?}, … 2 to 10 voices], drums: {bars, hits: [[step…] × 8], extra: [[[step…] × 8], …], order: [pattern…], soft: [[step…] × 8], extraSoft: [[[step…] × 8], …], level?}}`
`loop` true when header bit 7 is set (absent otherwise); `pickup` is type 5's q (absent without one); `groups` lists of voice indices from 0 (type 6); `message` the cleaned text (type 7); `swing` 1–100 and `swing16` true when 16ths swing (type 8); a part's `glide` true when it glides (type 9); `fast` the ms per step on a fast arp group's first voice (type 10); each absent when not used; a decoded song counts from the first stored step, an editor's from the first bar line (see `storedOf`); `bar` 0 means 4 beats; `order` [] means the main pattern loops. `soft` and `extraSoft` mirror `hits` and `extra`: a step listed there (and in the hits) is a soft hit. `level` 0–14 where a part is turned down, absent at full level. meshseq.py uses `[s, l, p]` lists for notes.

## Editor (not part of the format)
The demo page at meshseq.mxdash.net. None of this affects the format; it's listed so the spec and the page stay in step.

**Layout.** On a desktop it's laid out like a small DAW: the transport (everything about the whole sequence) across the top, then the editor, with the tracks on the left and the timeline on the right (the notes, with the drums underneath on the same timeline), then the encoded text. Equipment (transport and editor) uses rounded-square keys, lamp toggles and line icons; the preview, encoded text and this spec keep rounded pills. Under 700 px wide it switches to the phone layout (below).

**Preview** (in the header, with a headphones icon)
- Paste an `sq1:` string, a share link or hex, then press listen (or Enter). It plays without touching the editor; "open in editor" loads it (undo brings back what was there). Its own loop checkbox repeats it with no gap. "Clear" empties the box and its message (and stops it if it's playing). On a desktop, loop, open in editor and clear appear once something is pasted; on a phone it's one row, with those behind a chevron.
- A share link opens with its sequence in the preview, floating over the dimmed editor, one tap from playing (browsers only allow sound after a tap). Open in editor, × or Esc puts it back in the header; "or start a blank project" sets it aside and empties the editor. The editor always starts empty after a link; whatever was in it is one undo away, and stays saved until the empty editor is used.

**Transport** (one row on a laptop-width screen)
- Play (space) with the position, from the cursor; tempo, grid (8ths, 8th triplets, 16ths, 16th triplets, 32nds, 32nd triplets) and time signature (the choices that fit the grid: 2/4 to 7/4, 3/8 to 15/8, 5/16 to 15/16; 3/4 and 6/8 share one entry). Bar lines, beat shading, the bar range and the drums follow the time signature. Changing it keeps each bar's drum hits in place (hits past the end of a shorter bar are dropped); notes don't move. Changing the grid keeps the number of beats in a bar.
- Metronome (a lamp; a tick per beat, higher on each bar's first beat) and loop with a bar range (repeats just those bars).
- Swing (type 8), beside tempo, grid and time: a field showing "off" or the amount (with "16ths" under it when 16ths swing). It opens a panel under it with a slider from straight to triplet, showing just its percentage at a fixed width, with stops at light (33), medium (50) and triplet (100), and what swings: 8ths (the default) or 16ths. Where it can't act (a triplet grid, or 16ths on an 8th grid) it's greyed out with a note saying why. A drag is one undo step. The panel closes on a click elsewhere or esc; on a phone it sits open in the song tab.
- The recipient button (an envelope with a small figure) opens a card under it, like swing's, with what travels for whoever receives it: the message field on top, loop for recipient under it, the same width, and what each adds in bytes when it adds any. It closes on a click elsewhere or esc. Closed, what's set shows as small badges on the button's corner (a speech bubble for a message, ↻ for the loop), with the words in their tooltips, so they never widen the transport. On a phone the card is part of the song tab.
  - Loop for recipient: sets the loop bit (greyed out, and not written, while the sequence is under a second long). It doesn't change the editor's own playback; the preview ticks its loop checkbox when a sequence has the bit.
  - Message (type 7), its placeholder "message: 40 characters max": a line of up to 40 characters, emoji included, cleaned as it's typed in by type 7's rule. It shows, as plain text, in the preview when the sequence plays there and on a shared link's card.
- The character count: how much of one message the sequence uses, with a fill bar; red when over, and nothing is ever cut off. The limit (default 130) is editable. A small two-way switch to its right (one line: characters left; a list: the feed) turns on the change feed, and on a phone a tap on the count does: the number becomes + or − against the limit (−15 is 15 under), and beside it the last edits each show what they changed in characters and what they were ("+4 swing 50%", "−5 v1 −2 notes", "+3 v2 glide on"; actions with a name are named: "imported ending", "import: grid 1/16", "demo: traveler", "clear all", "rhythm: shuffle", "undo"), red for more and green for fewer, fading after a few seconds. Edits close together, a drag or a typed message, make one line. On a phone the bottom bar shows the signed number, and each change pops up above it briefly. The editor remembers which you chose; with the feed on, the cost notes in the settings are hidden. Compositions can run to 4096 grid steps (256 bars of 4/4 on a 16th grid), far past one message.
- Demo menu (traveler, special effect, ringtone, party line, tiptoe; traveler loads on a first visit), as wide as the name showing; it shows a demo only while the song is exactly that demo. Import .mid (an open-folder icon) and clear all (a page with ✕), which wipes every voice, the drums, tempo and meter (and an imported file's track pickers and report), asks "clear all?" unless the editor holds an untouched demo, and undo restores it.

**Tracks** (left of the timeline)
- A row per voice: its dot (lit while it sounds), solo, mute, ⋯, ✕ (remove; voices 2–10; later voices move up a number) and instrument. With two or more voices, a dashed line under voice 1 says "buzzers play only this voice": a buzzer-only player (one tone at a time) plays voice 1 alone, so the melody belongs there. On a desktop the rows scroll inside the tracks column, which is as tall as the timeline beside it, so the drums row stays put. Click a row to edit that voice. ⋯ opens the row's settings: level, glide (type 9; when it's on, what it adds: 4 bytes for any number of voices) and arp (below), and for the row being edited transpose (−12 −1 +1 +12, the whole voice), move (▲ ▼ and "to voice 1": the voice takes everything with it to its new number, and that number's colour; mute and solo are cleared), chords and clear. The editor remembers whether it's open. A folded row shows what isn't at its default as chips (−6 dB, glide, arp up 1/16). "+ voice" adds voices 3–10, each with its own colour and starting instrument. A one-voice sequence opens with voice 1 alone.
- Chords: a voice's "chords…" menu lets it hold chords (notes on top of each other), or groups another voice into it (one lane, with this voice's instrument and level). A chord lane shows as one row with a doubled dot and edits like any voice on the piano roll; it's stored as a voice group (type 6), as many voices as notes sound at once, so it can't take a note that would need an 11th voice. Its row offers ungroup (back to separate voices, one per line, saving the group's 4 bytes) and split off (one line out into a voice of its own). The phone's keyboard view can't show overlapping notes, so it sends a chord lane to the piano roll.
- Arp: an editor feature, not part of the format. A voice or chord lane set to arpeggiate keeps what's held in it for editing, and what's stored is those notes played one at a time, as one plain voice, so every player plays the run exactly (a chord lane with an arp takes one voice, not one per note). Patterns: up, down and up·down (without repeating the ends), with a rate from the grid's note values (1/4 to 1/32T, those the grid can play; a grid change that drops the rate plays the nearest) and a span of 1–3 octaves. The pattern starts over wherever a note starts or the held notes change, and each note lasts until the next, so a voice that glides slides along the run. Notes beyond one voice's 29 semitones move down by octaves (the settings say how many). The piano roll draws the run over the held notes, dimmed. The arp's settings stay with the song in the editor (undo, saves); a shared link, a decoded string or an export carries the run as notes. The settings show what it adds in characters over the held notes, when it adds any; often it saves some. Chip, on a chord lane, is the format's fast arp instead (type 10): the lane stays a voice group, cycled very fast in one voice, with a speed of 10 to 120 ms a step (20 by default); it adds 4 bytes, and a player without it plays the chords held.
- The drums row: solo, mute, ⋯ (level), a line saying how the drums are stored (how many patterns, how long, how many slots), and clear drums.
- Solo and mute only change what you hear. Level (full to −30 dB in 2 dB steps) is saved in the sequence (type 3), goes through undo and changes the playing sound straight away.

**Tool bar** (above the timeline)
- drums | keys: what's under the notes (see the keys drawer). Show all notes: the other voices faded behind the one being edited, for lining up chords across voices; notes outside its range show as ticks on the top or bottom edge.
- The selection: a scope switch naming the track a selection is in, in its colour ("voice 1", or "drums" for a drum selection), or "all tracks"; copy, cut, paste, delete (icons), duplicate, ◀ ▶ ▲ ▼; undo and redo; the cursor or selection.

**Overview**
- A strip above the bar strip shows the whole song at once: a thin row per voice in its colour and one for the drums, the selection, and a box around what's in view (the play head runs along it too). Click to jump there, or drag the box to move along; on a phone it sits above the drums too.

**Piano roll**
- Shows the voice being edited, with a numbered bar strip above. It scrolls up and down on its own; left and right are shared with the drums underneath.
- Click an empty spot to add a note one grid step long (drag to make it longer); right-click adds one as long as the last note drawn, resized or entered from the keyboard view or keys drawer. Drag to move or resize, click to delete. A note inside a selection of several takes the others along: dragging it moves them all by the same steps and semitones (the selection moves with them), dragging its end changes every length by the same amount (none below one step), and either stops where any note would cross the start marker, leave the song or stretch the voice past 29 semitones. On touchscreens a tap adds one grid step and a long press (about half a second, without moving) adds the last length.
- Pitch: a voice's notes must fit in 29 semitones, and the editor keeps to that by itself. An empty voice shows the whole keyboard (C0–G9); as notes go in, the rows narrow to the pitches still possible, down to exactly 29. The stored lowest note follows the notes, moving only as far as it must, so existing sequences encode as before. Transpose and ▲ ▼ grey out where a move would stretch a voice past 29 semitones.
- Start marker: ▼ on the bar strip. Dragging it into the first bar sets a pickup (type 5): the part of that bar before it is shaded, can't hold notes, and is numbered bar 0, with the first full bar as bar 1. The marker stops at the first note (notes never move), and moves back if a note is put before it some other way. Playback starts at the marker. Both markers grab only from the top of the bar strip, where the ▼ is drawn, so the rest of the strip selects from the very first step; clicking a marker without dragging sets the cursor there. When the last bar plus the pickup don't make whole bars, the status line says how many steps to end early for an even loop.
- End marker: a second ▼ on the bar strip, where the sequence ends and a loop starts over. It can't go before the end of what's written; dragged later, it adds silence at the end, stored as a trailing rest in voice 1 and silent drum slots (the drums end on a whole slot, so a drum song's end reaches the next one). Handy for an even loop.
- Selection: drag across the bar strip. It holds the notes that start inside it (a note held over from before stays put), in the voice being edited, or every voice and the drums with "all tracks". Copy, cut, paste, delete, ◀ ▶ (a grid step, or a bar with shift; moved notes trim what they land on, and the selection moves with them), ▲ ▼ and duplicate act on it. Paste replaces what's in the pasted stretch from the cursor (a note held into it is cut short there) and moves the cursor past it; duplicate (ctrl+d or cmd+d) copies the selection over the stretch right after it, replacing what was there (nothing later moves), and selects the copy.
- Keys: arrows move the cursor (ctrl or cmd for a whole bar), shift extends the selection, alt + arrows move the selected notes (alt+shift: a bar or an octave), home and end, ctrl+c/x/v, delete or backspace, ctrl+a, esc, ctrl+z/y. A drop-down picked with the mouse or a tap lets go of focus, so space plays again.

**Keys drawer** (desktop: drums | keys, or k)
- Swaps the drums under the notes for a keyboard that enters notes at the cursor for the voice being edited: a key writes a note of the chosen length and moves the cursor past it, rest moves on without one, backspace takes back the note before the cursor (or deletes a selection). Changing the length right after a note changes that note too. The computer keyboard plays it: a w s e d f t g y h u j for the keys, r rest, [ ] length, z x octave.
- It opens on the octave of the voice's last note (an empty voice: its home register); the roll scrolls to keep each new note in view.

**Drums** (under the notes, on the same timeline)
- Written as they play: click a cell for a full hit, again for a soft one (drawn fainter; type 4), again to clear; drag to paint. Click a drum name to hear it. Nothing repeats unless it's written or duplicated, and the drums play only where they're written.
- The editor works out the stored form itself after every edit: it cuts the drums into equal slots of 1 to 4 bars, one pattern per different slot, the slots in order, with silent slots wherever there's nothing for as long as the voices go on; of the cuts that don't lengthen the sequence and need at most 8 patterns, the shortest text wins; if none keeps the length, the one that adds the least silence (up to the end of its last slot) does. An edit that would need more than 8 patterns at every cut is refused, with a message. A sequence read in (a link, a demo, a file, an older save) has its drums written out the way they play, then cut the same way, so it plays the same and is often shorter.
- Rhythms: a menu on the drums track of ready-made beats, like an old home organ's rhythm buttons, each two bars with a one-bar fill that can stand in every 4 or 8 bars. A rhythm fills the whole song, or the drums' selection; a song with no notes yet takes the rhythm's time and grid, and rhythms that don't fit a song with notes are greyed out with the reason. The shuffle, swing, slow rock and jazz waltz are written on the 16th grid with 8th swing at 100 (exactly their triplet timing), so they fit straight songs too; choosing one swings the song, notes included. The menu groups the rhythms by time and feel (straight, swing, triplet feel), A to Z within each group. Undo brings back what was there.
- The strip above the drums shows the result, a letter per slot (a repeat dimmed), and is the drums' own selection strip: drag across it to select a stretch of the drums for copy, cut, paste, delete, duplicate and ◀ ▶, or double-click (double-tap) a lettered block to select that slot. While playing, the playing slot is outlined and the playhead runs from the letters down through the drum rows.

**Playback**
- Space or play starts from the cursor (the selection's start). Drums follow the song's own timeline. Loop with a bar range repeats just those bars.
- Headroom: the song is measured before it plays (see the reference synth) and turned down just enough that it doesn't distort. The measurement runs in the background a moment after an edit, when a demo loads and when a link or pasted text arrives, so play is normally instant; otherwise play waits for it (a fraction of a second). An edit made while playing glides to the new level.
- Playback renders ahead, like the reference player: a second at a time, about 1.5 s before it plays, one stem per voice and one for the drums, so mute, solo and levels still act at once. The metronome and the mixer lights stay live. On Android the page also asks for a larger audio buffer.
- On iPhone, an audio context left idle while the page was hidden is replaced at the next play: iOS can hand one back that runs without sound.

**Phone layout** (under 700 px)
- A bar pinned to the bottom: play, the position, characters left, and a copy key (the sequence text onto the clipboard, ready to paste into a meshcore app; if the clipboard isn't available it shows the text selected). Under it, four tabs:
  - notes: a row of voice chips (one tap switches voice; + adds one), then the keyboard view or the piano roll, with this view's help.
  - drums: the drum timeline with its letters strip and selection tools (drums only), rows tall enough to tap.
  - tracks: the track rows, with larger keys.
  - song (a globe): the transport settings as full-width rows, light / dark, demos, import, clear all, then the encoded text and this spec.
- The preview is a single dashed row at the top (the full version still floats over everything after a link). Where the timeline is scrolled to is kept across tabs.

**Keyboard view** (the phone's notes tab)
- Keys first, then octave, lengths and the edit keys, then the voice as a list of notes and rests in a Nokia-composer-style notation: length number, then pitch in scientific notation (`8G1` is an eighth-note G1, `4.` dotted, `-` a rest, `10st·` a length in grid steps). A key adds a note after the selected one.
- Ranges: shift (or the select button) picks several; copy, cut, paste, delete, shorter and longer act on the whole range. The copy is shared with the piano roll.

**Output**
- The encoded sequence panel is outlined in the accent colour: the `sq1:` text, which is what gets copied however the song will travel, and under it one line saying where it can go: green "fits a text message: sends from any meshcore app", amber "too long for a text message: apps that play sq1 can still send it (as a datagram)", or red: too long for either, over 10 minutes (which players refuse), or empty. Copy (the main action), copy link (`#sq1.` + base64url), decode (paste a string to load it), export .mid (what it plays; inside claude.ai it comes as a .zip), export .wav (the sound, rendered offline with the same synth, mix, headroom and curve as playback: a sequence with loop for recipient set plays twice through, then one beat into the third pass a 3-second fade, 40 dB down then to silence; one without plays once, and its last notes ring out, cut where they fall below −80 dB; mono, 16-bit, 44.1 kHz). A folded "for developers" section shows the sequence's bytes as hex (what follows the datagram's name, format byte and time) and how many fit with a given sender name (any name, to see how its length changes the room; 12 characters assumed when it's empty).
- MIDI import: see below. After import the drums are cut again like any other.

## MIDI → sq1 (lossy, done by the encoder)
1. One voice per track, up to 10: voice 1 is the busiest track in the upper half by middle pitch, voice 2 the lowest track (the bass), then the rest in file order. Each voice takes its track's first program change, if any. Any voice can be repointed to another track, to "all tracks except drums", or to none. The composer does this by default; meshseq.py does with `--split` (its default stays voice 1 = everything except drums, voice 2 = none, which keeps strings short). Drums come from channel 10.
2. Starts and ends snap to the grid (halves round up). The composer tries each grid (1/8, 1/8 triplets, 1/16, 1/16 triplets, 1/32, 1/32 triplets) with the same picks and starts on the coarsest that keeps everything in place (preferring grids on which the whole piece fits in the composer's 4096 steps; a longer piece is cut at the last whole bar that fits): no two notes or hits merged by landing on one step, and none moved by more than a 32nd of a beat (played-in timing stays well inside that). Its grid menu lists, for each, what would merge or shift and how many characters it comes to; the editor's grid follows the choice. meshseq.py does the same with `--grid auto` (its default) and prints what coarser grids would merge or shift; a number forces a grid. For the same file and picks both choose the same grid.
3. Skyline per voice: highest note at each onset; a lower note starting under a sustained higher note is dropped. A voice set to bottom note does the opposite (lowest at each onset; a higher note starting under a sustained lower one is dropped), for a bass line taken from chords; it's the lowest note sounding, not the chord's root, so inversions keep their bass. A voice set to chords instead keeps every note (two at one pitch and step are one, the longer, at the louder velocity) and becomes a voice group (type 6), spread over voices by the rule there; if the chord voices would need more than 10 voices in all, the last one falls back to its top note, and so on. The composer has a "top note / bottom note / chords" choice beside each voice (top note by default); meshseq.py takes `--bottom` and `--chords` with the voice numbers. For the same file and picks both give the same bytes.
4. Gaps shorter than 2 steps join the previous note.
5. The first time signature (meta FF 58) sets the bar when nn × 4 × grid / 2^dd is a whole number from 1 to 255; otherwise bars are 4 beats. Leading silence shared by all parts is removed in whole bars, so the music stays on the beat. If the music then starts partway into the first bar, that's a pickup (type 5), unless a busy drum running order would need more than 8 patterns with it; then the silence stays as rests.
6. Each voice gets the 29-semitone range covering most of its notes; outliers move by octaves.
7. Drum hits map to the kit and the song is cut into windows of P steps (1–4 bars).
   - One pattern: the most common non-empty window loops.
   - Arrangement (up to 8 patterns): the most common non-empty window is pattern A, then the next most common windows (empty ones included, for breaks) up to 8 in all; ties go to the window heard first. Each window plays the nearest pattern (fewest hits different; ties to the lower letter).
   - The composer imports an arrangement by default; meshseq.py does with `--patterns 8` (default 1, which keeps strings short).
   - Then both write the drums out the way they play and cut them again, as the composer's drums are (see Editor, Drums): the patterns and running order that give the shortest text, playing exactly the same. With the same picks and settings the composer and meshseq.py give the same bytes. When meshseq.py cuts bars to fit the limit, it cuts the drums as written and re-cuts them the same way.
8. Velocity becomes soft hits and levels, the same way in the composer and meshseq.py:
   - Drums: a hit (the loudest, where two land on one step) under 0.6 × the file's loudest drum velocity comes in soft.
   - Levels: each voice's average velocity, and the drums' average over their full hits (soft hits are already quieter), against the loudest of those averages: level = 15 + round(20 × log10(average / loudest)), from 0 to 15 (velocity read as a square law, as in the export). A file with even velocities gets no levels.
   - Controllers (channel volume included) and pitch bend are dropped, as are program, tempo and time signature changes after the first.
9. meshseq.py cuts whole bars from the end if the text is over the limit (`--no-truncate` keeps everything); a running order is cut with it.

## Test strings
`test-vectors.json` has all of these and more (32nd grids, ties and trailing rests, long repeats, the demos, and strings a decoder must reject), with every expected note and drum hit, in a form a test can check automatically. `tests/check_vectors.py` and `tests/check-vectors.js` check the two reference decoders against it. Conventions a checker needs: a voice is listed when it has notes or a trailing rest (a voice with neither is left out); a field is left out when it's empty or at its default (`ends_at`, `level`, `swung_starts` for a voice without notes, `glide` and `glides_from` for a voice that doesn't glide or has no notes); `patterns` lists the patterns the running order plays (the hits are the same either way); and `swung_starts` are decimals, so compare them within 1e-9, not digit for digit. The short list:

Each decodes as described in the composer, sq1-player.js and meshseq.py. "steps" is the sequence length in grid steps; "hits" counts every drum hit over that length. A `|` in a string is written `\|` in the table (markdown would split the cell there); the string itself has a plain `|`.

| case | text | expect |
|---|---|---|
| core, 4/4, two voices + drums | `sq1:*t8"zcpZQh1X81[S.J_o,xURd)c@c#YqemzKyC;ClB;7?B` | 37 bytes, 16 steps/bar, 64 steps, 24 + 16 notes, 48 hits |
| core, 7/8 (bar byte 14) | `sq1:MoRuVqxj00tc8jXj[CIAnBB8A` | 20 bytes, 14 steps/bar, 150 bpm, 28 steps, 6 notes, 22 hits |
| 3/4 with an arrangement | `` sq1:*t0C`qb*xtZ.wn#2}JOKK2bcQAXL7F:CCt`AY4CAEARA)A"ClBI `` | 42 bytes, 12 steps/bar, 204 steps, 48 notes, 60 hits, order AAABAAABAAABAAABC (C is silent) |
| drums only, empty main pattern | `sq1:*t,B$A.F{W$AB8UqEA;vIA|L$A` | 21 bytes, 64 steps, 35 hits, order BBBC. Without the extension: no drums, nothing plays |
| unknown extension block | `sq1:Mo2vVqxj00tc8jXj[CIAnBB8U<$AqIA` | the 7/8 case plus a type 99 block (3 bytes): must play exactly like the 7/8 case |
| more voices (type 2) | `sq1:*t#BM5|9v*us_MfTfZa"sBTq(a{A,A` | 24 bytes, 16 steps, voices 1–4 with 3, 1, 1, 1 notes (instruments 81, 38, 4, 89). Without the extension: voices 1 and 2 only |
| loop flag (header bit 7) | `sq1:Moo5Vqxj00tc8jXj[CIAnBB8A` | the 7/8 case with header byte 2 = `8d`: plays the same and should repeat until stopped. Without the bit: plays once |
| levels (type 3) | `sq1:*tECM5C!v*hQys]K9L3jr@^QRtuWTX:C,>j"wQtW|~KC$ces` | 39 bytes, 64 steps, voices 1–3 with 16, 8, 2 notes; voice 2 at level 10, voice 3 at 5, drums at 12. Without the extension: all at full level |
| soft hits (type 4) | `sq1:*t?BM5R/T5oBEA<vAe$(AADA>WAM` | 23 bytes, 16 steps, 2 notes, 12 hits of which 5 soft (hat steps 2, 6, 10, 14 and snare step 12). Without the extension: all full |
| pickup (type 5) | `sq1:*t0CVqm0*x+B;OMUmfbaYL5FRtnBQA` | 24 bytes, 3/4, 28 steps, 9 notes, 7 hits; pickup 4 (the first bar line 4 steps in). Plays the same without the extension |
| types 1 and 5 | `sq1:*t?BM5"Q0$u0O95FAwAYGOnn:CAAAGBtWX}4AAAYgAQAJt(F$A` | 41 bytes, 64 steps, 5 notes, 24 hits, pickup 4, stored order AABC (an AAAB order written against the bars, cut at the pickup) |
| types 1, 3 and 4 | `sq1:*t?BM5s_^~B"uLi"AeH"RtmBY4AeE"jL}}bLJt,7AA` | 34 bytes, 64 steps, order AAAB, B's snare roll starting soft (4 soft hits of 39), drums at level 13 |
| voice groups (type 6) | `` sq1:*tECM5V/b,RT])pB$PNgvC7F:C]C\|?0XbL7XUJaAk"0Ec7NB~CT/KyN^`hqCU7a"rPmiL1mBdBA `` | 61 bytes, 32 steps, voices 1–6 with 4, 4, 4, 4, 3, 2 notes; voices 3–6 are one group (an electric piano at level 12). Without the extension: six separate voices |
| message (type 7) | `` sq1:Mo2vVqxj00tc8jXj[CIAnBB85tT/MC,$9tzPVo,Xefh`\|LcgAwkbjL=~x5g `` | 48 bytes: the 7/8 case with the message "happy birthday · bob 🎂" (25 bytes of UTF-8). Without the extension: the same, no message |
| swing (type 8) | `sq1:*tECM5TtQ&)APDm<rP^)>C2BQ@yA{Bo@%ACt_)B":F.I` | 36 bytes, 16 steps, 12 notes, 20 hits, swing 50 on 8ths: each off-beat 8th a third of a step late, the 16ths between a sixth. Without the extension: straight |
| glide (type 9) | `sq1:*t#BM5~9v*hQ])uC@Zheqi%z5B;CAA` | 24 bytes, 16 steps, 4 + 6 notes; voice 2 glides into its notes at steps 4, 6 and 14 (step 10 follows a rest, step 12 repeats a pitch). Without the extension: every note starts cleanly |
| fast arp (type 10) | `sq1:*t#BM5X/?*YhdzTc*TsaYJu_itcEuC?B=O,+<VPB{t!#)@^K#FVBDH9FvD` | 47 bytes, 64 steps; voices 2–4 are one group cycled a step every 20 ms through each stretch of held notes, lowest first (C E G, A C E twice, F A C, then F A, then G B D). Without the extension: the chords held |

Byte by byte, the arrangement case: `44 50 1d 0c` header (revision 4, 16th grid, 120 bpm, voice 1 + drums + bar byte + extensions, 1-bar patterns; bar 12 steps), `3d 51 0c` + 12 event bytes (voice 1), `05 01 00 10 01` (main pattern: kick, closed hat), then the extension `01 10` (type 1, 16 bytes): `02` (two extra patterns), `60 15 00 40 05` (B: low and high block), `00` (C: silent), order `02 20 02 20 02 20 02 20 40` (A×3 B, four times, then C).
