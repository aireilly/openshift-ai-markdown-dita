---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Safety considerations for MCP tool exploration {#safety-considerations-for-mcp-tool-exploration}

The evaluation benchmark pipeline actively invokes tools on your MCP servers during exploration. You must understand the implications of automated tool invocation before running the pipeline against your MCP servers.

## Active tool invocation risks {#_active_tool_invocation_risks .section}

Unlike approaches that only read tool schemas, the evaluation pipeline actively calls tools on the target MCP servers to discover data and behavioral patterns. This active exploration is necessary to produce grounded evaluation data, but it introduces the risk that tools with side effects can modify data or system state.

Automated tool exploration can invoke the following types of operations, which pose risks in production environments:

-   Database record creation, updates, or deletions
-   Notification triggers, such as sending emails or creating tickets
-   Infrastructure state modifications, such as scaling resources or changing configurations
-   Financial transactions or state-changing API calls

!!! important
    Always run the evaluation pipeline against development or staging MCP servers before using it against production systems.

## MCP tool annotations {#_mcp_tool_annotations .section}

The MCP protocol defines tool annotations that indicate tool behavior. You can use these annotations to identify tools that are safe for automated exploration.

`readOnlyHint`
:   Indicates that invoking the operation does not modify any state. Operations annotated with `readOnlyHint: true` are safe for automated exploration.

`destructiveHint`
:   Indicates that the operation can delete or permanently modify data. Operations annotated with `destructiveHint: true` require careful review before automated invocation.

`idempotentHint`
:   Indicates that invoking the operation multiple times with the same input produces the same result without additional side effects.

`openWorldHint`
:   Indicates that the operation interacts with external entities outside the server’s control.

Not all MCP servers provide these annotations. When annotations are absent, treat all tools as potentially side-effecting until you verify their behavior.

## Risk reduction practices for automated tool exploration {#_risk_reduction_practices_for_automated_tool_exploration .section}

Follow these practices to reduce risk during automated MCP tool exploration:

-   Always run the pipeline against development or staging MCP servers before using it against production systems.
-   Review the list of discovered tools in the generation notebook output before proceeding to question generation.
-   Exclude tools that create, update, or delete data unless your development environment is designed to handle automated modifications.
-   Use dedicated test data in your MCP servers so that pipeline-generated tool calls do not affect real business data.
-   Monitor MCP server logs during pipeline execution to detect unexpected state changes.

!!! note
    The pipeline does not implement pre-execution tool safety classification filtering. You are responsible for reviewing and scoping tools before running the pipeline.

## Credential security during tool exploration {#_credential_security_during_tool_exploration .section}

The pipeline requires credentials to access both the frontier LLM endpoint and your MCP servers. Handle these credentials securely by using environment variables loaded from `.env` files rather than hardcoding values in notebooks. For production deployments, use Kubernetes Secrets or the Connection API for credential management.
