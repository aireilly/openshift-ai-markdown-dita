---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# MLflow and MLflowConfig configuration parameters {#mlflow-configuration-parameters}

The MLflow deployment on Red Hat OpenShift AI relies on two custom resources \(CRs\): `MLflow` and `MLflowConfig`. These resources configure metadata storage, artifact destinations, and project-specific overrides.

The `MLflow` resource is cluster-scoped and must be named `mlflow`. This resource defines the global state of the MLflow deployment, including the database backend, artifact storage, replica count, and TLS configuration.

**Key fields in the `MLflow` resource**

<table>
<thead>
<tr><th>Field</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spec.replicas</code></p></td><td><p>The number of MLflow pods. The default value is 1. High-availability deployments require remote storage because PVC-backed storage does not support multiple concurrent writers.</p></td></tr>
<tr><td><p><code>spec.storage</code></p></td><td><p>The persistent storage configuration for file-based development or test deployments. This field provisions a persistent volume claim (PVC) for the MLflow pods.</p></td></tr>
<tr><td><p><code>spec.backendStoreUri</code></p></td><td><p>The tracking metadata database URI. Supported values include <code>sqlite://</code> for development and <code>postgresql://</code> for production. For production usage, use <code>spec.backendStoreUriFrom</code> to avoid storing database credentials in the MLflow CR.</p></td></tr>
<tr><td><p><code>spec.backendStoreUriFrom</code></p></td><td><p>A secret reference for the backend database URI. This field is used when the URI contains credentials.</p></td></tr>
<tr><td><p><code>spec.artifactsDestination</code></p></td><td><p>The base URI where MLflow stores artifacts for new experiments. If you do not set this field, the operator uses a <code>file://</code> URI for the <code>/mlflow/artifacts</code> path. Artifact serving is not supported when this field uses a <code>file://</code> path together with <code>spec.storage</code>.</p></td></tr>
<tr><td><p><code>spec.serveArtifacts</code></p></td><td><p>When enabled, clients log and retrieve artifacts through the MLflow tracking server. Use remote object storage if you enable artifact serving.</p></td></tr>
<tr><td><p><code>mlflow.spec.resources</code></p></td><td><p>Specifies the compute resources for the MLflow container.</p></td></tr>
</tbody>
</table>

The `MLflowConfig` resource is namespace-scoped and must be named `mlflow`. Project owners can use this resource to override default artifact storage settings for their specific projects.

**Key fields in the `MLflowConfig` resource**

<table>
<thead>
<tr><th>Field</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spec.artifactRootSecret</code></p></td><td><p>The name of a secret in the project that contains S3-compatible connection credentials and bucket information. The value must be <code>mlflow-artifact-connection</code>.</p></td></tr>
<tr><td><p><code>spec.artifactRootPath</code></p></td><td><p>An optional relative path appended to the bucket root from the secret. For example, if the bucket is <code>my-bucket</code> and the path is <code>mlflow-artifacts</code>, the resolved artifact root is <code>s3://my-bucket/mlflow-artifacts</code>.</p></td></tr>
</tbody>
</table>

The `traceArchival` section in the `MLflow` resource configures automatic archival of trace span payloads from the SQL tracking store to archive storage.

**Key fields in the `traceArchival` section of the `MLflow` resource**

<table>
<thead>
<tr><th>Field</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spec.traceArchival.enabled</code></p></td><td><p>Enables trace archival. The default value is <code>false</code>. When set to <code>true</code>, the MLflow Operator creates a <code>CronJob</code> that runs the archival process on the configured schedule.</p></td></tr>
<tr><td><p><code>spec.traceArchival.schedule</code></p></td><td><p>The cron expression that controls how often the archival <code>CronJob</code> runs. The default value is <code>0 */6 * * *</code>, which runs every 6 hours. This field is required when trace archival is enabled.</p></td></tr>
<tr><td><p><code>spec.traceArchival.location</code></p></td><td><p>The archive URI where archived trace span payloads are stored, for example <code>s3://mlflow-trace-archive</code>. A <code>file://</code> URI is supported only when <code>spec.storage</code> uses shared <code>ReadWriteMany (RWX)</code> storage. Persistent volume claims that do not provide RWX storage are not supported. This field is required when trace archival is enabled.</p></td></tr>
<tr><td><p><code>spec.traceArchival.retention</code></p></td><td><p>The age threshold after which traces are eligible for archival. The value must use the format <code>&lt;number&gt;&lt;unit&gt;</code>, where the unit is <code>m</code> for minutes, <code>h</code> for hours, or <code>d</code> for days. For example, <code>30d</code> archives traces older than 30 days. This field is required when trace archival is enabled.</p></td></tr>
<tr><td><p><code>spec.traceArchival.maxTracesPerPass</code></p></td><td><p>The maximum number of traces to archive in a single <code>CronJob</code> run. The default value is <code>1000</code>. The minimum value is <code>1</code>.</p></td></tr>
<tr><td><p><code>spec.traceArchival.longRetentionAllowlist</code></p></td><td><p>A list of experiment IDs that are permitted to set a retention period longer than the server default. You can list up to 64 experiment IDs.</p></td></tr>
<tr><td><p><code>spec.traceArchival.resources</code></p></td><td><p>The compute resource requests and limits for the archival <code>CronJob</code> container.</p></td></tr>
</tbody>
</table>

-   To view all available configuration fields for a resource, use the `oc explain <resource>.spec` command.
