---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View and manage MaaS custom resources {#GUID-88c11b57-bf01-4a56-942e-9c5be49e6740}

You can view and manage these custom resources by using the OpenShift console or OpenShift CLI \(`oc`\).

## Procedure

1.  To view custom resources by using the console, navigate to **Administration** → **CustomResourceDefinitions** and search for the resource name.

2.  To list resource instances by using the CLI, run the following commands:

    ```terminal
    $ oc get maassubscriptions -n models-as-a-service
    $ oc get maasmodelrefs -n <namespace>
    $ oc get aitenants -n ai-tenants
    $ oc get maastenantconfigs.maas.opendatahub.io -n <tenant_namespace>
    $ oc get maasconfig default
    $ oc get externalproviders.inference.opendatahub.io -n <namespace>
    $ oc get externalmodels.inference.opendatahub.io -n <namespace>
    ```

3.  To view the YAML configuration of a specific resource, run the following commands:

    ```terminal
    $ oc get maassubscription <subscription_name> -n models-as-a-service -o yaml
    $ oc get maastenantconfigs.maas.opendatahub.io default-tenant -n <tenant_namespace> -o yaml
    $ oc get aitenant <tenant_name> -n ai-tenants -o yaml
    $ oc get externalprovider <provider_name> -n <namespace> -o yaml
    $ oc get externalmodel <model_name> -n <namespace> -o yaml
    ```


## Next steps

!!! note
    The `Tenant` custom resource is deprecated. The MaaS controller migrates the `Tenant` resource to a `MaasTenantConfig` resource. The `Tenant` custom resource definition remains registered during the migration window so that existing clusters can copy MaaS-managed settings into `MaasTenantConfig/default-tenant` and preserve legacy gateway and OIDC values for `AITenant` bootstrap. Use `AITenant` for tenant-level configuration and `MaasTenantConfig` for tenant runtime configuration.
