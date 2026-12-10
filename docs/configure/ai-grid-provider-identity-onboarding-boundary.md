---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Organization identity and access boundaries {#ai-grid-provider-identity-onboarding-boundary}

Review how identity claims identify an organization, and which parts of the identity model the provider controls.

The identity model uses one shared OpenID Connect \(OIDC\) issuer and one shared MaaS deployment for multiple organizations. The customer operates the identity broker; Red Hat build of Keycloak is the reference implementation. The broker token carries a flat `org_id`, an optional `org_name`, `roles`, and plain group names in `groups`. OpenShift AI does not deploy or federate the broker itself: you operate it, and the provider federates it to MaaS.

The broker must be an OpenID Connect provider that returns the claims described in Map organization, role, and group claims. Red Hat build of Keycloak is the reference implementation and the configuration that is validated for this release; a broker that you build on upstream Keycloak uses the same OIDC and claim configuration.

!!! note
    In MaaS documentation, the shared deployment that multiple organizations authenticate against is called a tenant. That term applies to MaaS only. It is not a term for the grid or for anything an organization administrator operates.

Users sign in to the MaaS Portal at `/maas-portal` through single sign-on \(SSO\). MaaS uses `org_id` to identify the user's organization, and uses `groups` together with provider-issued subscriptions to authorize model access. The `roles` claim supports MaaS administrative permissions; use the current MaaS identity documentation for the exact role scope. Administrative permission does not by itself grant inference access.

## Configure the shared identity broker {#configure_the_shared_identity_broker .section}

Deploy and operate a broker that both users and MaaS can reach. Red Hat build of Keycloak is the reference implementation.

If you use a corporate identity provider, federate it to the broker through OIDC or SAML. Configure first sign-in to create or link the broker account without collecting the user's corporate password. If you do not use a corporate identity provider, manage user accounts in the broker's own identity store.

Coordinate with the MaaS administrator for the portal client, callback URL, and OIDC settings. See the MaaS external OIDC configuration documentation for the MaaS-side requirements.

## Map organization, role, and group claims {#map_organization__role__and_group_claims .section}

Configure the broker token with a stable issuer and subject \(`iss` and `sub`\), a broker-assigned `org_id`, an optional `org_name`, `roles`, and plain group names in `groups`. MaaS uses `org_id` to identify the organization for inference requests. Align the group values with the group names associated with the organization's subscriptions.

Use the canonical MaaS identity documentation for claim validation and for the administrative permissions supported in your OpenShift AI version.

The provider associates the broker's group names with the organization's subscriptions. Organization admins manage group membership through the broker or the corporate identity provider. Users sign in to `/maas-portal` through SSO and then create their own API keys for programmatic access.

## Where the provider's responsibility ends {#boundary .section}

The provider federates the broker and selects which group names a subscription includes. The provider does not create users, does not choose which people belong to a group, and does not issue per-user credentials. The organization admin owns group membership; the organization user owns their own API keys. An organization admin cannot create a key for another user.

## Additional resources

-   [Subscriptions and organization access](configure-provider-subscriptions-and-entitlements.md)
-   [Revoke user API keys](revoke-admin-api-key.md)
