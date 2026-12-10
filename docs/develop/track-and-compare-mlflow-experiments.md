---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Track and compare MLflow experiments {#track-and-compare-mlflow-experiments}

When you train or tune models, you need to understand what combination of parameters, data, and code produces the best results. You can use the embedded MLflow experiment tracking page in the OpenShift AI dashboard to view, compare, and analyze your experiment runs without leaving the dashboard.

The experiment tracking page is displayed under **Develop &amp; train &gt; Experiments \(MLflow\)** after you enable the MLflow Operator component in the `DataScienceCluster` resource and create an `MLflow` custom resource. The page displays the same experiment and run data as the standalone MLflow UI, integrated directly into the dashboard with native light and dark mode support.

Experiments organize your runs into logical groups. Each run captures the parameters, metrics, and artifacts from a single training or evaluation execution. You can log runs to MLflow from a workbench by using the MLflow SDK, which is pre-installed in the Data Science workbench image.

From the experiment tracking page, you can perform the following tasks:

Browse experiments and runs
:   View all experiments in your project and drill into individual experiments to see their associated runs. Each run displays its logged parameters, metrics, and system-level resource usage.

Compare runs
:   Select multiple runs from one or more experiments and compare them side by side. The comparison view provides visualizations such as parallel coordinates plots, scatter plots, box plots, and contour plots with configurable axes. You can toggle **Show differences only** to focus on the parameters and metrics that vary across runs.

Create experiments
:   Create new experiments to organize runs for a specific model, data set, or tuning strategy. Experiment names must be unique within the project.

    Within an experiment, a workflow type toggle controls which tabs are visible. Select **GenAI** to see Overview, Traces, and Sessions tabs, or select **Model training** to see Runs, Models, and Traces tabs.

!!! note
    You can log metrics and create runs through the MLflow SDK in a workbench, or automatically through pipeline runs when you enable MLflow integration for your pipeline server. The dashboard provides a read-only and comparison view of the run data.

## Additional resources

-   [Install and configure MLflow](install-and-configure-mlflow.md)
-   [Track pipeline runs automatically with MLflow](tracking-pipeline-experiments-with-mlflow.md)
