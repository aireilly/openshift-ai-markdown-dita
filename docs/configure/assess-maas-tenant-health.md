---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
keyword:
  - MaaS tenant health
  - AITenant
  - MaasTenantConfig
  - TenantsHealthy
---

# Assess MaaS tenant health {#assess-maas-tenant-health .task}

Assess the reported health of the MaaS platform and of a provisioned tenant by reviewing the `TenantsHealthy` condition, the tenant `AITenant` status, and the tenant `MaasTenantConfig` status.

## Prerequisites

!!! important
    MaaS multi-tenancy is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process. For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

-   You have provisioned a tenant by using the current release's instructions.
-   You have access to the OpenShift CLI \(`oc`\) and cluster administrator privileges for the cluster where Models-as-a-Service \(MaaS\) is deployed.
-   You understand that health visibility is an operational signal, not a guaranteed diagnosis.

## About this task

The exact health states, aggregation rules, permissions, and resource mappings can change while this feature is in Technology Preview. Record the release and configuration used for your evaluation.

## Procedure

1.  Review the aggregate tenant health of the MaaS deployment:

    ```terminal
    $ oc get maasconfig default -o jsonpath='{.status.conditions[?(@.type=="TenantsHealthy")]}' | jq
    ```

    The `TenantsHealthy` condition summarizes the health of all MaaS tenants. A `True` status indicates that all tenants are healthy. A `False` status indicates that one or more tenants are unhealthy.

2.  Inspect the tenant's `AITenant` resource and its current status:

    ```terminal
    $ oc get aitenant <tenant_name> -n ai-tenants
    $ oc describe aitenant <tenant_name> -n ai-tenants
    ```

    The `AITenant` reports the tenant lifecycle state and conditions. If `ai-tenants` is not the tenant management namespace in your deployment, use the namespace that your cluster administrator configured.

3.  Inspect the tenant's `MaasTenantConfig` resource and its current status:

    ```terminal
    $ oc get maastenantconfig default-tenant -n <tenant_namespace>
    $ oc describe maastenantconfig default-tenant -n <tenant_namespace>
    ```

    The controller creates one `MaasTenantConfig` resource named `default-tenant` in each tenant namespace, and the resource must reach a `Ready` state before the `AITenant` is marked active. For the default tenant, the tenant namespace is `models-as-a-service`. For an additional tenant, the tenant namespace is `ai-tenant-<tenant_name>`.

4.  Check the tenant workflow that you intend to evaluate.

    For example, verify that an authorized tenant user can access the model or service endpoint that the current release documents. Do not assume that a particular endpoint, response code, dashboard view, or model list is available unless the release documentation confirms it.

5.  If the reported information or tenant workflow indicates a problem, follow the current release's MaaS administration troubleshooting guidance.

6.  Review the reported health information again after the relevant checks are complete.

    Record the observed result and any unresolved limitation. Technology Preview content does not guarantee recovery, remediation, or root-cause identification.


<related-links>
&#10;    <link format="html" href="https://access.redhat.com/support/offerings/techpreview/" scope="external">&#10;      <linktext>Technology Preview Features Support Scope</linktext>&#10;    </link>&#10;    <link format="markdown" href="assess-maas-tenant-health.md" scope="local"/>&#10;    <link format="markdown" href="maas-admin-troubleshooting-ref.md" scope="local"/>&#10;    <link format="dita" href="maas-multi-tenancy-known-limitations.dita" scope="local"/>&#10;    <link format="markdown" href="maas-tenant-config-reference.md" scope="local">&#10;      <linktext>MaasTenantConfig custom resource reference</linktext>&#10;    </link>&#10;  
</related-links>
