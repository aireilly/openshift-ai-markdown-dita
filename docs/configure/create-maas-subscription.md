---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a subscription for Models-as-a-Service {#creating-maas-subscription}

In Red Hat OpenShift AI, you can create a Models-as-a-Service \(MaaS\) subscription to grant user groups quota for specific models with configurable token limits.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   You have administrator access to the OpenShift AI dashboard.
-   You have published at least one model to Models-as-a-Service \(MaaS\).

## Procedure

1.  In the OpenShift AI dashboard, click **Settings** → **MaaS governance**.

2.  Click **Create subscription**.

3.  In the **Create subscription** form, configure the subscription:

    1.  **Name**: Enter a descriptive name for the subscription.

    2.  Optional: Click **Edit resource name** to set a custom internal identifier for the subscription. If not specified, the resource name is generated automatically from the display name.

    3.  Optional: **Description**: Provide a brief description of the purpose of the subscription.

    4.  **Priority**: Set the subscription priority level using a numeric value. Higher numbers indicate higher priority. When a user belongs to multiple groups with different subscriptions, the subscription with the highest priority level is used.

    5.  **Groups**: Select OpenShift groups or enter custom group names from your external OIDC provider. Users who are members of these groups can access the models included in this subscription.

4.  Configure models and token limits:

    1.  Click **Add models**.

    2.  In the **Add models** dialog, review the available models and their associated projects, model IDs, existing subscriptions, and policies.

    3.  Click **Add model** for each model you want to include in this subscription.

    4.  Click **Add models** to confirm your selection.

    5.  For each model in the subscription, click **Add token limit** to configure token consumption limits.

    6.  In the **Edit subscription token limits** dialog, enter the number of tokens allowed.

    7.  Enter the time period value.

    8.  Select the time unit: hour, minute, or second.

    9.  Optional: Click **Add token rate limit** to configure additional token limits with different time windows.

    10. Click **Save**.

        !!! note
            At least one token limit is required for each model in the subscription.

5.  Optional: Select **Create a matching authorization policy** to automatically create an authorization policy for this subscription.

    !!! note
        To consume model endpoints through the API gateway, users must have both a subscription and an authorization policy. A subscription defines quota for models. An authorization policy is a separate resource that authorizes specific groups to access model endpoints through the API gateway. While you can automatically create a matching authorization policy during subscription creation, creating authorization policies separately provides more flexibility and control.

    !!! important
        The matching authorization policy feature creates an initial authorization policy with the same groups and models as the subscription. However, changes made to the subscription later such as adding or removing groups or models require manual updates to the authorization policy. When you modify a subscription, you must manually update the corresponding authorization policy to keep them synchronized.

6.  Click **Create subscription**.


## Verification

-   In the OpenShift AI dashboard, navigate to **Settings** → **MaaS governance** and verify that the new subscription appears in the list with a status of `Active`.
-   Click the subscription name to view its details and confirm the groups, models, token limits, and priority level are configured correctly.

## Next steps

-   If you did not select **Create a matching authorization policy**, [Create an authorization policy](create-maas-authorization-policy.md)
-   [Create an API key for a user](create-admin-api-key.md)
