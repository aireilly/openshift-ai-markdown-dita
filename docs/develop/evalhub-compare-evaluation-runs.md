---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Compare evaluation runs in the OpenShift AI dashboard {#evalhub-compare-evaluation-runs}

Compare two or more completed evaluation runs side by side to identify metric differences across runs. The comparison opens the embedded MLflow comparison view, which displays parameters and metrics for each selected run.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have at least two completed evaluation runs.

**What you can compare**

You can compare any completed evaluation runs, including the following:

-   Runs that evaluated different versions of the same model
-   Runs that used different benchmarks or benchmark suites
-   Runs that evaluated different types of AI artifacts, such as a model and a RAG pipeline
-   Runs that used different inference parameters or evaluation configurations

The only requirement is that each run has a **Completed** status.

**Comparison view capabilities**

The MLflow comparison view provides the following capabilities:

-   Side-by-side display of parameters and metrics for all selected runs
-   Filtering to show only parameters or metrics that differ between runs
-   A shareable URL that you can send to team members for review

!!! note
    The comparison view displays metrics and parameters as generic key-value pairs from MLflow. EvalHub-specific presentation, such as score direction indicators, pass or fail thresholds, and benchmark grouping within evaluation suites, is not available in the comparison view.

## Procedure

1.  In the OpenShift AI dashboard, click **Develop &amp; train** → **Evaluations**.

2.  Optional: From the **Project** dropdown menu, select the project namespace to filter the evaluations list.

3.  In the evaluations list, select the checkbox next to each completed evaluation run that you want to compare.

    You can select two or more runs. The runs do not need to use the same benchmark.

4.  Click **Compare**.

    -   If you selected runs with benchmarks, the MLflow comparison view opens and displays the parameters and metrics for the selected runs in a side-by-side layout.
    -   If you selected runs with benchmark suites, the additional **Choose Benchmarks** step opens that lists the individual benchmarks that are included in the suites. Select the benchmarks that you want to include in the comparison and click **Compare** again.

        You can select all benchmarks or a subset. By selecting specific benchmarks you can compare performance on targeted capabilities, such as reasoning or safety, without including unrelated benchmark results.

5.  Review the comparison results:

    -   In the **Visualizations** section, use the available plot types, such as parallel coordinates or contour plots, to visually compare how parameter combinations affect evaluation metrics across the selected runs.
    -   In the **Run details** section, you can expand each run to view its configuration, status, and metadata.
    -   In the **Parameters** section, you can compare the configuration values for each run side by side, such as the model endpoint, inference parameters, and benchmark settings.
    -   In the **Metrics** section, you can compare the evaluation scores for each run to identify which metrics improved or regressed.

## Verification

-   Verify that the MLflow comparison view displays parameter and metric data for all selected runs in the aligned columns.

## Additional resources

-   [Submit an evaluation job using the OpenShift AI dashboard](evalhub-submit-evaluation-job-dashboard.md)
