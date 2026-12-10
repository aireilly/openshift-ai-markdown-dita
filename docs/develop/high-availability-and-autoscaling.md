---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Feature server high availability and autoscaling on Kubernetes {#feature-server-high-availability-autoscaling}

You can use horizontal scaling to handle production workloads and ensure high availability for real-time inference and batch scoring operations. You can also configure scaling to meet latency and availability service level agreements \(SLAs\) for mission-critical applications.

!!! important
    To scale horizontally, use database-backed persistence for all enabled services: online store, offline store, and registry. Do not use file-based persistence, such as SQLite, DuckDB, or `registry.db`, with multiple replicas. These backends do not support concurrent access from multiple pods.

## Single-replica limitations for the Feature Store Operator {#_single_replica_limitations_for_the_feature_store_operator .section}

The Feature Store Operator deploys a single replica by default. This configuration supports development environments, but it restricts production workloads in the following ways:

-   Single point of failure: Pod crashes cause downtime for all feature consumers.
-   Limited throughput: A single pod handles a finite number of concurrent requests.
-   No elasticity: Traffic spikes from model retraining or batch inference can overwhelm the server.
-   Update downtime: The default `Recreate` strategy stops the old pod before starting a new one.

## Scaling options for production workloads {#_scaling_options_for_production_workloads .section}

You can choose from two scaling configurations to meet different production requirements:

Static replicas
:   Use this configuration to set a fixed number of replicas. This configuration provides high availability and load distribution with a predictable resource footprint. The Operator automatically switches the deployment strategy to `RollingUpdate`, ensuring zero-downtime deployments.

Horizontal pod autoscaling \(HPA\)
:   Use this configuration for workloads with variable traffic patterns. Configure the Operator to create and manage a HPA using the `services.scaling.autoscaling` parameter.

## High availability features {#_high_availability_features .section}

When you enable scaling, the Operator activates two high-availability features to spread pods across failure domains and protect them during disruptions.

Pod anti-affinity
:   The Operator automatically injects a soft pod anti-affinity rule to spread pods across different nodes. This rule places each replica on a separate node if possible, but does not prevent scheduling if nodes are constrained.

Topology spread constraints
:   When you configure autoscaling or set more than one replica, the Operator adds a soft zone spread constraint to distribute pods across availability zones whenever possible.

## Additional resources

-   [Kubernetes Horizontal Pod Autoscaling](https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/)
