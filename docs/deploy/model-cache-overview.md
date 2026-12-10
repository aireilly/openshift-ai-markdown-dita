---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model cache for faster inference startup {#model-cache-overview}

You can use Model Cache to pre-download and store model weights on node-local storage or on shared persistent storage. Model Cache reduces the time it takes for model serving workloads to start by making model content available before the workload receives requests.

## Cold start latency and model caching {#_cold_start_latency_and_model_caching .section}

Cold start latency is the delay between when a model serving pod starts and when it is ready to serve inference requests. This delay occurs primarily because the pod must download the model from remote storage before it can begin serving.

Model Cache can address this delay by pre-downloading model weights to storage that is available to the serving workload. With node-local caching, the model is available on designated nodes. With shared storage caching, the model is imported once to a persistent volume and can be read by multiple serving replicas in the namespace. The serving workload does not need to create a model-sized copy on each node.

## Custom resources {#_custom_resources .section}

Model Cache uses custom resources to manage cached models:

`LocalModelCache`
:   A cluster-scoped resource that defines a model to pre-download and cache on configured nodes.

`LocalModelNamespaceCache`
:   A namespace-scoped resource that can cache model weights on configured node groups or on a shared persistent volume. When you configure `pvcRef`, the persistent volume claim must be in the same namespace, and you cannot configure `nodeGroups` in the same resource.

`LocalModelNodeGroup`
:   A cluster-scoped resource that defines a group of nodes for caching.

`LocalModelNode`
:   A cluster-scoped resource that tracks download status on a specific node.

## Cluster-scoped and namespace-scoped caching {#_cluster_scoped_and_namespace_scoped_caching .section}

Model Cache supports cluster-scoped and namespace-scoped cached models. Namespace-scoped caches are available only to workloads in the same namespace.

A namespace-scoped cache can use a shared persistent volume when the cache is configured with `pvcRef`. The cache imports the model weights to that volume and serving workloads read the cached content after the cache reports that it is ready.

<related-links>
&#10;    <link format="markdown" href="configure-shared-model-storage.md" scope="local"/>&#10;  
</related-links>
