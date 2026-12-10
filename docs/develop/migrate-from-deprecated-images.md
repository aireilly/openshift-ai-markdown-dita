---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Migrate from deprecated workbench images {#migrate-from-deprecated-images}

You can migrate workbenches from deprecated images to the Jupyter CPU universal or Code Server CPU minimal images to continue receiving security updates and feature enhancements.

## Prerequisites

-   You have a workbench using a deprecated image \(Jupyter TrustyAI CPU, Jupyter PyTorch ROCm, Jupyter TensorFlow ROCm, Runtime PyTorch ROCm, or Runtime TensorFlow ROCm\).
-   You are logged in to the Red Hat OpenShift AI dashboard.

## About this task

Red Hat OpenShift AI 3.6 deprecates five workbench images. These images remain functional in version 3.6 but no longer receive security patches. Migrating to the Jupyter CPU universal or Code Server CPU minimal images ensures you receive ongoing updates and access to new features.

You have two migration strategies: install packages at runtime using pip \(quick exploration and prototyping\), or build a custom image with required packages pre-installed \(production workflows and team standardization\).

## Procedure

1.  Identify the deprecated image your workbench uses.

    Navigate to your data science project and click the **Workbenches** tab. Workbenches using deprecated images display a deprecation badge.

2.  Document the packages installed in your current workbench.

    1.  Open a terminal in your existing workbench.

    2.  List installed packages:

        ```terminal
        $ pip list > installed_packages.txt
        ```

    3.  Download the package list to your local system for reference.

3.  Export your notebooks and data from the existing workbench.

    -   Download notebooks and scripts you want to preserve
    -   Verify that persistent storage volumes contain your data
    -   Export any configuration files or custom settings
4.  Choose your replacement image.

    -   Use **Jupyter CPU universal** if you need JupyterLab, Elyra pipeline tools, or Kale integration
    -   Use **Code Server CPU** if you prefer VS Code's development environment
5.  Decide on your migration strategy.

    -   **Runtime customization**: Create a workbench with the minimal image and install packages at runtime using pip. This approach works well for quick migration and exploration.
    -   **Build-time customization**: Build a custom image from the minimal base with your required packages pre-installed. This approach provides persistent, reproducible environments for production workflows.

    {.choices}
6.  For runtime customization, create a workbench with the minimal image.

    1.  In your data science project, click **Create workbench**.

    2.  Select either **Jupyter \| CPU \| Python 3.12** or **Code Server \| CPU \| Python 3.12** from the **Image selection** dropdown.

    3.  Stop the deprecated workbench before proceeding if you plan to use the same persistent storage volume.

        !!! important
            If you use the same persistent volume claim \(PVC\) as your deprecated workbench, stop the deprecated workbench first to avoid two pods attempting to mount the same ReadWriteOnce \(RWO\) PVC simultaneously.

    4.  Use the same persistent storage volume as your previous workbench to preserve your data, or create a new volume.

    5.  Complete the workbench creation and launch the workbench.

    6.  Install required packages using pip:

        ```terminal
        $ pip install torch torchvision tensorflow transformers
        ```

7.  For build-time customization, create a custom image.

    1.  Create a `requirements.txt` file with the packages from your deprecated workbench.

    2.  Write a Dockerfile that extends the Jupyter CPU universal or Code Server CPU base image and installs your packages.

    3.  Build and push the custom image to your registry.

    4.  Import the custom image in the Red Hat OpenShift AI dashboard.

    5.  Create a workbench using your custom image.

8.  Import your notebooks and data into the new workbench.

    Upload the notebooks and configuration files you exported from the deprecated workbench. If you used the same persistent storage volume, your data is already available.

9.  Verify that your notebooks and scripts run correctly in the new environment.

    Test key workflows and confirm that all required packages are available and functioning as expected.

10. After confirming the migration, stop and delete the deprecated workbench.

    Navigate to the **Workbenches** tab, select the deprecated workbench, and click **Delete**. This frees up resources and removes the deprecated environment.


## Verification

Your workbench is migrated from a deprecated image to a supported minimal image. You now receive security updates and can access new features in future releases.
