---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# vLLM metrics for llm-d {#llmd-vllm-metrics-reference}

The vLLM model servers in Distributed Inference with llm-d deployments expose Prometheus metrics on port `8000` at the `/metrics` endpoint. You can use these metrics to monitor token throughput, request latency, KV cache usage, and request queue depth for individual model server replicas.

**Token throughput metrics**

**Token throughput metrics**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>vllm:prompt_tokens_total</code></p></td><td><p>counter</p></td><td><p><code>model_name</code></p></td><td><p>The total number of prompt tokens processed by the model server.</p></td></tr>
<tr><td><p><code>vllm:generation_tokens_total</code></p></td><td><p>counter</p></td><td><p><code>model_name</code></p></td><td><p>The total number of generation tokens produced by the model server.</p></td></tr>
<tr><td><p><code>vllm:e2e_request_latency_seconds</code></p></td><td><p>histogram</p></td><td><p><code>model_name</code></p></td><td><p>The end-to-end request latency distribution in seconds, measured from request receipt to response completion.</p></td></tr>
</tbody>
</table>

**Latency metrics**

**Latency metrics**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>vllm:time_to_first_token_seconds</code></p></td><td><p>histogram</p></td><td><p><code>model_name</code></p></td><td><p>The time to first token (TTFT) distribution in seconds. This measures the latency from request submission to the first generated token.</p></td></tr>
<tr><td><p><code>vllm:inter_token_latency_seconds</code></p></td><td><p>histogram</p></td><td><p><code>model_name</code></p></td><td><p>The inter-token latency distribution in seconds. This measures the time between consecutive output tokens.</p></td></tr>
</tbody>
</table>

**KV cache metrics**

**KV cache metrics**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>vllm:kv_cache_usage_perc</code></p></td><td><p>gauge</p></td><td><p><code>model_name</code></p></td><td><p>The GPU KV cache utilization as a percentage between <code>0.0</code> and <code>1.0</code>.</p></td></tr>
<tr><td><p><code>vllm:num_preemptions_total</code></p></td><td><p>counter</p></td><td><p><code>model_name</code></p></td><td><p>The total number of request preemptions caused by KV cache pressure. Preemptions occur when the cache is full and running requests must be evicted to make room for new requests.</p></td></tr>
</tbody>
</table>

**Request queue metrics**

**Request queue metrics**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>vllm:num_requests_running</code></p></td><td><p>gauge</p></td><td><p><code>model_name</code></p></td><td><p>The current number of requests being actively processed by the model server.</p></td></tr>
<tr><td><p><code>vllm:num_requests_waiting</code></p></td><td><p>gauge</p></td><td><p><code>model_name</code></p></td><td><p>The current number of requests waiting in the queue for processing.</p></td></tr>
<tr><td><p><code>vllm:request_success_total</code></p></td><td><p>counter</p></td><td><p><code>engine</code>, <code>model_name</code>, <code>finished_reason</code></p></td><td><p>The total number of successfully completed inference requests, broken down by completion reason.</p></td></tr>
</tbody>
</table>

**Prefix cache metrics**

**Prefix cache metrics**

<table>
<thead>
<tr><th>Metric name</th><th>Type</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>vllm:prefix_cache_hits_total</code></p></td><td><p>counter</p></td><td><p><code>model_name</code></p></td><td><p>The total number of prefix cache hits. A cache hit occurs when a request prompt matches cached key-value data, avoiding redundant computation.</p></td></tr>
<tr><td><p><code>vllm:prefix_cache_queries_total</code></p></td><td><p>counter</p></td><td><p><code>model_name</code></p></td><td><p>The total number of prefix cache queries. Use this metric with <code>prefix_cache_hits_total</code> to calculate the cache hit rate.</p></td></tr>
</tbody>
</table>
