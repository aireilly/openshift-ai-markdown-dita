---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Model-level RBAC roles for inference access {#model-level-rbac-roles-reference}

OpenShift AI provides aggregate `ClusterRoles` that grant model-level access for publisher-path URLs. These `ClusterRoles` aggregate into the standard Kubernetes `admin`, `edit`, and `view``ClusterRoles` so that namespace-level users automatically receive model-level access.

## Aggregate ClusterRoles {#_aggregate_clusterroles .section}

The following aggregate `ClusterRoles` are available for model-level inference access.

**Model-level aggregate `ClusterRoles`**

<table>
<thead>
<tr><th>ClusterRole</th><th>Verbs granted</th><th>Aggregates to</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>kserve-models-admin</code></p></td><td><p>Inherits from <code>kserve-models-edit</code></p></td><td><p><code>admin</code></p></td><td><p>Grants full model access. Aggregation role that inherits all rules from <code>kserve-models-edit</code>.</p></td></tr>
<tr><td><p><code>kserve-models-edit</code></p></td><td><p><code>post</code></p></td><td><p><code>edit</code>, <code>kserve-models-admin</code></p></td><td><p>Grants model inference access via publisher-path URLs. Users can send inference requests to models.</p></td></tr>
<tr><td><p><code>kserve-models-view</code></p></td><td><p><code>post</code></p></td><td><p><code>view</code></p></td><td><p>Grants model inference access via publisher-path URLs. The <code>post</code> verb is used because the virtual resource has no read semantics: model-level access is an inference action, not a read operation.</p></td></tr>
</tbody>
</table>

!!! note
    Both `kserve-models-edit` and `kserve-models-view` grant the `post` verb. The `models` virtual resource has no distinct read semantics because accessing a model through a publisher-path URL is an inference action.

## Virtual resource details {#_virtual_resource_details .section}

The authorization rules evaluate against the following virtual resource.

**Virtual resource for model-level RBAC**

<table>
<thead>
<tr><th>Property</th><th>Value</th></tr>
</thead>
<tbody>
<tr><td><p>API group</p></td><td><p><code>serving.opendatahub.io</code></p></td></tr>
<tr><td><p>Resource</p></td><td><p><code>models</code></p></td></tr>
<tr><td><p>Sub-resource</p></td><td><p><code>delegate</code> (for batch processing delegation)</p></td></tr>
<tr><td><p>Verbs</p></td><td><p><code>post</code> (inference access), <code>post-delegate</code> (delegation access)</p></td></tr>
<tr><td><p>Backing Custom Resource Definition (CRD)</p></td><td><p>None. This is a SubjectAccessReview (SAR)-only authorization contract.</p></td></tr>
</tbody>
</table>

## AuthPolicy rules for model access {#_authpolicy_rules_for_model_access .section}

The controller generates the following `AuthPolicy` rules for `LLMInferenceService` resources with authentication enabled. When authentication is not set to anonymous, the policy applies at the Gateway level for all `LLMInferenceService` resources as a global rule.

**Controller-generated AuthPolicy rules**

<table>
<thead>
<tr><th>Rule name</th><th>Fires when</th><th>SAR resource</th><th>SAR verb</th><th>Priority</th></tr>
</thead>
<tbody>
<tr><td><p><code>model-access-path</code></p></td><td><p>Path starts with <code>/publishers/</code></p></td><td><p><code>serving.opendatahub.io/models</code></p></td><td><p><code>post</code></p></td><td><p>1</p></td></tr>
<tr><td><p><code>model-access-path-delegate</code></p></td><td><p>Path starts with <code>/publishers/</code> and <code>x-maas-user</code> header is present</p></td><td><p><code>serving.opendatahub.io/models/delegate</code></p></td><td><p><code>post-delegate</code></p></td><td><p>1</p></td></tr>
<tr><td><p><code>deny-misrouted-model-header</code></p></td><td><p>All of the following conditions are true: the path does not match the publisher-path pattern <code>/publishers/&lt;namespace&gt;/models/</code>; the path does not match <code>/v1/files</code>, <code>/v1/files/*</code>, <code>/v1/batches</code>, or <code>/v1/batches/*</code>; and a valid model routing header is present</p></td><td><p>N/A (immediate deny)</p></td><td><p>N/A</p></td><td><p>0</p></td></tr>
<tr><td><p><code>inference-access</code></p></td><td><p>Path has at least 2 segments, does not start with <code>/v1/</code>, and does not match the publisher-path pattern <code>/publishers/&lt;namespace&gt;/models/</code>. A path under <code>/publishers/</code> without the <code>/models/</code> segment is not recognized as a publisher path and falls through to this rule.</p></td><td><p><code>serving.kserve.io/llminferenceservices</code></p></td><td><p><code>get</code></p></td><td><p>1</p></td></tr>
<tr><td><p><code>inference-access-delegate</code></p></td><td><p>Same conditions as <code>inference-access</code> plus <code>x-maas-user</code> header</p></td><td><p><code>serving.kserve.io/llminferenceservices/delegate</code></p></td><td><p><code>post-delegate</code></p></td><td><p>1</p></td></tr>
</tbody>
</table>

The model routing header is `x-gateway-model-name` by default. You can override the header name per-cluster by setting `ingress.modelBasedRoutingHeaderName` in the `inferenceservice-config` ConfigMap. A valid header value matches the pattern `^publishers//models/.$`.

## Publisher-path URL format {#_publisher_path_url_format .section}

Publisher-path URLs follow this pattern:

```
/publishers/<namespace>/models/<model-name>/v1/<api-endpoint>
```

For example, the chat completions endpoint for a model named `RedHatAI/Qwen3-8B-FP8-dynamic` in the `my-project` namespace has the following publisher-path URL:

```
/publishers/my-project/models/RedHatAI/Qwen3-8B-FP8-dynamic/v1/chat/completions
```

The model name is extracted from the URL path segment between `/models/` and `/v1/`. Multi-segment model names such as `RedHatAI/Qwen3-8B-FP8-dynamic` are supported.

## Additional resources

-   [Aggregated in the Kubernetes RBAC documentation](https://kubernetes.io/docs/reference/access-authn-authz/rbac/#aggregated-clusterroles)
