# Providers in the admin panel

Open **Admin → Providers**. The page groups subscription accounts and OpenAI-compatible providers, shows their reported quota when available and lets you change availability and routing.

## Add a provider

- **Subscription.** Select Claude or ChatGPT in **Add provider**. Open the vendor sign-in link and paste the full callback URL into the wizard to finish. The wizard shows the link's expiry and offers to restart an expired session.
- **OpenAI-compatible.** Enter the provider name and API base URL, then add a key if the endpoint requires one. Use **Discover models** to populate choices or type model IDs by hand. Set aliases and an optional prefix to control which IDs clients use. Failed discovery leaves unsaved edits and manually entered models available.

Advanced options include custom headers and reasoning levels. The editor displays names of stored headers and lets you keep the map, replace it or remove it. Changing the destination asks you to replace or remove saved headers explicitly. **Reasoning levels** declares model capabilities. Clients select the effort on each request. Enter levels accepted by the vendor because discovery does not populate them.

## Route requests

The **Usage role** control saves **Preferred**, **Normal** or **Reserve** immediately. Accounts at the same role can share new sessions for a model. The edit form lets you keep or change a custom priority. The per-account proxy can inherit the global setting, use a direct connection or specify its own URL.

Use [Admin settings](gateway-settings.md) to change **Sticky sessions** for all accounts. When enabled, established sessions can keep their available account when a role changes. Failover can move them if the current account becomes unavailable. A shared alias needs model access on every provider serving it.

Disable a provider to pause its use while retaining its configuration. Remove it only when you intend to delete its saved credentials and re-enter or authorize them if needed later.

Implementation references are the [providers page](../src/pages/admin/providers/AdminProvidersPage.tsx), [sign-in wizard](../src/features/provider-login/ProviderLogin.tsx), [compatible provider editor](../src/features/compat-provider/CompatDrawer.tsx) and [routing controls](../src/features/provider-routing/AccountUsageControl.tsx).
