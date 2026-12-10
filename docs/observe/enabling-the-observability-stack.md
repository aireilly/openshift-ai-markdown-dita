---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable the observability stack {#enabling-the-observability-stack}

The observability stack collects and correlates metrics, traces, and alerts for OpenShift AI so that you can monitor, troubleshoot, and optimize OpenShift AI components. A cluster administrator must explicitly enable this capability in the `DataScienceClusterInitialization` \(DSCI\) custom resource.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed Red Hat OpenShift AI.
-   You have installed the following Operators, which provide the components of the observability stack:
    -   **Cluster Observability Operator**: Deploys and manages Prometheus and Alertmanager for metrics and alerts.
    -   **Cert-manager** is required for the observability stack's mutual TLS \(mTLS\) configuration.
    -   **Tempo Operator**: Provides the Tempo backend for distributed tracing.
    -   **Red Hat build of OpenTelemetry**: Deploys the OpenTelemetry Collector for collecting and exporting telemetry data.

## About this task

Once enabled, you can perform the following actions:

-   Accelerate troubleshooting by viewing metrics, traces, and alerts for OpenShift AI components in one place.
-   Maintain platform stability by monitoring health and resource usage and receiving alerts for critical issues.
-   Integrate with existing tools by exporting telemetry to third-party observability solutions through the Red Hat build of OpenTelemetry.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Search for the **Red Hat OpenShift AI** Operator, and then click the Operator name to open the Operator details page.

4.  Click the **DSCInitialization** tab.

5.  Click the default instance name \(for example, **default-dsci**\) to open the instance details page.

6.  Click the **YAML** tab to show the instance specifications.

7.  In the `spec.monitoring` section, set the value of the `managementState` field to `Managed`, and configure metrics, alerting, and tracing settings as shown in the following example:

    **Example monitoring configuration**

    ```yaml
    # ...
    spec:
      monitoring:
        managementState: Managed                 # Required: Enables and manages the observability stack
        namespace: redhat-ods-monitoring    # Required: Namespace where monitoring components are deployed
        alerting: {}                              # Alertmanager configuration, uses default settings if empty
        metrics:                                  # Prometheus configuration for metrics collection
          replicas: 1                             # Optional: Number of Prometheus instances
          resources:                              # CPU and memory requests and limits for Prometheus pods
            cpulimit: 500m                        # Optional: Maximum CPU allocation in millicores
            cpurequest: 100m                      # Optional: Minimum CPU allocation in millicores
            memorylimit: 512Mi                    # Optional: Maximum memory allocation in mebibytes
            memoryrequest: 256Mi                  # Optional: Minimum memory allocation in mebibytes
          storage:                                # Storage configuration for metrics data
            size: 5Gi                             # Required: Storage size for Prometheus data
            retention: 90d                        # Required: Retention period for metrics data in days
          exporters: {}                           # External metrics exporters
        traces:                                   # Tempo backend for distributed tracing
          sampleRatio: '0.1'                      # Optional: Portion of traces to sample, expressed as a decimal
          storage:                                # Storage configuration for trace data
            backend: pv                           # Required: Storage backend for Tempo traces (pv, s3, or gcs)
            retention: 2160h                      # Optional: Retention period for trace data in hours
          exporters: {}                           # External traces exporters
    # ...
    ```

8.  Click **Save** to apply your changes.


## Verification

Verify that the observability stack components are running in the configured namespace:

1.  In the OpenShift web console, click **Workloads** → **Pods**.
2.  From the project list, select **redhat-ods-monitoring**.
3.  Confirm that there are running pods for your configuration. The following pods indicate that the observability stack is active:

    ```terminal
    alertmanager-data-science-monitoringstack-#      2/2   Running   0   1m
    data-science-collector-collector-#               1/1   Running   0   1m
    prometheus-data-science-monitoringstack-#        2/2   Running   0   1m
    tempo-data-science-tempomonolithic-#             1/1   Running   0   1m
    thanos-querier-data-science-thanos-querier-#     2/2   Running   0   1m
    ```


## Next steps

-   *Collecting metrics from user workloads*
