# llm-proxy frontend

This is the web interface for [llm-proxy](https://github.com/elleqt/llm-proxy-backend), a self-hosted gateway for sharing Claude and ChatGPT subscriptions and OpenAI-compatible APIs. Users can issue and revoke personal API keys, check their usage and allowed models, and copy client configuration from the Connect page. Administrators manage users, service accounts, providers and model access.

### Per-user spend limits

The admin panel lets you set default limits and override or disable them for individual users. Several limits can apply at once, for example $10 per 2 hours and $30 per 24 hours. The user dashboard shows how much of each limit is used and when it resets.

### Sign-in with an identity provider (OIDC)

The sign-in page supports local passwords and OIDC. The backend controls the sign-in options, account creation and group-based model access. See the [backend OIDC setup](https://github.com/elleqt/llm-proxy-backend#sign-in-with-an-identity-provider-oidc).

## Screenshots

All screenshots use the in-browser mock API (`VITE_MOCK_API=1`); every name, address and number in them is made up. They show the dark theme, except the last one.

| | |
|---|---|
| [![Sign-in page](docs/screenshots/login.png)](docs/screenshots/login.png)<br>Sign-in: password or the identity-provider button. | [![Cabinet](docs/screenshots/cabinet.png)](docs/screenshots/cabinet.png)<br>Cabinet: API keys, usage, spend limits with the share of each used, available models. |
| [![Connect page](docs/screenshots/connect.png)](docs/screenshots/connect.png)<br>Connect: copy-paste configuration for Claude Code, omp and curl. | [![Users](docs/screenshots/admin-users.png)](docs/screenshots/admin-users.png)<br>Admin, users: people and service accounts, sign-in methods, access rules, status. |
| [![User card](docs/screenshots/admin-user.png)](docs/screenshots/admin-user.png)<br>Admin, one user: access rules with the models they cover, spend limits with their windows, keys, recent requests with cost, audit events. | [![Providers](docs/screenshots/admin-providers.png)](docs/screenshots/admin-providers.png)<br>Admin, providers: subscriptions with their quota windows, OpenAI-compatible providers with their models, each account's proxy. |
| [![Editing a provider](docs/screenshots/admin-provider-edit.png)](docs/screenshots/admin-provider-edit.png)<br>Admin, editing an OpenAI-compatible provider: connection, stored key, proxy, models with aliases. | [![Settings](docs/screenshots/admin-settings.png)](docs/screenshots/admin-settings.png)<br>Admin, settings: gateway settings, whether users see their costs, the price list with the catalog status, default spend limits. |
| [![Cabinet, light theme](docs/screenshots/cabinet-light.png)](docs/screenshots/cabinet-light.png)<br>The cabinet in the light theme. | |

## Documentation

- [Cabinet and client setup](docs/cabinet.md) · [Sign-in and users](docs/user-administration.md) · [Spend limits](docs/spend-limits.md)
- [Providers](docs/provider-administration.md) · [Admin settings](docs/gateway-settings.md) · [Languages and themes](docs/preferences.md)
- [Container](docs/container.md) · [Local development](docs/development.md) · [API and architecture](docs/api-and-architecture.md)

## Docker Compose

The frontend runs as part of the [backend Compose stack](https://github.com/elleqt/llm-proxy-backend/blob/main/docker-compose.minimal.yml). Use the same image tag for both services and open <http://localhost:8081>.

```yaml
services:
  frontend:
    image: yoonaowo/llm-proxy-frontend:0.8.11
    environment:
      BACKEND_ORIGIN: http://backend:8081
    ports:
      - "8081:8080"
```

## Environment variables

| Variable | Default | Purpose |
| --- | --- | --- |
| `BACKEND_ORIGIN` | `http://backend:8081` | Backend web API origin without a path |
| `REAL_IP_FROM` | unset | Comma-separated proxy addresses or CIDRs trusted for `X-Forwarded-For` |
| `VITE_BACKEND_ORIGIN` | `http://localhost:8081` | Backend origin for the Vite dev server |
| `VITE_MOCK_API` | unset | Set to `1` to use the mock API during development |
