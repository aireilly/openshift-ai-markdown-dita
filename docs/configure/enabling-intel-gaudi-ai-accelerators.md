---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable Intel Gaudi AI accelerators {#enabling-intel-gaudi-ai-accelerators}

Before you can use Intel Gaudi AI accelerators in OpenShift AI, you must install the required dependencies, deploy the Intel Gaudi Base Operator, and configure the environment.

## Prerequisites

-   You have logged in to OpenShift.
-   You have the `cluster-admin` role in OpenShift.
-   You have installed your Intel Gaudi accelerator and confirmed that it is detected in your environment.
-   Your OpenShift environment supports EC2 DL1 instances if you are running on Amazon Web Services \(AWS\).
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## Procedure

1.  Install the latest version of the Intel Gaudi Base Operator, as described in [Intel Gaudi Base Operator OpenShift installation](https://docs.habana.ai/en/latest/Installation_Guide/Additional_Installation/OpenShift_Installation/index.html).

2.  By default, OpenShift sets a per-pod PID limit of 4096. If your workload requires more processing power, such as when you use multiple Gaudi accelerators or when using vLLM with Ray, you must manually increase the per-pod PID limit to avoid `Resource temporarily unavailable` errors. These errors occur due to PID exhaustion. Red Hat recommends setting this limit to 32768, although values over 20000 are sufficient.

    1.  Run the following command to label the node:

        ```
        oc label node <node_name> custom-kubelet=set-pod-pid-limit-kubelet
        ```

    2.  Optional: To prevent workload distribution on the affected node, you can mark the node as unschedulable and then drain it in preparation for maintenance. For more information, see [Understanding how to evacuate pods on nodes](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/nodes/working-with-nodes#nodes-nodes-working-evacuating_nodes-nodes-working).

    3.  Create a `custom-kubelet-pidslimit.yaml` KubeletConfig resource file with the following content. Set the `PodPidsLimit` value to 32768:

        ```YAML
        apiVersion: machineconfiguration.openshift.io/v1
        kind: KubeletConfig
        metadata:
          name: custom-kubelet-pidslimit
        spec:
          kubeletConfig:
            PodPidsLimit: 32768
          machineConfigPoolSelector:
            matchLabels:
              custom-kubelet: set-pod-pid-limit-kubelet
        ```

    4.  Apply the configuration:

        ```
        oc apply -f custom-kubelet-pidslimit.yaml
        ```

        This operation causes the node to reboot. For more information, see [Understanding node rebooting](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/nodes/working-with-nodes#nodes-nodes-rebooting).

    5.  Optional: If you previously marked the node as unschedulable, you can allow scheduling again after the node reboots.

3.  Create a custom workbench image for Intel Gaudi AI accelerators, as described in [Creating custom workbench images](creating-custom-workbench-images-overview.md).

4.  After installing the Intel Gaudi Base Operator, create a hardware profile, as described in [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/#working-with-hardware-profiles_accelerators).


## Verification

1.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
2.  Confirm that the following Operators appear:
    -   Intel Gaudi Base Operator
    -   Node Feature Discovery \(NFD\)
    -   Kernel Module Management \(KMM\)
