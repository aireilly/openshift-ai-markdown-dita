---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable SPIFFE integration in OpenShell {#GUID-2e447ca8-1b74-41e9-8dbc-d45448c2c051}

Enable native provisioning of the SPIFFE Workload API socket for the OpenShell gateway and new sandbox supervisors.

## Prerequisites

You have a working OpenShell deployment, the SPIFFE CSI driver is available, and the approved OpenShell configuration method is available for your release.

## Procedure

1.  Identify the OpenShell gateway deployment and namespace that you intend to update.

2.  Enable the native SPIFFE setting through the approved OpenShell configuration method.

    The native setting controls Workload API socket provisioning for the gateway and for supervisors that OpenShell creates after the change.

3.  Check the gateway after the configuration update.

    The gateway is ready and has a SPIFFE CSI mount for the Workload API. Use a new sandbox to verify supervisor provisioning.
