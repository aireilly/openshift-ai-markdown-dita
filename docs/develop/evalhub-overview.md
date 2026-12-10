---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# EvalHub evaluation orchestration service {#evalhub-overview}

EvalHub is an evaluation orchestration service for large language models \(LLMs\) on Red Hat OpenShift AI. EvalHub provides a versioned REST API for submitting evaluation jobs, managing benchmark providers, and tracking results through MLflow experiment tracking.

Each evaluation runs as an isolated Job, enabling parallel execution and horizontal scalability across namespaces and tenants.

EvalHub consists of three components:

-   **EvalHub Server** — A REST API service that handles evaluation workflows, job orchestration, and provider management, with PostgreSQL storage. You can also run the server in local mode on a workstation for development and debugging without a cluster.
-   **EvalHub SDK and CLI** — A Python client library and command-line tool for submitting evaluations and building framework adapters. The CLI provides the `evalhub` command for interacting with EvalHub from the terminal.
-   **Providers** — Evaluation framework adapters. In cluster mode, providers are packaged as container images. In local mode, providers run as host subprocesses through `runtime.local`. Each provider translates EvalHub job requests into evaluation framework-specific commands and reports results back to the server.

**Core concepts**

The following concepts are central to EvalHub.

Providers
:   A provider represents an evaluation framework, such as `lm_evaluation_harness`, `garak`, `guidellm`, or `lighteval`. Each provider includes a set of benchmarks. EvalHub includes built-in providers that are read-only.

Benchmarks
:   A benchmark is a specific evaluation task within a provider. For example, the `lm_evaluation_harness` provider includes benchmarks such as `mmlu`, `hellaswag`, `arc_challenge`, and `gsm8k`. Each benchmark has a category such as `math`, `reasoning`, `safety`, or `code`, along with metrics and optional pass criteria.

Collections
:   A collection groups benchmarks from one or more providers into a reusable evaluation suite. For example, a `safety-and-fairness-v1` collection might combine safety benchmarks from `lm_evaluation_harness` with vulnerability scans from `garak`.

Pass criteria and thresholds
:   Pass criteria define the minimum score that a benchmark or job must achieve to pass. Thresholds can be set at three levels, from most to least specific:

    1.  **Benchmark level** — You set a benchmark-level threshold per benchmark in a job submission or collection definition. This overrides all other thresholds.
    2.  **Collection level** — A collection-level threshold applies to all benchmarks in the collection that do not have their own threshold.
    3.  **Provider level** — A provider-level threshold is the default threshold defined in the provider’s benchmark configuration.

        Each benchmark declares a **primary score** metric, such as `acc_norm` or `toxicity_score`, and optionally a `lower_is_better` flag. When `lower_is_better` is `false` \(the default\), the benchmark passes if the score is greater than or equal to the threshold. When `lower_is_better` is `true`, it passes if the score is less than or equal to the threshold.

        Each benchmark in a collection or job can be assigned a weight that controls its relative importance in the overall score. At the job level, EvalHub computes a weighted average of all benchmark primary scores and compares it against the job-level threshold to determine an overall pass or fail result.


Evaluation jobs
:   An evaluation job represents a single evaluation run against a model. A job references either a list of benchmarks or a collection, a model endpoint, and optional MLflow experiment configuration. Jobs progress through states: `pending`, `running`, `completed`, `failed`, `cancelled`, or `partially_failed`. Evaluation jobs can optionally use Red Hat build of Kueue for workload queuing and resource governance on clusters where the Red Hat build of Kueue Operator is installed.

Adapters
:   An adapter wraps an evaluation framework, such as `lm_evaluation_harness`, and implements the `FrameworkAdapter` interface so that EvalHub can orchestrate the evaluation. For cluster deployments, adapters are packaged as Red Hat Universal Base Image 9 \(UBI9\) container images. During local development, you can run the same adapter code as a subprocess with `runtime.local` before you build and push an image.

<related-links>
&#10;    <link format="dita" href="evalhub-run-evaluations-in-local-mode.dita" scope="local"/>&#10;    <link format="markdown" href="../administer/kueue-workflow.md" scope="local"/>&#10;  
</related-links>
