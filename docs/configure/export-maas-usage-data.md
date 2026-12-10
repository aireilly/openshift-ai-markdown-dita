---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Export usage data for cost attribution {#export-maas-usage-data}

In Red Hat OpenShift AI, you can export Models-as-a-Service usage data in CSV format for cost attribution and showback reporting to finance teams.

## Prerequisites

-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.
-   The Cluster Observability Operator is installed and configured on your cluster.
-   You have access to the OpenShift AI dashboard with administrator privileges.

## Procedure

1.  In the OpenShift AI dashboard, click **Observe &amp; monitor** → **Dashboard**.

2.  Click the **Usage** tab.

3.  Optional: Configure filters to export specific usage data:

    1.  Select a time period from the **Time period** dropdown to export metrics for a specific timeframe.

    2.  Select filters for **User**, **Subscription**, or **Model** to export metrics for specific resources.

4.  Hover over the Token Consumption by User table.

5.  Click **Export as CSV** to download the usage data.

    The system generates a CSV file containing the filtered usage data.

6.  Save the CSV file to your local system.

    !!! note
        The exported CSV file contains subscription-level usage data for the selected time period and filters. This data is suitable for showback reporting but might not be billing-grade accurate. For production chargeback workflows, configure external metering and billing tools to consume this data.


## Verification

-   The CSV file downloads to your local system and contains usage data matching your selected filters and time period.

## Next steps

-   Provide the exported usage data to your finance team for cost attribution and showback reporting.
