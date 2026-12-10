---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Troubleshoot grid and publication failures {#ai-grid-foundation-and-enrollment-failures}

Check the grid components, site enrollment, the publication opt-in, Gateway settings, and the source service event when a model deployment is not published.

Grid readiness and publication readiness do not establish that a site is receiving application traffic. They answer a narrower question: are the grid components working, and is the model deployment published? If a model deployment is missing from the grid, work through the checks below before looking anywhere else.

## Check grid readiness {#check_grid_readiness .section}

The `AIGridReady` condition reports grid component readiness only. If it is not ready, the grid operator or its custom resource definitions are not available on that cluster. Confirm that the `ai-grid` profile is installed and that the AI Gateway Operator version includes `aiGrid` support. A chart version on its own is not sufficient.

Do not install a separate grid operator to resolve this. The AI Gateway Operator manages the grid components; a second operator conflicts with it.

## Check site enrollment {#check_enrollment .section}

-   Confirm the site appears in the grid. A cluster in Red Hat Advanced Cluster Management inventory is not necessarily an enrolled site.
-   Confirm the site is reachable from its peers. Sites advertise addresses to peer sites, and an unreachable address blocks routing even when the site is enrolled.
-   If you manage the cluster with GitOps, confirm it is not pruning the `GridSite` resources that OpenShift AI discovers.

## Check publication prerequisites {#check_provider_publication_prerequisites .section}

1.  Confirm the namespace containing the `LLMInferenceService` is opted in with `grid.opendatahub.io/allowed` set to `"true"`.
2.  Confirm the service is attached to a Gateway and that the Gateway has a valid `grid.opendatahub.io/serving` annotation for the grid network.
3.  Confirm the annotation uses the network and credential references required by your version. Follow the version-specific credential setup and permission guidance.
4.  Confirm KServe reports the `LLMInferenceService` as usable and that the Gateway has a usable internal endpoint for it.

## Inspect the source service event {#inspect_the_source_service_event .section}

If publication fails, inspect the Warning event on the source `LLMInferenceService`. The event identifies the Gateway and includes the publication error. Correct the configuration the event describes, then confirm that an `InferenceProvider` resource appears for the service and Gateway.

An `InferenceProvider` resource confirms only that the deployment is available across sites. It does not confirm that Models-as-a-Service \(MaaS\) grants access to the model or that an entry endpoint exists; check those separately.

## Publication, routing, and serving are separate {#publication_routing_and_serving_boundaries .section}

Publication makes a model deployment available across sites. Routing decides which site serves a given request. Serving decides whether the model answers it. A failure in any one of them produces the same response to the application, so confirm which one is broken before changing configuration.

Grid signals do not report local inference health. For a deployment or runtime failure, use the model-serving diagnostics for that site.

## Additional resources

-   [Model-access symptoms and checks](troubleshoot-ai-grid-model-access.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
