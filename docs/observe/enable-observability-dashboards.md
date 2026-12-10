---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable the observability dashboards {#enable-observability-dashboards}

Enable the observability dashboards to monitor cluster health and model deployment performance from the OpenShift AI console. After the monitoring metrics stack is enabled, the dashboards are available automatically.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed Red Hat OpenShift AI.
-   You have installed the **Cluster Observability Operator**.
-   You have enabled the observability stack in the `DataScienceClusterInitialization` \(DSCI\) custom resource with at least the `metrics` section configured. The `alerting` and `traces` sections are not required for the observability dashboards. For more information, see [Enabling the observability stack](enabling-the-observability-stack.md).

## Procedure

1.  Log in to the OpenShift AI dashboard as a user with cluster administrator privileges.

2.  In the left navigation menu, click **Observe &amp; monitor** → **Dashboard**.

    The observability dashboard page displays the **Cluster** and **Models** tabs.


## Verification

-   The **Cluster** tab displays overview metrics, cluster resource utilization charts, and project resource usage charts.
-   The **Models** tab displays the model deployments table and performance metrics charts.

## Additional resources

-   [Cluster dashboard metrics](cluster-dashboard-metrics.md)
-   [Models dashboard metrics](models-dashboard-metrics.md)
