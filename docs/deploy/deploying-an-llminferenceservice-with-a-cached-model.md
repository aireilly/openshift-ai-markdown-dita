---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy an `LLMInferenceService` with a cached model {#deploying-an-llminferenceservice-with-a-cached-model}

You can deploy an `LLMInferenceService` that uses a locally cached model copy instead of downloading the model from remote storage. When the `spec.model.uri` in an `LLMInferenceService` matches the `sourceModelUri` of a `LocalModelCache` or `LocalModelNamespaceCache` resource, KServe automatically detects the cached copy and mounts it directly. This significantly reduces startup time compared to downloading the model from remote storage on every pod start.

## Prerequisites

-   You have created a `LocalModelCache` or `LocalModelNamespaceCache` resource and the model is fully downloaded. For more information, see [Cache a model on cluster nodes](caching-a-model-on-cluster-nodes.md) or [Cache a model within a namespace](caching-a-model-within-a-namespace.md). All nodes in the cache resource show a status of `NodeDownloaded`.
-   You have installed the OpenShift CLI \(`oc`\).

## Procedure

1.  Create a YAML file named `llm-inference-service.yaml` with the following content:

    ```yaml
    apiVersion: inference.rhaieng.openshift.io/v1alpha1
    kind: LLMInferenceService
    metadata:
      name: <service_name>
      namespace: <target_namespace>
    spec:
      model:
        uri: <model_uri>
        name: <model_name>
    ```

    In the preceding YAML, set the following values.

    `<service_name>`
    :   Specifies a name for the `LLMInferenceService`.

    `<target_namespace>`
    :   Specifies the namespace where the `LLMInferenceService` is deployed. For namespace-scoped caching, this must match the namespace of the `LocalModelNamespaceCache` resource.

    `<model_uri>`
    :   Specifies the model URI. This value must match the `sourceModelUri` field of the `LocalModelCache` or `LocalModelNamespaceCache` resource.

    `<model_name>`
    :   Specifies the model name, for example, `Qwen/Qwen3-0.6B`.

    !!! important
        The `spec.model.uri` value must exactly match the `sourceModelUri` of the `LocalModelCache` or `LocalModelNamespaceCache` resource, or be a subdirectory of it. KServe uses a mutating admission webhook to match the URI against cached model URIs at resource creation time. If a match is found, KServe annotates the resource with the cached model’s PVC reference so that the pod mounts the local copy instead of downloading from remote storage.

2.  Deploy the `LLMInferenceService`:

    ```terminal
    $ oc apply -f llm-inference-service.yaml
    ```


## Verification

1.  Verify that the `LLMInferenceService` pods start without a lengthy model download:

    ```terminal
    $ oc get pods -n <target_namespace> -w
    ```

    The pods transition from `Pending` to `Running` significantly faster than a non-cached deployment, confirming that the cached model is used.

2.  Verify that the `LLMInferenceService` is ready:

    ```terminal
    $ oc get llminferenceservice <service_name> -n <target_namespace>
    ```

    The `READY` column shows `True`.
