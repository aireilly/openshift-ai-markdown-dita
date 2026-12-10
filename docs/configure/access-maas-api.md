---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Models-as-a-Service API {#access-maas-api}

In Red Hat OpenShift AI, the Models-as-a-Service \(MaaS\) API provides programmatic access to manage subscriptions, authorization policies, API keys, and model endpoints through HTTP clients or automation tools.

## API structure {#_api_structure .section}

MaaS provides two APIs:

Management API
:   The MaaS management API \(`/maas-api/v1`\) provides endpoints for management operations such as creating API keys, listing models, and managing user access. This API accepts both OIDC tokens and API keys for authentication.

Inference API
:   Model inference endpoints use OpenAI-compatible request and response formats and require API key authentication for programmatic access. MaaS supports two routing modes:

    -   **Body-based routing \(recommended\)**: Use the standard `/v1/chat/completions` or `/v1/completions` endpoint with the `model` field in the request body to specify which model receives the request. This mode enables drop-in compatibility with any OpenAI-compatible SDK or client.
    -   **Path-based routing \(legacy\)**: Use per-model endpoints at `/llm/<model-name>/v1` with the model name in the URL path. This mode is supported for backwards compatibility with existing integrations.

        Both routing modes apply the same subscription, token limit, and rate-limiting policies.


## Authentication methods {#_authentication_methods .section}

The MaaS API supports two authentication methods:

OIDC tokens
:   Users authenticated through an external OIDC provider authenticate with JWTs obtained from their identity provider. OIDC tokens are required for management API operations that use external OIDC authentication.

API keys
:   You must use an API key to access models programmatically through the API. You can create and manage your own API keys through the dashboard or the MaaS API.

    Playground testing uses your existing subscriptions and token quotas and does not require an API key.

    API keys use the `sk-oai-` prefix and can be created through the MaaS API or, for OpenShift-authenticated users, through the dashboard.

## Additional resources

-   [Models-as-a-Service API endpoints reference](maas-api-endpoints-reference.md)
-   [Test models in the playground](../develop/test-maas-models-in-playground.md)
