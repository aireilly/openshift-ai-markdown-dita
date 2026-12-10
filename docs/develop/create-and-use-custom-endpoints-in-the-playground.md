---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create and use custom endpoints in the playground {#create-and-use-custom-endpoints-in-the-playground}

## Prerequisites

-   You have configured a playground for your project.
-   Your platform engineer has enabled the custom endpoints feature for your project. For more information, see [Enable custom endpoints for the playground](enable-custom-endpoints-for-the-playground.md).
-   You can create configmaps and secrets in your namespace.
-   If you are connecting to a model in another namespace, you have the internal API endpoint URL and an authorized access token.
-   If you are connecting to an external provider, you have the provider’s API endpoint URL and a valid API key.

## About this task

!!! important
    Custom endpoints is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

You can create custom endpoints to use models that are not deployed in your project namespace. With custom endpoints, you can access models deployed in another namespace on the same cluster, or models hosted by external third-party providers such as OpenAI, Anthropic, or AWS.

After you create a custom endpoint, the model is displayed on the **AI asset endpoints** page and is available for selection in the playground.

!!! warning
    When you connect to an external third-party provider, data from the responses API, including RAG context, MCP tool results, and user input, is sent outside your cluster. Ensure that your organization’s security policies allow this before creating an external endpoint.

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **AI asset endpoints**.

2.  Click **Create endpoint**.

3.  In the form, enter the following details:

    Model type
    :   Specifies the type of model:

        -   **Inferencing model**: Generates text responses. Used in the playground as a conversation model.
        -   **Embedding model**: Converts text to vectors. Used in RAG pipelines.
        -   **Transcription model**: Converts audio to text. Used for audio upload in the playground. When you select this type, the `audio-transcription` capability is automatically added. This model must expose an OpenAI-compatible audio/transcriptions API.
    Model capabilities
    :   Tag this model with its capabilities so users can identify what it supports. When you select the Transcription model type, the `audio-transcription` capability is automatically added. You can also add "Vision" or custom capabilities manually.

    Model ID
    :   Specifies the exact model identifier from your provider. This must match the provider’s model ID exactly.

    Display name
    :   Specifies a user-friendly name for the model, shown in tables and selectors instead of the model ID.

    Embedding dimensions
    :   For embedding models only. Specifies the output vector size for the embedding model.

    Endpoint URL
    :   Specifies the API endpoint for the model service. For a model in another namespace, use the internal cluster URL, for example `https://<service_name>.<namespace>.svc.cluster.local`. For an external provider, use the provider’s API URL.

    API key or token
    :   Specifies the API key or access token required to authenticate with the endpoint. The credential is stored as a Kubernetes Secret and is shared at the project level.

    Verify model
    :   Optional. Click to test connectivity and API compatibility. For transcription models, the platform sends a small silent audio clip to the endpoint and checks for a valid response.

    Use case
    :   Optional. Specifies what the model is best suited for, to help other users in the project identify the model’s purpose.

4.  Click **Create**.

    The custom endpoint is displayed on the **AI asset endpoints** page.

5.  Click **Add to Playground** to make the model available in the playground.

6.  To use the model, click **Try in Playground**, or select the model from the models dropdown in the playground.


## Verification

-   The custom endpoint is displayed on the **AI asset endpoints** page with the correct endpoint type.
-   You can select the model in the playground and receive inference responses.
