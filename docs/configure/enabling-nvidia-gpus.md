---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable NVIDIA GPUs {#enabling-nvidia-gpus}

Before you can use NVIDIA GPUs in OpenShift AI, you must install the NVIDIA GPU Operator.

## Prerequisites

-   You have logged in to your OpenShift cluster.
-   You have the `cluster-admin` role in your OpenShift cluster.
-   You have installed an NVIDIA GPU and confirmed that it is detected in your environment.

    !!! note
        On OpenShift 4.21 and later, the OLMv1 catalog is enabled by default as a Technology Preview feature. When installing Operators, such as the Node Feature Discovery \(NFD\) Operator or the NVIDIA GPU Operator from OperatorHub, you might be redirected to a `ClusterExtensions` page instead of the standard installation form. To restore the standard installation experience, disable the OLMv1 catalog before proceeding with the installation steps below. For more information, see *Troubleshooting common installation problems* in the Additional Resources section.


## About this task

!!! note
    If you are using OpenShift AI in a disconnected self-managed environment, see *Enabling accelerators* in the Additional Resources section instead.

## Procedure

1.  To enable GPU support on an OpenShift cluster:

    -   For a connected environment, follow the instructions in *NVIDIA GPU Operator on Red Hat OpenShift Container Platform* NVIDIA documentation that is listed in the Additional Resources section.
    -   For a disconnected or airgapped environment, follow the instructions in the *Deploy GPU Operators in a disconnected or airgapped environment* NVIDIA documentation that is listed in the Additional Resources section.

    !!! important
        After you install the Node Feature Discovery \(NFD\) Operator, you must create an instance of NodeFeatureDiscovery. In addition, after you install the NVIDIA GPU Operator, you must create a ClusterPolicy and populate it with default values.

2.  Delete the **migration-gpu-status** ConfigMap.

    1.  In the OpenShift web console, switch to the **Administrator** perspective.

    2.  Set the **Project** to **All Projects** or **redhat-ods-applications** to ensure you can see the appropriate ConfigMap.

    3.  Search for the **migration-gpu-status** ConfigMap.

    4.  Click the action menu \(⋮\) and select **Delete ConfigMap** from the list.

        The **Delete ConfigMap** dialog opens.

    5.  Inspect the dialog and confirm that you are deleting the correct ConfigMap.

    6.  Click **Delete**.

3.  Restart the dashboard replicaset.

    1.  In the OpenShift web console, switch to the **Administrator** perspective.

    2.  Click **Workloads** → **Deployments**.

    3.  Set the **Project** to **All Projects** or **`redhat-ods-applications`** to ensure you can see the appropriate deployment.

    4.  Search for the **rhods-dashboard** deployment.

    5.  Click the action menu \(⋮\) and select **Restart Rollout** from the list.

    6.  Wait until the **Status** column indicates that all pods in the rollout have fully restarted.


## Verification

-   The reset **migration-gpu-status** instance is no longer present on the **Instances** tab on the `HardwareProfile` custom resource definition \(CRD\) details page.
    1.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

        -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
        -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
    2.  Confirm that the following Operators appear:
        -   NVIDIA GPU
        -   Node Feature Discovery \(NFD\)
        -   Kernel Module Management \(KMM\)
-   The GPU is correctly detected a few minutes after full installation of the Node Feature Discovery \(NFD\) and NVIDIA GPU Operators. The OpenShift CLI \(`oc`\) displays the appropriate output for the GPU worker node. For example:

    ```
    # Expected output when the GPU is detected properly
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


!!! note
    In OpenShift AI, Red Hat supports the use of accelerators within the same cluster only.

    Starting from Red Hat OpenShift AI 2.19, Red Hat supports remote direct memory access \(RDMA\) for NVIDIA GPUs only, enabling them to communicate directly with each other by using NVIDIA GPUDirect RDMA across either Ethernet or InfiniBand networks.

After installing the NVIDIA GPU Operator, create a hardware profile as described in *Working with hardware profiles*.

## Additional resources

-   [Enable accelerators](../install/enabling-accelerators.md)
-   [Troubleshooting reference: Installation](../install/troubleshooting-common-installation-problems.md)
-   [NVIDIA GPU Operator on Red Hat OpenShift Container Platform](https://docs.nvidia.com/datacenter/cloud-native/openshift/latest/index.html)
-   [Deploy GPU Operators in a disconnected or airgapped environment](https://docs.nvidia.com/datacenter/cloud-native/openshift/latest/mirror-gpu-ocp-disconnected.html)
-   [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/#working-with-hardware-profiles_accelerators)
