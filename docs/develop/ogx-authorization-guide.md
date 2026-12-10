---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Authorization guidelines {#ogx-authorization-guide}

OGX enforces authorization at three independent layers, evaluated in order:

```terminal
Request ──► Route Authorization ──► Resource ABAC ──► Tenant Isolation
```

## Route-level authorization {#_route_level_authorization .section}

The `RouteAuthorizationMiddleware` parameter evaluates route-level access rules before the request reaches any resource logic.

**Role structure**

```yaml
server:
  auth:
    route_policy:
      # Admins can access all routes
      - permit:
          paths: "*"
        when: "user with admin in roles"
        description: "admins have access to all routes"

      # Developers can access chat and inference
      - permit:
          paths:
            - "/v1/chat/completions"
            - "/v1/responses*"
        when: "user with developer in roles"
        description: "developers can use inference APIs"

      # Block everything else
      - forbid:
          paths: "*"
        description: "deny all unmatched routes"
```

If no `route_policy` is configured, all routes are allowed.

## Resource-level ABAC {#_resource_level_abac .section}

After route authorization, the `is_action_allowed()` function evaluates resource-level access using Attribute-Based Access Control \(ABAC\).

The OGX distribution ships with an explicit `access_policy` that is more restrictive than the code-level fallback. This policy defines the following: anyone can read system-registered resources, including models and built-in tool groups. Any authenticated user can create resources, but only the owner can read, update, or delete user-created resources. There is no attribute-based sharing in this distribution.

**Default policy in the OGX distribution**

```yaml
access_policy:
  - permit:
      actions: [read]
    when: resource is unowned
    description: "All users can read system resources"
  - permit:
      actions: [create]
    description: "Authenticated users can create resources"
  - permit:
      actions: [read, update, delete]
    when: user is owner
    description: "Owners can manage their own resources"
```

You can customize the `access_policy` parameters as well.

**Example custom policy**

```yaml
server:
  auth:
    access_policy:
      - permit:
          actions: [create, read, update, delete]
          resource: "model::*"
        when: "user with admin in roles"
        description: "admins have full access to all models"

      - permit:
          actions: [read]
          resource: "model::*"
        when: "user in owners teams"
        description: "team members can read team models"

      - forbid:
          actions: [create, delete]
          resource: "vector_store::*"
        unless: "user with admin in roles"
        description: "only admins can create or delete vector stores"
```

## Tenant isolation {#_tenant_isolation .section}

Tenant isolation is the outermost authorization layer and is evaluated before ABAC. The `TenancyMiddleware` and `AuthorizedSqlStore` parameters enforce tenant boundaries.

**Tenant isolation modes**

<table>
<thead>
<tr><th>Mode</th><th>Behavior</th><th>Use case</th></tr>
</thead>
<tbody>
<tr><td><p><code>disabled</code> (default)</p></td><td><p>No tenant enforcement.</p></td><td><p>Development, single-tenant, and ABAC-only deployments</p></td></tr>
<tr><td><p><code>single</code></p></td><td><p>All resources belong to one configured tenant. <code>default_tenant_id</code> is injected into every request.</p></td><td><p>Single-tenant production with explicit tenant tagging</p></td></tr>
<tr><td><p><code>multi</code></p></td><td><p>Full tenant isolation. Every request must resolve a <code>tenant_id</code> from authentication. Requests without a tenant are rejected.</p></td><td><p>Multi-tenant production</p></td></tr>
</tbody>
</table>

OGX enforces tenant isolation through the following mechanisms:

-   **Hard partitioning** — `AuthorizedSqlStore` appends a `WHERE tenant_id = ?` clause to every query before evaluating ABAC policies.
-   **Default deny** — In `multi` mode, if a request has no `tenant_id`, it generates a `WHERE 1=0` predicate, ensuring the query returns zero records by default.
-   **Intra-tenant ABAC** — Attribute-Based Access Control policies are evaluated only after tenant boundary filtering has succeeded.

**Tenant isolation resolution by auth provider**

<table>
<thead>
<tr><th>Auth Provider</th><th>Tenant Source</th><th>Configuration</th></tr>
</thead>
<tbody>
<tr><td><p><code>upstream_header</code></p></td><td><p>Dedicated header</p></td><td><p><code>tenant_header: x-tenant-id</code></p></td></tr>
<tr><td><p><code>oauth2_token</code></p></td><td><p>JWT claim</p></td><td><p><code>tenant_claim: tenant</code></p></td></tr>
<tr><td><p><code>kubernetes</code></p></td><td><p>K8s user info claim</p></td><td><p><code>tenant_claim: namespace</code></p></td></tr>
<tr><td><p><code>custom</code></p></td><td><p>Auth endpoint response field</p></td><td><p><code>tenant_field: tenant_id</code></p></td></tr>
<tr><td><p>None, dev mode</p></td><td><p>Server config default</p></td><td><p><code>default_tenant_id</code> in tenancy config</p></td></tr>
</tbody>
</table>

## Access policy configuration reference {#_access_policy_configuration_reference .section}

**Actions** The `Action` enum defines the four CRUD operations used in access control rules:

**Resource action definitions**

<table>
<thead>
<tr><th>Action</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>create</code></p></td><td><p>Register a new resource</p></td></tr>
<tr><td><p><code>read</code></p></td><td><p>Retrieve or list resources</p></td></tr>
<tr><td><p><code>update</code></p></td><td><p>Modify an existing resource</p></td></tr>
<tr><td><p><code>delete</code></p></td><td><p>Remove a resource</p></td></tr>
</tbody>
</table>

**AccessRule \(Resource-Level\)**

Each `AccessRule` defines a permit or forbid scope with optional conditions. Rules are evaluated in declaration order: first-match priority, default deny.

**Policy evaluation rule fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Validation</th></tr>
</thead>
<tbody>
<tr><td><p><code>permit</code></p></td><td><p>Scope</p></td><td><p>One of permit/forbid</p></td><td><p>Mutually exclusive with <code>forbid</code></p></td></tr>
<tr><td><p><code>forbid</code></p></td><td><p>Scope</p></td><td><p>One of permit/forbid</p></td><td><p>Mutually exclusive with <code>permit</code></p></td></tr>
<tr><td><p><code>when</code></p></td><td><p>string | list[string]</p></td><td><p>No</p></td><td><p>Mutually exclusive with <code>unless</code></p></td></tr>
<tr><td><p><code>unless</code></p></td><td><p>string | list[string]</p></td><td><p>No</p></td><td><p>Mutually exclusive with <code>when</code></p></td></tr>
<tr><td><p><code>description</code></p></td><td><p>string</p></td><td><p>No</p></td><td><p>Used in audit logs</p></td></tr>
</tbody>
</table>

**Scope**

**Scope fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>principal</code></p></td><td><p>string</p></td><td><p><code>null</code> (matches all)</p></td><td><p>Exact match on user principal</p></td></tr>
<tr><td><p><code>actions</code></p></td><td><p>Action | list[Action]</p></td><td><p>(required)</p></td><td><p>Action(s) this rule applies to</p></td></tr>
<tr><td><p><code>resource</code></p></td><td><p>string</p></td><td><p><code>null</code> (matches all)</p></td><td><p>Resource pattern — exact (<code>model::my-model</code>), wildcard (<code>model::*</code>), or regex (<code>regex:model::(llama|mistral)-.*</code>)</p></td></tr>
</tbody>
</table>

**RouteAccessRule \(Route-Level\)**

The `RouteAccessRule` structure is similar to the `AccessRule`, but scoped to API routes instead of resources.

**RouteAccessRule fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Validation</th></tr>
</thead>
<tbody>
<tr><td><p><code>permit</code></p></td><td><p>RouteScope</p></td><td><p>One of permit/forbid</p></td><td><p>Mutually exclusive with <code>forbid</code></p></td></tr>
<tr><td><p><code>forbid</code></p></td><td><p>RouteScope</p></td><td><p>One of permit/forbid</p></td><td><p>Mutually exclusive with <code>permit</code></p></td></tr>
<tr><td><p><code>when</code></p></td><td><p>string | list[string]</p></td><td><p>No</p></td><td><p>Mutually exclusive with <code>unless</code></p></td></tr>
<tr><td><p><code>unless</code></p></td><td><p>string | list[string]</p></td><td><p>No</p></td><td><p>Mutually exclusive with <code>when</code></p></td></tr>
<tr><td><p><code>description</code></p></td><td><p>string</p></td><td><p>No</p></td><td><p>Used in audit logs</p></td></tr>
</tbody>
</table>

**RouteScope**

**Route scope fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>paths</code></p></td><td><p>string | list[string]</p></td><td><p>Path pattern(s): exact (<code>"/v1/chat/completions"</code>), prefix wildcard (<code>"/v1/files*“), full wildcard (”*"</code>), or regex (<code>"regex:/v1/(chat|inference)/.*"</code>)</p></td></tr>
</tbody>
</table>

**Condition Grammar**

The `when` and `unless` fields accept the following condition expressions:

**ABAC condition expressions**

<table>
<thead>
<tr><th>Expression</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>user is owner</code></p></td><td><p>User principal matches resource owner principal (same tenant)</p></td></tr>
<tr><td><p><code>user is not owner</code></p></td><td><p>User is not the resource owner</p></td></tr>
<tr><td><p><code>user with &lt;value&gt; in &lt;attribute&gt;</code></p></td><td><p>User has <code>&lt;value&gt;</code> in their <code>&lt;attribute&gt;</code> list</p></td></tr>
<tr><td><p><code>user with &lt;value&gt; not in &lt;attribute&gt;</code></p></td><td><p>User does not have <code>&lt;value&gt;</code> in their <code>&lt;attribute&gt;</code> list</p></td></tr>
<tr><td><p><code>user in owners &lt;attribute&gt;</code></p></td><td><p>User shares a value in <code>&lt;attribute&gt;</code> with the resource owner</p></td></tr>
<tr><td><p><code>user not in owners &lt;attribute&gt;</code></p></td><td><p>User does not share a value in <code>&lt;attribute&gt;</code> with the resource owner</p></td></tr>
<tr><td><p><code>resource is unowned</code></p></td><td><p>Resource has no owner</p></td></tr>
</tbody>
</table>
