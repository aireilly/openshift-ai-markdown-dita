---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# AutoML {#automl-new-features-and-enhancements}

AutoML in Red Hat OpenShift AI 3.6 includes the following new features and enhancements.

AutoML is generally available
:   AutoML is generally available in Red Hat OpenShift AI 3.6. You can train and compare models for classification, regression, and time series forecasting. Evaluate the candidate models against your data, then use a selected model in a workbench or deploy it to serve prediction requests.

    MLflow integration remains a Technology Preview capability.

AutoML experiment notebooks for new training runs
:   You can download an experiment notebook from an AutoML run to review its configuration, change the input data or parameters, and submit another training run through AI Pipelines. Open the notebook in a workbench to submit the run and inspect its results. The experiment notebook is separate from the per-model notebook for running predictions with a trained model.

Large tabular data inputs for AutoML
:   You can train AutoML classification and regression models from large CSV files in S3-compatible object storage. AutoML samples the training input according to the run preset: up to 100 MiB with **Faster**, 1 GiB with **Better quality**, or 10 GiB with **Best quality**. These limits apply to the retained training sample. Choose a preset to balance the amount of training data with the resources available for your run.

Separate test data for AutoML model evaluation
:   You can evaluate AutoML models with a test CSV file that is separate from the training input. This option is available for classification, regression, and time series forecasting when you create a run through AI Pipelines. The test file must be accessible through the connection used for training data.
