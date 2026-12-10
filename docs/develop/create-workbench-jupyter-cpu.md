---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a workbench with the Jupyter CPU universal image {#create-workbench-jupyter-cpu}

You can create a workbench using the Jupyter CPU universal image to develop data science projects in JupyterLab with Elyra and Kale pipeline tools.

## Prerequisites

-   You are logged in to the Red Hat OpenShift AI dashboard.
-   A data science project exists.

## About this task

The Jupyter CPU universal workbench image provides JupyterLab with Python 3.12, Elyra, and Kale pipeline integration. You customize the environment by installing packages at runtime or by building custom images from this base.

## Procedure

1.  Navigate to your data science project.

2.  Click the **Workbenches** tab.

3.  Click **Create workbench**.

4.  Enter a name for the workbench in the **Name** field.

5.  In the **Notebook image** section, select **Jupyter \| CPU \| Python 3.12** from the **Image selection** dropdown.

    The system automatically selects the image variant that matches your cluster's CPU architecture \(x86\_64, aarch64, ppc64le, or s390x\).

6.  Select a container size from the **Container size** dropdown.

    Container size determines the CPU and memory resources allocated to your workbench. Choose a size based on your anticipated workload.

7.  In the **Cluster storage** section, either select an existing persistent volume claim or create a new one.

    Persistent storage preserves your notebooks, scripts, and data across workbench restarts. Packages installed at runtime are not automatically persisted and must be reinstalled if you stop and restart the workbench.

8.  Optionally, configure environment variables or data connections as needed.

9.  Click **Create workbench**.

    The workbench appears in the workbenches list with a status indicator. The status changes from "Starting" to "Running" when the workbench is ready.

10. When the status shows "Running", click **Open** to access the JupyterLab interface.

11. Verify the Python kernel version.

    1.  In JupyterLab, create a new notebook.

    2.  Select the Python 3.12 kernel.

    3.  In a code cell, run the following command:

        ```python
        import sys
        print(sys.version)
        ```


    The output shows Python 3.12.x.

12. Verify that Elyra and Kale extensions are available.

    In the JupyterLab sidebar, look for the Elyra pipeline editor icon and the Kale deployment panel. These tools are pre-installed and ready to use.


## Verification

Your Jupyter CPU universal workbench is running and ready for development. You can create notebooks, install additional packages using pip, and develop data science pipelines using Elyra or Kale.
