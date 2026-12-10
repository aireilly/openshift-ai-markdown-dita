---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Subscriptions and organization access {#configure-provider-subscriptions-and-entitlements}

Understand how a subscription, the organization, and identity-provider groups combine to grant access, and which parts each role controls.

A subscription is the unit of access. It names an organization, a priority, the groups allowed to use the service, the models those groups can reach, and a per-model token limit. You create it in the provider console, and an organization can have more than one.

For this release, the provider runs one shared Models-as-a-Service \(MaaS\) deployment and one shared OpenID Connect \(OIDC\) configuration. Each organization authenticates through its own identity provider, federated to that shared configuration. Do not create a separate MaaS deployment or OIDC configuration per organization; if a single organization needs different access for different teams, add a subscription rather than a deployment.

## What the association does and does not do {#understand_organization_and_subscription_access .section}

Associating a subscription with an organization does not by itself grant inference access. MaaS authorization policies determine which models users can reach, and the subscription's groups must also be present in the user's token. Administration authorization is separate from inference authorization: a user who can administer a subscription is not thereby entitled to call the models in it.

Three things therefore have to be true at once, and each is owned by a different role: the subscription includes the model and the group; the organization's identity provider returns that group name in the user's token; and a MaaS authorization policy allows the group to reach the model. Break any one and the request fails in the same way, which is why troubleshooting topics identify the failed layer before changing anything.

## Reviewing access {#review .section}

An organization admin reviews the assigned subscriptions, groups, models, and displayed limits in **MaaS Portal** &gt; **Model Access**. That view does not show group members and does not allow subscription changes; the organization manages membership in its own identity provider, using the group names agreed with the provider.

## Additional resources

-   [Roles and responsibilities](ai-grid-governance-overview_3-6.md)
-   [Organization identity and access boundaries](ai-grid-provider-identity-onboarding-boundary.md)
