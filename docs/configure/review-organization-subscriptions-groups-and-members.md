---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Review organization subscriptions, groups, and models {#review-organization-subscriptions-groups-and-models}

Use the Model Access page to confirm which subscriptions, groups, and models your organization can use, and the token limit that applies to each model.

## Prerequisites

You are signed in to the MaaS Portal as an organization administrator.

Your provider has issued subscriptions for your organization.

## About this task

Model Access is a read-only view. It lists each subscription with a count of associated groups and models, and it does not show group members. Access to the page depends on the permissions configured for your account in your deployment.

The subscription is the unit of access. There is no per-user grant: a user reaches a model by belonging to a group that the subscription names. This view shows what your organization is entitled to, not which site in the grid will serve a request.

## Procedure

1.  In the MaaS Portal, select **Model Access**.

2.  Find the subscription that you want to review.

    Use the filter selector to choose **Group** or **Model**, then select a group or model to narrow the list.

3.  Expand the count in the **Groups** column to see the group names associated with the subscription.

    Model Access does not list group members. To see or change membership, use your organization's identity provider or broker; see [Update organization group membership](update-organization-group-membership.md).

4.  Expand the count in the **Models** column to review the model names and their displayed token limits.

    A model shown here can be served from more than one site. The limit is per model, not per site, and it applies to your organization's consumption of that model across the grid.


## Verification

You know which groups and models each subscription covers, and which token limits apply. To change subscription details, contact your provider; providers create and manage subscriptions in the provider console.

Model Access is a read-only view and does not confirm that an application can send an inference request. To test a user's access, see [Check organization access and credentials](check-organization-access-and-credentials.md).

## Additional resources

-   [Organization access and responsibilities](organization-access-and-responsibilities.md)
-   [Update organization group membership](update-organization-group-membership.md)
-   [Organization access boundaries and limits](look-up-ai-grid-organization-access-boundaries-and-limits.md)
