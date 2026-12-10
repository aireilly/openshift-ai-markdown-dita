---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model serving monitoring tools {#model-serving-monitoring-tools}

OpenShift AI collects inference metrics from deployed model runtimes and makes them available through Prometheus and dashboard interfaces.

To monitor model serving health, first configure user workload monitoring and Prometheus scrape targets on your cluster to enable metrics collection. You can then use any combination of the following monitoring approaches:

-   View performance metrics for individual models in the OpenShift AI dashboard, such as request counts, response times, CPU utilization, and memory utilization.
-   Install pre-built Grafana dashboards to visualize vLLM GPU metrics, runtime performance, and serving platform health.
-   Collect metrics from vLLM engines and the inference scheduler for Distributed Inference with llm-d deployments, including token throughput, cache utilization, and routing decisions.
-   Create custom PromQL queries and alerts to define thresholds that match your service level objectives and trigger notifications when metrics exceed acceptable ranges.
