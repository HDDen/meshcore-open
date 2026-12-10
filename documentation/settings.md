# Settings

## How to Access

- From the Device Screen: tap the tune/sliders icon in the app bar
- From Contacts or Channels: overflow menu (three-dot) → Settings

Node changes require a connected device. Local app-settings backup and restore
are also available from the scanner menu.

After **Check for updates**, a node information card opens [Luchik](https://luchik.mcoadvanced.ru?from=mcoapp) in the external browser. Its text and link are bundled with the app; displaying the card does not load remote advertising configuration. Purchases through the partner link support development. **Don’t show again** below the disclosure hides the card immediately after saving the `settingsLuchikHide` preference, including on subsequent launches. The same card also appears on **Support development**, after the upstream donation link; there it always remains visible and has no dismissal action, regardless of this preference.

## MCOa defaults

Defaults apply to new or absent settings. Explicitly saved values are retained;
there is no settings migration.

| Setting | Default |
| --- | --- |
| Show seconds | On |
| Advertisement notifications | Off |
| Reset path after five failed attempts | On |
| Jump to oldest unread | On |
| Hide channel mute switch | On |
| Hide radio statistics in the header | On |
| Show message region | On |
| Sort channels by unread messages | On |
| Show compression ratio | On |
| Monochrome sender names | Off |
| Render incoming quotes as mentions | On |
| No-retransmission warning interval | 12 seconds |
| Sending delay for cancellation | 5 seconds |
| Quick-actions header display | Noise level |
| Quick-actions header refresh interval | 10 seconds |
| Keep legacy room/contact sorting | Off |

## Settings Screen Layout

The settings screen is a scrollable list of cards:

1. [Device Info](#device-info)
2. [Node Settings](#node-settings)
3. [Location](#location)
4. Message filter, then [App Settings](#app-settings) (link to sub-screen)
5. [Actions](#actions)
6. [Export](#export): [backup and restore](backup-and-restore.md), [GPX](#экспорт-gpx)
7. [Debug](#debug)
8. [About](#about)

---

## Device Info

A collapsible card showing read-only device information. **Collapsed by default** — tap the header to expand with an animated chevron indicator:

| Field | Description |
|---|---|
| Name | Connected device's display name |
| ID | Device identifier |
| Status | Connected / Disconnected |
| Battery | Percentage or voltage (tap to toggle) |
| Node Name | The node's mesh identity name |
| Public Key | First 16 hex characters + "..." |
| Contacts Count | Number of known contacts |
| Channel Count | Number of configured channels |

Battery shows an alert icon and orange text when at 15% or below. The toggle only works when millivolt data is available from the firmware.

---

## Node Settings

These settings are sent directly to the connected device firmware.

### Node Name
- Opens a dialog with a text field (max 31 characters)
- Sends the new name to the device
- Confirmed via snackbar

### Radio Settings
Opens a dialog pre-populated with the device's current radio settings. Contains:
- **Preset dropdown**: Regional presets — selecting a preset immediately fills all fields below. Includes presets for Australia, Australia (Narrow), Australia (Mid), Australia SA WA QLD, Czech Republic, EU 433MHz, EU/UK (Long Range), EU/UK (Medium Range), EU/UK (Narrow), New Zealand, New Zealand (Narrow), Portugal 433, Portugal 869, numerous Russia city presets, Switzerland, USA Arizona, USA/Canada, and Vietnam
- **Frequency** (MHz): Free text, validated 150–2500 MHz
- **Bandwidth**: Dropdown (7.8 / 10.4 / 15.6 / 20.8 / 31.25 / 41.7 / 62.5 / 125 / 250 / 500 kHz)
- **Spreading Factor**: SF5–SF12
- **Coding Rate**: 4/5, 4/6, 4/7, 4/8
- **TX Power** (dBm): Validated from −9 to the device maximum (22 dBm fallback when unavailable)
- **Client Repeat** toggle: Shown when the radio reports its current Client Repeat setting. The frequency must be within
  a repeat range reported by the firmware. If no ranges are reported, the fallback is
  433.000, 869.495 or 918.000 MHz. Save is blocked if repeat is enabled outside the
  allowed ranges or fallback frequencies.

### Regions

Open region management to add/fetch names and select a default flood scope. Channel chat can override it; clearing an override inherits the default. See [Regions](regions.md), including message labels and temporary reply-region choices.

### Radio stats
Opens the radio statistics screen for the paired radio: noise floor, last RSSI, last SNR, and total TX/RX airtime. Only enabled when connected to a device that supports companion radio stats (firmware code 8+). See the [radio-statistics guide](radio-statistics.md).

---

## Location

### Location
Opens a dialog pre-populated with the device's current coordinates (if known):
- Latitude and longitude fields (decimal, 6 decimal places). If only one field is provided, the other uses the device's current value
- If GPS-capable hardware (detected via `gps` custom variable):
  - GPS Update Interval (seconds, 60–86399, default 900 = 15 minutes). Validated and sent separately before lat/lon
  - Enable GPS toggle (takes effect immediately, not deferred to Save)
- Validation: lat ±90, lon ±180

### Contact Settings
Contact Settings opens a dialog titled Contacts Settings, containing:
- Auto-add Chat Users
- Auto-add Repeaters
- Auto-add Room Servers
- Auto-add Sensors
- Overwrite Oldest (when contact list is full)
- **Multi-Ack**: delivery confirmations, immediately after Overwrite Oldest

Multi-Ack takes effect on Save; Cancel leaves it unchanged. Its firmware command
also contains privacy settings, so the app preserves their current values when
saving Multi-Ack. An unchanged setting is not rewritten, including firmware mode 2.

### Privacy
Opens a dialog with controls for how the node shares telemetry and location data:
- **Advert Location**: Toggle whether the node broadcasts its location in advertisements
Privacy saves preserve the current Multi-Ack value configured in Contact Settings.
- **Telemetry Base Mode**: Deny All / Allow by Contact / Allow All
- **Telemetry Location Mode**: Deny All / Allow by Contact / Allow All
- **Telemetry Environment Mode**: Deny All / Allow by Contact / Allow All

Settings take effect when saved. A snackbar confirms the update.

---

## App Settings

When the filter service is available, the main settings screen places **Message
filter** immediately before the **App Settings** navigation card, within the App
Settings section.
Use it to enable filtering and configure spam rules; see [Message filter](message-filter.md).

A dedicated sub-screen for app-level preferences (nothing here is sent to the device). All settings persist locally via SharedPreferences.

Language, map time-filter and unit choices remain scrollable on short screens
and with large text; their labels are shown in full. The language list shrinks
to the available height while its heading and Close button stay visible.
The Stadia map API-key dialog also scrolls when the keyboard is open. Saving
its unchanged masked value keeps the stored key; Cancel discards edits.

### Appearance
- **Theme** selects System, Light or Dark. With a custom theme active, choosing one of these modes returns to the standard palette.
- **Themes** opens the theme library. Choose a preset or create a theme with your own colors, icons and optional chat background. The **MeshCore** entry returns to the saved System, Light or Dark mode. [Themes](themes.md)
- The theme menu can copy or paste a share code and import or export `.jsonl` files. Themes and photos are stored locally. A photo is included when you share the theme that uses it.
- **Holidays** includes four themes you can select manually. Automatic switching is optional. It uses the nearest holiday from 17 days before through the holiday itself, then restores your chosen theme when no holiday is active. A manual selection during a holiday skips that occurrence.
- **Holiday message animations** is a separate option for short effects when a fresh greeting appears in a visible chat. Both holiday switches start off. Effects respect reduced motion and the profiles that disable status animations.
- Status-chip labels use the theme's normal text color. Status marks and avatar icons/initials retain their accent hue, adjusted for contrast against the standard tinted card background (target 3:1 for marks, 4.5:1 for text). Tint, border and type icons remain unchanged. Color correction uses a bounded cache; it adds no status animation or network request
- **Language**: System default or one of 18 languages (English, French, Spanish, German, Polish, Slovenian, Portuguese, Italian, Chinese, Swedish, Dutch, Slovak, Bulgarian, Russian, Ukrainian, Hungarian, Japanese, Korean)

### Notifications
- **Master enable/disable**: Requests OS permission when enabling
- **Message notifications**: New direct message alerts
- **Channel message notifications**: New channel message alerts
- **Advertisement notifications**: New node discovery alerts

Individual channels can be muted from the channel chat bell icon, the channel list, or the channel notification. Replying from notifications, watches, and Android Auto is described in [Notifications](notifications.md).

### Messaging

Дополнительные идентичности и предложение сохранить ключ ноды описаны в
[руководстве ключей и отправителей](additional-identities.md): пароль/разблокировка,
выбор отправителя, отдельная и общая история, room-чаты и ограничения отправки.

- **Подавлять фантомные каналы** в настройках мода включено по умолчанию. Сообщения из слотов, которые нода подтвердила как безымянные и с нулевым ключом, не попадают в чат, уведомления и историю. Если сведения о слоте ещё не получены, приложение запрашивает их у ноды. Слот с заданным именем считается обычным каналом, даже если его ключ состоит из нулей.
- **Адаптивный TX Power** выключен по умолчанию и доступен при включённых повторах в каналах по минимальному числу хопов. Задайте мощность от 2 до 22 dBm и число последних повторов, для которых её нужно повысить. Мощность ограничена возможностями ноды. Например, при трёх повторах и значении 2 повышение запрашивается перед вторым и третьим повторами.
- **Повторять для личных flood-сообщений** задаёт от 0 до 5 дополнительных попыток после первого автоматического Flood, если попытки Direct остались без ACK. По умолчанию дополнительных попыток 0. У каждой дополнительной попытки свой номер, время сообщения сохраняется. Для длинного текста действует предел номера попытки, заданный прошивкой.
- **Использовать для личных сообщений** включает повышение мощности для Direct и Flood. При автоматическом переключении маршрутов после таймаута ACK приложение один раз повторяет тот же пакет с повышенной мощностью, если не услышало, что первый репитер его передал. Номер попытки сохраняется. При выключенном переключении или вручную закреплённом маршруте ползунок «Увеличивать для последних N попыток Flood» также задаёт, сколько последних обычных повторов по маршруту можно усилить. Повтор усиливается, если эхо предыдущей попытки по этому маршруту не услышано к таймауту ACK. Для Direct без репитеров усиление по эху не применяется.
- Для автоматического Flood ползунок выбирает последние N из дополнительных попыток. Первый автоматический Flood идёт с обычной мощностью. В принудительном Flood усиливаются последние N попыток из обычного лимита. Если «Flood (авто)» используется с самого начала из-за отсутствия маршрута, могут усиливаться последние N повторов из обычного лимита, начиная со второй попытки.
- **Настройка виджетов**: порядок перетаскиванием, видимость и четыре карточки со
  своими именами/текстами. Канальная команда требует точного однозначного имени;
  CLI использует текущую ноду. Есть радио/датчики, «Прочитать каналы», «Прочитать direct»,
  «Прочитать всё», индексы и TCP/BLE-прокси с учётом лицензии транспорта.
  «Прочитать direct» включает личные/room-чаты разблокированных ключей; «Всё» добавляет
  каналы. Индексы подсвечиваются при показе и переключают скрытие. Видимость кнопки
  отдельно для общей шапки, каналов и личек (включая дополнительные ключи); все три
  изначально включены. Размеры следуют DPI. Режимы и интервалы — [быстрые действия](quick-actions.md).
- Молния в карточке отмечает отправку с повышенной мощностью. В канале она стоит после счётчика попыток. В личке после подтверждения приёма попытки нодой она стоит после «Попытка n/m», а после доставки — после времени доставки. Красная молния означает, что при усиленной отправке приложение также включило LNA.
- **Пробовать переключать LNA** доступно на прошивках с CompanionCLI и выключено по умолчанию. Перед усиленными повторами приложение читает состояние RX gain и включает его, если получило `off`. После последней параллельной серии приложение возвращает `off`, если само включало LNA. Если плата не поддерживает команду, действует обычная логика адаптивного TX Power.
- Повышение действует на весь радиомодуль, поэтому другие пакеты из его очереди тоже могут уйти с повышенной мощностью. После завершения усиленных отправок возвращается исходная мощность. Если приложение прервалось, при подключении к этой ноде оно предложит восстановить значение, сохранённое до повышения.
- **Clear Path on Max Retry**: Erases the stored routing path after all retries fail
- **Jump to Oldest Unread**: When opening a chat, scrolls to the oldest unread message instead of the newest
- **Max Message Retries** sets the direct-message attempt limit (2–10, default 5) in every routing mode.
- **Auto Route Rotation** enables weighted routing. Turn it on to see these four sliders:
  - Max Route Weight (1–10, default 5, integer steps)
  - Initial Route Weight (0.5–5.0, default 3.0)
  - Success Increment (0.1–2.0, default 0.5, 0.1 steps)
  - Failure Decrement (0.1–2.0, default 0.2, 0.1 steps)
- **Reset Routing Algorithm to Default** restores these four settings and the attempt limit. The rotation switch and learned route weights keep their values.
- **Enable Message Tracing**: Shows path trace overlays and extra metadata on messages
- **Region next to hop count** (default off): Shows a channel message's region chip on the same line as its hop count instead of below it
- **Resend channel messages until they travel far enough** (default off): If your channel message isn't heard coming back through enough repeaters, it's sent again. Uses more airtime. When on, it shows:
  - Required hops (1–8, default 2)
  - Resend up to (1–5 times, default 1)
  - **Also count different nearby repeaters** (default off): Also treats the message as sent once enough *different* first-hop repeaters have repeated it, even if you can't hear it travel further. Useful where only nearby repeaters are audible. See [Channels](channels.md#channel-auto-resend)
  - **Required nearby repeaters** (2–10, step 1, default 2): Visible when the nearby-repeater toggle is on. This target is independent of **Required hops**. Either target can stop resending. Existing saved settings without this field inherit their previous required-hop value, limited to 2–10; later changes to either slider leave the other unchanged.

  Если после всех канальных попыток не выполнен ни один порог, одно эхо не снимает предупреждение о недостаточном покрытии. В трассировке появляется предупреждающий значок; текст о числе попыток зависит от mod-опции предупреждения о ретрансляциях и её таймаута 5–15 с от последней отправки. Позднее эхо снимает признак недостаточного покрытия только при выполнении одного из порогов. Счётчик разных репитеров не увеличивается от повторного эхо того же префикса. Подробнее — [канальные повторы](channels.md#channel-auto-resend).

### Энергосбережение

Откройте **Настройки модификации → Батарея → Энергосбережение**. Выберите
«Выключено», «Сбалансированный», «Экономный», «Максимальная экономия» или
«Свои настройки». Готовые профили не перезаписывают свои сохранённые значения.

Интервалы статистики, батареи/GPS и переподключений, скрытые GIF и анимации,
кэш/журнал, Android CPU/Wi-Fi/BLE и iOS Immortalizer описаны в одном
[руководстве энергосбережения](power-saving.md). Значения профилей, ограничения
платформ и команды проверки смотрите там; отдельного расписания в настройках нет.

### Battery
- **Battery Chemistry**: NMC / LiFePO4 / LiPo (per device, used to calibrate percentage from voltage)

### Map Display
- **Show Repeaters**: Toggle repeater markers on map
- **Show Chat Nodes**: Toggle chat node markers
- **Show Other Nodes**: Toggle room/sensor markers
- **Time Filter**: All time / Last 1h / Last 6h / Last 24h / Last week
- **Units**: Metric / Imperial
- **Raster Tile Source**: Sets the MAP theme and with that from where to get the map tile data:
  - OpenStreetMap (Auto/Standard/Dark) is provided by the free OpenStreetMap tile server. (Can only be used for live view or already cached.)
  - Stamen Terrain / AlidadeSmooth Dark / Outdoors / OSM Bright are [StadiaMaps.com raster tile maps](https://stadiamaps.com/products/maps/interactive-basemaps/) for which you can choose an Hosted Endpoint (Worldwide / Europe hosted) and have to provide the API key to your subscription. (You can cache these maps for offline Map usage.)
  There will be no account provided by meshcore-open. You will have to get you own subscription. Check [current Stadia Maps plans and terms](https://stadiamaps.com/pricing/) for quotas and offline-use permissions.
- **Offline Map Cache**: Navigate to tile download screen

### Translation
Not shown on web. Controls on-device message translation powered by a locally-downloaded ML model:
- **Enable translation**: Enables message translation controls
- **Auto-translate incoming messages**: Automatically translates incoming messages for chat/channel display and notifications
- **Translate before sending**: Sets the default state of the composer's translate icon (on means messages are translated before sending)
- **Target language**: Language to translate into (searchable list; defaults to the app language)
- **Downloaded model**: Dropdown to select among already-downloaded translation models
- **Preset Hugging Face model**: Download a curated preset model with one tap
- **Manual model URL**: Enter a URL to download a custom GGUF-format model; shows download progress and a cancel button

The auto-translate and composer toggles are disabled until **Enable translation** is on.

### Images from Links

- **Load images from links** is the master switch, disabled by default. Turning
  it off blocks new sharing-page and image downloads in chats and notifications.
  Per-chat controls become disabled but keep their saved values.
- **Show link images in all chats by default** starts off. When enabled, it
  applies only to chats without a saved choice. Explicit on/off values keep
  priority; channel aliases and inherited settings from other nodes also remain
  effective. Merely opening/saving the channel editor does not create a choice.

Changing the master switch does not clear the default or individual choices.
A request that already started may finish, but its obsolete result is ignored.
Image/file uploads explicitly requested through IPFS and mesh AEIC/MCOimg are
independent of these download switches.

### IPFS Provider Configuration

Open **App Settings → IPFS provider configuration** to configure IPFS uploads and previews:

- **Public IPFS gateway**: New settings default to Filebase (`https://ipfs.filebase.io/ipfs/`). You can still select ipfs.io, Pinata, Filebase, a custom gateway, or deactivate it. Existing saved choices, including an empty value for deactivation, are preserved. This gateway lets the app load bare IPFS content IDs in image links. Existing full gateway URLs retain their original host. Changing the default does not enable link-image loading, which remains off until you enable it.
- **Upload provider**: Select Pinata, Filebase, a custom provider, or deactivate uploads. Presets fill in the provider’s upload endpoint and upload gateway; custom setups can edit both.
- **API key**: Enter the credential required by the selected provider. The value is masked in the settings dialog. Pinata and Filebase presets require provider credentials.

For a self-hosted Kubo node, choose **Custom (Kubo)** and configure its RPC upload endpoint and HTTP gateway. The preset defaults use `http://127.0.0.1:5001/api/v0/add` and `http://127.0.0.1:8080/ipfs/`; replace these with addresses reachable from the device running MeshCore Open. Do not expose Kubo’s unauthenticated RPC API to the public internet.

When an **upload gateway** is configured, uploaded content is added to the draft as an HTTP(S) gateway URL in the form `http://gateway/ipfs/CID`. If it is blank, the app uses `ipfs://CID`. The public gateway setting is separate and is used to retrieve bare IPFS content IDs in incoming links.

Save the settings before sharing. The upload action is shown in the chat composer only when an upload endpoint is configured. Provider accounts, credentials, limits, and terms are managed by the provider, not MeshCore Open. See [sharing images via IPFS](additional-features.md#share-an-image-via-ipfs) for the chat workflow.

### Image Messages

Image message controls live in App Settings → Messaging. Turn on **Enable image messages** first; **Process images automatically** and the image model download/cancel/removal controls then appear. Automatic processing reconstructs every image as it arrives and uses about 2 GB of memory for a second each time; leave it off to reconstruct with a tap. See [Image Messages](image-messages.md) for firmware, native-runtime, storage, and memory requirements.

MCOimg pack replacements in chats display at their file's natural dimensions,
multiplied by **Scale original images in chats**. Lottie replacements also obey
their separate size-percentage setting. If a replacement is unavailable, the
received MCOimg image is shown instead.

### Cyrillic-to-Latin (Cyr2Lat)
Controls character substitution profiles used to render Cyrillic text in Latin characters. A dropdown selects the active profile; Add, Edit, and Delete buttons manage the profile list (the last remaining profile cannot be deleted). Each profile stores a JSON character map.

### Debug
- **App Debug Logging**: Enable the in-app debug log

---

В общем списке контактов категория дополнительного ключа скрывается,
если его полный открытый ключ совпадает с ключом текущей ноды.
При переключении на другую ноду категория снова появляется.

## Actions

One-tap device operations:

| Action | Description |
|---|---|
| Sync Time | Sends current Unix timestamp to the device |
| Refresh Contacts | Re-requests the full contact list |
| Reboot Device | Confirmation dialog → reboots the device (shown in warning color) |
| Delete All Paths | Confirmation dialog → clears all stored routing paths (shown in alert color) |

---

## Export

### Резервное копирование

**Настройки → Экспорт → Резервное копирование** открывает выбор данных, импорт
и пароль. После выбора файла нужно зайти в каждый нужный раздел, проверить
предпросмотр и подтвердить его восстановление. Сам импорт ничего не записывает.

Пошаговые действия, форматы/пароль, ограничения профиля ноды, ключей, каналов,
контактов и истории находятся в [руководстве резервного копирования](backup-and-restore.md).
Для настроек приложения доступны операции без подключённой ноды через меню сканнера.

## Экспорт GPX

Откройте **Настройки → Экспорт**. Приложение создаёт файл GPX с точками
для контактов, у которых есть координаты.

| Вариант | Какие контакты попадут в файл |
|---|---|
| Репитеры и серверы комнат | Репитеры и серверы комнат |
| Companion-устройства | Контакты для переписки |
| Все контакты | Все типы контактов |

На компьютере выберите место сохранения файла в системном диалоге.
На телефоне откроется системное меню отправки. Экспорт GPX доступен
в настольной и мобильной версиях приложения.

---

## Debug

Two log viewers accessible via list tiles:

### BLE Debug Log
Two views (togglable via segmented button):
- **Frames view**: Direction icon, description, hex preview, timestamp per frame. Long-press to copy hex.
- **Raw Log RX view**: Decoded LoRa packets with route type, payload type, path, and summary.
- Copy-all and Clear buttons in the app bar.

### App Debug Log
Structured log entries (Info / Warning / Error), with tag, message, and timestamp.
- Must be enabled first in App Settings → Debug
- Copy-all and Clear buttons

---

## About

Shows the standard Flutter about dialog with app name, version, and legal notice.

### Official MeshCore export format

В резервном копировании переключатель официального формата создаёт только
совместимые данные готовой подключённой ноды. JSON остаётся незашифрованным
независимо от поля пароля; параметры MCOa и дополнительные идентичности не входят.
Условия экспорта закрытого ключа и ограничения ширины хеша описаны в
[форматах резервной копии](backup-and-restore.md#форматы-и-пароль).

[Папки данных](data-directories.md) описывают Windows/Linux, пути и переносимость.

## Direct navigation to settings

Quick-action holds and desktop right-clicks can open a settings screen at a
specific block. Adaptive TX power and companion proxy land in Modification
settings. Retry options live on the App settings page; their Settings entry
opens that page directly and reveals the minimum-hop/repeater retry switch.
The initial positioning happens once, so subsequent edits and manual scrolling
retain the user's position. Existing normal taps keep their original behavior.


The default message-path copy templates are
`%collisionMarker%%hopKey%: %hopName%%div%` for a hop and
`@%senderName% - %hops%h:\n%path%` for the complete path (`\n` inserts a line break).
Explicitly saved templates are retained without migration.
