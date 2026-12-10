---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Scale an MCP server {#scale-an-mcp-server}

Scale the number of replicas for a deployed MCP server by patching the `spec.runtime.replicas` field in its `MCPServer` custom resource.

## Prerequisites

-   The MCP Lifecycle Operator is enabled on the cluster.
-   You have an MCP server deployed in your namespace.
-   You have access to the Red Hat OpenShift AI dashboard or the OpenShift CLI \(`oc`\).

## Procedure

1.  Edit the `MCPServer` custom resource to update the replica count:

    ```terminal
    $ oc patch mcpserver <mcp_server_name> -n <namespace> \
      --type=merge -p '{"spec":{"runtime":{"replicas":<replica_count>}}}'
    ```

    where:

    `<mcp_server_name>`
    :   Specifies the name of the `MCPServer` custom resource.

    `<namespace>`
    :   Specifies the namespace where the MCP server is deployed.

    `<replica_count>`
    :   Specifies the number of replicas to run. Set to `0` to scale to zero.

        You can run `oc explain mcpserver.spec.runtime` to view all available runtime configuration fields for the installed CRD version.

        !!! important
            By default, the MCP Lifecycle Operator treats MCP servers as stateful and configures `SessionAffinity: ClientIP` on the Kubernetes Service. This pins each client to a single pod, which means scaling to additional replicas does not distribute existing client connections across those replicas.

            If the MCP server you are scaling is stateless, which means it does not maintain per-client session data, set `spec.mcp.stateless: true` in the `MCPServer` custom resource so that the operator configures `SessionAffinity: None` and load-balances traffic across all replicas:

            ```terminal
            $ oc patch mcpserver <mcp_server_name> -n <namespace> \
              --type=merge -p '{"spec":{"mcp":{"stateless":true},"runtime":{"replicas":<replica_count>}}}'
            ```

            Only set `stateless: true` if the MCP server itself declares that it is stateless.

            The MCP Lifecycle Operator runs MCP servers as Kubernetes-native workloads on OpenShift but does not manage session state within those servers. If the server maintains session state, managing that state across replicas is the server’s own responsibility.


## Verification

-   Confirm the configured replica count on the `MCPServer` custom resource:

    ```terminal
    $ oc get mcpservers <mcp_server_name> -n <namespace> \
      -o jsonpath='{.spec.runtime.replicas}{"\n"}'
    ```

    The output shows the replica count you set.

-   Confirm the `MCPServer` status is `Ready`:

    ```terminal
    $ oc get mcpservers <mcp_server_name> -n <namespace>
    ```

    The output shows `READY` as `True` when the server is running with the updated replica count.
