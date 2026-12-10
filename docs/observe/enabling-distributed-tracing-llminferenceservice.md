---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure distributed tracing for LLMInferenceService {#enabling-distributed-tracing-llminferenceservice}

`LLMInferenceServices` send traces to the OpenShift AI Tempo instance by default when the platform monitoring stack has tracing configured. To use a different destination or sampling rate, override the default with `spec.tracing`.

## Prerequisites

-   You have an `LLMInferenceService` resource deployed.
-   For the default platform tracing configuration, the `Monitoring` custom resource has `spec.traces` configured. For more information, see [Monitoring custom resource reference](monitoring-custom-resource-reference.md).
-   To override the default destination, you have a tracing backend that accepts OTLP over gRPC. For example, you can use the Tempo instance from [Deploy a Tempo instance for trace storage](deploying-tempo-for-llmd-tracing.md).
-   You have installed the OpenShift CLI \(`oc`\).
-   You have cluster administrator access.

## About this task

When the `Monitoring` custom resource has tracing configured in `spec.traces`, the KServe module points the well-known LLM tracing preset \(`kserve-config-llm-tracing`\) at the platform OpenTelemetry Collector and applies the sampling ratio from the `Monitoring` custom resource. An `LLMInferenceService` that does not set `spec.tracing` inherits this preset, so you do not need to configure tracing on each service. If `spec.traces` is not configured, no default destination is set, and you must set `spec.tracing` on the `LLMInferenceService`.

Use the following procedure to override the default destination or sampling rate for a specific `LLMInferenceService`. Values in `spec.tracing` take precedence over the preset.

## Procedure

1.  Save the following YAML to a file named `llminferenceservice-tracing.yaml`. Create or update an `LLMInferenceService` custom resource with `spec.tracing` values that override the platform default:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: traced-llm-inference
      namespace: llm-inference
    spec:
      tracing:
        exporterEndpoint: "http://tempo-tempo-llmd.tempo-system.svc:4317"
        sampler: "parentbased_traceidratio"
        samplerArg: "0.05"
        exporter: "otlp"
      model:
        uri: hf://Qwen/Qwen2.5-7B-Instruct
        name: Qwen/Qwen2.5-7B-Instruct
      replicas: 1
      router:
        scheduler: {}
        route: {}
        gateway: {}
      template:
        containers:
        - name: main
          image: registry.redhat.io/rhaii-early-access/vllm-cuda-rhel9:3.5.0-ea.1-1780065492
          imagePullPolicy: Always
          resources:
            limits:
              cpu: "4"
              memory: 32Gi
              nvidia.com/gpu: "1"
            requests:
              cpu: "2"
              memory: 16Gi
              nvidia.com/gpu: "1"
    ```

    where:

    `spec.tracing.exporterEndpoint`
    :   Specifies the endpoint for trace export. Use the cluster-internal service DNS name and OTLP over gRPC port of your tracing backend. For the Tempo instance deployed in [Deploy a Tempo instance for trace storage](deploying-tempo-for-llmd-tracing.md), use `http://tempo-tempo-llmd.tempo-system.svc:4317`. Omit `spec.tracing` to use the platform default.

    `spec.tracing.sampler`
    :   Specifies the sampling strategy. Use `parentbased_traceidratio` for probabilistic sampling.

    `spec.tracing.samplerArg`
    :   Specifies the sampling rate as a ratio between 0 and 1. A value of `0.05` captures 5% of traces. This value overrides `spec.traces.sampleRatio` on the `Monitoring` custom resource. If neither value is set, the preset uses `0.1`. For production deployments, use 1% to 5% to reduce trace volume and storage costs.

    `spec.tracing.exporter`
    :   Specifies the trace export protocol. Use `otlp` for OTLP over gRPC.

2.  Apply the LLMInferenceService custom resource:

    ```terminal
    $ oc apply -f llminferenceservice-tracing.yaml
    ```

3.  Wait for the `LLMInferenceService` resource to be ready:

    ```terminal
    $ oc get llmisvc traced-llm-inference -n llm-inference -w
    ```

    Wait until `READY=True`.

4.  Verify that the override is applied:

    ```terminal
    $ oc get llmisvc traced-llm-inference -n llm-inference -o jsonpath='{.spec.tracing}'
    ```

    The output shows the `spec.tracing` values that you set on the resource. If you use the platform default, `spec.tracing` is not set on the `LLMInferenceService`, and the effective configuration comes from the `kserve-config-llm-tracing` preset.


## Verification

1.  Verify that the `LLMInferenceService` resource shows `READY=True`:

    ```terminal
    $ oc get llmisvc traced-llm-inference -n llm-inference
    ```

2.  Verify that the scheduler and vLLM pods are running:

    ```terminal
    $ oc get pods -n llm-inference
    ```

    All pods show `Running` status.


!!! note
    The override uses `parentbased_traceidratio` sampling with a 5% sampling rate \(`samplerArg: "0.05"`\), instead of the platform default of `spec.traces.sampleRatio` on the `Monitoring` custom resource, which is `0.1` when not set. This balances observability with trace volume and storage costs. For higher-traffic production deployments, consider reducing the sampling rate to 1-2%. For more information, see [Configure distributed tracing sampling rates](configuring-distributed-tracing-sampling.md).

## Next steps

-   [Verify distributed tracing deployment](verifying-distributed-tracing-llmd.md)
