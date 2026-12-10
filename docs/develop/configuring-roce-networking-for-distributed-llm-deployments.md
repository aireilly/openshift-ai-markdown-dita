---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Enable direct memory access between GPUs {#configuring-roce-networking-for-distributed-llm-deployments_distributed-llm-roce}

High-performance distributed large language model \(LLM\) deployments require low-latency, high-bandwidth GPU-to-GPU communication across pods. RoCE with GPUDirect RDMA \(GDR\) enables direct memory access between GPUs without CPU involvement.

RoCE \(RDMA over Converged Ethernet\) is a network protocol that enables RDMA communication over Ethernet networks. When combined with NVIDIA GPUDirect RDMA, it provides:

-   **High bandwidth**: Provides up to 400 Gbps on modern network infrastructure.
-   **Low latency**: Delivers sub-microsecond latency for GPU-to-GPU transfers.
-   **CPU offload**: Transfers data directly between GPUs without CPU involvement.
-   **Scalability**: Supports efficient multi-node distributed inference and training.

RoCE networking is useful for:

**Disaggregated prefill and decode serving**
:   Separates initial token generation, or prefill, from subsequent generation, or decode, across different GPU pools. RoCE enables high-speed KV cache transfers between stages, improving throughput and resource use.

**Wide Expert Parallel \(WideEP\)**
:   Distributes expert layers of Mixture-of-Experts \(MoE\) models such as Mixtral across multiple GPUs and nodes. RoCE provides the low-latency communication required for expert routing and token processing.

**Multi-node tensor parallelism**
:   Splits large models across multiple nodes with tensor parallelism. RoCE reduces communication strain for all-reduce operations during inference.

**Distributed training**
:   Enables efficient gradient synchronization across nodes for large-scale model training.

The following components can be used to configure an OpenShift Cluster for RoCE workloads:

-   **NVIDIA GPU Operator**: Manages GPU drivers, device plugins, and monitoring
-   **Node Feature Discovery \(NFD\) Operator**: Detects hardware capabilities on cluster nodes
-   **SR-IOV Network Operator** \(bare metal\) or **network-attachment-definitions** \(IBM Cloud\): Configures secondary high-speed networks

Distributed Inference with llm-d uses the following software libraries to enable high performance distributed inference:

-   **NCCL \(NVIDIA Collective Communications Library\)**: Provides optimized multi-GPU communication primitives
-   **NVIDIA Inference Xfer Library \(NIXL\)**: Enables KV Cache transfers across vLLM Pods using RoCE
-   **NVSHMEM \(NVIDIA OpenSHMEM Library\)**: Used by DeepEP kernels for WideEP deployments of large MoE models

## Additional resources

-   [About SR-IOV hardware networks](https://docs.openshift.com/container-platform/latest/networking/hardware_networks/about-sriov.html)
-   [Node Feature Discovery Operator](https://docs.openshift.com/container-platform/latest/operators/operator-reference.html#node-feature-discovery-operator)
-   [NVIDIA RDMA Core Documentation](https://docs.nvidia.com/networking/display/rdmacore50)
-   [NCCL User Guide](https://docs.nvidia.com/deeplearning/nccl/user-guide/docs/index.html)
-   [NVIDIA GPU Operator Documentation](https://docs.nvidia.com/datacenter/cloud-native/gpu-operator/latest/index.html)
-   [NVIDIA Network Operator Documentation](https://docs.nvidia.com/networking/display/kubernetes2610/overview.html)
-   [IBM Cloud cluster network for NVIDIA accelerated computing](https://cloud.ibm.com/docs/vpc?topic=vpc-create-cluster-network-subnet&interface=cli)
