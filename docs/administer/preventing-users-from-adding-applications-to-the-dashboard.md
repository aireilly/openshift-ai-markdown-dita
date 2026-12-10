---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prevent users from adding applications to the dashboard {#preventing-users-from-adding-applications-to-the-dashboard}

By default, OpenShift AI administrators can add applications to the OpenShift AI dashboard **Application → Enabled** page.

## Prerequisites

-   You have OpenShift AI administrator privileges.

## About this task

As an OpenShift AI administrator, you can disable the ability for OpenShift AI administrators to add applications to the dashboard.

**Note:** The **Start basic workbench** tile is enabled by default. To disable it, see [Hiding the default basic workbench application](hiding-the-default-basic-workbench-application.md).

## Procedure

1.  Log in to the OpenShift console as an OpenShift AI administrator.

2.  Open the dashboard configuration file:

    1.  In the **Administrator** perspective, click **Home** → **API Explorer**.

    2.  In the search bar, enter `OdhDashboardConfig` to filter by kind.

    3.  Click the `OdhDashboardConfig` custom resource \(CR\) to open the resource details page.

    4.  From the **Project** list, select the OpenShift AI application namespace; the default is `redhat-ods-applications`.

    5.  Click the **Instances** tab.

    6.  Click the `odh-dashboard-config` instance to open the details page.

    7.  Click the **YAML** tab.

3.  In the `spec.dashboardConfig` section, set the value of `enablement` to `false` to disable the ability for dashboard users to add applications to the dashboard.

4.  Click **Save** to apply your changes and then click **Reload** to make sure that your changes are synced to the cluster.


## Verification

-   Open the OpenShift AI dashboard **Application → Enabled** page.
