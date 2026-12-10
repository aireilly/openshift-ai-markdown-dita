---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Audit logging for AI model access {#audit-logging-for-ai-model-access}

Audit logging captures records of client access to AI models for both `LLMInferenceService` and `InferenceService` workloads, enabling compliance with regulatory requirements in industries such as public sector, banking, insurance, and healthcare.

Audit logging is an opt-in capability that records structured audit events for client requests to AI model endpoints. `InferenceService` records use the Open Cybersecurity Schema Framework \(OCSF\) API Activity format; `LLMInferenceService` records are the Red Hat Connectivity Link Authorino authorization decision records. Each record captures who accessed which model, when, and with what outcome, so that platform teams can meet regulatory compliance obligations for AI access tracking, verify that access controls are functioning correctly, investigate access patterns and anomalies, and produce evidence for audits and compliance reporting. The opt-in design ensures no performance impact on clusters without audit logging enabled.

Audit logging is metadata-only: records contain the authorization decision, request metadata such as method and path, and the authenticated client identity, but never request or response payloads, raw authentication tokens, query strings, cookies, or arbitrary headers. For LLMInferenceService this holds when the TelemetryPolicy uses only the documented fields. This design prevents sensitive data from appearing in audit logs.

Audit logging is available for two workload types, each with its own mechanism and enablement procedure. `InferenceService` is enabled in the `DataScienceCluster` and `LLMInferenceService` is configured in Red Hat Connectivity Link:

Distributed inference with llm-d \(`LLMInferenceService`\)
:   Workloads exposed through the Gateway API. Red Hat Connectivity Link \(RHCL\) Authorino service writes records to its container log, one record per authorization decision. You can enable audit logging by configuring the Authorino custom resource and a TelemetryPolicy; see Enable audit logging for distributed inference with llm-d; see *Enable audit logging for distributed inference with llm-d*. For the mechanism and scope, see *How audit logging works for llm-d*.

Model serving \(`InferenceService`\)
:   Workloads deployed in Standard mode with authentication enabled. The `kube-rbac-proxy` sidecar on the predictor pods emitts records as OCSF API Activity events. You can enable audit logging in the DSC kserve component configuration, and optionally override it per `InferenceService`; see *Enable audit logging for model serving*. For the mechanism and scope, see *How audit logging works for model serving*.

The DataScienceCluster setting spec.components.kserve.auditLoggingProfile enables audit logging for InferenceService workloads; LLMInferenceService audit logging is configured in Red Hat Connectivity Link.

The DataScienceCluster setting spec.components.kserve.auditLoggingProfile enables audit logging for InferenceService workloads; LLMInferenceService audit logging is configured in Red Hat Connectivity Link.

!!! note
    Red Hat OpenShift AI does not configure centralized log forwarding for audit records. Audit records are container logs on the pods that emit them; retrieve them with the OpenShift CLI as described in *Viewing audit logs from the CLI*, or forward them with your own logging stack.

## Additional resources

-   [Enable audit logging for distributed inference with llm-d](../configure/enable-audit-logging-llm-d.md)
-   [Enable audit logging for model serving](../configure/enable-audit-logging-model-serving.md)
-   [How audit logging works for llm-d](audit-logging-llm-d-concept.md)
-   [How audit logging works for model serving](audit-logging-model-serving-concept.md)
-   [Viewing audit logs from the CLI](view-audit-logs-cli.dita)
-   [Open Cybersecurity Schema Framework](https://schema.ocsf.io/)
