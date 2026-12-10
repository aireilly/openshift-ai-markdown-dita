---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Workflow examples for the Kubeflow Pipelines SDK {#pipelines-sdk-examples}

Use these complete workflow examples to understand how to combine Kubeflow Pipelines SDK operations into end-to-end pipeline automation workflows.

These workflow examples require the Kubeflow Pipelines SDK to be installed and authenticated with the pipeline server. For more information about how to install the Kubeflow Pipelines SDK, see [Install the Kubeflow Pipelines SDK](installing-kfp-sdk.md).

## End-to-end workflow example {#_end_to_end_workflow_example .section}

The following example demonstrates a complete end-to-end workflow: creating an experiment, uploading a pipeline, submitting a run, and monitoring its execution.

!!! note
    In the Red Hat OpenShift AI dashboard interface, experiments appear as **Run groups** in the **Runs** table. However, the REST API and SDK client use the term "experiment."

Set the `PIPELINE_HOST` environment variable to your pipeline server URL:

```terminal
export PIPELINE_HOST=<your_pipeline_server_url>
```

where:

`<your_pipeline_server_url>`
:   Specifies the URL of your AI pipelines server, for example, [`https://ds-pipeline-dspa.apps.example.com`](https://ds-pipeline-dspa.apps.example.com).

```python
#!/usr/bin/env python3
"""
Complete example of using AI Pipelines REST API
"""

import kfp
from kfp import Client
import time
import logging
import os

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

def main():
    # Initialize client
    pipeline_host = os.getenv('PIPELINE_HOST')
    if not pipeline_host:
        raise ValueError("PIPELINE_HOST environment variable not set")
    client = Client(host=pipeline_host)

    try:
        # 1. Create or get experiment
        experiment_name = 'rest-api-example'
        try:
            experiment = client.get_experiment(experiment_name=experiment_name)
            logger.info(f"Using existing experiment: {experiment.experiment_id}")
        except:
            experiment = client.create_experiment(
                name=experiment_name,
                description='Example experiment using REST API'
            )
            logger.info(f"Created new experiment: {experiment.experiment_id}")

        # 2. Upload pipeline
        # Replace '<path_to_pipeline_yaml>' with your compiled pipeline file path
        pipeline = client.upload_pipeline(
            pipeline_package_path='<path_to_pipeline_yaml>',
            pipeline_name='example-pipeline',
            description='Example pipeline for REST API demo'
        )
        logger.info(f"Uploaded pipeline: {pipeline.pipeline_id}")

        # 3. Submit run
        run = client.run_pipeline(
            experiment_id=experiment.experiment_id,
            job_name=f'example-run-{int(time.time())}',
            pipeline_id=pipeline.pipeline_id,
            params={
                'input_data': 'gs://your-bucket/data.csv',
                'model_name': 'example-model',
                'epochs': 10
            }
        )
        logger.info(f"Submitted run: {run.run_id}")

        # 4. Monitor run
        logger.info("Monitoring run progress...")
        client.wait_for_run_completion(run.run_id, timeout=3600)

        # 5. Get final results
        run_detail = client.get_run(run.run_id)
        final_status = run_detail.state
        logger.info(f"Run completed with status: {final_status}")

        if final_status.lower() == 'succeeded':
            logger.info("Pipeline executed successfully!")
        else:
            logger.error(f"Pipeline failed with status: {final_status}")

    except Exception as e:
        logger.error(f"Error in pipeline execution: {str(e)}")
        raise

if __name__ == '__main__':
    main()
```

This example demonstrates the following actions:

-   Initializing the SDK client
-   Creating or retrieving an experiment
-   Uploading a pipeline from a local YAML file
-   Submitting a pipeline run with parameters
-   Monitoring run completion
-   Retrieving final run status

## Example: Pagination for large result sets {#_example_pagination_for_large_result_sets .section}

Implement pagination for efficient retrieval of large datasets by iterating through pages by using page tokens.

The following example demonstrates pagination for retrieving all pipelines:

```python
def get_all_pipelines(client):
    """Efficiently retrieve all pipelines using pagination."""
    all_pipelines = []
    page_token = None

    while True:
        response = client.list_pipelines(
            page_size=100,
            page_token=page_token
        )

        all_pipelines.extend(response.pipelines)

        if not response.next_page_token:
            break

        page_token = response.next_page_token

    return all_pipelines
```

where:

`page_size`
:   Specifies the number of items to retrieve per page. Use a reasonable page size such as 100.

`page_token`
:   Specifies the token for retrieving the next page of results.

## Additional resources

-   [Kubeflow Pipelines SDK Documentation](https://kubeflow-pipelines.readthedocs.io/)
-   [Kubeflow Pipelines API Reference](https://www.kubeflow.org/docs/components/pipelines/reference/api/kubeflow-pipeline-api-spec/)
