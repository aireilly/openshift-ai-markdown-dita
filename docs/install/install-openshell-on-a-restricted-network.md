---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install OpenShell on a restricted network {#GUID-494aa7db-c282-4e42-813a-b34ce7ea9243}

Use the standard OpenShell installer with the image mirror and OCI chart locations for your restricted network, then verify that the cluster pulled the required images from the mirror.

## Prerequisites

-   You meet the [OpenShell installation prerequisites for a restricted network](openshell-installation-prerequisites-for-a-restricted-network.md) and completed [Prepare OpenShell artifacts for a restricted network](prepare-openshell-artifacts-for-a-restricted-network.md).
-   The required mirror resources are applied, and the Red Hat build of Agent Sandbox Operator is ready. You have the PostgreSQL and OpenID Connect \(OIDC\) inputs and the required workspace storage.
-   You can inspect the cluster mirror configuration and obtain image-pull evidence from the cluster or mirror administrators.

## Procedure

1.  Inspect the applied image mirror configuration and the status of the machine config pools:

    ```terminal
    oc get imagedigestmirrorset -o yaml
    oc get mcp
    ```

    Check that the `ImageDigestMirrorSet` entries map the source repositories in the release-matched digest references to the intended mirror. Include the dashboard OAuth2 Proxy and any custom sandbox images you plan to use. Confirm that the source fallback policy matches your network requirements.

    Wait for the applicable machine config pools to finish updating. Confirm that the nodes have the credentials and certificate trust needed to pull from the mirror.

    The applicable pools show `UPDATED=True`, `UPDATING=False`, and `DEGRADED=False`.

2.  Follow [Install the OpenShell gateway and dashboard](install-the-openshell-gateway-and-dashboard.md) to configure the installer, render the charts, run cluster preflight, and deploy both releases.

    When you edit the installer configuration, use the original digest-pinned image references for images that the cluster redirects through `ImageDigestMirrorSet`. If you staged the charts, set **gateway.chart** and **dashboard.chart** to their reachable OCI locations and keep the release-matched chart versions.

    Review the rendered image references before installing. Resolve any required images that lack a digest or are missing from the mirror.

3.  Follow [Verify the OpenShell deployment](verify-the-openshell-deployment.md) to check the releases, verify administrator sign-in, and run a command in a new test sandbox.

    Confirm that the gateway can use the intended PostgreSQL database and that the dashboard and CLI can authenticate through the configured identity provider within the approved network boundary.

4.  Verify that the approved mirror served the required image pulls during installation and first sandbox creation.

    Use container runtime pull records or mirror registry access logs. Match successful pulls to the node, image digest, and time. Check the gateway, dashboard, and dashboard OAuth2 Proxy images, as well as the supervisor and sandbox images used by the test sandbox.

    If a node already had an image cached, arrange an uncached pull test with the cluster administrator. A pod specification shows the requested image, and a runtime image ID identifies the image in use. Use pull records to establish which registry served it.
