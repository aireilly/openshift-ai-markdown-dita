---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Generate evaluation data from custom MCP servers {#generate-evaluation-data-from-mcp-servers}

You can generate tool-calling evaluation benchmark data from your custom MCP servers and then evaluate candidate models against those benchmarks. The pipeline produces verified question-answer-tool-call triplets that you use to rank models by their tool-calling accuracy.

## Prerequisites

-   The SDG Hub library is installed from the Red Hat AI Python index, as described in [Set up your working environment for model customization](set-up-your-working-environment.md).
-   One or more custom MCP servers are available and accessible.
-   You have access to a frontier LLM endpoint that is compatible with the OpenAI API for teacher and judge models.
-   The `OPENAI_API_KEY` environment variable is set for your frontier LLM endpoint.
-   The required Python packages are installed. Install them by running `pip install -r requirements.txt` from the `sdg_hub/examples/agentic/mcp_distillation_evaluation` directory, or see the example directory’s README for version-specific instructions.
-   You have reviewed the [safety considerations for MCP tool exploration](#safety-considerations-for-mcp-tool-exploration) and verified that your MCP servers are safe for automated tool invocation.

## Procedure

1.  Clone the SDG Hub repository and navigate to the MCP evaluation example directory:

    ```terminal
    $ git clone https://github.com/Red-Hat-AI-Innovation-Team/sdg_hub.git
    $ cd sdg_hub/examples/agentic/mcp_distillation_evaluation
    ```

2.  Configure the environment variables by creating a `.env` file or exporting values in your terminal:

    ```terminal
    $ export OPENAI_API_KEY="<your_api_key>"
    $ export TEACHER_MODEL="<teacher_model>"
    $ export JUDGE_MODEL="<judge_model>"
    ```

    where:

    `<your_api_key>`
    :   Specifies your API key for the frontier LLM endpoint.

    `TEACHER_MODEL`
    :   Specifies the frontier model used for question generation and ground truth creation. The default is `openai/gpt-5.2`.

    `JUDGE_MODEL`
    :   Specifies the model used for LLM-as-judge quality scoring. The default is `openai/gpt-4o`.

3.  Start your MCP servers using the startup script:

    ```terminal
    $ bash start_servers.sh
    ```

    By default, MCP servers start on ports 8001 through 8006. If you are using your own custom MCP servers, update the `MCP_SERVERS` value in the generation notebook to point to your server URLs.

4.  Verify that all MCP servers are running:

    ```terminal
    $ bash start_servers.sh --check
    ```

    The output displays the status of each server. All servers must be running before proceeding. If a server fails to start, check for port conflicts or missing dependencies in the server logs.

5.  Deploy LangGraph agents connected to each MCP server:

    ```terminal
    $ bash start_agents.sh
    ```

    One LangGraph agent is deployed per MCP server on ports 2024 through 2029 by default. Each agent connects to a single MCP server and provides the tool-calling interface that the pipeline uses for exploration and evaluation.

6.  Verify that all agents are running:

    ```terminal
    $ bash start_agents.sh --check
    ```

    The output shows the status of each agent. All agents must be in a running state before proceeding.

7.  Open the `generate.ipynb` notebook and configure the server and agent dictionaries to match your MCP server deployment.

    The notebook contains the following configuration dictionaries:

    -   `MCP_SERVERS`: Maps server names to MCP server URLs.
    -   `AGENT_URLS`: Maps server names to LangGraph agent URLs.
    -   `SERVER_DESCRIPTIONS`: Provides context-aware descriptions for each server that the pipeline uses during question generation.
8.  Run all cells in the `generate.ipynb` notebook to start the four-stage pipeline as described in the "MCP evaluation benchmark pipeline" documentation.

9.  To evaluate candidate models against the generated benchmarks, open the `evaluate.ipynb` notebook and configure the `MODEL_CONFIGS` dictionary:

    ```python
    MODEL_CONFIGS = {
        "<model_name_1>": {
            "api_base": "<model_endpoint_url_1>",
            "api_key": "<model_api_key_1>"
        },
        "<model_name_2>": {
            "api_base": "<model_endpoint_url_2>",
            "api_key": "<model_api_key_2>"
        }
    }
    ```

    where:

    `<model_name_1>`, `<model_name_2>`
    :   Specifies the name of each candidate model.

    `<model_endpoint_url_1>`, `<model_endpoint_url_2>`
    :   Specifies the OpenAI API-compatible endpoint URL for each model.

    `<model_api_key_1>`, `<model_api_key_2>`
    :   Specifies the API key for each model endpoint.

        Each candidate model is scored through the same LangGraph agent harness that was used for data generation. The underlying LLM is swapped by using the LangGraph configurable parameter, keeping the full agent stack identical.

10. Run the evaluation notebook cells to score each candidate model against the benchmarks.

    The evaluation produces the following results:

    -   Per-server scores that show how each model performs on each MCP server’s tools.
    -   LLM-as-judge scoring dimensions: task fulfillment, grounding, tool appropriateness, parameter accuracy, dependency awareness, parallelism and efficiency.
    -   Trace metrics: tool recall, tool precision, order match, and parameter match.
    -   Overall model rankings based on composite scores across all servers.

## Verification

-   Verify that the `benchmark_tasks.jsonl` file exists in the `sdg_hub/examples/agentic/mcp_distillation_evaluation` directory and contains records for each server:

    ```terminal
    $ wc -l benchmark_tasks.jsonl
    $ head -1 benchmark_tasks.jsonl | python3 -m json.tool
    ```

    Each record must contain the `server`, `question`, `expert_answer`, `expert_tools`, `expert_tool_trace`, `question_quality_rating`, and `completeness_rating` fields.

-   Verify that the `evaluation_results.jsonl` file contains scores for all configured models:

    ```terminal
    $ grep -c "<model_name>" evaluation_results.jsonl
    ```

    Replace `<model_name>` with the name of each candidate model to confirm that scores exist for every model.
