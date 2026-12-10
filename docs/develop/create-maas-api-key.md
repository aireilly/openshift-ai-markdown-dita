---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an API key in the dashboard {#create-maas-api-key}

In the OpenShift AI dashboard, you can create a permanent Models-as-a-Service \(MaaS\) API key with a custom expiration date from the **API keys** page.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   Your administrator has deployed Models-as-a-Service and assigned you to a subscription.
-   You are a member of at least one OpenShift group that is included in a MaaS subscription.

## About this task

!!! important
    Your group membership is captured at API key creation time. If your group membership changes after the key is created, the key retains the original group associations. To reflect updated group membership, revoke the existing key and create a new one.

## Procedure

1.  Click **Gen AI studio** → **API keys**.

2.  On the **API keys** tab, click **Create API key**.

3.  In the **Create API key** dialog, in the **Name** field, enter a descriptive name for the API key.

4.  Optional: In the **Description** field, enter additional details about the key's purpose.

5.  From the **Subscription** dropdown, select the subscription that determines which models the key can access and the applicable token limits.

    The **Models** section displays the models included in the selected subscription and their configured token limits.

6.  From the **Expiration** dropdown, select when the key expires: 30 days, 60 days, 90 days \(default\), 180 days, 1 year, or **Custom \(days\)**. If you select **Custom \(days\)**, enter a value between 1 and 365.

    !!! note
        Your administrator can set a maximum expiration limit in the `Tenant` custom resource. If not set, the default maximum is 90 days.

7.  Click **Create**.

    !!! important
        The plaintext key is displayed only during creation and cannot be retrieved later. Save the key in a secrets manager before closing the **API key created** dialog. If you lose the key, you must revoke it and create a new one.

8.  Click the copy icon next to the API key field to copy the key, and then save it in a secure location for use in applications.

9.  Click **Close**.


## Verification

1.  On the **API keys** tab, verify that the new API key appears in the table.
2.  Confirm that the **Status** column displays **Active** with a green checkmark.
3.  Verify that the **Subscription** column shows a subscription that includes the models you want to access.
4.  Check that the **Expires** column displays the correct expiration date based on the number of days you selected.

## Next steps

To verify that the key works and to start sending inference requests, see [Make API calls to models](make-api-calls-to-maas-models.md).
