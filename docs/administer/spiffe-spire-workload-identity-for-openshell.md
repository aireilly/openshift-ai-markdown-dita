---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# SPIFFE/SPIRE workload identity for OpenShell {#GUID-b29cd0a6-d9d2-42fb-be55-bf970b2546b8}

Use the optional SPIFFE/SPIRE integration to register OpenShell workloads and make the SPIFFE Workload API available to sandbox supervisors.

SPIFFE defines a standard way to identify workloads. SPIRE implements SPIFFE by checking that workloads meet their registration criteria and issuing SPIFFE Verifiable Identity Documents \(SVIDs\) to eligible workloads.

!!! important
    SPIFFE/SPIRE integration with OpenShell 0.1.3 is optional and experimental in Red Hat OpenShift AI 3.6. The standard OpenShell installation and sandbox workflow can operate without it.

## Workload identity components {.section}

Zero Trust Workload Identity Manager
:   Manages the SPIRE components on OpenShift Container Platform.

SPIRE Server and Agents
:   The server maintains registration entries. The agents check workload attributes and provide access to the SPIFFE Workload API.

SPIFFE CSI driver
:   Provides the Workload API socket to eligible pods. Native SPIFFE configuration targets the OpenShell gateway and supervisors that OpenShell creates for new sandboxes.

## Workload identity and user sign-in {.section}

OIDC sign-in identifies the user who accesses the OpenShell dashboard or CLI. A SPIFFE ID identifies a workload, such as a sandbox supervisor. A protected external service can require separate authorization and a provider access token.

A provisioned socket and a matching SPIRE registration are the checks for this workflow. An SVID request, token exchange, and authorized access to an external service require separate verification.
