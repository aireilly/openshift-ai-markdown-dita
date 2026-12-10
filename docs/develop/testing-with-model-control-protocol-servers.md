---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Test with model context protocol \(MCP\) servers {#testing-with-model-control-protocol-servers}

Browse, select, and authorize MCP servers in the playground so that your agent can call their tools directly from the chat. Servers can come from the MLflow MCP Registry or from a config map, and you connect them the same way.

## Prerequisites

-   You have deployed a model with tool-calling capabilities enabled in your project.
-   You have configured a playground instance for your project.
-   MCP servers are available from the MLflow MCP Registry, from a config map, or both.

## About this task

The MCP panel groups servers by source. Servers from the MLflow MCP Registry appear in the **Registered** section, and servers from a config map appear in the **Manual Connection** section.

The **Registered** section appears only when the registry is available and returns at least one server.

!!! important
    MCP servers from the MLflow MCP Registry are a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

The panel hides servers that have the **Error** status. Servers that need a token stay visible. If a server that you expect is missing, check its status on the AI asset endpoints page.

## Procedure

1.  In the settings panel, click the **MCP** tab.

2.  Locate the server that you want to use:

    -   For a server from the MLflow MCP Registry, expand the **Registered** section.
    -   For a server from a config map, expand the **Manual Connection** section.
3.  Select the checkbox for the server that you want to use.

4.  In the **Actions** column, click the lock icon for the server.

    The **Authorize MCP server** dialog opens.

5.  If the server requires a token, enter the token in the **Access token** field and click **Authorize**.

    A **Connection successful** message appears.

    !!! note
        The playground keeps MCP authorization tokens in page memory only. If you refresh the page or go to a different page, you must authorize the server again. Your tool selections stay for the browser session.

6.  Click **Save**.

7.  Optional: To choose which tools the agent can use, click the **N active** badge for the server.

    The tools dialog shows the tools that the server exposes. By default, all tools of a server are active.

    1.  To find a specific tool, enter part of the tool name in the **Find by name** field.

        The list filters to matching tools.

    2.  Select the checkboxes for the tools that you want the agent to use, then click **Save**.

        !!! note
            Performance can degrade when more than 40 tools are active across your selected servers.

8.  In the chat input field, enter a query that uses one of the selected tools.

9.  Click the **Send** button or press Enter.

    !!! note
        After you send a prompt, the **Send** button changes to a **Stop** button. Click it to interrupt the model response.


## Verification

-   The AI bot responds, indicating that it is using the tool.
-   The bot provides the output from the tool.
