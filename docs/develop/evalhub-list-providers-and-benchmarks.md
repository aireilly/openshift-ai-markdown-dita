---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# List EvalHub providers and benchmarks {#evalhub-list-providers-and-benchmarks}

List the evaluation providers and benchmarks registered in EvalHub to see which evaluation frameworks and tasks are available for your jobs. You can list providers by using the REST API, Python SDK, or CLI.

## Prerequisites

-   You have a running EvalHub instance.

## Procedure

1.  List all registered providers:

    ```terminal
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" $EVALHUB_URL/api/v1/evaluations/providers | jq .
    ```

    ```json
    {
      "items": [
        {
          "resource": { "id": "lm_evaluation_harness", "owner": "system" },
          "name": "lm_evaluation_harness",
          "title": "LM Evaluation Harness",
          "benchmarks": [ ... ]
        },
        {
          "resource": { "id": "garak", "owner": "system" },
          "name": "garak",
          "title": "Garak",
          "benchmarks": [ ... ]
        }
      ]
    }
    ```

2.  Get a specific provider with its benchmarks:

    -   To get a specific provider by using the REST API, run:

        ```terminal
        $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" $EVALHUB_URL/api/v1/evaluations/providers/lm_evaluation_harness | jq .
        ```

        ```json
        {
          "resource": { "id": "lm_evaluation_harness", "owner": "system" },
          "name": "lm_evaluation_harness",
          "title": "LM Evaluation Harness",
          "benchmarks": [
            { "id": "mmlu", "name": "MMLU", "category": "reasoning" },
            { "id": "hellaswag", "name": "HellaSwag", "category": "reasoning" },
            { "id": "arc_challenge", "name": "ARC Challenge", "category": "reasoning" },
            ...
          ]
        }
        ```

    -   To get a specific provider by using the Python SDK, run:

        ```python
        from evalhub.client import SyncEvalHubClient
        
        client = SyncEvalHubClient(
            base_url="https://evalhub.example.com",
            tenant="my-namespace"
        )
        
        for provider in client.providers.list():
            print(f"{provider.resource.id}: {provider.name}")
        
        benchmarks = client.benchmarks.list(provider_id="lm_evaluation_harness")
        for b in benchmarks:
            print(f"  {b.id}: {b.name}")
        ```

        ```terminal
        lm_evaluation_harness: LM Evaluation Harness
        garak: Garak
        guidellm: GuideLLM
          mmlu: Massive Multitask Language Understanding
          hellaswag: HellaSwag
          gsm8k: Grade School Math 8K
          ...
        ```

    -   To get a specific provider by using the CLI, run:

        ```terminal
        $ evalhub providers list
        ```

        ```terminal
         ID                     NAME                   DESCRIPTION                              BENCHMARKS
         lm_evaluation_harness  LM Evaluation Harness  EleutherAI language model evaluation     167
         garak                  Garak                  LLM vulnerability and safety scanner     12
         guidellm              GuideLLM               Performance benchmarking                  4
        ```

3.  Optional: Get more details information about a specific provider. For example, for details about `lm_evaluation_harness`, run:

    ```terminal
    $ evalhub providers describe lm_evaluation_harness
    ```

    ```terminal
    Provider: LM Evaluation Harness
    ID:       lm_evaluation_harness
    Description: EleutherAI language model evaluation framework
    
    Benchmarks (167):
     ID             NAME                             CATEGORY             METRICS
     mmlu           Massive Multitask Language Und…   knowledge            acc, acc_norm
     hellaswag      HellaSwag                         reasoning            acc, acc_norm
     gsm8k          Grade School Math 8K              math                 exact_match
     arc_easy       ARC Easy                          reasoning            acc, acc_norm
     ...
    ```


## Verification

-   Confirm that the provider list is not empty and includes the built-in providers enabled in your EvalHub deployment.
