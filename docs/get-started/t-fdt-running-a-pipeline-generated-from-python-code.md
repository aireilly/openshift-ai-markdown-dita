---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run a pipeline generated from Python code {#t-fdt-running-a-pipeline-generated-from-python-code}

Earlier, you created a simple pipeline by using the GUI pipeline editor. You might want to create pipelines by using code that can be version-controlled and shared with others. The [Kubeflow pipelines \(kfp\)](https://github.com/kubeflow/pipelines) SDK provides a Python API for creating pipelines. The SDK is available as a Python package. With this package, you can use Python code to create a pipeline and then compile it to YAML format. Then you can import the YAML code into OpenShift AI.

## About this task

This tutorial does not describe the details of how to use the SDK. Instead, it provides the files for you to view and upload.

## Procedure

1.  Optionally, view the provided Python code in your JupyterLab environment by navigating to the `fraud-detection-notebooks` project’s `pipeline` directory. It contains the following files:

    -   `5_get_data_train_upload.py` is the main pipeline code.
    -   `build.sh` is a script that builds the pipeline and creates the YAML file.

        For your convenience, the output of the `build.sh` script is provided in the `5_get_data_train_upload.yaml` file. The `5_get_data_train_upload.yaml` output file is located in the top-level `fraud-detection` directory.

2.  Right-click the `5_get_data_train_upload.yaml` file and then click **Download**.

3.  Upload the `5_get_data_train_upload.yaml` file to OpenShift AI.

    1.  In the OpenShift AI dashboard, navigate to your project page. Click the **Pipelines** tab and then click **Import pipeline**.

    2.  Enter values for **Pipeline name** and **Pipeline description**.

    3.  Click **Upload** and then select `5_get_data_train_upload.yaml` from your local files to upload the pipeline.

        ![Import pipeline](../images/t-fdt-dsp-pipline-import-upload.png)

    4.  Click **Import pipeline** to import and save the pipeline.

        The pipeline shows in graphic view.

        ![Graphic view of pipeline](../images/t-fdt-python-pipeline-graph.png)

4.  Select **Actions** → **Create run**.

5.  On the **Create run** page, provide the following values:

    1.  For **Name**, type any name, for example `Run 1`.

    2.  For **Run group**, leave the value as `Default`.

    3.  For **Pipeline**, select the pipeline that you uploaded.

    4.  For **MLflow experiment**, select `AIP-default`.

        You can leave the other fields with their default values.

        ![Create Pipeline Run form](../images/t-fdt-pipeline-create-run-form.png)

6.  Click **Create run** to create the run.


## Verification

-   A new run starts immediately.

    ![New pipeline run](../images/t-fdt-pipeline-run-in-progress.png)

-   Your newly created experiment appears in the OpenShift AI console under **Experiments**.

    ![OpenShift AI Experiments](../images/t-fdt-pipelines-experiments.png)

-   Click the experiment name, `Run 1`, to see your latest pipeline run.

    ![OpenShift AI Pipelines Experiments console](../images/t-fdt-pipelines-experiments-console.png)
