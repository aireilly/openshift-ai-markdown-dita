---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a custom training image {#creating-a-custom-training-image}

You can create a custom training image by adding packages to a base training image.

## Prerequisites

-   You can access the training image that you have chosen to use as the base for your custom image.

    Select the image based on the *image type* \(for example, Ray or Kubeflow Training Operator\), the *accelerator framework* \(for example, CUDA for NVIDIA GPUs, or ROCm for AMD GPUs\), and the *Python version* \(for example, 3.9 or 3.11\).

    The following table shows some example base training images:

    **Example base training images**

    <table>
    <thead>
    <tr><th>Image type</th><th>Accelerator framework</th><th>Python version</th><th>Example base training image</th><th>Preinstalled packages</th></tr>
    </thead>
    <tbody>
    <tr><td><p>Ray</p></td><td><p>CUDA</p></td><td><p>3.9</p></td><td><p><code>ray:2.35.0-py39-cu121</code></p></td><td><p>Ray 2.35.0, Python 3.9, CUDA 12.1</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>CUDA</p></td><td><p>3.11</p></td><td><p><code>ray:2.47.1-py311-cu121</code></p></td><td><p>Ray 2.47.1, Python 3.11, CUDA 12.1</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>CUDA</p></td><td><p>3.11</p></td><td><p><code>ray:2.52.1-py311-cu121</code></p></td><td><p>Ray 2.52.1, Python 3.11, CUDA 12.1</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>CUDA</p></td><td><p>3.12</p></td><td><p><code>ray:2.52.1-py312-cu128</code></p></td><td><p>Ray 2.52.1, Python 3.12, CUDA 12.8</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>CUDA</p></td><td><p>3.12</p></td><td><p><code>ray:2.53.0-py312-cu128</code></p></td><td><p>Ray 2.53.0, Python 3.12, CUDA 12.8</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>CUDA</p></td><td><p>3.12</p></td><td><p><code>ray:2.54.1-py312-cu128</code></p></td><td><p>Ray 2.54.1, Python 3.12, CUDA 12.8</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>ROCm</p></td><td><p>3.9</p></td><td><p><code>ray:2.35.0-py39-rocm62</code></p></td><td><p>Ray 2.35.0, Python 3.9, ROCm 6.2</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>ROCm</p></td><td><p>3.11</p></td><td><p><code>ray:2.47.1-py311-rocm62</code></p></td><td><p>Ray 2.47.1, Python 3.11, ROCm 6.2</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>ROCm</p></td><td><p>3.11</p></td><td><p><code>ray:2.52.1-py311-rocm61</code></p></td><td><p>Ray 2.52.1, Python 3.11, ROCm 6.1</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>ROCm</p></td><td><p>3.12</p></td><td><p><code>ray:2.52.1-py312-rocm62</code></p></td><td><p>Ray 2.52.1, Python 3.12, ROCm 6.2</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>ROCm</p></td><td><p>3.12</p></td><td><p><code>ray:2.53.0-py312-rocm64</code></p></td><td><p>Ray 2.53.0, Python 3.12, ROCm 6.4</p></td></tr>
    <tr><td><p>Ray</p></td><td><p>ROCm</p></td><td><p>3.12</p></td><td><p><code>ray:2.54.1-py312-rocm64</code></p></td><td><p>Ray 2.54.1, Python 3.12, ROCm 6.4</p></td></tr>
    <tr><td><p>Ray Training Hub</p></td><td><p>CUDA</p></td><td><p>3.12</p></td><td><p><code>ray:2.55.1-py312-cu129-th081</code></p></td><td><p>Ray 2.55.1, CUDA 12.9, Python 3.12, Training Hub 0.8.1</p></td></tr>
    <tr><td><p>KFTO</p></td><td><p>CUDA</p></td><td><p>3.11</p></td><td><p><code>training:py311-cuda124-torch28</code></p></td><td><p>Python 3.11, CUDA 12.4, PyTorch 2.8</p></td></tr>
    <tr><td><p>KFTO</p></td><td><p>CUDA</p></td><td><p>3.12</p></td><td><p><code>odh-training-cuda128-torch28-py312-rhel9</code></p></td><td><p>Python 3.12, CUDA 12.8, PyTorch 2.8</p></td></tr>
    <tr><td><p>KFTO</p></td><td><p>ROCm</p></td><td><p>3.12</p></td><td><p><code>odh-training-rocm64-torch28-py312-rhel9</code></p></td><td><p>Python 3.12, ROCm 6.4, PyTorch 2.8</p></td></tr>
    </tbody>
    </table>

    For a complete list of the OpenShift AI base training images and their preinstalled packages, see [Supported Configurations for 3.x](https://access.redhat.com/articles/rhoai-supported-configs-3.x).

-   You have Podman installed in your local environment, and you can access a container registry.

    For more information about Podman and container registries, see [Building, running, and managing containers](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/9/html/building_running_and_managing_containers/index).


## Procedure

1.  In a terminal window, create a directory for your work, and change to that directory.

2.  Set the `IMG` environment variable to the name of your custom image. In the example commands in this section, `my_training_image` is the name of the custom image.

    ```
    export IMG=my_training_image
    ```

3.  Create a file named `Dockerfile` with the following content:

    1.  Use the `FROM` instruction to specify the location of a suitable base training image.

        In the following command, replace `<base-training-image>` with the name of your chosen base training image:

        ```
        FROM quay.io/modh/<base-training-image>
        ```

        Examples:

        ```bash
        FROM quay.io/modh/ray:2.47.1-py311-cu121
        ```

        ```bash
        FROM registry.redhat.io/rhoai/odh-training-rocm64-torch28-py312-rhel9:v3.0
        ```

    2.  Use the `RUN` instruction to install additional packages. You can also add comments to the Dockerfile by prefixing each comment line with a number sign \(`#`\).

        The following example shows how to install a specific version of the Python PyTorch package:

        ```bash
        # Install PyTorch
        RUN python3 -m pip install torch==2.5.1
        ```

4.  Build the image file. Use the `-t` option with the `podman build` command to create an image tag that specifies the custom image name and version, to make it easier to reference and manage the image:

    ```
    podman build -t <custom-image-name>:_<version>_ -f Dockerfile
    ```

    Example:

    ```bash
    podman build -t ${IMG}:0.0.1 -f Dockerfile
    ```

    The build output indicates when the build process is complete.

5.  Display a list of your images:

    ```
    podman images
    ```

    If your new image was created successfully, it is included in the list of images.

6.  Push the image to your container registry:

    ```bash
    podman push ${IMG}:0.0.1
    ```

7.  Optional: Make your new image available to other users, as described in [Pushing an image to the integrated OpenShift image registry](pushing-an-image-to-the-integrated-openshift-image-registry.md).
