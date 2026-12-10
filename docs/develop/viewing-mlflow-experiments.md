---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View MLflow experiments and runs {#viewing-mlflow-experiments}

After you log training or evaluation runs by using the MLflow SDK, you can view experiment results and run details in the OpenShift AI dashboard. The **Experiments** page displays all experiments in your project and lets you drill into individual runs.

## Prerequisites

-   The MLflow Operator component is enabled in the `DataScienceCluster` resource.
-   An `MLflow` custom resource has been created.
-   You have logged one or more runs to an MLflow experiment from a workbench.

## Procedure

1.  From the OpenShift AI dashboard, select the project that contains the MLflow experiments from the **Project** list.

2.  Click **Develop &amp; train** → **Experiments \(MLflow\)**.

    The **Experiments** list displays all MLflow experiments in your project.

3.  Click an experiment name to view its associated runs.

    The **Runs** table displays each run with its parameters, metrics, and status.

4.  Click a run name to view its details.

    The details page displays the following information:

    Parameters
    :   The hyperparameters and configuration values that you logged for the run.

    Metrics
    :   The performance metrics that you logged during the run, displayed as interactive charts that you can zoom and pan.

    System metrics
    :   Resource usage data such as CPU and memory consumption during the run.

5.  Optional: To create a new experiment, click **Create**.

    1.  Enter a unique name for the experiment.

    2.  Click **Create**.


## Verification

-   The **Experiments** list displays your experiments and the **Runs** table shows the expected number of runs.
-   The details page displays the parameters and metrics that you logged by using the MLflow SDK.
