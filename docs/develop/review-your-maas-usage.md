---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Review your model usage {#review-your-maas-usage}

Open the Observability dashboard in the MaaS Portal to review your own token consumption, request volume, rate-limited requests, and usage by model, subscription, or API key.

## Prerequisites

You are signed in to the MaaS Portal as an organization user.

Your account is a member of an organization in the identity provider that your provider federates.

Your administrator has made the usage dashboard available to your account and enabled user-level usage capture for your organization.

## About this task

The tabs that you can open depend on your role and on how the MaaS Portal is configured. An organization member sees **My Usage** only. An organization administrator also sees **Usage**, which covers every user in the organization. When the portal is configured to use OpenShift credentials instead of single sign-on, cluster administrators see both tabs and other users see **My Usage** only.

The usage dashboard shows only the requests that you made; it does not include activity from other users in your organization. When your provider aggregates usage across sites, the dashboard includes your requests from every serving site that your provider operates.

The portal attributes usage by the organization in your sign-in identity. If your account is not a member of an organization, your groups can still grant access to models, but the dashboard cannot attribute your requests and it shows no data. Ask your administrator to add your account to the organization.

The panels show total tokens, total requests, total rate-limited requests, and success rate for the selected period. The token consumption chart shows use over time, and the usage breakdown lists usage by model, subscription, and API key.

Token counts include prompt and completion tokens. They are not billing data and do not show cost, spending, or remaining quota.

In a single-cluster deployment, usage dashboards can show data for both OpenShift accounts and organization single sign-on accounts when token-usage dashboards are configured. In an AI grid, usage records are stored on the hub and read through the MaaS API. On a grid site, only an account with an organization identity can read usage; if you sign in with a local OpenShift account, you can still call models but the dashboard does not show your token usage.

## Procedure

1.  In the MaaS Portal, open **Observability**.

2.  Select the **My Usage** tab.

    The page shows one tab for each dashboard that your role can view.

3.  Select the time period that you want to review.

4.  Optionally filter by subscription, model, or API key.

5.  Select **View by** to group usage by model, by subscription, or by API key.

6.  Review the totals, then read the token consumption chart and the usage breakdown.

    Use the per-model breakdown to understand which models account for your consumption and how your usage compares with the limits of your subscription.

7.  If the dashboard is empty, widen the time period and confirm that you sent requests with the account that you used to sign in.

    If the dashboard remains empty, ask your administrator or provider whether usage collection is configured for your organization and whether your account is a member of the organization.


## Verification

You can see how much you used each model, subscription, and API key in the selected period, when your usage changed, and how your consumption compares with your subscription limits.

## Next steps

Usage records can be delayed or missing, and they are retained for a limited period. If a record that you expect is missing, confirm that your account is a member of an organization, then ask your administrator.

## Additional resources

-   [Access models through governed endpoints](access-models-with-maas.md)
-   [View your subscriptions and limits](viewing-your-maas-subscriptions.md)
