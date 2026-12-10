---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Work with runs by using the SDK {#working-with-runs-sdk}

Use the Kubeflow Pipelines SDK to create, monitor, list, and manage pipeline runs programmatically. Runs represent individual executions of pipelines.

**Prerequisites**

-   You have installed the Kubeflow Pipelines SDK. For more information, see [Installing the Kubeflow Pipelines SDK](installing-kfp-sdk.md).
-   You have authenticated the SDK client with your pipeline server.

## Creating and submitting runs {#_creating_and_submitting_runs .section}

Submit pipeline runs with parameters, either from uploaded pipelines or directly from pipeline package files.

-   To submit a run with parameters, use the `run_pipeline` method:

    ```python
    run = client.run_pipeline(
        experiment_id=experiment.experiment_id,
        job_name="my-pipeline-run",
        pipeline_id=pipeline_id,
        params={
            'learning_rate': 0.01
            'epochs': 50
        }
    )
    ```

    where:

    `experiment_id`
    :   Specifies the unique identifier of the experiment to associate with this run.

    `job_name`
    :   Specifies the name for the pipeline run.

    `pipeline_id`
    :   Specifies the unique identifier of the pipeline to execute.

    `params`
    :   Specifies a dictionary of parameter names and values to pass to the pipeline.

-   To submit a run with a specific pipeline version:

    ```python
    run = client.run_pipeline(
        experiment_id=experiment.experiment_id,
        job_name="my-pipeline-run-v2",
        pipeline_id=pipeline_id,
        version_id=version_id,
        params={'param1': 'value1'}
    )
    ```

    where:

    `version_id`
    :   Specifies the unique identifier of the pipeline version to execute.

-   To submit a run directly from a pipeline package file, use the `create_run_from_pipeline_package` method:

    ```python
    run = client.create_run_from_pipeline_package(
        pipeline_file=<_path/to/pipeline.yaml_>,
        arguments={'param1': 'value1'},
        run_name='direct-run',
        experiment_name='my-experiment'
    )
    ```

    where:

    `pipeline_file`
    :   Specifies the local file path to the pipeline package in YAML format.

    `arguments`
    :   Specifies a dictionary of parameter names and values to pass to the pipeline.

    `run_name`
    :   Specifies the name for the pipeline run.

    `experiment_name`
    :   Specifies the name of the experiment to associate with this run.


## Monitoring runs {#_monitoring_runs .section}

Track the progress and status of pipeline runs, including waiting for completion.

-   Use the `get_run` method to get run details:

    ```python
    run_detail = client.get_run(run.run_id)
    print(f"Run status: {run_detail.state}")
    ```

    where:

    `run_id`
    :   Specifies the unique identifier of the run to retrieve.

-   To wait for a run to complete, use the `wait_for_run_completion` method:

    ```python
    client.wait_for_run_completion(run.run_id, timeout=3600) # 1 hour timeout
    ```

-   To get the current run status:

    ```python
    run_detail = client.get_run(run.run_id)
    status = run_detail.state
    print(f"Current status: {status}")
    ```


## Listing runs {#_listing_runs .section}

Retrieve a list of runs with support for filtering, sorting, and pagination.

-   To list all runs, use the `list_runs` method:

    ```python
    runs = client.list_runs()
    ```

-   To list runs for a specific experiment:

    ```python
    runs = client.list_runs(experiment_id=experiment.experiment_id)
    ```

    where:

    `experiment_id`
    :   Specifies the unique identifier of the experiment whose runs you want to list.

-   To list runs with filtering, sorting, and pagination:

    ```python
    import json
    run_filter = json.dumps({
        "predicates": [{
            "operation": "EQUALS",
            "key": "state",
            "stringValue": "RUNNING",
        }]
    })
    runs = client.list_runs(
        filter=run_filter,
        sort_by='created_at desc',
        page_size=50
    )
    
    for run in runs.runs:
        print(f"Run: {run.display_name} - Status: {run.state}")
    ```

    where:

    `filter`
    :   Specifies a JSON-serialized filter to narrow results. The filter uses predicates with operation types such as `EQUALS`.

    `sort_by`
    :   Specifies the field and order for sorting results. Use `created_at desc` for newest first.

    `page_size`
    :   Specifies the maximum number of runs to return per page.


## Managing run lifecycle {#_managing_run_lifecycle .section}

Control the lifecycle of runs by terminating, deleting, archiving, or unarchiving them.

-   To cancel a running pipeline, use the `terminate_run` method:

    ```python
    client.terminate_run(run.run_id)
    ```

    where:

    `run_id`
    :   Specifies the unique identifier of the run to terminate.

-   To delete a run, use the `delete_run` method:

    ```python
    client.delete_run(run.run_id)
    ```

    where:

    `run_id`
    :   Specifies the unique identifier of the run to delete.

-   To archive a run, use the `archive_run` method:

    ```python
    client.archive_run(run.run_id)
    ```

    where:

    `run_id`
    :   Specifies the unique identifier of the run to archive.


## Additional resources

-   [Overview of pipeline runs](overview-of-pipeline-runs.md)
-   [Working with experiments by using the SDK](working-with-experiments-sdk.md)
-   [Kubeflow Pipelines SDK API Reference](https://kubeflow-pipelines.readthedocs.io/en/stable/source/client.html#kfp.Client.run_pipeline)
