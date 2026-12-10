---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# AI grid concepts {#ai-grid-concepts}

Review the terms for the grid, provider publication, organization access, and inference routing.

An AI grid connects OpenShift AI clusters so that a model deployment on one cluster can be published and consumed on others. Identity, subscriptions, and usage records stay under one policy. This topic defines the terms the rest of the guide uses.

## AI grid and sites {#grid .section}

An **AI grid** is a set of OpenShift AI clusters that share one model-access control plane. In the product it is a `GridNetwork` resource.

A **site** is one OpenShift AI cluster that participates in the grid. In the product it is a `GridSite` resource. A model runs on the cluster where it is deployed, so requests are served from a site rather than from the grid as a whole.

**Enrollment** is the act of admitting a cluster to the grid. It uses an invitation \(`SiteInvite`\) and, once complete, the grid reports readiness through the `AIGridReady` condition.

The grid does not deploy models, create clusters, or grant access to users. It is the environment those operations happen in.

## Provider publication {#publication .section}

**Provider publication** makes an already configured model service available to the sites you name. In the product it is an `InferenceProvider` resource that declares which sites can reach the model.

Publication does three limited things and no more: it does not deploy the model, it does not grant Models-as-a-Service \(MaaS\) access, and it does not create a cross-site entry endpoint. The model must already be deployed and serving on its cluster before you publish it.

## Access roles {#roles .section}

Three access roles govern who can do what. An access role is a set of responsibilities, not a person: one role is often held by several people or teams. These are not site roles; a site role describes what a cluster does in the grid and is covered in Sites and stable model endpoints.

-   **Provider** — the organization that operates the AI grid. It enrolls sites, publishes model deployments, onboards organizations, and federates each organization's identity provider. It may be a telecommunications company, a cloud or neocloud provider, a sovereign operator, or an internal platform team serving other parts of the same business.
-   **Organization admin** — manages which people in one organization can use the subscribed models, by maintaining group membership in that organization's identity provider or broker.
-   **Organization user** — discovers the models available to their groups, creates an API key, and sends inference requests. An application is not a role; it holds a credential issued on behalf of an organization user.

## Organizations and subscriptions {#organizations .section}

An **organization** is the customer entity and the access boundary. Access to subscriptions and model entitlements is scoped to an organization, and in the current design each user belongs to one organization at a time.

A **subscription** is what the provider creates to grant access. It names an organization, a priority, the groups allowed to use the service, the models those groups can reach, and a per-model token limit. The subscription is the unit of onboarding — there is no per-user grant.

**Models-as-a-Service \(MaaS\)** is the access governance layer that enforces subscriptions. It is separate from the grid: the grid makes a model reachable across sites, and MaaS decides who may call it.

The **MaaS Portal** is the browser interface where an organization admin reviews subscriptions, groups, models, and displayed limits in the **Model Access** view. A user creates an API key there. The Model Access view is read-only and does not show group members or allow subscription changes.

## Entry endpoints and destinations {#routing .section}

An **entry endpoint** is the single model-addressable address an application calls. A **destination** is a site that is eligible to serve a given request. Eligibility depends on four conditions: the site serves the requested logical model, the configured geographic policy permits it, the site is healthy, and authenticated connectivity to it is available.

Requests are routed from the entry endpoint to an eligible destination by your configured order — geographic preference, priority, and observed load or latency. When no destination is eligible, the application receives a consistent "service unavailable" response. A request is never routed to a destination that violates geographic, health, or access requirements.

Routing is a separate capability from publication. Publication makes a model available across sites; it does not by itself create an entry endpoint.

## Usage records {#usage .section}

Every inference request is recorded at the site that served it, attributed to the organization and the model, and stored at the hub. The provider sees usage across all organizations; an organization admin sees usage scoped to their own organization. Totals are best effort: they are not billing-grade and are not authoritative chargeback data.

## Additional resources

-   [Sites and stable model endpoints](connect-serving-sites-to-a-stable-model-endpoint.md)
