---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MCP Lifecycle Operator Technology Preview limitations {#mcp-lifecycle-operator-tech-preview-limitations}

!!! important
    MCP Lifecycle Operator is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

The MCP Lifecycle Operator in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> has the following limitations.

<table>
<thead>
<tr><th>Limitation</th><th>Details</th></tr>
</thead>
<tbody>
<tr><td><p>No backward compatibility for the Custom Resource Definition (CRD) API</p></td><td><p>The <code>MCPServer</code> custom resource API version is <code>v1alpha1</code>. Red Hat makes no backwards compatibility commitment for this release. CRD types and fields can change in a future release without a migration path.</p></td></tr>
<tr><td><p>Single-cluster deployment only</p></td><td><p>The operator manages MCP servers within a single Red Hat OpenShift AI cluster. Multi-cluster MCP server management is not validated.</p></td></tr>
<tr><td><p>No governance or policy enforcement</p></td><td><p>Rate limiting, access control, and policy enforcement for MCP servers are not included.</p></td></tr>
<tr><td><p>Dashboard UI requires feature flag</p></td><td><p>MCP lifecycle features in the Red Hat OpenShift AI dashboard are gated by the <code>mcpCatalog</code> feature flag in the <code>OdhDashboardConfig</code> custom resource. A cluster administrator must enable the flag before the MCP Catalog deploy action is available to users.</p></td></tr>
<tr><td><p>MCP Gateway Operator is a separate installation</p></td><td><p>The MCP Gateway Operator, which provides centralized routing and access control for MCP servers, is not automatically installed when you enable the MCP Lifecycle Operator. If your deployment requires MCP server routing through the gateway, you must install the MCP Gateway Operator separately.</p></td></tr>
<tr><td><p>Disconnected environment image mirroring</p></td><td><p>The MCP Lifecycle Operator image is included in the Red Hat OpenShift AI operator catalog <code>relatedImages</code> for OLM-based air-gapped mirroring and requires no extra mirroring steps. However, individual MCP server images available in the catalog might require additional mirroring steps in disconnected environments. Consult each server’s metadata for image references.</p></td></tr>
</tbody>
</table>
