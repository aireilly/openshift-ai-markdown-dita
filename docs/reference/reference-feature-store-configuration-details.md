---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Feature Store configuration reference {#reference-feature-store-configuration-details}

When you connect a workbench to a Feature Store instance, OpenShift AI mounts configuration files that enable you to create and use features in your code. The **Connected feature stores** section of the dashboard displays metadata for each connected instance.

**Feature Store configuration details**

<table>
<thead>
<tr><th>Configuration element</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Configuration path and Python instantiation</p></td><td><p>The system mounts the Feature Store client configuration files to the following path in the workbench container: <code>feast-configs/&lt;my_project&gt;</code></p><p>Replace <code>&lt;my_project&gt;</code> with the name of the Feast project configuration file that the Feast operator mounted. The file name corresponds to the Feast project name configured in the FeatureStore custom resource. To discover the file name, run <code>ls feast-configs/</code> in a notebook cell.</p><p>Initialize a Feature Store object with the path to the mounted configuration file: <code>from feast import FeatureStore; fs = FeatureStore(fs_yaml_file='feast-configs/&lt;my_project&gt;')</code></p></td></tr>
<tr><td><p>Troubleshooting access</p></td><td><p>If you cannot view a specific Feature Store instance in the workbench dropdown menu, ask your administrator to verify that your group or project has access to the Feature Store instance.</p></td></tr>
</tbody>
</table>

**Connected feature stores fields**

<table>
<thead>
<tr><th>Field</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Instance name</p></td><td><p>The name of the connected Feature Store instance.</p></td></tr>
<tr><td><p>Namespace</p></td><td><p>The namespace where the Feature Store instance is deployed.</p></td></tr>
<tr><td><p>Permission level</p></td><td><p>Your access level for the Feature Store instance. For details about the available permission types, see <a href="https://docs.feast.dev/getting-started/concepts/permission">Feast permissions</a>.</p></td></tr>
</tbody>
</table>

The **Connected feature stores** section appears in the workbench creation and edit dialog. It displays an entry for each Feature Store instance connected to the workbench.
