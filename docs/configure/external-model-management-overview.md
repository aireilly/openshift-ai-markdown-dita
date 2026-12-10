---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Manage external model registrations {#external-model-management-overview}

Manage external provider and model registrations so users can access external models through governed Models-as-a-Service workflows.

You can connect a model hosted outside the cluster to Models-as-a-Service so that users can access it through the MaaS gateway. Administrators can manage the provider and model registration lifecycle in the dashboard without manually authoring Kubernetes resources for each change.

The registration uses related resources with distinct responsibilities:

`ExternalProvider`
:   Defines a provider connection, including the provider endpoint, authentication configuration, and a reference to the credential Secret. Multiple external models can reference one provider.

`ExternalModel`
:   Maps a client-facing model name to one or more providers and identifies the target model and API format used for request routing.

`MaaSModelRef`
:   Registers a backend model resource to MaaS. For an external model, its `spec.modelRef.kind` is `ExternalModel` and the reference normally uses the same namespace as the backend.

In the dashboard, click **AI hub** -&gt; **Models** -&gt; **Deployments** and select the **External models** tab. Select a project to view its external models and providers. You can create, edit, and delete external model registrations and external providers. The external model table shows the model name, provider, and reconciliation status. Expanded provider details include the provider endpoint, request path, authentication method, credential Secret name, API format, target model ID, and routing weight.

This workflow is limited to external model registration. Custom Endpoints are unmanaged external connections and are a separate capability. Internal model management for `LLMInferenceService` resources is also separate.

The dashboard lets you select an existing eligible credential Secret or create a new credential Secret. It does not display Secret values. MaaS subscriptions, authorization policies, and rate limiting are separate governance workflows; registering a model does not grant user access by itself.

The dashboard workflow is compatible with the CLI and YAML workflows. Resources created with the canonical `inference.opendatahub.io` API are visible in the dashboard and can be managed there. Legacy `maas.opendatahub.io` external models are migrated to the canonical resource when the corresponding inference resource is ready.

Use the CLI and YAML procedures when you need to configure fields that are not exposed in the dashboard, inspect generated resources, or register a model reference separately.
