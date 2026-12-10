---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Show or hide information about available applications {#showing-hiding-information-about-available-applications}

You can view a list of available applications in the **Exploring applications** page of the OpenShift AI dashboard. By default, the following information is provided for each application:

## Prerequisites

-   You have OpenShift AI administrator privileges.

## About this task

-   Any independent software vendor \(ISV\) application is indicated with a label on the tile indicating `Red Hat-managed`, `Partner managed`, or `Self-managed`. As an OpenShift AI administrator, you can hide or show the labels. For example, if you are running a self-managed environment, you might want to show all available applications regardless of the support level.
-   When a user clicks on an application, an information panel is displayed and provides more information about the application, including links to quick starts or detailed documentation. You can disable or enable the appearance of application information panels.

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

3.  In the `spec.dashboardConfig` section, set either or both of the following options:

    -   `disableInfo`: Set to `true` to hide the appearance of application information panel. Set to `False` \(the default\) to show the application information panel.
    -   `disableISVBadges`: Set to `true` to hide the appearance of the support-level label. Set to `False` \(the default\) to show the support-level label.
4.  Click **Save** to apply your changes and then click **Reload** to make sure that your changes are synced to the cluster.


## Verification

Log in to OpenShift AI and verify that your dashboard configurations apply.
