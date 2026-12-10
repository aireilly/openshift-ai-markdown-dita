---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Distributed inference with llm-d {#llm-d-new-features-and-enhancements}

llm-d in Red Hat OpenShift AI 3.6 includes the following new features and enhancements.

Observability for tool calling through Distributed Inference with llm-d
:   Platform Operators can use Prometheus metrics and OpenTelemetry traces to verify that tool-calling request fields are preserved across the Distributed Inference with llm-d serving path. The observability signals help distinguish request-transformation failures from parser failures and responses without tool calls. The telemetry does not expose tool definitions, schemas, function names, arguments, or request and response bodies. Tool-calling observability is generally available in Red Hat OpenShift AI 3.6.

llm-d: Hierarchical KV Cache Tiering \(GPU → CPU → POSIX File System\)
:   Platform Operators can configure KV cache to span three storage tiers: GPU memory, CPU memory, and any POSIX-compliant file system \(local or networked\). Cache entries migrate between tiers based on access frequency, so previously computed prefixes remain available from lower tiers without recomputation even under GPU memory pressure.

P/D Disaggregation for llm-d on OpenShift \+ NVIDIA - Infiniband
:   Platform Operators can assign prefill and decode phases to separate pod pools on OpenShift with NVIDIA GPUs, each independently scaled and resource-configured. KV cache transfers between phases over RDMA \( Infiniband \) networking, so long-input workloads do not compete with token generation for concurrent requests.

Implement batch inference compatible with OpenAI batch APIs in llm-d
:   Distributed Inference with llm-d now supports batch inference via the OpenAI-compatible /v1/batches API, enabling clients to submit large volumes of requests asynchronously and retrieve results on their own schedule without maintaining an active connection. Batch workloads are automatically scheduled during periods of low cluster activity and run at a lower priority than real-time traffic, so live user SLAs are never impacted.

llm-d support for Vera Rubin, ConnectX-9 RDMA
:   Platform Operators can serve large language models on NVIDIA Vera Rubin NVL72 with Day 0 support.
