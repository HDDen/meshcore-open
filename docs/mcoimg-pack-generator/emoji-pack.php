<?php
/** Telegram emoji pack JSON endpoint. PHP 7.4+, ext-curl. */
declare(strict_types=1);

// Prefer an environment variable. For local testing, replace the placeholder.
$botToken = getenv('TELEGRAM_BOT_TOKEN') ?: 'YOUR_BOT_TOKEN';

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
header('X-Content-Type-Options: nosniff');

function respond(int $status, array $data): void
{
    http_response_code($status);
    echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE);
    exit;
}

function fail(int $status, string $message): void
{
    respond($status, ['ok' => false, 'error' => $message]);
}

if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
    header('Allow: POST');
    fail(405, 'Используйте POST.');
}

$contentType = strtolower(trim(explode(';', $_SERVER['CONTENT_TYPE'] ?? '')[0]));
if ($contentType !== 'application/json') {
    fail(415, 'Ожидается Content-Type: application/json.');
}

$raw = file_get_contents('php://input', false, null, 0, 4097);
if ($raw === false || strlen($raw) > 4096) {
    fail(413, 'Слишком большой запрос.');
}

try {
    $input = json_decode($raw, true, 16, JSON_THROW_ON_ERROR);
} catch (JsonException $e) {
    fail(400, 'Некорректный JSON.');
}

if (!is_array($input) || !isset($input['pack']) || !is_string($input['pack'])) {
    fail(400, 'Укажите ссылку или системное имя пака в поле pack.');
}

$packInput = trim($input['pack']);
// Accept a bare short name, or a t.me/addemoji/ or t.me/addstickers/ link.
if (preg_match('~\A[A-Za-z0-9_]{1,64}\z~', $packInput)) {
    $packName = $packInput;
} elseif (preg_match('~\Ahttps?://(?:www\.)?t\.me/(?:addemoji|addstickers)/([A-Za-z0-9_]{1,64})/?(?:\?[^#]*)?(?:\#.*)?\z~i', $packInput, $matches)) {
    $packName = $matches[1];
} else {
    fail(400, 'Некорректное имя или ссылка на Telegram-пак.');
}

if (!preg_match('~\A[0-9]+:[A-Za-z0-9_-]+\z~', $botToken) || !function_exists('curl_init')) {
    fail(500, 'Telegram API не настроен на сервере.');
}

// Fixed API host: the caller cannot make this endpoint request arbitrary URLs.
$url = 'https://api.telegram.org/bot' . $botToken . '/getStickerSet';
$ch = curl_init($url);
if ($ch === false) {
    fail(500, 'Не удалось инициализировать HTTP-клиент.');
}

curl_setopt_array($ch, [
    CURLOPT_POST => true,
    CURLOPT_POSTFIELDS => http_build_query(['name' => $packName]),
    CURLOPT_HTTPHEADER => ['Content-Type: application/x-www-form-urlencoded', 'Accept: application/json'],
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_CONNECTTIMEOUT => 5,
    CURLOPT_TIMEOUT => 15,
    CURLOPT_SSL_VERIFYPEER => true,
    CURLOPT_SSL_VERIFYHOST => 2,
    CURLOPT_FOLLOWLOCATION => false,
]);

$response = curl_exec($ch);
$httpStatus = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

if ($response === false) {
    fail(502, 'Не удалось связаться с Telegram API.');
}

try {
    $telegram = json_decode($response, true, 512, JSON_THROW_ON_ERROR);
} catch (JsonException $e) {
    fail(502, 'Telegram API вернул некорректный ответ.');
}

if (!is_array($telegram) || ($telegram['ok'] ?? false) !== true) {
    if ($httpStatus === 429) {
        $retryAfter = $telegram['parameters']['retry_after'] ?? null;
        if (is_int($retryAfter) && $retryAfter > 0) {
            header('Retry-After: ' . $retryAfter);
        }
        fail(429, 'Превышен лимит запросов Telegram API.');
    }
    if ($httpStatus === 400 && in_array($telegram['description'] ?? '', [
        'Bad Request: STICKERSET_INVALID', 'Bad Request: sticker set not found',
        'Bad Request: STICKERSET_NOT_FOUND',
    ], true)) {
        fail(404, 'Telegram-пак не найден.');
    }
    if ($httpStatus === 400) {
        fail(400, 'Telegram не принял запрос к указанному паку.');
    }
    // Do not return raw transport errors or upstream bodies to the browser.
    fail(502, 'Telegram API не смог обработать запрос.');
}

$pack = $telegram['result'] ?? null;
if (!is_array($pack) || !isset($pack['stickers']) || !is_array($pack['stickers'])) {
    fail(502, 'В ответе Telegram отсутствует структура пака.');
}

$emojis = [];
foreach ($pack['stickers'] as $sticker) {
    // Preserve positions even if Telegram omits the optional emoji field.
    $emojis[] = is_string($sticker['emoji'] ?? null) ? $sticker['emoji'] : '';
}

respond(200, [
    'ok' => true,
    'pack' => $pack,
    'count' => count($pack['stickers']),
    'emojis' => $emojis,
    'emoji_string' => implode('|', $emojis),
]);
