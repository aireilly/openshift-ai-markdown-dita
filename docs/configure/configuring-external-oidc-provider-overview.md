---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure an external OIDC identity provider {#configuring-external-oidc-provider-overview}

Configure an external OpenID Connect \(OIDC\) identity provider, such as Keycloak, to emit group membership claims in access tokens. Models-as-a-Service \(MaaS\) requires these claims to authorize users against subscription-defined access groups.

For Models-as-a-Service \(MaaS\) to use external OIDC authentication, the identity provider must include a `groups` claim in OIDC tokens. MaaS uses this claim to authorize users against subscription-defined groups. Group claims are not enabled by default in most OIDC providers, including Keycloak — you must configure them explicitly.

The following sections describe how to configure Keycloak, a common OIDC provider, to emit group claims. If you use a different OIDC provider, apply the equivalent settings for that provider.

## Keycloak client configuration requirements {#keycloak-client-requirements .section}

To make Keycloak include group membership in OIDC tokens, configure the following settings for the OIDC client that MaaS uses:

Group Membership protocol mapper
:   Add a Group Membership mapper to the OIDC client or to a client scope assigned to the client. Set the **Token Claim Name** to `groups` and enable **Add to access token**. This causes Keycloak to include a `groups` array in the access token whenever a user authenticates.

Full Scope Allowed
:   Enable **Full Scope Allowed** on the client, or assign the client scope that contains the Group Membership mapper to the client's assigned scopes. Without this setting, Keycloak may not include group information even when a mapper is defined.

!!! note
    By default, Keycloak emits group names with a leading slash \(for example, `/data-scientists`\). MaaS compares group names from the token verbatim against subscription entries. Enter group names in subscriptions exactly as they appear in the token — including the leading slash — unless you configure Keycloak to suppress the full group path. To suppress the leading slash, disable the **Full group path** option in the Group Membership mapper settings.

## Verifying the group claim {#verify-group-claim .section}

After configuring the mapper, verify that the `groups` claim appears in tokens before configuring MaaS. Obtain a user access token from Keycloak by using an interactive flow such as authorization code or device grant, then decode the access token payload to confirm the `groups` field is present.

To decode an access token you have already obtained, run the following command, replacing `<access-token>` with the token value:

```terminal
$ python3 -c "import base64,sys,json; p=sys.argv[1].split('.')[1]; p+='='*(4-len(p)%4); print(json.dumps(json.loads(base64.urlsafe_b64decode(p).decode()),indent=2))" <access-token>
```

The decoded payload must contain a `groups` field that lists the user's group memberships. If the field is absent, review your mapper configuration and scope assignments. Note the exact format of the group names in the output — you must use this same format when creating MaaS subscriptions.
