---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Plan model access across clusters {#GUID-463af11f-4943-4504-b995-91fb7376a345}

Decide which clusters become sites, who publishes model deployments, and how organizations are onboarded before you configure anything.

Agree on the division of responsibility before you enroll a site or create a subscription. Deciding late produces the failure this section exists to prevent: two teams each assuming the other owns identity federation, and a subscription whose group names resolve to nobody.

Answer four questions first.

Which clusters become sites?
:   Each site is one OpenShift AI cluster with GPU capacity that should serve models to other clusters. Sites must exist before you begin; cluster creation is outside this workflow. Enrolling a site changes where requests can be served, so the decision is about data residency and capacity as much as about topology.

Who publishes model deployments?
:   Publishing is a provider responsibility and requires access to the namespace that contains the model service, plus the Gateway configuration for that service. Where a serving team owns the deployments and a platform team owns the clusters, agree which of them publishes, because publication needs both.

Who federates each organization's identity provider?
:   The provider does. Group names in a subscription only grant access if they resolve to real users, which means the organization's identity provider or broker has to be federated before onboarding completes. Confirm who on the provider side performs that federation, and who on the organization side owns group membership afterward.

Who reviews usage, and for whom?
:   The provider sees usage across every organization; an organization admin sees usage scoped to their own organization only. Agree this before the first subscription exists, since it determines what you tell each organization about the data they receive.

When the four answers are settled, continue with enrolling sites. These planning topics define the terms and service boundaries; for the division of responsibility between the three roles, see Roles and responsibilities in Related information.

## Additional resources

-   [AI grid concepts](ai-grid-concepts.md)
-   [Roles and responsibilities](ai-grid-governance-overview_3-6.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
