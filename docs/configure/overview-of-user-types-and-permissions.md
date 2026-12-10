---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# User types and permissions {#overview-of-user-types-and-permissions}

Red Hat OpenShift AI provides several levels of access control, from platform-wide user types to fine-grained, resource-level custom roles within projects.

## Platform user types {#_platform_user_types .section}

The following table describes the Red Hat OpenShift AI user types.

**User types**

<table>
<thead>
<tr><th>User type</th><th>Permissions</th></tr>
</thead>
<tbody>
<tr><td><p>Users</p></td><td><p>Machine learning operations (MLOps) engineers and data scientists can access and use individual components of Red Hat OpenShift AI, such as workbenches and AI pipelines. See also <i>Accessing the OpenShift AI dashboard</i>.</p></td></tr>
<tr><td><p>Administrators</p></td><td><p>In addition to the actions permitted to users, administrators can perform these actions:</p><ul><li><p>Configure Red Hat OpenShift AI settings.</p></li><li><p>Access and manage workbenches.</p></li><li><p>Access and manage pipeline applications for any project.</p></li></ul></td></tr>
</tbody>
</table>

By default, all OpenShift users have access to Red Hat OpenShift AI. In addition, users in the OpenShift administrator group \(`cluster admins`\), automatically have administrator access in OpenShift AI.

Optionally, if you want to restrict access to your OpenShift AI deployment to specific users or groups, you can create user groups for users and administrators.

If you decide to restrict access, and you already have groups defined in your configured identity provider, you can add these groups to your OpenShift AI deployment. If you decide to use groups without adding these groups from an identity provider, you must create the groups in OpenShift and then add users to them.

There are some operations relevant to OpenShift AI that require the `cluster-admin` role. Those operations include:

-   Adding users to the OpenShift AI user and administrator groups, if you are using groups.
-   Removing users from the OpenShift AI user and administrator groups, if you are using groups.
-   Managing custom environment and storage configuration for users in OpenShift, such as Jupyter notebook resources, ConfigMaps, and persistent volume claims \(PVCs\).

## Custom roles for project resources {#_custom_roles_for_project_resources .section}

In addition to the platform-wide user types, project administrators can define custom roles that provide fine-grained, resource-level permissions within a project. With custom roles, you can control exactly who can view, edit, connect to, or manage specific resources such as workbenches.

Custom roles are Kubernetes `Role` or `ClusterRole` objects that you create by using the OpenShift AI dashboard, the `oc` CLI, or the OpenShift web console. A `Role` is scoped to a single project namespace, while a `ClusterRole` can be reused across multiple projects. When you create a role through the OpenShift AI dashboard, the required `opendatahub.io/dashboard: 'true'` label is applied automatically. When you create a role by using the CLI or web console, you must apply this label manually. Roles with this label display with an **AI role** badge in the **Type** column in the dashboard, distinguishing them from default OpenShift roles.

For more information about creating and assigning custom roles, see *Custom roles for workbenches*.

!!! important
    Although users of OpenShift AI and its components are authenticated through OpenShift, session management is separate from authentication. This means that logging out of OpenShift or OpenShift AI does not affect a logged-in Jupyter session running on those platforms. When a user’s permissions change, that user must log out of all current sessions for the changes to take effect.

## Additional resources

-   [Access the dashboard](../install/accessing-the-dashboard.md)
-   [Manage access to projects](../develop/managing-access-to-data-science-projects.md)
-   [OpenShift Authentication and authorization](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/authentication_and_authorization/index)
