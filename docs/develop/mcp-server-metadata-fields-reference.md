---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MCP server status and details {#mcp-server-metadata-fields-reference}

The AI asset endpoints page and the gen AI playground show different information for each Model Context Protocol \(MCP\) server. Use this reference to interpret what each view shows.

!!! important
    This feature is currently available in Red Hat OpenShift AI 3.6 as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see the *Technology Preview Features Support Scope* article in the Additional resources section.

**MCP table on the AI asset endpoints page**

<table>
<thead>
<tr><th>Column</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td>Name</td><td>The server name. The server description appears under the name.</td></tr>
<tr><td>Status</td><td><p>A live connection check from your browser:</p><ul><li><p><b>Ready</b>: connected.</p></li><li><p><b>Token Required</b>: the server returned HTTP 400, 401, or 403.</p></li><li><p><b>Error</b>: HTTP 404, an HTTP 5xx error, or a timeout.</p></li><li><p><b>Unknown</b>: the check gave no result.</p></li></ul><p>A spinner shows while the check runs, and the tooltip shows details such as the connection time. The status does not show the registry lifecycle state.</p></td></tr>
<tr><td>Access details</td><td>Click <b>View</b> to open the <b>Service endpoint</b> popover, which shows the endpoint URL with a copy control. Registry servers also link to their catalog listing.</td></tr>
<tr><td>Source</td><td><b>Registered</b> for a registry server or <b>Manual</b> for a config map server.</td></tr>
<tr><td>Version</td><td>The version as published in the registry. A server with no version, for example a config map server, shows <code>-</code>.</td></tr>
</tbody>
</table>

**Playground MCP panel**

| Element | Description |
|---|---|
| Server name | The server name. |
| Active tools badge | Shows **N active**, the number of tools that are active for your agent. Click the badge to open the tool list, which the playground gets live from the server. The tooltip says **Auth required to list tools.** when the server needs a token. |
| Authorization control | A lock icon in the **Actions** column. It opens the **Authorize MCP server** dialog. |

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [MCP server sources in the gen AI playground](understanding-mcp-server-sources-in-the-playground.md)
