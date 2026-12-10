---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Authentication guidelines {#ogx-authentication-guide}

OGX supports two authentication modes depending on the deployment topology.

## Option 1: Direct token validation {#_option_1_direct_token_validation .section}

In this option, the OGX server validates bearer tokens directly against a designated authorization provider. The default OGX distribution uses the `oauth2_token` provider for JWKS-based verification—communicating with the JWKS endpoint to extract user principals, access attributes, and tenant context straight from the JWT claims.

**Example spec in the OGX distribution**

```yaml
server:
  auth:
    provider_config:
      type: ${env.AUTH_ISSUER:+oauth2_token}
      audience: ${env.AUTH_AUDIENCE:=ogx}
      issuer: ${env.AUTH_ISSUER:=}
      jwks:
        uri: ${env.AUTH_JWKS_URI:=}
        key_recheck_period: ${env.AUTH_JWKS_RECHECK_PERIOD:=3600}
      verify_tls: ${env.AUTH_VERIFY_TLS:=true}
```

While a gateway may handle TLS termination and request routing, the authentication logic is managed end-to-end by the OGX server rather than the header injection.

## Option 2: Gateway-delegated authentication {#_option_2_gateway_delegated_authentication .section}

Edge security concerns—specifically token validation—are fully offloaded to the gateway layer. The gateway authenticates incoming clients against the identity provider and injects trusted identity claims into the request headers. The OGX server’s `UpstreamHeaderAuthProvider` then consumes these headers directly, trusting them without additional validation.

**Trust boundary invariants for `upstream_header` mode**

The following safeguards are mandatory when using header-based authentication, called `upstream_header`. They do not apply to providers that perform direct validation, such as `oauth2_token`.

1.  **Gateway-Only Reachability:** OGX must never be directly reachable by clients when using `upstream_header` authentication.

    The `UpstreamHeaderAuthProvider` trusts gateway-injected headers without secondary validation. Direct client access allows attackers to forge identity headers and impersonate any user. Operators must implement per-instance `NetworkPolicies` restricting ingress strictly to same-namespace pods and explicitly authorized namespaces.

2.  **Upstream Header Stripping:** The gateway must strip all incoming client-supplied identity headers before forwarding requests to OGX.

    This includes principal, tenant, and attribute headers. Without strict stripping at the edge, external clients can inject arbitrary identity claims by pre-populating headers the gateway is expected to set.

3.  **Auth-Resolved Tenant Context:** Tenant partitioning must strictly use the `tenant_id` resolved by the authentication provider from trusted sources.

    Valid sources include gateway headers, verified JWT claims, or auth endpoint responses. Tenant context must **never** be derived from client-controlled request payloads, search parameters, or `X-OGX-Provider-Data` headers.


!!! note
    This invariant applies to both header-based and direct-validation authentication models.

**Architecture topology**

**Approved deployment topology \(`upstream_header`\)**

```terminal
Client ──► Gateway (validates token, strips identity headers,
           injects x-user-id, x-tenant-id, x-user-roles) ──► OGX Server
```

**Non-compliant topology \(Identity spoofing risk\)**

```terminal
Client ──► OGX Server (UpstreamHeaderAuthProvider trusts any
           x-user-id, x-tenant-id headers — client can forge identity)
```

## Authentication providers {#_authentication_providers .section}

OGX supports several authentication providers tailored to different deployment and validation strategies:

**Supported authentication providers**

<table>
<thead>
<tr><th>Provider</th><th>Token Source</th><th>Validation</th><th>Tenant Resolution</th><th>Use Case</th></tr>
</thead>
<tbody>
<tr><td><p><code>oauth2_token</code></p></td><td><p>Bearer header</p></td><td><p>JWKS or RFC 7662 introspection</p></td><td><p>JWT claim (<code>tenant_claim</code>)</p></td><td><p>Standard production (with or without gateway)</p></td></tr>
<tr><td><p><code>kubernetes</code></p></td><td><p>Bearer header</p></td><td><p>K8s SelfSubjectReview API</p></td><td><p>K8s user info claim (<code>tenant_claim</code>)</p></td><td><p>Kubernetes-native deployments</p></td></tr>
<tr><td><p><code>upstream_header</code></p></td><td><p>Gateway-injected headers</p></td><td><p>None (trusts headers)</p></td><td><p>Dedicated header (<code>tenant_header</code>)</p></td><td><p>Production with gateway</p></td></tr>
<tr><td><p><code>github_token</code></p></td><td><p>Bearer header</p></td><td><p>GitHub API <code>/user</code> endpoint</p></td><td><p>N/A</p></td><td><p>Development, GitHub-based auth</p></td></tr>
<tr><td><p><code>custom</code></p></td><td><p>Bearer header</p></td><td><p>External endpoint (POST)</p></td><td><p>Response field (<code>tenant_field</code>)</p></td><td><p>Custom auth integrations</p></td></tr>
</tbody>
</table>

**Supported algorithms** The oauth2\_token provider uses a static allowlist of asymmetric-only algorithms. Symmetric algorithms \(HS256, HS384, HS512\) are explicitly excluded to prevent algorithm confusion attacks where an attacker tricks the server into using the public key as an HMAC secret.

**Supported algorithms list**

<table>
<thead>
<tr><th>Family</th><th>Algorithms</th></tr>
</thead>
<tbody>
<tr><td><p>RSA PKCS#1 v1.5</p></td><td><p>RS256, RS384, RS512</p></td></tr>
<tr><td><p>RSA-PSS</p></td><td><p>PS256, PS384, PS512</p></td></tr>
<tr><td><p>ECDSA</p></td><td><p>ES256, ES384, ES512</p></td></tr>
</tbody>
</table>

**The OAuth2 Token Provider \(`oauth2_token`\)**

The `oauth2_token` provider exclusively permits asymmetric signature algorithms. Symmetric algorithms, such as HS256, HS384, and HS512, are disabled to eliminate algorithm confusion attacks, preventing malicious actors from using public keys as shared HMAC secrets.

**OAuth2 Token Provider details**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>jwks.uri</code></p></td><td><p>string</p></td><td><p>Required if no introspection</p></td><td><p>JWKS endpoint for public key retrieval</p></td></tr>
<tr><td><p><code>jwks.token</code></p></td><td><p>string</p></td><td><p><code>null</code></p></td><td><p>Bearer token for authenticated JWKS access</p></td></tr>
<tr><td><p><code>jwks.key_recheck_period</code></p></td><td><p>int</p></td><td><p><code>3600</code></p></td><td><p>Seconds between JWKS key refresh</p></td></tr>
<tr><td><p><code>introspection.url</code></p></td><td><p>string</p></td><td><p>Required if no JWKS</p></td><td><p>RFC 7662 token introspection endpoint</p></td></tr>
<tr><td><p><code>introspection.client_id</code></p></td><td><p>string</p></td><td><p>Required</p></td><td><p>Client ID for introspection</p></td></tr>
<tr><td><p><code>introspection.client_secret</code></p></td><td><p>SecretStr</p></td><td><p>Required</p></td><td><p>Client secret for introspection</p></td></tr>
<tr><td><p><code>introspection.send_secret_in_body</code></p></td><td><p>bool</p></td><td><p><code>false</code></p></td><td><p>Send credentials in body vs. Basic auth header</p></td></tr>
<tr><td><p><code>audience</code></p></td><td><p>string</p></td><td><p><code>ogx</code></p></td><td><p>Expected <code>aud</code> claim in JWT</p></td></tr>
<tr><td><p><code>issuer</code></p></td><td><p>string</p></td><td><p><code>null</code></p></td><td><p>Expected <code>iss</code> claim — validated if set</p></td></tr>
<tr><td><p><code>claims_mapping</code></p></td><td><p>dict</p></td><td><p><code>{sub: roles, username: roles, groups: teams, team: teams, project: projects, tenant: namespaces, namespace: namespaces}</code></p></td><td><p>Maps JWT claims to access control attributes</p></td></tr>
<tr><td><p><code>tenant_claim</code></p></td><td><p>string</p></td><td><p><code>null</code></p></td><td><p>JWT claim to extract as <code>tenant_id</code></p></td></tr>
<tr><td><p><code>verify_tls</code></p></td><td><p>bool</p></td><td><p><code>true</code></p></td><td><p>TLS verification for JWKS/introspection endpoints</p></td></tr>
<tr><td><p><code>tls_cafile</code></p></td><td><p>path</p></td><td><p><code>null</code></p></td><td><p>Custom CA certificate file</p></td></tr>
</tbody>
</table>

**The Kubernetes Provider**

The Kubernetes provider allows OGX to delegate token verification directly to the underlying cluster control plane using standard ServiceAccount tokens.

**Kubernetes provider details**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>api_server_url</code></p></td><td><p>string</p></td><td><p><code>"https://kubernetes.default.svc"</code></p></td><td><p>Kubernetes API server URL</p></td></tr>
<tr><td><p><code>verify_tls</code></p></td><td><p>bool</p></td><td><p><code>true</code></p></td><td><p>TLS verification for API server</p></td></tr>
<tr><td><p><code>tls_cafile</code></p></td><td><p>path</p></td><td><p><code>null</code></p></td><td><p>Custom CA certificate file</p></td></tr>
<tr><td><p><code>claims_mapping</code></p></td><td><p>dict</p></td><td><p><code>{username: roles, groups: roles}</code></p></td><td><p>Maps K8s user info to access attributes</p></td></tr>
<tr><td><p><code>tenant_claim</code></p></td><td><p>string</p></td><td><p><code>null</code></p></td><td><p>K8s claim to extract as <code>tenant_id</code></p></td></tr>
</tbody>
</table>

**The upstream header provider \(`upstream_header`\)**

The `upstream_header` provider offloads the CPU cost of token validation entirely to an ingress gateway.

**Upstream header provider details**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>principal_header</code></p></td><td><p>string</p></td><td><p>Required</p></td><td><p>HTTP header containing authenticated user ID</p></td></tr>
<tr><td><p><code>tenant_header</code></p></td><td><p>string</p></td><td><p><code>null</code></p></td><td><p>HTTP header containing tenant ID</p></td></tr>
<tr><td><p><code>attributes_header</code></p></td><td><p>string</p></td><td><p><code>null</code></p></td><td><p>Deprecated. Header with JSON-encoded attribute dict</p></td></tr>
<tr><td><p><code>attribute_headers</code></p></td><td><p>dict</p></td><td><p><code>null</code></p></td><td><p>Maps header names to attribute categories (preferred over <code>attributes_header</code>)</p></td></tr>
</tbody>
</table>

**The GitHub token provider \(`github_token`\)**

The `github_token` provider is a lightweight option for local development, staging environments, or internal developer tools integrated with GitHub.

**GitHub token provider details**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>github_api_base_url</code></p></td><td><p>string</p></td><td><p><code>"https://api.github.com"</code></p></td><td><p>GitHub API base URL (override for GHE)</p></td></tr>
<tr><td><p><code>claims_mapping</code></p></td><td><p>dict</p></td><td><p><code>{login: roles, organizations: teams}</code></p></td><td><p>Maps GitHub user fields to access attributes</p></td></tr>
</tbody>
</table>

**The custom provider \(`custom`\)**

The `custom` provider integrates with legacy identity systems or proprietary internal authentication services without modifying OGX core code.

**Custom provider details**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>endpoint</code></p></td><td><p>string</p></td><td><p>Required</p></td><td><p>URL of the external auth endpoint (POST)</p></td></tr>
<tr><td><p><code>tenant_field</code></p></td><td><p>string</p></td><td><p><code>null</code></p></td><td><p>Field in auth response to extract as <code>tenant_id</code></p></td></tr>
</tbody>
</table>

## `UpstreamHeaderAuthProvider` trust model {#_upstreamheaderauthprovider_trust_model .section}

The `UpstreamHeaderAuthProvider` is the authentication provider for gateway-delegated deployments, where an upstream gateway, for example Authorino, Istio, or similar, handles authentication. It is not the default RHOAI configuration, but it is available for deployments that prefer centralized gateway authentication.

**Security implications:**

In this architecture, OGX relies entirely on the perimeter gateway layer to authenticate requests, sanitize incoming headers, and inject verified identity context.

Mandatory Gateway Pipeline: . Authenticate incoming client requests against the configured Identity Provider. . Strip all client-supplied identity headers prior to upstream forwarding. . Inject verified identity headers into the request context before forwarding to OGX.

This design is dangerous when OGX is directly client-reachable, because any client can set arbitrary identity headers and impersonate any user or tenant.

**Configuration example:**

```yaml
server:
  auth:
    provider_config:
      type: upstream_header
      principal_header: x-user-id
      tenant_header: x-tenant-id
      attribute_headers:
        x-user-roles: roles
        x-user-teams: teams
        x-user-namespaces: namespaces
```

where

-   `principal_header` — Specifies the authenticated user identity, required parameter.
-   `tenant_header` — Specifies the tenant partition key, optional parameter.

**Required safeguards**

-   NetworkPolicy must prevent direct client access to the OGX server pod
-   Gateway must strip x-user-id, x-tenant-id, x-user-roles, x-user-teams, x-user-namespaces from incoming client requests
-   Gateway must inject these headers only after successful authentication
