---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Connect an `LLMInferenceService` model deployment to MaaS {#configure-maas-model-tenant-resolution}

Connect an `LLMInferenceService`-backed model deployment to MaaS.

## Prerequisites

!!! important
    Automatic tenant selection when you omit `spec.tenantRef` is a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\), might not be functionally complete, and Red Hat does not recommend using them in production. For more information, see [Technology Preview Features - Scope of Support](https://access.redhat.com/support/offerings/techpreview).

-   The default `AITenant` resource references a `Gateway`. In a single-tenant deployment, this is the default tenant's `Gateway`.
-   The model backend's `HTTPRoute` references the `Gateway` for the tenant that should serve the model deployment. The route must not reference Gateways owned by different `AITenant` resources.

## About this task

Automatic tenant selection supports single-tenant and multi-tenant deployments. For resolution behavior and the `spec.tenantRef` field, see [Tenant assignment for MaaS model deployments](maas-model-ref-tenant-resolution.md).

This procedure applies to `MaaSModelRef` resources that reference an `LLMInferenceService`.

The `AITenant` admission webhook prevents more than one tenant from claiming the same `Gateway`. It does not validate an `HTTPRoute`. MaaSModelRef reconciliation derives the tenant from the route's Gateway parent references. If no tenant owns a referenced Gateway, or the route matches Gateways owned by different tenants, the `MaaSModelRef` reports a resolution failure. For details, see the tenant assignment reference.

## Procedure

1.  Create a YAML manifest file named *model\_ref\_name*.yaml with the following content:

    ```
    apiVersion: maas.opendatahub.io/v1alpha1
    kind: MaaSModelRef
    metadata:
      name: model_ref_name
      namespace: model_namespace
    spec:
      modelRef:
        kind: LLMInferenceService
        name: llm_inference_service_name
    ```

2.  Apply the manifest to the cluster:

    ```
    $ oc apply -f model_ref_name.yaml
    ```

    Wait for the `MaaSModelRef` to reach a `Ready` state. If it reports `Failed`, inspect `status.conditions` and verify that the route's Gateway parent references are owned by the intended tenant. The AITenant webhook checks Gateway ownership uniqueness; it does not check route references.

3.  Verify that the tenant was resolved correctly:

    ```
    $ oc get maasmodelref model_ref_name -n model_namespace -o yaml
    ```

    Confirm that `status.resolvedTenantRef` contains the expected tenant. If it is empty, inspect the `MaaSModelRef` conditions for a resolution error; a Gateway without an owning `AITenant` or route parent references owned by different tenants prevent automatic resolution.

    ```
    status:
      conditions:
      - type: Ready
        status: "True"
      resolvedTenantRef: tenant_name
    ```
