---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Duplicate a runtime configuration {#duplicating-a-runtime-configuration}

To prevent you from re-creating runtime configurations with similar values in their entirety, you can duplicate an existing runtime configuration in the JupyterLab interface.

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

2.  Hover the cursor over the runtime configuration that you want to duplicate and click the **Duplicate** button \(![Duplicate](../images/jupyterlab-duplicate.png)\).


## Verification

-   The runtime configuration that you duplicated is shown on the **Runtimes** tab \(![The Runtimes icon](../images/jupyter-runtimes-sidebar.png)\) in the left sidebar of JupyterLab.
