---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
keyword:
  - MaaS migration
  - Tenant
  - MaasTenantConfig
  - AITenant
---

# Migrate a legacy MaaS tenant configuration {#migrate-legacy-maas-tenant-configuration .task}

During an upgrade, the Models-as-a-Service \(MaaS\) controller migrates the deprecated `Tenant` custom resource to a `MaasTenantConfig` custom resource and preserves legacy gateway and OIDC settings on the `AITenant` resource.

## Prerequisites

-   You have upgraded OpenShift AI and Models-as-a-Service is enabled.
-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.
-   You have access to the OpenShift CLI \(`oc`\).

## About this task

The `Tenant` custom resource is deprecated and is replaced by the `MaasTenantConfig` and `AITenant` custom resources. The `Tenant` custom resource definition remains registered during the migration window so that existing clusters can copy MaaS-managed settings into `MaasTenantConfig/default-tenant` and preserve legacy gateway and OIDC values for `AITenant` bootstrap.

The controller performs the migration automatically. During reconciliation, it copies `spec.apiKeys` and `spec.telemetry` from the legacy `Tenant` resource only when the corresponding field is not already set on the `MaasTenantConfig` resource. It copies `spec.externalOIDC` to `AITenant.spec.oidc` only when the `AITenant` resource does not specify OIDC settings, and it copies `spec.gatewayRef.name` to `AITenant.spec.gateway.name` only when the `AITenant` resource does not specify a gateway.

After the migration completes, the controller annotates and then deletes the legacy `Tenant` resource. A cluster that has completed the migration does not contain a `Tenant` resource. This is expected and does not indicate a failed deployment.

## Procedure

1.  Check whether the cluster still contains a legacy `Tenant` resource:

    ```terminal
    $ oc get tenants.maas.opendatahub.io -n models-as-a-service
    ```

    If the command reports `No resources found`, the migration has already completed or the cluster never used the legacy resource. Skip the remaining steps.

2.  Before the migration runs, verify that the legacy gateway reference can be migrated:

    ```terminal
    $ oc get tenants.maas.opendatahub.io default-tenant -n models-as-a-service -o jsonpath='{.spec.gatewayRef}'
    ```

    `AITenant` migration supports the gateway name only. If the legacy resource sets `spec.gatewayRef.namespace` to a namespace other than the gateway namespace configured for your deployment, the migration fails. To resolve this, either update the controller gateway namespace configuration or remove `spec.gatewayRef.namespace` from the legacy resource before the migration runs.

3.  Verify that the `MaasTenantConfig` resource for the tenant exists and is ready:

    ```terminal
    $ oc get maastenantconfig default-tenant -n models-as-a-service
    $ oc get maastenantconfig default-tenant -n models-as-a-service -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}'
    ```

    The controller creates the resource during `AITenant` reconciliation and copies the legacy values when it creates or updates the resource.

4.  Confirm that the legacy values were copied to the new resources:

    ```terminal
    $ oc get maastenantconfig default-tenant -n models-as-a-service -o jsonpath='{.spec}'
    $ oc get aitenant models-as-a-service -n ai-tenants -o jsonpath='{.spec.oidc}{"\n"}{.spec.gateway}'
    ```

    Compare the values with the legacy configuration that you recorded before the upgrade. A field that was already set on the new resource is not overwritten by the legacy value.

5.  Confirm that the controller marked and removed the legacy resource:

    ```terminal
    $ oc get tenants.maas.opendatahub.io default-tenant -n models-as-a-service -o jsonpath='{.metadata.annotations}'
    ```

    After the migration, the legacy resource carries the annotations `maas.opendatahub.io/deprecated-by: MaasTenantConfig` and `maas.opendatahub.io/migrated-to: default-tenant`. The controller deletes the resource after these annotations are set and after `spec.apiKeys` and `spec.telemetry` match the values on the `MaasTenantConfig` resource.


## Verification

-   The tenant `MaasTenantConfig` resource contains the legacy API key and telemetry settings.
-   The `AITenant` resource contains the legacy OIDC and gateway settings, if the legacy resource specified them.
-   No `Tenant` resource remains in the `models-as-a-service` namespace.

## Troubleshooting {.section .tasktroubleshooting}

If the migration does not complete:

-   If the `AITenant` resource reports a gateway namespace error, the legacy `spec.gatewayRef.namespace` value does not match the configured gateway namespace. Update the controller gateway namespace configuration or remove the legacy namespace value, and then retry.
-   If the legacy `Tenant` resource remains after the migration, compare its `spec.apiKeys` and `spec.telemetry` values with the `MaasTenantConfig` values. The controller deletes the legacy resource only when the values match.
-   If a legacy setting is missing from the new resources, check whether the corresponding field was already set on the `MaasTenantConfig` or `AITenant` resource. Existing values are not overwritten during the migration; set the value manually if the existing value is not the one you require.

## Additional resources

-   [MaasTenantConfig custom resource reference](../configure/maas-tenant-config-reference.md)
-   [AITenant custom resource reference](../configure/aitenant-cr-reference.dita)
