---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Autoscaling configuration {#autoscaling-configuration}

Configure autoscaling for deployed models to maintain inference performance under varying traffic without over-provisioning GPU and compute resources.

Request volume for deployed models fluctuates with business cycles, batch processing jobs, and user activity patterns. Without autoscaling, you must either over-provision resources to handle peak load or accept degraded latency and dropped requests during traffic spikes. For large language models, each replica consumes significant GPU memory and cold start times can range from seconds to minutes, making right-sized scaling more critical.

OpenShift AI provides the following autoscaling mechanisms to help you balance performance and cost across model serving platforms:

Performance under load
:   Automatically add model replicas when traffic increases so inference latency stays within your service level objectives.

Cost efficiency
:   Scale down or scale to zero when traffic subsides to avoid paying for idle GPU resources.

Workload-appropriate scaling signals
:   Choose scaling metrics that match your model’s characteristics, such as request concurrency for traditional models or KV cache pressure and token throughput for large language models.

## Autoscaling options by serving platform {#_autoscaling_options_by_serving_platform .section}

OpenShift AI offers different autoscaling approaches depending on your serving platform and deployment mode. Knative Serverless deployments include built-in concurrency-based autoscaling with scale-to-zero support, while RawDeployment mode requires you to configure autoscaling separately using Kubernetes-native tools.

The following autoscaling options are available:

-   Configure metric-based autoscaling for KServe deployments by defining scaling rules based on latency, throughput, or request queue metrics using Kubernetes Event-driven Autoscaling.
-   Configure workload variant autoscaling for Distributed Inference with llm-d deployments by enabling inference-aware scaling that responds to LLM-specific signals such as KV cache saturation and token processing rates.
-   Configure priority-based request routing for mixed workloads so that high-priority inference requests meet their SLOs while lower-priority work fills available capacity.
-   Tune scaling parameters by adjusting stabilization windows, scale-down behavior, and metric thresholds to balance responsiveness against resource thrashing.
