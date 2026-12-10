---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Hardening recommendations {#ogx-hardening-recs}

**Deployment hardening checklist**

<table>
<thead>
<tr><th>Category</th><th>Action</th></tr>
</thead>
<tbody>
<tr><td><p>Authentication</p></td><td><p>Configure an auth provider (<code>oauth2_token</code> or <code>upstream_header</code> behind a gateway)</p></td></tr>
<tr><td><p>Authentication</p></td><td><p>Ensure FIPS-approved JWT algorithms only (no HS*)</p></td></tr>
<tr><td><p>Gateway Trust</p></td><td><p>If using <code>upstream_header</code>, verify gateway-only reachability via <code>NetworkPolicy</code></p></td></tr>
<tr><td><p>Gateway Trust</p></td><td><p>If using <code>upstream_header</code>, configure gateway to strip identity headers before forwarding</p></td></tr>
<tr><td><p>TLS</p></td><td><p>Verify <code>--insecure</code> flag is not used — TLS must be enforced in production</p></td></tr>
<tr><td><p>TLS</p></td><td><p>Enable TLS on OGX server or terminate at gateway</p></td></tr>
<tr><td><p>TLS</p></td><td><p>Configure CA bundle for custom CAs</p></td></tr>
<tr><td><p>Authorization</p></td><td><p>Configure <code>route_policy</code> for API-level access control</p></td></tr>
<tr><td><p>Authorization</p></td><td><p>Configure <code>access_policy</code> for resource-level ABAC</p></td></tr>
<tr><td><p>Tenancy</p></td><td><p>Enable multi-tenancy mode for multi-tenant deployments</p></td></tr>
<tr><td><p>Secrets</p></td><td><p>Label all referenced Secrets with <code>ogx.io/watch: "true"</code></p></td></tr>
<tr><td><p>NetworkPolicy</p></td><td><p>Verify operator-managed <code>NetworkPolicy</code> is enabled (default)</p></td></tr>
<tr><td><p>NetworkPolicy</p></td><td><p>Add egress rules for production, restrict outbound to known destinations</p></td></tr>
<tr><td><p>Guardrails</p></td><td><p>Configure <code>moderation_endpoint</code> for content safety</p></td></tr>
<tr><td><p>HSTS</p></td><td><p>Verify HSTS is active when TLS is enabled, default: 1 year</p></td></tr>
<tr><td><p>Monitoring</p></td><td><p>Verify operator metrics endpoint is localhost-bound, port 8080; consider enabling <code>kube-rbac-proxy</code> if authenticated access is needed</p></td></tr>
</tbody>
</table>

## Container security context {#_container_security_context .section}

All OGX workloads run with restricted security contexts. These settings are defaults in the operator and are not user-configurable, they cannot be weakened with the CRD.

**OGX server container**

```yaml
securityContext:
  runAsNonRoot: true
  allowPrivilegeEscalation: false
  seccompProfile:
    type: RuntimeDefault
  capabilities:
    drop:
      - "ALL"
```

**OGX server pod-level**

```yaml
securityContext:
  runAsNonRoot: true
  seccompProfile:
    type: RuntimeDefault
```

**Operator kube-rbac-proxy sidecar**

```yaml
securityContext:
  allowPrivilegeEscalation: false
  capabilities:
    drop:
      - "ALL"
```

**RBAC least privilege**

<table>
<thead>
<tr><th>Resource</th><th>Verbs</th><th>Security Note</th></tr>
</thead>
<tbody>
<tr><td><p><code>secrets</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td><td><p>Read-only — the operator never creates or modifies secrets, only reads references</p></td></tr>
<tr><td><p><code>configmaps</code>, <code>persistentvolumeclaims</code></p></td><td><p><code>create</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td><td><p>Full lifecycle management for managed resources</p></td></tr>
<tr><td><p><code>deployments</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td><td><p>Full lifecycle for OGX server deployments</p></td></tr>
<tr><td><p><code>serviceaccounts</code>, <code>services</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td><td><p>Per-instance SA and ClusterIP service</p></td></tr>
<tr><td><p><code>networkpolicies</code>, <code>ingresses</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td><td><p>Network access management</p></td></tr>
<tr><td><p><code>horizontalpodautoscalers</code>, <code>poddisruptionbudgets</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td><td><p>Scaling and availability</p></td></tr>
<tr><td><p><code>servicemonitors</code>, <code>prometheusrules</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td><td><p>Monitoring integration</p></td></tr>
<tr><td><p><code>clusterrolebindings</code></p></td><td><p><code>delete</code>, <code>get</code>, <code>list</code></p></td><td><p>Cleanup only — no create (used for upgrade cleanup of legacy bindings)</p></td></tr>
<tr><td><p><code>clusterroles</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td><td><p>Read-only — used to verify existence</p></td></tr>
<tr><td><p><code>rolebindings</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td><td><p>Per-instance SCC binding</p></td></tr>
<tr><td><p><code>securitycontextconstraints</code></p></td><td><p><code>use</code> (limited to <code>nonroot-v2</code>)</p></td><td><p>SCC usage restricted to non-root only</p></td></tr>
<tr><td><p><code>ogxservers</code>, <code>ogxservers/status</code>, <code>ogxservers/finalizers</code></p></td><td><p>Full CRUD</p></td><td><p>Primary CRD management</p></td></tr>
</tbody>
</table>

RBAC recommendations
:   -   Do not grant the operator’s ServiceAccount additional ClusterRoles beyond manager-role and proxy-role
-   The operator does not need cluster-admin — reject any deployment that requests it
-   Per-instance ServiceAccounts are scoped to the OGXServer’s namespace

## Network segmentation {#_network_segmentation .section}

**Egress Restrictions**

Disabled by default, the operator’s default NetworkPolicy restricts ingress only. For production deployments, define outbound rules under `spec.network.policy.egress` to restrict connections to trusted provider endpoints. When egress rules are set, the operator automatically appends a `kube-dns` rule to preserve DNS resolution.

**Cross-Namespace Ingress Rules:**

-   Operator namespace: Always permitted for status health probes.
-   OpenShift router namespaces: Permitted when spec.network is defined.
-   Other namespaces: Require custom ingress rules or peers.

!!! note
    Custom ingress rules override defaults. Always re-include same-namespace and operator-namespace peers explicitly when adding custom rules.

## Audit logging {#_audit_logging .section}

**Authentication events**

<table>
<thead>
<tr><th>Event</th><th>Level</th><th>Fields Logged</th><th>Sensitive Data</th></tr>
</thead>
<tbody>
<tr><td><p>Auth success</p></td><td><p><code>DEBUG</code></p></td><td><p><code>principal</code>, <code>attributes_count</code>, <code>tenant_id</code></p></td><td><p>Never logs tokens or attribute values — only the count.</p></td></tr>
<tr><td><p>Token validation failure</p></td><td><p><code>WARNING</code></p></td><td><p><code>error</code> (message only)</p></td><td><p>Never logs the token itself.</p></td></tr>
<tr><td><p>Auth service unavailable</p></td><td><p><code>WARNING</code></p></td><td><p><code>error</code></p></td><td><p>N/A</p></td></tr>
<tr><td><p>Auth request timeout</p></td><td><p><code>WARNING</code></p></td><td><p><b>(none)</b></p></td><td><p>N/A</p></td></tr>
<tr><td><p>Unauthenticated access to public endpoint</p></td><td><p><code>DEBUG</code></p></td><td><p><code>path</code></p></td><td><p>N/A</p></td></tr>
</tbody>
</table>

**Authorization events**

<table>
<thead>
<tr><th>Event</th><th>Level</th><th>Fields Logged</th></tr>
</thead>
<tbody>
<tr><td><p>Route authorization decision</p></td><td><p><code>DEBUG</code></p></td><td><p><code>decision</code> (APPROVED/DENIED), <code>user</code>, <code>route</code>, <code>rule_index</code>, <code>reason</code></p></td></tr>
<tr><td><p>Resource ABAC decision</p></td><td><p><code>DEBUG</code></p></td><td><p><code>decision_str</code>, <code>user_str</code>, <code>qualified_resource_id</code>, <code>action</code>, <code>index</code>, <code>reason</code></p></td></tr>
</tbody>
</table>

**Parameters that are never logged**

-   Bearer tokens or API keys
-   Full user attribute values \(only counts\)
-   Secret values or credential content
-   Request/response bodies

**HSTS Configuration**

When TLS is enabled on the OGX server, HTTP Strict Transport Security \(HSTS\) is automatically active.

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>hsts_max_age</code></p></td><td><p><code>int</code></p></td><td><p><code>31536000</code>, 1 year</p></td><td><p>HSTS max-age directive in seconds. Set to <code>0</code> to disable</p></td></tr>
</tbody>
</table>

The HSTS header includes includeSubDomains. This is configured at the OGX server level `ServerConfig` in `datatypes.py`, not at the CRD level.
