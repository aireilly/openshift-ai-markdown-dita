---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# LLMInferenceService CR for prefill/decode disaggregation {#llmd-llminferenceservice-prefill-decode}

The `LLMInferenceService` custom resource \(CR\) deploys a model with prefill/decode disaggregation on GPU nodes. Single-node and multi-node deployments require RDMA-capable interfaces, such as RoCE v2 or InfiniBand, for high-throughput, low-latency KV cache transfer.

!!! important
    Prefill/decode disaggregation is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

The CR configures the following components:

-   One decode replica and two prefill replicas serving the `Qwen/Qwen3-0.6B` model from Hugging Face.
-   NIXL for KV cache transfer between prefill and decode workers over TCP.
-   UCX transport configuration for inter-worker communication.
-   The EPP scheduler for routing requests to decode replicas.

**Prefill/decode disaggregation LLMInferenceService CR**

```yaml
apiVersion: serving.kserve.io/v1alpha2
kind: LLMInferenceService
metadata:
  name: pd
spec:
  replicas: 1
  model:
    uri: hf://Qwen/Qwen3-0.6B
    name: Qwen/Qwen3-0.6B
  router:
    route: {}
    gateway: {}
    scheduler:
      template:
        imagePullSecrets:
        - name: rhai-pull-secret
        containers:
        - name: main
  template:
    imagePullSecrets:
    - name: rhai-pull-secret
    containers:
      - name: main
        env:
          - name: VLLM_NIXL_SIDE_CHANNEL_HOST
            valueFrom:
              fieldRef:
                fieldPath: status.podIP
          - name: VLLM_ADDITIONAL_ARGS
            value: "--kv_transfer_config '{\"kv_connector\":\"NixlConnector\",\"kv_role\":\"kv_both\"}'"
          - name: UCX_TLS
            value: "tcp,sm,self,cuda_copy,cuda_ipc"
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
  prefill:
    replicas: 2
    template:
      imagePullSecrets:
      - name: rhai-pull-secret
      containers:
        - name: main
          env:
            - name: VLLM_NIXL_SIDE_CHANNEL_HOST
              valueFrom:
                fieldRef:
                  fieldPath: status.podIP
            - name: VLLM_ADDITIONAL_ARGS
              value: "--kv_transfer_config '{\"kv_connector\":\"NixlConnector\",\"kv_role\":\"kv_both\"}'"
            - name: UCX_TLS
              value: "tcp,sm,self,cuda_copy,cuda_ipc"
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

-   `spec.replicas`: Specifies the number of decode replicas. Decode replicas generate output tokens one at a time while reading from the KV cache.
-   `spec.prefill`: Specifies the prefill pool configuration. The prefill pool is separate from the main decode pool.
-   `spec.prefill.replicas`: Specifies the number of prefill replicas. Prefill replicas process the full input context in parallel.
-   `VLLM_NIXL_SIDE_CHANNEL_HOST`: Specifies the pod IP address for NIXL side-channel communication. This value is populated automatically from the pod’s `status.podIP` field.
-   `VLLM_ADDITIONAL_ARGS`: Specifies additional vLLM command-line arguments. The `--kv_transfer_config` flag configures the NIXL connector for KV cache transfer between prefill and decode workers.
-   `UCX_TLS`: Specifies the UCX transport layers for inter-worker communication. The value `tcp,sm,self,cuda_copy,cuda_ipc` enables TCP transport alongside shared memory and CUDA transports.
