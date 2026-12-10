---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# OGX overview {#overview-of-ogx}

OGX is a unified AI runtime environment designed to simplify the deployment and management of generative AI workloads on OpenShift AI. It is optimized for retrieval-augmented generation \(RAG\) and agent-based AI workflows.

**OGX concepts**

-   **OGX Operator** Installs and manages OGX server instances in OpenShift AI, handling lifecycle operations such as deployment, scaling, and updates.
-   **The `run.yaml` file** Defines which APIs are enabled and how backend providers are configured for a OGX server. Red Hat ships a default `run.yaml` that supports common deployment scenarios. You can provide a custom `run.yaml` to enable advanced workflows or integrate additional providers.
-   **`OGXServer` custom resource** Declares the runtime configuration for a OGX server, including model providers, embedding configuration, vector storage, and persistence settings.

OpenShift AI includes an OGX Distribution that runs the OGX server in a containerized environment.

OGX includes the following core components:

-   **Integration with OpenShift AI** Uses the `OGXServer` custom resource to simplify configuration and deployment of AI workloads.
-   **Inference model connections** Acts as a proxy between OGX APIs and model inference servers, such as vLLM deployments.
-   **Embedding generation** Generates vector embeddings used for retrieval. In OpenShift AI 3.2, remote embedding models are the recommended and default option for production deployments. Inline embedding models remain available for development and testing scenarios.
-   **Vector storage** Stores and indexes embeddings by using supported vector databases, such as Milvus or PostgreSQL with the pgvector extension.
-   **Metadata persistence** Stores vector store metadata, file references, and configuration state. In OpenShift AI 3.2, PostgreSQL is the default backend for production-grade deployments.
-   **Retrieval workflows** Manages ingestion, chunking, embedding, and similarity search to support RAG workflows.
-   **Agentic workflows** Enables agent-based interactions through supported APIs, such as OpenAI-compatible Responses and Chat Completions.

For information about deploying OGX in OpenShift AI, see *Deploying a RAG stack in a project*.

!!! note
    On IBM Z and IBM LinuxONE \(`s390x`\), OGX is supported for inference functionality only.

    OGX is supported on IBM Power \(`ppc64le`\) with limited functionality:

    -   The GenAI playground is supported and available on the IBM Power architecture.
    -   `milvus-lite` is supported and available as a vector store option on the IBM Power architecture.
    -   `PostgreSQL` with the `pgvector` extension is supported on the IBM Power architecture. The verified image can be found in the IBM Container Registry at `icr.io/ppc64le-oss/pgvector-ppc64le`.

<related-links>
&#10;    <link format="html" href="https://access.redhat.com/articles/rhoai-supported-configs-3.x" scope="external">&#10;      <linktext>Supported Configurations for 3.x</linktext>&#10;    </link>&#10;    <link format="html" href="https://access.redhat.com/support/offerings/techpreview/" scope="external">&#10;      <linktext>Technology Preview Features Support Scope</linktext>&#10;    </link>&#10;    <link href="deploy-a-rag-stack-in-a-project.md" format="markdown">&#10;      <linktext>Deploying a RAG stack in a project</linktext>&#10;    </link>&#10;    <link format="html" href="https://github.com/ogx-ai/ogx-demos" scope="external">&#10;      <linktext>OGX demos repository</linktext>&#10;    </link>&#10;    <link format="html" href="https://github.com/ogx-ai/ogx-k8s-operator" scope="external">&#10;      <linktext>OGX Kubernetes Operator</linktext>&#10;    </link>&#10;    <link format="html" href="https://ogx-ai.github.io/" scope="external">&#10;      <linktext>OGX documentation</linktext>&#10;    </link>&#10;  
</related-links>
