---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Work with pipeline versions by using the Kubeflow Pipelines SDK {#working-with-pipeline-versions-sdk}

Use the Kubeflow Pipelines SDK to create, list, and retrieve pipeline versions programatically. Pipeline versions allow you to maintain multiple versions of the same pipeline, enabling version control and tracking of pipeline changes over time.

**Prerequisites**

-   You have installed the Kubeflow Pipelines SDK. For more information, see [Installing the Kubeflow Pipelines SDK](installing-kfp-sdk.md).
-   You have authenticated the SDK client with your pipeline server. For more information, see [Authenticating the Kubeflow Pipelines SDK with a pipeline server](authenticating-kfp-sdk-with-pipeline-server.md).

## Creating pipeline versions {#_creating_pipeline_versions .section}

Create new versions of existing pipelines by uploading updated pipeline definitions from local files.

-   Use the `upload_pipeline_version` method:

    ```python
    version = client.upload_pipeline_version(
        pipeline_package_path=<_path/to/updated-pipeline.yaml_>,
        pipeline_version_name="v2.0",
        pipeline_id="pipeline_id"
    )
    ```

    where:

    `pipeline_package_path`
    :   Specifies the local file path to the updated pipeline definition file in YAML format. Replace `<path/to/updated-pipeline.yaml>` with the updated pipeline definition file.

    `pipeline_version_name`
    :   Specifies the name for the pipeline version.

    `pipeline_id`
    :   Specifies the unique identifier of the parent pipeline.

-   To upload a pipeline version from a URL, download the file locally, then use the `upload_pipeline_version` method:

    ```python
    import urllib.request
    urllib.request.urlretrieve('https://github.com/example/pipeline-v2.yaml', 'pipeline-v2.yaml')
    version = client.upload_pipeline_version(
        pipeline_package_path='pipeline-v2.yaml',
        pipeline_version_name='v2.1',
        pipeline_id=pipeline_id
    )
    ```


## Listing pipeline versions {#_listing_pipeline_versions .section}

To retrieve all versions associated with a specific pipeline, use the `list_pipeline_versions` method:

```python
versions = client.list_pipeline_versions(<_pipeline_id_>)

for version in versions.pipeline_versions:
    print(f"Version: {version.display_name} (ID: {version.pipeline_version_id})")
```

where:

`pipeline_id`
:   Specifies the unique identifier of the pipeline whose versions you want to list. Replace it with your actual pipeline ID.

## Getting pipeline version details {#_getting_pipeline_version_details .section}

To retrieve detailed information about a specific pipeline version, use the `get_pipeline_version` method:

!!! note
    Replace &lt;pipeline\_id&gt; and &lt;\_pipeline\_version\_id&gt; with your actual pipeline and version IDs.

```python
version = client.get_pipeline_version(
    pipeline_id=<_pipeline_id_>,
    pipeline_version_id=<_pipeline_version_id_>
)
```

where:

`pipeline_id`
:   Specifies the unique identifier of the parent pipeline.

`pipeline_version_id`
:   Specifies the unique identifier of the pipeline version to retrieve.

## Additional resources

-   [Overview of pipeline versions](managing-pipelines-and-versions.md)
-   [Working with pipelines by using the SDK](working-with-pipelines-sdk.md)
-   [Kubeflow Pipelines SDK API Reference](https://kubeflow-pipelines.readthedocs.io/en/stable/source/client.html#kfp.Client.upload_pipeline_version)
