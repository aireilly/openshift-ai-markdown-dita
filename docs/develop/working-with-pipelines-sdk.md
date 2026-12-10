---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Work with pipelines by using the Kubeflow Pipelines SDK {#working-with-pipelines-sdk}

Use the Kubeflow Pipelines SDK to upload, list, retrieve, and delete pipelines using the REST API client. Pipelines are the core building blocks that define the workflow of your machine learning tasks.

**Prerequisites**

-   You have installed the Kubeflow Pipelines SDK. For more information, see [Installing the Kubeflow Pipelines SDK](installing-kfp-sdk.md).
-   You have authenticated the SDK client with your pipeline server. For more information, see [Authenticating the Kubeflow Pipelines SDK with a pipeline server](authenticating-kfp-sdk-with-pipeline-server.md).

## Uploading a pipeline {#_uploading_a_pipeline .section}

Upload pipelines from local files to make them available for execution.

-   Use the `upload_pipeline` method:

    ```python
    pipeline = client.upload_pipeline(
        pipeline_package_path=<_path/to/pipeline.yaml_>,
        pipeline_name='my-pipeline',
        description='My sample pipeline'
    )
    ```

    where:

    `pipeline_package_path`
    :   Specifies the local file path to the pipeline definition file in YAML format. Replace &lt;path/to/pipeline.yaml&gt; with the local file path.

    `pipeline_name`
    :   Specifies the name for the pipeline. This name must be unique.

    `description`
    :   Specifies an optional description of the pipeline’s purpose.


## Listing pipelines {#_listing_pipelines .section}

-   To retrieve a list of all pipelines with support for pagination and filtering, use the `list_pipelines` method:

    ```python
    # List all pipelines
    pipelines = client.list_pipelines()
    print(f"Found {pipelines.total_size} pipelines")
    
    for pipeline in pipelines.pipelines:
        print(f"Pipeline: {pipeline.display_name} (ID: {pipeline.pipeline_id})")
    ```

-   To list pipelines with pagination:

    ```python
    pipelines = client.list_pipelines(page_size=10, page_token=None)
    ```

    where:

    `page_size`
    :   Specifies the maximum number of pipelines to return per page.

    `page_token`
    :   Specifies the token for retrieving the next page of results. Use `None` for the first page.

-   To list pipelines with filtering:

    ```python
    import json
    pipeline_filter = json.dumps({
        "predicates": [{
            "operation": "EQUALS",
            "key": "display_name",
            "stringValue": "my-pipeline",
        }]
    })
    pipelines = client.list_pipelines(filter=pipeline_filter)
    ```

    where:

    `filter`
    :   Specifies a JSON-serialized filter to narrow results. The filter uses predicates with operation types such as `EQUALS`.


## Getting pipeline details {#_getting_pipeline_details .section}

Retrieve detailed information about a specific pipeline by ID or name.

-   To get a pipeline by ID, use the `get_pipeline` method:

    ```python
    pipeline_id = <_pipeline_id_>
    pipeline = client.get_pipeline(<_pipeline_id_>)
    ```

    where:

    `pipeline_id`
    :   Specifies the unique identifier of the pipeline to retrieve. Replace &lt;pipeline\_id&gt; with your actual value, for example, "a1b2c3d4-e5f6-7890-abcd-ef1234567890".

-   To get a pipeline by name:

    ```python
    pipeline_id = client.get_pipeline_id("my-pipeline")
    if pipeline_id:
        pipeline = client.get_pipeline(pipeline_id)
    ```


The `get_pipeline_id` method returns the ID for a pipeline with the specified name, which you can then use to retrieve the full pipeline details.

## Deleting a pipeline {#_deleting_a_pipeline .section}

-   To remove pipelines from the system by ID, use the `delete_pipeline` method:

    ```python
    client.delete_pipeline (<_pipeline_id_>)
    ```

    where:

    `pipeline_id`
    :   Specifies the unique identifier of the pipeline to delete. Replace `<pipeline_id>` with your actual value, for example, "a1b2c3d4-e5f6-7890-abcd-ef1234567890".

-   To delete a pipeline by name, first retrieve the pipeline ID:

    ```python
    pipeline_id = client.get_pipeline_id('my-pipeline')
    if pipeline_id:
        client.delete_pipeline(pipeline_id)
    ```


## Additional resources

-   [Working with pipeline versions by using the SDK](working-with-pipeline-versions-sdk.md)
-   [Kubeflow Pipelines SDK API Reference](https://kubeflow-pipelines.readthedocs.io/en/stable/source/client.html#kfp.Client.upload_pipeline)
