---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a workbench with the Code Server CPU image {#create-workbench-code-server-cpu}

You can create a workbench using the Code Server CPU image to develop data science projects in a browser-based code-server environment.

## Prerequisites

-   You are logged in to the Red Hat OpenShift AI dashboard.
-   A data science project exists.

## About this task

The Code Server CPU workbench image provides a browser-based Visual Studio Code development environment with Python 3.12 and essential development tools. You customize the environment by installing packages at runtime or by building custom images from this base.

## Procedure

1.  Navigate to your data science project.

2.  Click the **Workbenches** tab.

3.  Click **Create workbench**.

4.  Enter a name for the workbench in the **Name** field.

5.  In the **Notebook image** section, select **Code Server \| CPU \| Python 3.12** from the **Image selection** dropdown.

    The system automatically selects the image variant that matches your cluster's CPU architecture \(x86\_64, aarch64, ppc64le, or s390x\).

6.  Select a container size from the **Container size** dropdown.

    Container size determines the CPU and memory resources allocated to your workbench. Choose a size based on your anticipated workload.

7.  In the **Cluster storage** section, either select an existing persistent volume claim or create a new one.

    Persistent storage preserves your code files and data across workbench restarts. Packages installed at runtime are not automatically persisted and must be reinstalled if you stop and restart the workbench.

8.  Optionally, configure environment variables or data connections as needed.

9.  Click **Create workbench**.

    The workbench appears in the workbenches list with a status indicator. The status changes from "Starting" to "Running" when the workbench is ready.

10. When the status shows "Running", click **Open** to access the code-server interface.

11. Verify the Python version and terminal access.

    1.  In code-server, open a new terminal by clicking **Terminal** &gt; **New Terminal**.

    2.  Run the following command:

        ```terminal
        $ python --version
        ```


    The output shows Python 3.12.x.

12. Test Python code execution.

    1.  Create a new Python file by clicking **File** &gt; **New File**.

    2.  Add the following code:

        ```python
        print("Hello from Code Server CPU")
        ```

    3.  Right-click in the editor and select **Run Python File in Terminal**.


    The terminal displays the output message.

13. Verify debugging capabilities.

    The Python extension is pre-installed and provides debugging support. You can set breakpoints and use the debugging panel to step through code.


## Verification

Your Code Server CPU workbench is running and ready for development. You can write Python scripts, install additional packages using pip, execute notebooks using code-server's notebook support, and use integrated debugging tools.
