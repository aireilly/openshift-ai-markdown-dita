---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# EvalHub tenancy deployment modes {#evalhub-tenancy-modes}

EvalHub supports multi-tenant and per-tenant deployment modes. Choose the deployment mode that matches your organization namespace isolation requirements, administrative access constraints, and team collaboration patterns.

The deployment mode controls RBAC provisioning, namespace access patterns, and whether cluster-admin involvement is required.

EvalHub provides two distinct deployment modes through the `spec.tenancy` field in the EvalHub custom resource.

Multi-tenant mode
:   Multi-tenant mode \(`spec.tenancy: multi`\) deploys a shared control plane that serves multiple tenant namespaces from a central namespace. This deployment topology enables multiple teams to share evaluation infrastructure while maintaining logical separation through Kubernetes RBAC. This is the default EvalHub deployment mode.

    Multi-tenant deployments require cluster-admin access to label tenant namespaces.

Single-tenant mode
:   Single-tenant mode \(`spec.tenancy: single`\) deploys a dedicated EvalHub instance that operates entirely within its own namespace. Single-tenant deployments require only namespace-admin or edit permissions.

## Additional resources

-   [Deploy a per-tenant EvalHub instance](evalhub-deploy-per-tenant-proc.md)
