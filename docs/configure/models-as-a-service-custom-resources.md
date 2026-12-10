---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Models-as-a-Service custom resources {#GUID-f4db3e99-6ca6-4ac4-9df1-703be7d71d79}

Models-as-a-Service \(MaaS\) uses Kubernetes custom resources for declarative configuration management. You can integrate MaaS with GitOps workflows and version control.

The platform uses the following custom resource types:

AITenant
:   Bootstraps an isolated MaaS tenant from the infrastructure namespace. Each `AITenant` creates a dedicated tenant namespace, deploys a per-tenant `maas-api` instance, configures gateway-scoped authentication policies, and creates tenant-admin RBAC Roles. `AITenant` is a Technology Preview feature.

MaasTenantConfig
:   Stores per-tenant runtime configuration including API key expiration and retention, telemetry, API translation, and scaling settings. The controller creates one `MaasTenantConfig` CR named `default-tenant` in each tenant namespace. Gateway and OIDC settings belong to the `AITenant` resource. For the field details, see [MaasTenantConfig custom resource reference](maas-tenant-config-reference.md).

Tenant
:   Deprecated. Configures tenant-specific settings including API key expiration limits, external OIDC authentication, telemetry options, and gateway references. The `Tenant` CR is being replaced by `AITenant` and `MaasTenantConfig`. The `Tenant` custom resource definition remains registered during the migration window so that existing clusters can copy MaaS-managed settings into `MaasTenantConfig/default-tenant` and preserve legacy gateway and OIDC values for `AITenant` bootstrap. For the migration steps, see [Migrate a legacy MaaS tenant configuration](../upgrade/migrate-legacy-maas-tenant-configuration.md).

MaaSModelRef
:   References inference servers served through OpenShift AI. Models can be served using llm-d distributed inference, vLLM runtimes, or external LLM providers.

ExternalProvider
:   Defines the connection to an external LLM provider, including the endpoint URL, authentication type, and credential secret reference. Multiple `ExternalModel` resources can reference the same provider, so you define provider credentials once and rotate them in a single operation. External models is a Technology Preview feature.

ExternalModel
:   References one or more `ExternalProvider` resources and specifies the target model identifier and API format for request translation. You can apply MaaS governance to third-party LLM services such as OpenAI, Anthropic, AWS Bedrock, Azure OpenAI, and Google Vertex AI. External models is a Technology Preview feature.

MaaSSubscription
:   Defines subscription-based quota by specifying which groups have quota for which models with configurable token rate limits. Subscriptions include priority levels for users belonging to multiple groups and optional metadata for cost allocation.

MaaSAuthPolicy
:   Authorizes groups to access model endpoints through the API gateway. Subscriptions control token limits, while authorization policies grant API gateway access.
