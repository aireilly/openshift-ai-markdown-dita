---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# External OIDC authentication for Models-as-a-Service {#about-maas-external-oidc}

In Red Hat OpenShift AI, you can authenticate Models-as-a-Service users through an external OpenID Connect \(OIDC\) identity provider, allowing them to use their existing corporate credentials without requiring OpenShift user accounts.

## Authentication flow {#_authentication_flow .section}

Models-as-a-Service \(MaaS\) uses a two-tier authentication approach with external OIDC providers as follows:

1.  **MaaS platform access**: Users retrieve an OIDC token from the external OIDC provider to access platform APIs. MaaS validates the OIDC token.
2.  **Model access**: Users create API keys through the MaaS API by using their OIDC token. These API keys are used for programmatic access to models through the MaaS API gateway.

!!! note
    When using external OIDC authentication, users create API keys through the MaaS API by using `curl` or other HTTP clients. The OpenShift AI dashboard does not support API key creation for external OIDC users. The dashboard uses OpenShift OAuth for authentication.

This approach provides industry-standard OIDC authentication for user login while maintaining centralized API key management for model access.

## Group-based access control {#_group_based_access_control .section}

MaaS validates external identity provider groups directly from OIDC tokens to determine user access. The OIDC token must include group claims for authorization to work. The validation process follows these steps:

1.  **OIDC provider** defines user groups.
2.  **OIDC token** includes group claims when a user authenticates. For example, a Keycloak token might include `groups: ["/data-scientists", "/ml-engineers"]`. The `groups` claim is required for MaaS authorization.
3.  **MaaS subscriptions** define which groups have access to specific models. For example, a subscription might grant access to the `/data-scientists` group.
4.  **Authorization policies** validate the group claims in the user's OIDC token against the groups defined in subscriptions. If the token includes `/data-scientists` and the subscription grants access to that group, the user is authorized.

Group names in MaaS subscriptions and authorization policies must match the group names in the OIDC token claims verbatim, including any leading slash. MaaS validates groups directly from the token without requiring OpenShift group creation or synchronization. By default, Keycloak includes a leading slash in group names \(for example, `/data-scientists`\); enter group names in subscriptions in the same format as they appear in the token.

!!! important
    Group claims are not included in OIDC tokens by default. You must configure your identity provider to emit a `groups` claim in access tokens. For Keycloak, this requires adding a Group Membership protocol mapper to the OIDC client and enabling **Add to access token**. See the related link at the end of this topic for Keycloak configuration details.

## API key lifecycle {#_api_key_lifecycle .section}

The API key creation process for OIDC-authenticated users follows these steps:

1.  Users retrieve an OIDC token from the external OIDC provider.
2.  Users call the MaaS API with their OIDC token to create an API key.
3.  MaaS validates the OIDC token.
4.  MaaS generates an API key with an expiration period specified in the API request, up to the maximum limit configured in the `MaasTenantConfig` custom resource.
5.  Users use this API key for model access.

!!! important
    API keys capture the user's group memberships at the time of creation. If a user is removed from a group in the external OIDC provider, their existing API keys retain the original group associations and continue to work until revoked or expired. To immediately revoke access, administrators must manually revoke the user's API keys.

## Upgrade compatibility {#_upgrade_compatibility .section}

If you are upgrading from a previous version that used the `Tenant` custom resource for OIDC configuration, existing `Tenant/default-tenant` `externalOIDC` values are migrated to the `AITenant` custom resource automatically during upgrade. No manual migration steps are required.

## Use cases {#_use_cases .section}

**Enterprise deployment**: Organizations with existing identity providers such as Keycloak can integrate MaaS without creating OpenShift accounts for every user, reducing the overhead of managing a large user base.

**Service provider deployment**: Service providers offering MaaS to external customers can authenticate users through a centralized OIDC provider while maintaining subscription-based isolation and quota enforcement.

**Regulated industries**: Organizations with compliance requirements for centralized authentication and audit logging can use external OIDC integration while maintaining MaaS governance features.

## Additional resources

-   [Configure an external OIDC identity provider](configuring-external-oidc-provider-overview.md)
