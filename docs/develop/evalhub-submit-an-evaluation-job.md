---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Submit an evaluation job in EvalHub {#evalhub-submit-an-evaluation-job}

Submit an evaluation job in EvalHub by specifying a model endpoint and one or more benchmarks. EvalHub runs the benchmarks against the model and returns a job ID that you can use to track results.

## Prerequisites

-   You have a running EvalHub instance.
-   You have a model endpoint accessible from within the cluster.
-   You know which providers and benchmarks are available. See [List providers and benchmarks](evalhub-list-providers-and-benchmarks.md).
-   Optional: If you want to use Kueue scheduling, a cluster administrator has configured Kueue for the tenant namespace. See[evalhub-kueue-integration-overview.md](evalhub-kueue-integration-overview.md) .

## Procedure

1.  Submit a job by specifying the model endpoint and one or more benchmarks:

    -   To use the REST API, run:

        ```
        $ curl -X POST $EVALHUB_URL/api/v1/evaluations/jobs \
          -H "Authorization: Bearer $TOKEN" \
          -H "Content-Type: application/json" \
          -H "X-Tenant: <namespace>" \
          -d '{
            "name": "my-eval",
            "model": {
              "url": "http://my-model.my-namespace.svc.cluster.local:8080/v1",
              "name": "my-model"
            },
            "benchmarks": [
              {
                "provider_id": "lm_evaluation_harness",
                "benchmark_id": "mmlu"
              },
              {
                "provider_id": "lm_evaluation_harness",
                "benchmark_id": "hellaswag"
              }
            ]
          }'
        ```

        !!! note
            Most providers expect the model URL to point to an OpenAI-compatible inference endpoint. The required URL format might vary depending on the provider. Check the provider documentation for specific requirements.

        The server returns a `202 Accepted` response with the job resource, including a job ID for tracking.

    -   To use the Python SDK, enter the following command. Ensure that you set the `provider_id` to one of these options: `lm_evaluation_harness`, `inspect_ai`, or `light_eval`

        ```python
        from evalhub.client import SyncEvalHubClient
        from evalhub.models import JobSubmissionRequest, ModelConfig, BenchmarkConfig
        
        client = SyncEvalHubClient(
            base_url="https://evalhub.example.com",
            tenant="my-namespace"
        )
        
        job = client.jobs.create(JobSubmissionRequest(
            name="my-eval",
            model=ModelConfig(
                url="http://my-model.my-namespace.svc.cluster.local:8080/v1",
                name="my-model"
            ),
            benchmarks=[
                BenchmarkConfig(provider_id="lm_evaluation_harness", benchmark_id="mmlu"),
                BenchmarkConfig(provider_id="lm_evaluation_harness", benchmark_id="hellaswag"),
            ]
        ))
        
        print(f"Job ID: {job.resource.id}")
        ```

        !!! note
            **Inspect AI** is a compliance and audit evaluation framework, with benchmark capabilities such as cybersecurity vulnerability and red-teaming resilience.

            **LightEval** is a reasoning evaluation framework and provides a number of benchmark capabilities, including multilingual evaluation, advanced mathematical reasoning, and instruction-following assessments.

    -   To use the CLI, run the following command:

        ```terminal
        $ evalhub eval run \
            --name my-eval \
            --model-url http://my-model.my-namespace.svc.cluster.local:8080/v1 \
            --model-name my-model \
            --provider lm_evaluation_harness \
            -b mmlu -b hellaswag
        ```

    -   To use a YAML config file, run:

        ```terminal
        $ evalhub eval run --config evaljob.yaml
        ```

2.  Optional: To route the job through a Kueue queue, add the `queue` parameter when submitting:

    -   To submit with a Kueue queue using the `curl` utility:

        ```
        $ curl -X POST $EVALHUB_URL/api/v1/evaluations/jobs \
          -H "Authorization: Bearer $TOKEN" \
          -H "Content-Type: application/json" \
          -H "X-Tenant: `<namespace>`" \
          -d '{
            "model": {
              "url": "http://my-model.my-namespace.svc.cluster.local:8080/v1",
              "name": "my-model"
            },
            "benchmarks": [
              {
                "provider_id": "lm_evaluation_harness",
                "benchmark_id": "mmlu"
              }
            ],
            "queue": {
              "kind": "kueue",
              "name": "<queue_name>"
            }
          }'
        ```

        Replace `<queue_name>` with the name of the Kueue LocalQueue in your tenant namespace.

    -   To submit with a Kueue queue using the Python SDK:

        ```python
        from evalhub.client import SyncEvalHubClient
        from evalhub.models import JobSubmissionRequest, ModelConfig, BenchmarkConfig, QueueConfig
        
        client = SyncEvalHubClient(
            base_url="https://evalhub.example.com",
            tenant="my-namespace"
        )
        
        job = client.jobs.create(JobSubmissionRequest(
            model=ModelConfig(
                url="http://my-model.my-namespace.svc.cluster.local:8080/v1",
                name="my-model"
            ),
            benchmarks=[
                BenchmarkConfig(provider_id="lm_evaluation_harness", benchmark_id="mmlu"),
            ],
            queue=QueueConfig(kind="kueue", name="<queue_name>")
        ))
        
        print(f"Job ID: {job.resource.id}")
        ```

    -   To submit with a Kueue queue using the CLI:

        ```
        $ evalhub eval run \
            --name my-eval \
            --model-url http://my-model.my-namespace.svc.cluster.local:8080/v1 \
            --model-name my-model \
            --queue kueue:`<queue_name>` \
            --provider lm_evaluation_harness \
            -b mmlu
        ```

        The `queue` parameter is optional. When omitted, the job runs with the default Kubernetes scheduler.

        For details on how Kueue scheduling affects job status and behavior, see [../administer/kueue-workflow.md](../administer/kueue-workflow.md).


## Verification

-   Confirm the job is registered and check its status:

    ```
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/jobs/<job_id> | jq .status.state
    ```

    The job status transitions from `pending` to `running` to `completed`.

    Alternatively, use the CLI:

    ```terminal
    $ evalhub eval status <job_id>
    ```

    Alternatively, use the Python SDK:

    ```python
    job = client.jobs.get(job_id)
    print(job.state)
    ```
