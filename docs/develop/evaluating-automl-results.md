---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Evaluate AutoML results {#evaluating-automl-results}

Compare model scores and diagnostic views to choose an AutoML model for your prediction task. Use the same evaluation data and metric when comparing models from a run.

## Prerequisites

-   An AutoML run in your project has completed successfully.

## Procedure

1.  In the OpenShift AI dashboard, click **Develop &amp; train** → **AutoML**, select your project, and open the completed run.

2.  Review the leaderboard and the optimization metric used to rank the models. For an imbalanced classification task, compare class-specific errors before choosing a model with high accuracy.

3.  Open a model’s actions menu and select **View details**.

4.  Review the views available for your task:

    -   For tabular tasks, inspect **Feature summary** to see which features influence predictions, and **Model evaluation** for the evaluation scores.
    -   For classification, inspect **Confusion matrix**, **Receiver Operating Characteristic**, and **Precision recall** to understand errors across classes and decision thresholds.
    -   For time series forecasting, inspect **Backtest window** to compare forecasts with observed values across time windows.
5.  Compare candidate models against the errors that matter to your use case. For example, use the confusion matrix to identify models that miss fewer positive cases when missed detections are costly.

    Check for unexpected reliance on features that would not be available when predicting.

6.  Record the selected model’s name and the run that produced it so that you can use the same model for predictions or deployment.


## Verification

You have selected a model based on the scores and diagnostic views relevant to your prediction task.

## Next steps

-   [Run predictions with an AutoML model](running-predictions-automl-model.md)
-   [Deploy an AutoML model for inference](deploying-automl-model.md)
-   [Start an AutoML run from an experiment notebook](run-automl-experiment-notebook.md)

## Additional resources

-   [AutoML metrics and model diagnostics](automl-evaluation-metrics.md)
