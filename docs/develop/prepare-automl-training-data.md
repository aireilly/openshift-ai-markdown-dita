---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prepare training data for AutoML {#prepare-automl-training-data}

Prepare a CSV file with the inputs and observed outcomes needed for your prediction task. AutoML uses these observations to train and evaluate candidate models.

## Prerequisites

-   You have representative data for your prediction task and permission to use it for training.
-   You have an S3-compatible object storage connection in your project.

## Procedure

1.  Save the data as a UTF-8 CSV file with comma delimiters and a header row. Use consistent column names and data types.

    For dashboard runs, use only ASCII characters in the target column name and, for time series, the timestamp, ID, and known-covariate column names.

2.  Identify the target column containing the observed values that you want the model to predict.

    For classification, use category values. For regression, use numerical values. Include useful input features and exclude columns that reveal an outcome that would not be available when requesting a prediction.

3.  Ensure that at least 100 valid rows remain after data cleaning. For tabular classification or regression, the loader removes duplicates and rows with missing target values. For time series data, check timestamp validity and duplicate observations.

4.  For time series forecasting, prepare the following columns:

    -   A timestamp column with parseable date or time values.
    -   A numerical target column.
    -   An ID column identifying each series when the file contains three or more columns.
    -   Optional known covariates, whose values will also be available across the future forecast horizon.

        A file containing exactly the timestamp and target columns represents a single series; AutoML generates its ID. For multiple series, use consistent identifiers and check for duplicate timestamps within each series.

5.  Decide how to supply the CSV:

    -   Upload one local file of up to 32 MiB through the dashboard.
    -   Select an existing CSV object in S3-compatible storage. Larger tabular inputs use preset-based sampling.

        For large tabular data, the run preset limits the retained training sample. Review the sampling budgets in [AutoML run presets and limits](automl-configuration-parameters.md) when choosing a preset.


## Verification

-   The CSV parses with the expected headers and target values.
-   For time series data, timestamps, series identifiers, and covariates match the intended forecast task.
-   You can locate the file through the project’s S3 connection or upload it within the dashboard limit.

## Next steps

-   [Create an AutoML optimization run](creating-automl-optimization-run.md)
-   [Create an AutoML run with separate test data](configure-automl-test-data-in-ai-pipelines.dita)
