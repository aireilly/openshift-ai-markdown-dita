---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Remove an MCP server {#remove-an-mcp-server}

Remove a deployed MCP server from your namespace by using the Red Hat OpenShift AI dashboard or by deleting the `MCPServer` custom resource directly.

## Prerequisites

-   The MCP Lifecycle Operator is enabled on the cluster.
-   You have an MCP server deployed in your namespace.
-   You have access to the Red Hat OpenShift AI dashboard or the OpenShift CLI \(`oc`\).

## Procedure

1.  In the Red Hat OpenShift AI dashboard, navigate to **AI hub** → **MCP servers** and open the **Deployments** tab.

2.  Locate the MCP server and select **Delete** from the action menu. Confirm the deletion.

    Alternatively, delete the `MCPServer` custom resource directly:

    ```terminal
    $ oc delete mcpserver <mcp_server_name> -n <namespace>
    ```

    The MCP Lifecycle Operator automatically cleans up the associated Deployment, Service, and other managed resources.


## Verification

-   Confirm no `MCPServer` resources remain for the deleted server:

    ```terminal
    $ oc get mcpservers -n <namespace>
    ```
