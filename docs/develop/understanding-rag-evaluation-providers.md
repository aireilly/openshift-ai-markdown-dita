---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# RAG evaluation providers {#understanding-rag-evaluation-providers}

OGX supports pluggable evaluation providers that measure the quality and performance of Retrieval-Augmented Generation \(RAG\) pipelines. Evaluation providers assess how accurately, faithfully, and relevantly the generated responses align with the retrieved context and the original user query. Each provider implements its own metrics and evaluation methodology. You can enable a specific provider through the configuration of the `OGXServer` custom resource.

OpenShift AI supports the following evaluation providers:

-   **Ragas**: A lightweight, Python-based framework that evaluates factuality, contextual grounding, and response relevance.
-   **AutoRAG**: Automatically optimize RAG configurations for your documents.
-   **TrustyAI**: A Red Hat framework that evaluates explainability, fairness, and reliability of model outputs.

Evaluation providers operate independently of model serving and retrieval components. You can run evaluations asynchronously and aggregate results for quality tracking over time.

## Additional resources

-   [AutoRAG overview](autorag-overview.dita)
