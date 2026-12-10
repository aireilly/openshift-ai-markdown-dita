---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an organization subscription {#create-organization-subscription}

Associate a subscription with an organization and select the groups, models, and limits that define its access.

## About this task

For this release, the provider runs one shared Models-as-a-Service \(MaaS\) deployment and one shared OIDC configuration. Each organization authenticates with its own identity provider, federated to that shared configuration. Complete identity onboarding for the organization before you create a subscription, and do not create a separate MaaS deployment or OIDC configuration per organization.

Before you begin, confirm that the organization is onboarded, that you have the organization value and the agreed group names, and that the models you plan to include are published to the intended sites.

For MaaS subscription behavior and token-limit concepts, see the Models-as-a-Service documentation.

## Procedure

1.  Sign in to the provider console as a provider.

2.  Select **Subscriptions**, and then select **Create subscription**.

3.  Enter a **Name** and **Description** that identify the organization and the purpose of the subscription.

4.  In **Organization**, select the organization you onboarded.

5.  Set **Priority** to the value agreed for this organization.

6.  In **Groups**, select the groups the organization is authorized to use.

    Use the group names confirmed during identity onboarding. The provider selects which groups the subscription includes; the organization manages membership inside those groups in its own identity provider.

7.  In **Models**, select the models to include and set the per-model token limits.

    Select only models that are published to the intended sites. Confirm that MaaS authorization policies allow the selected groups to access the selected models.

8.  Review the organization, priority, groups, models, and per-model limits, and then create the subscription.

9.  Ask an organization admin to sign in to the MaaS Portal and select **Model Access**. Confirm that the subscription, group names, model names, and displayed token limits are visible.

    Model Access shows subscription groups and models but does not show group members. Check membership in the organization's identity provider.


## Verification

The subscription is associated with the selected organization and includes the selected groups and models.

The association alone does not grant inference access. Verify the MaaS authorization policy and the publication of the model separately, and confirm that the user's token carries the subscribed group name.

## Additional resources

-   [Subscriptions and organization access](configure-provider-subscriptions-and-entitlements.md)
-   [Configure a model deployment for publication](configure-serving-deployment-for-ai-grid-publication.md)
