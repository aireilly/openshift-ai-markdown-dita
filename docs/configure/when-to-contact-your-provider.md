---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# When to contact your provider {#when-to-contact-your-provider}

Know which access problems only your provider can resolve, and what to include when you report them.

## Problems only your provider can resolve {#provider-only .section}

| What you see | What your provider checks |
|---|---|
| An expected subscription, group, or model is missing from Model Access. | The organization's subscriptions, the groups each subscription names, and the models each subscription covers. |
| A user cannot sign in, or MaaS does not recognize the organization or group after membership is corrected. | Identity federation and the organization's MaaS configuration. |
| A model is subscribed but does not appear, or is not reachable at all. | Model publication, the entry endpoint, and the site's admission state. |
| A destination authentication or trust check fails. | The destination credentials and the entry endpoint configuration. |
| Requests fail for every user, or one site is slow or unavailable. | Site authorization, routing, and model service health. |
| You cannot review or revoke another user's API keys. | Whether cross-user key controls are enabled for your account in the deployed MaaS Portal. |
| Organization usage is missing or incomplete. | Usage collection and connectivity to the reporting backend. Token counts are not billing-grade and are not authoritative chargeback data. |

## What to include in your report {#what-to-send .section}

-   The exact status or error message that the user's deployment returns.
-   The user's full user name, the organization ID, and the affected group.
-   The subscription and model names, and the token limit that should apply.
-   The name and last-use time of the API key involved, if the problem is limited to one application.
-   Whether the failure affects one user, one application, one model, or every request.

Narrowing the report this way tells your provider whether to look at identity, the subscription, publication, or the site that serves the model, and avoids a round trip.

## Checks to complete first {#before-you-report .section}

Complete [Check organization access and credentials](check-organization-access-and-credentials.md) before you report a problem that appears to be a subscription or site fault. If a check fails inside your organization, you can often resolve the problem without involving your provider.
