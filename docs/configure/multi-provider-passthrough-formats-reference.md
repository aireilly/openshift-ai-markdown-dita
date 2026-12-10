---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Supported API formats and passthrough behavior for external models {#multi-provider-passthrough-formats-reference}

You can configure the API format for external models in Models-as-a-Service \(MaaS\) to control whether the gateway translates or passes through inference requests. The passthrough behavior for the `messages` and `openai-responses` formats is a Technology Preview feature. Routing external models with the default `openai-chat` format uses translation and is not affected by the Technology Preview scope. The following tables describe the supported API formats, their passthrough eligibility, authentication requirements, and known limitations.

!!! important
    Multi-provider API passthrough is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Format detection {#_format_detection .section}

The gateway detects the client’s API format from the request path suffix. The following table maps request path suffixes to the detected format name used internally by the gateway.

**Request path to detected format mapping**

<table>
<thead>
<tr><th>Request path suffix</th><th>Detected format</th><th>API type</th></tr>
</thead>
<tbody>
<tr><td><p><code>/v1/chat/completions</code></p></td><td><p><code>openai-chat</code></p></td><td><p>OpenAI Chat Completions</p></td></tr>
<tr><td><p><code>/v1/messages</code></p></td><td><p><code>messages</code></p></td><td><p>Anthropic Messages</p></td></tr>
<tr><td><p><code>/v1/responses</code></p></td><td><p><code>openai-responses</code></p></td><td><p>OpenAI Responses</p></td></tr>
<tr><td><p>Unrecognized path</p></td><td><p>Not detected</p></td><td><p>Returns <code>400 Bad Request</code></p></td></tr>
</tbody>
</table>

## apiFormat field values {#_apiformat_field_values .section}

The `apiFormat` field on the `ExternalProviderRef` in the `ExternalModel` custom resource determines the output format for the provider. The following table lists the supported values and their passthrough eligibility.

**apiFormat values and passthrough eligibility**

<table>
<thead>
<tr><th>apiFormat value</th><th>Provider output format</th><th>Passthrough eligible</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td><p><code>openai-chat</code></p></td><td><p>OpenAI Chat Completions</p></td><td><p>No</p></td><td><p>Always uses translation. The gateway performs path rewriting and request body normalization that are required for correct provider routing.</p></td></tr>
<tr><td><p><code>messages</code></p></td><td><p>Anthropic Messages</p></td><td><p>Yes</p></td><td><p>Passthrough activates when the client sends requests to <code>/v1/messages</code>.</p></td></tr>
<tr><td><p><code>openai-responses</code></p></td><td><p>OpenAI Responses</p></td><td><p>Yes</p></td><td><p>Passthrough activates when the client sends requests to <code>/v1/responses</code>.</p></td></tr>
<tr><td><p><code>vertex-messages</code></p></td><td><p>Vertex AI Anthropic</p></td><td><p>No (minimal translation)</p></td><td><p>When the client sends requests to <code>/v1/messages</code>, the gateway applies minimal Vertex-specific adjustments: injecting the <code>anthropic_version</code> body field, removing the <code>anthropic-beta</code> header, and stripping Vertex-unsupported fields. The request body structure is largely preserved but is not forwarded unchanged.</p></td></tr>
</tbody>
</table>

Vertex AI providers support two `apiFormat` values:

-   `openai-chat`: Routes requests to the Vertex AI OpenAI-compatible endpoint. This is the default.
-   `messages`: Routes requests to the Vertex AI Anthropic endpoint, enabling native Anthropic SDK clients to route through Vertex AI.

## Passthrough decision matrix {#_passthrough_decision_matrix .section}

The following table shows whether the gateway uses passthrough or translation for each combination of input and output format.

**Input format and output format passthrough behavior**

<table>
<thead>
<tr><th>Client input format</th><th>ExternalModel apiFormat</th><th>Behavior</th></tr>
</thead>
<tbody>
<tr><td><p><code>openai-chat</code></p></td><td><p><code>openai-chat</code></p></td><td><p>Translation (path rewriting required)</p></td></tr>
<tr><td><p><code>openai-chat</code></p></td><td><p><code>messages</code></p></td><td><p>Translation (OpenAI to Anthropic)</p></td></tr>
<tr><td><p><code>openai-chat</code></p></td><td><p><code>vertex-messages</code></p></td><td><p>Translation (OpenAI to Vertex Anthropic)</p></td></tr>
<tr><td><p><code>messages</code></p></td><td><p><code>messages</code></p></td><td><p>Passthrough</p></td></tr>
<tr><td><p><code>messages</code></p></td><td><p><code>messages</code> (Vertex)</p></td><td><p>Translation (Anthropic to Vertex Anthropic, with <code>anthropic_version</code> body injection, <code>anthropic-beta</code> header removal, and Vertex-unsupported field stripping)</p></td></tr>
<tr><td><p><code>messages</code></p></td><td><p><code>vertex-messages</code></p></td><td><p>Translation (Anthropic to Vertex Anthropic, with header injection and field stripping)</p></td></tr>
<tr><td><p><code>openai-responses</code></p></td><td><p><code>openai-responses</code></p></td><td><p>Passthrough</p></td></tr>
<tr><td><p>Other combinations</p></td><td><p>Any</p></td><td><p><code>400 Bad Request</code> (unsupported format combination)</p></td></tr>
</tbody>
</table>

## Authentication headers per provider {#_authentication_headers_per_provider .section}

The gateway injects the correct authentication header based on the provider type specified in the `ExternalProvider` custom resource. The following table maps provider types to their default authentication headers.

**Provider authentication headers**

<table>
<thead>
<tr><th>Provider type</th><th>Default auth header</th><th>Value format</th></tr>
</thead>
<tbody>
<tr><td><p><code>openai</code></p></td><td><p><code>Authorization</code></p></td><td><p><code>Bearer &lt;token&gt;</code></p></td></tr>
<tr><td><p><code>anthropic</code></p></td><td><p><code>x-api-key</code></p></td><td><p><code>&lt;key&gt;</code> (no prefix)</p></td></tr>
<tr><td><p><code>azure</code></p></td><td><p><code>api-key</code></p></td><td><p><code>&lt;key&gt;</code> (no prefix)</p></td></tr>
<tr><td><p><code>vertex</code></p></td><td><p><code>Authorization</code></p></td><td><p><code>Bearer &lt;oauth2-token&gt;</code></p></td></tr>
<tr><td><p><code>bedrock</code></p></td><td><p><code>Authorization</code></p></td><td><p>SigV4 request signing</p></td></tr>
</tbody>
</table>

The `provider` field on the `ExternalProvider` custom resource accepts any string value. The values listed above have built-in support for provider-specific authentication header format and request translation. Providers not listed in the default mapping fall back to the `Authorization` header with `Bearer` prefix.

## ExternalProvider authentication types {#_externalprovider_authentication_types .section}

The `auth.type` field in the `ExternalProvider` custom resource determines the authentication mechanism.

**ExternalProvider auth.type values**

<table>
<thead>
<tr><th>auth.type value</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>apikey</code></p></td><td><p>Header-based API key authentication. The gateway reads the API key from the referenced Kubernetes secret and injects it in the provider-specific header. This is the most commonly used authentication type. The <code>auth.type</code> field is required and must be set explicitly.</p></td></tr>
<tr><td><p><code>sigv4</code></p></td><td><p>AWS Signature Version 4 request signing. Used for AWS Bedrock providers. The gateway signs the entire request using AWS credentials from the referenced secret.</p></td></tr>
<tr><td><p><code>oauth2</code></p></td><td><p>OAuth2 token generation. Used for Google Vertex AI providers. The gateway generates a short-lived OAuth2 bearer token from a Google Cloud Platform (GCP) service account JSON key stored in the referenced secret.</p></td></tr>
</tbody>
</table>

## Vertex AI provider configuration {#_vertex_ai_provider_configuration .section}

When configuring an external model for Anthropic Claude models hosted on Google Vertex AI, use the `messages` apiFormat for native Anthropic SDK clients or the `vertex-messages` apiFormat for the legacy Vertex-specific format. Provide the required configuration keys.

**Required Vertex AI configuration**

<table>
<thead>
<tr><th>Configuration key</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>project</code></p></td><td><p>The GCP project ID where the Vertex AI endpoint is hosted.</p></td></tr>
<tr><td><p><code>location</code></p></td><td><p>The GCP region where the model is deployed, such as <code>us-central1</code>.</p></td></tr>
<tr><td><p><code>anthropicVersion</code></p></td><td><p>The Anthropic API version to use, such as <code>vertex-2023-10-16</code>.</p></td></tr>
</tbody>
</table>

The `ExternalProvider` for Vertex AI should use `auth.type: oauth2` with a Kubernetes secret containing the GCP service account JSON key for proper GCP authentication.

The gateway automatically strips the following Anthropic-API-only fields from requests sent to Vertex AI because the Vertex AI endpoint rejects them:

-   `context_management`
-   `betas`
-   `mcp_servers`
-   `service_tier`
-   `container`
-   `stream_options`

The gateway also removes the `anthropic-beta` header from requests sent to Vertex AI.

## Body-based model routing {#_body_based_model_routing .section}

AI coding tools and SDK clients that connect to a single MaaS gateway URL can switch between models mid-session by specifying the model name in the request body. A pre-auth external processing filter extracts the model name from the request body and sets the `X-Gateway-Model-Name` header. The gateway then uses this header for routing, falling back to reading the `model` field from the request body if the header is not set.

The gateway resolves model names by checking the `X-Gateway-Model-Name` header first, then the `model` field in the request body. The model name is matched against `spec.modelName` if configured on the `ExternalModel`, otherwise against `metadata.name`.

## Limitations {#passthrough-limitations .section}

!!! note
    If you optionally integrate NeMo Guardrails, response guards do not inspect responses in non-OpenAI formats. The response guard extracts content from the `choices` field in the response body, which is specific to the OpenAI response format. Responses in Anthropic Messages or OpenAI Responses format do not include a `choices` field, so the guard allows these responses through without content inspection.

    If your deployment uses NeMo Guardrails and requires response content inspection, use the `openai-chat` apiFormat with translation instead of passthrough.

The following additional limitations apply to multi-provider API passthrough:

-   **OpenAI Chat Completions exclusion**: The `openai-chat` format always uses translation regardless of format match, because the gateway performs path rewriting and request body normalization that are required for correct provider routing.
-   **Streaming buffered during cross-format translation**: When the gateway translates between different API formats, such as a client sending OpenAI format to an Anthropic provider, the gateway buffers the entire provider response before delivering it to the client instead of streaming tokens incrementally. Real-time streaming is available when the client uses the provider’s native format with passthrough.
-   **Unsupported request paths**: Requests with paths that do not map to a recognized format suffix are rejected with `400 Bad Request`.
-   **Request body truncation with large payloads**: Requests larger than 16 KB might experience body truncation when the Kuadrant wasm shim is active with the `allow_on_headers_stop_iteration` flag set. This issue is resolved in Red Hat OpenShift Service Mesh 3.3.1 and later.
-   **Body-based model routing required for single-URL access**: AI coding tools that connect to a single base URL rely on body-based model routing, which uses the pre-auth `ext_proc` filter to extract the model name from the request body. If the filter is not configured, the gateway reads the `model` field directly from the request body as a fallback.
-   **Model name resolution**: When a model name in the request body does not match any configured `ExternalModel`, the request is not handled by the external model routing pipeline. The request proceeds without provider resolution, which might result in a routing error or a timeout downstream rather than an immediate rejection with a clear error message.
-   **Token rate limiting not enforced for passthrough formats**: MaaS subscription-level token rate limits apply only to OpenAI Chat Completions format requests. Models configured with `apiFormat: messages` or `apiFormat: openai-responses` are not metered at the MaaS subscription level. The rate limiting integration relies on the `usage.total_tokens` response field, which is specific to the OpenAI Chat Completions format. Use provider-level rate limits to manage consumption for these models.
