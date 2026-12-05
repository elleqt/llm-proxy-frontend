# Application structure and API contract

Dependencies flow from `app` through `pages`, `features` and `entities` to `shared`.

| Directory | Role |
| --- | --- |
| `src/app/` | Router, app shell, access guards, query client and theme pre-paint script. |
| `src/pages/` | Screens for sign-in, password change, cabinet, connect and administration. |
| `src/features/` | Interactions such as issuing a key, connecting a provider and editing limits. |
| `src/entities/` | API-backed query options and view models. |
| `src/shared/` | Typed API client, reusable UI, preferences, styles and localization. |
| `src/mocks/`, `src/test/`, `e2e/` | Development mock API, component test helpers and Playwright flows. |

## Synchronize the contract

The backend owns the contract and the frontend vendors it in [`api/openapi.yaml`](../api/openapi.yaml). Run the following command from the frontend with the backend checked out alongside it.

```sh
npm run sync:contract
```

Set `BACKEND_DIR` when the source checkout is elsewhere. The script copies the contract and runs `npm run gen:api`. Commit both the copied contract and [generated TypeScript types](../src/shared/api/schema.d.ts). CI regenerates the types to check for drift.

## Requests and sessions

The [typed client](../src/shared/api/client.ts) uses same-origin cookies against `/api`. Use the separate gateway API for keys issued to LLM clients. The request wrapper raises typed errors with an API error code. Screens map those codes through the translation dictionary. The query client handles expired sessions and the forced-password-change case centrally. A sign-in or sign-out in another tab resets cached session data through a broadcast channel where supported.

Implementation references are the [router](../src/app/routes.tsx), [query client](../src/app/queryClient.ts), [session handling](../src/features/session/session.ts) and [contract sync script](../scripts/sync-contract.sh).
