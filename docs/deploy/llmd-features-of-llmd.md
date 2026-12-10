---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Inference scheduling and caching capabilities {#llmd-features-of-llmd}

Distributed Inference with llm-d provides intelligent scheduling, caching, and resource management capabilities for distributed inference. These features optimize GPU usage, reduce inference latency, and enable cost-effective scaling of large language models.

Intelligent inference scheduling
:   Provides prefix-cache aware routing that directs each request to the replica most likely to have relevant KV cache entries already populated, maximizing GPU KV cache reuse. The inference scheduler evaluates KV cache utilization, queue depth, cache residency, service level agreement \(SLA\) constraints, and load distribution across nodes to select the optimal replica for each request.

KV cache management
:   Manages key-value cache efficiently across distributed inference servers, reducing memory requirements and enabling longer context windows. Routing requests to replicas with warm KV cache entries avoids redundant prompt processing, which improves both throughput and time-to-first-token.

Prefill-decode disaggregation
:   Separates the compute-intensive prefill phase from the latency-sensitive decode phase, allowing you to assign each phase to appropriately optimized resources and scale them independently. The prefill phase processes the full input prompt in parallel and is assigned to compute-optimized resources. The decode phase generates tokens incrementally and is assigned to latency-optimized resources. This phase-aware architecture increases GPU utilization, reduces tail latency, and lowers cost per token.

!!! note
    Prefill-decode disaggregated serving is generally available \(GA\) for CKS deployments.

!!! important
    Prefill-decode disaggregation on OpenShift Container Platform and AKS is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

Batch inferencing
:   Enables asynchronous, fire-and-forget job submission through the OpenAI-compatible `/v1/batches` API. You can submit large volumes of inference requests as batch jobs that run at lower priority than interactive traffic, filling GPU capacity during low-utilization periods without affecting real-time SLOs. The batch processor uses adaptive concurrency control and prefix-cache-aware request ordering to maximize throughput.

    !!! important
        Batch inference for Distributed Inference with llm-d is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

        For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

Wide expert parallelism
:   Supports efficient distributed inference of mixture of experts \(MoE\) models across many GPU nodes, enabling cost-effective scaling of large models.

    !!! important
        Wide expert parallelism \(WideEP\) is a Developer Preview feature only. Developer Preview features are not supported by Red Hat in any way and are not functionally complete or production-ready. Do not use Developer Preview features for production or business-critical workloads. Developer Preview features provide early access to upcoming product features in advance of their possible inclusion in a Red Hat product offering, enabling customers to test functionality and provide feedback during the development process. These features might not have any documentation, are subject to change or removal at any time, and testing is limited. Red Hat might provide ways to submit feedback on Developer Preview features without an associated SLA.

DP-aware load balancing
:   Enables the Endpoint Picker to route requests to individual data-parallel ranks within WideEP pods for prefix-cache-aware scheduling. A single `vllm serve` command in external multi-port DP mode provides one serving port per local DP rank for that routing, while the DP Supervisor starts the DP ranks and reports aggregated health on a separate admin port for Kubernetes probes. This feature delivers up to 26-30% higher throughput compared to hybrid load balancing for WideEP deployments.

    !!! important
        DP-aware load balancing is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
