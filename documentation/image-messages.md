# Image Messages

MeshCore Open can send a highly compressed image as channel GRP_DATA packets. Unlike a GIF reference or URL preview, the compressed image bytes travel over the mesh. A compatible recipient reconstructs them locally using the image model.

## Display preferences

Open **Modification settings → MCOimg → MCOimg settings** to configure image
resolution, format, codec and byte-size badges; original-image replacements,
their chat scale and sharpening; Lottie replacement size; and nearest-neighbor
scaling. These preferences save immediately. Sharpening retains the existing
warning that it disables GIF animation.

## Gallery favorites

Long-press a gallery sticker or right-click it, then choose **Add to favorites**
(after the source display action). Favorites show a star in the theme accent
color and appear first within their own set. Their relative order follows the
set's original order. **Remove from favorites** removes the star and restores
the sticker's usual position. Favorites are saved locally across gallery and
application restarts, for both LoRa and original previews; pack files are unchanged.

The gallery footer offers **Build your own sticker pack**, which opens the
standard link confirmation dialog for https://hdden.ru/MCOimg-pack-generator/.

## Pack import I/O

Import writes at most four stickers concurrently, awaits all writes before
publishing the index, and closes each file without forcing a separate disk flush.
BIN, originals and supplied MD5 bytes are preserved. Valid supplied MD5 values
are used directly; missing or invalid values fall back to canonical BIN identity.
For new packs with distinct hashes, the originals index is extended from the
already opened archive. Replacements, duplicate hashes and missing or malformed
indexes retain the full disk rebuild to preserve original selection behavior.
Gallery reload still reads BIN metadata for all installed packs.

For an owner-run measurement from the repository root:

```powershell
$env:MCOIMG_BENCH_PACK = 'C:\path\example.mcoimg.pack'
flutter test test/benchmarks/mcoimg_pack_import_benchmark_test.dart --reporter expanded
```

Without MCOIMG_BENCH_PACK the diagnostic is skipped during normal test runs.
The diagnostic uses a temporary gallery and reports import and subsequent gallery
reload separately over three rounds. It does not open or modify the real gallery.
For a before/after comparison run the same diagnostic with the same pack and
machine on both revisions; retain each round because filesystem caches affect
results. No measured speedup is claimed without those results.

## Requirements and setup

- Companion firmware version code **11 or later** (identified in the connector as v1.15.0) for the current channel-data layout.
- A native runtime with a working ONNX backend. The web build has no image codec backend.
- The image model bundle installed through App Settings → Image model, and Enable image messages turned on.
- Enough storage for the roughly 1 GB bundle and enough available memory for reconstruction, which can peak above 2 GB. Actual latency and memory usage depend on hardware.

Downloads use the configured Hugging Face model bundle, support resume, and verify file checksums. Download the model while internet is available. Once installed, encoding and reconstruction run locally; photos are not uploaded for inference. Compatible recipients need the same supported codec/model format.

Сборка при недоступности GitHub Releases ONNX Runtime: [инструкция для Linux и Windows](onnx-offline-release-build.md). В ней используется официальный NuGet-пакет 1.22.0 и release-скрипт приватного модуля.

## Linux release bundle

The `lite-aeic` and `full` profiles bundle ONNX Runtime beside the image plugin.
The plugin keeps `$ORIGIN` and the runtime download directory in its build RPATH
so the application can link; the shipped bundle resolves the runtime from its
own `lib/` directory. ONNX library names, including `libonnxruntime.so.1` and
the shared provider when supplied by the runtime archive, are installed as
regular files so Windows/WSL archive tools do not break symlink chains.
Several names can therefore hold copies of the same runtime binary.

The `lite` profile has no ONNX backend and keeps building without these files.
A Linux release still needs testing outside the build directory, including
`ldd` on the executable/plugin and an actual AEIC encode/decode.

## Android: сбой при открытии отправки или обработке AEIC

Если приложение полностью закрывается при обработке AEIC на Android, причиной
может быть native runtime, а не размер изображения. В полученном отчёте Poco
зафиксирован SIGILL внутри старой ONNX Runtime 1.23.0. Для похожих сбоев на
Android 16 исправлялся выбор CPU-инструкций; это отличается от нехватки памяти.
См. [обсуждение ONNX Runtime](https://github.com/microsoft/onnxruntime/issues/27884).

Текущая зависимость приложения `flutter_onnxruntime` 1.9.0 использует Android
ORT 1.28.0. Перед повторной проверкой нужна сборка с обновлённой библиотекой;
важен состав установленного APK, а не только номер версии приложения.
Переустановка с сохранением данных не требует повторного скачивания модели.
После обновления проверить и отправку, и получение AEIC; если сбой повторится,
нужен новый logcat. Наличие NPU не гарантирует его использование кодеком:
текущий путь выполняет модель через CPU ONNX Runtime.

## Если пункт «Отправить изображение» не реагирует

`aeic_decoder_qdq_conv_pct.onnx` сам по себе занимает 3 066 597 байт — это
нормальный размер графа. Внешние веса находятся в соседнем файле
`aeic_decoder_qdq_conv_pct.onnx.data` (872 896 480 байт). Вместе с двумя
entropy-графами и CDF-таблицей комплект занимает 1 004 548 432 байта, около
958 МиБ. Размер отдельного `.onnx` нельзя сравнивать с размером всего комплекта.

Если приложение в списке установленных моделей показывает всего около 3 МБ,
комплект неполный. Ранее строка загрузки могла ошибочно показывать «Готово»
при наличии одной записи о графе. Теперь для «Готово» нужен весь актуальный
комплект; для неполной установки доступна кнопка «Скачать». Нажмите её при
доступном интернете и дождитесь завершения: целые файлы после проверки
контрольной суммы используются повторно, недостающие докачиваются. Удалять
приложение или его данные для этого не требуется. Пока зарегистрированные
веса декодера отсутствуют или не прошли проверку размера при сканировании,
AEIC-отправка и приём не запускают inference.


В прежней реализации меню могло показывать этот пункт обычным текстом, но без
обработчика нажатия, если `ImageCodecService` считал модель неготовой. При этом
меню не закрывалось и системный выбор файла не открывался — ONNX ещё не запускался.

Теперь видимый пункт остаётся доступным: меню закрывается, после чего приложение
проверяет готовность модели. Если она не готова, открывается окно с причиной:
модель выключена, отсутствует/не полностью установлена, загружается или недоступен
backend. Для исправления установки откройте «Настройки приложения → Модель
изображения» и проверьте выбранную модель и состояние загрузки. Диагностика с
тегом `ImageSend` записывает состояние и причину, если журнал приложения включён.

Это исправление обратной связи не подтверждает устранение прежнего native-краша.
Если модель готова, но приложение закрывается при кодировании/получении AEIC,
нужен новый logcat из установленной сборки. Если появляется окно недоступности,
для дальнейшей диагностики нужен его точный текст.

## Send an image

1. Open channel chat and tap the image button beside the composer.
2. Pick a photo from your gallery.
3. Wait for the preview. The sheet shows **What recipients see**: the photo encoded and then decoded on your device, which is the picture recipients reconstruct. Switch to **Original** to compare.
4. If the reconstruction got something wrong, tap **Try another version**. Each version encodes the whole photo with a tiny, invisible change of framing, and the model reconstructs each one a little differently. Tap the version you want to send; the packet count and time on air follow your choice. Up to six versions can be made, one at a time.
5. Review transmitted bytes, packet count, and estimated send duration. Estimates use the current radio settings and are unavailable if those settings are unknown.
6. Choose whether to include a recovery packet, then send. The chat shows per-packet progress, and your own copy of the image shows the version you chose.

After sending, your image shows how many times repeaters were heard passing it on, like a channel message (Packet info lists each packet). AEIC chunks use the same configurable minimum-hop/repeater retry policy as channel messages. There is no additional independent one-shot repair cycle.

On a device that cannot decode, the sheet shows the original photo with a note instead, and versions are not offered. Each new version costs one encode and one decode, so it can take a few seconds on older phones.

The current build ships one quality/model setting: **ft32**, with a 512×512 codec reconstruction and metadata used to restore a supported aspect ratio. Reserved rate/resolution codes are not additional selectable quality options.

The result is a lossy, AI-reconstructed image and can differ materially from the original. It is labeled accordingly. Send confirmation describes companion acceptance of packets, not end-to-end proof that every recipient reconstructed the image.

## Receive, reconstruct, and save

Chunks are reassembled into an image entry in channel chat. A partially received stream is retained for up to 60 seconds before expiry. An optional XOR parity packet can recover **one missing data chunk**, provided the parity and other required chunks arrive; it does not guarantee delivery.

В [энергосбережении](power-saving.md) можно включить «Приостанавливать очистку изображений в простое». Пятиисекундный таймер тогда работает только при наличии незавершённых потоков или временного кэша завершённых для защиты от дубликатов. Срок сборки 60 секунд от первого пакета сохраняется; проверка таймером может завершить ожидание позже этой границы, особенно при приостановке приложения ОС. Декодирование и хранение на диске не зависят от этой опции.

With Process images automatically enabled, complete images are queued for local reconstruction. Automatic decoding runs only while the app is in the foreground, one image at a time, with at most 3 images queued; when more arrive, the newest 3 are kept and the rest wait for a tap. Otherwise, tap an image entry to process it. Download/enable the model if prompted. A failed reconstruction can be retried; missing chunks and inference errors are different failures.

Tap a reconstructed image to inspect it. Long-press or right-click its chat bubble for Packet info, Delete, and Save (available once decoded). Deletion is local. Encoded streams and reconstructed images are persisted in application storage, capped at 200 images, 64 MB, and 30 days, plus a limit of 400 image entries (including ones waiting to be decoded and your own sent images once their data has expired). When the cap is reached, the oldest reconstructed images are evicted first and show "Image no longer stored"; they can be decoded again while their small encoded stream remains. Past 30 days the stream is removed too.

## Other image features

[GIFs and URL image previews](additional-features.md#url-image-previews) transmit references and fetch image content over the internet. They do not use this mesh image transport.

When the outgoing frame budget is reduced, new image sends can use smaller,
nearly equal data chunks. This mode omits XOR parity because the existing
recovery algorithm requires standard-size bodies. The 15-data-chunk limit
still applies; oversized streams are rejected before transmission. Previously
saved chunks retain their original sizes when replayed.

## Implementation reference

[image_chunk_transport.dart](../lib/services/image_chunk_transport.dart) defines the wire layout, capacities, metadata, and recovery algorithm. The current transport uses command 62, response 27, and data type `0xAE1C`. See the [protocol reference](ble-protocol.md#regions-and-image-data) and [fixture regeneration guide](../tools/aeic/README.md).


### Сохранённый AEIC-битстрим и повтор передачи

Сохранённую входящую картинку можно передать повторно без запуска нейросети:
helper `channel_image_replay.dart` восстанавливает чанки из битстрима тем же
сборщиком, что используется для отправки. PNG не перекодируется. Если битстрим
уже удалён, картинка не получена целиком или её метаданные неизвестны, повтор
не создаётся. Выбор канала учитывает его identity-группу, а не только номер слота.
У бинарного кадра AEIC нет времени сообщения; исходное время получения и
радиометрики в таком повторе клиенту не передаются. Эти изменения требуют обычной
пересборки приложения; новые модели и нативные библиотеки не требуются.

## AEIC packet propagation retries

The existing channel option to resend until enough hops or different nearby
repeaters are heard also applies to AEIC images. Each data chunk and optional
XOR parity chunk is watched independently. Only chunks below the threshold
are resent, using the same retry limit, listening interval and alternative
first-hop-repeater threshold as channel messages. Repeated echoes from the
same first-hop hash count once; hash widths of 1–3 bytes are respected.

The initial image progress still counts packets accepted by the node. Coverage
checks and limited retries continue in the background after that burst. Echoes
are evidence of propagation, not recipient delivery confirmations. Exhausting
the limit logs a warning without changing the image to failed. Disconnecting,
disposing the connector, or changing the node/channel binding prevents further
retries. The original channel scope and chunk pacing are retained.

No AEIC headers, payloads, parity calculations or receiver formats change; each
retry sends exactly the original chunk bytes. Disabling the channel option
keeps the previous single-burst behavior.

## MCOimg raster display

MCOimg raster images use the same compact rectangle painting in chat, the canvas editor and PNG rendering. Adjacent same-color pixels are painted together; transparency and pixel colors remain unchanged. A four-byte solid image can legitimately describe a full 256x256 canvas and is not rejected because its file is small. Raster runs of each color are filled as one path with shared edge coordinates to avoid seams at fractional display scales. The editor grid remains an independent overlay controlled by its grid setting. This rendering path is separate from the AEIC model decoder described above.

Legacy MCOimg v1/v2 images remain readable. The canvas editor creates only v3/v4: importing a legacy image preserves its pixels and dimensions but selects v3 and calculates a new encoded result. The original file is not modified.

The channel bubble retains the mounted sticker/original-image subtree when delayed
sending or propagation retries finish, including failure. Changing intrinsic-width
sizing must not reload the pack original or restart its animation; the failure surface
and status remain independent of sticker content.

### Active outgoing image retries

While AEIC chunks are still monitored for propagation or being retried, the
outgoing image metadata shows the normal sending animation after the echo
counters, followed by the attempt number (initial send = 1). For a multi-chunk
image this is the highest attempt reached by any chunk, not a sum of packet
commands. The indicator ends when all chunk watches finish, including exhausted
retry budgets or cancellation; it is not a recipient delivery acknowledgement.
Actual retransmissions are logged under `[Channel resend]` as `AEIC chunk resent`,
with channel, image id, chunk index and retry number. Retries require the normal
channel propagation retry setting to be enabled. Packet contents are unchanged.

AEIC retries also use adaptive TX Power when enabled: the configured last channel retry rounds may raise power (and optionally enable LNA). The initial transmission does not request a boost. Power is restored when the last retry owner finishes. A lightning badge records a confirmed boosted chunk transmission; the badge is red when adaptive LNA was used. This evidence is saved with the outgoing image.

Right-click an AEIC image card on desktop, or hold it on touch devices, to open its actions. The menu offers packet information, decoding again while the encoded data remains available, and deletion from local image history. The sender label and metadata are also part of this menu target; ordinary taps keep opening or processing the image.

AEIC cards use the same themed bubble surface and attempt/power badge as channel text messages, including separated metadata. Active retries show a circular spinner with the attempt number; confirmed adaptive TX/LNA transmissions show the lightning badge immediately and retain it in image history. The reconstruction caption inherits incoming/outgoing message text color, uses the metadata font size and still wraps in full.

## Pack gallery defaults

In a `.mcoimg.pack`, optional `info.json` key `preferredGalleryView` selects the
initial gallery display: `"LoRa"` (default) shows MCOimg previews; `"classicFormats"`
shows replacement originals. Missing/unknown values retain LoRa previews. Originals
keep their aspect ratio and fit the tile, respecting `maxImageSize`; unavailable
originals fall back to MCOimg. **Show original / Show BIN** still switches either
way for the current gallery session. Reopening the gallery reapplies the pack
default. Tapping a sticker sends its saved MCOimg BIN in either display mode.
To open the canvas, long-press and select **Send to canvas**.
Optional `maxChatSize` caps the longest side of both original and LoRa
chat images in logical pixels, preserving aspect ratio. It accepts a finite
positive number; omitted/invalid values use the default limit of 256 logical pixels. Gallery
sizes remain independent. These settings are local pack metadata, not wire data.
See the [pack metadata reference](../docs/mcoimg_v3_reference.md).

## AEIC sender prefixes

AEIC carries a two-byte sender prefix in every chunk, not a sender name or
signature. Without an active channel sender-name override it uses the node's
public key. An active override uses the public-key prefix of exactly one
available/unlocked additional identity with that name (case-sensitive, trimmed).
Missing or ambiguous matches use `AE1C`. The chunk format, retries and local
outgoing registration retain that selected prefix throughout the send.

Receivers currently treat `AE1C` as an ordinary prefix: a unique matching contact
supplies its name; otherwise the label is **Node ae1c**. A receiver whose own key
starts with the same prefix drops the chunks as self-echo, including `AE1C`.
Multiple anonymous senders also share this prefix and can collide when their
image IDs/channel/time window coincide. The prefix does not authenticate a key.

## Browser smile-pack generator

The standalone [MCOimg pack generator](../docs/mcoimg-pack-generator/README.md)
creates `.mcoimg.pack` archives in the browser, using a fixed editable v4 text
sticker template or an existing `.mcoimg.bin`, plus optional original images/animations.
Imported BIN bytes are preserved; the preview supports raster v1–v3 and vector,
text and mixed v4 documents. Deploy its `index.php`
and `assets/` directory together in any PHP site subdirectory. File contents
are processed locally; there is no upload handler or CDN dependency. The tool
includes metadata editing, unique sticker text, multiple originals, live JSON,
previews and ZIP download. Existing packs can be opened locally to edit metadata,
stickers and originals; each export includes canonical MD5 sidecars. See its README for supported formats, preview limits
and owner-run interoperability checks.
