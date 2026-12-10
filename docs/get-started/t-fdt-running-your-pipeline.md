---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run your pipeline {#t-fdt-running-your-pipeline}

You can upload and run your pipeline directly from the pipeline editor. Use either your newly created pipeline or the provided `4-train-save.pipeline` file.

## Prerequisites

-   You set the S3 storage bucket keys, as described in [Configure storage connections](t-fdt-configuring-the-connection-to-storage.dita).
-   You configured a pipeline server, as described in [Enable AI pipelines](t-fdt-enabling-ai-pipelines.md).
-   If you created your workbench before the pipeline server was available, you stopped and restarted the workbench.

## About this task

You can then track your pipeline run. OpenShift AI uses MLflow for pipeline experiment tracking. An experiment serves as the primary organizational container used to group, manage, and compare related machine learning runs for a specific project.

## Procedure

1.  In the JupyterLab pipeline editor toolbar, click **Run Pipeline**.

    ![Pipeline Run Button](../images/t-fdt-wb-pipeline-run-button.png)

2.  Enter a name for your pipeline.

3.  Verify that the **Runtime Configuration:** is set to `Pipeline`.

4.  Click **OK**.

    **NOTE:** If you see an error message stating that "no runtime configuration for Pipelines is defined", you might have created your workbench before the pipeline server was available. To address this error, you must verify that you configured the pipeline server and then restart the workbench.

5.  In the OpenShift AI dashboard, open your project and expand the newly created pipeline.

    ![New pipeline expanded](../images/t-fdt-dsp-pipeline-complete.png)

6.  Click **View runs**.

    ![View runs for selected pipeline](../images/t-fdt-dsp-view-run.png)

7.  Click your run and then view the pipeline run in progress.

    ![Pipeline run progress](../images/t-fdt-pipeline-run-complete.png)


## Verification

Navigate to **Experiments** and then select the default `AIP-default` experiment. Verify that the `train-save` run shows in the **Runs** list.

MLflow integration for AI pipelines tracks each pipeline run and its individual tasks, letting you compare runs side by side and inspect per-task parameters and metrics, for example, accuracy.

## Next steps

-   \(Optional\) [Run a pipeline generated from Python code](t-fdt-running-a-pipeline-generated-from-python-code.md)
-   Serve the model, as described in [Prepare the model for deployment](t-fdt-preparing-the-model-for-deployment.md).
