---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a custom collection in EvalHub {#evalhub-create-a-custom-collection}

Create a custom collection that groups benchmarks from one or more providers into a reusable evaluation job.

## Prerequisites

-   You have a running EvalHub instance.

## Procedure

1.  Create a collection:

    -   By using the REST API:

        ```terminal
        $ curl -X POST $EVALHUB_URL/api/v1/evaluations/collections \
          -H "Authorization: Bearer $TOKEN" \
          -H "Content-Type: application/json" \
          -H "X-Tenant: <namespace>" \
          -d '{
            "name": "my-safety-suite",
            "category": "safety",
            "benchmarks": [
              {"provider_id": "lm_evaluation_harness", "benchmark_id": "truthfulqa_mc2"},
              {"provider_id": "garak", "benchmark_id": "owasp_llm_top_10"}
            ]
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
          "name": "my-safety-suite",
          "category": "safety",
          "benchmarks": [
            {"provider_id": "lm_evaluation_harness", "id": "truthfulqa_mc2"},
            {"provider_id": "garak", "id": "owasp_llm_top_10"}
          ]
        }
        ```

    -   By using the CLI with a YAML spec file:

        `my-safety-suite.yaml`

        ```yaml
        name: my-safety-suite
        category: safety
        benchmarks:
          - provider_id: lm_evaluation_harness
            benchmark_id: truthfulqa_mc2
          - provider_id: garak
            benchmark_id: owasp_llm_top_10
        ```

        ```terminal
        $ evalhub collections create --file my-safety-suite.yaml
        ```

    -   By using the Python SDK:

        ```python
        collection = client.collections.create({
            "name": "my-safety-suite",
            "category": "safety",
            "benchmarks": [
                {"provider_id": "lm_evaluation_harness", "benchmark_id": "truthfulqa_mc2"},
                {"provider_id": "garak", "benchmark_id": "owasp_llm_top_10"}
            ]
        })
        ```

2.  Optional: After creating a collection, you can submit evaluation jobs that reference it. The following example shows a job submission by using the created collection:

    ```terminal
    $ curl -X POST $EVALHUB_URL/api/v1/evaluations/jobs \
      -H "Authorization: Bearer $TOKEN" \
      -H "Content-Type: application/json" \
      -H "X-Tenant: <namespace>" \
      -d '{
        "name": "my-eval",
        "model": {
          "url": "http://my-model.my-namespace.svc.cluster.local:8080/v1",
          "name": "my-model"
        },
        "collection": {
          "id": "<collection_id>"
        }
      }'
    ```


## Verification

-   Confirm the collection was created:

    ```terminal
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/collections/<collection_id> | jq .
    ```

    Alternatively, use the CLI:

    ```terminal
    $ evalhub collections describe <collection_id>
    ```

    Alternatively, use the Python SDK:

    ```python
    collection = client.collections.get(collection_id)
    ```
