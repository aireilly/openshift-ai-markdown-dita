---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Multi-provider API passthrough for external models {#multi-provider-api-passthrough-overview}

You can route inference requests through the Models-as-a-Service \(MaaS\) gateway by using native provider API formats such as the Anthropic Messages API or the OpenAI Responses API. When the client API format matches the external model’s configured `apiFormat`, the gateway forwards requests without translation, preserving provider-specific features that would otherwise be stripped during format conversion.

!!! important
    Multi-provider API passthrough is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

## When to use passthrough {#_when_to_use_passthrough .section}

By default, the MaaS gateway translates all incoming requests to the format expected by the external provider. For example, a request sent in OpenAI Chat Completions format to an Anthropic provider is automatically translated to the Anthropic Messages format before forwarding. If your developers use only the standard OpenAI SDK, you do not need passthrough and can use the default `openai-chat` format.

Use passthrough when your developers need provider-specific features that translation cannot preserve:

-   **Anthropic SDK or Claude Code users**: Set `apiFormat: messages` on the `ExternalModel` to preserve Anthropic prompt caching, extended thinking, and beta flags such as `interleaved-thinking`.
-   **OpenAI Responses API users**: Set `apiFormat: openai-responses` to forward the Responses API format as-is, preserving all response-format-specific capabilities.
-   **Vertex AI with Anthropic SDK clients**: Set `apiFormat: messages` to route native Anthropic SDK requests through the Vertex AI Anthropic endpoint. The gateway automatically handles Vertex-specific adjustments such as injecting the `anthropic_version` body field and stripping unsupported headers.

Existing deployments that use OpenAI-format-only clients are unaffected because passthrough activates only when the client format matches the configured `apiFormat`.

## How to enable passthrough {#_how_to_enable_passthrough .section}

Set the `apiFormat` field on the `ExternalModel` custom resource to match the API format your developers use. The gateway compares the incoming request format with the configured `apiFormat`. If the two formats match, the gateway forwards the request unchanged.

The supported `apiFormat` values and their passthrough eligibility are listed in the Additional resources section of this topic.

## Vertex AI behavior differences {#_vertex_ai_behavior_differences .section}

When routing to Anthropic Claude models on Google Vertex AI, the gateway automatically handles several differences between the direct Anthropic API and the Vertex AI Anthropic endpoint:

-   The model identifier is carried in the URL path rather than the request body.
-   The `anthropic_version` field is injected into the request body automatically. The `anthropic-version` header is removed.
-   Several Anthropic-API-only request fields are stripped because the Vertex AI endpoint rejects them: `context_management`, `betas`, `mcp_servers`, `service_tier`, `container`, and `stream_options`.
-   The `anthropic-beta` header is removed.

Clients that send Anthropic Messages format to a Vertex AI provider do not need to modify their requests.

## Limitations {#_limitations .section}

Multi-provider API passthrough has limitations that affect streaming, response inspection, token rate limiting, and request body handling. For a complete list, see *Multi-provider API passthrough limitations* in Additional resources.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Supported API formats and passthrough behavior for external models](multi-provider-passthrough-formats-reference.md)
-   [Multi-provider API passthrough limitations](multi-provider-passthrough-formats-reference.md#multi-provider-passthrough-formats-reference/passthrough-limitations)
