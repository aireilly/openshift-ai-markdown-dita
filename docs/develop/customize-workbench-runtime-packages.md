---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Customize minimal workbench images with runtime package installation {#customize-workbench-runtime-packages}

You can install Python packages at runtime in Jupyter CPU universal and Code Server CPU workbenches using pip for quick customization and exploration.

## Prerequisites

-   A workbench using the Jupyter CPU universal or Code Server CPU image is running.
-   You have terminal access in the workbench.

## About this task

Runtime package installation lets you quickly add libraries to your minimal workbench environment without building custom images. This approach works well for exploration, prototyping, and installing packages for individual projects. Packages installed at runtime are not persistent across workbench recreation: if you stop and delete the workbench, you must reinstall packages when you create a new one.

For production workflows or team environments where you need consistent, persistent environments, build custom images from the minimal base instead.

## Procedure

1.  Open a terminal in your workbench.

    -   In Jupyter CPU universal workbenches: Click **File** &gt; **New** &gt; **Terminal**
    -   In Code Server CPU workbenches: Click **Terminal** &gt; **New Terminal**
2.  Install packages using pip.

    For example, to install PyTorch:

    ```terminal
    $ pip install torch torchvision
    ```

    Or to install TensorFlow:

    ```terminal
    $ pip install tensorflow
    ```

    Or to install scikit-learn and pandas:

    ```terminal
    $ pip install scikit-learn pandas matplotlib
    ```

3.  Verify the installation.

    1.  In a Python environment, import the package:

        ```python
        import torch
        print(torch.__version__)
        ```


    The package version is displayed, confirming successful installation.

4.  For multiple packages, create a requirements file and install from it.

    Create a file named `requirements.txt` with your package list:

    ```text
    torch==2.1.0
    torchvision==0.16.0
    numpy==1.24.3
    pandas==2.0.3
    matplotlib==3.7.2
    ```

    Install all packages at once:

    ```terminal
    $ pip install -r requirements.txt
    ```


## Verification

The packages are installed and available for use in your workbench. You can import them in notebooks, scripts, and interactive Python sessions.

## Next steps

Packages installed at runtime persist only while the workbench pod is running. If you stop and restart the workbench, the packages remain available. If you delete and recreate the workbench, you must reinstall the packages.

For persistent, reproducible environments, build a custom workbench image with your required packages pre-installed.
