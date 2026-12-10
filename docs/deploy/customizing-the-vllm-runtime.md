---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Customize the vLLM model-serving runtime {#Customizing-the-vllm-runtime}

In certain cases, you may need to add additional flags or environment variables to the **vLLM ServingRuntime for KServe** runtime to deploy a family of LLMs.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   For Llama model deployment, you have downloaded a meta-llama-3 model to your object storage.
-   For Granite model deployment, you have downloaded a granite-7b-instruct or granite-20B-code-instruct model to your object storage.
-   For Mistral model deployment, you have downloaded a mistral-7B-Instruct-v0.3 model to your object storage.
-   You have enabled the **vLLM ServingRuntime for KServe** runtime.
-   You have enabled GPU support in OpenShift AI and have installed and configured the Node Feature Discovery Operator on your cluster. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enable NVIDIA GPUs](../configure/enabling-nvidia-gpus.md)

## About this task

The following procedure describes customizing the vLLM model-serving runtime to deploy a Llama, Granite or Mistral model.

## Procedure

1.  Follow the steps to deploy a model as described in [Deploying models on the model serving platform](deploying-models-on-the-model-serving-platform.md).

2.  In the **Serving runtime** field, select **vLLM ServingRuntime for KServe**.

3.  If you are deploying a meta-llama-3 model, add the following arguments under **Additional serving runtime arguments** in the **Configuration parameters** section:

    ```
    –-distributed-executor-backend=mp
    --max-model-len=6144
    ```

    Where:

    -   `--distributed-executor-backend=mp`: Sets the backend to multiprocessing for distributed model workers
    -   `--max-model-len=6144`: Sets the maximum context length of the model to 6144 tokens
4.  If you are deploying a granite-7B-instruct model, add the following arguments under **Additional serving runtime arguments** in the **Configuration parameters** section:

    ```
    --distributed-executor-backend=mp
    ```

    Where:

    -   `--distributed-executor-backend=mp`: Sets the backend to multiprocessing for distributed model workers
5.  If you are deploying a granite-20B-code-instruct model, add the following arguments under **Additional serving runtime arguments** in the **Configuration parameters** section:

    ```
    --distributed-executor-backend=mp
    –-tensor-parallel-size=4
    --max-model-len=6448
    ```

    Where:

    -   `--distributed-executor-backend=mp`: Sets the backend to multiprocessing for distributed model workers
    -   `--tensor-parallel-size=4`: Distributes inference across 4 GPUs in a single node
    -   `--max-model-len=6448`: Sets the maximum context length of the model to 6448 tokens
6.  If you are deploying a mistral-7B-Instruct-v0.3 model, add the following arguments under **Additional serving runtime arguments** in the **Configuration parameters** section:

    ```
    --distributed-executor-backend=mp
    --max-model-len=15344
    ```

    Where:

    -   `--distributed-executor-backend=mp`: Sets the backend to multiprocessing for distributed model workers
    -   `--max-model-len=15344`: Sets the maximum context length of the model to 15344 tokens
7.  Click **Deploy**.


## Verification

-   Confirm that the deployed model is shown on the **Models** tab for the project, and on the **Model deployments** page of the dashboard with a checkmark in the **Status** column.
-   For granite models, use the following example command to verify API requests to your deployed model:

    ```
    curl -q -X 'POST' \
        "https://<inference_endpoint_url>:443/v1/chat/completions" \
        -H 'accept: application/json' \
        -H 'Content-Type: application/json' \
        -d "{
        \"model\": \"<model_name>\",
        \"prompt\": \"<prompt>",
        \"max_tokens\": <max_tokens>,
        \"temperature\": <temperature>
        }"
    ```


## Additional resources

-   [vLLM: Engine Arguments](https://docs.vllm.ai/en/latest/configuration/engine_args/)
