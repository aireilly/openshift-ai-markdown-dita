---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Feature Store {#new-feature-3-6-ga-governed-feature-access-for-ai-agents-with-feast-mcp}

Feature Store in Red Hat OpenShift AI 3.6 includes the following new features and enhancements.

Governed feature access for AI agents with Feast MCP
:   In Red Hat OpenShift AI 3.6, you can connect MCP-compatible AI agents to Feature Store through the Feast Model Context Protocol \(MCP\) server. Agents can retrieve online feature values, list feature views, and push feature data through MCP tools. The server uses Feast’s existing OpenID Connect \(OIDC\) and Kubernetes role-based access control \(RBAC\) model to authenticate requests and enforce feature access permissions.You can enable MCP through the FeatureStore custom resource and discover Feast MCP through the AI Hub MCP catalog. The Feast MCP container image is also included for disconnected installations.
