---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Control model access across multiple clusters {#GUID-58679671-ddbc-4085-8fce-4fae7517d774}

Connect OpenShift AI clusters into one AI grid, publish model deployments once, and govern identity, subscriptions, and usage from a single control plane with one entry endpoint.

!!! important
    The features described in this guide are available as Technology Preview features in Red Hat OpenShift AI 3.6 only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see Technology Preview Features Support Scope in Related information.

An AI grid connects OpenShift AI clusters so that a model deployment on one cluster can be published and consumed on others. Identity, subscriptions, and usage records stay under one policy. You operate several clusters as one governed serving environment: one endpoint, one identity surface, one policy layer, and one usage record.

If every model your users call is served by one cluster, or you are not sure which access model applies to your deployment, see [Choose how to control model access](choose-how-to-govern-model-access.md) before you continue.

This guide is written for the provider — the role that operates the AI grid. A provider enrolls clusters as sites, publishes model deployments once rather than cluster by cluster, onboards organizations with subscriptions, and reviews usage across every organization from one control plane. It may be a telecommunications company, a cloud or neocloud provider, a sovereign operator, or an internal platform team serving other parts of the same business.

Three roles divide the work, and a role is a set of responsibilities rather than a person. The provider owns the sites, the model deployments, the subscriptions, and the identity federation.

The organization admin owns who inside the organization can use the subscribed models. The organization user consumes them. For the full division of responsibility, see Roles and responsibilities in Related information.

Work through the section in order. Each step produces something the next step needs:

1.  Plan the division of responsibility and agree on terms.
2.  Enroll OpenShift AI clusters as sites and confirm the grid is ready.
3.  Publish model deployments to the sites that should serve them.
4.  Onboard organizations and create the subscriptions that grant access.
5.  Monitor fleet health and usage, and troubleshoot access when requests fail.

Model access governance is a separate capability from the grid, and the two are often confused. Publication makes a model deployment reachable across sites; it does not deploy the model, grant Models-as-a-Service \(MaaS\) access, or create an entry endpoint. MaaS decides who may call the model, enforced through the subscription. An application reaches the model through an entry endpoint that you configure separately from publication; the default endpoint reports status only and is not an inference endpoint.

Monitoring data comes from the hub. Fleet, model, and usage dashboards depend on hub monitoring and metric collection, including the Red Hat Advanced Cluster Management observability stack and GPU exporters on GPU-equipped sites. The usage dashboard also requires usage-log forwarding from each site to the hub. Usage totals are best effort; they are not billing-grade and are not authoritative chargeback data.

## Additional resources

-   [AI grid concepts](ai-grid-concepts.md)
-   [Roles and responsibilities](ai-grid-governance-overview_3-6.md)
-   [Monitor fleet health and usage](monitor-ai-grid-fleet-and-model-usage.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
