---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Cache a model on cluster nodes {#caching-a-model-on-cluster-nodes}

You can create a `LocalModelCache` custom resource \(CR\) to pre-download a model from remote storage and cache it on designated cluster nodes. A `LocalModelCache` resource is cluster-scoped, so any `InferenceService` in any namespace can use the cached model.

## Prerequisites

-   You have cluster administrator privileges or permissions to create cluster-scoped resources.
-   You have enabled model caching in the `DataScienceCluster` CR. For more information, see [Enable model caching](enabling-model-caching.md) in *Configuring your model-serving platform*.
-   A `LocalModelNodeGroup` exists for the target nodes. The Operator creates one automatically when you enable model caching. To cache models on a subset of nodes, see [Configure node groups for model caching](configuring-node-groups-for-model-caching.md) in *Configuring your model-serving platform*.
-   You have configured download credentials in the `kserve-localmodel-jobs` namespace. For more information, see [Configure model cache download credentials](configuring-model-cache-credentials.md) in *Configuring your model-serving platform*.
-   You have installed the OpenShift CLI \(`oc`\).

## Procedure

1.  Create a YAML file named `local-model-cache.yaml` with the following content:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha1
    kind: LocalModelCache
    metadata:
      name: <cache_name>
    spec:
      sourceModelUri: <model_uri>
      modelSize: <model_size>
      nodeGroups:
        - <node_group_name>
      storage:
        key: <storage_key>
    ```

    In the preceding YAML, set the following values.

    `<cache_name>`
    :   Specifies a descriptive name for the cache resource, for example, `llama3-70b-cache`.

    `<model_uri>`
    :   Specifies the URI of the model to download. For Hugging Face Hub models, use the format `hf://<organization>/<model_name>`, for example, `hf://meta-llama/Meta-Llama-3-70B`. For S3-compatible storage, use the format `s3://<bucket>/<path>`.

    `<model_size>`
    :   Specifies the approximate size of the model, for example, `140Gi`. This value determines the resource allocation for the download job and is used to verify that the model fits within the node group’s storage limit.

    `<node_group_name>`
    :   Specifies the name of the `LocalModelNodeGroup` where the model is cached.

    `<storage_key>`
    :   Specifies the key name in the `storage-config` secret that contains the download credentials. This must match the key you created when configuring download credentials. Omit the `storage` section if the model source is publicly accessible.

    !!! note
        The `sourceModelUri` field is immutable after creation. To change the model URI, delete the `LocalModelCache` resource and create a new one.

2.  Create the `LocalModelCache` resource:

    ```terminal
    $ oc apply -f local-model-cache.yaml
    ```

    The `localmodel-controller-manager` creates download jobs in the `kserve-localmodel-jobs` namespace. The download jobs fetch the model artifacts from the specified URI and store them on local storage on each target node.

3.  Check the download status:

    ```terminal
    $ oc get localmodelcache <cache_name> -oyaml
    ```

    In the output, the `status.copies` field shows how many nodes have the model available. The `status.nodeStatus` field shows the download status for each node.


## Verification

1.  Verify that the model copies are available on all target nodes:

    ```terminal
    $ oc get localmodelcache <cache_name> -o jsonpath='{.status.copies}'
    ```

    The output shows the number of available copies matching the total number of target nodes:

    ```json
    {"available":2,"total":2}
    ```

2.  Verify the per-node status:

    ```terminal
    $ oc get localmodelcache <cache_name> -o jsonpath='{.status.nodeStatus}'
    ```

    Each node shows a status of `NodeDownloaded`:

    ```json
    {"node-1":"NodeDownloaded","node-2":"NodeDownloaded"}
    ```


## Next steps

-   [Deploy an `InferenceService` with a cached model](deploying-an-inferenceservice-with-a-cached-model.md)
