---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Make API calls to models {#make-api-calls-to-maas-models}

Use your Models-as-a-Service \(MaaS\) API key to list models available to you and to make inference requests through the OpenAI-compatible API.

## Prerequisites

-   You have generated a temporary API key or created an API key. For more information, see [Create an API key](create-user-api-key.md).
-   You know how to discover your MaaS gateway URL using the `oc` command or by copying it from the OpenShift AI dashboard.
-   At least one model is published to Models-as-a-Service and accessible through your subscription.

## Procedure

1.  Set your API key as an environment variable:

    ```terminal
    $ export MAAS_API_KEY="<your_api_key>"
    ```

    The command uses the following placeholder:

    `<your_api_key>`
    :   Specifies the API key you generated or created, with the `sk-oai-` prefix.

2.  Discover your MaaS gateway URL:

    !!! tip
        The MaaS gateway URL uses HTTPS and follows the format `https://maas.<cluster-domain>`. Run the following command to retrieve your cluster's ingress domain and construct the full gateway URL:

        ```terminal
        $ CLUSTER_DOMAIN=$(oc get ingresses.config.openshift.io cluster -o jsonpath='{.spec.domain}')
        $ export MAAS_URL="https://maas.${CLUSTER_DOMAIN}"
        $ echo "Gateway URL: ${MAAS_URL}"
        ```

        The gateway route always uses **HTTPS**. All API examples in this procedure use the `MAAS_URL` variable set above.

3.  Alternatively, copy the external API endpoint URL from the dashboard:

    If you prefer to copy the URL from the OpenShift AI dashboard instead of using the command above:

    1.  Navigate to **Gen AI studio** → **AI asset endpoints**.
    2.  Copy the external API endpoint URL from the **Endpoints** dialog.
    3.  Set it as an environment variable:

        ```terminal
        $ export MAAS_URL="<external_api_endpoint>"
        ```

4.  List available models using the `/v1/models` endpoint:

    ```terminal
    $ curl -X GET "${MAAS_URL}/v1/models" \
      -H "Authorization: Bearer ${MAAS_API_KEY}"
    ```

    Example response in OpenAI-compatible format:

    ```json
    {
      "object": "list",
      "data": [
        {
          "id": "facebook-opt-125m",
          "object": "model",
          "created": 1234567890,
          "owned_by": "llm",
          "ready": true
        },
        {
          "id": "llama-2-7b-chat",
          "object": "model",
          "created": 1234567890,
          "owned_by": "llm",
          "ready": true
        }
      ]
    }
    ```

5.  Call a model using the chat completions endpoint. You can use either body-based routing or legacy path-based routing:

    Body-based routing \(recommended\)
    :   Use the standard OpenAI-compatible `/v1/chat/completions` endpoint. The `model` field in the request body determines which model receives the request. This approach enables drop-in compatibility with any OpenAI-compatible SDK or client.

        ```terminal
        $ curl -X POST "${MAAS_URL}/v1/chat/completions" \
          -H "Authorization: Bearer ${MAAS_API_KEY}" \
          -H "Content-Type: application/json" \
          -d '{
            "model": "<model_name>",
            "messages": [
              {
                "role": "user",
                "content": "Explain quantum computing in simple terms."
              }
            ],
            "max_tokens": 150,
            "temperature": 0.7
          }'
        ```

        where:

    `<model_name>`
    :   Specifies the model name as returned by the `/v1/models` endpoint, such as `facebook-opt-125m` or `llama-2-7b-chat`.

    Legacy path-based routing
    :   Use a per-model URL path that includes the model name. This approach is supported for backwards compatibility with existing integrations.

        ```terminal
        $ curl -X POST "${MAAS_URL}/llm/<model_name>/v1/chat/completions" \
          -H "Authorization: Bearer ${MAAS_API_KEY}" \
          -H "Content-Type: application/json" \
          -d '{
            "model": "<model_name>",
            "messages": [
              {
                "role": "user",
                "content": "Explain quantum computing in simple terms."
              }
            ],
            "max_tokens": 150,
            "temperature": 0.7
          }'
        ```

        where:

    `<model_name>`
    :   Specifies the model name as returned by the `/v1/models` endpoint.

    Example response:

    ```json
    {
      "id": "chatcmpl-abc123",
      "object": "chat.completion",
      "created": 1234567890,
      "model": "llama-2-7b-chat",
      "choices": [
        {
          "index": 0,
          "message": {
            "role": "assistant",
            "content": "Quantum computing is a type of computing that uses quantum mechanics..."
          },
          "finish_reason": "stop"
        }
      ],
      "usage": {
        "prompt_tokens": 12,
        "completion_tokens": 45,
        "total_tokens": 57
      }
    }
    ```

6.  Optional: Use the Python `openai` SDK to call a model. Body-based routing enables standard SDK usage with no custom URL paths:

    ```python
    from openai import OpenAI
    
    client = OpenAI(
        base_url="<maas_gateway_url>/v1",
        api_key="<your_api_key>",
    )
    
    response = client.chat.completions.create(
        model="<model_name>",
        messages=[
            {"role": "user", "content": "Explain quantum computing in simple terms."}
        ],
        max_tokens=150,
        temperature=0.7,
    )
    print(response.choices[0].message.content)
    ```

    where:

    `<maas_gateway_url>`
    :   Specifies the MaaS gateway base URL, such as `https://maas.apps.cluster.example.com`.

    `<your_api_key>`
    :   Specifies your MaaS API key with the `sk-oai-` prefix.

    `<model_name>`
    :   Specifies the model name as returned by the `/v1/models` endpoint.


## Verification

-   The `/v1/models` response includes the models you expect to access.
-   Chat completion requests return responses in the OpenAI-compatible JSON format.

## Troubleshooting {.section .tasktroubleshooting}

-   If you receive `401 Unauthorized`, verify that your API key is valid and has not been revoked.
-   If you receive `429 Too Many Requests`, your subscription's token limit has been reached. Wait for the token limit window to reset.
