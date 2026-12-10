---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install the OpenShell gateway and dashboard {#GUID-97c1a212-7864-48c6-93bd-e98384951a07}

Use the OpenShell Python installer to deploy a PostgreSQL-backed gateway and the standalone dashboard as two Helm releases in one OpenShift namespace.

## Prerequisites

-   You meet the requirements in [OpenShell installation prerequisites](openshell-installation-prerequisites.md), including access to the release-matched installer, example configuration, charts, and images.
-   You completed [Configure OIDC for OpenShell](configure-oidc-for-openshell.md) and have the identity provider settings, protected dashboard client secret file, and issuer CA certificate if required.
-   You have a separately provisioned PostgreSQL database that the gateway can reach from the target namespace. You have the connection URI with the TLS settings for that database.
-   You are logged in to OpenShift with permission to install OpenShell resources.
-   For a restricted network, you completed the additional image, chart, and dependency preparation.

## About this task

Run the commands in Bash on your installation workstation from the directory that contains `deploy/rhoai/install.py`. The installer creates the gateway database connection Secret and installs both Helm releases separately from the OpenShift AI Operator.

Use the current kubeconfig context for the installer and cluster commands. If you specify the installer's --context option, use the same target for preflight, installation, and your cluster checks.

Use the following settings when you edit the installer configuration. Relative paths resolve from the directory that contains the configuration file.

| Setting | Value |
|---|---|
| **namespace** | The OpenShift namespace for the gateway and dashboard. |
| **gateway.chart**, **gateway.version**, **dashboard.chart**, **dashboard.version** | The chart locations and versions for this release. |
| **gateway.images**, **dashboard.images** | The release-matched digest references for the gateway, dashboard, dashboard OAuth2 Proxy, supervisor, and sandbox images. |
| **gateway.database.mode**, **gateway.database.uri\_file** | Set the mode to `postgresql` and specify the path to the protected database URI file. The example uses `gateway-db-uri.txt`. |
| **gateway.host**, **dashboard.host** | Optional explicit hostnames. By default, the installer derives the hostnames from the namespace and ingress domain. |
| **oidc.provider**, **oidc.issuer** | The provider type and full issuer URL from your OIDC configuration. |
| **oidc.client\_id**, **oidc.client\_secret\_file** | The dashboard client ID and the path to its protected secret file. |
| **oidc.audience**, **oidc.cli\_client\_id** | The gateway API audience and the public CLI client ID registered with your identity provider. |
| **oidc.roles\_claim**, **oidc.admin\_role**, **oidc.user\_role** | The token claim that contains roles and the role names for gateway administrators and users. |
| **oidc.ca\_file** | The path to the trusted issuer CA file if the OIDC issuer uses a private CA. Omit this setting when the issuer certificate is publicly trusted. |

## Procedure

1.  Confirm the target OpenShift cluster and kubeconfig context:

    ```terminal
    oc whoami --show-server
    kubectl config current-context
    ```

2.  Identify the cluster ingress domain:

    ```terminal
    oc get ingresses.config.openshift.io cluster -o jsonpath='{.spec.domain}{"\n"}'
    ```

    Confirm that the resulting dashboard hostname matches the callback registered with your identity provider.

3.  Create a private configuration directory:

    ```terminal
    export CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/openshell-rhoai"
    mkdir -p "$CONFIG_DIR" && chmod 700 "$CONFIG_DIR"
    ```

4.  Copy the release-matched PostgreSQL example to create a configuration file:

    ```terminal
    (
      umask 077 &&
      set -o noclobber &&
      cat < deploy/rhoai/config-examples/config.example-rhoai-3.6-postgresql-keycloak.json > "$CONFIG_DIR/config.json"
    )
    ```

    Adjust the example path if your installer distribution uses a different location. If `config.json` already exists, make a private backup and compare it with the example before you edit it.

5.  Edit `$CONFIG_DIR/config.json` with the settings for your deployment. Use the configuration table to check the namespace, chart and image references, PostgreSQL settings, and OIDC settings.

6.  Prepare the credential and trust files that the configuration references.

    1.  Confirm that the protected dashboard client secret file is present and nonempty. If you configured an issuer CA file, confirm that it contains the trusted issuer CA certificate.

    2.  Save the PostgreSQL URI from your database administrator as a single line in the file specified by **gateway.database.uri\_file**.

        Adjust the filename to match your configuration. Run the following command to enter the URI without echoing it and save it in a private file:

        ```terminal
        (
          umask 077 &&
          set -o noclobber &&
          IFS= read -rs -p 'PostgreSQL URI: ' DB_URI &&
          printf '\n' &&
          printf '%s' "$DB_URI" > "$CONFIG_DIR/gateway-db-uri.txt"
        )
        ```

        For an existing installation that needs a new URI, follow your approved credential rotation procedure.

7.  Check the configuration and render both Helm charts:

    ```terminal
    ./deploy/rhoai/install.py --config "$CONFIG_DIR/config.json" --check
    ```

    This check requires access to both charts and the installer dependencies. It runs without contacting the cluster.

    The installer reports that both charts rendered successfully.

8.  Run cluster preflight:

    ```terminal
    ./deploy/rhoai/install.py --config "$CONFIG_DIR/config.json" --preflight
    ```

    Review the target context, namespace, database mode, and warnings. Resolve any errors before proceeding. Verify image pull access and database reachability separately.

    The installer reports that preflight passed and that no installation resources were changed.

9.  Install the gateway and dashboard:

    ```terminal
    ./deploy/rhoai/install.py --config "$CONFIG_DIR/config.json"
    ```


## Verification

The installer deploys the `openshell` and `openshell-dashboard` Helm releases and prints their URLs. Record both URLs for deployment verification and the developer handoff.

## Next steps

Follow [Verify the OpenShell deployment](verify-the-openshell-deployment.md).
