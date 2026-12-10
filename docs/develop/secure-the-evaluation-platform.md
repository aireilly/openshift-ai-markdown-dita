---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Evaluation platform security and access control {#evaluation-platform-security-and-access-control}

Configure authentication, multi-tenancy, and role-based access control for EvalHub to protect evaluation workloads and ensure that only authorized users and automation can access tenant resources.

Without proper security controls, evaluation jobs can access data and model endpoints across team boundaries, and unauthorized users can submit workloads that consume shared cluster resources. When multiple teams share an evaluation platform, each team needs confidence that their evaluation data, results, and model endpoint credentials remain isolated.

To secure shared evaluation platforms across multiple teams, you can implement multi-tenancy, authentication, and access controls in OpenShift AI to do the following:

Control model endpoint access
:   Authenticate to protected model endpoints by using API keys or ServiceAccount tokens so that evaluations can reach secured inference services without exposing credentials.

Isolate data and workloads
:   Scope evaluation jobs, results, and provider configurations to individual namespaces so that teams cannot access each other’s evaluation data.

Granular access control
:   Assign fine-grained permissions by using Kubernetes RBAC so that only authorized users, service accounts, and groups can submit and manage evaluations within a tenant.

## How evaluation platform security works in OpenShift AI {#_how_evaluation_platform_security_works_in_openshift_ai .section}

EvalHub validates every API request through the Kubernetes `TokenReview` and `SubjectAccessReview` APIs, enforcing authentication and authorization at the platform level. All data is scoped by tenant namespace, and evaluation jobs run in the tenant’s own namespace.

To secure the evaluation platform, follow these high-level steps:

-   Configure model endpoint authentication so that EvalHub can reach protected models. You can store API keys as Kubernetes Secrets or use automatic `ServiceAccount` token injection for KServe-served models.
-   Register namespaces as EvalHub tenants so that the TrustyAI Operator provisions the required service accounts, roles, and role bindings for job execution in each tenant namespace.
-   Grant users and automation access to EvalHub by creating Roles and RoleBindings that map principals to EvalHub virtual resources such as `evaluations`, `collections`, and `providers`.
