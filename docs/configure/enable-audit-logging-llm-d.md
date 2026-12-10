---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable audit logging for distributed inference with llm-d {#enable-audit-logging-for-distributed-inference}

Enable audit logging for `LLMInferenceService` workloads by enabling custom logging fields on the Authorino custom resource and creating a TelemetryPolicy for the inference gateway. Authorino writes one record per authorization decision to its container log.

## Prerequisites

-   You have Red Hat Connectivity Link \(RHCL\) Operator version 1.5.0 or later is installed from the `stable-1.5` channel. The default stable channel installs 1.4.x, which does not provide the TelemetryPolicy logging fields.
-   You have cluster-admin access. The Authorino custom resource is in the kuadrant-system namespace and the TelemetryPolicy is created in the openshift-ingress namespace.
-   You have at least one `LLMInferenceService` workload that is deployed with a Gateway API
-   You have configured Authorino to enable custom logging fields, see *Configure Authorino to enable custom audit logging fields*for more information.

## About this task

You can configure audit logging for llm-d by following two steps: enable custom logging fields on the Authorino custom resource, then create a TelemetryPolicy that targets the inference gateway with the documented fields. The DataScienceCluster audit logging profile applies to InferenceService workloads only.

Each audit record is an Authorino decision log entry. It contains the timestamp, request ID, whether the request was authorized, the response, for example `OK`, `UNAUTHENTICATED`, or `PERMISSION_DENIED`, and the custom fields that are defined in the TelemetryPolicy. Authorino writes the records to the container log of the Authorino pods in the kuadrant-system namespace.

Red Hat OpenShift AI does not configure log forwarding for these records; retrieve them from the Authorino pods with the OpenShift CLI. See Viewing audit logs from the CLI. To capture additional fields beyond the OCSF profile, see *Configure Authorino to enable custom audit logging fields*.

## Procedure

1.  Create a TelemetryPolicy that targets the inference gateway. See*Create a TelemetryPolicy for audit logging*.

    ```yaml
    apiVersion: extensions.kuadrant.io/v1alpha1
    kind: TelemetryPolicy
    metadata:
      name: inference-gateway-audit-logging
      namespace: openshift-ingress
    spec:
      targetRef:
        group: gateway.networking.k8s.io
        kind: Gateway
        name: openshift-ai-inference
      logging:
        default:
          fields:
            client_identity: auth.identity.user.username
            client_anonymous: auth.identity.anonymous
            request_method: request.method
            request_path: request.path
    ```

2.  Send a test request to an `LLMInferenceService` endpoint and verify that an audit record appears in the Authorino logs:

    ```bash
    oc logs -n kuadrant-system -l authorino-resource=authorino --tail=50 | grep '"outgoing authorization response"'
    ```

    Each matching line is one audit record. The custom fields appear with the custom prefix, for example `custom.client_identity`. The records are structured JSON containing the timestamp, request ID, authorization decision, and response.


## Verification

Audit logging is enabled. Each authorization decision for a request to an LLMInferenceService endpoint exposed through the inference gateway produces one audit record in the Authorino logs. To retrieve the records, see *Viewing audit logs from the CLI*.

## Next steps

For the fields that appear in the audit records, see *Audit log field reference for llm-d*. To change the log level or the maximum field value size, see *Authorino CR logging parameters*.
