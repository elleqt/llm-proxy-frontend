# Languages and themes

The interface supports English and Russian. Switch languages or choose system, light, pink or dark in the app. System mode follows the browser's color scheme. The application stores theme, language and the usage chart unit as local preferences. API keys and session IDs are kept out of local storage.

Translations live in [the English dictionary](../src/shared/i18n/en.ts) and [the Russian dictionary](../src/shared/i18n/ru.ts). Add new keys to both. The type checker catches missing Russian keys, and API error messages are mapped by error code through the dictionary.

[Theme tokens](../src/shared/styles/tokens.css) define colors as CSS variables. The [pre-paint script](../src/app/prepaint.ts) applies theme and language before rendering. Keep it self-contained and use the [Docker build's CSP hash generator](../nginx/csp-hash.mjs) to allow that script in the production container.

See [preference storage](../src/shared/lib/preferences.ts) and [container security headers](container.md#health-caching-and-headers).
