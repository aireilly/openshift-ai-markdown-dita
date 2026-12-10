---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Agent-discoverable evaluations {#evalhub-agent-discoverable-evaluations-overview}

EvalHub embeds structured agent metadata on providers, benchmarks, and collections so that AI coding agents can discover the right evaluation, construct valid job requests, and interpret results without hard-coded provider lists or deep API knowledge.

Agent metadata is optional and backwards-compatible. Built-in providers include agent metadata by default. Custom providers can add agent metadata to make their evaluations discoverable by AI agents.

## AI coding agents workflow {#_ai_coding_agents_workflow .section}

AI coding agents that work with EvalHub follow a three-step workflow:

1.  **Discover**. The agent matches user intent to `evaluates` tags and `recommended_when` conditions on providers and collections. For example, when you ask "Is my model safe for production?", the agent finds providers where `evaluates` includes `safety`.
2.  **Execute**. The agent reads `hints` before submitting a job. Hints provide operational guidance such as required endpoint formats, expected benchmark duration, and parameter requirements.
3.  **Interpret**. After the job completes, the agent uses `result_interpretation` guidance and benchmark `score_ranges` to explain what the scores mean. For example, an agent can explain that an `attack_success_rate` of 0.15 is acceptable because scores above 0.3 indicate significant vulnerability.

The MCP server exposes this workflow through tools such as `discover_providers`, `submit_evaluation`, and `get_job_status`. Agent skills provide the same workflow through Python scripts when MCP is not connected.

## Where you can find agent metadata {#_where_you_can_find_agent_metadata .section}

Agent metadata is returned as an optional `agent` object on existing API responses, not through a dedicated discovery endpoint. The following API routes include agent metadata:

`GET /api/v1/evaluations/providers`
:   Returns the `agent` object on each provider, with nested `agent` objects on benchmarks.

`GET /api/v1/evaluations/providers/{id}`
:   Returns a single provider with agent metadata.

`GET /api/v1/evaluations/collections`
:   Returns the `agent` object on each collection when configured.

`GET /api/v1/evaluations/collections/{id}`
:   Returns a single collection with agent metadata.

Through the MCP server, the `discover_providers` tool and `evalhub://providers` resource both return agent metadata. Through agent skills, the `evalhub_providers.py --agent` and `evalhub_collections.py --agent` scripts return the same metadata.

## Agent skills and MCP {#_agent_skills_and_mcp .section}

Agent skills and MCP are two ways for AI coding agents to interact with EvalHub. Both consume the same agent metadata.

**Agent skills and MCP comparison**

<table>
<thead>
<tr><th>Capability</th><th>MCP server</th><th>Agent skills</th></tr>
</thead>
<tbody>
<tr><td><p>Discovery</p></td><td><p><code>discover_providers</code> tool or <code>evalhub://providers</code> resource</p></td><td><p><code>evalhub_providers.py --agent</code> script</p></td></tr>
<tr><td><p>Job submission</p></td><td><p><code>submit_evaluation</code> tool</p></td><td><p><code>evalhub_eval.py</code> script</p></td></tr>
<tr><td><p>Job monitoring</p></td><td><p><code>get_job_status</code> tool</p></td><td><p><code>evalhub_status.py --wait</code> script</p></td></tr>
<tr><td><p>Guided workflows</p></td><td><p><code>edd_workflow</code> prompt</p></td><td><p>Evaluation-driven development references in skill documentation</p></td></tr>
<tr><td><p>Setup</p></td><td><p><code>claude mcp add</code> or IDE MCP configuration</p></td><td><p><code>make install-all</code> or Claude Code plugin marketplace</p></td></tr>
</tbody>
</table>

Use MCP when the EvalHub MCP server is deployed and connected to your AI coding agent. Use agent skills when MCP is unavailable, for CI scripts, or when you need direct REST access through the Python SDK.

## Collections and individual benchmarks {#_collections_and_individual_benchmarks .section}

When an AI agent discovers evaluations, it can recommend either a collection or individual benchmarks based on user intent.

**When to use collections or individual benchmarks**

<table>
<thead>
<tr><th>Use case</th><th>Recommendation</th></tr>
</thead>
<tbody>
<tr><td><p>Broad evaluation intent such as "evaluate safety"</p></td><td><p>Use a collection. Collections provide curated benchmark weights and pass thresholds.</p></td></tr>
<tr><td><p>A specific named benchmark such as "run MMLU"</p></td><td><p>Use an individual benchmark.</p></td></tr>
<tr><td><p>Pre-deployment quality gate</p></td><td><p>Use a collection for comprehensive coverage, or a targeted provider such as Garak for red-teaming.</p></td></tr>
<tr><td><p>Fast iteration during development</p></td><td><p>Use a single benchmark with limited examples. Check provider <code>hints</code> for fast-run options.</p></td></tr>
</tbody>
</table>

## Additional resources

-   [Agent metadata fields reference](evalhub-agent-metadata-reference.md)
-   [Install the EvalHub agent skills plugin](evalhub-install-agent-skills.md)
-   [EvalHub MCP tools reference](evalhub-mcp-tools-reference.md)
