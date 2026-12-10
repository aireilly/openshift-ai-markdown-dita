---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# LLMInferenceService CR for multi-pool deployment {#llmd-llminferenceservice-multi-pool}

When you need to serve multiple models from shared infrastructure, a multi-model deployment places each model behind its own `LLMInferenceService` resource while sharing the same GPU nodes.

A multi-pool deployment creates multiple independent model-serving pools, each with its own Endpoint Picker \(EPP\) scheduler, route, and gateway. You can use this pattern to isolate workloads across separate pools or to serve different models on shared cluster infrastructure. This deployment pattern for Distributed Inference with llm-d suits workload isolation and multi-model serving use cases.

The CRs configure the following components:

-   Two separate `LLMInferenceService` resources: `multi-pool-a` and `multi-pool-b`, each operating as an independent serving pool.
-   One replica per pool serving the `Qwen/Qwen3-0.6B` model from Hugging Face.
-   An EPP scheduler, route, and gateway per pool for independent request routing.
-   Resource requests and limits for each model server container, including one NVIDIA GPU per pool.

**Multi-pool LLMInferenceService CR**

```yaml
apiVersion: serving.kserve.io/v1alpha2
kind: LLMInferenceService
metadata:
  name: multi-pool-a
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
    route: {}
    gateway: {}
  template:
    imagePullSecrets:
    - name: rhai-pull-secret
    containers:
      - name: main
        resources:
          limits:
            cpu: '4'
            memory: 32Gi
            nvidia.com/gpu: "1"
          requests:
            cpu: '4'
            memory: 32Gi
            nvidia.com/gpu: "1"
---
apiVersion: serving.kserve.io/v1alpha2
kind: LLMInferenceService
metadata:
  name: multi-pool-b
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
    route: {}
    gateway: {}
  template:
    imagePullSecrets:
    - name: rhai-pull-secret
    containers:
      - name: main
        resources:
          limits:
            cpu: '4'
            memory: 32Gi
            nvidia.com/gpu: "1"
          requests:
            cpu: '4'
            memory: 32Gi
            nvidia.com/gpu: "1"
```

where:

-   `metadata.name`: Specifies a unique name for each `LLMInferenceService` resource. Each pool requires a distinct name to create independent serving endpoints.
-   `spec.model.uri`: Specifies the model location. The `hf://` prefix indicates a Hugging Face repository.
-   `spec.model.name`: Specifies the model identifier used by the serving runtime.
-   `spec.replicas`: Specifies the number of model server replicas per pool.
-   `spec.router.scheduler`: Specifies the EPP scheduler configuration for each pool.
-   `spec.router.route`: Specifies the route configuration.
-   `spec.router.gateway`: Specifies the gateway configuration. Each pool registers with the Inference Gateway independently.
-   `spec.template.containers[].resources`: Specifies the CPU, memory, and GPU resource requests and limits for the model server container in each pool.
