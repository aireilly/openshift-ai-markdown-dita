---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View performance metrics for a deployed model {#viewing-performance-metrics-for-deployed-model}

You can monitor the following metrics for a specific model that is deployed on the model serving platform:

## Prerequisites

-   You have installed Red Hat OpenShift AI.
-   A cluster admin has enabled user workload monitoring \(UWM\) for user-defined projects on your OpenShift cluster. For more information, see [Enabling monitoring for user-defined projects](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/monitoring/configuring-user-workload-monitoring#enabling-monitoring-for-user-defined-projects-uwm_preparing-to-configure-the-monitoring-stack-uwm) and [Configure monitoring for the model serving platform](../observe/configuring-monitoring-for-the-model-serving-platform.md).
-   You have logged in to Red Hat OpenShift AI.
-   The following dashboard configuration options are set to the default values as shown:

    ```
    disablePerformanceMetrics:false
    disableKServeMetrics:false
    ```

    For more information about setting dashboard configuration options, see [Customize the dashboard configuration](../configure/customizing-the-dashboard.md).

-   You have deployed a model on the model serving platform by using a preinstalled runtime.

    !!! note
        Metrics are only supported for models deployed by using a preinstalled model-serving runtime or a custom runtime that is duplicated from a preinstalled runtime.


## About this task

-   **Number of requests** - The number of requests that have failed or succeeded for a specific model.
-   **Average response time \(ms\)** - The average time it takes a specific model to respond to requests.
-   **CPU utilization \(%\)** - The percentage of the CPU limit per model replica that is currently utilized by a specific model.
-   **Memory utilization \(%\)** - The percentage of the memory limit per model replica that is utilized by a specific model.

You can specify a time range and a refresh interval for these metrics to help you determine, for example, when the peak usage hours are and how the model is performing at a specified time.

## Procedure

1.  From the OpenShift AI dashboard navigation menu, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that contains the data science models that you want to monitor.

3.  In the project details page, click the **Deployments** tab.

4.  Select the model that you are interested in.

5.  On the **Endpoint performance** tab, set the following options:

    -   **Time range** - Specifies how long to track the metrics. You can select one of these values: 1 hour, 24 hours, 7 days, and 30 days.
    -   **Refresh interval** - Specifies how frequently the graphs on the metrics page are refreshed \(to show the latest data\). You can select one of these values: 15 seconds, 30 seconds, 1 minute, 5 minutes, 15 minutes, 30 minutes, 1 hour, 2 hours, and 1 day.
6.  Scroll down to view data graphs for number of requests, average response time, CPU utilization, and memory utilization.


## Verification

The **Endpoint performance** tab shows graphs of metrics for the model.
