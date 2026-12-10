---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Deploy and serve models {#deploy-and-serve-models}

You should choose a model serving approach that matches your model’s size, your expected traffic patterns, and your team’s access requirements, so that you avoid over-provisioning infrastructure or hitting scalability limits after deployment.

When you have a trained model ready for inference, you need to decide how to make it available to applications and users. Choosing the wrong serving approach can lead to models failing at load time, model downtime during traffic spikes, security vulnerabilities, and cost impact.

The right serving approach depends on your specific situation, including:

Model size and GPU requirements
:   Single-GPU models have different infrastructure needs than large language models that span multiple nodes. A model that fits on one GPU can use a simpler serving architecture, while a model with tens of billions of parameters requires distributed inference across multiple GPUs or nodes.

Traffic patterns and scaling needs
:   A model that handles a few requests per minute needs different scaling behavior than one that must sustain thousands of concurrent sessions. Predictable, steady traffic tolerates fixed replicas, while bursty or unpredictable demand requires autoscaling that responds to real-time signals.

Team access and governance requirements
:   A model used by a single project team has simpler access requirements than one consumed by multiple teams across your organization. Multi-team access introduces the need for API key management, usage tracking, and authorization policies.

Infrastructure ownership and operational control
:   Self-hosted serving gives you full control over GPU allocation, runtime configuration, and scaling policies. Externally hosted options reduce operational burden but limit customization.

## How OpenShift AI supports model serving {#_how_openshift_ai_supports_model_serving .section}

OpenShift AI provides several serving approaches so that you can match the right architecture to your model’s requirements:

-   **Standard model serving with KServe** fits models that run on a single node and need dedicated inference endpoints with autoscaling. KServe supports multiple runtimes including vLLM, OpenVINO, and TGIS, and each model runs on its own server with independent scaling. This approach works well for most production inference workloads, including large language models that fit within single-node GPU capacity.
-   **Distributed inference with llm-d** fits large language models that exceed single-node GPU capacity or that need intelligent request scheduling across multiple replicas. llm-d routes requests based on model-aware signals such as KV cache utilization, which improves throughput and reduces latency compared to round-robin load balancing.
-   **NVIDIA NIM** fits workloads that benefit from NVIDIA-optimized inference containers. NIM provides GPU-accelerated model serving with NVIDIA-tuned configurations and runs on top of the KServe platform.
-   **Models-as-a-Service** fits organizations that need to provide governed model access to multiple teams through a single control plane. MaaS provides subscription-based access, API key management, and authorization policies, and can route to both self-hosted models and external providers such as OpenAI, Anthropic, and cloud-hosted endpoints.
