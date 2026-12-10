---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# How usage data is collected {#how-ai-grid-usage-data-is-collected}

Usage data is captured per inference request at the site that served it, enriched with cluster and identity attribution, stored at the hub, and served to you scoped to your organization.

An AI grid can serve one subscribed model from more than one site, so your organization's usage for a model is the sum of what every site reported for it. You do not query sites individually, and you do not need to know which site served a given request.

Each inference request that passes through a MaaS gateway produces a structured usage-log record that includes token counts, the model, and the subscription. As records leave the site, the collector attaches the identity of the source cluster. When your provider enables identity capture, records also carry the requesting organization and, for user-level views, the requesting user.

Records from all sites are stored in a central store on the hub cluster. The Observability dashboard in the MaaS Portal queries this store through a read proxy that injects your organization identity into every query. As a result:

-   Organization administrators see usage for their own organization only, including requests that the platform routed to any site.

-   Organization users see only their own usage.

-   A query cannot return another organization's data, even if the query supplies different identity filters.


Role decides which dashboards you can open, but organization membership decides whether usage is attributed to you at all. Only an organization administrator sees organization-wide usage, and other members of the organization see only their own usage. A user who signs in without an organization identity can still reach models through group access, but that user is not counted in organization totals and receives no user-level usage.

Keep the following characteristics in mind when you interpret the dashboard:

-   Usage data reflects consumption across all sites that report to the hub, not only one cluster.

-   Usage records can be delayed or missing during connectivity or collection outages, and they are retained for a limited period.

-   Records that do not carry user identity do not appear in user-level results, and records that do not carry an organization identity are not included in organization totals.

-   In an AI grid, usage views are read from the hub through the MaaS API, so an account that signs in with local OpenShift credentials can call models but cannot read usage on a grid site.

-   Token counts include prompt and completion tokens for model requests. They are not billing-grade and are not authoritative chargeback data; they do not show spending, remaining budget, or invoice totals.


If usage data is unavailable or incomplete, contact your provider, who controls usage-log collection, identity capture, and retention.

## Additional resources

-   [Review organization model usage](review-ai-grid-usage-data.md)
-   [When to contact your provider](when-to-contact-your-provider.md)
