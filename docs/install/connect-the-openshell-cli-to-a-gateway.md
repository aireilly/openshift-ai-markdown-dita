---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Connect the OpenShell CLI to a gateway {#GUID-def1af82-948e-431a-ab3d-d90dfdbaeeb2}

Register the gateway, sign in through your identity provider, and confirm that OpenShell recognizes your account.

## Prerequisites

-   You have the OpenShell CLI version specified for your deployment and an identity provider account with the appropriate OpenShell role.
-   Your OpenShell administrator provided the gateway URL, OpenID Connect \(OIDC\) issuer URL, public CLI client ID, gateway API audience, and any CA certificates required to trust the issuer and gateway.
-   Your workstation can reach the gateway and your browser can reach and trust the identity provider.

## About this task

The gateway and the OIDC issuer can use different CAs. Use your administrator's certificate trust settings for each endpoint. Run the commands in the same Bash shell.

## Procedure

1.  Choose an unused local gateway name and replace *gateway\_name* with that name:

    ```terminal
    GATEWAY_NAME="gateway_name"
    GATEWAY_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/openshell/gateways/$GATEWAY_NAME"
    ```

2.  If your administrator supplied a gateway CA certificate, replace *gateway\_ca\_file* with the path to that certificate and save it in the CLI's gateway trust directory:

    ```terminal
    install -d -m 700 "$GATEWAY_DIR/mtls" &&
    install -m 600 "gateway_ca_file" "$GATEWAY_DIR/mtls/ca.crt"
    ```

3.  If the CLI needs a separate trust bundle for a private OIDC issuer CA, replace *system\_ca\_bundle* and *issuer\_ca\_file* with the paths to your workstation's system CA bundle and the trusted issuer CA certificate. Configure the CLI to use the combined bundle:

    ```terminal
    install -d -m 700 "$GATEWAY_DIR" &&
    (umask 077 && cat "system_ca_bundle" "issuer_ca_file" > "$GATEWAY_DIR/oidc-ca-bundle.pem") &&
    export SSL_CERT_FILE="$GATEWAY_DIR/oidc-ca-bundle.pem"
    ```

    If you open a new shell, set `SSL_CERT_FILE` there before using the CLI with this issuer.

4.  Register the gateway. Replace the issuer URL, CLI client ID, API audience, and gateway URL placeholders with the values your administrator provided:

    ```terminal
    openshell gateway add --name "$GATEWAY_NAME" \
      --oidc-issuer "oidc_issuer_url" \
      --oidc-client-id "cli_client_id" \
      --oidc-audience "api_audience" \
      "gateway_url"
    ```

    If registration opens a browser, complete sign-in with your own identity provider account.

5.  If you still need to sign in, start browser sign-in for the gateway:

    ```terminal
    openshell gateway login "$GATEWAY_NAME"
    ```

    Complete sign-in with your own identity provider account.

6.  Check that the newly registered gateway is selected and its URL matches the URL from your administrator:

    ```terminal
    openshell gateway list
    ```

7.  Confirm which identity OpenShell recognizes for the selected gateway:

    ```terminal
    openshell whoami
    ```

    The CLI shows your expected account.


## Next steps

If you have the OpenShell user role, verify access to the workspace that your administrator assigned to you.
