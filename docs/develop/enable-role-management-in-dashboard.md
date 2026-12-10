---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable or disable custom role management in the dashboard {#enable-role-management-in-dashboard}

The custom role management feature is enabled by default in OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/>. When enabled, the `roleManagement` feature flag activates the **Roles** tab and the role creation form in the dashboard so that project administrators can create, view, edit, and duplicate custom roles from Data Science Projects.

## Prerequisites

-   You have cluster administrator access to OpenShift
-   You have access to the OpenShift CLI \(`oc`\).

## Procedure

-   To enable the `roleManagement` feature flag in the `OdhDashboardConfig` custom resource:

    ```terminal
    $ oc patch odhdashboardconfig odh-dashboard-config \
      -n redhat-ods-applications \
      --type merge \
      -p '{"spec":{"dashboardConfig":{"roleManagement":true}}}'
    ```

-   To disable the `roleManagement` feature flag in the `OdhDashboardConfig` custom resource:

    ```terminal
    $ oc patch odhdashboardconfig odh-dashboard-config \
      -n redhat-ods-applications \
      --type merge \
      -p '{"spec":{"dashboardConfig":{"roleManagement":false}}}'
    ```


## Verification

1.  Log in to the OpenShift AI dashboard.
2.  In the navigation menu, click **Projects**.
3.  Click the name of a project.
4.  Verify that the **Roles** tab is displayed alongside the existing **Permissions** tab when `roleManagement` is enabled, or that the **Roles** tab is not displayed when `roleManagement` is disabled.

## Additional resources

-   [Dashboard configuration options](../configure/ref-dashboard-configuration-options.md)
