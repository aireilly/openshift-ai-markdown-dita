---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Select an LLM deployment topology {#selecting-llm-deployment-topology}

You can choose the appropriate deployment topology for your large language model based on model size, available hardware, and performance requirements.

## Prerequisites

-   You understand your model’s parameter count and memory requirements.
-   You know the GPU resources available in your cluster.
-   You have determined your inference workload performance requirements for throughput and latency.

The model deployment wizard displays topology options as radio buttons with descriptions. If a topology option is disabled \(grayed out\), it indicates that your administrator has not created any topology configurations for that deployment pattern. Single-node topology includes a built-in default configuration and is always available.

## About this task

Use this decision guide to select from the four validated deployment patterns: single-node, multi-node data-parallel, single-node prefill/decode disaggregate, or multi-node prefill/decode disaggregate.

## Procedure

1.  Determine your model size category:

    1.  If your model has up to 30 billion parameters, proceed to step 2.

    2.  If your model has 30-70 billion parameters, proceed to step 3.

    3.  If your model has more than 70 billion parameters, proceed to step 4.

2.  For models up to 30B parameters:

    1.  Select **Single-node** topology.

    2.  This pattern deploys all model components within a single pod using the available GPUs on a single node.

    3.  Hardware profile selection is available for this topology, allowing you to specify the exact accelerator type.

    4.  Stop here—single-node topology is appropriate for your model size.

3.  For models 30B-70B parameters:

    1.  If you have RDMA-capable networking and at least 2 GPUs, select **Single-node prefill/decode disaggregate** topology. This pattern optimizes latency by separating prefill and decode phases. RDMA networking is required for KV cache transfers between pods.

    2.  If you prioritize high throughput and can distribute across 4\+ nodes, select **Multi-node data-parallel** topology. This pattern processes multiple requests in parallel across worker nodes.

    3.  Stop here—choose based on your latency vs. throughput priority.

4.  For models 70B\+ parameters:

    1.  If you have 8\+ GPUs available across multiple nodes, RDMA-capable networking, and need both high throughput and optimized latency, select **Multi-node prefill/decode disaggregate** topology.

    2.  This pattern combines phase separation with horizontal scaling for the largest models.

    3.  Stop here—this is the recommended topology for very large models.


## Verification

After selecting a topology in the model deployment wizard:

1.  Verify that the topology option is enabled \(not grayed out\). If your selected topology is disabled, contact your administrator to create the required `LLMInferenceServiceConfig` template. The wizard validates topology selection and prevents you from proceeding to the next step without selecting a topology.
2.  Check whether additional configuration sections appear based on your selection:
    -   Single-node: Hardware profile section should be visible and enabled.
    -   Multi-node or disaggregate topologies: Hardware profile section is hidden; resources are defined in the topology configuration.
3.  Verify that the **Topology configuration** field is populated with available configurations for your selected topology type. This is a required field marked with an asterisk.
4.  In the **Advanced routing** section, verify that **Default optimized routing** is pre-selected. If you need a specific routing pattern, you can select an administrator-created routing configuration from the list.

Use the following decision matrix table for quick topology selection:

<table>
<thead>
<tr><th>Model size</th><th>Available GPUs</th><th>Priority</th><th>Recommended topology</th><th>Rationale</th></tr>
</thead>
<tbody>
<tr><td><p>Up to 30B</p></td><td><p>1+</p></td><td><p>Any</p></td><td><p>Single-node</p></td><td><p>Fits on minimal hardware, simplest deployment</p></td></tr>
<tr><td><p>30B-70B</p></td><td><p>2+, RDMA networking</p></td><td><p>Latency</p></td><td><p>Single-node P/D</p></td><td><p>Phase separation optimizes latency; requires RDMA for KV cache transfers</p></td></tr>
<tr><td><p>30B-70B</p></td><td><p>4+, multi-node</p></td><td><p>Throughput</p></td><td><p>Multi-node data-parallel</p></td><td><p>Horizontal scaling maximizes request throughput</p></td></tr>
<tr><td><p>70B+</p></td><td><p>8+, multi-node, RDMA networking</p></td><td><p>Latency + throughput</p></td><td><p>Multi-node P/D</p></td><td><p>Distributed disaggregation for large-scale inference; requires RDMA for KV cache transfers</p></td></tr>
</tbody>
</table>

## Additional resources

-   [LLM deployment topology patterns](llm-deployment-topology-patterns.md)
-   [Hardware requirements for LLM deployment topologies](llm-d-topology-hardware-requirements.md)
-   [Deploying models with the llm-d topology selector](deploying-llm-topology-selector.md)
