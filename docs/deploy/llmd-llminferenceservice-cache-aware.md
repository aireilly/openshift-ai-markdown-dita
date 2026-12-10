---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# LLMInferenceService CR for prefix cache-aware routing {#llmd-llminferenceservice-cache-aware}

This `LLMInferenceService` custom resource \(CR\) enables prefix cache-aware routing, directing requests with similar prompt prefixes to the same replica to improve KV cache hit rates and reduce time-to-first-token latency.

The CR configures the following components:

-   Two replicas serving the `Qwen/Qwen3-0.6B` model from Hugging Face.
-   An inline `EndpointPickerConfig` with four scheduling plugins: `precise-prefix-cache-producer`, `prefix-cache-scorer`, `queue-scorer`, and `kv-cache-utilization-scorer`.
-   A scheduling profile that weights prefix cache scoring higher than queue and KV cache utilization scoring.
-   vLLM arguments that enable prefix caching with SHA-256 hashing and KV cache event publishing over ZMQ.

!!! note
    Replace the `spec.model.uri` and `spec.model.name` values with your model. Update the `kv-events-config` topic string in `VLLM_ADDITIONAL_ARGS` to match your model name. Adjust the CPU, memory, and GPU resource limits to match your model’s requirements and available infrastructure.

**Prefix cache-aware routing LLMInferenceService CR**

```yaml
apiVersion: serving.kserve.io/v1alpha2
kind: LLMInferenceService
metadata:
  name: cache-aware
spec:
  model:
    uri: hf://Qwen/Qwen3-0.6B
    name: Qwen/Qwen3-0.6B
  replicas: 2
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
          plugins:
            - type: precise-prefix-cache-producer
              parameters:
                kvEventsConfig:
                  zmqEndpoint: "tcp://*:5557"
                indexerConfig:
                  kvBlockIndexConfig:
                    enableMetrics: true
                    metricsLoggingInterval: 60000000000
            - type: prefix-cache-scorer
              parameters:
                prefixMatchInfoProducerName: precise-prefix-cache-producer
            - type: queue-scorer
            - type: kv-cache-utilization-scorer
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
            value: "--prefix-caching-hash-algo sha256 --block-size 16 --kv-events-config '{\"enable_kv_cache_events\":true,\"publisher\":\"zmq\",\"endpoint\":\"tcp://{{ ChildName .ObjectMeta.Name `-epp-service` }}:5557\",\"topic\":\"kv@${POD_IP}@Qwen/Qwen3-0.6B\"}'"
          - name: POD_IP
            valueFrom:
              fieldRef:
                apiVersion: v1
                fieldPath: status.podIP
          - name: PYTHONHASHSEED
            value: "42"
        resources:
          limits:
            cpu: '4'
            memory: 32Gi
            nvidia.com/gpu: "1"
          requests:
            cpu: '2'
            memory: 16Gi
            nvidia.com/gpu: "1"
        livenessProbe:
          httpGet:
            path: /health
            port: 8000
            scheme: HTTPS
          initialDelaySeconds: 120
          periodSeconds: 30
          timeoutSeconds: 30
          failureThreshold: 5
```

where:

-   `spec.replicas`: Specifies the number of model server replicas. Prefix cache-aware routing requires at least 2 replicas to demonstrate routing benefits.
-   `spec.router.scheduler.config.inline`: Specifies an inline `EndpointPickerConfig` resource that configures the EPP scheduling plugins and profiles.
-   `precise-prefix-cache-producer`: Specifies the plugin that tracks KV cache block state across replicas by consuming cache events published by vLLM over ZMQ.
-   `prefix-cache-scorer`: Specifies the plugin that scores replicas based on how much of the request’s prompt prefix is already cached in each replica’s KV cache.
-   `schedulingProfiles`: Specifies the scoring weights for each plugin. In this example, `prefix-cache-scorer` has a weight of 3, while `queue-scorer` and `kv-cache-utilization-scorer` each have a weight of 2.
-   `VLLM_ADDITIONAL_ARGS`: Specifies additional vLLM command-line arguments. The `--prefix-caching-hash-algo`, `--block-size`, and `--kv-events-config` flags enable prefix caching and KV cache event publishing.
-   `PYTHONHASHSEED`: Specifies a fixed Python hash seed to ensure consistent prefix hashing across replicas.
