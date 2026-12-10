---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Retrieve and interpret evaluation cards {#evalhub-retrieve-evalcards}

After an evaluation completes, retrieve the evaluation card to review results, share findings with stakeholders, or pass the card into audit tools, CI pipelines, or dashboards.

## Prerequisites

-   You have a completed evaluation job with an evaluation card generated. For details, see [Configure evaluation card generation](evalhub-configure-evalcard-generation.md).
-   You have access to the MLflow instance configured for EvalHub.

## About this task

Depending on the job request configuration, EvalHub stores evaluation cards as MLflow run artifacts, OCI artifacts, or both. You can access them through the MLflow UI, an OCI registry, or programmatically.

## Procedure

1.  Identify the MLflow run ID for your evaluation job:

    ```terminal
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/jobs/<job_id> | jq .results.mlflow_run_id
    ```

2.  Retrieve the evaluation card by using one of the following methods:

    -   To use the MLflow UI, navigate to the experiment run and open the **Artifacts** tab. EvalHub stores the evaluation card as `evalcard.json` in the run’s artifact root.
    -   To use the MLflow Python client, run:

        ```python
        import json
        import mlflow
        
        local_path = mlflow.artifacts.download_artifacts(
            run_id="<mlflow_run_id>",
            artifact_path="evalcard.json"
        )
        
        with open(local_path) as f:
            evalcard = json.load(f)
        
        print(f"Model: {evalcard['evaluation_context']['model']['name']}")
        print(f"Schema version: {evalcard['schema_version']}")
        ```

    -   To use the CLI, run:

        ```terminal
        $ evalhub eval evalcard <job_id> --format json
        ```

        The `--format` flag supports `json` and `table`.


## Verification

1.  Review the download evaluation card contents.
2.  Confirm that the downloaded card validates against the evaluation card schema by checking the `schema_version` field and verifying that all required sections are present:

    ```python
    required_sections = ["metadata", "evaluation_context", "results"]
    for section in required_sections:
        assert section in evalcard, f"Missing section: {section}"
    print("Evaluation card structure is valid.")
    ```


## Additional resources

-   [Evaluation card schema reference](evalhub-evalcard-schema-reference.md)
