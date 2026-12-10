---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Supported external model providers {#supported-external-providers}

Red Hat OpenShift AI supports routing inference traffic to external model providers including OpenAI, Anthropic, Amazon Bedrock, Azure OpenAI, and Google Vertex AI.

## OpenAI {.section}

OpenAI provides frontier language models through their API, including the GPT and o1 model families.

| Field | Value |
|---|---|
| Provider | `openai` |
| Endpoint | `api.openai.com` |
| Authentication | `Authorization: Bearer` header with API key |
| API translation | Pass-through \(no translation required\) |
| Example models | `gpt-4o`, `gpt-4o-mini`, `gpt-4.1`, `o1`, `o3-mini` |

## Anthropic {.section}

Anthropic provides the Claude model family through their Messages API. The inference gateway translates between OpenAI-compatible format and Anthropic's Messages API.

| Field | Value |
|---|---|
| Provider | `anthropic` |
| Endpoint | `api.anthropic.com` |
| Authentication | `x-api-key` header with API key |
| API translation | OpenAI Chat Completions ↔ Anthropic Messages API \(requires API translation enabled in MaaS tenant configuration\) |
| Example models | `claude-sonnet-4-20250514`, `claude-haiku-4-5-20251001`, `claude-opus-4-20250514` |

!!! important
    Anthropic external models require API translation to be enabled in the MaaS tenant configuration \(`spec.apiTranslation.enabled: true`\). Requests that include unsupported fields such as `response_format`, `frequency_penalty`, `presence_penalty`, or `logprobs` will be rejected with a 400 error.

## Amazon Bedrock {.section}

Amazon Bedrock provides access to foundation models through an OpenAI-compatible API endpoint called Bedrock Mantle.

| Field | Value |
|---|---|
| Provider | `bedrock-openai` |
| Endpoint | `bedrock-mantle.region.api.aws` \(for example, `bedrock-mantle.us-east-2.api.aws`\) |
| Authentication | `Authorization: Bearer` header with Bedrock API key \(starts with `ABSK`, not AWS access keys\) |
| API translation | Pass-through \(no translation required\) |
| Available models | Varies by region. List available models by running: `curl -s "https://bedrock-mantle.region.api.aws/v1/models" -H "Authorization: Bearer KEY"` |

!!! warning
    Use the Bedrock Mantle endpoint \(`bedrock-mantle.region.api.aws`\), not the standard Bedrock runtime endpoint \(`bedrock-runtime.region.amazonaws.com`\). The OpenAI-compatible `/v1/chat/completions` endpoint is only available on the Mantle endpoint.

## Azure OpenAI {.section}

Azure OpenAI provides OpenAI models through Microsoft Azure with region-specific deployment options.

| Field | Value |
|---|---|
| Provider | `azure-openai` |
| Endpoint | `resource.openai.azure.com` \(for example, `my-deployment.openai.azure.com`\) |
| Authentication | `api-key` header with Azure API key |
| API translation | Path rewrite to `/openai/v1/chat/completions` and Azure-specific field filtering in responses |
| Target model | Must match the deployment name in your Azure OpenAI resource |

## Google Vertex AI {.section}

Google Vertex AI provides access to Gemini and other foundation models through an OpenAI-compatible API endpoint.

| Field | Value |
|---|---|
| Provider | `vertex-openai` |
| Endpoint | `region-aiplatform.googleapis.com` \(for example, `us-central1-aiplatform.googleapis.com`\) |
| Authentication | `Authorization: Bearer` header with OAuth2 access token |
| API translation | Path rewrite and response field filtering |
| Target model format | Must use `publisher/model` format \(for example, `google/gemini-2.5-flash`, not `gemini-2.5-flash`\) |
| Example models | `google/gemini-2.5-flash`, `google/gemini-2.5-pro`, `google/gemini-2.0-flash` |

!!! important
    Vertex AI OAuth2 access tokens expire every hour. You must refresh the API key secret regularly using `gcloud auth print-access-token` to maintain connectivity. Additionally, Vertex AI requires plugin-level configuration with your GCP project, location, and endpoint details.

<related-links>
&#10;    <link format="markdown" href="configure-routing-external-model-providers.md" scope="local"/>&#10;    <link format="markdown" href="external-provider-and-model-fields.md" scope="local"/>&#10;    <link format="markdown" href="externalprovider-and-externalmodel-yaml-configuration-reference.md" scope="local"/>&#10;  
</related-links>
