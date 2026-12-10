---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Provision a MaaS tenant {#provision-maas-tenant}

Provision an isolated MaaS tenant by creating an `AITenant` custom resource after the current preview prerequisites are ready.

## Prerequisites

!!! important
    MaaS multi-tenancy is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process. For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

-   You have completed the [multi-tenancy prerequisites](maas-multi-tenancy-prerequisites.md).
-   You have selected a unique tenant name and any required gateway or identity configuration.
-   You have cluster administrator privileges or equivalent access to create the tenant resource.

## Procedure

1.  Create an `AITenant` custom resource by using the API version and fields documented for your OpenShift AI release.

    ```yaml
    apiVersion: maas.opendatahub.io/v1alpha1
    kind: AITenant
    metadata:
      name: <tenant_name>
      namespace: <tenant_management_namespace>
    spec:
      gateway:
        name: <gateway_name>
    ```

    The API version, management namespace, and supported specification fields are preview details. Confirm them against the documentation for the release that you are evaluating.

2.  Wait for the tenant resource to report that reconciliation is complete.

    ```bash
    $ oc get aitenant <tenant_name> -n <tenant_management_namespace> -w
    ```

    Use the current release's documented readiness signal. Do not treat a lifecycle value as a complete health classification.

3.  Assess the tenant by following [Assess MaaS tenant health](assess-maas-tenant-health.md).


## Verification

The tenant resource is created and ready for the current preview verification workflow. Controller-managed resource names and topology can change between preview releases.

## Additional resources

-   [Multi-tenancy prerequisites for Models-as-a-Service](maas-multi-tenancy-prerequisites.md)
-   [Assess MaaS tenant health](assess-maas-tenant-health.md)
-   [Grant MaaS tenant access](grant-maas-tenant-access.md)
