---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure shared storage for model cache content {#GUID-30fa41db-4964-4553-a91a-d2d817904acc}

Configure a namespace model cache to store model weights on a shared persistent volume instead of copying them to each serving node.

Use shared storage when multiple replicas or workloads in the same namespace need access to the same cached model content. The cache imports the model weights to the persistent volume and serving workloads read the model directly from that shared location.

This configuration is an alternative to node-local model caching. It does not create a model-sized copy on each serving node.

## Prerequisites {.section}

-   You have enabled Model Cache on your cluster.
-   You have a persistent volume claim in the same namespace as the namespace model cache. The claim uses `Filesystem` volume mode, supports `ReadWriteMany` access, and has enough capacity for the model weights.
-   You know the model source URI and the model size that the cache must store.
-   The cluster can access the model source, for example, a public model in Google Cloud Storage.
-   If you deploy the example model, you have a serving runtime that supports scikit-learn models.

## Configure the shared model cache {.section}

The following example uses a persistent volume claim named `shared-models-sharedpvc` in the `my-models` namespace, and a public scikit-learn model from Google Cloud Storage. Replace these values with the claim and the model that you want to use.

1.  Save the following example as `shared-model-cache.yaml`. Set `spec.pvcRef` to the name of the shared persistent volume claim. Do not set `spec.nodeGroups`.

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

    The `spec.sourceModelUri` and `spec.pvcRef` values cannot be changed after the cache is created. To change either value, create a new cache resource.

2.  Create the cache in the namespace that contains the persistent volume claim:

    ```terminal
    $ oc apply -f shared-model-cache.yaml
    ```

3.  Wait for the import to complete before you deploy a serving workload that uses the model:

    ```terminal
    $ oc wait --for=condition=Ready=True \
      localmodelnamespacecache/sklearn-model-sharedpvc \
      -n my-models --timeout=10m
    ```

    If the wait times out, check the `Ready` condition for the reason and message. If KServe created the import job, check its logs in the `my-models` namespace.

4.  To serve the cached model, deploy an `InferenceService` in the same namespace. Set `spec.predictor.model.storageUri` to the same value as the cache `spec.sourceModelUri`.


## Verify the cached model {.section}

Verify that the cache reports a ready state and that its import job completed successfully. If the cache is pending, failed, stale, or ambiguous, the serving workload does not use the model from the cache.

Deploy the serving workload with the same model source URI that you used for the cache. When the cache is ready, multiple replicas can read the model weights from the shared persistent volume.

Inspect the serving pod specification and verify that the pod mounts `shared-models-sharedpvc`.

## Retry a failed import {.section}

Retry an import only after the destination has been cleared and no serving workload is using the cache. The failed import job remains available for troubleshooting. If the source or destination must change, create a new cache resource.
