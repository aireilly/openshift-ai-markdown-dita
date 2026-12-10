---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Monitor MaaS subscriptions {#viewing-maas-subscriptions}

In Red Hat OpenShift AI, you can use the **MaaS governance** page to monitor service subscriptions, verify their status, and review associated models, token limits, and priority levels.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   You have administrator access to the OpenShift AI dashboard.

## Procedure

1.  In the OpenShift AI dashboard, click **Settings** → **MaaS governance**.

    The **Subscriptions** tab is displayed by default.

2.  Review the information in the Subscriptions table:

    Subscription
    :   The unique identifier for the subscription.

    Status
    :   The current status of the subscription. Possible values: `Active`, `Failed`.

    Groups
    :   The number of user groups assigned to the subscription. Click the count to expand the row and view individual group names.

    Models
    :   The count of Models-as-a-Service \(MaaS\) model references included in the subscription. Click the count to expand the row and view each model name and its token limits.

    Priority
    :   The priority level assigned to the subscription. Higher numbers indicate higher priority.

3.  Optional: To filter and organize the view:

    -   Use the **Keyword** dropdown to select a filter criterion.
    -   Enter text in the **Filter by name or description** field to search for specific subscriptions.
    -   Click the column headers to sort by Subscription, Status, Groups, Models, or Priority.
4.  Click a subscription name to open the details page.

5.  In the details view, review the subscription configuration including groups, models, token limits, and synchronization status.


## Verification

-   Verify that the MaaS governance page displays all configured subscriptions in the system.
-   Verify that subscriptions show the correct status: `Active` or `Failed`.
-   Click a subscription name and verify that you can view its complete configuration.
