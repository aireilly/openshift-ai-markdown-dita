---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MLflow workbench environment variables and annotations {#mlflow-workbench-environment-variables-reference}

When MLflow integration is enabled for a workbench, the notebook controller injects environment variables and creates RBAC resources automatically. You can use this reference to understand the annotation, environment variables, and `RoleBinding` resource that the platform manages on your behalf.

## Annotation {#mlflow-annotation .section}

**MLflow instance annotation**

<table>
<thead>
<tr><th>Annotation</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>opendatahub.io/mlflow-instance</code></p></td><td><p>Specifies the name of the MLflow instance CR to connect to. When this annotation is present and non-empty on a notebook resource, the notebook controller enables MLflow integration for the workbench. The annotation value determines the path segment in the tracking URI.</p></td></tr>
</tbody>
</table>

**Annotation value to tracking URI path mapping**

<table>
<thead>
<tr><th>Annotation value</th><th>Tracking URI path</th></tr>
</thead>
<tbody>
<tr><td><p><code>mlflow</code></p></td><td><p><code>/mlflow</code></p></td></tr>
<tr><td><p><code>&lt;custom_instance_name&gt;</code></p></td><td><p><code>/mlflow-&lt;custom_instance_name&gt;</code></p></td></tr>
</tbody>
</table>

## Environment variables {#mlflow-environment-variables .section}

The following environment variables are injected into the notebook container when the `opendatahub.io/mlflow-instance` annotation is present.

**MLflow environment variables**

<table>
<thead>
<tr><th>Variable</th><th>Value</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>MLFLOW_TRACKING_URI</code></p></td><td><p><code>\https://&lt;gateway_hostname&gt;/mlflow</code> or <code>\https://&lt;gateway_hostname&gt;/mlflow-&lt;instance_name&gt;</code></p></td><td><p>Specifies the URL of the MLflow tracking server. The hostname is derived from the GatewayAPI public endpoint. If the instance name is <code>mlflow</code>, the path is <code>/mlflow</code>. If the instance name differs from <code>mlflow</code>, the path is <code>/mlflow-&lt;instance_name&gt;</code>.</p></td></tr>
<tr><td><p><code>MLFLOW_K8S_INTEGRATION</code></p></td><td><p><code>true</code></p></td><td><p>Specifies that the MLflow client uses Kubernetes service account token authentication.</p></td></tr>
<tr><td><p><code>MLFLOW_TRACKING_AUTH</code></p></td><td><p><code>kubernetes-namespaced</code></p></td><td><p>Specifies the authentication method for the MLflow client. This value configures namespace-scoped authentication using the workbench service account.</p></td></tr>
</tbody>
</table>

## RoleBinding {#mlflow-rolebinding .section}

The notebook controller creates a namespace-scoped `RoleBinding` resource for each annotated workbench.

**MLflow RoleBinding details**

<table>
<thead>
<tr><th>Property</th><th>Value</th></tr>
</thead>
<tbody>
<tr><td><p>Name</p></td><td><p><code>&lt;notebook_name&gt;-mlflow</code></p></td></tr>
<tr><td><p>Namespace</p></td><td><p>Same as the notebook resource namespace</p></td></tr>
<tr><td><p>Subject</p></td><td><p><code>ServiceAccount</code> with the name of the notebook, in the notebook namespace</p></td></tr>
<tr><td><p>RoleRef</p></td><td><p><code>ClusterRole</code> named <code>mlflow-operator-mlflow-integration</code></p></td></tr>
<tr><td><p>Controller owner reference</p></td><td><p>Set to the notebook resource, so the <code>RoleBinding</code> is automatically deleted when the notebook is deleted</p></td></tr>
<tr><td><p>Labels</p></td><td><p><code>notebook-name: &lt;notebook_name&gt;</code></p></td></tr>
</tbody>
</table>

## ClusterRole availability {#mlflow-clusterrole-availability .section}

The `RoleBinding` resource references the `mlflow-operator-mlflow-integration``ClusterRole` resource, which is created by the MLflow Operator. If this `ClusterRole` resource does not yet exist when the reconciler attempts to create the `RoleBinding` resource, the reconciler requeues the request with a warning event every 30 seconds until the `ClusterRole` resource becomes available. These events are generated only when a notebook resource has the `opendatahub.io/mlflow-instance` annotation, but the `ClusterRole` resource does not yet exist. If no annotated notebooks exist, no events are generated. You can observe these events by running the following command, where `<namespace>` is the namespace containing your workbench notebook:

```terminal
$ oc get events -n __<namespace>__ --field-selector reason=MLflowClusterRolePending
```

## Controller environment variables {#mlflow-controller-environment-variables .section}

The Red Hat OpenShift AI Operator automatically configures the following environment variables on the notebook controller when the `mlflowoperator` component is set to `Managed` in the `DataScienceCluster` object. You do not need to set these variables manually.

**Controller environment variables**

<table>
<thead>
<tr><th>Variable</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>MLFLOW_ENABLED</code></p></td><td><p>Set to <code>true</code> when the <code>mlflowoperator</code> component is <code>Managed</code> in the <code>DataScienceCluster</code> object. Enables the notebook controller to process MLflow annotations on workbench resources.</p></td></tr>
<tr><td><p><code>GATEWAY_URL</code></p></td><td><p>Set based on the cluster’s Gateway configuration. The notebook controller uses this value to construct the <code>MLFLOW_TRACKING_URI</code> for workbench pods.</p></td></tr>
</tbody>
</table>
