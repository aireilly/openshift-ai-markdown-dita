---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MaaS tenant RBAC reference {#maas-tenant-rbac-reference}

When you create an `AITenant`, the controller creates two Roles for tenant administration. You can use this reference to understand the permissions granted by each Role and how to identify Role names for your tenants.

!!! important
    MaaS multi-tenancy is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

**Controller-created Roles:**

The controller creates the following Roles for each `AITenant`:

**Roles created by the AITenant controller**

<table>
<thead>
<tr><th>Role</th><th>Namespace</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td><p><code>aitenant-&lt;tenant_name&gt;-tenant-admin</code></p></td><td><p>Tenant namespace</p></td><td><p>Manage tenant-scoped MaaS resources: subscriptions, authorization policies, tenant configuration, and model references.</p></td></tr>
<tr><td><p><code>aitenant-&lt;tenant_name&gt;-object-admin</code></p></td><td><p><code>ai-tenants</code> infrastructure namespace</p></td><td><p>Read the specific <code>AITenant</code> object to view tenant bootstrap status.</p></td></tr>
</tbody>
</table>

For long tenant names, the controller truncates the Role name and appends a hash to fit within the Kubernetes 63-character name limit. To find the exact Role name, list `Roles` by `tenant_name`:

```terminal
$ oc get roles -A -l ai-gateway.opendatahub.io/tenant=<tenant_name>
```

**Tenant-admin Role permissions:**

The tenant-admin Role in the tenant namespace grants the following permissions:

**Tenant-admin Role permissions**

<table>
<thead>
<tr><th>Resource</th><th>Allowed verbs</th></tr>
</thead>
<tbody>
<tr><td><p><code>maasauthpolicies.maas.opendatahub.io</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td></tr>
<tr><td><p><code>maassubscriptions.maas.opendatahub.io</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td></tr>
<tr><td><p><code>maastenantconfigs.maas.opendatahub.io</code> (restricted to <code>default-tenant</code> instance)</p></td><td><p><code>get</code>, <code>update</code>, <code>patch</code></p></td></tr>
<tr><td><p><code>maasmodelrefs.maas.opendatahub.io</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
</tbody>
</table>

The object-admin Role in the `ai-tenants` infrastructure namespace grants `get` access to the specific `AITenant` object.

**Role lifecycle:**

Controller-created Roles and their controller-owned `RoleBindings` are deleted when the `AITenant` is deleted. User-created `RoleBindings` in the tenant namespace and infrastructure namespace are preserved.

!!! warning
    Review and remove stale user-created `RoleBindings` before deleting or re-creating a tenant with the same name. Stale `RoleBindings` that reference the re-created Roles can re-enable access for former authorized users.

## Additional resources

-   [Grant MaaS tenant access](grant-maas-tenant-access.md)
-   [AITenant custom resource reference](aitenant-cr-reference.dita)
