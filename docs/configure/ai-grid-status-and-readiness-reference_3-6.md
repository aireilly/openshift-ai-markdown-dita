---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Access, routing, and readiness boundaries {#ai-grid-status-and-readiness-reference}

Understand how publication, MaaS authorization, routing, and local serving work together while remaining separate.

## The request path {.section}

Four capabilities sit on the path between an application and an answer, and each can fail without the others noticing:

1.  **Publication** exposes an already serving model deployment to the sites you name.
2.  **Authorization** decides whether the requesting identity may reach that model, using the organization, the subscription, and the identity claims.
3.  **Routing** selects an eligible destination for the request and authenticates to it.
4.  **Serving** answers the request at the site that received it.

No single grid status confirms that a request can complete. The subsections below state what each capability does and, more usefully, what it does not tell you.

## Publication and application access {.section}

Publication makes an already configured `LLMInferenceService` and its Gateway available across connected sites. It does not deploy the model, create MaaS authorization, or configure an entry endpoint.

The credentials configured for the serving Gateway are separate from the MaaS credential an application uses. The default gateway endpoint reports status only; the provider configures the entry endpoint before requests can be served.

## Organization identity and authorization {.section}

MaaS evaluates organization identity, group membership, the subscription, and the authorization policy for each application request. A subscription associates an organization, groups, and models. The association alone does not prove that a particular user is authorized to run inference. The user's token must also carry the subscribed group, and a policy must allow that group to reach that model.

For the identity, onboarding, and administration boundary, see Organization identity and access boundaries in Related information.

## Routing and destination selection {.section}

Authorization and routing are separate steps. MaaS performs the access checks; routing selects a destination among the sites that are eligible for the requested logical model. Publication does not by itself create an entry endpoint.

Routing does not select a destination based on the requesting organization. It selects an eligible site, and eligibility depends on the model, the configured geographic policy, the site's health, and authenticated connectivity.

Availability works at two layers, and they behave differently.

-   **The entry point** is a single gateway. It is a potential single point of failure: if that gateway is unavailable, the endpoint is unavailable, even when eligible destinations exist. Running more than one gateway behind a shared address is not supported in this release.
-   **Destination selection** does fail over. Candidates are ordered by the priority and weight you declare, then filtered by health, load, and latency. A request moves to the next eligible destination when the preferred one breaches a configured threshold. When no destination is eligible, the request gets a consistent unavailable response.

So losing a *site* is survivable as long as another eligible destination exists, while losing the *gateway* is not. Availability planning belongs at the gateway, not at the site count.

This release does not expose a per-destination eligibility status. To understand why a request reached a particular site, use the routing metrics in the provider console and the site's own model-serving tools.

## Readiness and inference health {.section}

`AIGridReady` reports grid component readiness. A published model deployment is confirmed by the `InferenceProvider` resource; inspect the Warning event on the source `LLMInferenceService` when publication fails. Neither signal confirms authorization, endpoint configuration, destination eligibility, or successful inference.

Check the four layers in order: grid readiness, publication, authorization, then serving health at the site. Grid readiness, publication events, routing metrics, and local serving status describe different parts of the same request path, and none of them substitutes for another.

## Additional resources

-   [Roles and responsibilities](ai-grid-governance-overview_3-6.md)
-   [Subscriptions and organization access](configure-provider-subscriptions-and-entitlements.md)
-   [Application access and destination authentication boundaries](ai-grid-access-and-destination-authentication_3-6.md)
-   [Troubleshoot authentication and entitlement failures](ai-grid-authentication-and-entitlement-failures_3-6.md)
-   [Known limits](ai-grid-known-limits_3-6.md)
