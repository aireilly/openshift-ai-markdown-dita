---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View NVIDIA NIM metrics for a NIM model {#viewing-nvidia-nim-metrics-for-a-nim-model}

In OpenShift AI, you can observe the following NVIDIA NIM metrics for a NIM model deployed on the NVIDIA NIM model serving platform:

## Prerequisites

-   You have enabled the NVIDIA NIM model serving platform.
-   You have deployed a NIM model on the NVIDIA NIM model serving platform.
-   A cluster administrator has enabled metrics collection and graph generation for your deployment.
-   The `disableKServeMetrics` OpenShift AI dashboard configuration option is set to its default value of `false`:

    ```
    disableKServeMetrics: false
    ```

    For more information about setting dashboard configuration options, see [Customize the dashboard configuration](../configure/customizing-the-dashboard.md).


## About this task

-   **GPU cache usage over time \(ms\)**
-   **Current running, waiting, and max requests count**
-   **Tokens count**
-   **Time to first token**
-   **Time per output token**
-   **Request outcomes**

You can specify a time range and a refresh interval for these metrics to help you determine, for example, the peak usage hours and model performance at a specified time.

## Procedure

1.  From the OpenShift AI dashboard navigation menu, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that contains the NIM model that you want to monitor.

3.  In the project details page, click the **Deployments** tab.

4.  Click the NIM model that you want to observe.

5.  On the **NIM Metrics** tab, set the following options:

    -   **Time range** - Specifies how long to track the metrics. You can select one of these values: 1 hour, 24 hours, 7 days, and 30 days.
    -   **Refresh interval** - Specifies how frequently the graphs on the metrics page are refreshed \(to show the latest data\). You can select one of these values: 15 seconds, 30 seconds, 1 minute, 5 minutes, 15 minutes, 30 minutes, 1 hour, 2 hours, and 1 day.
6.  Scroll down to view data graphs for NIM metrics.


## Verification

The **NIM Metrics** tab shows graphs of NIM metrics for the deployed NIM model.

## Additional resources

-   [NVIDIA NIM observability](https://docs.nvidia.com/nim/large-language-models/latest/observability.html)
