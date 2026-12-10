---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MCP evaluation output format and scoring dimensions {#mcp-evaluation-output-format-and-scoring-reference}

Review two JSONL output files that the evaluation benchmark pipeline produces: `benchmark_tasks.jsonl`and `evaluation_results.jsonl`. You can use these files to interpret model performance, compare candidates, and integrate results with downstream evaluation workflows.

## Benchmark tasks output schema {#_benchmark_tasks_output_schema .section}

The `benchmark_tasks.jsonl` file contains one JSON record per line. Each record represents a single evaluation task.

**Fields in `benchmark_tasks.jsonl`**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>server</code></p></td><td><p>String</p></td><td><p>The name of the MCP server that this task targets.</p></td></tr>
<tr><td><p><code>question</code></p></td><td><p>String</p></td><td><p>The natural language question that a model must answer by using the MCP server’s tools.</p></td></tr>
<tr><td><p><code>expert_answer</code></p></td><td><p>String</p></td><td><p>The verified ground truth answer produced by the frontier model during data generation.</p></td></tr>
<tr><td><p><code>expert_tools</code></p></td><td><p>List of strings</p></td><td><p>The list of tool names that the frontier model invoked to answer the question.</p></td></tr>
<tr><td><p><code>expert_tool_trace</code></p></td><td><p>List of objects</p></td><td><p>The canonical tool trace that records each tool call with <code>name</code>, <code>input</code>, and <code>output</code> keys. This trace serves as the gold standard for evaluation.</p></td></tr>
<tr><td><p><code>question_quality_rating</code></p></td><td><p>Float</p></td><td><p>The LLM-as-judge quality score for the generated question, indicating how well the question tests tool-calling ability.</p></td></tr>
<tr><td><p><code>completeness_rating</code></p></td><td><p>Float</p></td><td><p>The LLM-as-judge completeness score for the ground truth answer, indicating how thoroughly the answer addresses the question.</p></td></tr>
</tbody>
</table>

## Evaluation results output schema {#_evaluation_results_output_schema .section}

The `evaluation_results.jsonl` file contains one JSON record per line. Each record represents the evaluation of a single candidate model on a single benchmark task.

**Identifier fields in `evaluation_results.jsonl`**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>server</code></p></td><td><p>String</p></td><td><p>The MCP server that the task targets.</p></td></tr>
<tr><td><p><code>model</code></p></td><td><p>String</p></td><td><p>The candidate model being evaluated.</p></td></tr>
<tr><td><p><code>task_idx</code></p></td><td><p>Integer</p></td><td><p>The index of the benchmark task within the server’s task set.</p></td></tr>
</tbody>
</table>

## Programmatic trace metrics {#_programmatic_trace_metrics .section}

Four metrics are computed by comparing the candidate model’s tool trace against the expert gold-standard trace. All programmatic metrics are on a 0.0 to 1.0 scale.

**Programmatic trace metrics**

<table>
<thead>
<tr><th>Metric</th><th>Description</th><th>Computation</th></tr>
</thead>
<tbody>
<tr><td><p><code>tool_recall</code></p></td><td><p>Measures whether the model called all the tools that the expert called.</p></td><td><p>Set intersection of model tools and expert tools, divided by the expert tool set size.</p></td></tr>
<tr><td><p><code>tool_precision</code></p></td><td><p>Measures whether the model avoided calling unnecessary tools.</p></td><td><p>Set intersection of model tools and expert tools, divided by the model tool set size.</p></td></tr>
<tr><td><p><code>order_match</code></p></td><td><p>Measures whether the model called tools in the correct sequence.</p></td><td><p>Longest common subsequence of model and expert tool lists, divided by the expert list length.</p></td></tr>
<tr><td><p><code>param_match</code></p></td><td><p>Measures whether the model passed correct parameters to each tool.</p></td><td><p>Key overlap multiplied by value similarity across matched tool calls.</p></td></tr>
</tbody>
</table>

## LLM-as-judge scoring dimensions {#_llm_as_judge_scoring_dimensions .section}

Dimensions are scored by the LLM judge model. All LLM-as-judge scores are on a 1 to 10 integer scale.

**LLM-as-judge scoring dimensions grouped by category**

<table>
<thead>
<tr><th>Category</th><th>Dimension</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Task Completion</p></td><td><p><code>task_fulfillment</code></p></td><td><p>Measures how completely the model answered the question.</p></td></tr>
<tr><td><p>Task Completion</p></td><td><p><code>grounding</code></p></td><td><p>Measures whether the answer is grounded in actual tool output rather than fabricated.</p></td></tr>
<tr><td><p>Tool Selection</p></td><td><p><code>tool_appropriateness</code></p></td><td><p>Measures whether the model selected the correct tools for the task.</p></td></tr>
<tr><td><p>Tool Selection</p></td><td><p><code>parameter_accuracy</code></p></td><td><p>Measures whether the model passed correct parameters to each tool.</p></td></tr>
<tr><td><p>Planning</p></td><td><p><code>dependency_awareness</code></p></td><td><p>Measures whether the model respected tool dependencies, for example, calling a lookup tool before a detail tool.</p></td></tr>
<tr><td><p>Planning</p></td><td><p><code>parallelism_and_efficiency</code></p></td><td><p>Measures whether the model used efficient tool-calling patterns, such as parallel calls when dependencies allow.</p></td></tr>
</tbody>
</table>

## Defect-rate calibration rubric {#_defect_rate_calibration_rubric .section}

The LLM-as-judge uses a defect-rate calibration rubric to ensure consistent scoring. The rubric maps score ranges to expected defect rates in the model’s response.

**Defect-rate calibration rubric for LLM-as-judge scores**

<table>
<thead>
<tr><th>Score range</th><th>Defect rate</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>9-10</p></td><td><p>0-10%</p></td><td><p>Near-perfect performance with minimal or no defects. Reserved for exceptional cases.</p></td></tr>
<tr><td><p>7-8</p></td><td><p>10-30%</p></td><td><p>Minor defects that do not materially affect the answer quality. Requires evidence of strong performance.</p></td></tr>
<tr><td><p>5-6</p></td><td><p>30-50%</p></td><td><p>Moderate defects. Some tool calls or parameters are incorrect but the overall approach is reasonable.</p></td></tr>
<tr><td><p>3-4</p></td><td><p>50-70%</p></td><td><p>Significant defects. Multiple incorrect tool selections or parameters.</p></td></tr>
<tr><td><p>1-2</p></td><td><p>70-100%</p></td><td><p>Major defects. The model fails to use tools correctly or produces an ungrounded answer.</p></td></tr>
</tbody>
</table>

The default baseline score is 4 to 5. Scores of 8 or higher are reserved for exceptional performance and require strong evidence from the tool trace.

## Failure case constants {#_failure_case_constants .section}

When a model fails to produce a valid response for a task, the pipeline assigns predefined zero-value constants.

`ZERO_JUDGE`
:   All six LLM-as-judge dimensions are set to 1, which is the minimum score.

`ZERO_METRICS`
:   All four programmatic metrics are set to 0.0.

Check for these constants in your evaluation results to identify tasks where models failed completely.
