---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure Qdrant for OGX {#using-qdrant-in-ogx_qdrant}

Qdrant is a supported remote vector store provider for OGX in OpenShift AI. You can deploy Qdrant in your OpenShift project or connect to an existing Qdrant instance, and configure OGX to use Qdrant for retrieval-augmented generation \(RAG\) workloads.

To use Qdrant with OGX, complete the following tasks:

-   Review how Qdrant integrates with OGX.
-   Deploy a Qdrant instance or connect to an existing deployment.
-   Configure your `OGXServer` to use Qdrant as the vector store provider.
-   Perform vector operations through the OpenAI-compatible Vector Stores API.
