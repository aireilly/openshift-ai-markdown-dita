---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a custom image from a default OpenShift AI image {#creating-a-custom-image-from-default-image}

After Red Hat OpenShift AI is installed on a cluster, you can find the default workbench images in the OpenShift console, under **Builds** → **ImageStreams** for the `redhat-ods-applications` project.

## Prerequisites

-   You know which default image you want to use as the base for your custom image.

    !!! important
        If you want to create a custom Elyra-compatible image, the base image must be an OpenShift AI image that contains the Elyra extension.

    See [Supported Configurations for 3.x](https://access.redhat.com/articles/rhoai-supported-configs-3.x) for a list of the OpenShift AI default workbench images and their preinstalled packages.

-   You have `cluster-admin` access to the OpenShift console for the cluster where OpenShift AI is installed.

## About this task

You can create a custom image by adding OS packages or applications to a default OpenShift AI image.

## Procedure

1.  Obtain the location of the default image that you want to use as the base for your custom image.

    1.  In the OpenShift console, select **Builds** → **ImageStreams**.

    2.  Select the **redhat-ods-applications** project.

    3.  From the list of installed imagestreams, click the name of the image that you want to use as the base for your custom image. For example, click **pytorch**.

    4.  On the ImageStream details page, click **YAML**.

    5.  In the `spec:tags` section, find the tag for the version of the image that you want to use.

        The location of the original image is shown in the tag’s `from:name` section, for example:

        `name: 'quay.io/modh/odh-pytorch-notebook@sha256:b68e0192abf7d…'`

    6.  Copy this location for use in your custom image.

2.  Create a standard Containerfile or Dockerfile.

3.  For the `FROM` instruction, specify the base image location that you copied in Step 1, for example:

    `FROM quay.io/modh/odh-pytorch-notebook@sha256:b68e0…`

4.  Optional: Install OS images:

    1.  Switch to `USER 0` \(USER 0 is required to install OS packages\).

    2.  Install the packages.

    3.  Switch back to `USER 1001`.

        The following example creates a custom workbench image that adds Java to the default PyTorch image:

        ```
         FROM quay.io/modh/odh-pytorch-notebook@sha256:b68e0…
        
         USER 0
        
         RUN INSTALL_PKGS="java-11-openjdk java-11-openjdk-devel" && \
            dnf install -y --setopt=tsflags=nodocs $INSTALL_PKGS && \
            dnf -y clean all --enablerepo='*'
        
         USER 1001
        ```

        !!! important
            To use the `dnf install` command, you must have an active RHEL AI 3 subscription and active Red Hat Enterprise Linux EUS subscription with active RHEL packages.

5.  Optional: Add Python packages:

    1.  Specify `USER 1001`.

    2.  Copy the `requirements.txt` file.

    3.  Install the packages.

        The following example installs packages from the `requirements.txt` file in the default PyTorch image:

        ```
         FROM quay.io/modh/odh-pytorch-notebook@sha256:b68e0…
        
         USER 1001
        
         COPY requirements.txt ./requirements.txt
        
         RUN pip install -r requirements.txt
        ```

6.  Build the image file. For example, you can use `podman build` locally where the image file is located and then push the image to a registry that is accessible to OpenShift AI:

    ```
    $ podman build -t my-registry/my-custom-image:0.0.1 .
    $ podman push my-registry/my-custom-image:0.0.1
    ```

    Alternatively, you can leverage OpenShift’s image build capabilities by using [BuildConfig](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/builds_using_buildconfig/understanding-buildconfigs).
