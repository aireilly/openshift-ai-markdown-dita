---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Start an AutoML run from an experiment notebook {#run-automl-experiment-notebook}

Download an experiment notebook to review an AutoML run’s configuration, submit a new pipeline run, and inspect the new results from a workbench.

## Prerequisites

-   An AutoML run has generated an experiment notebook that you can download.
-   You have a running workbench with access to the project’s pipeline server and permission to submit runs.
-   The corresponding GA AutoML pipeline is available on that server.
-   You can access the training data and the pipeline artifact bucket, and the project has resources for another training run.

## About this task

The experiment notebook starts training through AI Pipelines. Use a model’s **Save notebook** action when you want predictions from an already trained model.

## Procedure

1.  Open the completed run from **Develop &amp; train** → **AutoML**.

2.  Click **Download run notebook** and save `automl_experiment_notebook.ipynb`.

3.  Attach the S3 connection for pipeline artifacts to the workbench, upload the notebook, and open it.

4.  Read the setup instructions and install the required notebook dependencies.

5.  Set the pipeline server endpoint, project namespace, and credentials in the connection section for your project. Retain TLS certificate verification.

6.  Update the training-data locations and pipeline parameters for the new experiment. To repeat the configuration, use the same input data contents and parameter values, including any separate-test-data settings.

    The notebook’s training-data secret identifies the connection used by pipeline workloads. The workbench’s S3 connection accesses generated artifacts; these credentials have different roles.

7.  Run the cells that discover uploaded pipeline versions. Select the GA pipeline version you intend to use by setting `pipeline_version_id` before submission.

    Record the selected pipeline version, input data version or retained copy, and parameter changes so that you can interpret differences between runs.

8.  Run the preflight checks and resolve any missing settings or access errors.

9.  Run the **Submit run** cell to start training.

    Executing this cell submits a new run and uses project resources. Re-executing it can submit another run.

10. Run the monitoring cells and use the displayed run links to inspect progress in the dashboard.

11. After completion, run the result-download and leaderboard cells to compare the newly trained models.


## Verification

-   The submission output contains a new run ID and the selected pipeline version.
-   The run completes and the notebook displays its leaderboard.

## Troubleshooting {.section .tasktroubleshooting}

-   If an input file has moved or is missing, restore it or update its bucket and object key in the notebook before submitting another run. Verify that the connection named by `train_data_secret_name` can read the training file and any separate test file.
-   If the artifact-bucket preflight check fails, verify that the S3 connection attached to the workbench can read the pipeline artifact bucket.
-   If the selected pipeline version is unavailable, rerun discovery and select an available GA version. Record a version change when comparing results.

## Additional resources

-   [Evaluate AutoML results](evaluating-automl-results.md)
-   [Run predictions with an AutoML model](running-predictions-automl-model.md)
