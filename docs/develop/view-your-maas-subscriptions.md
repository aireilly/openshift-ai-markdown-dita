---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View subscriptions in the dashboard {#view-your-maas-subscriptions}

In the OpenShift AI dashboard, you can review all the Models-as-a-Service \(MaaS\) subscriptions that are assigned to you and the models that each subscription includes.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   You are a member of at least one OpenShift group that is assigned to a MaaS subscription.

## Procedure

1.  Click **Gen AI studio** → **API keys**.

2.  Select the **Subscriptions** tab.

    The **Subscriptions** tab shows models available to you through your subscriptions, with token limits.

3.  Choose how to browse your subscriptions by using the **Subscription view** and **Model view** toggle buttons in the toolbar:

    -   **Subscription view**: The default view. Groups the list by subscription. Each row shows the subscription name and an active API key count badge. Expand a subscription row to see the models included in that subscription. The expanded table shows the model name with token rate limits formatted as the number of tokens per time window.
    -   **Model view**: Groups the list by model. Each row shows the model name. Expand a model row to see the subscriptions that include that model. The expanded table shows the subscription name, API key count, and token rate limits.
4.  Optional: Click the question mark icon next to a model name to open a popover with the model ID and description. Click the copy icon in the popover to copy the model ID for use in API calls.

5.  Optional: Filter the list by entering a name in the **Search** field. The search matches against subscription names and model names in both views.

6.  Optional: Sort the list alphabetically by clicking the **Subscription** or **Model** column header, depending on the active view. Click the column header again to reverse the sort order.

    !!! note
        If no subscriptions are assigned to you, the tab displays a "No subscriptions" message. If your current search or filter criteria do not match any results, the tab displays a "No results found" message. Clear the filters to see all your subscriptions.


## Verification

-   The **Subscriptions** tab displays your subscriptions with the correct models and token rate limits.
-   Expanding a subscription row shows all models included in that subscription with their token limits.

## Next steps

-   [Create an API key](create-user-api-key.md)
