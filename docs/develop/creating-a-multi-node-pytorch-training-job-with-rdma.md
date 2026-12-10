---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a multi-node PyTorch training job with RDMA {#creating-a-multi-node-pytorch-training-job-with-rdma}

NVIDIA GPUDirect RDMA uses Remote Direct Memory Access \(RDMA\) to provide direct GPU interconnect, enabling peripheral devices to access NVIDIA GPU memory in remote systems directly. RDMA improves the training job performance because it eliminates the overhead of using the operating system CPUs and memory. Running a training job on multiple nodes using multiple GPUs can significantly reduce the completion time.

## Prerequisites

-   You can access an OpenShift cluster that has multiple worker nodes with supported NVIDIA GPUs.
-   Your cluster administrator has configured the cluster as follows:
    -   Installed Red Hat OpenShift AI with the required distributed training components, as described in [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md) \(for disconnected environments, see [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md)\).
    -   Configured the distributed training resources, as described in [Managing distributed workloads](../administer/managing-distributed-workloads.md).
    -   Configured the cluster for RDMA, as described in [Configuring a cluster for RDMA](../administer/configuring-a-cluster-for-rdma.md).

## About this task

In Red Hat OpenShift AI, NVIDIA GPUs can communicate directly by using GPUDirect RDMA across the following types of network:

-   Ethernet: RDMA over Converged Ethernet \(RoCE\)
-   InfiniBand

Before you create a PyTorch training job in a cluster configured for RDMA, you must configure the job to use the high-speed network interfaces.

## Procedure

1.  Log in to the OpenShift Console.

2.  Create a `PyTorchJob` resource, as follows:

    1.  In the **Administrator** perspective, click **Home → Search**.

    2.  From the **Project** list, select your project.

    3.  Click the **Resources** list, and in the search field, start typing `PyTorchJob`.

    4.  Select **PyTorchJob**, and click **Create PyTorchJob**.

        The **Create PyTorchJob** page opens, with default YAML code automatically added.

3.  Attach the high-speed network interface to the `PyTorchJob` pods, as follows:

    1.  Edit the `PyTorchJob` resource YAML code to include an annotation that adds the pod to an additional network, as shown in the following example:

        **Example annotation to attach network interface to pod**

        ```
        spec:
          pytorchReplicaSpecs:
            Master:
              replicas: 1
              restartPolicy: OnFailure
              template:
                metadata:
                  annotations:
                    k8s.v1.cni.cncf.io/networks: "example-net"
        ```

    2.  Replace the example network name `example-net` with the appropriate value for your configuration.

4.  Configure the job to use NVIDIA Collective Communications Library \(NCCL\) interfaces, as follows:

    1.  Edit the `PyTorchJob` resource YAML code to add the following environment variables:

        **Example environment variables**

        ```
                spec:
                  containers:
                  - command:
                    - /bin/bash
                    - -c
                    - "your container command"
                    env:
                    - name: NCCL_SOCKET_IFNAME
                      value: "net1"
                    - name: NCCL_IB_HCA
                      value: "mlx5_1"
        ```

    2.  Replace the example environment-variable values with the appropriate values for your configuration:

        <div>

        1.  Set the `*NCCL_SOCKET_IFNAME*` environment variable to specify the IP interface to use for communication.
        2.  \[Optional\] To explicitly specify the Host Channel Adapter \(HCA\) that NCCL should use, set the `*NCCL_IB_HCA*` environment variable.

        </div>
5.  Specify the base training image name, as follows:

    1.  Edit the `PyTorchJob` resource YAML code to add the following text:

        **Example base training image**

        ```
        image: registry.redhat.io/rhoai/odh-training-cuda128-torch28-py312-rhel9:v3.0
        ```

    2.  If you want to use a different base training image, replace the image name accordingly.

        For a list of supported training images, see [Supported Configurations for 3.x](https://access.redhat.com/articles/rhoai-supported-configs-3.x).

6.  Specify the requests and limits for the network interface resources.

    The name of the resource varies, depending on the NVIDIA Network Operator configuration. The resource name might depend on the deployment mode, and is specified in the `NicClusterPolicy` resource.

    !!! note
        You must use the resource name that matches your configuration. The name must correspond to the value advertised by the NVIDIA Network Operator on the cluster nodes.

    The following example is for RDMA over Converged Ethernet \(RoCE\), where the Ethernet RDMA devices are using the RDMA shared device mode.

    1.  Review the `NicClusterPolicy` resource to identify the `resourceName` value.

        **Example NicClusterPolicy**

        ```
        apiVersion: mellanox.com/v1alpha1
        kind: NicClusterPolicy
        spec:
        rdmaSharedDevicePlugin:
          config: |
            {
              "configList": [
                {
                  "resourceName": "rdma_shared_device_eth",
                  "rdmaHcaMax": 63,
                  "selectors": {
                    "ifNames": ["ens8f0np0"]
                  }
                }
              ]
            }
        ```

        In this example `NicClusterPolicy` resource, the `resourceName` value is `rdma_shared_device_eth`.

    2.  Edit the `PyTorchJob` resource YAML code to add the following text:

        **Example requests and limits for the network interface resources**

        ```
                    resources:
                      limits:
                        nvidia.com/gpu: "1"
                        rdma/rdma_shared_device_eth: "1"
                      requests:
                        nvidia.com/gpu: "1"
                        rdma/rdma_shared_device_eth: "1"
        ```

    3.  In the `limits` and `requests` sections, replace the resource name with the resource name from your `NicClusterPolicy` resource \(in this example, `rdma_shared_device_eth`\).

    4.  Replace the specified value `1` with the number that you require. Ensure that the specified amount is available on your OpenShift cluster.

7.  Repeat the above steps to make the same edits in the `Worker` section of the `PyTorchJob` YAML code.

8.  Click **Create**.

    You have created a multi-node PyTorch training job that is configured to run with RDMA.

    You can see the entire YAML code for this example `PyTorchJob` resource in the [Example Training Operator PyTorchJob resource configured to run with RDMA](ref-example-kfto-pytorchjob-resource-configured-to-run-with-rdma.md).


## Verification

1.  In the OpenShift Console, open the **Administrator** perspective.
2.  From the **Project** list, select your project.
3.  Click **Home → Search → PyTorchJob** and verify that the job was created.
4.  Click **Workloads → Pods** and verify that requested head pod and worker pods are running.

## Additional resources

-   [Attaching a pod to a secondary network \(OpenShift documentation\)](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/multiple_networks/secondary-networks#attaching-pod)
-   [NCCL environment variables \(NVIDIA documentation\)](https://docs.nvidia.com/deeplearning/nccl/user-guide/docs/env.html)
-   [NVIDIA Network Operator deployment examples \(NVIDIA documentation\)](https://docs.nvidia.com/networking/display/cokan10/network+operator#src-39285883_NetworkOperator-DeploymentExamplesDeploymentExamples)
-   [NCCL Troubleshooting \(NVIDIA documentation\)](https://docs.nvidia.com/deeplearning/nccl/user-guide/docs/troubleshooting.html)
