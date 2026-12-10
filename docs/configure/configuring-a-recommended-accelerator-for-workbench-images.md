---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure a recommended accelerator for workbench images {#configuring-a-recommended-accelerator-for-workbench-images}

To help you indicate the most suitable accelerators to your data scientists, you can configure a recommended tag to appear on the dashboard.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   You have existing workbench images in your deployment.
-   You have enabled GPU support in OpenShift AI. This includes installing the Node Feature Discovery Operator and NVIDIA GPU Operator. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enabling NVIDIA GPUs](enabling-nvidia-gpus.md).

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Environment setup** → **Workbench images**.

    The **Workbench images** page opens. Previously imported workbench images are displayed.

2.  Click the action menu \(⋮\) and select **Edit** from the list.

    The **Update workbench image** dialog opens.

3.  From the **Accelerator identifier** list, select an identifier to set its accelerator as recommended with the workbench image. If the workbench image contains only one accelerator identifier, the identifier name displays by default.

4.  Click **Update**.

    !!! note
        If you have already configured an accelerator identifier for a workbench image, you can specify a recommended accelerator for the workbench image by creating a hardware profile. To do this, click **Create profile** on the row containing the workbench image and complete the relevant fields. If the workbench image does not contain an accelerator identifier, you must manually configure one before creating an associated hardware profile.


## Verification

-   When your data scientists select an accelerator with a specific workbench image, a tag is displayed next to the corresponding accelerator indicating its compatibility.
