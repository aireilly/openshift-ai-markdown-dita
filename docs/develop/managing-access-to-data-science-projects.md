---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Manage access to projects {#managing-access-to-data-science-projects}

As a project administrator, you can manage access to your data science projects by creating and assigning custom roles that define fine-grained, resource-level permissions for workbenches.

You can use custom roles to control fine-grained, resource-level permissions for workbenches within a project. With custom roles, project administrators can define exactly who can view, edit, start, stop, or delete specific workbench instances, going beyond the default Admin and Contributor permission levels.

## Kubernetes RBAC foundations {#_kubernetes_rbac_foundations .section}

OpenShift AI custom roles build on the role-based access control \(RBAC\) model that is native to Kubernetes and OpenShift. In Kubernetes RBAC, access decisions are governed by three core objects:

Role
:   A `Role` defines a set of permissions as rules. Each rule specifies an API group, a resource type, and the verbs that are allowed on that resource. A `Role` is scoped to a single namespace, which maps to a single OpenShift AI project. A `ClusterRole` uses the same rules structure but is not namespace-scoped, allowing it to be reused across multiple projects.

RoleBinding
:   A `RoleBinding` grants the permissions defined in a `Role` or `ClusterRole` to a user, a group, or a service account within a namespace. A single role can be bound to multiple subjects, and a single subject can have multiple `RoleBindings`.

Subject
:   A subject is the user, group, or service account to which a `RoleBinding` grants permissions.

By using these standard Kubernetes objects, OpenShift AI custom roles inherit the security, auditability, and extensibility of the platform’s existing access control framework. All permission changes are recorded by the Kubernetes API audit log, and roles integrate with your existing identity provider and group management without requiring a separate access control system.

## Why fine-grained RBAC matters {#_why_fine_grained_rbac_matters .section}

The default Admin and Contributor permission levels in OpenShift AI projects provide broad access to all project resources. In environments where multiple users or teams share a project, these broad permission levels can be insufficient:

Least-privilege access
:   Organizations with security or compliance requirements must ensure that users have only the minimum permissions required for their tasks. A data scientist who runs preconfigured workbenches should not have permission to delete or reconfigure them.

Resource isolation
:   In shared projects, administrators might need to prevent users from viewing or interacting with workbenches that are not assigned to them, protecting sensitive configurations and data connections.

Operational safety
:   Restricting destructive actions, such as deleting workbenches, to a small set of administrators reduces the risk of accidental data loss in production environments.

Auditability
:   Fine-grained roles produce more meaningful audit trails. When each user’s permissions are tightly scoped, audit logs clearly show which user had authorization to perform a specific action.

## Workbenches and the Notebook custom resource {#_workbenches_and_the_notebook_custom_resource .section}

In OpenShift AI, each workbench is represented by a `Notebook` custom resource in the `kubeflow.org` API group. When you create, start, stop, or delete a workbench in the OpenShift AI dashboard, the dashboard performs the corresponding Kubernetes API operation on the `Notebook` resource in the project namespace. Custom roles for workbenches define permissions against this `Notebook` resource and its supporting resources, which means that Kubernetes RBAC rules control access to workbench operations at the API level.

Supporting resources include persistent volume claims, persistent volume claim statuses, secrets, config maps, namespaces, pods, events, stateful sets, image streams, and hardware profiles. The built-in role templates cover permissions for all of these resource types.

## How custom roles work {#_how_custom_roles_work .section}

Custom roles for workbenches are Kubernetes `Role` or `ClusterRole` objects that define permissions for workbench resources. A `Role` applies to a single project namespace, while a `ClusterRole` can be reused across multiple projects.

You can create custom roles by using one of the following methods:

-   **OpenShift AI dashboard**: The dashboard provides a form-based interface for creating namespace-scoped `Role` objects directly from the **Roles** tab in a Data Science Project. The form guides you through selecting API groups, resource types, and verbs. You can also start from a built-in role template and customize the pre-populated values. The dashboard includes a Form/YAML toggle that displays a read-only preview of the resulting Kubernetes `Role` manifest as you build the role.
-   **`oc` CLI or OpenShift web console**: You can create `Role` or `ClusterRole` objects by applying a YAML definition. This method is required for creating `ClusterRole` objects, which cannot be created through the dashboard.

To make a custom role visible in the OpenShift AI dashboard, the role must have the following label:

```yaml
metadata:
  labels:
    opendatahub.io/dashboard: 'true'
```

When you create a role through the dashboard, this label is applied automatically. When you create a role by using the `oc` CLI or the OpenShift web console, you must add this label manually.

Roles with this label appear in the dashboard’s role selection list with an **AI role** badge in the **Type** column, distinguishing them from default OpenShift roles such as Admin or Edit.

## Built-in role templates {#_built_in_role_templates .section}

The OpenShift AI dashboard includes built-in role templates that provide tested permission patterns for common workbench access levels. Templates reduce the effort of configuring API groups, resources, and verbs individually.

The following templates are available:

-   **Workbench maintainer**: Grants full create, read, update, and delete access to workbenches and their supporting resources.
-   **Workbench reader**: Grants read-only access to workbenches and their supporting resources.
-   **Workbench updater**: Grants update and patch access to workbenches and full lifecycle management for supporting resources, but does not grant permission to create or delete workbenches.

Templates are built into the dashboard and cannot be customized by administrators. You can select a template as a starting point and modify the permission rules before submitting the role.

For detailed permissions for each template, see "Built-in role template permissions" in the Additional resources section.

## Example use cases {#_example_use_cases .section}

The following examples illustrate how custom roles address common access control requirements:

Workbench reader
:   A user can view workbench configurations and status but cannot modify, start, or stop workbenches. Use the **Workbench reader** template to create this role.

Workbench operator
:   A user can start and stop existing workbenches but cannot create new workbenches or edit their configurations. Starting and stopping a workbench corresponds to a `patch` operation on the `notebooks` resource, so the role must include the `patch` verb.

Workbench editor
:   A user can create and modify workbenches but cannot delete them. Use the **Workbench updater** template as a starting point, then add the `create` verb for the `notebooks` resource.

## Scope and limitations {#_scope_and_limitations .section}

-   Custom roles apply to workbench resources and their supporting resources only. Granular RBAC for other project resources such as pipelines, model servers, and data connections is planned for a future release.
-   The OpenShift AI dashboard creates namespace-scoped `Role` objects only. To create `ClusterRole` objects, use the `oc` CLI or the OpenShift web console. Existing `ClusterRole` objects remain visible and assignable from the dashboard.
-   A custom role must have the `opendatahub.io/dashboard: 'true'` label to display in the OpenShift AI dashboard. Roles created through the dashboard receive this label automatically. Roles created by using the CLI must include the label manually.
-   You can assign multiple custom roles to a single user or group. The effective permissions are the union of all assigned roles.

<related-links>
&#10;    <link href="role-template-permissions-reference.md" format="markdown"/>&#10;    <link href="custom-workbench-roles-reference.md" format="markdown"/>&#10;  
</related-links>
