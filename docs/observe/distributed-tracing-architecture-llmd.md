---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Distributed tracing architecture for Distributed Inference with llm-d {#distributed-tracing-architecture-llmd}

Distributed tracing for Distributed Inference with llm-d records request flows across the gateway, inference scheduler, routing sidecar, and vLLM model server to help you identify latency and troubleshoot inference workloads.

## Four-component tracing pipeline {#_four_component_tracing_pipeline .section}

The distributed tracing pipeline consists of four components:

vLLM model server instrumentation
:   The vLLM model server emits trace data using the OpenTelemetry SDK.

Inference scheduler instrumentation
:   The inference scheduler emits trace data using the OpenTelemetry SDK. The scheduler creates spans for request routing decisions and forwards requests with trace context headers to enable parent-child span relationships across components.

Routing sidecar instrumentation
:   The routing sidecar emits traces for disaggregated inference operations, including prefill-decode coordination and KV cache transfers between pods. The sidecar propagates trace context to ensure end-to-end visibility across distributed inference stages.

Tempo storage with Jaeger UI
:   Tempo receives traces directly from the inference components, stores trace data with configurable retention policies, and exposes the Jaeger Query Frontend for searching, visualizing, and analyzing traces.

All instrumented components export traces directly to Tempo over gRPC using OTLP. == Data flow

Traces flow through the system in the following sequence:

1.  A client sends an inference request to the Gateway endpoint over HTTPS.
2.  The inference scheduler receives the request, creates a child span, selects a vLLM replica, and forwards the request with trace context headers.
3.  In disaggregated prefill and decode deployments, the routing sidecar coordinates request handling and KV cache transfer between the prefill and decode pods. Its spans record these operations for each inference request.
4.  The vLLM model server receives the request, creates child spans for tokenization and model inference operations, and returns the response.
5.  All components export their spans directly to Tempo over gRPC \(port 4317\) using OTLP.
6.  Tempo ingests the spans and stores them in the configured backend. You can use in-memory storage for development and testing or supported object storage for persistent production storage.
7.  Users access the Jaeger UI to search for traces by service name, time range, or trace ID.

## Span hierarchy {#_span_hierarchy .section}

A typical inference request generates the following span structure:

```text
Root Span:
├── Child Span: inference-server-decode
│   └── Child Span: llm_request
```

Each span includes timing data, service name, and trace context. This hierarchy enables latency analysis at each stage of the inference pipeline.

## Why distributed tracing matters for LLM inference {#_why_distributed_tracing_matters_for_llm_inference .section}

Distributed tracing addresses key observability challenges in LLM inference deployments:

Latency diagnosis
:   Identifies which component contributes most to request latency across the gateway, scheduler, and vLLM model server.

Bottleneck identification
:   Reveals slow operations within vLLM \(tokenization, model forward pass, tensor operations\).

Request flow visualization
:   Shows the complete path of inference requests through distributed components.

Error correlation
:   Links errors across services by trace ID, simplifying troubleshooting.

Performance tuning
:   Provides data for optimizing scheduling decisions, model loading, and GPU utilization.
