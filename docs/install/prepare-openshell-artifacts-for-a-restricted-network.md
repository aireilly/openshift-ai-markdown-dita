---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prepare OpenShell artifacts for a restricted network {#GUID-27dd7bf9-433e-4a1c-aaa4-c1b35ffd4543}

Complete the OpenShell image inventory and make the installer, operator content, and Helm charts available within the approved network boundary.

## Prerequisites

You meet the [OpenShell installation prerequisites for a restricted network](openshell-installation-prerequisites-for-a-restricted-network.md) and have access to the image mirror.

## Procedure

1.  Compare the image references in the release-matched OpenShell configuration and Helm charts with the digests available in your mirror.

    -   Check the gateway, dashboard, supervisor, sandbox runtime, and default sandbox images. Make the gateway image available before installation because the certificate-generation Job uses it. Check the charts for any additional images used by Jobs or hooks.
    -   Check the dashboard OAuth2 Proxy image separately. The Red Hat OpenShift AI example configures an image from `registry.access.redhat.com/hi/oauth2-proxy`. Use the digest specified for your release.
    -   Include any custom sandbox images you plan to use. If you deploy PostgreSQL or the identity provider as workloads on the restricted network, check the images and operator catalog content required for those deployments.
2.  Mirror the missing image digests and the required Red Hat build of Agent Sandbox Operator catalog content.

    Follow [Mirror images to a private registry for a disconnected installation](mirroring-images-to-a-private-registry-for-a-disconnected-installation.md). Add any missing image digest references under `mirror.additionalImages` in your `ImageSetConfiguration`. Include the required Agent Sandbox Operator package and operand images in the mirror.

    The destination registry can serve each required image by digest and provides the catalog content for the selected release.

3.  Make the release-matched gateway and dashboard Helm charts available to the installation workstation.

    If the workstation can reach the approved chart sources, use those OCI chart locations. Otherwise, stage the charts in an OCI registry that the workstation can reach. Use a preparation machine with access to the chart sources and destination registry. Authenticate to the destination registry on that machine before copying if it requires credentials. Authenticate separately on the installation workstation if it needs credentials to retrieve the charts.

    The installation workstation can access both charts at their required versions, with the necessary registry credentials and certificate trust. Record the OCI chart locations and versions for the installer configuration. Cluster image mirror policies apply to container image pulls. Helm retrieves charts from the OCI locations in the installer configuration.

4.  Confirm that the release-matched installer, configuration example, and installer dependencies are available on the installation workstation. Make the matching OpenShell CLI available on the workstation that you will use to verify the deployment.
