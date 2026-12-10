---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Upgrade an MCP server {#upgrade-an-mcp-server}

Upgrade a deployed MCP server to a newer version by using the Red Hat OpenShift AI dashboard or by editing the `MCPServer` custom resource directly.

## Prerequisites

-   The MCP Lifecycle Operator is enabled on the cluster.
-   You have an MCP server deployed in your namespace.
-   You have access to the Red Hat OpenShift AI dashboard or the OpenShift CLI \(`oc`\).

## Procedure

1.  In the Red Hat OpenShift AI dashboard, navigate to **AI hub** → **MCP servers** and open the **Deployments** tab.

2.  Locate the deployed server and click its name.

3.  Click **Edit** to open the server configuration. Select the new version and save the changes.


## Verification

-   Confirm the `MCPServer` status is `Ready`:

    ```terminal
    $ oc get mcpservers <mcp_server_name> -n <namespace>
    ```

    The output shows `READY` as `True` when the server is running.
