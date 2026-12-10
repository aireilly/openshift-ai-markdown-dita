---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install the MCP gateway Operator {#install-mcp-gateway-operator}

The MCP gateway Operator is available in the OpenShift software catalog. When you install the MCP gateway Operator, the required Red Hat Connectivity Link \(RHCL\) version is installed automatically as a dependency.

## Prerequisites

-   You have cluster administrator access to your OpenShift cluster.
-   Your cluster is running OpenShift 4.19 to 4.22.
-   You installed OpenShift CLI \(`oc`\).
-   You have OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> installed on your cluster.

## About this task

OpenShift AI does not autoinstall this operator, and you must complete this installation independently from the OpenShift AI operator lifecycle.

!!! important
    MCP gateway Operator installation is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

-   Install the MCP gateway Operator from the OpenShift software catalog.

    The required RHCL version is installed automatically as a dependency. For installation instructions, see [Install the MCP gateway](https://docs.redhat.com/en/documentation/red_hat_connectivity_link/1.4/html/install_the_mcp_gateway/index).


## Verification

-   Verify that the MCP gateway Operator custom resource definitions \(CRDs\) are registered on your cluster:

    ```terminal
    $ oc get crd | grep mcp.kuadrant.io
    ```

    The output lists the following CRDs:

    ```terminal
    mcpgatewayextensions.mcp.kuadrant.io    <timestamp>
    mcpserverregistrations.mcp.kuadrant.io  <timestamp>
    ```

-   Verify that the operator CSV shows the `Succeeded` phase in the namespace where you installed it:

    ```terminal
    $ oc get csv -A | grep mcp-gateway
    ```

    The output shows the operator CSV with a `Succeeded` phase.


## Additional resources

-   [Install the MCP gateway](https://docs.redhat.com/en/documentation/red_hat_connectivity_link/1.4/html/install_the_mcp_gateway/index)
-   [Connectivity for agentic AI applications with the Model Context Protocol gateway](https://docs.redhat.com/en/documentation/red_hat_connectivity_link/1.4/html/mcp_gateway/index)
