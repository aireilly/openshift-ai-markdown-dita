---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Organization access and responsibilities {#organization-access-and-responsibilities}

See how an AI grid, a provider-created subscription, organization identity, group membership, and API keys combine to give your users access to subscribed models.

Your organization is the customer entity and the access boundary. Access to subscriptions and model entitlements is scoped to an organization, and in the current design each user belongs to one organization at a time.

The environment is an AI grid: OpenShift AI clusters that share one model-access control plane. A model runs on the cluster where it is deployed, and requests are served from that site. When your provider publishes a model deployment to the grid, the same model can be reached from more than one site without your organization subscribing to it more than once. You never select a site, and the site that serves a request can change without any change to your subscription.

Access works in five layers. Your provider creates a subscription that grants named groups access to specified models and sets a token limit for each model. The provider also federates your organization's identity provider, so that those group names resolve to your users. A user signs in to the MaaS Portal through single sign-on, creates an API key for an application or script, and sends inference requests with that key. The grid then routes the request to a site that serves the model.

Break any layer and the user cannot reach the model, which is why *Resolve organization access problems* in *Related information* starts by identifying the layer at fault. The division is simple: the provider owns federation, the subscription, and the site. You own group membership. The user owns the key.

## Responsibilities by role {#responsibilities .section}

A role is a set of responsibilities, not a person; one role is often held by several people or teams.

**Who does what**

| Role | Responsibilities |
|---|---|
| Provider | Operates the AI grid. Enrolls sites and confirms they are ready to serve. Creates and manages organization subscriptions in the provider console, including the subscribed groups, models, and per-model token limits. Federates the organization's identity provider. Publishes supported, already-configured model deployments to sites and configures the entry endpoint. Publication makes an existing model deployment reachable across sites; it does not deploy the model and does not grant MaaS subscription access. |
| Organization administrator | Manages group membership in the organization's identity provider or broker. Reviews subscriptions, groups, models, and displayed token limits in Model Access; reviews the key details the portal exposes for your account; reviews organization usage in the observability dashboard. |
| Organization user | Signs in through the organization's single sign-on flow, creates a personal API key for an application or script, and sends inference requests with it. Reviews their own usage. |

## Organization identity and group access {#identity-and-groups .section}

The provider configures the identity and organization settings for MaaS and federates your organization's identity provider. You manage which users are in the groups that the provider's subscriptions name. If another team owns group membership, work with them to make the change; see *Update organization group membership* in *Related information*.

Users sign in with the account your single sign-on flow federates. If a user's group membership is correct but MaaS does not recognize the organization or the group, contact your provider to check the organization's MaaS configuration.

Usage dashboards attribute data by the organization in the user's sign-in identity. A user who is not a member of an organization can still reach models through group access, but the organization's usage view does not include that user and the user's own usage view shows no data. Add the user to the organization in the identity provider.

## API keys {#api-keys .section}

A user creates an API key for their own application or script after signing in to the MaaS Portal. The key is used with the MaaS API without repeating portal sign-in for each request. An organization administrator cannot create a key for another user.

A key records the group membership that existed when it was created. Changing group membership does not revoke keys that were already issued, so removing a user from a group does not by itself stop that user's applications. And whether you can review or revoke another user's keys depends on the permissions configured for your account.

To review what your organization is entitled to, see *Review organization subscriptions, groups, and models* in *Related information*. To remove access, see *Update organization group membership* and *Review and revoke user API-key access*. For the actions the MaaS Portal does and does not give you, see *Organization access boundaries and limits* in *Related information*.

## Additional resources

-   [Resolve organization access problems](resolve-organization-access-problems.md)
-   [Update organization group membership](update-organization-group-membership.md)
-   [Review and revoke user API-key access](revoke-user-api-keys-after-group-access-changes.md)
-   [Review organization subscriptions, groups, and models](review-organization-subscriptions-groups-and-members.md)
-   [Organization access boundaries and limits](look-up-ai-grid-organization-access-boundaries-and-limits.md)
