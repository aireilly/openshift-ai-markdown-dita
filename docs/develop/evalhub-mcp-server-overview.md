---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# EvalHub MCP server overview {#evalhub-mcp-server-overview}

The EvalHub Model Context Protocol \(MCP\) server connects AI coding agents to EvalHub so that they can discover benchmarks, submit evaluations, and monitor evaluation jobs through Model Context Protocol.

Compatible MCP clients such as Claude Code, VS Code with GitHub Copilot, and Cursor can connect to the server and interact with the EvalHub service.

The MCP server is distributed as a standalone binary and as a container image managed by the TrustyAI Operator. When deployed on OpenShift AI, the TrustyAI Operator manages the MCP server lifecycle as part of the EvalHub custom resource.

## MCP server capabilities {#_mcp_server_capabilities .section}

The MCP server provides the following capability types:

Tools
:   Callable functions that AI agents invoke to perform actions. EvalHub provides tools for discovering evaluation providers, submitting evaluation jobs, monitoring job status, and cancelling jobs.

Resources
:   Read-only data that AI agents can browse by using the `evalhub://` URI scheme. Resources include providers, benchmarks, collections, and jobs. Agents use resources for catalog browsing without modifying server state.

Prompts
:   Guided workflow templates that structure multi-step evaluation tasks. EvalHub provides prompts for step-by-step model evaluation, run comparison, and evaluation-driven development \(EDD\).

Agent skills
:   A plugin for AI coding agents that provides the same discovery and job management capabilities as the MCP server through Python scripts. Use agent skills when MCP is not connected, for CI pipelines, or when you need direct REST access through the Python SDK.

## EvalHub MCP server transport modes {#_evalhub_mcp_server_transport_modes .section}

The MCP server supports the following transport modes:

`stdio`
:   Communicates over standard input and output using JSON-RPC. Use this mode when the MCP client launches the server as a local child process, such as in Claude Code or VS Code.

`http`
:   Communicates over Streamable HTTP. Use this mode when the MCP server runs remotely or when multiple clients share a single server instance. The server exposes a health endpoint at `GET /health`.

## Typical workflow with the MCP server {#_typical_workflow_with_the_mcp_server .section}

A typical EvalHub MCP workflow includes the following stages:

1.  Deploy the EvalHub MCP server and configure an MCP client, such as your AI coding agent, to connect to it.
2.  Ask the AI coding agent to identify evaluation providers that match your evaluation goal.

    For example, you can enter the following prompt in your AI coding agent:

    ```
    What providers can evaluate my model for safety?
    ```

    Your agent calls `discover_providers` and returns providers filtered by target type and capability tags.

3.  Ask the agent to submit an evaluation for your model endpoint.

    For example, you can enter the following prompt in your AI coding agent:

    ```
    Run a quick safety scan on my model at http://vllm:8000/v1.
    ```

    Your agent calls `submit_evaluation` and uses the built-in `evaluate_model` prompt to walk you through the evaluation steps.

4.  Request progress updates while the evaluation job runs.

    The agent calls `get_job_status` repeatedly. When done, it uses `result_interpretation` metadata to explain the results.

5.  Ask the agent to compare results from multiple evaluation runs.

    For example, you can enter the following prompt in your AI coding agent:

    ```
    Compare the safety results from last week's run with today's run.
    ```

    The agent uses the `compare_runs` prompt to fetch both jobs, compare the metrics, and summarize what changed.


## Additional resources

-   [EvalHub MCP tools reference](evalhub-mcp-tools-reference.md)
-   [EvalHub MCP resources reference](evalhub-mcp-resources-reference.md)
-   [EvalHub MCP prompts reference](evalhub-mcp-prompts-reference.md)
-   [Install the EvalHub agent skills plugin](evalhub-install-agent-skills.md)
