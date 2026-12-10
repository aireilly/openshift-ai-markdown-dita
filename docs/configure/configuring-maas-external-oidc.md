---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure external OIDC authentication for MaaS {#configuring-maas-external-oidc_maas-oidc}

You can configure Models-as-a-Service \(MaaS\) to authenticate users with an external OpenID Connect \(OIDC\) identity provider, enabling enterprise-wide access by mapping external user groups to MaaS subscriptions for access control and quota enforcement.

To successfully configure external OIDC authentication for MaaS, you must configure both the identity provider \(IdP\) and the OpenShift AI MaaS components. The identity provider must be configured to emit group claims in OIDC tokens, because MaaS uses these claims to determine which models a user can access. Without group claims in the token, MaaS authorization fails even when the OIDC token itself is valid.

The configuration process has two stages:

1.  **Configure the OIDC identity provider**: Set up your identity provider \(such as Keycloak\) to issue tokens that include group membership information. This involves creating or modifying an OIDC client with the correct protocol mappers and scope settings to emit a `groups` claim in access tokens.
2.  **Configure MaaS to use the external OIDC provider**: Edit the `AITenant` custom resource to specify your OIDC provider's issuer URL and client ID. Then create MaaS subscriptions that reference the same group names that appear in your OIDC tokens.

Group claims are not emitted by OIDC providers by default. You must explicitly configure a Group Membership protocol mapper in your identity provider and assign it to the OIDC client's scope. Skipping this step causes MaaS authorization to fail because the required `groups` claim is absent from the token.

## Additional resources

-   [Manage API keys using the MaaS API](manage-api-keys-using-api.md)
-   [Create a subscription using YAML](create-maas-subscription-yaml.md)
