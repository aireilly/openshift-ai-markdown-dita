---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Monitor model serving health {#monitor-model-serving-health}

Observe latency, throughput, and resource utilization for deployed models to detect performance degradation and make informed scaling decisions.

After you deploy a model, you must ensure that applications can send requests to the model and receive predictions. You must also monitor the model for performance issues such as increased response latency under high request volumes, out-of-memory failures caused by GPU memory pressure, or degraded prediction quality after a data shift. Without visibility into model serving health, you might not discover these problems until users report errors or downstream applications fail.

OpenShift AI provides the following monitoring and observability tools to help you maintain reliable inference:

Continuous monitoring
:   Spot rising latency, increasing error rates, or resource saturation before they affect end users by tracking metrics continuously rather than reacting to incidents.

Data-driven scaling decisions
:   Use real-time throughput and utilization metrics to determine when to scale replicas up or down, rather than guessing capacity needs based on estimated traffic.

Cross-platform visibility
:   Monitor both standard KServe deployments and Distributed Inference with llm-d deployments from a unified set of metrics and dashboards, regardless of which serving platform hosts your model.
