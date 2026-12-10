---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run a pipeline in JupyterLab {#running-a-pipeline-in-jupyterlab}

You can run pipelines that you have created in JupyterLab from the Pipeline Editor user interface. Before you can run a pipeline, you must create a project and a pipeline server. Your pipeline instance in JupyterLab must contain a runtime configuration.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have access to S3-compatible storage.
-   You have created a pipeline in JupyterLab.
-   You have opened your pipeline in the Pipeline Editor in JupyterLab.
-   Your pipeline instance contains a runtime configuration.
-   You have created and configured a pipeline server within the project that contains your workbench.
-   You have created and launched a workbench from a workbench image that contains the Elyra extension \(Standard Data Science, TensorFlow, TrustyAI, ROCm-PyTorch, ROCm-TensorFlow, or PyTorch\).

    !!! important
        The Elyra pipeline editor is available in specific workbench images only. To use Elyra, the workbench must be based on a JupyterLab image. The Elyra extension is not available in code-server or RStudio IDEs. The workbench must also be derived from the Standard Data Science image. It is not available in Minimal Python or CUDA-based workbenches. All other supported JupyterLab-based workbench images have access to the Elyra extension.


## Procedure

1.  In the Pipeline Editor user interface, click **Run Pipeline** \(![Run pipeline icon](../images/jupyterlab-run-pipeline-button.png)\).

    The **Run Pipeline** dialog opens. The **Pipeline Name** field is automatically populated with the pipeline file name.

    !!! note
        After you run your pipeline, a pipeline experiment containing your pipeline run is automatically created on the **Develop &amp; train** → **Experiments** page in the OpenShift AI dashboard. The experiment name matches the name that you assigned to the pipeline.

2.  Define the settings for your pipeline run.

    1.  From the **Runtime Configuration** list, select the relevant runtime configuration to run your pipeline.

    2.  Optional: Configure your pipeline parameters, if applicable. If your pipeline contains nodes that reference pipeline parameters, you can change the default parameter values. If a parameter is required and has no default value, you must enter a value.

3.  Click **OK**.


## Verification

-   You can view the details of your pipeline run on the **Develop &amp; train** → **Experiments** page in the OpenShift AI dashboard.
-   You can view the output artifacts of your pipeline run. The artifacts are stored in your designated object storage bucket.
