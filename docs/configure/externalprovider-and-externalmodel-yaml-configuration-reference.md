---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# External provider and model YAML configuration reference {#external-model-yaml-configuration}

Complete field reference and YAML examples for creating `ExternalProvider` and `ExternalModel` custom resources using the CLI. For dashboard field mappings, see External provider and model fields in the dashboard.

## Dashboard registration {.section}

To register an external model using the Red Hat OpenShift AI dashboard, see [external-provider-and-model-fields.md](external-provider-and-model-fields.md) for complete field mappings, dashboard-specific behaviors, and UI navigation details.

The dashboard creates both an `ExternalProvider` and `ExternalModel` custom resource based on your inputs. The following sections document the custom resource fields and provide complete YAML examples for creating these resources directly using the CLI.

## ExternalProvider custom resource fields {.section}

The `ExternalProvider` custom resource defines the provider endpoint and authentication configuration. When creating an ExternalProvider using `kubectl` or `oc`, use the `inference.opendatahub.io/v1alpha1` API group.

| Field | Description | Required |
|---|---|---|
| `spec.provider` | Provider type. Supported values: `openai`, `anthropic`, `bedrock-openai`, `azure-openai`, `vertex-openai`. | Yes |
| `spec.endpoint` | Hostname of the external provider's API endpoint \(without protocol or path\). For example, `api.openai.com`. | Yes |
| `spec.auth.type` | Authentication type. Supported value: `apikey`. | Yes |
| `spec.auth.secretRef.name` | Name of the Kubernetes secret containing the provider API key. The secret must exist in the same namespace as the ExternalProvider. | Yes |

## ExternalModel custom resource fields {.section}

The `ExternalModel` custom resource maps a client-facing model name to one or more external providers and specifies the API format and routing details. Use the `inference.opendatahub.io/v1alpha1` API group.

| Field | Description | Required |
|---|---|---|
| `spec.externalProviderRefs` | List of references to ExternalProvider resources. Each reference defines a provider that can serve this model. | Yes |
| `spec.externalProviderRefs[].ref.name` | Name of the ExternalProvider resource in the same namespace. | Yes |
| `spec.externalProviderRefs[].targetModel` | Model identifier used by the external provider. For example, `gpt-4o` for OpenAI. | Yes |
| `spec.externalProviderRefs[].apiFormat` | API format for request translation. Supported values: `openai-chat`, `openai-responses`, `messages`. This determines whether the gateway translates requests or passes them through. | Yes |
| `spec.externalProviderRefs[].path` | API endpoint path for the model. For example, `/v1/chat/completions` for OpenAI Chat Completions API. | Yes |
| `spec.externalProviderRefs[].weight` | Routing weight when multiple providers are configured. Higher weights receive more traffic. Valid range: 1–100. | No \(default: 100\) |
| `spec.gatewayRefs` | List of Gateway references for multi-tenant deployments. For default tenant deployments, this field can be omitted. | No |

## Example: ExternalProvider and ExternalModel for OpenAI {.section}

The following example shows how to create an ExternalProvider and ExternalModel for OpenAI GPT-4o:

```
apiVersion: inference.opendatahub.io/v1alpha1
kind: ExternalProvider
metadata:
  name: openai-provider
  namespace: llm
spec:
  provider: openai
  endpoint: api.openai.com
  auth:
    type: apikey
    secretRef:
      name: openai-api-key
---
apiVersion: inference.opendatahub.io/v1alpha1
kind: ExternalModel
metadata:
  name: gpt-4o
  namespace: llm
spec:
  externalProviderRefs:
  - ref:
      name: openai-provider
    targetModel: gpt-4o
    apiFormat: openai-chat
    path: /v1/chat/completions
    weight: 100
```

## Example: Anthropic with API translation {.section}

The following example shows how to configure Anthropic Claude with API translation from OpenAI-compatible format to Anthropic Messages API:

```
apiVersion: inference.opendatahub.io/v1alpha1
kind: ExternalProvider
metadata:
  name: anthropic-provider
  namespace: llm
spec:
  provider: anthropic
  endpoint: api.anthropic.com
  auth:
    type: apikey
    secretRef:
      name: anthropic-api-key
---
apiVersion: inference.opendatahub.io/v1alpha1
kind: ExternalModel
metadata:
  name: claude-sonnet
  namespace: llm
spec:
  externalProviderRefs:
  - ref:
      name: anthropic-provider
    targetModel: claude-sonnet-4-20250514
    apiFormat: messages
    path: /v1/messages
    weight: 100
```

!!! important
    Anthropic external models with `apiFormat: messages` require API translation to be enabled in the MaaS tenant configuration \(`spec.apiTranslation.enabled: true`\). For the tenant configuration fields, see [MaasTenantConfig custom resource reference](maas-tenant-config-reference.md).

## Example: Multi-provider configuration {.section}

The following example shows how to configure multiple providers for load balancing or failover:

```
apiVersion: inference.opendatahub.io/v1alpha1
kind: ExternalProvider
metadata:
  name: openai-primary
  namespace: llm
spec:
  provider: openai
  endpoint: api.openai.com
  auth:
    type: apikey
    secretRef:
      name: openai-primary-key
---
apiVersion: inference.opendatahub.io/v1alpha1
kind: ExternalProvider
metadata:
  name: openai-secondary
  namespace: llm
spec:
  provider: openai
  endpoint: api.openai.com
  auth:
    type: apikey
    secretRef:
      name: openai-secondary-key
---
apiVersion: inference.opendatahub.io/v1alpha1
kind: ExternalModel
metadata:
  name: gpt-4o-balanced
  namespace: llm
spec:
  externalProviderRefs:
  - ref:
      name: openai-primary
    targetModel: gpt-4o
    apiFormat: openai-chat
    path: /v1/chat/completions
    weight: 70
  - ref:
      name: openai-secondary
    targetModel: gpt-4o
    apiFormat: openai-chat
    path: /v1/chat/completions
    weight: 30
```

This configuration routes 70% of traffic to the primary provider and 30% to the secondary provider based on the weight values.

## Example: OpenAI Responses API passthrough {.section}

The following example routes requests to the OpenAI Responses API without translation. Set `apiFormat` to `openai-responses` and set the path to the Responses API endpoint together; the default `openai-chat` format translates requests instead.

```
apiVersion: inference.opendatahub.io/v1alpha1
kind: ExternalProvider
metadata:
  name: openai-provider
  namespace: llm
spec:
  provider: openai
  endpoint: api.openai.com
  auth:
    type: apikey
    secretRef:
      name: openai-api-key
---
apiVersion: inference.opendatahub.io/v1alpha1
kind: ExternalModel
metadata:
  name: gpt-4o-responses
  namespace: llm
spec:
  externalProviderRefs:
  - ref:
      name: openai-provider
    targetModel: gpt-4o
    apiFormat: openai-responses
    path: /v1/responses
    weight: 100
```

!!! important
    Passthrough for the `openai-responses` format is a Technology Preview feature. MaaS subscription-level token rate limits apply only to OpenAI Chat Completions requests, so models configured with `apiFormat: openai-responses` are not metered at the subscription level. Use provider-level rate limits to manage consumption. For details, see [Supported API formats and passthrough behavior for external models](multi-provider-passthrough-formats-reference.md).

## Register the model with MaaS {.section}

After creating the ExternalProvider and ExternalModel resources, create a `MaaSModelRef` to register the model with Models-as-a-Service:

```
apiVersion: maas.opendatahub.io/v1alpha1
kind: MaaSModelRef
metadata:
  name: gpt-4o
  namespace: llm
spec:
  modelRef:
    kind: ExternalModel
    name: gpt-4o
```

The `MaaSModelRef` resource makes the external model available through the MaaS gateway and enables authentication and rate limiting policies.

<related-links>
&#10;    <link format="markdown" href="configure-routing-external-model-providers.md" scope="local"/>&#10;    <link format="markdown" href="supported-external-model-providers.md" scope="local"/>&#10;  
</related-links>
