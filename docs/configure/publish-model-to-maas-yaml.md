---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Publish a model to Models-as-a-Service by using YAML {#publish-model-to-maas-yaml}

You can publish a deployed model to Models-as-a-Service \(MaaS\) by creating a `MaaSModelRef` custom resource. After you publish the model, administrators can add it to MaaS subscriptions and authorization policies.

## Prerequisites

-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.
-   You have access to OpenShift CLI \(`oc`\).
-   You have deployed Models-as-a-Service.
-   You have deployed a model using one of the supported serving methods:
    -   LLM-D distributed inference
    -   vLLM runtime
    -   External LLM provider

        Verify that the backend resource exists by running `oc get llminferenceservices -n <namespace>` for Distributed Inference with llm-d or vLLM models, or `oc get externalmodels -n <namespace>` for external models.


## Procedure

1.  Create a YAML file named, for example, `maasmodelref.yaml`, defining the `MaaSModelRef` custom resource:

    ```yaml
    apiVersion: maas.opendatahub.io/v1alpha1
    kind: MaaSModelRef
    metadata:
      name: <model_ref_name>
      namespace: <model_namespace>
    spec:
      modelRef:
        kind: <backend_kind>
        name: <backend_resource_name>
    ```

    where:

    `metadata.name`
    :   Specifies a unique resource name for the model reference.

    `metadata.namespace`
    :   Specifies the namespace where the model reference is created. This must be the same namespace as the backend resource.

    `spec.modelRef.kind`
    :   Specifies the backend resource type. Allowed values: `LLMInferenceService`, `ExternalModel`.

    `spec.modelRef.name`
    :   Specifies the name of the backend resource \(for example, an `LLMInferenceService` or `ExternalModel` resource\).

        !!! note
            For models served using the vLLM runtime or LLM-D distributed inference, use `kind: LLMInferenceService`. For models hosted by external providers such as OpenAI or Anthropic, use `kind: ExternalModel`.

        The following example shows a configuration for a vLLM model:

        ```yaml
        apiVersion: maas.opendatahub.io/v1alpha1
        kind: MaaSModelRef
        metadata:
          name: llama-3-8b-instruct
          namespace: model-serving
        spec:
          modelRef:
            kind: LLMInferenceService
            name: llama-3-8b-instruct
        ```

        The following example shows a configuration for an external model:

        ```yaml
        apiVersion: maas.opendatahub.io/v1alpha1
        kind: MaaSModelRef
        metadata:
          name: gpt-4-turbo
          namespace: external-models
        spec:
          modelRef:
            kind: ExternalModel
            name: gpt-4-turbo
        ```

2.  Optional: Add the `tenantRef` field to set the tenant explicitly, for example when the model backend's `HTTPRoute` references Gateways owned by different `AITenant` resources, or when a shared `ExternalModel` is attached to more than one `Gateway`:

    ```yaml
    apiVersion: maas.opendatahub.io/v1alpha1
    kind: MaaSModelRef
    metadata:
      name: <model_ref_name>
      namespace: <model_namespace>
    spec:
      modelRef:
        kind: <backend_kind>
        name: <backend_resource_name>
      tenantRef: <aitenant_name>
    ```

    where:

    `tenantRef`
    :   Specifies the name of the `AITenant` that this model belongs to. The controller resolves the correct tenant gateway from the `AITenant` instead of using namespace-based inference. The admission webhook validates that `tenantRef` references an existing `AITenant`.

        When you omit `tenantRef`, MaaS derives the tenant from the `Gateway` that the model backend's `HTTPRoute` references. This requires the route to reference Gateways owned by a single `AITenant`. If the route references Gateways owned by different `AITenant` resources, remove the ambiguous Gateway reference or set `tenantRef` explicitly.

        This also applies to external models. When an `ExternalModel` is attached to only one `Gateway`, omit `tenantRef` from its `MaaSModelRef`. When an `ExternalModel` is attached to more than one `Gateway`, create one `MaaSModelRef` per tenant and set `tenantRef` on each one.

        After the controller resolves the tenant, the `status.resolvedTenantRef` field shows the assigned tenant name.

3.  Optional: If you need to override the auto-discovered endpoint URL, add the `endpointOverride` field:

    ```yaml
    apiVersion: maas.opendatahub.io/v1alpha1
    kind: MaaSModelRef
    metadata:
      name: <model_ref_name>
      namespace: <model_namespace>
    spec:
      modelRef:
        kind: <backend_kind>
        name: <backend_resource_name>
      endpointOverride: <custom_endpoint_url>
    ```

4.  Apply the YAML file:

    ```terminal
    $ oc apply -f maasmodelref.yaml
    ```


## Verification

-   Verify that the model reference was created:

    ```terminal
    $ oc get maasmodelref <model_ref_name> -n <model_namespace>
    ```

-   Check the model reference status:

    ```terminal
    $ oc get maasmodelref <model_ref_name> -n <model_namespace> -o jsonpath='{.status.phase}'
    ```

    Expected output: `Ready`

    If the status shows `Failed`, check the condition details for the cause:

    ```terminal
    $ oc get maasmodelref <model_ref_name> -n <model_namespace> -o jsonpath='{.status.conditions}'
    ```

    A `Failed` status typically indicates that the referenced backend resource, such as an `LLMInferenceService` or `ExternalModel`, does not exist or is not ready in the specified namespace.

-   Verify that the model displays in the MaaS model list:

    ```terminal
    $ oc get maasmodelref -A
    ```

-   Verify that the model is accessible through the MaaS gateway:

    ```terminal
    $ curl -H "Authorization: Bearer <api_key>" \
      https://<maas_gateway_url>/v1/models | jq '.data[].id'
    ```

    The output includes the published model ID.


!!! note
    Publishing a model creates a reference for MaaS, but does not grant any user access. To make the model accessible to users, an administrator must include the model in a subscription and create a matching authorization policy.

## Next steps

-   [Create a subscription using YAML](create-maas-subscription-yaml.md)
