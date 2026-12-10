---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Audit logging for distributed inference with llm-d {#audit-logging-for-distributed-inference}

When a request reaches a protected distributed inference with llm-d inference gateway route, Authorino evaluates the configured `TelemetryPolicy`fields and writes an audit record for the authorization decision to its container log.

## Event flow {#out-of-the-box-event-flow .section}

Audit logging for llm-d is configured in Red Hat Connectivity Link: custom logging fields are enabled on the Authorino custom resource, and a TelemetryPolicy that targets the inference gateway defines the fields to record. When a request reaches a route protected by an AuthPolicy, the gateway calls Authorino for the authorization decision. Authorino evaluates the TelemetryPolicy fields for that request and writes one record per decision to its container log.

Each audit record contains the authorization decision itself: timestamp, request ID, whether the request was authorized, and the response, such as `OK`, `UNAUTHENTICATED`, or`PERMISSION_DENIED`. Additional fields such as client identity, HTTP method, and request path are recorded only when a TelemetryPolicy defines a field for each. For example, each`auth.identity.user.username`, `request.method`, `request.path`, identity is absent on anonymous requests, which carry `client_anonymous: "true"`for the `auth.identity.anonymous` expression instead. Identity is also absent on `UNAUTHENTICATED` responses, not only on anonymous ones

Red Hat OpenShift AI does not configure log forwarding for these events. The events remain container logs on the Authorino pods unless you forward them yourself; see *Viewing audit logs from the CLI*.

## Configure audit logging {#customizing-audit-logging .section}

Audit logging for llm-d is configured in two steps: enable custom logging fields on the Authorino custom resource, then create a TelemetryPolicy that targets the inference gateway and defines the audit fields. A TelemetryPolicy covers whatever its `targetRef` names: a policy that targets the inference gateway \(`openshift-ai-inference` in the `openshift-ingress` namespace\) covers every `LLMInferenceService` instance exposed through that gateway.

Authorino runs in the RHCL operator installation namespace, which is `kuadrant-system` by default but can be changed during RHCL installation; run `oc get kuadrant -A` to find it on your cluster.

## Scope and limitations {#scope-and-limitations .section}

Workload type
:   Applies only to `LLMInferenceService` workloads exposed via Gateway API. Classic `InferenceService` workloads are covered by *How audit logging works for model serving*. Only requests on routes protected by an AuthPolicy reach Authorino and produce a record.

Protocol support
:   HTTP and HTTPS protocol traffic only. gRPC protocol requests are not logged.

Metadata only
:   Records capture the authorization decision and the request metadata that the TelemetryPolicy defines, but not request or response payloads. Field values are recorded as the request sent them; use only the documented fields. See the warning in Create a TelemetryPolicy for audit logging.

Dependency
:   Requires Red Hat Connectivity Link \(RHCL\) Operator 1.5.0 or later installed from the stable-1.5 channel. The default stable channel installs 1.4.x, which does not provide the TelemetryPolicy logging fields. RHCL 1.5.1 and later additionally reject TelemetryPolicy fields that read sensitive request headers.

Traffic splitting
:   When an HTTPRoute splits traffic across multiple `LLMInferenceService` backends, each client request produces one audit record with the original request path, regardless of which backend served it. The record does not indicate which backend served the request.

## Additional resources

-   [Enable audit logging for distributed inference with llm-d](../configure/enable-audit-logging-llm-d.md)
-   [Configure Authorino to enable custom audit logging fields](configure-authorino-audit-logging.dita)
-   [Create a TelemetryPolicy for audit logging](create-telemetrypolicy-audit-fields.dita)
-   [Audit log field reference for llm-d](audit-log-field-reference.dita)
