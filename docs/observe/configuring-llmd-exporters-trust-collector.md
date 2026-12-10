---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure llm-d exporters to trust the collector certificate {#configuring-llmd-exporters-trust-collector}

Configure an `LLMInferenceService` telemetry exporter to trust the TLS certificate presented by the monitoring stack's OpenTelemetry Collector.

## Prerequisites

-   The monitoring stack is deployed with TLS enabled on its OTLP receivers.
-   You have cluster administrator access to label the workload namespace.
-   You have an `LLMInferenceService` deployed.

## About this task

By default, llm-d inference servers do not trust the collector's certificate when they export OTLP telemetry. This procedure enrolls the workload namespace, opts the `LLMInferenceService` into OTLP egress, points its tracing exporter at the collector's TLS endpoint, and supplies the certificate authority bundle.

The collector accepts OTLP traffic only from namespaces labeled `monitoring.opendatahub.io/otlp=true`, and only from pods that carry the labels that llm-d adds to your workloads. You do not add the pod labels yourself.

## Procedure

1.  Enroll the namespace that runs the inference workloads. As a cluster administrator, label the namespace:

    ```bash
    oc label namespace <workload-namespace> monitoring.opendatahub.io/otlp=true
    ```

    Only a cluster administrator can set this label. The admission webhook rejects attempts by other users.

2.  Opt the `LLMInferenceService` into OTLP egress. The controller creates the egress network policy only when the following annotation is set to `true`:

    ```bash
    oc annotate llmisvc <llm-isvc-name> -n <workload-namespace> \
      serving.kserve.io/enable-tracing-egress-network-policy=true
    ```

3.  Make the collector's certificate authority bundle available to the workload.

    The certificate comes from the OpenShift service-CA. The bundle is already mounted in pods that mount a service account token, at `/var/run/secrets/kubernetes.io/serviceaccount/service-ca.crt`. Set `OTEL_EXPORTER_OTLP_CERTIFICATE` to that path in the next step. If the workload does not mount a service account token, mount the `openshift-service-ca.crt` ConfigMap and point the variable at its `service-ca.crt` key.

4.  Configure the exporter to use the collector's TLS endpoint.

    Set the tracing endpoint and add the environment variables to the `main` container of the `LLMInferenceService`:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: <llm-isvc-name>
      namespace: <workload-namespace>
      annotations:
        serving.kserve.io/enable-tracing-egress-network-policy: "true"
    spec:
      # Your existing model, runtime, and template settings.
      tracing:
        exporter: otlp
        exporterEndpoint: https://data-science-collector-collector-headless.redhat-ods-monitoring.svc.cluster.local:4317
        sampler: parentbased_traceidratio
        samplerArg: "0.1"
      template:
        containers:
          - name: main
            env:
              - name: OTEL_EXPORTER_OTLP_PROTOCOL
                value: grpc
              - name: OTEL_EXPORTER_OTLP_CERTIFICATE
                value: /var/run/secrets/kubernetes.io/serviceaccount/service-ca.crt
    ```

    Replace `redhat-ods-monitoring` in the endpoint with the namespace where the collector runs. For an Open Data Hub deployment, the namespace is typically `opendatahub`.

    For HTTP instead of gRPC, use port `4318` and set `OTEL_EXPORTER_OTLP_PROTOCOL` to `http/protobuf`. The SDK appends the signal path, such as `/v1/traces`, to the endpoint.


## Verification

-   Confirm that the namespace has the enrollment label:

    ```bash
    oc get namespace <workload-namespace> --show-labels
    ```

-   Confirm that the egress annotation is set:

    ```bash
    oc get llmisvc <llm-isvc-name> -n <workload-namespace> \
      -o jsonpath='{.metadata.annotations.serving\.kserve\.io/enable-tracing-egress-network-policy}'
    ```

-   Confirm that traces from the workload appear in the collector and Tempo after you generate inference traffic.
