---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
keyword:
  - MaasTenantConfig
  - MaaS tenant configuration
  - API key expiration
  - MaaS telemetry
---

# MaasTenantConfig custom resource reference {#maas-tenant-config-reference .reference}

The `MaasTenantConfig` custom resource stores per-tenant runtime configuration for Models-as-a-Service \(MaaS\), including API key, telemetry, API translation, and scaling settings.

## Resource identity {.section}

-   **API group**: `maas.opendatahub.io`
-   **API version**: `v1alpha1`
-   **Kind**: `MaasTenantConfig`
-   **Plural**: `maastenantconfigs`
-   **Scope**: Namespaced

## Tenancy lifecycle {.section}

The controller creates one `MaasTenantConfig` resource named `default-tenant` in each tenant namespace during `AITenant` reconciliation. The resource is a per-namespace singleton: do not create additional `MaasTenantConfig` resources in a tenant namespace, and do not rename or recreate the existing resource.

The resource namespace depends on the tenant:

-   For the default tenant, the tenant namespace is `models-as-a-service`.
-   For an additional tenant, the tenant namespace is `ai-tenant-<tenant_name>`.

The `MaasTenantConfig` must reach a `Ready` state before the `AITenant` reports an active status. Platform context such as gateway and OIDC settings belongs to the `AITenant` resource, not to the `MaasTenantConfig`.

The deprecated `Tenant` custom resource is not the configuration source for new deployments. In OpenShift AI 3.6, the controller migrates the previous `Tenant` resource to a `MaasTenantConfig` resource. Configure API key, telemetry, and API translation settings on the `MaasTenantConfig` resource.

## MaasTenantConfig spec fields {.section}

**MaasTenantConfig spec fields**

| Field | Description |
|---|---|
| `spec.apiKeys.maxExpirationDays` | Maximum expiration period, in days, that a user can request when creating an API key in the tenant. If not set, the default is 90 days. Changes apply only to API keys created after the change. |
| `spec.apiKeys.deletionRetentionDays` | Number of days that an API key invalidated by a lifecycle event is retained in a soft-deleted state before the key is physically deleted. If not set, the default is 90 days. |
| `spec.telemetry.enabled` | Enables telemetry collection and the tenant EnvoyFilter. If not set, the default is `true`. |
| `spec.telemetry.metrics.captureOrganization` | Adds the organization identifier as a dimension to telemetry metrics. If not set, the default is `true`. |
| `spec.telemetry.metrics.captureUser` | Adds the authenticated user ID as a user dimension to telemetry metrics. If not set, the default is `false`. Enabling this option increases metric cardinality and can significantly increase Prometheus database size. Ensure that your use of user identifiers meets your privacy requirements. |
| `spec.telemetry.metrics.captureGroup` | Adds group labels to telemetry metrics. If not set, the default is `false`, to reduce metric cardinality. |
| `spec.telemetry.metrics.captureModelUsage` | Tracks model-specific usage patterns in telemetry metrics. If not set, the default is `true`. |
| `spec.telemetry.logs.captureOrganization` | Adds the subscription organization ID to usage logs as `organization_id`. If not set, the default is `true`. This setting is independent of `spec.telemetry.metrics.captureOrganization`. |
| `spec.telemetry.logs.captureUser` | Adds the authenticated user ID to usage logs as `user_id`. If not set, the default is `false`. This setting is independent of `spec.telemetry.metrics.captureUser`. Ensure that your use of user identifiers meets your privacy requirements. |
| `spec.apiTranslation.enabled` | Permits only the API translation directions that the installed translation components support. Omitted and `false` both disable API translation for new tenants. Enable API translation to use external models with an Anthropic Messages API format. |
| `spec.guardrails` | Attaches reusable guardrail policies at the MaaS tenant configuration scope. References resolve in the tenant namespace and must not specify a namespace. Selections are additive with the `AITenant` baseline and lower scopes. |
| `spec.maasApi.replicas` | Overrides the replica count of the tenant `maas-api` deployment. A value in the `MaasTenantConfig` takes precedence over the `maas.opendatahub.io/maas-api-replicas` annotation. |
| `spec.maasApi.resources` | Overrides the resource requests and limits for the `maas-api` container. When set, the value replaces the entire resource block instead of merging with it. |
| `spec.payloadProcessing`, `spec.payloadPreProcessing` | Configure replica count, resource requests and limits, and horizontal pod autoscaling for the payload-processing and payload-preprocessing deployments. When you enable autoscaling, the `replicas` value sets the minimum replica count. |

!!! note
    For fields that this topic does not describe, use the custom resource definition on your cluster as the authoritative source:

    ```terminal
    $ oc describe crd maastenantconfigs.maas.opendatahub.io
    ```

## MaasTenantConfig status fields {.section}

**MaasTenantConfig status fields**

| Field | Description |
|---|---|
| `status.phase` | High-level lifecycle phase of the tenant configuration: `Pending`, `Active`, `Degraded`, or `Failed`. |
| `status.infraNamespace` | Infrastructure namespace where the tenant `maas-api` instance and the `maas-db-config` secret are deployed. When you rotate database credentials, update the secret in this namespace. |
| `status.conditions` | Conditions that report the latest observations for the tenant configuration. The condition types are `Ready`, `DependenciesAvailable`, `MaaSPrerequisitesAvailable`, `DeploymentsAvailable`, and `Degraded`. The `Ready` condition aggregates the tenant state for the platform operator. |

When you list `MaasTenantConfig` resources, the `READY`, `REASON`, `AGE`, and `INFRANAMESPACE` columns report the `Ready` condition status and reason, the resource age, and the infrastructure namespace.

```terminal
$ oc get maastenantconfig default-tenant -n models-as-a-service
```

```text
NAME             READY   REASON       AGE   INFRANAMESPACE
default-tenant   True    Reconciled   5m    redhat-ai-gateway-infra
```

## Example {.section}

The following example configures a 30-day API key expiration limit, enables telemetry with model usage capture, and enables API translation for a tenant:

```yaml
apiVersion: maas.opendatahub.io/v1alpha1
kind: MaasTenantConfig
metadata:
  name: default-tenant
  namespace: models-as-a-service
spec:
  apiKeys:
    maxExpirationDays: 30
  telemetry:
    enabled: true
    metrics:
      captureOrganization: true
      captureModelUsage: true
  apiTranslation:
    enabled: true
```

<related-links>
&#10;    <link format="dita" href="aitenant-cr-reference.dita" scope="local"/>&#10;    <link format="markdown" href="maas-tenant-rbac-reference.md" scope="local"/>&#10;    <link format="dita" href="maas-multi-tenancy-known-limitations.dita" scope="local"/>&#10;  
</related-links>
