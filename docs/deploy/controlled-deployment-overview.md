---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Controlled deployment for inference workloads {#controlled-deployment-overview}

You can use controlled deployment with Distributed Inference with llm-d to validate engine upgrades, model version rotations, and configuration changes on a fraction of production traffic before committing to a full rollout. Controlled deployment replaces all-or-nothing updates with a declarative, reversible workflow that avoids the risk of degrading inference quality for all users when a new version performs worse than expected.

Controlled deployment uses a symmetric group-and-weight model. Each `LLMInferenceService` independently declares the routing group it belongs to and its proportional share of traffic. There is no distinction between a "baseline" and a "canary" version: all members of a routing group are peers that share weighted traffic distribution through a Gateway API `HTTPRoute`.

## How the group and weight model works {#_how_the_group_and_weight_model_works .section}

You assign a routing group by setting the `spec.router.route.group` field on each `LLMInferenceService` that participates in traffic splitting. You set the proportional traffic share by configuring the `spec.router.route.weight` field. The controller translates declared weights into Gateway API `HTTPRoute` weighted `backendRef` entries by using proportional semantics.

Weights are ratios, not percentages. There is no requirement that weights sum to 100. For example, if version A has weight 9 and version B has weight 1, the gateway distributes approximately 90% of traffic to version A and 10% to version B. You can use any integer values between 0 and 1,000,000 to express the required ratio. A weight of 0 removes the member from new request routing after gateway propagation completes. In-flight requests and requests arriving during the configuration propagation window can still reach the member. The propagation window is typically seconds, with no guaranteed upper bound. The `backendRef` remains in the `HTTPRoute` at weight 0 rather than being removed.

## Version isolation {#_version_isolation .section}

Each version in a controlled deployment is a fully independent `LLMInferenceService` resource with its own runtime pods, `InferencePool`, and inference scheduler instance. This per-version isolation ensures that a failed version cannot affect the other version’s scheduling, KV cache state, or resource allocation.

Running multiple versions requires provisioning separate compute resources, including GPU nodes, for each version.

## Per-member HTTPRoute lifecycle {#_per_member_httproute_lifecycle .section}

Each `LLMInferenceService` in a routing group creates and owns its own `HTTPRoute`. Every member’s `HTTPRoute` carries weighted `backendRef` entries for all active, non-stopped members of the group that serve the same model. Gateway API precedence rules select the oldest matching route as the active route for traffic decisions.

The controller uses finalizers to manage `HTTPRoute` lifecycle safely. When you delete a version, the controller removes the corresponding `backendRef` from peer members' `HTTPRoutes` before allowing the deletion to proceed. A member’s own `HTTPRoute` is deleted when the member itself is removed.

## Observability {#_observability .section}

Per-version metric collection requires creating `PodMonitor` and `ServiceMonitor` resources for each version. A `PodMonitor` with a relabeling rule injects an `llm_isvc_name` label into vLLM metrics, enabling cross-version comparison of inference health metrics such as time to first token, throughput, error rate, and queue depth. For more information about configuring per-version observability, see [Monitor per-version inference metrics during controlled deployment](#monitoring-per-version-inference-metrics).

## Controlled deployment lifecycle {#_controlled_deployment_lifecycle .section}

A controlled deployment follows four phases:

1.  **Deploy**: Create a second `LLMInferenceService` with the same routing group name as the production version. Start with a low weight, such as 1, so only a small fraction of traffic reaches the new version.
2.  **Observe**: Compare per-version inference metrics, such as time to first token, throughput, error rate, and queue depth, using Prometheus queries filtered by `llm_isvc_name`. Use the metrics comparison to make an evidence-based promotion or rollback decision.
3.  **Promote or roll back**: Shift traffic by adjusting weights on both versions. To promote, set the old version weight to 0. To roll back, set the new version weight to 0 and restore the original version weight.
4.  **Clean up**: After promotion, optionally force-stop the old version to reclaim GPU resources. Delete the old version only after verifying that all group members have reconciled.

Promotion by weight change and deletion by resource cleanup are separate operations. You can separate them by hours or days, keeping the old version available for rollback while it receives no traffic.

## Constraints {#_constraints .section}

The following constraints apply to controlled deployments:

-   All members of a routing group must be in the same namespace.
-   Controlled deployment requires Gateway API mode. Ingress mode is not supported.
-   Controlled deployment requires controller-managed routes. Custom `HTTPRoute` refs, also known as bring-your-own \(BYO\) routes, are not supported with traffic splitting.
-   All members of a routing group must have the same authentication posture: the `security.opendatahub.io/enable-auth` annotation must have the same value on every member. A mismatch produces an `AuthPostureMismatch` warning event.

## Model access patterns {#_model_access_patterns .section}

When you deploy multiple versions in a routing group, clients can access the model through different URL patterns:

Per-participant path
:   A direct URL to a specific `LLMInferenceService` instance, following the pattern `/<namespace>/<llmisvc-name>`. This path is version-specific and changes when you rotate versions.

Publisher path
:   A stable, version-independent URL that follows the pattern `/publishers/<namespace>/models/<model-name>`. This path survives version rotations because it references the model name rather than the `LLMInferenceService` instance name. Publisher paths require model-level RBAC authorization.

Model-routing header
:   A request-level header that routes traffic to a specific model through the gateway scheduler. Model-routing uses the model name for routing decisions and does not require a version-specific URL.

## Scope limitations {#_scope_limitations .section}

The following capabilities are not supported in controlled deployment:

-   Automated promotion or rollback based on metric thresholds. All promotion and rollback decisions are manual.
-   A/B testing with user segmentation or cookie-based session persistence.
-   KV cache migration between versions.
-   Prefill-decode disaggregated controlled deployment. Although the routing group controller does not block disaggregated workloads, this combination has not been validated.
