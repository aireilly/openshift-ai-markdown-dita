---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use single-URL passthrough with AI coding tools {#use-single-url-passthrough-with-ai-tools}

You can configure AI coding tools such as Claude Code or OpenAI Codex to use a single MaaS gateway URL for inference requests. The gateway extracts the model name from the request body and routes to the correct external model, allowing tools to switch models mid-session without per-model URLs.

## Prerequisites

-   An administrator has configured at least one `ExternalModel` with a passthrough-eligible `apiFormat` value such as `messages` or `openai-responses`.
-   Body-based model routing is enabled on the MaaS gateway. This is enabled by default as part of the MaaS deployment. For more information about body-based routing, see [Supported API formats and passthrough behavior for external models](multi-provider-passthrough-formats-reference.md).
-   You have a MaaS API key. For more information, see [Create an API key](../develop/create-user-api-key.md).
-   You know how to discover your MaaS gateway URL using the `oc` command or by copying it from the OpenShift AI dashboard.
-   You have the external model name as configured in the `ExternalModel` custom resource.

## About this task

!!! important
    Multi-provider API passthrough is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  Obtain your MaaS API key from the OpenShift AI dashboard:

    1.  Navigate to **Gen AI studio** → **AI asset endpoints**.

    2.  Click **Create API key** and save the generated key.

2.  Discover your MaaS gateway URL:

    The MaaS gateway URL uses HTTPS and follows the format `https://maas.<cluster-domain>`. Run the following command to retrieve your cluster's ingress domain and construct the full gateway URL:

    ```terminal
    $ CLUSTER_DOMAIN=$(oc get ingresses.config.openshift.io cluster -o jsonpath='{.spec.domain}')
    $ MAAS_GATEWAY_URL="https://maas.${CLUSTER_DOMAIN}"
    $ echo "Gateway URL: ${MAAS_GATEWAY_URL}"
    ```

    The gateway route always uses **HTTPS**.

    Alternatively, you can copy the external API endpoint URL from the OpenShift AI dashboard by navigating to **Gen AI studio** → **AI asset endpoints**.

3.  Configure your AI coding tool to use the MaaS gateway as its API endpoint.

    The configuration depends on the tool and the provider API format it uses.

    For tools that use the Anthropic Messages API, such as Claude Code
    :   Set the base URL to the MaaS gateway URL and authenticate with the `x-api-key` header by providing your MaaS API key.

        The following example shows the environment variables for Claude Code:

        ```terminal
        $ export ANTHROPIC_BASE_URL=https://<maas-gateway-url>
        $ export ANTHROPIC_API_KEY=<maas-api-key>
        ```

    For tools that use the OpenAI Responses API
    :   Set the base URL to the MaaS gateway URL and authenticate with the `Authorization: Bearer` header by providing your MaaS API key.

        The following example shows the environment variables for an OpenAI SDK client:

        ```terminal
        $ export OPENAI_BASE_URL=https://<maas-gateway-url>
        $ export OPENAI_API_KEY=<maas-api-key>
        ```

    The tool specifies the model name in the request body. The gateway extracts the model name and routes the request to the matching `ExternalModel` resource.

4.  To switch between models, change the model name in your tool's configuration or next request. The gateway resolves the model name and routes to the corresponding external provider without requiring a URL change.


## Verification

1.  Send a test request using `curl` to verify that single-URL body-based routing works correctly.

    The following example sends an Anthropic Messages format request to the single gateway URL with the model name in the request body:

    ```terminal
    $ curl -X POST https://<maas-gateway-url>/v1/messages \
      -H "x-api-key: <maas-api-key>" \
      -H "Content-Type: application/json" \
      -H "anthropic-version: 2023-06-01" \
      -d '{
        "model": "<external-model-name>",
        "max_tokens": 100,
        "messages": [{"role": "user", "content": "Hello"}]
      }'
    ```

    The command uses the following placeholders:

    `<maas-gateway-url>`
    :   Specifies your MaaS gateway URL.

    `<external-model-name>`
    :   Specifies the name of the external model resource as configured by your administrator.

    `<maas-api-key>`
    :   Specifies your MaaS API key.

2.  Verify that the response is in the Anthropic Messages format. A successful response contains a `content` array with the model's reply:

    ```json
    {
      "id": "msg_abc123",
      "type": "message",
      "role": "assistant",
      "content": [
        {
          "type": "text",
          "text": "Hello! How can I help you today?"
        }
      ],
      "model": "claude-sonnet-4-20250514",
      "stop_reason": "end_turn",
      "usage": {
        "input_tokens": 10,
        "output_tokens": 12
      }
    }
    ```


!!! note
    The gateway resolves model names by checking the `X-Gateway-Model-Name` header first, then the `model` field in the request body. The model name is matched against `spec.modelName` if configured on the `ExternalModel`, otherwise against `metadata.name`. If the model name in the request body does not match any configured external model, the request is not handled by the external model routing pipeline and might result in a routing error downstream.
