---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Operator installation considerations for disconnected environments {#operator-installation-considerations-for-disconnected-environments}

Before installing the Red Hat OpenShift AI Operator in a disconnected environment, ensure that the required images are available and identify the mirrored catalog source.

Mirrored images
:   You have mirrored the required container images to a private registry. See [Mirroring images to a private registry for a disconnected installation](mirroring-images-to-a-private-registry-for-a-disconnected-installation.md).

Catalog source
:   Use `cs-redhat-operator-index` as the catalog source when you install the Operator by using the command-line interface \(CLI\).

Automatic updates
:   Your environment attempts to install new updates when they are available based on the content of your mirror.

Existing installations
:   If you want to upgrade from a previous version of OpenShift AI rather than performing a new installation, see *Upgrading OpenShift AI in a disconnected environment*.

## Additional resources

-   [Mirroring images to a private registry for a disconnected installation](mirroring-images-to-a-private-registry-for-a-disconnected-installation.md)
