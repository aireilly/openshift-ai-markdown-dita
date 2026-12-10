---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable the MCP Lifecycle Operator {#enabling-the-mcp-lifecycle-operator}

## Prerequisites

-   Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> is installed on an OpenShift 4.22 or later cluster.
-   You have cluster administrator privileges.
-   You have installed the OpenShift CLI \(`oc`\).

## About this task

!!! important
    MCP Lifecycle Operator is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

Enable the MCP Lifecycle Operator so that developers on your team can deploy MCP servers from the AI Hub MCP Catalog. When enabled, the operator manages the full lifecycle of MCP server deployments in your cluster.

## Procedure

1.  Identify the name of your `DataScienceCluster` object:

    ```terminal
    $ oc get datasciencecluster
    ```

2.  Enable the MCP Lifecycle Operator by patching the `DataScienceCluster` object:

    ```terminal
    $ oc patch datasciencecluster default-dsc --type=merge \
      -p '{"spec":{"components":{"mcplifecycleoperator":{"managementState":"Managed"}}}}'
    ```

    Replace `default-dsc` with the name of your `DataScienceCluster` object if different.

    !!! note
        You can also enable the MCP Lifecycle Operator by using the OpenShift web console. For more information, see [Installing and uninstalling OpenShift AI](../install/installing-openshift-ai-components-using-web-console.md).

3.  Enable the MCP lifecycle feature in the dashboard by patching the `OdhDashboardConfig` custom resource:

    ```terminal
    $ oc patch odhdashboardconfig odh-dashboard-config -n redhat-ods-applications \
      --type=merge -p '{"spec":{"dashboardConfig":{"mcpCatalog":true}}}'
    ```


## Verification

-   Confirm that the MCP Lifecycle Operator pod is running:

    ```terminal
    $ oc get pods -n redhat-ods-applications -l app.kubernetes.io/name=mcp-lifecycle-operator
    ```

    The output shows at least one pod in `Running` status, for example:

    ```terminal
    NAME                                    READY   STATUS    RESTARTS   AGE
    mcp-lifecycle-operator-<id>            1/1     Running   0          2m
    ```

-   Confirm that the `mcplifecycleoperator` component is reported as `Managed` in the `DataScienceCluster` object:

    ```terminal
    $ oc get datasciencecluster default-dsc \
      -o jsonpath='{.status.installedComponents.mcplifecycleoperator}'
    ```

    The expected output is `true`.


## Next steps

-   [Deploy MCP servers from the MCP Catalog](../develop/deploying-mcp-servers-from-the-mcp-catalog.md)
-   [MCP Lifecycle Operator Technology Preview limitations](mcp-lifecycle-operator-tech-preview-limitations.md)
