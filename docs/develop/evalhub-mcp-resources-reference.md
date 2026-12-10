---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# EvalHub MCP resources reference {#evalhub-mcp-resources-reference}

EvalHub MCP resources give AI coding agents read-only access to providers, benchmarks, collections, evaluation jobs, and server information through `evalhub://` URIs. Resource responses use JSON.

**MCP resource URIs**

<table>
<thead>
<tr><th>URI</th><th>Example</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>evalhub://providers</code></p></td><td><p><code>evalhub://providers</code></p></td><td><p>Lists all registered evaluation providers with agent metadata.</p></td></tr>
<tr><td><p><code>evalhub://providers/&lt;provider_id&gt;</code></p></td><td><p><code>evalhub://providers/garak</code></p></td><td><p>Returns a single provider with benchmarks and agent metadata.</p></td></tr>
<tr><td><p><code>evalhub://benchmarks</code></p></td><td><p><code>evalhub://benchmarks</code></p></td><td><p>Lists all benchmarks across all providers.</p></td></tr>
<tr><td><p><code>evalhub://benchmarks/&lt;benchmark_id&gt;</code></p></td><td><p><code>evalhub://benchmarks/mmlu</code></p></td><td><p>Returns a single benchmark with provider and configuration details.</p></td></tr>
<tr><td><p><code>evalhub://benchmarks?label=&lt;tag&gt;</code></p></td><td><p><code>evalhub://benchmarks?label=safety</code></p></td><td><p>Lists benchmarks filtered by label. Supports multiple labels for AND filtering.</p></td></tr>
<tr><td><p><code>evalhub://collections</code></p></td><td><p><code>evalhub://collections</code></p></td><td><p>Lists all pre-defined benchmark collections.</p></td></tr>
<tr><td><p><code>evalhub://collections/&lt;collection_id&gt;</code></p></td><td><p><code>evalhub://collections/leaderboard-v2</code></p></td><td><p>Returns a collection with its full benchmark list and configuration.</p></td></tr>
<tr><td><p><code>evalhub://jobs</code></p></td><td><p><code>evalhub://jobs?status=running&amp;limit=10</code></p></td><td><p>Lists all evaluation jobs. Supports <code>limit</code>, <code>offset</code>, and <code>status</code> query parameters.</p></td></tr>
<tr><td><p><code>evalhub://jobs/&lt;job_id&gt;</code></p></td><td><p><code>evalhub://jobs/job-a1b2c3d4</code></p></td><td><p>Returns full job details including state, progress, and per-benchmark status.</p></td></tr>
<tr><td><p><code>evalhub://server/version</code></p></td><td><p><code>evalhub://server/version</code></p></td><td><p>Returns server version, build date, and runtime information.</p></td></tr>
</tbody>
</table>
