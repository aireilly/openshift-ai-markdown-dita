---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# EvalHub API, configuration, and roles {#evalhub-api-configuration-and-roles}

Look up API endpoints, server configuration parameters, tenant authorization resources, and risk assessment settings for EvalHub to configure, integrate, or troubleshoot the evaluation platform accurately.

Use this section when you need exact parameter names, endpoint paths, supported verbs, or configuration defaults. This section includes the following reference topics:

API endpoints
:   REST API paths, methods, and descriptions for evaluation jobs, providers, collections, and health checks. The OpenAPI 3.1.0 specification is available at `/openapi.yaml`.

Server configuration
:   Parameters for service, database, MLflow, and OpenTelemetry configuration, settable through `config/config.yaml` or environment variables.

Tenant authorization roles
:   Virtual Kubernetes resources and verbs that EvalHub uses for `SubjectAccessReview` checks when authorizing tenant API requests.

Risk assessment configuration
:   Garak scan parameters, SDG flow settings, and EvalHub job parameters for customizing automated risk assessments.
