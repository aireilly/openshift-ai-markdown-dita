---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy an MCP server {#t-hhd-deploying-an-mcp-server}

Before you can use tools in code, you need a tool to call. In this section, you deploy a small **MCP \(Model Context Protocol\) server** that simulates the IT ticketing system for Oak City General Hospital. Your agent uses this server to read and file tickets.

## About this task

The MCP server exposes four tools the model can request to use:

-   `create_ticket`
-   `get_ticket`
-   `list_tickets`
-   `update_ticket`

The server is pre-seeded with several open tickets you can explore.

The MCP lifecycle operator runs the server for you and verifies that it responds correctly.

## Procedure

1.  Deploy the MCP server in one of the following ways:

    **Using the OpenShift CLI**

    Run the following command:

    ```terminal
    oc apply -n <your-project-name> -f https://raw.githubusercontent.com/rh-aiservices-bu/hospital-helpdesk/main/setup/mcp-ticketing-mcpserver.yaml
    ```

    **Using the OpenShift console**

    1.  In the OpenShift AI dashboard, click the application launcher and then select the **OpenShift Console** option.

        ![OpenShift Console Link](../images/t-hhd-ds-project-ocp-link.png)

    2.  In the OpenShift console, click **\+** in the navigation bar, and then click **Import YAML**.

        ![Add resources Icon](../images/t-hhd-ocp-console-add-icon.png)

    3.  Click the arrow next to the project name and select your project from the list.

        ![Select a project](../images/t-hhd-ocp-console-select-project.png)

    4.  Copy and paste the following code into the **Import YAML** editor:

        ```yaml
        ---
        apiVersion: mcp.x-k8s.io/v1beta1
        kind: MCPServer
        metadata:
          name: mcp-ticketing
          annotations:
            mcp.opendatahub.io/catalog-server: mcp-ticketing
            mcp.opendatahub.io/display-name: Hospital IT Ticketing
        spec:
          source:
            type: ContainerImage
            containerImage:
              ref: quay.io/rh-aiservices-bu/hospital-helpdesk-mcp-ticketing:0.3
          config:
            port: 8080
            path: /mcp
            env:
              - name: HOST
                value: 0.0.0.0
              - name: PORT
                value: "8080"
          network:
            ingressFrom:
              - namespaceSelector:
                  matchLabels:
                    kubernetes.io/metadata.name: redhat-ods-applications
                podSelector:
                  matchLabels:
                    app.kubernetes.io/name: mcp-lifecycle-operator
                    control-plane: controller-manager
              - podSelector: {}
          runtime:
            replicas: 1
            resources:
              requests:
                cpu: 100m
                memory: 128Mi
              limits:
                cpu: 500m
                memory: 256Mi
            health:
              readinessProbe:
                tcpSocket:
                  port: 8080
                initialDelaySeconds: 5
                periodSeconds: 10
        ```

    5.  Click **Create**.

## Verification

1.  In the OpenShift console, the `Resources successfully created` message appears, listing `mcp-ticketing`.
2.  In the OpenShift AI dashboard, select **AI hub** &gt; **MCP servers** and then click **Deployments**. The `Hospital IT Ticketing` server is listed as ready.

![MCP Running](../images/t-hhd-mcp-running.png)

## Next steps

Now that the server is running, use it from code in [Build an agentic workflow](t-hhd-building-an-agentic-workflow.md).
