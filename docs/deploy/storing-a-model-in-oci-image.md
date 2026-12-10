---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Store a model in an OCI image {#storing-a-model-in-oci-image}

You can store a model in an OCI image. The following procedure uses the example of storing a MobileNet v2-7 model in ONNX format.

## Prerequisites

-   You have a model in the ONNX format. The example in this procedure uses the MobileNet v2-7 model in ONNX format.
-   You have installed the Podman tool.

## Procedure

1.  In a terminal window on your local machine, create a temporary directory for storing both the model and the support files that you need to create the OCI image:

    ```
    cd $(mktemp -d)
    ```

2.  Create a `models` folder inside the temporary directory:

    ```
    mkdir -p models/1
    ```

    !!! note
        This example command specifies the subdirectory `1` because OpenVINO requires numbered subdirectories for model versioning. If you are not using OpenVINO, you do not need to create the `1` subdirectory to use OCI container images.

3.  Download the model and support files:

    ```
    DOWNLOAD_URL=https://github.com/onnx/models/raw/main/validated/vision/classification/mobilenet/model/mobilenetv2-7.onnx
    curl -L $DOWNLOAD_URL -O --output-dir models/1/
    ```

4.  Use the `tree` command to confirm that the model files are located in the directory structure as expected:

    ```
    tree
    ```

    The `tree` command should return a directory structure similar to the following example:

    ```
    .
    ├── Containerfile
    └── models
        └── 1
            └── mobilenetv2-7.onnx
    ```

5.  Create a Docker file named `Containerfile`:

    !!! note
        -   Specify a base image that provides a shell. In the following example, `ubi9-micro` is the base container image. You cannot specify an empty image that does not provide a shell, such as `scratch`, because KServe uses the shell to ensure the model files are accessible to the model server.
        -   Change the ownership of the copied model files and grant read permissions to the root group to ensure that the model server can access the files. OpenShift runs containers with a random user ID and the root group ID.

    ```
    FROM registry.access.redhat.com/ubi9/ubi-micro:latest
    COPY --chown=0:0 models /models
    RUN chmod -R a=rX /models
    +
    
    # nobody user
    USER 65534
    ```

6.  Use `podman build` commands to create the OCI container image and upload it to a registry. The following commands use Quay as the registry.

    !!! note
        If your repository is private, ensure that you are authenticated to the registry before uploading your container image.

    ```
    podman build --format=oci -t quay.io/<user_name>/<repository_name>:<tag_name> .
    podman push quay.io/<user_name>/<repository_name>:<tag_name>
    ```
