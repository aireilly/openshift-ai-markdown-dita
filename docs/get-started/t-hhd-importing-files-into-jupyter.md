---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Import the tutorial files into the JupyterLab environment {#t-hhd-importing-files-into-jupyter}

The JupyterLab environment is web-based, but all operations run on Red Hat OpenShift AI and are backed by the OpenShift cluster. With this configuration, you can run notebooks without installing local tools or consuming local CPU, GPU, or memory resources.

## Prerequisites

-   You have created a workbench, as described in [Create a workbench](t-hhd-creating-a-workbench.md).

## Procedure

1.  In the **Workbenches** tab for your project, click the link for your workbench. If prompted, log in and grant JupyterLab access to your account.

    ![Open workbench](../images/t-hhd-workbench-open.png)

    Your JupyterLab environment window opens.

    This file-browser window shows the files and folders that are saved inside your own personal space in OpenShift AI.

2.  Bring the content of this tutorial into your JupyterLab environment:

    1.  On the toolbar, click the **Git Clone** icon:

        ![Git Clone icon](../images/t-hhd-jupyter-git-icon.png)

    2.  Enter the following Git **https** URL:

        ```text
        https://github.com/rh-aiservices-bu/hospital-helpdesk.git
        ```

        ![Git Modal](../images/t-hhd-jupyter-git-modal.png)

    3.  Select the **Include submodules** option, and then click **Clone**.

    4.  In the file browser, double-click the newly created **hospital-helpdesk** folder to expand its contents.

        ![Jupyter file browser](../images/t-hhd-jupyter-file-browser.png)


## Verification

All files related to the tutorial are visible.

![Jupyter file browser](../images/t-hhd-jupyter-file-browser-2.png)

## Next steps

Choose how to continue:

-   If you are new to Jupyter notebooks, start with [Run code in a notebook](t-hhd-running-code-in-a-notebook.md).
-   If you are familiar with Jupyter and want to run the code you exported from the Playground, go to [Run the playground code](t-hhd-running-the-playground-code.md).
