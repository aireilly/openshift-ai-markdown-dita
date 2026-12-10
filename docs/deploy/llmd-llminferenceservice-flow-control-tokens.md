---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# LLMInferenceService CR for token-based flow control {#llmd-llminferenceservice-flow-control-tokens}

Token-based flow control detects replica saturation by the number of in-flight tokens rather than concurrent connections. It accounts for the greater capacity consumed by long sequences to prevent replica overload.

The following `LLMInferenceService` custom resource \(CR\) deploys a model with token-based flow control enabled.

**Token-based flow control LLMInferenceService CR**

```yaml
apiVersion: serving.kserve.io/v1alpha2
kind: LLMInferenceService
metadata:
  name: flow-control-tokens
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
            - name: concurrency-detector
              type: concurrency-detector
              parameters:
                concurrencyMode: "tokens"
                maxTokenConcurrency: 200
            - name: inflight-load-producer
              type: inflight-load-producer
              parameters:
                addEstimatedOutputTokens: true
          flowControl:
            defaultRequestTTL: 30s
            saturationDetector:
              pluginRef: concurrency-detector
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
-   `concurrency-detector.parameters.concurrencyMode`: Specifies the concurrency detection mode.
-   `concurrency-detector.parameters.maxTokenConcurrency`: Specifies the maximum number of concurrent tokens per replica before the EPP considers the replica saturated and begins queuing requests.
-   `inflight-load-producer.parameters.addEstimatedOutputTokens`: Specifies whether to include estimated output tokens when calculating in-flight load.
-   `flowControl.saturationDetector.pluginRef`: Specifies the plugin that determines when a replica is saturated. The `concurrency-detector` reference connects token-based detection to the flow control system.
-   `flowControl.defaultRequestTTL`: Specifies the maximum time a request can remain in the queue before the EPP rejects it.
-   `VLLM_ADDITIONAL_ARGS`: Specifies additional vLLM command-line arguments. The `--max-num-seqs 2` flag limits the maximum number of concurrent sequences per replica, which makes it easier to trigger flow control queuing for testing purposes.
