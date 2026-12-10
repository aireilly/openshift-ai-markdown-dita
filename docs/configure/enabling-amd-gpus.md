---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable AMD GPUs {#enabling-amd-gpus}

Before you can use AMD GPUs in OpenShift AI, you must install the required dependencies, deploy the AMD GPU Operator, and configure the environment.

## Prerequisites

-   You have logged in to OpenShift.
-   You have the `cluster-admin` role in OpenShift.
-   You have installed your AMD GPU and confirmed that it is detected in your environment.
-   If you are running OpenShift AI in a public cloud, you have verified that your cloud provider offers instances with AMD GPUs supported by the AMD GPU Operator and ROCm. You can verify instance and VM types and GPU models against the [AMD GPU Operator support matrix](https://instinct.docs.amd.com/projects/gpu-operator/en/latest/index.html#compatibility).

## Procedure

1.  Install the latest version of the AMD GPU Operator, as described in [Install AMD GPU Operator on OpenShift](https://instinct.docs.amd.com/projects/gpu-operator/en/latest/installation/openshift-olm.html).

2.  After installing the AMD GPU Operator, configure the AMD drivers required by the Operator as described in the documentation: [Configure AMD drivers for the GPU Operator](https://instinct.docs.amd.com/projects/gpu-operator/en/latest/drivers/installation.html).

    !!! note
        Alternatively, you can install the AMD GPU Operator from the Red Hat Catalog. For more information, see [Install AMD GPU Operator from Red Hat Catalog](https://catalog.redhat.com/software/container-stacks/detail/6722781e65e61b6d4caccef8?rh-tabs-2b5yslu8z=rh-tab-v8le4ijlp).

3.  After installing the AMD GPU Operator, create a hardware profile, as described in [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/#working-with-hardware-profiles_accelerators).


## Verification

1.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
2.  Confirm that the following Operators appear:
    -   AMD GPU Operator
    -   Node Feature Discovery \(NFD\)
    -   Kernel Module Management \(KMM\)

!!! note
    Ensure that you follow all the steps for proper driver installation and configuration. Incorrect installation or configuration may prevent the AMD GPUs from being recognized or functioning properly.
