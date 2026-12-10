---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# EvalHub multi-tenancy and RBAC {#evalhub-multi-tenancy-and-rbac}

EvalHub supports namespace-based multi-tenancy, where each Kubernetes namespace represents a tenant. EvalHub enforces isolation at multiple layers, including authentication, authorization, data access, and job execution.

EvalHub enforces isolation at the following layers:

-   **Authentication** — EvalHub uses the Kubernetes `TokenReview` API to validate bearer tokens in incoming requests.
-   **Authorization** — `SubjectAccessReview` \(SAR\) checks verify that the caller has permission to perform the requested operation on EvalHub virtual resources in the target namespace. Virtual resources are logical resource names that EvalHub defines for RBAC purposes under the `trustyai.opendatahub.io` API group. They do not correspond to Kubernetes custom resource definitions. The virtual resources are `evaluations`, `collections`, `providers`, and `status-events`.
-   **Data isolation** — EvalHub scopes all database queries by `tenant_id` to prevent cross-tenant data access.
-   **Job execution** — EvalHub creates Job resources in the tenant’s namespace.

The `X-Tenant` request header determines the target tenant namespace. The `X-User` header identifies the authenticated user.

## Additional resources

-   [For the full list of virtual resources, see EvalHub roles reference section.](evalhub-roles-reference.md)
