---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# EPP and inference scheduler metrics for llm-d {#llmd-epp-metrics-reference}

The Endpoint Picker \(EPP\), or inference scheduler, in Distributed Inference with llm-d deployments exposes Prometheus metrics at the `/metrics` endpoint on the `metrics` service port.

You can use these metrics to monitor request routing decisions, scheduling latency, inference performance, and prefix cache indexing performance.

!!! note
    Metrics in Distributed Inference with llm-d use the `llm_d_epp_` prefix. The `inference_objective_`, `inference_extension_`, and `inference_pool_` metric prefixes are deprecated. These prefixes remain available for backward compatibility.

**Inference objective metrics**

The service-level request metrics track end-to-end inference performance at the Endpoint Picker \(EPP\). These metrics measure user-perceived latency, which includes scheduler queue wait time and network latency between the scheduler and the model server. These metrics use the `llm_d_epp_request_` prefix.

**Service-level request metrics**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>llm_d_epp_request_total</code></p></td><td><p>counter</p></td><td><p><code>model_name</code>, <code>target_model_name</code>, <code>fairness_id</code>, <code>priority</code></p></td><td><p>The total number of inference requests processed by the scheduler.</p></td></tr>
<tr><td><p><code>llm_d_epp_request_error_total</code></p></td><td><p>counter</p></td><td><p><code>model_name</code>, <code>target_model_name</code>, <code>fairness_id</code>, <code>priority</code>, <code>error_code</code></p></td><td><p>The total number of inference request errors, broken down by error code.</p></td></tr>
<tr><td><p><code>llm_d_epp_request_duration_seconds</code></p></td><td><p>histogram</p></td><td><p><code>model_name</code>, <code>target_model_name</code>, <code>fairness_id</code>, <code>priority</code></p></td><td><p>The end-to-end inference request duration distribution in seconds.</p></td></tr>
<tr><td><p><code>llm_d_epp_request_ttft_seconds</code></p></td><td><p>histogram</p></td><td><p><code>model_name</code>, <code>target_model_name</code>, <code>fairness_id</code>, <code>priority</code></p></td><td><p>The time to first token (TTFT) distribution in seconds, measured from request receipt to first response byte. For non-streaming requests, this equals the total request duration.</p></td></tr>
<tr><td><p><code>llm_d_epp_request_streaming_tpot_seconds</code></p></td><td><p>histogram</p></td><td><p><code>model_name</code>, <code>target_model_name</code>, <code>fairness_id</code>, <code>priority</code></p></td><td><p>The average time per output token (TPOT) distribution in seconds for streaming requests, computed as (end-to-end latency - TTFT) / (output tokens - 1).</p></td></tr>
<tr><td><p><code>llm_d_epp_request_streaming_itl_seconds</code></p></td><td><p>histogram</p></td><td><p><code>model_name</code>, <code>target_model_name</code>, <code>fairness_id</code>, <code>priority</code></p></td><td><p>The inter-token latency (ITL) distribution in seconds for streaming requests, measured as the time between consecutive response body chunks. Use ITL to detect decode-phase lag spikes that TPOT averaging can mask. The EPP emits this metric only for streaming requests.</p></td></tr>
<tr><td><p><code>llm_d_epp_request_input_tokens</code></p></td><td><p>histogram</p></td><td><p><code>model_name</code>, <code>target_model_name</code>, <code>fairness_id</code>, <code>priority</code></p></td><td><p>The input token count distribution per request.</p></td></tr>
<tr><td><p><code>llm_d_epp_request_output_tokens</code></p></td><td><p>histogram</p></td><td><p><code>model_name</code>, <code>target_model_name</code>, <code>fairness_id</code>, <code>priority</code></p></td><td><p>The output token count distribution per request.</p></td></tr>
<tr><td><p><code>llm_d_epp_request_running</code></p></td><td><p>gauge</p></td><td><p><code>model_name</code>, <code>target_model_name</code>, <code>fairness_id</code>, <code>priority</code></p></td><td><p>The current number of active inference requests.</p></td></tr>
</tbody>
</table>

**Scheduling and routing metrics**

The scheduling and routing metrics track the internal performance of the Endpoint Picker. These metrics use the `llm_d_epp_` prefix.

**Scheduling and routing metrics**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>llm_d_epp_scheduler_e2e_duration_seconds</code></p></td><td><p>histogram</p></td><td><p>None</p></td><td><p>The end-to-end scheduling duration in seconds, measured from request receipt to endpoint selection.</p></td></tr>
<tr><td><p><code>llm_d_epp_scheduler_attempts_total</code></p></td><td><p>counter</p></td><td><p><code>status</code>, <code>target_model_name</code>, <code>endpoint_name</code>, <code>namespace</code>, <code>port</code></p></td><td><p>The total number of scheduling attempts, broken down by status: <code>success</code> or <code>failure</code>.</p></td></tr>
<tr><td><p><code>llm_d_epp_plugin_duration_seconds</code></p></td><td><p>histogram</p></td><td><p><code>extension_point</code>, <code>plugin_type</code>, <code>plugin_name</code></p></td><td><p>The plugin processing duration in seconds, broken down by extension point, plugin type, and plugin name. Use this metric to identify slow plugins that impact scheduling latency.</p></td></tr>
<tr><td><p><code>llm_d_epp_model_rewrite_decisions_total</code></p></td><td><p>counter</p></td><td><p><code>model_rewrite_name</code>, <code>model_name</code>, <code>target_model</code></p></td><td><p>The total number of model rewrite decisions made by the scheduler.</p></td></tr>
</tbody>
</table>

**Prefix cache indexer metrics**

The prefix cache indexer metrics track KV cache prefix matching performance in the scheduler. These metrics use the `llm_d_epp_` prefix.

**Prefix cache indexer metrics**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>llm_d_epp_prefix_indexer_size</code></p></td><td><p>gauge</p></td><td><p>None</p></td><td><p>The current size of the prefix cache index maintained by the scheduler.</p></td></tr>
<tr><td><p><code>llm_d_epp_prefix_indexer_hit_ratio</code></p></td><td><p>histogram</p></td><td><p>None</p></td><td><p>The prefix cache hit ratio distribution. A higher hit ratio indicates that requests frequently match cached prefixes, reducing redundant computation.</p></td></tr>
<tr><td><p><code>llm_d_epp_prefix_indexer_hit_bytes</code></p></td><td><p>histogram</p></td><td><p>None</p></td><td><p>The prefix cache hit size distribution in bytes. Larger hit sizes indicate more effective prefix reuse.</p></td></tr>
</tbody>
</table>

**Inference pool metrics**

The inference pool metrics track aggregate statistics across all endpoints in a pool. These metrics use the `llm_d_epp_` prefix.

**Inference pool metrics**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>llm_d_epp_average_kv_cache_utilization</code></p></td><td><p>gauge</p></td><td><p><code>name</code></p></td><td><p>The average KV cache utilization across all endpoints in the inference pool.</p></td></tr>
<tr><td><p><code>llm_d_epp_average_queue_size</code></p></td><td><p>gauge</p></td><td><p><code>name</code></p></td><td><p>The average request queue size across all endpoints in the inference pool.</p></td></tr>
<tr><td><p><code>llm_d_epp_average_running_requests</code></p></td><td><p>gauge</p></td><td><p><code>name</code></p></td><td><p>The average number of running requests across all endpoints in the inference pool.</p></td></tr>
<tr><td><p><code>llm_d_epp_ready_endpoints</code></p></td><td><p>gauge</p></td><td><p><code>name</code></p></td><td><p>The number of ready endpoints in the inference pool.</p></td></tr>
<tr><td><p><code>llm_d_epp_per_endpoint_queue_size</code></p></td><td><p>gauge</p></td><td><p><code>name</code>, <code>model_server_endpoint</code></p></td><td><p>The request queue size for a specific endpoint in the inference pool.</p></td></tr>
</tbody>
</table>

**Flow control metrics**

The flow control metrics track priority-based queuing, request dispatching, and pool saturation when flow control is enabled. These metrics use the `llm_d_epp_flow_control_` prefix.

**Flow control metrics**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>llm_d_epp_flow_control_queue_size</code></p></td><td><p>gauge</p></td><td><p><code>fairness_id</code>, <code>priority</code>, <code>inference_pool</code>, <code>model_name</code>, <code>target_model_name</code></p></td><td><p>The current number of requests actively held in the flow control queue, broken down by fairness group and priority band.</p></td></tr>
<tr><td><p><code>llm_d_epp_flow_control_queue_bytes</code></p></td><td><p>gauge</p></td><td><p><code>fairness_id</code>, <code>priority</code>, <code>inference_pool</code>, <code>model_name</code>, <code>target_model_name</code></p></td><td><p>The current total size in bytes of requests actively held in the flow control queue, broken down by fairness group and priority band.</p></td></tr>
<tr><td><p><code>llm_d_epp_flow_control_pool_saturation</code></p></td><td><p>gauge</p></td><td><p><code>inference_pool</code></p></td><td><p>The current saturation level of the inference pool, ranging from 0.0 (empty) to 1.0 (fully saturated). When saturation reaches the configured threshold, dispatch halts for all priority bands.</p></td></tr>
<tr><td><p><code>llm_d_epp_flow_control_requests_total</code></p></td><td><p>counter</p></td><td><p><code>outcome</code>, <code>priority</code>, <code>inference_pool</code></p></td><td><p>The total number of requests processed by the flow control layer, broken down by outcome: <code>Dispatched</code>, <code>RejectedCapacity</code>, <code>RejectedNoEndpoints</code>, <code>RejectedOther</code>, <code>EvictedTTL</code>, <code>EvictedContextCancelled</code>, or <code>EvictedOther</code>.</p></td></tr>
<tr><td><p><code>llm_d_epp_flow_control_request_queue_duration_seconds</code></p></td><td><p>histogram</p></td><td><p><code>fairness_id</code>, <code>priority</code>, <code>outcome</code>, <code>inference_pool</code>, <code>model_name</code>, <code>target_model_name</code></p></td><td><p>The distribution of total time that requests wait in the flow control layer, measured from enqueue to final outcome.</p></td></tr>
<tr><td><p><code>llm_d_epp_flow_control_dispatch_cycle_duration_seconds</code></p></td><td><p>histogram</p></td><td><p>None</p></td><td><p>The distribution of time taken for each internal dispatch cycle in the flow control layer. Use this metric to identify dispatch processing bottlenecks.</p></td></tr>
<tr><td><p><code>llm_d_epp_flow_control_request_enqueue_duration_seconds</code></p></td><td><p>histogram</p></td><td><p><code>fairness_id</code>, <code>priority</code>, <code>outcome</code></p></td><td><p>The distribution of time taken to enqueue requests into the flow control layer.</p></td></tr>
</tbody>
</table>
