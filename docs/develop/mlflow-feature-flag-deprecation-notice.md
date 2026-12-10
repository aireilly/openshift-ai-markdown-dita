---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MLflow dashboard feature flag deprecation {#mlflow-feature-flag-deprecation-notice}

In Red Hat OpenShift AI 3.4 and later, the `mlflow` field in the `OdhDashboardConfig` CR is deprecated. MLflow availability in the dashboard now depends on the `mlflowoperator` component state in the `DataScienceCluster` object.

## Deprecated field {#mlflow-deprecated-field .section}

The `mlflow` field in `spec.dashboardConfig` of the `OdhDashboardConfig` CR is deprecated and no longer controls MLflow visibility in the dashboard. You do not need to set this field to enable MLflow. The field has no effect on MLflow functionality.

## Current behavior {#mlflow-current-behavior .section}

MLflow features in the OpenShift AI dashboard are automatically available when the `mlflowoperator` component is set to `Managed` in the `DataScienceCluster` object. No additional dashboard configuration is required.

## `mlflowPipelines` field {#mlflow-pipelines-field .section}

The `mlflowPipelines` field in the `OdhDashboardConfig` CR is **not** deprecated and remains active. This field controls whether pipeline run tables display the MLflow experiment column. Do not confuse the deprecated `mlflow` field with the active `mlflowPipelines` field.

**Dashboard feature flag status**

<table>
<thead>
<tr><th>Field</th><th>Status</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spec.dashboardConfig.mlflow</code></p></td><td><p>Deprecated</p></td><td><p>In earlier releases, this field controlled MLflow visibility in the dashboard. No longer required; MLflow is enabled automatically by the <code>mlflowoperator</code> component.</p></td></tr>
<tr><td><p><code>spec.dashboardConfig.mlflowPipelines</code></p></td><td><p>Active</p></td><td><p>Controls whether the MLflow experiment column is displayed in pipeline run tables.</p></td></tr>
</tbody>
</table>
