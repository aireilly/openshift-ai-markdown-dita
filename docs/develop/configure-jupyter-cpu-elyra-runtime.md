---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the Jupyter CPU universal image as an Elyra pipeline runtime {#configure-jupyter-cpu-elyra-runtime}

You can configure the Jupyter CPU universal image as an Elyra pipeline runtime to ensure consistent package versions between your development workbench and pipeline execution environment.

## Prerequisites

-   A Data Science Pipelines Application is configured in your data science project.
-   A Jupyter CPU universal workbench is running.
-   You have access to the Elyra pipeline editor in JupyterLab.

## About this task

The Jupyter CPU universal image supports dual-mode operation: it runs as both an interactive workbench and an Elyra pipeline runtime. When you use the same image digest for development and execution, you ensure that packages installed in your workbench are available during pipeline runs, eliminating version mismatch issues.

This configuration is particularly useful when you develop and test notebooks in a workbench with specific package versions, then execute those notebooks as pipeline steps without rebuilding a separate runtime image.

## Procedure

1.  In your Jupyter CPU universal workbench, open JupyterLab.

2.  In the JupyterLab sidebar, click the Elyra pipeline editor icon.

3.  Click the **Manage Runtime Images** button.

    This opens the runtime images configuration dialog.

4.  Click **Add** to create a new runtime image entry.

5.  Complete the runtime image form.

    -   **Name**: Enter a descriptive name such as `Jupyter CPU universal runtime`
    -   **Image Name**: Enter `registry.redhat.io/rhoai/runtime-universal:3.6`
    -   **Image Pull Policy**: Select `IfNotPresent`
    !!! note
        The Jupyter CPU universal image is published under two ImageStream names: `jupyter-universal-notebook` for workbench use and `runtime-universal` for pipeline execution. Both names reference the same image digest, ensuring package consistency.

6.  Click **Save**.

    The runtime image is saved and appears in the runtime images list.

7.  Create or open an Elyra pipeline.

8.  Add a notebook node to the pipeline canvas.

9.  Select the notebook node and open its properties panel.

10. In the **Runtime Image** dropdown, select **Jupyter CPU universal runtime**.

11. Save the pipeline and submit it for execution.

    Click the **Run Pipeline** button and select your Data Science Pipelines Application as the runtime platform.

12. Monitor the pipeline execution.

    Navigate to the **Data Science Pipelines** section of your project to view pipeline runs and logs.

    The pipeline runs using the Jupyter CPU universal runtime image, executing your notebooks with the same base environment and packages available in your workbench.


## Verification

The Jupyter CPU universal image is configured as an Elyra pipeline runtime. Your pipelines execute in the same environment you use for development, ensuring package consistency and reducing environment-related failures.

## Next steps

If you install additional packages in your workbench at runtime, consider building a custom image from the Jupyter CPU universal base that includes those packages. Then configure the custom image as your Elyra runtime to maintain consistency across development and execution.
