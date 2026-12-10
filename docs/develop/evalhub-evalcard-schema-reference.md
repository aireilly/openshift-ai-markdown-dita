---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Evaluation card schema reference {#evalhub-evalcard-schema-reference}

An evaluation card conforms to a versioned JSON schema that EvalHub validates before storing.

## Top-level fields {#_top_level_fields .section}

Every evaluation card contains the following top-level fields.

**Top-level evaluation card fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>card_version</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>The version of this card instance, for example <code>1.0.0</code>.</p></td></tr>
<tr><td><p><code>schema_version</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>The version of the evaluation card schema that this card conforms to, for example <code>1.0.0</code>.</p></td></tr>
<tr><td><p><code>metadata</code></p></td><td><p>Object</p></td><td><p>Yes</p></td><td><p>Card metadata including timestamps and generator identity. See <a href="evalhub-evalcard-schema-reference.md#evalhub-evalcard-schema-reference/metadata-fields">Metadata fields</a>.</p></td></tr>
<tr><td><p><code>evaluation_context</code></p></td><td><p>Object</p></td><td><p>Yes</p></td><td><p>The evaluation configuration including model, datasets, tasks, and framework. See <a href="evalhub-evalcard-schema-reference.md#evalhub-evalcard-schema-reference/evaluation-context-fields">Evaluation context fields</a>.</p></td></tr>
<tr><td><p><code>results</code></p></td><td><p>Object</p></td><td><p>Yes</p></td><td><p>Benchmark metrics, scores, and pass/fail outcomes. See <a href="evalhub-evalcard-schema-reference.md#evalhub-evalcard-schema-reference/results-fields">Results fields</a>.</p></td></tr>
</tbody>
</table>

## Metadata fields {#metadata-fields .section}

The `metadata` section records when and how EvalHub generated the card.

**Metadata fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>generated_at</code></p></td><td><p>String (ISO 8601)</p></td><td><p>Yes</p></td><td><p>Timestamp when the card was generated.</p></td></tr>
<tr><td><p><code>generator</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>The identity and version of the generator, for example <code>eval-hub/1.5.0</code>.</p></td></tr>
<tr><td><p><code>authors</code></p></td><td><p>Array of strings</p></td><td><p>No</p></td><td><p>Identifiers of the users or service accounts that submitted the evaluation job.</p></td></tr>
<tr><td><p><code>tags</code></p></td><td><p>Array of strings</p></td><td><p>No</p></td><td><p>User-defined tags for card classification and filtering.</p></td></tr>
</tbody>
</table>

## Evaluation context fields {#evaluation-context-fields .section}

The `evaluation_context` section describes what was evaluated and how the evaluation was configured.

**Evaluation context fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>model</code></p></td><td><p>Object</p></td><td><p>Yes</p></td><td><p>The model that was evaluated. Contains <code>name</code> (string) and <code>url</code> (string).</p></td></tr>
<tr><td><p><code>datasets</code></p></td><td><p>Array of objects</p></td><td><p>No</p></td><td><p>The datasets used in the evaluation. Each entry contains <code>name</code> (string) and <code>source</code> (string).</p></td></tr>
<tr><td><p><code>tasks</code></p></td><td><p>Array of objects</p></td><td><p>No</p></td><td><p>Descriptions of the evaluation tasks. Each entry contains <code>name</code> (string), <code>description</code> (string), and <code>provider_id</code> (string).</p></td></tr>
<tr><td><p><code>framework</code></p></td><td><p>Object</p></td><td><p>Yes</p></td><td><p>The evaluation framework metadata. Contains <code>name</code> (string), <code>version</code> (string), and <code>configuration</code> (object, optional).</p></td></tr>
<tr><td><p><code>collection</code></p></td><td><p>Object</p></td><td><p>No</p></td><td><p>The collection used, if the evaluation was a collection run. Contains <code>name</code> (string) and <code>version</code> (string).</p></td></tr>
</tbody>
</table>

## Results fields {#results-fields .section}

The `results` section captures benchmark scores and overall pass or fail outcomes.

**Results fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>benchmarks</code></p></td><td><p>Array of objects</p></td><td><p>Yes</p></td><td><p>Per-benchmark results. See <a href="evalhub-evalcard-schema-reference.md#evalhub-evalcard-schema-reference/benchmark-result-fields">Benchmark result fields</a>.</p></td></tr>
<tr><td><p><code>overall_pass</code></p></td><td><p>Boolean</p></td><td><p>No</p></td><td><p>Whether the evaluation passed overall, based on collection-level or job-level thresholds.</p></td></tr>
<tr><td><p><code>overall_score</code></p></td><td><p>Number</p></td><td><p>No</p></td><td><p>The weighted average score across all benchmarks.</p></td></tr>
<tr><td><p><code>summary_statistics</code></p></td><td><p>Object</p></td><td><p>No</p></td><td><p>Aggregated statistics for collection evaluations, including <code>total_benchmarks</code> (integer), <code>passed</code> (integer), and <code>failed</code> (integer).</p></td></tr>
</tbody>
</table>

## Benchmark result fields {#benchmark-result-fields .section}

The `benchmarks` array describes the results for each benchmark in the evaluation job.

**Benchmark result fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>benchmark_id</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>The benchmark identifier, for example <code>mmlu</code>.</p></td></tr>
<tr><td><p><code>provider_id</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>The provider that ran the benchmark, for example <code>lm_evaluation_harness</code>.</p></td></tr>
<tr><td><p><code>metrics</code></p></td><td><p>Object</p></td><td><p>Yes</p></td><td><p>Key-value pairs of metric names and their scores, for example <code>{"acc": 0.65, "acc_norm": 0.68}</code>.</p></td></tr>
<tr><td><p><code>primary_score</code></p></td><td><p>Number</p></td><td><p>Yes</p></td><td><p>The primary score used for pass/fail evaluation.</p></td></tr>
<tr><td><p><code>primary_metric</code></p></td><td><p>String</p></td><td><p>Yes</p></td><td><p>The name of the primary metric, for example <code>acc_norm</code>.</p></td></tr>
<tr><td><p><code>threshold</code></p></td><td><p>Number</p></td><td><p>No</p></td><td><p>The pass/fail threshold applied to this benchmark.</p></td></tr>
<tr><td><p><code>pass</code></p></td><td><p>Boolean</p></td><td><p>No</p></td><td><p>Whether the benchmark passed based on the threshold and <code>lower_is_better</code> setting.</p></td></tr>
<tr><td><p><code>lower_is_better</code></p></td><td><p>Boolean</p></td><td><p>No</p></td><td><p>If <code>true</code>, the benchmark passes when the score is less than or equal to the threshold. Defaults to <code>false</code>.</p></td></tr>
<tr><td><p><code>weight</code></p></td><td><p>Number</p></td><td><p>No</p></td><td><p>The weight of this benchmark in the overall score calculation.</p></td></tr>
</tbody>
</table>

## Evaluation card example {#_evaluation_card_example .section}

The following example shows a complete evaluation card for a collection run with two benchmarks.

```json
{
  "card_version": "1.0.0",
  "schema_version": "1.0.0",
  "metadata": {
    "generated_at": "2026-07-15T14:30:00Z",
    "generator": "eval-hub/1.5.0",
    "authors": [
      "system:serviceaccount:my-namespace:eval-sa"
    ],
    "tags": [
      "production",
      "quarterly-review"
    ]
  },
  "evaluation_context": {
    "model": {
      "name": "my-model",
      "url": "http://my-model.my-namespace.svc.cluster.local:8080/v1"
    },
    "datasets": [
      { "name": "mmlu", "source": "built-in" },
      { "name": "hellaswag", "source": "built-in" }
    ],
    "tasks": [
      { "name": "mmlu", "description": "Multitask language understanding", "provider_id": "lm_evaluation_harness" },
      { "name": "hellaswag", "description": "Commonsense reasoning", "provider_id": "lm_evaluation_harness" }
    ],
    "framework": {
      "name": "lm_evaluation_harness",
      "version": "0.4.8",
      "configuration": {
        "num_fewshot": 5,
        "batch_size": 16
      }
    },
    "collection": {
      "name": "leaderboard-v2",
      "version": "1.0.0"
    }
  },
  "results": {
    "benchmarks": [
      {
        "benchmark_id": "mmlu",
        "provider_id": "lm_evaluation_harness",
        "metrics": { "acc": 0.65, "acc_norm": 0.68 },
        "primary_score": 0.68,
        "primary_metric": "acc_norm",
        "threshold": 0.60,
        "pass": true,
        "lower_is_better": false,
        "weight": 1
      },
      {
        "benchmark_id": "hellaswag",
        "provider_id": "lm_evaluation_harness",
        "metrics": { "acc": 0.72, "acc_norm": 0.75 },
        "primary_score": 0.75,
        "primary_metric": "acc_norm",
        "threshold": 0.70,
        "pass": true,
        "lower_is_better": false,
        "weight": 1
      }
    ],
    "overall_pass": true,
    "overall_score": 0.715,
    "summary_statistics": {
      "total_benchmarks": 2,
      "passed": 2,
      "failed": 0
    }
  }
}
```
