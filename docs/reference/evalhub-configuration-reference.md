---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# EvalHub configuration {#evalhub-configuration-reference}

Configuration applies to the EvalHub server component. You configure EvalHub by using `config/config.yaml` and environment variables. Environment variables take precedence over `config/config.yaml`.

When deploying EvalHub with the TrustyAI Operator, the operator generates the `config.yaml` automatically from the EvalHub custom resource and environment variables defined in the `spec.env` field. You do not need to create or edit `config.yaml` directly. For information about configuring the EvalHub custom resource, see [../develop/evalhub-deploy-with-the-trustyai-operator.md\#](../develop/evalhub-deploy-with-the-trustyai-operator.md).

## Service configuration {#_service_configuration .section}

**Service parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Environment variable</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>service.port</code></p></td><td><p><code>PORT</code></p></td><td><p><code>8080</code></p></td><td><p>The port that the API server listens on.</p></td></tr>
<tr><td><p><code>service.host</code></p></td><td><p><code>API_HOST</code></p></td><td><p><code>127.0.0.1</code></p></td><td><p>The address that the API server binds to.</p></td></tr>
<tr><td><p><code>service.tls_cert_file</code></p></td><td><p><code>TLS_CERT_FILE</code></p></td><td><p> — </p></td><td><p>Path to the TLS certificate file.</p></td></tr>
<tr><td><p><code>service.tls_key_file</code></p></td><td><p><code>TLS_KEY_FILE</code></p></td><td><p> — </p></td><td><p>Path to the TLS private key file.</p></td></tr>
<tr><td><p><code>service.disable_auth</code></p></td><td><p> — </p></td><td><p><code>false</code></p></td><td><p>Disables authentication and authorization. Setting this to <code>true</code> allows unauthenticated access to all endpoints. Do not enable this in production environments.</p></td></tr>
</tbody>
</table>

## Database configuration {#_database_configuration .section}

!!! note
    When deploying EvalHub with the TrustyAI Operator, you must set `spec.database.type` in the EvalHub custom resource to either `postgresql` or `sqlite`. The operator generates the corresponding configuration automatically. The `postgresql` option sets the driver to `pgx` and injects the connection URL from a Kubernetes Secret. The `sqlite` option sets the driver to `sqlite` with an in-memory database. Data is not persisted across restarts with `sqlite`. Use `postgresql` for production deployments.

The following table describes the parameters available in the EvalHub `config/config.yaml` configuration file.

**Database parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Environment variable</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>database.driver</code></p></td><td><p> — </p></td><td><p><code>sqlite</code></p></td><td><p>The storage driver. Supported values: <code>sqlite</code>, <code>pgx</code>. The default <code>sqlite</code> option uses an in-memory database and data is not persisted across restarts. Use <code>pgx</code> with PostgreSQL for production deployments.</p></td></tr>
<tr><td><p><code>database.url</code></p></td><td><p><code>DB_URL</code></p></td><td><p><code>file::eval_hub:?mode=memory&amp;cache=shared</code></p></td><td><p>The database connection string. The default value is a SQLite in-memory URI, which stores all data in memory and does not persist across restarts. For PostgreSQL, use the format <code>postgres://user:password@host:5432/eval_hub</code>. Store the connection string in a Kubernetes Secret rather than inline to avoid exposing credentials. For instructions, see <a href="../develop/evalhub-deploy-with-the-trustyai-operator.md#">../develop/evalhub-deploy-with-the-trustyai-operator.md#</a>.</p></td></tr>
</tbody>
</table>

## MLflow configuration {#_mlflow_configuration .section}

**MLflow parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Environment variable</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>mlflow.tracking_uri</code></p></td><td><p><code>MLFLOW_TRACKING_URI</code></p></td><td><p> — </p></td><td><p>The URL of the MLflow tracking server. Setting this parameter enables MLflow integration. When set, evaluation results are logged to MLflow. Without this parameter, MLflow tracking is disabled.</p></td></tr>
<tr><td><p><code>mlflow.ca_cert_path</code></p></td><td><p><code>MLFLOW_CA_CERT_PATH</code></p></td><td><p> — </p></td><td><p>The path to a TLS CA certificate file for verifying the MLflow server’s certificate.</p></td></tr>
<tr><td><p><code>mlflow.insecure_skip_verify</code></p></td><td><p><code>MLFLOW_INSECURE_SKIP_VERIFY</code></p></td><td><p><code>false</code></p></td><td><p>If <code>true</code>, skips TLS certificate verification when connecting to MLflow. Use this option only for testing with self-signed certificates. Do not enable this in production environments.</p></td></tr>
<tr><td><p><code>mlflow.token_path</code></p></td><td><p><code>MLFLOW_TOKEN_PATH</code></p></td><td><p> — </p></td><td><p>The path to a file containing an authentication token for the MLflow server. The token is sent as a Bearer token in the <code>Authorization</code> header. The default path is <code>/var/run/secrets/mlflow/token</code>, which is a projected <code>ServiceAccount</code> token.</p></td></tr>
<tr><td><p><code>mlflow.workspace</code></p></td><td><p><code>MLFLOW_WORKSPACE</code></p></td><td><p> — </p></td><td><p>The MLflow workspace or experiment namespace.</p></td></tr>
</tbody>
</table>

## OpenTelemetry configuration {#_opentelemetry_configuration .section}

When deploying with the TrustyAI Operator, include the `otel` field in the EvalHub custom resource to enable OpenTelemetry. The presence of the `otel` field in the CR enables OpenTelemetry automatically.

**OpenTelemetry parameters available in the EvalHub custom resource**

<table>
<thead>
<tr><th>CR field</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>otel.exporterType</code></p></td><td><p><code>otlp-grpc</code></p></td><td><p>The exporter type. Supported values: <code>otlp-grpc</code>, <code>otlp-http</code>, <code>stdout</code>.</p></td></tr>
<tr><td><p><code>otel.exporterEndpoint</code></p></td><td><p> — </p></td><td><p>The endpoint for the OTLP exporter, for example <code>localhost:4317</code> for gRPC.</p></td></tr>
<tr><td><p><code>otel.exporterInsecure</code></p></td><td><p><code>false</code></p></td><td><p>If <code>true</code>, disables TLS for the OTLP exporter connection. Do not enable this in production environments.</p></td></tr>
<tr><td><p><code>otel.samplingRatio</code></p></td><td><p><code>1.0</code></p></td><td><p>Trace sampling ratio as a value between <code>0</code> and <code>1</code>. For example, <code>0.5</code> samples 50% of traces.</p></td></tr>
</tbody>
</table>
