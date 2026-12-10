---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Customize feature server high availability {#customizing-feature-server-high-availability}

You can customize the high-availability behavior of feature servers by configuring pod anti-affinity rules, topology spread constraints, and pod disruption budgets.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have created a Feature Store instance.
-   You have configured scaling by setting `replicas > 1` or enabling autoscaling.

## Procedure

1.  Customize pod anti-affinity by providing your own affinity configuration in the `FeatureStore` custom resource \(CR\):

    The Operator automatically injects a soft pod anti-affinity rule to spread pods across different nodes. To override this behavior, set the value to `requiredDuringSchedulingIgnoredDuringExecution` for strict anti-affinity:

    ```yaml
    affinity:
      podAntiAffinity:
        preferredDuringSchedulingIgnoredDuringExecution:
        - weight: 100
          podAffinityTerm:
            topologyKey: kubernetes.io/hostname
            labelSelector:
              matchLabels:
                feast.dev/name: my-feature-store
    ```

2.  Customize topology spread constraints to control how pods are distributed across availability zones:

    When you configure autoscaling or set `replicas > 1`, the Operator automatically injects a soft zone-spread constraint. This constraint distributes pods across availability zones whenever possible. To override this behavior, provide explicit constraints such as strict `DoNotSchedule`:

    ```yaml
    topologySpreadConstraints:
    - maxSkew: 1
      topologyKey: topology.kubernetes.io/zone
      whenUnsatisfiable: ScheduleAnyway
      labelSelector:
        matchLabels:
          feast.dev/name: my-feature-store
    ```

    To disable this constraint entirely, set `topologySpreadConstraints: []`.

3.  Configure a pod disruption budget \(PDB\) to protect pods during voluntary disruptions, such as node drains and cluster upgrades:

    Set exactly one of the `minAvailable` or `maxUnavailable` parameters. The Operator uses Common Expression Language \(CEL\) validation to enforce this requirement.

    ```yaml
    spec:
      replicas: 3
      services:
        podDisruptionBudgets:
          maxUnavailable: 1
        onlineStore:
    ```

    The Operator creates the PDB only when you enable scaling and automatically removes it when you disable scaling.


## Additional resources

-   [Kubernetes Pod Disruptions](https://kubernetes.io/docs/concepts/workloads/pods/disruptions/)
