---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# External models for Models-as-a-Service {#about-maas-external-models}

Route inference requests to large language models hosted outside the cluster, such as OpenAI, Anthropic, AWS Bedrock, Azure OpenAI, and Google Vertex AI, through the same MaaS gateway you use for locally deployed models.

You configure external models by creating two resources:

`ExternalProvider`
:   Defines the provider connection, including the endpoint URL, authentication type, and a reference to a Kubernetes secret containing the provider API key. Multiple models can share the same `ExternalProvider`, so you define provider credentials once and rotate them in a single operation.

`ExternalModel`
:   References one or more `ExternalProvider` resources and specifies the target model identifier and API format for request translation. Users reference the `ExternalModel` name when making inference requests. You can add optional annotations to control TLS origination and port configuration for the external endpoint. For more information, see *Configure routing to an external model provider*.

!!! important
    In multi-tenant deployments, external models are supported for the default tenant and for non-default tenants. For a non-default tenant, set `ExternalModel.spec.gatewayRefs` to that tenant's `Gateway`. For the default tenant, omit `gatewayRefs`.

    The same `ExternalModel` can be shared by more than one tenant. When an `ExternalModel` is attached to only one `Gateway`, MaaS resolves the tenant automatically and `MaaSModelRef.spec.tenantRef` can be omitted. When an `ExternalModel` is attached to more than one `Gateway`, create one `MaaSModelRef` per tenant and set `spec.tenantRef` on each one; otherwise, `MaaSModelRef` reconciliation fails and reports that `spec.tenantRef` must be set.

    Users access the model with a subscription API key from that tenant; a key from another tenant cannot access the endpoint. For the field descriptions, see [External provider and model YAML configuration reference](externalprovider-and-externalmodel-yaml-configuration-reference.md).

External models appear in the MaaS dashboard alongside locally deployed models. Users access external models the same way as locally deployed models: administrators include the model in a subscription, users create a MaaS API key, and users send inference requests through the gateway. By default, the gateway translates all requests to the format expected by the external provider. With multi-provider API passthrough, users can also send requests in native provider formats such as the Anthropic Messages API or the OpenAI Responses API without translation.

External models differ from locally deployed models in two ways: external models use a two-tier authentication pattern, and token limits at the external provider level are shared across all users.

**Two-tier authentication**

External model access uses a two-tier authentication pattern:

1.  **User authentication**: Users authenticate to MaaS by using their MaaS API key. MaaS validates the user subscription and confirms access to the requested external model.
2.  **Provider authentication**: MaaS automatically injects the provider API key from the Kubernetes secret referenced by the `ExternalProvider` resource when forwarding requests to the external provider. The authentication header varies by provider type: Anthropic providers use the `x-api-key` header, Azure providers use the `api-key` header, and OpenAI and other providers use the `Authorization: Bearer` header.

As a result, users need only their MaaS API key to access external models. The provider API key is managed by administrators through the `ExternalProvider` resource and shared across all users of that external model.

!!! note
    When any `ExternalModel` in the cluster has `apiFormat: messages`, the MaaS gateway enables `x-api-key` header authentication cluster-wide. This allows Anthropic SDK clients to authenticate to any model in the cluster by using the `x-api-key` header. If you delete all `ExternalModel` resources that have `apiFormat: messages`, the gateway disables `x-api-key` authentication cluster-wide. Anthropic SDK clients that rely on the `x-api-key` header receive `401 Unauthorized` errors until an `ExternalModel` with `apiFormat: messages` is created again.

!!! important
    **Token limits apply at two levels:**

    -   **MaaS subscription level**: Token limits configured in MaaS subscriptions apply per-user within MaaS. These limits control individual user consumption.
    -   **External provider level**: Token limits imposed by the external provider on the API key apply to the aggregate consumption of all users of that external model. Because all users share the same provider API key, the provider-level limit is shared across the entire group of users.

    Administrators must ensure that the token limit on the provider API key can handle the combined consumption of all users who access the external model. If the provider-level limit is exceeded, no users can access the model until the provider resets the limit, which is typically hourly, daily, or monthly depending on the provider. Individual MaaS subscription limits do not affect this provider-level restriction.

**External models in the dashboard**

To view the **External models** tab, your cluster administrator must set `spec.dashboardConfig.externalModels` to `true` in the `OdhDashboardConfig` custom resource. For more information, see the related links section.

You can view registered external model endpoints by clicking **AI hub** → **Models** and selecting the **External models** tab on the **Deployments** page. The table shows all `ExternalModel` resources in the selected project with the following columns:

Model
:   The name and description of the `ExternalModel` resource.

Provider
:   The external providers associated with the model, displayed as labels.

Status
:   The reconciliation status of the external model: `Ready`, `Pending`, or `Failed`.

You can use the **Project** selector in the toolbar to switch between projects, and the search field to filter by name, resource name, or description.

To view detailed provider information, expand an external model row. The sub-table shows the `ExternalProvider` resources associated with the model, with the following details:

External provider
:   The name of the external provider, displayed as a label.

Provider URL
:   Click **View URL** to open a dialog that shows the URL where requests are routed for the provider, along with the provider name and target model ID. Consumers use the gateway endpoint, not this URL directly.

Path
:   Click **View path** to open a dialog that shows the request path appended to the provider URL. If path variables are configured, the dialog shows them with resolved values.

Authentication
:   The authentication method used to connect to the external provider, such as `Signature Version 4`.

Credential secret
:   The name of the Kubernetes secret that contains the provider credentials.

API format
:   The API format used by the external provider, such as `messages`.

Target model ID
:   The upstream model identifier at the provider, such as `claude-sonnet-4-5-20241022`.

Weight
:   The routing weight assigned to the provider for traffic distribution.

<related-links>
&#10;    <link href="maas-subscriptions.md" format="markdown">&#10;      <linktext>Models-as-a-Service subscriptions</linktext>&#10;    </link>&#10;    <link href="maas-authorization-policies.md" format="markdown">&#10;      <linktext>Authorization policies</linktext>&#10;    </link>&#10;    <link href="create-maas-subscription.md" format="markdown">&#10;      <linktext>Create a subscription for Models-as-a-Service</linktext>&#10;    </link>&#10;    <link href="../develop/create-user-api-key.md" format="markdown">&#10;      <linktext>Create an API key</linktext>&#10;    </link>&#10;    <link format="markdown" href="configure-routing-external-model-providers.md" scope="local"/>&#10;    <link href="maas-dashboard-configuration.md" format="markdown">&#10;      <linktext>Dashboard configuration for Models-as-a-Service</linktext>&#10;    </link>&#10;    <link href="configure-routing-external-model-providers.md" format="markdown">&#10;      <linktext/>&#10;    </link>&#10;  
</related-links>
