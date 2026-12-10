---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Graceful shutdown for inference workloads {#llmd-graceful-shutdown-overview}

You can configure graceful shutdown settings for Distributed Inference with llm-d deployments to protect active inference requests during pod terminations. Without graceful shutdown, Kubernetes immediately terminates pods that are still generating tokens, which aborts in-progress responses and forces clients to retry. Graceful shutdown ensures that model-serving pods finish processing active requests before they stop accepting new work, so that rolling updates, scaling events, and node drains do not disrupt inference traffic.

## Graceful shutdown settings {#graceful-shutdown-settings .section}

Distributed Inference with llm-d uses three coordinated settings to manage pod shutdown. Each setting controls a different phase of the shutdown sequence, and you must size them together to prevent request loss.

`preStop` hook sleep
:   Delays the `SIGTERM` signal by a configurable duration after Kubernetes marks the pod for termination. During this delay, the inference scheduler stops routing new requests to the pod. The default value is 15 seconds.

    Without a `preStop` delay, Kubernetes sends `SIGTERM` immediately when it begins terminating the pod. The server begins shutting down before in-transit requests reach it, which aborts requests that the scheduler already dispatched but that have not yet arrived at the pod.

`--shutdown-timeout`
:   Controls how long the inference server continues processing active requests after it receives `SIGTERM`, instead of terminating immediately. During this window, the server stops accepting new connections and drains any requests that are still generating tokens. The default value is 40 seconds. Without a shutdown timeout, the inference server exits as soon as it receives `SIGTERM`, and any request that is mid-generation loses its partial response.

`terminationGracePeriodSeconds`
:   The total time budget that Kubernetes allows for the entire shutdown sequence. If the pod has not exited by the end of this period, Kubernetes sends `SIGKILL` to force-terminate it. The default value is 60 seconds.

    If the grace period is too short to accommodate both the `preStop` delay and the shutdown timeout, Kubernetes force-terminates the pod before the drain completes. Any requests still in progress when `SIGKILL` arrives fail without a response.

These settings are enabled by default in `LLMInferenceService` deployments. KServe manages the `--shutdown-timeout` computation automatically by using the following formula:

```text
shutdown_timeout = max(0, terminationGracePeriodSeconds - preStop_sleep - min(5, terminationGracePeriodSeconds))
```

You do not need to set `--shutdown-timeout` manually unless you want to override the computed value. In most cases, you only need to adjust `terminationGracePeriodSeconds` to match your workload characteristics.

!!! important
    Do not override the default health probe thresholds for model-serving pods. The default readiness, liveness, and startup probe settings are configured to work correctly across all model types and do not require tuning.

## Grace period sizing {#grace-period-sizing .section}

The `--shutdown-timeout` value is a wall-clock deadline. The inference server does not automatically derive this value from the maximum number of output tokens. You must size the grace period to allow enough time for the longest possible response to finish generating.

To estimate the minimum shutdown timeout, use the following formula:

```text
shutdown_timeout >= max_output_tokens x time_per_output_token
```

The time per output token \(TPOT\) varies based on model size, hardware, quantization precision, and concurrent batch size. You can observe the actual TPOT for your deployment by querying the `vllm:inter_token_latency_seconds` metric from the Prometheus metrics endpoint.

To calculate the full grace period, combine all three phases:

```text
terminationGracePeriodSeconds = preStop_sleep + shutdown_timeout + cleanup_buffer
```

The cleanup buffer accounts for process cleanup after the drain completes. A value of 5 seconds is typical.

For example, consider a deployment with a maximum output length of 4,096 tokens and an observed 99th percentile \(P99\) TPOT of 30 milliseconds:

-   Minimum shutdown timeout: 4,096 tokens × 0.030 seconds = about 123 seconds
-   `preStop` sleep: 15 seconds
-   Cleanup buffer: 5 seconds
-   Total grace period: 15 \+ 123 \+ 5 = 143 seconds

In this case, set `terminationGracePeriodSeconds` to at least 143 seconds. KServe computes `--shutdown-timeout` from this value automatically.

Larger models, lower-precision quantization, or higher batch concurrency produce different TPOT values. Measure TPOT under production conditions rather than relying on estimates. If you change the `max_tokens` setting or deploy to different hardware, recalculate the grace period.

## Inference scheduler grace period {#inference-scheduler-grace-period .section}

The inference scheduler pod must have a `terminationGracePeriodSeconds` value that is equal to or greater than the longest workload pod grace period in the cluster. If the scheduler terminates before the workload pods finish draining, the proxy connection between the client and the model-serving pod closes, which truncates streaming responses.

To override the scheduler grace period, set `spec.router.scheduler.template.terminationGracePeriodSeconds` in the `LLMInferenceService` resource. If you increase the workload pod grace period beyond the default 60 seconds, increase the scheduler grace period to match.
