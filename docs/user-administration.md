# Sign-in and user administration

The sign-in screen shows password sign-in, an identity-provider button, or both, based on the backend's public auth configuration. OIDC opens the provider in the browser and returns to a backend callback routed through the frontend. The browser session uses a same-origin cookie. See the [backend OIDC setup](https://github.com/elleqt/llm-proxy-backend#sign-in-with-an-identity-provider-oidc).

## Manage accounts

| Screen | Actions |
| --- | --- |
| **Admin → Users** | Browse people and service accounts. Create an account with the appropriate sign-in option, or a service account for automation. |
| **User → Details** | Change the role, block or unblock, reset a local password, and renew an OIDC invitation when the account supports it. |
| **User → Access policy** | Edit allow rules such as `chatgpt:*` and use the preview to see which current models the rules cover. Federated group-managed rules are shown as such. |
| **User → Keys and activity** | Issue and revoke keys on behalf of the account. View recent requests and audit entries. |
| **User → Spend limits** | Inherit defaults, set custom windows and reset usage windows. |

Temporary passwords and issued API keys are displayed at creation. Copy them from the dialog and hand them to the intended user through an appropriate private channel. A temporary-password session requires a password change before the cabinet and admin routes open. Service accounts use keys and have no browser sign-in.

The backend enforces account permissions. The frontend routes unauthenticated users to `/login`, restricted sessions to `/password`, and renders a not-found page for non-admin visits to admin routes.

Implementation references are [login](../src/pages/login/LoginPage.tsx), [route guards](../src/app/guards.tsx), the [account directory](../src/pages/admin/users/AdminUsersPage.tsx) and the [account detail page](../src/pages/admin/user/AdminUserPage.tsx).
