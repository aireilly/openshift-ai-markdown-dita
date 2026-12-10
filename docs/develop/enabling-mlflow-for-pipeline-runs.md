---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable MLflow integration for pipeline runs {#enabling-mlflow-for-pipeline-runs}

As an administrator, you can enable MLflow experiment tracking for pipeline runs in the DataSciencePipelinesApplication \(DSPA\) custom resource or the dashboard. All runs in the project are then tracked.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   The MLflow Operator component is set to `Managed` in the `DataScienceCluster` resource.
-   An `MLflow` custom resource has been created.
-   You have cluster administrator privileges or you are a project administrator for the project that contains the pipeline server.

## Procedure

1.  Optional: To enable or disable MLflow integration by editing the CR, edit the `DataSciencePipelinesApplication` \(DSPA\) custom resource directly. To use the dashboard, continue to the next step.

    ```yaml
    apiVersion: datasciencepipelinesapplications.opendatahub.io/v1alpha1
    kind: DataSciencePipelinesApplication
    metadata:
      name: dspa
    spec:
      mlflow:
        integrationMode: AUTODETECT
        injectUserEnvVars: true
    ```

    where:

    `integrationMode`
    :   Specifies the MLflow integration mode. Set to `AUTODETECT` to enable automatic detection of the MLflow instance in the project. Set to `DISABLED` to turn off MLflow integration. The default value is `AUTODETECT`.

    `injectUserEnvVars`
    :   Specifies whether to inject MLflow environment variables into pipeline task containers. Set to `true` to allow pipeline tasks to log directly to MLflow by using the MLflow Python SDK. The default value is `false`.

2.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines**.

3.  Select the project that contains the pipeline server from the **Project** list.

4.  Click **Manage pipeline server**.

    If no pipeline server is configured, click **Configure pipeline server** instead.

5.  Click **Advanced settings**.

6.  In the **MLflow** section, configure the following options:

    1.  Select the **Automatically detect and connect to MLflow** checkbox.

        This setting enables the pipeline server to detect and connect to the MLflow instance in your project. When enabled, all pipeline runs are automatically tracked in MLflow experiments.

    2.  Optional: Select the **Allow pipeline tasks to log directly to MLflow** checkbox.

        This setting injects MLflow environment variables such as `MLFLOW_TRACKING_URI` and `MLFLOW_RUN_ID` into each pipeline task container. Enable this option if your pipeline code uses the MLflow Python SDK to log custom metrics or parameters.

        When this checkbox is enabled, the create run form displays code snippets that show how to log directly to MLflow from pipeline tasks. When this checkbox is cleared, MLflow environment variables are not injected into task containers and the integrated MLflow Python SDK is unavailable within pipeline tasks. However, platform-level tracking of pipeline runs in MLflow continues if **Automatically detect and connect to MLflow** remains enabled.

7.  Click **Update** to apply the changes.

8.  Optional: To disable MLflow integration for all pipeline runs in the project, click **Pipeline server actions** → **Manage pipeline server configuration** and clear the **Automatically detect and connect to MLflow** checkbox.

    Alternatively, set the `integrationMode` field to `DISABLED` in the `DataSciencePipelinesApplication` custom resource.


## Verification

-   In the OpenShift AI dashboard, navigate to **Develop &amp; train** → **Pipelines** and verify that the **MLflow** section is visible in the pipeline interface.
-   Create a pipeline run and verify that an MLflow experiment is created in the **Develop &amp; train** → **Experiments \(MLflow\)** page.

## Additional resources

-   [MLflow experiment tracking for pipeline runs](#mlflow-pipeline-integration-overview_%7Bcontext%7D)
-   [Track experiments with MLflow in workbenches](using-mlflow-in-workbenches.md)
