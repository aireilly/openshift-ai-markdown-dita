---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure quality validation for evaluation data {#configure-quality-validation-for-evaluation-data}

After you complete the initial evaluation, you can tune the quality validation settings to refine how the LLM-as-judge scores candidate models and how results are cached and aggregated. You can change the judge model, adjust scoring parameters, and re-run evaluation with updated settings.

## Prerequisites

-   You have completed the evaluation data generation procedure, as described in [Generate evaluation data from custom MCP servers and evaluate models](generate-evaluation-data-from-mcp-servers.md).
-   The `benchmark_tasks.jsonl` file exists in the `sdg_hub/examples/agentic/mcp_distillation_evaluation` directory.
-   The `JUDGE_MODEL` environment variable is set. The default is `openai/gpt-4o`.
-   You have access to the `evaluate.ipynb` notebook in the MCP evaluation example directory.

## Procedure

1.  Set the judge model by exporting the `JUDGE_MODEL` environment variable:

    ```terminal
    $ export JUDGE_MODEL="openai/gpt-4o"
    ```

    Alternative judge models include: `openai/gpt-5.2` and `openai/gpt-5-mini`. The `openai/` prefix is required for all model names.

    The judge model evaluates candidate model responses across six quality dimensions.

2.  Verify that the judge temperature is set to `0.0` for deterministic scoring. The default temperature is `0.0`, which produces consistent scores across repeated evaluation runs.

    If you need to explore score variance, you can increase the temperature, but this reduces reproducibility.

3.  Run the Agent Tool-Use Evaluation flow in the `evaluate.ipynb` notebook. The evaluation flow scores each candidate model by running it through the same LangGraph agent harness that was used during data generation. The primary difference is that the underlying LLM is swapped to the candidate model by using the LangGraph configurable parameter. This ensures that evaluation scores reflect the model’s tool-calling accuracy.

4.  Review the evaluation results by examining the per-server score averages. Each server contributes equally to the overall model ranking, regardless of the number of tasks per server. A model that performs well on servers with many tools but poorly on servers with few tools receives balanced scoring.

    Check the six LLM-as-judge dimension scores for each model to identify specific weaknesses:

    -   Low `task_fulfillment` or `grounding` scores indicate that the model’s answers are incomplete or not grounded in tool output.
    -   Low `tool_appropriateness` or `parameter_accuracy` scores indicate that the model selects incorrect tools or passes wrong parameters.
    -   Low `dependency_awareness` or `parallelism_and_efficiency` scores indicate that the model does not plan tool-call sequences effectively.
5.  Check the four programmatic trace metrics to identify objective tool-calling failures:

    -   Low `tool_recall` indicates that the model missed required tools.
    -   Low `tool_precision` indicates that the model called unnecessary tools.
    -   Low `order_match` indicates that the model called tools in the wrong sequence.
    -   Low `param_match` indicates that the model passed incorrect parameters.
6.  Optional: To force re-evaluation of all models, delete the `evaluation_results.jsonl` file before re-running the notebook.

    !!! note
        Evaluation results are cached in the `evaluation_results.jsonl` file. If you run the evaluation again with the same models and benchmark tasks, the pipeline uses cached results. The cache is automatically invalidated when the `benchmark_tasks.jsonl` file changes.


## Verification

-   Confirm that all candidate models have scores across all servers by checking the evaluation results summary in the notebook output. Each model must have scores for every server in the `benchmark_tasks.jsonl` file.
-   Check for `ZERO_JUDGE` and `ZERO_METRICS` failure indicators in the evaluation results. These constants indicate tasks where a model failed to produce any valid response. A high proportion of zero-value results for a specific model suggests that it cannot handle the tool-calling tasks.
