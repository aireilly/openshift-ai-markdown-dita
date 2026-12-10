---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Monitor MCP server health {#monitor-mcp-server-health}

Check the status and health of deployed MCP servers in your namespace by using the OpenShift CLI \(`oc`\).

## Prerequisites

-   The MCP Lifecycle Operator is enabled on the cluster.
-   You have an MCP server deployed in your namespace.
-   You have access to the Red Hat OpenShift AI dashboard or the OpenShift CLI \(`oc`\).

## Procedure

1.  Check the status of all MCP servers in your namespace:

    ```terminal
    $ oc get mcpservers -n <namespace>
    ```

2.  Review the status conditions for a specific MCP server:

    ```terminal
    $ oc describe mcpserver <mcp_server_name> -n <namespace>
    ```

    Look for a condition with `type: Ready` and `status: True` to confirm the server is running and ready to accept connections.
