---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Sites and stable model endpoints {#connect-serving-sites-to-a-stable-model-endpoint}

Understand how a logical model keeps one endpoint while the sites that serve it change.

## What enrollment does {#serving_site_enrollment .section}

A site is enrolled after the grid components and the site's dependencies are ready. Confirm the network, identity, and service conditions in [Requirements for enrolling a site](ai-grid-foundation-prerequisites-and-dependencies_3-6.md) first: several of them cannot be fixed after enrollment. The grid operator maintains provider state and routing information for enrolled sites.

Enrollment does not copy model weights and does not create a model-serving workload. The site remains responsible for its own deployment and inference path, and a site that is healthy in the grid can still have an unhealthy model.

## Site roles {#site_roles .section}

A site's role describes what the cluster contributes to the grid. A site with the **ingress** role provides the Models-as-a-Service \(MaaS\) entry point: applications sign in and send requests there, and access is authorized at that site before the request is routed. An ingress site serves no local models. A site with the **inference** role serves the model deployments that are published to the grid. A single cluster can hold both roles, which is the case when the hub also serves the models that the grid routes to.

The role is fixed when the site joins the grid. The console reports the role a site holds and can fill in a role that has not been recorded, but it does not change a role that is already set. This matters because the grid places work by role: subscriptions depend on an ingress site for the entry point, and model placements depend on inference sites. If a cluster must take a different role, plan the change as a replacement site rather than as an edit: enroll the new site, move the work to it, then drain and remove the old one.

Because the role cannot change later, the role decides which prerequisites apply to the site before you enroll it. The role-specific conditions are below; the conditions that apply to every site are in [Requirements for enrolling a site](ai-grid-foundation-prerequisites-and-dependencies_3-6.md).

-   **Ingress** — MaaS runs on the site, the MaaS Portal and the entry point are reachable by the users of every subscribed organization, and the shared OIDC configuration and the organization's federated identity provider are in place.
-   **Inference** — KServe and the AI Gateway Operator run on the site, GPU capacity is sized for the models that the site serves, each model deployment is attached to a Gateway with a usable internal endpoint, and the grid has the model-client credential that it uses to reach the model.

## Logical model identity {#logical_model_identity .section}

A logical model is a name an application can address that may be served by several deployments on several sites. For an `LLMInferenceService` attached to a configured Gateway, the model controller publishes a cluster-scoped `InferenceProvider` when two conditions hold. The service namespace must be labelled `grid.opendatahub.io/allowed: "true"` and KServe must report a usable internal endpoint for the Gateway.

The Gateway carries a `grid.opendatahub.io/serving` JSON annotation that identifies the grid network and the credential namespace, service account, and token Secret; it can also carry site labels. You provision the service account and token Secret; the grid custom resource definitions are installed separately. Namespace-label and Gateway-annotation changes are reconciled without restarting the model controller.

Publication does not associate the deployment with a logical model. A provider explicitly associates each participating deployment with the same logical model before applications can use it as a shared model. Publication also does not prove that deployments on different sites are equivalent: confirming that every deployment is suitable for the logical model is the provider's responsibility.

## Why the endpoint is stable {#stable_model_endpoint .section}

The endpoint addresses the logical model rather than a particular site. A request is evaluated against the configured access and destination policies and then forwarded to an eligible deployment on an eligible site.

Applications keep using the same model-addressable endpoint when a site is added or removed. Applications use a single credential and do not select a destination, so destination changes are not application changes.

## Remove a site {#remove_serving_site .section}

Drain a site before you remove it. Draining stops new requests from being sent to it and lets in-progress requests complete before cleanup.

Removing a site does not change the application endpoint. Requests continue only while another eligible destination for the logical model exists.

## Additional resources

-   [Enroll a site into the grid](publish-serving-sites-as-ai-grid-providers.md)
-   [AI grid concepts](ai-grid-concepts.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
