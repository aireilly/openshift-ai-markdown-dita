---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View MLflow experiments for pipeline runs {#viewing-mlflow-experiments-for-pipeline-runs}

After MLflow integration is enabled, you can view MLflow experiment data for your pipeline runs from the OpenShift AI dashboard and navigate between the run and experiment views.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   An administrator has enabled MLflow integration for the pipeline server in your project. For more information, see [Enable MLflow integration for pipeline runs](#enabling-mlflow-for-pipeline-runs_%7Bcontext%7D).
-   You have created and run at least one pipeline.

## Procedure

1.  When creating a pipeline run, configure experiment tracking for the run in the **MLflow integration** section:

    1.  Verify that the **Enable MLflow experiment tracking** checkbox is selected.

        This checkbox is selected by default when MLflow integration is enabled for the pipeline server. Clear this checkbox to disable MLflow tracking for this specific run.

    2.  Select **Choose existing MLflow experiment** and select an experiment from the **MLflow experiment** list, or select **Create new MLflow experiment** and enter a name for the new experiment.

        If you do not specify an experiment, the run is tracked under the MLflow "Default" experiment.

    3.  Optional: If an administrator has enabled the **Allow pipeline tasks to log directly to MLflow** option, review the MLflow code snippets in the create run form that show how to use the MLflow Python SDK within pipeline tasks.

2.  After the pipeline run completes, click **Develop &amp; train** → **Pipelines** → **Runs**.

3.  Select the project that contains the pipeline runs from the **Project** list.

    The pipeline runs table displays an **MLflow experiment** column that shows the MLflow experiment associated with each run.

4.  To view the MLflow experiment details for a pipeline run, click the experiment name in the **MLflow experiment** column.

    The MLflow experiments page opens, showing the parent MLflow run that corresponds to the pipeline run.

5.  To view individual task results, expand the parent run to see nested runs.

    Each nested run corresponds to a task in the pipeline and contains the parameters and metrics that the task logged.

6.  Optional: To compare pipeline runs in MLflow, select the runs that have MLflow tracking enabled in the pipeline runs table and click **Compare runs**.

    If all selected runs have MLflow tracking, the MLflow compare runs view opens. If any selected run does not have MLflow tracking, the standard pipeline compare runs view opens instead.

    For more information about comparing runs, see [Compare MLflow runs](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_mlflow/track-and-compare-mlflow-experiments_mlflow#comparing-mlflow-runs_mlflow).

    !!! note
        When you compare runs in the MLflow experiments page, the comparison view displays metrics and parameters from the parent runs. Metrics logged within nested runs might not appear in the top-level comparison view. To view nested run metrics, navigate to the individual nested run details.


## Verification

-   Verify that the pipeline runs table displays the **MLflow experiment** column with experiment names for completed runs.
-   Click an experiment name and verify that you are redirected to the MLflow experiments page showing the parent run and its nested task runs.
