---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Access the pipeline editor {#accessing-the-pipeline-editor}

You can use Elyra to create visual end-to-end pipeline workflows in JupyterLab. Elyra is an extension for JupyterLab that provides you with a Pipeline Editor to create pipeline workflows that can execute in OpenShift AI.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project.
-   You have created and configured a pipeline server within the project that contains your workbench.

    !!! important
        To ensure that the runtime configuration is created automatically, you must create the pipeline server before you create the workbench.

-   You have created a workbench with a workbench image that contains the Elyra extension \(Standard Data Science, TensorFlow, TrustyAI, ROCm-PyTorch, ROCm-TensorFlow, or PyTorch\), as described in [Creating a workbench and selecting an IDE](creating-a-workbench-select-ide.md).
-   You have started the workbench and opened the JupyterLab interface, as described in [Accessing your workbench IDE](accessing-your-workbench-ide.md).

    !!! important
        The Elyra pipeline editor is available in specific workbench images only. To use Elyra, the workbench must be based on a JupyterLab image. The Elyra extension is not available in code-server or RStudio IDEs. The workbench must also be derived from the Standard Data Science image. It is not available in Minimal Python or CUDA-based workbenches. All other supported JupyterLab-based workbench images have access to the Elyra extension.

-   You have access to S3-compatible storage.

## Procedure

1.  After you open JupyterLab, confirm that the JupyterLab launcher is automatically displayed.

2.  In the **Elyra** section of the JupyterLab launcher, click the **Pipeline Editor** tile.

    The Pipeline Editor opens.


## Verification

-   You can view the Pipeline Editor in JupyterLab.
