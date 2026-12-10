---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# NeMo Guardrails integration with MCP gateway for agent tool-call enforcement {#nemo-guardrails-mcp-gateway-integration-overview}

Integrate NeMo Guardrails with the MCP gateway to enforce guardrails on agent tool calls at the gateway layer. This protects against PII leakage, prompt injection, and content safety violations without implementing guardrails in each agent application.

!!! important
    NeMo Guardrails integration with MCP gateway is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

!!! important
    The cluster administrator must install the MCP gateway Operator as an external prerequisite before you configure this integration.

The MCP gateway routes agent tool calls from AI agents to backend tool servers by using the Model Context Protocol \(MCP\). When you integrate NeMo Guardrails with the MCP gateway, agent tool call traffic passes through guardrail enforcement before reaching the backend tool servers. This approach centralizes guardrail enforcement at the infrastructure level, so that all agents that use the gateway benefit from the same safety policies.

You can deploy NeMo Guardrails in a standalone mode for MCP gateway integration, without the full TrustyAI observability and explainability stack. This standalone deployment reduces resource overhead and operational complexity when your primary goal is guardrail enforcement on agent tool calls.

**Architecture and discovery mechanism**

When you configure the `NemoGuardrails` custom resource \(CR\) with an `mcpGateway` field, the TrustyAI operator performs the following actions during reconciliation:

MCP gateway discovery
:   The operator searches for `MCPGatewayExtension` resources in the specified namespace. Each `MCPGatewayExtension` resource contains a `targetRef` field that points to a Kubernetes Gateway resource. The operator resolves this reference to identify the target gateway.

BBR plugin detection
:   The operator scans EnvoyFilter resources in the gateway namespace for the *Inference Payload Processing \(IPP\)*`ext_proc` filter, identified by the sub-filter name envoy.filters.http.ext\_proc.bbr.

    IPP contains several Body-Based Routing \(BBR\) plugins, including `nemo-request-guard` and `nemo-response-guard`, which are external processing filters that intercept traffic flowing through the gateway and route it to the NeMo Guardrails service for enforcement.

EnvoyFilter auto-provisioning
:   When both the MCP gateway and the BBR plugin are detected, the operator creates an `EnvoyFilter` resource named `mcp-sse-strip` in the gateway namespace. This filter converts MCP server responses from server-sent events \(SSE\) format to JSON, which is required by NeMo Guardrails for guardrail processing.

    The filter is inserted immediately after the BBR `ext_proc` filter in the Envoy filter chain.

**Discovery modes**

The operator supports two discovery modes:

Named gateway lookup
:   When you specify both `name` and `namespace` in the `mcpGateway` configuration, the operator searches for an `MCPGatewayExtension` resource whose `targetRef.name` matches the specified name. This mode provides explicit control over which gateway receives guardrail enforcement.

Zero-config auto-discovery
:   When you specify only `namespace` and omit `name`, the operator uses the first `MCPGatewayExtension` resource found in that namespace. This mode simplifies configuration in environments with a single MCP gateway.

**Lifecycle management**

The operator manages the `mcp-sse-strip``EnvoyFilter` throughout its lifecycle:

-   **Auto-creation**: The `EnvoyFilter` is created when both the MCP gateway and BBR plugin are detected.
-   **Auto-patching**: If the gateway name changes, the operator patches the `EnvoyFilter` workload selector to target the new gateway.
-   **Auto-deletion**: If you remove the `mcpGateway` field from the CR, or if either prerequisite is no longer detected, the operator deletes the `EnvoyFilter`.
-   **Retry behavior**: If the MCP gateway or BBR plugin is not yet available, the operator retries discovery every 30 seconds.

**Status reporting**

After each reconciliation cycle, the operator updates the `NemoGuardrails` CR status with information about the discovery results. You can inspect the `status.mcpGateway` and `status.bbrPlugin` fields to verify that the integration is working correctly and to troubleshoot discovery failures.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Install the MCP gateway Operator](../configure/install-mcp-gateway-operator.md)
-   [Configure NeMo Guardrails to enforce guardrails on MCP gateway agent tool calls](configure-nemo-guardrails-to-enforce-guardrails-on-mcp-gateway-agent-tool-calls.md)
-   [NeMo Guardrails custom resource configuration reference](nemo-guardrails-custom-resource-configuration-reference.md)
-   [MCPGatewayExtension CRD Reference](https://docs.kuadrant.io/dev/mcp-gateway/docs/reference/mcpgatewayextension/)
-   [Connectivity for agentic AI applications with the Model Context Protocol gateway](https://docs.redhat.com/en/documentation/red_hat_connectivity_link/1.4/html/mcp_gateway/index)
-   [Inference Payload Processing \(IPP\)](https://github.com/opendatahub-io/ai-gateway-payload-processing/tree/main)
-   [MCP Gateway](https://github.com/Kuadrant/mcp-gateway)
