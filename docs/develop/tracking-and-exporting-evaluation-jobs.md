---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Evaluation job lifecycle and data export {#evaluation-job-lifecycle-and-data-export}

Track running evaluation jobs, retrieve benchmark results, and export performance data to MLflow or an OCI registry to maintain a persistent record of model quality across evaluation runs.

Running model benchmarks produces performance data that you need for model selection and governance decisions. Without a structured way to monitor job execution and retrieve results, failed evaluations can go unnoticed, completed results are difficult to locate, and performance data is lost between runs.

For tracking, retrieval, and export capabilities, you can use the following features available in EvalHub:

Monitor execution progress
:   Check the status of individual jobs or filter active jobs by state, name, or owner, so you can identify failures promptly and track evaluation throughput.

Retrieve and compare benchmark results
:   Access per-benchmark scores, metrics, and pass/fail outcomes after completion, so you can make data-driven model selection decisions.

Preserve evaluation history for governance
:   Export results to MLflow for experiment tracking or to an OCI registry for artifact traceability, so performance data is retained for long-term comparison, auditing, and compliance.

## How evaluation job tracking and export works {#_how_evaluation_job_tracking_and_export_works .section}

EvalHub provides a REST API, CLI, and Python SDK for monitoring evaluation jobs, retrieving results, and integrating with external tracking and storage systems.

-   Track individual job status or list all jobs filtered by state, name, tag, or owner to monitor execution across your evaluation workload.
-   Retrieve per-benchmark scores, metrics, and pass/fail outcomes for completed jobs to compare model performance.
-   Configure MLflow experiment tracking to automatically log benchmark metrics as MLflow runs, enabling cross-experiment comparison in the MLflow UI.
-   Export evaluation artifacts to an OCI-compatible registry for long-term storage and traceability alongside your container images.
