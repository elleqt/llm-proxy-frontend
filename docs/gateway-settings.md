# Settings in the admin panel

| Setting | Use |
| --- | --- |
| **Gateway settings → Fields** | Edit the outbound proxy URL, retry count and maximum retry interval. |
| **Gateway settings → YAML** | Edit the gateway's persisted settings document. The backend checks the YAML and returns a diff for review. |
| **Sticky sessions** | Save account session affinity immediately. It represents the same setting as `routing.session-affinity` in YAML. |
| **Show users their costs in US dollars** | Let users view estimated USD totals, breakdowns and amounts on spend windows. |
| **Mask unknown upstream errors** | Hide unclassified upstream 5xx diagnostics. The switch saves immediately, independently of other appearance or cost settings. |
| **Default spend limits** | Set the windows that accounts in **Default** mode inherit. See [spend limits](spend-limits.md). |
| **Prices** | View catalogue status and effective model prices. Add manual overrides or refresh the catalogue when enabled. |

For Fields and YAML changes, check the draft, review the server's diff, then confirm **Apply**. The UI invalidates a preview when the draft changes. Changes made through immediate toggles have their own save requests.

Rates in the price editor are USD per million tokens. Enter the provider name and the model ID as the gateway serves it. Manual overrides take precedence over catalogue entries. Removing an override exposes the catalogue price if one exists.

Implementation references are the [settings editor](../src/pages/admin/settings/AdminSettingsPage.tsx), [session affinity control](../src/features/provider-routing/SessionAffinityControl.tsx), [error masking control](../src/pages/admin/settings/UnknownErrorMasking.tsx) and [price editor](../src/pages/admin/settings/Prices.tsx).
