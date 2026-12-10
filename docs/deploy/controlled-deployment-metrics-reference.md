---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Controlled deployment metrics for promotion decisions {#controlled-deployment-metrics-reference}

You can use the following vLLM Prometheus metrics to compare inference performance across versions during a controlled deployment. Per-version filtering uses the `llm_isvc_name` label, which is injected by the `PodMonitor` relabeling rule described in [Monitor per-version inference metrics during controlled deployment](#monitoring-per-version-inference-metrics).

## Key metrics for cross-version comparison {#_key_metrics_for_cross_version_comparison .section}

The following table lists the vLLM metrics most relevant to promotion and rollback decisions during controlled deployment. Filter each query by `llm_isvc_name` to isolate per-version data.

**vLLM metrics for controlled deployment**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Description</th><th>PromQL pattern for cross-version comparison</th></tr>
</thead>
<tbody>
<tr><td><p><code>vllm:time_to_first_token_seconds</code></p></td><td><p>histogram</p></td><td><p>Time from request receipt to the first generated token.</p></td><td><p><code>histogram_quantile(0.95, sum by(le, llm_isvc_name) (rate(vllm:time_to_first_token_seconds_bucket{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m])))</code></p></td></tr>
<tr><td><p><code>vllm:generation_tokens_total</code></p></td><td><p>counter</p></td><td><p>Total number of generated tokens.</p></td><td><p><code>sum by(llm_isvc_name) (rate(vllm:generation_tokens_total{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m]))</code></p></td></tr>
<tr><td><p><code>vllm:request_success_total</code></p></td><td><p>counter</p></td><td><p>Total number of successful inference requests. Use this metric to compare request success throughput across versions.</p></td><td><p><code>sum by(llm_isvc_name) (rate(vllm:request_success_total{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m]))</code></p></td></tr>
<tr><td><p><code>vllm:num_requests_waiting</code></p></td><td><p>gauge</p></td><td><p>Number of requests waiting in the inference queue.</p></td><td><p><code>sum by(llm_isvc_name) (vllm:num_requests_waiting{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"})</code></p></td></tr>
<tr><td><p><code>vllm:e2e_request_latency_seconds</code></p></td><td><p>histogram</p></td><td><p>End-to-end inference request latency, from request receipt to final response.</p></td><td><p><code>histogram_quantile(0.95, sum by(le, llm_isvc_name) (rate(vllm:e2e_request_latency_seconds_bucket{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m])))</code></p></td></tr>
<tr><td><p><code>vllm:kv_cache_usage_perc</code></p></td><td><p>gauge</p></td><td><p>Percentage of KV cache currently in use.</p></td><td><p><code>avg by(llm_isvc_name) (vllm:kv_cache_usage_perc{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"})</code></p></td></tr>
<tr><td><p><code>vllm:request_queue_time_seconds</code></p></td><td><p>histogram</p></td><td><p>Time a request spent waiting in the queue before processing began. Compare against prefill and decode time to determine whether high latency is a capacity issue or an engine bottleneck.</p></td><td><p><code>histogram_quantile(0.95, sum by(le, llm_isvc_name) (rate(vllm:request_queue_time_seconds_bucket{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m])))</code></p></td></tr>
<tr><td><p><code>vllm:request_prefill_time_seconds</code></p></td><td><p>histogram</p></td><td><p>Time spent on the prefill phase of a request.</p></td><td><p><code>histogram_quantile(0.95, sum by(le, llm_isvc_name) (rate(vllm:request_prefill_time_seconds_bucket{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m])))</code></p></td></tr>
<tr><td><p><code>vllm:request_decode_time_seconds</code></p></td><td><p>histogram</p></td><td><p>Time spent on the decode phase of a request.</p></td><td><p><code>histogram_quantile(0.95, sum by(le, llm_isvc_name) (rate(vllm:request_decode_time_seconds_bucket{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m])))</code></p></td></tr>
</tbody>
</table>

Replace `<v1-name>` and `<v2-name>` with the `LLMInferenceService` names for each version.

## Additional resources

-   [vLLM metrics reference](#llmd-vllm-metrics-reference_monitoring-llmd)
-   [EPP metrics reference](#llmd-epp-metrics-reference_monitoring-llmd)
-   [PromQL queries for llm-d monitoring](#llmd-example-promql-queries_monitoring-llmd)
