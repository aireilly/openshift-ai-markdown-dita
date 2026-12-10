---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure MLflow experiment tracking for evaluation jobs {#evalhub-configure-mlflow-experiment-tracking}

When MLflow is configured for EvalHub, you can associate evaluation jobs with designated MLflow experiments. EvalHub automatically logs benchmark metrics as MLflow runs within the experiment.

## Prerequisites

-   You have a running MLflow instance accessible from the EvalHub deployment.
-   You have configured the MLflow tracking URI in the EvalHub configuration. See [evalhub-configuration-reference.md\#](evalhub-configuration-reference.md) for details.

## Procedure

-   When you submit an evaluation job by using REST API, include an `experiment` block in the job submission body:

    Example experiment configuration in a job submission:

    ```json
    "benchmarks": [
      {
        "provider_id": "lm_evaluation_harness",
        "benchmark_id": "mmlu"
      }
    ],
    "experiment": {
      "name": "my-model-v2-eval"
    }
    ```

    For the full job submission request, see [evalhub-submit-an-evaluation-job.md\#](evalhub-submit-an-evaluation-job.md).

-   When using the CLI, include the `experiment` field in your YAML config file:

    Example experiment fragment in a YAML config file:

    ```yaml
    experiment:
      name: my-model-v2-eval
    ```

    ```terminal
    $ evalhub eval run --config eval-with-mlflow.yaml
    ```

    For the full YAML config file structure, see [evalhub-submit-an-evaluation-job.md\#](evalhub-submit-an-evaluation-job.md).

-   When using the Python SDK, pass an `ExperimentConfig` to the `JobSubmissionRequest`:

    ```python
    from evalhub.models import ExperimentConfig
    
    experiment=ExperimentConfig(name="my-model-v2-eval")
    ```

    For the full `JobSubmissionRequest`, see [evalhub-submit-an-evaluation-job.md\#](evalhub-submit-an-evaluation-job.md).


## Verification

-   When the job completes, the `results` section includes an `mlflow_experiment_url` linking to the experiment in the MLflow UI:

    ```terminal
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/jobs/<job_id> | jq .results.mlflow_experiment_url
    ```

    Example output:

    ```terminal
    "https://mlflow.example.com/#/experiments/42"
    ```

    Alternatively, use the CLI. The `evalhub eval results` command automatically displays the MLflow experiment URL when available:

    ```terminal
    $ evalhub eval results <job_id>
    ```

    Alternatively, use the Python SDK:

    ```python
    job = client.jobs.get(job_id)
    print(job.results.mlflow_experiment_url)
    ```
