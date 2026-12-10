---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Monitor per-version inference metrics during controlled deployment {#monitoring-per-version-inference-metrics}

You can compare inference metrics across versions during a controlled deployment to make evidence-based promotion or rollback decisions. Per-version filtering requires a `PodMonitor` that injects an `llm_isvc_name` label into vLLM metrics through Prometheus relabeling.

## Prerequisites

-   Prometheus metrics collection is enabled for your Distributed Inference with llm-d deployment.
-   You have an active controlled deployment with two or more `LLMInferenceService` versions in the same routing group.
-   You have access to the OpenShift web console or a Prometheus-compatible query interface.
-   You have access to the OpenShift CLI \(`oc`\).

## Procedure

1.  Create a `PodMonitor` to scrape vLLM metrics with per-version labeling.

    vLLM exposes metrics on port 8000, but its `model_name` label is the same across versions that serve the same model. To distinguish versions, the `PodMonitor` copies the pod’s `app.kubernetes.io/name` label into an `llm_isvc_name` metric label:

    ```yaml
    apiVersion: monitoring.coreos.com/v1
    kind: PodMonitor
    metadata:
      name: llmisvc-vllm
      namespace: <namespace>
    spec:
      selector:
        matchLabels:
          kserve.io/component: workload
      podMetricsEndpoints:
        - portNumber: 8000
          path: /metrics
          interval: 10s
          params:
            format:
              - prometheus
          relabelings:
            - sourceLabels: [__meta_kubernetes_pod_label_app_kubernetes_io_name]
              targetLabel: llm_isvc_name
    ```

    Apply the `PodMonitor`:

    ```terminal
    $ oc apply -f <podmonitor-file>.yaml
    ```

2.  Verify that per-version metrics are available in Prometheus by checking for distinct `llm_isvc_name` values:

    ```promql
    vllm:request_success_total{llm_isvc_name=~"<v1-name>|<v2-name>"}
    ```

    Replace `<v1-name>` and `<v2-name>` with the `LLMInferenceService` names for each version. If the `llm_isvc_name` label is missing, verify that the `PodMonitor` is active and that the relabeling rule is correct.

3.  Verify that the actual traffic distribution matches your configured weights by comparing request rates across versions:

    ```promql
    sum by(llm_isvc_name) (
      rate(vllm:request_success_total{llm_isvc_name=~"<v1-name>|<v2-name>"}[5m])
    )
    ```

    The ratio of request rates between versions should approximate the ratio of configured weights. For example, a 9:1 weight split should produce approximately 90% and 10% of total requests per version.

4.  Compare time to first token across versions by running the following PromQL query in the OpenShift web console or your Prometheus interface:

    ```promql
    histogram_quantile(0.95,
      sum by(le, llm_isvc_name) (
        rate(vllm:time_to_first_token_seconds_bucket{llm_isvc_name=~"<v1-name>|<v2-name>"}[5m])
      )
    )
    ```

5.  Compare additional key metrics using PromQL queries filtered by `llm_isvc_name`.

    The following table lists recommended metrics for promotion decisions.

    **Key metrics for cross-version comparison**

    <table>
    <thead>
    <tr><th>Metric</th><th>PromQL query pattern</th></tr>
    </thead>
    <tbody>
    <tr><td><p>Generation throughput</p></td><td><p><code>sum by(llm_isvc_name) (rate(vllm:generation_tokens_total{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m]))</code></p></td></tr>
    <tr><td><p>Request success rate</p></td><td><p><code>sum by(llm_isvc_name) (rate(vllm:request_success_total{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m]))</code></p></td></tr>
    <tr><td><p>Queue depth</p></td><td><p><code>sum by(llm_isvc_name) (vllm:num_requests_waiting{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"})</code></p></td></tr>
    <tr><td><p>End-to-end latency (P95)</p></td><td><p><code>histogram_quantile(0.95, sum by(le, llm_isvc_name) (rate(vllm:e2e_request_latency_seconds_bucket{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m])))</code></p></td></tr>
    <tr><td><p>KV cache utilization</p></td><td><p><code>avg by(llm_isvc_name) (vllm:kv_cache_usage_perc{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"})</code></p></td></tr>
    </tbody>
    </table>

6.  If end-to-end latency is higher than expected, isolate whether the cause is a capacity issue or an engine bottleneck by comparing queue time against prefill and decode time:

    **Latency breakdown queries**

    <table>
    <thead>
    <tr><th>Component</th><th>PromQL query pattern</th></tr>
    </thead>
    <tbody>
    <tr><td><p>Queue time (P95)</p></td><td><p><code>histogram_quantile(0.95, sum by(le, llm_isvc_name) (rate(vllm:request_queue_time_seconds_bucket{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m])))</code></p></td></tr>
    <tr><td><p>Prefill time (P95)</p></td><td><p><code>histogram_quantile(0.95, sum by(le, llm_isvc_name) (rate(vllm:request_prefill_time_seconds_bucket{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m])))</code></p></td></tr>
    <tr><td><p>Decode time (P95)</p></td><td><p><code>histogram_quantile(0.95, sum by(le, llm_isvc_name) (rate(vllm:request_decode_time_seconds_bucket{llm_isvc_name=~"&lt;v1-name&gt;|&lt;v2-name&gt;"}[5m])))</code></p></td></tr>
    </tbody>
    </table>

    If queue time is significantly higher than prefill and decode time combined, the version needs more replicas. If prefill or decode time is high but queue time is low, the latency is an engine-level bottleneck rather than a capacity issue.

7.  Based on the metric comparison, decide whether to promote or roll back.

    **Decision criteria for controlled deployment**

    <table>
    <thead>
    <tr><th>Signal</th><th>Promote</th><th>Roll back</th></tr>
    </thead>
    <tbody>
    <tr><td><p>Error rate</p></td><td><p>Equal to or lower than baseline</p></td><td><p>Higher than baseline</p></td></tr>
    <tr><td><p>Time to first token</p></td><td><p>Within acceptable threshold of baseline</p></td><td><p>Significantly higher than baseline</p></td></tr>
    <tr><td><p>End-to-end latency</p></td><td><p>Within acceptable threshold of baseline</p></td><td><p>Significantly higher than baseline</p></td></tr>
    <tr><td><p>Queue depth</p></td><td><p>Stable and not growing</p></td><td><p>Growing, indicating the version cannot handle its traffic share</p></td></tr>
    <tr><td><p>KV cache utilization</p></td><td><p>Within expected bounds</p></td><td><p>Approaching capacity or significantly higher than baseline</p></td></tr>
    <tr><td><p>Pod health</p></td><td><p>All pods running and ready</p></td><td><p>Pod restarts, readiness failures, or reduced pod count</p></td></tr>
    </tbody>
    </table>


## Additional resources

-   [Promote or roll back a controlled deployment](#promoting-or-rolling-back-a-controlled-deployment)
-   [Controlled deployment metrics for promotion decisions](#controlled-deployment-metrics-reference)
-   [PromQL queries for llm-d monitoring](#llmd-example-promql-queries_monitoring-llmd)
-   [Configure distributed tracing for Distributed Inference with llm-d deployments](../observe/distributed-tracing-llmd.md)
