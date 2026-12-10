---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy an AutoML model for inference {#deploying-automl-model}

Register a selected AutoML model and deploy it with the AutoGluon serving runtime to obtain an endpoint for prediction requests.

## Prerequisites

-   You have selected a model from a completed AutoML run.
-   You can register models in an available model registry.
-   Your target project is configured for model serving and offers the AutoGluon serving runtime supplied with the release.
-   A connection in the deployment project can read the selected model’s saved artifacts.
-   You have access to the pipeline artifact bucket and a client such as `curl` to send a test request.

## Procedure

1.  In the AutoML leaderboard, select **Register model** from the chosen model’s actions menu.

2.  Select the **Model registry**, enter the **Model name**, review the **Model artifact location**, and complete registration.

3.  Follow [Deploy a model version from a model registry](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_model_registries/working-with-model-registries_model-registry#deploying-a-model-version-from-a-model-registry_model-registry), using these settings before you submit the deployment:

    -   Model location: the selected model’s saved `predictor` directory. Verify that the deployment connection can read this directory.
    -   Model framework: **autogluon - 1**.
    -   Serving runtime: **AutoGluon ServingRuntime for KServe**.
4.  Wait for the deployment to become ready, then copy its inference endpoint and, if authentication is enabled, obtain its token. See [Access the inference endpoint for a deployed model](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/deploying_models/making_inference_requests_to_deployed_models#accessing-inference-endpoint-for-model_rhoai-user).

5.  On the project’s **Artifacts** page, locate the training run’s `models_artifact` output and copy its URI. See [View pipeline artifacts](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_ai_pipelines/managing-pipeline-experiments_ai-pipelines#viewing-pipeline-artifacts_ai-pipelines).

6.  Use an object-storage client to open that URI in the pipeline output bucket and download the selected model’s `model.json` file.

    The file is in the model’s directory alongside its `predictor` directory: `<models_artifact>/<model_name>/model.json`.

7.  Prepare a JSON request in `request.json` that matches the model’s `inference.input_data_schema`. Use `inference.sample_payload` as a starting point, replacing sample placeholders with actual input values.

    -   For tabular predictions, supply the model’s feature names and compatible types in `instances`.
    -   For time series predictions, supply timestamped historical observations in `instances`, including the target values and required series identifiers. If the model uses known covariates, also supply `known_covariates` for every step of the forecast horizon.

        Use the REST v1 prediction path for the request shown here. The time series runtime uses REST v1 JSON.

8.  Set the endpoint, deployment name, and token variables in your client environment. If the endpoint does not require token authentication, omit the authorization header. Send the request:

    ```terminal
    $ curl --fail-with-body --request POST \
        "${INFERENCE_URL}/v1/models/${MODEL_NAME}:predict" \
        --header "Authorization: Bearer ${INFERENCE_TOKEN}" \
        --header "Content-Type: application/json" \
        --data-binary @request.json
    ```

    where:

    `INFERENCE_URL`
    :   Specifies the copied endpoint base URL without a trailing slash.

    `MODEL_NAME`
    :   Specifies the model deployment name.

    `INFERENCE_TOKEN`
    :   Specifies the endpoint’s authentication token.


## Verification

-   The model deployment is ready.
-   The test request succeeds and returns a `predictions` result. For tabular models, check the predictions against the submitted rows. For time series models, check the series identifiers, forecast timestamps, and forecast values.

## Troubleshooting {.section .tasktroubleshooting}

-   For an authorization error, check the endpoint’s authentication configuration and token.
-   For an input validation error, compare `request.json` with the model’s input schema and check forecast covariate coverage when applicable.

## Additional resources

-   [Run predictions with an AutoML model](running-predictions-automl-model.md)
-   [Work with model registries](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_model_registries/index)
