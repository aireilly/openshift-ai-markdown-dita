---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable the NVIDIA NIM model serving platform {#enabling-the-nvidia-nim-model-serving-platform}

As an OpenShift AI administrator, you can use the Red Hat OpenShift AI dashboard to enable the NVIDIA NIM model serving platform.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   You have enabled the model serving platform. You do not need to enable a preinstalled runtime. For more information about enabling the model serving platform, see [Enabling the model serving platform](enabling-the-model-serving-platform.md).
-   The `disableNIMModelServing` dashboard configuration option is set to `false`.

    For more information about setting dashboard configuration options, see [Customize the dashboard configuration](../configure/customizing-the-dashboard.md).

-   You have enabled GPU support in OpenShift AI. This includes installing the Node Feature Discovery Operator and NVIDIA GPU Operator. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enable NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).
-   You have an NVIDIA Cloud Account \(NCA\) and can access the NVIDIA GPU Cloud \(NGC\) portal. For more information, see [NVIDIA GPU Cloud user guide](https://docs.nvidia.com/ngc/gpu-cloud/ngc-user-guide/index.html).
-   Your NCA account is associated with the NVIDIA AI Enterprise Viewer role.
-   You have generated a personal API key on the NGC portal. For more information, see [Generating a Personal API Key](https://docs.nvidia.com/ngc/gpu-cloud/ngc-user-guide/index.html#generating-personal-api-key).

## About this task

!!! note
    If you previously enabled the **NVIDIA NIM model serving platform** in OpenShift AI, and then upgraded to a newer version, re-enter your NVIDIA personal API key to re-enable the NVIDIA NIM model serving platform.

## Procedure

1.  In the left menu of the OpenShift AI dashboard, click **Applications** → **Explore**.

2.  On the **Explore** page, find the **NVIDIA NIM** tile.

3.  Click **Enable** on the application tile.

4.  Enter your personal API key and then click **Submit**.


## Verification

-   The NVIDIA NIM application that you enabled is displayed on the **Enabled** page.
