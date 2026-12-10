---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Capacity planning for disaggregated inference {#llmd-capacity-planning-for-pd-metrics}

You can use per-phase metrics from disaggregated inference deployments to identify scaling needs, detect transfer failures, and make data-driven decisions about prefill and decode pool sizing.

Effective capacity planning requires monitoring the utilization balance between phases and the health of NIXL KV cache transfers.

Utilization imbalance detection
:   In a disaggregated deployment, prefill and decode pods have different resource consumption patterns. Monitoring the utilization of each phase independently reveals when one side becomes a bottleneck.

Compare prefill queue depth against decode KV cache utilization to identify imbalances:

-   High prefill queue depth with low decode KV cache utilization indicates that the prefill pool is undersized relative to the decode pool. Scale the prefill pool up.
-   Low prefill queue depth with high decode KV cache utilization indicates that the decode pool is under pressure while prefill capacity is idle. Scale the decode pool up.
-   Both metrics consistently high indicates that the overall deployment needs more capacity across both pools.

Use the following PromQL queries to compare utilization:

```text
# Prefill queue depth
sum by(pod) (vllm:num_requests_waiting{pod=~".*prefill.*"})

# Decode KV cache utilization
avg by(pod) (vllm:kv_cache_usage_perc{pod=~".*kserve.*",pod!~".*prefill.*"})
```

KV cache transfer health
:   NIXL KV cache transfer failures can indicate networking issues, NIXL hash incompatibilities during upgrades, or resource contention. A healthy disaggregated deployment shows zero or near-zero failed transfers.

Use the following query to calculate the handoff failure rate:

```text
sum(rate(vllm:nixl_num_failed_transfers_total[5m]))
  / sum(rate(vllm:nixl_xfer_time_seconds_count[5m]))
```

If the failure rate is sustained, investigate NIXL connectivity and hash compatibility between pods.

Prompt token source distribution
:   The `vllm:prompt_tokens_by_source_total` metric tracks how decode pods receive their prompt tokens. In a healthy disaggregated deployment, decode pods receive the majority of prompt tokens through external KV transfer from prefill pods rather than through local computation.

The metric reports three sources:

-   `external_kv_transfer`: Tokens received from prefill pods through NIXL. This should be the dominant source in disaggregated mode.
-   `local_compute`: Tokens computed locally by the decode pod. A high proportion of local compute tokens indicates that KV cache transfers are failing or that the `kv_load_failure_policy` is set to `recompute`.
-   `local_cache_hit`: Tokens served from the decode pod’s local KV cache from a previous request.

Use the following query to check the distribution:

```text
sum by(source) (rate(vllm:prompt_tokens_by_source_total[5m]))
```

If `local_compute` exceeds `external_kv_transfer` on decode pods, investigate NIXL transfer failures and verify that the `NixlConnector` configuration is correct.

Independent scaling decisions
:   In disaggregated deployments, you can scale each phase independently. Use the following metric signals to determine when to scale each pool:

-   **Scale prefill up** when `vllm:num_requests_waiting` on prefill pods consistently exceeds 5 requests per pod over a sustained period.
-   **Scale decode up** when `vllm:kv_cache_usage_perc` on decode pods exceeds 85% and `vllm:num_requests_waiting` on decode pods is greater than zero.
-   **Scale prefill down** when prefill pods show consistently low utilization with `vllm:num_requests_running` near zero and no queued requests.

When scaling, consider maintaining at least 4 replicas per side if you need to perform rolling updates. With fewer than 4 replicas, rolling updates can deadlock because of GPU-exclusive resource scheduling. For deployments that do not require zero-downtime updates, 2 replicas per side is sufficient.
