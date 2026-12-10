---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure trace archival retention for experiments {#configuring-mlflow-trace-archival-retention}

After you enable trace archival at the server level, you can override the retention period for individual experiments. A shorter retention applies automatically. A longer retention applies only if you list the experiment ID in the `longRetentionAllowlist` field of the `MLflow` custom resource \(CR\).

## Prerequisites

-   You have enabled trace archival in the `MLflow` CR. For more information, see [Configure trace archival](configuring-mlflow-trace-archival.md).
-   You have Edit or Admin access to the Data Science project.

!!! note
    You can configure experiment-level retention through the OpenShift AI dashboard or the MLflow CLI. For CLI commands, see [Set experiment-level retention](https://mlflow.org/docs/latest/genai/tracing/observe-with-traces/archive-traces/#set-experiment-level-retention) in the MLflow documentation.

## Procedure

1.  From the OpenShift AI dashboard, navigate to the experiment.

2.  Click the three-dot menu and select **Edit Experiment**.

3.  In the **Trace archival retention** field, enter the retention period, for example `7d`.

    To inherit the server default, leave the field blank.

    To mark a specific experiment for archival on the next `CronJob` scheduler pass, use the `--trace-archive-now` flag with the MLflow CLI. For CLI syntax, see [Trigger archival immediately](https://mlflow.org/docs/latest/genai/tracing/observe-with-traces/archive-traces/#trigger-archival-immediately) in the MLflow documentation.

    !!! note
        The `--trace-archive-now` flag marks the experiment for archival on the next `CronJob` scheduler pass. It does not run archival immediately from the client.

4.  Click **Save**.


## Verification

-   In the OpenShift AI dashboard, navigate to the experiment and confirm that the **Archive after** badge displays the expected retention period.
-   Verify the effective retention for an experiment by checking the experiment details in the MLflow UI or by using the MLflow Python API to retrieve the experiment metadata.

## Additional resources

-   [Archive MLflow traces](mlflow-trace-archival-overview.md)
-   [Configure trace archival](configuring-mlflow-trace-archival.md)
-   [MLflow trace archival documentation](https://mlflow.org/docs/latest/genai/tracing/observe-with-traces/archive-traces/)
