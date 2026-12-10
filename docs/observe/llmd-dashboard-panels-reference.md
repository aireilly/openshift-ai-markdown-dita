---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Dashboard panels and metrics for llm-d observability {#llmd-dashboard-panels-reference}

The three built-in observability dashboards for Distributed Inference with llm-d deployments contain panels that visualize Prometheus metrics from vLLM engines and the Endpoint Picker \(EPP\), also known as the inference scheduler.

The following tables describe what each panel measures and how to interpret its data.

You can filter by namespace \(`exported_namespace` label\) and model name \(`model_name` label\). Selecting a filter limits all panels to the selected namespace or model.

## LLM Traffic dashboard {#_llm_traffic_dashboard .section}

The LLM Traffic dashboard provides cluster-level request health indicators for your llm-d deployments.

**LLM Traffic panels**

<table>
<thead>
<tr><th>Panel</th><th>Metrics</th><th>What it answers</th><th>Interpretation guidance</th></tr>
</thead>
<tbody>
<tr><td><p>Request Rate</p></td><td><p>Derived from <code>vllm:request_success_total</code>, request counters</p></td><td><p>How many requests per second is my deployment handling?</p></td><td><p>A stable or growing rate matching expected load is healthy. A sudden drop might indicate upstream issues or routing failures.</p></td></tr>
<tr><td><p>Error Rate</p></td><td><p><code>inference_model_request_error_total</code></p></td><td><p>Are requests failing?</p></td><td><p>An error rate near zero is healthy. Spikes in error rate require immediate investigation. Correlate with latency metrics in the LLM Performance dashboard.</p></td></tr>
<tr><td><p>Token Throughput</p></td><td><p><code>vllm:prompt_tokens_total</code>, <code>vllm:generation_tokens_total</code></p></td><td><p>How much work is the system doing?</p></td><td><p>Token volume consistent with workload patterns is healthy. An unchanged token count despite active clients might indicate that the system rejects requests before they reach the model.</p></td></tr>
</tbody>
</table>

## LLM Performance dashboard {#_llm_performance_dashboard .section}

The LLM Performance dashboard provides latency percentiles and cache diagnostics for your llm-d deployments.

**LLM Performance panels**

<table>
<thead>
<tr><th>Panel</th><th>Metrics</th><th>What it answers</th><th>Interpretation guidance</th></tr>
</thead>
<tbody>
<tr><td><p>Time to First Token (TTFT)</p></td><td><p><code>vllm:time_to_first_token_seconds_bucket</code> (P50, P95, P99)</p></td><td><p>How long do users wait before the model starts responding?</p></td><td><p>TTFT within your service-level objective (SLO) threshold is healthy. A spiking P99 might indicate prefill queue saturation or KV cache misses. Correlate with KV Cache Hit Rate: a drop in cache hits often precedes a TTFT regression.</p></td></tr>
<tr><td><p>End-to-End Latency</p></td><td><p><code>vllm:e2e_request_latency_seconds_bucket</code> (P50, P95, P99)</p></td><td><p>How long does the full request lifecycle take?</p></td><td><p>Stable latency matching expected generation lengths is healthy. Increasing latency without increased output length suggests a bottleneck. If TTFT and inter-token latency are both normal, check request queue depth in the LLM Utilization dashboard for scheduling delays.</p></td></tr>
<tr><td><p>Inter-Token Latency (ITL)</p></td><td><p><code>vllm:time_per_output_token_seconds_bucket</code> (P50, P95)</p></td><td><p>Is token generation smooth for streaming responses?</p></td><td><p>Consistent ITL indicates smooth streaming. High variance causes choppy user experience and might indicate decode-phase contention.</p></td></tr>
<tr><td><p>KV Cache Hit Rate</p></td><td><p><code>vllm:prefix_cache_hits_total</code>, <code>vllm:prefix_cache_queries_total</code></p></td><td><p>Is prefix caching working effectively?</p></td><td><p>A hit rate above 60-80% is healthy for workloads with repeated prefixes. A sudden drop in hit rate correlates with TTFT regressions.</p></td></tr>
<tr><td><p>KV Cache Usage</p></td><td><p><code>vllm:kv_cache_usage_perc</code></p></td><td><p>How full is the KV cache?</p></td><td><p>Usage below 90% is healthy. Usage at 100% indicates evictions have started, which degrades hit rate and increases TTFT. Correlate with the KV Cache Hit Rate panel: usage at 100% causes evictions that degrade hit rate.</p></td></tr>
</tbody>
</table>

## LLM Utilization dashboard {#_llm_utilization_dashboard .section}

The LLM Utilization dashboard provides per-replica resource consumption metrics for your llm-d deployments.

**LLM Utilization panels**

<table>
<thead>
<tr><th>Panel</th><th>Metrics</th><th>What it answers</th><th>Interpretation guidance</th></tr>
</thead>
<tbody>
<tr><td><p>GPU Utilization</p></td><td><p><code>dcgm_gpu_utilization</code></p></td><td><p>How much GPU capacity does each replica consume?</p></td><td><p>Utilization between 40-80% is healthy. Sustained utilization above 95% indicates saturation. If one replica is significantly higher than others, investigate routing balance in the inference scheduler.</p></td></tr>
<tr><td><p>Request Queue Depth</p></td><td><p><code>vllm:num_requests_running</code>, <code>vllm:num_requests_waiting</code></p></td><td><p>Are replicas keeping up with incoming requests?</p></td><td><p>Running requests at a steady level with waiting requests near zero is healthy. Growing waiting requests indicate the replica cannot process requests fast enough.</p></td></tr>
<tr><td><p>Per-pod KV Cache Utilization</p></td><td><p><code>vllm:kv_cache_usage_perc</code></p></td><td><p>Is the KV cache full on specific replicas?</p></td><td><p>Per-pod cache usage below 90% is healthy. If specific pods show full cache while others do not, investigate routing and prefix affinity configuration.</p></td></tr>
</tbody>
</table>

!!! note
    GPU utilization metrics require the NVIDIA Data Center GPU Manager \(DCGM\) exporter. If you have not deployed DCGM, the GPU Utilization panel does not display data.

## Metric prefixes in dashboard panels {#metric-prefixes-in-dashboard-panels .section}

llm-d metrics are available in two locations in the OpenShift UI, each using different metric naming:

OpenShift AI dashboard \(**Observe &amp; Monitor**\)
:   The Perses dashboards query metrics from multiple sources:

    -   `kserve_vllm:`: vLLM engine metrics: TTFT, latency, cache, queue depth. These are recording rules that map to underlying `vllm:` metrics with normalized labels: `exported_namespace` instead of `namespace`, and `k8s_pod_name` instead of `pod`.
    -   `inference_model_request_error_total`: Gateway API Inference Extension metrics for error rate. Queried directly, no recording rules.
    -   `llm_d_epp_*`: EPP/scheduler metrics for scheduling latency and pool health. Queried directly, no recording rules.
    -   `accelerator_gpu_utilization`: GPU compute utilization. Queried directly.

OpenShift Console \(Observe &gt; Dashboards\)
:   The Performance dashboards query raw Prometheus metric names such as `vllm_gpu_cache_usage_perc` and `vllm_num_requests_waiting` directly, without recording rules.
