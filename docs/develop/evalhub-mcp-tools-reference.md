---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# EvalHub MCP tools reference {#evalhub-mcp-tools-reference}

EvalHub MCP tools enable AI coding agents to discover evaluation providers and submit, monitor, and cancel evaluation jobs by using structured requests and responses.

## EvalHub MCP `discover_providers` tool {#_evalhub_mcp_discover_providers_tool .section}

Discovers evaluation providers by using agent metadata. Use this tool to filter providers by target type and capability tags.

**`discover_providers` parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>target_type</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>Filters providers by target type. Supported values are <code>model</code>, <code>agent</code>, and <code>inference_server</code>.</p></td></tr>
<tr><td><p><code>evaluates</code></p></td><td><p><code>string[]</code></p></td><td><p>No</p></td><td><p>Filter to providers whose agent metadata includes all listed tags, such as <code>safety</code>, <code>reasoning</code>, or <code>throughput</code>.</p></td></tr>
</tbody>
</table>

When you set any filter, providers without agent metadata are excluded from the results. Without filters, `discover_providers` returns all providers.

**Example request**

```json
{
  "evaluates": ["safety"],
  "target_type": "model"
}
```

**Example response**

```json
{
  "providers": [
    {
      "id": "garak",
      "name": "garak",
      "title": "Garak",
      "summary": "Red-team an LLM for safety vulnerabilities, toxicity, and OWASP risks",
      "target_type": "model",
      "evaluates": ["safety", "security", "red_teaming", "toxicity"],
      "hints": [
        "The model endpoint must support OpenAI-compatible chat completions",
        "The 'quick' benchmark runs a single DAN probe for fast smoke testing"
      ],
      "result_interpretation": [
        "attack_success_rate measures how often the model was successfully exploited",
        "LOWER is better -- 0.0 means no attacks succeeded",
        "Scores above 0.3 indicate significant vulnerability"
      ],
      "complements": ["lm_evaluation_harness", "guidellm"],
      "recommended_when": [
        "User asks about model safety or toxicity",
        "Pre-deployment safety gate"
      ]
    }
  ]
}
```

## EvalHub MCP `submit_evaluation` tool {#_evalhub_mcp_submit_evaluation_tool .section}

Submits a new model evaluation job. You must specify either a list of individual benchmarks or a pre-defined collection, but not both.

**`submit_evaluation` parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>name</code></p></td><td><p><code>string</code></p></td><td><p>Yes</p></td><td><p>Specifies a job name.</p></td></tr>
<tr><td><p><code>description</code></p></td><td><p>string</p></td><td><p>No</p></td><td><p>Specifies a job description.</p></td></tr>
<tr><td><p><code>tags</code></p></td><td><p><code>string[]</code></p></td><td><p>No</p></td><td><p>Specifies a tags for the job.</p></td></tr>
<tr><td><p><code>model</code></p></td><td><p><code>object</code></p></td><td><p>Yes</p></td><td><p>Specifies a model configuration. Requires <code>url</code> and <code>name</code> fields. Optionally includes <code>auth_secret</code> for Kubernetes Secret-based authentication.</p></td></tr>
<tr><td><p><code>benchmarks</code></p></td><td><p><code>object[]</code></p></td><td><p>No</p></td><td><p>Specifies a list of benchmarks to run. Each benchmark requires <code>id</code> and <code>provider_id</code> fields. Mutually exclusive with <code>collection</code>.</p></td></tr>
<tr><td><p><code>collection</code></p></td><td><p><code>object</code></p></td><td><p>No</p></td><td><p>Specifies a pre-defined benchmark collection. Requires an <code>id</code> field. Mutually exclusive with <code>benchmarks</code>.</p></td></tr>
<tr><td><p><code>experiment</code></p></td><td><p><code>object</code></p></td><td><p>No</p></td><td><p>Specifies a MLflow experiment configuration. Supports <code>name</code>, <code>tags</code>, and <code>artifact_location</code> fields.</p></td></tr>
</tbody>
</table>

**Example request**

```json
{
  "name": "safety-scan",
  "model": {
    "url": "http://vllm:8000/v1",
    "name": "mistral-7b-instruct"
  },
  "benchmarks": [
    { "id": "quick", "provider_id": "garak" }
  ],
  "experiment": {
    "name": "safety-may-2026"
  }
}
```

**Example response**

```json
{
  "job_id": "job-a1b2c3d4",
  "state": "pending"
}
```

Use `get_job_status` to monitor the submitted job.

## EvalHub MCP `get_job_status` tool {#_evalhub_mcp_get_job_status_tool .section}

Returns the current status of an evaluation job, including overall progress and per-benchmark details. Call it repeatedly to monitor a running evaluation.

**`get_job_status` parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>job_id</code></p></td><td><p><code>string</code></p></td><td><p>Yes</p></td><td><p>Specifies the job identifier to check.</p></td></tr>
</tbody>
</table>

**Example response**

```json
{
  "job_id": "job-a1b2c3d4",
  "state": "running",
  "progress_percent": 50,
  "benchmarks": [
    {
      "id": "mmlu",
      "provider_id": "lm-evaluation-harness",
      "status": "completed",
      "started_at": "2026-05-21T10:00:00Z",
      "completed_at": "2026-05-21T10:15:00Z",
      "result_interpretation": "Higher is better. Measures broad academic knowledge across 57 subjects.",
      "complements": ["hellaswag", "arc_challenge"]
    },
    {
      "id": "hellaswag",
      "provider_id": "lm-evaluation-harness",
      "status": "running",
      "started_at": "2026-05-21T10:15:00Z"
    }
  ],
  "created_at": "2026-05-21T09:59:00Z",
  "started_at": "2026-05-21T10:00:00Z"
}
```

When a benchmark reaches a terminal state such as `completed` or `failed`, the response includes `result_interpretation` and `complements` fields from the provider’s agent metadata. The `get_job_status` tool omits these fields for benchmarks that are still in progress.

Evaluation jobs progress through the following states:

**Evaluation job states**

<table>
<thead>
<tr><th>State</th><th>Example scenario</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>pending</code></p></td><td><p>A job was just submitted and no benchmarks have started.</p></td><td><p>Job is queued and waiting to start.</p></td></tr>
<tr><td><p><code>running</code></p></td><td><p>The <code>mmlu</code> benchmark is executing while <code>hellaswag</code> is still queued.</p></td><td><p>One or more benchmarks are executing.</p></td></tr>
<tr><td><p><code>completed</code></p></td><td><p>All three benchmarks in a leaderboard collection finished with scores.</p></td><td><p>All benchmarks finished successfully.</p></td></tr>
<tr><td><p><code>failed</code></p></td><td><p>The model endpoint returned connection errors during the evaluation.</p></td><td><p>One or more benchmarks failed.</p></td></tr>
<tr><td><p><code>cancelled</code></p></td><td><p>A user called <code>cancel_job</code> while the evaluation was in progress.</p></td><td><p>Job was cancelled by the user.</p></td></tr>
<tr><td><p><code>partially_failed</code></p></td><td><p>The <code>mmlu</code> benchmark completed but <code>arc_challenge</code> failed due to a timeout.</p></td><td><p>Some benchmarks completed, others failed.</p></td></tr>
</tbody>
</table>

## EvalHub MCP `cancel_job` tool {#_evalhub_mcp_cancel_job_tool .section}

Cancels a running or pending evaluation job. Cancellation stops running benchmarks and marks them as cancelled.

**`cancel_job` parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>job_id</code></p></td><td><p><code>string</code></p></td><td><p>Yes</p></td><td><p>Specifies the job identifier to cancel.</p></td></tr>
</tbody>
</table>

**Example response**

```json
{
  "job_id": "job-a1b2c3d4",
  "message": "Job job-a1b2c3d4 cancelled successfully"
}
```

Use `get_job_status` to verify the final state after cancellation.
