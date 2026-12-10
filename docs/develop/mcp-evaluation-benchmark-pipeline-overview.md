---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# MCP evaluation benchmark pipeline {#mcp-evaluation-benchmark-pipeline-overview}

You can automatically generate tool-calling evaluation benchmark data from your custom Model Context Protocol \(MCP\) servers by using the Synthetic Data Generation \(SDG\) Hub evaluation pipeline.

The pipeline produces verified question-answer-tool-call triplets that you can use to measure model accuracy and agent reliability.

## Pipeline architecture {#_pipeline_architecture .section}

The evaluation data generation pipeline operates in four stages, building on the existing `AgentBlock` infrastructure that SDG Hub provides for connecting to already-deployed LangGraph agent endpoints that handle MCP server connectivity and tool invocation.

MCP exploration
:   The pipeline connects to your MCP servers, checks available tools using `tools/list`, discovers tool schemas with input and output types, and actively invokes tools by using a frontier LLM, a highly advanced and large-scale LLM, to discover real data and behavioral patterns. This produces evaluation data grounded in tool usage. The exploration stage captures tool dependencies and multi-step interaction patterns, for example, when tool A returns IDs that tool B requires.

Question generation
:   By using the exploration results, the pipeline generates evaluation questions at configurable complexity levels. The `num_samples` parameter directly controls how many tools each generated scenario must use: 2 for simple scenarios, 4 for moderate multi-tool sequences, and 8 for complex tool-chaining tasks. If a server has fewer tools than the `num_samples` value, the pipeline automatically skips that complexity level for that server.

Ground truth generation
:   For each generated question, the pipeline executes the expected tool-call sequence against the MCP server by using a frontier LLM to capture verified ground truth answers. This produces triplets that consist of a question, the expert tool trace with name, input, and output for each tool call, and the expert answer. The frontier LLM orchestrates the tool calls through a LangGraph agent, and the pipeline records both the raw tool responses and the synthesized answer.

Quality validation
:   The pipeline applies a two-tier quality validation approach that combines trace metrics for objective tool-call correctness with LLM-as-judge scoring. The judge evaluates each example across six dimensions: task fulfillment, grounding, tool appropriateness, parameter accuracy, dependency awareness, and parallelism and efficiency. Examples that fail quality thresholds are automatically filtered out.

## Agent architecture and model swapping {#_agent_architecture_and_model_swapping .section}

A key architectural feature of the pipeline is that the same LangGraph agent is used for both data generation and evaluation. During data generation, the agent uses a frontier model as the teacher to produce high quality tool traces. During evaluation, the underlying LLM is swapped to a candidate model by using the LangGraph configurable parameter, while the full agent stack, including tools, guardrails, and orchestration, remains identical. This approach ensures that evaluation scores reflect the candidate model’s tool-calling accuracy in isolation, without introducing variables from differences in agent configuration.

## Relationship to MCP server Distillation {#_relationship_to_mcp_server_distillation .section}

The evaluation pipeline extends the MCP Server Distillation capability that generates training data from custom MCP servers. Both capabilities share the same `AgentBlock` infrastructure and LangGraph connector, but serve different purposes.

An example workflow is to generate training data with MCP Server Distillation, fine-tune a model on that data, and then generate evaluation benchmarks with this pipeline to validate the fine-tuned model’s performance before production deployment.

## SDG Hub components {#_sdg_hub_components .section}

The evaluation pipeline uses several SDG Hub components.

Flows
:   The MCP Server Distillation flow is a 23-block pipeline that handles MCP exploration, question generation, and ground truth generation. The Agent Tool-Use Evaluation flow is a 4-block pipeline that scores candidate models against the generated benchmarks.

Blocks
:   The pipeline uses `AgentBlock` to connect to already-deployed LangGraph agent endpoints that handle MCP server connectivity and tool invocation, and `AgentResponseExtractorBlock` to parse agent responses into structured evaluation data.

LangGraph connector
:   The Agent Connector Framework provides the standardized integration layer between SDG Hub and LangGraph agents, handling tool-specific communication and async orchestration.

## Data sovereignty {#_data_sovereignty .section}

The default pipeline configuration uses external OpenAI endpoints for the teacher and judge models. MCP server data and generated evaluation datasets remain within your infrastructure, but LLM inference requests are sent to the configured model endpoints.

You can achieve full data sovereignty by replacing the default external endpoints with on-platform options:

-   The frontier LLM endpoint is configurable. You can use on-platform options such as KServe-served models or Models-as-a-Service instead of external OpenAI endpoints.
-   MCP servers run locally within your infrastructure. Tool exploration data and generated evaluation datasets remain in your storage, whether local filesystem, S3, or a `PersistentVolumeClaim` \(PVC\).
-   No external evaluation services are connected during pipeline execution. The only external traffic is to the configured LLM endpoints.

## Additional resources

-   [Generate synthetic data](generate-synthetic-data.md)
