---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy the EvalHub MCP server {#evalhub-deploy-mcp-server}

To enable AI coding agents to interact with EvalHub using the Model Context Protocol \(MCP\), deploy the EvalHub MCP server through the TrustyAI Operator

## Prerequisites

-   You have deployed EvalHub with the TrustyAI Operator. For more information, see [Deploy EvalHub with the TrustyAI Operator](evalhub-deploy-with-the-trustyai-operator.md).
-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) version 4.12 or later.

## Procedure

1.  In your existing `EvalHub` custom resource \(CR\) file, such as `evalhub_cr.yaml`, add the following `spec.mcp` configuration:

    ```yaml
    spec:
      mcp:
        enabled: true
        transport: http
        port: 3001
    ```

    -   `mcp.enabled` defines whether to deploy the MCP server alongside the EvalHub server.
    -   `mcp.transport` defines the transport mode. Set to `http` for remote MCP clients. Set to `stdio` for local clients that launch the server as a child process.
    -   `mcp.port` defines the port for the MCP server when using `http` transport.
2.  Apply the updated CR `evalhub_cr.yaml` file:

    ```terminal
    $ oc apply -f evalhub_cr.yaml -n <namespace>
    ```

    The TrustyAI Operator applies the `EvalHub` CR and deploys the MCP server.

3.  Create a route to expose the MCP server:

    ```terminal
    $ oc expose service evalhub-mcp --port=3001 -n <namespace>
    ```

4.  Retrieve the MCP server URL:

    ```terminal
    $ export MCP_URL=https://$(oc get route evalhub-mcp -o jsonpath='{.spec.host}' -n <namespace>)
    ```

5.  Register the MCP server with your MCP client. For example, to register the server with Claude Code, do the following:

    1.  Create a token for the EvalHub service account:

        ```terminal
        $ export EVALHUB_TOKEN="$(oc create token <service_account> \
            -n <namespace>)"
        ```

    2.  Register the server with the MCP client:

        ```terminal
        $ claude mcp add evalhub --transport http $MCP_URL \
          --header "Authorization: Bearer $EVALHUB_TOKEN" \
          --header "x-tenant: <namespace>"
        ```

        Replace `<service_account>` with a mounted pod token or long-lived token, such as `ServiceAccount`, that has EvalHub access. For more information about granting access, see [Grant access to EvalHub](evalhub-grant-access-to-evalhub.md).

        !!! note
            Tokens created by using `oc create token` expire. If the MCP client returns a `401 Unauthorized` response, create a new token and update the client configuration.


## Verification

1.  Confirm that the EvalHub pod includes a ready MCP server container:

    ```terminal
    $ oc get pods \
        -n <namespace> \
        -l app=eval-hub \
        -o jsonpath='{range .items[*]}{.metadata.name}{"\t"}{range .status.containerStatuses[*]}{.name}={.ready}{" "}{end}{"\n"}{end}'
    ```

2.  From your MCP client, request the list of available evaluation providers. For example, in Claude Code, ask:

    ```
    List the available evaluation providers.
    ```

    The agent should return the registered providers from EvalHub.
