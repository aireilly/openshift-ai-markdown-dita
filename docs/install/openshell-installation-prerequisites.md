---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# OpenShell installation prerequisites {#GUID-856465a5-a257-4c53-a579-b4e972fd60a1}

Check the cluster, workstation, artifact access, PostgreSQL, and identity provider requirements before you install OpenShell.

## Cluster and workstation {.section}

-   A supported OpenShift cluster with Red Hat OpenShift AI 3.6 and a ready Red Hat build of Agent Sandbox Operator deployment.
-   Access to the target cluster and permissions to create, update, and inspect the namespace and cluster resources that the installer uses.
-   A workstation with access to the OpenShift API. Make Python 3.12 and PyYAML 6.0.3 available to `uv`. Install Helm, `kubectl`, `oc`, and `openssl`. Use clients compatible with the target cluster.

## Installer and container images {.section}

-   The release-matched OpenShell Python installer, RHOAI PostgreSQL configuration example, and OpenShell CLI.
-   Workstation access to the OCI registries that host the gateway and dashboard Helm charts referenced by the configuration.
-   Cluster access and credentials to pull the required images by digest. In a connected installation, the RHOAI gateway, dashboard, supervisor, and sandbox images come from `registry.redhat.io`. The dashboard also requires the OAuth2 Proxy image from `registry.access.redhat.com`.

## PostgreSQL and workspace storage {.section}

-   A separately provisioned PostgreSQL database that the OpenShell gateway can reach from its namespace. Obtain the connection URI, credentials, and TLS settings from your database administrator.
-   A storage class for sandbox workspace volumes. If you deploy PostgreSQL in the cluster, arrange storage for it separately.

If PostgreSQL uses a private CA, confirm that the gateway trusts it. The Python installer has no setting to supply a database CA. The OIDC issuer CA applies to identity provider connections.

## Authentication {.section}

Configure an OpenID Connect \(OIDC\) identity provider that the OpenShell workloads and user clients can reach over trusted HTTPS. Obtain the issuer URL, confidential dashboard client ID and protected secret file, gateway API audience, role claim and role names, and public CLI client ID. If the issuer uses a private CA, obtain the issuer CA certificate. Agree on the gateway and dashboard hostnames with your identity administrator so that the registered dashboard callback matches the deployment.
