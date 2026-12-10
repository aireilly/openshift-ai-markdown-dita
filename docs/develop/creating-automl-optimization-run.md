---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an AutoML optimization run {#creating-automl-optimization-run}

Create an AutoML optimization run in the dashboard to train and evaluate models for your classification, regression, or time series forecasting task.

## Prerequisites

-   You have prepared a project as described in [Prepare a project for AutoML](prepare-automl-project.md).
-   You have prepared a CSV file as described in [Prepare training data for AutoML](prepare-automl-training-data.md).

## About this task

To evaluate with a separate test CSV, [create the run through AI Pipelines](configure-automl-test-data-in-ai-pipelines.dita). The dashboard workflow uses an evaluation split of the training input.

## Procedure

1.  In the OpenShift AI dashboard, click **Develop &amp; train** → **AutoML**.

2.  Select your project and click **Create AutoML optimization run**.

3.  Enter a name and, optionally, a description. Click **Next**.

4.  Select an **S3 connection**, or add a connection for the input bucket. Browse the bucket to select the training CSV, or upload one local CSV of up to 32 MiB.

5.  Select the **Target column** containing the values you want to predict.

6.  Review the suggested **Prediction type** and select the type appropriate for your use case: **Binary classification**, **Multiclass classification**, **Regression**, or **Time series forecasting**.

7.  For time series forecasting, configure the timestamp column, series ID, optional known covariates, and prediction length:

    -   Select the **Timestamp column**.
    -   Select the **ID column** when the file contains three or more columns. For a two-column timestamp/target file, the ID is generated automatically.
    -   Select **Known covariates** only for columns whose future values are available when forecasting.
    -   Set **Prediction length** to the number of time steps to forecast, from 1 to 100.
8.  Select the **Run preset**. Tabular tasks offer **Faster**, **Better quality**, and **Best quality**. Time series forecasting offers **Faster** and **Better quality**.

    **Faster** is the default. Review [AutoML run presets and limits](automl-configuration-parameters.md) before choosing a larger sampling budget.

    To use the **Best quality** preset for a time-series task, create the run through AI Pipelines.

9.  Set **Top models to consider**. The default is 3; the range is 1 to 10 for tabular tasks and 1 to 7 for time series forecasting.

10. Review the optimization metric. To change it, click **Edit** in the optimization metric card, select a metric, and save the selection.

    The default is accuracy for classification, R-squared for regression, and mean absolute scaled error for time series forecasting. For imbalanced classes, consider balanced accuracy and inspect class-specific errors when comparing results. See [AutoML metrics and model diagnostics](automl-evaluation-metrics.md).

11. Review the configuration and click **Create run**.


## Verification

-   The run is displayed on the **AutoML** page for your project.
-   After successful completion, open the results and verify that the leaderboard contains trained models and evaluation metrics.

## Troubleshooting {.section .tasktroubleshooting}

-   If the input cannot be loaded, check the S3 connection, object key, CSV format, and required columns.
-   If a pipeline stage fails, follow [View pipeline step logs](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_ai_pipelines/working-with-pipeline-logs_ai-pipelines#viewing-pipeline-step-logs_ai-pipelines) and resolve the reported issue before creating another run.

## Next steps

-   [Evaluate AutoML results](evaluating-automl-results.md)

## Additional resources

-   [Manage pipeline runs](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_ai_pipelines/managing-pipeline-runs_ai-pipelines)
