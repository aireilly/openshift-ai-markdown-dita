---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View the Models-as-a-Service observability dashboard {#view-maas-observability-dashboard}

In Red Hat OpenShift AI, you can use the Models-as-a-Service \(MaaS\) observability dashboard to monitor token consumption, request counts, and rate-limit violations across subscriptions and users.

## Prerequisites

-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.
-   You have installed Red Hat OpenShift AI.
-   You have configured observability for Models-as-a-Service. For more information, see [Observability configuration for Models-as-a-Service](maas-observability-configuration.md).
-   You have enabled Kuadrant observability. For more information, see [Enable Kuadrant observability for Models-as-a-Service](enable-kuadrant-observability-maas.md).
-   You have enabled telemetry for Models-as-a-Service. For more information, see [Enable telemetry for Models-as-a-Service](enable-maas-telemetry.md).

## About this task

!!! important
    The MaaS observability dashboard is intended for internal usage tracking and showback reporting. The metrics are not suitable for billing-grade metering or external invoicing.

## Procedure

1.  In the OpenShift AI dashboard, click **Observe &amp; monitor** → **Dashboard** in the left navigation menu.

    The Observability dashboard page displays three tabs: **Cluster**, **Models**, and **Usage**.

2.  Click the **Usage** tab to view Models-as-a-Service usage metrics.

3.  Optional: To change the time range, select a value from the **Time period** dropdown. Options range from the last 5 minutes to the last 14 days. You can also specify a custom date range.

4.  Optional: Filter the metrics by user, subscription, or model by selecting values from the **User**, **Subscription**, or **Model** dropdowns. Select **All** in any dropdown to view metrics for all items in that category.

5.  Review the **Overview** section, which displays summary metrics including **Total Tokens**, **Total Requests**, **Total Errors**, **Success Rate**, and **Active Users**.

6.  Review the **Token Consumption by User** table, which shows detailed per-user usage data.

7.  Optional: Click column headers in the table to sort by that column.

8.  Optional: Use the pagination controls at the bottom of the table to navigate through multiple pages of results or adjust the number of rows displayed per page.


## Verification

-   The **Overview** section shows non-zero values for users with recent activity.
-   The **Token Consumption by User** table lists users with token consumption in the selected time period.
-   Changing the time period updates the metrics to reflect the new range.

## Next steps

-   [Export usage data](export-maas-usage-data.md)
-   [Managing subscriptions for Models-as-a-Service](managing-maas-subscriptions-dashboard.md)

## Additional resources

-   [Models-as-a-Service observability overview](maas-observability-overview.md)
