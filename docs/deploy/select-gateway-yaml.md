---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Select gateways by using YAML {#select-gateway-yaml}

Set the gateways of an `LLMInferenceService` model in YAML. Use YAML to manage gateways as code, or to send traffic to one listener of a gateway.

## Prerequisites

-   You have enabled distributed inference as described in [Enabling distributed inference](enabling-distributed-inference.dita).
-   You have permission to create `LLMInferenceService` resources in your namespace.
-   At least one gateway has a listener that takes routes from your namespace.
-   You have a model stored in S3-compatible storage, a persistent volume claim \(PVC\), an OCI container registry, or accessible through a URI.

## About this task

You can edit a model that you created in YAML in the wizard later. The wizard keeps each gateway reference that has a `name` and a `namespace`. It does not keep the `sectionName` field, and it drops any reference without a `namespace`. For more information, see [Edit gateway selections for an LLMInferenceService](edit-gateway-selections-for-an-llminferenceservice.md).

## Procedure

1.  Create a YAML file for your `LLMInferenceService` with gateway references, for example:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha1
    kind: LLMInferenceService
    metadata:
      name: <llmisvc_name>
      namespace: <namespace>
    spec:
      modelSource:
        storageUri: <storage_uri>
      runtime:
        name: <runtime_name>
      router:
        gateway:
          refs:
            - name: <gateway_name>
              namespace: <gateway_namespace>
    ```

    where:

    `<llmisvc_name>`
    :   Specifies the name for your `LLMInferenceService`.

    `<namespace>`
    :   Specifies the name of your project namespace.

    `<storage_uri>`
    :   Specifies the location of your model, such as `s3://my-bucket/my-model/` or `pvc://my-pvc/my-model/`.

    `<runtime_name>`
    :   Specifies the serving runtime to use, such as `vllm-runtime`.

    `<gateway_name>`
    :   Specifies the name of the gateway to use.

    `<gateway_namespace>`
    :   Specifies the gateway namespace.

    To use the default gateway, `openshift-ai-inference` in `openshift-ingress`, set `gateway: {}` and omit `refs`.

2.  Optional: To use more than one gateway, add more entries to the `refs` list, for example:

    ```yaml
      router:
        gateway:
          refs:
            - name: <gateway_name_1>
              namespace: <gateway_namespace_1>
            - name: <gateway_name_2>
              namespace: <gateway_namespace_2>
    ```

3.  Optional: To attach the route to one listener of a gateway, add the `sectionName` field to the reference, for example:

    ```yaml
      router:
        gateway:
          refs:
            - name: <gateway_name>
              namespace: <gateway_namespace>
              sectionName: <listener_name>
    ```

    where:

    `<listener_name>`
    :   Specifies the name of a listener in the `Gateway` resource.

4.  Apply the YAML file by running the following command:

    ```bash
    $ oc apply -f <filename>.yaml
    ```


## Verification

1.  Check that the `LLMInferenceService` exists by running the following command:

    ```bash
    $ oc get llminferenceservices <llmisvc_name> -n <namespace>
    ```

    where:

    `<llmisvc_name>`
    :   Specifies the name of your `LLMInferenceService`.

    `<namespace>`
    :   Specifies the name of your project namespace.

2.  Check the gateway references by running the following command:

    ```bash
    $ oc get llminferenceservices <llmisvc_name> -n <namespace> -o jsonpath='{.spec.router.gateway.refs}'
    ```

    The output lists each gateway reference that you set.

3.  Check that the `LLMInferenceService` is ready by running the following command:

    ```bash
    $ oc get llminferenceservices <llmisvc_name> -n <namespace> -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}'
    ```

    The output is `True` when the service is ready.
