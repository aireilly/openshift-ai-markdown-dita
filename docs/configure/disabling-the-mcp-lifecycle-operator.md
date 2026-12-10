---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Disable the MCP Lifecycle Operator {#disabling-the-mcp-lifecycle-operator}

## Prerequisites

-   You have cluster administrator privileges.
-   You have installed the OpenShift CLI \(`oc`\).
-   The MCP Lifecycle Operator is currently enabled.

## About this task

!!! important
    MCP Lifecycle Operator is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

Disable the MCP Lifecycle Operator when you no longer need MCP server lifecycle management on your cluster, or when you need to reclaim resources.

!!! important
    Disabling the MCP Lifecycle Operator removes the operator and all resources it manages. MCP servers and their associated `MCPServer` custom resources might be cleaned up automatically. To confirm cleanup, verify that no `MCPServer` resources remain in user namespaces after disabling the operator. Developers can no longer deploy MCP servers from the AI Hub MCP Catalog until you re-enable the operator. The **Deploy** button in the MCP server details page is also disabled.

## Procedure

1.  Disable the MCP Lifecycle Operator by patching the `DataScienceCluster` object:

    ```terminal
    $ oc patch datasciencecluster default-dsc --type=merge \
      -p '{"spec":{"components":{"mcplifecycleoperator":{"managementState":"Removed"}}}}'
    ```

    Replace `default-dsc` with the name of your `DataScienceCluster` object if different.

2.  Optional: Disable the MCP lifecycle dashboard feature flag to hide the MCP catalog UI from developers:

    ```terminal
    $ oc patch odhdashboardconfig odh-dashboard-config -n redhat-ods-applications \
      --type=merge -p '{"spec":{"dashboardConfig":{"mcpCatalog":false}}}'
    ```


## Verification

-   Confirm that no MCP Lifecycle Operator pods are running:

    ```terminal
    $ oc get pods -n redhat-ods-applications -l app.kubernetes.io/name=mcp-lifecycle-operator
    ```

    The command returns no output when the operator has been successfully removed.

-   Confirm that the `mcplifecycleoperator` component is reported as `Removed` in the `DataScienceCluster` object:

    ```terminal
    $ oc get datasciencecluster default-dsc \
      -o jsonpath='{.status.installedComponents.mcplifecycleoperator}'
    ```

    The expected output is `false`. If the field is missing from the output, the component is not installed.

-   Confirm that no `MCPServer` resources remain in user namespaces:

    ```terminal
    $ oc get mcpservers --all-namespaces
    ```

    The expected output is `No resources found` or an empty list.
