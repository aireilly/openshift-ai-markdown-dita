---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a runtime configuration {#deleting-a-runtime-configuration}

After you have finished using your runtime configuration, you can delete it from the JupyterLab interface. After deleting a runtime configuration, you cannot run pipelines in JupyterLab until you create another runtime configuration.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project that contains a workbench.
-   You have created and configured a pipeline server within the project that contains your workbench.
-   A previously created runtime configuration is visible in the JupyterLab interface.
-   You have created and launched a workbench from a workbench image that contains the Elyra extension \(Standard Data Science, TensorFlow, TrustyAI, ROCm-PyTorch, ROCm-TensorFlow, or PyTorch\).

    !!! important
        The Elyra pipeline editor is available in specific workbench images only. To use Elyra, the workbench must be based on a JupyterLab image. The Elyra extension is not available in code-server or RStudio IDEs. The workbench must also be derived from the Standard Data Science image. It is not available in Minimal Python or CUDA-based workbenches. All other supported JupyterLab-based workbench images have access to the Elyra extension.


## Procedure

1.  In the left sidebar of JupyterLab, click **Runtimes** \(![The Runtimes icon](../images/jupyter-runtimes-sidebar.png)\).

2.  Hover the cursor over the runtime configuration that you want to delete and click the **Delete Item** button \(![Delete item](../images/jupyterlab-trash-button.png)\).

    A dialog box opens prompting you to confirm the deletion of your runtime configuration.

3.  Click **OK**.


## Verification

-   The runtime configuration that you deleted is no longer shown on the **Runtimes** tab \(![The Runtimes icon](../images/jupyter-runtimes-sidebar.png)\) in the left sidebar of JupyterLab.
