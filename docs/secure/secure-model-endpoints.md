---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Authentication and authorization controls for your model endpoints {#secure-model-endpoints}

By default, deployed model endpoints accept requests from any caller that can reach them. To prevent unauthorized access and enforce your organization’s security requirements, you can configure authentication and authorization controls for your model endpoints.

OpenShift AI provides the following authentication and authorization mechanisms to help you protect model endpoints across model serving platforms:

Controlled access
:   Require callers to authenticate before reaching your model endpoints to verify identity and prevent unauthorized requests.

Role-based authorization
:   Restrict which users, teams, or service accounts can access specific models to enforce least-privilege access policies across your organization.

Consistent security across platforms
:   Apply authentication to model endpoints regardless of whether you use KServe, Distributed Inference with llm-d, or Models-as-a-Service.

Authentication and authorization options by platform

OpenShift AI provides the following options depending on your serving platform:

-   Configure token-based authentication for KServe deployments so that callers must present a valid token with each request.
-   Configure Red Hat Connectivity Link for Distributed Inference with llm-d deployments to validate requests at the gateway before they reach your inference service.
-   Configure Gateway API resources for Distributed Inference with llm-d to route inference traffic through a managed gateway that enforces security policies on incoming requests.
-   Configure OAuth authentication with role-based access policies for OGX to grant or restrict model access based on user roles.
-   Create subscription-based access controls and API keys for Models-as-a-Service to govern which teams can access which models.
