---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Review organization model usage {#review-usage-data}

Review your organization's token consumption, request volume, rate limiting, success rate, and per-user usage in the MaaS Portal Observability dashboard.

## Prerequisites

You are signed in to the MaaS Portal as an organization administrator.

Your account is a member of the organization in the identity provider that your provider federates, and it has the organization administrator role.

The **Observability dashboard** is available to your role. Your provider enables the dashboard and the usage-log collection that supplies it.

## About this task

The dashboard is scoped to your organization. It shows only requests that your organization's users made, and it aggregates them across every site that served them. Usage for one model is therefore a single number even when the grid spread the requests over several clusters.

Only an organization administrator sees the **Usage** tab, which covers every user in the organization. Other members of your organization see **My Usage** only, and that view shows only their own requests. A person who can sign in but is not a member of an organization is not included in these totals, even when group membership lets them call models. Add the person to the organization in the identity provider if their usage should appear.

The dashboard shows the following panels:

-   **Total tokens**, **Total requests**, **Total rate limited**, and **Success rate** summarize the selected time period.

-   **Active users** counts the distinct users with API activity in the selected time period.

-   **Token consumption chart** shows token use over time, and **Usage breakdown** lists usage by user, model, subscription, and API key.


Token counts include prompt and completion tokens for model requests. They are not billing-grade and are not authoritative chargeback data; they do not show spending, remaining budget, or invoice totals.

## Procedure

1.  In the MaaS Portal, open **Observability**.

2.  Select the **Usage** tab.

    The page shows one tab for each dashboard that your role can view.

3.  Select the time period that you want to review.

4.  Optionally filter by user, subscription, model, or API key.

    The user, subscription, model, and API key filters apply to the whole dashboard, including the chart and the breakdown table.

5.  Select **View by** to group usage by model, by subscription, or by API key.

6.  Review the overview panels, then read the token consumption chart and the usage breakdown together.

    Use the chart to find when consumption changed, then use the breakdown to identify the user, model, subscription, or key that accounts for the change.

7.  If a panel is empty, widen the time period and confirm that users sent requests in that period.

    If the dashboard remains empty, confirm that the people whose usage you expect are members of your organization, then ask your provider whether usage-log collection and the organization identity capture are configured for your organization.


## Verification

You can attribute your organization's consumption to specific users, models, subscriptions, and API keys for the selected period.

## Next steps

Usage records can be delayed or missing during collection outages, and they are retained for a limited period. Records that do not carry user identity do not appear in user-level results. Records that do not carry an organization identity are not included in organization totals. Token counts are not billing-grade and are not authoritative chargeback data, so use this dashboard to understand and attribute consumption, not to bill an organization or to reconcile invoices.

## Additional resources

-   [How usage data is collected](how-ai-grid-usage-data-is-collected.md)
-   [Organization access and responsibilities](organization-access-and-responsibilities.md)
-   [Organization access boundaries and limits](look-up-ai-grid-organization-access-boundaries-and-limits.md)
