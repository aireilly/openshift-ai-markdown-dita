---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run predictions with an AutoML model {#running-predictions-automl-model}

Run a selected model’s generated notebook in a workbench to load its saved artifacts, inspect model behavior, and obtain predictions for sample inputs.

## Prerequisites

-   You have selected a model from a completed AutoML run.
-   You have a running workbench and access to the pipeline server’s artifact bucket.

## Procedure

1.  Open the AutoML run and select **Save notebook** from the chosen model’s actions menu.

2.  Attach the S3-compatible object storage connection for the pipeline artifacts to your workbench. This is the connection to the output bucket, which can differ from the training-data connection.

3.  Upload the downloaded notebook to the workbench and open it.

4.  Install the dependencies specified in the notebook’s setup instructions.

    If the required package source is unavailable, ask your administrator to make it accessible from the workbench.

5.  Check that the experiment identifiers and model name match your selection, then run the cells that download the artifacts and load the predictor.

6.  Run the sample prediction cells.

    For classification or regression, use the same feature names and compatible value types as the training input. For time series forecasting, provide timestamped history and the required known covariates for the forecast horizon.

7.  Replace the sample inputs with representative data for your use case and run the prediction cells again.

    Keep connection credentials out of saved notebook code and shared output.


## Verification

-   The model loads and the prediction cells complete without errors.
-   The output contains predictions for the supplied inputs, or forecasts for the requested series and horizon.

## Troubleshooting {.section .tasktroubleshooting}

-   If artifact download fails, verify access to the pipeline output bucket and the run/model location.
-   If model loading fails, check that the notebook’s required dependencies are available in the workbench environment.
-   If prediction fails, compare the input columns and types with the model’s training schema.

## Additional resources

-   [Evaluate AutoML results](evaluating-automl-results.md)
-   [Deploy an AutoML model for inference](deploying-automl-model.md)
