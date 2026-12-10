---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure a cluster for RDMA {#configuring-a-cluster-for-rdma}

NVIDIA GPUDirect RDMA uses Remote Direct Memory Access \(RDMA\) to provide direct GPU interconnect. To configure a cluster for RDMA, a cluster administrator must install and configure several Operators.

## Prerequisites

-   You can access an OpenShift cluster as a cluster administrator.
-   Your cluster has multiple worker nodes with supported NVIDIA GPUs, and can access a compatible NVIDIA accelerated networking platform.
-   You have installed Red Hat OpenShift AI with the required distributed training components as described in [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md) \(for disconnected environments, see [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md)\).
-   You have configured the distributed training resources as described in [Managing distributed workloads](managing-distributed-workloads.md).

## Procedure

1.  Log in to the OpenShift Console as a cluster administrator.

2.  Enable NVIDIA GPU support in OpenShift AI.

    This process includes installing the Node Feature Discovery Operator and the NVIDIA GPU Operator. For more information, see [Enable NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).

    !!! note
        After the NVIDIA GPU Operator is installed, ensure that `rdma` is set to `enabled` in your `ClusterPolicy` custom resource instance.

3.  To simplify the management of NVIDIA networking resources, install and configure the NVIDIA Network Operator, as follows:

    1.  Install the NVIDIA Network Operator, as described in [Adding Operators to a cluster](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/operators/administrator-tasks#olm-adding-operators-to-a-cluster) in the OpenShift documentation.

    2.  Configure the NVIDIA Network Operator, as described in the deployment examples in the [Network Operator Application Notes](https://docs.nvidia.com/networking/display/cokan10/network+operator) in the NVIDIA documentation.

4.  \[Optional\] To use Single Root I/O Virtualization \(SR-IOV\) deployment modes, complete the following steps:

    1.  Install the SR-IOV Network Operator, as described in the [Installing the SR-IOV Network Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/networking_operators/sr-iov-operator#installing-sriov-operator) section in the OpenShift documentation.

    2.  Configure the SR-IOV Network Operator, as described in the [Configuring the SR-IOV Network Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/networking_operators/sr-iov-operator#configuring-sriov-operator) section in the OpenShift documentation.

5.  Use the Machine Configuration Operator to increase the limit of pinned memory for non-root users in the container engine \(CRI-O\) configuration, as follows:

    1.  In the OpenShift Console, in the **Administrator** perspective, click **Compute → MachineConfigs**.

    2.  Click **Create MachineConfig**.

    3.  Replace the placeholder text with the following content:

        **Example machine configuration**

        ```
        apiVersion: machineconfiguration.openshift.io/v1
        kind: MachineConfig
        metadata:
          labels:
            machineconfiguration.openshift.io/role: worker
          name: 02-worker-container-runtime
        spec:
          config:
            ignition:
              version: 3.2.0
            storage:
              files:
                - contents:
                    inline: |
                      [crio.runtime]
                      default_ulimits = [
                        "memlock=-1:-1"
                      ]
                  mode: 420
                  overwrite: true
                  path: /etc/crio/crio.conf.d/10-custom
        ```

    4.  Edit the `default_ulimits` entry to specify an appropriate value for your configuration. For more information about default limits, see the [Set default ulimits on CRIO Using machine config](https://access.redhat.com/solutions/6243491) Knowledgebase solution.

    5.  Click **Create**.

    6.  Restart the worker nodes to apply the machine configuration.


    This configuration enables non-root users to run the training job with RDMA in the most restrictive OpenShift default security context.


## Verification

1.  Verify that the Operators are installed correctly, as follows:
    1.  In the OpenShift Console, in the **Administrator** perspective, click **Workloads → Pods**.
    2.  Select your project from the **Project** list.
    3.  Verify that a pod is running for each of the newly installed Operators.
2.  Verify that RDMA is being used, as follows:
    1.  Edit the `PyTorchJob` resource to set the `*NCCL_DEBUG*` environment variable to `INFO`, as shown in the following example:

        **Setting the NCCL debug level to INFO**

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
                    - name: NCCL_DEBUG
                      value: "INFO"
        ```

    2.  Run the PyTorch job.
    3.  Check that the pod logs include an entry similar to the following text:

        **Example pod log entry**

        ```
        NCCL INFO NET/IB : Using [0]mlx5_1:1/RoCE [RO]
        ```


## Additional resources

-   [Machine configuration \(OpenShift documentation\)](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/machine_configuration)
-   [Managing security context constraints \(OpenShift documentation\)](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/authentication_and_authorization/managing-pod-security-policies)
