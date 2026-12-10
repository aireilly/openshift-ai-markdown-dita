---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Token limit responses {#maas-token-limit-responses}

In Red Hat OpenShift AI, when you exceed token limits for your Models-as-a-Service \(MaaS\) subscription, the API returns specific error responses to help you manage your usage.

Token limit exceeded:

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

```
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

-   Reduce `max_tokens` in your requests to consume fewer tokens per request
-   Implement exponential backoff retry logic to handle temporary limit violations
-   Batch requests with longer delays between them to spread token consumption over time
-   Contact your administrator to request a subscription update with higher token limits if you consistently hit limits
