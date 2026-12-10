---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Custom workbench roles reference {#custom-workbench-roles-reference}

Custom workbench roles are Kubernetes `Role` or `ClusterRole` objects that define fine-grained permissions for workbench resources. A `Role` is scoped to a single project namespace, while a `ClusterRole` can be reused across multiple projects. This reference describes the label requirements, available resources and verbs, role types in the dashboard, and the difference between `Role` and `ClusterRole` scope.

## Label requirement {#_label_requirement .section}

For a custom role to display in the OpenShift AI dashboard, the `Role` or `ClusterRole` object must have the following label:

```yaml
metadata:
  labels:
    opendatahub.io/dashboard: 'true'
```

When you create a role through the OpenShift AI dashboard, this label is applied automatically and cannot be removed from the form. When you create a role by using the `oc` CLI or the OpenShift web console, you must add this label manually. Roles without this label are not displayed in the dashboard.

Roles with this label are displayed with an **AI role** badge in the **Type** column in the dashboard, distinguishing them from default OpenShift roles.

## Dashboard annotations {#_dashboard_annotations .section}

When you create a role through the OpenShift AI dashboard, the following annotations are set automatically:

`openshift.io/display-name`
:   The display name that you entered in the role creation form.

`openshift.io/description`
:   The description that you entered in the role creation form.

These annotations are used by the dashboard to display role metadata. Roles created by using the `oc` CLI can include these annotations to provide display names and descriptions in the dashboard.

## Workbench resources and verbs {#_workbench_resources_and_verbs .section}

Each workbench in OpenShift AI is a `Notebook` custom resource in the `kubeflow.org` API group. Workbenches also depend on supporting Kubernetes resources for storage, configuration, and runtime state. The following table describes the resources and verbs that you can use in the `rules` section of your `Role` or `ClusterRole` definition to control workbench operations.

**Workbench resource verbs**

<table>
<thead>
<tr><th>API group</th><th>Resource</th><th>Available verbs</th></tr>
</thead>
<tbody>
<tr><td><p><code>kubeflow.org</code></p></td><td><p><code>notebooks</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>persistentvolumeclaims</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>secrets</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>configmaps</code></p></td><td><p><code>create</code>, <code>delete</code>, <code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>namespaces</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>persistentvolumeclaims/status</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>pods</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>events</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p><code>apps</code></p></td><td><p><code>statefulsets</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p><code>image.openshift.io</code></p></td><td><p><code>imagestreams</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p><code>infrastructure.opendatahub.io</code></p></td><td><p><code>hardwareprofiles</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
</tbody>
</table>

For detailed permission rules for the built-in role templates, see [role-template-permissions-reference.md\#](role-template-permissions-reference.md).

## Role and ClusterRole scope comparison {#_role_and_clusterrole_scope_comparison .section}

The following table describes the differences between `Role` and `ClusterRole` scope and the creation methods and dashboard actions available for each.

**Role and ClusterRole scope comparison**

<table>
<thead>
<tr><th>Attribute</th><th>Role</th><th>ClusterRole</th></tr>
</thead>
<tbody>
<tr><td><p>Scope</p></td><td><p>Single project namespace</p></td><td><p>Cluster-wide; can be assigned in any project</p></td></tr>
<tr><td><p>Creation methods</p></td><td><p>OpenShift AI dashboard, <code>oc</code> CLI, OpenShift web console</p></td><td><p><code>oc</code> CLI, OpenShift web console only</p></td></tr>
<tr><td><p>Dashboard actions</p></td><td><p>View, assign, edit, duplicate</p></td><td><p>View, assign only</p></td></tr>
<tr><td><p>Use case</p></td><td><p>Project-specific permissions</p></td><td><p>Reusable permissions shared across projects</p></td></tr>
</tbody>
</table>

## Roles tab columns and type badges {#_roles_tab_columns_and_type_badges .section}

The **Roles** tab in the OpenShift AI dashboard displays the following columns:

**Role name**
:   The display name of the role.

**Description**
:   A summary of the role’s purpose.

**Labels**
:   Key-value labels applied to the role. User-defined labels use the `labels.opendatahub.io/` prefix convention.

**Type**
:   A badge that indicates the role type:

    -   **AI role**: A custom role with the `opendatahub.io/dashboard: 'true'` label, created through the dashboard or the CLI.
    -   **OpenShift default role**: A default role such as `admin` or `edit`.
    -   **OpenShift custom role**: A custom role created outside of the OpenShift AI dashboard, such as a role created by using the `oc` CLI or the OpenShift web console.
    -   **Cluster role**: A `ClusterRole` with cluster-wide scope.

## Example role definitions {#_example_role_definitions .section}

The following examples show common custom role configurations for workbenches.

**Workbench reader**

Allows a user to view workbench configurations and status without making changes.

**Example workbench reader role**

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: workbench-reader
  labels:
    opendatahub.io/dashboard: 'true'
rules:
  - apiGroups:
      - kubeflow.org
    resources:
      - notebooks
    verbs:
      - get
      - list
      - watch
```

**Workbench operator**

Allows a user to start and stop existing workbenches without creating or deleting them. Starting and stopping a workbench is a `patch` operation on the `Notebook` resource because the dashboard toggles an annotation on the resource to change its running state.

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: workbench-operator
  labels:
    opendatahub.io/dashboard: 'true'
rules:
  - apiGroups:
      - kubeflow.org
    resources:
      - notebooks
    verbs:
      - get
      - list
      - watch
      - patch
```

**Workbench editor**

Allows a user to create and modify workbenches without deleting them.

**Example workbench editor role**

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: workbench-editor
  labels:
    opendatahub.io/dashboard: 'true'
rules:
  - apiGroups:
      - kubeflow.org
    resources:
      - notebooks
    verbs:
      - create
      - get
      - list
      - watch
      - update
      - patch
```

!!! note
    The example roles above do not include the `delete` verb. To grant delete permissions for workbenches, add `delete` to the `verbs` list in your custom role’s rules.

## Default project roles {#_default_project_roles .section}

The following default roles remain available in the OpenShift AI dashboard alongside custom roles:

**Default project roles**

<table>
<thead>
<tr><th>Role</th><th>Permissions</th></tr>
</thead>
<tbody>
<tr><td><p>Admin</p></td><td><p>Can edit project details and manage access to the project.</p></td></tr>
<tr><td><p>Contributor</p></td><td><p>Can view and edit project components, such as workbenches, connections, and storage.</p></td></tr>
</tbody>
</table>

Custom roles supplement these default roles. When a user has both a default role and one or more custom roles, the effective permissions are the union of all assigned roles.
