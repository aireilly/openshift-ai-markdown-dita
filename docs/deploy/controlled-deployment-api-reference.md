---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Controlled deployment API fields {#controlled-deployment-api-reference}

You can configure controlled deployment by using the `spec.router.route.group` and `spec.router.route.weight` fields on `LLMInferenceService` resources. The controller uses these fields to manage Gateway API `HTTPRoute` weighted `backendRef` entries for proportional traffic splitting across routing group members.

## Spec fields for controlled deployment {#_spec_fields_for_controlled_deployment .section}

The following fields are available on the `LLMInferenceService` resource under `spec.router.route`.

**Controlled deployment spec fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spec.router.route.group</code></p></td><td><p>string</p></td><td><p>Yes, when using traffic splitting</p></td><td><p>The routing group name that this <code>LLMInferenceService</code> belongs to. All members with the same group name share weighted traffic distribution. The value must be 1 to 63 lowercase alphanumeric characters or hyphens, matching the pattern <code>^[a-z0-9]([a-z0-9-]*[a-z0-9])?$</code>. Must be set together with <code>weight</code>.</p></td></tr>
<tr><td><p><code>spec.router.route.weight</code></p></td><td><p>int32</p></td><td><p>Yes, when using traffic splitting</p></td><td><p>The proportional traffic share for this member. Follows Gateway API <code>backendRef</code> weight semantics where values are proportional ratios, not percentages. The valid range is 0 to 1,000,000. A weight of 0 removes the member from new request routing but the <code>backendRef</code> remains in the <code>HTTPRoute</code>. Must be set together with <code>group</code>.</p></td></tr>
</tbody>
</table>

## Admission validation rules {#_admission_validation_rules .section}

The admission webhook validates the following cross-field constraints when you create or update an `LLMInferenceService` with traffic splitting fields.

**Traffic splitting validation rules**

<table>
<thead>
<tr><th>Configuration</th><th>Validation result</th></tr>
</thead>
<tbody>
<tr><td><p>Neither <code>group</code> nor <code>weight</code> is set</p></td><td><p>Valid. The <code>LLMInferenceService</code> operates as a standalone deployment.</p></td></tr>
<tr><td><p><code>weight</code> is set without <code>group</code></p></td><td><p>Rejected. The error message states that <code>weight</code> requires <code>group</code>.</p></td></tr>
<tr><td><p><code>group</code> is set without <code>weight</code></p></td><td><p>Rejected. The error message states that <code>group</code> requires <code>weight</code>.</p></td></tr>
<tr><td><p>Both <code>group</code> and <code>weight</code> are set</p></td><td><p>Valid, if no conflicting route configuration exists.</p></td></tr>
<tr><td><p><code>group</code> and <code>weight</code> are set with <code>route.http.refs</code> (custom HTTPRoute refs)</p></td><td><p>Rejected. Traffic splitting requires controller-managed routes. Custom HTTPRoute refs are not supported.</p></td></tr>
</tbody>
</table>

## Status fields for routing groups {#_status_fields_for_routing_groups .section}

The controller reports the observed routing group state in `status.router.group`.

**Routing group status fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>status.router.group.name</code></p></td><td><p>string</p></td><td><p>The name of the routing group this member belongs to.</p></td></tr>
<tr><td><p><code>status.router.group.members</code></p></td><td><p>array</p></td><td><p>A list of all observed group members, including their names, weights, stopped status, and resolved backend references.</p></td></tr>
<tr><td><p><code>status.router.group.members[].name</code></p></td><td><p>string</p></td><td><p>The name of the group member <code>LLMInferenceService</code>.</p></td></tr>
<tr><td><p><code>status.router.group.members[].weight</code></p></td><td><p>int32</p></td><td><p>The declared traffic weight for this member, as set in <code>spec.router.route.weight</code>.</p></td></tr>
<tr><td><p><code>status.router.group.members[].stopped</code></p></td><td><p>boolean</p></td><td><p>Set to <code>true</code> when the member has the <code>serving.kserve.io/stop</code> annotation. A stopped member remains in the group but is omitted from <code>backendRef</code> entries in peer members' <code>HTTPRoutes</code>.</p></td></tr>
<tr><td><p><code>status.router.group.members[].backendRef</code></p></td><td><p>object</p></td><td><p>The resolved <code>backendRef</code> for this member, pointing to the member’s <code>InferencePool</code> or Service.</p></td></tr>
</tbody>
</table>

## Status conditions for routing groups {#_status_conditions_for_routing_groups .section}

The controller sets the following conditions to report routing group health.

**Routing group conditions**

<table>
<thead>
<tr><th>Condition</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>GroupReady</code></p></td><td><p>Set to <code>True</code> when this member’s <code>HTTPRoute</code> has been admitted with the group’s weighted <code>backendRef</code> entries. This condition reflects only this member’s route; peers reconcile independently and may not have reached <code>GroupReady</code> at the same time.</p></td></tr>
<tr><td><p><code>GroupDegraded</code></p></td><td><p>Set to <code>True</code> with reason <code>MemberDivergence</code> when group members serve different models or LoRA adapter sets. The controller partitions the group so that each member’s <code>HTTPRoute</code> carries weighted <code>backendRef</code> entries only for members serving the same model, and <code>status.router.group.members</code> lists only same-model peers. Members in a different partition continue to serve their own model at their own publisher path. This condition does not block readiness: <code>GroupReady</code> and <code>Ready</code> can both be <code>True</code> while <code>GroupDegraded</code> is <code>True</code>. The controller emits a <code>Warning</code> event with reason <code>MemberDivergence</code>. Members that are not yet ready or not routable are silently excluded from the traffic split without setting this condition.</p></td></tr>
</tbody>
</table>

## Weight semantics {#_weight_semantics .section}

Weights follow Gateway API proportional semantics as defined in Gateway Enhancement Proposal \(GEP\) 718:

-   Weights are ratios, not percentages. A weight of 9 and a weight of 1 produce a 90/10 traffic split, identical to a weight of 90 and a weight of 10.
-   There is no constraint that weights must sum to 100 or any other value.
-   A weight of 0 removes the member from new request routing after gateway propagation completes, but in-flight requests can still reach the member during the propagation window. The `backendRef` remains in the `HTTPRoute` at weight 0 rather than being removed. This is useful for completing the promotion lifecycle before deleting a version.
-   The valid range is 0 to 1,000,000.

## Status addresses and URL patterns {#_status_addresses_and_url_patterns .section}

The `status.addresses` field reports the network endpoints where the service is reachable. Each address entry includes a URL and can include an origin reference identifying the networking resource that produced it.

When an `LLMInferenceService` participates in a routing group, the following URL patterns are relevant:

**URL patterns for controlled deployment**

<table>
<thead>
<tr><th>URL pattern</th><th>Description</th><th>Stable across version rotations</th></tr>
</thead>
<tbody>
<tr><td><p><code>/&lt;namespace&gt;/&lt;llmisvc-name&gt;/v1/…​</code></p></td><td><p>Per-participant path. Routes to a specific <code>LLMInferenceService</code> instance.</p></td><td><p>No. The URL changes when the instance name changes.</p></td></tr>
<tr><td><p><code>/publishers/&lt;namespace&gt;/models/&lt;model-name&gt;/v1/…​</code></p></td><td><p>Publisher path. Routes to the model by name through weighted traffic splitting.</p></td><td><p>Yes. The URL references the model name, which is the same across all routing group members.</p></td></tr>
</tbody>
</table>

Publisher-path URLs require model-level RBAC authorization. For more information, see [Authorization model for controlled deployment](#controlled-deployment-authorization).
