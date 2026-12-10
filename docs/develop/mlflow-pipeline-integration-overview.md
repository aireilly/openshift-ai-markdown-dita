---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# MLflow experiment tracking for pipeline runs {#mlflow-pipeline-integration-overview}

When MLflow integration is enabled for your pipeline server, OpenShift AI creates an MLflow parent run for each pipeline run and nested runs for each task. It requires no changes to your pipeline code.

## MLflow run mapping structure {#mlflow-runs-mapping-structure .section}

Each pipeline run creates the following structure in MLflow:

Parent MLflow run
:   OpenShift AI creates one parent MLflow run for each pipeline run. The parent run is tagged with the pipeline run URL for cross-referencing.

Nested MLflow runs
:   Each task in the pipeline creates a nested MLflow run under the parent. If a task runs in a parallel loop, each iteration creates its own nested run.

Through this hierarchy, you can view the overall pipeline result at the parent level and inspect individual task results through the nested runs.

For more complex pipeline structures, the MLflow run hierarchy reflects the pipeline topology:

Nested pipelines
:   When a parent pipeline calls a child pipeline as a task, the child pipeline is represented as a separate, intermediary MLflow run between the parent pipeline run and the child pipeline’s individual task runs.

Looped tasks
:   When a pipeline uses parallel loops, the loop creates a nested MLflow run under the parent, and each iteration of the loop creates its own nested run under the loop run.

## Automatically logged data {#logged-data .section}

The integration automatically logs the following data to MLflow for each task:

-   Input parameters
-   Scalar output metrics
-   Run status: completed or failed

Artifacts such as model files and datasets are not synchronized to MLflow. They remain in the object storage configured for your pipeline server.

## Default experiment behavior {#default-experiment-behavior .section}

When you create a pipeline run, you can optionally specify an MLflow experiment name. If you do not specify an experiment, the run is tracked under the MLflow "Default" experiment. If the specified experiment does not exist, OpenShift AI creates it automatically.

## Graceful degradation {#graceful-degradation .section}

If the MLflow server is unreachable when a pipeline run executes, the pipeline run still completes successfully. The MLflow tracking data is incomplete, but pipeline execution is not affected.

## Direct SDK access from pipeline tasks {#direct-sdk-access-from-pipeline-tasks .section}

When an administrator sets `injectUserEnvVars` to `true` in the `DataSciencePipelinesApplication` custom resource, or selects the **Allow pipeline tasks to log directly to MLflow** checkbox in the pipeline server advanced settings, OpenShift AI sets the following environment variables on each task container:

-   `MLFLOW_TRACKING_URI`: the MLflow server endpoint
-   `MLFLOW_RUN_ID`: the nested MLflow run ID for the current task
-   `MLFLOW_EXPERIMENT_ID`: the active MLflow experiment
-   `MLFLOW_WORKSPACE`: the MLflow workspace mapped to the project namespace

These variables allow your pipeline code to call the MLflow Python SDK directly, for example to log additional custom metrics with `mlflow.log_metric()`, without configuring the connection or managing run IDs. Authentication is pre-configured automatically.

!!! note
    The automatic logging performed by the platform and any direct SDK calls from your pipeline code both write to the same nested MLflow run.

## MLflow run view compared to the pipeline run view {#mlflow-run-view-compared-to-pipeline-run-view .section}

The MLflow experiments page provides capabilities beyond the standard pipeline run view:

-   Hierarchical navigation between parent and nested runs
-   Side-by-side comparison of metrics and parameters across runs
-   Interactive visualizations such as parallel coordinates plots, scatter plots, and contour plots

## Additional resources

-   [Compare MLflow runs](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_mlflow/track-and-compare-mlflow-experiments_mlflow#comparing-mlflow-runs_mlflow)
