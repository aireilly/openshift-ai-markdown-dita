---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Authorization model for controlled deployment {#controlled-deployment-authorization}

When you deploy multiple versions of an inference workload in a routing group, you can choose between two RBAC authorization patterns: instance-level access that targets a specific `LLMInferenceService` by name, or model-level access that targets a model name shared across all routing group members. Model-level access provides a stable authorization identity that does not change when you rotate versions.

## Instance-level and model-level access patterns {#_instance_level_and_model_level_access_patterns .section}

Instance-level RBAC uses `SubjectAccessReview` \(SAR\) checks against the `serving.kserve.io/llminferenceservices` resource with the `get` verb. The resource name is the `LLMInferenceService` name extracted from the per-participant path URL. This pattern works for standalone deployments, but breaks during version rotations because the `LLMInferenceService` name changes when you create a new version.

Model-level RBAC uses SAR checks against the `serving.opendatahub.io/models` virtual resource with the `post` verb. The model name is extracted from the publisher-path URL pattern `/publishers/<namespace>/models/<model-name>`. Because the model name is defined by `spec.model.name`, which is the same across all routing group members, access grants survive version rotations without requiring per-instance RBAC updates for every new version.

**Two parallel RBAC domains**

<table>
<thead>
<tr><th>Access pattern</th><th>URL pattern</th><th>SAR resource</th><th>SAR verb</th></tr>
</thead>
<tbody>
<tr><td><p>Per-participant (instance-level)</p></td><td><p><code>/&lt;namespace&gt;/&lt;llmisvc-name&gt;/v1/…​</code></p></td><td><p><code>serving.kserve.io/llminferenceservices</code></p></td><td><p><code>get</code></p></td></tr>
<tr><td><p>Publisher path (model-level)</p></td><td><p><code>/publishers/&lt;namespace&gt;/models/&lt;model-name&gt;/v1/…​</code></p></td><td><p><code>serving.opendatahub.io/models</code></p></td><td><p><code>post</code></p></td></tr>
</tbody>
</table>

## The models virtual resource {#_the_models_virtual_resource .section}

The `models` resource in the `serving.opendatahub.io` API group is a virtual resource. It has no backing Custom Resource Definition \(CRD\), and `oc get models.serving.opendatahub.io` returns a "not found" error. This is by design: the resource exists only as a SAR authorization contract that the controller-managed `AuthPolicy` evaluates at request time.

The `resourceNames` values used in RBAC roles for model-level access follow the publisher-path format: `publishers/<namespace>/models/<model-name>`. These are path-shaped strings, not standard Kubernetes resource names.

## Cross-tenant deny rule {#_cross_tenant_deny_rule .section}

The controller creates an `AuthPolicy` rule named `deny-misrouted-model-header` that blocks requests meeting all of the following conditions:

-   The path is not a publisher path: the path does not start with `/publishers/`.
-   The path is not a batch path: the path does not start with `/v1/files` or `/v1/batches`.
-   A valid model routing header is present in the request.

This rule prevents a request from being routed by one tenant’s model header while being authorized by a different tenant’s per-participant path identity. The deny rule fires at priority 0, before any SAR-based authorization rules, and returns an immediate `403 Forbidden` response without an API server round-trip.

## Backward compatibility {#_backward_compatibility .section}

Model-level RBAC is additive. Existing per-participant path RBAC continues to work unchanged. You can use instance-level access for standalone deployments and model-level access for routing groups, or both patterns together in the same cluster.

Namespace viewers, editors, and administrators automatically receive model-level access through `ClusterRole` aggregation. The `kserve-models-view` ClusterRole aggregates to `view`, `kserve-models-edit` aggregates to `edit`, and `kserve-models-admin` aggregates to `admin`. No additional RBAC configuration is needed for users who already have namespace-level access.

## Known limitations {#_known_limitations .section}

-   Model names containing a literal `/v1/` segment are not supported because the authorization rule extracts the model name from the URL path using `/v1/` as a delimiter.
-   Direct `/v1/` inference endpoints with a model routing header are denied by the `deny-misrouted-model-header` rule. This is a planned follow-up for backend-based routing \(BBR\) integration.
