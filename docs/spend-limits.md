# Spend limits in the web interface

## Set defaults and exceptions

1. In **Admin → Settings → Default spend limits**, add a duration and USD amount for each window and save. For example, set $10 per two hours and $30 per day. The defaults apply to accounts in **Default** mode.
2. For an exception, open **Admin → Users**, select the account and choose **Custom** in its **Spend limits** card. Save the account's own windows, or save an empty custom set to exempt it.
3. Use **Reset** next to one window or **Reset all** for the account. The confirmation explains that the next request opens fresh windows. Request history stays visible.

The editor validates positive amounts and distinct durations. Go to the individual account page to inspect its current windows. Changes in the defaults and changes in an account's custom set use separate saves.

## What users see

The cabinet shows the active limits, their share spent and when they reset. A window that has not opened explains that it starts with the first request. Dollar amounts depend on the administrator's cost-visibility setting. The cabinet omits the limits card when there are no windows to show.

The gateway can refuse a request until an exhausted window resets even when another window has budget remaining. Limits apply to the user's estimated request costs. Vendor quota in **Providers** measures vendor-reported account usage separately.

Implementation references are the [default editor](../src/pages/admin/settings/DefaultLimits.tsx), [account editor](../src/pages/admin/user/UserLimits.tsx), [window display](../src/features/spend-limits/SpendWindows.tsx) and [cabinet card](../src/pages/cabinet/SpendLimitsSection.tsx).
