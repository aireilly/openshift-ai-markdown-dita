---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# LLMInferenceService CR for LoRA adapter serving {#llmd-llminferenceservice-lora}

Low-rank adaptation \(LoRA\) adapter serving loads lightweight fine-tuned layers on a shared base model. You can serve multiple specialized variants without duplicating the full model weights, reducing GPU memory use compared with separate deployments.

!!! important
    LoRA adapter serving is a Developer Preview feature only. Developer Preview features are not supported by Red Hat in any way and are not functionally complete or production-ready. Do not use Developer Preview features for production or business-critical workloads. Developer Preview features provide early access to upcoming product features in advance of their possible inclusion in a Red Hat product offering, enabling customers to test functionality and provide feedback during the development process. These features might not have any documentation, are subject to change or removal at any time, and testing is limited. Red Hat might provide ways to submit feedback on Developer Preview features without an associated SLA.

The following `LLMInferenceService` custom resource \(CR\) examples deploy a base model with one or more Low-Rank Adaptation \(LoRA\) adapters.

Single LoRA adapter
:   The following CR deploys the `facebook/opt-125m` base model with a single LoRA adapter for SQL generation.

!!! note
    Replace the `spec.model.uri` and `spec.model.name` values with your base model. Replace the adapter `name` and `uri` values with your LoRA adapter. Adjust the CPU, memory, and GPU resource limits to match your model’s requirements and available infrastructure.

**LoRA adapter serving LLMInferenceService CR**

```yaml
apiVersion: serving.kserve.io/v1alpha2
kind: LLMInferenceService
metadata:
  name: lora-single
spec:
  replicas: 1
  model:
    uri: hf://facebook/opt-125m
    name: facebook/opt-125m
    lora:
      adapters:
        - name: sql-adapter
          uri: hf://edbeeching/opt-125m-lora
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

-   `spec.model.uri`: Specifies the base model location. The `hf://` prefix indicates a Hugging Face repository.
-   `spec.model.lora.adapters`: Specifies the list of LoRA adapters to load on top of the base model.
-   `spec.model.lora.adapters[].name`: Specifies the name of the adapter. Clients use this name to select the adapter in inference requests.
-   `spec.model.lora.adapters[].uri`: Specifies the adapter location in Hugging Face.

Multiple LoRA adapters
:   The following CR deploys the same base model with two LoRA adapters and sets limits on the maximum number of adapters and the maximum LoRA rank.

```yaml
apiVersion: serving.kserve.io/v1alpha2
kind: LLMInferenceService
metadata:
  name: lora-multi
spec:
  replicas: 1
  model:
    uri: hf://facebook/opt-125m
    name: facebook/opt-125m
    lora:
      adapters:
        - name: sql-adapter
          uri: hf://edbeeching/opt-125m-lora
        - name: code-adapter
          uri: hf://velaa/opt-125m-lora-finetuned-mnli
      maxAdapters: 2
      maxRank: 64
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

-   `spec.model.lora.adapters`: Specifies the list of LoRA adapters. In this example, two adapters are configured: `sql-adapter` and `code-adapter`.
-   `spec.model.lora.maxAdapters`: Specifies the maximum number of LoRA adapters that can be loaded simultaneously. Set this value based on your available GPU memory.
-   `spec.model.lora.maxRank`: Specifies the maximum LoRA rank allowed for adapters. Higher ranks use more GPU memory but can capture more complex fine-tuning patterns.
