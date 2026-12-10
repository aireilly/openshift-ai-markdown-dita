---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Choose how to control model access {#choose-how-to-govern-model-access}

Decide whether governed model access runs within one cluster or across several clusters that share one entry endpoint.

Model access is controlled with Models-as-a-Service \(MaaS\) either way: subscriptions name the groups that may use a model and the token limit that applies. What differs is the boundary that control has to cross. If every model your users call is served by one cluster, control access within that cluster. If the models are served by several clusters and applications must reach them through one address, control access across clusters.

## Models are served by one cluster {#within .section}

You create subscriptions on the cluster that serves the models, the subscription names the groups and the per-model token limits, and the organization's identity provider is federated so that those group names resolve to real users. Users sign in to the MaaS Portal, create an API key, and call the model endpoint on that cluster. MaaS enforces the subscription on every request.

Choose this when one cluster serves the models, or when each cluster serves its own users and you do not need one address or one usage record across them.

## Models are served from more than one cluster {#across .section}

You enroll clusters as sites, publish a model deployment once to the sites that should serve it, and applications call one entry endpoint regardless of which site answers. Identity, subscriptions, and usage records stay under one policy, so an organization sees one model, one set of limits, and one usage total even when several sites served the requests. MaaS still authorizes each request at the entry site; routing then selects a site that serves the model.

Choose this when the same model must be reachable from more than one location, or when you need one endpoint, one identity surface, and one usage record across a fleet of clusters.

!!! important
    Governance across clusters is available as a Technology Preview feature in Red Hat OpenShift AI 3.6 only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete.

## How the two relate {#how-they-relate .section}

Controlling access across clusters does not replace controlling access within a cluster. A grid deployment still uses MaaS on the site that provides the entry endpoint to decide who may call a model, and it still enforces per-model token limits there. The grid adds what MaaS does not do on its own: publication of a deployment to other sites, a single entry endpoint in front of several sites, and usage attribution that follows the request to the site that served it.

If you operate a grid, both apply. Start with the access model within a cluster, then add the cross-cluster steps.

## Additional resources

-   [Control model access within a cluster with MaaS](header-rhoai-3-configure-and-manage-maas.md)
-   [Control model access across multiple clusters](control-model-access-across-clusters.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
