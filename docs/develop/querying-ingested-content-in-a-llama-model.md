---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Query ingested content in a Llama model {#querying-ingested-content-in-a-llama-model}

You can use the OGX SDK in your Jupyter notebook to query ingested content by running retrieval-augmented generation \(RAG\) queries on content stored in your vector store. You can perform one-off lookups without setting up a separate retrieval service.

## Prerequisites

-   You have installed OpenShift 4.19 or newer.
-   You have enabled GPU support in OpenShift AI. This includes installing the Node Feature Discovery Operator and NVIDIA GPU Operator. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enabling NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).
-   If you are using GPU acceleration, you have at least one NVIDIA GPU available.
-   You have activated the OGX Operator in OpenShift AI.
-   You have deployed an inference model, for example, the **llama-3.2-3b-instruct** model.
-   You have created a `OGXServer` instance with:
    -   PostgreSQL configured as the metadata store.
    -   An embedding model configured, preferably as a remote embedding provider.
-   You have created a workbench within a project and opened a running Jupyter notebook.
-   You have installed `ogx_client` version 1.0.0 or later in your workbench environment.
-   You have already ingested content into a vector store.

!!! note
    This procedure requires that content has already been ingested into a vector store. If no content is available, RAG queries return empty or non-contextual responses.

## Procedure

1.  In a new notebook cell, install the client:

    ```python
    %pip install -q ogx_client
    ```

2.  Import `OgxClient`:

    ```python
    from ogx_client import OgxClient
    ```

3.  Create a client instance:

    ```python
    # Use the OGX service or route URL that is reachable from the workbench.
    # Do not append /v1 when using ogx_client.
    client = OGXClient(base_url="<ogx-base-url>")
    ```

4.  List available models:

    ```python
    models = client.models.list()
    ```

5.  Select an LLM. If you plan to register a new vector store, also capture an embedding model:

    ```python
    model_id = next(m.identifier for m in models if m.model_type == "llm")
    
    embedding = next((m for m in models if m.model_type == "embedding"), None)
    if embedding:
        embedding_model_id = embedding.identifier
        embedding_dimension = int(embedding.metadata.get("embedding_dimension", 768))
    ```

6.  If you do not already have a vector store ID, register a vector store \(choose one\):

    **Option 1: Remote Milvus \(recommended for production\)**

    ```python
    vector_store = client.vector_stores.create(
        name="my_remote_milvus",
        extra_body={
            "embedding_model": embedding_model_id,
            "embedding_dimension": embedding_dimension,
            "provider_id": "milvus-remote",
        },
    )
    vector_store_id = vector_store.id
    ```

    Ensure your `OGXServer` sets `MILVUS_ENDPOINT` \(gRPC port 19530\) and `MILVUS_TOKEN`.

    **Option 2: Remote PostgreSQL with pgvector**

    ```python
    vector_store = client.vector_stores.create(
        name="my_pgvector_store",
        extra_body={
            "embedding_model": embedding_model_id,
            "embedding_dimension": embedding_dimension,
            "provider_id": "pgvector",
        },
    )
    vector_store_id = vector_store.id
    ```

    Ensure the pgvector provider is enabled in your `OGXServer` and that the PostgreSQL instance has the pgvector extension installed. This option is suitable for production-grade RAG workloads that require durability and concurrency.

7.  If you already have a vector store, set its identifier:

    ```python
    # vector_store_id = "<existing-vector-store-id>"
    ```

8.  Query without using a vector store:

    ```python
    system_instructions = """You are a precise and reliable AI assistant.
    Use retrieved context when it is available.
    If nothing relevant is found, say so clearly."""
    
    query = "How do you do great work?"
    
    response = client.responses.create(
        model=model_id,
        input=query,
        instructions=system_instructions,
    )
    
    print(response.output_text)
    ```

9.  Query by using the Responses API with file search:

    ```python
    response = client.responses.create(
        model=model_id,
        input=query,
        instructions=system_instructions,
        tools=[
            {
                "type": "file_search",
                "vector_store_ids": [vector_store_id],
            }
        ],
    )
    
    print(response.output_text)
    ```

    !!! note
        When you include the `file_search` tool with `vector_store_ids`, OGX retrieves relevant chunks from the specified vector store and provides them to the model as context for the response.


## Verification

-   The notebook returns a response without vector stores and a context-aware response when vector stores are enabled.
-   No errors appear, confirming successful retrieval and model execution.
