---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Review and revoke user API-key access {#review-and-revoke-user-api-key-access}

Review the API keys in your organization and revoke a user's keys after you remove their group access.

## Prerequisites

You know the user's full user name and the groups and subscriptions that the access change applies to.

You can manage group membership in your organization's supported identity provider or broker.

Your provider has confirmed that your account can review or revoke API keys that other users created.

## About this task

The **API keys** page lists each key's name, status, subscription, owner, creation time, last use, and expiration. Filter by status or by subscription, or use **Filter by username** to find another user's keys when your permissions allow it. Status values include **Active**, **Inactive**, and **Expired**.

Group membership and API keys are separate grants. Removing a user from a group does not revoke keys that were already issued, and revoking a key does not remove the user from a group. An access removal is complete only when you have done both.

## Procedure

1.  Remove the user from each group that grants access to the applicable subscription.

    See [Update organization group membership](update-organization-group-membership.md). If your identity provider caches group information, the user might have to sign out and in again.

2.  In the MaaS Portal, open **API keys** and use **Filter by username** to find the user's keys.

    If the cross-user key controls are not available, your account does not have the required permission. Contact your provider.

3.  Review the user's keys, including status and subscription association, and identify the keys that should no longer be used.

4.  Revoke each key that should no longer be used, and follow the MaaS Portal prompts to confirm the revocation.

5.  Confirm that the revoked keys are no longer active.

    A revoked key is rejected at the entry endpoint on the next request, whichever site the grid routes it to.


## Verification

The user's group membership is updated in the identity provider or broker, and the selected API keys are revoked. If the user should keep access through another group or subscription, verify that they can still reach the expected models.

## Additional resources

-   [Update organization group membership](update-organization-group-membership.md)
-   [Organization access and responsibilities](organization-access-and-responsibilities.md)
-   [Organization access boundaries and limits](look-up-ai-grid-organization-access-boundaries-and-limits.md)
