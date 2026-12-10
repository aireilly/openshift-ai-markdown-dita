---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View performance data for validated models {#viewing-performance-data-for-validated-models}

You can use the **Model performance view** to display only validated models and filter by workload, hardware, and infrastructure constraints such as cold start load time, minimum vRAM, and container size.

## Prerequisites

-   You are logged in to the Red Hat OpenShift AI dashboard.

## Procedure

1.  In the OpenShift AI dashboard, click **AI hub** → **Models** → **Catalog**.

2.  Click the **Model performance view** toggle in the left filter pane of the catalog.

    This enables the performance filters and infrastructure constraint filters, displays model benchmark data, excludes unvalidated models, and orders models by Pareto-optimal ranking.

3.  Optional: Review the default workload and latency filter settings and adjust them for your use case. The default settings are as follows:

    -   **Workload type**: Chatbot
    -   **Latency**: Time to first token for 90th percentile
    -   **Max RPS**: 1
    -   **Hardware**: none

        In addition to these workload filters, the **Model performance view** enables the **Cold start load time** toolbar filter, which screens models based on startup latency. The **Minimum vRAM** and **Container size** sliders in the left filter pane are available in both the baseline catalog view and the **Model performance view**.

4.  Optional: In the toolbar, click **Cold start load time** and use the slider to set your maximum acceptable cold start load time in seconds.

    The catalog does not display models whose cold start load time exceeds this value.

5.  Optional: In the left filter pane, use the **Minimum vRAM** slider to set the maximum GPU memory requirement you can support.

    Use the slider to set the maximum GiB value, and click **Apply filter**. The catalog does not display models whose minimum vRAM requirement exceeds this value.

6.  Optional: In the left filter pane, use the **Container size** slider to set the maximum container image size you can support.

    Use the slider to set the maximum GiB value, and click **Apply filter**. The catalog does not display models with a container image larger than this value.

7.  To apply the active performance filters to a specific model, click the model name on a model card. The performance filters transfer automatically to the **Performance insights** tab for the model.

8.  To transfer the filter changes made on the **Performance insights** tab back to the model catalog, click **Catalog** in the breadcrumb navigation.

    !!! note
        This transfer occurs only if you enable the **Model performance view** before accessing the model details. Returning to the model catalog by using the **Models** link in the left navigation panel deactivates the **Model performance view**.

9.  Optional: On the **Performance insights** tab for a model, click **Customize columns** to add or remove columns from the **Performance insights** table. The performance filters do not need to be active to customize columns.


## Verification

-   The model catalog displays only validated models, ordered by Pareto-optimal ranking across all performance dimensions.
-   Each model card displays hardware, replicas, and time to first token latency instead of the model description.
-   Models that do not meet your infrastructure constraint filter values are not displayed.
