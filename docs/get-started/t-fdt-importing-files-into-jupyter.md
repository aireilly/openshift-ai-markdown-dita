---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Import tutorial files {#t-fdt-importing-files-into-jupyter}

The JupyterLab environment is web-based, but all operations run on Red Hat OpenShift AI and are backed by the OpenShift cluster. This configuration allows you to run notebooks without installing local tools or consuming local CPU, GPU, or memory resources.

## Prerequisites

You created a workbench, as described in [Create a workbench](t-fdt-creating-a-workbench.md).

## Procedure

1.  In the **Workbenches** tab for your project, click the link for your workbench. If prompted, log in and allow JupyterLab to authorize your user.

    ![Open workbench](../images/t-fdt-ds-project-workbench-open.png)

    Your JupyterLab environment window opens.

    This file-browser window shows the files and folders that are saved inside your own personal space in OpenShift AI.

2.  Bring the content of this tutorial inside your JupyterLab environment:

    1.  On the toolbar, click the **Git Clone** icon:

        ![Git Clone icon](../images/t-fdt-jupyter-git-icon.png)

    2.  Enter the following tutorial Git **https** URL:

        ```text
        https://github.com/rh-aiservices-bu/fraud-detection.git
        ```

        ![Git Modal](../images/t-fdt-jupyter-git-modal.png)

    3.  Select the **Include submodules** option, and then click **Clone**.

    4.  In the file browser, double-click the newly-created **fraud-detection** folder to expand its contents.

        ![Jupyter file browser](../images/t-fdt-jupyter-file-browser.png)

    5.  In the left navigation bar, click the **Git** icon, and then click **Current Branch** to expand the branches and tags selector panel.

        <div>

        1.  On the **Branches** tab, in the **Filter** field, enter **v3.6**.

            ![Git Clone icon](../images/t-fdt-jupyter-git-icon-version.png)

        </div>

    6.  Select **origin/v3.6**.

        The current branch changes to **v3.6**.


## Verification

1.  In the left navigation bar, click the file browser icon to view the notebooks that you cloned from Git.

    ![Jupyter file browser - fraud-detection](../images/t-fdt-jupyter-file-browser-2.png)

2.  Verify that the Git version at the bottom of the JupyterLab window is **v3.6**.

## Next steps

[Run code in a notebook](t-fdt-running-code-in-a-notebook.md)

or

[Train the fraud detection model](t-fdt-training-a-model.md)
