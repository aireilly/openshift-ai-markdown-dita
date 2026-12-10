---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# InferenceObjective custom resource reference {#llm-d-inference-objective-reference}

The `InferenceObjective` Custom Resource defines priority values for inference requests in flow control. You create `InferenceObjective` resources to establish priority tiers for different workload classes.

```yaml
apiVersion: llm-d.ai/v1alpha2
kind: InferenceObjective
metadata:
  name: <service-account-namespace>
  namespace: <llmisvc-namespace>
spec:
  priority: 100  # Higher = higher priority
  poolRef:
    group: llm-d.ai
    kind: InferencePool
    name: <llmisvc-name>-inference-pool
```

**InferenceObjective specifications**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th><th>Valid Values</th></tr>
</thead>
<tbody>
<tr><td><p><code>priority</code></p></td><td><p>integer</p></td><td><p>No</p></td><td><p>Priority value for requests matching this <code>InferenceObjective</code>. Higher integer values represent higher priority. If not specified, defaults to 0.</p></td><td><p>Positive values (higher priority, example: 100), Zero (default priority), Negative values (lower priority, dispatched last, example: -10)</p></td></tr>
<tr><td><p><code>poolRef.group</code></p></td><td><p>string</p></td><td><p>No</p></td><td><p>API group for the InferencePool resource. If not specified, defaults to <code>llm-d.ai</code>.</p></td><td><p><code>llm-d.ai</code></p></td></tr>
<tr><td><p><code>poolRef.kind</code></p></td><td><p>string</p></td><td><p>No</p></td><td><p>Resource kind. If not specified, defaults to <code>InferencePool</code>.</p></td><td><p><code>InferencePool</code></p></td></tr>
<tr><td><p><code>poolRef.name</code></p></td><td><p>string</p></td><td><p>Yes</p></td><td><p>Name of the InferencePool resource this <code>InferenceObjective</code> applies to.</p></td><td><p>Name of your InferencePool resource</p></td></tr>
</tbody>
</table>
