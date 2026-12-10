---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure GPU time slicing {#enabling-gpu-time-slicing}

To enable GPU time slicing in OpenShift AI, you must configure the NVIDIA GPU Operator to allow multiple workloads to share a single GPU.

## Prerequisites

-   You have logged in to OpenShift.
-   You have the `cluster-admin` role in OpenShift.
-   You have installed and configured the NVIDIA GPU Operator.
-   The relevant nodes in your deployment contain NVIDIA GPUs.
-   The GPU in your deployment supports time slicing.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## Procedure

1.  Create a config map named `time-slicing-config` in the namespace that is used by the GPU operator. For NVIDIA GPUs, this is the `nvidia-gpu-operator` namespace.

    1.  Log in to the OpenShift web console as a cluster administrator.

    2.  In the **Administrator** perspective, navigate to **Workloads** → **ConfigMaps**.

    3.  On the **ConfigMap** details page, click the **Create Config Map** button.

    4.  On the **Create Config Map** page, for **Configure via**, select **YAML view**.

    5.  In the **Data** field, enter the YAML code for the relevant GPU. Here is an example of a `time-slicing-config` config map for an NVIDIA T4 GPU:

        !!! note
            -   You can change the number of replicas to control the number of GPU slices available for each physical GPU.
            -   Increasing replicas might increase the risk of Out of Memory \(OOM\) errors if workloads exceed available GPU memory.

        ```yaml
        apiVersion: v1
        kind: ConfigMap
        metadata:
          name: time-slicing-config
        data:
          tesla-t4: |-
            version: v1
            flags:
              migStrategy: none
            sharing:
              timeSlicing:
                renameByDefault: false
                failRequestsGreaterThanOne: false
                resources:
                  - name: nvidia.com/gpu
                    replicas: 4
        ```

    6.  Click **Create**.

2.  Update the `gpu-cluster-policy` cluster policy to reference the `time-slicing-config` config map:

    1.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

        <div>

        -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
        -   On OpenShift 4.19, click **Operators** → **Installed Operators**.

        </div>
    2.  Search for the **NVIDIA GPU Operator**, and then click the Operator name to open the Operator details page.

    3.  Click the **ClusterPolicy** tab.

    4.  Select the `gpu-cluster-policy` resource from the list to open the **ClusterPolicy** details page.

    5.  Click the **YAML** tab and update the `spec.devicePlugin` section to reference the `time-slicing-config` config map. Here is an example of a `gpu-cluster-policy` cluster policy for an NVIDIA T4 GPU:

        ```yaml
        apiVersion: nvidia.com/v1
        kind: ClusterPolicy
        metadata:
          name: gpu-cluster-policy
        spec:
            devicePlugin:
              config:
                default: tesla-t4
                name: time-slicing-config
        ```

    6.  Click **Save**.

3.  Label the relevant machine set to apply time slicing:

    1.  In the **Administrator** perspective, navigate to **Compute** → **Machine Sets**.

    2.  Select the machine set for GPU time slicing from the list.

    3.  On the **MachineSet** details page, click the **YAML** tab and update the `spec.template.spec.metadata.labels` section to label the relevant machine set. Here is an example of a machine set with the appropriate machine label for an NVIDIA T4 GPU:

        ```yaml
          spec:
            template:
              spec:
                metadata:
                  labels:
                    nvidia.com/device-plugin.config: tesla-t4
        ```

    4.  Click **Save**.


## Verification

1.  Log in to the OpenShift CLI \(`oc`\).
2.  Verify that you have applied the config map correctly:

    ```sh
    oc get configmap time-slicing-config -n nvidia-gpu-operator -o yaml
    ```

3.  Check that the cluster policy includes the time-slicing configuration:

    ```sh
    oc get clusterpolicy gpu-cluster-policy -o yaml
    ```

4.  Ensure that the label is applied to nodes:

    ```sh
    oc get nodes --show-labels | grep nvidia.com/device-plugin.config
    ```


!!! note
    If workloads do not appear to be sharing the GPU, verify that the NVIDIA device plugin is running and that the correct labels are applied.
