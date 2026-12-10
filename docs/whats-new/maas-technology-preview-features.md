---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Models-as-a-Service {#GUID-7123adfc-8441-4ca4-b9c1-33251fad6b85}

Models-as-a-Service in Red Hat OpenShift AI includes the following technology preview features.

MaaS supports flexible multi-tenant deployments \(Technology Preview\)
:   As a Technology Preview, Red Hat OpenShift AI gives you more control over tenant routing, health monitoring, API key cleanup, and external model access.

    -   Simplify model deployment by omitting `spec.tenantRef` when the model backend `HTTPRoute` references a `Gateway` that belongs to one `AITenant`. If the route references Gateways that belong to different `AITenant` resources, remove the ambiguous Gateway reference or set `spec.tenantRef` explicitly. MaaS validates an explicit tenant reference.
    -   Monitor tenant health in each `AITenant` status condition and view aggregate health in the `TenantsHealthy` condition on the MaaS `Config` resource, available with the `MaaSConfig` short name. A `True` status means all tenants are healthy; a `False` status means one or more tenants are unhealthy. The OpenShift AI dashboard does not display individual tenant health.
    -   Invalidate API keys when you delete an `AITenant` or `MaaSSubscription`. Deleting an `AITenant` invalidates all keys for that tenant; deleting a subscription invalidates only its keys. Keys issued before deletion cannot access resources after you recreate a tenant with the same name. If the key cleanup service is temporarily unavailable, MaaS waits for cleanup to complete before deleting the resource.
    -   Serve external models through the default tenant's Gateway or a non-default tenant's Gateway. For a non-default tenant, set `ExternalModel.spec.gatewayRefs` to that tenant's Gateway and set `MaaSModelRef.spec.tenantRef` to the same tenant. For the default tenant, omit both fields. Users access the model with a subscription API key for that tenant; keys for other tenants cannot access the endpoint. Provider token limits on the provider API key apply to all users of the external model.

Manage external models and provider configurations in the dashboard
:   Use the Red Hat OpenShift AI dashboard to create, view, update, and delete external model registrations and provider configurations without using the CLI. Configure provider endpoints, target model identifiers, and credential references for providers such as OpenAI, Anthropic, and Amazon Bedrock. The dashboard also displays registrations created with CLI commands or YAML, so you can manage them in the same place.

MaaS Portal for self-service model access
:   Organization users sign in to the MaaS Portal with single sign-on and browse the models that their subscriptions entitle them to, view model endpoints, create and revoke their own API keys, and review their own usage. The portal does not require an OpenShift account, Kubernetes credentials, or cluster access.

    Organization administrators review subscriptions, groups, models, and limits, manage access by maintaining group membership in their identity provider, and view usage for their organization. When tenant-wide key management is enabled for their role, administrators can also view or revoke API keys for other users in their organization.

    When the provider federates model catalogs and API keys across clusters, the portal shows the available models in one catalog and a key created in the portal works with models served by any connected cluster. These capabilities depend on provider configuration.

**Embedding model serving via MaaS governance**
:   Red Hat OpenShift AI 3.6 introduces Technology Preview support for embedding model serving through Models-as-a-Service \(MaaS\) governance, enabling authentication, rate limiting, and quota management for embedding models.

    This feature extends the MaaS governance framework to support embedding models alongside large language models for chat completions. Key capabilities include:

    -   **Endpoint-type awareness:** `MaaSModelRef` resources support a new `endpointType` field to route requests to `/v1/embeddings` endpoints in addition to `/v1/chat/completions`.
    -   **Input token quota accounting:** `TokenRateLimitPolicy` resources apply rate limiting based on input tokens only, reflecting the usage pattern of embedding models that do not generate output tokens.
    -   **Unified authentication and authorization:** Embedding model requests flow through the same Authorino and Limitador pipeline as chat completion requests, supporting both API key and OpenShift token authentication.
    -   **Dedicated subscription support:** Embedding models can be assigned to dedicated `MaaSSubscription` resources with independent quota and rate limits.
    -   **Showback dashboard integration:** Embedding model usage appears in admin and user showback dashboards with model-type distinction.

**Inference priority for Model as a Service subscriptions**
:   You can set inference priority on Model as a Service \(MaaS\) subscriptions to control scheduling order for inference requests on shared graphics processing unit \(GPU\) resources. This enables you to deliver differentiated service levels, improve resource utilization based on business priorities, and ensure critical workloads receive scheduling preference when resources are constrained.

    Set positive values for higher priority, negative values for lower priority, or leave unset for default \(0\). Set Inference priority when creating or editing subscriptions in the dashboard under Settings → MaaS governance.

    For details, see *Prioritize inference requests for subscriptions* in the *Configure* section of the documentation.

**Praxis ExtProc for Models-as-a-Service**
:   Praxis ExtProc is now enabled automatically when you upgrade to Red Hat OpenShift AI 3.6, replacing the legacy inference payload processing \(IPP\) component in Models-as-a-Service \(MaaS\) deployments.

    Praxis ExtProc inspects, mutates, and validates AI inference traffic through a configurable filter chain architecture. The ai-gateway-controller deploys and manages Praxis per tenant automatically. Policy enforcement and API routing continue to run on the existing MaaS and Kuadrant path.

    Key capabilities:

    -   **Request routing:** Extracts model information from request bodies and promotes it to routing headers to direct inference traffic to the appropriate endpoints.
    -   **Filter chains:** Applies ordered HTTP and AI filter chains to transform, validate, and enrich requests.
    -   **Header manipulation:** Adds, modifies, or removes request and response headers for authentication, authorization, and request tracking.
    -   **JSON body processing:** Extracts or modifies JSON request body fields, such as removing sensitive data.
    -   **Health monitoring:** Exposes health, readiness, and Prometheus metrics endpoints for platform monitoring.
