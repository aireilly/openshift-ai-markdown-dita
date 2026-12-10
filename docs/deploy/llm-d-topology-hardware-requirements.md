---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Hardware requirements and considerations for LLM deployment topologies {#llm-d-topology-hardware-requirements}

Each LLM deployment topology has hardware requirements for accelerator or CPU capacity, memory, and network bandwidth. Use this reference to select the appropriate topology based on your available hardware resources.

The following table lists hardware requirements for NVIDIA GPU deployments by llm-d topology pattern.

**NVIDIA GPU requirements by topology type**

<table>
<thead>
<tr><th>Topology type</th><th>GPU count per node</th><th>Memory per GPU</th><th>Network bandwidth</th><th>Typical use cases</th></tr>
</thead>
<tbody>
<tr><td><p>Single-node</p></td><td><p>1+</p></td><td><p>40-80 GB</p></td><td><p>Standard 10-25 Gbps cluster networking</p></td><td><p>Development, testing, and production deployments of smaller models up to 13B parameters</p></td></tr>
<tr><td><p>Multi-node data-parallel</p></td><td><p>8+</p></td><td><p>40-80 GB per worker</p></td><td><p>50-100 Gbps inter-node networking recommended</p></td><td><p>High-throughput inference workloads requiring request-level parallelism for mid-size models 7B-70B parameters</p></td></tr>
<tr><td><p>Single-node prefill/decode (P/D)</p></td><td><p>2-4</p></td><td><p>80 GB per GPU</p></td><td><p>200-400 Gbps RDMA networking (InfiniBand or RoCE v2) for KV cache transfer between prefill and decode pods</p></td><td><p>Latency-optimized deployments requiring phase separation for models 30B to 70B parameters</p></td></tr>
<tr><td><p>Multi-node prefill/decode (P/D)</p></td><td><p>8+</p></td><td><p>80 GB per GPU</p></td><td><p>200-400 Gbps RDMA networking (InfiniBand NDR or RoCE v2) for cross-node KV cache transfer</p></td><td><p>Large-scale inference for models exceeding 70B parameters requiring distributed disaggregated serving with high-bandwidth KV cache sharing</p></td></tr>
</tbody>
</table>

The CPU configuration uses a single-node workload on `x86_64` nodes. IBM Spyre configurations also use a single-node workload on the matching IBM Power or IBM Z architecture. The NVIDIA GPU requirements in the table do not describe those configurations.

For more information about CPU deployment, see [Deploy a model with llm-d by selecting a serving configuration](task-deploy-model-llmd-accelerator.md).

For more information about IBM Spyre deployment, see [Deploy a model with llm-d on IBM Spyre AI accelerators](task-deploy-model-llmd-ibm-spyre.md).

**GPU architecture considerations**

For NVIDIA GPU deployments, consider the following GPU characteristics:

-   **Architecture**: Pascal or later \(Volta, Turing, Ampere, Hopper, Blackwell architectures supported\)
-   **Compute capability**: 6.0 or higher
-   **CUDA support**: CUDA 11.8 or later
-   **Memory type**: HBM2 or HBM3 for optimal performance

Prefill/decode disaggregate topologies benefit from the following:

-   **GPU-Direct RDMA**: Enables direct memory access between GPUs across nodes without CPU involvement
-   **`NVLink`**: Provides high-bandwidth GPU-to-GPU communication within nodes for tensor parallelism. NVLink does not enable KV cache transfers between pods; RDMA networking is required for all prefill/decode disaggregated topologies, including single-node
-   **High memory bandwidth**: 900 GB/s or higher for prefill phase optimization

**Storage and network requirements**

In addition to GPU requirements, consider these infrastructure requirements:

Model storage
:   S3-compatible object storage or OCI registry with enough capacity for model weights and checkpoints. Typical model sizes range from 10 GB \(7B parameter models\) to 500\+ GB \(405B parameter models\).

Network bandwidth
:   Single-node topologies can operate on standard 10-25 Gbps cluster networking. Multi-node data-parallel topologies require 50-100 Gbps inter-node networking for efficient distributed inference. Multi-node prefill/decode disaggregate topologies require 200-400 Gbps RDMA networking such as InfiniBand NDR or RoCE v2 for efficient cross-node KV cache transfer.

Persistent storage
:   KV cache storage and intermediate state require fast persistent storage. NVMe-backed storage or Ceph with SSD pools recommended for production deployments.

**Model size to topology mapping**

Use the following guidance to map model parameter count to appropriate topology patterns:

<table>
<thead>
<tr><th>Model size (parameters)</th><th>Recommended topology</th><th>Example models</th></tr>
</thead>
<tbody>
<tr><td><p>Up to 30B</p></td><td><p>Single-node</p></td><td><p>Llama 3.3 70B (quantized), Mistral 7B, Qwen 2.5 7B, Phi-4</p></td></tr>
<tr><td><p>30B to 70B</p></td><td><p>Multi-node data-parallel or single-node P/D</p></td><td><p>Llama 3.1 70B, Mixtral 8x22B, Qwen 2.5 72B</p></td></tr>
<tr><td><p>70B to 175B</p></td><td><p>Multi-node P/D</p></td><td><p>Llama 3.3 70B (FP16), Mixtral 8x22B (FP16), Falcon 180B</p></td></tr>
<tr><td><p>175B and larger</p></td><td><p>Multi-node P/D with extended workers</p></td><td><p>Llama 3.1 405B, Qwen 2.5 Coder 32B Instruct, custom large models</p></td></tr>
</tbody>
</table>
