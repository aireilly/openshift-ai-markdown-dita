---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View MaaS subscription limits {#view-maas-subscription-limits}

In Red Hat OpenShift AI, you can see which Models-as-a-Service \(MaaS\) subscriptions you can use for a specific model from the **AI asset endpoints** page.

## Prerequisites

-   You have access to the OpenShift AI dashboard.
-   At least one model has been published to Models-as-a-Service in your environment.
-   You belong to a group that is assigned to at least one subscription.

## Procedure

1.  In the OpenShift AI dashboard, click **Gen AI studio** → **AI asset endpoints**.

2.  On the **Models** tab, locate a model published to Models-as-a-Service \(MaaS\) and click **View** in the **Endpoints** column.

3.  In the **Endpoints** dialog, view your subscription assignment from the **Subscription** dropdown.

    If you belong to multiple subscriptions that include this model, you can select which subscription to use for the model. The selected subscription’s token limits apply to your inference requests.

    !!! tip
        If you frequently exceed token limits or need access to additional models, contact your administrator to request a subscription update.

    !!! tip
        To view all your subscriptions and models in a single view, use the **Subscriptions** tab on the **API keys** page. For more information, see [View your Models-as-a-Service subscriptions](viewing-your-maas-subscriptions.md).


## Verification

-   The **Subscription** dropdown lists at least one subscription for which you have access to this model.
