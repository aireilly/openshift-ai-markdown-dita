---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Export a pipeline in JupyterLab {#exporting-a-pipeline-in-jupyterlab}

You can export pipelines that you have created in JupyterLab. When you export a pipeline, the pipeline is prepared for later execution, but is not uploaded or executed immediately. During the export process, any package dependencies are uploaded to S3-compatible storage.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project that contains a workbench.
-   You have created and configured a pipeline server within the project that contains your workbench.
-   You have access to S3-compatible storage.
-   You have a created a pipeline in JupyterLab.
-   You have opened your pipeline in the Pipeline Editor in JupyterLab.
-   Your pipeline instance contains a runtime configuration.
-   You have created and launched a workbench from a workbench image that contains the Elyra extension \(Standard Data Science, TensorFlow, TrustyAI, ROCm-PyTorch, ROCm-TensorFlow, or PyTorch\).

    !!! important
        The Elyra pipeline editor is available in specific workbench images only. To use Elyra, the workbench must be based on a JupyterLab image. The Elyra extension is not available in code-server or RStudio IDEs. The workbench must also be derived from the Standard Data Science image. It is not available in Minimal Python or CUDA-based workbenches. All other supported JupyterLab-based workbench images have access to the Elyra extension.


## About this task

Before you can export a pipeline, you must create a project and a pipeline server. After you create a pipeline server, you must create a workbench within the same project as your pipeline server. In addition, your pipeline instance in JupyterLab must contain a runtime configuration. If you create a workbench as part of a project, a default runtime configuration is created automatically. However, if you create a workbench from the **Start basic workbench** tile in the OpenShift AI dashboard, you must create a runtime configuration before you can export your pipeline in JupyterLab. A runtime configuration defines connectivity information for your pipeline instance and S3-compatible cloud storage.

## Procedure

1.  In the Pipeline Editor user interface, click **Export Pipeline** \(![Export pipeline](../images/jupyterlab-export-pipeline-button.png)\).

    The **Export Pipeline** dialog opens. The **Pipeline Name** field is automatically populated with the pipeline file name.

2.  Define the settings to export your pipeline.

    1.  From the **Runtime Configuration** list, select the relevant runtime configuration to export your pipeline.

    2.  From the **Export Pipeline as** select an appropriate file format

    3.  In the **Export Filename** field, enter a file name for the exported pipeline.

    4.  Select the **Replace if file already exists** check box to replace an existing file of the same name as the pipeline you are exporting.

    5.  Optional: Configure your pipeline parameters, if applicable. If your pipeline contains nodes that reference pipeline parameters, you can change the default parameter values. If a parameter is required and has no default value, you must enter a value.

3.  Click **OK**.


## Verification

-   You can view the file containing the pipeline that you exported in your designated object storage bucket.
