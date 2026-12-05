# Cabinet and client setup

The cabinet at `/` shows your API keys, available models, usage and any current spend windows. Sign in at `/login` using one of the methods offered by the deployment. A temporary password sends you to `/password` before you can use the cabinet.

## Issue or revoke a key

1. Select **Issue a key** and enter a label that identifies the client or device.
2. Copy the full key from the result. The key list later shows its prefix and activity dates.
3. If a key is lost or compromised, revoke it from the cabinet and issue a new one. Use the replacement in the client.

The fresh secret can be carried to **Connect** from the issue dialog. The UI holds it in memory for the handoff and clears it when the session changes.

## Connect a client

**Connect** at `/connect` generates copyable settings for Claude Code, omp and curl. With no fresh key supplied it displays a placeholder. Replace it with a key you already have or issue a new one. The gateway address comes from the backend's public API URL.

- Claude Code uses `ANTHROPIC_BASE_URL` and `ANTHROPIC_AUTH_TOKEN`.
- omp uses the Anthropic gateway base and the Codex `/backend-api` base. The snippet uses known providers returned by the available-models query, or shows both blocks when none of those providers is known.
- curl examples list models and submit a chat request. Replace the model placeholder with an ID available to your account.

A `401` calls for checking the key and its status. For a `403`, check whether your account is allowed to use that model. When your model list is empty, check the cabinet notice and ask an administrator to review model access and prices.

## Usage and limits

Use the 24-hour, 7-day or 30-day view to see token consumption. If cost visibility is enabled, switch to USD to see estimated cost, input and output charges, cache charges, net savings and any unpriced tokens. The **Spend limits** card shows progress and reset timing when limits apply. See [spend limits](spend-limits.md).

Implementation references are the [cabinet](../src/pages/cabinet/CabinetPage.tsx), [connect page](../src/pages/connect/ConnectPage.tsx) and [snippet generator](../src/pages/connect/snippets.ts).
