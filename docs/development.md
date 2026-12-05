# Frontend development

Use the Node.js version declared in [`package.json`](../package.json) and install with `npm ci`.

## Run locally

`npm run dev` starts Vite, normally at <http://localhost:5173>. Vite forwards `/api` to `VITE_BACKEND_ORIGIN` (default `http://localhost:8081`). The default can reach either the frontend port of a local Compose stack, which proxies `/api`, or a directly running backend's web listener. Set a different origin in `.env.local` as needed.

Run with the mock API when you need the frontend without the backend.

```sh
VITE_MOCK_API=1 npm run dev
```

In the development mock, sign in with `admin@example.com` and `password` for administrator screens, or use a regular address and the same password for the cabinet. The mock uses invented data and is only enabled in development.

## Check and build

| Command | Purpose |
| --- | --- |
| `npm test` | Type checking and Vitest component and unit tests. |
| `npm run build` | Type checking and production build in `dist/`. |
| `npm run preview` | Serve the built assets locally. |
| `npm run e2e:stack` | Build and test the full stack against real services with Playwright, then remove the temporary stack. |
| `npm run e2e` | Run Playwright against an already prepared stack. |

The stack script needs Docker Compose v2, ports 8080 and 8081 free, a sibling backend checkout (`BACKEND_DIR` can override its path), and Chromium. Install the Playwright browser with `npx playwright install chromium` or set `E2E_CHROMIUM_PATH`. The script uses a temporary Compose project with its own volume and locally built images. See [the stack script](../scripts/e2e-stack.sh) and [Playwright configuration](../playwright.config.ts) for options.

[CI](../.github/workflows/ci.yml) verifies the production build, tests, generated API type drift and container headers. Use [the security policy](../SECURITY.md) for private vulnerability reports. The project is [MIT licensed](../LICENSE).

See [application structure and contract](api-and-architecture.md) and [repository conventions](../AGENTS.md).
