---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Organization access boundaries and limits {#look-up-organization-access-boundaries-and-limits}

See what an organization admin can and cannot see or change in the MaaS Portal.

The MaaS Portal gives you a fixed set of organization-scoped controls. Everything outside that set belongs to your provider or to your organization's identity team, and no amount of portal access lets you change it.

## What you can do {#can .section}

-   Review your organization's provider-issued subscriptions, their associated groups and models, and the displayed token limits in **Model Access**.
-   Check and change group membership in your organization's supported identity provider or broker.
-   Review the user API-key information that the MaaS Portal exposes to your account, and revoke keys where your account has those controls.
-   Confirm that a user can reach a model through the supported sign-in and inference journey.

## What you cannot do {#cannot .section}

-   Create or change provider-managed subscriptions, group or model associations, or provider-issued limits.
-   Configure sites, destination credentials, or routing settings.
-   See or choose which site in the grid serves a request. The grid selects a site for each request, and that choice can change without any change to your subscription.
-   See another organization's data or usage, including usage recorded on a site that your organization also uses.
-   See usage for a user who is not a member of your organization. Usage views include only records that carry your organization's identity, and an account without an organization membership receives no usage data even when its groups allow model access.
-   Add or remove group members from the Model Access view, which is read-only and does not list group members.
-   Deploy, copy, place, update, or delete models.

When a user's problem needs a change outside these boundaries, the fix belongs to someone else. *When to contact your provider* in *Related information* lists which problems only the provider can resolve and what to include when you report one.

## Additional resources

-   [When to contact your provider](when-to-contact-your-provider.md)
-   [Organization access and responsibilities](organization-access-and-responsibilities.md)
