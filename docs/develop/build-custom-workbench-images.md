---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Build custom workbench images from minimal base images {#build-custom-workbench-images}

You can build custom workbench images from the Jupyter CPU universal or Code Server CPU base images to create persistent, reproducible environments with pre-installed packages.

## Prerequisites

-   You have access to a container image registry.
-   Docker or Podman is installed on your build system.
-   You are logged in to the Red Hat OpenShift AI dashboard with administrator privileges to import custom notebook images.

## About this task

Building custom images from minimal base images gives you persistent, version-controlled environments that you can share across teams. This approach is recommended for production workflows, team standardization, and any scenario where you need consistent package sets across multiple workbenches.

Custom images built from the Jupyter CPU universal or Code Server CPU base images include all the functionality of the base image plus your additional packages, ensuring compatibility with Red Hat OpenShift AI workbench features.

## Procedure

1.  Create a requirements file listing your Python packages.

    Create a file named `requirements.txt` with your package dependencies:

    ```text
    torch==2.1.0
    torchvision==0.16.0
    transformers==4.35.0
    datasets==2.14.0
    accelerate==0.24.0
    ```

2.  Create a Dockerfile that extends the minimal base image.

    For a Jupyter CPU universal base:

    ```docker
    FROM registry.redhat.io/rhoai/jupyter-universal-notebook:3.6
    USER root
    COPY requirements.txt /tmp/requirements.txt
    RUN pip install --no-cache-dir -r /tmp/requirements.txt && \
        rm /tmp/requirements.txt
    USER 1001
    ```

    For a Code Server CPU base:

    ```docker
    FROM registry.redhat.io/rhoai/code-server-cpu:3.6
    USER root
    COPY requirements.txt /tmp/requirements.txt
    RUN pip install --no-cache-dir -r /tmp/requirements.txt && \
        rm /tmp/requirements.txt
    USER 1001
    ```

    !!! note
        The Dockerfile switches to the root user to install packages, then switches back to user 1001 to match OpenShift security requirements.

3.  Build the custom image.

    ```terminal
    $ podman build -t your-registry/custom-workbench:latest .
    ```

    Replace *your-registry* with your container registry URL and *custom-workbench* with your image name.

4.  Push the image to your registry.

    ```terminal
    $ podman push your-registry/custom-workbench:latest
    ```

5.  In the Red Hat OpenShift AI dashboard, navigate to **Settings** &gt; **Notebook images**.

6.  Click **Import new image**.

7.  Complete the import form.

    -   **Repository**: Enter `your-registry/custom-workbench`
    -   **Name**: Enter a display name for the image
    -   **Description**: Describe the image and its pre-installed packages
    -   **Software**: List key packages \(for example, PyTorch 2.1.0, Transformers 4.35.0\)
8.  Click **Import**.

    The custom image appears in the notebook images list and becomes available in the workbench creation dropdown.

9.  Test the custom image by creating a new workbench.

    1.  Navigate to a data science project and create a new workbench.

    2.  Select your custom image from the **Image selection** dropdown.

    3.  Complete the workbench creation and launch the workbench.

    4.  Verify that your packages are pre-installed:

        ```python
        import torch
        import transformers
        print(f"PyTorch: {torch.__version__}")
        print(f"Transformers: {transformers.__version__}")
        ```


    The packages are available without additional installation steps.


## Verification

Your custom workbench image is built, imported, and available for creating workbenches. Users can now create workbenches with your pre-configured environment without installing packages at runtime.
