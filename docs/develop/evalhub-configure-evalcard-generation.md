---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure evaluation card generation {#evalhub-configure-evalcard-generation}

Enable evaluation card generation for an evaluation job so you can get a comprehensive record of the evaluation for compliance, auditing, and reproducibility. EvalHub generates the evaluation card as a post-processing step after it commits the evaluation results.

## Prerequisites

-   You have a running EvalHub instance. For details, see [Deploy EvalHub with the TrustyAI Operator](evalhub-deploy-with-the-trustyai-operator.md).
-   You have a running MLflow instance accessible from the EvalHub deployment, or access to an OCI-compatible container registry.

## About this task

You can enable evaluation card generation one of the following ways: 1. By specifying an MLflow experiment 2. By setting an OCI export configuration in the job request

If neither an MLflow experiment nor an OCI export is configured, EvalHub does not generate an evaluation card.

## Procedure

1.  To generate an evaluation card by configuring an MLflow experiment, include an `experiment` block in the job submission:

    -   To use the REST API, run:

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

        For the full job submission request, see [Submit an evaluation job](evalhub-submit-an-evaluation-job.md).

    -   To use the CLI, include the `experiment` field in your YAML config file:

        ```yaml
        experiment:
          name: my-model-v2-eval
        ```

        ```terminal
        $ evalhub eval run --config eval-with-mlflow.yaml
        ```

    -   To use the Python SDK, pass an `ExperimentConfig` to the `JobSubmissionRequest`:

        ```python
        from evalhub.models import ExperimentConfig
        
        experiment = ExperimentConfig(name="my-model-v2-eval")
        ```

2.  To generate an evaluation card by configuring an OCI export, include an `exports` block in the job submission:

    ```json
    "benchmarks": [
      {
        "provider_id": "lm_evaluation_harness",
        "benchmark_id": "mmlu"
      }
    ],
    "exports": {
      "oci": {
        "coordinates": {
          "oci_host": "quay.io",
          "oci_repository": "my-org/eval-results"
        },
        "k8s": {
          "connection": "oci-registry-credentials"
        }
      }
    }
    ```

    For details on OCI export configuration, see [Export evaluation results to an OCI registry](evalhub-export-evaluation-results-to-oci-registry.md).


## Verification

1.  After the job completes, verify that EvalHub generated the evaluation card:

    ```terminal
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/jobs/<job_id> | jq .results.evalcard
    ```

    The response includes the evaluation card metadata and the artifact path.

    !!! note
        Evaluation card generation is a post-processing step that runs after EvalHub commits evaluation results to MLflow. If card generation fails, the evaluation results are still available. EvalHub logs card generation errors but does not fail the evaluation job.
