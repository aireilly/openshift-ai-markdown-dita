---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Inference workload deployment topology patterns {#llm-deployment-topology-patterns}

You can deploy large language models by using validated topology patterns that balance resource allocation, latency, and throughput based on your model size and hardware constraints. Understanding these patterns helps you select the appropriate deployment strategy for your inference workloads.

Single-node topology
:   The single-node topology deploys all model components on a single GPU or set of GPUs within one Kubernetes pod. This pattern is ideal for development, testing, and production deployments of smaller models that fit within the memory and compute capacity of available accelerators.

Use single-node topology when:

-   Your model fits within the memory of the available GPUs on a single node
-   You are developing or testing model deployments before scaling
-   Your inference workload requires simple resource management
-   You need the fastest deployment path with minimal configuration

Single-node deployments support hardware profile selection, allowing you to specify the exact accelerator resources required for your model.

Multi-node data-parallel topology
:   The multi-node data-parallel topology distributes inference requests across many worker nodes, each running a complete copy of the model. This pattern provides horizontal scaling for high-throughput workloads by processing many requests in parallel.

Use multi-node data-parallel topology when:

-   You need to handle high request volumes with parallel processing
-   Your model fits on a single GPU but you require higher throughput than one instance can give
-   You want to distribute inference load across many workers for reliability
-   Your workload benefits from request-level parallelism

This topology requires administrator-created configuration templates to define the worker pool and resource allocation.

Single-node disaggregated prefill/decode topology
:   The single-node disaggregated prefill/decode topology separates the prefill phase, which is processing input prompts, from the decode phase, which is generating output tokens, on different GPUs within a single node. This pattern optimizes latency by specializing compute resources for each phase of LLM inference.

Use single-node disaggregated prefill/decode topology when:

-   You have at least 2 GPUs and RDMA-capable networking available on a single node
-   Your model has 30 billion or more parameters
-   Your workload is suitable for disaggregated inference

The scheduler component coordinates request routing between prefill and decode pods, enabling KV cache-aware scheduling.

Multi-node disaggregated prefill/decode topology
:   The multi-node prefill/decode disaggregate topology distributes prefill and decode workloads across many nodes, combining disaggregation with horizontal scaling. This pattern supports the largest models and highest throughput requirements by separating phases and parallelizing within each phase. Use multi-node prefill/decode disaggregate topology when:

-   You need to deploy models that require more GPUs than a single node provides
-   You have RDMA-capable networking such as InfiniBand or RoCE v2 across nodes
-   Your workload is suitable for disaggregated inference.

Wide expert parallelism \(WideEP\) topology
:   The WideEP topology distributes Mixture of Experts \(MoE\) model experts across multiple GPU nodes by using all-to-all communication backends such as DeepEP. This pattern enables cost-effective inference for very large MoE models such as DeepSeek-R1 by splitting expert layers across nodes rather than replicating the full model.

!!! important
    Wide expert parallelism \(WideEP\) is a Developer Preview feature only. Developer Preview features are not supported by Red Hat in any way and are not functionally complete or production-ready. Do not use Developer Preview features for production or business-critical workloads. Developer Preview features provide early access to upcoming product features in advance of their possible inclusion in a Red Hat product offering, enabling customers to test functionality and provide feedback during the development process. These features might not have any documentation, are subject to change or removal at any time, and testing is limited. Red Hat might provide ways to submit feedback on Developer Preview features without an associated SLA.

Use WideEP topology when:

-   Your model uses a Mixture of Experts architecture
-   The model size exceeds what multi-node data-parallel or prefill/decode disaggregate topologies can handle efficiently
-   You have RDMA-capable networking such as RoCE or InfiniBand for expert parallelism communication
-   You need all GPUs on each node allocated to a single pod for NVLink intranode communication

WideEP deployments use a one-pod-per-node topology where each pod requests all GPUs on the node. The LeaderWorkerSet Operator manages multi-node coordination across pods.
