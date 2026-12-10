---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Check organization access and credentials {#check-organization-access-and-credentials}

Work through the checks that decide whether an access problem is within your organization's control.

## Prerequisites

You know the user's full user name, the model they need, and the subscription that should provide it.

## About this task

Run the checks in order and stop at the first one that fails. Each check rules out one layer described in [Organization access troubleshooting](resolve-organization-access-problems.md).

## Procedure

1.  Confirm that the user signs in with the account your organization federates.

    Ask the user to sign out and sign in again if your identity provider caches group information.

2.  In the MaaS Portal, select **Model Access** and find the subscription that should provide the model.

    Model Access is read-only and does not list group members. If the subscription or the model is missing, stop here and contact your provider.

3.  Expand the Groups count for that subscription and note the group names.

4.  In your organization's identity provider or broker, confirm that the user belongs to one of those groups.

    If the user is missing from the group, add them; see [Update organization group membership](update-organization-group-membership.md). If group membership is correct, continue.

5.  Confirm that the application uses a valid API key for the same subscription, with the authentication method that your MaaS deployment supports.

    Keys can be inactive or expired, and a group change does not revoke them. Check the key's status on the API keys page, and have the user create a new key if needed.

6.  Have the user send a test inference request through the sign-in and inference journey for your deployment.

    Model Access listing a subscription does not prove that a request succeeds. The request is routed to a site that serves the model; a failure here can therefore be a provider-side publication or site problem rather than an access problem.


## Verification

If every check passes and the request still fails, the fault is outside your organization's control. Report it to your provider as described in [When to contact your provider](when-to-contact-your-provider.md).

## Additional resources

-   [Organization access troubleshooting](resolve-organization-access-problems.md)
-   [Organization access boundaries and limits](look-up-ai-grid-organization-access-boundaries-and-limits.md)
