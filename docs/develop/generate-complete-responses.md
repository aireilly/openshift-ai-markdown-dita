---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Generate complete responses {#generate-complete-responses}

The following procedure walks you through using ITS Hub to get better results from a language model without modifying the model itself. You run the following inference-time scaling algorithm against a model served through an OpenAI-compatible API:

## Prerequisites

-   Python 3.11 or later.
-   Access to one of the following OpenAI-compatible model endpoints:
    -   A model served with vLLM on Red Hat OpenShift AI.
    -   Any other OpenAI-compatible API \(for example, OpenAI, Azure OpenAI, or a local vLLM instance\).
-   The model endpoint URL, API key, and model name.

## About this task

-   Self-Consistency: Generates multiple responses and picks the most common answer.
-   Best-of-N: Generates multiple responses, scores each one, and picks the highest-scoring response.

These two algorithms work with any OpenAI-compatible endpoints and require no additional infrastructure.

## Procedure

1.  Install ITS Hub

    ```shell
    pip install its-hub[lm]
    ```

2.  Verify the installation:

    ```shell
    python -c "from its_hub import OpenAICompatibleLanguageModel, SelfConsistency, BestOfN, LLMJudge; print('OK')"
    ```

3.  Connect to your model by creating a language model instance that points to your endpoint.

    In the following example, replace the endpoint, `api_key`, and `model_name placeholder` values with your actual endpoint details. If your endpoint does not require authentication, as is common with a local vLLM, set `api_key="NO_API_KEY"`.

    ```shell
    from its_hub import OpenAICompatibleLanguageModel
    
    lm = OpenAICompatibleLanguageModel(
        endpoint="https://<your-endpoint>/v1",
        api_key="<your-api-key>",
        model_name="<your-model-name>",
    )
    ```

4.  Use the Self-Consistency algorithm to generate multiple responses to the same prompt and select the most common answer. It is similar to asking the same question several times and going with the majority answer.

    -   **Basic usage**

        In the following example, the budget parameter controls how many responses are generated. A budget of 5 means the model generates 5 responses and votes on the answer.

        ```shell
        from its_hub import SelfConsistency
        
        sc = SelfConsistency()
        result = sc.infer(lm, "What is the capital of France?", budget=5)
        print(result)
        ```

    -   Extract a specific part of the response for voting

        By default, Self-Consistency compares the entire response text. Optionally, you can use a projection function to extract a specific part of the response, such as the final answer, as shown in the following example:

        ```shell
        def extract_last_line(response):
            return response.strip().split("\n")[-1]
        
        sc = SelfConsistency(consistency_space_projection_func=extract_last_line)
        result = sc.infer(lm, "What is 2 + 2?", budget=5)
        print(result)
        ```

    -   Get the full result

        By default, `infer()` returns only the winning response as a dictionary. To see all responses and vote counts, set `return\_response\_only=False`:

        ```shell
        result = sc.infer(lm, "What is the capital of France?", budget=5, return_response_only=False)
        
        print(f"Selected response index: {result.selected_index}")
        print(f"Vote counts: {result.response_counts}")
        print(f"Total responses: {len(result.responses)}")
        print(f"Winning response: {result.the_one}")
        ```

5.  Use the Best-of-N algorithm to generate multiple candidate responses, score each one, and return the highest-scoring response. ITS Hub includes an inline implementation of an outcome reward model \(LLMJudge\).

    -   Basic usage. In the following example, a budget of 4 means that the model generates 4 candidate responses. The LLM judge scores each one and returns the best.

        ```shell
        from its_hub import BestOfN, LLMJudge
        
        judge = LLMJudge(lm=lm)
        bon = BestOfN(orm=judge)
        
        result = bon.infer(
            lm,
            "Explain how a CPU works to someone with no technical background",
            budget=4,
        )
        print(result)
        ```

    -   Get the full result:

        ```shell
        result = bon.infer(
            lm,
            "Explain how a CPU works to someone with no technical background",
            budget=4,
            return_response_only=False,
        )
        
        print(f"Scores: {result.scores}")
        print(f"Selected index: {result.selected_index}")
        print(f"Best response: {result.the_one}")
        ```

6.  Clean up resources:

    -   To release HTTP connections, run the following command to close the language model instance:

        ```shell
        import asyncio
        asyncio.run(lm.close())
        ```

    -   To handle cleanup automatically, use an async context manager:

        ```shell
        async with OpenAICompatibleLanguageModel(
            endpoint="https://<your-endpoint>/v1",
            api_key="<your-api-key>",
            model_name="<your-model-name>",
        ) as lm:
            result = await sc.ainfer(lm, "What is the capital of France?", budget=5)
        ```
