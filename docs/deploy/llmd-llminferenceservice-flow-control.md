---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# LLMInferenceService CR for flow control {#llmd-llminferenceservice-flow-control}

Flow control lets the endpoint picker \(EPP\) queue requests when all model replicas are saturated and forward them when capacity becomes available. Enable it for any deployment pattern with the `flowControl` feature gate in `EndpointPickerConfig`.

The following `LLMInferenceService` custom resource \(CR\) deploys a model with flow control enabled.

The CR configures the following components:

-   A single replica serving the `Qwen/Qwen3-0.6B` model from Hugging Face.
-   The `flowControl` feature gate enabled in the inline `EndpointPickerConfig`.
-   A default request time-to-live \(TTL\) of 30 seconds. Requests that remain queued longer than this TTL are rejected.
-   Scheduling plugins for queue scoring, KV cache utilization scoring, and prefix cache scoring.

!!! note
    Replace the `spec.model.uri` and `spec.model.name` values with your model. Adjust the `defaultRequestTTL` value based on your latency requirements. A shorter TTL rejects requests faster under load; a longer TTL allows more time for replicas to become available. Adjust the CPU, memory, and GPU resource limits to match your model’s requirements and available infrastructure.

**Flow control LLMInferenceService CR**

```yaml
apiVersion: serving.kserve.io/v1alpha2
kind: LLMInferenceService
metadata:
  name: flow-control
spec:
  model:
    uri: hf://Qwen/Qwen3-0.6B
    name: Qwen/Qwen3-0.6B
  replicas: 1
  router:
    scheduler:
      template:
        imagePullSecrets:
        - name: rhai-pull-secret
        containers:
        - name: main
      config:
        inline:
          apiVersion: llm-d.ai/v1alpha1
          kind: EndpointPickerConfig
          featureGates:
          - flowControl
          plugins:
            - type: queue-scorer
            - type: kv-cache-utilization-scorer
            - type: prefix-cache-scorer
          flowControl:
            defaultRequestTTL: 30s
          schedulingProfiles:
            - name: default
              plugins:
                - pluginRef: queue-scorer
                  weight: 2
                - pluginRef: kv-cache-utilization-scorer
                  weight: 2
                - pluginRef: prefix-cache-scorer
                  weight: 3
    route: {}
    gateway: {}
  template:
    imagePullSecrets:
    - name: rhai-pull-secret
    containers:
      - name: main
        env:
          - name: VLLM_ADDITIONAL_ARGS
            value: "--max-num-seqs 2"
        resources:
          limits:
            cpu: '2'
            memory: 8Gi
            nvidia.com/gpu: "1"
          requests:
            cpu: '1'
            memory: 4Gi
            nvidia.com/gpu: "1"
        livenessProbe:
          httpGet:
            path: /health
            port: 8000
            scheme: HTTPS
          initialDelaySeconds: 60
          periodSeconds: 30
          timeoutSeconds: 30
          failureThreshold: 5
```

where:

-   `spec.router.scheduler.config.inline.featureGates`: Specifies the feature gates to enable. The `flowControl` gate activates request queuing in the EPP.
-   `spec.router.scheduler.config.inline.flowControl.defaultRequestTTL`: Specifies the maximum time a request can remain in the queue before the EPP rejects it.
-   `VLLM_ADDITIONAL_ARGS`: Specifies additional vLLM command-line arguments. The `--max-num-seqs 2` flag limits the maximum number of concurrent sequences per replica, which makes it easier to trigger flow control queuing for testing purposes.
