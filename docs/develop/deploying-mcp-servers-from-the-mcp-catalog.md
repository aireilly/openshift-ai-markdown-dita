---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy MCP servers from the MCP Catalog {#deploying-mcp-servers-from-the-mcp-catalog}

## Prerequisites

-   A cluster administrator has enabled the MCP Lifecycle Operator on the cluster. For more information, see [Enable the MCP Lifecycle Operator](../configure/enabling-the-mcp-lifecycle-operator.md).
-   You have access to a Red Hat OpenShift AI project with at least the standard user role.
-   You have access to the Red Hat OpenShift AI dashboard.
-   If the MCP server you are deploying requires a service account, a `ServiceAccount` resource exists in your namespace.

## About this task

!!! important
    MCP Lifecycle Operator is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

Deploy an MCP server from the AI Hub MCP Catalog to make it available for use in AI applications and agents in your namespace. The MCP Catalog provides pre-curated MCP servers from Red Hat, technology partners, and the open source community that you can deploy without sourcing container images or writing Kubernetes manifests.

## Procedure

1.  In the Red Hat OpenShift AI dashboard, navigate to **AI hub** → **MCP servers**.

2.  Browse available MCP servers.

    Each server card displays the server name, a description, supported tools, and the support tier. The support tiers are:

    <table>
    <thead>
    <tr><th>Support tier</th><th>Description</th></tr>
    </thead>
    <tbody>
    <tr><td><p>Red Hat</p></td><td><p>Fully supported by Red Hat.</p></td></tr>
    <tr><td><p>Partner</p></td><td><p>Supported by the technology partner who maintains the server.</p></td></tr>
    <tr><td><p>Community</p></td><td><p>Best-effort support from the open source community.</p></td></tr>
    </tbody>
    </table>

3.  Filter the catalog by deployment mode or supported transport protocols to find the server that meets your requirements.

4.  Click the MCP server you want to deploy to open its details page.

    Review the server metadata, including the list of tools it exposes, supported capabilities, and whether the server requires a service account.

5.  Click **Deploy MCP server**.

    !!! note
        The **Deploy MCP server** button is disabled if the MCP Lifecycle Operator is not enabled on the cluster. For more information, see [Enable the MCP Lifecycle Operator](../configure/enabling-the-mcp-lifecycle-operator.md).

6.  In the deployment dialog, review the **YAML configuration** field.

    If the MCP server requires a service account, set the `serviceAccountName:` field under `runtime:` and `security:` in the YAML:

    ```yaml
    spec:
      runtime:
        security:
          serviceAccountName: <service_account_name>
    ```

    where:

    `<service_account_name>`
    :   Specifies the name of the `ServiceAccount` resource in your namespace.

7.  Confirm the deployment by clicking **Deploy** in the dialog.

    The MCP Catalog submits the deployment request to the MCP Lifecycle Operator. The operator creates an `MCPServer` custom resource in your namespace and provisions the required Deployment and Service.


## Verification

1.  Confirm that the `MCPServer` custom resource shows a `READY` status of `True`:

    ```terminal
    $ oc get mcpservers -n <namespace>
    ```

    Replace `<namespace>` with your project namespace.

    The output shows the MCP server with `READY` status as `True`, for example:

    ```terminal
    NAME                 READY   ACCEPTED   IMAGE   PORT   ADDRESS   AGE
    <mcp_server_name>   True    True       ...     ...    ...       2m
    ```

2.  In the Red Hat OpenShift AI dashboard, navigate to **AI hub** → **MCP servers** and verify that the MCP server is displayed on the **Deployments** tab.

## Next steps

-   [Upgrade an MCP server](upgrade-an-mcp-server.md)
-   [Scale an MCP server](scale-an-mcp-server.md)
-   [Remove an MCP server](remove-an-mcp-server.md)
-   [Monitor MCP server health](monitor-mcp-server-health.md)
