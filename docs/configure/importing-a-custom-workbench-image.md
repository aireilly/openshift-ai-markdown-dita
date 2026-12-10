---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Import a custom workbench image {#importing-a-custom-workbench-image}

In addition to workbench images provided and supported by Red Hat and independent software vendors \(ISVs\), you can import custom workbench images that cater to your project’s specific requirements.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   Your custom image exists in an image registry that is accessible to OpenShift AI.
-   The **Settings** → **Environment setup** → **Workbench images** dashboard navigation menu item is enabled, as described in [Enabling custom workbench images in OpenShift AI](enabling-custom-images.md).
-   If you want to associate an accelerator with the custom image that you want to import, you know the accelerator’s identifier - the unique string that identifies the hardware accelerator. You must also have enabled GPU support in OpenShift AI. This includes installing the Node Feature Discovery Operator and NVIDIA GPU Operator. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enabling NVIDIA GPUs](enabling-nvidia-gpus.md).

## About this task

You must import it so that your OpenShift AI users \(data scientists\) can access it when they create a project workbench.

Red Hat supports importing custom workbench images into OpenShift AI but does not support the contents of custom images. You are responsible for ensuring that your custom images produce usable workbenches.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Environment setup** → **Workbench images**.

    The **Workbench images** page opens.

    To manage the visibility of pre-installed workbench images, see [Hiding and showing pre-installed workbench images](hiding-and-showing-preinstalled-workbench-images.md).

2.  Optional: To associate an accelerator, click **Create profile** on the image row. If the image does not contain an accelerator identifier, configure one manually before creating the profile.

3.  Click **Import new image**.

    The **Import workbench image** dialog opens.

4.  In the **Image location** field, enter the URL of the repository containing the image. For example: `quay.io/my-repo/my-image:tag`, `quay.io/my-repo/my-image@sha256:xxxxxxxxxxxxx`, or `docker.io/my-repo/my-image:tag`.

5.  In the **Name** field, enter an appropriate name for the image.

6.  Optional: In the **Description** field, enter a description for the image.

7.  Optional: From the **Hardware profile identifier** list, select one or more identifiers to set the recommended hardware profiles for the image.

8.  Optional: Add software to the image. After the import has completed, the software is added to the image’s metadata and displayed on the workbench creation page.

    1.  Click the **Software** tab.

    2.  Click the **Add software** button.

    3.  Click **Edit** \(![The Edit icon](../images/rhoai-edit-icon.png)\).

    4.  Enter the software name.

    5.  Enter the software version.

    6.  Click **Confirm** \(![The Confirm icon](../images/rhoai-confirm-entry-icon.png)\) to confirm your entry.

    7.  To add additional software, click **Add software**, complete the relevant fields, and confirm your entry.

9.  Optional: Add packages to the workbench images.

    1.  Click the **Packages** tab.

    2.  Click the **Add package** button.

    3.  Click **Edit** \(![The Edit icon](../images/rhoai-edit-icon.png)\).

    4.  In the **Packages** field, enter the package name.

    5.  Enter the package **Version**. For example, type `3.16.7`.

    6.  Click **Confirm** \(![The Confirm icon](../images/rhoai-confirm-entry-icon.png)\) to confirm your entry.

    7.  To add an additional package, click **Add package**, complete the relevant fields, and confirm your entry.

10. Click **Import**.


## Verification

-   The image that you imported is displayed in the table on the **Workbench images** page, alongside any pre-installed images.
-   Your custom image is available for selection when a user creates a workbench.

## Additional resources

-   [Managing image streams](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/images/managing-image-streams)
-   [Understanding build configurations](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/builds_using_buildconfig/understanding-buildconfigs)
