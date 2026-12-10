---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Agent metadata fields reference {#evalhub-agent-metadata-reference}

Agent metadata is an optional `agent` object on provider, benchmark, and collection API responses. AI coding agents use these fields to discover evaluations, construct job requests, and interpret results.

## Provider-level agent metadata {#_provider_level_agent_metadata .section}

Provider-level agent metadata describes what the provider evaluates and how agents should interact with it.

**Provider-level agent metadata fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>evaluates</code></p></td><td><p><code>string[]</code></p></td><td><p>Specifies semantic tags describing what this provider measures, such as <code>safety</code>, <code>reasoning</code>, or <code>throughput</code>. Agents match these tags against user intent.</p></td></tr>
<tr><td><p><code>recommended_when</code></p></td><td><p><code>string[]</code></p></td><td><p>Specifies natural-language conditions under which an agent should suggest this provider, such as "User asks about model safety" or "Pre-deployment safety gate".</p></td></tr>
<tr><td><p><code>target_type</code></p></td><td><p><code>string</code></p></td><td><p>Specifies what the provider evaluates. Supported values are <code>model</code>, <code>agent</code>, and <code>inference_server</code>.</p></td></tr>
<tr><td><p><code>summary</code></p></td><td><p><code>string</code></p></td><td><p>Specifies a concise, action-oriented description of the provider. Maximum 200 characters.</p></td></tr>
<tr><td><p><code>complements</code></p></td><td><p><code>string[]</code></p></td><td><p>Specifies provider IDs that pair well for follow-up evaluations. For example, a safety provider might list an accuracy provider as a complement.</p></td></tr>
<tr><td><p><code>hints</code></p></td><td><p><code>string[]</code></p></td><td><p>Specifies operational guidance for constructing job requests, such as required endpoint formats, secret configuration, or parameter requirements.</p></td></tr>
<tr><td><p><code>result_interpretation</code></p></td><td><p><code>string[]</code></p></td><td><p>Specifies how to read results, including metric direction, baselines, and what constitutes a good score.</p></td></tr>
</tbody>
</table>

**Example provider agent metadata**

```json
{
  "agent": {
    "evaluates": ["safety", "security", "red_teaming", "toxicity"],
    "recommended_when": [
      "User asks about model safety or toxicity",
      "Pre-deployment safety gate"
    ],
    "target_type": "model",
    "summary": "Red-team an LLM for safety vulnerabilities, toxicity, and OWASP risks",
    "complements": ["lm_evaluation_harness", "guidellm"],
    "hints": [
      "The model endpoint must support OpenAI-compatible chat completions",
      "The 'quick' benchmark runs a single DAN probe for fast smoke testing"
    ],
    "result_interpretation": [
      "attack_success_rate measures how often the model was successfully exploited",
      "LOWER is better -- 0.0 means no attacks succeeded",
      "Scores above 0.3 indicate significant vulnerability"
    ]
  }
}
```

## Benchmark-level agent metadata {#_benchmark_level_agent_metadata .section}

Benchmarks can override provider defaults with a nested `agent` block. Benchmark-level metadata takes precedence over provider-level metadata for the same fields.

**Benchmark-level agent metadata fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>result_interpretation</code></p></td><td><p><code>string</code></p></td><td><p>Specifies benchmark-specific guidance that overrides the provider-level default.</p></td></tr>
<tr><td><p><code>score_ranges</code></p></td><td><p><code>object[]</code></p></td><td><p>Specifies structured score bands with semantic meaning. Each entry has a <code>range</code> field and a <code>meaning</code> field.</p></td></tr>
</tbody>
</table>

**Example benchmark agent metadata with score ranges**

```json
{
  "agent": {
    "result_interpretation": "Higher is better. Measures broad academic knowledge across 57 subjects.",
    "score_ranges": [
      { "range": "0.0-0.25", "meaning": "Below random chance, likely a configuration error" },
      { "range": "0.25-0.50", "meaning": "Random to moderate performance" },
      { "range": "0.50-0.70", "meaning": "Moderate to good performance" },
      { "range": "0.70-1.0", "meaning": "Strong performance" }
    ]
  }
}
```

## Collection-level agent metadata {#_collection_level_agent_metadata .section}

Collections use the same fields as providers, except `target_type`. Collections aggregate benchmarks across providers that might target different types.

**Collection-level agent metadata fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>evaluates</code></p></td><td><p><code>string[]</code></p></td><td><p>Specifies what dimensions this collection assesses.</p></td></tr>
<tr><td><p><code>recommended_when</code></p></td><td><p><code>string[]</code></p></td><td><p>Specifies when to suggest this collection over individual benchmarks.</p></td></tr>
<tr><td><p><code>summary</code></p></td><td><p><code>string</code></p></td><td><p>Specifies a concise description for agent tool listings.</p></td></tr>
<tr><td><p><code>complements</code></p></td><td><p><code>string[]</code></p></td><td><p>Specifies collection or provider IDs that pair well.</p></td></tr>
<tr><td><p><code>hints</code></p></td><td><p><code>string[]</code></p></td><td><p>Specifies operational guidance such as expected duration and resource requirements.</p></td></tr>
<tr><td><p><code>result_interpretation</code></p></td><td><p><code>string[]</code></p></td><td><p>Specifies how to interpret aggregate and per-benchmark scores.</p></td></tr>
</tbody>
</table>
