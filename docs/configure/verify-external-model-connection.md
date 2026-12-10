---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Verify external model connection {#verify-external-model-connection}

Validate that the Red Hat OpenShift AI inference gateway can successfully route inference requests to an external model provider and receive responses.

## Prerequisites

-   You have configured routing to an external model provider.
-   You have created authentication and rate limiting policies for the external model.
-   The `oc` command-line tool is installed.
-   The `curl` and `jq` command-line tools are installed.

## About this task

Use this procedure to verify that your external model configuration is working correctly by creating an API key and sending a test inference request through the gateway.

!!! note
    This procedure verifies the default tenant. To verify an external model that a non-default tenant serves, use that tenant's Gateway hostname for `GW_HOST` and create the API key from a subscription owned by that tenant. A key from another tenant cannot access the endpoint.

## Procedure

1.  Retrieve the gateway hostname.

    ```
    GW_HOST=$(oc get gateway maas-default-gateway -n openshift-ingress \
      -o jsonpath='{.spec.listeners[0].hostname}')
    
    echo "Gateway host: ${GW_HOST}"
    ```

2.  Create a MaaS API key for the external model subscription.

    ```
    TOKEN=$(oc whoami -t)
    
    KEY=$(curl -sS -X POST "https://${GW_HOST}/maas-api/v1/api-keys" \
      -H "Authorization: Bearer $TOKEN" \
      -H "Content-Type: application/json" \
      -d '{"name":"test-key","subscription":"model-name-subscription"}' | jq -r '.key')
    
    echo "API key created: ${KEY:0:20}..."
    ```

    Replace *test-key* with a descriptive name for the API key, and *model-name*-subscription with the name of your subscription.

3.  Send a test inference request to the external model.

    ```
    curl -sS "https://${GW_HOST}/v1/chat/completions" \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer ${KEY}" \
      -d '{
        "model": "model-name",
        "messages": [
          {
            "role": "user",
            "content": "Say hello"
          }
        ],
        "max_tokens": 50
      }' | jq
    ```

    Replace *model-name* with the name of your external model.

    If the connection is successful, you should receive a JSON response from the external provider containing the model's output. Example response:

    ```
    {
      "id": "chatcmpl-123",
      "object": "chat.completion",
      "created": 1234567890,
      "model": "gpt-4o",
      "choices": [
        {
          "index": 0,
          "message": {
            "role": "assistant",
            "content": "Hello! How can I assist you today?"
          },
          "finish_reason": "stop"
        }
      ],
      "usage": {
        "prompt_tokens": 10,
        "completion_tokens": 9,
        "total_tokens": 19
      }
    }
    ```

4.  Verify authentication enforcement by testing with invalid credentials.

    ```
    # Test with invalid API key (expect 403 Forbidden)
    curl -sS -w "\nHTTP: %{http_code}\n" "https://${GW_HOST}/v1/chat/completions" \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer sk-invalid-key" \
      -d '{"model":"model-name","messages":[{"role":"user","content":"test"}]}'
    
    # Test without authentication (expect 401 Unauthorized)
    curl -sS -w "\nHTTP: %{http_code}\n" "https://${GW_HOST}/v1/chat/completions" \
      -H "Content-Type: application/json" \
      -d '{"model":"model-name","messages":[{"role":"user","content":"test"}]}'
    ```

    Both requests should fail with appropriate HTTP error codes \(401 or 403\), confirming that authentication is properly enforced.

5.  Verify that the model appears in the model listing.

    ```
    curl -sS "https://${GW_HOST}/v1/models" \
      -H "Authorization: Bearer ${KEY}" | jq '.data[].id'
    ```

    The output should include your external model name in the list of available models.


## Verification

You have successfully verified that the Red Hat OpenShift AI inference gateway can route requests to the external model provider and enforce authentication policies.

## Next steps

-   Monitor external model usage and performance through the Red Hat OpenShift AI dashboard.
-   Configure additional authentication and rate limiting policies as needed.
-   Review the troubleshooting guide if you encounter connection errors.

## Additional resources

-   [Configure routing to an external model provider](configure-routing-external-model-providers.md)
