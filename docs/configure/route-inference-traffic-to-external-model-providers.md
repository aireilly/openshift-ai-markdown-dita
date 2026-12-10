---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Route inference traffic to external model providers {#route-to-external-providers}

Route inference requests to external AI providers while maintaining unified authentication, rate limiting, and usage metering across all models.

## User goals {.section}

Organizations deploying Red Hat OpenShift AI in hybrid scenarios need the flexibility to route inference traffic to external AI model providers such as Amazon Bedrock, Azure OpenAI, and Google Vertex AI, in addition to locally-deployed models. This hybrid approach allows you to:

-   Access the latest frontier models \(GPT, Claude, Gemini\) that are only available through external providers
-   Maintain a consistent API interface and governance layer across both local and external models
-   Balance cost and performance by routing workloads to the most appropriate model location
-   Meet compliance requirements that mandate specific model hosting locations

## Benefits {.section}

Routing inference traffic through the Red Hat OpenShift AI inference gateway provides the following advantages:

-   **Unified governance**: Apply consistent authentication, authorization, and rate limiting policies to all models, whether local or external
-   **Centralized metering**: Track usage and costs across all model endpoints through a single metering system
-   **Simplified integration**: Use a single OpenAI-compatible API to access models from multiple providers without managing provider-specific SDKs
-   **Enhanced security**: Store and inject provider API keys securely through Kubernetes secrets without exposing them to client applications
-   **Operational consistency**: Manage external model endpoints using the same workflows and interfaces as locally-deployed models

## How Red Hat OpenShift AI supports external model routing {.section}

The inference gateway in Red Hat OpenShift AI provides a unified entry point for routing inference requests to both local and external model providers. When you configure an external model provider, the inference gateway:

-   Translates between the standard OpenAI-compatible API format and provider-specific APIs
-   Injects provider API credentials from Kubernetes secrets without exposing them to clients
-   Routes traffic through the OpenShift service mesh with TLS encryption
-   Applies authentication, authorization, and rate limiting policies defined in your MaaS configuration
-   Meters token usage and API calls for billing and capacity planning

External model providers are registered as `ExternalModel` custom resources and appear in the Red Hat OpenShift AI dashboard alongside locally-deployed models. Administrators can configure, monitor, and manage external models using the same interfaces as local models.

## High-level workflow {.section}

To route inference traffic to an external model provider, complete the following high-level steps:

1.  Obtain an API key from the external provider \(Amazon Bedrock, Azure OpenAI, or Google Vertex AI\)
2.  Store the API key in a Kubernetes secret in the model namespace
3.  Register the external provider and model in the Red Hat OpenShift AI dashboard or by creating an `ExternalModel` custom resource
4.  Configure authentication and rate limiting policies for the external model
5.  Validate the connection by sending a test inference request through the gateway

## Supported providers {.section}

Red Hat OpenShift AI supports the following external model providers:

-   OpenAI \(api.openai.com\)
-   Anthropic \(api.anthropic.com\)
-   Amazon Bedrock \(bedrock-mantle.*region*.api.aws\)
-   Azure OpenAI \(*resource*.openai.azure.com\)
-   Google Vertex AI \(*region*-aiplatform.googleapis.com\)

## Additional resources

-   [Configure routing to an external model provider](configure-routing-external-model-providers.md)
-   [Supported external model providers](supported-external-model-providers.md)
-   [External provider and model configuration fields](external-provider-and-model-fields.md)
