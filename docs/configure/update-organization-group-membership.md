---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Update organization group membership {#update-organization-group-membership}

Change membership in your organization's identity provider to match the groups that the provider includes in your subscriptions.

## Prerequisites

The provider has completed identity onboarding for your organization and supplied the group names that are approved for model access. You have an administrator account in your organization's identity provider with permission to manage users and groups.

## About this task

The provider configures one shared MaaS deployment and federates each organization's identity provider. You manage your users and group membership in your own identity provider.

The MaaS Portal **Model Access** page shows the groups included in your subscriptions, but it does not show which users belong to those groups. Use your identity provider to inspect and change membership.

A user reaches a model by belonging to a group that a subscription names. The site that serves the request is chosen by the grid, so group membership is the only access control you apply per user.

## Procedure

1.  Sign in to your organization's identity provider or identity management interface with an account that can manage group membership.

2.  In the MaaS Portal, select **Model Access** and note the group names listed for the subscriptions that provide the intended model access.

    Use the exact group names supplied by the provider. If a group or its access scope is unclear, confirm it with the provider before changing membership.

3.  In your identity provider, find the user account and add or remove it from the approved group that matches the user's required access.

    If you are removing access, review all groups included in the relevant subscriptions and remove the user from each group that grants access they should no longer have.

4.  Save the group membership change in your identity provider.

    If your identity provider or federated sign-in flow requires a new authentication to refresh group information, ask the user to sign out and sign in again. Contact the provider if you need to confirm when the updated membership takes effect.

5.  Confirm in your identity provider that the user is a member of the intended groups, and then verify the user's model access.

    Check model access for the user after the group change to confirm that the new group membership takes effect.

6.  If you removed access, review whether the user has API keys that must be revoked, and revoke them according to your organization's access policy.

    Changing group membership does not replace API-key review, because a key keeps the group membership it was created with. See [Review and revoke user API-key access](revoke-user-api-keys-after-group-access-changes.md).


## Verification

The user's identity-provider group membership reflects the access approved for the organization. MaaS Portal **Model Access** continues to show subscription groups and models, not group members. Model access also depends on subscription configuration, MaaS authorization, and model publication.

## Additional resources

-   [Review organization subscriptions, groups, and models](review-organization-subscriptions-groups-and-members.md)
-   [Review and revoke user API-key access](revoke-user-api-keys-after-group-access-changes.md)
-   [Revoke an API key in the MaaS Portal](../develop/revoke-api-key-consumer-portal.md)
-   [Resolve organization access problems](resolve-organization-access-problems.md)
