---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Evaluation discovery and execution workflow {#evaluation-discovery-and-execution-workflow}

Explore the evaluation frameworks and benchmarks available in EvalHub, then submit and manage evaluation jobs to measure your model’s performance against standardized tasks.

When preparing to evaluate a model, you need to understand which evaluation frameworks and benchmarks are available on your cluster before you can design an effective evaluation run. EvalHub ships with built-in providers that wrap evaluation frameworks such as `lm_evaluation_harness`, `garak`, `guidellm`, and `lighteval`, each including benchmarks for criteria like accuracy, reasoning, safety, toxicity, or code generation.

Discovering your evaluation options and running evaluations through a centralized workflow helps you:

Select the right benchmarks
:   Identify which evaluation tasks match your goals by browsing providers, categories, metrics, and pass criteria before submitting a job.

Measure model performance consistently
:   Run benchmarks as isolated Kubernetes Jobs with aggregated results, so you can compare models under the same conditions.

Stay informed throughout execution
:   Track job progress in real time and retrieve per-benchmark scores against pass thresholds as soon as jobs complete.

## How OpenShift AI supports evaluation discovery and execution {#_how_openshift_ai_supports_evaluation_discovery_and_execution .section}

EvalHub provides a REST API, Python SDK, and CLI for managing the full evaluation lifecycle. You can interact with the evaluation service from your workbench or local environment. To discover options and execute evaluations, follow these high-level steps:

-   List registered providers and their benchmarks to see which evaluation frameworks and tasks are available for your jobs.
-   Submit an evaluation job by specifying a model endpoint and one or more benchmarks, or submit against an entire collection to run a reusable evaluation suite.
-   Track evaluation job status and retrieve results after completion, including per-benchmark scores and overall pass or fail outcomes.
-   Cancel running evaluation jobs that are no longer needed, or delete completed job records to free resources.
