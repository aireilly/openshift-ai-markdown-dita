---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Activate the OGX Operator {#activating-the-ogx-operator}

You can activate the OGX Operator on your OpenShift cluster by setting its `managementState` to `Managed` in the OpenShift AI Operator `DataScienceCluster` custom resource \(CR\). You can edit the CR in the OpenShift web console or by using the OpenShift CLI \(`oc`\).

## Prerequisites

-   You have installed OpenShift 4.19 or newer.
-   You have cluster administrator privileges.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have installed the Red Hat OpenShift AI Operator on your cluster.
-   You have a `DataScienceCluster` custom resource in your environment; the default is `default-dsc`.
-   Your infrastructure supports GPU-enabled instance types, for example, `g4dn.xlarge` on AWS.
-   You have enabled GPU support in OpenShift AI, including installing the Node Feature Discovery Operator and NVIDIA GPU Operator. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enabling NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).
-   You have created a `NodeFeatureDiscovery` resource instance on your cluster, as described in [Installing the Node Feature Discovery Operator and creating a NodeFeatureDiscovery instance](https://docs.nvidia.com/datacenter/cloud-native/openshift/latest/install-nfd.html#Procedure) in the NVIDIA documentation.
-   You have created a `ClusterPolicy` resource instance with default values on your cluster, as described in [Creating the ClusterPolicy instance](https://docs.nvidia.com/datacenter/cloud-native/openshift/latest/install-gpu-ocp.html#create-the-clusterpolicy-instance) in the NVIDIA documentation.

!!! note
    For IBM Power \(`ppc64le`\) and IBM Z and IBM LinuxONE \(`s390x`\), CPU-only deployments are fully supported.

## About this task

Setting `managementState` to `Managed` enables Llama-based model serving without reinstalling or directly editing Operator subscriptions.

!!! note
    As an alternative to following the steps in this procedure, you can activate the OGX Operator from the OpenShift CLI \(`oc`\) by running the following command:

    ```
    $ oc patch datasciencecluster <name> --type='merge' -p '{"spec":{"components":{"ogx":{"managementState":"Managed"}}}}'
    ```

    Replace *&lt;name&gt;* with your `DataScienceCluster` name, for example, `default-dsc`.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Click the **Red Hat OpenShift AI Operator** to open its details.

4.  Click the **Data Science Cluster** tab.

5.  On the **DataScienceClusters** page, click the `default-dsc` object.

6.  Click the **YAML** tab.

    An embedded YAML editor opens, displaying the configuration for the `DataScienceCluster` custom resource.

7.  In the YAML editor, locate the `spec.components` section. If the `ogx` field does not exist, add it. Then, set the `managementState` field to `Managed`:

    ```yaml
    spec:
      components:
        ogx:
          managementState: Managed
    ```

8.  Click **Save** to apply your changes.


## Verification

After you activate the OGX Operator, verify that it is running in your cluster:

1.  In the OpenShift web console, click **Workloads** → **Pods**.
2.  From the **Project** list, select the **`redhat-ods-applications`** namespace.
3.  Confirm that a pod with the label `name=ogx-k8s-operator` is displayed and has a status of **Running**.
