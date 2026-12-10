---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure quota management for distributed workloads {#configuring-quota-management-for-distributed-workloads}

Configure quotas for distributed workloads by creating Kueue resources. Quotas ensure that you can share resources between several projects.

## Prerequisites

-   You have logged in to OpenShift with the `cluster-admin` role.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have installed and activated the Red Hat build of Kueue Operator as described in [Configure workload management with Kueue](configuring-workload-management-with-kueue.md).
-   You have installed the required distributed workloads components as described in [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md) \(for disconnected environments, see [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md)\).
-   You have created a project that contains a workbench, and the workbench is running a default workbench image that contains the CodeFlare SDK, for example, the **Standard Data Science** workbench. For information about how to create a project, see [Create a project](../develop/creating-a-project.md).
-   You have sufficient resources. In addition to the base OpenShift AI resources, you need 1.6 vCPU and 2 GiB memory to deploy the distributed workloads infrastructure.
-   The resources are physically available in the cluster. For more information about Kueue resources, see the [Red Hat build of Kueue documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue).
-   If you want to use graphics processing units \(GPUs\), you have enabled GPU support in OpenShift AI. If you use NVIDIA GPUs, see [Enable NVIDIA GPUs](../configure/enabling-nvidia-gpus.md). If you use AMD GPUs, see [AMD GPU integration](../configure/amd-gpu-integration.md).

    !!! note
        In OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/>, Red Hat supports only NVIDIA GPU accelerators and AMD GPU accelerators for distributed workloads.


## Procedure

1.  In a terminal window, if you are not already logged in to your OpenShift cluster as a cluster administrator, log in to the OpenShift CLI \(`oc`\) as shown in the following example:

    ```terminal
    $ oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Verify that a resource flavor exists or create a custom one, as follows:

    1.  Check whether a `ResourceFlavor` already exists:

        ```terminal
        $ oc get resourceflavors
        ```

    2.  If a `ResourceFlavor` already exists and you need to modify it, edit it in place:

        ```terminal
        $ oc edit resourceflavor <existing_resourceflavor_name>
        ```

    3.  If a `ResourceFlavor` does not exist or you want a custom one, create a file called `default_flavor.yaml` and populate it with the following content:

        **Empty Kueue resource flavor**

        ```yaml
        apiVersion: kueue.x-k8s.io/v1beta1
        kind: ResourceFlavor
        metadata:
          name: <example_resource_flavor>
        ```

        For more examples, see [Example Kueue resource configurations for distributed workloads](ref-example-kueue-resource-configurations.md).

    4.  Perform one of the following actions:

        <div>

        -   If you are modifying the existing resource flavor, save the changes.
        -   If you are creating a new resource flavor, apply the configuration to create the `ResourceFlavor` object:

            ```terminal
            $ oc apply -f default_flavor.yaml
            ```

        </div>

3.  Verify that a default cluster queue exists or create a custom one, as follows:

    !!! note
        If `autoCreateQueues` is set to `true` in the `DataScienceCluster` resource, the Operator automatically creates a default cluster queue when the Kueue integration is activated. You can verify and modify the default cluster queue, or create a custom one. If `autoCreateQueues` is `false` or is omitted, no Operator-managed cluster queue is created, and you must create one manually.

    1.  Check whether a `ClusterQueue` already exists:

        ```terminal
        $ oc get clusterqueues
        ```

    2.  If a `ClusterQueue` already exists and you need to modify it \(for example, to change the resources\), edit it in place:

        ```terminal
        $ oc edit clusterqueue <existing_clusterqueue_name>
        ```

    3.  If a `ClusterQueue` does not exist or you want a custom one, create a file called `cluster_queue.yaml` and populate it with the following content:

        **Example cluster queue**

        ```YAML
        apiVersion: kueue.x-k8s.io/v1beta1
        kind: ClusterQueue
        metadata:
          name: <example_cluster_queue>
        spec:
          namespaceSelector: {}
          resourceGroups:
          - coveredResources: ["cpu", "memory", "nvidia.com/gpu"]
            flavors:
            - name: "<resource_flavor_name>"
              resources:
              - name: "cpu"
                nominalQuota: 9
              - name: "memory"
                nominalQuota: 36Gi
              - name: "nvidia.com/gpu"
                nominalQuota: 5
        ```

        <div>

        -   `namespaceSelector` - Defines which namespaces can use the resources governed by this cluster queue. An empty `namespaceSelector` as shown in the example means that all namespaces can use these resources.
        -   `coveredResources` - Defines the resource types governed by the cluster queue. This example `ClusterQueue` object governs CPU, memory, and GPU resources. If you use AMD GPUs, replace `nvidia.com/gpu` with `amd.com/gpu` in the example code.
        -   `name` \(under `flavors`\) - Defines the resource flavor that is applied to the resource types listed. In this example, the &lt;resource\_flavor\_name&gt; resource flavor is applied to CPU, memory, and GPU resources.
        -   `resources` - Defines the resource requirements for admitting jobs. The cluster queue starts a distributed workload only if the total required resources are within these quota limits.

        </div>
    4.  Replace the example quota values \(9 CPUs, 36 GiB memory, and 5 NVIDIA GPUs\) with the appropriate values for your cluster queue. If you use AMD GPUs, replace `nvidia.com/gpu` with `amd.com/gpu` in the example code. For more examples, see [Example Kueue resource configurations for distributed workloads](ref-example-kueue-resource-configurations.md).

        You must specify a quota for each resource that the user can request, even if the requested value is 0, by updating the `spec.resourceGroups` section as follows:

        <div>

        -   Include the resource name in the `coveredResources` list.
        -   Specify the resource `name` and `nominalQuota` in the `flavors.resources` section, even if the `nominalQuota` value is 0.

        </div>
    5.  Perform one of the following actions:

        <div>

        -   If you are modifying the existing cluster queue, save the changes.
        -   If you are creating a new cluster queue, apply the configuration to create the `ClusterQueue` object:

            ```terminal
            $ oc apply -f cluster_queue.yaml
            ```

        </div>

4.  Verify that a local queue that points to your cluster queue exists for your project namespace, or create a custom one, as follows:

    !!! note
        A `LocalQueue` might already exist in the project namespace from one of the following sources: the Operator when `autoCreateQueues` is `true`, the dashboard for new projects when Kueue is enabled, or a cluster administrator managing queues outside the Operator. You can verify and modify the local queue, or create a custom one.

    1.  Check whether a `LocalQueue` already exists for your project namespace:

        ```terminal
        $ oc get localqueues -n <project_namespace>
        ```

    2.  If a `LocalQueue` already exists and you need to modify it \(for example, to point to a different `ClusterQueue`\), edit it in place:

        ```terminal
        $ oc edit localqueue <existing_localqueue_name> -n <project_namespace>
        ```

    3.  If a `LocalQueue` does not exist or you want a custom one, create a file called `local_queue.yaml` and populate it with the following content:

        **Example local queue**

        ```YAML
        apiVersion: kueue.x-k8s.io/v1beta1
        kind: LocalQueue
        metadata:
          name: <example_local_queue>
          namespace: <project_namespace>
        spec:
          clusterQueue: <cluster_queue_name>
        ```

    4.  Replace the `name`, `namespace`, and `clusterQueue` values accordingly.

    5.  Perform one of the following actions:

        <div>

        -   If you are modifying an existing local queue, save the changes.
        -   If you are creating a new local queue, apply the configuration to create the `LocalQueue` object:

            ```terminal
            $ oc apply -f local_queue.yaml
            ```

        </div>


## Verification

Check the status of the local queue in a project, as follows:

```terminal
$ oc get localqueues -n <project_namespace>
```

## Additional resources

-   [Red Hat build of Kueue documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue)
-   [Kueue documentation](https://kueue.sigs.k8s.io/docs/concepts/)
