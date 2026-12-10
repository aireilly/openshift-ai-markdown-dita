---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# AI Pipelines REST API and SDK {#pipelines-sdk-overview}

The AI Pipelines service provides a REST API for managing pipelines, pipeline versions, experiments, and runs. Use the Kubeflow Pipelines SDK, a Python client library, to interact with it.

## REST API overview {#_rest_api_overview .section}

The AI Pipelines REST API is based on the Kubeflow pipelines API and provides endpoints for the following operations:

-   Managing pipelines and pipeline versions
-   Creating and managing experiments
-   Executing and monitoring pipeline runs
-   Managing artifacts and task executions

The API is exposed through the pipeline server route protected by the OpenShift AI Gateway API authentication layer. You must provide a valid access token when making API requests.

## Kubeflow pipelines SDK {#_kubeflow_pipelines_sdk .section}

The Kubeflow pipelines SDK provides a Python client library that simplifies interaction with the AI Pipelines REST API. The SDK handles request formatting, authentication, and response parsing, allowing you to focus on pipeline orchestration logic.

The SDK is based on Kubeflow Pipelines 2.0 and requires Python 3.11 or later. Before using the SDK, you must install it and authenticate the client with your pipeline server.

## Additional resources

-   [Installing the Kubeflow Pipelines SDK](installing-kfp-sdk.md)
-   [Authenticating the Kubeflow Pipelines SDK with a pipeline server](authenticating-kfp-sdk-with-pipeline-server.md)
-   [Kubeflow Pipelines Documentation](https://www.kubeflow.org/docs/components/pipelines/)
-   [Kubeflow Pipelines SDK API Reference](https://kubeflow-pipelines.readthedocs.io/en/stable/)
