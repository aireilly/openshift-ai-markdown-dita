---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Perform vector operations with Qdrant {#performing-vector-operations-with-qdrant}

After configuring Qdrant as the vector store provider in OGX, you can perform vector operations by using the OpenAI-compatible Vector Stores API exposed by OGX. These operations include creating vector stores, adding documents, performing similarity search, and deleting vector stores. You interact with the OGX API rather than connecting directly to Qdrant. OGX manages collection creation, embedding generation, and query execution on your behalf.

## Prerequisites

-   You have installed and enabled the OGX Operator in OpenShift AI.
-   You have configured Qdrant as the vector store provider in your `OGXServer`.
-   You have an embedding model available through a configured inference provider.
-   You have network access to the OGX API endpoint.
-   You have installed the `jq` command-line utility.

    For installation instructions, see [jq](https://jqlang.org).

-   You have the `curl` command-line tool installed.

## Procedure

1.  Determine how you will access the OGX API.

    You can access the API from within the cluster or from outside the cluster.

    -   **In-cluster access**: Run the `curl` commands from a pod in the same project, or from a workstation that has network access to the OGX Service.
    -   **External access**: Expose the OGX Service by creating a Route, and then use the Route URL from your local workstation.

        For this procedure, set `OGX_URL` to the service or route root URL **without** the `/v1` suffix. The example commands append `/v1` as part of the endpoint path.

        For more information about API compatibility and base URL requirements, see

        [OGX overview](overview-of-ogx.md).

        **Example base URL for in-cluster access**

        ```bash
        OGX_URL="http://ogx-service:8321"
        ```

        **Example base URL for external access through a Route**

        ```bash
        OGX_URL="https://ogx-route.example.com"
        ```

2.  Create a vector store and capture its ID.

    ```bash
    CREATE_RESPONSE=$(curl -s -X POST "${OGX_URL}/v1/vector_stores" \
      -H "Content-Type: application/json" \
      -d '{
        "name": "my-rag-store",
        "embedding_model": "vllm/ibm-granite/granite-embedding-125m-english",
        "embedding_dimension": 768,
        "provider_id": "qdrant-remote"
      }')
    
    VECTOR_STORE_ID=$(echo "$CREATE_RESPONSE" | jq -r '.id')
    echo "Vector store ID: ${VECTOR_STORE_ID}"
    ```

    Ensure that the `VECTOR_STORE_ID` variable contains a valid value before continuing.

3.  Add files to a vector store.

    Upload files to the vector store for ingestion. OGX automatically splits the content into chunks, generates embeddings, and stores them in Qdrant.

    **Example using curl**

    ```bash
    FILE_RESPONSE=$(curl -s -X POST "${OGX_URL}/v1/vector_stores/${VECTOR_STORE_ID}/files" \
      -F "file=@/path/to/document.pdf" \
      -F "purpose=assistants")
    
    FILE_ID=$(echo "$FILE_RESPONSE" | jq -r '.id')
    echo "File ID: ${FILE_ID}"
    ```

4.  Query a vector store.

    Perform similarity search to retrieve relevant content from the vector store. The search query is converted into an embedding and compared with stored vectors in Qdrant.

    **Example using curl**

    ```bash
    curl -X POST "${OGX_URL}/v1/vector_stores/${VECTOR_STORE_ID}/search" \
      -H "Content-Type: application/json" \
      -d '{
        "query": "What is retrieval-augmented generation?",
        "max_results": 5
      }'
    ```

5.  Delete a vector store.

    Delete a vector store when it is no longer required. This removes the vector store and its associated data from Qdrant.

    **Example using curl**

    ```bash
    curl -X DELETE "${OGX_URL}/v1/vector_stores/${VECTOR_STORE_ID}"
    ```


## Verification

-   Creating a vector store returns a valid vector store ID.
-   File uploads complete successfully and are accepted by the API.
-   Search queries return results from the ingested content.
