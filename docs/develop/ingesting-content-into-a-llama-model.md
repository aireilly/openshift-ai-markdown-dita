---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Ingest content into a Llama model {#ingesting-content-into-a-llama-model}

You can quickly customize and prototype retrievable content by uploading a document and adding it to a vector store from inside a Jupyter notebook. This approach avoids building a separate ingestion pipeline. By using the OGX SDK, you can ingest documents into a vector store and enable retrieval-augmented generation \(RAG\) workflows.

## Prerequisites

-   You have installed OpenShift 4.19 or newer.
-   You have deployed a Llama 3.2 model with a vLLM model server.
-   You have created a `OGXServer` instance.
-   You have configured a PostgreSQL database for OGX metadata storage.
-   You have configured an embedding model:
    -   **Recommended:** You have configured a remote embedding model by using environment variables in the `OGXServer`.
-   You have created a workbench within a project.
-   You have opened a Jupyter notebook and it is running in your workbench environment.
-   You have installed `ogx_client` version 1.0.0 or later in your workbench environment.
-   You have installed `requests` in your workbench environment. This is required for downloading example documents.
-   If you use a remote vector store or remote embedding model, your environment has network access to those services through OpenShift.

## Procedure

1.  In a new notebook cell, install the client:

    ```python
    %pip install ogx_client
    ```

2.  Install the `requests` library if it is not already available:

    ```python
    %pip install requests
    ```

3.  Import `OGXClient` and create a client instance:

    ```python
    from ogx_client import OGXClient
    client = OGXClient(base_url="<ogx-base-url>")
    ```

4.  List the available models:

    ```python
    models = client.models.list()
    ```

5.  Verify that the list includes:

    -   At least one LLM model.
    -   At least one embedding model.

        ```python
        models = [Model(identifier='llama-32-3b-instruct', model_type='llm', provider_id='vllm-inference'),
         Model(identifier='nomic-embed-text-v1-5', model_type='embedding', metadata={'embedding_dimension': 768})]
        ```

6.  Select one LLM and one embedding model:

    ```python
    model_id = next(m.identifier for m in models if m.model_type == "llm")
    
    embedding_model = next(m for m in models if m.model_type == "embedding")
    embedding_model_id = embedding_model.identifier
    embedding_dimension = int(embedding_model.metadata["embedding_dimension"])
    ```

7.  \(Optional\) Create a vector store. Skip this step if you already have one.

    !!! note
        Provider IDs can differ between interfaces. In the Python SDK, you typically use the provider name directly \(for example, `provider_id: "pgvector"`\). In some CLI tools and examples, remote providers might use a prefixed identifier \(for example, `--vector-db-provider-id remote-pgvector`\). Use the provider ID format that matches the interface you are using.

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

    Ensure your `OGXServer` is configured with `MILVUS_ENDPOINT` and `MILVUS_TOKEN`.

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

    Ensure that the pgvector provider is enabled in your `OGXServer` and that the PostgreSQL instance has the pgvector extension installed.

8.  If you already have a vector store, set its identifier:

    ```python
    # vector_store_id = "<existing-vector-store-id>"
    ```

9.  Download a PDF, upload it to OGX, and add it to your vector store:

    ```python
    import requests
    
    pdf_url = "https://www.federalreserve.gov/aboutthefed/files/quarterly-report-20250822.pdf"
    filename = "quarterly-report-20250822.pdf"
    
    response = requests.get(pdf_url)
    response.raise_for_status()
    
    with open(filename, "wb") as f:
        f.write(response.content)
    
    with open(filename, "rb") as f:
        file_info = client.files.create(
            file=(filename, f),
            purpose="assistants",
        )
    
    vector_store_file = client.vector_stores.files.create(
        vector_store_id=vector_store_id,
        file_id=file_info.id,
        chunking_strategy={
            "type": "static",
            "static": {
                "max_chunk_size_tokens": 800,
                "chunk_overlap_tokens": 400,
            },
        },
    )
    
    print(vector_store_file)
    ```


## Verification

-   The call to `client.vector_stores.files.create()` succeeds and returns metadata for the ingested file.
-   The vector store contains indexed chunks associated with the uploaded document.
-   Subsequent RAG queries can retrieve content from the vector store.
