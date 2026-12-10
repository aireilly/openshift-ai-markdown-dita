---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Scaling approaches for LLM inference {#llmd-autoscaling-approaches}

Red Hat OpenShift AI supports two scaling approaches for `LLMInferenceService` workloads: static allocation and KEDA autoscaling.

## Overview {#overview .section}

Static allocation is a fixed-capacity configuration and does not use an autoscaler. KEDA autoscaling is the only approach that adjusts capacity in response to demand.

The scaling approach is configured separately for each workload. A standard deployment has one workload. A disaggregated prefill/decode deployment has two workloads: the decode workload, which is configured at the top level of `spec`, and the prefill workload, which is configured under `spec.prefill`. Each workload uses one of the following mutually exclusive fields:

| Approach | Workload field | Resources created by the controller |
|---|---|---|
| Static allocation | `replicas` | No additional resources beyond the workload \(Deployment or LeaderWorkerSet\) |
| KEDA autoscaling | `scaling` \(with `scaling.keda`\) | A KEDA `ScaledObject`, which creates a Horizontal Pod Autoscaler \(HPA\) |

The `replicas` and `scaling` fields are mutually exclusive on the same workload. The API server rejects an `LLMInferenceService` resource that sets both fields. If neither field is set, the workload runs one replica.

## Static allocation {#static-allocation .section}

With static allocation, the workload maintains the number of replicas specified in the `replicas` field regardless of demand. To change capacity, update the value of the field.

Static allocation provides the following benefits:

-   **Predictable capacity**: No scaling events occur, and resource allocation changes only when you change the configuration.
-   **Simplified operations**: No autoscaling components require installation, monitoring, or troubleshooting.
-   **Reserved resources**: GPU resources for every configured replica remain allocated to the workload.

In a disaggregated deployment, `spec.replicas` sets the number of decode replicas and `spec.prefill.replicas` sets the number of prefill replicas, so that you can size each phase independently.

Use static allocation when traffic is predictable, when you plan capacity in advance, or when the operational overhead of autoscaling is not justified.

## KEDA autoscaling {#keda-autoscaling .section}

KEDA autoscaling uses Kubernetes Event-Driven Autoscaling \(KEDA\), which is provided on OpenShift by the Custom Metrics Autoscaler Operator. You define triggers in `spec.scaling.keda.triggers`. The KServe controller creates a KEDA `ScaledObject` resource from this configuration, and KEDA creates and manages an HPA that scales the workload between `spec.scaling.minReplicas` and `spec.scaling.maxReplicas`.

KEDA supports many trigger types. The following trigger types are the most relevant for LLM inference:

-   **Prometheus**: Queries metrics from the OpenShift monitoring stack \(Thanos Querier\) or from another Prometheus endpoint, for example, the Endpoint Picker \(EPP\) queue depth.
-   **Cron**: Scales the workload on a schedule, for example, to match business-hours traffic.
-   **Other scalers**: Message queues, databases, cloud provider services, and external scalers.

Each trigger defines its own threshold and metadata. For Prometheus triggers, OpenShift AI automatically creates the `TriggerAuthentication` resource that provides the credentials for querying OpenShift monitoring. When multiple triggers are configured, the HPA uses the highest replica count calculated across all triggers.

To enable scale-to-zero, set `spec.scaling.keda.idleReplicaCount` to `0`. While all triggers are inactive, KEDA keeps the workload at zero replicas. When a trigger becomes active, KEDA scales the workload directly to `minReplicas`, and the HPA manages scaling from that point.

Use KEDA autoscaling when demand varies, when scaling must respond to custom signals such as queue depth or a schedule, or when GPU resources must be released during idle periods.

## Choosing a scaling approach {#choosing-a-scaling-approach .section}

**Use KEDA autoscaling when:**

-   Traffic varies and capacity must follow demand automatically.
-   Scaling must respond to Prometheus metrics such as EPP queue depth, to a schedule, or to external signals.
-   The workload must scale to zero during idle periods to release GPU resources.
-   You require control over thresholds, polling, cooldown, and HPA stabilization behavior.
-   KEDA is installed on the cluster, or you can install it.

**Use static allocation when:**

-   Traffic is predictable and varies little.
-   You prefer planned capacity to reactive scaling.
-   The workload requires fixed, guaranteed GPU capacity without scaling events.
-   You do not want to install or operate KEDA.
