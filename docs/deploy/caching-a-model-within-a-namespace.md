---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Cache a model within a namespace {#caching-a-model-within-a-namespace}

You can create a `LocalModelNamespaceCache` custom resource \(CR\) to pre-download and cache a model that is available only to `InferenceService` workloads in the same namespace. Use namespace-scoped caching when you need to restrict model access to a specific project.

## Prerequisites

-   You have permissions to create `LocalModelNamespaceCache` resources in the target namespace.
-   You have enabled model caching in the `DataScienceCluster` CR. For more information, see [Enable model caching](enabling-model-caching.md) in *Configuring your model-serving platform*.
-   A `LocalModelNodeGroup` exists for the target nodes. The Operator creates one automatically when you enable model caching. To cache models on a subset of nodes, see [Configure node groups for model caching](configuring-node-groups-for-model-caching.md) in *Configuring your model-serving platform*.
-   You have configured download credentials in the `kserve-localmodel-jobs` namespace. For more information, see [Configure model cache download credentials](configuring-model-cache-credentials.md) in *Configuring your model-serving platform*.
-   You have installed the OpenShift CLI \(`oc`\).

## About this task

If several replicas in the same namespace must read the same model content, you can store the model weights once on a shared persistent volume instead of caching them on node groups. For more information, see [Configure shared storage for model cache content](configure-shared-model-storage.md).

## Procedure

1.  Create a YAML file named `local-model-namespace-cache.yaml` with the following content:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha1
    kind: LocalModelNamespaceCache
    metadata:
      name: <cache_name>
      namespace: <target_namespace>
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
    :   Specifies a descriptive name for the cache resource.

    `<target_namespace>`
    :   Specifies the namespace where the cached model is accessible. Only `InferenceService` workloads in this namespace can use the cached model.

    `<model_uri>`
    :   Specifies the URI of the model to download, for example, `hf://meta-llama/Meta-Llama-3-70B`.

    `<model_size>`
    :   Specifies the approximate size of the model, for example, `140Gi`.

    `<node_group_name>`
    :   Specifies the name of the `LocalModelNodeGroup` where the model is cached.

    `<storage_key>`
    :   Specifies the key name in the `storage-config` secret that contains the download credentials. This must match the key you created when configuring download credentials. Omit the `storage` section if the model source is publicly accessible.

2.  Create the `LocalModelNamespaceCache` resource:

    ```terminal
    $ oc apply -f local-model-namespace-cache.yaml
    ```

3.  Check the download status:

    ```terminal
    $ oc get localmodelnamespacecache <cache_name> -n <target_namespace> -oyaml
    ```

    The `status.nodeStatus` field shows the download status for each node.


## Verification

-   Verify that the model copies are available:

    ```terminal
    $ oc get localmodelnamespacecache <cache_name> -n <target_namespace> -o jsonpath='{.status.copies}'
    ```

    The output shows the number of available copies matching the total number of target nodes.


## Next steps

-   [Deploy an `InferenceService` with a cached model](deploying-an-inferenceservice-with-a-cached-model.md)
