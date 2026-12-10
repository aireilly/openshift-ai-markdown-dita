---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Audit logging scope and limitations {#audit-logging-scope-and-limitations}

Audit logging for AI model access has specific scope boundaries and technical limitations that affect what is logged and where the capability applies.

## Scope {#scope .section}

Audit logging applies only to `LLMInferenceService` workloads exposed via Gateway API. Each request to an `LLMInferenceService` endpoint passes through the Authorino authorization layer, which generates the audit log record.

## Client identity requirements {#client-identity-requirements .section}

Client identity appears in audit logs only when the request includes authentication credentials that the authorization layer can extract. The TelemetryPolicy logging configuration defines how client identity is extracted from the authentication context.

Anonymous requests
:   A request without credentials to a service that requires authentication produces a record with response `UNAUTHENTICATED` and no `client_identity` field. A request to a service with authentication disabled produces a record with response `OK` and `custom.client_anonymous` set to `true`. No field is ever null; Authorino omits a field whose expression does not resolve.

Multiple identity sources
:   The client identity is the Kubernetes username returned by the token review that the gateway AuthPolicy performs: the OpenShift username for users, or `system:serviceaccount:namespace:name` for service accounts. The TelemetryPolicy does not select an identity source.

## Traffic-split behavior {#traffic-split-behavior .section}

When a Gateway API HTTPRoute implements traffic splitting across multiple `LLMInferenceService` backends \(for example, blue-green deployment or canary release\), audit logs are generated at the authorization layer before traffic splitting occurs.

Each client request produces one audit log record with the original request path, regardless of which backend the request is routed to. The audit log does not indicate which backend served the request.

## Model identification assumptions {#model-identification-assumptions .section}

The audit log `request_path` field identifies the model endpoint accessed by the client. This relies on HTTPRoute configuration that maps paths to `LLMInferenceService` instances.

## Performance considerations {#performance-considerations .section}

The opt-in design ensures no performance impact on clusters without audit logging enabled:

-   When `enableLoggingFields: false` \(default\), Authorino does not extract custom fields
-   When `enableLoggingFields: true` but no TelemetryPolicy custom fields are defined, extraction overhead is negligible
-   The `loggingFieldsMaxValueBytes` parameter controls field size overhead in logs
