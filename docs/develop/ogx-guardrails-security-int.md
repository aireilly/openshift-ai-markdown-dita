---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Guardrails integration security {#ogx-guardrails-security-int}

OGX has two layers of guardrails available in OpenShift AI deployments:

-   The OGX built-in moderation endpoint integration.
-   RHOAI NeMo Guardrails platform integration.

## OGX Responses API guardrails {#_ogx_responses_api_guardrails .section}

OGX’s built-in guardrails use a `moderation_endpoint` configuration pointing at any OpenAI-compatible `/v1/moderations` endpoint. This is configured on the responses provider, rather than CRD level.

**Example configurations**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>moderation_endpoint</code></p></td><td><p><code>string</code></p></td><td><p>URL of an OpenAI-compatible <code>/v1/moderations</code> endpoint</p></td></tr>
<tr><td><p><code>moderation_headers</code></p></td><td><p><code>dict</code></p></td><td><p>HTTP headers for authentication, for example <code>Authorization: Bearer sk-…​</code>. Server-side only, never exposed to clients.</p></td></tr>
</tbody>
</table>

Clients opt in per-request by setting `guardrails: true` on the Responses API request. If `guardrails` is set to `true` but no `moderation_endpoint` is configured, the server returns a 400 error instructing the client to contact their platform administrator.

**Fail-closed behavior** The `run_guardrails()` function is designed to fail closed: any error blocks content rather than allowing it through:

-   HTTP errors or timeouts → content blocked with "moderation service unavailable" error.
-   Invalid JSON response → content blocked with "invalid response" error.
-   Missing or malformed results array → content blocked with "unexpected format" error.
-   Flagged: true in any result → content blocked with flagged category names
-   **Only when no errors occur and no result is flagged → content passes**

The moderation endpoint connection uses the system CA trust store or the CA bundle configured via spec.tls.trust.caCertificates. Authentication is handled via `moderation_headers`.

## RHOAI NeMo guardrails integration {#_rhoai_nemo_guardrails_integration .section}

The following configuration is the recommended guardrails path for OpenShift AI production environments.

NeMo Guardrails is managed with the following parameters:

-   The `NemoGuardrails` CRD, `trustyai.opendatahub.io/v1alpha1`: Defines guardrails configurations, rails, and model references.
-   The `MCPGuardrailsMode` toggle on the TrustyAI component spec: Enables the mcp-guardrails overlay in the opendatahub-operator
-   `odh-dashboard` gen-ai Backend-for-frontend \(BFF\): Provides a client calling the NeMo Guardrails `/v1/checks` endpoint with the inline guardrail configuration.
