---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Download the demo Jupyter notebooks from the CodeFlare SDK {#downloading-the-demo-jupyter-notebooks-from-the-codeflare-sdk}

The demo Jupyter notebooks from the CodeFlare SDK provide guidelines on how to use the CodeFlare stack in your own Jupyter notebooks. Download the demo Jupyter notebooks so that you can learn how to run Jupyter notebooks locally.

## Prerequisites

-   You can access a data science cluster that is configured to run distributed workloads as described in [Managing distributed workloads](../administer/managing-distributed-workloads.md).
-   You can access a project that contains a workbench, and the workbench is running a default workbench image that contains the CodeFlare SDK, for example, the **Standard Data Science** notebook. For information about projects and workbenches, see [Working on projects](header-rhoai-3-set-up-your-development-environment.md).
-   You have administrator access for the project.
    -   If you created the project, you automatically have administrator access.
    -   If you did not create the project, your cluster administrator must give you administrator access.
-   You have logged in to Red Hat OpenShift AI, started your workbench, and logged in to JupyterLab.

## Procedure

1.  In the JupyterLab interface, click **File &gt; New &gt; Notebook**. Specify your preferred Python version, and then click **Select**.

    A new Jupyter notebook file is created with the `.ipynb` file name extension.

2.  Add the following code to a cell in the new notebook:

    **Code to download the demo Jupyter notebooks**

    ```bash
    from codeflare_sdk import copy_demo_nbs
    copy_demo_nbs()
    ```

3.  Select the cell, and click **Run &gt; Run selected cell**.

    After a few seconds, the `copy_demo_nbs()` function copies the demo Jupyter notebooks that are packaged with the currently installed version of the CodeFlare SDK, and clones them into the `demo-notebooks` folder.

4.  In the left navigation pane, right-click the new notebook and click **Delete**.

5.  Click **Delete** to confirm.


## Verification

Locate the downloaded demo Jupyter notebooks in the JupyterLab interface, as follows:

1.  In the left navigation pane, double-click **demo-notebooks**.
2.  Double-click **additional-demos** and verify that the folder contains several demo Jupyter notebooks.
3.  Click **demo-notebooks**.
4.  Double-click **guided-demos** and verify that the folder contains several demo Jupyter notebooks.

You can run these demo Jupyter notebooks as described in [Running the demo Jupyter notebooks from the CodeFlare SDK](running-the-demo-jupyter-notebooks-from-the-codeflare-sdk.md).
