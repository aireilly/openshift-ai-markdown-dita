---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# PromQL queries for llm-d monitoring {#llmd-example-promql-queries}

You can use the following PromQL queries to monitor your Distributed Inference with llm-d deployments. The queries are organized into two groups: immediate failure and saturation indicators that drive operational alerts, and diagnostic drill-down queries that support deeper investigation.

## Failure and saturation indicators {#failure-and-saturation-indicators .section}

Use the following queries for dashboards and alerts that track service health and capacity limits.

**Failure and saturation PromQL queries**

<table>
<thead>
<tr><th>Operational concern</th><th>PromQL query</th></tr>
</thead>
<tbody>
<tr><td><p>Overall error rate</p></td><td><p><code>sum(rate(llm_d_epp_request_error_total[5m])) / sum(rate(llm_d_epp_request_total[5m]))</code></p></td></tr>
<tr><td><p>Per-model error rate</p></td><td><p><code>sum by(model_name) (rate(llm_d_epp_request_error_total[5m])) / sum by(model_name) (rate(llm_d_epp_request_total[5m]))</code></p></td></tr>
<tr><td><p>Error rate by error code</p></td><td><p><code>sum by(error_code) (rate(llm_d_epp_request_error_total[5m]))</code></p></td></tr>
<tr><td><p>Request rate by model</p></td><td><p><code>sum by(model_name, target_model_name) (rate(llm_d_epp_request_total[5m]))</code></p></td></tr>
<tr><td><p>Overall latency P99</p></td><td><p><code>histogram_quantile(0.99, sum by(le) (rate(llm_d_epp_request_duration_seconds_bucket[5m])))</code></p></td></tr>
<tr><td><p>Overall latency P90</p></td><td><p><code>histogram_quantile(0.90, sum by(le) (rate(llm_d_epp_request_duration_seconds_bucket[5m])))</code></p></td></tr>
<tr><td><p>Model-specific TTFT P99</p></td><td><p><code>histogram_quantile(0.99, sum by(le, model_name) (rate(vllm:time_to_first_token_seconds_bucket[5m])))</code></p></td></tr>
<tr><td><p>Model-specific time per output token (TPOT) P99</p></td><td><p><code>histogram_quantile(0.99, sum by(le, model_name) (rate(vllm:inter_token_latency_seconds_bucket[5m])))</code></p></td></tr>
<tr><td><p>Streaming ITL P99</p></td><td><p><code>histogram_quantile(0.99, sum by(le) (rate(llm_d_epp_request_streaming_itl_seconds_bucket[5m])))</code></p></td></tr>
<tr><td><p>Streaming ITL P90</p></td><td><p><code>histogram_quantile(0.90, sum by(le) (rate(llm_d_epp_request_streaming_itl_seconds_bucket[5m])))</code></p></td></tr>
<tr><td><p>EPP end-to-end latency P99</p></td><td><p><code>histogram_quantile(0.99, sum by(le) (rate(llm_d_epp_scheduler_e2e_duration_seconds_bucket[5m])))</code></p></td></tr>
<tr><td><p>Plugin processing latency P99</p></td><td><p><code>histogram_quantile(0.99, sum by(le, plugin_type) (rate(llm_d_epp_plugin_duration_seconds_bucket[5m])))</code></p></td></tr>
<tr><td><p>Scheduler health</p></td><td><p><code>avg_over_time(up{job=~".*epp.*"}[5m])</code></p></td></tr>
<tr><td><p>Request preemptions per vLLM instance</p></td><td><p><code>sum by(pod, instance) (rate(vllm:num_preemptions_total[5m]))</code></p></td></tr>
</tbody>
</table>

## Diagnostic drill-down queries {#diagnostic-drill-down-queries .section}

Use the following queries for deeper investigation when failure and saturation indicators signal issues.

**Model serving and scaling queries**

<table>
<thead>
<tr><th>Operational concern</th><th>PromQL query</th></tr>
</thead>
<tbody>
<tr><td><p>KV cache utilization by pod</p></td><td><p><code>avg by(pod, model_name) (vllm:kv_cache_usage_perc)</code></p></td></tr>
<tr><td><p>Request queue length by pod</p></td><td><p><code>sum by(pod, model_name) (vllm:num_requests_waiting)</code></p></td></tr>
<tr><td><p>Model throughput in tokens per second</p></td><td><p><code>sum by(model_name, pod) (rate(vllm:prompt_tokens_total[5m]) + rate(vllm:generation_tokens_total[5m]))</code></p></td></tr>
<tr><td><p>Generation token rate by pod</p></td><td><p><code>sum by(model_name, pod) (rate(vllm:generation_tokens_total[5m]))</code></p></td></tr>
<tr><td><p>Active requests per pod</p></td><td><p><code>avg by(pod) (vllm:num_requests_running)</code></p></td></tr>
</tbody>
</table>

**Routing and load balancing queries**

<table>
<thead>
<tr><th>Operational concern</th><th>PromQL query</th></tr>
</thead>
<tbody>
<tr><td><p>Request distribution per instance</p></td><td><p><code>sum by(pod) (rate(llm_d_epp_request_total{target_model_name!=""}[5m]))</code></p></td></tr>
<tr><td><p>Token distribution across pods</p></td><td><p><code>sum by(pod) (rate(vllm:prompt_tokens_total[5m]) + rate(vllm:generation_tokens_total[5m]))</code></p></td></tr>
<tr><td><p>Routing decision latency P99</p></td><td><p><code>histogram_quantile(0.99, sum by(le) (rate(llm_d_epp_plugin_duration_seconds_bucket[5m])))</code></p></td></tr>
</tbody>
</table>

**Prefix caching queries**

<table>
<thead>
<tr><th>Operational concern</th><th>PromQL query</th></tr>
</thead>
<tbody>
<tr><td><p>Prefix cache hit rate</p></td><td><p><code>sum(rate(vllm:prefix_cache_hits_total[5m])) / sum(rate(vllm:prefix_cache_queries_total[5m]))</code></p></td></tr>
<tr><td><p>Per-instance prefix cache hit rate</p></td><td><p><code>sum by(pod) (rate(vllm:prefix_cache_hits_total[5m])) / sum by(pod) (rate(vllm:prefix_cache_queries_total[5m]))</code></p></td></tr>
<tr><td><p>KV cache utilization percentage</p></td><td><p><code>avg by(pod, model_name) (vllm:kv_cache_usage_perc * 100)</code></p></td></tr>
<tr><td><p>EPP prefix indexer size</p></td><td><p><code>llm_d_epp_prefix_indexer_size</code></p></td></tr>
<tr><td><p>EPP prefix indexer hit ratio P90</p></td><td><p><code>histogram_quantile(0.90, sum by(le) (rate(llm_d_epp_prefix_indexer_hit_ratio_bucket[5m])))</code></p></td></tr>
</tbody>
</table>

**Prefill/decode disaggregation queries**

<table>
<thead>
<tr><th>Operational concern</th><th>PromQL query</th></tr>
</thead>
<tbody>
<tr><td><p>Prefill worker utilization</p></td><td><p><code>avg by(pod) (vllm:num_requests_running{pod=~".*prefill.*"})</code></p></td></tr>
<tr><td><p>Decode worker KV cache utilization</p></td><td><p><code>avg by(pod) (vllm:kv_cache_usage_perc{pod=".*kserve.*",pod!".*prefill.*"})</code></p></td></tr>
<tr><td><p>Prefill queue length</p></td><td><p><code>sum by(pod) (vllm:num_requests_waiting{pod=~".*prefill.*"})</code></p></td></tr>
<tr><td><p>Disaggregation decision rate by type</p></td><td><p><code>sum by(decision_type) (rate(llm_d_inference_scheduler_disagg_decision_total[5m]))</code></p></td></tr>
<tr><td><p>Disaggregation decision ratio</p></td><td><p><code>sum(rate(llm_d_inference_scheduler_disagg_decision_total{decision_type="prefill-decode"}[5m])) / sum(rate(llm_d_inference_scheduler_disagg_decision_total[5m]))</code></p></td></tr>
</tbody>
</table>

**NIXL KV cache transfer queries**

<table>
<thead>
<tr><th>Operational concern</th><th>PromQL query</th></tr>
</thead>
<tbody>
<tr><td><p>NIXL transfer rate</p></td><td><p><code>sum(rate(vllm:nixl_xfer_time_seconds_count[5m]))</code></p></td></tr>
<tr><td><p>NIXL average transfer duration</p></td><td><p><code>rate(vllm:nixl_xfer_time_seconds_sum[5m]) / rate(vllm:nixl_xfer_time_seconds_count[5m])</code></p></td></tr>
<tr><td><p>NIXL bytes transferred per second</p></td><td><p><code>sum(rate(vllm:nixl_bytes_transferred_sum[5m]))</code></p></td></tr>
<tr><td><p>NIXL failed transfer rate</p></td><td><p><code>sum(rate(vllm:nixl_num_failed_transfers_total[5m]))</code></p></td></tr>
<tr><td><p>NIXL failed notification rate</p></td><td><p><code>sum(rate(vllm:nixl_num_failed_notifications_total[5m]))</code></p></td></tr>
<tr><td><p>NIXL failed transfer ratio</p></td><td><p><code>sum(rate(vllm:nixl_num_failed_transfers_total[5m])) / sum(rate(vllm:nixl_xfer_time_seconds_count[5m]))</code></p></td></tr>
<tr><td><p>Prompt token source distribution</p></td><td><p><code>sum by(source) (rate(vllm:prompt_tokens_by_source_total[5m]))</code></p></td></tr>
<tr><td><p>Decode queue depth</p></td><td><p><code>sum by(pod) (vllm:num_requests_waiting{pod=".*kserve.*",pod!".*prefill.*"})</code></p></td></tr>
<tr><td><p>Prefill latency P99</p></td><td><p><code>histogram_quantile(0.99, sum by(le) (rate(vllm:time_to_first_token_seconds_bucket{pod=~".*prefill.*"}[5m])))</code></p></td></tr>
<tr><td><p>Decode inter-token latency P99</p></td><td><p><code>histogram_quantile(0.99, sum by(le) (rate(vllm:inter_token_latency_seconds_bucket{pod=".*kserve.*",pod!".*prefill.*"}[5m])))</code></p></td></tr>
</tbody>
</table>
