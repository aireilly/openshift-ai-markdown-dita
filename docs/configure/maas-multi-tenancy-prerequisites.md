---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Multi-tenancy prerequisites for Models-as-a-Service {#maas-multi-tenancy-prerequisites}

Before you evaluate MaaS multi-tenancy, verify that the base MaaS deployment, required platform dependencies, tenant identity, and administrative access are ready.

## Technology Preview scope {#maas-multi-tenancy-prerequisites-preview-scope .section}

!!! important
    MaaS multi-tenancy is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production.

## Platform prerequisites {#platform-prerequisites .section}

-   The base MaaS deployment is installed and its default tenant is ready.
-   The Gateway API and the gateway implementation required by the current release are installed and ready.
-   You have cluster administrator privileges or equivalent access to create and inspect tenant resources.
-   You have access to the OpenShift CLI compatible with your Red Hat OpenShift cluster version.

AITenant resources are managed in the `ai-tenants` namespace by default. This namespace is configurable; confirm the correct management namespace with your cluster administrator.

## Tenant prerequisites {#tenant-prerequisites .section}

-   Choose a unique tenant name that meets the current release naming rules.
-   For model backends that use an `HTTPRoute`, the Gateway must be claimed by one `AITenant`; the admission webhook rejects a Gateway already claimed by another tenant. MaaSModelRef reconciliation separately resolves the tenant from the route's Gateway parent references. Check that the route does not reference Gateways owned by different tenants. For routine deployments, omit `spec.tenantRef` and let MaaS derive the tenant; set it only when an advanced use case requires an explicit override.
-   Define the users, groups, or service accounts that need access. Access is not granted automatically.

## Additional resources

-   [Provision a MaaS tenant](provision-maas-tenant.md)
-   [MaaS multi-tenancy known limitations](maas-multi-tenancy-known-limitations.dita)
