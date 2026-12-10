---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Understand your subscriptions and limits {#maas-subscription-access-level}

Before you begin working with models, understand how Models-as-a-Service \(MaaS\) uses subscriptions and authorization policies to control your quota and access.

!!! note
    In OpenShift AI 3.4, MaaS uses subscriptions instead of tiers and API keys instead of service account tokens for authentication.

-   **Subscription assignment**: You are automatically assigned to subscriptions based on your group membership in OpenShift. If you belong to multiple groups with different subscriptions, you can access all those subscriptions. When creating an API key without specifying a subscription, the system selects the subscription with the highest priority level.
-   **Token limits**: Your subscription determines how many tokens you can consume per time period for each model.
-   **Model access**: Authorization policies determine which models you can access through the API gateway. Your administrator creates authorization policies that grant your groups access to specific model endpoints. Both a subscription with quota and an authorization policy are required to access models through MaaS.
-   **Authentication**: You must use an API key to access models. You can create and manage your own API keys.
-   **Subscription visibility**: You can view all your subscription assignments, the models each subscription includes, and the applicable token rate limits from the **Subscriptions** tab on the **API keys** page in the OpenShift AI dashboard, or from the **My Subscriptions** page in the MaaS Portal.

Subscriptions determine which models are available to your account. The MaaS Portal displays the subscription information configured for your organization; it might not show every quota or limit that applies to a model. If a model or subscription that you expect is missing, or you need details about limits that are not shown, contact your administrator.

## Additional resources

-   [View your subscriptions and limits](viewing-your-maas-subscriptions.md)
