---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Onboard organizations and govern model access {#GUID-383e54ea-a1b6-430d-84ac-823ac81e9ea9}

Create a subscription, federate the organization's identity provider, and confirm that the subscribed groups resolve to real users.

Onboarding an organization gives it access to published models without giving it access to your infrastructure. You do not create users, share clusters, or issue per-user credentials. You create a subscription that names groups, and you federate the organization's identity provider so those group names resolve to that organization's own people.

Onboarding has three parts, and all three must be correct before a user can reach a model:

1.  **The subscription** names the organization, a priority, the groups allowed to use the service, the models those groups can reach, and a per-model token limit. You create it in the provider console.
2.  **Identity federation** connects the organization's identity provider or broker to MaaS so that the group names in the subscription resolve to real users. Federation is a provider responsibility.
3.  **Group membership** is maintained by the organization admin in their own identity provider. Adding a user to a subscribed group is what grants that user access; there is no separate grant step.

Access is scoped to the organization, and in the current design each user belongs to one organization at a time. The subscription is the unit of onboarding, so a change to what an organization can reach is a change to its subscription, not a change to individual users.

Two boundaries cause most onboarding problems. A provider never manages individual users inside an organization, and an organization admin never changes a subscription or its limits. When a user cannot reach a model, determine which boundary failed before changing anything; see Resolve organization access problems in Related information.

## Additional resources

-   [Subscriptions and organization access](configure-provider-subscriptions-and-entitlements.md)
-   [Organization identity and access boundaries](ai-grid-provider-identity-onboarding-boundary.md)
-   [Create an organization subscription](create-organization-subscription.md)
