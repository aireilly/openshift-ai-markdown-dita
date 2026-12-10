---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Edit the dashboard configuration {#editing-the-dashboard-configuration}

As an OpenShift AI administrator, you can customize the interface of the dashboard by editing the dashboard configuration.

## Prerequisites

-   You have OpenShift AI administrator privileges.

## Procedure

1.  Log in to the OpenShift console as a user with OpenShift AI administrator privileges.

2.  In the **Administrator** perspective, click **Home** → **API Explorer**.

3.  In the search bar, enter `OdhDashboardConfig` to filter by kind.

4.  Click the `OdhDashboardConfig` custom resource \(CR\) to open the resource details page.

5.  From the **Project** list, select the OpenShift AI application namespace; the default is `redhat-ods-applications`.

6.  Click the **Instances** tab.

7.  Click the `odh-dashboard-config` instance to open the details page.

8.  Click the **YAML** tab.

9.  Edit the values of the options that you want to change.

    For example, to show or hide a menu item in the dashboard navigation menu, update the `spec.dashboardConfig` section to edit the relevant dashboard configuration option.

    !!! note
        If a dashboard configuration option is not included in the `OdhDashboardConfig` CR, the default value is used.

        To change the default behavior for such options, edit the `OdhDashboardConfig` CR to add the missing entry to the `spec.dashboardConfig` section, and set the preferred value:

        -   To show the feature, set the value to `false`
        -   To hide the feature, set the value to `true`

        **Example**

        By default, the **Observe &amp; monitor** → **Workload metrics** menu item is shown in the dashboard navigation menu. To hide this menu item, set the `disableDistributedWorkloads` value to `true`, as follows:

        ```
        disableDistributedWorkloads: true
        ```

    For more information about dashboard configuration options and their default values, see [Dashboard configuration options](ref-dashboard-configuration-options.md).

10. Click **Save** to apply your changes and then click **Reload** to synchronize your changes to the cluster.


## Verification

-   Log in to OpenShift AI and verify that your dashboard configurations apply.
