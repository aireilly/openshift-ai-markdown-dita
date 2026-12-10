---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a Jupyter notebook {#creating-a-jupyter-notebook}

You can create a Jupyter notebook from an existing notebook container image to access its resources and properties. The **Workbench control panel** contains a list of available container images that you can run as a single-user workbench.

## Prerequisites

-   Ensure that you have logged in to Red Hat OpenShift AI.
-   Ensure that you have launched your workbench and logged in to JupyterLab.
-   The workbench image exists in a registry, image stream, and is accessible.

## Procedure

1.  Click **File** → **New** → **Notebook**.

2.  If prompted, select a kernel for your Jupyter notebook from the list.

    If you want to use a kernel, click **Select**. If you do not want to use a kernel, click **No Kernel**.


## Verification

-   Check that the notebook file is visible in the JupyterLab interface.
