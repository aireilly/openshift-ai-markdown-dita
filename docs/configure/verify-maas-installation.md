---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Verify Models-as-a-Service deployment {#verify-maas-installation}

After you deploy Models-as-a-Service, you can run a series of checks to confirm that the required custom resources, monitoring components, and tenant configuration are in place.

## Prerequisites

-   You have deployed Models-as-a-Service.
-   You have access to OpenShift CLI \(`oc`\).
-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.

## Procedure

1.  Verify that the MaaS component is enabled in the `DataScienceCluster` custom resource:

    ```terminal
    $ oc get dsc default-dsc -o jsonpath='{.status.conditions[?(@.type=="ModelsAsAServiceReady")]}' | jq
    ```

    Expected output shows the `ModelsAsAServiceReady` condition with `status: "True"`:

    ```json
    {
      "lastTransitionTime": "2026-08-26T12:00:00Z",
      "message": "Component reconciled successfully",
      "reason": "ReconcileCompleted",
      "status": "True",
      "type": "ModelsAsAServiceReady"
    }
    ```

    !!! note
        The `AIGatewayReady` condition indicates that the AI Gateway Operator is healthy, but does not indicate that MaaS is enabled. Check the `ModelsAsAServiceReady` condition to verify that MaaS is fully deployed.

2.  Verify that the Models-as-a-Service \(MaaS\) custom resource definitions \(CRDs\) are installed:

    ```terminal
    $ oc get crd | grep -E 'maas.opendatahub.io|aitenants'
    ```

    Expected output shows the following CRDs:

    ```text
    aitenants.maas.opendatahub.io
    maasauthpolicies.maas.opendatahub.io
    maasmodelrefs.maas.opendatahub.io
    maassubscriptions.maas.opendatahub.io
    maastenantconfigs.maas.opendatahub.io
    tenants.maas.opendatahub.io
    ```

    !!! note
        The `Tenant` custom resource is deprecated. The MaaS controller migrates the `Tenant` resource to a `MaasTenantConfig` resource. The `Tenant` custom resource definition remains registered during the migration window so that existing clusters can copy MaaS-managed settings into `MaasTenantConfig/default-tenant` and preserve legacy gateway and OIDC values for `AITenant` bootstrap. Use `MaasTenantConfig` and `AITenant` to verify and configure the tenant.

3.  Verify that User Workload Monitoring is enabled on the cluster:

    ```terminal
    $ oc get namespace openshift-user-workload-monitoring
    ```

    If the namespace exists, User Workload Monitoring is enabled. If the namespace is not found, User Workload Monitoring is not enabled and the MaaS deployment might show as `Degraded`.

4.  Verify that the `MaasTenantConfig` custom resource exists in the `models-as-a-service` namespace:

    ```terminal
    $ oc get maastenantconfigs.maas.opendatahub.io -n models-as-a-service
    ```

    Expected output shows the default tenant's `MaasTenantConfig` resource:

    ```text
    NAME             READY   REASON       AGE   INFRANAMESPACE
    default-tenant   True    Reconciled   5m    redhat-ai-gateway-infra
    ```

5.  Check the status of the `MaasTenantConfig` custom resource:

    ```terminal
    $ oc get maastenantconfigs.maas.opendatahub.io default-tenant -n models-as-a-service -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}'
    ```

    Expected output:

    ```text
    True
    ```

    The following values indicate the deployment status:

    `True`
    :   Indicates that the MaaS deployment is successful and all prerequisites are met.

    `False` or `Degraded`
    :   Indicates missing prerequisites or configuration issues. Check the condition message for details:

        ```terminal
        $ oc get maastenantconfigs.maas.opendatahub.io default-tenant -n models-as-a-service -o jsonpath='{.status.conditions[?(@.type=="Ready")].message}'
        ```

6.  Verify that the default tenant's `AITenant` custom resource is active:

    ```terminal
    $ oc get aitenant models-as-a-service -n ai-tenants
    ```

    Expected output lists the `models-as-a-service` `AITenant` resource.

7.  Optional: If you plan to use external models, verify that the `ExternalModel` CRD is available:

    ```terminal
    $ oc get crd externalmodels.maas.opendatahub.io
    ```

    Expected output shows the CRD details:

    ```text
    NAME                                  CREATED AT
    externalmodels.maas.opendatahub.io   2026-04-28T10:15:30Z
    ```


## Verification

-   All MaaS CRDs are deployed and available.
-   User Workload Monitoring is enabled on the cluster.
-   The `MaasTenantConfig` custom resource shows a `Ready` status with reason `Reconciled`.
-   The `models-as-a-service` `AITenant` is active.

## Troubleshooting {.section .tasktroubleshooting}

If the `MaasTenantConfig` status shows `False` or `Degraded`:

-   Verify that User Workload Monitoring is enabled on the cluster.
-   Verify that all platform, Operator, gateway, and configuration prerequisites are met. For more information, see [Platform and Operator prerequisites for Models-as-a-Service](maas-prerequisites.md).
-   Check that the PostgreSQL database secret `maas-db-config` exists in the infrastructure namespace. In OpenShift AI 3.5 and later, the default infrastructure namespace is `redhat-ai-gateway-infra`. To determine the infrastructure namespace for your deployment, run `oc get maastenantconfig default-tenant -n models-as-a-service -o jsonpath='{.status.infraNamespace}'`.
-   Verify that Red Hat Connectivity Link is installed and the `Kuadrant` custom resource is ready.
-   Review the `MaasTenantConfig` and `AITenant` condition messages for specific error details.

## Next steps

-   To optionally test your MaaS deployment using a model simulator, see [MaaS models](https://rh-aiservices-bu.github.io/rhoai-maas-guide/modules/main/05-maas-models.html) and [Verification](https://rh-aiservices-bu.github.io/rhoai-maas-guide/modules/main/06-verification.html) in the Models-as-a-Service companion guide.

## Additional resources

-   [MaasTenantConfig custom resource reference](maas-tenant-config-reference.md)
-   [Enabling monitoring for user-defined projects](https://docs.redhat.com/en/documentation/monitoring_stack_for_red_hat_openshift/4.20/html/configuring_user_workload_monitoring/preparing-to-configure-the-monitoring-stack-uwm#enabling-monitoring-for-user-defined-projects-uwm_preparing-to-configure-the-monitoring-stack-uwm)
-   [Models-as-a-Service companion guide](https://rh-aiservices-bu.github.io/rhoai-maas-guide/modules/main/index.html)
