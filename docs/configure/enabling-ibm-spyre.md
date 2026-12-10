---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable IBM Spyre {#enabling-ibm-spyre}

Before you can use IBM Spyre AI accelerators in OpenShift AI, you must install the Spyre Operator.

## Prerequisites

-   You have logged in to the OpenShift cluster.
-   You have the `cluster-admin` role in the OpenShift cluster.
-   Your worker nodes equipped with IBM Spyre accelerators meet the following hardware requirements:
    -   A minimum of 512 GB of RAM.
    -   A minimum of 500 GB of local disk space.
-   You have configured the IBM Spyre accelerators and verified that the cluster detects them.
-   You have applied the required `MachineConfig` objects as described in [Specifying IBM Spyre `MachineConfigs`](https://github.com/IBM/spyre-operator-power-docs/blob/main/docs/intro/hardware-requirements.md).

## Procedure

1.  To enable IBM Spyre support on an OpenShift cluster, follow the instructions in [IBM Spyre accelerator on Red Hat OpenShift Container Platform](https://github.com/ibm/spyre-operator-power-docs) in the IBM documentation.

2.  After you install the Node Feature Discovery \(NFD\) Operator, create a `NodeFeatureDiscovery` instance.

3.  After you install the IBM Spyre Operator, create a `SpyreClusterPolicy` instance and populate it with default values.

4.  To use the default scheduler for IBM Spyre workloads, remove the `externalDeviceReservation` field from the `SpyreClusterPolicy` object under the `spec.experimentalMode` section.

5.  Create a hardware profile for the IBM Spyre accelerators. For more information, see [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/#working-with-hardware-profiles_accelerators).


## Verification

1.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
2.  Verify that the following operators appear with a status of `Succeeded`:
    -   **IBM Spyre Operator**
    -   **Node Feature Discovery \(NFD\)**
    -   **cert-manager Operator for Red Hat OpenShift**
    -   **Secondary Scheduler Operator**
3.  Verify that the cluster detects the IBM Spyre accelerators.

    Wait a few minutes after the installation completes, and then run the following command to describe a worker node:

    ```terminal
    $ oc describe node <node_name>
    ```

4.  In the `Capacity` section of the output, verify that the `ibm.com` resources appear, similar to the following example:

    ```yaml
    Capacity:
      cpu:                             16
      ephemeral-storage:               523823084Ki
      hugepages-1Gi:                   0
      hugepages-2Mi:                   0
      ibm.com/spyre_pf:                4
      ibm.com/spyre_pf_0481_50_00.0:   1
      ibm.com/spyre_pf_0482_60_00.0:   1
      ibm.com/spyre_pf_0483_70_00.0:   1
      ibm.com/spyre_pf_0484_80_00.0:   0
      ibm.com/spyre_pf_tier0:          3
      ibm.com/spyre_pf_tier1:          3
      ibm.com/spyre_pf_tier2:          3
      memory:                          1038738560Ki
      pods:                            250
    ```
