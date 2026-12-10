---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure MCP server management {#header-rhoai-3-configure-mcp-server-management}

Configure MCP server management by installing the MCP gateway Operator and enabling MCP server lifecycle management.

Before you can deploy and manage MCP servers in Red Hat OpenShift AI, a cluster administrator must install and configure the MCP gateway Operator as an external dependency.

The MCP gateway Operator is an optional external component that provides a governed entry point for Model Context Protocol \(MCP\) traffic between AI agents and backend tool servers in OpenShift AI agentic workflows.

Multiple MCP servers can be registered behind a single governance boundary by using `MCPServerRegistration` resources, which enables agents to discover and access tools from multiple servers through a single gateway endpoint.

A cluster administrator must install and manage this operator independently from the OpenShift AI operator lifecycle.

!!! important
    MCP gateway Operator integration is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

The MCP gateway Operator is part of Red Hat Connectivity Link \(RHCL\). OpenShift AI does not autoinstall or manage the MCP gateway Operator. Cluster administrators are responsible for installing, configuring, and upgrading the operator as part of their cluster infrastructure.

## OpenShift AI components that require the MCP gateway {#_openshift_ai_components_that_require_the_mcp_gateway .section}

The following OpenShift AI components interact with the MCP gateway and require the operator to be installed:

-   **NeMo Guardrails MCP gateway integration**: When you configure the `NemoGuardrails` custom resource with an `mcpGateway` field, the TrustyAI operator discovers the gateway by searching for `MCPGatewayExtension` resources and auto-provisions an `mcp-sse-strip` EnvoyFilter for server-sent events \(SSE\) to JSON conversion.
-   **Agentic Starter Kits with MCP gateway routing**: Agentic Starter Kits that are configured to route agent MCP traffic through the gateway rather than using ConfigMap-based MCP server configuration.

## Gateways comparison {#_gateways_comparison .section}

The MCP gateway is a distinct component from the OpenShift AI-managed model inference gateways. Use the following table to identify which gateway serves each traffic type.

**Gateway types in OpenShift AI**

<table>
<thead>
<tr><th>Gateway</th><th>Purpose</th><th>CRD or resource</th></tr>
</thead>
<tbody>
<tr><td><p>MCP gateway</p></td><td><p>Routes MCP protocol traffic from AI agents to MCP tool servers and enforces authentication and authorization</p></td><td><p><code>MCPGatewayExtension</code>, <code>MCPServerRegistration</code>, <code>MCPVirtualServer</code> (apiVersion: <code>mcp.kuadrant.io/v1alpha1</code>)</p></td></tr>
<tr><td><p>data-science-gateway</p></td><td><p>Routes HTTP and gRPC inference requests to model serving endpoints</p></td><td><p>Gateway API resource, managed by the OpenShift AI operator</p></td></tr>
<tr><td><p>maas-default-gateway</p></td><td><p>Routes inference requests through the Models as a Service component</p></td><td><p>Gateway API resource, managed by the OpenShift AI operator</p></td></tr>
</tbody>
</table>

## Lifecycle responsibility {#_lifecycle_responsibility .section}

Your lifecycle responsibilities include:

-   Installing the MCP gateway Operator from the OpenShift software catalog.
-   Configuring authentication policies and Kubernetes Secrets required by the integration.
-   Upgrading the MCP gateway Operator independently from the OpenShift AI upgrade cycle.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Install the MCP gateway Operator](install-mcp-gateway-operator.md)
-   [Connectivity for agentic AI applications with the Model Context Protocol gateway](https://docs.redhat.com/en/documentation/red_hat_connectivity_link/1.4/html/mcp_gateway/index)
