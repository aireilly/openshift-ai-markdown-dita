---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable the observability dashboard in the UI {#enabling-observability-dashboard-ui}

To access the **Observe &amp; monitor** → **Dashboard** menu item, you must enable the observability dashboard in the OpenShift AI dashboard configuration after setting up the observability stack.

## Prerequisites

-   You have OpenShift AI administrator privileges for your OpenShift cluster.
-   You have enabled the observability stack in the `DataScienceClusterInitialization` \(DSCI\) custom resource. For more information, see [Enabling the observability stack](enabling-the-observability-stack.md).

## About this task

!!! important
    This feature is currently available in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  Log in to the OpenShift console as a user with OpenShift AI administrator privileges.

2.  In the **Administrator** perspective, navigate to **Home** → **API Explorer**.

3.  In the search bar, enter `OdhDashboardConfig` to filter by kind.

4.  Click the `OdhDashboardConfig` custom resource \(CR\) to open the resource details page.

5.  From the **Project** list, select the OpenShift AI application namespace; the default is `redhat-ods-applications`.

6.  Click the **Instances** tab.

7.  Click the `odh-dashboard-config` instance to open the details page.

8.  Click the **YAML** tab.

9.  In the `spec.dashboardConfig` section, add or update the `observabilityDashboard` field to `true`:

    ```yaml
    spec:
      dashboardConfig:
        observabilityDashboard: true
    ```

10. Click **Save** to apply your changes.

11. Click **Reload** to synchronize your changes to the cluster.


## Verification

-   Log in to the OpenShift AI dashboard.
-   Verify that the **Observe &amp; monitor** → **Dashboard** menu item appears in the dashboard navigation menu.
