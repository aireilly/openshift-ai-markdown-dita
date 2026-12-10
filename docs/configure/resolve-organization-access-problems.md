---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Organization access troubleshooting {#resolve-organization-access-problems}

Find which layer is blocking a user's access to a subscribed model, and who can fix it.

Access fails at exactly one of five layers. Work through them in this order, because each one assumes the previous ones are correct:

1.  **Account**: the user signs in with the account that your organization's identity provider federates.
2.  **Group**: the user belongs to a group that the provider's subscription names.
3.  **Subscription**: the subscription includes the model the user needs.
4.  **API key**: the application presents a valid, unexpired key for that subscription.
5.  **Site**: the model is published, routed, and healthy on a site that the grid can reach.

Opening Model Access proves none of the last two layers. A user can see a subscription and still fail to send a request. If every layer that belongs to your organization is correct and requests still fail, the fault is in the provider's layers and you cannot fix it from the portal.

**Where to start**

| What you see | Check first | Who can fix it |
|---|---|---|
| A user cannot sign in to the MaaS Portal. | Account and federation: is the user signing in with the federated account? | You or your identity team; your provider for federation errors |
| Model Access does not open, or an expected subscription or model is missing. | Subscription and group assignment. | Provider |
| The model is listed but a request is denied for one user. | Group membership, then the user's API key. | You, then the user |
| Requests fail for one application only. | Key validity, expiry, subscription association, and the authentication method your deployment supports. | User; your MaaS administrator if the key is rejected |
| Requests fail for everyone, or a request is slow or unavailable. | Publication, the entry endpoint, and site health. | Provider |

If the problem is within your control, see *Check organization access and credentials*. If it is not, *When to contact your provider* lists what the provider checks and what to include in your report.

## Additional resources

-   [Check organization access and credentials](check-organization-access-and-credentials.md)
-   [When to contact your provider](when-to-contact-your-provider.md)
-   [Organization access boundaries and limits](look-up-ai-grid-organization-access-boundaries-and-limits.md)
