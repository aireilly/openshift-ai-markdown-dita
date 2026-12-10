---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Example usage for Distributed Inference with llm-d {#example-distributed-inference}

These examples show how to use Distributed Inference with llm-d in common scenarios.

## Single-node GPU deployment {#_single_node_gpu_deployment .section}

Use single-GPU-per-replica deployment patterns for development, testing, or production deployments of smaller models, such as 7-billion-parameter models.

For examples using single-node GPU deployments, see [Single-Node GPU Deployment Examples](https://github.com/red-hat-data-services/kserve/blob/main/docs/samples/llmisvc/single-node-gpu/README.md).

## Multi-node deployment {#_multi_node_deployment .section}

For examples using multi-node deployments, see [DeepSeek-R1 Multi-Node Deployment Examples](https://github.com/red-hat-data-services/kserve/blob/main/docs/samples/llmisvc/dp-ep/deepseek-r1-gpu-rdma-roce/README.md).

## Intelligent inference scheduler with KV cache routing {#_intelligent_inference_scheduler_with_kv_cache_routing .section}

You can configure the scheduler to track key-value \(KV\) cache blocks across inference endpoints and route requests to the endpoint with the highest cache hit rate. This configuration improves throughput and reduces latency by maximizing cache reuse.

For an example, see [Precise Prefix KV Cache Routing](https://github.com/llm-d/llm-d/tree/main/guides/precise-prefix-cache-routing).
