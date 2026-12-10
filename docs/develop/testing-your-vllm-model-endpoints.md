---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Test your vLLM model endpoints {#testing-your-vllm-model-endpoints}

To verify that your deployed Llama 3.2 model is accessible externally, ensure that your vLLM model server is exposed as a network endpoint. You can then test access to the model from outside both the OpenShift cluster and the OpenShift AI interface.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have logged in to Red Hat OpenShift AI.
-   You have activated the OGX Operator in OpenShift AI.
-   You have deployed an inference model, for example, the llama-3.2-3b-instruct model.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

!!! important
    If you selected **Make deployed models available through an external route** during deployment, your vLLM model endpoint is already accessible outside the cluster. You do not need to manually expose the model server. Manually exposing vLLM model endpoints, for example, by using `oc expose`, creates an unsecured route unless you configure authentication. Avoid exposing endpoints without security controls to prevent unauthorized access.

## Procedure

1.  Open a new terminal window.

    1.  Log in to your OpenShift cluster from the CLI:

    2.  In the upper-right corner of the OpenShift web console, click your user name and select **Copy login command**.

    3.  After you have logged in, click **Display token**.

    4.  Copy the **Log in with this token** command and paste it in the OpenShift CLI \(`oc`\).

        ```
        $ oc login --token=<token> --server=<openshift_cluster_url>
        ```

2.  If you enabled **Require token authentication** during model deployment, retrieve your token:

    ```sh
    $ export MODEL_TOKEN=$(oc get secret default-name-llama-32-3b-instruct-sa -n <project name> --template='{{ .data.token }}' | base64 -d)
    ```

3.  Obtain your model endpoint URL:

    -   If you enabled **Make deployed models available through an external route** during model deployment, click **Endpoint details** on the **Deployments** page in the OpenShift AI dashboard to obtain your model endpoint URL.
    -   In addition, if you did not enable **Require token authentication** during model deployment, you can also enter the following command to retrieve the endpoint URL:

        ```sh
        $ export MODEL_ENDPOINT="https://$(oc get route llama-32-3b-instruct -n <project name> --template='{{ .spec.host }}')"
        ```

4.  Test the endpoint with a sample chat completion request:

    -   If you did not enable **Require token authentication** during model deployment, enter a chat completion request. For example:

        ```sh
        $ curl -X POST $MODEL_ENDPOINT/v1/chat/completions \
         -H "Content-Type: application/json" \
         -d '{
         "model": "llama-32-3b-instruct",
         "messages": [
           {
             "role": "user",
             "content": "Hello"
           }
         ]
        }'
        ```

    -   If you enabled **Require token authentication** during model deployment, include a token in your request. For example:

        ```sh
        curl -s -k $MODEL_ENDPOINT/v1/chat/completions \
        --header "Authorization: Bearer $MODEL_TOKEN" \
        --header 'Content-Type: application/json' \
        -d '{
          "model": "llama-32-3b-instruct",
          "messages": [
            {
              "role": "user",
              "content": "can you tell me a funny joke?"
            }
          ]
        }' | jq .
        ```

        !!! note
            The `-k` flag disables SSL verification and should only be used in test environments or with self-signed certificates.


## Verification

Confirm that you received a JSON response containing a chat completion. For example:

```json
{
  "id": "chatcmpl-05d24b91b08a4b78b0e084d4cc91dd7e",
  "object": "chat.completion",
  "created": 1747279170,
  "model": "llama-32-3b-instruct",
  "choices": [{
    "index": 0,
    "message": {
      "role": "assistant",
      "reasoning_content": null,
      "content": "Hello! It's nice to meet you. Is there something I can help you with or would you like to chat?",
      "tool_calls": []
    },
    "logprobs": null,
    "finish_reason": "stop",
    "stop_reason": null
  }],
  "usage": {
    "prompt_tokens": 37,
    "total_tokens": 62,
    "completion_tokens": 25,
    "prompt_tokens_details": null
  },
  "prompt_logprobs": null
}
```

If you do not receive a response similar to the example, verify that the endpoint URL and token are correct, and ensure your model deployment is running.
