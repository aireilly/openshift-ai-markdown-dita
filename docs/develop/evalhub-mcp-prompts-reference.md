---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# EvalHub MCP prompts reference {#evalhub-mcp-prompts-reference}

EvalHub MCP prompts provide reusable workflows for evaluating models, comparing evaluation runs, and applying evaluation-driven development practices with AI coding agents.

## `evaluate_model` prompt {#_evaluate_model_prompt .section}

The `evaluate_model` prompt guides an agent through a step-by-step model evaluation workflow covering benchmark selection, experiment configuration, job submission, and results monitoring.

**`evaluate_model` arguments**

<table>
<thead>
<tr><th>Argument</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>model_url</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>URL of the model inference endpoint. When you specify this argument, the agent skips the model identification step.</p></td></tr>
<tr><td><p><code>benchmark_preferences</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>Evaluation focus areas such as <code>reasoning</code>, <code>safety</code>, or <code>general</code>. The agent uses these preferences to recommend benchmarks.</p></td></tr>
</tbody>
</table>

**Workflow steps**

1.  **Identify the model**. Collect the inference endpoint URL. This step is skipped if `model_url` is provided.
2.  **Select benchmarks**. Browse available benchmarks and collections. The agent recommends benchmarks based on `benchmark_preferences`.
3.  **Configure experiment**. Set up an MLflow experiment name and tags for tracking.
4.  **Submit evaluation**. Call `submit_evaluation` with the selected configuration.
5.  **Monitor results**. Poll `get_job_status` and report progress until the job reaches a terminal state.

**Example usage**

To evaluate a model with a known endpoint, ask your AI agent:

```
Use the `evaluate_model` prompt with model_url https://my-model.example.com/v1.
```

To receive guided benchmark recommendations, ask your AI agent:

```
Use the `evaluate_model` prompt to help me evaluate my model.
```

## `compare_runs` prompt {#_compare_runs_prompt .section}

The `compare_runs` prompt guides an agent through comparing results across multiple evaluation jobs. The agent fetches metrics for each job, analyzes differences, and generates a comparison summary with recommendations.

**`compare_runs` arguments**

<table>
<thead>
<tr><th>Argument</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>job_ids</code></p></td><td><p><code>string</code></p></td><td><p>No</p></td><td><p>Comma-separated job IDs to compare. Requires a minimum of 2 job IDs. If provided, the agent skips the job selection step.</p></td></tr>
</tbody>
</table>

**Workflow steps**

1.  **Select jobs**. Browse recent jobs or use the provided job IDs. This step is skipped if `job_ids` is provided.
2.  **Fetch results**. Retrieve full status and metrics for each job.
3.  **Compare metrics**. Analyze differences across runs.
4.  **Summarize findings**. Generate a comparison summary with recommendations.

**Example usage**

To compare specific jobs, ask your AI agent:

```
Use the `compare_runs` prompt for jobs job-abc123,job-def456.
```

To browse and select jobs interactively, ask your AI agent:

```
Compare my recent evaluation runs.
```

## `edd_workflow` prompt {#_edd_workflow_prompt .section}

Provides structured guidance for evaluation-driven development \(EDD\), a methodology for building AI applications with evaluation integrated throughout the development lifecycle. The workflow follows a define-measure-iterate cycle tailored to the application type.

**`edd_workflow` arguments**

<table>
<thead>
<tr><th>Argument</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>application_type</code></p></td><td><p><code>string</code></p></td><td><p>Yes</p></td><td><p>The type of application to evaluate. Supported values: <code>rag</code>, <code>agent</code>, <code>safety</code>, <code>classifier</code>.</p></td></tr>
</tbody>
</table>

**Application-specific guidance**

<table>
<thead>
<tr><th>Application type</th><th>Define</th><th>Measure</th><th>Iterate</th></tr>
</thead>
<tbody>
<tr><td><p><code>rag</code></p></td><td><p>Define retrieval quality and generation accuracy targets.</p></td><td><p>Measures retrieval quality and response quality by using benchmarks suited to RAG applications.</p></td><td><p>Iterate on retrieval pipeline and generation prompts.</p></td></tr>
<tr><td><p><code>agent</code></p></td><td><p>Define task completion criteria and tool use accuracy.</p></td><td><p>Measure tool call correctness and task success rate.</p></td><td><p>Iterate on agent prompts and guardrails.</p></td></tr>
<tr><td><p><code>safety</code></p></td><td><p>Define safety requirements and acceptable thresholds.</p></td><td><p>Measure toxicity, bias, and harmful content.</p></td><td><p>Iterate with safety guardrails and content filters.</p></td></tr>
<tr><td><p><code>classifier</code></p></td><td><p>Define per-class accuracy targets.</p></td><td><p>Measure across class imbalances and edge cases.</p></td><td><p>Iterate on classification prompts and examples.</p></td></tr>
</tbody>
</table>

**Example usage**

Ask your AI agent:

```
Use the `edd_workflow` prompt for a RAG application.
```

The agent receives a Define-Measure-Iterate workflow customized to RAG applications, and guides you through each phase by using EvalHub tools and resources.
