---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# OGX multi-tenancy {#overview-of-ogx-multi-tenancy}

Multi-tenancy allows teams to share infrastructure while isolating data and access. Without multi-tenancy controls, any authenticated user can view, modify or delete any other user’s resources or applications.

## Single-server versus multi-server environments {#_single_server_versus_multi_server_environments .section}

**Single-server:** A single OGX server serves all tenants. Tenant administrators manage the configurations on the shared server and provision resources to tenant users. Isolation is enforced at the application layer with JSON Web Token \(JWT\) validation and Attribute-Based Access Control \(ABAC\).

**When to use single-server multi-tenancy**

Single-server multi-tenancy is recommended when:

-   Teams share a cluster and trust the platform, but require data separation.
-   Environments where teams can share a single database, a single set of models, and a unified pod.
-   Fast deployment is necessary without the overhead of provisioning new infrastructure.

**Multi-server:** The OGX Operator deploys multiple `OGXServer` custom resources \(CRs\) within tenant admin namespaces. Isolation is enforced at the infrastructure level with Role-Based Access Control \(RBAC\), `NetworkPolicies`, and `ResourceQuotas`.

**When to use multi-server multi-tenancy**

Multi-server multi-tenancy is recommended when:

-   Tenant admins need full infrastructure isolation including, separate pods, databases, and storage.
-   Environments with strict compliance where process-level separation is mandated.
-   Tenant admins need different OGX configurations including different providers, models, and policies.
-   Tenant admins want to manage their own `OGXServer` CR and the operator reconciles into a dedicated deployment, service, and storage.

## Roles for multi-tenancy environments {#_roles_for_multi_tenancy_environments .section}

In OpenShift AI, there are various roles that manage or interact with the resources the single or multi server provides. A tenant consists of one or more namespaces that own `OGXServer` custom resources \(CRs\). By default, resources are isolated within the tenants designated namespace.

-   **Platform Admin:** Operates at the cluster or multi-server level, the platform admin installs the operator, provisions tenant namespaces, configures Role-Based Access Control \(RBAC\), `ResourceQuotas` CRs, and manages CRDs.
-   **Tenant Admin:** Operates at the namespace or single-server level, the tenant admin creates and manages `OGXServer` CRs, configures OGX providers, secrets, and networking configurations.
-   **Tenant User:** Operates at the API level, the tenant user makes requests to an API endpoint without OpenShift cluster access.

## Operator-enforced isolation {#_operator_enforced_isolation .section}

The OGX Operator enforces security and administrative boundaries. By default, the operator enforces the following isolation boundaries:

-   **Namespace-scoped resources:** All resources created by the operator, including `Deployment`, `Service`, `ServiceAccount`, `RoleBinding`, `NetworkPolicy`, or `PersistentVolumeClaim`, are created in the CR namespace.
-   **ConfigMap/ Secret references:** All `ConfigMap` and secret references in the custom resource specifications are restricted to the CR’s namespace.
-   **Network Isolation:** The `NetworkPolicy` specification is created for each distribution with the following defaults:

    **Network Isolation Rules**

    <table>
    <thead>
    <tr><th>Direction</th><th>Default Rule</th><th>Configurable</th></tr>
    </thead>
    <tbody>
    <tr><td><p>Ingress</p></td><td><p>Allow from same namespace</p></td><td><p>Yes, with the <code>allowedFrom</code> parameter</p></td></tr>
    <tr><td><p>Ingress</p></td><td><p>Allow from operator namespace</p></td><td><p>No, required for operator health checks</p></td></tr>
    <tr><td><p>Ingress</p></td><td><p>Deny all other</p></td><td><p>Yes, with the <code>allowedFrom</code> parameter</p></td></tr>
    <tr><td><p>Egress</p></td><td><p>Unrestricted or no policy</p></td><td><p>Yes, via egress rules</p></td></tr>
    <tr><td><p>Egress</p></td><td><p>Auto-include DNS (port 53)</p></td><td><p>No, always injected when egress rules are present</p></td></tr>
    </tbody>
    </table>

-   **Server pod permissions:** The server `ServiceAccount` has no Kubernetes API permissions. Secrets are injected as environment variables via `secretKeyRef`, not read at runtime by the server.
