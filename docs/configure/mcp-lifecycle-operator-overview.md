---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# MCP Lifecycle Operator {#mcp-lifecycle-operator-overview}

!!! important
    MCP Lifecycle Operator is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

The MCP Lifecycle Operator is a component in Red Hat OpenShift AI that manages the deployment and lifecycle of Model Context Protocol \(MCP\) servers. When enabled, it provides the runtime backend so that developers can deploy MCP servers directly from the AI Hub MCP Catalog without writing Kubernetes manifests or sourcing container images manually.

The MCP Lifecycle Operator is the cluster-level controller managed by the Red Hat OpenShift AI Operator through the `DataScienceCluster` custom resource. It watches for `MCPServer` custom resources and coordinates the overall deployment lifecycle by automatically provisioning the required Deployments, Services, NetworkPolicies, and cluster-internal URLs for service discovery.

## Component controller pattern {#component-controller-pattern .section}

The MCP Lifecycle Operator follows the same component controller pattern as other optional Red Hat OpenShift AI components such as `MLflowOperator`, `FeastOperator`, and Open GenAI Stack \(OGX\). You manage the operator by setting the `managementState` field in the `DataScienceCluster` custom resource.

The `mcplifecycleoperator` component defaults to `Removed` in the `DataScienceCluster` for Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/>. You must explicitly set `managementState` to `Managed` to enable MCP server deployment on your cluster.

## Relationship to the AI Hub MCP Catalog {#relationship-to-the-ai-hub-mcp-catalog .section}

The AI Hub MCP Catalog provides the discovery and deployment interface for MCP servers. The catalog UI is a federated plugin in the Red Hat OpenShift AI dashboard and is pre-loaded with MCP servers from Red Hat, technology partners, and the open source community.

The MCP Lifecycle Operator provides the deployment runtime backend for the catalog. Without the operator enabled, the deploy action in the catalog UI is unavailable. After you enable the operator, developers in your team can browse the catalog and deploy MCP servers to their namespaces without additional configuration.

A separate `model-metadata-collection` data container provides the catalog metadata for MCP server discovery.

## Relationship to the MCP Gateway Operator {#relationship-to-the-mcp-gateway-operator .section}

The MCP Gateway Operator is a separate component that provides routing and security for MCP servers at the gateway layer. It is not part of the Red Hat OpenShift AI Operator distribution and is not automatically installed when you enable the MCP Lifecycle Operator.

If your MCP server deployment scenarios require centralized routing or access control through the MCP Gateway, install the MCP Gateway Operator separately before enabling MCP server deployments.

!!! note
    Not all MCP server deployment scenarios require the MCP Gateway Operator.

## Distinction from the RHOAI MCP server {#distinction-from-the-rhoai-mcp-server .section}

The MCP Lifecycle Operator is a Kubernetes operator for running MCP servers as native workloads on OpenShift. It is not itself an MCP server.

`rhoai-mcp`
:   An MCP server that enables MCP-compatible AI coding agents, such as Claude Code, to interact with Red Hat OpenShift AI itself. It provides tools for model recommendation, project management, and Kubernetes manifest generation.

MCP Lifecycle Operator
:   A Kubernetes operator that deploys and manages MCP servers as native workloads on OpenShift.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
