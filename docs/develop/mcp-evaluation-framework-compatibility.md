---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# MCP evaluation framework compatibility {#mcp-evaluation-framework-compatibility}

You can integrate the evaluation benchmark output with external evaluation frameworks to extend your model validation workflow. Each framework has specific requirements for consuming the pipeline’s JSONL output.

**`lm-evaluation-harness` integration**

The `lm-evaluation-harness` framework does not natively support tool-calling evaluation. To evaluate models with the generated benchmark data set, you must create a custom task YAML definition that uses the `local-completions` backend.

The custom task YAML defines how lm-eval reads the `benchmark_tasks.jsonl` file, extracts the question and ground truth fields, and scores model responses. Because tool-calling requires structured function-call output rather than simple text completion, the task definition must include custom processing logic to parse and compare tool traces.

**EvalHub integration**

EvalHub collections are structured benchmark configurations loaded through YAML or ConfigMap. The evaluation pipeline output is not directly importable into EvalHub without a custom adapter.

To use the generated benchmarks with EvalHub, you must create an adapter that transforms the `benchmark_tasks.jsonl` format into a benchmark configuration that an EvalHub provider can process. The adapter must:

-   Define a custom EvalHub provider that understands tool-calling evaluation tasks
-   Map the benchmark task fields such as `question`, `expert_tools`, and `expert_tool_trace` to the provider’s expected input format
-   Register the provider and benchmark configuration with the EvalHub server

For more information about EvalHub providers and collections, see.

**mcp-bench alignment**

The six LLM-as-judge scoring dimensions used by the SDG Hub evaluation pipeline align with the two-tier evaluation framework used by mcp-bench. Both frameworks combine programmatic tool-trace comparison with LLM-as-judge scoring across similar quality dimensions.

In initial validation testing, the SDG Hub pipeline achieved a rank correlation of 1.000 against mcp-bench across 7 models on 111 tasks. This correlation means that the pipeline produces model rankings that are consistent with the mcp-bench reference implementation for the tested configuration. Correlation might vary with different model sets, task compositions, or MCP server configurations.

The key difference between the SDG Hub pipeline and mcp-bench is that the SDG Hub pipeline generates evaluation data from your custom MCP servers, while mcp-bench provides a fixed benchmark suite. You can use the SDG Hub pipeline to produce domain-specific benchmarks for your tools, and compare the resulting model rankings against mcp-bench rankings as a validation baseline.

<related-links>
&#10;    <link format="markdown" href="evalhub-overview.md" scope="local"/>&#10;  
</related-links>
