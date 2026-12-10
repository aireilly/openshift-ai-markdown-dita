---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# EPP and inference scheduler metrics for llm-d {#llmd-epp-metrics-reference}

The Endpoint Picker \(EPP\) in Distributed Inference with llm-d deployments exposes Prometheus metrics at the `/metrics` endpoint on the `metrics` service port. You can use these metrics to monitor request routing decisions, scheduling latency, inference performance, and prefix cache indexing performance.

!!! note
    Metrics in Distributed Inference with llm-d use the `llm_d_epp_` prefix. Update any dashboards or alerts that reference older metric names to the `llm_d_epp_*` names.

**Inference objective metrics**

The service-level request metrics track end-to-end inference performance at the Endpoint Picker \(EPP\). These metrics measure user-perceived latency, which includes scheduler queue wait time and network latency between the scheduler and the model server. These metrics use the `llm_d_epp_request_` prefix.

**Service-level request metrics**

| Metric name | Type | Labels | Description |
|---|---|---|---|
| `llm_d_epp_request_total` | counter | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The total number of inference requests processed by the scheduler. |
| `llm_d_epp_request_error_total` | counter | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface`, `error_code` | The total number of inference request errors, broken down by error code. |
| `llm_d_epp_request_duration_seconds` | histogram | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The end-to-end inference request duration distribution in seconds. |
| `llm_d_epp_request_ttft_seconds` | histogram | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface`, `streaming` | The time to first token \(TTFT\) distribution in seconds, measured from request receipt to first response byte. For non-streaming requests, this equals the total request duration. |
| `llm_d_epp_request_streaming_tpot_seconds` | histogram | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The average time per output token \(TPOT\) distribution in seconds for streaming requests, computed as \(end-to-end latency - TTFT\) / \(output tokens - 1\). |
| `llm_d_epp_request_streaming_itl_seconds` | histogram | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The inter-token latency \(ITL\) distribution in seconds for streaming requests, measured as the time between consecutive response body chunks. Use ITL to detect decode-phase lag spikes that TPOT averaging can mask. The EPP emits this metric only for streaming requests. |
| `llm_d_epp_request_ntpot_seconds` | histogram | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The normalized time per output token \(NTPOT\) distribution in seconds. |
| `llm_d_epp_request_cached_tokens` | histogram | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The number of prompt tokens served from cache. |
| `llm_d_epp_request_input_tokens` | histogram | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The input token count distribution per request. |
| `llm_d_epp_request_output_tokens` | histogram | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The output token count distribution per request. |
| `llm_d_epp_request_size_bytes` | histogram | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The request body size distribution in bytes. |
| `llm_d_epp_response_size_bytes` | histogram | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The response body size distribution in bytes. |
| `llm_d_epp_request_running` | gauge | `model_name`, `target_model_name`, `fairness_id`, `priority`, `api_surface` | The current number of active inference requests. |

The `api_surface` label identifies the generation API that handled the request: `messages`, `chat_completions`, `completions`, `responses`, `vllm_generate`, or `sglang_generate`. Requests that do not match one of these surfaces, such as auxiliary token-count and render routes and missing or unrecognized paths, use `unknown`. The `llm_d_epp_request_ttft_seconds` metric also carries a `streaming` label.

**Scheduling and routing metrics**

The scheduling and routing metrics track the internal performance of the Endpoint Picker. These metrics use the `llm_d_epp_` prefix.

**Scheduling and routing metrics**

| Metric name | Type | Labels | Description |
|---|---|---|---|
| `llm_d_epp_scheduler_e2e_duration_seconds` | histogram | None | The end-to-end scheduling duration in seconds, measured from request receipt to endpoint selection. |
| `llm_d_epp_scheduler_attempts_total` | counter | `status`, `target_model_name`, `endpoint_name`, `namespace`, `port` | The total number of scheduling attempts, broken down by status: `success` or `failure`. |
| `llm_d_epp_plugin_duration_seconds` | histogram | `extension_point`, `plugin_type`, `plugin_name` | The plugin processing duration in seconds, broken down by extension point, plugin type, and plugin name. Use this metric to identify slow plugins that impact scheduling latency. |
| `llm_d_epp_model_rewrite_decisions_total` | counter | `model_rewrite_name`, `model_name`, `target_model` | The total number of model rewrite decisions made by the scheduler. |

**Prefix cache indexer metrics \(approximate\)**

These metrics belong to the `approx-prefix-cache-producer`. They describe its approximate prefix index; a precise-only configuration does not create this producer. The producer registers the metric families when it is created, and observations require prefix lookups.

**Prefix cache indexer metrics \(approximate\)**

| Metric name | Type | Labels | Description |
|---|---|---|---|
| `llm_d_epp_prefix_indexer_size` | gauge | `plugin_name`, `plugin_type` | The number of entries in the approximate prefix index. |
| `llm_d_epp_prefix_indexer_hit_ratio` | histogram | `plugin_name`, `plugin_type` | The ratio of prefix length matched to total prefix length. |
| `llm_d_epp_prefix_indexer_hit_bytes` | histogram | `plugin_name`, `plugin_type` | The length of the prefix match in bytes. |

**KV cache index metrics \(precise\)**

These metrics belong to the `precise-prefix-cache-producer` and are registered when you set `indexerConfig.kvBlockIndexConfig.enableMetrics` to `true` on its parameters. The option defaults to `false`. The embedded KV cache index and KV-event pool register these metrics in the Endpoint Picker's metric registry.

**KV cache index metrics \(precise\)**

| Metric name | Type | Labels | Description |
|---|---|---|---|
| `llm_d_epp_kv_cache_index_admissions_total` | counter | None | The total number of KV-block admissions to the index. |
| `llm_d_epp_kv_cache_index_evictions_total` | counter | None | The total number of KV-block evictions from the index. |
| `llm_d_epp_kv_cache_index_lookup_requests_total` | counter | None | The total number of index lookup calls. |
| `llm_d_epp_kv_cache_index_lookup_hits_total` | counter | None | The number of contiguous prefix blocks matched by the best pod per lookup. |
| `llm_d_epp_kv_cache_index_max_pod_hit_count_total` | counter | None | The longest contiguous per-pod prefix chain observed per lookup. |
| `llm_d_epp_kv_cache_index_lookup_latency_seconds` | histogram | None | The duration of `Lookup` and `WalkKeys` calls, including `WalkKeys` callbacks. |

**Prefix cache prediction metrics**

The prefix cache prediction metrics report how much of each request's prompt the prefix cache producers predict is already cached. These metrics use the `llm_d_epp_prefix_` prefix.

**Prefix cache prediction metrics**

| Metric name | Type | Labels | Description |
|---|---|---|---|
| `llm_d_epp_prefix_predicted_cached_tokens` | histogram | `plugin_name`, `plugin_type`, `endpoint_role`, `modality` | Prompt tokens predicted to hit the chosen endpoint's prefix cache. |
| `llm_d_epp_prefix_prompt_tokens` | histogram | `plugin_name`, `plugin_type`, `endpoint_role`, `modality` | Prompt tokens the prediction was measured against. |
| `llm_d_epp_prefix_best_predicted_cached_tokens` | histogram | `plugin_name`, `plugin_type`, `endpoint_role`, `modality` | Highest such prediction among the endpoints the scheduler selected from. |
| `llm_d_epp_prefix_best_available_cached_tokens` | histogram | `plugin_name`, `plugin_type`, `endpoint_role`, `modality` | Highest such prediction among the request's candidate endpoints before filtering. |
| `llm_d_epp_prefix_mm_predicted_cached_tokens` | histogram | `plugin_name`, `plugin_type`, `endpoint_role` | Multimodal prompt tokens predicted to hit the chosen endpoint's prefix cache \(Technology Preview\). |
| `llm_d_epp_prefix_mm_prompt_tokens` | histogram | `plugin_name`, `plugin_type`, `endpoint_role` | Multimodal prompt tokens the multimodal prediction was measured against \(Technology Preview\). |

The `modality` label holds the modalities the request carries as a comma-joined, sorted list \(`image`, `audio`, `video`, or other\), and `none` for a text-only request. Each request is observed once, so summing over `modality` keeps the all-requests ratio exact, and filtering the label, for example `modality=~".*image.*"`, isolates requests that carry an image.

The `llm_d_epp_prefix_mm_*` pair carries no `modality` label, because it already restricts its count to multimodal tokens. It is recorded only when the request carries multimodal tokens and the producer attached multimodal match information, so a text-only request never contributes to it. This pair, along with the `modality` label on the other prefix cache prediction metrics in this table, supports multimodal-aware prefix cache routing \(Technology Preview\): see [LLMInferenceService CR for multimodal-aware prefix cache routing](../deploy/multimodal-cache-routing-reference.dita) \(This `LLMInferenceService` custom resource \(CR\) enables prefix cache-aware routing, including multimodal-aware prefix cache routing \(Technology Preview\), to route requests with similar prompt prefixes—including shared images, audio, or video—to replicas holding matching KV cache entries, reducing TTFT latency.\).

Computing hit rates from these metrics:

-   **Multimodal predicted hit rate**: `llm_d_epp_prefix_mm_predicted_cached_tokens_sum` divided by `llm_d_epp_prefix_mm_prompt_tokens_sum`. This isolates multimodal reuse from text reuse, which the aggregate pair cannot do because it mixes both token types.
-   **Aggregate predicted hit rate**: `llm_d_epp_prefix_predicted_cached_tokens_sum` divided by `llm_d_epp_prefix_prompt_tokens_sum`.
-   **Per-modality predicted hit rate**: the aggregate pair filtered by the `modality` label, for example `modality=~".*image.*"`.
-   **Reachable reuse captured**: `llm_d_epp_prefix_predicted_cached_tokens_sum` divided by `llm_d_epp_prefix_best_predicted_cached_tokens_sum` gives the share of reachable reuse the routing decision actually captured, a scoring and picking question.
-   **Reuse surviving filtering**: `llm_d_epp_prefix_best_predicted_cached_tokens_sum` divided by `llm_d_epp_prefix_best_available_cached_tokens_sum` gives the share of available reuse that survived filtering.

A hit rate above 90% is healthy for a workload with significant repeated multimodal content. A hit rate below 50% can indicate either genuinely low content repetition in your workload or a routing problem; see [Troubleshoot multimodal prefix cache routing](troubleshoot-multimodal-cache-routing.md) \(Diagnose and resolve the most common issues when using multimodal-aware prefix cache routing.\).

If OpenTelemetry distributed tracing is enabled for your llm-d deployment, a repeated multimodal request's trace also carries this information as span attributes: `mm.matched_blocks` and `mm.total_blocks` on the `precise-prefix-cache-producer`'s spans, and `mm.hit` on the scorer span. All three are emitted only for requests carrying multimodal content; a text-only request's trace carries none of them.

**Inference pool metrics**

The inference pool metrics track aggregate statistics across all endpoints in a pool. These metrics use the `llm_d_epp_` prefix.

**Inference pool metrics**

| Metric name | Type | Labels | Description |
|---|---|---|---|
| `llm_d_epp_average_kv_cache_utilization` | gauge | `name` | The average KV cache utilization across all endpoints in the inference pool. |
| `llm_d_epp_average_queue_size` | gauge | `name` | The average request queue size across all endpoints in the inference pool. |
| `llm_d_epp_average_running_requests` | gauge | `name` | The average number of running requests across all endpoints in the inference pool. |
| `llm_d_epp_ready_endpoints` | gauge | `name` | The number of ready endpoints in the inference pool. |
| `llm_d_epp_per_endpoint_queue_size` | gauge | `name`, `model_server_endpoint` | The request queue size for a specific endpoint in the inference pool. |

**Flow control metrics**

The flow control metrics track priority-based queuing, request dispatching, and pool saturation when flow control is enabled. These metrics use the `llm_d_epp_flow_control_` prefix.

**Flow control metrics**

| Metric name | Type | Labels | Description |
|---|---|---|---|
| `llm_d_epp_flow_control_queue_size` | gauge | `fairness_id`, `priority`, `inference_pool`, `model_name`, `target_model_name` | The current number of requests actively held in the flow control queue, broken down by fairness group and priority band. |
| `llm_d_epp_flow_control_queue_bytes` | gauge | `fairness_id`, `priority`, `inference_pool`, `model_name`, `target_model_name` | The current total size in bytes of requests actively held in the flow control queue, broken down by fairness group and priority band. |
| `llm_d_epp_flow_control_pool_saturation` | gauge | `inference_pool`, `stage` | The current pool saturation signal used to gate dispatch. `stage` is `prefill`, `decode`, or `effective` \(`max(prefill, decode)`\). 1.0 is the gating set point; values above 1.0 indicate the magnitude of oversubscription past it. An empty pool reads 1.0. |
| `llm_d_epp_flow_control_requests_total` | counter | `outcome`, `priority`, `inference_pool` | The total number of requests processed by the flow control layer, broken down by outcome: `Dispatched`, `RejectedCapacity`, `RejectedNoEndpoints`, `RejectedOther`, `EvictedTTL`, `EvictedNoEndpoints`, `EvictedContextCancelled`, or `EvictedOther`. |
| `llm_d_epp_flow_control_request_queue_duration_seconds` | histogram | `fairness_id`, `priority`, `outcome`, `inference_pool`, `model_name`, `target_model_name` | The distribution of total time that requests wait in the flow control layer, measured from enqueue to final outcome. |
| `llm_d_epp_flow_control_dispatch_cycle_duration_seconds` | histogram | None | The distribution of time taken for each internal dispatch cycle in the flow control layer. Use this metric to identify dispatch processing bottlenecks. |
| `llm_d_epp_flow_control_request_enqueue_duration_seconds` | histogram | `fairness_id`, `priority`, `outcome` | The distribution of time taken to enqueue requests into the flow control layer. |

Endpoints without a role label are counted in the `decode` stage.

!!! note
    The multimodal-specific rows in the prefix cache prediction metrics table \(`llm_d_epp_prefix_predicted_cached_tokens` and related metrics, the `modality` label, and the `mm.*` trace attributes\) are sourced from the `llm-d-router` `docs/metrics.md` reference and the pull requests that introduced them \(llm-d/llm-d-router\#3163, \#3164, \#3171, \#3272\). They describe ALPHA-stability metrics for this Technology Preview release: confirm the names and labels against your deployed router version before building long-lived dashboards or alerts, since the series can still change.
