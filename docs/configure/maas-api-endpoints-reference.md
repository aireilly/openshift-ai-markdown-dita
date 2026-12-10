---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MaaS API endpoints reference {#maas-api-endpoints-reference}

The Models-as-a-Service \(MaaS\) API provides programmatic access to model management, API key lifecycle operations, and subscription information. Management API endpoints are prefixed with `/maas-api/v1` and require authentication through an OpenID Connect \(OIDC\) token or API key.

## Discovering your gateway URL {#_discovering_your_gateway_url .section}

All MaaS API endpoints require the gateway URL, which uses HTTPS and follows the format `https://maas.<cluster-domain>`.

To discover your cluster's MaaS gateway URL, run the following command:

```terminal
$ CLUSTER_DOMAIN=$(oc get ingresses.config.openshift.io cluster -o jsonpath='{.spec.domain}')
$ MAAS_GATEWAY_URL="https://maas.${CLUSTER_DOMAIN}"
$ echo "${MAAS_GATEWAY_URL}"
```

The gateway route always uses **HTTPS**. Throughout this reference, `<maas-gateway-url>` is used as a placeholder for this value.

Alternatively, you can copy the external API endpoint URL from the OpenShift AI dashboard by navigating to **Gen AI studio** → **AI asset endpoints**.

## Authentication {#_authentication .section}

All API requests except the health endpoint require authentication by using the `Authorization` header:

```terminal
Authorization: Bearer <token>
```

where `<token>` is either an OpenID Connect \(OIDC\) JWT or a Models-as-a-Service \(MaaS\) API key. MaaS API keys are prefixed with `sk-oai-` and are returned by the API key creation endpoint.

## GET /maas-api/health {#_get_maas_apihealth .section}

**Purpose:** Cluster health check for load balancers and monitoring systems

**Authentication:** Not required

**Example request:**

```terminal
$ curl https://<maas-gateway-url>/maas-api/health
```

**Example response:**

```json
{
  "status": "healthy"
}
```

## GET /maas-api/v1/models {#_get_maas_apiv1models .section}

**Purpose:** List all models accessible to the authenticated user based on their subscriptions

**Authentication:** Required

**Headers:**

`X-MaaS-Subscription` \(optional\)
:   When using a user token, specifies which subscription to use for filtering models. Not applicable when using API keys.

**Example request:**

```terminal
$ curl -H "Authorization: Bearer <token>" \
  https://<maas-gateway-url>/maas-api/v1/models
```

**Example response:**

```json
{
  "object": "list",
  "data": [
    {
      "id": "llama-3-8b-instruct",
      "object": "model",
      "created": 1234567890,
      "owned_by": "organization",
      "ready": true,
      "url": "https://<maas-gateway-url>/model-serving/llama-3-8b-instruct",
      "kind": "LLMInferenceService",
      "modelDetails": {
        "displayName": "Llama 3 8B Instruct",
        "description": "Llama 3 instruction-tuned model",
        "genaiUseCase": "chat",
        "contextWindow": 8192
      },
      "subscriptions": [
        {
          "name": "data-science-team",
          "displayName": "Data Science Team Subscription",
          "description": "Subscription for data science team"
        }
      ]
    }
  ]
}
```

## POST /maas-api/v1/api-keys {#_post_maas_apiv1api_keys .section}

**Purpose:** Create a new API key for programmatic access

**Authentication:** Required

**Request body:**

```json
{
  "name": "<key-name>",
  "description": "<description>",
  "subscription": "<subscription-name>",
  "expiresIn": "<duration>",
  "ephemeral": <boolean>
}
```

where:

`name`
:   Specifies a human-readable name for the API key. Required for regular keys, optional for ephemeral keys.

`description`
:   Provides an optional description of the key's purpose.

`subscription`
:   Specifies the subscription name to associate with the API key. If not specified, the system selects based on user's group memberships.

`expiresIn`
:   Specifies the expiration duration as a string \(for example, `30d`, `90d`, `1h`, `24h`\). If not specified, keys expire after 90 days.

`ephemeral`
:   When `true`, creates a short-lived key for temporary use. Default: `false`.

**Example request:**

```terminal
$ curl -X POST https://<maas-gateway-url>/maas-api/v1/api-keys \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "production-key",
    "description": "Key for production workloads",
    "subscription": "data-science-team",
    "expiresIn": "90d"
  }'
```

**Example response:**

```json
{
  "key": "sk-oai-abc123def456...",
  "keyPrefix": "sk-oai-abc123",
  "id": "key-abc123",
  "name": "production-key",
  "subscription": "data-science-team",
  "createdAt": "2026-05-15T12:00:00Z",
  "expiresAt": "2026-08-13T12:00:00Z",
  "ephemeral": false
}
```

!!! important
    The `key` field is returned only once during creation and cannot be retrieved later. Save the key in a secrets manager before continuing.

## POST /maas-api/v1/api-keys/search {#_post_maas_apiv1api_keyssearch .section}

**Purpose:** Search and filter API keys with pagination and sorting support

**Authentication:** Required

**Request body:**

```json
{
  "filters": {
    "username": "<username>",
    "status": ["<status-1>", "<status-2>"],
    "includeEphemeral": <boolean>
  },
  "sort": {
    "by": "<sort-field>",
    "order": "<sort-order>"
  },
  "pagination": {
    "limit": <limit>,
    "offset": <offset>
  }
}
```

where:

`filters.username`
:   Filters keys by owner username. Administrators can filter by any username; regular users can only filter their own keys.

`filters.status`
:   Filters by key status. Array of values: `active`, `revoked`, `expired`.

`filters.includeEphemeral`
:   When `true`, includes ephemeral keys in results. Default: `false`.

`sort.by`
:   Specifies the sort field. Allowed values: `created_at`, `expires_at`, `last_used_at`, `name`. Default: `created_at`.

`sort.order`
:   Specifies the sort direction. Allowed values: `asc`, `desc`. Default: `desc`.

`pagination.limit`
:   Specifies the maximum number of results to return. Default: 50. Maximum: 100.

`pagination.offset`
:   Specifies the number of results to skip for pagination. Default: 0.

**Example request:**

```terminal
$ curl -X POST https://<maas-gateway-url>/maas-api/v1/api-keys/search \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{
    "filters": {"status": ["active"]},
    "sort": {"by": "created_at", "order": "desc"},
    "pagination": {"limit": 20, "offset": 0}
  }'
```

**Example response:**

```json
{
  "object": "list",
  "data": [
    {
      "id": "key-abc123",
      "name": "production-key",
      "description": "Key for production workloads",
      "username": "alice@example.com",
      "subscription": "data-science-team",
      "groups": ["data-scientists", "ml-engineers"],
      "creationDate": "2026-05-15T12:00:00Z",
      "expirationDate": "2026-08-13T12:00:00Z",
      "status": "active",
      "lastUsedAt": "2026-05-15T15:30:00Z",
      "ephemeral": false
    }
  ],
  "has_more": false
}
```

## GET /maas-api/v1/api-keys/\{id\} {#_get_maas_apiv1api_keysid .section}

**Purpose:** Retrieve metadata for a specific API key

**Authentication:** Required

**Example request:**

```terminal
$ curl -H "Authorization: Bearer <token>" \
  https://<maas-gateway-url>/maas-api/v1/api-keys/key-abc123
```

**Example response:**

```json
{
  "id": "key-abc123",
  "name": "production-key",
  "description": "Key for production workloads",
  "username": "alice@example.com",
  "subscription": "data-science-team",
  "groups": ["data-scientists", "ml-engineers"],
  "creationDate": "2026-05-15T12:00:00Z",
  "expirationDate": "2026-08-13T12:00:00Z",
  "status": "active",
  "lastUsedAt": "2026-05-15T15:30:00Z",
  "ephemeral": false
}
```

## DELETE /maas-api/v1/api-keys/\{id\} {#_delete_maas_apiv1api_keysid .section}

**Purpose:** Revoke a specific API key immediately

**Authentication:** Required

**Example request:**

```terminal
$ curl -X DELETE \
  -H "Authorization: Bearer <token>" \
  https://<maas-gateway-url>/maas-api/v1/api-keys/key-abc123
```

**Example response:**

```json
{
  "id": "key-abc123",
  "name": "production-key",
  "description": "Key for production workloads",
  "username": "alice@example.com",
  "subscription": "data-science-team",
  "groups": ["data-scientists", "ml-engineers"],
  "creationDate": "2026-05-15T12:00:00Z",
  "expirationDate": "2026-08-13T12:00:00Z",
  "status": "revoked",
  "lastUsedAt": "2026-05-15T15:30:00Z",
  "ephemeral": false
}
```

## POST /maas-api/v1/api-keys/bulk-revoke {#_post_maas_apiv1api_keysbulk_revoke .section}

**Purpose:** Revoke all active API keys for a specific user

**Authentication:** Required. Administrator privileges required only when revoking another user's keys. Users can bulk-revoke their own keys without administrator access.

**Request body:**

```json
{
  "username": "<username>"
}
```

**Example request:**

```terminal
$ curl -X POST https://<maas-gateway-url>/maas-api/v1/api-keys/bulk-revoke \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{
    "username": "alice@example.com"
  }'
```

**Example response:**

```json
{
  "message": "Successfully revoked 3 active API key(s) for user alice@example.com"
}
```

## GET /maas-api/v1/subscriptions {#_get_maas_apiv1subscriptions .section}

**Purpose:** List all subscriptions accessible to the authenticated user

**Authentication:** Required

**Example request:**

```terminal
$ curl -H "Authorization: Bearer <token>" \
  https://<maas-gateway-url>/maas-api/v1/subscriptions
```

**Example response:**

```json
[
  {
    "subscription_id_header": "data-science-team",
    "display_name": "Data Science Team Subscription",
    "subscription_description": "Subscription for data science team members",
    "priority": 10,
    "model_refs": [
      {
        "name": "llama-3-8b-instruct",
        "namespace": "model-serving",
        "token_rate_limits": [
          {
            "limit": 1000000,
            "window": "1h"
          },
          {
            "limit": 5000000,
            "window": "24h"
          }
        ],
        "billing_rate": {
          "per_token": 0.001
        }
      }
    ],
    "organization_id": "org-123",
    "cost_center": "ml-team",
    "labels": {
      "environment": "production",
      "team": "data-science"
    }
  }
]
```

!!! note
    The response is an array of subscription objects, not an object with a `data` field. Each subscription includes complete model reference details with token rate limits and billing information.

## GET /maas-api/v1/model/\{model-id\}/subscriptions {#_get_maas_apiv1modelmodel_idsubscriptions .section}

**Purpose:** List all subscriptions that provide access to a specific model

**Authentication:** Required

**Example request:**

```terminal
$ curl -H "Authorization: Bearer <token>" \
  https://<maas-gateway-url>/maas-api/v1/model/llama-3-8b-instruct/subscriptions
```

**Example response:**

```json
[
  {
    "subscription_id_header": "data-science-team",
    "display_name": "Data Science Team Subscription",
    "subscription_description": "Subscription for data science team members",
    "priority": 10,
    "model_refs": [
      {
        "name": "llama-3-8b-instruct",
        "namespace": "model-serving",
        "token_rate_limits": [
          {
            "limit": 1000000,
            "window": "1h"
          }
        ],
        "billing_rate": {
          "per_token": 0.001
        }
      }
    ],
    "organization_id": "org-123",
    "cost_center": "ml-team",
    "labels": {
      "environment": "production"
    }
  }
]
```

## Inference endpoints {#_inference_endpoints .section}

Model inference endpoints support OpenAI-compatible request and response formats by default. For external models configured with multi-provider API passthrough, the gateway also supports native Anthropic Messages and OpenAI Responses formats. Each model has a dedicated endpoint path: `https://<maas-gateway-url>/<model-namespace>/<model-name>/v1`

The `<model-namespace>` segment is the OpenShift namespace where the model resource was created. The gateway derives this value from the resource's namespace. A common default is `llm`, but if your models are deployed in a different namespace, use that namespace in the URL path.

Inference endpoints support two routing modes:

-   **Body-based routing \(recommended\)**: Use the unified `/v1/chat/completions` or `/v1/completions` endpoint. The `model` field in the request body determines which model receives the request. This mode enables drop-in compatibility with standard OpenAI SDKs.
-   **Path-based routing**: Use per-model endpoints at `/{model-namespace}/{model-name}/v1/`. The model namespace and name are embedded in the URL path.

Both routing modes apply the same subscription, token limit, and rate-limiting policies. The model name specified in the request must match a model name returned by the `GET /maas-api/v1/models` endpoint.

!!! note
    Some client applications embed `/llm/` directly in their request URLs instead of treating the namespace as a variable. These URLs continue to work as long as the target models are deployed in a namespace called `llm`. For new applications, use the body-based routing endpoints or the `/{model-namespace}/{model-name}` path-based routing endpoints. The `/{model-namespace}/{model-name}` format supports any namespace and is required for external models configured with multi-provider API passthrough.

## POST /v1/chat/completions {#_post_v1chatcompletions .section}

**Purpose:** Generate chat-based completions using body-based routing

!!! note
    This endpoint is available for locally served models only. It is not supported for external models configured with multi-provider API passthrough. Requests to this path for external models return a `400 Bad Request` error.

**Authentication:** Required. API key with `sk-oai-` prefix.

**Example request:**

```terminal
$ curl -X POST https://<maas-gateway-url>/v1/chat/completions \
  -H "Authorization: Bearer sk-oai-..." \
  -H "Content-Type: application/json" \
  -d '{
    "model": "<model-name>",
    "messages": [
      {"role": "user", "content": "What is AI?"}
    ],
    "max_tokens": 100
  }'
```

where:

`<maas-gateway-url>`
:   Specifies the URL of the MaaS API gateway.

`<model-name>`
:   Specifies the model name as returned by the `/maas-api/v1/models` endpoint.

**Example response:**

```json
{
  "id": "chatcmpl-abc123",
  "object": "chat.completion",
  "created": 1234567890,
  "model": "llama-3-8b-instruct",
  "choices": [
    {
      "index": 0,
      "message": {
        "role": "assistant",
        "content": "Artificial Intelligence (AI) is the simulation of human intelligence..."
      },
      "finish_reason": "length"
    }
  ],
  "usage": {
    "prompt_tokens": 12,
    "completion_tokens": 100,
    "total_tokens": 112
  }
}
```

## POST /\{model-namespace\}/\{model-name\}/v1/chat/completions {#_post_model_namespacemodel_namev1chatcompletions .section}

**Purpose:** Generate chat-based completions using path-based routing

**Authentication:** Required. API key with `sk-oai-` prefix.

**Example request:**

```terminal
$ curl -X POST https://<maas-gateway-url>/<model-namespace>/<model-name>/v1/chat/completions \
  -H "Authorization: Bearer sk-oai-..." \
  -H "Content-Type: application/json" \
  -d '{
    "model": "<model-name>",
    "messages": [
      {"role": "user", "content": "What is AI?"}
    ],
    "max_tokens": 100
  }'
```

where:

`<maas-gateway-url>`
:   Specifies the URL of the MaaS API gateway.

`<model-namespace>`
:   Specifies the namespace where the model resource was created.

`<model-name>`
:   Specifies the model name as returned by the `/maas-api/v1/models` endpoint.

**Example response:**

```json
{
  "id": "chatcmpl-abc123",
  "object": "chat.completion",
  "created": 1234567890,
  "model": "llama-3-8b-instruct",
  "choices": [
    {
      "index": 0,
      "message": {
        "role": "assistant",
        "content": "Artificial Intelligence (AI) is the simulation of human intelligence..."
      },
      "finish_reason": "length"
    }
  ],
  "usage": {
    "prompt_tokens": 12,
    "completion_tokens": 100,
    "total_tokens": 112
  }
}
```

## POST /v1/completions {#_post_v1completions .section}

**Purpose:** Generate text completions using body-based routing

**Authentication:** Required. API key with `sk-oai-` prefix.

**Example request:**

```terminal
$ curl -X POST https://<maas-gateway-url>/v1/completions \
  -H "Authorization: Bearer sk-oai-..." \
  -H "Content-Type: application/json" \
  -d '{
    "model": "<model-name>",
    "prompt": "Explain quantum computing",
    "max_tokens": 100
  }'
```

where:

`<maas-gateway-url>`
:   Specifies the URL of the MaaS API gateway.

`<model-name>`
:   Specifies the model name as returned by the `/maas-api/v1/models` endpoint.

**Example response:**

```json
{
  "id": "cmpl-abc123",
  "object": "text_completion",
  "created": 1234567890,
  "model": "llama-3-8b-instruct",
  "choices": [
    {
      "text": "Quantum computing is a type of computing that uses quantum mechanics...",
      "index": 0,
      "finish_reason": "length"
    }
  ],
  "usage": {
    "prompt_tokens": 4,
    "completion_tokens": 100,
    "total_tokens": 104
  }
}
```

## POST /\{model-namespace\}/\{model-name\}/v1/completions {#_post_model_namespacemodel_namev1completions .section}

**Purpose:** Generate text completions using path-based routing

**Authentication:** Required. API key with `sk-oai-` prefix.

**Example request:**

```terminal
$ curl -X POST https://<maas-gateway-url>/<model-namespace>/<model-name>/v1/completions \
  -H "Authorization: Bearer sk-oai-..." \
  -H "Content-Type: application/json" \
  -d '{
    "model": "<model-name>",
    "prompt": "Explain quantum computing",
    "max_tokens": 100
  }'
```

where:

`<maas-gateway-url>`
:   Specifies the URL of the MaaS API gateway.

`<model-namespace>`
:   Specifies the namespace where the model resource was created.

`<model-name>`
:   Specifies the model name as returned by the `/maas-api/v1/models` endpoint.

**Example response:**

```json
{
  "id": "cmpl-abc123",
  "object": "text_completion",
  "created": 1234567890,
  "model": "llama-3-8b-instruct",
  "choices": [
    {
      "text": "Quantum computing is a type of computing that uses quantum mechanics...",
      "index": 0,
      "finish_reason": "length"
    }
  ],
  "usage": {
    "prompt_tokens": 4,
    "completion_tokens": 100,
    "total_tokens": 104
  }
}
```

!!! note
    Response formats follow the OpenAI API specification. For complete API reference documentation, see [OpenAI API Reference](https://platform.openai.com/docs/api-reference).

## POST /\{model-namespace\}/\{model-name\}/v1/embeddings {#_post_model_namespacemodel_namev1embeddings .section}

**Purpose:** Generate text embeddings using path-based routing

!!! note
    This endpoint is available for locally served models only. It is not supported for external models configured with multi-provider API passthrough. Requests to this path for external models return a `400 Bad Request` error.

**Authentication:** Required. API key with `sk-oai-` prefix.

**Example request:**

```terminal
$ curl -X POST https://<maas-gateway-url>/<model-namespace>/<model-name>/v1/embeddings \
  -H "Authorization: Bearer sk-oai-..." \
  -H "Content-Type: application/json" \
  -d '{
    "model": "<model-name>",
    "input": "The quick brown fox"
  }'
```

where:

`<maas-gateway-url>`
:   Specifies the URL of the MaaS API gateway.

`<model-namespace>`
:   Specifies the namespace where the model resource was created.

`<model-name>`
:   Specifies the model name as returned by the `/maas-api/v1/models` endpoint.

## POST /\{model-namespace\}/\{model-name\}/v1/messages \(Technology Preview\) {#_post_model_namespacemodel_namev1messages_technology_preview .section}

!!! important
    Multi-provider API passthrough is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

**Purpose:** Send inference requests by using the Anthropic Messages API format \(passthrough\)

**Authentication:** Required. Uses the `x-api-key` header with a MaaS API key.

**Example request:**

```terminal
$ curl -X POST https://<maas-gateway-url>/<model-namespace>/<model-name>/v1/messages \
  -H "x-api-key: <maas-api-key>" \
  -H "Content-Type: application/json" \
  -H "anthropic-version: 2023-06-01" \
  -d '{
    "model": "<model-name>",
    "max_tokens": 100,
    "messages": [{"role": "user", "content": "What is AI?"}]
  }'
```

where:

`<maas-gateway-url>`
:   Specifies the URL of the MaaS API gateway.

`<model-namespace>`
:   Specifies the namespace where the model resource was created.

`<model-name>`
:   Specifies the model name as returned by the `/maas-api/v1/models` endpoint.

`<maas-api-key>`
:   Specifies a MaaS API key.

**Example response:**

```json
{
  "id": "msg_abc123",
  "type": "message",
  "role": "assistant",
  "content": [
    {
      "type": "text",
      "text": "Artificial Intelligence (AI) refers to the development of computer systems..."
    }
  ],
  "model": "claude-sonnet-4-20250514",
  "stop_reason": "end_turn",
  "usage": {
    "input_tokens": 12,
    "output_tokens": 100
  }
}
```

!!! note
    This endpoint is available only for external models configured with `apiFormat: messages` or `apiFormat: vertex-messages`. The gateway forwards the request to the external provider without format translation, preserving provider-specific features such as prompt caching and extended thinking.

## POST /\{model-namespace\}/\{model-name\}/v1/responses \(Technology Preview\) {#_post_model_namespacemodel_namev1responses_technology_preview .section}

!!! important
    Multi-provider API passthrough is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

**Purpose:** Send inference requests by using the OpenAI Responses API format \(passthrough\)

**Authentication:** Required. Uses the `Authorization: Bearer` header with a MaaS API key.

**Example request:**

```terminal
$ curl -X POST https://<maas-gateway-url>/<model-namespace>/<model-name>/v1/responses \
  -H "Authorization: Bearer <maas-api-key>" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "<model-name>",
    "input": "Explain quantum computing"
  }'
```

where:

`<maas-gateway-url>`
:   Specifies the URL of the MaaS API gateway.

`<model-namespace>`
:   Specifies the namespace where the model resource was created.

`<model-name>`
:   Specifies the model name as returned by the `/maas-api/v1/models` endpoint.

`<maas-api-key>`
:   Specifies a MaaS API key.

**Example response:**

```json
{
  "id": "resp_abc123",
  "object": "response",
  "created_at": 1234567890,
  "model": "gpt-4o",
  "output": [
    {
      "type": "message",
      "role": "assistant",
      "content": [
        {
          "type": "output_text",
          "text": "Quantum computing is a type of computing that uses quantum mechanics..."
        }
      ]
    }
  ],
  "usage": {
    "input_tokens": 4,
    "output_tokens": 100,
    "total_tokens": 104
  }
}
```

!!! note
    This endpoint is available only for external models configured with `apiFormat: openai-responses`. The gateway forwards the request to the external provider without format translation.

## Error responses {#_error_responses .section}

All API endpoints return standard HTTP status codes and JSON error responses:

```json
{
  "error": {
    "message": "Invalid API key",
    "type": "authentication_error",
    "code": "invalid_api_key"
  }
}
```

**Common HTTP status codes:**

<table>
<thead>
<tr><th>Status</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>200 OK</code></p></td><td><p>Request successful</p></td></tr>
<tr><td><p><code>201 Created</code></p></td><td><p>Resource created successfully</p></td></tr>
<tr><td><p><code>400 Bad Request</code></p></td><td><p>Invalid request parameters. For inference endpoints, this also indicates an unsupported request path that does not match a recognized API format suffix.</p></td></tr>
<tr><td><p><code>401 Unauthorized</code></p></td><td><p>Missing or invalid authentication</p></td></tr>
<tr><td><p><code>403 Forbidden</code></p></td><td><p>Insufficient permissions</p></td></tr>
<tr><td><p><code>404 Not Found</code></p></td><td><p>Resource not found</p></td></tr>
<tr><td><p><code>429 Too Many Requests</code></p></td><td><p>Rate limit exceeded</p></td></tr>
<tr><td><p><code>500 Internal Server Error</code></p></td><td><p>Server error</p></td></tr>
</tbody>
</table>
