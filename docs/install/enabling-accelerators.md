---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable accelerators {#enabling-accelerators}

You can enable accelerators, such as NVIDIA GPUs, Intel Gaudi AI accelerators, and AMD GPUs, to support compute-intensive workloads in OpenShift AI.

## Prerequisites

-   You have logged in to your OpenShift cluster.
-   You have the `cluster-admin` role in your OpenShift cluster.
-   You have installed an accelerator and confirmed that it is detected in your environment.

## About this task

Before you can use an accelerator in OpenShift AI, you must install the relevant software components. The installation process varies based on the accelerator type.

## Procedure

1.  Follow the appropriate documentation to enable your accelerator:

    -   **NVIDIA GPUs**: See [Enabling NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).
    -   **Intel Gaudi AI accelerators**: See [Enabling Intel Gaudi AI accelerators](../configure/intel-gaudi-ai-accelerator-integration.md).
    -   **AMD GPUs**: See [Enabling AMD GPUs](../configure/amd-gpu-integration.md).
    -   **IBM Spyre**: See [Enabling IBM Spyre accelerators](../configure/enabling-ibm-spyre.md).
2.  After installing your accelerator, create a hardware profile as described in: [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).


## Verification

1.  In the OpenShift web console, go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
2.  Confirm that the following Operators appear:
    -   The Operator for your accelerator
    -   Node Feature Discovery \(NFD\)
    -   Kernel Module Management \(KMM\)
3.  Confirm that the accelerator is correctly detected a few minutes after full installation of the Node Feature Discovery \(NFD\) and the relevant accelerator Operator. The OpenShift CLI \(`oc`\) displays the appropriate output for the GPU worker nodes with accelerator cards. For example, here is output confirming that an NVIDIA GPU is detected:

    ```
    # Expected output when the accelerator is detected correctly
    oc describe node <node name>
    ...
    Capacity:
      cpu:                4
      ephemeral-storage:  313981932Ki
      hugepages-1Gi:      0
      hugepages-2Mi:      0
      memory:             16076568Ki
      nvidia.com/gpu:     1
      pods:               250
    Allocatable:
      cpu:                3920m
      ephemeral-storage:  288292006229
      hugepages-1Gi:      0
      hugepages-2Mi:      0
      memory:             12828440Ki
      nvidia.com/gpu:     1
      pods:               250
    ```
