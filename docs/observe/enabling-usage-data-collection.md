---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable usage data collection {#enabling-usage-data-collection}

Red Hat OpenShift AI administrators can select whether to allow Red Hat to collect data about OpenShift AI usage in their cluster.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.

## About this task

Usage data collection is enabled by default when you install OpenShift AI on your OpenShift cluster except when clusters are installed in a disconnected environment. If you have disabled data collection previously, you can re-enable it by following these steps.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Cluster settings**.

2.  Locate the **Usage data collection** section.

3.  Select the **Allow collection of usage data** checkbox.

4.  Click **Save changes**.


## Verification

-   A notification is shown when settings are updated: `Settings changes saved.`

## Additional resources

-   [Usage data collection notice for OpenShift AI](usage-data-collection-notice-for-openshift-ai.md)
