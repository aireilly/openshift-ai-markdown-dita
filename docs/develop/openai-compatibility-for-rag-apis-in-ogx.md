---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# OpenAI compatibility for RAG APIs in OGX {#openai-compatibility-for-rag-apis-in-ogx}

OpenShift AI supports OpenAI-compatible request and response schemas for OGX retrieval-augmented generation \(RAG\) workflows. This compatibility allows you to use OpenAI clients, tools, and schemas with OGX for managing files, vector stores, and executing RAG queries through the Responses API.

OpenAI compatibility enables the following capabilities:

-   You can use OpenAI SDKs and tools with OGX by pointing the client to the OGX OpenAI-compatible API path.
-   You can manage files and vector stores by using OpenAI-compatible endpoints and invoke RAG workflows by using the Responses API with the `file_search` tool.

When configuring clients, the required `base_url` depends on the SDK that you use:

-   **OpenAI SDKs** When you use an OpenAI-compatible SDK \(for example, the OpenAI Python client\), you must include the `/v1` path suffix in the base URL. For example:

    ```
    `\http://ogx-service:8321/v1`
    ```

-   **OGX SDK \(`ogx_client`\)** When you use the native OGX SDK, set the base URL to the OGX service endpoint without the `/v1` suffix. The SDK automatically appends the correct API paths. For example:

    ```
    `\http://ogx-service:8321`
    ```


!!! important
    When you use OpenAI-compatible SDKs or send raw HTTP requests to OGX, always include the `/v1` path suffix in the base URL.

    Using the service endpoint without `/v1` results in request failures.

## Additional resources

-   [OpenAI API compatibility in OGX](https://ogx-ai.github.io/docs/providers/openai)
-   [OpenAI API reference](https://platform.openai.com/docs/api-reference/introduction)
-   [OGX Python client API](https://github.com/ogx-ai/ogx-client-python)
