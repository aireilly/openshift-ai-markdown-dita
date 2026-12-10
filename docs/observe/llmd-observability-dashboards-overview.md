---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Observability dashboards for llm-d deployments {#llmd-observability-dashboards-overview}

Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> includes built-in observability dashboards for Distributed Inference with llm-d deployments.

The dashboards appear in the OpenShift AI **Observe &amp; Monitor** section and offer pre-built views for monitoring traffic health, latency, and resource utilization without deploying a separate Grafana instance.

The kserve-module Operator deploys the dashboards automatically as `PersesDashboard` custom resources when you install the Cluster Observability Operator \(COO\) on your OpenShift cluster. COO manages the Red Hat build of Perses server instance that renders the dashboards.

!!! note
    You must install COO manually from OperatorHub. OpenShift AI does not install COO automatically.

## Default dashboards {#default-dashboards .section}

LLM Traffic
:   Shows cluster-level request health indicators such as request rate, error rate, and token consumption. Use this dashboard to answer "Is my inference service healthy and handling traffic correctly?"

LLM Performance
:   Shows latency and cache diagnostics such as time to first token \(TTFT\) percentiles, inter-token latency \(ITL\), end-to-end latency, and KV cache hit rate. Use this dashboard to answer "Are my users experiencing acceptable latency?" and "Are my models performing as well as expected?"

LLM Utilization
:   Shows per-replica resource consumption such as GPU utilization, CPU utilization, memory utilization, KV cache utilization, and request queue depth. Use this dashboard to answer "Are my replicas adequately resourced?"

## Drill-down investigation workflow {#drill-down-investigation-workflow .section}

The three dashboards support a structured investigation workflow for diagnosing issues with your Distributed Inference with llm-d deployments:

1.  Start with **LLM Traffic** to detect error spikes, throughput drops, or abnormal token patterns that indicate a problem.
2.  Move to **LLM Performance** to investigate whether the deployment meets latency targets and whether KV cache hit rates explain any latency regressions.
3.  Drill into **LLM Utilization** to diagnose per-replica GPU, CPU, memory, and KV cache saturation as root causes.

## Common diagnostic patterns {#common-diagnostic-patterns .section}

The following patterns help you interpret metric combinations across dashboards.

Latency issue patterns
:   -   High TTFT with normal inter-token latency indicates a prefill bottleneck from prompt processing or KV cache misses.
-   High inter-token latency with normal TTFT indicates a decode bottleneck from token generation contention.
-   Normal TTFT and inter-token latency with high end-to-end latency indicates scheduling delays. Check request queue depth in **LLM Utilization**.

Queue saturation
:   In **LLM Utilization**, compare running requests and waiting requests per pod. A steady running count with waiting requests near zero is healthy. Growing waiting requests indicate the pod cannot keep up. If queue depth is high across all pods, scale up. If queue depth is high on only one pod, investigate whether that node has a hardware issue.

KV cache pressure
:   A sudden drop in KV cache hit rate in **LLM Performance** often correlates with a TTFT regression. If KV cache usage in **LLM Performance** is at 100%, cache evictions have started. If preemption rates from the PromQL drill-down queries are high alongside low cache hit rates, memory pressure is the root cause.

Pod outlier detection
:   If aggregate metrics in **LLM Traffic** look healthy but users report intermittent slowness, check per-pod metrics in **LLM Utilization**. A single pod with higher latency, lower cache hit rate, or higher queue depth than its peers indicates unbalanced routing or a hardware issue on that node.

## Built-in dashboards compared to community Grafana dashboards {#built-in-dashboards-compared-to-community-grafana-dashboards .section}

OpenShift AI provides two approaches for monitoring Distributed Inference with llm-d deployments with dashboards. Both approaches source from the same underlying Prometheus metrics.

Built-in Perses dashboards
:   Deployed automatically on OpenShift when COO is installed. Rendered in the **Observe &amp; Monitor** section. Require no separate infrastructure.

Community Grafana dashboards
:   Require a separately deployed Grafana instance and manual import of dashboard JSON files. Available on any Kubernetes platform. Offer a broader panel set including diagnostic drill-down and operational views.

On OpenShift with COO installed, use the built-in dashboards as your primary monitoring path. Community Grafana dashboards remain available for non-OpenShift platforms, environments where Grafana is already deployed, or when you need supplementary diagnostic views beyond the built-in panels.
