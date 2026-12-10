---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy an `InferenceService` with a cached model {#deploying-an-inferenceservice-with-a-cached-model}

You can deploy an `InferenceService` that uses a locally cached model copy instead of downloading the model from remote storage. When the `storageUri` in an `InferenceService` matches the `sourceModelUri` of a `LocalModelCache` or `LocalModelNamespaceCache` resource, `KServe` automatically detects the cached copy and mounts it directly. This significantly reduces startup time compared to downloading the model from remote storage on every pod start.

## Prerequisites

-   You have created a `LocalModelCache` or `LocalModelNamespaceCache` resource and the model is fully downloaded. For more information, see [Cache a model on cluster nodes](caching-a-model-on-cluster-nodes.md) or [Cache a model within a namespace](caching-a-model-within-a-namespace.md). All nodes in the cache resource show a status of `NodeDownloaded`.
-   You have installed the OpenShift CLI \(`oc`\).

## Procedure

1.  Create a YAML file named `inference-service.yaml` with the following content:

    ```yaml
    apiVersion: serving.kserve.io/v1beta1
    kind: InferenceService
    metadata:
      name: <inferenceservice_name>
      namespace: <target_namespace>
    spec:
      predictor:
        model:
          modelFormat:
            name: <model_format>
          storageUri: <model_uri>
          runtime: <serving_runtime>
    ```

    In the preceding YAML, set the following values.

    `<inferenceservice_name>`
    :   Specifies a name for the `InferenceService`.

    `<target_namespace>`
    :   Specifies the namespace where the `InferenceService` is deployed. For namespace-scoped caching, this must match the namespace of the `LocalModelNamespaceCache` resource.

    `<model_format>`
    :   Specifies the serialization format of the model, for example, `pytorch`. Other valid values include `tensorflow`, `onnx`, and `huggingface`. This field specifies the model format, not the serving runtime.

    `<model_uri>`
    :   Specifies the model URI. This value must match the `sourceModelUri` field of the `LocalModelCache` or `LocalModelNamespaceCache` resource.

    `<serving_runtime>`
    :   Specifies the serving runtime to use for the model, for example, `vllm-runtime`.

    !!! important
        The `storageUri` value must exactly match the `sourceModelUri` of the `LocalModelCache` or `LocalModelNamespaceCache` resource, or be a subdirectory of it. `KServe` uses a mutating admission webhook to match the `storageUri` against cached model URIs at resource creation time. If a match is found, `KServe` annotates the `InferenceService` with the cached model’s PVC reference so that the pod mounts the local copy instead of downloading from remote storage.

2.  Deploy the `InferenceService`:

    ```terminal
    $ oc apply -f inference-service.yaml
    ```


## Verification

1.  Verify that the `InferenceService` pod starts without a lengthy model download:

    ```terminal
    $ oc get pods -n <target_namespace> -w
    ```

    The pod transitions from `Pending` to `Running` significantly faster than a non-cached deployment, confirming that the cached model is used.

2.  Verify that the `InferenceService` is ready:

    ```terminal
    $ oc get inferenceservice <inferenceservice_name> -n <target_namespace>
    ```

    The `READY` column shows `True`.

3.  Verify that the `InferenceService` is listed in the cache resource:

    ```terminal
    $ oc get localmodelcache <cache_name> -o jsonpath='{.status.inferenceServices}'
    ```

    The output includes the deployed `InferenceService`.
