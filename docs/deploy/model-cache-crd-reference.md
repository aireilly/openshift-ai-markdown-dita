---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Model cache custom resource definitions {#model-cache-crd-reference}

Model Cache uses four custom resource definitions \(CRDs\) in the `serving.kserve.io/v1alpha1` API group to manage the lifecycle of cached models. You can use these CRDs to define which models to cache, where to cache them, and to monitor cache status.

## LocalModelCache {#localmodelcache-crd .section}

The `LocalModelCache` custom resource is a cluster-scoped resource that defines a model to pre-download and cache on designated nodes. Any `InferenceService` in any namespace can use a model cached by a `LocalModelCache` resource.

**`LocalModelCache` spec fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spec.sourceModelUri</code></p></td><td><p><code>string</code></p></td><td><p>Yes</p></td><td><p>The URI of the model to download, for example, <code>hf://meta-llama/Meta-Llama-3-70B</code> or <code>s3://bucket/model-path</code>. This field is immutable after creation.</p></td></tr>
<tr><td><p><code>spec.modelSize</code></p></td><td><p><code>Quantity</code></p></td><td><p>Yes</p></td><td><p>The approximate size of the model, for example, <code>140Gi</code>. Used for resource allocation and to verify the model fits within the node group storage limit.</p></td></tr>
<tr><td><p><code>spec.nodeGroups</code></p></td><td><p><code>[]string</code></p></td><td><p>Yes</p></td><td><p>A list of <code>LocalModelNodeGroup</code> names that specify which nodes receive the cached model. At least one node group is required.</p></td></tr>
<tr><td><p><code>spec.serviceAccountName</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>The service account to use for credential lookup during model download.</p></td></tr>
<tr><td><p><code>spec.storage.key</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>The storage key in the secret for this object.</p></td></tr>
<tr><td><p><code>spec.storage.parameters</code></p></td><td><p><code>map[string]string</code></p></td><td><p>No</p></td><td><p>Parameters to override the default storage credentials and configuration.</p></td></tr>
</tbody>
</table>

**`LocalModelCache` status fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>status.nodeStatus</code></p></td><td><p><code>map[string]NodeStatus</code></p></td><td><p>The download status for each node, keyed by node name. Values: <code>NodeNotReady</code>, <code>NodeDownloadPending</code>, <code>NodeDownloading</code>, <code>NodeDownloaded</code>, <code>NodeDownloadError</code>.</p></td></tr>
<tr><td><p><code>status.copies.available</code></p></td><td><p><code>int</code></p></td><td><p>The number of nodes that have the model downloaded and available.</p></td></tr>
<tr><td><p><code>status.copies.total</code></p></td><td><p><code>int</code></p></td><td><p>The total number of nodes where the model is expected to be downloaded.</p></td></tr>
<tr><td><p><code>status.copies.failed</code></p></td><td><p><code>int</code></p></td><td><p>The number of nodes where the download failed.</p></td></tr>
<tr><td><p><code>status.inferenceServices</code></p></td><td><p><code>[]NamespacedName</code></p></td><td><p>A list of <code>InferenceService</code> resources that use this cached model, identified by namespace and name.</p></td></tr>
</tbody>
</table>

**Example `LocalModelCache` resource**

```yaml
apiVersion: serving.kserve.io/v1alpha1
kind: LocalModelCache
metadata:
  name: llama3-70b-cache
spec:
  sourceModelUri: "hf://meta-llama/Meta-Llama-3-70B"
  modelSize: "140Gi"
  nodeGroups:
    - gpu-nodes
```

## LocalModelNamespaceCache {#localmodelnamespacecache-crd .section}

The `LocalModelNamespaceCache` custom resource is a namespace-scoped variant of `LocalModelCache`. Only `InferenceService` workloads in the same namespace can use the cached model. You can configure the cache to use node-local storage or a shared persistent volume.

For a shared-storage cache, configure `pvcRef` instead of `nodeGroups`. The referenced persistent volume claim must be in the same namespace and provide filesystem `ReadWriteMany` access with enough capacity for the model weights. The `pvcRef` value is immutable after cache creation.

**`LocalModelNamespaceCache` spec fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spec.sourceModelUri</code></p></td><td><p><code>string</code></p></td><td><p>Yes</p></td><td><p>The URI of the model to download. This field is immutable after creation.</p></td></tr>
<tr><td><p><code>spec.modelSize</code></p></td><td><p><code>Quantity</code></p></td><td><p>Yes</p></td><td><p>The approximate size of the model.</p></td></tr>
<tr><td><p><code>spec.nodeGroups</code></p></td><td><p><code>[]string</code></p></td><td><p>No</p></td><td><p>A list of <code>LocalModelNodeGroup</code> names used for node-local caching. You cannot configure <code>nodeGroups</code> together with <code>pvcRef</code>.</p></td></tr>
<tr><td><p><code>spec.pvcRef</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>The name of a persistent volume claim in the same namespace that stores the cached model weights on shared storage. The claim must use <code>Filesystem</code> volume mode and support <code>ReadWriteMany</code> access. You cannot configure <code>pvcRef</code> together with <code>nodeGroups</code>. This field is immutable after creation.</p></td></tr>
<tr><td><p><code>spec.serviceAccountName</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>The service account to use for credential lookup.</p></td></tr>
<tr><td><p><code>spec.storage.key</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>The storage key in the secret for this object.</p></td></tr>
<tr><td><p><code>spec.storage.parameters</code></p></td><td><p><code>map[string]string</code></p></td><td><p>No</p></td><td><p>Parameters to override the default storage credentials and configuration.</p></td></tr>
</tbody>
</table>

The status fields for `LocalModelNamespaceCache` are identical to those of `LocalModelCache`.

**Example `LocalModelNamespaceCache` resource**

```yaml
apiVersion: serving.kserve.io/v1alpha1
kind: LocalModelNamespaceCache
metadata:
  name: llama3-70b-cache
  namespace: my-project
spec:
  sourceModelUri: "hf://meta-llama/Meta-Llama-3-70B"
  modelSize: "140Gi"
  nodeGroups:
    - gpu-nodes
```

**Example `LocalModelNamespaceCache` resource that uses shared storage**

```yaml
apiVersion: serving.kserve.io/v1alpha1
kind: LocalModelNamespaceCache
metadata:
  name: sklearn-model-sharedpvc
  namespace: my-models
spec:
  sourceModelUri: gs://kfserving-examples/models/sklearn/1.0/model
  modelSize: 10Mi
  pvcRef: shared-models-sharedpvc
```

## LocalModelNodeGroup {#localmodelnodegroup-crd .section}

The `LocalModelNodeGroup` custom resource is a cluster-scoped resource that defines a group of nodes for model caching, including storage limits and `PersistentVolume` specifications.

**`LocalModelNodeGroup` spec fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spec.storageLimit</code></p></td><td><p><code>Quantity</code></p></td><td><p>Yes</p></td><td><p>The maximum total storage for cached models on each node in this group, for example, <code>500Gi</code>.</p></td></tr>
<tr><td><p><code>spec.persistentVolumeSpec</code></p></td><td><p><code>PersistentVolumeSpec</code></p></td><td><p>Yes</p></td><td><p>The <code>PersistentVolume</code> template used to provision storage on each node. The <code>local.path</code> must be <code>/var/lib/kserve/models</code>. Includes <code>accessModes</code>, <code>capacity</code>, <code>local</code>, <code>nodeAffinity</code>, <code>persistentVolumeReclaimPolicy</code>, <code>storageClassName</code>, and <code>volumeMode</code>.</p></td></tr>
<tr><td><p><code>spec.persistentVolumeClaimSpec</code></p></td><td><p><code>PersistentVolumeClaimSpec</code></p></td><td><p>Yes</p></td><td><p>The <code>PersistentVolumeClaim</code> template used to request storage on each node. Includes <code>accessModes</code>, <code>resources.requests.storage</code>, <code>storageClassName</code>, and <code>volumeMode</code>.</p></td></tr>
</tbody>
</table>

**`LocalModelNodeGroup` status fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>status.used</code></p></td><td><p><code>Quantity</code></p></td><td><p>The used storage space on any node for this node group.</p></td></tr>
<tr><td><p><code>status.available</code></p></td><td><p><code>Quantity</code></p></td><td><p>The available storage space on any node for this node group.</p></td></tr>
</tbody>
</table>

**Example `LocalModelNodeGroup` resource**

```yaml
apiVersion: serving.kserve.io/v1alpha1
kind: LocalModelNodeGroup
metadata:
  name: gpu-nodes
spec:
  storageLimit: "500Gi"
  persistentVolumeSpec:
    accessModes:
      - ReadWriteOnce
    capacity:
      storage: "500Gi"
    local:
      path: /var/lib/kserve/models
    nodeAffinity:
      required:
        nodeSelectorTerms:
          - matchExpressions:
              - key: kserve/localmodel
                operator: In
                values:
                  - worker
    persistentVolumeReclaimPolicy: Retain
    storageClassName: ""
    volumeMode: Filesystem
  persistentVolumeClaimSpec:
    accessModes:
      - ReadWriteOnce
    resources:
      requests:
        storage: "500Gi"
    storageClassName: ""
    volumeMode: Filesystem
```

## LocalModelNode {#localmodelnode-crd .section}

The `LocalModelNode` custom resource is a cluster-scoped resource that tracks the download status of models on a specific node. The `localmodel-controller-manager` creates and updates these resources automatically.

**`LocalModelNode` spec fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spec.localModels</code></p></td><td><p><code>[]LocalModelInfo</code></p></td><td><p>Yes</p></td><td><p>A list of models assigned to this node for caching. Each entry includes the <code>sourceModelUri</code>, <code>modelName</code>, and optionally the <code>namespace</code> and <code>nodeGroup</code>.</p></td></tr>
</tbody>
</table>

**`LocalModelInfo` fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>sourceModelUri</code></p></td><td><p><code>string</code></p></td><td><p>Yes</p></td><td><p>The URI of the model source.</p></td></tr>
<tr><td><p><code>modelName</code></p></td><td><p><code>string</code></p></td><td><p>Yes</p></td><td><p>The name used as the subdirectory name to store the model on the local file system.</p></td></tr>
<tr><td><p><code>namespace</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>The namespace of the <code>LocalModelNamespaceCache</code> CR. Empty for cluster-scoped <code>LocalModelCache</code> resources.</p></td></tr>
<tr><td><p><code>nodeGroup</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>The <code>LocalModelNodeGroup</code> that this model belongs to.</p></td></tr>
<tr><td><p><code>serviceAccountName</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>The service account used for credential lookup.</p></td></tr>
<tr><td><p><code>storage</code></p></td><td><p><code>LocalModelStorageSpec</code></p></td><td><p>No</p></td><td><p>Storage credential configuration for model download.</p></td></tr>
<tr><td><p><code>storage.key</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>The key in the <code>storage-config</code> secret that contains the download credentials.</p></td></tr>
<tr><td><p><code>storage.parameters</code></p></td><td><p><code>map[string]string</code></p></td><td><p>No</p></td><td><p>Parameters to override the default storage credentials and configuration.</p></td></tr>
</tbody>
</table>

**`LocalModelNode` status fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>status.modelStatus</code></p></td><td><p><code>map[string]ModelStatus</code></p></td><td><p>The download status for each model on this node, keyed by model name. Values: <code>ModelDownloadPending</code>, <code>ModelDownloading</code>, <code>ModelDownloaded</code>, <code>ModelDownloadError</code>.</p></td></tr>
</tbody>
</table>

## NodeStatus and ModelStatus values {#nodestatus-values .section}

**NodeStatus values \(used in `LocalModelCache` and `LocalModelNamespaceCache`\)**

<table>
<thead>
<tr><th>Value</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>NodeNotReady</code></p></td><td><p>The node is not ready for model downloads.</p></td></tr>
<tr><td><p><code>NodeDownloadPending</code></p></td><td><p>The download job is created but has not started.</p></td></tr>
<tr><td><p><code>NodeDownloading</code></p></td><td><p>The model is being downloaded to the node.</p></td></tr>
<tr><td><p><code>NodeDownloaded</code></p></td><td><p>The model is downloaded and ready for use.</p></td></tr>
<tr><td><p><code>NodeDownloadError</code></p></td><td><p>The download failed on this node.</p></td></tr>
</tbody>
</table>

**ModelStatus values \(used in `LocalModelNode`\)**

<table>
<thead>
<tr><th>Value</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>ModelDownloadPending</code></p></td><td><p>The download is queued but has not started.</p></td></tr>
<tr><td><p><code>ModelDownloading</code></p></td><td><p>The model is currently being downloaded.</p></td></tr>
<tr><td><p><code>ModelDownloaded</code></p></td><td><p>The model is available on this node.</p></td></tr>
<tr><td><p><code>ModelDownloadError</code></p></td><td><p>The download failed for this model on this node.</p></td></tr>
</tbody>
</table>
