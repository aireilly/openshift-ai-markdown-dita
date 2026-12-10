---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# External provider and model fields in the dashboard {#external-provider-and-model-fields}

Map the fields in the dashboard's external provider and model forms to external provider and model resources.

## CLI and YAML field definitions {#cli-yaml-field-definitions .section}

For complete CLI and YAML configuration details, see [External provider and model YAML configuration reference](externalprovider-and-externalmodel-yaml-configuration-reference.md).

Use that procedure as the reference for resource configuration. Use this topic to understand how the dashboard presents the same settings.

## Dashboard external model fields {#dashboard-external-model-fields .section}

The Add external model form includes fields for the external model and a wizard for creating provider references.

| Dashboard field | Resource field | Meaning |
|---|---|---|
| **Project** | `metadata.namespace` | Specifies the project where the external model and related provider resources are created. The dashboard displays the selected project as read-only on the Add external model page. |
| **Name** | `metadata.name` and `spec.modelName` | Identifies the external model resource and the model name used in inference requests. Click **Edit resource name** to customize the Kubernetes resource name separately from the display name. |
| **Description** | `metadata.annotations["openshift.io/description"]` | Optional description displayed by the dashboard and stored as an object annotation. The ExternalModel schema does not define `spec.description`. |
| **Provider references** | `spec.externalProviderRefs` | Button to add provider references using a two-step wizard. Each provider reference creates or selects an ExternalProvider and defines model-specific configuration. |

## Create provider reference - Provider fields {#dashboard-provider-wizard-step1 .section}

The first step of the provider reference wizard configures the external provider connection.

| Dashboard field | Resource field | Meaning |
|---|---|---|
| **Use existing provider** / **Create new provider** | N/A | Radio button selection. Choose whether to reference an existing ExternalProvider or create a new one. If no providers exist, only Create new provider is available. |
| **Name** | `metadata.name` \(ExternalProvider\) | Identifies the ExternalProvider resource. Click **Edit resource name** to customize the Kubernetes resource name. |
| **Description** | `metadata.annotations["openshift.io/description"]` \(ExternalProvider\) | Optional description for the provider, stored as an annotation. |
| **Provider type** | `spec.provider` \(ExternalProvider\) | Identifies the external provider type. Supported values: `OpenAI`, `Anthropic`, `Azure OpenAI`, `AWS Bedrock`, `Google Vertex AI`. This determines the expected path format and default authentication. |
| **Endpoint** | `spec.endpoint` \(ExternalProvider\) | Specifies the fully qualified domain name of the provider API without `https://` or a path. For example, `api.openai.com` or `us-central1-aiplatform.googleapis.com`. |
| **Secret** | `spec.auth.secretRef.name` \(ExternalProvider\) | Specifies the existing or dashboard-created Secret that contains the provider credential. Select an existing secret or choose **Create new secret**. |
| **Secret name** | `metadata.name` \(Secret\) | When creating a new secret, specifies the name of the Kubernetes Secret resource. Valid characters include lowercase letters, numbers, and hyphens. |
| **API key** | `data["api-key"]` \(Secret\) | When creating a new secret, the provider API key. The dashboard creates the secret with the label `inference.llm-d.ai/ipp-managed=true`. |
| **Authentication type** | `spec.auth.type` \(ExternalProvider\) | Specifies how MaaS authenticates to the provider. Supported values: `API key` \(bearer token\), `Signature Version 4` \(AWS\), `OAuth 2.0` \(Google Vertex AI\). |
| **Provider configuration** \(Advanced settings\) | `spec.config` \(ExternalProvider\) | Contains provider-specific key-value pairs. Model references inherit these values. Use for path placeholders such as `[project]` or `[location]`. |

## Create provider reference - Model configuration fields {#dashboard-model-configuration-wizard-step2 .section}

The second step of the provider reference wizard configures model-specific settings for this provider reference.

| Dashboard field | Resource field | Meaning |
|---|---|---|
| **API format** | `spec.externalProviderRefs[].apiFormat` \(ExternalModel\) | Specifies the request and response format for this provider reference. Supported values: `OpenAI Chat` \(openai-chat\), `Anthropic Messages` \(messages\). Determines whether the gateway translates requests or passes them through. |
| **Model ID** | `spec.externalProviderRefs[].targetModel` \(ExternalModel\) | Specifies the upstream model identifier at the provider. Must match the provider's documentation exactly. For example, `gpt-4o` for OpenAI or `claude-sonnet-4-5-20241022` for Anthropic. For Google Vertex AI, use `publisher/model` format such as `google/gemini-2.5-flash`. |
| **Path** | `spec.externalProviderRefs[].path` \(ExternalModel\) | Specifies the URL path appended to the provider endpoint. The dashboard prefills this field with the default path for the selected API format. Placeholders such as `[project]` are replaced with values from provider or model key-value pairs. |
| **Provider key-value pairs** \(Advanced settings\) | Inherited from `spec.config` \(ExternalProvider\) | Displays the key-value pairs inherited from the provider. These are shown as read-only and cannot be modified here. |
| **Model key-value pairs** \(Advanced settings\) | `spec.externalProviderRefs[].config` \(ExternalModel\) | Contains values for this provider reference only. A value with the same key overrides the inherited provider value. Use for model-specific placeholders in the path. |
| **Weight** | `spec.externalProviderRefs[].weight` \(ExternalModel\) | Specifies the relative traffic assigned to this provider reference when multiple providers are configured. The dashboard displays the resulting percentage. A value of `0` disables the provider reference. Default: `100`. |

## Endpoint availability {#endpoint-availability .section}

The **Endpoint availability** section includes a checkbox for **GenAI studio for subscribed users**. When enabled, the model endpoint is available to subscribed users from the AI asset endpoints page and the model is available on the Playground page.

Enabling this option does not grant access by itself. An administrator must configure the required subscriptions and authorization policies under **Settings** → **MaaS governance**. Users can view their API keys, subscriptions, and accessible models by navigating to **Gen AI studio** → **API keys**.

## MaaSModelRef relationship {#maasmodelref-relationship .section}

The dashboard creates a companion `MaaSModelRef` when it creates an external model. The reference uses `spec.modelRef.kind: ExternalModel` and names the external model resource in `spec.modelRef.name`.

The model reference becomes governance-ready after the required MaaS subscription and authorization policy are configured. A model registration alone does not grant user access.

## Credential and status safeguards {#credential-and-status-safeguards .section}

The dashboard lists Secret names but does not display Secret values. Dashboard-created provider credential Secrets use the `inference.llm-d.ai/ipp-managed=true` label and store the credential under the `api-key` data key.

External providers and external models report reconciliation phases such as `Ready`, `Pending`, and `Failed`. Inspect the status message and reason when a resource does not become ready.
