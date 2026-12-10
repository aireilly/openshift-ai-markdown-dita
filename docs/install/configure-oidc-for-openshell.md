---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure OIDC for OpenShell {#GUID-7a93290d-be2f-4a7f-a885-8c7f86423509}

Prepare the identity provider settings that the OpenShell installer needs for gateway authorization and dashboard and CLI sign-in.

## Prerequisites

-   You can configure clients and role mappings in the OpenID Connect \(OIDC\) identity provider, or you can work with the identity administrator.
-   You know the target namespace and the gateway and dashboard hostnames planned for the deployment.

## Procedure

1.  Identify the full issuer URL. For Keycloak, use the OpenShell application realm.

    If the issuer certificate uses a private CA, obtain the trusted CA certificate and add `--cacert "issuer_ca_file"` before the URL in the command. Keep that certificate for the installer. Replace *issuer\_url* with the full URL and verify that the discovery endpoint is reachable over trusted HTTPS:

    ```terminal
    curl --fail --silent --show-error "issuer_url/.well-known/openid-configuration"
    ```

    The discovery document returns an `issuer` value that matches the issuer URL you plan to use.

2.  Register a confidential client for the dashboard and configure its HTTPS callback URL.

    In the Keycloak configuration, use `https://dashboard_host/oauth2/callback`, where *dashboard\_host* is the planned dashboard hostname. Record the client ID and save the client secret in a file readable only by the account that runs the installer.

3.  Register a public client for the OpenShell CLI with Proof Key for Code Exchange \(PKCE\) and the `S256` challenge method.

    Record the CLI client ID. Use the same ID in the OpenShell installer configuration and when you register the gateway in the CLI.

4.  Configure the gateway API audience and include it in the access tokens that the dashboard and CLI use to call the gateway.

    Use the configured API audience as **oidc.audience** in the installer configuration.

5.  Configure the role claim in the access token and map accounts to the applicable OpenShell administrator or user role.

    The RHOAI Keycloak example uses `realm_access.roles` with `openshell-admin` and `openshell-user`. Match the token claim path and role names in the identity provider to **oidc.roles\_claim**, **oidc.admin\_role**, and **oidc.user\_role** in the installer configuration. Assign workspace membership separately in OpenShell.


## Verification

The issuer URL, dashboard and CLI client IDs, protected dashboard client secret file, gateway API audience, role settings, and any issuer CA file are ready for the OpenShell installer.
