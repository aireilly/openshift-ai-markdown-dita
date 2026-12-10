---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Metrics for llm-d inference deployments {#llmd-metrics-overview}

Distributed Inference with llm-d deployments expose Prometheus metrics that you can use to monitor inference performance, track resource usage, and detect operational issues.

On OpenShift, the controller automatically creates `PodMonitor` and `ServiceMonitor` resources to collect these metrics when you deploy an `LLMInferenceService`. On other Kubernetes platforms, you must configure Prometheus scrape targets manually to collect metrics from the vLLM engine and inference scheduler endpoints. You can build custom dashboards for service level objective \(SLO\) compliance and capacity planning.

Distributed Inference with llm-d components expose four distinct categories of Prometheus metrics:

vLLM engine metrics
:   The vLLM model servers expose metrics on port `8000` at the `/metrics` endpoint. These metrics are pod-level measurements of GPU execution time on individual model server replicas. They cover token throughput, request latency distributions, key-value \(KV\) cache utilization, request queue depth, and model loading status. vLLM metrics provide the foundation for understanding individual model server performance and resource consumption.

Inference scheduler metrics
:   The Endpoint Picker \(EPP\), also known as the inference scheduler, exposes metrics at the `/metrics` endpoint on the `metrics` service port. These metrics cover request routing decisions, endpoint scoring, scheduling latency, plugin processing times, and prefix cache indexing performance. EPP metrics help you understand how the scheduler distributes requests across model server replicas and how efficiently it routes traffic.

Service-level request metrics
:   The inference scheduler exposes higher-level metrics that track end-to-end inference performance across the service. These metrics are service-level measurements that include scheduler queue wait time and network latency between the scheduler and model server, reflecting actual user-perceived latency. They use the `llm_d_epp_` prefix and include time to first token \(TTFT\), time per output token \(TPOT\), inter-token latency \(ITL\), request error rates, and request duration distributions. Service-level request metrics provide the basis for SLO-based alerting and compliance monitoring.

NIXL KV cache transfer metrics
:   In disaggregated serving deployments, the vLLM engine pods also expose NIXL-specific metrics on port `8000` at the `/metrics` endpoint. These metrics track KV cache transfer operations between prefill and decode pods, including transfer duration, bytes transferred, failed transfers, failed notifications, and expired KV requests. NIXL metrics are only present when prefill/decode disaggregation is active. Use NIXL metrics to monitor the health of KV cache transfers, detect transfer failures, and verify that decode pods receive prompt tokens from prefill pods rather than computing them locally.

These four metric categories work together to provide a complete picture of your Distributed Inference with llm-d deployment health. Use vLLM metrics to monitor individual model server capacity, EPP metrics to evaluate routing efficiency, inference objective metrics to track overall service quality, and NIXL metrics to verify KV cache transfer health in disaggregated deployments.
