---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Built-in role template permissions {#role-template-permissions-reference}

The OpenShift AI dashboard includes built-in role templates that provide tested permission patterns for common workbench access levels. You can use these templates to create custom roles from the **Roles** tab without configuring individual API groups, resources, and verbs.

The following table summarizes the access level that each template provides.

**Built-in role template summary**

<table>
<thead>
<tr><th>Template</th><th>Description</th><th>Access level</th></tr>
</thead>
<tbody>
<tr><td><p>Workbench maintainer</p></td><td><p>Grants full lifecycle management for workbenches and their supporting resources.</p></td><td><p>Full create, read, update, and delete</p></td></tr>
<tr><td><p>Workbench reader</p></td><td><p>Grants read-only access to workbenches and their supporting resources.</p></td><td><p>Read-only</p></td></tr>
<tr><td><p>Workbench updater</p></td><td><p>Grants update and patch access to workbenches, and full lifecycle management for supporting resources. Does not grant permission to create or delete workbenches.</p></td><td><p>Update</p></td></tr>
</tbody>
</table>

## Workbench maintainer permissions {#_workbench_maintainer_permissions .section}

The Workbench maintainer template grants full create, read, update, and delete access to workbenches and supporting resources.

**Workbench maintainer permission rules**

<table>
<thead>
<tr><th>API group</th><th>Resource</th><th>Verbs</th></tr>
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

## Workbench reader permissions {#_workbench_reader_permissions .section}

The Workbench reader template grants read-only access to workbenches and all supporting resources.

**Workbench reader permission rules**

<table>
<thead>
<tr><th>API group</th><th>Resource</th><th>Verbs</th></tr>
</thead>
<tbody>
<tr><td><p><code>kubeflow.org</code></p></td><td><p><code>notebooks</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>persistentvolumeclaims</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>secrets</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>configmaps</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>namespaces</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>persistentvolumeclaims/status</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>pods</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p>(core)</p></td><td><p><code>events</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p><code>apps</code></p></td><td><p><code>statefulsets</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p><code>image.openshift.io</code></p></td><td><p><code>imagestreams</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
<tr><td><p><code>infrastructure.opendatahub.io</code></p></td><td><p><code>hardwareprofiles</code></p></td><td><p><code>get</code>, <code>list</code>, <code>watch</code></p></td></tr>
</tbody>
</table>

## Workbench updater permissions {#_workbench_updater_permissions .section}

The Workbench updater template grants update and patch access to workbenches, full lifecycle management for supporting resources such as persistent volume claims, secrets, and config maps, and read-only access to infrastructure resources. This template does not grant permission to create or delete workbenches.

**Workbench updater permission rules**

<table>
<thead>
<tr><th>API group</th><th>Resource</th><th>Verbs</th></tr>
</thead>
<tbody>
<tr><td><p><code>kubeflow.org</code></p></td><td><p><code>notebooks</code></p></td><td><p><code>get</code>, <code>list</code>, <code>patch</code>, <code>update</code>, <code>watch</code></p></td></tr>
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

!!! note
    All templates use explicit verb lists rather than wildcards. Kubernetes RBAC escalation prevention requires that the creating user already holds every permission they grant in a role. Explicit verbs ensure that role creation succeeds without requiring wildcard permissions.

!!! note
    Built-in templates are defined in the dashboard source code and cannot be customized by administrators. To create a role with different permissions, use the template as a starting point and modify the permission rules before submitting, or create a role from scratch.

<related-links>
&#10;    <link href="creating-a-custom-role-from-template.md" format="markdown"/>&#10;    <link href="custom-workbench-roles-reference.md" format="markdown"/>&#10;  
</related-links>
