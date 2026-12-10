---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Compare MLflow runs {#comparing-mlflow-runs}

When you have several runs across one or more experiments, you can compare them side by side to identify which parameters and metrics differ. This helps you select the best-performing configuration.

## Prerequisites

-   The MLflow Operator component is enabled in the `DataScienceCluster` resource.
-   An `MLflow` custom resource has been created.
-   You have logged two or more runs to MLflow experiments from a workbench.

## Procedure

1.  From the OpenShift AI dashboard, select the project that contains the MLflow experiments from the **Project** list.

2.  Click **Develop &amp; train** → **Experiments \(MLflow\)**.

3.  Click an experiment name to view its runs.

4.  Select the checkbox next to each run that you want to compare.

5.  Click **Compare**.

    The comparison view displays the selected runs with their parameters and metrics in a tabular layout.

6.  Optional: To focus on values that vary between runs, select **Show differences only**.

7.  Optional: To visualize the comparison, select a chart type from the visualization panel.

    The following chart types are available:

    Parallel coordinates plot
    :   Displays all selected runs as lines across parallel axes, one for each metric or parameter. Use this view to identify patterns and tradeoffs across many dimensions at once.

    Scatter plot
    :   Plots two metrics or parameters against each other across the selected runs. Use the **X** axis and **Y** axis dropdowns to select the axes.

    Box plot
    :   Displays the distribution of a metric across the selected runs.

    Contour plot
    :   Displays the density of data points across two parameters or metrics as a contour map. Use the **X** axis, **Y** axis, and **Z** axis dropdowns to configure the axes.

8.  Optional: To compare runs across different experiments, return to the **Experiments** list.

    1.  Select runs from another experiment.

    2.  Add the selected runs to the comparison.


## Verification

-   The comparison view displays all selected runs with their parameters and metrics.
-   Chart visualizations reflect the selected axes and chart type.
