---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Endpoint Picker architecture {#llm-d-endpoint-picker-architecture}

The Endpoint Picker \(EPP\) is the request orchestration component in Distributed Inference with llm-d that sits between the Inference Gateway and backend model servers. The Endpoint Picker includes two distinct layers that control how requests flow through the system: the flow control layer and the Scheduling layer.

## Request flow through the Endpoint Picker {#_request_flow_through_the_endpoint_picker .section}

When an inference request arrives at the Inference Gateway, it passes through the Endpoint Picker before reaching a backend model server. The Endpoint Picker processes each request through two sequential layers:

Flow Control layer
:   Controls **when** and **in what order** requests are dispatched to backends. This layer manages priority-based queuing, saturation detection, and load shedding to enforce service-level objectives and prevent pool overload.

Scheduling layer
:   Controls **where** each request is routed among available backends. This layer uses routing plugins to select the optimal backend pod based on factors such as prefill versus decode capacity, prefix cache affinity, and load distribution. In WideEP deployments that use external multi-port DP mode, the Scheduling layer can route requests to individual DP ranks rather than whole pods, which enables prefix-cache-aware scheduling at rank-level granularity.

## Complete request path {#_complete_request_path .section}

```text
Client Request
    ↓
Inference Gateway (entry point)
    ↓
EPP Flow Control Layer
  • Extract priority from `InferenceObjective`
  • Enqueue request in priority-aware queue
  • Check saturation (queue depth, KV cache utilization)
  • Dispatch when not saturated
    ↓
EPP Scheduling Layer
  • Apply routing plugins (prefill-filter, decode-filter, etc.)
  • Select specific backend pod
  • Forward request to chosen backend
    ↓
Backend Model Server (vLLM)
  • Execute inference
  • Return response
```

The Scheduling layer is always enabled. Flow Control is optional and can be enabled through the `flowControl` feature gate for priority-based queuing and saturation detection.

!!! note
    In WideEP deployments that use external multi-port DP mode, the "Select specific backend pod" step in the request path routes to individual DP ranks within a pod. Each DP rank exposes a separate serving port, which gives the EPP per-rank visibility for prefix-cache-aware scheduling decisions.
