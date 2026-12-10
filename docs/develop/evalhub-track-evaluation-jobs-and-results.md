---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Track evaluation jobs and results {#evalhub-track-evaluation-jobs-and-results}

Track the status and results of EvalHub evaluation jobs by querying the job resource through the REST API, Python SDK, or CLI. Job status updates reflect the lifecycle of the evaluation workload, from pending to running to completed.

## Prerequisites

-   You have submitted an evaluation job. See [Submit an evaluation job](evalhub-submit-an-evaluation-job.md).
-   You have the job ID returned from the job submission.

## Procedure

1.  Query the job status:

    -   To use the REST API, run:

        ```terminal
        $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
            $EVALHUB_URL/api/v1/evaluations/jobs/<job_id> | jq .status
        ```

    -   To use the Python SDK:

        ```python
        from evalhub.client import SyncEvalHubClient
        
        client = SyncEvalHubClient(
            base_url="https://evalhub.example.com",
            tenant="my-namespace"
        )
        
        job = client.jobs.get("<job_id>")
        print(f"State: {job.status.state}")
        print(f"Message: {job.status.message}")
        ```

    -   To use the CLI:

        ```terminal
        $ evalhub eval status <job_id>
        ```


    {.choices}

    The response includes the job's current state and optional status message. Common states include:

    -   `pending`: The job is registered but not yet running. If a Kueue queue was specified, the job waits for Kueue to admit the workload.
    -   `running`: The evaluation pod is executing benchmarks.
    -   `completed`: The evaluation has finished successfully and results are available.
    -   `failed`: The evaluation encountered an error. Check the `status.message` and `status.message_code` fields for details.
2.  When the job reaches `completed` state, retrieve the results:

    -   To use the REST API:

        ```terminal
        $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
            $EVALHUB_URL/api/v1/evaluations/jobs/<job_id> | jq .results
        ```

    -   To use the Python SDK:

        ```python
        results = job.results
        for benchmark_result in results:
            print(f"Benchmark: {benchmark_result.benchmark_id}")
            print(f"Score: {benchmark_result.score}")
            print(f"Metrics: {benchmark_result.metrics}")
        ```

    -   To use the CLI:

        ```terminal
        $ evalhub eval results <job_id>
        ```


    {.choices}

## Verification

The job resource contains detailed status information and, when completed, benchmark results with scores and metrics for each benchmark executed in the job.

## Additional resources

-   [Submit an evaluation job](evalhub-submit-an-evaluation-job.md)
