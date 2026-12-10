---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Prerequisites for SPIFFE/SPIRE integration {#GUID-fd50a428-2b5e-4d63-b011-1babfb2320c2}

Check the OpenShell deployment, SPIRE components, and administrator access required to evaluate native SPIFFE integration.

## Evaluation environment {#section_1 .section}

-   A non-production OpenShift cluster with a working Red Hat OpenShift AI 3.6 and OpenShell 0.1.3 deployment.
-   A working Zero Trust Workload Identity Manager deployment with a ready SPIRE Server, SPIRE Agents, and SPIFFE CSI driver.
-   An OpenShell CLI session connected to the intended gateway and access to a workspace in which you can create a test sandbox.

## Access and configuration inputs {.section}

-   Permission to inspect the OpenShell and SPIRE resources. Coordinate cluster-scoped registration and OpenShell configuration changes with the administrators responsible for those resources.
-   The OpenShell and SPIRE namespaces, the configured SPIFFE trust domain, and the controller that manages workload registrations.
-   The approved registration criteria for OpenShell supervisors and the supported configuration method for the installed OpenShell release.
