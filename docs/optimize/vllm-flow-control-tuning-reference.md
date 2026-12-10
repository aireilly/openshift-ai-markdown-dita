---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# vLLM parameter configuration for flow control {#vllm-flow-control-tuning-reference}

You configure vLLM parameters to control when flow control triggers request queuing.

vLLM parameters affect the saturation metrics that the Endpoint Picker monitors, allowing you to balance latency and throughput for your workload requirements. Flow control monitors two vLLM metrics to determine when model servers are saturated:

-   `vllm:num_requests_waiting` - controlled by the `--max-num-seqs` parameter
-   `vllm:kv_cache_usage_perc` - controlled by the `--gpu-memory-utilization` and `--max-model-len` parameters

    `--max-num-seqs`
    :   Affects the `num_requests_waiting` metric. Controls how many requests can be in-flight simultaneously. Lower values trigger queue saturation sooner.

-   Latency-sensitive workloads: Decrease to 1-2 to force queuing into Endpoint Picker priority queues.
-   Throughput-optimized workloads: Increase to 8-16 to allow larger batches.
    `--gpu-memory-utilization`
    :   Affects the `kv_cache_usage_perc` metric. Controls GPU memory allocated for KV cache. Lower values trigger cache saturation sooner. \* Latency-sensitive workloads: Decrease to 0.6-0.7 to trigger queuing when cache fills. \* Throughput-optimized workloads: Increase to 0.85-0.9 to maximize cache usage before queuing.

    `--max-model-len`
    :   Affects the `kv_cache_usage_perc` metric. Controls maximum sequence length. Lower values reduce KV cache memory per request.

-   Long-context workloads: Increase to support longer sequences.
-   Short-context workloads: Decrease to allow more concurrent requests.

Pool saturation is calculated as:

```
saturation = Average across pods of Max(
  num_requests_waiting / queueDepthThreshold,
  kv_cache_usage_perc / kvCacheUtilThreshold
)
```

When saturation reaches or exceeds the gating threshold, flow control queues new requests until capacity becomes available. With the default `static-usage-limit-policy`, the gating threshold is 1.0 for all priority bands. When a `priority-holdback-policy` is configured, lower-priority bands are gated at lower saturation thresholds.


## Workload tuning profiles {#_workload_tuning_profiles .section}

Latency-sensitive workloads
:   For interactive chat and real-time applications where minimizing time-per-output-token \(TPOT\) variance is critical:

-   vLLM parameters: `--max-num-seqs=1` or `--max-num-seqs=2` to force single or double batching. `--gpu-memory-utilization=0.7` to trigger queuing when cache fills.
-   Saturation thresholds: `queueDepthThreshold: 1` and `kvCacheUtilThreshold: 0.7`.
-   Tradeoff: Lower throughput but consistent low latency.

Throughput-optimized workloads
:   For batch inference and offline processing where maximizing requests processed per second is the priority:

-   vLLM parameters: `--max-num-seqs=8` to `--max-num-seqs=16` to allow larger batch sizes. `--gpu-memory-utilization=0.85` to maximize cache usage.
-   Saturation thresholds: `queueDepthThreshold: 8` and `kvCacheUtilThreshold: 0.85`.
-   Tradeoff: Higher throughput but increased tail latency.

Mixed workloads with multiple priority tiers
:   For environments running multiple workload types with different service level objectives: \* vLLM parameters: `--max-num-seqs=4` for moderate batch sizes. `--gpu-memory-utilization=0.75` for balanced cache usage. \* Saturation thresholds: `queueDepthThreshold: 3` and `kvCacheUtilThreshold: 0.8`. \* Use `round-robin-fairness-policy` for high-priority bands to prevent starvation, and set larger `maxBytes` capacity for low-priority bands to absorb batch workloads.

## Common issues and remedies {#_common_issues_and_remedies .section}

**Troubleshooting flow control tuning**

<table>
<thead>
<tr><th>Symptom</th><th>Likely cause</th><th>Remedy</th></tr>
</thead>
<tbody>
<tr><td><p>Premature queuing with low GPU utilization and high queue depth at Endpoint Picker</p></td><td><p><code>queueDepthThreshold</code> or <code>kvCacheUtilThreshold</code> too low</p></td><td><p>Increase thresholds or increase vLLM <code>--max-num-seqs</code></p></td></tr>
<tr><td><p>Excessive tail latency with high TPOT variance</p></td><td><p><code>queueDepthThreshold</code> or <code>kvCacheUtilThreshold</code> too high</p></td><td><p>Decrease thresholds to trigger Endpoint Picker queuing sooner, or decrease vLLM <code>--max-num-seqs</code></p></td></tr>
<tr><td><p>KV cache OOM errors</p></td><td><p><code>--gpu-memory-utilization</code> too high or <code>--max-model-len</code> too large</p></td><td><p>Decrease GPU memory utilization or reduce max sequence length</p></td></tr>
<tr><td><p>Low throughput despite available GPU</p></td><td><p><code>--max-num-seqs</code> too low</p></td><td><p>Increase max concurrent sequences to allow larger batches</p></td></tr>
<tr><td><p><code>HTTP 429</code> errors with <code>rejected-saturated</code> reason</p></td><td><p>Per-band <code>maxBytes</code> or <code>maxRequests</code> limit exceeded</p></td><td><p>Increase per-band capacity limits or reduce request volume for that priority tier</p></td></tr>
<tr><td><p><code>HTTP 503</code> errors with <code>rejected-ttl-expired</code> reason</p></td><td><p>Requests waiting longer than <code>defaultRequestTTL</code></p></td><td><p>Increase request TTL, add capacity, or reduce request volume</p></td></tr>
</tbody>
</table>

!!! note
    Check the `x-llm-d-request-dropped-reason` response header for the specific reason when flow control rejects requests.

## Additional resources

-   [vLLM metrics server arguments](https://docs.redhat.com/en/documentation/red_hat_ai_inference/3.5/html/vllm_server_arguments/vllm-metrics_server-arguments)
-   [vLLM metrics documentation](https://docs.vllm.ai/en/latest/design/metrics/)
-   [Practical strategies for vLLM performance tuning](https://developers.redhat.com/articles/2026/03/03/practical-strategies-vllm-performance-tuning)
-   [5 steps to triage vLLM performance](https://developers.redhat.com/articles/2026/03/09/5-steps-triage-vllm-performance)
