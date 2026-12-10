---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# KEDA autoscaling parameter reference {#llmd-keda-autoscaling-parameters}

Reference for the KEDA autoscaling parameters available in the `spec.scaling` and `spec.prefill.scaling` fields of an `LLMInferenceService` resource.

## Parameters {#parameters .section}

| Parameter | Type | Default | Constraint | Recommendation for LLM workloads |
|---|---|---|---|---|
| `spec.scaling.minReplicas` | integer | `1` | ≥ 1; ≤ `maxReplicas`; required when `idleReplicaCount` is set | `1`. Increase the value to maintain additional standby capacity. |
| `spec.scaling.maxReplicas` | integer | None \(required\) | ≥ 1; ≥ `minReplicas` | The number of replicas that the available GPU capacity can schedule |
| `spec.scaling.keda.idleReplicaCount` | integer | Not set \(scale-to-zero disabled\) | ≥ 0; &lt; `minReplicas` | `0` to release GPU resources during idle periods |
| `spec.scaling.keda.pollingInterval` | integer \(seconds\) | `30` \(KEDA default\) | ≥ 1 | 15–30 |
| `spec.scaling.keda.cooldownPeriod` | integer \(seconds\) | `300` \(KEDA default\) | ≥ 0 | 300–600 |
| `spec.scaling.keda.initialCooldownPeriod` | integer \(seconds\) | `0` \(KEDA default\) | ≥ 0 | Equal to or greater than the model load time |
| `spec.scaling.keda.fallback.failureThreshold` | integer | Not set \(fallback disabled\) | &gt; 0 | `3` |
| `spec.scaling.keda.fallback.replicas` | integer | Not set | ≥ 0 | `1` or greater |
| `spec.scaling.keda.fallback.behavior` | string | `static` | `static`, `currentReplicas`, `currentReplicasIfHigher`, `currentReplicasIfLower` | `currentReplicasIfHigher` |
| `spec.scaling.keda.triggers[]` | list | None \(required\) | At least one trigger | See *Trigger metadata: activationThreshold* |
| `spec.scaling.keda.advanced` | object | Not set | `horizontalPodAutoscalerConfig.name` must not be set | Stabilization windows and scaling policies |

## minReplicas {#minreplicas .section}

The minimum number of replicas for HPA scaling while the workload is active. The minimum accepted value is `1`. To scale below one replica, use `idleReplicaCount`.

When `idleReplicaCount` is set and a trigger becomes active, KEDA scales the workload from `idleReplicaCount` directly to `minReplicas` in a single step. For example, with `idleReplicaCount: 0` and `minReplicas: 4`, activity causes the workload to scale from 0 to 4 replicas. The HPA then scales the workload between 4 replicas and `maxReplicas`.

To avoid cold-start latency, do not set `idleReplicaCount`. The workload then maintains at least `minReplicas` replicas. The cold-start time for an LLM includes pod scheduling, image pull, and model download and loading, and can take several minutes for large models.

## maxReplicas {#maxreplicas .section}

The maximum number of replicas for HPA scaling. This parameter is required. Set the value to the number of replicas that the available GPU capacity can schedule. Replicas that exceed the available capacity remain in the `Pending` state.

## idleReplicaCount {#idlereplicacount .section}

The number of replicas while no trigger is active. When this parameter is not set, the workload does not scale below `minReplicas`.

The value of `idleReplicaCount` must be less than `minReplicas`. Set the value to `0`. Because of the way that KEDA coordinates with the HPA, `0` is the only value that KEDA supports reliably.

## cooldownPeriod {#cooldownperiod .section}

The period that KEDA waits after the last active trigger before it scales the workload to `idleReplicaCount`. This parameter applies only to the transition to the idle replica count. Scale-down between `maxReplicas` and `minReplicas` is controlled by the HPA `scaleDown` behavior. A value of `0` causes an immediate scale-down.

For LLM workloads, set a value between 300 and 600 seconds to prevent repeated scaling to and from zero between bursts of traffic. Batch workloads with intervals between batches benefit from values at the upper end of this range.

## pollingInterval {#pollinginterval .section}

The interval, in seconds, at which KEDA evaluates triggers. This value determines how quickly KEDA detects activity while the workload is at zero replicas. Between `minReplicas` and `maxReplicas`, the HPA also reads metrics from the metrics API server at its own synchronization interval, which is 15 seconds by default.

A value between 15 and 30 seconds balances activation latency against the query load on Prometheus.

## initialCooldownPeriod {#initialcooldownperiod .section}

The period after the `ScaledObject` resource is created during which KEDA does not evaluate triggers. Set the value to at least the model load time, so that KEDA does not make scaling decisions based on metrics that are unavailable or inaccurate before the model server is ready.

## fallback {#fallback .section}

The `fallback.replicas` parameter specifies the number of replicas that KEDA maintains after `fallback.failureThreshold` consecutive failed trigger evaluations, for example, when Prometheus is unavailable. With `pollingInterval: 30` and `failureThreshold: 3`, fallback takes effect after approximately 90 seconds of failures.

Fallback applies only to triggers with the `AverageValue` metric type, which is the default for Prometheus triggers.

The `fallback.behavior` parameter determines the replica count that KEDA maintains during fallback:

-   `static` \(default\): The value of `fallback.replicas`.
-   `currentReplicas`: The replica count at the time that the failures began.
-   `currentReplicasIfHigher`: The current replica count or `fallback.replicas`, whichever is higher. This value is recommended for LLM workloads, because it prevents a metrics outage from reducing the capacity of an active service.
-   `currentReplicasIfLower`: The current replica count or `fallback.replicas`, whichever is lower.

The `fallback.behavior` parameter requires a Custom Metrics Autoscaler Operator version that is based on a KEDA release that supports this field.

Set `fallback.replicas` to a value that can serve the expected traffic. A value of `1` keeps the service available but might not provide sufficient capacity. If fallback occurs frequently, investigate the availability of the metric source.

## Trigger metadata: activationThreshold {#trigger-metadata-activationthreshold .section}

The `activationThreshold` parameter is part of the `metadata` field of a trigger, not a field of `spec.scaling.keda`. It controls activation, which is scaling from `idleReplicaCount` to `minReplicas`. The `threshold` parameter controls scaling between `minReplicas` and `maxReplicas`.

-   The default value is `0`.
-   KEDA activates the workload when the metric value is greater than `activationThreshold`. The comparison is strict: with a value of `"0"`, any metric value greater than zero activates the workload.
-   The activation threshold takes precedence over the scaling threshold. If the metric value does not exceed `activationThreshold`, the workload remains at the idle replica count, even if the `threshold` value alone would result in additional replicas.

Cron triggers do not use `activationThreshold`. A cron trigger is active for the duration of its schedule window.

## Related settings {#related-settings .section}

**Stabilization windows**
:   Configured in `spec.scaling.keda.advanced.horizontalPodAutoscalerConfig.behavior.{scaleUp,scaleDown}.stabilizationWindowSeconds`. Stabilization windows affect scaling between `minReplicas` and `maxReplicas`. They do not affect scaling up from zero or the transition to the idle replica count.

**Scaling policies**
:   Configured in `...behavior.scaleUp.policies` and `...behavior.scaleDown.policies`. Scaling policies limit the rate of change, as a percentage of replicas or a number of pods per period. They do not affect activation.

**Trigger-specific metadata**
:   Each trigger type defines its own metadata fields. For example, Prometheus triggers use `serverAddress`, `query`, `threshold`, `activationThreshold`, `namespace`, and `authModes`. For more information, see the KEDA scaler documentation.
