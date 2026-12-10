---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Custom evaluation data, providers, and collections {#custom-evaluation-data-providers-and-collections}

Define custom data sources, providers, and benchmark collections in EvalHub to evaluate models against proprietary datasets and domain-specific criteria that built-in evaluation suites do not cover.

Standard benchmarks measure general-purpose capabilities such as reasoning, knowledge, and safety. Teams working in specialized domains often need to test models against proprietary data, enforce organization-specific pass criteria, or integrate evaluation frameworks not included with EvalHub.

To adapt evaluation workflows to your domain’s specific requirements, you can extend the stack to do the following:

Tailor evaluation suites
:   Group benchmarks from multiple providers into custom collections with per-benchmark weights, thresholds, and pass criteria aligned to your quality standards.

Evaluate with proprietary data
:   Load test datasets from S3-compatible storage into evaluation job pods so that you can benchmark models against your own data.

Integrate domain-specific frameworks
:   Register custom providers backed by your own container images, or write custom adapters using the EvalHub Python SDK to integrate evaluation frameworks specific to your domain.

## How evaluation customization works in OpenShift AI {#_how_evaluation_customization_works_in_openshift_ai .section}

EvalHub separates evaluation logic into providers, benchmarks, and collections. You can extend each layer independently:

-   Review built-in collections and providers to determine whether existing suites meet your needs.
-   Create custom collections that group benchmarks with per-benchmark weights and pass criteria tailored to your quality gates.
-   Configure S3 storage references to load proprietary test datasets into evaluation pods at runtime.
-   Register custom providers by using the API for tenant-scoped providers, or by using labeled ConfigMaps for cluster-wide providers.
-   Write a custom evaluation adapter by implementing the `FrameworkAdapter` interface and packaging it as a UBI9 container image.
