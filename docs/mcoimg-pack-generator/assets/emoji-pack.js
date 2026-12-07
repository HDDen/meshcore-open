/** Telegram emoji pack client. Native browser ES module; no dependencies. */

// PHP endpoint URL: set an absolute URL, a site-root path,
// or a relative path (resolved against this JS file).
const PHP_ENDPOINT_URL = '../emoji-pack.php';

const DEFAULT_ENDPOINT = new URL(PHP_ENDPOINT_URL, import.meta.url).href;

/**
 * Fetch the full pack and its emoji list from the PHP endpoint.
 * @param {string} pack - Telegram pack URL or short name.
 * @param {{endpoint?: string|URL, signal?: AbortSignal}} [options]
 * @returns {Promise<{ok: boolean, pack: object, count: number, emojis: string[], emoji_string: string}>}
 */
export async function getEmojiPack(pack, { endpoint = DEFAULT_ENDPOINT, signal } = {}) {
    if (typeof pack !== 'string' || !pack.trim()) {
        throw new TypeError('Укажите ссылку или имя Telegram-пака.');
    }

    const response = await fetch(endpoint, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
        },
        body: JSON.stringify({ pack: pack.trim() }),
        credentials: 'same-origin',
        signal,
    });

    let data;
    try {
        data = await response.json();
    } catch (error) {
        if (error.name === 'AbortError') throw error;
        throw new Error(`Сервер вернул невалидный JSON (HTTP ${response.status}).`);
    }

    if (!response.ok || data?.ok !== true) {
        const error = new Error(data?.error || `Ошибка HTTP ${response.status}.`);
        error.status = response.status;
        throw error;
    }

    if (!Array.isArray(data.emojis) || !data.emojis.every(emoji => typeof emoji === 'string')) {
        throw new Error('В ответе сервера отсутствует корректный массив emojis.');
    }

    return data;
}

/**
 * Build a pipe-delimited string from an already fetched endpoint response.
 * Preserves duplicates, ordering, and empty positions.
 * @param {{emojis: string[]}} data
 * @returns {string}
 */
export function formatEmojiList(data) {
    if (!Array.isArray(data?.emojis) || !data.emojis.every(emoji => typeof emoji === 'string')) {
        throw new TypeError('Ожидается результат getEmojiPack() с массивом emojis.');
    }
    return data.emojis.join('|');
}

/**
 * Fetch a pack and return only the pipe-delimited emoji string.
 * @param {string} pack
 * @param {{endpoint?: string|URL, signal?: AbortSignal}} [options]
 * @returns {Promise<string>}
 */
export async function getEmojiList(pack, options) {
    return formatEmojiList(await getEmojiPack(pack, options));
}

export default { getEmojiPack, getEmojiList, formatEmojiList };
