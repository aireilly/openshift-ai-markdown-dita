---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Hide the default basic workbench application {#hiding-the-default-basic-workbench-application}

The OpenShift AI dashboard includes **Start basic workbench** as an enabled application by default.

## Prerequisites

-   You have OpenShift AI administrator privileges.

## About this task

To hide the **Start basic workbench** tile so that it is no longer included in the list of applications on the **Applications** → **Enabled** page, edit the dashboard configuration file.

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

3.  In the `spec:notebookController` section, set the value of `enabled` to `false` to remove the **Start basic workbench** tile from the list of applications on the **Applications** → **Enabled** page.

4.  Click **Save** to apply your changes and then click **Reload** to make sure that your changes are synced to the cluster.


## Verification

In the OpenShift AI dashboard, click **Applications** → **Enabled**. The list of applications no longer includes the **Start basic workbench** tile.
