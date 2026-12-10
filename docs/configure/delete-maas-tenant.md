---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a MaaS tenant {#delete-maas-tenant}

You can delete a MaaS tenant by removing the `AITenant` custom resource. The controller cleans up controller-managed resources but preserves the tenant namespace and user-created resources to protect user data.

## Prerequisites

-   You have cluster administrator privileges for the OpenShift cluster.
-   You have access to OpenShift CLI \(`oc`\).
-   You have identified the tenant to delete.

## About this task

When cleanup operands are available, the controller revokes API keys associated with the tenant during deletion. If the shared `Config` or the tenant's `MaasTenantConfig` is missing or terminating, the controller skips revocation and records an `APIKeysRevoked` condition with reason `RevocationOperandsUnavailable`. This reason reports skipped cleanup, not confirmed key invalidation.

!!! important
    MaaS multi-tenancy is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  List existing `AITenant` resources to confirm the tenant to delete:

    ```terminal
    $ oc get aitenant -n ai-tenants
    ```

2.  Optional: Review MaaS resources in the tenant namespace before deletion:

    ```terminal
    $ oc get maassubscription,maasauthpolicy,maasmodelref -n ai-tenant-<tenant_name>
    ```

3.  Delete the `AITenant` custom resource:

    ```terminal
    $ oc delete aitenant <tenant_name> -n ai-tenants
    ```

    where:

    `<tenant_name>`
    :   Specifies the name of the tenant to delete.

        The controller finalizer runs an ordered cleanup sequence: attempts to revoke active API keys, deletes the `MaasTenantConfig` CR, removes controller-created Roles and `RoleBindings`, releases gateway authentication policies and claim resources, and removes the finalizer. If required cleanup operands cannot be restored, revocation is skipped and the `AITenant` status records the reason.

4.  Monitor the deletion progress:

    ```terminal
    $ oc get aitenant <tenant_name> -n ai-tenants -w
    ```

    The `AITenant` shows a `Terminating` phase during cleanup. After API-key invalidation completes, cleanup can take several minutes. The finalizer force-removal timeout applies only after invalidation completes; if invalidation remains stuck, deletion remains blocked indefinitely. While the resource still exists, inspect its status with `oc get aitenant <tenant_name> -n ai-tenants -o yaml`. If `APIKeysRevoked` is `True` with reason `RevocationOperandsUnavailable`, key revocation was skipped; do not treat deletion as confirmation that the keys were invalidated. When the condition reason is `RevocationJobCompleted`, verify that a previously valid key is rejected. When the finalizer completes, the `AITenant` resource is removed.

5.  Verify that controller-managed resources were cleaned up:

    ```terminal
    $ oc get aitenant <tenant_name> -n ai-tenants
    ```

    Expected output: `Error from server (NotFound): aitenants.maas.opendatahub.io "<tenant_name>" not found`

    ```terminal
    $ oc get maastenantconfig default-tenant -n ai-tenant-<tenant_name>
    ```

    Expected output: `Error from server (NotFound)` confirming the `MaasTenantConfig` was deleted.

6.  Remove user-created `RoleBindings` in the preserved tenant namespace:

    !!! important
        Stale `RoleBindings` that reference the deleted tenant’s Roles can silently re-enable access for former authorized users if you re-create a tenant with the same name. Always review and remove stale `RoleBindings` before or after deleting a tenant.

    ```terminal
    $ oc get rolebindings -n ai-tenant-<tenant_name>
    ```

    Delete any stale `RoleBindings` that reference the deleted tenant’s Roles:

    ```terminal
    $ oc delete rolebinding <rolebinding_name> -n ai-tenant-<tenant_name>
    ```

7.  Optional: Delete the Gateway and Route if they are no longer needed:

    ```terminal
    $ oc delete gateway <gateway_name> -n openshift-ingress
    $ oc delete route <gateway_name> -n openshift-ingress
    ```

    where:

    `<gateway_name>`
    :   Specifies the name of the Gateway associated with the tenant. The Gateway name defaults to the `AITenant` name but might differ if a custom name was specified in `spec.gateway.name`.

        The controller does not manage or delete the Gateway or Route because they are external prerequisites. A Route exists only if one was manually created or auto-provisioned by the Gateway controller.

8.  Optional: Delete the preserved tenant namespace if no user data needs to be retained:

    ```terminal
    $ oc delete namespace ai-tenant-<tenant_name>
    ```

    The following table summarizes the cleanup behavior for tenant resources:

    **Tenant deletion cleanup behavior**

    <table>
    <thead>
    <tr><th>Resource</th><th>Cleanup behavior</th><th>Action required</th></tr>
    </thead>
    <tbody>
    <tr><td><p><code>AITenant</code> CR</p></td><td><p>Deleted automatically</p></td><td><p>None</p></td></tr>
    <tr><td><p><code>MaasTenantConfig</code> CR</p></td><td><p>Deleted automatically</p></td><td><p>None</p></td></tr>
    <tr><td><p>Controller-created Roles</p></td><td><p>Deleted automatically</p></td><td><p>None</p></td></tr>
    <tr><td><p>Per-tenant <code>maas-api</code> Deployment</p></td><td><p>Deleted automatically</p></td><td><p>None</p></td></tr>
    <tr><td><p>Gateway <code>AuthPolicy</code></p></td><td><p>Deleted automatically</p></td><td><p>None</p></td></tr>
    <tr><td><p>User-created <code>RoleBindings</code></p></td><td><p>Preserved</p></td><td><p>Review and delete manually</p></td></tr>
    <tr><td><p><code>HTTPRoute</code> (internal API routing)</p></td><td><p>Deleted automatically</p></td><td><p>None</p></td></tr>
    <tr><td><p>Gateway and OpenShift Route (external access)</p></td><td><p>Preserved</p></td><td><p>Delete manually if no longer needed</p></td></tr>
    <tr><td><p>Tenant namespace</p></td><td><p>Preserved</p></td><td><p>Delete manually after data review</p></td></tr>
    </tbody>
    </table>

    !!! warning
        If you re-create a tenant with the same name without removing stale `RoleBindings`, those `RoleBindings` reference the newly created Roles and can re-enable access for former authorized users. Always review `RoleBindings` in the tenant namespace before or after deleting a tenant.
