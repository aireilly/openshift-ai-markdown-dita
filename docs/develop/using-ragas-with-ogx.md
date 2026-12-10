---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Using Ragas with OGX {#using-ragas-with-ogx}

You can use the Ragas \(Retrieval-Augmented Generation Assessment\) evaluation provider with OGX to measure the quality of your Retrieval-Augmented Generation \(RAG\) workflows in OpenShift AI. Ragas integrates with the OGX evaluation API to compute metrics such as faithfulness, answer relevancy, and context precision for your RAG workloads.

OGX exposes evaluation providers as part of its API surface. When you configure Ragas as a provider, the OGX server sends RAG inputs and outputs to Ragas and records the resulting metrics for later analysis.

Ragas evaluation with OGX in OpenShift AI supports the following deployment modes:

-   **Inline provider** for development and small-scale experiments.
-   **Remote provider** for production-scale evaluations that run as OpenShift AI AI pipelines.

You choose the mode that best fits your workflow:

-   Use the inline provider when you want fast, low-overhead evaluation while you iterate on prompts, retrieval configuration, or model choices.
-   Use the remote provider when you need to evaluate large datasets, integrate with CI/CD pipelines, or run repeated benchmarks at scale.
