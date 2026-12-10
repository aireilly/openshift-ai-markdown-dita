---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Prefill-decode rolling update settings {#llmd-pd-rolling-update-settings}

The `rolloutStrategy` fields of an `LLMInferenceService` set how quickly the controller replaces decode and prefill pods during a rolling update.

## Fields {#fields .section}

The `spec.rolloutStrategy` field applies to the decode workload, and the `spec.prefill.rolloutStrategy` field applies to the prefill workload. Both fields apply to Deployments and LeaderWorkerSets that the controller creates.

**rolloutStrategy fields**

| Field | Description | Default |
|---|---|---|
| `maxUnavailable` | The maximum number of replicas that can be unavailable during a rolling update. The value is an integer, such as `1`, or a percentage of the replicas, such as `"50%"`. | `25%` for Deployments, `1` for LeaderWorkerSets |
| `maxSurge` | The maximum number of replicas that can be scheduled above the desired replica count during a rolling update. The value is an integer or a percentage of the replicas. | `25%` for Deployments, `0` for LeaderWorkerSets |

## Validation rules {#validation-rules .section}

The `LLMInferenceService` webhook rejects a resource that breaks one of the following rules:

-   Each value must be zero or positive.
-   `maxUnavailable` and `maxSurge` cannot both be zero, because no rolling update progress is possible.
-   A multi-node workload, which has a `worker` section, must set `maxSurge` when `maxUnavailable` is `0`.

## Spare capacity and stalled rollouts {#spare-capacity-and-stalled-rollouts .section}

A rollout replaces a pod in one of two ways: it takes an old pod down first, which `maxUnavailable` allows, or it adds a new pod alongside the old one, which `maxSurge` allows.

When `maxUnavailable` is `0`, only the second way is available, and every replacement needs a free accelerator for the surge pod. If the cluster has no spare capacity, the surge pod stays `Pending` and the rollout stops making progress. For a multi-node workload, the surge pod is a whole replica group, so the rollout needs a free group.

A role reaches `maxUnavailable: 0` either because you set it, or because a percentage rounded down to it. Percentages are scaled to whole pods, with `maxUnavailable` rounded down and `maxSurge` rounded up. For a role with 2 replicas, the Deployment defaults of 25% give `maxUnavailable: 0` and `maxSurge: 1`, so a small role depends on spare capacity even though you did not configure it to.

When the replica count is high enough for `maxUnavailable` to round to 1 or more, the rollout can always progress by replacing pods in place. Surge pods that cannot be scheduled then slow the rollout instead of stopping it.

Setting `maxSurge: 0` and `maxUnavailable: 1` needs no spare capacity, but each role runs with one pod fewer while a pod restarts and loads the model. With 2 replicas, that halves the capacity of the role.

The settings of the two roles are independent. The new revision receives traffic only after both roles have at least one ready pod, so a slow role delays the start of traffic to the new revision.

## Example {#example .section}

The following example keeps full capacity for both roles of a deployment with 2 prefill pods and 2 decode pods:

```yaml
spec:
  replicas: 2
  rolloutStrategy:
    maxUnavailable: 0
    maxSurge: 1
  prefill:
    replicas: 2
    rolloutStrategy:
      maxUnavailable: 0
      maxSurge: 1
```

Changes to `replicas` and `rolloutStrategy` do not create a new revision, so you can tune them without restarting the pods.
