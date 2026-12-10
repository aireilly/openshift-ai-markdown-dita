---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# EvalHub API endpoints {#evalhub-api-endpoints}

All endpoints use the path prefix `/api/v1`. The OpenAPI 3.1.0 specification is available at `/openapi.yaml` and interactive documentation is available at `/docs`.

## Evaluation job endpoints {#_evaluation_job_endpoints .section}

**Evaluation job endpoints**

<table>
<thead>
<tr><th>Endpoint</th><th>Method</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>/api/v1/evaluations/jobs</code></p></td><td><p>POST</p></td><td><p>Create and submit an evaluation job. Returns <code>202 Accepted</code>.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/jobs</code></p></td><td><p>GET</p></td><td><p>List evaluation jobs with pagination and filtering.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/jobs/{id}</code></p></td><td><p>GET</p></td><td><p>Get a specific evaluation job with current status and results.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/jobs/{id}</code></p></td><td><p>DELETE</p></td><td><p>Cancel or hard-delete a job. Use <code>?hard_delete=true</code> for permanent removal.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/jobs/{id}/events</code></p></td><td><p>POST</p></td><td><p>Submit job status events from the adapter runtime.</p></td></tr>
</tbody>
</table>

**Evaluation job states**

<table>
<thead>
<tr><th>State</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>pending</code></p></td><td><p>The job is created and awaiting execution. When a Kueue queue is specified, <code>pending</code> indicates the job is waiting for Kueue admission.</p></td></tr>
<tr><td><p><code>running</code></p></td><td><p>The evaluation is actively running.</p></td></tr>
<tr><td><p><code>completed</code></p></td><td><p>All benchmarks completed successfully.</p></td></tr>
<tr><td><p><code>failed</code></p></td><td><p>The evaluation encountered a fatal error. A <code>queue_error</code> message code indicates the specified Kueue queue could not be resolved.</p></td></tr>
<tr><td><p><code>cancelled</code></p></td><td><p>The user canceled the job.</p></td></tr>
<tr><td><p><code>partially_failed</code></p></td><td><p>Some benchmarks succeed and others failed.</p></td></tr>
</tbody>
</table>

## Provider endpoints {#_provider_endpoints .section}

**Provider endpoints**

<table>
<thead>
<tr><th>Endpoint</th><th>Method</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>/api/v1/evaluations/providers</code></p></td><td><p>POST</p></td><td><p>Create a custom provider.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/providers</code></p></td><td><p>GET</p></td><td><p>List providers. Use <code>?benchmarks=true</code> to include benchmarks.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/providers/{id}</code></p></td><td><p>GET</p></td><td><p>Get a provider with all its benchmarks.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/providers/{id}</code></p></td><td><p>PUT</p></td><td><p>Replace a provider.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/providers/{id}</code></p></td><td><p>PATCH</p></td><td><p>Patch a provider with JSON Patch operations.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/providers/{id}</code></p></td><td><p>DELETE</p></td><td><p>Delete a provider.</p></td></tr>
</tbody>
</table>

**Built-in providers**

<table>
<thead>
<tr><th>Provider</th><th>Benchmarks</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>lm_evaluation_harness</code></p></td><td><p>167</p></td><td><p>General-purpose LLM evaluation: MMLU, HellaSwag, ARC, TruthfulQA, GSM8K, and more across 12 categories.</p></td></tr>
<tr><td><p><code>garak</code></p></td><td><p>8</p></td><td><p>Security vulnerability scanning: OWASP LLM Top 10, AVID taxonomy, CWE.</p></td></tr>
<tr><td><p><code>guidellm</code></p></td><td><p>7</p></td><td><p>Guidance language model evaluation.</p></td></tr>
<tr><td><p><code>lighteval</code></p></td><td><p>24</p></td><td><p>Lightweight evaluation framework.</p></td></tr>
</tbody>
</table>

## Collection endpoints {#_collection_endpoints .section}

**Collection endpoints**

<table>
<thead>
<tr><th>Endpoint</th><th>Method</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>/api/v1/evaluations/collections</code></p></td><td><p>POST</p></td><td><p>Create a benchmark collection.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/collections</code></p></td><td><p>GET</p></td><td><p>List collections with filtering.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/collections/{id}</code></p></td><td><p>GET</p></td><td><p>Get a collection with all benchmark references.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/collections/{id}</code></p></td><td><p>PUT</p></td><td><p>Replace a collection.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/collections/{id}</code></p></td><td><p>PATCH</p></td><td><p>Patch a collection with JSON Patch operations.</p></td></tr>
<tr><td><p><code>/api/v1/evaluations/collections/{id}</code></p></td><td><p>DELETE</p></td><td><p>Delete a collection.</p></td></tr>
</tbody>
</table>

## Health and observability endpoints {#_health_and_observability_endpoints .section}

**Health and observability endpoints**

<table>
<thead>
<tr><th>Endpoint</th><th>Method</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>/api/v1/health</code></p></td><td><p>GET</p></td><td><p>Health check with status, timestamp.</p></td></tr>
<tr><td><p><code>/metrics</code></p></td><td><p>GET</p></td><td><p>Prometheus metrics endpoint when enabled.</p></td></tr>
<tr><td><p><code>/openapi.yaml</code></p></td><td><p>GET</p></td><td><p>OpenAPI 3.1.0 specification in YAML or JSON based on Accept header.</p></td></tr>
<tr><td><p><code>/docs</code></p></td><td><p>GET</p></td><td><p>Interactive Swagger UI documentation.</p></td></tr>
</tbody>
</table>

## Job submission fields {#_job_submission_fields .section}

Review the fields available when submitting an evaluation job via the POST `/api/v1/evaluations/jobs` endpoint:

**Job submission fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>model</code></p></td><td><p>Object</p></td><td><p>Yes</p></td><td><p>The model endpoint configuration. Contains <code>url</code> (string) and <code>name</code> (string).</p></td></tr>
<tr><td><p><code>benchmarks</code></p></td><td><p>Array</p></td><td><p>Yes (if no collection)</p></td><td><p>Array of benchmark objects to evaluate. Each object contains <code>provider_id</code> (string) and <code>id</code> (string).</p></td></tr>
<tr><td><p><code>collection_id</code></p></td><td><p>String</p></td><td><p>No</p></td><td><p>Reference to a pre-configured benchmark collection. Use either <code>benchmarks</code> or <code>collection_id</code>, not both.</p></td></tr>
<tr><td><p><code>name</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>A descriptive name for the evaluation job.</p></td></tr>
<tr><td><p><code>tags</code></p></td><td><p>Array</p></td><td><p>No</p></td><td><p>String tags for organizing and filtering jobs.</p></td></tr>
<tr><td><p><code>queue</code></p></td><td><p>Object</p></td><td><p>No</p></td><td><p>Kueue queue configuration. Contains parameters such as <code>kind</code> with the <code>kueue</code> value, and the LocalQueue name.</p></td></tr>
<tr><td><p><code>pass_criteria</code></p></td><td><p>Object</p></td><td><p>No</p></td><td><p>Pass criteria for benchmarks in this job, overriding provider or collection defaults.</p></td></tr>
<tr><td><p><code>mlflow_config</code></p></td><td><p>Object</p></td><td><p>No</p></td><td><p>MLflow experiment tracking configuration.</p></td></tr>
<tr><td><p><code>benchmarks[].test_data_ref</code></p></td><td><p>Object</p></td><td><p>No</p></td><td><p>Test data storage source configuration. Specifies where to load test datasets from before the evaluation runs.</p></td></tr>
</tbody>
</table>

## Test data reference fields {#_test_data_reference_fields .section}

Configure custom test data sources for benchmarks by using the `test_data_ref` object. Each benchmark can specify only one storage source.

!!! important
    You can specify only one storage source, such as `git`, `s3`, `hf`, or `pvc`, per benchmark. The API returns a 400 validation error if multiple sources are specified in the same `test_data_ref` block.

**Git repository storage**

**Git storage fields \(test\_data\_ref.git\)**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>git.url</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>HTTP or HTTPS URL of the git repository. Example: <code>https://github.com/my-org/eval-datasets.git</code>. EvalHub accepts HTTP only for public repositories.</p></td></tr>
<tr><td><p><code>git.ref</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>Git reference to clone: branch name, tag, or commit SHA. Examples: <code>main</code>, <code>v1.0.0</code>, <code>abc123def456</code>.</p></td></tr>
<tr><td><p><code>git.sub_path</code></p></td><td><p>String</p></td><td><p>No</p></td><td><p>Optional path within the repository to mount at <code>/test_data</code> instead of the repository root. Use <code>git.sub_path</code> when a single repository contains data for multiple benchmarks in separate directories. Example: <code>datasets/mmlu</code>.</p></td></tr>
<tr><td><p><code>git.secret_ref</code></p></td><td><p>String</p></td><td><p>No</p></td><td><p>Name of the Kubernetes Secret that contains git credentials for private repositories. The Secret must exist in the same namespace as the evaluation job. Omit this field for public repositories.</p></td></tr>
</tbody>
</table>

**S3-compatible storage**

**S3 storage fields \(test\_data\_ref.s3\)**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>s3.bucket</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>S3 bucket name containing the test data.</p></td></tr>
<tr><td><p><code>s3.key</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>S3 key prefix for the dataset files. All objects under this prefix are downloaded.</p></td></tr>
<tr><td><p><code>s3.secret_ref</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>Name of the Kubernetes Secret that contains S3 credentials. The Secret must exist in the same namespace as the evaluation job.</p></td></tr>
</tbody>
</table>

**HuggingFace Hub storage**

**HuggingFace Hub storage fields \(test\_data\_ref.hf\)**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>hf.repo_id</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>HuggingFace Hub repository ID in the format <code>owner/repo-name</code>. Example: <code>cais/mmlu</code>.</p></td></tr>
<tr><td><p><code>hf.revision</code></p></td><td><p>String</p></td><td><p>No</p></td><td><p>Repository revision to download: branch name, tag, or commit SHA. Examples: <code>main</code>, <code>v1.0.0</code>, <code>abc123def456</code>. If omitted, defaults to the repository default branch.</p></td></tr>
<tr><td><p><code>hf.sub_path</code></p></td><td><p>String</p></td><td><p>No</p></td><td><p>Optional path within the repository to mount at <code>/test_data</code> instead of the repository root. Use <code>hf.sub_path</code> when a single repository contains data for multiple benchmarks in separate directories. Example: <code>data/mmlu</code>.</p></td></tr>
<tr><td><p><code>hf.secret_ref</code></p></td><td><p>String</p></td><td><p>No</p></td><td><p>Name of the Kubernetes Secret that contains the HuggingFace token for gated repositories. The Secret must exist in the same namespace as the evaluation job. Omit this field for public repositories.</p></td></tr>
</tbody>
</table>

**PersistentVolumeClaim storage**

**PVC storage fields \(test\_data\_ref.pvc\)**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>pvc.claim_name</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>Name of the PersistentVolumeClaim (PVC) resource in the evaluation job namespace. The PVC must already exist and contain the test data.</p></td></tr>
<tr><td><p><code>pvc.sub_path</code></p></td><td><p>String</p></td><td><p>No</p></td><td><p>Optional path within the PVC to mount at <code>/test_data</code> instead of the PVC root. Use <code>pvc.sub_path</code> when a single PVC contains data for multiple benchmarks in separate directories.</p></td></tr>
</tbody>
</table>

## Job failure message codes {#_job_failure_message_codes .section}

Review the message codes that appear in failed job responses:

**Job failure message codes**

<table>
<thead>
<tr><th>Message Code</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>queue_error</code></p></td><td><p>The specified Kueue queue could not be resolved. The LocalQueue does not exist in the namespace, or the backing ClusterQueue is stopped or unavailable.</p></td></tr>
<tr><td><p><code>RUNTIME_FAILURE</code></p></td><td><p>The evaluation runtime encountered an error during benchmark execution.</p></td></tr>
</tbody>
</table>
