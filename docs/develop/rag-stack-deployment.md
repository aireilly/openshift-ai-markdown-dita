---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# RAG stack deployment {#rag-stack-deployment}

A RAG stack connects OGX to a vector store and an inference model so that you can work with domain-specific documents during inference.

!!! important
    This feature is currently available in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

As an AI engineer or data scientist, you can deploy a Retrieval-Augmented Generation \(RAG\) stack in a project in OpenShift AI. The stack connects an OGX server to a vector store so that you can ingest, embed, and query domain-specific documents during inference.

Before you begin, ensure that a platform administrator has activated the OGX Operator, configured a vector store, and deployed an inference model in OpenShift AI.

To deploy the RAG stack in a project, complete the following tasks:

-   Create a `OGXServer` instance to enable RAG functionality. This action connects OGX to the configured vector store and the inference model.
-   Ingest domain data into the configured vector store by running Docling in an AI pipeline or Jupyter notebook. This process keeps the embeddings synchronized with the source data.
-   Query the ingested content.
