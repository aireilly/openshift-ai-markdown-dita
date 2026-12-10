---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure a model deployment for publication {#configure-serving-deployment-for-ai-grid-publication}

Opt in a supported LLMInferenceService and configure its Gateway so the model deployment is published to the sites you name.

## Prerequisites

-   The cluster is enrolled as a site and the `AIGridReady` condition is ready.
-   An `LLMInferenceService` is attached to a Gateway, and KServe reports a usable internal endpoint for that Gateway.
-   The AI Gateway Operator version includes `aiGrid` support. Chart version 3.6.0 alone is not sufficient.
-   You have the version-specific credential and permission guidance for the model-client service account and token Secret.

## About this task

Publication makes a model deployment that is already serving on its cluster available to other sites. It does not deploy the model, and the deployment must be healthy before you publish it.

## Procedure

1.  Label the namespace that contains the `LLMInferenceService` with `grid.opendatahub.io/allowed` set to `"true"`.

2.  Configure the Gateway `grid.opendatahub.io/serving` annotation with the grid network and the credential references that your release requires.

    Site labels are optional. Follow the version-specific credential and permission guidance for the model-client service account and token Secret.

3.  Verify that an `InferenceProvider` resource appears for the service and Gateway.

    If the resource does not appear, inspect the Warning event on the source `LLMInferenceService` and correct the source configuration. See Troubleshoot grid and publication failures in Related information.

4.  Confirm the Gateway status and the local model health at the site.

    Publication reports that the deployment is available across sites. It does not report that the model is answering requests; check model health at the site that serves it.

5.  Repeat for each model deployment that the site should serve.


## Verification

Each opted-in model deployment is published as an inference provider that the named sites can reach.

Publication does not create an entry endpoint and does not configure Models-as-a-Service \(MaaS\) access. Configure MaaS access through a subscription and create the entry endpoint separately before you send inference requests. Applications use one credential and do not select a destination.

Before you present deployments from different sites as one logical model, verify that they serve the same model and version. Publication does not perform this comparison, and it does not create a deployment or prove that deployments on different sites are equivalent.

!!! restriction
    Publication and site labels do not enforce geographic routing or data residency. Geographic policy is applied when requests are routed.

## Additional resources

-   [Troubleshoot grid and publication failures](ai-grid-foundation-and-enrollment-failures_3-6.md)
-   [Behavior and limits](model-access-behavior-and-limits.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
