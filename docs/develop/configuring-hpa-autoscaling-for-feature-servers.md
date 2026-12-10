---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure a horizontal pod autoscaler for feature servers {#configuring-hpa-autoscaling-for-feature-servers}

For workloads with variable traffic patterns, configure the Operator to create and manage a horizontal pod autoscaler \(HPA\).

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have created a Feature Store instance.
-   You have configured database-backed persistence for all enabled services: online store, offline store, and registry. Do not use file-based persistence, such as SQLite, DuckDB, or `registry.db`, with multiple replicas. These backends do not support concurrent access from multiple pods.

## About this task

!!! note
    Manually patching deployments or creating external HPAs bypasses the Operator’s reconciliation loop and causes configuration drift.

## Procedure

1.  Configure the HPA by setting the `services.scaling.autoscaling` parameter in the FeatureStore custom resource:

    ```yaml
      apiVersion: feast.dev/v1
      kind: FeatureStore
      metadata:
        name: autoscaled-feature-store
        labels:
          feature-store-ui: enabled
      spec:
        feastProject: my_project
        services:
          scaling:
            autoscaling:
              minReplicas: 2
              maxReplicas: 10
              metrics:
              - type: Resource
                resource:
                  name: cpu
                  target:
                    type: Utilization
                    averageUtilization: 70
          podDisruptionBudgets:
            maxUnavailable: 1
          onlineStore:
            persistence:
              store:
                type: postgres
                secretRef:
                  name: feature-store-data-stores
            server:
              resources:
                requests:
                  cpu: 200m
                  memory: 256Mi
                limits:
                  cpu: "1"
                  memory: 1Gi
          registry:
            local:
              persistence:
                store:
                  type: sql
                  secretRef:
                    name: feature-store-data-stores
    ```

    where:

    `minReplicas`
    :   Specifies the minimum number of replicas.

    `maxReplicas`
    :   Specifies the maximum number of replicas.

    `metrics`
    :   Specifies the metrics to use for autoscaling. If you do not specify custom metrics, the Operator defaults to 80% CPU utilization.

    `podDisruptionBudgets`
    :   Specifies the maximum number of pods that can be unavailable during disruptions.

        The following configuration details apply:

    Mutual exclusivity
    :   Autoscaling is mutually exclusive with `spec.replicas > 1`.

    Resource ownership
    :   The Operator creates the HPA as an owned resource and automatically removes it if you remove the autoscaling configuration or delete the FeatureStore custom resource \(CR\).

    Default metrics
    :   If you do not specify custom metrics, the Operator defaults to 80% CPU utilization.

    Resilience
    :   To improve resilience, the Operator automatically injects soft pod anti-affinity \(node-level\) and topology spread \(zone-level\) constraints.


## Verification

-   Verify that the Operator created the HorizontalPodAutoscaler resource:

    ```terminal
    $ oc get hpa
    ```


<table>
<tbody>
<tr><td><p>NAME</p></td><td><p>REFERENCE</p></td><td><p>TARGETS</p></td><td><p>MINPODS</p></td><td><p>MAXPODS</p></td><td><p>REPLICAS</p></td><td><p>AGE</p></td></tr>
<tr><td><p>feast-autoscaled-feature-store</p></td><td><p>Deployment/feast-autoscaled-feature-store</p></td><td><p>cpu: 1%/70%</p></td><td><p>2</p></td><td><p>10</p></td><td><p>2</p></td><td><p>8m37s</p></td></tr>
</tbody>
</table>

After deploying a Feature Store instance with autoscaling enabled, running `oc get hpa` displays a `HorizontalPodAutoscaler` named feast-&lt;featurestore-name&gt; with the configured `MINPODS/MAXPODS` bounds and current replica count. The `TARGETS` column initially displays cpu: &lt;unknown&gt;/70% for a minute while the metrics server begins scraping. Then, it resolves to a live utilization value such as `cpu: 1%/70%`.
