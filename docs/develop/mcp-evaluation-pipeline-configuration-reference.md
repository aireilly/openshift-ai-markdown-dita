---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MCP evaluation pipeline configuration options {#mcp-evaluation-pipeline-configuration-reference}

You can configure the MCP evaluation benchmark pipeline by using environment variables, notebook dictionaries, and startup script flags. The following tables describe all available configuration options.

**Environment variables**

**Environment variables for the evaluation pipeline**

<table>
<thead>
<tr><th>Variable</th><th>Required</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>OPENAI_API_KEY</code></p></td><td><p>Yes</p></td><td><p>None</p></td><td><p>Specifies the API key for the frontier LLM endpoint used by the teacher and judge models.</p></td></tr>
<tr><td><p><code>TEACHER_MODEL</code></p></td><td><p>No</p></td><td><p><code>openai/gpt-5.2</code></p></td><td><p>Specifies the frontier model used for question generation and ground truth creation.</p></td></tr>
<tr><td><p><code>JUDGE_MODEL</code></p></td><td><p>No</p></td><td><p><code>openai/gpt-4o</code></p></td><td><p>Specifies the model used for LLM-as-judge quality scoring during evaluation. Compatible alternatives include <code>openai/gpt-5.2</code> and <code>openai/gpt-5-mini</code>. The <code>openai/</code> prefix is required.</p></td></tr>
<tr><td><p><code>LANGGRAPH_API_KEY</code></p></td><td><p>No</p></td><td><p>None</p></td><td><p>Specifies the API key for authenticating with LangGraph agent endpoints, if your agents require authentication.</p></td></tr>
</tbody>
</table>

**Notebook configuration dictionaries**

The generation and evaluation notebooks contain configuration dictionaries that you must update to match your MCP server deployment.

**Configuration dictionaries in the generation notebook**

<table>
<thead>
<tr><th>Dictionary</th><th>Notebook</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>MCP_SERVERS</code></p></td><td><p><code>generate.ipynb</code></p></td><td><p>Maps server names to MCP server streamable HTTP URLs. For example, <code>{"my_server": "http://localhost:8001"}</code>.</p></td></tr>
<tr><td><p><code>AGENT_URLS</code></p></td><td><p><code>generate.ipynb</code></p></td><td><p>Maps server names to LangGraph agent URLs. For example, <code>{"my_server": "http://localhost:2024"}</code>.</p></td></tr>
<tr><td><p><code>SERVER_DESCRIPTIONS</code></p></td><td><p><code>generate.ipynb</code></p></td><td><p>Provides a natural language description for each MCP server. The pipeline uses these descriptions to generate contextually relevant evaluation questions.</p></td></tr>
<tr><td><p><code>NUM_SAMPLES_LEVELS</code></p></td><td><p><code>generate.ipynb</code></p></td><td><p>Defines the complexity levels for question generation as a list of integers. The default is <code>[2, 4, 8]</code>.</p></td></tr>
<tr><td><p><code>MODEL_CONFIGS</code></p></td><td><p><code>evaluate.ipynb</code></p></td><td><p>Maps candidate model names to their endpoint configuration, including <code>api_base</code> and <code>api_key</code> fields. Each entry defines a model to evaluate against the generated benchmarks.</p></td></tr>
</tbody>
</table>

**Complexity levels**

The `NUM_SAMPLES_LEVELS` configuration controls the complexity of generated evaluation questions. Each value in the list represents the number of tools the pipeline attempts to incorporate into a single evaluation question.

**Complexity level mapping**

<table>
<thead>
<tr><th><code>num_samples</code> value</th><th>Complexity</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>2</p></td><td><p>Simple</p></td><td><p>Generates questions that require one or two tool calls to answer.</p></td></tr>
<tr><td><p>4</p></td><td><p>Moderate</p></td><td><p>Generates questions that require two to three tools in sequence, with output from one tool informing the input to the next.</p></td></tr>
<tr><td><p>8</p></td><td><p>Complex</p></td><td><p>Generates questions that require multi-step tool chaining across many tools, testing dependency awareness and planning.</p></td></tr>
</tbody>
</table>

If a server has fewer tools than the `num_samples` value, that complexity level is automatically skipped for that server. You can customize these levels by modifying the `NUM_SAMPLES_LEVELS` list.

The `num_samples` value is passed to the `sample_tools` block through the `runtime_params` syntax in the SDG Hub flow.

**SDG Hub flow names**

**Flows used by the evaluation pipeline**

<table>
<thead>
<tr><th>Flow name</th><th>Block count</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td><p>MCP Server Distillation</p></td><td><p>23</p></td><td><p>Handles MCP exploration, question generation, and ground truth generation.</p></td></tr>
<tr><td><p>Agent Tool-Use Evaluation</p></td><td><p>4</p></td><td><p>Scores candidate models against the generated benchmarks by using LLM-as-judge and programmatic metrics.</p></td></tr>
</tbody>
</table>

**Default port assignments**

**Default port assignments for MCP servers and LangGraph agents**

<table>
<thead>
<tr><th>Component</th><th>Port range</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>MCP servers</p></td><td><p>8001-8006</p></td><td><p>Default ports for the example MCP servers started by <code>start_servers.sh</code>.</p></td></tr>
<tr><td><p>LangGraph agents</p></td><td><p>2024-2029</p></td><td><p>Default ports for the LangGraph agents started by <code>start_agents.sh</code>. Each agent connects to the MCP server with the corresponding index.</p></td></tr>
</tbody>
</table>

## Startup script options {#_startup_script_options .section}

The `start_servers.sh` and `start_agents.sh` scripts manage MCP server and LangGraph agent lifecycle.

**Startup script flags**

<table>
<thead>
<tr><th>Flag</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>No flags</p></td><td><p>Starts all MCP servers or LangGraph agents in the background.</p></td></tr>
<tr><td><p><code>--check</code></p></td><td><p>Checks the status of running servers or agents and reports which are healthy.</p></td></tr>
<tr><td><p><code>--stop</code></p></td><td><p>Stops all running servers or agents.</p></td></tr>
</tbody>
</table>

**Caching behavior**

The pipeline caches results per server during generation. If you run the generation notebook again, servers that already have cached results are automatically skipped.

To force regeneration for a specific server, delete the cached output files for that server from the output directory before re-running the notebook.

**Runtime parameters**

**Additional runtime parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Timeout</p></td><td><p>300 seconds</p></td><td><p>Specifies the maximum time to wait for a single tool invocation or LLM call before timing out. Increase this value if your MCP servers have high-latency tools.</p></td></tr>
</tbody>
</table>
