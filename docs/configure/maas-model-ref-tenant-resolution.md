---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Tenant assignment for MaaS model deployments {#maas-model-ref-tenant-resolution}

MaaS can derive the tenant for a model deployment when `spec.tenantRef` is omitted.

## Automatic tenant selection {.section}

!!! important
    Automatic tenant selection when you omit `spec.tenantRef` is a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\), might not be functionally complete, and Red Hat does not recommend using them in production. For more information, see [Technology Preview Features - Scope of Support](https://access.redhat.com/support/offerings/techpreview).

Use automatic tenant selection for routine deployments. Omit `spec.tenantRef` so MaaS derives the tenant from the `Gateway` referenced by the model backend's `HTTPRoute`. In a single-tenant deployment, MaaS uses the default tenant's `Gateway`. In a multi-tenant deployment, the `HTTPRoute` `Gateway` identifies the tenant. Set `spec.tenantRef` only as an advanced override when a use case requires direct control of tenant assignment.

## Gateway ownership and resolution errors {.section}

The `AITenant` admission webhook prevents more than one tenant from claiming the same `Gateway`. The webhook does not validate an `HTTPRoute`. MaaSModelRef reconciliation reads the route's Gateway parent references to resolve the tenant.

If no `AITenant` owns a referenced `Gateway`, tenant resolution fails with a descriptive condition. If the route matches Gateways owned by different tenants, reconciliation fails because it cannot select one tenant. Check the route's parent references and the tenant Gateway assignments. Set `spec.tenantRef` explicitly only when an advanced use case requires an override; an explicit reference remains subject to validation.

## Field reference {.section}

| Field | Required | Description |
|---|---|---|
| `spec.modelRef` | Required | Reference to the `LLMInferenceService` resource that provides the model backend. Specify `kind` as `LLMInferenceService` and provide the resource `name`. The model reference has no `namespace` field. MaaS resolves the referenced `LLMInferenceService` in the same namespace as the `MaaSModelRef`. |
| `spec.tenantRef` | Optional | Name of the `AITenant` to associate with the model deployment. |
| `status.resolvedTenantRef` | Status, read-only | Name of the `AITenant` derived after automatic tenant selection succeeds. When the resource is `Pending` or `Failed`, this field is not populated. When `spec.tenantRef` is set explicitly, MaaS copies its value to this field. |

## Example: set a tenant explicitly {.section}

For example, set `spec.tenantRef` when a route matches `Gateway` resources owned by different `AITenant` resources and the deployment requires direct tenant control.

```yaml
apiVersion: maas.opendatahub.io/v1alpha1
kind: MaaSModelRef
metadata:
  name: model_ref_name
  namespace: model_namespace
spec:
  modelRef:
    kind: LLMInferenceService
    name: llm_inference_service_name
  tenantRef: tenant_name
```
