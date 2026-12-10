---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Access the inference endpoint for a deployed model {#accessing-inference-endpoint-for-model}

To make inference requests to your deployed model, you must know how to access the inference endpoint that is available.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have deployed a model by using the model serving platform.
-   If you enabled token authentication for your deployed model, you have the associated token value.

## About this task

For a list of paths to use with the supported runtimes and example commands, see [Inference endpoints](inference-endpoints.md).

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Deployments**.

    The inference endpoint for the model is shown in the **Inference endpoints** field.

2.  Depending on what action you want to perform with the model \(and if the model supports that action\), copy the inference endpoint and then add a path to the end of the URL.

3.  Use the endpoint to make API requests to your deployed model.


## Additional resources

-   [Caikit API documentation](https://caikit.readthedocs.io/en/latest/autoapi/caikit/index.html)
-   [OpenVINO KServe-compatible REST API documentation](https://docs.openvino.ai/2023.3/ovms_docs_rest_api_kfs.html)
-   [OpenAI API documentation](https://platform.openai.com/docs/api-reference/introduction)
