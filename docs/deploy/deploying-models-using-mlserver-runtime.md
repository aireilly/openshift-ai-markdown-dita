---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy models by using the MLServer runtime {#deploying-models-using-mlserver-runtime}

Deploy models with the **MLServer ServingRuntime for KServe** option by selecting your model framework in the **Deploy a model** wizard. KServe automatically configures the runtime based on your model framework selection. If your model file uses a well-known filename and is located directly under `/mnt/models`, KServe automatically detects and loads it without additional configuration.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have installed KServe and enabled the model serving platform.
-   The **MLServer ServingRuntime for KServe** is enabled in your cluster. For more information, see [Enabling the model serving platform](enabling-the-model-serving-platform.md).
-   You have created a project.
-   Your model is stored in a location accessible to the model server and you have added a connection to your project:
    -   OCI registry
    -   S3-compatible object storage
    -   URI
    -   Persistent Volume Claim
-   You are deploying a model that uses one of the supported MLServer implementations:
    -   LightGBM
    -   ONNX
    -   Scikit-learn
    -   XGBoost
-   Your model file uses a well-known filename and is stored directly under `/mnt/models` after download. If your model uses a different filename or is stored in a subdirectory, you must manually configure the `MLSERVER_MODEL_URI` environment variable. Well-known filenames:
    -   LightGBM: `model.bst`
    -   ONNX: `model.onnx`
    -   Scikit-learn: `model.joblib`, `model.pickle`, `model.pkl`
    -   XGBoost: `model.bst`, `model.json`, `model.ubj`

!!! note
    KServe automatically configures the MLServer runtime environment variables based on your model framework selection. The model name is set to your model deployment name, the model implementation is set based on your selected framework, and the model URI is set to `/mnt/models`.

!!! important
    You can also use MLServer’s `model-settings.json` file for model configuration. If a `model-settings.json` file is present alongside your model file, the MLServer runtime loads configuration values from that file and overrides the automatic configuration. The model name in the file must match your model deployment name.

    Configuration beyond model name, model URI, and model implementation is tested and verified, but not officially supported.

## Procedure

1.  In the OpenShift AI dashboard, navigate to **Projects** and select or create a project.

2.  Deploy the model using the **Deploy a model** wizard.

    For complete deployment instructions, see [Deploying models on the model serving platform](deploying-models-on-the-model-serving-platform.md).

3.  In the **Model details** section of the wizard:

    1.  Select your model location from an existing data connection or cluster storage.

    2.  For **Model type**, select **Predictive**.

4.  In the **Model deployment** section:

    1.  Enter a model deployment name and optional description.

    2.  Select your model framework from the **Model framework** list:

        <div>

        -   LightGBM
        -   ONNX
        -   Scikit-learn
        -   XGBoost

            The **Deployment resource** field automatically selects **MLServer ServingRuntime for KServe** based on your framework selection.

        </div>

    3.  Configure the number of model server replicas to deploy.

5.  If your model file does not use a well-known filename or is not located directly under `/mnt/models`, configure the `MLSERVER_MODEL_URI` environment variable in the **Advanced settings** section:

    1.  Select the **Add custom runtime environment variables** checkbox.

    2.  Click **Add variable**.

    3.  Add the `MLSERVER_MODEL_URI` variable with the full path to your model file, for example, `/mnt/models/my-custom-model.pkl` or `/mnt/models/subfolder/model.pkl`.

6.  Click **Deploy** to deploy your model.


## Verification

-   Confirm that the deployed model is shown on the **Deployments** tab for the project.

    The deployment status displays as **Pending** during the deployment process. When the deployment completes successfully, the status changes to **Started**.

-   Test the model by making an inference request:
    1.  On the **Deployments** tab, click the deployment name to view details.
    2.  Click **Internal and external endpoint** to display the inference endpoints.
    3.  Copy the external endpoint URL and query the model:

        ```terminal
        $ curl -X POST <inference_endpoint_url>/v2/models/<model_name>/infer \
          -H "Content-Type: application/json" \
          -d '{"inputs":[{"name":"<input_name>","shape":[<shape>],"datatype":"<datatype>","data":[<data>]}]}'
        ```

        where:

        `<inference_endpoint_url>`
        :   Specifies the external endpoint URL for your deployed model.

        `<model_name>`
        :   Specifies the name of your deployed model.

        `<input_name>`
        :   Specifies the input name expected by your model.

        `<shape>`
        :   Specifies the shape of your input data.

        `<datatype>`
        :   Specifies the data type, for example, `FP32`.

        `<data>`
        :   Specifies your input data values.

            The model returns an inference response with the prediction results.


<related-links>
&#10;    <link href="inference-endpoints.md" format="markdown">&#10;      <linktext>Inference endpoints</linktext>&#10;    </link>&#10;    <link href="deploying-models-on-the-model-serving-platform.md" format="markdown">&#10;      <linktext>Deploying models on the model serving platform</linktext>&#10;    </link>&#10;    <link format="html" href="https://github.com/opendatahub-io/MLServer/blob/master/docs-gb/runtimes/lightgbm.md" scope="external">&#10;      <linktext>MLServer LightGBM Runtime</linktext>&#10;    </link>&#10;    <link format="html" href="https://github.com/opendatahub-io/MLServer/blob/master/docs-gb/runtimes/onnx.md" scope="external">&#10;      <linktext>MLServer ONNX Runtime</linktext>&#10;    </link>&#10;    <link format="html" href="https://github.com/opendatahub-io/MLServer/blob/master/docs-gb/runtimes/sklearn.md" scope="external">&#10;      <linktext>MLServer scikit-learn Runtime</linktext>&#10;    </link>&#10;    <link format="html" href="https://github.com/opendatahub-io/MLServer/blob/master/docs-gb/runtimes/xgboost.md" scope="external">&#10;      <linktext>MLServer XGBoost Runtime</linktext>&#10;    </link>&#10;    <link format="html" href="https://github.com/opendatahub-io/MLServer/blob/master/docs-gb/user-guide/openapi.md" scope="external">&#10;      <linktext>MLServer OpenAPI / Inference API</linktext>&#10;    </link>&#10;  
</related-links>
