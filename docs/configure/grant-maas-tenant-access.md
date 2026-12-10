---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Grant MaaS tenant access {#grant-maas-tenant-access}

After you provision a MaaS tenant, the controller creates Roles but does not create `RoleBindings`. You must create `RoleBindings` to grant users, groups, or service accounts access to manage tenant resources.

## Prerequisites

-   You have provisioned an `AITenant` and it shows `Ready` status.
-   You have cluster administrator privileges for the OpenShift cluster.
-   You have access to OpenShift CLI \(`oc`\).

## Procedure

1.  Identify the tenant-admin Role name in the tenant namespace.

    For a tenant named `red-team`, the Role name is `aitenant-red-team-tenant-admin`.

    For long tenant names, the controller truncates the Role name and appends a hash. To find the exact Role name, list Roles by tenant label:

    ```terminal
    $ oc get roles -n ai-tenant-<tenant_name> \
      -l ai-gateway.opendatahub.io/tenant=<tenant_name>
    ```

2.  Create a `RoleBinding` to grant tenant-admin access.

    To grant access to a group:

    ```terminal
    $ oc create rolebinding <tenant_name>-tenant-admins \
      --role=aitenant-<tenant_name>-tenant-admin \
      --group=<group_name> \
      -n ai-tenant-<tenant_name>
    ```

    where:

    `<tenant_name>`
    :   Specifies the name of the tenant.

    `<group_name>`
    :   Specifies the OpenShift group or OIDC group to grant access.

        To grant access to an individual user:

        ```yaml
        apiVersion: rbac.authorization.k8s.io/v1
        kind: RoleBinding
        metadata:
          name: <tenant_name>-tenant-admin
          namespace: ai-tenant-<tenant_name>
        subjects:
          - kind: User
            apiGroup: rbac.authorization.k8s.io
            name: <username>
        roleRef:
          apiGroup: rbac.authorization.k8s.io
          kind: Role
          name: aitenant-<tenant_name>-tenant-admin
        ```

        To grant access to a `ServiceAccount`:

        ```yaml
        apiVersion: rbac.authorization.k8s.io/v1
        kind: RoleBinding
        metadata:
          name: <tenant_name>-admin-serviceaccount
          namespace: ai-tenant-<tenant_name>
        subjects:
          - kind: ServiceAccount
            name: <serviceaccount_name>
            namespace: <serviceaccount_namespace>
        roleRef:
          apiGroup: rbac.authorization.k8s.io
          kind: Role
          name: aitenant-<tenant_name>-tenant-admin
        ```

3.  Optional: Create an object-admin `RoleBinding` in the infrastructure namespace to grant read access to the `AITenant` object:

    ```terminal
    $ oc create rolebinding <tenant_name>-aitenant-reader \
      --role=aitenant-<tenant_name>-object-admin \
      --group=<group_name> \
      -n ai-tenants
    ```

    This `RoleBinding` allows tenant administrators or dashboards to view the `AITenant` bootstrap status.


## Verification

-   Verify tenant namespace permissions.

    If you granted access to a user:

    ```terminal
    $ oc auth can-i create maassubscriptions.maas.opendatahub.io \
      --as=<username> \
      -n ai-tenant-<tenant_name>
    ```

    If you granted access to a group:

    ```terminal
    $ oc auth can-i create maassubscriptions.maas.opendatahub.io \
      --as=<username> --as-group=<group_name> \
      -n ai-tenant-<tenant_name>
    ```

    Expected output: `yes`

-   Verify `AITenant` read access in the `ai-tenants` namespace.

    If you created the object-admin `RoleBinding` for a user:

    ```terminal
    $ oc auth can-i get aitenants.maas.opendatahub.io/<tenant_name> \
      --as=<username> \
      -n ai-tenants
    ```

    If you created the object-admin `RoleBinding` for a group:

    ```terminal
    $ oc auth can-i get aitenants.maas.opendatahub.io/<tenant_name> \
      --as=<username> --as-group=<group_name> \
      -n ai-tenants
    ```

    Expected output: `yes`


!!! warning
    User-created `RoleBindings` are not deleted when you delete an `AITenant`. If you re-create a tenant with the same name, stale `RoleBindings` that reference the re-created Roles can re-enable access. Review and remove stale `RoleBindings` before or after deleting a tenant.

## Next steps

After granting RBAC access, configure model access within the tenant:

-   [Publish a model to Models-as-a-Service by using YAML](publish-model-to-maas-yaml.md)
-   [Create a subscription using YAML](create-maas-subscription-yaml.md)
-   [Create an authorization policy using YAML](create-maas-authorization-policy-yaml.md)

!!! note
    When creating `MaaSModelRef`, `MaaSSubscription`, and `MaaSAuthPolicy` resources for a non-default tenant, use the tenant namespace `ai-tenant-<tenant_name>` instead of `models-as-a-service`. The admission webhook requires a `MaasTenantConfig` resource in the namespace, which the controller creates automatically when the `AITenant` reaches `Ready` status.

## Additional resources

-   [MaaS tenant RBAC reference](maas-tenant-rbac-reference.md)
