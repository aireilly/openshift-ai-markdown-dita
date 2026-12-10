---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Scaling feature availability matrix {#llmd-ways-to-perform-autoscaling}

The following matrix compares the features of static allocation and KEDA autoscaling for `LLMInferenceService` workloads.

| Feature | Static allocation | KEDA autoscaling |
|---|---|---|
| Automatic scaling based on demand | Not supported | Supported |
| Automatic scale-to-zero during idle periods | Not supported. You can set `replicas` to `0` manually. | Supported \(`idleReplicaCount: 0`\) |
| Automatic scale-from-zero | Not supported | Supported when a trigger reports activity while no model server pods are running |
| Independent prefill and decode sizing | Supported \(`spec.replicas`, `spec.prefill.replicas`\) | Supported \(`spec.scaling`, `spec.prefill.scaling`\) |
| GPU release during idle periods | Only when you reduce `replicas` manually | Automatic on scale-down and scale-to-zero |
| Trigger types | Not applicable | Prometheus, cron, and other KEDA scalers |
| Stabilization windows | Not applicable | Supported \(`advanced.horizontalPodAutoscalerConfig.behavior`\) |
| `TriggerAuthentication` | Not applicable | Created automatically when autoscaling with a Prometheus trigger is configured. No manual setup is required. |
| Custom Metrics Autoscaler Operator \(KEDA\) | Not required | Required |

## Scale-to-zero and scale-from-zero {#scale-to-zero-and-scale-from-zero .section}

Scale-to-zero requires `idleReplicaCount: 0` and a `minReplicas` value of at least `1`. The `minReplicas` field does not accept `0`.

To scale up from zero, at least one trigger must report activity while no model server pods are running. Metrics that are emitted by model server pods are unavailable at zero replicas and cannot initiate a scale-up. Use one of the following trigger sources instead:

-   A Prometheus query on metrics from a component that continues to run at zero replicas, such as the EPP flow control queue
-   A cron trigger for scheduled activation

## TriggerAuthentication {#triggerauthentication .section}

A Prometheus trigger that queries the OpenShift monitoring stack through Thanos Querier must authenticate with a bearer token. When you configure KEDA autoscaling with a Prometheus trigger in an `LLMInferenceService` resource, OpenShift AI automatically creates a `TriggerAuthentication` resource named `inference-prometheus-auth` in the same namespace. No manual setup is required. The trigger references this resource through the `authenticationRef` field. Static allocation does not require authentication.

## KEDA prerequisite {#keda-prerequisite .section}

A cluster administrator must install the Custom Metrics Autoscaler Operator and create a `KedaController` resource before KEDA autoscaling can be configured. Static allocation does not require either.

## Disaggregated scaling {#disaggregated-scaling .section}

Both approaches support disaggregated prefill/decode deployments. The approach is selected separately for each workload:

-   With static allocation, `spec.replicas` sets the number of decode replicas and `spec.prefill.replicas` sets the number of prefill replicas.
-   With KEDA autoscaling, `spec.scaling` and `spec.prefill.scaling` each produce a separate `ScaledObject` resource, named `<name>-kserve-keda` and `<name>-kserve-prefill-keda`, with independent triggers.

If both workloads use autoscaling, both workloads must use `scaling.keda`.

## Stabilization windows {#stabilization-windows .section}

With KEDA autoscaling, stabilization windows are configured through the HPA behavior settings. A stabilization window prevents rapid fluctuations in the replica count by causing the HPA to use the most conservative recommendation within the window. Stabilization windows apply to scaling between `minReplicas` and `maxReplicas`. They do not apply to scaling up from zero or to scale-to-zero, which are controlled by `pollingInterval` and `cooldownPeriod`.

The following values are initial values for tuning and have not been validated. Adjust them for your model, hardware, and traffic pattern.

| Workload pattern | Scale-up window | Scale-down window |
|---|---|---|
| Bursty | 30 s | 300 s |
| Latency-sensitive | 15 s | 180 s |
| Throughput-oriented | 60 s | 600 s |
| Steady-state | 45 s | 450 s |

## GPU cost optimization {#gpu-cost-optimization .section}

GPU resources are released only when the replica count is reduced:

-   **KEDA autoscaling** releases GPU resources automatically when it scales down under reduced load and when it scales to zero with `idleReplicaCount: 0`.
-   **Static allocation** retains GPU resources for every configured replica until you reduce `replicas`. Setting `replicas` to `0` releases all GPU resources, but the workload does not scale up again until you increase the value.
