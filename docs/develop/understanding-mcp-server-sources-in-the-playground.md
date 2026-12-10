---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# MCP server sources in the gen AI playground {#understanding-mcp-server-sources-in-the-playground}

The gen AI playground and the AI asset endpoints page list Model Context Protocol \(MCP\) servers from two sources: a config map and the MLflow MCP Registry. Registry-backed discovery lets you find and connect servers without asking a cluster administrator to edit a config map for each server.

!!! important
    This feature is currently available in Red Hat OpenShift AI 3.6 as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see the *Technology Preview Features Support Scope* article in the Additional resources section.

An MCP server exposes tools that an agent can call during a chat. Before registry-backed discovery, every MCP server had to be hand-added to a config map by a cluster administrator, so you waited on an administrator each time your agent needed a new tool. The MLflow MCP Registry provides a central catalog that you can discover directly in the UI, which removes that bottleneck.

The gen AI backend fetches servers from both sources in parallel and merges them into a single list. When the same endpoint URL appears in both sources, the registry entry takes precedence and the config map entry is suppressed. The match uses the exact URL string. If the two URLs differ only by a trailing slash or by capitalization, both entries appear.

The source of each server is visible in the UI, but the two views label the sources differently:

-   The AI asset endpoints page shows a **Source** column that labels each server as **Registered** or **Manual**.
-   The playground MCP panel groups servers into a **Registered** section and a **Manual Connection** section.

The two sources are independent. If one source is temporarily unavailable, the other still returns its servers.

If the registry cannot be reached, the AI asset endpoints page shows the **MCP registry unavailable** warning and lists only config map servers. To try again, click **Retry connection**. If the registry cannot be reached and no config map servers exist, the page shows **Unable to load MCP servers**.

The following behavior determines which servers appear and where:

-   Only registry servers with the active status appear. Draft and deprecated servers, and servers that have no access endpoint URL, are not shown.
-   If a registry server has more than one access endpoint, OpenShift AI uses only the first one.
-   The playground MCP panel hides a server when its status is **Error**. The AI asset endpoints page still lists the server with its status.
-   Servers with the **Token Required** or **Unknown** status, and servers that are still loading, stay visible in the playground MCP panel.
-   If a server appears in the AI asset endpoints page but not in the playground, check its status on the AI asset endpoints page.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [MCP server status and details](mcp-server-metadata-fields-reference.md)
