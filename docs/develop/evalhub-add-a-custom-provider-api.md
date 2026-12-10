---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add a custom provider by using the API {#evalhub-add-a-custom-provider-api}

Register a custom provider by using the REST API. A provider definition includes a name, a container image for the adapter runtime, and a list of benchmarks. For more information about adapters, see [evalhub-overview.md\#](evalhub-overview.md).

## Prerequisites

-   You have a running EvalHub instance.
-   You have a container image for your custom adapter packaged as a UBI9 image.

## Procedure

1.  Register the custom provider:

    ```terminal
    $ curl -X POST $EVALHUB_URL/api/v1/evaluations/providers \
      -H "Authorization: Bearer $TOKEN" \
      -H "Content-Type: application/json" \
      -H "X-Tenant: <namespace>" \
      -d '{
        "name": "my-custom-provider",
        "title": "My Custom Provider",
        "description": "Custom evaluation framework for domain-specific benchmarks.",
        "benchmarks": [
          {
            "id": "domain_accuracy",
            "name": "Domain Accuracy",
            "category": "general",
            "metrics": ["accuracy", "f1"],
            "primary_score": {
              "metric": "accuracy",
              "lower_is_better": false
            },
            "pass_criteria": {
              "threshold": 0.8
            }
          }
        ],
        "runtime": {
          "k8s": {
            "image": "quay.io/my-org/my-adapter:latest",
            "cpu_request": "500m",
            "memory_request": "512Mi",
            "cpu_limit": "2000m",
            "memory_limit": "4Gi"
          }
        }
      }'
    ```

    Example response:

    ```json
    {
      "resource": {
        "id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
        "tenant": "<namespace>",
        "created_at": "2026-04-22T10:00:00Z",
        "owner": "<user_name>"
      },
      "name": "my-custom-provider",
      "title": "My Custom Provider",
      "description": "Custom evaluation framework for domain-specific benchmarks.",
      "benchmarks": [
        {
          "id": "domain_accuracy",
          "name": "Domain Accuracy",
          "category": "general",
          "metrics": ["accuracy", "f1"],
          "primary_score": { "metric": "accuracy", "lower_is_better": false },
          "pass_criteria": { "threshold": 0.8 }
        }
      ],
      "runtime": {
        "k8s": {
          "image": "quay.io/my-org/my-adapter:latest",
          "cpu_request": "500m",
          "memory_request": "512Mi",
          "cpu_limit": "2000m",
          "memory_limit": "4Gi"
        }
      }
    }
    ```

    The `runtime.k8s` section specifies the container image and resource requests for the adapter pod. Each benchmark must declare an `id`, `name`, and `category`. The optional `primary_score` and `pass_criteria` fields set default thresholds for the benchmark.

    User-created providers can be updated and deleted through the API. Built-in providers with `owner: system` are read-only.

    !!! note
        The Python SDK and CLI do not support creating providers. Use the REST API to register custom providers.


## Verification

-   Confirm the provider was registered by retrieving it with the ID from the response:

    ```terminal
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/providers/<provider_id> | jq .name
    ```

    The output should return `"my-custom-provider"`.

    Alternatively, use the CLI:

    ```terminal
    $ evalhub providers describe <provider_id>
    ```

    Alternatively, use the Python SDK:

    ```python
    provider = client.providers.get(provider_id)
    print(provider.name)
    ```
