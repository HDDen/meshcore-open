<?php
// This endpoint only serves the UI. Files are processed by JavaScript in the browser.
header('Content-Type: text/html; charset=utf-8');
header('X-Content-Type-Options: nosniff');
header("Content-Security-Policy: default-src 'self'; script-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' blob: data:; connect-src 'self'; font-src 'self' data:; object-src 'none'; base-uri 'self'; form-action 'none'");
?>
<!doctype html>
<html lang="ru">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="color-scheme" content="light">
  <title>MCOimg · Генератор смайлпака</title>
  <link rel="stylesheet" href="assets/style.css">
  <script defer src="assets/vendor/mcotxt.js"></script>
  <script defer src="assets/vendor/lottie_light.min.js"></script>
  <script defer src="assets/pack-core.js"></script>
  <script defer src="assets/vendor/mcoimg-codec.global.js"></script>
  <script defer src="assets/vendor/mcoimg-v3-codec.global.js"></script>
  <script defer src="assets/vendor/mcoimg-browser.global.js"></script>
  <script defer src="assets/bin-palettes.js"></script>
  <script defer src="assets/bin-preview.js"></script>
  <script defer src="assets/pack-reader.js"></script>
  <script type="module" src="assets/emoji-pack.js"></script>
  <script defer src="assets/app.js"></script>
</head>
<body>
<main>
  <header class="page-head"><div><span class="eyebrow">MESHCORE OPEN / TOOLS</span><h1>Стикеры, готовые к эфиру<span>.</span></h1><p>Соберите свой <code>.mcoimg.pack</code> — от эмодзи до анимированного оригинала.</p></div><div class="privacy"><span class="privacy-dot"></span>Файлы остаются в браузере</div></header>
  <noscript>Для работы генератора включите JavaScript. Файлы на сервер не отправляются.</noscript>
  <div class="pack-toolbar"><button id="open-pack" type="button" class="file-button">Открыть .mcoimg.pack</button><input id="pack-file" type="file" accept=".mcoimg.pack,.pack" hidden><small>Открытый пак заменит текущий. Файлы обрабатываются в браузере.</small></div>
  <section class="meta-layout" aria-label="Параметры пака">
    <div class="panel"><div class="section-heading"><h2>01 <span>О паке</span></h2><span class="legend">Зелёные поля — обязательные</span></div>
      <form id="metadata" novalidate>
        <div class="fields">
          <label class="required">Название <span>*</span><input name="name" required maxlength="120" placeholder="Например, Радиосмайлы"></label>
          <label class="required">ID <span>*</span><input name="id" required maxlength="80" placeholder="radio-smiles" autocomplete="off"><small>Латиница, цифры, дефис или подчёркивание</small></label>
          <label class="required">Версия <span>*</span><input name="ver" required maxlength="40" value="1.0.0" placeholder="1.0.0"></label>
          <label>Автор<input name="author" maxlength="120" placeholder="Имя или позывной"></label>
          <label>Ссылка на автора<input name="authorUrl" type="url" placeholder="https://…"></label>
          <label>Ссылка на пак<input name="packUrl" type="url" placeholder="https://…"><small>Подставляется в подпись стикеров</small></label>
          <label>Размер в галерее<input name="maxImageSize" type="number" min="1" step="1" placeholder="Без ограничения"></label>
          <label>Вид галереи<select name="preferredGalleryView"><option value="LoRa">LoRa — текстовый шаблон</option><option value="classicFormats">Оригиналы изображений</option></select></label>
          <label>Размер в чате<input name="maxChatSize" type="number" min="0.1" step="any" placeholder="256"><small>Длинная сторона, логические пиксели</small></label>
        </div>
      </form>
    </div>
    <aside class="json-panel"><div class="json-head"><span>info.json</span><button id="copy-json" type="button" class="quiet">Копировать</button></div><pre id="json-preview" aria-label="Текущая структура info.json"></pre><p>Пустые необязательные поля в архив не попадут.</p></aside>
  </section>
  <div class="divider"><span>02 / Стикеры</span><span id="sticker-count">1 стикер</span></div>
  <p class="section-note">Для текстовых стикеров нужны уникальное эмодзи или текст. Вместо шаблона можно загрузить готовый BIN с предпросмотром. Первый задаёт подпись для новых карточек. Оригиналы: PNG, WebP, GIF, JPG, Lottie JSON и .lottie.</p>
  <fieldset class="emoji-policy"><legend>Эмодзи для новых стикеров</legend>
    <label><input type="radio" name="new-emoji-policy" value="random" checked>К каждому новому стикеру подставлять случайный эмодзи</label>
    <label><input type="radio" name="new-emoji-policy" value="ordered">К каждому новому стикеру подставлять следующий по порядку эмодзи</label>
    <label><input type="radio" name="new-emoji-policy" value="list" aria-controls="emoji-list-settings">Добавить emoji по списку</label>
    <div id="emoji-list-settings" class="emoji-list-settings" hidden>
      <label for="new-emoji-list">Эмодзи или текст через |</label>
      <textarea id="new-emoji-list" rows="3" placeholder="😀|😁|Любой текст|👩‍🚀" aria-describedby="emoji-list-hint"></textarea>
      <button id="request-emoji-list" type="button" class="file-button">Запросить от существующего стикерпака</button>
      <small id="emoji-list-hint">Значения берутся по очереди. После конца списка поле нового стикера будет пустым. Для текстовых стикеров значения должны быть уникальными.</small>
    </div>
  </fieldset>
  <section id="stickers" aria-label="Стикеры"></section>
  <button id="add-sticker" type="button" class="add-button"><span>＋</span> Добавить стикер</button>
  <footer class="export-panel"><div><h2>Пак почти готов</h2><p id="export-summary">Заполните название и ID, затем добавьте стикеры.</p><p class="small-note">Без загруженного оригинала добавим PNG-превью LoRa-экземпляра. Для каждого стикера сохраняется BIN.</p></div><button id="export-pack" type="button" class="primary">Скачать .mcoimg.pack <span>↓</span></button></footer>
  <p id="status" role="status" aria-live="polite"></p>
  <p class="footnote">Файлы обрабатываются в браузере. При запросе эмодзи ссылка на стикерпак передаётся серверу для обращения к Telegram. Сохраните архив до закрытия страницы.</p>
</main>
<template id="sticker-template">
  <article class="sticker panel">
    <div class="sticker-top"><h3>Стикер <span class="number"></span></h3><button type="button" class="remove-sticker danger quiet">Удалить стикер</button></div>
    <div class="sticker-body"><div class="sticker-fields">
      <label>LoRa-экземпляр<select class="source-select"><option value="text">Текстовый шаблон</option><option value="bin">Готовый .mcoimg.bin</option></select></label>
      <div class="text-settings">
      <label class="required">Эмодзи или текст <span>*</span><input class="symbol" required maxlength="120" placeholder="😀 или любой уникальный текст" autocomplete="off"><small class="symbol-error" aria-live="polite"></small></label>
      <label>Подпись<textarea class="caption" rows="3" maxlength="1800" placeholder="Стикерпак
https://…"></textarea><small>Первая строка — заголовок; остальные — нижний текстовый слой.</small></label>
      <button type="button" class="reset-caption quiet">Подставить ссылку пака</button>
      </div>
      <div class="bin-settings" hidden>
        <label class="file-button">Загрузить .mcoimg.bin<input class="bin-file" type="file" accept=".mcoimg.bin,.bin"></label>
        <div class="bin-file-row"><span class="bin-file-name">Файл не выбран</span><button class="clear-bin quiet danger" type="button">Удалить BIN ×</button></div>
        <small>Готовый BIN сохраняется без изменений. Эмодзи и подпись шаблона к нему не добавляются.</small>
      </div>
      <div class="upload"><div class="upload-head"><span>Оригиналы</span><button type="button" class="clear-files quiet" title="Удалить все оригиналы">Очистить ×</button></div>
        <label class="file-button">＋ Выбрать файлы<input class="files" type="file" multiple accept=".png,.webp,.gif,.jpg,.jpeg,.json,.lottie"></label>
        <ul class="file-list"></ul><small>Поддерживаются PNG, WebP, GIF, JPG/JPEG, Lottie JSON и .lottie. Перетащите файлы сюда или выберите кнопкой. Можно несколько форматов одного стикера. Исходные файлы сохраняются без изменений.</small>
      </div>
    </div><div class="preview-column"><div class="preview-tabs"><button type="button" class="tab active" data-view="lora" aria-pressed="true">LoRa-экземпляр</button><button type="button" class="tab" data-view="original" aria-pressed="false">Оригинал</button></div><div class="preview"><canvas class="lora-preview" width="340" height="320" aria-label="Предпросмотр LoRa-экземпляра стикера"></canvas><div class="original-preview" hidden></div></div><div class="preview-bottom"><span class="bin-size"></span><span class="bin-dimensions">17 × 16</span></div><p class="preview-note">Шрифты и переносы LoRa-превью могут отличаться от приложения. В BIN сохраняется геометрия исходного шаблона.</p></div></div>
  </article>
</template>
</body>
</html>
