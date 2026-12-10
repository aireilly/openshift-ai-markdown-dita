---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# OpenShell installation prerequisites for a restricted network {#GUID-88c91d8c-1290-4b93-8338-e63c85a2dcd6}

Identify the network access, mirrored content, and external services required to deploy OpenShell on a restricted network.

## Network access {#section_1 .section}

Complete the [OpenShell installation prerequisites](openshell-installation-prerequisites.md). Use the Red Hat OpenShift AI disconnected installation guide for shared image mirroring and registry setup. Confirm that your network policy permits the connections in the following table.

| Origin | Required access |
|---|---|
| Mirror preparation machine | Access to the approved source registries and a way to transfer the required images and operator catalog content to the mirror. |
| Installation workstation | Access to the OpenShift API and an OCI registry that serves the gateway and dashboard Helm charts. Make the release-matched installer, configuration example, and installer dependencies available on the workstation. |
| OpenShift nodes | Access to the image mirror, with the registry credentials and certificate trust needed to pull the required images by digest. |
| OpenShell gateway | Access from the OpenShell namespace to the separately provisioned PostgreSQL database, with the connection settings and certificate trust required by the database. |
| OpenShell gateway and dashboard | Trusted HTTPS access to the endpoints required by the configured OpenID Connect \(OIDC\) identity provider. |
| User workstations | Access to the OIDC issuer for browser sign-in and to the gateway or dashboard endpoint for the client in use. Make the release-matched OpenShell CLI available to CLI users. |

## Artifact preparation {.section}

-   Use a mirrored operator catalog that includes the required Red Hat build of Agent Sandbox Operator package and operand images.
-   If the installation workstation cannot reach the approved chart sources, stage both release-matched Helm charts in an OCI registry that it can reach.
-   If you run PostgreSQL or the identity provider as workloads on the restricted network, include any images and operator catalog content their deployment requires.
