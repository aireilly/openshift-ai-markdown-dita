---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# LLMInferenceService CR for single-node deployment {#llmd-llminferenceservice-single-gpu}

The simplest deployment runs one model on a single GPU node behind an Inference Gateway. The Endpoint Picker \(EPP\) scheduler is not required for this deployment. This pattern suits development workloads and low-traffic production services.

The following `LLMInferenceService` custom resource \(CR\) deploys a single model replica on one GPU behind an Inference Gateway with the Endpoint Picker \(EPP\) scheduler enabled. This is the simplest deployment pattern for Distributed Inference with llm-d and suits development workloads and low-traffic production services.

The CR configures the following components:

-   A single replica serving the `Qwen/Qwen3-0.6B` model from Hugging Face.
-   The EPP scheduler for intelligent request routing.
-   Resource requests and limits for the model server container, including one NVIDIA GPU.
-   An HTTPS liveness probe on port 8000 to monitor model server health.

!!! note
    Replace the `spec.model.uri` and `spec.model.name` values with your model. Adjust the CPU, memory, and GPU resource limits to match your model’s requirements and available infrastructure.

**Single-node LLMInferenceService CR**

```yaml
apiVersion: serving.kserve.io/v1alpha2
kind: LLMInferenceService
metadata:
  name: single-gpu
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

-   `spec.model.uri`: Specifies the model location. The `hf://` prefix indicates a Hugging Face repository.
-   `spec.model.name`: Specifies the model identifier used by the serving runtime.
-   `spec.replicas`: Specifies the number of model server replicas.
-   `spec.router.scheduler`: Specifies the EPP scheduler configuration. The scheduler routes requests to the optimal replica based on queue depth and cache utilization.
-   `spec.router.route`: Specifies the route configuration. An empty object uses default settings.
-   `spec.router.gateway`: Specifies the gateway configuration. An empty object uses default settings.
-   `spec.template.containers[].resources`: Specifies the CPU, memory, and GPU resource requests and limits for the model server container.
