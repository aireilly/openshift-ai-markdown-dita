---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Flow control and priority-based queuing {#llm-d-flow-control-overview}

Flow control is a pool defense mechanism in the Endpoint Picker \(EPP\) component of Distributed Inference with llm-d. It manages request queuing, prioritization, and fairness in a multitenant inference serving environment.

Flow control helps with consolidating latency-sensitive and throughput-sensitive workloads on a single cluster, reducing infrastructure costs while protecting critical service level objectives \(SLOs\).

Use flow control in the following scenarios:

-   You run many tenant applications with different service level agreement \(SLA\) requirements on shared GPU infrastructure
-   You need to guarantee latency for interactive workloads while maximizing GPU usage with batch jobs
-   You want to merge separate Distributed Inference with llm-d deployments for different service tiers onto a single cluster
-   You need to protect critical workloads from noisy neighbor effects
-   You want to implement service tiering for multitenant LLM inference

If you only have a single workload type with uniform SLA requirements, flow control adds unnecessary complexity.

## How flow control works {#how-flow-control-works .section}

Flow control manages request queuing, prioritization, and fairness between the Inference Gateway and InferencePool backends. Flow control is work-conserving: when the pool has available capacity, requests dispatch immediately with no added latency. Queuing and priority enforcement activate only when the pool is saturated.

When a request arrives:

1.  Two headers determine how the request is queued: `x-gateway-inference-fairness-id` groups requests from the same source for fair queuing, and `x-gateway-inference-objective` determines request priority by matching an `InferenceObjective` resource. On OpenShift, the Gateway automatically injects both headers based on authentication. On xKS, you must set these headers in your inference requests manually, or configure your own authentication layer to inject them. On llm-d router v0.11.0 and later, `x-llm-d-inference-objective` is the canonical objective header; `x-gateway-inference-objective` is a deprecated alias that is still accepted.
2.  The request enters a priority-aware queue in the Endpoint Picker and waits for dispatch.
3.  The dispatch logic applies strict priority ordering: higher-priority requests dispatch before lower-priority requests, and requests at the same priority level use intra-band fairness policies. The default `global-strict-fairness-policy` is a greedy strategy that ignores tenant boundaries and offers no isolation. A single tenant in a priority band can starve other tenants of the same priority. For equitable service distribution, configure `round-robin-fairness-policy`.
4.  A saturation check monitors queue depth and KV cache utilization on model servers. When pool saturation is detected, dispatch is halted and all requests wait in their priority queues until capacity becomes available.
5.  When capacity is available, the request proceeds to the Scheduling layer. The endpoint is selected at dispatch time based on current capacity and prefix cache state, not when the request first enters the queue. This late-binding approach prevents requests from being locked to a server that might be saturated by the time the request is processed.

Flow control queues requests when the `InferencePool` has no ready backends, hiding startup time from clients during scale-from-zero scenarios.

!!! note
    Flow control depends on the Endpoint Picker \(EPP\) to enforce priority and fairness policies. If the EPP becomes unavailable, the default Distributed Inference with llm-d configuration fails open: the gateway routes requests directly to model servers without flow control protection until the EPP recovers. During this time, priority ordering, fairness policies, and saturation gating are not enforced.

## Key flow control concepts {#key-flow-control-concepts .section}

Priority levels
:   Platform administrators create `InferenceObjective` resources to define priority tiers. Higher integer values represent higher priority. Negative values designate sheddable requests that are queued and dispatched last.

    | Tier | Priority value | Use case |
    |---|---|---|
    | Critical | 100 | Interactive applications |
    | Standard | 0 \(default\) | Standard API calls |
    | Sheddable | -1 | Batch workloads |

For OpenShift - Authentication-based prioritization
:   The Gateway `AuthPolicy` automatically sets the `x-gateway-inference-objective` header: a ServiceAccount token sets it to the ServiceAccount's namespace, a user token sets it to `authenticated`, and an anonymous request sets it to `unauthenticated`. Create `InferenceObjective` resources with names matching these header values to assign priorities.

For llm-d on xKS - Header-based prioritization
:   Distributed Inference with llm-d on xKS does not automatically inject flow control headers. You must include the `x-gateway-inference-fairness-id` and `x-gateway-inference-objective` headers in your inference requests, or configure your own authentication layer to inject them. Create `InferenceObjective` resources with names matching the `x-gateway-inference-objective` header values to assign priorities.

Starvation protection
:   Under strict priority ordering, sustained high-priority load can permanently defer lower-priority traffic. Flow control provides inter-priority mechanisms that help ensure lower-priority workloads process when capacity is available, even under sustained contention. This differs from intra-priority fairness, which distributes requests equitably within a single priority band. You can configure usage limit policies and per-band capacity limits to protect lower-priority workloads.

Sheddable requests
:   Requests designated as sheddable with negative priority values receive controlled load shedding behavior. When flow control is enabled, sheddable requests are queued rather than immediately dropped, but operators can bound queue capacity per priority band. When capacity limits are exceeded or requests time out, flow control rejects or evicts requests with appropriate HTTP error codes. You can configure per-band capacity limits and request timeouts to control load shedding behavior.

Request refusal behavior
:   When flow control rejects or evicts a request, the response includes an `x-llm-d-request-dropped-reason` header with a specific reason value:

    | HTTP status | Reason | Cause |
    |---|---|---|
    | 429 | `rejected-saturated` | The priority band's queue capacity is exhausted |
    | 503 | `rejected-ttl-expired` | The request waited longer than the configured `defaultRequestTTL` |
    | 503 | `rejected-context-cancelled` | The client disconnected while the request was queued |
    | 503 | `rejected-no-endpoints` | The pool has zero ready endpoints |
    | 503 | `rejected-shutting-down` | The Endpoint Picker is shutting down gracefully |

## The batch-sheddable priority pattern for batch inference {#the-batch-sheddable-priority-pattern-for-batch-inference .section}

Batch inference traffic uses the sheddable priority tier so that a burst of batch jobs does not degrade interactive request latency. Create a `batch-sheddable` objective for the model's `InferencePool`. The `interactive-default` objective is optional: requests that name no objective run at priority 0, which already ranks ahead of batch traffic at priority -1. Create `interactive-default` only to rank some clients above all other traffic:

```yaml
apiVersion: llm-d.ai/v1alpha2
kind: InferenceObjective
metadata:
  name: interactive-default
  namespace: <model-namespace>
spec:
  priority: 100
  poolRef:
    group: inference.networking.k8s.io
    name: <inference-pool-name>
---
apiVersion: llm-d.ai/v1alpha2
kind: InferenceObjective
metadata:
  name: batch-sheddable
  namespace: <model-namespace>
spec:
  priority: -1
  poolRef:
    group: inference.networking.k8s.io
    name: <inference-pool-name>
```

The `InferenceObjective` CRD is provided by llm-d-router in the `llm-d.ai` group, not by the Gateway API Inference Extension. Current router releases watch the `llm-d.ai` group and can ignore a legacy `inference.networking.x-k8s.io` objective when both are installed in the same cluster. Confirm the served API and the `InferencePool` group before applying objectives:

```bash
kubectl api-resources | grep -i inferenceobjective
kubectl get inferencepool -n <model-namespace>
```

The `LLMBatchGateway` resource's `processor.modelGateways.<model-id>.inferenceObjective` field must reference the `batch-sheddable` objective's name; without that reference, the async processor's requests use the default priority instead.

## Enable flow control for batch inference {#enable-flow-control-for-batch-inference .section}

Creating the `InferenceObjective` resources does not, by itself, protect interactive traffic: router flow control is off by default. Enable it in the router configuration of each `LLMInferenceService` that serves batch traffic. Set the configuration inline under `spec.router.scheduler.config.inline` on the `LLMInferenceService`. An inline configuration replaces the platform's default endpoint picker configuration rather than merging with it, so start from your existing configuration: keep its default scheduling plugins and the `metrics-data-source` plugin, and add the flow control plugins and settings shown below.

The following example enables flow control with a band for each priority, a saturation detector, short request TTLs, and eviction:

```yaml
apiVersion: llm-d.ai/v1
kind: EndpointPickerConfig
featureGates:
  - "flowControl"
plugins:
  - type: round-robin-fairness-policy
  - type: global-strict-fairness-policy
  - type: slo-deadline-ordering-policy
  - type: utilization-detector
    parameters:
      queueDepthThreshold: 5
      kvCacheUtilThreshold: 0.8
flowControl:
  maxBytes: 4294967296
  defaultRequestTTL: 30s
  priorityBands:
    - priority: 100
      maxBytes: 1073741824
      fairnessPolicyRef: round-robin-fairness-policy
      orderingPolicyRef: fcfs-ordering-policy
    - priority: -1
      maxBytes: 3221225472
      defaultRequestTTL: 120s
      fairnessPolicyRef: global-strict-fairness-policy
      orderingPolicyRef: slo-deadline-ordering-policy
  saturationDetector:
    pluginRef: utilization-detector
  enableEviction: true
```

featureGates
:   `flowControl` turns flow control on. Without it, everything under `flowControl` except `saturationDetector` is ignored.

priorityBands
:   One band for each objective. The interactive band, priority 100, uses first-come, first-served ordering. The batch band, priority -1, uses `slo-deadline-ordering-policy`, so requests from jobs closest to their completion deadline are dispatched first.

saturationDetector
:   `utilization-detector` reads each model server's KV-cache utilization and queue depth, so it needs no sizing. Every plugin that a band or the detector references must be declared under `plugins`.

defaultRequestTTL
:   Keep each TTL well under the async processor's 5-minute request timeout. Batch requests wait more cheaply in the batch gateway's own queue than in the router's queue.

enableEviction
:   Lets the router stop running batch requests when interactive traffic is blocked by saturation. The async processor retries evicted requests. Eviction never applies to requests with priority 0 or higher.

The `llm-d.ai/v1` API version requires llm-d router v1.0.0 or later. Earlier routers need `llm-d.ai/v1alpha1`, which is still accepted and converted internally but logs a deprecation warning; decoding is strict, so an `apiVersion` the router does not register fails to start the endpoint picker. The correct value depends on the router release your deployment ships, so confirm the pinned router version with the inference or router team before choosing. This inline configuration path is confirmed for OpenShift; there is no confirmed source for the equivalent path on xKS.

For fair sharing between tenants within the batch band, set the batch band's `fairnessPolicyRef` to `round-robin-fairness-policy` and set `spec.processor.config.sendFairnessHeader: true` on the `LLMBatchGateway`, so that each job's tenant ID is sent with its requests. The header has no effect while the batch band uses `global-strict-fairness-policy`.

## Configuration strategies {#configuration-strategies .section}

Choose a configuration strategy based on your operational goal. Each strategy combines fairness policies, band limits, request TTL, and saturation thresholds to match a specific workload pattern.

Multitenant isolation
:   Use when multiple tenants share GPU infrastructure and you need equitable service distribution.

    -   Fairness: `round-robin-fairness-policy` on all priority bands
    -   Saturation thresholds: `queueDepthThreshold: 4`, `kvCacheUtilThreshold: 0.8`
    -   Queue limits: Set per-band `maxBytes` to approximately 1 GB per band
    -   Request TTL: `defaultRequestTTL: 60s`
    -   Result: Each tenant receives equal dispatch turns within a priority band. Traffic floods are absorbed in the flooding tenant's own queue. Rejections are bounded by TTL and per-band capacity limits. Tradeoff: no latency advantage among tenants in the same priority band.

Batch-heavy consolidation
:   Use when batch workloads dominate request volume and you need to prevent batch traffic from consuming shared queue capacity.

    -   Set per-band `maxBytes` or `maxRequests` on the sheddable priority band to bound batch queue size
    -   Set a longer `defaultRequestTTL` on the batch band to allow deferred processing
    -   Saturation thresholds: Use utilization detector defaults
    -   Result: Batch traffic queues within bounded capacity. When limits are exceeded, batch requests are rejected rather than crowding out higher-priority work. Tradeoff: the capped band rejects requests earlier by design.

Maximum throughput
:   Use when you have a single workload type or uniform SLA requirements and want the lowest additional cost.

    -   Fairness: By default, the `global-strict-fairness-policy` is set
    -   Do not configure `priorityBands` or `flowControl.usageLimitPolicyPluginRef`
    -   Result: Strict arrival order with minimal scheduling cost. Tradeoff: no tenant isolation. A high-volume tenant wins dispatch share proportionally to its request volume.
