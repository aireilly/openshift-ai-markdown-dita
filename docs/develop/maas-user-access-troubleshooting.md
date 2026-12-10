---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Models-as-a-Service user access troubleshooting {#maas-user-access-troubleshooting}

As a OpenShift AI user, you can diagnose and resolve common issues when accessing models through Models-as-a-Service \(MaaS\).

## Authentication errors: 401 Unauthorized {#authentication-errors-401-unauthorized .section}

Symptom:

```json
{
  "error": {
    "message": "Invalid or expired API key",
    "type": "authentication_error",
    "code": 401
  }
}
```

Possible causes and solutions:

-   **API key expired**: If your API key has expired, create a new one from the **API keys** page.
-   **API key revoked**: Check if the API key has been revoked. Create a new API key if necessary.
-   **Incorrect API key format**: Ensure you’re using the `Authorization: Bearer <key>` header format with the full API key including the `sk-oai-` prefix.
-   **Using wrong authentication method**: Generate a MaaS API key from the dashboard. OpenShift tokens are not valid for MaaS authentication.

## Authorization errors: 403 Forbidden {#authorization-errors-403-forbidden .section}

Symptom:

```json
{
  "error": {
    "message": "Access denied. Your subscription does not have permission to access this model.",
    "type": "authorization_error",
    "code": 403
  }
}
```

Possible causes and solutions:

-   **Model not included in your subscription**: Contact your administrator to request that the model be added to your subscription.
-   **No authorization policy exists**: Ask your administrator to verify that an authorization policy exists for your groups to access the model through the API gateway.

## Model not found: 404 {#model-not-found-404 .section}

Symptom:

```json
{
  "error": {
    "message": "Model not found",
    "type": "not_found_error",
    "code": 404
  }
}
```

Possible causes and solutions:

-   **Incorrect model name**: Verify the model name using the `/v1/models` endpoint.
-   **Model not deployed**: Ask your administrator to check if the model is deployed and ready.
-   **Typo in URL**: Ensure the URL format is correct. For body-based routing, use `https://maas.<domain>/v1/chat/completions` with the model name in the request body. For legacy path-based routing, use `https://maas.<domain>/llm/<model-name>/v1/chat/completions`.

## Exceeded token limits {#exceeded-token-limits .section}

If you exceed the maximum number of tokens allowed per time period for a model in your subscription:

Example error response:

```json
{
  "error": {
    "message": "Token limit exceeded. You have consumed the maximum number of tokens allowed for this model in your subscription.",
    "type": "token_limit_error",
    "code": 429
  }
}
```

Response headers for retry logic:

```text
X-RateLimit-Limit: 1000
X-RateLimit-Remaining: 0
X-RateLimit-Reset: 1234567890
Retry-After: 42
```

Handling token limits in Python:

```python
import time
import requests

def make_request_with_retry(url, headers, data, max_retries=3):
    for attempt in range(max_retries):
        response = requests.post(url, headers=headers, json=data)

        if response.status_code == 429:
            retry_after = int(response.headers.get('Retry-After', 60))
            print(f"Token limit exceeded. Retrying after {retry_after} seconds...")
            time.sleep(retry_after)
            continue

        return response

    raise Exception("Max retries exceeded")
```

Mitigation strategies:

-   Reduce `max_tokens` in requests to consume fewer tokens per request
-   Implement exponential backoff retry logic to handle temporary limit violations
-   Batch requests with longer delays between them to spread token consumption over time
-   Contact your administrator to request a subscription update with higher token limits if you consistently hit limits

## Persistent token limit errors {#persistent-token-limit-errors .section}

Symptom: You continue to receive 429 errors even after waiting.

Possible causes and solutions:

-   **Subscription token limits exhausted**: Check token limits for your subscription for the model you are trying to access. Wait for the time period to reset or contact your administrator for a subscription update.
-   **Incorrect retry logic**: Ensure you’re respecting the `Retry-After` header value.
-   **Multiple applications using the same API key**: Each application should have its own API key to better track and manage token consumption.
