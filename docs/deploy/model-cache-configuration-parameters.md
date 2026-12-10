---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Model cache configuration parameters {#model-cache-configuration-parameters}

You can configure model caching by setting the `ModelCacheSpec` fields in the `DataScienceCluster` custom resource \(CR\). These parameters control how model caching is enabled, which nodes are used for caching, and how much storage is allocated.

## DataScienceCluster model cache parameters {#dsc-model-cache-parameters .section}

The following table describes the `spec.components.kserve.modelCache` fields in the `DataScienceCluster` CR for node-local caching.

**`ModelCacheSpec` fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>managementState</code></p></td><td><p><code>string</code></p></td><td><p>Yes</p></td><td><p>Controls whether model caching is enabled. Set to <code>Managed</code> to enable model caching or <code>Removed</code> to disable it.</p></td></tr>
<tr><td><p><code>cacheSize</code></p></td><td><p><code>Quantity</code></p></td><td><p>Yes</p></td><td><p>The amount of storage to allocate for model caching on each target node, for example, <code>100Gi</code>. Ensure this value accommodates the total size of models you plan to cache.</p></td></tr>
<tr><td><p><code>nodeNames</code></p></td><td><p><code>[]string</code></p></td><td><p>No</p></td><td><p>A list of specific node names where models are cached. Cannot be used together with <code>nodeSelector</code>.</p></td></tr>
<tr><td><p><code>nodeSelector</code></p></td><td><p><code>map[string]string</code></p></td><td><p>No</p></td><td><p>A label selector that dynamically selects nodes for model caching. Cannot be used together with <code>nodeNames</code>.</p></td></tr>
</tbody>
</table>

!!! note
    A Common Expression Language \(CEL\) validation rule enforces mutual exclusivity between `nodeNames` and `nodeSelector`. You must specify exactly one of these fields. Although each field is individually optional, at least one must be present to identify the target nodes for model caching. You cannot specify both fields in the same configuration.

**Example `DataScienceCluster` configuration**

```yaml
apiVersion: datasciencecluster.opendatahub.io/v1
kind: DataScienceCluster
metadata:
  name: default-dsc
spec:
  components:
    kserve:
      managementState: Managed
      modelCache:
        managementState: Managed
        cacheSize: "200Gi"
        nodeNames:
          - gpu-node-1
          - gpu-node-2
```

## Model size reference for capacity planning {#capacity-planning .section}

The following table lists approximate storage requirements for common LLM models. For node-local caching, use these values to plan the `cacheSize` and node group `storageLimit` settings.

**Approximate model sizes**

<table>
<thead>
<tr><th>Model</th><th>Precision</th><th>Approximate size</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td><p>Llama 3 8B</p></td><td><p>FP16</p></td><td><p>16 Gi</p></td><td><p>Suitable for smaller GPU nodes</p></td></tr>
<tr><td><p>Llama 3 70B</p></td><td><p>FP16</p></td><td><p>140 Gi</p></td><td><p>Requires nodes with large local storage</p></td></tr>
<tr><td><p>Mixtral 8x7B</p></td><td><p>FP16</p></td><td><p>94 Gi</p></td><td><p>Mixture-of-experts model</p></td></tr>
<tr><td><p>Mixtral 8x22B</p></td><td><p>FP16</p></td><td><p>282 Gi</p></td><td><p>Large mixture-of-experts model</p></td></tr>
<tr><td><p>Granite 3.2 8B</p></td><td><p>FP16</p></td><td><p>16 Gi</p></td><td><p>IBM Granite model</p></td></tr>
</tbody>
</table>

!!! note
    Model sizes vary significantly depending on the quantization method and precision format. The sizes listed are approximate values for FP16 \(half-precision\) model weights. Quantized variants such as INT8 or INT4 are substantially smaller. Verify the actual size of your specific model variant before setting cache parameters.
