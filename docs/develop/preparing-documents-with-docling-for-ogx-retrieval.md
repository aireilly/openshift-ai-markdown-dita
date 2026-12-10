---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prepare documents with Docling for OGX retrieval {#preparing-documents-with-docling-for-ogx-retrieval}

You can transform your source documents with a Docling-enabled pipeline and ingest the output into a OGX vector store by using the OGX SDK. This modular approach separates document preparation from ingestion while still enabling an end-to-end, retrieval-augmented generation \(RAG\) workflow.

## Prerequisites

-   You have installed OpenShift 4.19 or newer.
-   You have enabled GPU support in OpenShift AI. This includes installing the Node Feature Discovery operator and NVIDIA GPU Operators. For more information, see [Installing the Node Feature Discovery operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enabling NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).
-   You have logged in to the OpenShift web console.
-   You have a project and access to pipelines in the OpenShift AI dashboard.
-   You have created and configured a pipeline server within the project that contains your workbench.
-   You have activated the OGX Operator in OpenShift AI.
-   You have deployed an inference model, for example, the **llama-3.2-3b-instruct** model.
-   You have configured a OGX deployment by creating a `OGXServer` instance to enable RAG functionality.
-   You have created a workbench within a project.
-   You have opened a Jupyter notebook and it is running in your workbench environment.
-   You have installed the `ogx-client` version 0.3.1 or later in your workbench environment.
-   You have installed local object storage buckets and created connections, as described in [Add a connection to your project](adding-a-connection-to-your-project.md).
-   You have compiled to YAML a pipeline that includes a Docling transform, either one of the RAG demo samples or your own custom pipeline.
-   Your project quota allows between 500 millicores \(0.5 CPU\) and 4 CPU cores for the pipeline run.
-   Your project quota allows from 2 GiB up to 6 GiB of RAM for the pipeline run.
-   If you are using GPU acceleration, you have at least one NVIDIA GPU available.

## About this task

The pipeline registers a vector store and downloads the source PDFs, then splits them for parallel processing and converts each batch to Markdown with Docling. It generates embeddings from the Markdown and stores them in the vector store, making the documents searchable through OGX.

## Procedure

1.  In a new notebook cell, install the client:

    ```python
    %pip install -q ogx-client
    ```

2.  In a new notebook cell, import `OgxClient`:

    ```python
    from ogx_client import OgxClient
    ```

3.  In a new notebook cell, assign your deployment endpoint to the `base_url` parameter to create a `OgxClient` instance:

    ```python
    client = OgxClient(base_url="http://<ogx-service>:8321")
    ```

    !!! note
        `OgxClient` requires the service root without the `/v1` path suffix. For example, use [`http://ogx-service:8321`](http://ogx-service:8321).

        The `/v1` suffix is required only when you use OpenAI-compatible SDKs or send raw HTTP requests to the OpenAI-compatible API surface.

4.  List the available models:

    ```python
    models = client.models.list()
    ```

5.  Select the first LLM and the first embedding model:

    ```python
    model_id = next(m.identifier for m in models if m.model_type == "llm")
    embedding_model = next(m for m in models if m.model_type == "embedding")
    embedding_model_id = embedding_model.identifier
    embedding_dimension = int(embedding_model.metadata.get("embedding_dimension", 768))
    ```

6.  Register a vector store \(choose one option\). Skip this step if your pipeline registers the store automatically.

    **Remote Milvus**

    ```python
    vector_store_name = "my_remote_db"
    vector_store = client.vector_stores.create(
        name=vector_store_name,
        extra_body={
            "embedding_model": embedding_model_id,
            "embedding_dimension": embedding_dimension,
            "provider_id": "milvus-remote",  # remote Milvus provider
        },
    )
    vector_store_id = vector_store.id
    print(f"Registered remote Milvus DB: {vector_store_id}")
    ```

    Ensure your `OGXServer` includes `MILVUS_ENDPOINT` and `MILVUS_TOKEN` \(gRPC `:19530`\).

    !!! important
        If you are using the sample Docling pipeline from the RAG demo repository, the pipeline registers the vector store automatically and you can skip the previous step. If you are using your own pipeline, you must register the vector store yourself.

7.  In the OpenShift web console, import the YAML file containing your Docling pipeline into your project, as described in [Importing a pipeline](importing-a-pipeline.md).

8.  Create a pipeline run to execute your Docling pipeline, as described in [Executing a pipeline run](executing-a-pipeline-run.md). The pipeline run inserts your PDF documents into the vector store. If you run the Docling pipeline from the [RAG demo samples repository](https://github.com/opendatahub-io/rag/tree/main/demos/kubeflow-pipelines/pdf-conversion), you can optionally customize the following parameters before starting the pipeline run:

    -   `base_url`: The base URL to fetch PDF files from.
    -   `pdf_filenames`: A comma-separated list of PDF filenames to download and convert.
    -   `num_workers`: The number of parallel workers.
    -   `vector_store_id`: The vector store identifier.
    -   `service_url`: The Milvus service URL.
    -   `embed_model_id`: The embedding model to use.
    -   `max_tokens`: The maximum tokens for each chunk.
    -   `use_gpu`: Enable or disable GPU acceleration.

## Verification

1.  In your Jupyter notebook, query the LLM with a question that relates to the ingested content:

    ```python
    system_instructions = """You are a precise and reliable AI assistant.
    Use retrieved context when it is available.
    If nothing relevant is found in the available files, say so clearly."""
    
    prompt = "What can you tell me about the birth of word processing?"
    
    # Query using the Responses API with file search
    response = client.responses.create(
        model=model_id,
        input=prompt,
        instructions=system_instructions,
        tools=[
            {
                "type": "file_search",
                "vector_store_ids": [vector_store_id],
            }
        ],
    )
    
    print("Answer (with vector stores):")
    print(response.output_text)
    ```

2.  Query chunks from the vector store:

    ```python
    query_result = client.vector_io.query(
        vector_store_id=vector_store_id,
        query="word processing",
    )
    print(query_result)
    ```

    -   The pipeline run completes successfully in your project.
    -   Document embeddings are stored in the vector store and are available for retrieval.
    -   No errors or warnings appear in the pipeline logs or your notebook output.
