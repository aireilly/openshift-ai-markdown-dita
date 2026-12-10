---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Audit logging for model serving {#audit-logging-for-model-serving}

Audit logging for `InferenceService` workloads produces OCSF API Activity events on the `odh-kube-rbac-proxy` sidecar of each Route-exposed deployment.

## How audit events are collected {#event-flow .section}

When you configure audit logging for model serving in the `DataScienceCluster`\(DSC\) kserve component configuration, the following components produce the audit events:

1.  The **rhods-operator** reconciles the setting into the `kserve-config` ConfigMap
2.  The **KServe controller** propagates the configuration to the `InferenceService` deployments
3.  The **`odh-kube-rbac-proxy` sidecar** of each deployment is configured with the metadata audit profile and emits OCSF 1.9.0 API Activity events to its stdout

The `odh-kube-rbac-proxy` sidecar authenticates requests to Route-exposed `InferenceService` endpoints by validating bearer tokens against the Kubernetes TokenReview API, and authorizes them with SubjectAccessReview. The audit records contain the authenticated client identity derived from TokenReview, never the raw token.

Red Hat OpenShift AI does not configure log forwarding for these events. The events remain container logs on the `InferenceService` pods unless you forward them yourself; see *Viewing audit logs from the CLI*.

## Per-InferenceService overrides {#per-inferenceservice-overrides .section}

The DSC setting is the platform default for all `InferenceService` workloads. You can override it for individual workloads with an audit logging profile annotation on the `InferenceService`: use the `metadata` profile to enable audit logging for a compliance-required endpoint, or the `none` profile to disable it for a latency-sensitive endpoint. See *Override audit logging for an individual InferenceService*.

## Scope and limitations {#scope-and-limitations .section}

Workload type
:   Applies only to `InferenceService` workloads exposed via OpenShift Routes in Standard mode with authentication enabled. `LLMInferenceService` workloads are covered by *How audit logging works for llm-d*.

Deployment mode
:   Standard mode only. Serverless mode `InferenceService` workloads do not use the `odh-kube-rbac-proxy` sidecar.

Authenticated identity
:   Records contain the authenticated identity derived via TokenReview. Requests must present a bearer token; anonymous requests are not logged.

Protocol support
:   HTTP and HTTPS protocol traffic only.

Metadata only
:   Records capture the authenticated identity, `InferenceService` name and namespace, request method and path, response status code, source IP, and timestamps. They never contain request or response bodies, raw bearer tokens, query strings, cookies, or arbitrary headers.

## Additional resources

-   [Enable audit logging for model serving](../configure/enable-audit-logging-model-serving.md)
-   [Override audit logging for an individual InferenceService](override-isvc-audit-logging.dita)
-   [Audit log field reference for model serving](audit-log-field-reference-isvc.dita)
