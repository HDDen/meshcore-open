# Contacts

## Overview

The Contacts screen is the primary hub for managing mesh nodes your radio has a relationship with. A "contact" is any node whose cryptographic advertisement has been received — it can be a chat user, repeater, room server, or sensor.

## How to Access

- QuickSwitchBar tab 0 (leftmost) from Channels or Map screens (Channels is shown first after connecting)
- Back navigation from Chat or Settings screens

## Contact Types

| Type | Avatar Color | Icon | Description |
|---|---|---|---|
| Chat | Blue | Initials / emoji | Another user's mesh radio |
| Repeater | Amber | Cell tower | A mesh repeater/relay node |
| Room | Magenta | Meeting room | A room server for group chat |
| Sensor | Teal | Sensors | A sensor device |

Verified adverts refresh the type of an existing contact with the same full
public key, including a companion reflashed as a repeater. An older advert
cannot restore its previous type. Matching routing prefixes alone never merge
contacts: different full keys remain separate entries.

## Contact List

Служебная строка [CompanionCLI](companion-cli.md) закреплена над списком
независимо от сортировки и наличия контактов. Она открывает консоль подключённой
ноды, не является радиоконтактом и скрыта при выборе контактов/пакетных операциях.

Each contact is displayed as a list tile showing:

- **Avatar**: Color-coded circle with type icon (or first emoji of the contact's name if it starts with one)
- **Name**: Contact name (single line)
- **Path label**: "Direct", "N hops", or "Flood" (with forced variants if a path override is active)
- **Public key**: Full uppercase hex key; the middle is elided when it does not fit
- **Routing prefix**: A small badge before the path label, showing the first 1-3 key bytes according to the connected radio's path hash width
- **Unread badge**: Red pill with count (if unread messages exist)
- **Last seen**: Relative timestamp ("Now", "5 mins ago", "2 hours ago", "3 days ago"). Uses the most recent advertisement or telemetry location update; chat contacts also account for a newer message time.
- **Favorite star**: Amber star icon if favorited
- **Location pin**: Grey pin icon if the contact has GPS coordinates

For a key beginning `A30FB2`, the routing badge shows `A3`, `A30F`, or
`A30FB2` with a one-, two-, or three-byte radio setting. Use it as a hint when
matching contacts to routing hops: prefixes can collide and are not unique
contact identities. Saved paths retain their own hash width, which may differ
from the radio's current setting. The full public key remains available above
the badge.

Pull-to-refresh re-fetches the full contact list from the device.

В общих подробностях ноды время последнего обнаружения также учитывает более
свежую GPS-телеметрию. Старый GPS-ответ не заменяет время более нового
объявления. Открытие карточки само по себе не запрашивает телеметрию.

## Search and Filter

A toolbar at the top provides:

**Search**: Matches contact name (case-insensitive) or public key hex prefix. Debounced at 300ms.
The search and group controls grow with the system text size.

**Sort options**:
- Latest Messages (by most recent message)
- Heard Recently (by last seen / last message)
- A–Z (alphabetical)

Порядок карточек всегда такой: CompanionCLI (если доступен), избранные контакты
со звездой, остальные контакты. Внутри избранных и остальных применяется выбранная
сортировка. Для «Последних сообщений» сохраняется приоритет непрочитанных внутри
каждой группы. Смена сортировки не перемещает обычные контакты выше избранных.
Поиск, фильтр типа, непрочитанных и выбранной папки применяются до группировки:
неподходящий фильтру избранный контакт не возвращается в список принудительно.
Изменение звезды перемещает контакт при обновлении списка без переподключения.

**Filter options**:
- All, Favorites, Users, Repeaters, Room Servers, Unread Only
- **Только контакты ноды** (по умолчанию выключен). На общем экране скрывает
  репитеры из кэша, от которых в текущем подключении ещё не получен адверт.
  Полученный адверт сразу возвращает репитер в список с учётом остальных фильтров.

## Contact Groups

Groups are a client-side organizational feature for grouping contacts.

- **Create a group**: Tap the group dropdown → "+" icon → enter name → select members → Save
- **Edit a group**: Group dropdown → pencil icon next to the group
- **Delete a group**: Group dropdown → trash icon next to the group
- **Filter by group**: Select a group from the dropdown to show only its members

Groups are stored per radio identity (scoped by public key).

**Validation rules**: Group names cannot be empty, cannot be "all" (reserved, case-insensitive), and must be unique (case-insensitive). The group creation dialog includes a built-in search field to filter contacts when selecting members. Creating a new group automatically selects it as the active filter.

## Tap Actions

| Contact Type | Action on Tap |
|---|---|
| Chat / Sensor | Opens ChatScreen for direct messaging |
| Repeater | Opens the repeater actions sheet; Manage Repeater opens the login dialog |
| Room | Shows password login dialog → opens ChatScreen for room chat |

## Long-Press / Right-Click Menu

Долгое нажатие и правая кнопка мыши открывают общее меню действий с контактом,
включая репитеры: избранное, экспорт/передача контакта, удаление и доступные
дополнительные действия. Вход в репитер автоматически не запускается. Для
управления репитером нажмите на карточку обычным нажатием и выберите управление.

| Action | Availability | Description |
|---|---|---|
| Ping | Repeater tap menu | Opens PathTraceMapScreen targeting the repeater |
| Path Trace | Rooms (always); Chat/Sensor only if `pathLength > 0` | Opens PathTraceMapScreen. For rooms, label shows "Ping" when no path bytes are known, "Path Trace" when path bytes are available |
| Manage Repeater | Repeater tap menu | Login dialog → RepeaterHubScreen |
| Запросить регионы | Меню репитера в контактах и на карте | Открывает редактор маршрута; кнопка «Запросить регионы» запускает запрос по выбранному пути |
| Room Login | Rooms only | Login dialog → ChatScreen |
| Room Management | Rooms only | Login dialog → RepeaterHubScreen (management mode) |
| Add/Remove Favorite | All types | Toggles the favorite flag |
| Share Contact | All types | Requests advert from device → copies `meshcore://<hex>` URI to clipboard |
| Share Contact Zero-Hop | All types | Broadcasts the contact's advertisement one hop |
| Delete Contact | All types | Confirmation → waits for the radio; optionally keeps chat history. Warns when radio auto-add can bring the contact back |

### Deleting a Contact

For a contact stored on the connected node, deletion waits for confirmation.
Only success or the node's **contact not found** response removes it locally;
other errors and timeouts keep the contact and its history and show a failure
message. The contact list, map and discovery undo action use the same feedback.
A contact present only in the app's discovered list is deleted locally.

**Массовые операции → Удалить** обрабатывает и контакты ноды, и отмеченные
репитеры с подписью «Не добавлен в память ноды». Для таких репитеров запись
удаляется из локального кэша приложения.

**Keep chat history** retains the conversation, including manually linked
contact keys. Contact-specific app options such as MCMP and sending delay are
preserved. This changes neither the database schema nor the existing history format.

The confirmation warns when the node automatically adds that contact type:
another advert can legitimately bring it back. Deletion is not a blacklist.
An old open chat/admin screen cannot implicitly re-add a removed contact by
updating its path or favorite/telemetry flags. An explicit confirmed import
remains available. Path and flag updates are also suppressed while removal is
awaiting its reply.

## App Bar Menus

The Contacts screen has a single **three-dot overflow menu** (`⋮`) in the app bar:

- Discovered Contacts — opens the DiscoveryScreen
- Add Contact from Clipboard — imports a copied contact link or chat card
- *(divider)*
- Zero-Hop Advert — broadcasts your advertisement to immediately adjacent nodes
- Flood Advert — broadcasts across the full mesh network
- Copy Advert to Clipboard — copies your `meshcore://<hex>` URI for sharing externally
- *(divider)*
- Disconnect — disconnects from the device
- Settings — opens the Settings screen

A **floating action button** (person-add icon) provides a shortcut sheet to "Add Contact from Clipboard" or "Discovered Contacts".

## Adding Contacts

The add-contact sheet and discovered-node action menu scroll when the screen
is short, text is large, or the keyboard is open. Scroll to reach every action;
opening or dismissing a menu does not send a command to the radio. Copying a
discovered contact copies its advert link locally.

### Automatic (Passive)
When the radio hears an advertisement, the contact appears automatically if auto-add is enabled for that type (configurable in Settings → Contact Settings).

### Import from Clipboard
Copy a contact link, a chat card, or message text containing a single card.
Open the overflow menu or the person-add shortcut and select **Add Contact
from Clipboard**. Check the contact details before confirming a card import.

In direct and channel chats, a card shows when it contains your own key or
the contact is already saved. You can explicitly update a saved contact after
confirming. Updating keeps its stored route.

### Advertisement names and optional fields

Raw adverts may include two optional 16-bit feature fields between GPS and the
UTF-8 name. Reception and manual raw import skip these fields before decoding
the name. Truncated declared GPS/feature fields are ignored rather than used
as contact metadata. A nameless or blank advert retains an already learned
name; a real new name still updates it. Removing a contact with a nameless
snapshot also keeps its name in the discovered list. A repeated advert with
no metadata change does not refresh the contact row or rewrite discovery.
The route kept by the radio remains authoritative.

### Import from Discovered Contacts
Overflow menu → "Discovered Contacts". Shows nodes heard passively that haven't been added yet. Tap to immediately import (no confirmation dialog), or long-press for more options (Copy URI, Delete). The Discovery screen has its own search bar, type filters (Users, Repeaters, Rooms), and sort options (Last Seen, A-Z). Its overflow menu has **Export discovered contacts**, **Import discovered contacts**, and "Delete All".

Saving a discovered node preserves the original advert time and coordinates.
The radio assigns the contact's modification time using its own clock, so an
old advert does not make the newly saved contact the first candidate for
replacement when overwrite-oldest is enabled. The app activates the contact
only after the radio acknowledges the save; a full-table error leaves it in
the discovered list. No extra clock request is sent.

When a discovery responder is a repeater already saved in the node, tapping its
card opens the same action menu as in Contacts: ping, management, region request,
favourites, wardrive visibility, sharing and deletion. The menu uses the current
saved contact record. The dimmed card and Already in contacts label remain;
unknown nodes keep their discovery menu.

### Scan for Nearby Nodes

On the Discovered Contacts screen, tap the radar icon (**Scan for nearby nodes**) to ask nodes within direct radio range to identify themselves, instead of waiting for their next advert. The button appears only while connected to firmware with version code 8 or newer.

- Repeaters and sensors answer. Room servers and companions usually don't.
- Results appear live for about 12 seconds, sorted by signal. Each shows the node type, signal strength, how well the node heard you ("they heard us at … dB"), and either **Already in contacts** or an add button.
- A node you haven't heard an advert from yet is added with a placeholder name; its real name appears after its next advert.
- Repeaters limit how often they reply. If nothing answers, wait a minute and tap **Scan again**.

### Export and Import Discovered Contacts

Use the Discovered Contacts overflow menu to move the list of heard-but-not-added nodes between devices or radios.

- **Export discovered contacts** writes `meshcore_discovered_contacts.json`. On desktop a save dialog opens; on mobile the OS share sheet opens. The file holds each node's public key, name, type, flags, GPS position, timestamps, and its last advert packet. It contains no private keys and no routing paths (a path is only valid from the radio that learned it). On web the file is shared or downloaded through the browser.
- **Import discovered contacts** opens a file picker for a `.json` export (up to 2 MB) and requires a connected radio; imports go to that radio's discovered list. Nodes already in your contact list or discovered list, duplicates within the file, and your own node are skipped. Entries that can't be read (for example a public key that isn't 32 bytes) are skipped individually instead of failing the whole file. Imported nodes get no routing path, and future timestamps are clamped to now. When discovered-contact eviction is on, the list is trimmed back to its limit afterwards. A snackbar reports how many were imported, skipped, and unreadable, or that the file isn't a discovered-contacts export.
- Imported nodes go into the discovered list of the radio you're connected to. When eviction of discovered contacts is on, the list is trimmed back to the 500 most recently seen nodes the next time it loads.

### Import from a QR Code

Choose **Scan QR Code** from the Contacts overflow menu or the add-contact sheet. Allow camera access and scan a compatible contact QR code, or use **Scan QR from Gallery** on the scanner screen to import a QR code from a saved image. Contact QR import is separate from community QR scanning; use Channels for community codes.

## Contact Sharing Format

Contacts are shared using the `meshcore://` URI scheme:
```
meshcore://<hex-encoded-advertisement-packet>
```
This contains the node's public key and metadata. Paste it into another MeshCore app to import.


## Сохранение настроек контакта

На Android, iOS и настольных платформах параметры приложения хранятся в SQLite,
в таблице `contact_settings`, отдельно для каждой подключённой ноды и
публичного ключа контакта: MCMP и его версия/подпись, SMAZ, MCOtxt и выбор
обычного текста при меньшем размере, транслитерация и её профиль, задержка
отправки, выбранные быстрые ответы и загрузка изображений по URL.

При первом запуске после обновления существующие параметры автоматически
переносятся из SharedPreferences в БД. Исходные ключи удаляются после успешного
commit; при повторной попытке уже сохранённые SQL-значения имеют приоритет.
Браузерная версия продолжает использовать preferences.
[Схема БД и правила переноса](contact-settings-storage.md).

После перезапуска сохранённые значения применяются сразу при первом открытии
чата или окна настроек. Повторно открывать настройки для включения сохранённого
сжатия не требуется. Быстрые переключения способов сжатия записываются по
порядку; активным остаётся последний выбранный вариант. Настройки другой ноды
не подменяются значениями из предыдущего подключения.

В настройках контакта в личном чате и чате сервера комнат профиль Cyr2Lat
сохраняется сразу после выбора, в том числе при закрытии окна нажатием вне него.
При переключении на другой способ сжатия выбранный профиль сохраняется и
появляется снова при включении Cyr2Lat. Длинные названия полностью переносятся
на новые строки как в поле, так и в открытом списке; при необходимости
прокрутите окно настроек или список профилей.

Избранное и разрешения телеметрии записываются в контакт на ноде; для изменения
нужно подключение. Регион отправки хранится отдельно в базе истории приложения
(в веб-версии — в preferences). Эти механизмы не заменяются настройками сжатия.

Проверки восстановления настроек (без тяжёлых тестов кодеков):

```powershell
flutter test test/connector/contact_settings_persistence_test.dart test/storage/contact_settings_database_test.dart --reporter expanded
flutter analyze
```
