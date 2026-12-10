---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# AI assets endpoints page {#About-the-ai-assets-endpoints-page}

The AI asset endpoints page is a central dashboard where you find the generative AI models and Model Context Protocol \(MCP\) servers available in your project. You use this page as the starting point for testing assets in a playground and for checking the source and status of each MCP server.

The page organizes assets into the following categories:

-   Models: Generative AI models available in your project:
    -   Models deployed in your project namespace and designated as available assets.
    -   Custom endpoints created from models in other namespaces or external third-party providers.

        !!! note
            Custom endpoints are a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete.

    -   MaaS models provided through the Models as a Service platform.
-   Model Context Protocol \(MCP\) Server: Available MCP servers for your project from two sources: a config map and the MLflow MCP Registry. The table shows the source and status of each server.
    -   The **Source** column labels each server as **Registered** for a registry server or **Manual** for a config map server.
    -   The **Status** column shows whether OpenShift AI can reach and use the server.

!!! note
    MCP Registry discovery is a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete.

The primary purpose of this page is to provide a starting point for using these assets. If OGX is installed, you can add models to a playground for testing by using the **Add to Playground** and **Try in Playground** actions.

On the MCP tab, you can filter the server list by name, keyword, or description. To use servers in the playground, select them and click **Try in Playground**. The playground opens with the selected servers on the **MCP** tab.

!!! important
    The assets listed are scoped to your currently selected project. You see only the models and servers deployed and available within that project.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Deploying models on the model serving platform](../deploy/deploying-models-on-the-model-serving-platform.md)
-   [Create and use custom endpoints in the playground](create-and-use-custom-endpoints-in-the-playground.md)
-   [Configuring Model Context Protocol servers](configuring-mcp-servers.md)
-   [MCP server sources in the gen AI playground](understanding-mcp-server-sources-in-the-playground.md)
-   [MCP server status and details](mcp-server-metadata-fields-reference.md)
