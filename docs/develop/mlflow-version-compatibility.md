---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MLflow version compatibility {#mlflow-version-compatibility}

The following information describes the compatible versions of MLflow and Red Hat OpenShift AI.

**MLflow version compatibility and configuration**

<table>
<thead>
<tr><th>Item</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Deployed MLflow server version</p></td><td><p><code>3.13.0</code></p></td></tr>
<tr><td><p>Required MLflow SDK version</p></td><td><p>3.11 or later</p></td></tr>
<tr><td><p>Authentication plugin name</p></td><td><p><code>kubernetes-namespaced</code></p></td></tr>
<tr><td><p>Environment variable</p></td><td><p><code>MLFLOW_TRACKING_AUTH=kubernetes-namespaced</code></p></td></tr>
</tbody>
</table>

The following command installs the compatible version of the MLflow SDK:

```bash
pip install "mlflow[kubernetes]>=3.11"
```

!!! note
    MLflow SDK version 3.11 and later includes the `kubernetes-namespaced` authentication plugin by default.
