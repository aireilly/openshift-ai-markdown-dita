---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure distributed tracing sampling rates {#configuring-distributed-tracing-sampling}

Configure OpenTelemetry trace sampling rates to balance observability needs with performance overhead and storage costs. Probabilistic sampling reduces trace volume in production deployments while maintaining statistical coverage.

## Prerequisites

-   You understand distributed tracing sampling strategies. For more information, see [Distributed tracing sampling strategies](distributed-tracing-sampling-strategies.md).
-   You have deployed an `LLMInferenceService` resource with distributed tracing configured.
-   You have installed the OpenShift CLI \(`oc`\).
-   You have cluster administrator access.

!!! important
    Configure the scheduler and vLLM components with the same sampling settings. Different settings can produce incomplete traces with missing spans.

## Procedure

1.  Choose a sampling strategy for your environment:

    -   **Development and testing**: Use `parentbased_always_on` to sample all traces.
    -   **Production**: Use `parentbased_traceidratio` with an initial sampling rate of 1% to 5%.
2.  Save the following YAML to a file named `llminferenceservice-tracing.yaml`. Update the `LLMInferenceService` resource to use probabilistic sampling. The following example configures a 5% sampling rate:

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
    ```

    The `samplerArg` value overrides the platform sampling ratio configured in `spec.traces.sampleRatio` on the `Monitoring` custom resource.

3.  Apply the configuration:

    ```terminal
    $ oc apply -f llminferenceservice-tracing.yaml
    ```

4.  Monitor trace volume and adjust the sampling rate as needed:

    1.  Check Tempo storage usage:

        ```terminal
        $ oc exec -n tempo-system <tempo_pod> -- df -h
        ```

        where:

        `<tempo_pod>`
        :   Specifies the name of the Tempo pod.

    2.  In the Jaeger UI, review the number and distribution of sampled traces.

    3.  Adjust the `samplerArg` value based on observed trace volume.


## Verification

1.  Confirm that the sampling configuration is present in the `LLMInferenceService` resource:

    ```terminal
    $ oc get llminferenceservice traced-llm-inference -n llm-inference -o yaml
    ```

2.  Verify that the `spec.tracing.sampler` field is set to `parentbased_traceidratio` and that the `spec.tracing.samplerArg` field is set to `"0.05"`.
3.  Generate inference requests and confirm that traces appear in the tracing interface at approximately the configured sampling rate.

!!! note
    Each sampled trace adds approximately 1-2 KB of data and minimal CPU overhead for trace context propagation. Monitor vLLM and scheduler CPU and memory usage when enabling tracing.

## Additional resources

-   [Distributed tracing sampling parameters](distributed-tracing-sampling-parameters.md)
