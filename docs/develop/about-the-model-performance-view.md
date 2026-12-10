---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model performance view {#about-the-model-performance-view}

The **Model performance view** displays only validated models in the model catalog. You can filter models based on advanced workload, hardware, and infrastructure constraints. Pareto-optimal filtering determines the recommended hardware configurations, output token throughput, and latency metrics by providing non-dominated options across all performance dimensions.

When you select a validated model card in the catalog, the active performance filter constraints transfer to the **Performance insights** tab on the model details page. You can immediately compare compression variants and hardware options against the specified constraints in the catalog. This streamlines the process of moving from initial discovery to selecting the optimal model and hardware combination for a specific production workload.

Modifying the performance filter settings changes all the displayed model cards and their content to align with the applied constraints. Disabling and enabling the **Model performance view** resets the performance filter to the default settings.

When you enable the **Model performance view**, models appear in Pareto-optimal ranking order, which prioritizes non-dominated options across all performance dimensions. The model cards display only validated models and show performance data with labels. In addition, the time to first token, inter-token, and end-to-end latency metrics change according to the workload and performance constraint filters you select.

The **Model performance view** enables two categories of filters:

Workload and latency filters
:   These filters govern which benchmark performance data is displayed for each model and hardware configuration. The available filters are **Workload type**, **Latency**, **Max RPS** \(maximum requests per second\), and **Hardware**.

Infrastructure constraint filter
:   This filter screens models based on startup latency, narrowing the catalog to models that meet your cold start time requirement before you examine individual model details. The available toolbar filter is **Cold start load time**.

## Additional resources

-   [Operational model metrics in the model catalog](about-model-catalog-operational-metrics.md)
